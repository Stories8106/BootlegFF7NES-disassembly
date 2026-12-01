; Bank 18  (file offset $0C0010)
; first written by tools/make_src.py (code/data split by tools/trace_code.py, data layouts by tools/src_data.py);
; edited by hand since. Address comments are where a line was in the original ROM
.include "ram.inc"
.include "macros.inc"
.segment "BANK18"

MapHeaders:
    .word MapHeader_20, MapHeader_21, MapHeader_22, MapHeader_23    ; 8000
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$40,$40                   ; 8008
MapHeader_20:
    .byte $02,$02,$00,$00,$00,$01,$00,$00,<(MapColl_20),>(MapColl_20),<(MapActors_20),>(MapActors_20),<(Map_obj_18_92B1),>(Map_obj_18_92B1); 8012 map 20 header: 2x2 screens, 1 palettes/CHR sets, collision 9431, actors 8036, CHR 92B1
MapHeader_20_NT:
    .word MapNT_20_0, MapNT_20_1, MapNT_20_2, MapNT_20_3            ; 8020
MapHeader_20_Attr:
    .word MapAttr_20_0, MapAttr_20_1, MapAttr_20_2, MapAttr_20_3    ; 8028
MapHeader_20_ObjPal:
    .word Map_obj_18_92B1+272                                                 ; 8030
MapHeader_20_BgPal:
    .word Map_obj_18_92B1+256                                                 ; 8032
MapHeader_20_BgChr:
    .word MapCHR_20_0                                               ; 8034
MapActors_20:
    MAP_ACTOR $00, $03, $00, $00, $0080, $0080, Map_obj_18_92B1+288; 8036
    .byte $FF                                                   ; 8040 end
MapNT_20_0:
    .incbin "gfx/maps/20_0.nt"              ; 8041-8400 (960 bytes)
MapNT_20_1:
    .incbin "gfx/maps/20_1.nt"              ; 8401-87C0 (960 bytes)
MapNT_20_2:
    .incbin "gfx/maps/20_2.nt"              ; 87C1-8B80 (960 bytes)
MapNT_20_3:
    .incbin "gfx/maps/20_3.nt"              ; 8B81-8F40 (960 bytes)
MapAttr_20_0:
    .incbin "gfx/maps/20_0.atr"             ; 8F41-8F80 (64 bytes)
MapAttr_20_1:
    .incbin "gfx/maps/20_1.atr"             ; 8F81-8FC0 (64 bytes)
MapAttr_20_2:
    .incbin "gfx/maps/20_2.atr"             ; 8FC1-9000 (64 bytes)
MapAttr_20_3:
    .incbin "gfx/maps/20_3.atr"             ; 9001-9040 (64 bytes)
MapCHR_20_0:
    .incbin "gfx/maps/bg_18_9041.chr"       ; 9041-92B0 (624 bytes)
Map_obj_18_92B1:
    .incbin "gfx/maps/obj_18_92B1.chr"      ; 92B1-9430 (384 bytes)
MapColl_20:
    .incbin "data/collision/20.col"         ; 9431-9610 (480 bytes)
MapHeader_21:
    .byte $02,$02,$00,$00,$00,$01,$00,$00,<(MapColl_21),>(MapColl_21),<(MapActors_21),>(MapActors_21),<(Map_obj_18_A9F2),>(Map_obj_18_A9F2); 9611 map 21 header: 2x2 screens, 1 palettes/CHR sets, collision B302, actors 9635, CHR A9F2
MapHeader_21_NT:
    .word MapNT_21_0, MapNT_21_1, MapNT_21_2, MapNT_21_3            ; 961F
MapHeader_21_Attr:
    .word MapAttr_21_0, MapAttr_21_1, MapAttr_21_2, MapAttr_21_3    ; 9627
MapHeader_21_ObjPal:
    .word Map_obj_18_A9F2+1728                                                ; 962F
MapHeader_21_BgPal:
    .word Map_obj_18_A9F2+1712                                                ; 9631
MapHeader_21_BgChr:
    .word MapCHR_21_0                                               ; 9633
MapActors_21:
    MAP_ACTOR $00, $03, $00, $00, $0080, $0080, Map_obj_18_A9F2+1744; 9635
    MAP_ACTOR $00, $06, $00, $00, $0010, $0100, Map_obj_18_A9F2+1840; 963F
    MAP_ACTOR $00, $06, $00, $00, $0150, $0120, Map_obj_18_A9F2+1936; 9649
    MAP_ACTOR $00, $06, $22, $00, $0030, $00E0, Map_obj_18_A9F2+2032; 9653
    MAP_ACTOR $00, $03, $00, $00, $00B0, $0120, Map_obj_18_A9F2+2128; 965D
    MAP_ACTOR $00, $09, $00, $00, $0100, $0150, Map_obj_18_A9F2+2224; 9667
    .byte $FF                                                   ; 9671 end
MapNT_21_0:
    .incbin "gfx/maps/21_0.nt"              ; 9672-9A31 (960 bytes)
MapNT_21_1:
    .incbin "gfx/maps/21_1.nt"              ; 9A32-9DF1 (960 bytes)
MapNT_21_2:
    .incbin "gfx/maps/21_2.nt"              ; 9DF2-A1B1 (960 bytes)
MapNT_21_3:
    .incbin "gfx/maps/21_3.nt"              ; A1B2-A571 (960 bytes)
MapAttr_21_0:
    .incbin "gfx/maps/21_0.atr"             ; A572-A5B1 (64 bytes)
MapAttr_21_1:
    .incbin "gfx/maps/21_1.atr"             ; A5B2-A5F1 (64 bytes)
MapAttr_21_2:
    .incbin "gfx/maps/21_2.atr"             ; A5F2-A631 (64 bytes)
MapAttr_21_3:
    .incbin "gfx/maps/21_3.atr"             ; A632-A671 (64 bytes)
MapCHR_21_0:
    .incbin "gfx/maps/bg_18_A672.chr"       ; A672-A9F1 (896 bytes)
Map_obj_18_A9F2:
    .incbin "gfx/maps/obj_18_A9F2.chr"      ; A9F2-B301 (2320 bytes)
MapColl_21:
    .incbin "data/collision/21.col"         ; B302-B4E1 (480 bytes)
MapHeader_22:
    .byte $02,$02,$00,$00,$00,$01,$00,$00,<(MapColl_22),>(MapColl_22),<(MapActors_22),>(MapActors_22),<(Map_obj_18_C80D),>(Map_obj_18_C80D); B4E2 map 22 header: 2x2 screens, 1 palettes/CHR sets, collision CD2D, actors B506, CHR C80D
MapHeader_22_NT:
    .word MapNT_22_0, MapNT_22_1, MapNT_22_2, MapNT_22_3            ; B4F0
MapHeader_22_Attr:
    .word MapAttr_22_0, MapAttr_22_1, MapAttr_22_2, MapAttr_22_3    ; B4F8
MapHeader_22_ObjPal:
    .word Map_obj_18_C80D+960                                                 ; B500
MapHeader_22_BgPal:
    .word Map_obj_18_C80D+944                                                 ; B502
MapHeader_22_BgChr:
    .word MapCHR_22_0                                               ; B504
MapActors_22:
    MAP_ACTOR $00, $03, $00, $00, $0080, $0080, Map_obj_18_C80D+976; B506
    MAP_ACTOR $00, $06, $01, $00, $01C0, $00D0, Map_obj_18_C80D+1072; B510
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $00F0, Map_obj_18_C80D+1168; B51A
    MAP_ACTOR $03, $01, $00, $00, $0030, $0060, Map_obj_18_C80D+1264; B524
    MAP_ACTOR $04, $01, $00, $00, $0030, $0090, Map_obj_18_C80D+1304; B52E
    MAP_ACTOR $03, $01, $00, $00, $0190, $0060, Map_obj_18_C80D+1264; B538
    MAP_ACTOR $03, $01, $00, $00, $0090, $00D0, Map_obj_18_C80D+1264; B542
    MAP_ACTOR $03, $01, $00, $00, $0090, $0150, Map_obj_18_C80D+1264; B54C
    MAP_ACTOR $03, $01, $00, $00, $0150, $0060, Map_obj_18_C80D+1264; B556
    MAP_ACTOR $03, $01, $00, $00, $0170, $0160, Map_obj_18_C80D+1264; B560
    MAP_ACTOR $04, $01, $00, $00, $01C0, $0090, Map_obj_18_C80D+1304; B56A
    MAP_ACTOR $04, $01, $00, $00, $F030, $0150, Map_obj_18_C80D+1304; B574
    MAP_ACTOR $04, $01, $00, $00, $0040, $0190, Map_obj_18_C80D+1304; B57E
    MAP_ACTOR $04, $01, $00, $00, $00A0, $0090, Map_obj_18_C80D+1304; B588
    MAP_ACTOR $04, $01, $00, $00, $F1C0, $0150, Map_obj_18_C80D+1304; B592
    .byte $FF                                                   ; B59C end
MapNT_22_0:
    .incbin "gfx/maps/22_0.nt"              ; B59D-B95C (960 bytes)
MapNT_22_1:
    .incbin "gfx/maps/22_1.nt"              ; B95D-BD1C (960 bytes)
MapNT_22_2:
    .incbin "gfx/maps/22_2.nt"              ; BD1D-C0DC (960 bytes)
MapNT_22_3:
    .incbin "gfx/maps/22_3.nt"              ; C0DD-C49C (960 bytes)
MapAttr_22_0:
    .incbin "gfx/maps/22_0.atr"             ; C49D-C4DC (64 bytes)
MapAttr_22_1:
    .incbin "gfx/maps/22_1.atr"             ; C4DD-C51C (64 bytes)
MapAttr_22_2:
    .incbin "gfx/maps/22_2.atr"             ; C51D-C55C (64 bytes)
MapAttr_22_3:
    .incbin "gfx/maps/22_3.atr"             ; C55D-C59C (64 bytes)
MapCHR_22_0:
    .incbin "gfx/maps/bg_18_C59D.chr"       ; C59D-C80C (624 bytes)
Map_obj_18_C80D:
    .incbin "gfx/maps/obj_18_C80D.chr"      ; C80D-CD2C (1312 bytes)
MapColl_22:
    .incbin "data/collision/22.col"         ; CD2D-CF0C (480 bytes)
MapHeader_23:
    .byte $02,$02,$00,$00,$00,$01,$00,$00,<(MapColl_23),>(MapColl_23),<(MapActors_23),>(MapActors_23),<(Map_obj_18_E272),>(Map_obj_18_E272); CF0D map 23 header: 2x2 screens, 1 palettes/CHR sets, collision EE62, actors CF31, CHR E272
MapHeader_23_NT:
    .word MapNT_23_0, MapNT_23_1, MapNT_23_2, MapNT_23_3            ; CF1B
MapHeader_23_Attr:
    .word MapAttr_23_0, MapAttr_23_1, MapAttr_23_2, MapAttr_23_3    ; CF23
MapHeader_23_ObjPal:
    .word Map_obj_18_E272+2336                                                ; CF2B
MapHeader_23_BgPal:
    .word Map_obj_18_E272+2320                                                ; CF2D
MapHeader_23_BgChr:
    .word MapCHR_23_0                                               ; CF2F
MapActors_23:
    MAP_ACTOR $00, $03, $00, $00, $0080, $0080, Map_obj_18_E272+2352; CF31
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $0000, Map_obj_18_E272+2448; CF3B
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $0000, Map_obj_18_E272+2544; CF45
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $0000, Map_obj_18_E272+2640; CF4F
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $0000, Map_obj_18_E272+2736; CF59
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $0000, Map_obj_18_E272+2832; CF63
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $0000, Map_obj_18_E272+2928; CF6D
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $0000, Map_obj_18_E272+3024; CF77
    .byte $FF                                                   ; CF81 end
MapNT_23_0:
    .incbin "gfx/maps/23_0.nt"              ; CF82-D341 (960 bytes)
MapNT_23_1:
    .incbin "gfx/maps/23_1.nt"              ; D342-D701 (960 bytes)
MapNT_23_2:
    .incbin "gfx/maps/23_2.nt"              ; D702-DAC1 (960 bytes)
MapNT_23_3:
    .incbin "gfx/maps/23_3.nt"              ; DAC2-DE81 (960 bytes)
MapAttr_23_0:
    .incbin "gfx/maps/23_0.atr"             ; DE82-DEC1 (64 bytes)
MapAttr_23_1:
    .incbin "gfx/maps/23_1.atr"             ; DEC2-DF01 (64 bytes)
MapAttr_23_2:
    .incbin "gfx/maps/23_2.atr"             ; DF02-DF41 (64 bytes)
MapAttr_23_3:
    .incbin "gfx/maps/23_3.atr"             ; DF42-DF81 (64 bytes)
MapCHR_23_0:
    .incbin "gfx/maps/bg_18_DF82.chr"       ; DF82-E271 (752 bytes)
Map_obj_18_E272:
    .incbin "gfx/maps/obj_18_E272.chr"      ; E272-EE61 (3056 bytes)
MapColl_23:
    .incbin "data/collision/23.col"         ; EE62-F041 (480 bytes)
; free space: $F042-$FFAF (3950 bytes of $00, the linker fills up to the fixed tail)

; ---- fixed from $FFB0 on (segment BANK18_FIXED, placed by src/ff7.cfg): reset code, boot stub, vectors
.segment "BANK18_FIXED"

    .res 16, $00                                                    ; FFB0
; every bank: wait PPU then run RAM stub that selects bank 00
BootStub:
    sei                             ; FFC0
    cld                             ; FFC1
    lda  #$00                       ; FFC2
    sta  PPUCTRL                    ; FFC4
    sta  PPUMASK                    ; FFC7
    ldx  #$0A                       ; FFCA
@loop:
    lda  PPUSTATUS                  ; FFCC
    bmi  @loop                      ; FFCF
@loop2:
    lda  PPUSTATUS                  ; FFD1
    bpl  @loop2                     ; FFD4
    dex                             ; FFD6
    bne  @loop                      ; FFD7
    ldx  #$00                       ; FFD9
@loop3:
    lda  BootStub_Skip,x                    ; FFDB
    sta  stub_0400,x                ; FFDE
    inx                             ; FFE1
    bne  @loop3                     ; FFE2
    jmp  stub_0400                  ; FFE4

BootStub_Skip:
; copied to $0400 and run there
.scope
.org $0400
    lda  #$04                       ; FFE7 (RAM 0400)
    sta  M163_MODE                  ; FFE9 (RAM 0402)
    lda  #$00                       ; FFEC (RAM 0405)
    sta  M163_PRGLO                 ; FFEE (RAM 0407)
    sta  M163_PRGHI                 ; FFF1 (RAM 040A)
    jmp  ($FFFC)                    ; FFF4 (RAM 040D)

.reloc
.endscope

    .byte $EA,$EA                                                   ; FFF7
Vectors_00:
    rti                             ; FFF9

Vectors:
    .word Vectors_00, BootStub, Vectors_00                                    ; FFFA
