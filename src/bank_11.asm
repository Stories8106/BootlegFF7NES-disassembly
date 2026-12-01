; Bank 11  (file offset $088010)
; first written by tools/make_src.py (code/data split by tools/trace_code.py, data layouts by tools/src_data.py);
; edited by hand since. Address comments are where a line was in the original ROM
.include "ram.inc"
.include "macros.inc"
.segment "BANK11"

MapHeaders:
    .word MapHeader_05, MapHeader_06, MapHeader_07, MapHeader_08    ; 8000
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$40,$40                   ; 8008
MapHeader_05:
    .byte $01,$02,$00,$00,$00,$01,$00,$00,<(MapColl_05),>(MapColl_05),<(MapActors_05),>(MapActors_05),<(Map_obj_11_8C69),>(Map_obj_11_8C69); 8012 map 05 header: 1x2 screens, 1 palettes/CHR sets, collision 95F9, actors 802E, CHR 8C69
MapHeader_05_NT:
    .word MapNT_05_0, MapNT_05_1                                    ; 8020
MapHeader_05_Attr:
    .word MapAttr_05_0, MapAttr_05_1                                ; 8024
MapHeader_05_ObjPal:
    .word Map_obj_11_8C69+1840                                                ; 8028
MapHeader_05_BgPal:
    .word Map_obj_11_8C69+1824                                                ; 802A
MapHeader_05_BgChr:
    .word MapCHR_05_0                                               ; 802C
MapActors_05:
    MAP_ACTOR $00, $03, $00, $00, $0080, $0080, Map_obj_11_8C69+1856; 802E
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $00F0, Map_obj_11_8C69+1952; 8038
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $00F0, Map_obj_11_8C69+2048; 8042
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $00F0, Map_obj_11_8C69+2056; 804C
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $00F0, Map_obj_11_8C69+2064; 8056
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $00F0, Map_obj_11_8C69+2160; 8060
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $00F0, Map_obj_11_8C69+2256; 806A
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $00F0, Map_obj_11_8C69+2352; 8074
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $00F0, Map_obj_11_8C69+2256; 807E
    .byte $FF                                                   ; 8088 end
MapNT_05_0:
    .incbin "gfx/maps/05_0.nt"              ; 8089-8448 (960 bytes)
MapNT_05_1:
    .incbin "gfx/maps/05_1.nt"              ; 8449-8808 (960 bytes)
MapAttr_05_0:
    .incbin "gfx/maps/05_0.atr"             ; 8809-8848 (64 bytes)
MapAttr_05_1:
    .incbin "gfx/maps/05_1.atr"             ; 8849-8888 (64 bytes)
MapCHR_05_0:
    .incbin "gfx/maps/bg_11_8889.chr"       ; 8889-8C68 (992 bytes)
Map_obj_11_8C69:
    .incbin "gfx/maps/obj_11_8C69.chr"      ; 8C69-95F8 (2448 bytes)
MapColl_05:
    .incbin "data/collision/05.col"         ; 95F9-96E8 (240 bytes)
MapHeader_06:
    .byte $01,$02,$00,$00,$00,$01,$00,$00,<(MapColl_06),>(MapColl_06),<(MapActors_06),>(MapActors_06),<(Map_obj_11_A31A),>(Map_obj_11_A31A); 96E9 map 06 header: 1x2 screens, 1 palettes/CHR sets, collision A5DA, actors 9705, CHR A31A
MapHeader_06_NT:
    .word MapNT_06_0, MapNT_06_1                                    ; 96F7
MapHeader_06_Attr:
    .word MapAttr_06_0, MapAttr_06_1                                ; 96FB
MapHeader_06_ObjPal:
    .word Map_obj_11_A31A+496                                                 ; 96FF
MapHeader_06_BgPal:
    .word Map_obj_11_A31A+480                                                 ; 9701
MapHeader_06_BgChr:
    .word MapCHR_06_0                                               ; 9703
MapActors_06:
    MAP_ACTOR $00, $03, $00, $00, $0080, $0080, Map_obj_11_A31A+512; 9705
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $00F0, Map_obj_11_A31A+608; 970F
    .byte $FF                                                   ; 9719 end
MapNT_06_0:
    .incbin "gfx/maps/06_0.nt"              ; 971A-9AD9 (960 bytes)
MapNT_06_1:
    .incbin "gfx/maps/06_1.nt"              ; 9ADA-9E99 (960 bytes)
MapAttr_06_0:
    .incbin "gfx/maps/06_0.atr"             ; 9E9A-9ED9 (64 bytes)
MapAttr_06_1:
    .incbin "gfx/maps/06_1.atr"             ; 9EDA-9F19 (64 bytes)
MapCHR_06_0:
    .incbin "gfx/maps/bg_11_9F1A.chr"       ; 9F1A-A319 (1024 bytes)
Map_obj_11_A31A:
    .incbin "gfx/maps/obj_11_A31A.chr"      ; A31A-A5D9 (704 bytes)
MapColl_06:
    .incbin "data/collision/06.col"         ; A5DA-A6C9 (240 bytes)
MapHeader_07:
    .byte $01,$01,$00,$00,$00,$01,$00,$00,<(MapColl_07),>(MapColl_07),<(MapActors_07),>(MapActors_07),<(Map_obj_11_ACED),>(Map_obj_11_ACED); A6CA map 07 header: 1x1 screens, 1 palettes/CHR sets, collision BA2D, actors A6E2, CHR ACED
MapHeader_07_NT:
    .word MapNT_07_0                                                ; A6D8
MapHeader_07_Attr:
    .word MapNT_07_0+960                                            ; A6DA
MapHeader_07_ObjPal:
    .word Map_obj_11_ACED+2640                                                ; A6DC
MapHeader_07_BgPal:
    .word Map_obj_11_ACED+2624                                                ; A6DE
MapHeader_07_BgChr:
    .word MapCHR_07_0                                               ; A6E0
MapActors_07:
    MAP_ACTOR $00, $03, $00, $00, $0080, $0080, Map_obj_11_ACED+2656; A6E2
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $00F0, Map_obj_11_ACED+2752; A6EC
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $00F0, Map_obj_11_ACED+2848; A6F6
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $00F0, Map_obj_11_ACED+2944; A700
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $00F0, Map_obj_11_ACED+3040; A70A
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $00F0, Map_obj_11_ACED+3136; A714
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $00F0, Map_obj_11_ACED+3232; A71E
    MAP_ACTOR $03, $03, $00, $00, $0FF0, $00F0, Map_obj_11_ACED+3328; A728
    MAP_ACTOR $03, $03, $00, $00, $0FF0, $00F0, Map_obj_11_ACED+3360; A732
    .byte $FF                                                   ; A73C end
MapNT_07_0:
    .incbin "gfx/maps/07_0.nam"             ; A73D-AB3C (1024 bytes)
MapCHR_07_0:
    .incbin "gfx/maps/bg_11_AB3D.chr"       ; AB3D-ACEC (432 bytes)
Map_obj_11_ACED:
    .incbin "gfx/maps/obj_11_ACED.chr"      ; ACED-BA2C (3392 bytes)
MapColl_07:
    .incbin "data/collision/07.col"         ; BA2D-BAA4 (120 bytes)
MapHeader_08:
    .byte $02,$01,$00,$00,$00,$01,$00,$00,<(MapColl_08),>(MapColl_08),<(MapActors_08),>(MapActors_08),<(Map_obj_11_C7A2),>(Map_obj_11_C7A2); BAA5 map 08 header: 2x1 screens, 1 palettes/CHR sets, collision D1E2, actors BAC1, CHR C7A2
MapHeader_08_NT:
    .word MapNT_08_0, MapNT_08_1                                    ; BAB3
MapHeader_08_Attr:
    .word MapAttr_08_0, MapAttr_08_1                                ; BAB7
MapHeader_08_ObjPal:
    .word Map_obj_11_C7A2+1936                                                ; BABB
MapHeader_08_BgPal:
    .word Map_obj_11_C7A2+1920                                                ; BABD
MapHeader_08_BgChr:
    .word MapCHR_08_0                                               ; BABF
MapActors_08:
    MAP_ACTOR $00, $03, $00, $00, $0080, $0080, Map_obj_11_C7A2+1952; BAC1
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $00F0, Map_obj_11_C7A2+2048; BACB
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $00F0, Map_obj_11_C7A2+2144; BAD5
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $00F0, Map_obj_11_C7A2+2240; BADF
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $00F0, Map_obj_11_C7A2+2336; BAE9
    MAP_ACTOR $00, $03, $11, $00, $00B0, $0050, Map_obj_11_C7A2+2432; BAF3
    MAP_ACTOR $00, $06, $00, $00, $01F0, $00B0, Map_obj_11_C7A2+2048; BAFD
    MAP_ACTOR $00, $03, $11, $00, $0080, $00B0, Map_obj_11_C7A2+2528; BB07
    .byte $FF                                                   ; BB11 end
MapNT_08_0:
    .incbin "gfx/maps/08_0.nt"              ; BB12-BED1 (960 bytes)
MapNT_08_1:
    .incbin "gfx/maps/08_1.nt"              ; BED2-C291 (960 bytes)
MapAttr_08_0:
    .incbin "gfx/maps/08_0.atr"             ; C292-C2D1 (64 bytes)
MapAttr_08_1:
    .incbin "gfx/maps/08_1.atr"             ; C2D2-C311 (64 bytes)
MapCHR_08_0:
    .incbin "gfx/maps/bg_11_C312.chr"       ; C312-C7A1 (1168 bytes)
Map_obj_11_C7A2:
    .incbin "gfx/maps/obj_11_C7A2.chr"      ; C7A2-D1E1 (2624 bytes)
MapColl_08:
    .incbin "data/collision/08.col"         ; D1E2-D2D1 (240 bytes)
; free space: $D2D2-$FFAF (11486 bytes of $00, the linker fills up to the fixed tail)

; ---- fixed from $FFB0 on (segment BANK11_FIXED, placed by src/ff7.cfg): reset code, boot stub, vectors
.segment "BANK11_FIXED"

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
