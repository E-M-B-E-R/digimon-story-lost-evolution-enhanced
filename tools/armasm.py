"""Keystone wrapper used by every tool that assembles code.

armasm.asm(addr, "mov r0, #1", thumb=False) -> bytes; raises AsmError on bad source.

The DS main CPU (ARM946E-S) is ARMv5TE, but keystone targets newer cores and silently picks encodings that
freeze the console (`mov r0, #286` becomes `movw`).  Every source instruction is therefore checked with
capstone, and one that needs a newer CPU is an error.  `nop` is emitted as the ARMv5 `mov r0, r0` /
`mov r8, r8`, because the dedicated nop encodings do not exist there either.
"""
import os
import re
import sys
import tempfile

import capstone as cs
from capstone import arm as carm

NOP = {False: b"\x00\x00\xa0\xe1", True: b"\xc0\x46"}
_TOO_NEW = {getattr(carm, n): n[8:] for n in (
    "ARM_GRP_V6", "ARM_GRP_V6T2", "ARM_GRP_V7", "ARM_GRP_V8", "ARM_GRP_THUMB2", "ARM_GRP_THUMB2DSP",
    "ARM_GRP_MULTPRO", "ARM_GRP_DATABARRIER", "ARM_GRP_DIVIDE", "ARM_GRP_NEON", "ARM_GRP_VFP2") if hasattr(carm, n)}
# capstone files these under ARMv6 because of a register rule that v6 relaxed; they are ARMv4M instructions
_OLD_MULS = {carm.ARM_INS_MUL, carm.ARM_INS_MLA, carm.ARM_INS_UMULL, carm.ARM_INS_UMLAL, carm.ARM_INS_SMULL,
             carm.ARM_INS_SMLAL}
_LABEL = re.compile(r"^\s*(?:\.?[A-Za-z_$][\w.$]*:\s*)+")
_NOP = re.compile(r"^((?:\s*\.?[A-Za-z_$][\w.$]*:)?\s*)nop\s*$", re.I)
# Thumb instructions that name a label: b, beq ..., ldr rN, label
_FAR = re.compile(r"^(?:b(?!l\b|lx?\b|x\b|ic|kpt)\w*\s+[.A-Za-z_][\w.]*|ldr\w*\s+\w+\s*,\s*[.A-Za-z_][\w.]*)$", re.I)
_KS, _CS = {}, {}

try:
    import keystone as ks
except ImportError:         # some systems have no ready-made package; only edited code needs it
    ks = None
MISSING = ("this build contains edited code (asm/ or src/), which needs the keystone-engine package, and it is not installed.\n"
           "`make setup` tries to install it; see \"Other systems\" in README.md if it cannot")


class AsmError(Exception):
    pass


def _ks(thumb):
    if ks is None:
        sys.exit(MISSING)
    if thumb not in _KS:
        _KS[thumb] = ks.Ks(ks.KS_ARCH_ARM, ks.KS_MODE_THUMB if thumb else ks.KS_MODE_ARM)
        _CS[thumb] = cs.Cs(cs.CS_ARCH_ARM, cs.CS_MODE_THUMB if thumb else cs.CS_MODE_ARM)
        _CS[thumb].detail = True
    return _KS[thumb]


def _check(line, addr, thumb):
    """Raise AsmError if one source instruction only exists on CPUs newer than the ARM946E-S."""
    s = _LABEL.sub("", line).strip()
    if not s or s.startswith("."):
        return
    engine = _ks(thumb)
    try:
        out, _ = engine.asm(s, addr)
    except ks.KsError:
        return  # refers to a label of the block: only branches and pc-relative loads do that
    got = list(_CS[thumb].disasm(bytes(out or b""), addr, 1))
    if not got:
        return
    i = got[0]
    if i.id in _OLD_MULS or thumb and i.id in (carm.ARM_INS_BL, carm.ARM_INS_BLX):
        return
    new = [_TOO_NEW[g] for g in i.groups if g in _TOO_NEW]
    if not new and not (thumb and i.size == 4):
        return
    msg = "'%s' assembles to '%s %s', which the DS CPU (ARMv5TE) does not have" % (s, i.mnemonic, i.op_str)
    if i.mnemonic.startswith("movw") and not s.lower().startswith("movw"):
        msg += "; this value is not an ARM immediate, load it with `ldr rN, =value` or build it with mov + add"
    elif thumb and s.lower().startswith("mov"):
        msg += "; use `movs rN, #0-255` or `ldr rN, =value`"
    raise AsmError(msg)


def asm(addr, text, thumb=False, check=True):
    """check=False skips the ARMv5 rules: only for reproducing bytes that are already in the ROM."""
    lines = [re.sub(r"\s*(@|//).*", "", ln) for ln in re.split(r"[;\n]", text)]
    if check:
        lines = [_NOP.sub(lambda m: m.group(1) + ("mov r8, r8" if thumb else "mov r0, r0"), ln) for ln in lines]
        for ln in lines:
            _check(ln, addr, thumb)
    probes = []
    if check and thumb:         # keystone makes a 4-byte instruction of a newer CPU if a label is too far for 2 bytes
        for k, ln in enumerate(lines):
            m = _FAR.match(_LABEL.sub("", ln).strip())
            if m:
                head = ln[:len(ln) - len(_LABEL.sub("", ln))]
                lines[k] = "%s\n__s%d:\n%s\n__e%d:" % (head, k, _LABEL.sub("", ln), k)
                probes.append((k, m.group(0)))
        lines += [".hword __e%d - __s%d" % (k, k) for k, _ in probes]
    out, printed = _quiet(_ks(thumb), "\n".join(lines), addr)
    out = bytes(out or b"")
    if check and "out of range" in printed:
        bad = [ln.strip() for ln in printed.split("\n")[1:2]]
        raise AsmError("the target of `%s` is too far away" % "".join(bad))
    if probes:
        sizes, out = out[-2 * len(probes):], out[:-2 * len(probes)]
        for (_, text), n in zip(probes, sizes[::2]):
            if n != 2:
                raise AsmError("the target of `%s` is too far away" % text)
    return out


def _quiet(engine, text, addr):
    """(code, what keystone printed): it only prints a message if a target is out of range, and returns wrong code."""
    sys.stderr.flush()
    keep = os.dup(2)
    with tempfile.TemporaryFile() as f:
        os.dup2(f.fileno(), 2)
        try:
            out, _ = engine.asm(text, addr)
        except ks.KsError as e:
            raise AsmError(str(e))
        finally:
            os.dup2(keep, 2)
            os.close(keep)
            f.seek(0)
            printed = f.read().decode("latin-1")
    return out, printed
