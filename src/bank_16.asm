; Bank 16  (file offset $0B0010)
; first written by tools/make_src.py (code/data split by tools/trace_code.py, data layouts by tools/src_data.py);
; edited by hand since. Address comments are where a line was in the original ROM
.include "ram.inc"
.include "macros.inc"
.segment "BANK16"

MapHeaders:
    .word MapHeader_18, MapHeader_19, MapHeader_1A, $0000           ; 8000
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$40,$40                   ; 8008
MapHeader_18:
    .byte $01,$02,$00,$00,$00,$01,$00,$00,<(MapColl_18),>(MapColl_18),<(MapActors_18),>(MapActors_18),<(Map_obj_16_8DED),>(Map_obj_16_8DED); 8012 map 18 header: 1x2 screens, 1 palettes/CHR sets, collision 92CD, actors 802E, CHR 8DED
MapHeader_18_NT:
    .word MapNT_18_0, MapNT_18_1                                    ; 8020
MapHeader_18_Attr:
    .word MapAttr_18_0, MapAttr_18_1                                ; 8024
MapHeader_18_ObjPal:
    .word Map_obj_16_8DED+944                                                 ; 8028
MapHeader_18_BgPal:
    .word Map_obj_16_8DED+928                                                 ; 802A
MapHeader_18_BgChr:
    .word MapCHR_18_0                                               ; 802C
MapActors_18:
    MAP_ACTOR $00, $03, $00, $00, $0080, $0080, Map_obj_16_8DED+960; 802E
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $00F0, Map_obj_16_8DED+1056; 8038
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $00F0, Map_obj_16_8DED+1152; 8042
    .byte $FF                                                   ; 804C end
MapNT_18_0:
    .incbin "gfx/maps/18_0.nt"              ; 804D-840C (960 bytes)
MapNT_18_1:
    .incbin "gfx/maps/18_1.nt"              ; 840D-87CC (960 bytes)
MapAttr_18_0:
    .incbin "gfx/maps/18_0.atr"             ; 87CD-880C (64 bytes)
MapAttr_18_1:
    .incbin "gfx/maps/18_1.atr"             ; 880D-884C (64 bytes)
MapCHR_18_0:
    .incbin "gfx/maps/bg_16_884D.chr"       ; 884D-8DEC (1440 bytes)
Map_obj_16_8DED:
    .incbin "gfx/maps/obj_16_8DED.chr"      ; 8DED-92CC (1248 bytes)
MapColl_18:
    .incbin "data/collision/18.col"         ; 92CD-93BC (240 bytes)
MapHeader_19:
    .byte $01,$0B,$00,$00,$00,$01,$00,$00,<(MapColl_19),>(MapColl_19),<(MapActors_19),>(MapActors_19),<(Map_obj_16_C45E),>(Map_obj_16_C45E); 93BD map 19 header: 1x11 screens, 1 palettes/CHR sets, collision CCBE, actors 93FD, CHR C45E
MapHeader_19_NT:
    .word MapNT_19_0, MapNT_19_1, MapNT_19_2, MapNT_19_3            ; 93CB
    .word MapNT_19_4, MapNT_19_5, MapNT_19_6, MapNT_19_7            ; 93D3
    .word MapNT_19_8, MapNT_19_9, MapNT_19_10                       ; 93DB
MapHeader_19_Attr:
    .word MapAttr_19_0, MapAttr_19_1, MapAttr_19_2, MapAttr_19_3    ; 93E1
    .word MapAttr_19_4, MapAttr_19_5, MapAttr_19_6, MapAttr_19_7    ; 93E9
    .word MapAttr_19_8, MapAttr_19_9, MapAttr_19_10                 ; 93F1
MapHeader_19_ObjPal:
    .word Map_obj_16_C45E+1600                                                ; 93F7
MapHeader_19_BgPal:
    .word Map_obj_16_C45E+1584                                                ; 93F9
MapHeader_19_BgChr:
    .word MapCHR_19_0                                               ; 93FB
MapActors_19:
    MAP_ACTOR $00, $03, $00, $00, $0080, $0080, Map_obj_16_C45E+1616; 93FD
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $00F0, Map_obj_16_C45E+1712; 9407
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $00F0, Map_obj_16_C45E+1808; 9411
    MAP_ACTOR $04, $01, $00, $00, $0FF0, $00F0, Map_obj_16_C45E+1904; 941B
    MAP_ACTOR $04, $01, $00, $00, $0FF0, $00F0, Map_obj_16_C45E+1912; 9425
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $00F0, Map_obj_16_C45E+1920; 942F
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $00F0, Map_obj_16_C45E+2016; 9439
    MAP_ACTOR $03, $01, $10, $00, $0040, $0060, Map_obj_16_C45E+2112; 9443
    .byte $FF                                                   ; 944D end
MapNT_19_0:
    .incbin "gfx/maps/19_0.nt"              ; 944E-980D (960 bytes)
MapNT_19_1:
    .incbin "gfx/maps/19_1.nt"              ; 980E-9BCD (960 bytes)
MapNT_19_2:
    .incbin "gfx/maps/19_2.nt"              ; 9BCE-9F8D (960 bytes)
MapNT_19_3:
    .incbin "gfx/maps/19_3.nt"              ; 9F8E-A34D (960 bytes)
MapNT_19_4:
    .incbin "gfx/maps/19_4.nt"              ; A34E-A70D (960 bytes)
MapNT_19_5:
    .incbin "gfx/maps/19_5.nt"              ; A70E-AACD (960 bytes)
MapNT_19_6:
    .incbin "gfx/maps/19_6.nt"              ; AACE-AE8D (960 bytes)
MapNT_19_7:
    .incbin "gfx/maps/19_7.nt"              ; AE8E-B24D (960 bytes)
MapNT_19_8:
    .incbin "gfx/maps/19_8.nt"              ; B24E-B60D (960 bytes)
MapNT_19_9:
    .incbin "gfx/maps/19_9.nt"              ; B60E-B9CD (960 bytes)
MapNT_19_10:
    .incbin "gfx/maps/19_10.nt"             ; B9CE-BD8D (960 bytes)
MapAttr_19_0:
    .incbin "gfx/maps/19_0.atr"             ; BD8E-BDCD (64 bytes)
MapAttr_19_1:
    .incbin "gfx/maps/19_1.atr"             ; BDCE-BE0D (64 bytes)
MapAttr_19_2:
    .incbin "gfx/maps/19_2.atr"             ; BE0E-BE4D (64 bytes)
MapAttr_19_3:
    .incbin "gfx/maps/19_3.atr"             ; BE4E-BE8D (64 bytes)
MapAttr_19_4:
    .incbin "gfx/maps/19_4.atr"             ; BE8E-BECD (64 bytes)
MapAttr_19_5:
    .incbin "gfx/maps/19_5.atr"             ; BECE-BF0D (64 bytes)
MapAttr_19_6:
    .incbin "gfx/maps/19_6.atr"             ; BF0E-BF4D (64 bytes)
MapAttr_19_7:
    .incbin "gfx/maps/19_7.atr"             ; BF4E-BF8D (64 bytes)
MapAttr_19_8:
    .incbin "gfx/maps/19_8.atr"             ; BF8E-BFCD (64 bytes)
MapAttr_19_9:
    .incbin "gfx/maps/19_9.atr"             ; BFCE-C00D (64 bytes)
MapAttr_19_10:
    .incbin "gfx/maps/19_10.atr"            ; C00E-C04D (64 bytes)
MapCHR_19_0:
    .incbin "gfx/maps/bg_16_C04E.chr"       ; C04E-C45D (1040 bytes)
Map_obj_16_C45E:
    .incbin "gfx/maps/obj_16_C45E.chr"      ; C45E-CCBD (2144 bytes)
MapColl_19:
    .incbin "data/collision/19.col"         ; CCBE-D1E5 (1320 bytes)
MapHeader_1A:
    .byte $01,$08,$00,$00,$00,$01,$00,$00,<(MapColl_1A),>(MapColl_1A),<(MapActors_1A),>(MapActors_1A),<(Map_obj_16_F4AD),>(Map_obj_16_F4AD); D1E6 map 1A header: 1x8 screens, 1 palettes/CHR sets, collision FAD5, actors D21A, CHR F4AD
MapHeader_1A_NT:
    .word MapNT_1A_0, MapNT_1A_1, MapNT_1A_2, MapNT_1A_3            ; D1F4
    .word MapNT_1A_4, MapNT_1A_5, MapNT_1A_6, MapNT_1A_7            ; D1FC
MapHeader_1A_Attr:
    .word MapAttr_1A_0, MapAttr_1A_1, MapAttr_1A_2, MapAttr_1A_3    ; D204
    .word MapAttr_1A_4, MapAttr_1A_5, MapAttr_1A_6, MapAttr_1A_7    ; D20C
MapHeader_1A_ObjPal:
    .word Map_obj_16_F4AD+1168                                                ; D214
MapHeader_1A_BgPal:
    .word Map_obj_16_F4AD+1152                                                ; D216
MapHeader_1A_BgChr:
    .word MapCHR_1A_0                                               ; D218
MapActors_1A:
    MAP_ACTOR $00, $03, $00, $00, $0080, $0080, Map_obj_16_F4AD+1184; D21A
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $00F0, Map_obj_16_F4AD+1280; D224
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $00F0, Map_obj_16_F4AD+1376; D22E
    MAP_ACTOR $00, $04, $00, $00, $0060, $0710, Map_obj_16_F4AD+1472; D238
    MAP_ACTOR $04, $01, $00, $00, $FFA0, $0740, MapActors_1A_18 ; D242
    .byte $FF                                                   ; D24C end
MapNT_1A_0:
    .incbin "gfx/maps/1A_0.nt"              ; D24D-D60C (960 bytes)
MapNT_1A_1:
    .incbin "gfx/maps/1A_1.nt"              ; D60D-D9CC (960 bytes)
MapNT_1A_2:
    .incbin "gfx/maps/1A_2.nt"              ; D9CD-DD8C (960 bytes)
MapNT_1A_3:
    .incbin "gfx/maps/1A_3.nt"              ; DD8D-E14C (960 bytes)
MapNT_1A_4:
    .incbin "gfx/maps/1A_4.nt"              ; E14D-E50C (960 bytes)
MapNT_1A_5:
    .incbin "gfx/maps/1A_5.nt"              ; E50D-E8CC (960 bytes)
MapNT_1A_6:
    .incbin "gfx/maps/1A_6.nt"              ; E8CD-EC8C (960 bytes)
MapNT_1A_7:
    .incbin "gfx/maps/1A_7.nt"              ; EC8D-F04C (960 bytes)
MapAttr_1A_0:
    .incbin "gfx/maps/1A_0.atr"             ; F04D-F08C (64 bytes)
MapAttr_1A_1:
    .incbin "gfx/maps/1A_1.atr"             ; F08D-F0CC (64 bytes)
MapAttr_1A_2:
    .incbin "gfx/maps/1A_2.atr"             ; F0CD-F10C (64 bytes)
MapAttr_1A_3:
    .incbin "gfx/maps/1A_3.atr"             ; F10D-F14C (64 bytes)
MapAttr_1A_4:
    .incbin "gfx/maps/1A_4.atr"             ; F14D-F18C (64 bytes)
MapAttr_1A_5:
    .incbin "gfx/maps/1A_5.atr"             ; F18D-F1CC (64 bytes)
MapAttr_1A_6:
    .incbin "gfx/maps/1A_6.atr"             ; F1CD-F20C (64 bytes)
MapAttr_1A_7:
    .incbin "gfx/maps/1A_7.atr"             ; F20D-F24C (64 bytes)
MapCHR_1A_0:
    .incbin "gfx/maps/bg_16_F24D.chr"       ; F24D-F4AC (608 bytes)
Map_obj_16_F4AD:
    .incbin "gfx/maps/obj_16_F4AD.chr"      ; F4AD-FACC (1568 bytes)
MapActors_1A_18:
    .byte $46,$03,$46,$43,$46,$03,$46,$43                           ; FACD
MapColl_1A:
    .incbin "data/collision/1A.col"         ; FAD5-FE94 (960 bytes)
; free space: $FE95-$FFAF (283 bytes of $00, the linker fills up to the fixed tail)

; ---- fixed from $FFB0 on (segment BANK16_FIXED, placed by src/ff7.cfg): reset code, boot stub, vectors
.segment "BANK16_FIXED"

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
