; Bank 2D  (file offset $168010)
; first written by tools/make_src.py (code/data split by tools/trace_code.py, data layouts by tools/src_data.py);
; edited by hand since. Address comments are where a line was in the original ROM
.include "ram.inc"
.include "macros.inc"
.segment "BANK2D"

MapHeaders:
    .word MapHeaders_00, MapHeader_91, MapHeaders_02, MapHeader_98                  ; 8000
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$40,$40,$04               ; 8008
MapHeaders_00:
    .byte $1B,$80,$2B,$83,$AB,$85,$CB,$88                           ; 8013
MapCHR_8D_0:
    .incbin "gfx/maps/bg_2D_801B.chr"       ; 801B-832A (784 bytes)
MapCHR_8D_1:
    .incbin "gfx/maps/bg_2D_832B.chr"       ; 832B-85AA (640 bytes)
MapCHR_8D_2:
    .incbin "gfx/maps/bg_2D_85AB.chr"       ; 85AB-88CA (800 bytes)
MapCHR_8D_3:
    .incbin "gfx/maps/bg_2D_88CB.chr"       ; 88CB-8C1A (848 bytes)
MapHeader_91:
    .byte $01,$07,$00,$00,$00,$07,$00,$00,<(MapColl_91),>(MapColl_91),<(MapActors_91),>(MapActors_91),<(Map_obj_2D_A8BA),>(Map_obj_2D_A8BA); 8C1B map 91 header: 1x7 screens, 7 palettes/CHR sets, collision B192, actors 8C55, CHR A8BA
MapHeader_91_NT:
    .word MapNT_91_0, MapNT_91_1, MapNT_91_2, MapNT_91_3            ; 8C29
    .word MapNT_91_4, MapNT_91_5, MapNT_91_6                        ; 8C31
MapHeader_91_Attr:
    .word MapAttr_91_0, MapAttr_91_1, MapAttr_91_2, MapAttr_91_3    ; 8C37
    .word MapAttr_91_4, MapAttr_91_5, MapAttr_91_6                  ; 8C3F
MapHeader_91_ObjPal:
    .word Map_obj_2D_A8BA+1728                                                ; 8C45
MapHeader_91_BgPal:
    .word Map_obj_2D_A8BA+1616, Map_obj_2D_A8BA+1632, Map_obj_2D_A8BA+1648, Map_obj_2D_A8BA+1664            ; 8C47
    .word Map_obj_2D_A8BA+1680, Map_obj_2D_A8BA+1696, Map_obj_2D_A8BA+1712                        ; 8C4F
MapActors_91:
    MAP_ACTOR $00, $03, $00, $00, $0080, $0080, Map_obj_2D_A8BA+1744; 8C55
    MAP_ACTOR $00, $03, $00, $00, $00E0, $00A0, Map_obj_2D_A8BA+1840; 8C5F
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $00F0, Map_obj_2D_A8BA+1936; 8C69
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $00F0, Map_obj_2D_A8BA+2032; 8C73
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $00F0, Map_obj_2D_A8BA+2128; 8C7D
    MAP_ACTOR $03, $01, $00, $00, $0070, $0220, Map_obj_2D_A8BA+2224; 8C87
    MAP_ACTOR $03, $02, $00, $00, $0070, $0310, Map_obj_2D_A8BA+2224; 8C91
    MAP_ACTOR $03, $03, $00, $00, $0080, $0130, Map_obj_2D_A8BA+2224; 8C9B
    MAP_ACTOR $03, $04, $00, $00, $0080, $04F0, Map_obj_2D_A8BA+2224; 8CA5
    MAP_ACTOR $03, $05, $00, $00, $00C0, $04F0, Map_obj_2D_A8BA+2224; 8CAF
    .byte $FF                                                   ; 8CB9 end
MapNT_91_0:
    .incbin "gfx/maps/91_0.nt"              ; 8CBA-9079 (960 bytes)
MapNT_91_1:
    .incbin "gfx/maps/91_1.nt"              ; 907A-9439 (960 bytes)
MapNT_91_2:
    .incbin "gfx/maps/91_2.nt"              ; 943A-97F9 (960 bytes)
MapNT_91_3:
    .incbin "gfx/maps/91_3.nt"              ; 97FA-9BB9 (960 bytes)
MapNT_91_4:
    .incbin "gfx/maps/91_4.nt"              ; 9BBA-9F79 (960 bytes)
MapNT_91_5:
    .incbin "gfx/maps/91_5.nt"              ; 9F7A-A339 (960 bytes)
MapNT_91_6:
    .incbin "gfx/maps/91_6.nt"              ; A33A-A6F9 (960 bytes)
MapAttr_91_0:
    .incbin "gfx/maps/91_0.atr"             ; A6FA-A739 (64 bytes)
MapAttr_91_1:
    .incbin "gfx/maps/91_1.atr"             ; A73A-A779 (64 bytes)
MapAttr_91_2:
    .incbin "gfx/maps/91_2.atr"             ; A77A-A7B9 (64 bytes)
MapAttr_91_3:
    .incbin "gfx/maps/91_3.atr"             ; A7BA-A7F9 (64 bytes)
MapAttr_91_4:
    .incbin "gfx/maps/91_4.atr"             ; A7FA-A839 (64 bytes)
MapAttr_91_5:
    .incbin "gfx/maps/91_5.atr"             ; A83A-A879 (64 bytes)
MapAttr_91_6:
    .incbin "gfx/maps/91_6.atr"             ; A87A-A8B9 (64 bytes)
Map_obj_2D_A8BA:
    .incbin "gfx/maps/obj_2D_A8BA.chr"      ; A8BA-B189 (2256 bytes)
    .byte $47,$01,$48,$01,$49,$01,$4A,$01                           ; B18A
MapColl_91:
    .incbin "data/collision/91.col"         ; B192-B4D9 (840 bytes)
MapHeaders_02:
    .byte $E8,$B4,$D8,$B7,$68,$B9,$38,$BB,$08,$BD,$08,$C1,$D8,$C3   ; B4DA
MapCHR_91_0:
    .incbin "gfx/maps/bg_2D_B4E8.chr"       ; B4E8-B7D7 (752 bytes)
MapCHR_91_1:
    .incbin "gfx/maps/bg_2D_B7D8.chr"       ; B7D8-B967 (400 bytes)
MapCHR_91_2:
    .incbin "gfx/maps/bg_2D_B968.chr"       ; B968-BB37 (464 bytes)
MapCHR_91_3:
    .incbin "gfx/maps/bg_2D_BB38.chr"       ; BB38-BD07 (464 bytes)
MapCHR_91_4:
    .incbin "gfx/maps/bg_2D_BD08.chr"       ; BD08-C107 (1024 bytes)
MapCHR_91_5:
    .incbin "gfx/maps/bg_2D_C108.chr"       ; C108-C3D7 (720 bytes)
MapCHR_91_6:
    .incbin "gfx/maps/bg_2D_C3D8.chr"       ; C3D8-C7D7 (1024 bytes)
MapHeader_98:
    .byte $01,$06,$00,$00,$00,$06,$00,$00,<(MapColl_98),>(MapColl_98),<(MapActors_98),>(MapActors_98),<(Map_obj_2D_E07B),>(Map_obj_2D_E07B); C7D8 map 98 header: 1x6 screens, 6 palettes/CHR sets, collision EB63, actors C80C, CHR E07B
MapHeader_98_NT:
    .word MapNT_98_0, MapNT_98_1, MapNT_98_2, MapNT_98_3            ; C7E6
    .word MapNT_98_4, MapNT_98_5                                    ; C7EE
MapHeader_98_Attr:
    .word MapAttr_98_0, MapAttr_98_1, MapAttr_98_2, MapAttr_98_3    ; C7F2
    .word MapAttr_98_4, MapAttr_98_5                                ; C7FA
MapHeader_98_ObjPal:
    .word Map_obj_2D_E07B+2160                                                ; C7FE
MapHeader_98_BgPal:
    .word Map_obj_2D_E07B+2064, Map_obj_2D_E07B+2080, Map_obj_2D_E07B+2096, Map_obj_2D_E07B+2112            ; C800
    .word Map_obj_2D_E07B+2128, Map_obj_2D_E07B+2144                                    ; C808
MapActors_98:
    MAP_ACTOR $00, $03, $00, $00, $0080, $0080, Map_obj_2D_E07B+2176; C80C
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $00F0, Map_obj_2D_E07B+2272; C816
    MAP_ACTOR $00, $06, $00, $00, $0070, $0420, Map_obj_2D_E07B+2368; C820
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $00F0, Map_obj_2D_E07B+2464; C82A
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $00F0, Map_obj_2D_E07B+2560; C834
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $00F0, Map_obj_2D_E07B+2656; C83E
    MAP_ACTOR $03, $01, $00, $00, $0070, $0130, Map_obj_2D_E07B+2752; C848
    MAP_ACTOR $03, $02, $00, $00, $0070, $0320, Map_obj_2D_E07B+2752; C852
    MAP_ACTOR $03, $03, $00, $00, $0080, $0220, Map_obj_2D_E07B+2752; C85C
    MAP_ACTOR $03, $04, $00, $00, $0080, $0040, Map_obj_2D_E07B+2752; C866
    MAP_ACTOR $03, $05, $00, $00, $00C0, $0040, Map_obj_2D_E07B+2752; C870
    .byte $FF                                                   ; C87A end
MapNT_98_0:
    .incbin "gfx/maps/98_0.nt"              ; C87B-CC3A (960 bytes)
MapNT_98_1:
    .incbin "gfx/maps/98_1.nt"              ; CC3B-CFFA (960 bytes)
MapNT_98_2:
    .incbin "gfx/maps/98_2.nt"              ; CFFB-D3BA (960 bytes)
MapNT_98_3:
    .incbin "gfx/maps/98_3.nt"              ; D3BB-D77A (960 bytes)
MapNT_98_4:
    .incbin "gfx/maps/98_4.nt"              ; D77B-DB3A (960 bytes)
MapNT_98_5:
    .incbin "gfx/maps/98_5.nt"              ; DB3B-DEFA (960 bytes)
MapAttr_98_0:
    .incbin "gfx/maps/98_0.atr"             ; DEFB-DF3A (64 bytes)
MapAttr_98_1:
    .incbin "gfx/maps/98_1.atr"             ; DF3B-DF7A (64 bytes)
MapAttr_98_2:
    .incbin "gfx/maps/98_2.atr"             ; DF7B-DFBA (64 bytes)
MapAttr_98_3:
    .incbin "gfx/maps/98_3.atr"             ; DFBB-DFFA (64 bytes)
MapAttr_98_4:
    .incbin "gfx/maps/98_4.atr"             ; DFFB-E03A (64 bytes)
MapAttr_98_5:
    .incbin "gfx/maps/98_5.atr"             ; E03B-E07A (64 bytes)
Map_obj_2D_E07B:
    .incbin "gfx/maps/obj_2D_E07B.chr"      ; E07B-EB5A (2784 bytes)
    .byte $76,$03,$77,$03,$7F,$01,$80,$01                           ; EB5B
MapColl_98:
    .incbin "data/collision/98.col"         ; EB63-EE32 (720 bytes)
    .res 4429, $00                                                  ; EE33
    .byte $78,$D8,$A9,$00,$8D,$00,$20,$8D,$01,$20,$20,$C2,$FF,$20,$C2,$FF; FF80
    .byte $20,$C2,$FF,$20,$C2,$FF,$20,$C2,$FF,$20,$C2,$FF,$20,$C2,$FF,$A2; FF90
    .byte $00,$BD,$AD,$FF,$9D,$00,$04,$E8,$D0,$F7,$4C,$00,$04,$A9,$04,$8D; FFA0

; ---- fixed from $FFB0 on (segment BANK2D_FIXED, placed by src/ff7.cfg): reset code, boot stub, vectors
.segment "BANK2D_FIXED"

    .byte $00,$53,$A9,$00,$8D,$00,$50,$A9,$00,$8D,$00,$52,$8D,$00,$51,$6C; FFB0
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
