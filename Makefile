ROM     ?= Digimon Story - Lost Evolution Patched.nds
PY      ?= .venv/bin/python
OUT     := build/rebuilt.nds

# The sources are UTF-8 on every system
export PYTHONUTF8 := 1

# Everything except these needs the Python packages of `make setup`
ifeq ($(PY)$(wildcard $(PY)),.venv/bin/python)
ifneq ($(filter-out setup clean extract rom check,$(or $(MAKECMDGOALS),build)),)
$(error Run `make setup` first (once per clone))
endif
endif

# Made from the ROM once, on first use
MANIFEST := extracted/manifest.json
FLAT     := extracted/ghidra/arm9_02000000.bin
PAKS     := extracted/pak/.done

.DEFAULT_GOAL := build
.PHONY: build all init setup extract asm names verify rom check clean pak scripts patched tables export comments flags convert graphics sound sound_list maps patch
all: build

setup:
	python3 -m venv .venv
	.venv/bin/python -m pip install -q -r requirements.txt
	@.venv/bin/python -m pip install -q --only-binary :all: -r requirements-asm.txt || \
	  echo "NOTE: no assembler for this system. Everything works except editing code (asm/, src/); see README.md."

# First-time check: extract the ROM, rebuild it untouched and compare the SHA-1. Never touches asm/.
init: extract
	@$(MAKE) --no-print-directory check $(FLAT)

extract:
	@test -f "$(ROM)" || { echo "ROM not found: $(ROM) (copy it here or use make ROM=/path/to/rom.nds)"; exit 1; }
	python3 tools/nds.py extract "$(ROM)" extracted

$(MANIFEST):
	@$(MAKE) --no-print-directory extract

# Decompressed ARM9/ARM7/overlays, read by the table tools (and importable into Ghidra)
$(FLAT): | $(MANIFEST)
	@$(PY) tools/export_ghidra.py extracted extracted/ghidra

$(PAKS): | $(MANIFEST)
	python3 tools/pak.py extract-all extracted/data extracted/pak
	@touch $@

# Regenerate the listings from the ROM, e.g. after changing symbols/. Not needed to build a hack.
# Stops if asm/ holds hand edits; FORCE=1 overrides and keeps a copy in build/asm_backup/.
REGEN = $(PY) tools/regen_asm.py extracted asm $(if $(FORCE),--force)
asm: | $(MANIFEST)
	$(REGEN)

names: asm
	$(PY) tools/auto_name.py
	$(REGEN)

# Prove the listings match the original ROM (fails once you have edited asm/)
verify: | $(MANIFEST)
	$(PY) tools/verify_asm.py extracted asm

# Unpack every PAK archive (LZSS) into extracted/pak/<name>/NNNN.<ext>
pak: | $(MANIFEST)
	python3 tools/pak.py extract-all extracted/data extracted/pak
	@touch $(PAKS)

# Disassemble every event script to extracted/scripts/NNNN.txt
scripts: | $(PAKS)
	@mkdir -p extracted/scripts
	@for f in extracted/pak/SCRIPT_DATA_ROM/*.bin; do \
	  python3 tools/script_dis.py $$f > extracted/scripts/$$(basename $$f .bin).txt; done
	python3 tools/script_dis.py --check extracted/pak/SCRIPT_DATA_ROM

# Rebuild the ROM from the extracted components and compare with the original
rom: | $(MANIFEST)
	@mkdir -p build
	python3 tools/nds.py build extracted $(OUT)

check: rom
	@python3 tools/checks.py $(OUT)

# Refresh the ;= "..." comments (dialogue, item, place, flag and sound names) and command names in data/scripts after editing text/ or data/
comments: | $(FLAT)
	@$(PY) tools/script_comments.py

# Write docs/flag_list.md: every event flag with its name and the scripts that use it
flags: | $(FLAT)
	@$(PY) tools/flags.py doc

# Convert data/enemies, items, item_effects, skills and species from the old rows of numbers to named fields (edits are kept)
convert: | $(FLAT)
	@$(PY) tools/convert_tables.py

# Re-export every data/*.txt table from the extracted ROM into build/export/ (data/ is left untouched;
# `diff -r build/export data` shows your edits),
# and the text into build/export_text/
EXPORTS := data_text:encounters gifts:gifts item_gifts:item_gifts battles:battles enemy_data:enemies item_data:items \
           skill_data:skills item_effect_data:item_effects shop_data:shops quest_data:quests \
           evolution_data:evolution evolution_req_data:evolution_requirements species_data:species map_data:maps
export: | $(PAKS) $(FLAT)
	@mkdir -p build/export
	@$(PY) tools/script_asm.py export extracted build/export/scripts
	@$(PY) tools/text_data.py export extracted build/export_text
	@for e in $(EXPORTS); do $(PY) tools/$${e%%:*}.py export extracted build/export/$${e##*:}.txt || exit 1; done

# Sprites, plates, backgrounds, maps and walls as PNG -> extracted/graphics/ (your edits go in graphics/, which is left untouched)
graphics: | $(PAKS) $(FLAT)
	@$(PY) tools/graphics.py export

# Music and sounds as text, MIDI and WAV -> extracted/sound/ (your edits go in sound/, which is left untouched)
sound: | $(MANIFEST)
	@$(PY) tools/sound.py export

# Write docs/sound_list.md: every song and sound with its name and the maps and scripts that play it
sound_list: | $(FLAT)
	@$(PY) tools/sound.py doc

# Build the hacked ROM from asm/, src/, data/, text/, graphics/ and sound/ -> build/asm_rom.nds
build: | $(FLAT)
	@mkdir -p build
	$(PY) tools/build_asm.py "$(ROM)" build/asm_rom.nds

# Build, then draw the maps of your ROM with walls, points, areas and objects marked -> build/maps/ (SCRIPT="44 60": only those)
maps: build
	@$(PY) tools/map_view.py build/asm_rom.nds build/maps $(SCRIPT)

# Build, then write the difference to the original ROM as a BPS patch to share -> build/hack.bps (NAME=my-hack: build/my-hack.bps)
NAME ?= hack
patch: build
	@$(PY) tools/bps.py create "$(ROM)" build/asm_rom.nds "build/$(NAME).bps" rom.sha1

# Apply patches/*.py (those with ENABLED = True) to the original ROM -> build/patched.nds
patched: | $(FLAT)
	@mkdir -p build
	$(PY) tools/rompatch.py "$(ROM)" build/patched.nds

# Round-trip every decoded data table
tables: | $(MANIFEST)
	$(PY) tools/tables.py selftest

clean:
	rm -rf build
