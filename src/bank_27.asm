; Bank 27  (file offset $138010)
; first written by tools/make_src.py (code/data split by tools/trace_code.py, data layouts by tools/src_data.py);
; edited by hand since. Address comments are where a line was in the original ROM
.include "ram.inc"
.include "macros.inc"
.segment "BANK27"

MapHeaders:
    .word MapHeader_5B, MapHeaders_01, MapHeader_61, MapHeaders_03                  ; 8000
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$40,$40                   ; 8008
MapHeader_5B:
    .byte $01,$06,$00,$00,$00,$06,$00,$00,<(MapColl_5B),>(MapColl_5B),<(MapActors_5B),>(MapActors_5B),<(Map_obj_27_98B5),>(Map_obj_27_98B5); 8012 map 5B header: 1x6 screens, 6 palettes/CHR sets, collision A42D, actors 8046, CHR 98B5
MapHeader_5B_NT:
    .word MapNT_5B_0, MapNT_5B_1, MapNT_5B_2, MapNT_5B_3            ; 8020
    .word MapNT_5B_4, MapNT_5B_5                                    ; 8028
MapHeader_5B_Attr:
    .word MapAttr_5B_0, MapAttr_5B_1, MapAttr_5B_2, MapAttr_5B_3    ; 802C
    .word MapAttr_5B_4, MapAttr_5B_5                                ; 8034
MapHeader_5B_ObjPal:
    .word Map_obj_27_98B5+2224                                                ; 8038
MapHeader_5B_BgPal:
    .word Map_obj_27_98B5+2128, Map_obj_27_98B5+2144, Map_obj_27_98B5+2160, Map_obj_27_98B5+2176            ; 803A
    .word Map_obj_27_98B5+2192, Map_obj_27_98B5+2208                                    ; 8042
MapActors_5B:
    MAP_ACTOR $00, $03, $00, $00, $0080, $0080, Map_obj_27_98B5+2240; 8046
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $00F0, Map_obj_27_98B5+2336; 8050
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $00F0, Map_obj_27_98B5+2432; 805A
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $00F0, Map_obj_27_98B5+2528; 8064
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $00F0, Map_obj_27_98B5+2624; 806E
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $00F0, Map_obj_27_98B5+2720; 8078
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $00F0, Map_obj_27_98B5+2816; 8082
    MAP_ACTOR $04, $01, $00, $00, $0070, $0310, Map_obj_27_98B5+2912; 808C
    MAP_ACTOR $04, $01, $00, $00, $0070, $0410, Map_obj_27_98B5+2920; 8096
    MAP_ACTOR $04, $01, $00, $00, $0080, $0220, Map_obj_27_98B5+2928; 80A0
    MAP_ACTOR $04, $01, $00, $00, $00D0, $0150, Map_obj_27_98B5+2912; 80AA
    .byte $FF                                                   ; 80B4 end
MapNT_5B_0:
    .incbin "gfx/maps/5B_0.nt"              ; 80B5-8474 (960 bytes)
MapNT_5B_1:
    .incbin "gfx/maps/5B_1.nt"              ; 8475-8834 (960 bytes)
MapNT_5B_2:
    .incbin "gfx/maps/5B_2.nt"              ; 8835-8BF4 (960 bytes)
MapNT_5B_3:
    .incbin "gfx/maps/5B_3.nt"              ; 8BF5-8FB4 (960 bytes)
MapNT_5B_4:
    .incbin "gfx/maps/5B_4.nt"              ; 8FB5-9374 (960 bytes)
MapNT_5B_5:
    .incbin "gfx/maps/5B_5.nt"              ; 9375-9734 (960 bytes)
MapAttr_5B_0:
    .incbin "gfx/maps/5B_0.atr"             ; 9735-9774 (64 bytes)
MapAttr_5B_1:
    .incbin "gfx/maps/5B_1.atr"             ; 9775-97B4 (64 bytes)
MapAttr_5B_2:
    .incbin "gfx/maps/5B_2.atr"             ; 97B5-97F4 (64 bytes)
MapAttr_5B_3:
    .incbin "gfx/maps/5B_3.atr"             ; 97F5-9834 (64 bytes)
MapAttr_5B_4:
    .incbin "gfx/maps/5B_4.atr"             ; 9835-9874 (64 bytes)
MapAttr_5B_5:
    .incbin "gfx/maps/5B_5.atr"             ; 9875-98B4 (64 bytes)
Map_obj_27_98B5:
    .incbin "gfx/maps/obj_27_98B5.chr"      ; 98B5-A424 (2928 bytes)
    .byte $76,$01,$76,$41,$83,$41,$84,$01                           ; A425
MapColl_5B:
    .incbin "data/collision/5B.col"         ; A42D-A6FC (720 bytes)
MapHeaders_01:
    .word MapCHR_5B_0, MapCHR_5B_1, MapCHR_5B_2, MapCHR_5B_3        ; A6FD
    .word MapCHR_5B_4, MapCHR_5B_5                                  ; A705
MapCHR_5B_0:
    .incbin "gfx/maps/bg_27_A709.chr"       ; A709-AB48 (1088 bytes)
MapCHR_5B_1:
    .incbin "gfx/maps/bg_27_AB49.chr"       ; AB49-AE98 (848 bytes)
MapCHR_5B_2:
    .incbin "gfx/maps/bg_27_AE99.chr"       ; AE99-B028 (400 bytes)
MapCHR_5B_3:
    .incbin "gfx/maps/bg_27_B029.chr"       ; B029-B1F8 (464 bytes)
MapCHR_5B_4:
    .incbin "gfx/maps/bg_27_B1F9.chr"       ; B1F9-B3C8 (464 bytes)
MapCHR_5B_5:
    .incbin "gfx/maps/bg_27_B3C9.chr"       ; B3C9-B678 (688 bytes)
MapHeader_61:
    .byte $01,$06,$00,$00,$00,$06,$00,$00,<(MapColl_61),>(MapColl_61),<(MapActors_61),>(MapActors_61),<(Map_obj_27_CF26),>(Map_obj_27_CF26); B679 map 61 header: 1x6 screens, 6 palettes/CHR sets, collision D9BE, actors B6AD, CHR CF26
MapHeader_61_NT:
    .word MapNT_61_0, MapNT_61_1, MapNT_61_2, MapNT_61_3            ; B687
    .word MapNT_61_4, MapNT_61_5                                    ; B68F
MapHeader_61_Attr:
    .word MapAttr_61_0, MapAttr_61_1, MapAttr_61_2, MapAttr_61_3    ; B693
    .word MapAttr_61_4, MapAttr_61_5                                ; B69B
MapHeader_61_ObjPal:
    .word Map_obj_27_CF26+2048                                                ; B69F
MapHeader_61_BgPal:
    .word Map_obj_27_CF26+1952, Map_obj_27_CF26+1968, Map_obj_27_CF26+1984, Map_obj_27_CF26+2000            ; B6A1
    .word Map_obj_27_CF26+2016, Map_obj_27_CF26+2032                                    ; B6A9
MapActors_61:
    MAP_ACTOR $00, $03, $00, $00, $0080, $0080, Map_obj_27_CF26+2064; B6AD
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $00F0, Map_obj_27_CF26+2160; B6B7
    MAP_ACTOR $00, $06, $00, $00, $00C0, $0060, Map_obj_27_CF26+2256; B6C1
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $00F0, Map_obj_27_CF26+2352; B6CB
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $00F0, Map_obj_27_CF26+2448; B6D5
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $00F0, Map_obj_27_CF26+2544; B6DF
    MAP_ACTOR $03, $01, $00, $00, $0070, $0130, Map_obj_27_CF26+2640; B6E9
    MAP_ACTOR $03, $02, $00, $00, $0070, $0320, Map_obj_27_CF26+2640; B6F3
    MAP_ACTOR $03, $03, $00, $00, $0080, $0220, Map_obj_27_CF26+2640; B6FD
    MAP_ACTOR $03, $04, $00, $00, $0080, $0400, Map_obj_27_CF26+2640; B707
    MAP_ACTOR $03, $04, $00, $00, $0FF0, $00F0, Map_obj_27_CF26+2680; B711
    MAP_ACTOR $03, $05, $00, $00, $00C0, $0400, Map_obj_27_CF26+2640; B71B
    .byte $FF                                                   ; B725 end
MapNT_61_0:
    .incbin "gfx/maps/61_0.nt"              ; B726-BAE5 (960 bytes)
MapNT_61_1:
    .incbin "gfx/maps/61_1.nt"              ; BAE6-BEA5 (960 bytes)
MapNT_61_2:
    .incbin "gfx/maps/61_2.nt"              ; BEA6-C265 (960 bytes)
MapNT_61_3:
    .incbin "gfx/maps/61_3.nt"              ; C266-C625 (960 bytes)
MapNT_61_4:
    .incbin "gfx/maps/61_4.nt"              ; C626-C9E5 (960 bytes)
MapNT_61_5:
    .incbin "gfx/maps/61_5.nt"              ; C9E6-CDA5 (960 bytes)
MapAttr_61_0:
    .incbin "gfx/maps/61_0.atr"             ; CDA6-CDE5 (64 bytes)
MapAttr_61_1:
    .incbin "gfx/maps/61_1.atr"             ; CDE6-CE25 (64 bytes)
MapAttr_61_2:
    .incbin "gfx/maps/61_2.atr"             ; CE26-CE65 (64 bytes)
MapAttr_61_3:
    .incbin "gfx/maps/61_3.atr"             ; CE66-CEA5 (64 bytes)
MapAttr_61_4:
    .incbin "gfx/maps/61_4.atr"             ; CEA6-CEE5 (64 bytes)
MapAttr_61_5:
    .incbin "gfx/maps/61_5.atr"             ; CEE6-CF25 (64 bytes)
Map_obj_27_CF26:
    .incbin "gfx/maps/obj_27_CF26.chr"      ; CF26-D9B5 (2704 bytes)
    .byte $67,$03,$68,$03,$5A,$01,$5B,$01                           ; D9B6
MapColl_61:
    .incbin "data/collision/61.col"         ; D9BE-DC8D (720 bytes)
MapHeaders_03:
    .word MapCHR_61_0, MapCHR_61_1, MapCHR_61_2, MapCHR_61_3        ; DC8E
    .word MapCHR_61_4, MapCHR_61_5                                  ; DC96
MapCHR_61_0:
    .incbin "gfx/maps/bg_27_DC9A.chr"       ; DC9A-E059 (960 bytes)
MapCHR_61_1:
    .incbin "gfx/maps/bg_27_E05A.chr"       ; E05A-E229 (464 bytes)
MapCHR_61_2:
    .incbin "gfx/maps/bg_27_E22A.chr"       ; E22A-E3B9 (400 bytes)
MapCHR_61_3:
    .incbin "gfx/maps/bg_27_E3BA.chr"       ; E3BA-E589 (464 bytes)
MapCHR_61_4:
    .incbin "gfx/maps/bg_27_E58A.chr"       ; E58A-E859 (720 bytes)
MapCHR_61_5:
    .incbin "gfx/maps/bg_27_E85A.chr"       ; E85A-F859 (4096 bytes)
; free space: $F85A-$FFAF (1878 bytes of $00, the linker fills up to the fixed tail)

; ---- fixed from $FFB0 on (segment BANK27_FIXED, placed by src/ff7.cfg): reset code, boot stub, vectors
.segment "BANK27_FIXED"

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
