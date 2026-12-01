; macros for field scripts (banks 00, 02) and music/sound commands (bank 03); first written by tools/src_macros.py
.ifndef MACROS_INC
MACROS_INC = 1

; instrument record (bank 03 DrumTables / EnvelopeTables, read by INSTR a b: table a, record b): envelope
; pointer (step envelope on noise and bit-6 tables, 16-byte volume curve on EnvelopeTables; $0000 = none), then
; register 0 (duty/volume; noise: the period byte) and register 1 (sweep)
.macro INSTR_REC env, reg0, reg1
    .word env
    .byte reg0, reg1
.endmacro

; music notes: NOTE name[, extra]; the name is the note byte as stored (byte $40 + index, index 0 = A1),
; before the track's TRANSPOSE (the line comment gives the pitch heard when it differs; the triangle
; channel sounds an octave lower). Bytes $80-$BF (index 64+) are followed by one more byte.
A1    = $40
As1   = $41
B1    = $42
C2    = $43
Cs2   = $44
D2    = $45
Ds2   = $46
E2    = $47
F2    = $48
Fs2   = $49
G2    = $4A
Gs2   = $4B
A2    = $4C
As2   = $4D
B2    = $4E
C3    = $4F
Cs3   = $50
D3    = $51
Ds3   = $52
E3    = $53
F3    = $54
Fs3   = $55
G3    = $56
Gs3   = $57
A3    = $58
As3   = $59
B3    = $5A
C4    = $5B
Cs4   = $5C
D4    = $5D
Ds4   = $5E
E4    = $5F
F4    = $60
Fs4   = $61
G4    = $62
Gs4   = $63
A4    = $64
As4   = $65
B4    = $66
C5    = $67
Cs5   = $68
D5    = $69
Ds5   = $6A
E5    = $6B
F5    = $6C
Fs5   = $6D
G5    = $6E
Gs5   = $6F
A5    = $70
As5   = $71
B5    = $72
C6    = $73
Cs6   = $74
D6    = $75
Ds6   = $76
E6    = $77
F6    = $78
Fs6   = $79
G6    = $7A
Gs6   = $7B
A6    = $7C
As6   = $7D
B6    = $7E
C7    = $7F
Cs7   = $80
D7    = $81
Ds7   = $82
E7    = $83
F7    = $84
Fs7   = $85
G7    = $86
Gs7   = $87
A7    = $88
As7   = $89
B7    = $8A
C8    = $8B
Cs8   = $8C
D8    = $8D
Ds8   = $8E
E8    = $8F
F8    = $90
Fs8   = $91
G8    = $92
Gs8   = $93
A8    = $94
As8   = $95
B8    = $96
C9    = $97
Cs9   = $98
D9    = $99
Ds9   = $9A
E9    = $9B
F9    = $9C
Fs9   = $9D
G9    = $9E
Gs9   = $9F
A9    = $A0
As9   = $A1
B9    = $A2
C10   = $A3
Cs10  = $A4
D10   = $A5
Ds10  = $A6
E10   = $A7
F10   = $A8
Fs10  = $A9
G10   = $AA
Gs10  = $AB
A10   = $AC
As10  = $AD
B10   = $AE
C11   = $AF
Cs11  = $B0
D11   = $B1
Ds11  = $B2
E11   = $B3
F11   = $B4
Fs11  = $B5
G11   = $B6
Gs11  = $B7
A11   = $B8
As11  = $B9
B11   = $BA
C12   = $BB
Cs12  = $BC
D12   = $BD
Ds12  = $BE
E12   = $BF
.macro NOTE n, extra
    .byte n
    .ifnblank extra
    .byte extra
    .endif
.endmacro
; noise channel: DRUM n[, extra] = byte $40 + n (n 64+ is followed by one more byte)
.macro DRUM n, extra
    .byte $40 + n
    .ifnblank extra
    .byte extra
    .endif
.endmacro
; hp, atk, def, matk, mdef, spd (u16), immunity nibbles, weakness (low) / armor class mask (high)
.macro COMBATANT hp, atk, def, matk, mdef, spd, immune, weak_class
    .word hp
    .word atk
    .word def
    .word matk
    .word mdef
    .word spd
    .byte immune
    .byte weak_class
.endmacro
; enemy / battle animation graphics record: rows, cols (8x8 tiles), tile count, offsets of tiles, attributes, palette, tile map
.macro ENEMY_GFX rows, cols, tiles, chr_ofs, attr_ofs, pal_ofs, map_ofs
    .byte rows
    .byte cols
    .byte tiles
    .byte chr_ofs
    .byte attr_ofs
    .byte pal_ofs
    .byte map_ofs
.endmacro
; 3 enemy ids
.macro ENEMY_GROUP enemy1, enemy2, enemy3
    .byte enemy1
    .byte enemy2
    .byte enemy3
.endmacro
; physical power, 3 spells
.macro ENEMY_MOVES power, spell1, spell2, spell3
    .byte power
    .byte spell1
    .byte spell2
    .byte spell3
.endmacro
.macro EXP_NEED value, unused
    .byte ^(value), unused, <(value), >(value)
.endmacro
; layout, {3 party ids + 1}, {4 enemy ids}, {4 levels}
.macro FORMATION layout, party, enemies, levels
    .byte layout
    .byte party
    .byte enemies
    .byte levels
.endmacro
; enemy level range (lo, hi)
.macro LEVEL_RANGE lo, hi
    .byte lo
    .byte hi
.endmacro
; first enemy group, number of groups
.macro MAP_GROUPS first, count
    .byte first
    .byte count
.endmacro
; power (u16), max PP, flags (bit 0 all, bit 1 heal), growth
.macro SPELL power, max_pp, flags, growth
    .word power
    .byte max_pp
    .byte flags
    .byte growth
.endmacro
; power, level needed to drop, growth per level, byte 3 (copied to 6F28, never read)
.macro WEAPON power, drop_level, growth, b3
    .byte power
    .byte drop_level
    .byte growth
    .byte b3
.endmacro
.macro L0
    .byte $00
.endmacro
.macro L1
    .byte $01
.endmacro
.macro W1
    .byte $01
.endmacro
.macro L2
    .byte $02
.endmacro
.macro W2
    .byte $02
.endmacro
.macro L3
    .byte $03
.endmacro
.macro W3
    .byte $03
.endmacro
.macro L4
    .byte $04
.endmacro
.macro W4
    .byte $04
.endmacro
.macro L5
    .byte $05
.endmacro
.macro W5
    .byte $05
.endmacro
.macro L6
    .byte $06
.endmacro
.macro W6
    .byte $06
.endmacro
.macro L7
    .byte $07
.endmacro
.macro W7
    .byte $07
.endmacro
.macro L8
    .byte $08
.endmacro
.macro W8
    .byte $08
.endmacro
.macro L9
    .byte $09
.endmacro
.macro W9
    .byte $09
.endmacro
.macro L10
    .byte $0A
.endmacro
.macro L11
    .byte $0B
.endmacro
.macro L12
    .byte $0C
.endmacro
.macro L13
    .byte $0D
.endmacro
.macro L14
    .byte $0E
.endmacro
.macro L15
    .byte $0F
.endmacro
.macro W15
    .byte $0F
.endmacro
.macro L16
    .byte $10
.endmacro
.macro W16
    .byte $10
.endmacro
.macro L17
    .byte $11
.endmacro
.macro L18
    .byte $12
.endmacro
.macro L19
    .byte $13
.endmacro
.macro L20
    .byte $14
.endmacro
.macro W20
    .byte $14
.endmacro
.macro L21
    .byte $15
.endmacro
.macro W22
    .byte $16
.endmacro
.macro L23
    .byte $17
.endmacro
.macro L24
    .byte $18
.endmacro
.macro L25
    .byte $19
.endmacro
.macro L26
    .byte $1A
.endmacro
.macro L27
    .byte $1B
.endmacro
.macro L28
    .byte $1C
.endmacro
.macro L30
    .byte $1E
.endmacro
.macro L32
    .byte $20
.endmacro
.macro L33
    .byte $21
.endmacro
.macro L36
    .byte $24
.endmacro
.macro L37
    .byte $25
.endmacro
.macro L38
    .byte $26
.endmacro
.macro L39
    .byte $27
.endmacro
.macro L40
    .byte $28
.endmacro
.macro L42
    .byte $2A
.endmacro
.macro L44
    .byte $2C
.endmacro
.macro L45
    .byte $2D
.endmacro
.macro L48
    .byte $30
.endmacro
.macro W48
    .byte $30
.endmacro
.macro L49
    .byte $31
.endmacro
.macro L60
    .byte $3C
.endmacro
.macro L63
    .byte $3F
.endmacro
.macro P42
    .byte $42
.endmacro
.macro P44
    .byte $44
.endmacro
.macro P45
    .byte $45
.endmacro
.macro P46
    .byte $46
.endmacro
.macro P47
    .byte $47
.endmacro
.macro P48
    .byte $48
.endmacro
.macro P49
    .byte $49
.endmacro
.macro P4A
    .byte $4A
.endmacro
.macro P4B
    .byte $4B
.endmacro
.macro P4C
    .byte $4C
.endmacro
.macro P4D
    .byte $4D
.endmacro
.macro P4E
    .byte $4E
.endmacro
.macro P4F
    .byte $4F
.endmacro
.macro P50
    .byte $50
.endmacro
.macro P51
    .byte $51
.endmacro
.macro P52
    .byte $52
.endmacro
.macro P53
    .byte $53
.endmacro
.macro P54
    .byte $54
.endmacro
.macro P56
    .byte $56
.endmacro
.macro P58
    .byte $58
.endmacro
.macro P5C
    .byte $5C
.endmacro
.macro P5D
    .byte $5D
.endmacro
.macro P5F
    .byte $5F
.endmacro
.macro P66
    .byte $66
.endmacro
.macro P67
    .byte $67
.endmacro
.macro P68
    .byte $68
.endmacro
.macro P6B
    .byte $6B
.endmacro
.macro P6D
    .byte $6D
.endmacro
.macro P72
    .byte $72
.endmacro
.macro P73
    .byte $73
.endmacro
.macro P74
    .byte $74
.endmacro
.macro P76
    .byte $76
.endmacro
.macro P78
    .byte $78
.endmacro
.macro P79
    .byte $79
.endmacro
.macro P7D
    .byte $7D
.endmacro
.macro P7E
    .byte $7E
.endmacro
.macro P7F
    .byte $7F
.endmacro
.macro PITCH p1
    .byte $C0, p1
.endmacro
.macro PITCH_REL p1
    .byte $C1, p1
.endmacro
.macro FINE_REL p1
    .byte $C3, p1
.endmacro
.macro VOL p1
    .byte $C4, p1
.endmacro
.macro VOL_REL p1
    .byte $C5, p1
.endmacro
.macro GATE p1
    .byte $C7, p1
.endmacro
.macro REST
    .byte $C9
.endmacro
.macro KEY_ON
    .byte $CA
.endmacro
.macro RELEASE
    .byte $CB
.endmacro
.macro TEMPO p1
    .byte $CC, p1
.endmacro
.macro INSTR p1, p2
    .byte $CD, p1, p2
.endmacro
.macro LOOP_A p1, p2
    .byte $CE, p1, <(p2), >(p2)
.endmacro
.macro LOOP_B p1, p2
    .byte $CF, p1, <(p2), >(p2)
.endmacro
.macro END_SONG
    .byte $D0
.endmacro
.macro TRANSPOSE_REL p1
    .byte $D2, p1
.endmacro
.macro END_TRACK
    .byte $D3
.endmacro
.macro SWEEP p1
    .byte $D4, p1
.endmacro
.macro TRANSPOSE p1
    .byte $D8, p1
.endmacro
.macro VIBRATO p1, p2, p3, p4
    .byte $DB, p1, p2, p3, p4
.endmacro
.macro VIBRATO_5 p1, p2, p3, p4, p5
    .byte $DB, p1, p2, p3, p4, p5
.endmacro
.macro RELTIME p1
    .byte $DE, p1
.endmacro
.macro LOOP_BREAK p1, p2
    .byte $DF, p1, <(p2), >(p2)
.endmacro
.macro SFX_REG1 p1
    .byte $E0, p1
.endmacro
.macro SFX_REG2 p1
    .byte $E1, p1
.endmacro
.macro SFX_REG3 p1
    .byte $E2, p1
.endmacro
.macro SFX_REG0 p1
    .byte $E3, p1
.endmacro
.macro CMD_E4
    .byte $E4
.endmacro
.macro OP_00
    .byte $00
.endmacro
.macro POS_TRIGGER facing, px, py, cells
    .byte $01, facing, >(px), <(px), >(py), <(py), cells
.endmacro
.macro REQUIRE_SET p1
    .byte $02, p1
.endmacro
.macro REQUIRE_CLEAR p1
    .byte $03, p1
.endmacro
.macro MSG_LIST p1, list
    .byte $04
    .byte p1
    .ifnblank list
    .byte list
    .endif
    .byte $FF
.endmacro
.macro TAKE_DOOR p1
    .byte $05, p1
.endmacro
.macro SET_FLAG p1
    .byte $06, p1
.endmacro
.macro CLEAR_FLAG p1
    .byte $07, p1
.endmacro
.macro OP_08 p1, p2, p3
    .byte $08, p1, p2, p3
.endmacro
.macro PLACE_ACTOR actor, pose, px, py
    .byte $09, actor, pose, >(px), <(px), >(py), <(py)
.endmacro
.macro HIDE_ACTORS list
    .byte $0A
    .ifnblank list
    .byte list
    .endif
    .byte $FF
.endmacro
.macro WAIT p1
    .byte $0B, p1
.endmacro
.macro MOVE p1, p2
    .byte $0C, p1, p2
.endmacro
.macro REQUIRE_A_BUTTON
    .byte $0D
.endmacro
.macro OP_0E p1
    .byte $0E, p1
.endmacro
.macro OP_0F p1
    .byte $0F, p1
.endmacro
.macro REQUIRE_FACING p1
    .byte $10, p1
.endmacro
.macro FADE_OUT
    .byte $11
.endmacro
.macro FADE_IN
    .byte $12
.endmacro
.macro BATTLE p1, p2, p3
    .byte $13, p1, p2, p3
.endmacro
.macro WALK_AS_PLAYER p1, p2, p3
    .byte $14, p1, p2, p3
.endmacro
.macro OP_16 p1, p2, p3
    .byte $16, p1, p2, p3
.endmacro
.macro OP_18 p1, p2, p3, p4, p5, p6
    .byte $18, p1, p2, p3, p4, p5, p6
.endmacro
.macro OP_19 p1
    .byte $19, p1
.endmacro
.macro YESNO_CONTINUE p1, p2, p3
    .byte $1A, p1, p2, p3
.endmacro
.macro GIVE_KEY_ITEM p1
    .byte $1B, p1
.endmacro
.macro PARTY_ADD p1, p2
    .byte $1C, p1, p2
.endmacro
.macro USE_KEY_ITEM_HERE p1, p2, p3
    .byte $1E, p1, p2, p3
.endmacro
.macro PARTY_REMOVE p1
    .byte $1F, p1
.endmacro
.macro OP_20 p1
    .byte $20, p1
.endmacro
.macro GIVE_GIL p1, p2, p3
    .byte $21, p1, p2, p3
.endmacro
.macro YESNO_GOTO p1, p2, p3, p4
    .byte $23, p1, p2, p3, p4
.endmacro
.macro TAKE_GIL p1, p2, p3, p4, p5
    .byte $24, p1, p2, p3, p4, p5
.endmacro
.macro REQUIRE_ITEM p1, p2
    .byte $25, p1, p2
.endmacro
.macro OP_26 p1, p2, p3, p4
    .byte $26, p1, p2, p3, p4
.endmacro
.macro WALK_TO_CELL p1, p2
    .byte $27, p1, p2
.endmacro
.macro MSG_ONCE p1, p2, p3, p4, p5
    .byte $28, p1, p2, p3, p4, p5
.endmacro
.macro MSG_RANGE p1, p2, p3
    .byte $29, p1, p2, p3
.endmacro
.macro OP_2A p1, p2
    .byte $2A, p1, p2
.endmacro
.macro REQUIRE_COUNTER p1
    .byte $2C, p1
.endmacro
.macro INC_COUNTER
    .byte $2D
.endmacro
.macro DEC_COUNTER
    .byte $2E
.endmacro
.macro OP_2F p1
    .byte $2F, p1
.endmacro
.macro OP_30
    .byte $30
.endmacro
.macro OP_31 p1
    .byte $31, p1
.endmacro
.macro OP_32 p1
    .byte $32, p1
.endmacro
.macro IF_CLEAR_RUN p1, p2
    .byte $33, p1, p2
.endmacro
.macro OP_34 p1, list
    .byte $34
    .byte p1
    .ifnblank list
    .byte list
    .endif
    .byte $FF
.endmacro
.macro SET_VEHICLE p1
    .byte $37, p1
.endmacro
.macro REQUIRE_VEHICLE p1
    .byte $38, p1
.endmacro
.macro PARK_VEHICLE p1
    .byte $39, p1
.endmacro
.macro OP_3A p1, list, p3
    .byte $3A
    .byte p1
    .ifnblank list
    .byte list
    .endif
    .byte $FF
    .byte p3
.endmacro
.macro RESET
    .byte $3B
.endmacro
.macro OP_3C p1
    .byte $3C, p1
.endmacro
.macro OP_3D p1
    .byte $3D, p1
.endmacro
.macro OP_3E
    .byte $3E
.endmacro
.macro END_SCRIPT
    .byte $FF
.endmacro

; Bone Village dig spot (00:BoneDigSpots): story flag set when dug, whole-map pixel x, y (stored high byte first)
.macro DIG_SPOT flag, xpos, ypos
    .byte flag, >(xpos), <(xpos), >(ypos), <(ypos)
.endmacro

; map actor list record (10 bytes, copied to the 0300 actor records by LoadMapActors; FF ends a list):
; four kind/state bytes, x and y in whole-map pixels (the loader keeps the high nibble of each low byte), sprite frame data
.macro MAP_ACTOR b0, b1, b2, b3, xpos, ypos, frames
    .byte b0, b1, b2, b3
    .word xpos, ypos, frames
.endmacro

.endif
