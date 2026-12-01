; Bank 1E  (file offset $0F0010)
; first written by tools/make_src.py (code/data split by tools/trace_code.py, data layouts by tools/src_data.py);
; edited by hand since. Address comments are where a line was in the original ROM
.include "ram.inc"
.include "macros.inc"
.segment "BANK1E"

MapHeaders:
    .word MapHeader_37, MapHeader_38, MapHeader_39, MapHeader_3A    ; 8000
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$40,$40                   ; 8008
MapHeader_37:
    .byte $02,$02,$00,$00,$00,$01,$00,$00,<(MapColl_37),>(MapColl_37),<(MapActors_37),>(MapActors_37),<(Map_obj_1E_9283),>(Map_obj_1E_9283); 8012 map 37 header: 2x2 screens, 1 palettes/CHR sets, collision 9AD3, actors 8036, CHR 9283
MapHeader_37_NT:
    .word MapNT_37_0, MapNT_37_1, MapNT_37_2, MapNT_37_3            ; 8020
MapHeader_37_Attr:
    .word MapAttr_37_0, MapAttr_37_1, MapAttr_37_2, MapAttr_37_3    ; 8028
MapHeader_37_ObjPal:
    .word Map_obj_1E_9283+1536                                                ; 8030
MapHeader_37_BgPal:
    .word Map_obj_1E_9283+1520                                                ; 8032
MapHeader_37_BgChr:
    .word MapCHR_37_0                                               ; 8034
MapActors_37:
    MAP_ACTOR $00, $03, $00, $00, $0080, $0080, Map_obj_1E_9283+1552; 8036
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $00F0, Map_obj_1E_9283+1648; 8040
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $00F0, Map_obj_1E_9283+1744; 804A
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $00F0, Map_obj_1E_9283+1840; 8054
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $00F0, Map_obj_1E_9283+1936; 805E
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $00F0, Map_obj_1E_9283+2032; 8068
    .byte $FF                                                   ; 8072 end
MapNT_37_0:
    .incbin "gfx/maps/37_0.nt"              ; 8073-8432 (960 bytes)
MapNT_37_1:
    .incbin "gfx/maps/37_1.nt"              ; 8433-87F2 (960 bytes)
MapNT_37_2:
    .incbin "gfx/maps/37_2.nt"              ; 87F3-8BB2 (960 bytes)
MapNT_37_3:
    .incbin "gfx/maps/37_3.nt"              ; 8BB3-8F72 (960 bytes)
MapAttr_37_0:
    .incbin "gfx/maps/37_0.atr"             ; 8F73-8FB2 (64 bytes)
MapAttr_37_1:
    .incbin "gfx/maps/37_1.atr"             ; 8FB3-8FF2 (64 bytes)
MapAttr_37_2:
    .incbin "gfx/maps/37_2.atr"             ; 8FF3-9032 (64 bytes)
MapAttr_37_3:
    .incbin "gfx/maps/37_3.atr"             ; 9033-9072 (64 bytes)
MapCHR_37_0:
    .incbin "gfx/maps/bg_1E_9073.chr"       ; 9073-9282 (528 bytes)
Map_obj_1E_9283:
    .incbin "gfx/maps/obj_1E_9283.chr"      ; 9283-9AD2 (2128 bytes)
MapColl_37:
    .incbin "data/collision/37.col"         ; 9AD3-9CB2 (480 bytes)
MapHeader_38:
    .byte $02,$03,$00,$00,$00,$01,$00,$00,<(MapColl_38),>(MapColl_38),<(MapActors_38),>(MapActors_38),<(Map_obj_1E_BA10),>(Map_obj_1E_BA10); 9CB3 map 38 header: 2x3 screens, 1 palettes/CHR sets, collision C4F8, actors 9CDF, CHR BA10
MapHeader_38_NT:
    .word MapNT_38_0, MapNT_38_1, MapNT_38_2, MapNT_38_3            ; 9CC1
    .word MapNT_38_4, MapNT_38_5                                    ; 9CC9
MapHeader_38_Attr:
    .word MapAttr_38_0, MapAttr_38_1, MapAttr_38_2, MapAttr_38_3    ; 9CCD
    .word MapAttr_38_4, MapAttr_38_5                                ; 9CD5
MapHeader_38_ObjPal:
    .word Map_obj_1E_BA10+2096                                                ; 9CD9
MapHeader_38_BgPal:
    .word Map_obj_1E_BA10+2080                                                ; 9CDB
MapHeader_38_BgChr:
    .word MapCHR_38_0                                               ; 9CDD
MapActors_38:
    MAP_ACTOR $00, $03, $00, $00, $0080, $0080, Map_obj_1E_BA10+2112; 9CDF
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $00F0, Map_obj_1E_BA10+2208; 9CE9
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $00F0, Map_obj_1E_BA10+2304; 9CF3
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $00F0, Map_obj_1E_BA10+2400; 9CFD
    MAP_ACTOR $00, $03, $33, $00, $01B0, $0050, Map_obj_1E_BA10+2496; 9D07
    MAP_ACTOR $00, $06, $33, $00, $00F0, $0190, Map_obj_1E_BA10+2592; 9D11
    MAP_ACTOR $00, $09, $22, $00, $01A0, $01C0, Map_obj_1E_BA10+2688; 9D1B
    MAP_ACTOR $04, $01, $00, $00, $0FF0, $00F0, Map_obj_1E_BA10+2784; 9D25
    .byte $FF                                                   ; 9D2F end
MapNT_38_0:
    .incbin "gfx/maps/38_0.nt"              ; 9D30-A0EF (960 bytes)
MapNT_38_1:
    .incbin "gfx/maps/38_1.nt"              ; A0F0-A4AF (960 bytes)
MapNT_38_2:
    .incbin "gfx/maps/38_2.nt"              ; A4B0-A86F (960 bytes)
MapNT_38_3:
    .incbin "gfx/maps/38_3.nt"              ; A870-AC2F (960 bytes)
MapNT_38_4:
    .incbin "gfx/maps/38_4.nt"              ; AC30-AFEF (960 bytes)
MapNT_38_5:
    .incbin "gfx/maps/38_5.nt"              ; AFF0-B3AF (960 bytes)
MapAttr_38_0:
    .incbin "gfx/maps/38_0.atr"             ; B3B0-B3EF (64 bytes)
MapAttr_38_1:
    .incbin "gfx/maps/38_1.atr"             ; B3F0-B42F (64 bytes)
MapAttr_38_2:
    .incbin "gfx/maps/38_2.atr"             ; B430-B46F (64 bytes)
MapAttr_38_3:
    .incbin "gfx/maps/38_3.atr"             ; B470-B4AF (64 bytes)
MapAttr_38_4:
    .incbin "gfx/maps/38_4.atr"             ; B4B0-B4EF (64 bytes)
MapAttr_38_5:
    .incbin "gfx/maps/38_5.atr"             ; B4F0-B52F (64 bytes)
MapCHR_38_0:
    .incbin "gfx/maps/bg_1E_B530.chr"       ; B530-BA0F (1248 bytes)
Map_obj_1E_BA10:
    .incbin "gfx/maps/obj_1E_BA10.chr"      ; BA10-C4EF (2784 bytes)
    .byte $7E,$02,$7F,$02,$80,$02,$81,$02                           ; C4F0
MapColl_38:
    .incbin "data/collision/38.col"         ; C4F8-C7C7 (720 bytes)
MapHeader_39:
    .byte $01,$03,$00,$00,$00,$01,$00,$00,<(MapColl_39),>(MapColl_39),<(MapActors_39),>(MapActors_39),<(Map_obj_1E_D7F1),>(Map_obj_1E_D7F1); C7C8 map 39 header: 1x3 screens, 1 palettes/CHR sets, collision DD31, actors C7E8, CHR D7F1
MapHeader_39_NT:
    .word MapNT_39_0, MapNT_39_1, MapNT_39_2                        ; C7D6
MapHeader_39_Attr:
    .word MapAttr_39_0, MapAttr_39_1, MapAttr_39_2                  ; C7DC
MapHeader_39_ObjPal:
    .word Map_obj_1E_D7F1+944                                                 ; C7E2
MapHeader_39_BgPal:
    .word Map_obj_1E_D7F1+928                                                 ; C7E4
MapHeader_39_BgChr:
    .word MapCHR_39_0                                               ; C7E6
MapActors_39:
    MAP_ACTOR $00, $03, $00, $00, $0080, $0080, Map_obj_1E_D7F1+960; C7E8
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $00F0, Map_obj_1E_D7F1+1056; C7F2
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $00F0, Map_obj_1E_D7F1+1152; C7FC
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $00F0, Map_obj_1E_D7F1+1248; C806
    .byte $FF                                                   ; C810 end
MapNT_39_0:
    .incbin "gfx/maps/39_0.nt"              ; C811-CBD0 (960 bytes)
MapNT_39_1:
    .incbin "gfx/maps/39_1.nt"              ; CBD1-CF90 (960 bytes)
MapNT_39_2:
    .incbin "gfx/maps/39_2.nt"              ; CF91-D350 (960 bytes)
MapAttr_39_0:
    .incbin "gfx/maps/39_0.atr"             ; D351-D390 (64 bytes)
MapAttr_39_1:
    .incbin "gfx/maps/39_1.atr"             ; D391-D3D0 (64 bytes)
MapAttr_39_2:
    .incbin "gfx/maps/39_2.atr"             ; D3D1-D410 (64 bytes)
MapCHR_39_0:
    .incbin "gfx/maps/bg_1E_D411.chr"       ; D411-D7F0 (992 bytes)
Map_obj_1E_D7F1:
    .incbin "gfx/maps/obj_1E_D7F1.chr"      ; D7F1-DD30 (1344 bytes)
MapColl_39:
    .incbin "data/collision/39.col"         ; DD31-DE98 (360 bytes)
MapHeader_3A:
    .byte $01,$03,$00,$00,$00,$01,$00,$00,<(MapColl_3A),>(MapColl_3A),<(MapActors_3A),>(MapActors_3A),<(Map_obj_1E_EED2),>(Map_obj_1E_EED2); DE99 map 3A header: 1x3 screens, 1 palettes/CHR sets, collision FD4A, actors DEB9, CHR EED2
MapHeader_3A_NT:
    .word MapNT_3A_0, MapNT_3A_1, MapNT_3A_2                        ; DEA7
MapHeader_3A_Attr:
    .word MapAttr_3A_0, MapAttr_3A_1, MapAttr_3A_2                  ; DEAD
MapHeader_3A_ObjPal:
    .word Map_obj_1E_EED2+2816                                                ; DEB3
MapHeader_3A_BgPal:
    .word Map_obj_1E_EED2+2800                                                ; DEB5
MapHeader_3A_BgChr:
    .word MapCHR_3A_0                                               ; DEB7
MapActors_3A:
    MAP_ACTOR $00, $03, $00, $00, $0080, $0080, Map_obj_1E_EED2+2832; DEB9
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $00F0, Map_obj_1E_EED2+2928; DEC3
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $00F0, Map_obj_1E_EED2+3024; DECD
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $00F0, Map_obj_1E_EED2+3120; DED7
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $00F0, Map_obj_1E_EED2+3216; DEE1
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $00F0, Map_obj_1E_EED2+3312; DEEB
    MAP_ACTOR $03, $03, $00, $00, $00A0, $0140, Map_obj_1E_EED2+3408; DEF5
    MAP_ACTOR $03, $04, $00, $00, $0090, $00A0, Map_obj_1E_EED2+3440; DEFF
    MAP_ACTOR $03, $03, $00, $00, $0080, $0180, Map_obj_1E_EED2+3472; DF09
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $00F0, Map_obj_1E_EED2+3504; DF13
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $00F0, Map_obj_1E_EED2+3600; DF1D
    MAP_ACTOR $04, $01, $00, $00, $0FF0, $00F0, Map_obj_1E_EED2+3696; DF27
    .byte $FF                                                   ; DF31 end
MapNT_3A_0:
    .incbin "gfx/maps/3A_0.nt"              ; DF32-E2F1 (960 bytes)
MapNT_3A_1:
    .incbin "gfx/maps/3A_1.nt"              ; E2F2-E6B1 (960 bytes)
MapNT_3A_2:
    .incbin "gfx/maps/3A_2.nt"              ; E6B2-EA71 (960 bytes)
MapAttr_3A_0:
    .incbin "gfx/maps/3A_0.atr"             ; EA72-EAB1 (64 bytes)
MapAttr_3A_1:
    .incbin "gfx/maps/3A_1.atr"             ; EAB2-EAF1 (64 bytes)
MapAttr_3A_2:
    .incbin "gfx/maps/3A_2.atr"             ; EAF2-EB31 (64 bytes)
MapCHR_3A_0:
    .incbin "gfx/maps/bg_1E_EB32.chr"       ; EB32-EED1 (928 bytes)
Map_obj_1E_EED2:
    .incbin "gfx/maps/obj_1E_EED2.chr"      ; EED2-FD41 (3696 bytes)
    .byte $AC,$03,$AC,$43,$AD,$03,$AE,$03                           ; FD42
MapColl_3A:
    .incbin "data/collision/3A.col"         ; FD4A-FEB1 (360 bytes)
; free space: $FEB2-$FFAF (254 bytes of $00, the linker fills up to the fixed tail)

; ---- fixed from $FFB0 on (segment BANK1E_FIXED, placed by src/ff7.cfg): reset code, boot stub, vectors
.segment "BANK1E_FIXED"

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
