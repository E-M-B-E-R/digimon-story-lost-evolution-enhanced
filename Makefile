ROM     ?= Digimon Story - Lost Evolution Patched.nds
PY      ?= .venv/bin/python
OUT     := build/rebuilt.nds

.PHONY: export build all setup extract asm verify rom check clean pak scripts patched tables
all: extract asm verify rom check

setup:
	python3 -m venv .venv && .venv/bin/pip install -q capstone keystone-engine

extract:
	python3 tools/nds.py extract "$(ROM)" extracted

asm: extract
	$(PY) tools/disasm.py extracted asm

names: asm
	$(PY) tools/auto_name.py
	$(PY) tools/disasm.py extracted asm

verify:
	$(PY) tools/verify_asm.py extracted asm

# Unpack every PAK archive (LZSS) into extracted/pak/<name>/NNNN.<ext>
pak:
	python3 tools/pak.py extract-all extracted/data extracted/pak

# Disassemble every event script to extracted/scripts/NNNN.txt (needs `make pak`)
scripts:
	@mkdir -p extracted/scripts
	@for f in extracted/pak/SCRIPT_DATA_ROM/*.bin; do \
	  python3 tools/script_dis.py $$f > extracted/scripts/$$(basename $$f .bin).txt; done
	python3 tools/script_dis.py --check extracted/pak/SCRIPT_DATA_ROM

# Rebuild the ROM from the extracted components and compare with the original
rom:
	@mkdir -p build
	python3 tools/nds.py build extracted $(OUT)

check: rom
	@echo "$$(cat rom.sha1)  $(OUT)" | sha1sum -c -

# Re-export every data/*.txt table from the extracted ROM into build/export/ (data/ is left untouched;
# `diff -r build/export data` shows your edits)
EXPORTS := data_text:encounters gifts:gifts item_gifts:item_gifts battles:battles enemy_data:enemies item_data:items \
           skill_data:skills item_effect_data:item_effects shop_data:shops quest_data:quests \
           evolution_data:evolution evolution_req_data:evolution_requirements species_data:species
export:
	@mkdir -p build/export
	@$(PY) tools/script_asm.py export extracted build/export/scripts
	@for e in $(EXPORTS); do $(PY) tools/$${e%%:*}.py export extracted build/export/$${e##*:}.txt || exit 1; done

# Build a ROM from the (possibly edited) asm/ sources -> build/asm_rom.nds
build:
	@mkdir -p build
	$(PY) tools/build_asm.py "$(ROM)" build/asm_rom.nds

# Apply patches/*.py (those with ENABLED = True) to the original ROM -> build/patched.nds
patched:
	@mkdir -p build
	$(PY) tools/rompatch.py "$(ROM)" build/patched.nds

# Round-trip every decoded data table (needs `make extract`)
tables:
	$(PY) tools/tables.py selftest

clean:
	rm -rf build
