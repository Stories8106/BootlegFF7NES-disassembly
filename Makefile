# Reassemble src/ with ca65/ld65 and compare with the original ROM.
#   make          build build/ff7_demake.nes and check it matches rom/ff7_demake.nes byte for byte
#   make regen    regenerate the disassembly into build/regen (tools/make_src.py) and list how it differs from src/;
#                 src/ is edited by hand, so carry anything new over by hand (src/ itself is never overwritten)
#   make shifttest  move code/data in every bank (build/shift), play original and moved ROM in Nestopia, compare
#   make check    tools, ROM, clean byte-identical build, graphics round trip, moved build links (tools/check_src.py)
#   make check-full  the same plus the shift test
# cc65: unpacked into tools/cc65 (README.md), else the ca65/ld65 on PATH
CC65   ?= $(if $(wildcard tools/cc65/usr/bin/ca65),tools/cc65/usr/bin)
CA65   := $(if $(CC65),$(CC65)/)ca65
LD65   := $(if $(CC65),$(CC65)/)ld65
BANKS  := $(sort $(wildcard src/bank_*.asm))
OBJS   := $(patsubst src/%.asm,build/obj/%.o,$(BANKS)) build/obj/header.o
# graphics: CHR is kept as PNG in src/gfx and converted here; nametables (.nam/.nt/.atr) are included from src/gfx as is
PNGS   := $(shell find src/gfx -name '*.png' 2>/dev/null)
CHRS   := $(patsubst src/%.png,build/%.chr,$(PNGS))
BINS   := $(shell find src/gfx src/data -name '*.nam' -o -name '*.nt' -o -name '*.atr' -o -name '*.col' 2>/dev/null)
ROM    := build/ff7_demake.nes

.PHONY: all compare regen clean shifttest check check-full
all: compare

build/gfx/%.chr: src/gfx/%.png tools/src_gfx.py
	@python3 tools/src_gfx.py png2chr $< $@

build/obj/%.o: src/%.asm src/ram.inc $(wildcard src/macros.inc) $(CHRS) $(BINS)
	@mkdir -p build/obj
	$(CA65) -g -I src --bin-include-dir build --bin-include-dir src -o $@ $<

$(ROM): $(OBJS) src/ff7.cfg
	$(LD65) -C src/ff7.cfg -o $@ -m build/ff7_demake.map --dbgfile build/ff7_demake.dbg $(OBJS)

compare: $(ROM)
	@cmp $(ROM) rom/ff7_demake.nes && echo "OK: $(ROM) matches rom/ff7_demake.nes"

regen:
	python3 tools/make_src.py build/regen
	@diff -rq src build/regen || true

shifttest: compare
	python3 tools/shift_test.py --frames $(or $(FRAMES),60000)

check:
	python3 tools/check_src.py

check-full:
	python3 tools/check_src.py --full --frames $(or $(FRAMES),60000)

clean:
	rm -rf build
