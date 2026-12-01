; Bank 19  (file offset $0C8010)
; first written by tools/make_src.py (code/data split by tools/trace_code.py, data layouts by tools/src_data.py);
; edited by hand since. Address comments are where a line was in the original ROM
.include "ram.inc"
.include "macros.inc"
.segment "BANK19"

MapHeaders:
    .word MapHeader_24, MapHeader_25, MapHeader_26, MapHeader_27    ; 8000
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$40,$40                   ; 8008
MapHeader_24:
    .byte $02,$02,$00,$00,$00,$01,$00,$00,<(MapColl_24),>(MapColl_24),<(MapActors_24),>(MapActors_24),<(Map_obj_19_948D),>(Map_obj_19_948D); 8012 map 24 header: 2x2 screens, 1 palettes/CHR sets, collision 9E9D, actors 8036, CHR 948D
MapHeader_24_NT:
    .word MapNT_24_0, MapNT_24_1, MapNT_24_2, MapNT_24_3            ; 8020
MapHeader_24_Attr:
    .word MapAttr_24_0, MapAttr_24_1, MapAttr_24_2, MapAttr_24_3    ; 8028
MapHeader_24_ObjPal:
    .word Map_obj_19_948D+1888                                                ; 8030
MapHeader_24_BgPal:
    .word Map_obj_19_948D+1872                                                ; 8032
MapHeader_24_BgChr:
    .word MapCHR_24_0                                               ; 8034
MapActors_24:
    MAP_ACTOR $00, $03, $00, $00, $0080, $0080, Map_obj_19_948D+1904; 8036
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $0000, Map_obj_19_948D+2000; 8040
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $0000, Map_obj_19_948D+2096; 804A
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $0000, Map_obj_19_948D+2192; 8054
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $0000, Map_obj_19_948D+2288; 805E
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $0000, Map_obj_19_948D+2384; 8068
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $0000, Map_obj_19_948D+2480; 8072
    .byte $FF                                                   ; 807C end
MapNT_24_0:
    .incbin "gfx/maps/24_0.nt"              ; 807D-843C (960 bytes)
MapNT_24_1:
    .incbin "gfx/maps/24_1.nt"              ; 843D-87FC (960 bytes)
MapNT_24_2:
    .incbin "gfx/maps/24_2.nt"              ; 87FD-8BBC (960 bytes)
MapNT_24_3:
    .incbin "gfx/maps/24_3.nt"              ; 8BBD-8F7C (960 bytes)
MapAttr_24_0:
    .incbin "gfx/maps/24_0.atr"             ; 8F7D-8FBC (64 bytes)
MapAttr_24_1:
    .incbin "gfx/maps/24_1.atr"             ; 8FBD-8FFC (64 bytes)
MapAttr_24_2:
    .incbin "gfx/maps/24_2.atr"             ; 8FFD-903C (64 bytes)
MapAttr_24_3:
    .incbin "gfx/maps/24_3.atr"             ; 903D-907C (64 bytes)
MapCHR_24_0:
    .incbin "gfx/maps/bg_19_907D.chr"       ; 907D-948C (1040 bytes)
Map_obj_19_948D:
    .incbin "gfx/maps/obj_19_948D.chr"      ; 948D-9E9C (2576 bytes)
MapColl_24:
    .incbin "data/collision/24.col"         ; 9E9D-A07C (480 bytes)
MapHeader_25:
    .byte $02,$02,$00,$00,$00,$01,$00,$00,<(MapColl_25),>(MapColl_25),<(MapActors_25),>(MapActors_25),<(Map_obj_19_B442),>(Map_obj_19_B442); A07D map 25 header: 2x2 screens, 1 palettes/CHR sets, collision BEEA, actors A0A1, CHR B442
MapHeader_25_NT:
    .word MapNT_25_0, MapNT_25_1, MapNT_25_2, MapNT_25_3            ; A08B
MapHeader_25_Attr:
    .word MapAttr_25_0, MapAttr_25_1, MapAttr_25_2, MapAttr_25_3    ; A093
MapHeader_25_ObjPal:
    .word Map_obj_19_B442+2032                                                ; A09B
MapHeader_25_BgPal:
    .word Map_obj_19_B442+2016                                                ; A09D
MapHeader_25_BgChr:
    .word MapCHR_25_0                                               ; A09F
MapActors_25:
    MAP_ACTOR $00, $03, $00, $00, $0080, $0080, Map_obj_19_B442+2048; A0A1
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $0000, Map_obj_19_B442+2144; A0AB
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $0000, Map_obj_19_B442+2240; A0B5
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $0000, Map_obj_19_B442+2336; A0BF
    MAP_ACTOR $00, $03, $00, $00, $0090, $00E0, Map_obj_19_B442+2432; A0C9
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $0000, Map_obj_19_B442+2528; A0D3
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $0000, Map_obj_19_B442+2624; A0DD
    MAP_ACTOR $04, $01, $00, $00, $0150, $00D0, Map_obj_19_B442+2720; A0E7
    .byte $FF                                                   ; A0F1 end
MapNT_25_0:
    .incbin "gfx/maps/25_0.nt"              ; A0F2-A4B1 (960 bytes)
MapNT_25_1:
    .incbin "gfx/maps/25_1.nt"              ; A4B2-A871 (960 bytes)
MapNT_25_2:
    .incbin "gfx/maps/25_2.nt"              ; A872-AC31 (960 bytes)
MapNT_25_3:
    .incbin "gfx/maps/25_3.nt"              ; AC32-AFF1 (960 bytes)
MapAttr_25_0:
    .incbin "gfx/maps/25_0.atr"             ; AFF2-B031 (64 bytes)
MapAttr_25_1:
    .incbin "gfx/maps/25_1.atr"             ; B032-B071 (64 bytes)
MapAttr_25_2:
    .incbin "gfx/maps/25_2.atr"             ; B072-B0B1 (64 bytes)
MapAttr_25_3:
    .incbin "gfx/maps/25_3.atr"             ; B0B2-B0F1 (64 bytes)
MapCHR_25_0:
    .incbin "gfx/maps/bg_19_B0F2.chr"       ; B0F2-B441 (848 bytes)
Map_obj_19_B442:
    .incbin "gfx/maps/obj_19_B442.chr"      ; B442-BEE1 (2720 bytes)
    .byte $74,$00,$74,$00,$7D,$00,$7D,$00                           ; BEE2
MapColl_25:
    .incbin "data/collision/25.col"         ; BEEA-C0C9 (480 bytes)
MapHeader_26:
    .byte $02,$02,$00,$00,$00,$01,$00,$00,<(MapColl_26),>(MapColl_26),<(MapActors_26),>(MapActors_26),<(Map_obj_19_D23B),>(Map_obj_19_D23B); C0CA map 26 header: 2x2 screens, 1 palettes/CHR sets, collision DAFB, actors C0EE, CHR D23B
MapHeader_26_NT:
    .word MapNT_26_0, MapNT_26_1, MapNT_26_2, MapNT_26_3            ; C0D8
MapHeader_26_Attr:
    .word MapAttr_26_0, MapAttr_26_1, MapAttr_26_2, MapAttr_26_3    ; C0E0
MapHeader_26_ObjPal:
    .word Map_obj_19_D23B+1648                                                ; C0E8
MapHeader_26_BgPal:
    .word Map_obj_19_D23B+1632                                                ; C0EA
MapHeader_26_BgChr:
    .word MapCHR_26_0                                               ; C0EC
MapActors_26:
    MAP_ACTOR $00, $03, $00, $00, $0080, $0080, Map_obj_19_D23B+1664; C0EE
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $0000, Map_obj_19_D23B+1760; C0F8
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $0000, Map_obj_19_D23B+1856; C102
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $0000, Map_obj_19_D23B+1952; C10C
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $0000, Map_obj_19_D23B+2048; C116
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $0000, Map_obj_19_D23B+2144; C120
    .byte $FF                                                   ; C12A end
MapNT_26_0:
    .incbin "gfx/maps/26_0.nt"              ; C12B-C4EA (960 bytes)
MapNT_26_1:
    .incbin "gfx/maps/26_1.nt"              ; C4EB-C8AA (960 bytes)
MapNT_26_2:
    .incbin "gfx/maps/26_2.nt"              ; C8AB-CC6A (960 bytes)
MapNT_26_3:
    .incbin "gfx/maps/26_3.nt"              ; CC6B-D02A (960 bytes)
MapAttr_26_0:
    .incbin "gfx/maps/26_0.atr"             ; D02B-D06A (64 bytes)
MapAttr_26_1:
    .incbin "gfx/maps/26_1.atr"             ; D06B-D0AA (64 bytes)
MapAttr_26_2:
    .incbin "gfx/maps/26_2.atr"             ; D0AB-D0EA (64 bytes)
MapAttr_26_3:
    .incbin "gfx/maps/26_3.atr"             ; D0EB-D12A (64 bytes)
MapCHR_26_0:
    .incbin "gfx/maps/bg_19_D12B.chr"       ; D12B-D23A (272 bytes)
Map_obj_19_D23B:
    .incbin "gfx/maps/obj_19_D23B.chr"      ; D23B-DAFA (2240 bytes)
MapColl_26:
    .incbin "data/collision/26.col"         ; DAFB-DCDA (480 bytes)
MapHeader_27:
    .byte $01,$02,$00,$00,$00,$01,$00,$00,<(MapColl_27),>(MapColl_27),<(MapActors_27),>(MapActors_27),<(Map_obj_19_E7F6),>(Map_obj_19_E7F6); DCDB map 27 header: 1x2 screens, 1 palettes/CHR sets, collision F4C6, actors DCF7, CHR E7F6
MapHeader_27_NT:
    .word MapNT_27_0, MapNT_27_1                                    ; DCE9
MapHeader_27_Attr:
    .word MapAttr_27_0, MapAttr_27_1                                ; DCED
MapHeader_27_ObjPal:
    .word Map_obj_19_E7F6+2576                                                ; DCF1
MapHeader_27_BgPal:
    .word Map_obj_19_E7F6+2560                                                ; DCF3
MapHeader_27_BgChr:
    .word MapCHR_27_0                                               ; DCF5
MapActors_27:
    MAP_ACTOR $00, $03, $00, $00, $0080, $0080, Map_obj_19_E7F6+2592; DCF7
    MAP_ACTOR $03, $03, $00, $00, $0FF0, $0000, Map_obj_19_E7F6+2688; DD01
    MAP_ACTOR $03, $03, $00, $00, $0FF0, $0000, Map_obj_19_E7F6+2720; DD0B
    MAP_ACTOR $03, $03, $00, $00, $0FF0, $0000, Map_obj_19_E7F6+2752; DD15
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $0000, Map_obj_19_E7F6+2784; DD1F
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $0000, Map_obj_19_E7F6+2880; DD29
    MAP_ACTOR $04, $01, $00, $00, $0FF0, $0000, Map_obj_19_E7F6+2976; DD33
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $0000, Map_obj_19_E7F6+2992; DD3D
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $0000, Map_obj_19_E7F6+3088; DD47
    MAP_ACTOR $04, $01, $00, $00, $0FF0, $0000, Map_obj_19_E7F6+2976; DD51
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $0000, Map_obj_19_E7F6+3184; DD5B
    .byte $FF                                                   ; DD65 end
MapNT_27_0:
    .incbin "gfx/maps/27_0.nt"              ; DD66-E125 (960 bytes)
MapNT_27_1:
    .incbin "gfx/maps/27_1.nt"              ; E126-E4E5 (960 bytes)
MapAttr_27_0:
    .incbin "gfx/maps/27_0.atr"             ; E4E6-E525 (64 bytes)
MapAttr_27_1:
    .incbin "gfx/maps/27_1.atr"             ; E526-E565 (64 bytes)
MapCHR_27_0:
    .incbin "gfx/maps/bg_19_E566.chr"       ; E566-E7F5 (656 bytes)
Map_obj_19_E7F6:
    .incbin "gfx/maps/obj_19_E7F6.chr"      ; E7F6-F4C5 (3280 bytes)
MapColl_27:
    .incbin "data/collision/27.col"         ; F4C6-F5B5 (240 bytes)
; free space: $F5B6-$FFAF (2554 bytes of $00, the linker fills up to the fixed tail)

; ---- fixed from $FFB0 on (segment BANK19_FIXED, placed by src/ff7.cfg): reset code, boot stub, vectors
.segment "BANK19_FIXED"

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
