; Bank 13  (file offset $098010)
; first written by tools/make_src.py (code/data split by tools/trace_code.py, data layouts by tools/src_data.py);
; edited by hand since. Address comments are where a line was in the original ROM
.include "ram.inc"
.include "macros.inc"
.segment "BANK13"

MapHeaders:
    .word MapHeader_0C, MapHeader_0D, MapHeader_0F, MapHeader_11    ; 8000
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$40,$40                   ; 8008
MapHeader_0C:
    .byte $07,$01,$00,$00,$00,$01,$00,$00,<(MapColl_0C),>(MapColl_0C),<(MapActors_0C),>(MapActors_0C),<(Map_obj_13_9F03),>(Map_obj_13_9F03); 8012 map 0C header: 7x1 screens, 1 palettes/CHR sets, collision A953, actors 8042, CHR 9F03
MapHeader_0C_NT:
    .word MapNT_0C_0, MapNT_0C_1, MapNT_0C_2, MapNT_0C_3            ; 8020
    .word MapNT_0C_4, MapNT_0C_5, MapNT_0C_6                        ; 8028
MapHeader_0C_Attr:
    .word MapAttr_0C_0, MapAttr_0C_1, MapAttr_0C_2, MapAttr_0C_3    ; 802E
    .word MapAttr_0C_4, MapAttr_0C_5, MapAttr_0C_6                  ; 8036
MapHeader_0C_ObjPal:
    .word Map_obj_13_9F03+2000                                                ; 803C
MapHeader_0C_BgPal:
    .word Map_obj_13_9F03+1984                                                ; 803E
MapHeader_0C_BgChr:
    .word MapCHR_0C_0                                               ; 8040
MapActors_0C:
    MAP_ACTOR $00, $03, $00, $00, $0080, $0080, Map_obj_13_9F03+2016; 8042
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $00F0, Map_obj_13_9F03+2112; 804C
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $00F0, Map_obj_13_9F03+2208; 8056
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $00F0, Map_obj_13_9F03+2304; 8060
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $00F0, Map_obj_13_9F03+2400; 806A
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $00F0, Map_obj_13_9F03+2496; 8074
    MAP_ACTOR $0F, $01, $03, $00, $0310, $0050, Map_obj_13_9F03+2592; 807E
    MAP_ACTOR $03, $01, $10, $00, $06C0, $0050, Map_obj_13_9F03+2608; 8088
    .byte $FF                                                   ; 8092 end
MapNT_0C_0:
    .incbin "gfx/maps/0C_0.nt"              ; 8093-8452 (960 bytes)
MapNT_0C_1:
    .incbin "gfx/maps/0C_1.nt"              ; 8453-8812 (960 bytes)
MapNT_0C_2:
    .incbin "gfx/maps/0C_2.nt"              ; 8813-8BD2 (960 bytes)
MapNT_0C_3:
    .incbin "gfx/maps/0C_3.nt"              ; 8BD3-8F92 (960 bytes)
MapNT_0C_4:
    .incbin "gfx/maps/0C_4.nt"              ; 8F93-9352 (960 bytes)
MapNT_0C_5:
    .incbin "gfx/maps/0C_5.nt"              ; 9353-9712 (960 bytes)
MapNT_0C_6:
    .incbin "gfx/maps/0C_6.nt"              ; 9713-9AD2 (960 bytes)
MapAttr_0C_0:
    .incbin "gfx/maps/0C_0.atr"             ; 9AD3-9B12 (64 bytes)
MapAttr_0C_1:
    .incbin "gfx/maps/0C_1.atr"             ; 9B13-9B52 (64 bytes)
MapAttr_0C_2:
    .incbin "gfx/maps/0C_2.atr"             ; 9B53-9B92 (64 bytes)
MapAttr_0C_3:
    .incbin "gfx/maps/0C_3.atr"             ; 9B93-9BD2 (64 bytes)
MapAttr_0C_4:
    .incbin "gfx/maps/0C_4.atr"             ; 9BD3-9C12 (64 bytes)
MapAttr_0C_5:
    .incbin "gfx/maps/0C_5.atr"             ; 9C13-9C52 (64 bytes)
MapAttr_0C_6:
    .incbin "gfx/maps/0C_6.atr"             ; 9C53-9C92 (64 bytes)
MapCHR_0C_0:
    .incbin "gfx/maps/bg_13_9C93.chr"       ; 9C93-9F02 (624 bytes)
Map_obj_13_9F03:
    .incbin "gfx/maps/obj_13_9F03.chr"      ; 9F03-A952 (2640 bytes)
MapColl_0C:
    .incbin "data/collision/0C.col"         ; A953-AC9A (840 bytes)
MapHeader_0D:
    .byte $02,$02,$00,$00,$00,$01,$00,$00,<(MapColl_0D),>(MapColl_0D),<(MapActors_0D),>(MapActors_0D),<(Map_obj_13_BF7A),>(Map_obj_13_BF7A); AC9B map 0D header: 2x2 screens, 1 palettes/CHR sets, collision C412, actors ACBF, CHR BF7A
MapHeader_0D_NT:
    .word MapNT_0D_0, MapNT_0D_1, MapNT_0D_2, MapNT_0D_3            ; ACA9
MapHeader_0D_Attr:
    .word MapAttr_0D_0, MapAttr_0D_1, MapAttr_0D_2, MapAttr_0D_3    ; ACB1
MapHeader_0D_ObjPal:
    .word Map_obj_13_BF7A+848                                                 ; ACB9
MapHeader_0D_BgPal:
    .word Map_obj_13_BF7A+832                                                 ; ACBB
MapHeader_0D_BgChr:
    .word MapCHR_0D_0                                               ; ACBD
MapActors_0D:
    MAP_ACTOR $00, $03, $00, $00, $0080, $0080, Map_obj_13_BF7A+864; ACBF
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $00F0, Map_obj_13_BF7A+960; ACC9
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $00F0, Map_obj_13_BF7A+1056; ACD3
    MAP_ACTOR $03, $01, $00, $00, $0FF0, $00F0, Map_obj_13_BF7A+1152; ACDD
    MAP_ACTOR $03, $01, $00, $00, $0FF0, $00F0, Map_obj_13_BF7A+1152; ACE7
    MAP_ACTOR $03, $01, $00, $00, $0FF0, $00F0, Map_obj_13_BF7A+1152; ACF1
    MAP_ACTOR $03, $01, $00, $00, $0FF0, $00F0, Map_obj_13_BF7A+1152; ACFB
    MAP_ACTOR $03, $01, $00, $00, $0FF0, $00F0, Map_obj_13_BF7A+1152; AD05
    MAP_ACTOR $03, $01, $00, $00, $0FF0, $00F0, Map_obj_13_BF7A+1152; AD0F
    .byte $FF                                                   ; AD19 end
MapNT_0D_0:
    .incbin "gfx/maps/0D_0.nt"              ; AD1A-B0D9 (960 bytes)
MapNT_0D_1:
    .incbin "gfx/maps/0D_1.nt"              ; B0DA-B499 (960 bytes)
MapNT_0D_2:
    .incbin "gfx/maps/0D_2.nt"              ; B49A-B859 (960 bytes)
MapNT_0D_3:
    .incbin "gfx/maps/0D_3.nt"              ; B85A-BC19 (960 bytes)
MapAttr_0D_0:
    .incbin "gfx/maps/0D_0.atr"             ; BC1A-BC59 (64 bytes)
MapAttr_0D_1:
    .incbin "gfx/maps/0D_1.atr"             ; BC5A-BC99 (64 bytes)
MapAttr_0D_2:
    .incbin "gfx/maps/0D_2.atr"             ; BC9A-BCD9 (64 bytes)
MapAttr_0D_3:
    .incbin "gfx/maps/0D_3.atr"             ; BCDA-BD19 (64 bytes)
MapCHR_0D_0:
    .incbin "gfx/maps/bg_13_BD1A.chr"       ; BD1A-BF79 (608 bytes)
Map_obj_13_BF7A:
    .incbin "gfx/maps/obj_13_BF7A.chr"      ; BF7A-C409 (1168 bytes)
    .byte $32,$00,$32,$00,$33,$00,$33,$00                           ; C40A
MapColl_0D:
    .incbin "data/collision/0D.col"         ; C412-C5F1 (480 bytes)
MapHeader_0F:
    .byte $01,$02,$00,$00,$00,$01,$00,$00,<(MapColl_0F),>(MapColl_0F),<(MapActors_0F),>(MapActors_0F),<(Map_obj_13_D253),>(Map_obj_13_D253); C5F2 map 0F header: 1x2 screens, 1 palettes/CHR sets, collision D593, actors C60E, CHR D253
MapHeader_0F_NT:
    .word MapNT_0F_0, MapNT_0F_1                                    ; C600
MapHeader_0F_Attr:
    .word MapAttr_0F_0, MapAttr_0F_1                                ; C604
MapHeader_0F_ObjPal:
    .word Map_obj_13_D253+624                                                 ; C608
MapHeader_0F_BgPal:
    .word Map_obj_13_D253+608                                                 ; C60A
MapHeader_0F_BgChr:
    .word MapCHR_0F_0                                               ; C60C
MapActors_0F:
    MAP_ACTOR $00, $03, $00, $00, $0080, $0080, Map_obj_13_D253+640; C60E
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $00F0, Map_obj_13_D253+736; C618
    .byte $FF                                                   ; C622 end
MapNT_0F_0:
    .incbin "gfx/maps/0F_0.nt"              ; C623-C9E2 (960 bytes)
MapNT_0F_1:
    .incbin "gfx/maps/0F_1.nt"              ; C9E3-CDA2 (960 bytes)
MapAttr_0F_0:
    .incbin "gfx/maps/0F_0.atr"             ; CDA3-CDE2 (64 bytes)
MapAttr_0F_1:
    .incbin "gfx/maps/0F_1.atr"             ; CDE3-CE22 (64 bytes)
MapCHR_0F_0:
    .incbin "gfx/maps/bg_13_CE23.chr"       ; CE23-D252 (1072 bytes)
Map_obj_13_D253:
    .incbin "gfx/maps/obj_13_D253.chr"      ; D253-D592 (832 bytes)
MapColl_0F:
    .incbin "data/collision/0F.col"         ; D593-D682 (240 bytes)
MapHeader_11:
    .byte $02,$02,$00,$00,$00,$01,$00,$00,<(MapColl_11),>(MapColl_11),<(MapActors_11),>(MapActors_11),<(Map_obj_13_EC58),>(Map_obj_13_EC58); D683 map 11 header: 2x2 screens, 1 palettes/CHR sets, collision F7A8, actors D6A7, CHR EC58
MapHeader_11_NT:
    .word MapNT_11_0, MapNT_11_1, MapNT_11_2, MapNT_11_3            ; D691
MapHeader_11_Attr:
    .word MapAttr_11_0, MapAttr_11_1, MapAttr_11_2, MapAttr_11_3    ; D699
MapHeader_11_ObjPal:
    .word Map_obj_13_EC58+2192                                                ; D6A1
MapHeader_11_BgPal:
    .word Map_obj_13_EC58+2176                                                ; D6A3
MapHeader_11_BgChr:
    .word MapCHR_11_0                                               ; D6A5
MapActors_11:
    MAP_ACTOR $00, $03, $00, $00, $0080, $0080, Map_obj_13_EC58+2208; D6A7
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $00F0, Map_obj_13_EC58+2304; D6B1
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $00F0, Map_obj_13_EC58+2400; D6BB
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $00F0, Map_obj_13_EC58+2496; D6C5
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $00F0, Map_obj_13_EC58+2592; D6CF
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $00F0, Map_obj_13_EC58+2688; D6D9
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $00F0, Map_obj_13_EC58+2784; D6E3
    MAP_ACTOR $0F, $01, $07, $00, $0020, $00C0, Map_obj_13_EC58+2880; D6ED
    .byte $FF                                                   ; D6F7 end
MapNT_11_0:
    .incbin "gfx/maps/11_0.nt"              ; D6F8-DAB7 (960 bytes)
MapNT_11_1:
    .incbin "gfx/maps/11_1.nt"              ; DAB8-DE77 (960 bytes)
MapNT_11_2:
    .incbin "gfx/maps/11_2.nt"              ; DE78-E237 (960 bytes)
MapNT_11_3:
    .incbin "gfx/maps/11_3.nt"              ; E238-E5F7 (960 bytes)
MapAttr_11_0:
    .incbin "gfx/maps/11_0.atr"             ; E5F8-E637 (64 bytes)
MapAttr_11_1:
    .incbin "gfx/maps/11_1.atr"             ; E638-E677 (64 bytes)
MapAttr_11_2:
    .incbin "gfx/maps/11_2.atr"             ; E678-E6B7 (64 bytes)
MapAttr_11_3:
    .incbin "gfx/maps/11_3.atr"             ; E6B8-E6F7 (64 bytes)
MapCHR_11_0:
    .incbin "gfx/maps/bg_13_E6F8.chr"       ; E6F8-EC57 (1376 bytes)
Map_obj_13_EC58:
    .incbin "gfx/maps/obj_13_EC58.chr"      ; EC58-F7A7 (2896 bytes)
MapColl_11:
    .incbin "data/collision/11.col"         ; F7A8-F987 (480 bytes)
; free space: $F988-$FFAF (1576 bytes of $00, the linker fills up to the fixed tail)

; ---- fixed from $FFB0 on (segment BANK13_FIXED, placed by src/ff7.cfg): reset code, boot stub, vectors
.segment "BANK13_FIXED"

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
