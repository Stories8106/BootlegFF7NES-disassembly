# FF7 Demake V1.40 (NES) — disassembly

A ca65 disassembly of the NES "FF7 Demake" V1.40 (mapper 163, 2 MB PRG, CHR-RAM) that reassembles
byte-identical to the original ROM. Code and data can be moved without breaking anything, so it can be edited.
Graphics are PNG files, and scripts, music and battle tables are written as macros.

The ROM is not included. Don't commit, upload or share it. Only patches (`.ips`) are shareable, and this
repository holds the disassembly, so it must stay private (no public remote).

## What you need

| | for | where |
|---|---|---|
| Python 3 + Pillow | everything | `pip install pillow` (or the distribution's `python3-pil`) |
| cc65 (ca65/ld65), 2.18+ | `make` | the `cc65` package on PATH, or unpacked here: `apt download cc65 && dpkg -x cc65_*.deb tools/cc65` (git-ignored; `make` looks there first) |
| Nestopia libretro core | `make shifttest`, `make check-full` | Ubuntu `libretro-nestopia` (1.53): `apt download libretro-nestopia && dpkg -x libretro-nestopia_*.deb x`, then copy `x/usr/lib/*/libretro/nestopia_libretro.so` to `emulators/nestopia/` (git-ignored); or set `NESTOPIA_CORE` to the file |
| the ROM | everything | your own copy at `rom/ff7_demake.nes` (git-ignored) |

The ROM must be V1.40: 2,097,168 bytes, SHA-256
`cee9f01cbc9f4422cff328b4794c5540fa93765f2d18355f71b272335215dbb4`.

## Build and check

```bash
make
```
assembles `src/` into `build/ff7_demake.nes` and compares it with `rom/ff7_demake.nes`
("OK: ... matches").

```bash
make check
```
runs every check that needs no emulator, in about half a minute (`tools/check_src.py`):
- tools and ROM present;
- a clean build is byte-identical;
- every graphics PNG converts both ways;
- a moved build (code and data shifted in every bank) assembles and links;
- every labels.csv name appears in `src/`.

```bash
make check-full
```
does all of that plus the shift test: the moved ROM is played in Nestopia for 60,000 frames
(`FRAMES=` for more) with a bot, and must look and sound the same as the original frame for frame (sound: the
sound driver's APU register values each frame). The only allowed difference is a one-frame timing difference at
boot. This takes several minutes.

To test later parts of the game, start from a save instead of power-on:
```bash
python3 tools/shift_test.py --from out/play_boost/state_19_14004172.bin --frames 300000
```
`--from` turns a bot save state into a battery save for each build (pointers in the saved RAM are translated
for the moved build), loads it, picks Continue and replays the bot from there. Add `--no-build` to reuse the
moved ROM already in `build/shift`. `tools/long_shift.sh` runs thirteen such states, 300,000 frames each (about two
hours; build the moved ROM first with `python3 tools/shift_test.py --only-build`). Eight of them match all the way
through. The other five drift after a lag frame that one build takes and the other doesn't: a sound-driver quirk, or
moved code crossing pages differently. REVERSE.md ("longer shift tests") explains how each was traced, so a new failure can be compared.

To run the quick check before every commit:
```bash
printf '#!/bin/sh\nD="Final Fantasy VII - GB/disassembly"\ngit diff --cached --quiet -- "$D" && exit 0\ncd "$D" && exec python3 tools/check_src.py\n' > "$(git rev-parse --git-dir)/hooks/pre-commit" && chmod +x "$(git rev-parse --git-dir)/hooks/pre-commit"
```
The hook runs from the repository root, which holds other projects too. It skips commits that don't touch
this folder.

## Layout

| | |
|---|---|
| `src/bank_00.asm` … `bank_3F.asm` | one file per 32 KB bank, assembled at $8000 (segment `BANKxx`; the far-call page, reset code, boot stub and vectors at the end are `BANKxx_FIXED` and stay at their address) |
| `src/ram.inc` | names for RAM, zero page and hardware registers |
| `src/macros.inc` | macros for field scripts (banks 00/02), music (03), battle and graphics records (04/05/32-35) |
| `src/ff7.cfg`, `src/header.asm` | ld65 layout, iNES header |
| `src/gfx/` | CHR as PNG (maps, screens, font, portraits, enemies, battle animations, glyph font); nametables `.nam` / `.nt` + `.atr` |
| `src/data/collision/` | collision maps (`.col`) |
| `src/COVERAGE.md` | how many bytes of each bank are code, tables, scripts, text, graphics, plain data (as frozen) |
| `labels.csv` | names and comments for the analysis tools (`bank,addr,name,comment`; `*` = RAM / every bank) |
| `REVERSE.md` | the findings: memory map, formats, scripts, battle rules, sound, save format, and how src/ was made |
| `docs/` | architecture, item reference, music list |
| `tools/` | the build helpers, decoders, checkers, emulator drivers (see below) |
| `patches/` | the bug-fix patch and its changelog |

## Editing

- **Code and data**: edit `src/` directly; it is the source. The `; 8003` comments give the line's address in
  the original ROM and don't change when things move (`make` writes the new ones to `build/ff7_demake.dbg`, a cc65 debug file with every label that emulators such as Mesen can load; `build/ff7_demake.map` has segment sizes and free space). Things move
  freely inside a bank as long as every pointer is a label. The bytes the game uses as pointers are already
  written as `<Label` / `>Label` / `.word Label`. Code that is copied to RAM (`.scope` … `.reloc`) runs at its
  `.org` address.
- **Names**: `python3 tools/rename.py OLD NEW [--bank BB|all]` renames a label in `src/` and in labels.csv.
  Every label has a name. About 2,200 were given automatically from where they are (labels.csv comment "auto
  name (was LXXXX)"): `Dir_file` for an `.incbin` (`World_atr_54`), `MapHeader_XX_NT/_Attr/_ObjPal/_BgPal/_BgChr`
  for the parts of a map header, `Table_KK` for entry KK of a pointer table, `RoutineData` / `RoutineTable` for data
  a routine reads, and `Routine_Loop/_Skip/_Done/_Tail/_Sub` for a jump target inside a routine (a loop start, a
  forward branch, an RTS, a target other routines jump to, a JSR target); rename them freely. A labels.csv comment
  saying "inferred" is a name read from the code only; "checked in emu" was seen doing that in tools/emu. Code and
  field scripts nothing reaches are kept as instructions / script macros, marked "dead".
- **Graphics**: CHR PNGs are indexed images whose pixel *index* is the 2-bit NES pixel value (shown as 4
  grays, 16 tiles a row). Keep 4 colors and the same size. The `tiles` / `skip` text chunks say how many tiles
  are written back and how many blank ones stand in front. The glyph font (`gfx/glyphs`) is 16x16 glyphs in 2
  colors. Nametables and attribute blocks are raw binary.
- **Scripts, music, tables**: the macros in `src/macros.inc` write the same bytes as the `.byte` lines they
  replaced. Their arguments and the formats behind them are in REVERSE.md (Field scripts, Sound, Battle).
- `make regen` writes a fresh machine-generated disassembly to `build/regen` and lists how it differs from
  `src/`, for carrying improvements from the decoders over by hand. It never touches `src/`.

## Tools

All are `python3 tools/<name>.py`, run from this folder. A few:

- `dis.py BB AAAA [n]`: disassemble with labels.csv names.
- `xref.py AAAA [bank]`: find references.
- `decode_maps.py`, `decode_scripts.py`, `decode_dialogue.py`, `decode_music.py`, `decode_shops.py`,
  `extract_sprites.py`, `extract_portraits.py`: data decoders.
- `save_format.py`: read and edit battery saves.
- `sound.py`: render songs to WAV with the game's own driver.
- `tools/emu`: a scriptable emulator; `nestopia.py` drives the Nestopia core.
- `make_src.py`, `src_*.py`, `ptrtrace.py`, `trace_code.py`: how `src/` was generated.
- `shift_test.py`, `check_src.py`: the checks above.
- `watch_calls.py START --inferred`: what routines really write (RAM, VRAM queue, PPU, APU) per call, from a
  save state, a battery save or power-on; `--poke F:ADDR=VV...` sets RAM/WRAM partway (EXP, items, flags) to
  force a case. How the "inferred" names were checked.
