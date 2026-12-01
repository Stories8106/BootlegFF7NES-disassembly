; Bank 20  (file offset $100010)
; first written by tools/make_src.py (code/data split by tools/trace_code.py, data layouts by tools/src_data.py);
; edited by hand since. Address comments are where a line was in the original ROM
.include "ram.inc"
.include "macros.inc"
.segment "BANK20"

MapHeaders:
    .word MapHeader_3F, MapHeader_40, MapHeader_41, MapHeader_44    ; 8000
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$40,$40                   ; 8008
MapHeader_3F:
    .byte $02,$02,$00,$00,$00,$01,$00,$00,<(MapColl_3F),>(MapColl_3F),<(MapActors_3F),>(MapActors_3F),<(Map_obj_20_9709),>(Map_obj_20_9709); 8012 map 3F header: 2x2 screens, 1 palettes/CHR sets, collision 9D99, actors 8036, CHR 9709
MapHeader_3F_NT:
    .word MapNT_3F_0, MapNT_3F_1, MapNT_3F_2, MapNT_3F_3            ; 8020
MapHeader_3F_Attr:
    .word MapAttr_3F_0, MapAttr_3F_1, MapAttr_3F_2, MapAttr_3F_3    ; 8028
MapHeader_3F_ObjPal:
    .word Map_obj_20_9709+1184                                                ; 8030
MapHeader_3F_BgPal:
    .word Map_obj_20_9709+1168                                                ; 8032
MapHeader_3F_BgChr:
    .word MapCHR_3F_0                                               ; 8034
MapActors_3F:
    MAP_ACTOR $00, $03, $00, $00, $0080, $0080, Map_obj_20_9709+1200; 8036
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $00F0, Map_obj_20_9709+1296; 8040
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $00F0, Map_obj_20_9709+1392; 804A
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $00F0, Map_obj_20_9709+1488; 8054
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $00F0, Map_obj_20_9709+1584; 805E
    .byte $FF                                                   ; 8068 end
MapNT_3F_0:
    .incbin "gfx/maps/3F_0.nt"              ; 8069-8428 (960 bytes)
MapNT_3F_1:
    .incbin "gfx/maps/3F_1.nt"              ; 8429-87E8 (960 bytes)
MapNT_3F_2:
    .incbin "gfx/maps/3F_2.nt"              ; 87E9-8BA8 (960 bytes)
MapNT_3F_3:
    .incbin "gfx/maps/3F_3.nt"              ; 8BA9-8F68 (960 bytes)
MapAttr_3F_0:
    .incbin "gfx/maps/3F_0.atr"             ; 8F69-8FA8 (64 bytes)
MapAttr_3F_1:
    .incbin "gfx/maps/3F_1.atr"             ; 8FA9-8FE8 (64 bytes)
MapAttr_3F_2:
    .incbin "gfx/maps/3F_2.atr"             ; 8FE9-9028 (64 bytes)
MapAttr_3F_3:
    .incbin "gfx/maps/3F_3.atr"             ; 9029-9068 (64 bytes)
MapCHR_3F_0:
    .incbin "gfx/maps/bg_20_9069.chr"       ; 9069-9708 (1696 bytes)
Map_obj_20_9709:
    .incbin "gfx/maps/obj_20_9709.chr"      ; 9709-9D98 (1680 bytes)
MapColl_3F:
    .incbin "data/collision/3F.col"         ; 9D99-9F78 (480 bytes)
MapHeader_40:
    .byte $01,$03,$00,$00,$00,$01,$00,$00,<(MapColl_40),>(MapColl_40),<(MapActors_40),>(MapActors_40),<(Map_obj_20_F160),>(Map_obj_20_F160); 9F79 map 40 header: 1x3 screens, 1 palettes/CHR sets, collision BF04, actors 9F99, CHR F160
MapHeader_40_NT:
    .word MapNT_40_0, MapNT_40_1, MapNT_40_2                        ; 9F87
MapHeader_40_Attr:
    .word MapAttr_40_0, MapAttr_40_1, MapAttr_40_2                  ; 9F8D
MapHeader_40_ObjPal:
    .word MapObjPal_40                                              ; 9F93
MapHeader_40_BgPal:
    .word MapPal_40_0                                               ; 9F95
MapHeader_40_BgChr:
    .word MapCHR_40_0                                               ; 9F97
MapActors_40:
    MAP_ACTOR $00, $03, $00, $00, $0080, $0080, MapActors_40_04 ; 9F99
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $00F0, MapActors_40_04+96; 9FA3
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $00F0, MapActors_40_04+192; 9FAD
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $00F0, MapActors_40_13 ; 9FB7
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $00F0, MapActors_40_18 ; 9FC1
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $00F0, MapActors_40_1D ; 9FCB
    MAP_ACTOR $00, $03, $11, $00, $0050, $0160, MapActors_40_22 ; 9FD5
    MAP_ACTOR $00, $03, $11, $00, $00E0, $01D0, MapActors_40_27 ; 9FDF
    MAP_ACTOR $00, $06, $00, $00, $0020, $0170, MapActors_40_2C ; 9FE9
    .byte $FF                                                   ; 9FF3 end
MapNT_40_0:
    .incbin "gfx/maps/40_0.nt"              ; 9FF4-A3B3 (960 bytes)
MapNT_40_1:
    .incbin "gfx/maps/40_1.nt"              ; A3B4-A773 (960 bytes)
MapNT_40_2:
    .incbin "gfx/maps/40_2.nt"              ; A774-AB33 (960 bytes)
MapAttr_40_0:
    .incbin "gfx/maps/40_0.atr"             ; AB34-AB73 (64 bytes)
MapAttr_40_1:
    .incbin "gfx/maps/40_1.atr"             ; AB74-ABB3 (64 bytes)
MapAttr_40_2:
    .incbin "gfx/maps/40_2.atr"             ; ABB4-ABF3 (64 bytes)
MapCHR_40_0:
    .incbin "gfx/maps/bg_20_ABF4.chr"       ; ABF4-BBF3 (4096 bytes)
    .byte $18,$F7,$9A,$E5,$5F,$F2,$D0,$20,$E8,$F7,$FA,$7F,$FD,$52,$F0,$20; BBF4
    .byte $07,$07,$EE,$57,$AF,$F7,$42,$00,$05,$05,$EB,$5D,$FD,$B5,$42,$00; BC04
    .byte $E0,$E0,$77,$EA,$F5,$EF,$42,$00,$A0,$A0,$D7,$BA,$BF,$AD,$42,$00; BC14
    .byte $07,$07,$EE,$57,$AF,$F7,$42,$00,$05,$05,$EB,$5D,$FD,$B5,$42,$00; BC24
    .byte $E0,$E0,$77,$EA,$F5,$EF,$42,$00,$A0,$A0,$D7,$BA,$BF,$AD,$42,$00; BC34
MapPal_40_0:
    .byte $0F,$19,$17,$30,$0F,$18,$37,$22,$0F,$00,$19,$17,$0F,$30,$1C,$0C; BC44
MapObjPal_40:
    .byte $0F,$36,$28,$0F,$0F,$36,$12,$0F,$0F,$36,$30,$0F,$0F,$36,$17,$0F; BC54
    .byte $1D,$00,$1E,$00,$23,$01,$24,$01,$1D,$00,$1E,$00,$25,$01,$26,$01; BC64
    .byte $1D,$00,$1E,$00,$23,$01,$24,$01,$1F,$00,$20,$00,$27,$01,$28,$01; BC74
    .byte $1F,$00,$20,$00,$28,$41,$27,$41,$1F,$00,$20,$00,$27,$01,$28,$01; BC84
    .byte $21,$00,$22,$00,$29,$01,$2A,$01,$21,$00,$22,$00,$2A,$41,$29,$41; BC94
    .byte $21,$00,$22,$00,$29,$01,$2A,$01,$1E,$40,$1D,$40,$24,$41,$23,$41; BCA4
    .byte $1E,$40,$1D,$40,$26,$41,$25,$41,$1E,$40,$1D,$40,$24,$41,$23,$41; BCB4
    .byte $2B,$03,$2C,$03,$31,$01,$32,$01,$2B,$03,$2C,$03,$33,$01,$34,$01; BCC4
    .byte $2B,$03,$2C,$03,$31,$01,$32,$01,$2D,$03,$2E,$03,$35,$01,$36,$01; BCD4
    .byte $2D,$03,$2E,$03,$36,$41,$35,$41,$2D,$03,$2E,$03,$35,$01,$36,$01; BCE4
    .byte $2F,$03,$30,$03,$37,$01,$38,$01,$2F,$03,$30,$03,$38,$41,$37,$41; BCF4
    .byte $2F,$03,$30,$03,$37,$01,$38,$01,$2C,$43,$2B,$43,$32,$41,$31,$41; BD04
    .byte $2C,$43,$2B,$43,$34,$41,$33,$41,$2C,$43,$2B,$43,$32,$41,$31,$41; BD14
    .byte $39,$00,$3A,$00,$3F,$02,$40,$02,$39,$00,$3A,$00,$41,$02,$42,$02; BD24
    .byte $39,$00,$3A,$00,$3F,$02,$40,$02,$3B,$00,$3C,$00,$43,$02,$44,$02; BD34
    .byte $3B,$00,$3C,$00,$44,$42,$43,$42,$3B,$00,$3C,$00,$43,$02,$44,$02; BD44
    .byte $3D,$00,$3E,$00,$45,$02,$46,$02,$3D,$00,$3E,$00,$46,$42,$45,$42; BD54
    .byte $3D,$00,$3E,$00,$45,$02,$46,$02,$3A,$40,$39,$40,$40,$42,$3F,$42; BD64
    .byte $3A,$40,$39,$40,$42,$42,$41,$42,$3A,$40,$39,$40,$40,$42,$3F,$42; BD74
    .byte $47,$02,$48,$02,$4D,$00,$4E,$00,$47,$02,$48,$02,$4F,$00,$50,$00; BD84
    .byte $47,$02,$48,$02,$4D,$00,$4E,$00,$49,$02,$4A,$02,$51,$00,$52,$00; BD94
    .byte $49,$02,$4A,$02,$53,$01,$54,$01,$49,$02,$4A,$02,$51,$00,$52,$00; BDA4
    .byte $4B,$03,$4C,$03,$53,$01,$54,$01,$4B,$03,$4C,$03,$54,$01,$53,$01; BDB4
    .byte $4B,$03,$4C,$03,$53,$01,$54,$01,$48,$03,$47,$03,$4E,$01,$4D,$01; BDC4
    .byte $48,$03,$47,$03,$50,$01,$4F,$01,$48,$03,$47,$03,$4E,$01,$4D,$01; BDD4
    .byte $55,$03,$56,$03,$5B,$01,$5C,$01,$55,$03,$56,$03,$5D,$01,$5E,$01; BDE4
    .byte $55,$03,$56,$03,$5B,$01,$5C,$01,$57,$03,$58,$03,$5F,$01,$60,$01; BDF4
    .byte $57,$03,$58,$03,$60,$41,$5F,$41,$57,$03,$58,$03,$5F,$01,$60,$01; BE04
    .byte $59,$03,$5A,$03,$61,$01,$62,$01,$59,$03,$5A,$03,$62,$41,$61,$41; BE14
    .byte $59,$03,$5A,$03,$61,$01,$62,$01,$56,$03,$55,$03,$5C,$01,$5B,$01; BE24
    .byte $56,$03,$55,$03,$5E,$01,$5D,$01,$56,$03,$55,$03,$5C,$01,$5B,$01; BE34
    .byte $63,$01,$64,$01,$69,$01,$6A,$01,$65,$01,$66,$01,$6B,$01,$6C,$01; BE44
    .byte $67,$01,$68,$01,$6D,$01,$6E,$01,$64,$41,$63,$41,$6A,$41,$69,$41; BE54
    .byte $7B,$03,$7C,$03,$81,$01,$82,$01,$7D,$03,$7E,$03,$83,$01,$84,$01; BE64
    .byte $7F,$03,$80,$03,$85,$01,$86,$01,$7C,$43,$7B,$43,$82,$41,$81,$41; BE74
    .byte $6F,$03,$70,$03,$75,$03,$76,$03,$71,$03,$72,$03,$77,$03,$78,$03; BE84
    .byte $73,$03,$74,$03,$79,$03,$7A,$03,$70,$43,$6F,$43,$76,$43,$75,$43; BE94
    .byte $87,$03,$88,$03,$93,$03,$94,$03,$89,$03,$8A,$03,$95,$03,$94,$03; BEA4
    .byte $87,$03,$88,$03,$93,$03,$94,$03,$8B,$03,$8C,$03,$96,$03,$97,$03; BEB4
    .byte $8D,$03,$8E,$03,$96,$03,$97,$03,$8B,$03,$8C,$03,$96,$03,$97,$03; BEC4
    .byte $8F,$03,$90,$03,$98,$03,$99,$03,$91,$03,$92,$03,$9A,$03,$9B,$03; BED4
    .byte $8F,$03,$90,$03,$98,$03,$99,$03,$88,$43,$87,$43,$94,$43,$93,$43; BEE4
    .byte $8A,$43,$89,$43,$94,$43,$95,$43,$88,$43,$87,$43,$94,$43,$93,$43; BEF4
MapColl_40:
    .incbin "data/collision/40.col"         ; BF04-C06B (360 bytes)
MapHeader_41:
    .byte $01,$04,$00,$00,$00,$01,$00,$00,<(MapColl_41),>(MapColl_41),<(MapActors_41),>(MapActors_41),<(Map_obj_20_D9D3),>(Map_obj_20_D9D3); C06C map 41 header: 1x4 screens, 1 palettes/CHR sets, collision E073, actors C090, CHR D9D3
MapHeader_41_NT:
    .word MapNT_41_0, MapNT_41_1, MapNT_41_2, MapNT_41_3            ; C07A
MapHeader_41_Attr:
    .word MapAttr_41_0, MapAttr_41_1, MapAttr_41_2, MapAttr_41_3    ; C082
MapHeader_41_ObjPal:
    .word Map_obj_20_D9D3+1200                                                ; C08A
MapHeader_41_BgPal:
    .word Map_obj_20_D9D3+1184                                                ; C08C
MapHeader_41_BgChr:
    .word MapCHR_41_0                                               ; C08E
MapActors_41:
    MAP_ACTOR $00, $03, $00, $00, $0080, $0080, Map_obj_20_D9D3+1216; C090
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $00F0, Map_obj_20_D9D3+1312; C09A
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $00F0, Map_obj_20_D9D3+1408; C0A4
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $00F0, Map_obj_20_D9D3+1504; C0AE
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $00F0, Map_obj_20_D9D3+1600; C0B8
    .byte $FF                                                   ; C0C2 end
MapNT_41_0:
    .incbin "gfx/maps/41_0.nt"              ; C0C3-C482 (960 bytes)
MapNT_41_1:
    .incbin "gfx/maps/41_1.nt"              ; C483-C842 (960 bytes)
MapNT_41_2:
    .incbin "gfx/maps/41_2.nt"              ; C843-CC02 (960 bytes)
MapNT_41_3:
    .incbin "gfx/maps/41_3.nt"              ; CC03-CFC2 (960 bytes)
MapAttr_41_0:
    .incbin "gfx/maps/41_0.atr"             ; CFC3-D002 (64 bytes)
MapAttr_41_1:
    .incbin "gfx/maps/41_1.atr"             ; D003-D042 (64 bytes)
MapAttr_41_2:
    .incbin "gfx/maps/41_2.atr"             ; D043-D082 (64 bytes)
MapAttr_41_3:
    .incbin "gfx/maps/41_3.atr"             ; D083-D0C2 (64 bytes)
MapCHR_41_0:
    .incbin "gfx/maps/bg_20_D0C3.chr"       ; D0C3-D9D2 (2320 bytes)
Map_obj_20_D9D3:
    .incbin "gfx/maps/obj_20_D9D3.chr"      ; D9D3-E072 (1696 bytes)
MapColl_41:
    .incbin "data/collision/41.col"         ; E073-E252 (480 bytes)
MapHeader_44:
    .byte $01,$02,$00,$00,$00,$01,$00,$00,<(MapColl_44),>(MapColl_44),<(MapActors_44),>(MapActors_44),<(Map_obj_20_EB3A),>(Map_obj_20_EB3A); E253 map 44 header: 1x2 screens, 1 palettes/CHR sets, collision ECBA, actors E26F, CHR EB3A
MapHeader_44_NT:
    .word MapNT_44_0, MapNT_44_1                                    ; E261
MapHeader_44_Attr:
    .word MapAttr_44_0, MapAttr_44_1                                ; E265
MapHeader_44_ObjPal:
    .word Map_obj_20_EB3A+272                                                 ; E269
MapHeader_44_BgPal:
    .word Map_obj_20_EB3A+256                                                 ; E26B
MapHeader_44_BgChr:
    .word MapCHR_44_0                                               ; E26D
MapActors_44:
    MAP_ACTOR $00, $03, $00, $00, $0080, $0080, Map_obj_20_EB3A+288; E26F
    .byte $FF                                                   ; E279 end
MapNT_44_0:
    .incbin "gfx/maps/44_0.nt"              ; E27A-E639 (960 bytes)
MapNT_44_1:
    .incbin "gfx/maps/44_1.nt"              ; E63A-E9F9 (960 bytes)
MapAttr_44_0:
    .incbin "gfx/maps/44_0.atr"             ; E9FA-EA39 (64 bytes)
MapAttr_44_1:
    .incbin "gfx/maps/44_1.atr"             ; EA3A-EA79 (64 bytes)
MapCHR_44_0:
    .incbin "gfx/maps/bg_20_EA7A.chr"       ; EA7A-EB39 (192 bytes)
Map_obj_20_EB3A:
    .incbin "gfx/maps/obj_20_EB3A.chr"      ; EB3A-ECB9 (384 bytes)
MapColl_44:
    .incbin "data/collision/44.col"         ; ECBA-EDA9 (240 bytes)
    .res 86, $00                                                    ; EDAA
MapActors_40_04:
    .byte $00,$00,$01,$00,$06,$01,$07,$01,$00,$00,$01,$00,$08,$01,$09,$01; EE00
    .byte $00,$00,$01,$00,$06,$01,$07,$01,$02,$00,$03,$00,$0A,$01,$0B,$01; EE10
    .byte $02,$00,$03,$00,$0B,$41,$0A,$41,$02,$00,$03,$00,$0A,$01,$0B,$01; EE20
    .byte $04,$00,$05,$00,$0C,$01,$0D,$01,$04,$00,$05,$00,$0D,$41,$0C,$41; EE30
    .byte $04,$00,$05,$00,$0C,$01,$0D,$01,$01,$40,$00,$40,$07,$41,$06,$41; EE40
    .byte $01,$40,$00,$40,$09,$41,$08,$41,$01,$40,$00,$40,$07,$41,$06,$41; EE50
    .byte $0E,$03,$0F,$03,$14,$01,$15,$01,$0E,$03,$0F,$03,$16,$01,$17,$01; EE60
    .byte $0E,$03,$0F,$03,$14,$01,$15,$01,$10,$03,$11,$03,$18,$01,$19,$01; EE70
    .byte $10,$03,$11,$03,$19,$41,$18,$41,$10,$03,$11,$03,$18,$01,$19,$01; EE80
    .byte $12,$03,$13,$03,$1A,$01,$1B,$01,$12,$03,$13,$03,$1B,$41,$1A,$41; EE90
    .byte $12,$03,$13,$03,$1A,$01,$1B,$01,$0F,$43,$0E,$43,$15,$41,$14,$41; EEA0
    .byte $0F,$43,$0E,$43,$17,$41,$16,$41,$0F,$43,$0E,$43,$15,$41,$13,$41; EEB0
    .byte $1C,$00,$1D,$00,$22,$02,$23,$02,$1C,$00,$1D,$00,$24,$02,$25,$02; EEC0
    .byte $1C,$00,$1D,$00,$22,$02,$23,$02,$1E,$00,$1F,$00,$26,$02,$27,$02; EED0
    .byte $1E,$00,$1F,$00,$27,$42,$26,$42,$1E,$00,$1F,$00,$26,$02,$27,$02; EEE0
    .byte $20,$00,$21,$00,$28,$02,$29,$02,$20,$00,$21,$00,$29,$42,$28,$42; EEF0
    .byte $20,$00,$21,$00,$28,$02,$29,$02,$1D,$40,$1C,$40,$23,$42,$22,$42; EF00
    .byte $1D,$40,$1C,$40,$25,$42,$24,$42,$1D,$40,$1C,$40,$23,$42,$22,$42; EF10
MapActors_40_13:
    .byte $2A,$00,$2B,$00,$32,$03,$33,$03,$2A,$00,$2B,$00,$34,$03,$35,$03; EF20
    .byte $2A,$02,$2B,$02,$32,$00,$33,$00,$2C,$00,$2D,$00,$36,$03,$37,$03; EF30
    .byte $2C,$00,$2D,$00,$37,$43,$36,$43,$2C,$02,$2D,$02,$36,$00,$37,$00; EF40
    .byte $2E,$00,$2F,$00,$38,$03,$39,$03,$2E,$00,$2F,$00,$3A,$03,$3B,$03; EF50
    .byte $2E,$00,$2F,$00,$38,$03,$39,$03,$30,$00,$31,$00,$3C,$03,$3D,$03; EF60
    .byte $30,$00,$31,$00,$3D,$43,$3C,$43,$30,$00,$31,$00,$3C,$03,$3D,$03; EF70
MapActors_40_18:
    .byte $3E,$03,$3F,$03,$44,$03,$45,$03,$3E,$03,$3F,$03,$46,$03,$47,$03; EF80
    .byte $3E,$03,$3F,$03,$44,$03,$45,$03,$40,$03,$41,$03,$48,$03,$49,$03; EF90
    .byte $40,$03,$41,$03,$49,$43,$48,$43,$40,$03,$41,$03,$48,$03,$49,$03; EFA0
    .byte $42,$03,$43,$03,$4A,$03,$4B,$03,$42,$03,$43,$03,$4B,$43,$4A,$43; EFB0
    .byte $42,$03,$43,$03,$4A,$03,$4B,$03,$3F,$43,$3E,$43,$45,$43,$44,$43; EFC0
    .byte $3F,$43,$3E,$43,$47,$43,$46,$43,$3F,$43,$3E,$43,$45,$43,$44,$43; EFD0
MapActors_40_1D:
    .byte $4C,$03,$4D,$03,$52,$03,$53,$03,$4C,$03,$4D,$03,$54,$03,$55,$03; EFE0
    .byte $4C,$03,$4D,$03,$52,$03,$53,$03,$4E,$03,$4F,$03,$56,$03,$57,$03; EFF0
    .byte $4E,$03,$4F,$03,$57,$43,$56,$43,$4E,$03,$4F,$03,$56,$03,$57,$03; F000
    .byte $50,$03,$51,$03,$58,$03,$59,$03,$50,$03,$51,$03,$59,$43,$58,$43; F010
    .byte $50,$03,$51,$03,$58,$03,$59,$03,$4D,$43,$4C,$43,$53,$43,$52,$43; F020
    .byte $4D,$43,$4C,$43,$55,$43,$54,$43,$4D,$43,$4C,$43,$53,$43,$52,$43; F030
MapActors_40_22:
    .byte $5A,$03,$5B,$03,$60,$03,$61,$03,$5A,$03,$5B,$03,$62,$03,$63,$03; F040
    .byte $5A,$03,$5B,$03,$60,$03,$61,$03,$5C,$03,$5D,$03,$64,$03,$65,$03; F050
    .byte $5C,$03,$5D,$03,$65,$43,$64,$43,$5C,$03,$5D,$03,$64,$03,$65,$03; F060
    .byte $5E,$03,$5F,$03,$66,$03,$67,$03,$5E,$03,$5F,$03,$67,$43,$66,$43; F070
    .byte $5E,$03,$5F,$03,$66,$03,$67,$03,$5B,$43,$5A,$43,$61,$43,$60,$43; F080
    .byte $5B,$43,$5A,$43,$63,$43,$62,$43,$5B,$43,$5A,$43,$61,$43,$60,$43; F090
MapActors_40_27:
    .byte $68,$03,$69,$03,$6E,$01,$6F,$01,$68,$03,$69,$03,$70,$01,$71,$01; F0A0
    .byte $68,$03,$69,$03,$6E,$01,$6F,$01,$6A,$03,$6B,$03,$72,$01,$73,$01; F0B0
    .byte $6A,$03,$6B,$03,$73,$41,$72,$41,$6A,$03,$6B,$03,$72,$01,$73,$01; F0C0
    .byte $6C,$03,$6D,$03,$74,$01,$75,$01,$6C,$03,$6D,$03,$75,$41,$74,$41; F0D0
    .byte $6C,$03,$6D,$03,$74,$01,$75,$01,$69,$43,$68,$43,$6F,$41,$6E,$41; F0E0
    .byte $69,$43,$68,$43,$71,$41,$70,$41,$69,$43,$68,$43,$6F,$41,$6E,$41; F0F0
MapActors_40_2C:
    .byte $76,$03,$77,$03,$7C,$03,$7D,$03,$76,$03,$77,$03,$7E,$03,$7F,$03; F100
    .byte $76,$03,$77,$03,$7C,$03,$7D,$03,$78,$03,$79,$03,$80,$03,$81,$03; F110
    .byte $78,$03,$79,$03,$81,$43,$80,$43,$78,$03,$79,$03,$80,$03,$81,$03; F120
    .byte $7A,$03,$7B,$03,$82,$03,$83,$03,$7A,$03,$7B,$03,$83,$43,$82,$43; F130
    .byte $7A,$03,$7B,$03,$82,$03,$83,$03,$77,$43,$76,$43,$7D,$43,$7C,$43; F140
    .byte $77,$43,$76,$43,$7F,$43,$7E,$43,$77,$43,$76,$43,$7D,$43,$7C,$43; F150
Map_obj_20_F160:
    .incbin "gfx/maps/obj_20_F160.chr"      ; F160-FFAF (3664 bytes)

; ---- fixed from $FFB0 on (segment BANK20_FIXED, placed by src/ff7.cfg): reset code, boot stub, vectors
.segment "BANK20_FIXED"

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
