; Bank 1B  (file offset $0D8010)
; first written by tools/make_src.py (code/data split by tools/trace_code.py, data layouts by tools/src_data.py);
; edited by hand since. Address comments are where a line was in the original ROM
.include "ram.inc"
.include "macros.inc"
.segment "BANK1B"

MapHeaders:
    .word MapHeader_2C, MapHeader_2D, MapHeader_2E, MapHeader_36    ; 8000
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$40,$40                   ; 8008
MapHeader_2C:
    .byte $01,$01,$00,$00,$00,$01,$00,$00,<(MapColl_2C),>(MapColl_2C),<(MapActors_2C),>(MapActors_2C),<(Map_obj_1B_871F),>(Map_obj_1B_871F); 8012 map 2C header: 1x1 screens, 1 palettes/CHR sets, collision 8A1F, actors 802A, CHR 871F
MapHeader_2C_NT:
    .word MapNT_2C_0                                                ; 8020
MapHeader_2C_Attr:
    .word MapNT_2C_0+960                                            ; 8022
MapHeader_2C_ObjPal:
    .word Map_obj_1B_871F+560                                                 ; 8024
MapHeader_2C_BgPal:
    .word Map_obj_1B_871F+544                                                 ; 8026
MapHeader_2C_BgChr:
    .word MapCHR_2C_0                                               ; 8028
MapActors_2C:
    MAP_ACTOR $00, $03, $00, $00, $0080, $0080, Map_obj_1B_871F+576; 802A
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $00F0, Map_obj_1B_871F+672; 8034
    .byte $FF                                                   ; 803E end
MapNT_2C_0:
    .incbin "gfx/maps/2C_0.nam"             ; 803F-843E (1024 bytes)
MapCHR_2C_0:
    .incbin "gfx/maps/bg_1B_843F.chr"       ; 843F-871E (736 bytes)
Map_obj_1B_871F:
    .incbin "gfx/maps/obj_1B_871F.chr"      ; 871F-8A1E (768 bytes)
MapColl_2C:
    .incbin "data/collision/2C.col"         ; 8A1F-8A96 (120 bytes)
MapHeader_2D:
    .byte $03,$04,$00,$00,$00,$01,$00,$00,<(MapColl_2D),>(MapColl_2D),<(MapActors_2D),>(MapActors_2D),<(Map_obj_1B_BC66),>(Map_obj_1B_BC66); 8A97 map 2D header: 3x4 screens, 1 palettes/CHR sets, collision C70E, actors 8ADB, CHR BC66
MapHeader_2D_NT:
    .word MapNT_2D_0, MapNT_2D_1, MapNT_2D_2, MapNT_2D_3            ; 8AA5
    .word MapNT_2D_4, MapNT_2D_5, MapNT_2D_6, MapNT_2D_7            ; 8AAD
    .word MapNT_2D_8, MapNT_2D_9, MapNT_2D_10, MapNT_2D_11          ; 8AB5
MapHeader_2D_Attr:
    .word MapAttr_2D_0, MapAttr_2D_1, MapAttr_2D_2, MapAttr_2D_3    ; 8ABD
    .word MapAttr_2D_4, MapAttr_2D_5, MapAttr_2D_6, MapAttr_2D_7    ; 8AC5
    .word MapAttr_2D_8, MapAttr_2D_9, MapAttr_2D_10, MapAttr_2D_11  ; 8ACD
MapHeader_2D_ObjPal:
    .word Map_obj_1B_BC66+2112                                                ; 8AD5
MapHeader_2D_BgPal:
    .word Map_obj_1B_BC66+2096                                                ; 8AD7
MapHeader_2D_BgChr:
    .word MapCHR_2D_0                                               ; 8AD9
MapActors_2D:
    MAP_ACTOR $00, $03, $00, $00, $0080, $0080, Map_obj_1B_BC66+2128; 8ADB
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $00F0, Map_obj_1B_BC66+2224; 8AE5
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $00F0, Map_obj_1B_BC66+2320; 8AEF
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $00F0, Map_obj_1B_BC66+2416; 8AF9
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $00F0, Map_obj_1B_BC66+2512; 8B03
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $00F0, Map_obj_1B_BC66+2608; 8B0D
    MAP_ACTOR $03, $03, $00, $00, $0FF0, $00F0, Map_obj_1B_BC66+2704; 8B17
    MAP_ACTOR $03, $03, $00, $00, $0FF0, $00F0, Map_obj_1B_BC66+2704; 8B21
    MAP_ACTOR $03, $03, $00, $00, $0FF0, $00F0, Map_obj_1B_BC66+2704; 8B2B
    .byte $FF                                                   ; 8B35 end
MapNT_2D_0:
    .incbin "gfx/maps/2D_0.nt"              ; 8B36-8EF5 (960 bytes)
MapNT_2D_1:
    .incbin "gfx/maps/2D_1.nt"              ; 8EF6-92B5 (960 bytes)
MapNT_2D_2:
    .incbin "gfx/maps/2D_2.nt"              ; 92B6-9675 (960 bytes)
MapNT_2D_3:
    .incbin "gfx/maps/2D_3.nt"              ; 9676-9A35 (960 bytes)
MapNT_2D_4:
    .incbin "gfx/maps/2D_4.nt"              ; 9A36-9DF5 (960 bytes)
MapNT_2D_5:
    .incbin "gfx/maps/2D_5.nt"              ; 9DF6-A1B5 (960 bytes)
MapNT_2D_6:
    .incbin "gfx/maps/2D_6.nt"              ; A1B6-A575 (960 bytes)
MapNT_2D_7:
    .incbin "gfx/maps/2D_7.nt"              ; A576-A935 (960 bytes)
MapNT_2D_8:
    .incbin "gfx/maps/2D_8.nt"              ; A936-ACF5 (960 bytes)
MapNT_2D_9:
    .incbin "gfx/maps/2D_9.nt"              ; ACF6-B0B5 (960 bytes)
MapNT_2D_10:
    .incbin "gfx/maps/2D_10.nt"             ; B0B6-B475 (960 bytes)
MapNT_2D_11:
    .incbin "gfx/maps/2D_11.nt"             ; B476-B835 (960 bytes)
MapAttr_2D_0:
    .incbin "gfx/maps/2D_0.atr"             ; B836-B875 (64 bytes)
MapAttr_2D_1:
    .incbin "gfx/maps/2D_1.atr"             ; B876-B8B5 (64 bytes)
MapAttr_2D_2:
    .incbin "gfx/maps/2D_2.atr"             ; B8B6-B8F5 (64 bytes)
MapAttr_2D_3:
    .incbin "gfx/maps/2D_3.atr"             ; B8F6-B935 (64 bytes)
MapAttr_2D_4:
    .incbin "gfx/maps/2D_4.atr"             ; B936-B975 (64 bytes)
MapAttr_2D_5:
    .incbin "gfx/maps/2D_5.atr"             ; B976-B9B5 (64 bytes)
MapAttr_2D_6:
    .incbin "gfx/maps/2D_6.atr"             ; B9B6-B9F5 (64 bytes)
MapAttr_2D_7:
    .incbin "gfx/maps/2D_7.atr"             ; B9F6-BA35 (64 bytes)
MapAttr_2D_8:
    .incbin "gfx/maps/2D_8.atr"             ; BA36-BA75 (64 bytes)
MapAttr_2D_9:
    .incbin "gfx/maps/2D_9.atr"             ; BA76-BAB5 (64 bytes)
MapAttr_2D_10:
    .incbin "gfx/maps/2D_10.atr"            ; BAB6-BAF5 (64 bytes)
MapAttr_2D_11:
    .incbin "gfx/maps/2D_11.atr"            ; BAF6-BB35 (64 bytes)
MapCHR_2D_0:
    .incbin "gfx/maps/bg_1B_BB36.chr"       ; BB36-BC65 (304 bytes)
Map_obj_1B_BC66:
    .incbin "gfx/maps/obj_1B_BC66.chr"      ; BC66-C705 (2720 bytes)
    .byte $34,$00,$34,$00,$34,$00,$34,$00                           ; C706
MapColl_2D:
    .incbin "data/collision/2D.col"         ; C70E-CCAD (1440 bytes)
MapHeader_2E:
    .byte $02,$02,$00,$00,$00,$01,$00,$00,<(MapColl_2E),>(MapColl_2E),<(MapActors_2E),>(MapActors_2E),<(Map_obj_1B_E02D),>(Map_obj_1B_E02D); CCAE map 2E header: 2x2 screens, 1 palettes/CHR sets, collision EA4D, actors CCD2, CHR E02D
MapHeader_2E_NT:
    .word MapNT_2E_0, MapNT_2E_1, MapNT_2E_2, MapNT_2E_3            ; CCBC
MapHeader_2E_Attr:
    .word MapAttr_2E_0, MapAttr_2E_1, MapAttr_2E_2, MapAttr_2E_3    ; CCC4
MapHeader_2E_ObjPal:
    .word Map_obj_1B_E02D+1872                                                ; CCCC
MapHeader_2E_BgPal:
    .word Map_obj_1B_E02D+1856                                                ; CCCE
MapHeader_2E_BgChr:
    .word MapCHR_2E_0                                               ; CCD0
MapActors_2E:
    MAP_ACTOR $00, $03, $00, $00, $0080, $0080, Map_obj_1B_E02D+1888; CCD2
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $00F0, Map_obj_1B_E02D+1984; CCDC
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $00F0, Map_obj_1B_E02D+2080; CCE6
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $00F0, Map_obj_1B_E02D+2176; CCF0
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $00F0, Map_obj_1B_E02D+2272; CCFA
    MAP_ACTOR $00, $0C, $00, $00, $0090, $00C0, Map_obj_1B_E02D+2368; CD04
    MAP_ACTOR $03, $01, $00, $00, $0040, $0080, Map_obj_1B_E02D+2464; CD0E
    MAP_ACTOR $00, $0A, $00, $00, $0130, $0150, Map_obj_1B_E02D+2496; CD18
    MAP_ACTOR $03, $01, $00, $00, $0050, $0080, Map_obj_1B_E02D+2464; CD22
    .byte $FF                                                   ; CD2C end
MapNT_2E_0:
    .incbin "gfx/maps/2E_0.nt"              ; CD2D-D0EC (960 bytes)
MapNT_2E_1:
    .incbin "gfx/maps/2E_1.nt"              ; D0ED-D4AC (960 bytes)
MapNT_2E_2:
    .incbin "gfx/maps/2E_2.nt"              ; D4AD-D86C (960 bytes)
MapNT_2E_3:
    .incbin "gfx/maps/2E_3.nt"              ; D86D-DC2C (960 bytes)
MapAttr_2E_0:
    .incbin "gfx/maps/2E_0.atr"             ; DC2D-DC6C (64 bytes)
MapAttr_2E_1:
    .incbin "gfx/maps/2E_1.atr"             ; DC6D-DCAC (64 bytes)
MapAttr_2E_2:
    .incbin "gfx/maps/2E_2.atr"             ; DCAD-DCEC (64 bytes)
MapAttr_2E_3:
    .incbin "gfx/maps/2E_3.atr"             ; DCED-DD2C (64 bytes)
MapCHR_2E_0:
    .incbin "gfx/maps/bg_1B_DD2D.chr"       ; DD2D-E02C (768 bytes)
Map_obj_1B_E02D:
    .incbin "gfx/maps/obj_1B_E02D.chr"      ; E02D-EA4C (2592 bytes)
MapColl_2E:
    .incbin "data/collision/2E.col"         ; EA4D-EC2C (480 bytes)
MapHeader_36:
    .byte $01,$01,$00,$00,$00,$01,$00,$00,<(MapColl_36),>(MapColl_36),<(MapActors_36),>(MapActors_36),<(Map_obj_1B_F2B4),>(Map_obj_1B_F2B4); EC2D map 36 header: 1x1 screens, 1 palettes/CHR sets, collision FDC4, actors EC45, CHR F2B4
MapHeader_36_NT:
    .word MapNT_36_0                                                ; EC3B
MapHeader_36_Attr:
    .word MapNT_36_0+960                                            ; EC3D
MapHeader_36_ObjPal:
    .word Map_obj_1B_F2B4+2000                                                ; EC3F
MapHeader_36_BgPal:
    .word Map_obj_1B_F2B4+1984                                                ; EC41
MapHeader_36_BgChr:
    .word MapCHR_36_0                                               ; EC43
MapActors_36:
    MAP_ACTOR $00, $03, $00, $00, $0080, $0080, Map_obj_1B_F2B4+2016; EC45
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $00F0, Map_obj_1B_F2B4+2112; EC4F
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $00F0, Map_obj_1B_F2B4+2208; EC59
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $00F0, Map_obj_1B_F2B4+2304; EC63
    MAP_ACTOR $00, $03, $00, $00, $0020, $0040, Map_obj_1B_F2B4+2400; EC6D
    MAP_ACTOR $03, $03, $00, $00, $00B0, $0090, Map_obj_1B_F2B4+2496; EC77
    MAP_ACTOR $03, $03, $00, $00, $00B0, $00A0, Map_obj_1B_F2B4+2568; EC81
    MAP_ACTOR $00, $08, $00, $00, $00A0, $00B0, Map_obj_1B_F2B4+2400; EC8B
    MAP_ACTOR $00, $08, $00, $00, $0FF0, $00B0, Map_obj_1B_F2B4+2640; EC95
    MAP_ACTOR $00, $08, $00, $00, $0FF0, $00B0, Map_obj_1B_F2B4+2400; EC9F
    MAP_ACTOR $00, $08, $00, $00, $0FF0, $00B0, Map_obj_1B_F2B4+2736; ECA9
    .byte $FF                                                   ; ECB3 end
MapNT_36_0:
    .incbin "gfx/maps/36_0.nam"             ; ECB4-F0B3 (1024 bytes)
MapCHR_36_0:
    .incbin "gfx/maps/bg_1B_F0B4.chr"       ; F0B4-F2B3 (512 bytes)
Map_obj_1B_F2B4:
    .incbin "gfx/maps/obj_1B_F2B4.chr"      ; F2B4-FDC3 (2832 bytes)
MapColl_36:
    .incbin "data/collision/36.col"         ; FDC4-FE3B (120 bytes)
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$03,$0C,$10,$2C,$11,$25,$19,$0F; FE3C
    .byte $03,$0F,$1F,$3F,$1F,$3F,$1F,$0F,$EF,$12,$04,$04,$32,$7D,$7B,$F9; FE4C
    .byte $EF,$FE,$FC,$FC,$FE,$CF,$EB,$A9,$7B,$25,$12,$14,$29,$33,$17,$1F; FE5C
    .byte $7F,$3F,$1F,$1F,$3F,$3E,$1F,$1A,$C0,$30,$8C,$62,$D4,$E8,$E8,$F0; FE6C
    .byte $C0,$F0,$FC,$FE,$FC,$38,$78,$50,$03,$0C,$30,$40,$20,$20,$10,$38; FE7C
    .byte $03,$0F,$3F,$7F,$3F,$3F,$1F,$3F,$DE,$24,$08,$08,$04,$0C,$08,$10; FE8C
    .byte $DE,$FC,$F8,$F8,$FC,$FC,$F8,$F0,$08,$06,$0F,$0F,$07,$03,$02,$01; FE9C
    .byte $0F,$07,$09,$08,$06,$03,$03,$01,$F8,$70,$D0,$D0,$F0,$F0,$10,$10; FEAC
    .byte $88,$F0,$F0,$70,$50,$F0,$F0,$F0,$08,$06,$0F,$1F,$1F,$0C,$11,$0B; FEBC
    .byte $0F,$07,$09,$11,$13,$0F,$1F,$0F,$F8,$70,$D0,$50,$F0,$08,$84,$C8; FECC
    .byte $88,$F0,$F0,$F0,$D0,$F8,$FC,$F8,$17,$3F,$7A,$7F,$38,$0B,$05,$07; FEDC
    .byte $1C,$27,$4F,$4E,$3F,$0F,$07,$07,$F8,$C8,$5C,$F8,$10,$F0,$10,$30; FEEC
    .byte $38,$F8,$F4,$78,$F0,$F0,$F0,$F0,$47,$3B,$7F,$7E,$39,$0D,$07,$3F; FEFC
    .byte $7F,$3F,$4F,$4F,$3F,$0F,$07,$3F,$E8,$C8,$FC,$38,$F0,$10,$10,$38; FF0C
    .byte $F8,$F8,$F4,$F8,$F0,$F0,$F0,$F8,$01,$06,$08,$10,$11,$11,$12,$26; FF1C
    .byte $01,$07,$0F,$1F,$1F,$1F,$1D,$3D,$F4,$0A,$61,$97,$39,$79,$78,$F8; FF2C
    .byte $F4,$FE,$FF,$FF,$C9,$E9,$A8,$28,$03,$0C,$13,$14,$2B,$3F,$77,$5F; FF3C
    .byte $03,$0F,$1F,$1F,$3C,$3E,$5A,$7A,$C0,$30,$68,$98,$F4,$E4,$E8,$F8; FF4C
    .byte $C0,$F0,$F8,$F8,$1C,$7C,$58,$58,$7F,$77,$4F,$0F,$07,$0F,$03,$02; FF5C
    .byte $7F,$77,$49,$08,$04,$0F,$02,$03,$F0,$E0,$D0,$E0,$A0,$20,$C0,$20; FF6C
    .byte $10,$E0,$F0,$E0,$E0,$E0,$40,$E0,$0E,$1E,$3E,$7F,$34,$08,$01,$03; FF7C
    .byte $0F,$1F,$27,$4F,$37,$0F,$01,$03,$F8,$D8,$7C,$78,$20,$20,$E0,$40; FF8C
    .byte $38,$F8,$F4,$F8,$E0,$E0,$20,$C0,$FF,$DB,$3E,$7E,$34,$08,$03,$07; FF9C
    .byte $EC,$DF,$2F,$4F                                           ; FFAC

; ---- fixed from $FFB0 on (segment BANK1B_FIXED, placed by src/ff7.cfg): reset code, boot stub, vectors
.segment "BANK1B_FIXED"

    .byte $37,$0F,$03,$07,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00; FFB0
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
