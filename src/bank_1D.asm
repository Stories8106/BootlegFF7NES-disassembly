; Bank 1D  (file offset $0E8010)
; first written by tools/make_src.py (code/data split by tools/trace_code.py, data layouts by tools/src_data.py);
; edited by hand since. Address comments are where a line was in the original ROM
.include "ram.inc"
.include "macros.inc"
.segment "BANK1D"

MapHeaders:
    .word MapHeader_33, MapHeader_34, MapHeader_35, MapHeader_3D    ; 8000
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$40,$40                   ; 8008
MapHeader_33:
    .byte $02,$01,$00,$00,$00,$01,$00,$00,<(MapColl_33),>(MapColl_33),<(MapActors_33),>(MapActors_33),<(Map_obj_1D_8E83),>(Map_obj_1D_8E83); 8012 map 33 header: 2x1 screens, 1 palettes/CHR sets, collision 9843, actors 802E, CHR 8E83
MapHeader_33_NT:
    .word MapNT_33_0, MapNT_33_1                                    ; 8020
MapHeader_33_Attr:
    .word MapAttr_33_0, MapAttr_33_1                                ; 8024
MapHeader_33_ObjPal:
    .word Map_obj_1D_8E83+1808                                                ; 8028
MapHeader_33_BgPal:
    .word Map_obj_1D_8E83+1792                                                ; 802A
MapHeader_33_BgChr:
    .word MapCHR_33_0                                               ; 802C
MapActors_33:
    MAP_ACTOR $00, $03, $00, $00, $0080, $0080, Map_obj_1D_8E83+1824; 802E
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $00F0, Map_obj_1D_8E83+1920; 8038
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $00F0, Map_obj_1D_8E83+2016; 8042
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $00F0, Map_obj_1D_8E83+2112; 804C
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $00F0, Map_obj_1D_8E83+2208; 8056
    MAP_ACTOR $00, $03, $22, $00, $0020, $0030, Map_obj_1D_8E83+2304; 8060
    MAP_ACTOR $03, $03, $00, $00, $0FF0, $00F0, Map_obj_1D_8E83+2400; 806A
    MAP_ACTOR $03, $03, $00, $00, $0FF0, $00F0, Map_obj_1D_8E83+2432; 8074
    MAP_ACTOR $03, $03, $00, $00, $0FF0, $00F0, Map_obj_1D_8E83+2464; 807E
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $00F0, Map_obj_1D_8E83+2112; 8088
    .byte $FF                                                   ; 8092 end
MapNT_33_0:
    .incbin "gfx/maps/33_0.nt"              ; 8093-8452 (960 bytes)
MapNT_33_1:
    .incbin "gfx/maps/33_1.nt"              ; 8453-8812 (960 bytes)
MapAttr_33_0:
    .incbin "gfx/maps/33_0.atr"             ; 8813-8852 (64 bytes)
MapAttr_33_1:
    .incbin "gfx/maps/33_1.atr"             ; 8853-8892 (64 bytes)
MapCHR_33_0:
    .incbin "gfx/maps/bg_1D_8893.chr"       ; 8893-8E82 (1520 bytes)
Map_obj_1D_8E83:
    .incbin "gfx/maps/obj_1D_8E83.chr"      ; 8E83-9842 (2496 bytes)
MapColl_33:
    .incbin "data/collision/33.col"         ; 9843-9932 (240 bytes)
MapHeader_34:
    .byte $03,$02,$00,$00,$00,$01,$00,$00,<(MapColl_34),>(MapColl_34),<(MapActors_34),>(MapActors_34),<(Map_obj_1D_BB02),>(Map_obj_1D_BB02); 9933 map 34 header: 3x2 screens, 1 palettes/CHR sets, collision C912, actors 995F, CHR BB02
MapHeader_34_NT:
    .word MapNT_34_0, MapNT_34_1, MapNT_34_2, MapNT_34_3            ; 9941
    .word MapNT_34_4, MapNT_34_5                                    ; 9949
MapHeader_34_Attr:
    .word MapAttr_34_0, MapAttr_34_1, MapAttr_34_2, MapAttr_34_3    ; 994D
    .word MapAttr_34_4, MapAttr_34_5                                ; 9955
MapHeader_34_ObjPal:
    .word Map_obj_1D_BB02+2896                                                ; 9959
MapHeader_34_BgPal:
    .word Map_obj_1D_BB02+2880                                                ; 995B
MapHeader_34_BgChr:
    .word MapCHR_34_0                                               ; 995D
MapActors_34:
    MAP_ACTOR $00, $03, $00, $00, $0080, $0080, Map_obj_1D_BB02+2912; 995F
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $00F0, Map_obj_1D_BB02+3008; 9969
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $00F0, Map_obj_1D_BB02+3104; 9973
    MAP_ACTOR $03, $03, $00, $00, $0FF0, $00F0, Map_obj_1D_BB02+3200; 997D
    MAP_ACTOR $03, $03, $00, $00, $0FF0, $00F0, Map_obj_1D_BB02+3232; 9987
    MAP_ACTOR $03, $03, $00, $00, $0FF0, $00F0, Map_obj_1D_BB02+3264; 9991
    MAP_ACTOR $03, $03, $00, $00, $0FF0, $00F0, Map_obj_1D_BB02+3296; 999B
    MAP_ACTOR $03, $01, $10, $00, $00B0, $00D0, Map_obj_1D_BB02+3328; 99A5
    MAP_ACTOR $03, $01, $10, $00, $0010, $0070, Map_obj_1D_BB02+3360; 99AF
    MAP_ACTOR $00, $03, $22, $00, $0180, $00D0, Map_obj_1D_BB02+3392; 99B9
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $00F0, Map_obj_1D_BB02+3488; 99C3
    MAP_ACTOR $0F, $01, $0C, $00, $0070, $0070, Map_obj_1D_BB02+3584; 99CD
    MAP_ACTOR $0F, $01, $0D, $00, $0200, $0040, Map_obj_1D_BB02+3584; 99D7
    .byte $FF                                                   ; 99E1 end
MapNT_34_0:
    .incbin "gfx/maps/34_0.nt"              ; 99E2-9DA1 (960 bytes)
MapNT_34_1:
    .incbin "gfx/maps/34_1.nt"              ; 9DA2-A161 (960 bytes)
MapNT_34_2:
    .incbin "gfx/maps/34_2.nt"              ; A162-A521 (960 bytes)
MapNT_34_3:
    .incbin "gfx/maps/34_3.nt"              ; A522-A8E1 (960 bytes)
MapNT_34_4:
    .incbin "gfx/maps/34_4.nt"              ; A8E2-ACA1 (960 bytes)
MapNT_34_5:
    .incbin "gfx/maps/34_5.nt"              ; ACA2-B061 (960 bytes)
MapAttr_34_0:
    .incbin "gfx/maps/34_0.atr"             ; B062-B0A1 (64 bytes)
MapAttr_34_1:
    .incbin "gfx/maps/34_1.atr"             ; B0A2-B0E1 (64 bytes)
MapAttr_34_2:
    .incbin "gfx/maps/34_2.atr"             ; B0E2-B121 (64 bytes)
MapAttr_34_3:
    .incbin "gfx/maps/34_3.atr"             ; B122-B161 (64 bytes)
MapAttr_34_4:
    .incbin "gfx/maps/34_4.atr"             ; B162-B1A1 (64 bytes)
MapAttr_34_5:
    .incbin "gfx/maps/34_5.atr"             ; B1A2-B1E1 (64 bytes)
MapCHR_34_0:
    .incbin "gfx/maps/bg_1D_B1E2.chr"       ; B1E2-BB01 (2336 bytes)
Map_obj_1D_BB02:
    .incbin "gfx/maps/obj_1D_BB02.chr"      ; BB02-C911 (3600 bytes)
MapColl_34:
    .incbin "data/collision/34.col"         ; C912-CBE1 (720 bytes)
MapHeader_35:
    .byte $02,$02,$00,$00,$00,$01,$00,$00,<(MapColl_35),>(MapColl_35),<(MapActors_35),>(MapActors_35),<(Map_obj_1D_E261),>(Map_obj_1D_E261); CBE2 map 35 header: 2x2 screens, 1 palettes/CHR sets, collision E941, actors CC06, CHR E261
MapHeader_35_NT:
    .word MapNT_35_0, MapNT_35_1, MapNT_35_2, MapNT_35_3            ; CBF0
MapHeader_35_Attr:
    .word MapAttr_35_0, MapAttr_35_1, MapAttr_35_2, MapAttr_35_3    ; CBF8
MapHeader_35_ObjPal:
    .word Map_obj_1D_E261+1168                                                ; CC00
MapHeader_35_BgPal:
    .word Map_obj_1D_E261+1152                                                ; CC02
MapHeader_35_BgChr:
    .word MapCHR_35_0                                               ; CC04
MapActors_35:
    MAP_ACTOR $00, $03, $00, $00, $0080, $0080, Map_obj_1D_E261+1184; CC06
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $00F0, Map_obj_1D_E261+1280; CC10
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $00F0, Map_obj_1D_E261+1376; CC1A
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $00F0, Map_obj_1D_E261+1472; CC24
    MAP_ACTOR $00, $06, $00, $00, $0050, $0050, Map_obj_1D_E261+1568; CC2E
    MAP_ACTOR $00, $06, $00, $00, $0020, $0050, Map_obj_1D_E261+1664; CC38
    MAP_ACTOR $00, $06, $00, $00, $0020, $0060, Map_obj_1D_E261+1712; CC42
    MAP_ACTOR $00, $06, $33, $00, $00E0, $00C0, Map_obj_1D_E261+1376; CC4C
    MAP_ACTOR $00, $03, $22, $00, $0130, $0160, Map_obj_1D_E261+1472; CC56
    .byte $FF                                                   ; CC60 end
MapNT_35_0:
    .incbin "gfx/maps/35_0.nt"              ; CC61-D020 (960 bytes)
MapNT_35_1:
    .incbin "gfx/maps/35_1.nt"              ; D021-D3E0 (960 bytes)
MapNT_35_2:
    .incbin "gfx/maps/35_2.nt"              ; D3E1-D7A0 (960 bytes)
MapNT_35_3:
    .incbin "gfx/maps/35_3.nt"              ; D7A1-DB60 (960 bytes)
MapAttr_35_0:
    .incbin "gfx/maps/35_0.atr"             ; DB61-DBA0 (64 bytes)
MapAttr_35_1:
    .incbin "gfx/maps/35_1.atr"             ; DBA1-DBE0 (64 bytes)
MapAttr_35_2:
    .incbin "gfx/maps/35_2.atr"             ; DBE1-DC20 (64 bytes)
MapAttr_35_3:
    .incbin "gfx/maps/35_3.atr"             ; DC21-DC60 (64 bytes)
MapCHR_35_0:
    .incbin "gfx/maps/bg_1D_DC61.chr"       ; DC61-E260 (1536 bytes)
Map_obj_1D_E261:
    .incbin "gfx/maps/obj_1D_E261.chr"      ; E261-E940 (1760 bytes)
MapColl_35:
    .incbin "data/collision/35.col"         ; E941-EB20 (480 bytes)
MapHeader_3D:
    .byte $01,$01,$00,$00,$00,$01,$00,$00,<(MapColl_3D),>(MapColl_3D),<(MapActors_3D),>(MapActors_3D),<(Map_obj_1D_F348),>(Map_obj_1D_F348); EB21 map 3D header: 1x1 screens, 1 palettes/CHR sets, collision F738, actors EB39, CHR F348
MapHeader_3D_NT:
    .word MapNT_3D_0                                                ; EB2F
MapHeader_3D_Attr:
    .word MapNT_3D_0+960                                            ; EB31
MapHeader_3D_ObjPal:
    .word Map_obj_1D_F348+704                                                 ; EB33
MapHeader_3D_BgPal:
    .word Map_obj_1D_F348+688                                                 ; EB35
MapHeader_3D_BgChr:
    .word MapCHR_3D_0                                               ; EB37
MapActors_3D:
    MAP_ACTOR $00, $03, $00, $00, $0080, $0080, Map_obj_1D_F348+720; EB39
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $00F0, Map_obj_1D_F348+816; EB43
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $00F0, Map_obj_1D_F348+912; EB4D
    .byte $FF                                                   ; EB57 end
MapNT_3D_0:
    .incbin "gfx/maps/3D_0.nam"             ; EB58-EF57 (1024 bytes)
MapCHR_3D_0:
    .incbin "gfx/maps/bg_1D_EF58.chr"       ; EF58-F347 (1008 bytes)
Map_obj_1D_F348:
    .incbin "gfx/maps/obj_1D_F348.chr"      ; F348-F737 (1008 bytes)
MapColl_3D:
    .incbin "data/collision/3D.col"         ; F738-F7AF (120 bytes)
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$0F,$03,$20,$48,$40,$1C,$3F; F7B0
    .byte $00,$50,$0C,$13,$04,$20,$40,$00,$00,$B2,$08,$00,$34,$F8,$78,$00; F7C0
    .byte $00,$04,$B2,$00,$00,$00,$84,$78,$1E,$00,$60,$03,$00,$00,$35,$00; F7D0
    .byte $61,$1E,$00,$70,$07,$40,$02,$70,$02,$02,$E0,$80,$E8,$1C,$0E,$00; F7E0
    .byte $90,$04,$06,$60,$02,$C0,$10,$CC,$0E,$0F,$03,$20,$48,$40,$1C,$3F; F7F0
    .byte $00,$50,$0C,$13,$04,$20,$40,$00,$02,$B2,$08,$00,$34,$F8,$78,$00; F800
    .byte $00,$04,$B2,$00,$00,$00,$84,$78,$00,$5F,$0F,$33,$4C,$60,$5C,$3F; F810
    .byte $00,$47,$0B,$20,$44,$60,$1C,$33,$00,$B6,$BA,$00,$34,$F8,$FC,$78; F820
    .byte $00,$B2,$08,$00,$34,$F8,$34,$18,$7F,$1E,$60,$73,$07,$40,$37,$70; F830
    .byte $4D,$02,$60,$13,$04,$40,$36,$10,$7A,$16,$E6,$E0,$E8,$DC,$1E,$CC; F840
    .byte $42,$02,$E0,$80,$E8,$1C,$0E,$00,$0E,$5F,$0F,$33,$4C,$60,$5C,$3F; F850
    .byte $0E,$47,$0B,$20,$44,$60,$1C,$33,$02,$B6,$BA,$00,$34,$F8,$FC,$78; F860
    .byte $02,$B2,$08,$00,$34,$F8,$34,$18,$00,$B0,$08,$00,$34,$F8,$78,$00; F870
    .byte $00,$00,$B0,$00,$00,$00,$84,$78,$00,$00,$E0,$80,$E8,$1C,$0E,$00; F880
    .byte $90,$00,$00,$60,$00,$C0,$10,$CC,$78,$1C,$60,$78,$10,$40,$38,$7C; F890
    .byte $48,$00,$60,$10,$00,$40,$38,$18,$48,$00,$E0,$E0,$E8,$DC,$1E,$CC; F8A0
    .byte $40,$00,$E0,$80,$E8,$1C,$0E,$00,$00,$0D,$10,$00,$2C,$1F,$1E,$00; F8B0
    .byte $00,$00,$0D,$00,$00,$00,$21,$1E,$00,$00,$07,$01,$17,$38,$70,$00; F8C0
    .byte $09,$00,$00,$06,$00,$03,$08,$33,$1E,$38,$06,$1E,$08,$02,$1C,$3E; F8D0
    .byte $12,$00,$06,$08,$00,$02,$1C,$18,$12,$00,$07,$07,$17,$3B,$78,$33; F8E0
    .byte $02,$00,$07,$01,$17,$38,$70,$00,$00,$92,$EF,$BD,$F7,$7F,$65,$00; F8F0
    .byte $00,$9B,$DA,$7F,$EE,$BB,$46,$00,$00,$CC,$7E,$F6,$BC,$EE,$32,$00; F900
    .byte $00,$CC,$BA,$EE,$7C,$DA,$32,$00,$00,$33,$7E,$6F,$3D,$77,$4C,$00; F910
    .byte $00,$33,$5D,$77,$3E,$5B,$4C,$00,$00,$49,$F7,$BD,$EF,$FE,$A6,$00; F920
    .byte $00,$D9,$5B,$FE,$77,$DD,$62,$00,$3C,$37,$21,$25,$22,$12,$10,$0D; F930
    .byte $3C,$3F,$3F,$3F,$3F,$1F,$1F,$0F,$00,$00,$E0,$F0,$F0,$F8,$7C,$5C; F940
    .byte $00,$00,$E0,$50,$B0,$98,$F4,$F4,$06,$04,$0A,$0C,$08,$13,$13,$36; F950
    .byte $07,$07,$0F,$0F,$0F,$1F,$1F,$2E,$8E,$06,$34,$46,$E5,$F9,$C2,$FE; F960
    .byte $FA,$FE,$FC,$FE,$FF,$5F,$BE,$FE,$00,$00,$00,$00,$01,$02,$03,$06; F970
    .byte $00,$00,$00,$00,$01,$03,$02,$05,$00,$00,$00,$00,$00,$80,$80,$80; F980
    .byte $00,$00,$00,$00,$00,$80,$80,$80,$04,$03,$00,$00,$00,$00,$00,$00; F990
    .byte $07,$03,$00,$00,$00,$00,$00,$00,$80,$00,$00,$00,$00,$00,$00,$00; F9A0
    .byte $80,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$03,$03,$1F,$17; F9B0
    .byte $00,$00,$00,$00,$03,$02,$1F,$1E,$F8,$D8,$F0,$70,$D0,$D0,$B8,$E8; F9C0
    .byte $E8,$B8,$D0,$70,$F0,$F0,$78,$38,$11,$18,$3E,$6C,$45,$CF,$AC,$F4; F9D0
    .byte $1F,$1F,$3F,$7F,$7F,$FF,$FC,$5C,$88,$3C,$76,$32,$BB,$ED,$07,$00; F9E0
    .byte $78,$FC,$DE,$FE,$FF,$EF,$07,$00,$00,$00,$00,$00,$00,$00,$00,$00; F9F0
; free space: $FA00-$FFAF (1456 bytes of $00, the linker fills up to the fixed tail)

; ---- fixed from $FFB0 on (segment BANK1D_FIXED, placed by src/ff7.cfg): reset code, boot stub, vectors
.segment "BANK1D_FIXED"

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
