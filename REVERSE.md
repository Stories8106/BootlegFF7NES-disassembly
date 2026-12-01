# FF7 Demake V1.40 (NES) — Reverse Engineering Notes

## Binary Identification

| Field | Value |
|-------|-------|
| File | `rom/ff7_demake.nes` (2,097,168 bytes) |
| SHA-256 | cee9f01cbc9f4422cff328b4794c5540fa93765f2d18355f71b272335215dbb4 |
| Format | iNES 1.0, header `4E 45 53 1A 80 00 33 A0` |
| Mapper | 163 (Nanjing); vertical mirroring, battery WRAM |
| PRG / CHR | 2 MB (64 x 32 KB) / CHR-RAM |
| CPU | 6502 (2A03) |
| Boot vector | FFC0 in normal banks -> stub at 0400 -> 00:E8D2 (banks 05,06,09-0C use FFB0) |
| Compression | none: text is plain ASCII, maps are raw 1 KB nametables + 64-byte attribute blocks, CHR is raw 2bpp (see Maps) |

## Memory Map

| Address | Purpose |
|---------|---------|
| 0000-00FF | zero page (see labels.csv) |
| 0100-015F | far-read stubs sharing the stack page |
| 0200 | OAM shadow |
| 0400 | RAM bank-switch trampolines |
| 06D0/06E0/06F0 | SetBankA / SetBank from 80:50 / SetBank0 |
| 0700 | VRAM queue: [count], then len+dir(bit7=vertical), hi, lo, bytes |
| 0770-07FF | loaded map header |
| 5000 / 5200 | PRG bank low nibble / high bits; 5000 bit 7 = CHR split at line 128 |
| 5300 / 5100 | mode (=04) / protection (=00), written by boot stub |
| 6000-7FFF | WRAM; 6800-6DFF holds code copied from 01:F800 |

## Data-Range Map

| Bank | Classification | Evidence |
|------|----------------|----------|
| 00 | main/field program | reset, field loop, own vectors |
| 01 | map object records at 8000 (partial); F800-FDFF = code copied to WRAM; rest unclassified | 00:F140 |
| 02 | second field program module | own vectors, runs during map load |
| 03 | sound driver + its 31 songs (B8A1-FBFF); also joypad, dialogue engine, actors | Sound section |
| 04 | battle program | executing at first battle |
| 05 | map headers (starting map) | pointer table at 8000 (four u16 selected by map bits 6-7) |
| 06 | menu/item/name text, 11 groups | Menu text section |
| 07 | dialogue (ASCII) | 07:820A; see Dialogue section |
| 08, 09 | unclassified; 09:F000 is called by battle | 04:FF33 |
| 0A-0D | dialogue | Dialogue section |
| 0F | font 8000-87FF+, dialogue from 9001 | Dialogue section |
| 0E | title/menu program | own vectors, title screen |
| 10-3F | mostly data | 13 dialogue, 35 portraits, 34 read by battle; 30-31 empty except stub. (An early note said sound reads 13/33/35: wrong, the driver reads only bank 03) |

## Key Findings

### Architecture
- Every bank ends with a boot stub that waits 10 vblanks, copies a routine to 0400, selects bank 00 and jumps through FFFC.
- FC00-FEEB page in banks 00,02,04,0E: same-offset far-call veneers. `LDA #$03 / STA $5000` switches to bank 03,
  whose matching bytes `JSR FCxx ; LDA #bank ; STA $5000 ; RTS` route the call and restore.
- Cross-program calls: 00 -> 04 (battle) at 8003, 00 -> 0E (title) at 8009, via 0400 stubs. Current bank kept in $4F.
- Main flow: Reset E8D2 -> title (0E) -> $EA=0 ? NewGame E944 : ContinueGame D1C6 -> FieldLoop E9B5.
- NMI (00:F392): OAM DMA, VRAM queue, PPUCTRL/MASK/scroll shadows, sound, frame counter, clear $2E.

### Data Structures
- Save: see Save format below.
- Map header: see Maps below.

### Save format (tools/save_format.py decodes and edits; check_save.py 14/14 in Nestopia on both ROMs, check_save_emu.py in tools/emu)
- Live state is 6000-64FF plus the 0300 actor page. The menu Save (0E:D6D7) writes three identical copies; Continue (00:D1C6) loads the first valid one, then rewrites all three (00:D1EF). They are backups, not player slots.
- Copy n: 6000-62FF -> 6500/7300/7900; 6300-64FF + 0300 page -> 7000/7600/7C00; 13 info bytes -> 7F00/10/20; checksum + AA 55 A5 5A -> 7F30/40/50.
- Checksum 00:D3EC / 0E:D7FD: 8-bit add with end-around carry over both 768-byte blocks, then 16 info bytes where CPY #10 drops the carry after each add. Info bytes 13-15 are never written but are summed.
- Info: 07FB-07FF (return point for door modes 1/2, which no door uses), $89 map, $17 screen, 1D/1E scroll, 1C, 86/87 map banks, 8A.
- Field list with addresses: FIELDS in save_format.py (flags, chests, gil, party, stats, inventories, key items 623A = item ids 12-1F, weapons 623C+ (bit 7 = owned, not equipped), materia, spells). 6479-64B8 is menu scratch, 64B9-64FF unused.
  6020/6021 scene counters, 6022 travel mode and 6023-602B vehicle positions are named from code use only.
- Battle scratch: 09:F000/F128 and Phoenix used 7000-7007, inside copy 1, so every battle made copy 1 invalid (confirmed: check_save_battle.py). Fix 11 moves it to 7FE0-7FE7.
- 09:F128 calls a routine at 7FF0 that only 09:F000 (a party action) installs. Battery RAM without it crashes if an enemy acts first. Cloud (speed 43) always outruns the first guards (10), so normal play is safe; edited saves must include the 16 bytes (tools/late_game.py).
- Gil: selling and battle wins add without a clamp (0E:9A66, A0C9; 04:E76B); displays cut the last digits (6 in shops, 7 in the menu).
- Late-game checks on both ROMs: check_late_ending/battle/world/scenes.py. NPC actors are saved in the 0300 page, so a map entered by Continue has only the actors the save holds.
- New game stats: 00:D4F8, 7 x 8 (level, helmet, armor, arm, accessory, weapon, materia, spells known).
- Ph5 memory check (tools/check_state.py, report out/check_state.txt; 52/52 in Nestopia): New Game -> 144 bytes predicted from the tables (D4F8, spells + PP 946D, items/gil E944, max HP) all match, nothing else set but menu scratch.
  Menus read off the frame (tools/screen_text.py, digit shapes taken from the Gil line): main menu level/HP/max HP x3 + gil; Status x3 level, HP, max HP, exp, exp to next (05 table), weapon level + power, materia level, Str..Agl;
  Magic spell level, power, PP / max PP; Item counts 1-17. Actions, each changing only its own fields: Potion x2, Hero Drink, Equip helmet, Party swap, shop Potion, walking (countdown armed from DE58, -1 per step),
  battle with Fight (exp = total/3 each, gil = total/5, weapon use of the three equipped weapons), battle with Magic (PP -1, spell use +1, materia exp +1), chest (one bit), Battery script (gil -300, key item, flag 4C), menu Save (copies = live).
  Not exercised: vehicle 6022-602B, scene counters 6020/6021, level-ups (materia/spell/character), weapons bit 7, armor/arm/accessory slots (same code path as helmet).
- Field max HP (00:D530, New Game only) = base*lv/50 (+1 from 100) + 15 + lv + 15 + equipment HP; battle level-up (04:E97B) = base*lv/50 + 5 + lv + 5 + equipment + 5*bonus_hp.
  So a new character starts 20 max HP above the level-up formula and the first level-up gains 20 less than later ones (never a loss). Menu equip (0E:C625) only swaps the HP bonus.
- Status screen stats (0E:AFEE) add 10 where battle (04:AE7E) adds 5: every Str/Vit/Int/Spr/Agl on screen is 5 higher than the value battle uses. Display only; left alone.
- Encounter countdown 602C: DEC at 00:87D0 after each 16-px step, also in towns (0 -> FF there, harmless: 00:E200 blocks battles; armed flag 602D stays 0 so it re-arms on the world map).

### Maps (tools/decode_maps.py -> gfx/maps; check_maps.py: 441 of 441 screens match Nestopia under 1.5%, the other 20 tested world screens are all animated sea)
- Bank 01: w[8002] = 8014 map records, 166 x 8 (00-A5): [0] $50 and [1] $51 = bank (low 6 bits) + header index (top 2); [2] start screen. Header = bank:w[8000+2*index]. Room sets (5B-A3) share a header; [2] = room.
- Header (00:EF6F): 14 bytes to 0770: w, h, screen, scroll x/y, count (>= 2 = one palette + CHR page per room), ?, world flag (map 00: 16x16), collision ptr, actor list ptr (10 bytes each, FF), OBJ CHR ptr.
  Then 2wh nametable ptrs (0780), 2wh attribute ptrs (07A8), OBJ palette ptr (07D0), BG palette ptrs (07D2), BG CHR ptrs (07E6; rooms reload them, and read CHR, from the $51 bank).
- Upload 01:F800 (WRAM 6800): 4 KB BG to 0000, 4 KB OBJ to 1000, then 01:FB71 over CHR 0A60 (window tiles A6-AF) on all but the world map. Raw tiles, 1024-byte nametables, raw palettes.
- World: nametable = bank 37+screen/32, w[8000+2*(screen%32)]; attributes w[07A8[0]+2*screen] in bank 36; collision in bank 3F.
- Animated tiles 0-3 (00:E603): map type 00:E748 (02:E217 copy), data 01:F100 -> 0500, 8 steps of 30 frames. Types: 00 02 0B 0C 17 2F 33 34 46 55.
  **BUG (00:F574; fix 12)**: the Continue path (E269/F56B) reads bank 0F (dialogue text) instead of 01 on every map but 00; the door path (02:A4C2) always reads 01. Real save + Continue in the sewer shows black garbage water; with F574 = 01 the buffer equals the door entry (check_water_continue.py, Nestopia). Patched ROM: all ten animated maps right after Continue (check_water_emu.py 10/10; original 1/10).
- Collision: nibble per 16x16 cell (even x = high), stride 8w. 00:87EF[5*kind + 6022]: mode 0 foot 1-3,6; 1 same, no encounters (dismount A); 2 and 4 water 4-5; 3 1,2,5,6. Kind 2 draws the lower half of the sprite behind the background, kind 3 all of it (8812 -> actor byte 3, 03:8332). Maps 13 22 23 50 52 have junk in their top rows (behind walls).
- Position test for doors, shops, inns: exact cell (00:DBDB, DE60, DF24). Coordinates outside the map = record used only by scripts (op 05).
  Types 3 and F have no position: byte 6 = actor index (00:EF24), byte 7 = mode / item.
- check_doors.py --vehicles: 165 of 166 maps connect (3D by a script door in 00:CA). A5 (white screen, doors to 59 and 01) has no way in. Reached shops, inns, chests and NPCs all stand where a player can use them; 19 talk records belong to actors parked off-screen until a script moves them, or to actor FF.
  Map 12 has 5 door records inside walls (13, 13, 50, 50, 51): cut routes. Map 28 record 2 sits on an unconnected floor. Map 84 record 2 is a talk record with type 0 (line 7:20 never shows; actor 2 is reused in the date scene). Map A3 list pointer is 10 bytes early: harmless junk first record.
- World areas (check_areas.py, check_area_battles.py): battles in 17, 37 and 67 on both ROMs, so fix 7 matters there: original levels 2, 34, 181, 206 / 2, 39, 217 / 114-240; patched 124-150 / 123-165 / 112. 17 is all sea (boat only); 37 = a 57-cell islet plus sea; 67 = around Bone Village (map 43 door).

### Sprites (tools/extract_sprites.py -> gfx/enemies, enemies_sheet, field_sprites, battle_party, battle_screen; check_sprites.py: 51 actors and 18 enemy kinds pixel-exact in tools/emu)
- Enemies 8-99: bank 34 (id < 35h) or 33 (id - 35h), ptr w[8000+2i]: rows, cols, tiles (hi*16+lo), offsets to CHR, attributes (bit 0 of a 2-bit field per 16x16), palette (8), tile map. All of byte 2's tiles are uploaded (04:96D3), drawn or not. Enemy 0E (Lugia2009) uses 00's record; 34:8E6B is an unreferenced record (EnemyGfxUnused).
- Party in battle: 04:9234[char], 12 sprites (4x3) per pose at F510 = 0, 18, 30 (ready, attack, down), tiles from the battle screen page.
- Full screens: bank 05 w[8000] -> 8 bytes each (OBJ CHR, BG CHR, nametable, 32-byte palette), 04:F268. 5 = battle. There is one battle screen for the whole game, no backgrounds per place.
- Field actor: bytes 8-9 -> 8-byte frames (4 tiles TL TR BL BR: tile, attribute) by byte 1 (03:8212), drawn 2 px above its position. 1348 actors, 382 distinct looks.

### NPC walking (bank 03 NpcWalkTick, every field frame; seen in tools/emu with tools/watch_calls.py, map 09 townspeople walk)
- A 19-frame cycle: phase $45 counts 0-18, then $74 (cycle count) goes up, wrapping at 50 (NpcWalkPhase).
- Phase 0 (NpcPickWalkers): flag 20 (walking) is cleared on every actor of the 0300 page. An actor walks this cycle when
  its walk kind (byte 0 bits 0-4) is below 7, its schedule n (byte 2 low nibble, 0 = never) lists the cycle (16
  cycle numbers per schedule at 03:8928, NpcOnSchedule), and it is on screen (NpcOnScreen). Bit 7 of byte 2 makes
  an actor walk without a schedule (03:843E).
- Phase 1 (NpcFaceStep) by kind: 0 NpcFaceHome (back toward the start position in the map's actor list, 077A, when
  farther than the range in byte 2 bits 4-6), 1 PacerTurnH and 2 PacerTurnV (turn, then NpcFaceHome), 3
  NpcTurnInPlace (turns, never steps; seen on maps 0C and 34).
- Phase 2 (NpcCheckAhead): the cell ahead must be free (NpcFreeLeft/Right/Up/Down read the map collision nibble);
  a kind 0 walker that is blocked turns clockwise instead (WandererCheckAhead).
- Phases 3-18 (NpcStepFrames, NpcStepPixel): one pixel a frame, 16 in all, by the pose table at 03:8545; walk poses
  at phases 3 and 11, the standing pose and flag 20 cleared at phase 18 (NpcWalkPose).
- Probable bug, read from the code only (no kind 1 or 2 walker exists: 166 map actor lists, 45,018 bot states): PacerCheckH and PacerCheckV
  compare byte 0 (flags and kind, 21/22 while walking) where WandererCheckAhead compares byte 1 (the pose), so
  their poses never match and blocked pacers are not turned around. No map actor list (166 maps) has a kind 1 or 2
  actor, so the bug may never show.

### Dialogue (layout verified against tools/emu: 17 strings, all 16 sets)
- Lookup 03:9262: set number in $56 -> 03:9242 gives (bank, group); bank:8000 + group*2 -> table; table + id*2 -> string.
- 16 sets, 3009 usable ids. Table entries below 8000 (0000 or ASCII `30 30`) are unused. `30` runs between strings are padding.
- 7,A,B,C,D,F hold text. 0F also holds the font at 8000 + char*16 (8 bytes, stored inverted).

| Byte | Meaning |
|------|---------|
| 00-0D | end of string (0A in practice) |
| 40 nn | first byte only: portrait nn-30 (bank 35 pointer table; no bounds check). Elsewhere 40 is a plain char |
| 5C | newline: cursor rounds up to next row minus 2, then draws a blank cell |
| 5F / 60 | ellipsis glyph / Roman numeral glyph (RedX` = Red XIII) |
| 20-7F | one half-width cell |
| B0-FF xx | two-byte full-width glyph, original engine; not used by any indexed string |

- Cursor $42 = row*20+col; 19 visible columns (col 19 skips to the next row), hard wrap, no word wrap.
  At $42 >= 4F it waits for A/B (03:91FA), then starts a new page.
- 03:D8B0 and 03:D910 look like demake patches to an older engine (NOP padding; inference).
- Unreferenced: about 300-420 bytes per bank outside 0F's font, mostly padding; a few orphan strings (07:9A52, 0F:FE61, 0D:FEAE).
- Two-option box 03:9B08 (far entry FD4C; $D9 = portrait id or FF): exactly 16 cells per option (32 bytes, no terminator), rows at cursor 02 and 16.
- Banner 03:9C8A (far entry FDDC; caller 02:A5EE, set 15): one row, at most 11 cells, ends at <=0D.
- 03:98E0 is a leftover menu reader: reachable only through FD94, which no program bank calls (static xref).
- Output: `python3 tools/decode_dialogue.py --out out/dialogue.tsv` (out/ is git-ignored).

### Portraits (bank 35) - 7 ids verified in tools/emu (CHR bytes + OAM palettes)
- ptr table 8000[id]; record = 4 OBJ palette numbers (one per row) + 16 tiles 2bpp row-major, uploaded to CHR 1F00.
- ids 1-36 and 61-70 are portraits (0 is a placeholder pointing into the pointer table); 37-59 hold other records. Names in out/portraits.tsv come from speaker prefixes (often a single vote).
- gfx/portraits.png uses the OBJ palette loaded on the first field map; other maps may differ.

### Menu text (bank 06) - static only
- 8000[group] (11 groups) -> table[id] -> string; ONLY 0D terminates. Readers 04:8B09, 04:8EFB, 0E:8B18, 0E:8F0A ($6A group, $69 id).
- 0 commands/UI, 1-4 the four equipment slots (slot use from CF20/EC16; slot names unknown), 5 weapons (AF14), 6 materia, 7 spells, 8 items, 9 item descriptions, 10 enemy/party names (labels are inferred from contents).
- Icons (one cell, 0F font): 7B helmet (group 1), 7C / 7D the two body-armor kinds (group 2: ids 1-74 / 75-128), 7E arm (3), 7F accessory (4), weapons (5) by character: 80 Cloud, 81 Barret, 82 Tifa, 83 Aeris, 84 Red XIII, 85 Cait Sith, 86 Cid; 94 is on one weapon only; 87 materia (6). So `{ | } ~` at the start of a name is an icon.
- Two-byte glyphs (hi B0+): n=(hi-B0)*94+lo-A1; bank 8+n/1024, address 8000+((n%1024)&~1)*32 (+8 if odd), four 8-byte tiles at stride 16 (04:8BD9, 8CA3). C0AF-B5 fire, water, bolt, wind, earth, holy, ice (spell prefixes); C0B7-BA PLATE, MAIL, LEATHER, CLOTH; C0BB-C2 Fight, Magic, Item, Run. `tools/render_glyphs.py` -> gfx/menu_glyphs.png.

### Field scripts (banks 00 and 02, same opcode set)
- Opcode tables 00:8919 / 02:8C69, 64 opcodes (00-3F) plus FE=call, FF=end. Script pointer $A7/$A8.
- Script id -> table: 00:CC51 (00-7F), CD51 (80-FF), event table CE51; 02: D701, D801, D8FF.
- Message opcodes: 04 set id.. FF | 1A set id portrait (option box, YES continues) | 23 set id target portrait (else goto) |
  28 flag set count first alt (once, then alt) | 29 set first count. 02 requires flag set, 03 requires flag clear, 06/07 set/clear flag
  (flags at $6000, 1-based bits, 00:D100/D120/D136).
- Lengths in tools/decode_scripts.py. 635 scripts, 2 decode badly because demake code was written over their FF terminator (dispatch is ASL, so bit 7 of an opcode is dropped):
  - **00 event 17** (D0A1; pointer CE7F; run by map 61, 00:9AE4): after its text, A4 89 C0 22 = op 24 takes 2,277,513 gil (clamps to 0), then C0 = op 40, past the table, jumps to 01A0.
    Needs flag 2C set, 49 clear, A pressed facing actor 2 (Aeris's mother). CONFIRMED crash with real button input in Nestopia on map 61 (flags and arrival set by hand); control runs with 2C clear are fine.
    Also reached in normal play (Ph6 bot, no edits to flags): the morning after the night in Aeris's house, talking to her mother at the table took all gil (34953 -> 0) and left the script pointer at D0B2; Cloud could no longer move.
  - **00 script CD** (BF60; runs on map 3B, 00:999F, flag B4 set, B5 clear): at BF93 A5 = op 25, tests equipment bit 97 (id A8-11) and, if clear, runs script C9, which stops at its REQUIRE_CLEAR B2 if that cave scene was already seen.
    Ended cleanly in both emulators from BF93 with the bit clear. If the bit is set, it continues into more code bytes (not run).
- Op 05 (00:8A7D): operand = record index in the current map object list; takes that door. It normally never returns (DDA3: LDX #FF, TXS, JMP FieldLoop). Only E1EC can refuse (map 0, 6022 >= 2), and then it advances 1, into its own operand (latent). Script 02:6E has unreachable bytes after it.
- Script oddities: 00:3E (MSG_RANGE 04 01 FF) has no caller; 00:77 ends in three ops 1C missing their third byte, so it stops at REQUIRE_CLEAR 1C and the actors of the last two are not handled (effect unseen); ending script 00:FF asks for 12 messages at CC4A but only 9 exist (13:165-173): Nestopia shows three blank boxes; pointers 3030 read PPU registers, so hardware may differ.
- Map objects: bank 01, w[8000] -> table[$89] -> 10-byte records, FF ends (00:D97A). Low nibble of byte 0 = type, high nibble = facing (F any); bytes 6-9 = position (x16, y16) for doors, shops, inns:
  0 door (DBDB): [1] map, [2] x | mode $8A, [3] y | direction+1, [4] -> $17 when 0775 < 2, [5] scroll $A3/$A4; 1 shop (DE60): [1] kind -> 6F18, [2] set, [3] greeting, [4] goodbye;
  2 inn (DF24): fixed 100 gil, set 14 msgs 4C/4E/47/4D, restores HP (E033) and spell PP (E042); 3 talk: [8] set, [7]=0 msg [9]; [7]=2 range [2]..[3]; else flag [2]->[3], flag [4]->[5], else [9]; F pickup: item [7], msg [7]+50. [6] = the actor that is the chest (map 17: records 03/04/05 are actors 3-5, seen in Ph6); chests are solid, so they can block a walkway.
- Opcodes 0D = require A pressed this frame ($55), 10 = require facing actor n (and turns it), 21/24 = give/take gil (3 bytes).
- Op 01 (00:8999) = position trigger, the usual first test of a map-handler script: [1] facing (low nibble compared with F2BD[$0301]: 8 up, 5 down, B left, 2 right, F any, checked in Nestopia; high nibble flags; earlier noted here as joypad bits, wrongly), [2]:[3] x and [4]:[5] y in whole-map pixels (high byte first, FF = any), [6] extra cells (x high nibble, y low nibble). Map handlers 00:9BEB (tables 9C11 for maps 00-7F, 9D11 for 80-FF) and 02:A2FE (bank 2: A326 / A426; LDA #id + JSR A4B6 script, A4BA event, bank 2 script tables) both run their scripts every field frame with LDA #id / JSR 9F7D (script) or 9F81 (event), so a scene starts when the player stands there facing that way; REQUIRE ops before op 01 gate it on flags.
- Op 10 (00:8C54) REQUIRE_FACING n: 8C63 copies actor n's x/y (0300 record bytes 4-7) to $9E-$A1, moves that point 16 px
  against the player's facing (F2BD[$0301], pose -> facing: 02 right, 05 down, 08 up, 0B left) and 8EEF/8F0A compare it with the player's
  0304/0306 + scroll $18/$1A. So the player record is on screen and every other actor record is in whole-map pixels.
- Corneo's mansion (Wall Market, Ph6 run): 6B bank 2 script 45 (39 set, 3A clear: Corneo picks a girl) ends in door 0 -> 6D;
  6D bank 2 script 47 sets 3B (Scotch: "We've got guests"); 6D bank 0 script 33 (A facing actor 5, no flag, repeatable)
  is the basement fight, battles 09 and 0A; 31/32 are lines for actors 6/7. Leave by the door to 16, enter 6C: bank 2
  script 49 (3B set, 3C clear) sets 3C, battle 0B, door 0 -> 6B; 6B bank 2 script 4B (3C set, 3D clear) sets 3D, the
  interrogation (Heidegger, the Sector 7 plate), door 1 -> 27 (the trap door). The bot played this chain in order.
- Sewer (map 17, after 27): bank 2 script 4F (3E set, 3F clear) is Tifa and Aeris rejoining; bank 0 script 80 (7A clear) is a
  position trigger at (1,3), next to the door to 18: sets 7A, boss battle 12. Its three chests stand in the walkways at (13,13),
  (35,13) and (24,22); routes exist around them.
- Pillar (map 19, Sector 7; 16 x 165 cells, one long room): floors joined by doors to map 19 itself (stairs): (12,2)-(12,40),
  (13,40)-(12,2), (3,32)-(2,70), (3,70)-(3,32), (8,62)-(7,100), (8,100)-(8,62), (8,92)-(7,129), (8,129)-(8,92). Each works
  only when stepped on in the directions of its high nibble, and you land on the next stair's cell. Bank 0 script 39 (44
  clear, (8,12)) blocks the way back to 09 ("Barret!? This isn't good!", one step back up); 35/37 (41 set) are the wounded
  on the floors (flags 42/43); 3A (41 set, 45 clear) at the (8,92) stair, facing up, sets 45; 3B (any flags, (9-10,94))
  takes script-only door 1. At the top the run set 44 and 46 and left for map 12.
- Elmyra's house after the pillar (map 61 downstairs, 66 upstairs; one door each way, the stairs at 66 (4,77)): entering 61
  sets 48; 66 bank 2 script 5A (48 set, 49 clear) sets 49, Barret and Marlene ("Daddy, don't cry"). Then 66 bank 0 script 81
  (49 set, 4A clear) at the middle room's doorway (7,83) facing up: "I shouldn't disturb them", one step back. Back
  downstairs, 61 bank 2 script 5C (49 set, 4A clear, no trigger) sets 4A, Barret joins ("I'm going with you"). Next, in
  map 11, flag 4B is set (Tifa: "How do we get to the..."); bank 0 script 84 (4B set, 4C clear, A) sells something for 300
  gil and sets 4C.
- The wire (map 1A, one 115-cell column; Sector 6 -> Shinra HQ): bank 2 script 5F (4B set, 4D clear) sets 4D; bank 0
  script 3C (4D set, 4E clear) at the top, (7,7): "we'd need a battery here", sets 4E. The Battery is the 67 shop man (84,
  sets 4C). Script 3D (4F clear, (7,7)) arms op 1E: the player must use the Battery from the field menu there (Start, Item,
  A, Right to the Key tab, A, A), which runs script 7B (sets 4F). Next, map 1B bank 2 script 60 (4E set, 50 clear) sets 50
  and 51. The only op 1E in the game, so the only place a key item is used from the menu.
- Shinra HQ floor 68 (map 25; the run reached it from 1B via 1D, 1C, 1E-24): bank 0 scripts 6E/87 (6F clear) are keycard
  doors: op 25 1D (needs key item 1D, the 68F Card) then "Used keycard", sets 6F; 6F/89 (6F clear) push Cloud back from
  the others. The card comes from a scientist, script 6D (A, facing actor 4 at (9,14)): "Please don't kill me... here, this
  is the keycard to the 68th", gives 1D. Map 24 has two stairs up to 25: (21,13) lands at (19,16) on the locked side,
  (10,4) lands at (4,4) next to the scientist. Floor 65 (map 22) has a door at (23,12) the collision data shows as open.
- Shinra HQ stairwell (map 1C, one screen for every floor; doors 0-1 lead to 1C itself, 2 to 1D, 3 to 1B): bank 0 script 42
  at (11,2) facing up (op 2D, door 1) climbs a floor; 40 at (3,3) (op 2E, door 0) goes down one; 41 at (11,2) (op 2C 3B, door
  2) goes on to 1D at floor 59; E02 at (3,3) (51 set; op 2C 01, door 3) goes out to 1B at the bottom. Op 2C (00:9222)
  continues only if $6021 = its byte, 2D (9231) INC $6021, 2E (9239) DEC $6021: $6021 is the stairwell floor. Map 1D's E03
  at (3,32) (op 3D 3B) goes back down into the stairwell at floor 59. The bot climbs it in 59 x 453 frames.
- Shinra HQ floors 61-68 (maps 1E-25), from the handler tables: 1E (61F) bank 0 45 keycard door (sets 58); 1F (62F) Mayor
  Domino's office: 48 (62F Card, 59), 49 Domino (A facing actor 3, 5A), 4B/4C/4D read books ("Shinra's World Domination
  Plan", the mayor's diary; 5B, 5C, 5D), 4E his yes/no question (5D set) -> 4F "Got 64F Card. Got 65F Card." (5E); 22 (65F):
  5A keycard door at (23,13) (sets 62), 5C/5E/60/62/64/66 switches (A facing actors 3, 5-9: "*Click* ... I heard something
  open", 66F Card); 23 (66F): 8A keycard door (7B), 68 at (15,22-26) (6A clear) overhears the executive meeting, sets 6A;
  24 (67F): bank 2 85 (6A set) sets 6C, which unlocks 6A/6B ("Locked!"), 69 (6A set) is Hojo's specimen scene (6B); 25
  (68F) as above. The Ph6 run reached 68F with only 56, 57, 65, 66 of these set: it walked past 62F-66F without the
  cards, so the 67F/68F stall comes from 6A, not from the stairs.
- Details found while teaching the bot these floors (all checked in Nestopia):
  61F: script 45's trigger is at (31,31), outside the 32 x 30 map, and many scripts park actors at x/y 01F0: an off-map
  "disabled" position, so the 61F keycard door never runs (58 stays clear) and its push-back 85 (op 2F 00) lets you walk
  through when you keep moving. The 62F Card comes from actor 6, a guard who wanders, via the SECOND answer of script 47's
  yes/no ("...." rather than "Where's Aeris?"; YESNO_GOTO 04 3D 48 jumps to 48 for the second choice). 62F: Domino's
  password (script 4E) is also the second answer (BEST, not MAKO). 65F: op 33 X Y (00:92D5) = if flag X is clear run
  script Y, else continue. Six switches (actors 3, 5-9; scripts 5C-66) each toggle a flag (66, 65, 64, 68, 63, 67) and
  hide or re-place a barrier actor (4 at (3,9), 10 at (28,9), 12 at (4,25), 13 at (10,9)); switch 3 at (3,6), behind
  barrier 4, gives the 66F Card (sets 69). The bot solved it by trying every reachable switch after each flag change
  (44k frames).
- A text box on screen: its side border tiles, one byte repeated in column 2 and the same byte bit-mirrored in column 29,
  three rows running (0F/F0 on map 22, 6F/F6 for 61F's guard: screen_text cells). The script pointer $A7 can't tell
  when a script is over: at rest it sits after whichever test failed. 64F (map 21): talking to actor 3 moves Cloud across
  the room (the bot then went up to 65F right after talking to actors 4 and 5; whether they are needed is not checked).
- Vehicle $6022 (0 on foot, 1 chocobo: no step countdown 00:87C9, so no random battles). Op 37 X (00:9316 -> F590, bank 2
  02:9666) sets it; op 38 X (00:9322) = require $6022 == X; op 39 (00:9331) saves the vehicle's position ($6023 + 3*(X-2)).
  Map 00 E1EC drops a vehicle below 2 when leaving the world map. Op 13 BATTLE F I N (00:8ED5): formation $52 = F,
  $060F = I (non-zero: the enemy takes no damage, 04:DBA0), $060A = N (non-zero: no fade-in afterwards).
- Corel Prison: talking to actor 7 on map 54 drops the party into map 38 (the desert prison: 38, 39, 86, 87). Dyne's
  scene (00:C0) sets A7; then on map 86 bank 2 script BE (A7 set, A8 clear) has Mr. Coates hand over the letter and the
  buggy: op 37 03 ($6022 = 3) and TAKE_DOOR to the world map. Script 00:BE (A6, Coates' first talk) can be skipped.
- Vehicles on the world map: A while riding gets off (A6 chocobo, A7 buggy, E00 vehicle 2, E0C vehicle 4: op 38 X,
  then op 39 X stores the parked position at $6023 + 3*(X-2), here 05 96 168 for the buggy); A while facing the parked
  actor gets on (E0D/E0E/E0F: op 10 actor 2/4/3, op 37). The vehicle is not solid and any press moves a whole cell, so
  you face it by stepping toward it. Boarding works from every side once the player stands exactly on a cell: the earlier
  'right or down only' came from the bot pressing A mid-step (its cell number changes when a step left or up starts).
- Map 54 is the battle arena: script BD (A, facing actor 3) explains the rules, YESNO_CONTINUE "Enter / Don't Enter", then
  ten BATTLE ops in a row for a prize; enemy 34 there (6808 HP, immune to elements 1 and 2) can only be hurt by magic.
- The Keystone (bank 2 script DF, map 54, needs C0, Dio): sets C1 first, then Cloud fights alone in the arena, formations
  1E 1F 20 ... (enemies 81 84 88 at levels 96-112, 2000-2400 HP, Flood for ~170 a turn); losing is a game over with C1 lost.
  Next: script DA on map 36 (A at (10,10) facing down, C1 set) "the Tram is out of order", sets C2 and moves the party to
  the hotel (TAKE_DOOR 02); D7 (the tram ride) needs C1 clear, D8 needs C2. The boosted bot run tops HP up in battle to get
  through (Cloud level 41 lost it 40+ times with Potions at 40%).
- The game's world map wraps (256 x 240); vehicles: getting off the Tiny Bronco ($6022 = 4) is script E0C (A while riding,
  op 38 04), the buggy/boat E00 (op 38 02); boarding is A facing the parked vehicle, from any side once the player stands
  exactly on a cell (the bot's earlier 'only right/down work' was its own A pressed mid-step).
  GAME BUG, a possible softlock: near the left edge (player x < 8 cells) the camera scroll wraps, and the player's map
  position (screen + 16-bit scroll, 00:DC1E) reads +4096 (cell 7 = 4222 px, cell 8 = 128 px). A vehicle parked there
  keeps its plain x (Bronco at (4,100): 64 px), so op 10's facing/adjacency check never matches and it can't be boarded
  again. Seen at map 50's island (land 5..8,96..104): the only shore next to the parked Bronco is (5,100), and on foot
  the island leads only to map 50. Setting the Bronco's x to 64+4096 made the same A press board it. The bot now never
  gets off a vehicle within 8 cells of the left/top edge (top edge assumed the same, not tested).
- Bone Village (map 43): foreman E5/E8 ("Lunar Harp" answer; E8 needs the first answer) sets D1+D2 = dig mode. Spots are
  marked by native code 00:9E43 when A is pressed standing exactly on one (table 00:9F09, 5 bytes: flag D3..E1, x16, y16;
  100 gil each, at most 5). Script EC (talk to the foreman facing up) digs: op 33 tests spot DE (cell 23,11); found ->
  item 17 Lunar Harp, flag E2, all dig flags cleared; else script ED clears them for another try. The bot now treats the
  15 spots as A-press triggers on map 43 while D1 is set and E2 clear (tested: E2 set after 5 spots, 500 gil).
  Softlock (fixed in the patch, fix 25): after a failed dig, talking to the foreman again runs E8 (C753). Its second answer, "Lunar
  Harp", runs CLEAR_FLAG D2 / SET_FLAG D1 (C769), where E5's same answer sets both. With D1 set and D2 clear, EC (the
  dig, needs D2) and E8 (needs D1 clear) can never run again, so the harp, and the story past the Sleeping Forest, is
  lost; spots can still be marked (BoneDigMark only tests D1). Found by the patched-ROM playthrough at frame 5.535M
  (out/play_fixed/softlock_43 holds those saves). Fix 25 (tools/make_bugfix.py): C769 SET_FLAG D2 (op 07 -> 06), as E5 and E6 do. Tested in Nestopia: softlock_43/state_43_5542641 with D1-E2 cleared and
  D0 kept (= after ED), bot forced to E8's second answer: D2+D1 set, dig, E2 (harp) at +6.0k frames, then E3/E4.
- Icicle Inn / Great Glacier: map A3 Andy (actor 2, script F6, op 10 = facing that actor) gives the Snowboard (item 1E,
  E9); actor 11 the map (F3, E7). Map 48 (Great Glacier, 2x2 screens) runs event 02:E03 (sets EA); its edge doors all
  lead back to 48 (wrapping), and door 0 -> map 5A is off-map (x 0xF280, script/timer only). There is no timer: 02:A143 runs a
  per-map arrival routine on every map load (tables 02:A16B maps < 80, A26B 80+; entered after STA $6022 at 02:A140).
  Map 47 (glacier entrance) -> 02:9B88 sets $6021 = 0C; map 48 -> 02:9B8E runs bank 2 event E02 (02:DA10: op 2E DEC
  $6021, op 2C 01 = go on only if $6021 = 1, TAKE_DOOR 00). So the 11th arrival on 48 (each edge wrap is one) collapses the
  party into Holzoff's cabin (5A), whose event E04 sets EB. Replayed from the run's map 48 save: collapse on the same frame
  (58,016,926) at the second-to-last edge wrap with $6021 02 -> 01; a random walk that never reaches an edge never collapses
  (400k frames). $6021 is also the Shinra stairwell floor (same ops).
- Northern Crater / ending: map 4A script FD asks "Sephiroth won't play nice, you really ready?"; only the SECOND answer
  ("I'm ready!", script FE, TAKE_DOOR 03) goes down to 4B. On 4B event 02:E17 plays the last scene: BATTLE 26 (enemy 32,
  formation lv 95) and BATTLE 27 (enemy 33, lv 101, ~21.8k HP, heals with spell 50), then enemy 31; door to map 51, the
  epilogue ("...Century after century, the world heals"), then the game returns to the title with every flag cleared.
  Enemy ids in RAM ($6F50) are 1-based: record = id - 1 in 05:C234 (the bot's immune() does this right).
- Materia unequipping (story, by design): script op 1F nn (handler 00:8F8C, bank 2 op table 02:8C69 entry 31 ->
  02:92DC) = remove character nn from the party via RemovePartyMember 00:927D (never the last member). It refills the
  leaver's HP (9434), resets the PP of their materia's spells (9445, table 946D) and UnequipMateria 941A: slot $607B+c = 0,
  kind $6367+m gets bit 7 (back in the pool, owned). Op 1C nn xx (8F5E -> AddPartyMember 9254) puts a character back
  in the active slots and never re-equips. Op 1F is used 40 times (bank 0 scripts 34 6C 72 74 DE FC; bank 2 0D 2F 36 45
  72 76 87 98 B5 CE E2 F2 F3), e.g. bank 0 script FC (Northern Crater, "We're going in first!") drops 4, 1, 5, 6, and
  bank 2 87 drops 1-6. So every split-up scene leaves the returning members with empty materia slots until the player
  re-equips: matches the run (slots emptied in batches at story splits). 04:E5E8 is the in-battle swap (old one
  unequipped, $6F24 & 7F stored). The boost re-equips owned materia (active party first) so the bot can cast.
- Map 8F (the hacker's room) and the aliased events: RunEvent 00:88C7 does ASL A on 8 bits, so events 80-FF are events
  00-7F. Bank 0 event table CE51: 00-17 real, 18-63 placeholders (+1 steps into D0AC code), 64-67 the hack's own events
  (64 FF30, 65 C1DD, 66 FF8B, 67 FBE1, written into padding), 68+ past the table. Map 8F's handler 00:A7F0 runs E4 E5 E7
  (= 64 65 67), map 41's A7E5 script DD + E6 (= 66); A7DA (E4 E5) has no map. Event 64: at (0080,0270) facing up, flag FD
  clear: SET_FLAG FD, "save your game before you go any further". Event 65 (flag FE): Lugia2009, "lead hacker for this
  game", tries to hack your gil, a "virus" brings back "the old characters I replaced": BATTLE 1B (Cloud, Tifa, Cid), 1C
  (Aeris, Cait Sith), 1D (Barret, Red XIII), the party-as-enemy records; then BATTLE 01 against him (enemy 14), and GIVE_GIL
  20000. Event 67: at (0090,0220), the restore point is switched on. Event 66 (map 41): the Keystone note ("K.E.Y.S.T.O.N.E.",
  Dio's museum, a man near Gongaga). Script F2 (00:FF41), in the same padding, is the "Ho Ho Hooo. Are we all set?" grandpa scene.
  decode_scripts.py now decodes 64-67. These handlers call JSR $9F7E, one byte into JSR $889C at 9F7D: the CPU runs 9C 88 60
  = unofficial SHY $6088,X (stores Y & $61) and then falls into 9F81 = JSR RunEvent, so they work as event calls (the other
  handlers JSR 9F81 directly). The stray store changed nothing: 1600 frames on maps 8F and 41 from the run's saves, RAM and
  WRAM identical to a copy calling 9F81 (only one stale stack byte differs). Left alone in the patch.
- Random battle replacements (two layers after the group roll, both in bank 4): (1) EncounterOverride 04:FB40: map 2D
  re-picks from 04:F927 (pairs at 10-17: 39 44 57 59); world areas AB BA BB C9, 8B-8E, or level byte 29/2C re-pick via
  FF84 / F8F1 / FFB6 tables (battle_model.override). (2) 04:FAEA (from 941A): page = 06:A600[map], on the world map
  06:A700[area $17]; if nonzero every enemy is replaced from the 32 bytes at 06:page00, index (first & 0F)*2 alternating.
  Maps 3C 42 48 49 and 96 world areas use it (pages A8-B6), e.g. page B1 = 97/99 (the 99 x3/x4 battles), AC = 50/51.
  check_play_log.py applies both.
- World map edge bug, fixed in the patch (fix 23): PlayerXIs9E 00:8EEF / PlayerYIsA0 00:8F12 and bank 2 02:9247 / 9262
  JSR helpers at 00:FF97 / 02:FF70 (x high & 0F; y high - 0F when >= 0F; world scroll wraps x at 4096, y at 3840: 00:8685,
  8730). Only these two compares (ops 01, 10) are patched: no door or position trigger on the world map lies within 8
  cells of the left/top edge (checked), the only op 10 there are the three vehicle boardings. Stranded Bronco save: boards
  on the patched ROM, not on the original. 77 saves x 1500 frames with the same presses: RAM identical with and without it.
- After Midgar (map 29 -> world map 00): script A0 at (190,166), facing left, needs flag 88 clear and op 38 00 (on foot),
  then BATTLE 14 FF 00: the marsh fight can't be won, so the party only gets through on a chocobo. Chocobo Farm: map 75
  counter, script 99 sells the Chocobo Lure (item 13, 2000 gil, first answer, sets 86; 9C after); map 2C pen, script 9D (item
  13 required, else 9E "you'll never catch one") calls a Chocobo, and 9F (A facing actor 1) mounts it (op 37 01) and leaves
  to the world map. A6/A7 on the world map (A, op 38 01/03) get off (op 37 00). Map 2D (189,165) lies past the marsh.
- Train (map 07, also 4C): $6020 = car. Script 0F (top end, facing up) / 11 (bottom end) set flag 10; 00:9629 then moves $6020 down/up (1-10; car 0 says "It's over!", 0B is refused) and scripts 10/12 redraw the car through doors 0/1 of map 07 itself. 02:9D9F: car 1 runs bank 2 script 10 (the opening scene, flag 0E), car 8 sets $6020 = 1 and runs bank 2 script 13 (flag 0F, arrival), which ends in door 2 -> map 08. Doors with x high byte FF never match the player (00:DC2B compares the high byte), so they are script-only (op 05).
- Op 09 (00:8B1F, 7 bytes) places actor [1]: byte 1 of its 0300 record = [2], x = [3]:[4], y = [5]:[6] (16-bit, stored low byte first); x high byte FF = the player's position (0304/0306 + scroll). Op 0A (8B86) list of actors to hide (bit 7 of byte 5; 00 = player via EC34) until FF. Op 0B (8BBC) waits [1] frames. Op 0C (8BCF) scrolls/walks by [1] = direction (80/40/20/10) [2] steps.
- Op 14 X D N (00:8D61 WALK_AS_PLAYER; bank 2 02:90B1) swaps actor X into slot 0 and walks it N cells in direction D
  (80/40/20/10) with the player step code (TryStep*), then swaps back; X = 0 walks the player. Seen in bank 2 mode on
  map 2D (script 90, flag 88 cleared: 00 80 01, a cell up). Op 27 X Y (00:9081 WALK_TO_CELL, 35 bank 0 scripts, no
  bank 2 one) walks the player to map cell X,Y by faked joypad presses (WalkPlayerToCell): across first, then up or
  down, one press more when not already facing that way. Seen on map 02 (script 04: 08 06, from cell 7,7 facing up:
  right one, up one).
- Trigger audit (tools/audit_refs.py): 2810 of 3009 strings have a trigger. Of the other 199: 36 set-15 banners (via 02:A5F2), 25 duplicate a triggered string, the rest have no reference found by static search: text fragments from edits, and cut lines, incl. a creator cameo and challenge (10:157-175) and unused town NPCs. No code reaches the missing ones that I could find.
- Verified: 47 distinct opcode fetches in a 2400-frame run all land on decoded boundaries (a small sample).

### Sound (bank 03; tools/sound.py runs the real driver and renders WAV; decode_music.py lists songs; check_music.py: 31/31 songs and 45/45 effects, every byte the driver reads is one the decoder lists; docs/MUSIC.txt)
- Entries (veneers FC18/FC26/FC36 in banks 00 02 04 0E switch to 03 and call the same address): NMI -> FC18 -> 03:9D14 update (A1D3), every frame. FC26 -> 9D18 play song A (0-30): 6F15 = song, BF/C0 = 03:[B8A1+2A], 6F00 = 1. FC36 -> 9D31 stop: 6F00 = 4.
- 9D3A runs routine 03:[9D5F+2*6F00] (twice). The game uses 1 = 9DA8 (play song, 6E05 = FF so END_SONG restarts), 4 = 9E64 (6EFF = FC then FD: silence) and 0E = A16E (play sound effect at BF/C0, priority 6F10). The other 13 (9D7F play once, 9DD1/9E19/A0A9/A128 via 3-byte entries at B142, transpose/volume nudges) have no caller. Opcode D9 (play table B10B) is in no song.
- 9EED handles 6EFF: 00 stop + reset (A077: clears 6E00-6EFF, writes the APU stub, 4015 = 0F), FF resume, FE pause (4015 = 0), FD pause + flag 40, FC stop keeping 6E21, FB clear flag 20, 1-7F start sound 6EFF (from B10B unless 6E0B set: then from BF/C0).
- Sound effects (corrected: an earlier note said there were none, because the static search only looked for calls to the song entry): 03:9CFE plays effect A (0-44): BF/C0 = word table 03:B142[A], 6F00 = 0E. Far entry FEDE in banks 00 03 04 0E (pha; switch to 03; jsr 9CFE). Header: priority 40-4F (taken only where the track's current priority 6E20+x is not higher), then (track 4-7, offset) pairs, FF. Tracks 4-7 replace channels 0-3 while active (music writes to that channel are skipped while 6E34+ch is set); END_TRACK (A6B3) restores the music's register shadows. Effect bytes: 00-3F wait n frames (tracks 4-7 run every frame, not on tempo ticks), 40-BF set pitch to the byte, E0-E3 write the channel's APU register 1/2/3/0 (1 arg), CA starts the note (KEY_ON). 45 effects, 0.08-0.82 s; check_music.py --sfx: all 45 decode exactly as the driver reads them; sound.py --sfx all --wav out/sfx renders them.
- Effect use: 0 battle hit (04:D4FB, DE68; 24 times in 3 test battles); 17 battle (04:DEF0, E584, same palette-flash setup as 0); spells 04:A2B9: byte 1 of the action record at ($A7) via RAM 0150, unless FF, else 04:A2F5[(spell-1)/9] = Fire 14, Water 18, Bolt 16, Wind 41, Earth 6, Light 19, Ice 7 (7, 16, 41 seen); 24 shop buy/sell, when gil changes (0E:9A84 9BFF A0E7 A256); 32 three times, 20 frames apart, on level up (04:B962, 0E:CE3F, weapon level-up 0E:DA99); 29 entering a map with a location message (03:8C5A, no static reference found; seen entering map 29 from the world map). Field menu cursor, chests and the title make no effect (tools/check_sfx.py). Spell sounds traced (tools/check_spell_sfx.py): 04:A2B9 is opcode 7 of the battle animation script interpreter (04:A060 runs it, 04:A0BC steps, op table 04:A0EF: 0/FF end, 1 len 4, 2 len 2, 3 len 1, 4 len 4, 5 len 5, 6 len 5, 7 len 2 = sound, byte 1 effect or FF). Scripts are read from bank 1 (0151 = 1): word at 01:8006 = D79D, 2 * 6FCB in; 6FCB = spell 6F24 (party magic 04:9F7A/9F8C from E1DB E267 FF78, 9FC9 from E0BB E141; enemy spells 9FB7 from D842) or 40 (items, 9F6F from PartyItem E49C E4CC E4E5 E52C). Script 0 is just FF; spells 1-64 all share D820, whose only sound op is 07 FF, so every spell plays ElementSfx[(spell-1)/9] and spell 40 (items) plays none (A2D0). ElementSfx has 7 used entries + 7 padding 07s. In 8 emulated battles: spells 10 19 28 37 46 47 55 played 18 16 41 6 19 19 7, all as the table says. Effect 17 = escape: 04:DEC1 after FleeRoll carry set, 04:E555 after E623 (Smoke, random battles only); read from the code, not seen at run time. No other caller anywhere: the far stub (48 A9 03 8D 00 50 68 20) is in banks 00 02 03 04 0E, only 04 and 0E call it, no stored pointer to FEDE or 9CFE. So 33 of the 45 effects are never played (docs/MUSIC.txt dashes).
- Besides this driver the only APU writes are 4015/4010 at reset (00:E8DC) and OAM DMA. DMC unused. tools/check_sfx.py logs every APU write at run time by writer and driver track.
- APU writes go through a 4-byte routine in WRAM, 6EF0 = 8D xx 40 60 (STA $40xx / RTS); 6EF1 is patched per write (AB74). Register shadows 6ECE + 4*channel.
- Track state (index x = track 0-7, 6E38 = current): 6E3C/6E44 pointer, 6E4C tick countdown, 6E94 length, 6E98 gate (L*6EA4/256), 6E9C release countdown, 6EAC transpose, 6E54 note low 6 bits + 6FE0 (00/40), 6E5C fine pitch, 6E64 volume, 6E6C/6E74 loop counters A/B, 6E7C/6E84 CALL return, 6EF6/6E10 CALL end, 6E28 output flags (80 release, 40 instrument regs, 20 pitch, 08 volume, 04 sweep, 02, 01 vibrato), 6E30 state (10 vibrato on, 08 hold, 04, 02 repeat). 6E39 tempo, 6E3B accumulator: music tracks tick when 6E3B + 6E39 carries (A22B); 6E00/6E01 song header (jump base).
- Song header: FF, then (channel 0-3, offset16 from header) per track, FF. Channels: 0, 1 pulse, 2 triangle, 3 noise. (A first byte < 80 is an effect priority: see Sound effects. A second byte >= 80 adds a delay byte; no song or effect uses it.)
- Track bytes (A2FB): 00-3F set length L and continue; 40-7F note, waits L ticks; 80-BF note + flags byte (40 gate = min(L, 6EA0), 80 tie, 20 state bit 2); C0-E5 commands via 03:A3ED. Pitch: n = byte + transpose - 40 (FF16), period low 03:AD5D[n], high FF34 (n>=24: 0, 18-23: 1, else 03:ADBB[n]); n = 0 is A1 (55 Hz) on a pulse, A0 on the triangle. Noise: n picks an entry (4 bytes: 400C?, 400E, 400F) of the drum table that INSTR selected from 03:ADDF.
- Commands (arg bytes): C0 PITCH 1, C1 PITCH+ 1, C2 FINE 1, C3 FINE+ 1, C4 VOL 1, C5 VOL+ 1, C6 VOLOFS 1, C7 GATE 1, C8 GATEMAX 1, C9 REST 0, CA 0, CB RELEASE 0, CC TEMPO 1, CD INSTR 2 (envelope table AEC3, or ADDF if bit 6, or (CD) if bit 7; noise: drum table; triangle: skipped), CE/CF LOOP_A/B 3 (count, offset), D0 END_SONG (restart song from its header when 6E05 != 0, else stop), D1 CALL 4 (start, end), D2 TRANSPOSE+ 1, D3 END_TRACK, D4 SWEEP 1, D5 PAUSE_ALL, D6/D7 HOLD on/off, D8 TRANSPOSE 1, D9 PLAY_SFX 1, DA REPEAT 1, DB VIBRATO 4 (delay, speed, depth, width), DC/DD vibrato on/off, DE RELTIME 1 (6EF4), DF LOOP_BREAK 3, E0-E3 effect register writes (tracks 4-7 only; 0 args on music tracks), E4, E5. Only 13 are used: REST INSTR TRANSPOSE END_SONG TEMPO GATE VOL RELTIME VIBRATO LOOP_A LOOP_B TRANSPOSE+ LOOP_BREAK.
- Rendered: all 31 songs restart from the top, one pass 0:17 (23) to 3:13 (8); levels fine, no clipping. Compared with Nestopia channel by channel (tools/check_audio_nestopia.py, below); not compared by ear (Nestopia was gone then; it is now kept at emulators/nestopia/nestopia_libretro.so, Ubuntu libretro-nestopia 1.53.2+20260228, SHA-256 of the .deb 85a56a14..., git-ignored; tools/nestopia.py uses it by default, tools/check_nestopia_smoke.py checks it boots), and the APU model is simple (no DMC, frame-level timing).
- Nestopia comparison (tools/check_audio_nestopia.py, report out/audio_nestopia.txt): a temporary ROM copy changes the title's music call 0E:9709 (A9 01 20 05 DE) to play song N (A9 N) or effect N (A9 N 20 DE FE); Nestopia records one channel at a time (nestopia_audio_vol_*); per 800-sample frame its loudness and pitch (median rising-crossing spacing) are checked against the channel states the WAVs are rendered from (sound.APU on the driver's writes: on/off, frequency range over the frame, volume x sqrt(duty)). Offset 45 frames for every item. All 31 songs (one pass + 2 s) and 45 effects: 266,787 sounding channel-frames, 19 mismatches: frames where a note starts, changes or ends inside the frame, a 1-frame 3% tail at the end of effects 40 and 42, and noise loudness drifting just past 3 dB as its period changes (Nestopia's output filter). No wrong note, timing, length or volume anywhere. Measurement lessons: compare single channels (pulse phase), use rising crossings only and the median spacing (duty, re-struck notes), skip pitch/level on partial frames, and treat a pitchless low-level triangle frame as silent (held level leaking through the output filter).
- Driver bug (game's own, faithfully rendered): vibrato's downward swing does 16-bit math on note:fine (AB17 / AC48: CLC; ADC 6E5C; ...; LDA 6E54; SBC #0) but the note is split into 6E54 (low 6 bits) and 6FE0 (40 for notes >= 40), and the borrow never reaches 6FE0. Note 40 (C#7 on a pulse, period 031) dips to index 7F = period 000, which the APU silences: the note cuts out for ~3 frames of each 8-frame vibrato cycle. tools/check_vibrato_wrap.py counts sounding frames: songs 0 (8), 10 (54), 14 (72), 15 (16, pulse 2), 20 (9), 26 (132), 28 (6). Note 00 would jump to index 3F, but no song sounds note 00 with vibrato (it crosses only on silent channels). The upward swing has the mirror bug (3F + carry -> 00), never hit in the shipped songs.
- Fix 22 (tools/make_bugfix.py): 03:FF50 VibNoteIndex (27 bytes in free 03:FF45-FF7F, all 00, no references: tools/find_free_bank.py, check_free_refs.py), called from AB2D and AC53 instead of FF2C: d = A - 6E54 (-1/0/+1), Y = 6FE0 + (6E54 & 3F) + d, below 00 holds 00. tools/check_vibrato_fix.py: every effect identical; in songs the APU writes change only on boundary-crossing frames (plus 5 frames in songs 0, 20 and 26 that the crossing test misses; none audible). tools/check_vibrato_audible.py: the only audible change is 303 frames silent -> C#7 (songs 0 9, 10 54, 14 72, 15 19, 20 9, 26 134, 28 6); check_audio.py on the fixed ROM flags no song. Timing: about 20 cycles more per vibrato channel per frame. In check_sfx.py's world-map walk (tools/check_fix_divergence.py, trace_zp_writers.py) frame 1218 becomes a lag frame ($2E zp_nmi_wait still clear at frame end), so the game runs one frame behind from there on: same RNG seed and encounter countdown 602C, battle one frame later. The emulator's cycle counts are approximate, so where this happens on hardware is unknown. Nestopia (tools/check_vibrato_nestopia.py, songs on maps 01 35 0A 36 0F 3A 32 after Continue, its own audio output, 1900-2600 Hz band on frames where the driver holds C#7 with vibrato): original 197 silent C#7 frames, fixed 0. check_vibrato_nestopia_channels.py records each channel alone (core options nestopia_audio_vol_*): pulse differences 397 of 402 at C#7 frames, noise none; the rest (check_note_end_shift.py) are note ends moved by <= 48 samples (1 ms) and low triangle notes whose 0.1 s loudness differs only by the level the triangle holds when stopped (phase; DC): without DC all within 0.05 dB. Mixed recordings differ sample by sample from the start (pulse phase resets add up differently), so compare channels alone.
- Audio check (tools/check_audio.py, I can't hear audio): synthesizer pitch exact to 0.1 Hz on test tones, envelope and length counter step correctly; every song and effect scanned frame by frame for out-of-range or silenced notes, one-frame spikes and 2 s gaps; the only song finding is the vibrato bug above. Effects 14 18 25 26 29 30 34 37 41 have pitch sweeps that run past the top or bottom of the pulse range, where the APU cuts them off (by design of the sounds; real hardware does the same). Effects 0, 17, 24, 29, 32, 41 played over music: the music's channels and APU writes are identical to a run without the effect, 1 s later. Piano rolls of all 31 songs (check_audio.py --rolls) inspected: no stray notes.
- Checked: header, byte classes, argument counts, jumps/calls (check_music), pitch of the first notes of song 0 against the APU writes. Read from the code but not checked by ear: the roles of VIBRATO's four bytes, INSTR's tables, the 6E28/6E30 flag names, the note flags byte.
- Every song loops from its start: the first track to reach END_SONG restarts all four (A63E, then it pops out of the whole update, so lower tracks don't read that tick). sound.py watches A63E for the loop. A short track can therefore cut the song: e.g. song 12's triangle and noise tracks are one REST of length 0 (= 256 ticks). TEMPO is one global setting (6E39): each track's TEMPO overwrites it, and tracks are read 3, 2, 1, 0, so the lowest track that sets one wins (checked: 10 songs give their tracks different TEMPOs; the driver ends up with the lowest track's in all 10).
- Driver quirks, harmless here: VIBRATO on the noise channel skips 5 bytes, not 4 (A7D2), so it eats the next command's opcode (in the songs: the D8 of TRANSPOSE 00, whose 00 then reads as length 0). INSTR on the noise channel leaves X = table index (A4E6); every such INSTR is followed by a command, which reloads X (check_music: no note read with the wrong X).
- Driver quirk with an effect on the game (found by the save-state shift tests, 2026-11-30): the envelope slots 6EB3/6EB6,x (x = 0 pulse 1, 1 pulse 2, 2 noise) start a song as 0000 and the noise slot is only set by the noise track's first note (AAF1, from the drum entry), but EnvelopeStep / ChannelVolume run on them anyway (the step state 6EB9,x is left from the previous song). So the driver reads zero page as envelope data: every song reads $0001/$0002 for the noise channel at its start and at each loop (tools/emu, all 31 songs: the start clears 6E00-6EFF at A081, and in these songs no drum note sets the noise slot), and song 1 reads $000F for pulse 1 every frame (its pulse 1 track is only rests, so it never gets an INSTR). Drum kit InstrD2's twelve entries also have envelope pointer 0000, but only sound effects use that kit (INSTR $42 on tracks 4/5), and effect tracks never load the slots (A57E: x >= 4 skips), so that is harmless. Those bytes are main-program temporaries, so the volume heard depends on what the game last left there. One of them ($02) can hold part of a code address, so in a moved build the noise volume can differ (map 3A battle: $94 vs $71 -> a drum note at volume 7 instead of silent), and the different volume work in the NMI (MulC5's run time depends on its value) then cost a lag frame 3,200 frames later, in a battle, so the random numbers drifted. With the null slots pointed at the same bytes in both builds every frame, that run matched for all 18,970 frames, frames and sound. Fixed in the patch (fix 24, tools/make_bugfix.py): EnvelopeStep A942 and ChannelVolume AA1B load the slot pointer through a helper at 03:DD48 (in the 151 unused 00 bytes after song 5, DD48-DDDE; check_free_refs: only operand bytes match) that gives a zero table at DDC0 when the slot's high byte is 00: no envelope, volume 0. tools/check_envelope_fix.py: with zero page cleared, all 31 songs and 45 effects write the same as the fixed ROM without fix 24; with $00-$0F random (5 seeds) that ROM changes in 29-31 songs and the fixed one in none, and it never reads through a pointer below $0100. tools/check_envelope_nestopia.py (Nestopia, 40 bot states spread over the run, 1500 frames of the same presses on the fixed ROM with and without fix 24): 9 identical; 27 differ only in the noise envelope's volume/step/counter 6EB2/6EBB/6EBE (what the fix changes: the original's came from zero page), the picture never differing; 19_14597918 only in $0401 (math scratch) for one frame; 50_45914593, 41_46558686 and 13_38612709 split by one lag frame (frame counter $4B at frames 228, 239, 112), the fixed ROM a frame ahead in the first two (MulC5 returns at once on volume 0, where the original multiplied a leftover value) and behind in the third (the helper's ~15 cycles per call), after which their battles and steps play out differently. Same kind of timing note as fix 22. Harmless on the original ROM (that is how the game always sounded), but it is the one thing in the driver that depends on where code sits.
- Who picks songs: maps via 00:E146[map] (00:E129 / E13A; F5B0 returns 0B instead while 6022 = 1, the riding mode with no encounters, dismount with A: likely the chocobo); 00:F59E plays 3 when you get off; battle 04:BFC6 song 6 for random battles ($7E != 0), BFD1 song 7 for scripted ones, C027 song 8 when all enemies are dead (victory); 02:EAD3 restores 6F16 after battle; 0E:970B song 1 (title screen: 0E:96FC = bank 0E entry 8009, CallTitle 00:F463; earlier wrongly noted as the shop, which keeps its map's song); position triggers 00:BFA1 (16), BFB6 (1E), BFCF (1A), 02:FF33 (1E), FF44 (16), FF5E (14).
- Songs (number: maps or use): 0: 01-06 0D 0E 19 1A 29; 1: title screen, maps 4A 4B 51 57; 2: 08-11 5B 5D-5F 62-65; 3: world map 00, 55, A5; 4: 2A 56 6E-73; 5: 91 (30 is the same song); 6: random battle; 7: scripted battle; 8: victory; 9: 3B 8D 8E 90; 10: 35 38 39 53 86 87; 11: riding (6022 = 1), maps 2B 2C 74 75; 12: 3E 3F 85 92-97; 13: 07 12-15 4C 50 52 67-6A; 14: 0A 5C 60; 15: 36 37 54 82-84; 16: 16 6B-6D; 17: 1C-25; 18: 0B 0C 17 18 2D 3C; 19: 2E-31 40 43 58 76-7D 98-9D; 20: 0F 46 4E 61 66; 21: 41 42 44 45 4D 59; 22: 1B 26-28 4F; 23: 34 7E-81 (29 is the same song); 24: 49 A4; 25: 47 48 5A 9E-A3; 26: 3A 88-8C; 27: 3D; 28: 32 33 8F.

### Item reference (tools/make_reference.py -> docs/ITEM_REFERENCE.txt)
- Chests: object type F; item = 00:E0D7[chest], message set 14 id 50h+chest; tools/check_chests.py opens all 15 in tools/emu, all give the table's item. Chest 7 (map 11) says "Got HiPotion" [14:87] but gives 3 (Low-Mega): old names, MdPotion = 2, HiPotion = 3, HP+ = 12.
- Heal spells restore power + 12*(level-1) (E2E8, no stats). Cure3 = 1500/5 (spells 17, 35) but 750/7 in Light (50); Light Cure4 (52) = 1500/5.
- Font 94 (weapon 69 Hairpin's icon) is part of another glyph; Red XIII's is 84. Seen in the menu.
- Helmet 31 Arcane record is all zeros (best Cloth drop tier, level 80). Equip screen shows +0.
- Key items: op 1B give, 20 take, 25 require. Op 24 TAKE_GIL clamps at 0 and continues (its last two bytes are unused), so the Battery can't be refused; op 1E (00:AC42, map 1A) arms "use Battery here -> script 7B", not consumed; nothing else uses it. Black Materia (item 22) is got [11:120] and lost in one cutscene (02:F151-F1A9), never in inventory: fine. KeyStone: Dio 02:D100, taken 02:D34E, Tseng 00:DD. Bone Village: native code 00:9E43-9F08 charges 100 gil per dig spot (table 9F09, 15 x flag/x/y, max 5), confirmed in tools/emu. Script 00:69's op 20 operand 00 clears an unused bit. Fix 19: 00:B602, 02:B89D, 0F:C1D2 (check_battery.py). Doubled names: Mail helmets 11 (12/14/14/12, drop lv 50, name 06:83FA) and 17 (5/7/7/5, shop) both "Blaze"; fix 20 renames 11 to Ember (check_names.py). Accessories 17/22 "Flame" (06:901D/9045) are identical but for sell price: left alone. Fix 21: item sell prices 0E:9DAD X-Potion 20->50, 9DB0 X-Mega 50->100 (check_sell.py: map 79 shop, sell list pages of 6, Right turns page).
- Patched (make_bugfix.py and changelog 13-16): chest messages 84/88/92 -> F9E9, 95 -> F393 (both '0' padding in 0D), 87 in place; icon 06:94AB; text 06:A42B. Fix 17: 06:9732 and 97D7 Cure3 -> Cure4. Fix 18: 05:CA0C, stats chosen by us (12/15/15/12).

### Shops (bank 0E; tools/decode_shops.py --check: 400/400 prices match the game routines in tools/emu)
- Dispatch 0E:97E1 on 6F18: 0 items (97FB), 1 equipment (9DE2), 2 weapon level-up (D9D0, free, needs use count, max 20), 3 spell level-up (DDB3). 6F42: 0 buy, 1 sell.
- Stock is the same in every town: items 0E:97D8; equipment lists 0E:E2D0[category 6FCA] (0 helmet, 1 armor, 2 arm, 3 accessory, 4 weapon).
- Price byte = sell price, buying costs 10x. Items 0E:9DA9+id; equipment 05:801C -> F460[category] -> byte[id-1]. 05:F2F7 is the older 4-entry table; armor prices moved from F336 to F4F0.
- Own at most one of a weapon; selling an equipped weapon unequips it (E440).

### Battle (bank 04, tables in bank 05) - rules checked by tools/check_battle.py unless marked static
Also run in Nestopia (tools/check_nestopia.py: the seven bugfix areas, both ROMs). All rules below are modeled in tools/battle_model.py; equipment and permanent bonuses are checked separately (CF20) and in party attack.
- Entry BFAF. $7E = 0: scripted formation $52 (script op at 00:8ED5 sets $52 and $060F); $7E != 0: random encounter (EDC2). Round loop C0BD:
  clear actions -> C0D2 party commands -> C9AD enemy actions -> CA51 sort -> D0A1 execute -> DE77 redraw. (static)
- Action slots 6F97 + 4*slot (0-2 party, 3-8 enemies): actor, command, parameter, target; FF = empty.
  Party handlers at DAD8: 0 attack DAE0, 1 magic E04F, 2 item E40B, 3 run DE8A. Enemy: 0 attack D11D, 1 spell D6F7. (static)
- RNG 8006: 15-bit seed $BA/$B5, seed = seed*899 & 7FFF, result = seed*n >> 15 (n in $B0/$B1). The NMI (04:F233) does INC $BA every frame, which stirs the seed.
- Stat = base*level/50 + 5 (+1 at level >= 100). Max HP = stat(hp) + level + 5. Same formula for party and enemies.
- Damage = ((level*2 & FF)/5 + 2) * power * atk / def / 50 + 2 (16-bit), x2 if weak, * (217 + rand(39)) / 255, x2 on 1/16 critical.
  Zero on a 1/16 miss or if the element is in either immunity nibble. def 0 skips the division. This matches the Pokemon-style formula.
  Entries: enemy attack D14E (power = moves byte 0), enemy spell D977, party attack DBD3 (weapon power b0 + b2*(level-1), bare hands 15), party spell E2F5.
- The level*2 is 8-bit: level 128+ loses 128 from the product. Reachable on the world map (levels to 221).
- Elements: physical = 1. Enemy spell = spell/9 + 2. Party spell = materia id (1-7). The two disagree by one, and party materia 1 (Fire) shares
  the physical slot. spell/9 also puts spells 9,18.. (the summons) in the next group.
- Turn order: selection sort by speed, fastest first; no randomness; order uses speed computed at battle start.
- Enemy AI: rand(100): >=45 attack (55%), else a spell picked from its nonzero moves (1-3); single target random among the living. (both checked)
- Flee: refused in scripted battles ($7E = 0). Chance by runner level minus average enemy level: 50 + 5*lead, or 50,50,50,45,40,35,30.. when behind; a chance of c succeeds on rand(100) <= c.
- Random group size from rand(100): 1 24%, 2 24%, 3 24%, 4 24%, 5 3%, 6 1%. Levels: EE93 + map*2 (lo,hi); world (map 0) EF3F + area*2, area = $17 = map screen index, column in the low nibble, row in the high nibble (00:8853-889A).
  Groups: F940 + map*2 (first,count) -> F13F triplets (map 08 special-cased). World and map 2D overrides (FB40): battle_model.override.
- Broken level ranges: world areas 17, 27, 37 (AA,7A) and 67 (70,07) have hi < lo; the roll wraps (level = lo + rand(hi-lo+1 mod 256), mod 256), so any level from 0 can appear.
- Rewards E6A9: exp = table(E7DD if ahead, E7F3 if behind, capped at 10; ahead 10+ = 0) * (217+rand(39))/255 * enemy count; each party member below 100 gets
  total / party size (also the dead), gil = total / 5. Enemy species does not matter.
- Level up E8C4: exp is spent, not accumulated; need(level) at 05:C79E (byte 1 of each 4 unused). Level 8 jumps from 1400 to 2816.
- Drop roll EB04: 15%; then rand&7: 0-3 item (uniform 1-17), 4-5 weapon, 6-7 equipment. Choice 7 is half as likely as 0-6. Counts cap at 99.
- Weapon drop ECBF: random party member (dead included); their first unowned weapon if its level (record byte 1, copied at ED1F) <= their level, else nothing.
- Equipment drop EB38: random slot type of 4, pool size from 05:F10B by average level, uniform pick. EB49 averages over the ENEMY count
  (cpx 6F4F), reading reserve members or too few: game bug, checked.
- Items B71C[id]: bits 4-6 type, bit 3 all, bits 0-2 amount index (A6F4 heal 200/500/1000/9999, B93B ether 5/99/99). Types >= 4 are field only:
  Field handlers are live in 0E:A7E5 (the copies at 04:A675 are leftovers): stat items +1, capped at 200 per character. Hero Drink adds 250 max HP
  now but only 5 permanently (6097*5), so the rest goes at the next recompute, as its text says. Phoenix = 1/4 max HP, Smoke always escapes random battles only.
- Phoenix bug (FF90): max HP is read with the battle slot as the character id (no 603C lookup), so slot 1 revives with Barret's max HP / 4 etc.
- Weapon growth: one use per attack (DFA8), capped at the threshold for the level; level up is a menu action (0E:DA7B), max 20. Spells the same (E286, B940), max 20.
- Weapon power bug (9DC7): power + growth*(level-1) is 8-bit and wraps: ids 13,30,46,72,85,98 at level 19; 14,31,47,99 at 17; 15 at 15.
- Materia: 1 exp per cast (E2B8), up to level 9; levels after battle (EA85) at the EEF3 threshold and then teaches spell (m-1)*9+level with starting PP from E9E5
  (04 and 02:97BD differ from max PP for spells 50 and 52: 10 vs 7, 7 vs 5; 00:946D is right). The party-level requirement (EAC8) and the level-up stat bonus (E9DA) are NOPed out. The stat-bonus store was overwritten with EA EA 64: 64 is the unofficial 2-byte NOP (zero page), so it also eats the INY (C8) after it; the loop just reads E9E6,Y $9C times and stores nothing. Real 6502s and Nestopia run it; tools/emu stopped there with 'illegal 64' on the first level-up in the Ph6 run, and now runs the unofficial NOPs. Our Nestopia wrapper (tools/nestopia.py) crashed there too: the core logs 'Cpu: Unofficial Opcode' through the libretro log interface, which the wrapper did not supply, so it called a NULL pointer (gdb: frame 0 at 0x0 inside retro_run). The wrapper now answers GET_LOG_INTERFACE (env 27); level-ups run (Lv 50 -> 51 in a test battle). Frontends like RetroArch always supply the log, so players never hit this. Earlier Nestopia checks never levelled anyone up, so they were not affected.
- $060F set by scripts: enemy takes no damage (unwinnable battle). $6F20-6F44 scratch.

| Table (05) | Record |
|---|---|
| C048 formations, 41 x 12 | layout, 3 party (id+1, 0 = none), 4 enemy ids, 4 levels |
| C234 combatants, 99 x 14 | hp atk def matk mdef spd (u16), immunity nibbles, byte 13: low nibble weakness, high nibble armor class mask (party; bit 4 Cloth, 5 Leather, 6 Mail, 7 Plate). 1-7 party, 8-99 enemies |
| C79E exp, 101 x 4 | hi, -, lo, mid |
| C932 equipment | 4 pointers: helmet, body armor, bracelet, ring (from menu icons); 7-byte records: hp atk def matk mdef spd, class 0 Plate 1 Mail 2 Leather 3 Cloth. Equip menu enforces it by id range (0E:BC70); ranges equal the masks for all 7 characters |
| D2B0 weapons, 100 x 4; D440 uses, 100 x 40 | power, level needed to drop, growth per level, byte 3 = a rising level-like value, copied to 6F28 and never read (unused) |
| E3E0 spells, 63 x 5; E51B uses, 63 x 40 | power u16, max PP, flags (bit 0 all, bit 1 heal), growth. Spell = (materia-1)*9 + level |
| EEF3 / EF63 materia exp / party level, 7 x 16 / 8 | thresholds |
| EF9B enemy moves, 92 x 4 | physical power, 3 spells; index enemy-8 |
| F10B drops | 4 x (id list, threshold list); thresholds = (min level, pool size) pairs, 00 ends. Every equipment id appears once |
| F37F party-as-enemy moves, 7 x 4 | reached because the moves index (enemy-8) is 8-bit: ids 1-7 wrap to 249-255. Data there is tailored to each character, so deliberate |

Formations 27-29 were played to a win in tools/emu (tools/check_formation.py); every enemy spell logged comes from the F37F records.
#### Bugfix patch (tools/make_bugfix.py -> patches/ff7_demake_fixes.ips)
Fixes: level 128+ damage wrap, element numbering (both sides now materia+1; physical stays 1), weapon power wrap (clamped at 255), Phoenix max HP,
equipment drop tier, starting PP of spells 50/52, four world level ranges. Helpers sit in 04:E9BB (a routine with no effect) and 0E:E600 (zeros).
Not changed: the exp jump at level 8 (a deliberate-looking curve: the values continue smoothly upward from there), the uneven drop roll, the NOPed-out materia bonuses.
Element choice: nibbles run 1-8 and physical compares with 1, so 2-8 = materia+1 is the only reading that fits; e.g. Sahagin, Ceasar, Sweeper weak to 4 = Bolt.
Check: `FF7_ROM=rom/ff7_demake_fixed.nes python3 tools/check_battle.py` (the model switches rules when FF7_ROM contains "fixed").

Output: `python3 tools/decode_battle.py` -> out/battle_*.tsv.

### Play session (Ph6; tools/autoplay.py, play_session.sh, check_play_log.py)
A bot plays the original ROM in Nestopia from power-on with real button input, and check_play_log.py checks everything it saw
against the decoders: every script pointer ($A7) is inside a decoded script (bank 0 or 2), every map change is a decoded door
or a script map change, every random battle's enemies are one triplet of that map's groups, every scripted battle is an op 13
formation, every flag set/cleared is a decoded SET_FLAG/CLEAR_FLAG. Save states at each map entry and after each won battle;
on game over the bot reloads the latest state with fewer than 3 deaths.
- Fair run (out/play, unedited party): 4.28M frames (about 20 game hours), maps 00-0D, 4C, 5B-60 (opening, reactor, escape,
  train, Sector 7 slums, the pillar stairway 0B and 0C-0D), 1071 battles, 216 game overs, **0 logic gaps**. Stuck at the
  stairway: the party stayed at level 8 (EXP frozen at 2644 for over 1M frames) because the bot only presses Fight and runs
  away when hurt; it does not buy gear (1803 gil unspent) or use magic. A bot limit, not a game finding.
- Story-coverage run (out/play_boost, `--boost`, from the fair run's first arrival on 0B; from 37.58M frames also no random
  battles: the step countdown $602C is kept above 0, scripted battles still run): all 7 characters get the +200
  permanent attack/defense/magic bonuses (the game's own cap), 999 max HP and 99 Potions/Hi-Potions; levels untouched.
  To 30M frames: 50 of 166 maps (00-12, 14-1A, 27, 4C-4E, 52, 5B-6D: the opening through Wall Market, Corneo's mansion 6B-6D,
  the sewer 17, the Sector 7 pillar 19, Elmyra's house 61/66, the wire 1A), 74 story flags (up to 4E, plus 7A, F6), 1669
  distinct script positions, 6040 battles, 11 game overs, **0 logic gaps** (check_play_log.py on out/play_boost/log.json).
  A test from the 30M save then used the Battery on the wire (4F) and reached map 1B (50); the run continues from there.
- The whole game (out/play_boost, finished 2026-11-27): the story-coverage run reached the ending at frame 58,781,034:
  Sephiroth's two forms on map 4B, the epilogue on map 51 ("...Century after century, the world heals"), back to the
  title (all flags cleared; the bot now logs 'ENDING reached' and stops). All 165 maps 00-A4 entered; 223 distinct flags
  set (of 245 that scripts, op 28 or the dig code can set; never set: 10 13 31 32 52-55 58 7F 80 A6, 10 of the 15 dig
  spots, and F4: the last battles come from event 02:E17, so script 00:FF never ran); 500 of 635 decoded scripts entered
  (67 of the 135 missed are bank 2 events E1C-E63, likely unused table entries); 6744 battles (6550 random before
  random battles were switched off, 194 scripted); 93 game overs (82 of them the map 54 arena before the bot learned to
  decline it). check_play_log.py: 93 gaps, now all explained: check_play_log.py reports 0 (out/play_boost/check_play_log.txt).
  The last ones: flag FD and the 8F party battles come from bank 0 events 64/65 that the decoder skipped (see Map 8F);
  script pointers 00:FF32/FF3B/FF8B are inside events 64 and 66, and 02:FF8B is the same stale $A7 sampled while bank 2
  was mapped (00 there = end); the odd random battles are the two enemy replacement layers (see Random battle
  replacements). Checker fixes: op 28 MSG_ONCE sets its flag [1] (6E,
  the 68F Card; that was 83 gaps), and the dig flags D3-E1 come from 00:9E43.
- The patched game, the whole way (out/play_fixed, finished 2026-11-30): rom/ff7_demake_fixed.nes (fixes 1-24; fix 25 came from this run) from power-on,
  fair to map 0B, then `--boost`, reached the ending at frame 6,580,907 (the original run: 58.78M; fix 19's cheap Battery
  removed the 30M-frame wire stall). 131 maps, 221 distinct flags, 291 battles (88 random, 203 scripted), 172 game overs
  (150 of them the map 54 arena, below), 5411 script positions; check_play_log.py: **0 logic gaps**. Against the original
  run: no story map missing; the 34 maps only the original entered are side areas (58, 5B, 5D-5F, 62-65, 69, 6E-72, 74,
  76-7C, 89-8B, 8F, 98, 9A-A2); flags only original 7D 9F D6 D9 DA FD FE FF (side scenes, dig spots, the 8F event), only
  patched 31 32 7F D7 DC DD (Wall Market talks, dig spots); 39 enemy kinds fought against 73 (no random battles after 0B).
  Saves for side quests (every map entry and won battle is a state; bot memory in the .json): state_17_1317836 (Midgar),
  2E_5624914 / 37_5811343 (Gold Saucer side, before Bone Village), 43_5820416 (Bone Village, harp found), 47_5912503,
  5A_6061886, 49_6171771 (snow area), 3E_6156733 / 3F_6159585 (last stop before the crater, 4A_6190499 inside), and
  4B_6576182 (before the last battle). softlock_43/, wander_45/ and wander_47/ hold the saves of the branches the bot
  abandoned (rewound); softlock_43 reproduces the Bone Village softlock above.
  Bot changes this run needed (autoplay.py): a pending map given up on twice with the same flags stops being a goal (29
  is pushed back until flag 78); every 25 entries with the same flags count one more door hop, world maps excepted
  (27's script-only door to 17 made 26-28 a loop); world-map give-ups expire after 150k frames with no new flag and
  whenever the world map is entered from a new map (44's north edge lands by 45); boost keeps max HP at 999 in battle
  (level-ups recompute it), tops up every frame on map 54 and gives a level-41 floor there (the arena monsters, 2430 HP,
  heal ~500 a few turns; level 12 did ~70 a turn, the original won at 41); map 43 counts as pending while the dig is
  open, spot DE is tried first, and the foreman's E8 question takes the first answer (the softlock); one-time goals 44
  (after E2) and 46 (after E6) because 45 has two halves that only those maps join; boost forgets the unboosted
  party's deadly triggers.
- Side areas and random battles on the patched game (out/play_side, out/play_grind, 2026-11-30), from the out/play_fixed
  saves, fixed ROM, `--boost`. The 37 side maps are shops (S), inns (I), houses with people to talk to (T records are
  talk messages, bank+number) and the 8F hacker room; the only real side quest is 8F. `--side MAPS` (12 runs, one per
  town: 09 11 14 2A 2E x2 30 3A 40 41 43 47) makes those maps the goals until each is entered 3 times: all 37 entered,
  0 logic gaps; side_maps.png shows each one 90 frames after entry, all drawn right. 8F: FD, FE, the three party
  battles (1B 1C 1D), the hacker (enemy 14, 108k frames of Fight only; the original took 72k) and 20000 gil (4358 ->
  24496 with the battle gil). `--grind MAP[:X,Y]` keeps random battles on (countdown 602C held at 2), walks to the cell
  and then a small square there, handing back to the normal bot when the square stops moving it (a message, a door):
  20 runs on 08 10 12 17 26 2D 4F 52 and six world-map spots, 0 game overs. Together with the story run: all 165 maps
  the original entered, 224 flags (only original 7D 9F, other answers to yes/no scenes, and dig spots D6 D9 DA), 76
  enemy kinds against the original's 73 (only original 22, the arena's, and 32 / 47, met 1 and 3 times in 58M frames;
  only patched 25 26 38 39 57 5B). check_play_log.py fix: the map 2D re-pick takes the pair from the first enemy but
  each enemy's own bit 0, so [36,36,39] -> [59,59,37]; the checker built its list from four copies of one enemy and
  missed 37 (one false gap in the grinds; same battle on the original ROM from the same save).
- Closing the gaps (2026-11-30). (1) Fixes 12-21 in Nestopia, original and fixed ROM side by side
  (tools/check_fixes_nestopia.py: the homemade-emulator checks with their boot swapped for late_game.Run behind the
  same keys/frame()/ram/wram interface, one process per ROM): Continue tile buffer 0500 wrong on 9 of 10 animated maps
  on the original, right on all 10 fixed; all 15 chests give the same items, messages Low-Mega / Hi-Potion x3 / Hero
  Drink corrected; menus (out/nfix_menus.png) show Temporarily, the Hairpin's Red XIII icon, Cure4, Arcane 12/15/15/12
  (original 0s), Ember; Battery 300 -> 100 gil; X-Potion 20 -> 50, X-Mega 50 -> 100 sold. (2) Other answers:
  autoplay `--answers ADDR=0|1` (YESNO op address, overrides press_a and arena()). Party pick B682=0 B694=1 B6A6=1
  B6B8=0 from state_29_3049485: 7D + 80, then 7C and the story on through 81-85; Gold Saucer BED3=0 BED8=1 from
  state_36_5812625: 9F set, gil 3432 -> 432, later entries free (BB). 0 logic gaps (out/play_choice). (3) Enemies:
  0x22 via the map 54 prize arena (BD, `--answers F5C7=0` from state_54_5809955, out/play_choice/arena_BD): the ten
  fights in order (decimal ids) 23, 25 26 26, 11 24, 20, 21, 15, 22, 17, 34; the last is 0x22 (physical-immune, magic
  only, 44.9k frames), won. Script A0's world fight (formation 14, same enemy) was reached with `--grind 00:190,166`
  and can't be won: A0 is BATTLE 14 FF 00, the only op 13 with [2] = FF (60 others 00), and ScrOp13_Battle stores [2] in
  $060F enemy_invincible (DamageEnemy 04:DBA0 skips damage; status line: enemy HP 6868 throughout, out/play_choice/
  boss_A0c); scripted battles can't be fled. On foot only (REQUIRE_VEHICLE 00), until 88 (map 2D, past the marsh): a
  forced loss for crossing without a chocobo, left alone; the original never won it either (grind additions: get off the chocobo with A within 3 cells,
  a local on-foot path search, the top-up every frame). 0x32 and 0x47: tools/check_rare_enemies.py, square walks to a
  battle in Nestopia. 0x32 in areas 75/85/86 (between maps 13 and 34): 20 of 100 edited-save walks and 18 of 100 from the
  patched run's own state (out/play_grind/state_34_3940540_00_104_130/crash.bin, area 86); 0x47 in area 95: 30 of 100
  edited saves, 18 of 100 from the original run's state_00_37473087 on the fixed ROM. All won. Pitfall: the enemy
  ids are 6F50+, 6F56+ holds their levels (the first 400 walks read levels and saw only 0x35 = 53).
- What the boost added on the way (all story-coverage edits, not play): no random battles; HP top-up in battle that from
  58.4M frames also revives fallen members; materia re-equipped at each resume (every slot had gone empty by 48M frames,
  see the Northern Crater note); without them the party (levels 21-42) could not beat enemy 33 (about 21.8k HP, heals).
- Bot fixes in the late game (each one a stall): board vehicles only when standing exactly on a cell (A mid-step did
  nothing; also for talks: Andy's Snowboard on A3); never line up on a door cell to board (Bronco next to map 3A's town);
  get off buggy/chocobo at town doors; never get off within 8 cells of the left/top edge (game bug above: the vehicle
  can't be boarded again); stickier give-up for unreachable never-entered maps; Bone Village dig spots as A triggers;
  wander when a map has no goal (Great Glacier); ask the second yes/no answer for position triggers too (map 4A's
  "I'm ready!"); story first (doors toward a map whose scripts can set a clear flag now, under 3 entries per flag
  state); a reload from an earlier save when the bot left the crater area and couldn't get back on foot.
- Stalls that were bot limits, each fixed in autoplay.py and the story then went on in order: 6D (actor positions are
  whole-map pixels, only the player's are on screen: op 10 above); 17 (chests standing in the walkways); 19 (stairs are doors
  to the same map); 63 (A at the counter opens the magic level-up menu, mode 0E: now B backs out of any screen the bot does
  not drive after 300 frames); 66 (the doorway script pushing Cloud back used up the time for the stairs, so the bot never
  went down to 61); 1A (the Battery must be used from the field menu, op 1E); then the door choice by entry count kept the
  bot out of 15/1A for 5M frames after 12.5M frames of entering them without the Battery (now: the map entered longest ago).
- Findings from the run: the level-up NOP (EA EA 64, Battle section) and the Nestopia wrapper's missing log callback (fixed);
  event 17 reached in normal play (Field scripts, above); map handler tables in bank 2 (02:A2FE) as well as bank 0; the train
  car counter ($6020, Map07Handler); map 0B's bottom row (script 1A) puts the player back up the stairs; Aeris's house at night
  (script 28) sends Cloud back to bed unless he walks around (7,83)-(7,84); battle command cursor $AC (A0 Fight, B0 Magic,
  C0 Item, D0 Run; each member's menu keeps its last command, and Barret's Magic list is just 'None').
- Bot behaviour (so the logs can be read): triggers and people first (a person it gets no closer to in 6 steps is skipped),
  then the door to a map not yet entered with the current flags, else the one entered longest ago; a door is given up after
  6000 frames of walking without getting closer (time spent on triggers and people does not count); at an op 1E trigger it
  uses the first key item from the field menu; it faces the way op 01 asks (facing nibble, above) before pressing A; at a
  yes/no it alternates first/second answer per question and flag set (counted once per arrival at the op: the option box
  blocks with the pointer on it, so counting A presses refused the Chocobo Lure every time; it waits for the option loop
  03:9BB3, whose cursor is $0D (06/08 first, 07/09 second, Up/Down flip bit 0), then presses A for the first answer or B,
  which always takes the second), and asks again when the first
  answer changed nothing; it never steps on a trigger whose script starts an unwinnable battle (BATTLE with $060F set, for the
  current vehicle: the marsh), nor onto a door to another map it is not heading for (map 00's Midgar exit lies on the
  way to Kalm); world-map paths use the current vehicle's passability (the world map wraps, 256 x 240); when every living
  enemy is immune to physical (05:C234 byte 12, one element per nibble, physical = 1) the member whose turn it is ($6F1E
  = party slot) casts the first spell with PP from their materia (Magic list: two columns filled row by row, Down = next
  row, Right = second column), and the boosted run refills PP and keeps 99 Potions/Hi-Potions; it always declines a
  YESNO_CONTINUE whose first answer only runs BATTLE ops with no SET_FLAG (only the map 54 arena, script BD: losing there
  reloads from before it, so re-entering cost millions of frames); on the world map it boards a parked vehicle by
  walking two cells away and stepping onto it from the left or above, then A;
  it waits for a wandering person to stop on a whole cell before talking; after a talk it presses A only while a text box is
  on screen (side border tiles, both styles) so it never re-runs the script (the 65F switches toggle); a door is chosen per
  landing spot, so the two stairs up to 68F count separately; a trigger that moves the player more than 150 times with no
  flag change is left alone and walked around (the stairwell jumps twice a floor); Potion/inn/shop when hurt or out of Potions; game over is caught on the frame it happens (otherwise
  leftover A presses start a New Game on the title).

### Source disassembly (src/, rebuilt by `make`)
- `make` assembles src/ with ca65/ld65 (cc65 2.19, Ubuntu's package unpacked into tools/cc65, git-ignored) into
  build/ff7_demake.nes and compares it with rom/ff7_demake.nes: byte-identical. One file per bank (src/bank_XX.asm,
  segment BANKXX at $8000), src/header.asm (iNES header), src/ram.inc (RAM/zero page/registers from labels.csv `*`),
  src/ff7.cfg (ld65 layout). src/COVERAGE.md counts what each bank is shown as.
- README.md (milestone 7): requirements, build, checks, layout, how to edit. `make check` (tools/check_src.py,
  ~35 s): cc65 + Pillow present, ROM SHA-256, clean byte-identical build, every PNG converts both ways, the shift
  test's moved build links, labels.csv names all used in src/; `make check-full` adds the 60,000-frame shift test.
  README gives a pre-commit hook for it. `make` also writes build/ff7_demake.map and build/ff7_demake.dbg (ca65 -g:
  every label's current address, loadable in Mesen). cc65 is taken from tools/cc65, else PATH.
- src/ is the hand-edited source (milestone 6, 2026-11-28). It was generated by tools/make_src.py (names and comments
  from labels.csv, tracing facts from tools/src_config.py, data layouts from tools/src_data.py) and frozen when the
  generated output was complete: edit src/ directly; `make` must stay byte-identical (or, for a real change, the
  difference must be the intended one) and `make shifttest` must pass.
  - Address comments (`; 8003`) give where a line was in the original ROM; they don't move with edits. The linker
    map (`ld65 -m`) gives the new addresses.
  - Renaming: `python3 tools/rename.py OLD NEW [--bank BB|all] [--comment TEXT] [--dry-run]` renames a label in
    every src/ file that uses it (and in the importers of an exported one) and in labels.csv (renamed row, or a new
    row from the label's bank and address comment), so dis.py/xref.py and the other analysis tools see the same
    names. A SubXXXX number repeats across banks, so a label defined in more than one bank needs --bank. Copies of a
    routine in other program banks are not renamed automatically (they may have other SubXXXX numbers).
  - `make regen` writes a fresh generation to build/regen (never src/) and lists the files that differ, for
    carrying a decoder improvement over by hand; `tools/make_src.py --force src` still overwrites src/. At the
    freeze, build/regen and src/ were identical.
- Code/data split (tools/trace_code.py): recursive descent from the vectors, every bank's boot stub, the program
  banks' entry tables (00/04/0E:8000..), tools/src_coverage.txt (21,436 instruction addresses tools/emu ran in the
  play session) and jump tables. Flow stops at a write to 5000/5200, except that `LDA #n / STA $5000` continues at
  the next address in bank n (the far-call page). Jump tables are found from `LDA T,X / STA zp / LDA T+1,X /
  STA zp+1 / JMP (zp)` (45 tables); the six per-map tables have fixed sizes in src_config. Code that is copied to RAM
  and run there (the 64 boot stubs and 22 more blocks: LoadHeader, far-read stubs 0100-015F, SetBank helpers 06D0-06F0,
  UploadMap 01:F800 -> 6800, the 0400 trampolines) is written at its RAM address with .org inside a .scope; copy
  loops `LDA src,X / STA $0400,X ... JMP $0400` are found automatically. Last, a data run that decodes cleanly
  (official opcodes, no BRK, every target inside it or at known code) to an RTS/RTI/JMP counts as an unreferenced
  routine (2,765 instructions in 00/02/03/04/0E; not used in data banks: bank 09's glyphs gave false hits).
  Check: no traced instruction reads a guessed routine as data (abs/abx/aby loads); the only code/data overlaps
  are the game's own (04:B71C RTS is item 0 of the item table B71C; 04:E9E5 and 0E:CBF9 are executed and read).
- Overlapping code the tracer keeps as one instruction with the other start written as label+offset: 03:FFBF
  `JMP ($D878)` whose operand bytes are bank 03's boot stub `SEI CLD`; 00:9F7D/9F7E (the JSR into an operand, see
  Map 8F); bank 0A/0C reset vectors FFB0 into `0` padding (BMI chain).
- Data shown as structure (tools/src_data.py): field scripts of banks 00/02 one op per line with the op name,
  their three tables each; 16 dialogue sets and the bank 06 menu text as string literals with .word tables;
  31 songs and 45 effects (header + one command per line); map records 01:8002, map headers and their
  nametable/attribute/palette/CHR pointer arrays (labels MapNT_/MapAttr_/MapPal_/MapCHR_), battle tables
  (05: formations, combatants, exp, weapons, spells, uses, materia exp, enemy moves; 04: level ranges,
  groups, triplets). Runs of 16+ equal bytes are .res.
- Unofficial opcodes (the demake's NOPs, 04:E9DD) are written as .byte with the mnemonic in a comment; zero-page
  addresses used with absolute addressing get ca65's `a:` so they keep their 3-byte encoding.
- Shiftable: code and data can be added or removed and everything that points at them follows.
  - Layout: each bank is two segments. BANKxx at $8000 can grow or shrink; BANKxx_FIXED keeps its address (src/ff7.cfg
    `start =`): the far-call page from FC00 in the program banks 00/02/03/04/09/0E (`LDA #n / STA $5000` lands on the
    next address in bank n, so those pages must line up), and the reset code, boot stub and vectors from FFB0
    (FF98 in bank 0D, where a table straddles FFB0) in every bank. The free space in front of the fixed part is left
    to the linker (`fillval` per bank), so it absorbs growth. Banks 00, 02 and 04 have no free space there (full).
  - Every pointer is a label: instruction operands (as before); every ROM byte the game uses as half of a pointer
    is written `<Label` / `>Label` (`#<Label` in code, `.word Label` for a pair); pointers into another bank go
    through `.export`/`.import` (names made unique with a `_Bxx` suffix); `Label-1` for RTS-style addresses;
    `Label-Base` for offsets (music: track and jump offsets from the song header). Vectors are `.word NMI, Reset, IRQ`.
  - Which bytes are pointers: tools/ptrtrace.py runs the game in tools/emu with a shadow 'ROM origin' on every
    register and RAM byte (kept through copies and `ADC #0`-style no-ops) and records the two origins whenever a
    16-bit address >= $8000 is used: `(zp),y`, `(zp,x)`, `JMP (abs)`, operands of code running in RAM (the far-read
    stubs at $0100 get them patched in), RTS to a pushed address. Runs: power-on (title, New Game), the
    shift test's 60,000 recorded frames, and 2,000 bot-played frames from each of 166 save states (165 maps;
    tools/emu loads Nestopia save states now: NES.load; on maps 41 and 8F it stops after a few frames at the
    unofficial SHY of 00:9F7E). Result in tools/src_pointers.json (`python3
    tools/src_pointers.py merge OUT*.json`): 2,013 pairs; 556 more inferred where one half was traced and the other
    computed (base + index: the neighbouring data byte, if the two hold an address just below the one used); 7
    'generic' pairs reach $8000 of several banks (far-read stubs, graphics uploads) and stay numbers.
    tools/src_data.py adds what the decoders know (music offsets, map header collision/actors/CHR pointers, world-map
    nametable tables at 8000 of banks 37-3E and the 256-entry attribute table). make_src.py extends a traced table:
    from a pointer target, while its words point into the bank past themselves, up to the lowest one.
  - Tables whose low byte the code computes (`LDA #$83 / STA hi` with lo = index * 16) must stay page-aligned:
    src_config.POINTER_HI, written `#>Label` with `.assert <Label = 0` (04:89EE -> 0F:8300; 0E:8B18/8F0A ->
    06:8000). A byte that is half of two pointers (e.g. 04:FAEB, the $00 low byte of three page-aligned tables)
    gets an `.assert` that they keep sharing it. ld65 fails the link when a move breaks one.
  - Proof: `make shifttest` (tools/shift_test.py) copies src/ to build/shift, inserts 1-3 bytes early in every bank
    with free space and moves a data block to the end of each full bank (60 banks move; everything up to the
    last page-pinned table stays), builds it, then plays the original in Nestopia from power-on with the autoplay
    bot, recording keys and a hash of every frame, and replays the keys on the shifted ROM. Short runs of
    differing frames are timing (moved code crosses pages differently: one loading frame at boot); a difference
    lasting 300 frames fails. Passes for 60,000 frames (`make shifttest`) and 250,000 frames
    (`make shifttest FRAMES=250000`; the bot gets well into the game: field, towns, battles, menus, shops), with
    only one differing frame (19, while booting). Sound is compared too (2026-11-29): every frame, the sound
    driver's APU register shadows (WRAM 6ECE-6EED, all 8 tracks; every APU write goes through them) from both ROMs;
    the audio samples themselves differ from the first note, since moved code writes the registers a few cycles
    apart. Checked against the commit before the sound tables were labels: video the same, sound off from frame
    508 (a drum table pointer), and the check reported it.
  - Static audit of the plain bytes left in banks 00 02 03 04 0E (2026-11-29): code loading two table bytes into a
    zero-page pair (lda T,r / sta Z / lda T(+1),r / sta Z+1, with or without iny), word runs that land on line
    starts or near the table, and word runs into RTS blocks. Found and labelled: 0E EquipStockPtrs (5 stock lists),
    04 AnimTargetLists (3 position lists; the third, 48 60, had been decoded as pha/rts), the map tables' entries
    for map ids A6-C7 (one RTS byte each: 00 MapHandlerTableHi, 02 MapArrivalTableHi, MapHandler2TableHi), 03
    instrument records (DrumTables / EnvelopeTables: INSTR_REC env, reg0, reg1) and the B10B sound header. The other
    pointer-shaped words are WRAM (60DF 6116 ...), PPU addresses or coordinates.
  - Decoding fixes from that audit: 94 instruction lines in bank 03 were song data (e.g. `jmp (LC965)` = notes 6C
    65 C9 in song 7: moving LC965 would have changed the song); every song and effect byte the driver reads is now a
    music macro or plain byte, none an instruction (all bank 03 stretches of song bytes rewritten one command per
    line). Code left as data because nothing reaches it is now instructions, marked "dead code": 03:98DF (an older
    text-box routine), 0E:800C (three unused entry jumps and a Rand copy), 0E:8060 (Mul16Signed copy), 0E:925E,
    0E:92C3, 02:8B2E/8B79 (Rand, Mul16Signed copies), 02:E8EC, 02:E9FA. In four places the traced code after such a
    block started one or two bytes off (03:9988 `sta $42A5,y` was the tail of `jmp $9930` plus `lda $42`). Field
    scripts nothing points to are script macros (DeadScript_XXXX: 00 BF3E C3D4 C779 C804, 02 A8E9 D655
    D6B2 DA59 DAD8 DB91 DBA4 F1EA F259; C804 is a whole cutscene with a scripted battle, C3D4 and C779 are near
    copies of the live Script_F6 and Script_EC). 00:AADD and 02:D2E5, once listed here too, were mis-aligned decodes
    inside live scripts (2026-11-30: re-decoded, the stray labels dropped).
  - Limits: only pointers something used while traced, or that a decoder knows, are labels. A pointer in a part of
    the game no run reached and no decoder covers is still a number; moving what it points at breaks it. RAM
    contents (save files) hold pointers too: a battery save from the original ROM may not load in a moved build.
  - Map actor lists (2026-11-30): the save-state shift tests found the biggest such gap. Every map's actor list
    (MapActors_XX, 10-byte records, FF end) holds each actor's sprite-frame pointer into the map bank's object CHR
    blob, and only the few entries traced runs had used were labels; the rest were plain bytes, so in a moved build
    the player and chests on most maps drew garbage (seen on map 17). All 109 lists are now MAP_ACTOR records
    (macros.inc: four bytes, x, y, frames) with `Map_obj_XX_YYYY+n` pointers: 730 records. Map 59's last record
    runs into its nametable (MapNT_59_0's first 9 bytes finish it and the 10th is the list's FF), so that .incbin
    is split around the pointer; 8D and A4 have unreferenced data after their FF (A4's is a whole nametable).
- Graphics (tools/src_gfx.py, applied by make_src.py): 1,314,184 bytes are their own files, written `.incbin`
  (plain .byte left in all of src/: 51,510 bytes, was 1.2 MB before graphics and 223 KB before the data pass).
  CHR is kept as indexed PNG (pixel value 0-3 as 4 grays, 16 tiles a row, tile count in the PNG 'tiles' text chunk)
  and the Makefile converts it to build/gfx/*.chr (`src_gfx.py png2chr`); nametables stay binary (.nam = 960 tiles
  + attributes, .nt + .atr when apart).
  - 492 PNGs: map BG and OBJ CHR sets, full screens 0-11 (0-6 from the bank 05 table, 5 = battle; 7-11 from a second
    table at 01:8004 read by 0E:DE2C: title, shop, menu boxes, Saving), the font (0F:8010-8FFF; one blank tile in
    front, 'skip', so image tile n = character n), 46 portraits (bank 35, tiles only), 89 enemy and 64 battle
    animation tile sets, and the two-byte glyph font of banks 08/09 (16x16 glyphs, 2 colors, 32 a row; PNG
    'format' = glyph16, so png2chr writes it back in the game's interleaved layout). 32 .nam, 645 .nt/.atr.
  - src/data/collision: 108 collision maps (.col, a nibble per 16x16 cell; the world's in bank 3F).
  - The game uploads 4 KB CHR pages, but most run on into other data (the battle screen's BG CHR is 464 bytes before
    its nametable). A file ends where the next known structure starts (item, table, code, pointer byte, other
    region, the fixed tail), so it never holds anything else; the rest of a page stays in the source as before.
  - Added by hand after the freeze: src/gfx/anim_tiles/F113-F613.png (01:F113-F712, the six 256-byte animated map
    tile sets that AnimTileData points to) and src/gfx/window_tiles.png (01:FB71-FC10, window tiles A6-AF, inside
    the WRAM upload block).
- Data records (tools/src_data.py, milestone 5):
  - Graphics records (banks 33/34 enemies, 32 and 35 ids 45-59 battle animations): header `rows, cols, tiles,
    chr_ofs, attr_ofs, pal_ofs, map_ofs` (animation records: a 9-byte header and several frame maps), then the
    tile map rows, attributes and palette as their own commented lines; the tiles are the PNG. Bank 32 is not
    enemies: 04:SubA02A picks it when the animation id in $6FCB is below $32, else bank 35 at id-5.
  - Bank 01 map objects: the word at 8000 points to 166 pointers, one per map, to 10-byte object records ending
    in FF (`MapObjects_XX`; the comment names the kind, e.g. "door, directions X -> map YY"; the high nibble of
    the first byte is a direction mask). Animation scripts: the word at 8006 = D79D, 65 pointers to
    `AnimScript_XX` (op lengths 1:4 2:2 3:1 4:4 5:5 6:5 7:2; 0/FF ends).
  - Left plain: 34 11.7 KB (gaps between enemy records no reader reaches), 03 3.9 KB, 05 3.7 KB, 0E/04/06/01
    2.5-2.7 KB each.
- Macros (tools/src_macros.py -> src/macros.inc, 189 macros; 19,246 lines use them; `make` still byte-identical):
  - Field scripts (00, 02): one macro per opcode, named from decode_scripts.NAME / src_names.SCRIPT_OPS, else OP_XX:
    `REQUIRE_CLEAR $01`, `POS_TRIGGER $08, $0090, $0190, $00` (16-bit map x/y, stored high byte first),
    `PLACE_ACTOR actor, pose, x, y`, list ops with braces `MSG_LIST $00, {$01, $02}` / `HIDE_ACTORS {$02, $06}`
    (the FF terminator is added by the macro), `END_SCRIPT`.
  - Music and effects (03): commands by name (`TEMPO $EE`, `INSTR $03, $00`, `VIBRATO`/`VIBRATO_5` by argument count),
    lengths `L8`, `REST`, notes `NOTE Fs4` as stored (byte $40 + index, index 0 = A1; the comment gives the pitch heard
    after TRANSPOSE when it differs), `DRUM n`, loops `LOOP_A $04, Sfx_00_loop1-Sfx_00` with the loop points named
    `<Song>_loopN` / `<Song>_breakN`. The 72 song/effect headers stay .byte with label offsets.
  - Battle tables (04, 05): `COMBATANT hp, atk, def, matk, mdef, spd, immune, weak_class` (decimal u16),
    `FORMATION layout, {party}, {enemies}, {levels}`, `WEAPON`, `SPELL`, `EXP_NEED value, unused` (24-bit value; the
    bytes are stored hi, unused, lo, mid), `ENEMY_MOVES`, `LEVEL_RANGE lo, hi`, `MAP_GROUPS`, `ENEMY_GROUP`; use and
    materia-exp tables as decimal `.word` lists.
  - A line becomes a macro only when the macro gives back exactly its bytes and no byte is half of an untraced
    pointer; otherwise it stays `.byte` (with its decoded name in the comment). Code is left as instructions.
- Names (tools/src_names.py, applied by make_src.py; a labels.csv name always wins):
  - Jump-table entries after their table: script ops `ScrOpXX_Name` (00:8919, 02:8C69; names from decode_scripts.NAME
    and REVERSE.md), per-map code `MapField_XX` (00:9C11/9D11, every field frame), `MapField2_XX` (02:A326/A426),
    `MapArrive_XX` (02:A16B/A26B, on map load); a target shared by 4+ maps is `...Default`; music `TrackCmdXX`
    (03:A3ED), battle animation `AnimOpX` (04:A0EF).
  - Copies: the program banks repeat routines (02 much of 00, 0E much of 04, WaitNMI/HideSprites in every one); an
    unnamed routine whose first 4-10 instructions match a named one in another program bank (ROM operands ignored,
    RAM operands compared, one name for them, unique in its bank) takes its name, so a name given once spreads.
  - Far-call page: an entry `LDA #n / STA $5000` is named `Far_<routine>` after what bank n's same address JSRs.
  - Other JSR targets `SubXXXX`; code labels only branched/JMPed to from inside their routine are ca65 cheap
    locals (`@loop` reached only from below, `@done` an RTS, `@skip` otherwise; numbered per routine). The scope is
    the span between normal labels, so the split is iterated until no local is used across one.
  - RAM: the save fields of tools/save_format.py FIELDS are named in src/ram.inc, and an address inside a field
    array is written `name+i` (`gil+2`, `char_level+3`).
  - Counts (all banks): 7,502 named labels (6,646 before naming), 2,763 locals, 736 SubXXXX, 602 LXXXX (JMP or
    table targets), 2,144 DXXXX; JSR call sites with a named target 2,806 of 4,583 (was 1,306).
  - All banks (2026-11-29): 0E shops (Shop*, Equip*: buy/sell, counts, caps; weapons count 1 with a $80 flag), equip,
    save (SaveGame), main menu and the weapon enhance menu (WeaponLv*); 03 sound internals (Track*, Channel*,
    Vibrato*), text boxes (OpenMessageBox, BoxRowAddr, ClipActorsFor*), map scrolling streams (StreamColumn*,
    StreamRow*, Screen*Bank), NPC walking (Npc*, see NPC walking); 00/02 walking (TryStep*, CanStep*,
    Face*, ScrollStep*, BlockedByActor*), flags and key items, doors (SaveActorsForDoor), inn, battle start
    (StartBattle). Far-page entries are named after what the bank they switch to calls (Far_MapArrival,
    Far_LocationBanner, ...; FarUnused_FE90 has no caller; FarPage03 is bank 03's landing copy).
  - Bank 04 (2026-11-28, tools/rename.py): every routine named. Groups: math (Mul16Signed, Div32_24, BinToDec24),
    number drawing (QueueNumber*, DrawNumber*, NumberDigits), wide glyphs, enemy placement/drawing (PlaceEnemies,
    DrawEnemies, EnemyAttributes), party sprite moves (ActorStep*, MoveActor*), damage/Miss sprites
    (ShowDamageOn*, ShowHeal*, ShowMiss*; digit sprite palette 1 = damage, 2 = heal), battle animations
    (AnimGfxSelect, AnimDrawFrame), battle messages by their menu text (MsgEscaped, MsgNoEffect, ShowVictoryMsg ...),
    rewards (AvgPartyLevel, ExpForLevelGap, ShowExpGained), and a copy of the field menu A5DA-BFFF (ShowStatusScreen,
    ItemMenu, MagicMenu; the 0E routines got the same names). Its item page and magic page are the battle Item and
    Magic commands (seen in battle); its status screen and ItemMenu were never reached. Far-page entries that switch to another bank
    are FarBB_AAAA or Far_<routine>.
  - Hand-named so far (labels.csv): screen and palette fades, tile-rect fills, sprite helpers and cursor blink (0E,
    spread to 04), camera scrolling, actor screen/map coordinates, collision reads and map-header helpers (00),
    nametable helpers (03). New RAM names: camera $18-$1B, $D5 world map, $44/$4A actor animation, palette_buf
    061A, FillTileRect's 0641-0644/$AA, battle_actor 6F1E, sel_slot/sel_id 6F23/6F24; 0400 is stub_0400 (also
    math scratch). Names marked "inferred" in their comment come from reading the code only; "checked in emu" =
    seen doing what the name says in tools/emu (tools/watch_calls.py, 2026-11-29).

### State Machine
Title -> field -> dialogue -> battle reproduced in tools/emu with scripted input (gfx/sheet.png).

## Intermediate Output Files

| File | Contents |
|------|----------|
| gfx/sheet.png | six emulator frames |
| gfx/calls.txt | JSR targets with counts (2400 frames); FF = RAM |
| docs/MUSIC.txt | song list: length of one pass, where each plays (tools/make_music_list.py, from out/music/loops.txt) |
| out/music/song_NN.wav, loops.txt | (git-ignored) one pass of each song rendered from the real driver: python3 tools/sound.py all --wav out/music > out/music/loops.txt |

## Verification Checklist

- [x] Ph3: 3+ functions cross-checked against an INDEPENDENT emulator (Nestopia: tools/check_nestopia.py)
- [x] Ph4: 5+ sprites/tiles extracted and visually compared to emulator
- [x] Ph5: key data struct confirmed in emulator memory dump (save/state 6000-64FF: tools/check_state.py, 52/52 in Nestopia)
- [x] Ph6: full game session played, no major logic gaps found. Power-on to the ending in Nestopia (58.78M frames, all 165 maps, boosted story-coverage run after map 0B); check_play_log.py: 0 gaps (see Play session)
- Ph7 web port: out of scope (would recreate a specific existing game)

## Next Tasks

### RE Investigation
- [x] Ph1: identify binary header and platform
- [x] Ph3: disassembly tools; trace boot, NMI, bank switching
- [x] Ph5.5: scriptable emulator reaching battle
- [x] Title: the garbage in the top tile row is the game's own (same in Nestopia); hidden by overscan on a TV
- [x] Decode dialogue format (tools/decode_dialogue.py, audit_dialogue.py, check_dialogue.py)
- [x] Portrait graphics and names (tools/extract_portraits.py)
- [x] Menu text and alternate layouts (tools/decode_menu_text.py, check_all.py)
- [x] Menu icons and two-byte glyphs; groups 1-5 identified (tools/render_glyphs.py)
- [x] Object types 0 and 2; untriggered strings classified
- [x] Bad scripts 00:CD and 00:E17; op 05 return behaviour
- [x] Patched: event 17 crash, script CD, ending message count (fixes 8-10 in make_bugfix.py; D0AC and BF93 code moved up one byte to make room for FF; checked with check_script_fixes.py, check_event17_map.py, check_run.py)
- [x] Script opcodes that set $56 and the message id
- [x] Decode the map header fully and find tile/metatile data (07D0 pointers, banks 10+)
- [x] Locate CHR uploads; write extract_tiles.py
- [x] Battle: bank 04 entry BFAF, turn loop, damage formula, enemy stat table (battle_model.py, check_battle.py)
- [x] Battle leftovers: items, drops, overrides, $17, growth, equipment, formations 27-29
- [x] Equipment byte 6 and nibble F: armor classes (see table); slots identified
- [x] Weapon record byte 3: unused. Both loaders (04:9D6B, 0E:94F8) copy it to 6F28; none of their callers reads it, and prices come from 05:F470
- [x] Patch 00:F574 (water after Continue): fix 12
- [x] Items/materia/spell data tables: docs/ITEM_REFERENCE.txt (tools/make_reference.py)
- [x] Save format: field layout and checksum (tools/save_format.py)
- [x] Late-game patch tests with edited saves
- [x] Sound driver bank 03 and song data: see Sound section (tools/sound.py, decode_music.py, check_music.py)
- [x] Joypad read: 03:80FE (STX strobe, 8 bits, ROL so A=bit 7 ... Right=bit 0) -> $20 held, $21 previous, $22 newly pressed
- [x] web/catalog.html asset browser for decoded assets (tools/make_catalog.py; serve the folder, e.g. python3 -m http.server, and open /web/catalog.html: maps + objects + random-battle groups, enemies, sprite sheets, dialogue, menu text, items, songs/effects with recordings from out/)
- Random battles happen only where 00:E20F[map] != 0, except maps 22-25, 29, 2F and 53+ (00:E200 -> D0AC): 25 maps (02-05 08 0B-0D 0F 10 12 13 17-19 26 2D 38 39 3C 42 48 49 4F 52) plus the world map
- [x] Ph6 play session, opening through map 6D: 0 logic gaps (see Play session)
- [x] Ph6: map 6D, Corneo's mansion: the bot put actors off the map (added scroll to whole-map positions); fixed, and the scene played (flags 3B-3D)
- [x] Ph6: the rest of the game, to the ending (58,781,034 frames; see Play session)
- [x] Ph6 open: who sets flag FD on map 8F (talk to actor 7; no SET_FLAG/MSG_ONCE FD; 8F's handler 00:A7F0 runs second-table scripts via 9F7E)
- [x] Ph6 open: map 8F's scripted battles against party members 1-7 (no op 13 formation names them)
- [x] Ph6 open: random battles with enemies 99 (x3, x4) and 50 on the world map, 59 on map 2D, outside the groups
- [x] Ph6 open: script pointers 00:FF32 / FF3B / FF8B and 02:FF8B (FF8B held 357,796 frames)
- [x] Ph6 open: what unequipped every character's materia during the run: story op 1F (remove party member), by design
- [x] Great Glacier collapse (map 48 -> 5A): arrival counter $6021, event 02:E02 (no timer)

- [x] Source disassembly src/ that reassembles byte-identical (`make`; see Source disassembly)
- [x] src/: systematic names (tables, copies, far calls, locals, save-field RAM; see Source disassembly, Names)
- [x] src/: macros for scripts, music and battle tables (see Source disassembly, Macros)
- [x] src/: graphics as files (src/gfx: CHR as PNG, nametables binary; see Source disassembly, Graphics)
- [x] src/gfx: enemy and battle animation graphics records (32-35), glyph font (08/09), screens 7-11, collision maps
- [x] src/gfx: window tiles 01:FB71 and animated tiles 01:F113-F712 as PNG files
- [x] src/: bank 04 hand-named: all 230 SubXXXX (battle, damage numbers, enemy drawing, animations, messages, the
  leftover field-menu copy A5DA-BFFF), spread to 64 copies in 0E and the signed multiply in 00 (names04 list via rename.py;
  "inferred" in a labels.csv comment = from reading the code only)
- [x] src/: every SubXXXX routine named (all 736; banks 0E, 03, 00, 02, 09 on 2026-11-29)
- [x] src/: every LXXXX / DXXXX label named (2026-11-29): 2,174 automatically (rules in README "Names": incbin
  file 658, map header part 528, pointer table entry 458, data read by a routine 216, jump target in a routine 314),
  the rest by hand (bank entry points BattleEntry, Bank0EEntry0, ShopEntry, TitleEntry; dialogue set pointers
  MsgSet_X; EncReplace_AE00/B600; FontChr; MsgBox10/20/30 tile layouts and their pointer bytes; dead-code copies
  RandCopy, Mul16SignedCopy, EnemyAttributesCopy, SetAttrBitsCopy, ReadMapHeaderCopy, OldTextBox). Three labels
  nothing uses stay because removing them would merge local-label scopes (StreamColumnLeft_C909/C965,
  ClearDBDC3_DACF). Zero page: $8E-$90 zp_num_*, $AB zp_num_width, $B0-$B3 zp_math_a/b, $B6-$B9 zp_prod_0-3,
  $C5/$C6 zp_snd_ptr, $C7/$C8 zp_track (1,435 operands). Still numbers: the scratch bytes $00-$12 (pointer at $02,
  temporaries) and about 40 work bytes used by a few routines each ($2D $53 $57 $63 $69 $6A $8D $91 $97 $9A-$9D $AD)
- [x] zero page: name the work bytes left as numbers (2026-11-29). Named: $2D zp_vram_queue_on (every VRAM queue
  writer sets it to FF; both flush routines skip while it is 0) and $AD zp_sprite_x (x for the sprite drawers, y is
  $AC), 161 operands. Left as numbers on purpose, because each routine uses them for something else: $53 (text
  drawing mode flag in bank 03, set by NewlineCheck), $57 (cell coordinate in TakeDoor / BlockedByActor*), $63 (NPC
  step / pose / collision scratch), $69 $6A (string pointer in DialogueSetPtr, a count or column elsewhere), $8D $91
  (script and animation op arguments), $97 (list row / turn slot), $9A-$9D (sprite copy, attribute bits, loop
  counters).
- [x] src/: check the 224 "inferred" names in tools/emu (2026-11-29, tools/watch_calls.py: what each call writes,
  from save states, made saves and power-on; field, menus, all shop kinds, inn, save, battles, dialogue, scrolling,
  sound). 176 were checked (8 bank 02 copies through their bank 00 twin): 47 renamed where the name was wrong (the bank 03 "map-object animation" is NPC
  walking; StepXEdge = WalkXToCenter; PlaceActorAt = ActorBehindAhead; LoadMapObjects = TakeDoorRecord;
  ClearTargetArea = ClearEnemyTiles; DrawCommandMenu = DrawCommandIcon; ListFlaggedEntries = ListFreeMateria;
  EquipInList = DrawGradeIcon; PageArrowBlink = PageArrowBob; EnvPtrHi = ApuWriteC8; ...), the rest marked
  "checked in emu"; bank 04's "leftover" item and magic pages are the battle menus
- [x] src/: the 48 names still "inferred" (2026-11-29, watch_calls.py --poke to force the case: EXP, items,
  materia, spell uses, weapon uses, flags, positions): 21 seen (Ether in battle opens the target's spells =
  EtherPickSpell; LevelUpStats only sets max HP = LevelUpMaxHp; the menu's Party option is a member-order screen,
  not save slots = PartyOrderScreen, DrawPartyList, PartyPick/SwapCursor, ClearPartyList; weapon level-up =
  WeaponLvClearMax, WeaponBarDrain, DrawWeaponUseBar, DrawWeaponPower; DrawSpellCost draws uses left =
  DrawSpellUses; OverrideTail = FillEnemyPairs; ObjFacingAllowed turns the NPC to the player = NpcTurnToTalk;
  CheckObjects = OpenChest; BoneDigActor = BoneDigMarker; map 01's scene lowers a ladder = MapField01Ladder,
  QueueLadderRows; QueueTileRun3 = QueueTile3Times; QueueDivider239A = ClearPageNo239A), 7 bank 02 copies through
  their bank 00 twin (same instructions). Dead code, marked so: bank 04's field-menu copy (entry 04:8000, nothing
  enters it: DrawMenuCursor, the status screen, ItemMenu) and the field-only paths of its MagicMenu; 0E:8197 (a
  DrawBigNumber copy nobody calls, so 0E's UploadDigitTiles); 03:RestoreBoxRows (only the leftover menu reader
  9851); 03:WriteSfxRegs (channel flag 02 is never set). 8 still "inferred": PlayerCell 00/02 (script op 27, 35
  scripts; a made save on map 02 drew garbage), QueueCharBottom/QueueCharAttr (a text character at column 31
  with the second half in the other nametable: needs an odd 8-pixel scroll), PacerTurnH/V, PacerCheckH/V
- [x] Field: kind 1/2 NPC pacers (2026-11-29): none in any map actor list (166 maps) or in the 0300 page of any of
  45,018 bot save states (walk kinds seen: 0, 3, 4, 0F), so PacerTurnH/V and PacerCheckH/V are dead in practice
- [x] Field: script op 27 and a bank 2 op 14 walk in tools/emu (2026-11-29): op 27 walks the player to a cell
  (PlayerCell = WalkPlayerToCell; macro WALK_TO_CELL), op 14 walks an actor with the player step code (WALK_AS_PLAYER);
  map 2D script 90 ran bank 2's copy. The text split case (QueueCharBottom/Attr = QueueGlyphWrapLow/High) needs a
  two-byte glyph at column 31: forced by patching a text read, it leaves a malformed VRAM queue (the demake's shorter
  text records), but no string has two-byte glyphs. No "inferred" names are left
- [x] src/: bank 01 map object lists (8000) and battle animation scripts (8006) as records
- [x] src/: bank 34 gaps between enemy records (11.7 KB plain; 2026-11-29): almost all of it is records the table
  uses, left plain because they overlap: the battle code uploads byte 2's full tile count (04:96D3), and the 12x18
  records (10 14 1D-22) count more tiles than they draw, so their CHR runs on into the next records; 11 and 1C start
  inside enemy 06's and 01's CHR. Headers, maps, attributes and palettes of 10 14 1D-22 are now ENEMY_GFX records
  (EnemyGfx_10 ...; their CHR stays plain). Unused: EnemyGfxUnused 8E6B-9031, a whole 6x6 record no entry points
  to (enemy 0E, the hack's Lugia2009, shares 00's picture B8F0, so it is probably 0E's pre-hack picture), and
  C4D6-C601 (stray pixels, then zeros). Bank 33 E8F9-FEFF (5.6 KB) is zeros: free
- [x] src/: the remaining plain .byte tables in the program banks (00 2.1 KB, 02 2.2 KB, 03 3.9 KB, 04 2.7 KB, 0E 2.7 KB)
  (2026-11-30): every labelled plain block in banks 00 02 03 04 0E has a name and a one-line description (labels.csv
  and a comment above it in src/), split into one row per entry where it is a table. Notable: box frames
  BoxFrame28x6/8x12/16x4 (value + A6 = tile), DialogueSets (bank, group) pairs, the arrow sprite tiles loaded into
  tile EF, the pointing-hand cursor tiles (HandCursorTiles, 2x2 sprites), the 'Miss' 1-bit glyphs, GaugeStyles (the
  six bar gauges DrawGauge draws: ends, fill tiles, length), VolumeScale (16 x 16 curve level x channel volume),
  PeriodLo (94 notes; PeriodLoNext = +1 is the vibrato step), ItemInfo (kind, party bit, amount by item id),
  ItemHealAmounts 200 500 1000 9999 400 9999, EtherAmounts 5 99 99, ExpWhenAhead / ExpWhenBehind (exp per enemy by
  level gap), FleeChanceAhead / Behind (escape % by level gap), WeaponRanges + WeaponLevels (the level-up weapon
  gift), MateriaStatBonuses (read only by the NOPed-out bonus code), GradeThresholds (equip-screen grade icons),
  the encounter re-pick tables (WorldEnemyPairsA/B, EncPairByEnemy, EncPairByRepick, EncOverrideScreens), the save
  slot address tables, and the many cursor-position and nametable-address lists of the menus. Count tables that
  held RAM addresses are now `.word helmets-1, ...`. Found on the way: 0E:93D5 is dead code (a copy of
  DrawSprite2x2Y1), the CallMenu / RunBattle stubs copy 49 bytes so some bytes after them go along unused, and the
  "EnemyCursor" routine actually points at party members (now PartyTargetCursor).
  - [x] pointers hidden in plain bytes (2026-11-29): 6 lda/sta pointer pairs (0E: WideBoxTiles, TwoBoxTiles,
    FrameAttrs1/2, MagicBoxTiles; 04: MagicBoxTiles) are now <Label/>Label, and 6 word tables read as lo/hi by index
    are .word Label lines (03 SoundCommandTable, DrumTables, EnvelopeTables, DD732; 00 DE67A; 02 DE149). They were
    missed because the tracer only converts entries it sees used and the shift test compares video, not sound.
    SoundCommandTable's last 5 entries and routine 0 (9D76-9D81, JSR ClearSoundBusy) had been disassembled as
    ldy/lda; routine 5 (9E7D, lda $6E06 / sta $6F02 / rts) was plain bytes
  - [x] sound (2026-11-29): DrumTables (6 noise drum kits InstrD0-D5) and EnvelopeTables (InstrE0-E9) are INSTR_REC
    records (envelope pointer, register 0, register 1) with labelled step envelopes EnvSteps0-7 and volume curves
    VolCurve0-9; the opcode D9 sound header at B111 is SoundD9_0. The shift test compares the sound driver's APU
    register shadows every frame
  - [x] the rest of the plain bytes checked for pointers (see Source disassembly: static audit); dead code, dead
    scripts and misdecoded song data converted. What is left plain is numeric tables, padding ($30 / $60 / $FF
    runs), CHR / tile layouts and the unreached song bytes inside songs
- [x] README.md and `make check` / `make check-full` (tools/check_src.py)
- [x] src/ frozen as the hand-edited source; tools/rename.py renames in src/ and labels.csv together
- [x] src/ shiftable: pointers as labels (traced + decoders), fixed tails, `make shifttest` (see Source disassembly)
- [x] src/: longer shift tests (2026-11-30). `shift_test.py --from STATE` turns a bot save state into a battery
  save for each build (actor frame pointers and the 7FF0 routine translated), picks Continue and replays the bot;
  tools/long_shift.sh runs ten states from maps 0D-84 for 300,000 frames each. Results on the final build:
  - same frame for frame and in sound: 0D, 18, 19, 84, 4B (300,000 frames each) and 54 (17,982: the bot's game
    over; record() now caches a short recording under its real length too, which had crashed the replay).
    State 18 failed before the map actor lists were labelled (map 17 drew garbage) and passes since.
  - 3A and 12_27011859: the sound driver's null envelope pointers read zero page (see Sound: driver quirk with an
    effect), and the extra NMI work costs a lag frame later in a battle. With those slots pointed at the same bytes in
    both builds every frame, both match (18,970 and 16,000 frames).
  - 12_34013305 and 12_20000731: one lag frame more in the moved build, on a battle-loading black screen (frame
    19189) and in a battle animation (42523). The screens are the same up to there; then the frame counter and the
    random numbers are one frame apart, damage rolls differ (782 vs 857, 914 vs Miss) and the replayed keys no
    longer fit. For 12_34013305, moving any half of the banks alone (00-1F, 20-3F, and the halves of those) does not reproduce it;
    only moving both does, so it is cycles added up across moved code (branches and indexed reads crossing pages
    differently), not a broken pointer, which would show with the half that holds it. A frame-exact replay can't
    get past such a frame; these runs are good evidence up to it.
  - Three more map 12 states between and after those (tools/long_shift.sh now runs 13): 12_30637728 and 12_36621994
    match for all 300,000 frames, frames and sound. 12_23504577 runs to frame 33405, a black transition screen with
    the music fading, where the moved build is one frame ahead (the original takes a lag frame there); from 36378 the
    original meets a random battle the moved build doesn't. Not the sound quirk (it stays with the null slots
    neutralized). Bisecting over banks narrows it to bank 04 alone (battle code): with only bank 04 moved the frame
    counter splits at the same frame, so it is that bank's code crossing pages differently, not a pointer (a moved
    bank with a bad pointer shows garbage, not a frame of timing).

### Documentation
- [x] docs/architecture_exe.md (written; tools/check_arch_doc.py checks it)
