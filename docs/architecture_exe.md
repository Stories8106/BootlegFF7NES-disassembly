# FF7 Demake V1.40 (NES): ROM architecture

How the 2 MB ROM is laid out, which banks hold code and which hold data, how the code crosses banks, what runs each
frame, and where the game keeps its state. Details of each subsystem live in `REVERSE.md`; every address here is in
`labels.csv` or quoted from the disassembly (`python3 tools/dis.py BANK ADDR`).

Notation: `BB:AAAA` = bank `BB` (hex), CPU address `AAAA`. File offset of `BB:AAAA` =
`0x10 + BB*0x8000 + (AAAA - 0x8000)` (16-byte iNES header, then 64 banks of 32 KB).

## 1. The cartridge

| | |
|---|---|
| File | `rom/ff7_demake.nes`, 2,097,168 bytes, iNES 1.0 header `4E 45 53 1A 80 00 33 A0` |
| Mapper | 163 (Nanjing). PRG 2 MB = 64 banks x 32 KB, switched as a whole window at `8000-FFFF`. CHR is RAM (8 KB). Battery-backed WRAM at `6000-7FFF` |
| Mapper registers | `5000` PRG bank low bits (bit 7 = CHR split at line 128), `5200` PRG high bits, `5300` mode (= 04), `5100` protection (= 00) |
| CPU | 2A03 (6502), NMI every frame |

Because the **whole** `8000-FFFF` window switches, there is no fixed bank: every bank carries its own copy of the
interrupt vectors, a boot stub, and (in the program banks) the same far-call page at `FC00-FEFF`. The current bank
number is kept in `$4F`.

## 2. Bank map

| Bank | Role | Notes |
|---|---|---|
| **00** | **Main program: boot, field (walking, maps, objects, scripts), saves** | Reset `E8D2`, NMI `F392`, field loop `E9B5` |
| 01 | Field data + code run from WRAM | `8000` map object lists, `8002` map records (166 x 8), `8006` battle animation scripts, `F100` animated tiles, `F800-FDFF` map upload code copied to WRAM `6800` |
| **02** | **Second field module** | map entry / arrival code (`A128`, `A2FB`), its own copy of the script interpreter (op table `8C69`, script tables `D701/D801/D8FF`), NMI `EA22` |
| **03** | **Services: sound driver, joypad, dialogue engine, actor sprites, scrolling** | entered only through the far-call page (section 4.3); songs `B8A1`, effects `B142` |
| **04** | **Battle program** | entry `8003` -> `BFAF`; animation scripts `A060`; NMI `F202` |
| 05 | Tables: battle (formations, combatants, equipment, weapons, spells, exp, drops), shop prices, full-screen graphics (title, battle) | `C048`-`F37F`, `801C`, `8000` screens |
| 06 | Menu / item / name text, 11 groups | read by `04:8B09`, `0E:8B18` |
| 07 | Dialogue (ASCII) | |
| 08 | Two-byte glyph graphics (bank = 8 + n/1024) | menu glyphs |
| 09 | Glyph graphics; code at `F000-F1xx` called by battle (`04:FF30`) | a party action helper |
| 0A-0D | Dialogue | |
| **0E** | **Title, field menu, shops, save menu** | entries `8000` menu, `8006` shop, `8009` title; NMI `DDC6` |
| 0F | Font (`8000`, 8 bytes per char, stored inverted) + dialogue from `9001` | |
| 10-2F | Map data: headers, nametables, attributes, palettes, CHR | chosen per map by the map record's `$50`/`$51` bank bits |
| 30, 31 | Empty (boot stub only) | |
| 32 | Enemy-graphics-style records (50 pointers, same layout as 33/34) | nothing selects it: likely leftover |
| 33, 34 | Enemy graphics (34 for ids below `35h`, 33 for the rest) | `04:9173` |
| 35 | Portraits (`8000` pointer table) | |
| 36 | Map data incl. world-map attributes | |
| 37-3E | World-map nametables (bank 37 + screen/32) | |
| 3F | World-map collision | |

Every bank ends with the same boot stub (`FFC0`; the reset vector of banks 05, 06, 09-0C and 0E points 16 bytes earlier, `FFB0`): wait for the PPU, copy a routine
to `0400`, select bank 00 and jump through `FFFC`. So the console can power up in any bank and still reach bank 00.

## 3. Memory map

| Address | Contents |
|---|---|
| `0000-00FF` | zero page: joypad `$20/$21/$22` (held / previous / new), PPU shadows `$13/$14` scroll, `$15` PPUCTRL, `$16` PPUMASK, `$2E` wait-for-NMI flag, `$4B/$4C` frame counter, `$4F` current bank, `$89` map, `$17` map screen, `$A7/$A8` script pointer, `$B5/$BA` RNG seed, `$7E` random-battle flag, `$52` formation |
| `0100-015F` | far-read stubs in the stack page (section 4.4) |
| `0200-02FF` | OAM shadow (DMA'd every NMI) |
| `0300-03FF` | actor page: 10-byte actor records (`00:EF24` = index x 10); saved with the game |
| `0400-04FF` | RAM trampoline for cross-program calls (section 4.2); also scratch for battle maths |
| `0500-05FF` | animated tile buffer |
| `0600-06CF` | battle and field scratch (`060C` damage, `060F` invincible, `0610` battle result) |
| `06D0/06E0/06F0` | bank-switch helpers: `SetBankA` (A to `5200`/`5000`), set bank from `$80`, `SetBank0` |
| `0700-076F` | VRAM write queue: count, then records (length + direction bit, address, bytes), flushed by the NMI |
| `0770-07FF` | current map header and its pointer arrays |
| `6000-64FF` | **game state** (saved): flags `6000`, party `603B-`, stats, inventories, gil, key items, weapons, materia, spells |
| `6800-6DFF` | map upload code copied from `01:F800` |
| `6E00-6FFF` | sound driver state (`6E00-6EFF`, APU write stub `6EF0`), battle/menu scratch `6F18-6FE0` (`6F15` current song, `6F97` action slots) |
| `7000-7FFF` | three save copies (`6500/7300/7900` and `7000/7600/7C00`), info and checksums `7F00-7F5F`; battle scratch `7FE0` (fix 11) |

## 4. How code crosses banks

Five mechanisms, all needed because the entire `8000-FFFF` window switches at once.

### 4.1 Boot stub (every bank, `FFC0`)
Power-on can start in any bank; its stub hands control to `00:E8D2`.

### 4.2 Program calls through `0400` (bank 00 to 04 and 0E)
Bank 00 pops its return address into `$40/$41`, copies a small stub to `0400` and jumps to it. The stub writes the
target bank to `5000` and `$4F`, sets `$3F` = 0 (the bank to come back to) and jumps to the target's entry table.
The callee returns through its own stub (e.g. `04:F249`): switch to bank `$3F`, push `$41/$40`, `RTS`.

| Caller stub | Target | Entry | What it is |
|---|---|---|---|
| `00:F441` CallBattle (from `00:F3E8`) | 04 | `8003` -> `BFAF` | battle |
| `00:F463` CallTitle (from Reset) | 0E | `8009` -> `96FC` | title screen (plays song 1) |
| `00:F4AE` (from `F485`, shop object `DF0C`) | 0E | `8006` -> `97E1` | shop |
| `00:F51E` (from `F4D0`, Start) | 0E | `8000` -> `A615` | field menu (items, equip, save) |
| `02:EB04` | 04 | `8003` | battle started from bank 02 code |
| `02:EA8B` | 00 | `8000` -> `E8D2` | back to bank 00 (`JMP Reset` vector entry) |

### 4.3 The far-call page (`FC00-FEFF` in banks 00, 02, 04, 0E)
Each program bank has the same code at the same addresses: `[PHA] LDA #03 / STA 5000 [PLA]`. After the switch the
CPU keeps running at the next address, now in bank 03, where bank 03 has `JSR realRoutine`, then
`LDA $4F / STA 5000 / RTS` to switch back. (Bank 0E's copy of the page still holds bank 04's restore bytes; they
never run, because the restore executes in bank 03.) `tools/list_veneers.py BANK` lists them with their callers.

| Entry | Routine | Used for | Called from (bank 00 unless noted) |
|---|---|---|---|
| `FC00` | `03:8405` | NMI tick (counter `$45`, 19 steps) | NMI |
| `FC18` | `03:9D14` SoundUpdate | sound, every frame | NMI in banks 00 02 04 0E |
| `FC26` | `03:9D18` PlaySong | start song A | `F2AB`, `F59E`, triggers `BFA1/BFB6/BFCF`; 02, 04, 0E |
| `FC36` | `03:9D31` StopSound | silence | `F2AF`; 02, 04, 0E |
| `FC44` | `03:814A` | build OAM from the actor page | NMI, walking code |
| `FC5C` | `03:80FE` ReadJoypad | joypad -> `$20-$22` | NMI |
| `FC6A` | `03:8364` | actor animation timer (`$44/$4A`) | NMI |
| `FC90 FCAE FCCC FCEA` | `03:CD97 C689 C8E3 D13A` | draw the new column / row when the map scrolls | field movement (`8077`, `8196`, `82CE`, `83F4`, ...) |
| `FD08` | `03:8C5C` | draw a dialogue message (FarDrawMessage) | scripts, objects, inns |
| `FD4C` | `03:9AA7` OptionBox | two-choice box | scripts |
| `FD94` | `03:9851` | leftover menu reader | nobody |
| `FDDC` | `03:9C01` LocationBanner | one-line banner | `02:A5EE` |
| `FE20`, `FE58` | `02:A128`, `02:A2FB` (same idea, to bank 02) | map entry, map arrival | doors `DD95/DDA3`, new game `E9A9/E9B2` |
| `FED0` | `03:9CFD` (an `RTS`) | nothing | boot `E90D` |
| `FEDE` | `03:9CFE` PlaySfx | start sound effect A | battle (04), shops / level up (0E) |

### 4.4 Far reads from the stack page (`0100-015F`)
Copied from `00:F0AB` at boot (`00:F09D`). Six 16-byte stubs, each: switch to a data bank, `LDA (zp),Y`, switch back
to the home bank, return the byte. Bank 02 and 04 code rewrite the home-bank bytes (`0109/0119/0129/0139...`) while
they run.

| Stub | Reads | From bank | Used for |
|---|---|---|---|
| `0100` | `($02),Y` | `$80` (current map bank) | map data |
| `0110` | `($04),Y` | `$80` | map data |
| `0120` | `($25),Y` | `$80` | map data |
| `0130` | `($02),Y` | operand `0131` | tables (e.g. battle animation pointers) |
| `0140` | `($02),Y` | operand `0141` (default 07) | dialogue text |
| `0150` | `($A7),Y` | operand `0151` | field scripts; battle animation scripts (bank 01) |

### 4.5 Code in RAM
- `6800` (from `01:F800`, installed by `00:F10B`): uploads a map's CHR and nametables (runs with bank 01 mapped in
  and switches to the map banks itself).
- `6EF0` (sound driver): `STA $40xx / RTS`, the low byte patched before every APU write.
- `0400`: the trampolines above; at boot also the copy loop for `6800`.

## 5. Entry points

| Address | File offset | Name | Role |
|---|---|---|---|
| `00:E8D2` | `0x0068E2` | Reset | power-on: clear RAM, install stubs, PPU off, title |
| `00:F392` | `0x0073A2` | NMI (bank 00) | every frame, section 7.1 |
| `00:E944` | `0x006954` | NewGame | new party, first map |
| `00:D1C6` | `0x0051D6` | ContinueGame | load newest valid save copy, rewrite all three |
| `00:E9B5` | `0x0069C5` | FieldLoop | one pass per frame while walking |
| `00:EF60` | `0x006F70` | LoadMapHeader | map record -> header at `0770` |
| `00:889C` | `0x0008AC` | RunScript | field script interpreter (64 ops, table `8919`) |
| `00:D97A` | `0x00598A` | MapObjects | doors, shops, inns, talk, chests at the player's cell |
| `00:DE11` | `0x005E21` | EncounterStep | random battle countdown |
| `00:F3E8` | `0x0073F8` | (battle wrapper) | fade, remember song, CallBattle, restore or game over |
| `01:F800` | `0x00F810` | UploadMap | runs at `6800` |
| `02:A128` | `0x012138` | (map entry) | animated tiles, per-map setup by map id |
| `02:A2FB` | `0x01230B` | (map arrival) | banner, per-map arrival code |
| `03:9D14` | `0x019D24` | SoundUpdate | driver tick |
| `03:9D18` | `0x019D28` | PlaySong | |
| `03:9CFE` | `0x019D0E` | PlaySfx | |
| `03:80FE` | `0x01810E` | ReadJoypad | |
| `03:814A` | `0x01815A` | (actor OAM) | |
| `03:8C5C` | `0x018C6C` | (message) | dialogue box: lookup `9262`, draw `9147` |
| `04:8003` | `0x020013` | battle entry | `JMP BFAF` |
| `04:BFAF` | `0x023FBF` | BattleMain | |
| `04:C0BD` | `0x0240CD` | BattleRound | |
| `04:A060` | `0x022070` | BattleAnim | spell / item animation scripts |
| `04:F249` | `0x027259` | (return to caller) | |
| `09:F000` | `0x04F010` | (party action helper) | called from `04:FF30` |
| `0E:8000` | `0x070010` | field menu entry | `JMP A615` |
| `0E:8006` | `0x070016` | shop entry | `JMP 97E1` ShopDispatch |
| `0E:8009` | `0x070019` | title entry | `JMP 96FC` |

Interrupt vectors per program bank: NMI `00:F392`, `02:EA22`, `03:802C`, `04:F202`, `0E:DDC6`; IRQ `00:F3E5`,
`02:EA72`, `03:8079`, `04:F240`, `0E:DE04`. Each NMI does the same frame work for its program (section 7.1).

## 6. Module map and call graph

```
                         power on (any bank) --FFC0 stub--> 00:E8D2 Reset
                                                                |
                         +--------------------------------------+
                         v
   0E title  <--CallTitle(0400)--  00 boot  --> NewGame E944 / ContinueGame D1C6
                                                    |
                                                    v
   +---------------------------- 00 FieldLoop E9B5 (every frame) -----------------------------+
   |   joypad -> walk / scroll ----------FC90..FCEA----------> 03 scroll drawing               |
   |   MapObjects D97A: door -> TakeDoor DC4C --FE20/FE58--> 02 map entry/arrival A128/A2FB    |
   |                    shop ---------------- 0400 ---------> 0E shop 97E1                     |
   |                    talk / scripts RunScript 889C --FD08/FD4C--> 03 dialogue, option box   |
   |   Start -> F4D0 ------------------------ 0400 ---------> 0E field menu A615 (items, save) |
   |   EncounterStep DE11 -> F3E8 ----------- 0400 ---------> 04 battle BFAF                    |
   +-------------------------------------------------------------------------------------------+
         every frame, from each program's NMI:  FC18 sound / FC5C joypad / FC6A, FC44, FC00 actors  -> 03
         sound effects:  04 (hits, spells, escape, level up), 0E (shop, weapon level up) --FEDE--> 03:9CFE
         data reads:  0100-0150 stubs -> map banks 10-2F/36-3F, text 07/0A-0D/0F, scripts 00/02, animations 01
```

Programs and what they own:

| Program | Owns | Main data it reads |
|---|---|---|
| 00 field | boot, field loop, movement and collision (`87D4`), map objects, field scripts (`8919`), random encounters, saves (`D1C6`, `D3EC`), new game (`D452`, `D4F8`) | 01 records/objects, map banks, 05 headers, dialogue via 03 |
| 02 field module | map entry/arrival, a second script set and interpreter, some story triggers (`FF33/FF44/FF5E` play songs) | same as 00 |
| 03 services | sound driver (`9D14-AE..`, songs `B8A1`, effects `B142`), joypad, dialogue engine (`9147`, `9262`), portraits, option box, banner, actor sprites, scrolling | 07/0A-0D/0F text and font, 35 portraits |
| 04 battle | battle loop, damage, AI, rewards, level up, drops, battle menus, animation scripts | 05 tables, 06 text, 33/34 enemy graphics, 05 battle screen, 01 animation scripts, 09 helper |
| 0E title/menus | title, field menu, equipment, items, materia/spell screens, shops, weapon/spell level-up, menu save (`D6D7`) | 05 prices and stats, 06 text, 08-09 glyphs |

## 7. What runs each frame

### 7.1 NMI (bank 00 version, `00:F392`; the others match)
1. OAM DMA from `0200`.
2. Flush the VRAM queue at `0700` (`F20A`).
3. Write PPUCTRL / PPUMASK / scroll from their shadows.
4. Sound update (`FC18` -> `03:9D14`).
5. Actor animation timer (`FC6A` -> `03:8364`), read joypad (`FC5C` -> `03:80FE`).
6. Unless `$83` / `$7B` say otherwise: rebuild OAM from the actor page (`FC44` -> `03:814A`), then `FC00` -> `03:8405`.
7. Frame counter `$4B/$4C` += 1, clear `$2E` (releases `WaitNMI`), `INC $BA` (stirs the RNG seed).

Because the sound driver runs inside the NMI, its cost moves the main loop's timing; a frame whose work overruns
becomes a lag frame (see fix 22's notes in `REVERSE.md`).

### 7.2 Field loop (`00:E9B5`)
```
WaitNMI (EA36)                          wait for the NMI to clear $2E
F550: d-pad -> walk (8003 / 8122 / 825A / 8380: actor in 0300, scroll, collision 87D4);
      B held = double speed; carry = moved. No d-pad: $20 = buttons >> 4 (A B Select Start -> bits 3-0)
E9D1: (only if not moved) Start -> field menu F4D0; A -> $55 = FF (look / talk); carry = A or Start
    only when F550 or E9D1 set carry:
9BEB: per-map code by map id ($89, table 9C11; maps 80+ none)
MapObjects D97A: what is at the player's cell (door / shop / inn / talk / chest)
EncounterStep DE11: countdown 602C per step; at 0 -> $7E = FF -> battle
```
With no button down the loop only waits for the next frame.
A door (`DC4C`) never returns: it fades out, loads the next map (`EF60`, `6800` upload, `02:A128`), fades in,
runs `02:A2FB`, resets the stack and jumps back to `FieldLoop`.

### 7.3 Battle (`04:BFAF`)
```
set up formation ($52 scripted / EDC2 random), song 6 or 7
round loop C0BD:
   clear action slots 6F97 -> party commands C0D2 -> enemy actions C9AD
   -> sort by speed CA51 -> execute D0A1 (attack, magic + animation A060, item, run) -> redraw
   until all enemies dead (song 8, rewards E6A9, level up E8B8, drops EB04) or party dead or escaped
return through F249; bank 00 (F404): $0610 = 0 means the party lost -> JMP Reset (back to the title)
```

### 7.4 Title and menus (bank 0E)
Title (`96FC`) plays song 1 and returns the choice (`$EA`) to bank 00. The field menu (`A615`) returns to `00:F4F4`,
which re-uploads the map (`6800`) and, if the menu asked for it (`6F1A` = FF, e.g. a key item used), runs field script
`6F1B` (`00:F51A`).

## 8. Data flow

```
 save copies 7000-7FFF --ContinueGame D1C6--> game state 6000-64FF + actor page 0300 --menu Save 0E:D6D7--> 3 copies
                                                   |
 map record 01:8002[map] -> header bank:8000[index] -> 0770 header -> 6800 upload -> PPU (CHR, nametables, palettes)
                                                   |                 objects 01:w[8000][map] -> MapObjects
 scripts 00:CC51/CD51/CE51 (02:D701/D801/D8FF) -> RunScript -> flags 6000, gil, items, messages (03) , songs (03)
                                                   |
 random battle: area/map -> 05 level and group tables -> formation -> 05 combatant / equipment / weapon / spell tables
                -> battle -> exp, gil, drops, levels back into 6000-64FF
```

- **Text:** dialogue set `$56` + id -> `03:9242` (bank, group) -> `bank:8000[group]` -> string; drawn by the bank 03
  engine with font `0F:8000`. Menu text: `06:8000[group][id]`, two-byte glyphs from banks 08-09.
- **Graphics:** maps from banks 10-2F/36-3F (raw tiles and 1 KB nametables); enemies 33/34; portraits 35; full
  screens (title, battle) from bank 05 (`04:F268`).
- **Sound:** songs and effects are all in bank 03; nothing else in the ROM holds sound data.

## 9. Shared data regions (who reads and writes what)

| Region | Written by | Read by |
|---|---|---|
| `6000-64FF` state | 00 (field, scripts, saves), 04 (battle results), 0E (menus, shops) | everyone |
| `0300` actors | 00 (movement, scripts), 02 (map entry) | 03 (OAM build, drawing), saves |
| `0700` VRAM queue | all programs | NMI |
| `0200` OAM | 03 (`814A`), 04 (battle sprites) | NMI DMA |
| `6E00-6EFF` sound | 03 only | 03 |
| `6F00-6FFF` | sound commands (`6F00`, `6F10`, `6F15`), battle (`6F4F-6FDA`), menus/shops (`6F18`, `6F42`) | the same program |
| `0100-015F` stubs | 00 at boot; 02/04 patch home-bank bytes | everyone |
| `$4F`, `$3F`, `$40/$41` | bank switching | stubs, veneers |

## 10. How sure this is

- **Checked by running:** boot, title, Continue, field walking, doors, scripts, battles, shops, menu Save, the sound
  driver (tools/emu and Nestopia; see `REVERSE.md` per section).
- **Read from the code only:** the roles of `03:8405` and `03:8364` (counters, not traced further), bank 02's
  per-map dispatch in `A128`/`A2FB`, bank 32 being unused, what each map's `9BEB` handler does.
- Tools that produced this: `tools/list_veneers.py` (far-call page), `tools/survey_banks.py` (bank roles),
  `tools/trace_song_callers.py`, plus the per-subsystem tools listed in `REVERSE.md`.
