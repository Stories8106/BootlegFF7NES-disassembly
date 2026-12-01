; Bank 14  (file offset $0A0010)
; first written by tools/make_src.py (code/data split by tools/trace_code.py, data layouts by tools/src_data.py);
; edited by hand since. Address comments are where a line was in the original ROM
.include "ram.inc"
.include "macros.inc"
.segment "BANK14"

MapHeaders:
    .word MapHeader_10, MapHeader_12, MapHeader_13, MapHeader_1C    ; 8000
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$40,$40                   ; 8008
MapHeader_10:
    .byte $04,$02,$00,$00,$00,$01,$00,$00,<(MapColl_10),>(MapColl_10),<(MapActors_10),>(MapActors_10),<(Map_obj_14_A489),>(Map_obj_14_A489); 8012 map 10 header: 4x2 screens, 1 palettes/CHR sets, collision A859, actors 8046, CHR A489
MapHeader_10_NT:
    .word MapNT_10_0, MapNT_10_1, MapNT_10_2, MapNT_10_3            ; 8020
    .word MapNT_10_4, MapNT_10_5, MapNT_10_6, MapNT_10_7            ; 8028
MapHeader_10_Attr:
    .word MapAttr_10_0, MapAttr_10_1, MapAttr_10_2, MapAttr_10_3    ; 8030
    .word MapAttr_10_4, MapAttr_10_5, MapAttr_10_6, MapAttr_10_7    ; 8038
MapHeader_10_ObjPal:
    .word Map_obj_14_A489+752                                                 ; 8040
MapHeader_10_BgPal:
    .word Map_obj_14_A489+736                                                 ; 8042
MapHeader_10_BgChr:
    .word MapCHR_10_0                                               ; 8044
MapActors_10:
    MAP_ACTOR $00, $03, $00, $00, $0080, $0080, Map_obj_14_A489+768; 8046
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $00F0, Map_obj_14_A489+864; 8050
    MAP_ACTOR $0F, $01, $04, $00, $0020, $0090, Map_obj_14_A489+960; 805A
    MAP_ACTOR $0F, $01, $05, $00, $0190, $0060, Map_obj_14_A489+960; 8064
    MAP_ACTOR $0F, $01, $06, $00, $0290, $0020, Map_obj_14_A489+960; 806E
    .byte $FF                                                   ; 8078 end
MapNT_10_0:
    .incbin "gfx/maps/10_0.nt"              ; 8079-8438 (960 bytes)
MapNT_10_1:
    .incbin "gfx/maps/10_1.nt"              ; 8439-87F8 (960 bytes)
MapNT_10_2:
    .incbin "gfx/maps/10_2.nt"              ; 87F9-8BB8 (960 bytes)
MapNT_10_3:
    .incbin "gfx/maps/10_3.nt"              ; 8BB9-8F78 (960 bytes)
MapNT_10_4:
    .incbin "gfx/maps/10_4.nt"              ; 8F79-9338 (960 bytes)
MapNT_10_5:
    .incbin "gfx/maps/10_5.nt"              ; 9339-96F8 (960 bytes)
MapNT_10_6:
    .incbin "gfx/maps/10_6.nt"              ; 96F9-9AB8 (960 bytes)
MapNT_10_7:
    .incbin "gfx/maps/10_7.nt"              ; 9AB9-9E78 (960 bytes)
MapAttr_10_0:
    .incbin "gfx/maps/10_0.atr"             ; 9E79-9EB8 (64 bytes)
MapAttr_10_1:
    .incbin "gfx/maps/10_1.atr"             ; 9EB9-9EF8 (64 bytes)
MapAttr_10_2:
    .incbin "gfx/maps/10_2.atr"             ; 9EF9-9F38 (64 bytes)
MapAttr_10_3:
    .incbin "gfx/maps/10_3.atr"             ; 9F39-9F78 (64 bytes)
MapAttr_10_4:
    .incbin "gfx/maps/10_4.atr"             ; 9F79-9FB8 (64 bytes)
MapAttr_10_5:
    .incbin "gfx/maps/10_5.atr"             ; 9FB9-9FF8 (64 bytes)
MapAttr_10_6:
    .incbin "gfx/maps/10_6.atr"             ; 9FF9-A038 (64 bytes)
MapAttr_10_7:
    .incbin "gfx/maps/10_7.atr"             ; A039-A078 (64 bytes)
MapCHR_10_0:
    .incbin "gfx/maps/bg_14_A079.chr"       ; A079-A488 (1040 bytes)
Map_obj_14_A489:
    .incbin "gfx/maps/obj_14_A489.chr"      ; A489-A858 (976 bytes)
MapColl_10:
    .incbin "data/collision/10.col"         ; A859-AC18 (960 bytes)
MapHeader_12:
    .byte $02,$04,$00,$00,$00,$01,$00,$00,<(MapColl_12),>(MapColl_12),<(MapActors_12),>(MapActors_12),<(Map_obj_14_D0D0),>(Map_obj_14_D0D0); AC19 map 12 header: 2x4 screens, 1 palettes/CHR sets, collision D830, actors AC4D, CHR D0D0
MapHeader_12_NT:
    .word MapNT_12_0, MapNT_12_1, MapNT_12_2, MapNT_12_3            ; AC27
    .word MapNT_12_4, MapNT_12_5, MapNT_12_6, MapNT_12_7            ; AC2F
MapHeader_12_Attr:
    .word MapAttr_12_0, MapAttr_12_1, MapAttr_12_2, MapAttr_12_3    ; AC37
    .word MapAttr_12_4, MapAttr_12_5, MapAttr_12_6, MapAttr_12_7    ; AC3F
MapHeader_12_ObjPal:
    .word Map_obj_14_D0D0+1392                                                ; AC47
MapHeader_12_BgPal:
    .word Map_obj_14_D0D0+1376                                                ; AC49
MapHeader_12_BgChr:
    .word MapCHR_12_0                                               ; AC4B
MapActors_12:
    MAP_ACTOR $00, $03, $00, $00, $0080, $0080, Map_obj_14_D0D0+1408; AC4D
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $00F0, Map_obj_14_D0D0+1504; AC57
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $00F0, Map_obj_14_D0D0+1600; AC61
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $00F0, Map_obj_14_D0D0+1696; AC6B
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $00F0, Map_obj_14_D0D0+1792; AC75
    .byte $FF                                                   ; AC7F end
MapNT_12_0:
    .incbin "gfx/maps/12_0.nt"              ; AC80-B03F (960 bytes)
MapNT_12_1:
    .incbin "gfx/maps/12_1.nt"              ; B040-B3FF (960 bytes)
MapNT_12_2:
    .incbin "gfx/maps/12_2.nt"              ; B400-B7BF (960 bytes)
MapNT_12_3:
    .incbin "gfx/maps/12_3.nt"              ; B7C0-BB7F (960 bytes)
MapNT_12_4:
    .incbin "gfx/maps/12_4.nt"              ; BB80-BF3F (960 bytes)
MapNT_12_5:
    .incbin "gfx/maps/12_5.nt"              ; BF40-C2FF (960 bytes)
MapNT_12_6:
    .incbin "gfx/maps/12_6.nt"              ; C300-C6BF (960 bytes)
MapNT_12_7:
    .incbin "gfx/maps/12_7.nt"              ; C6C0-CA7F (960 bytes)
MapAttr_12_0:
    .incbin "gfx/maps/12_0.atr"             ; CA80-CABF (64 bytes)
MapAttr_12_1:
    .incbin "gfx/maps/12_1.atr"             ; CAC0-CAFF (64 bytes)
MapAttr_12_2:
    .incbin "gfx/maps/12_2.atr"             ; CB00-CB3F (64 bytes)
MapAttr_12_3:
    .incbin "gfx/maps/12_3.atr"             ; CB40-CB7F (64 bytes)
MapAttr_12_4:
    .incbin "gfx/maps/12_4.atr"             ; CB80-CBBF (64 bytes)
MapAttr_12_5:
    .incbin "gfx/maps/12_5.atr"             ; CBC0-CBFF (64 bytes)
MapAttr_12_6:
    .incbin "gfx/maps/12_6.atr"             ; CC00-CC3F (64 bytes)
MapAttr_12_7:
    .incbin "gfx/maps/12_7.atr"             ; CC40-CC7F (64 bytes)
MapCHR_12_0:
    .incbin "gfx/maps/bg_14_CC80.chr"       ; CC80-D0CF (1104 bytes)
Map_obj_14_D0D0:
    .incbin "gfx/maps/obj_14_D0D0.chr"      ; D0D0-D82F (1888 bytes)
MapColl_12:
    .incbin "data/collision/12.col"         ; D830-DBEF (960 bytes)
MapHeader_13:
    .byte $04,$01,$00,$00,$00,$01,$00,$00,<(MapColl_13),>(MapColl_13),<(MapActors_13),>(MapActors_13),<(Map_obj_14_F02F),>(Map_obj_14_F02F); DBF0 map 13 header: 4x1 screens, 1 palettes/CHR sets, collision F1AF, actors DC14, CHR F02F
MapHeader_13_NT:
    .word MapNT_13_0, MapNT_13_1, MapNT_13_2, MapNT_13_3            ; DBFE
MapHeader_13_Attr:
    .word MapAttr_13_0, MapAttr_13_1, MapAttr_13_2, MapAttr_13_3    ; DC06
MapHeader_13_ObjPal:
    .word Map_obj_14_F02F+272                                                 ; DC0E
MapHeader_13_BgPal:
    .word Map_obj_14_F02F+256                                                 ; DC10
MapHeader_13_BgChr:
    .word MapCHR_13_0                                               ; DC12
MapActors_13:
    MAP_ACTOR $00, $03, $00, $00, $0080, $0080, Map_obj_14_F02F+288; DC14
    .byte $FF                                                   ; DC1E end
MapNT_13_0:
    .incbin "gfx/maps/13_0.nt"              ; DC1F-DFDE (960 bytes)
MapNT_13_1:
    .incbin "gfx/maps/13_1.nt"              ; DFDF-E39E (960 bytes)
MapNT_13_2:
    .incbin "gfx/maps/13_2.nt"              ; E39F-E75E (960 bytes)
MapNT_13_3:
    .incbin "gfx/maps/13_3.nt"              ; E75F-EB1E (960 bytes)
MapAttr_13_0:
    .incbin "gfx/maps/13_0.atr"             ; EB1F-EB5E (64 bytes)
MapAttr_13_1:
    .incbin "gfx/maps/13_1.atr"             ; EB5F-EB9E (64 bytes)
MapAttr_13_2:
    .incbin "gfx/maps/13_2.atr"             ; EB9F-EBDE (64 bytes)
MapAttr_13_3:
    .incbin "gfx/maps/13_3.atr"             ; EBDF-EC1E (64 bytes)
MapCHR_13_0:
    .incbin "gfx/maps/bg_14_EC1F.chr"       ; EC1F-F02E (1040 bytes)
Map_obj_14_F02F:
    .incbin "gfx/maps/obj_14_F02F.chr"      ; F02F-F1AE (384 bytes)
MapColl_13:
    .incbin "data/collision/13.col"         ; F1AF-F38E (480 bytes)
MapHeader_1C:
    .byte $01,$01,$00,$00,$00,$01,$00,$00,<(MapColl_1C),>(MapColl_1C),<(MapActors_1C),>(MapActors_1C),<(Map_obj_14_F8D6),>(Map_obj_14_F8D6); F38F map 1C header: 1x1 screens, 1 palettes/CHR sets, collision FD36, actors F3A7, CHR F8D6
MapHeader_1C_NT:
    .word MapNT_1C_0                                                ; F39D
MapHeader_1C_Attr:
    .word MapNT_1C_0+960                                            ; F39F
MapHeader_1C_ObjPal:
    .word Map_obj_14_F8D6+816                                                 ; F3A1
MapHeader_1C_BgPal:
    .word Map_obj_14_F8D6+800                                                 ; F3A3
MapHeader_1C_BgChr:
    .word MapCHR_1C_0                                               ; F3A5
MapActors_1C:
    MAP_ACTOR $00, $03, $00, $00, $0080, $0080, Map_obj_14_F8D6+832; F3A7
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $00F0, Map_obj_14_F8D6+928; F3B1
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $00F0, Map_obj_14_F8D6+1024; F3BB
    .byte $FF                                                   ; F3C5 end
MapNT_1C_0:
    .incbin "gfx/maps/1C_0.nam"             ; F3C6-F7C5 (1024 bytes)
MapCHR_1C_0:
    .incbin "gfx/maps/bg_14_F7C6.chr"       ; F7C6-F8D5 (272 bytes)
Map_obj_14_F8D6:
    .incbin "gfx/maps/obj_14_F8D6.chr"      ; F8D6-FD35 (1120 bytes)
MapColl_1C:
    .incbin "data/collision/1C.col"         ; FD36-FDAD (120 bytes)
    .res 26, $00                                                    ; FDAE
    .byte $01,$03,$07,$0D,$19,$39,$00,$00,$01,$02,$05,$0B,$13,$2B,$64,$E4; FDC8
    .byte $A1,$21,$25,$0D,$1D,$3D,$4C,$AD,$6A,$67,$6B,$5F,$2E,$5F,$68,$C8; FDD8
    .byte $C9,$43,$47,$4F,$00,$3F,$5A,$99,$5A,$D5,$CF,$D7,$BF,$5D,$7D,$FD; FDE8
    .byte $C5,$C5,$C5,$FD,$01,$FF,$BB,$77,$FF,$EF,$BF,$7F,$FF,$FF,$26,$27; FDF8
    .byte $85,$84,$A4,$B0,$B8,$BC,$32,$B5,$56,$66,$56,$5A,$44,$4A,$00,$00; FE08
    .byte $80,$C0,$E0,$B0,$98,$9C,$00,$00,$80,$40,$A0,$D0,$C8,$D4,$BE,$BF; FE18
    .byte $A3,$A3,$A3,$BF,$80,$FF,$53,$67,$5E,$D5,$7F,$77,$FF,$DD,$16,$13; FE28
    .byte $93,$C2,$E2,$F2,$00,$FC,$5A,$99,$DA,$EB,$B3,$7B,$FD,$FE,$06,$06; FE38
    .byte $06,$06,$06,$0C,$1C,$34,$04,$04,$04,$04,$04,$08,$14,$2C,$06,$06; FE48
    .byte $06,$06,$06,$06,$06,$06,$04,$04,$04,$04,$04,$04,$04,$04,$60,$60; FE58
    .byte $60,$60,$60,$60,$60,$60,$20,$20,$20,$20,$20,$20,$20,$20,$60,$60; FE68
    .byte $60,$60,$60,$30,$38,$2C,$20,$20,$20,$20,$20,$10,$28,$34,$00,$FF; FE78
    .byte $FF,$88,$88,$88,$88,$88,$00,$FF,$00,$CC,$CC,$CC,$CC,$CC,$00,$00; FE88
    .byte $80,$C0,$60,$60,$60,$60,$00,$00,$80,$40,$20,$20,$20,$20,$C0,$80; FE98
    .byte $80,$80,$80,$80,$80,$00,$40,$C0,$C0,$C0,$C0,$C0,$80,$00,$03,$01; FEA8
    .byte $00,$00,$00,$00,$00,$00,$02,$01,$00,$00,$00,$00,$00,$00,$00,$00; FEB8
    .byte $01,$03,$06,$06,$06,$06,$00,$00,$01,$02,$04,$04,$04,$04,$00,$00; FEC8
; free space: $FED8-$FFAF (216 bytes of $00, the linker fills up to the fixed tail)

; ---- fixed from $FFB0 on (segment BANK14_FIXED, placed by src/ff7.cfg): reset code, boot stub, vectors
.segment "BANK14_FIXED"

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
