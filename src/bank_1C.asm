; Bank 1C  (file offset $0E0010)
; first written by tools/make_src.py (code/data split by tools/trace_code.py, data layouts by tools/src_data.py);
; edited by hand since. Address comments are where a line was in the original ROM
.include "ram.inc"
.include "macros.inc"
.segment "BANK1C"

MapHeaders:
    .word MapHeader_2F, MapHeader_30, MapHeader_31, MapHeader_32    ; 8000
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$40,$40                   ; 8008
MapHeader_2F:
    .byte $03,$01,$00,$00,$00,$01,$00,$00,<(MapColl_2F),>(MapColl_2F),<(MapActors_2F),>(MapActors_2F),<(Map_obj_1C_903F),>(Map_obj_1C_903F); 8012 map 2F header: 3x1 screens, 1 palettes/CHR sets, collision 97B7, actors 8032, CHR 903F
MapHeader_2F_NT:
    .word MapNT_2F_0, MapNT_2F_1, MapNT_2F_2                        ; 8020
MapHeader_2F_Attr:
    .word MapAttr_2F_0, MapAttr_2F_1, MapAttr_2F_2                  ; 8026
MapHeader_2F_ObjPal:
    .word Map_obj_1C_903F+1408                                                ; 802C
MapHeader_2F_BgPal:
    .word Map_obj_1C_903F+1392                                                ; 802E
MapHeader_2F_BgChr:
    .word MapCHR_2F_0                                               ; 8030
MapActors_2F:
    MAP_ACTOR $00, $03, $00, $00, $0080, $0080, Map_obj_1C_903F+1424; 8032
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $00F0, Map_obj_1C_903F+1520; 803C
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $00F0, Map_obj_1C_903F+1616; 8046
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $00F0, Map_obj_1C_903F+1712; 8050
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $00F0, Map_obj_1C_903F+1808; 805A
    MAP_ACTOR $04, $01, $00, $00, $0FF0, $00F0, Map_obj_1C_903F+1904; 8064
    .byte $FF                                                   ; 806E end
MapNT_2F_0:
    .incbin "gfx/maps/2F_0.nt"              ; 806F-842E (960 bytes)
MapNT_2F_1:
    .incbin "gfx/maps/2F_1.nt"              ; 842F-87EE (960 bytes)
MapNT_2F_2:
    .incbin "gfx/maps/2F_2.nt"              ; 87EF-8BAE (960 bytes)
MapAttr_2F_0:
    .incbin "gfx/maps/2F_0.atr"             ; 8BAF-8BEE (64 bytes)
MapAttr_2F_1:
    .incbin "gfx/maps/2F_1.atr"             ; 8BEF-8C2E (64 bytes)
MapAttr_2F_2:
    .incbin "gfx/maps/2F_2.atr"             ; 8C2F-8C6E (64 bytes)
MapCHR_2F_0:
    .incbin "gfx/maps/bg_1C_8C6F.chr"       ; 8C6F-903E (976 bytes)
Map_obj_1C_903F:
    .incbin "gfx/maps/obj_1C_903F.chr"      ; 903F-97AE (1904 bytes)
    .byte $53,$03,$54,$03,$55,$03,$56,$03                           ; 97AF
MapColl_2F:
    .incbin "data/collision/2F.col"         ; 97B7-991E (360 bytes)
MapHeader_30:
    .byte $04,$01,$00,$00,$00,$01,$00,$00,<(MapColl_30),>(MapColl_30),<(MapActors_30),>(MapActors_30),<(Map_obj_1C_AE26),>(Map_obj_1C_AE26); 991F map 30 header: 4x1 screens, 1 palettes/CHR sets, collision B326, actors 9943, CHR AE26
MapHeader_30_NT:
    .word MapNT_30_0, MapNT_30_1, MapNT_30_2, MapNT_30_3            ; 992D
MapHeader_30_Attr:
    .word MapAttr_30_0, MapAttr_30_1, MapAttr_30_2, MapAttr_30_3    ; 9935
MapHeader_30_ObjPal:
    .word Map_obj_1C_AE26+880                                                 ; 993D
MapHeader_30_BgPal:
    .word Map_obj_1C_AE26+864                                                 ; 993F
MapHeader_30_BgChr:
    .word MapCHR_30_0                                               ; 9941
MapActors_30:
    MAP_ACTOR $00, $03, $00, $00, $0080, $0080, Map_obj_1C_AE26+896; 9943
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $00F0, Map_obj_1C_AE26+992; 994D
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $00F0, Map_obj_1C_AE26+1088; 9957
    MAP_ACTOR $00, $0A, $00, $00, $03E0, $00A0, Map_obj_1C_AE26+1184; 9961
    MAP_ACTOR $00, $0A, $00, $00, $03E0, $00C0, Map_obj_1C_AE26+1184; 996B
    .byte $FF                                                   ; 9975 end
MapNT_30_0:
    .incbin "gfx/maps/30_0.nt"              ; 9976-9D35 (960 bytes)
MapNT_30_1:
    .incbin "gfx/maps/30_1.nt"              ; 9D36-A0F5 (960 bytes)
MapNT_30_2:
    .incbin "gfx/maps/30_2.nt"              ; A0F6-A4B5 (960 bytes)
MapNT_30_3:
    .incbin "gfx/maps/30_3.nt"              ; A4B6-A875 (960 bytes)
MapAttr_30_0:
    .incbin "gfx/maps/30_0.atr"             ; A876-A8B5 (64 bytes)
MapAttr_30_1:
    .incbin "gfx/maps/30_1.atr"             ; A8B6-A8F5 (64 bytes)
MapAttr_30_2:
    .incbin "gfx/maps/30_2.atr"             ; A8F6-A935 (64 bytes)
MapAttr_30_3:
    .incbin "gfx/maps/30_3.atr"             ; A936-A975 (64 bytes)
MapCHR_30_0:
    .incbin "gfx/maps/bg_1C_A976.chr"       ; A976-AE25 (1200 bytes)
Map_obj_1C_AE26:
    .incbin "gfx/maps/obj_1C_AE26.chr"      ; AE26-B325 (1280 bytes)
MapColl_30:
    .incbin "data/collision/30.col"         ; B326-B505 (480 bytes)
MapHeader_31:
    .byte $01,$05,$00,$00,$00,$01,$00,$00,<(MapColl_31),>(MapColl_31),<(MapActors_31),>(MapActors_31),<(Map_obj_1C_D3BF),>(Map_obj_1C_D3BF); B506 map 31 header: 1x5 screens, 1 palettes/CHR sets, collision DC6F, actors B52E, CHR D3BF
MapHeader_31_NT:
    .word MapNT_31_0, MapNT_31_1, MapNT_31_2, MapNT_31_3            ; B514
    .word MapNT_31_4                                                ; B51C
MapHeader_31_Attr:
    .word MapAttr_31_0, MapAttr_31_1, MapAttr_31_2, MapAttr_31_3    ; B51E
    .word MapAttr_31_4                                              ; B526
MapHeader_31_ObjPal:
    .word Map_obj_1C_D3BF+1616                                                ; B528
MapHeader_31_BgPal:
    .word Map_obj_1C_D3BF+1600                                                ; B52A
MapHeader_31_BgChr:
    .word MapCHR_31_0                                               ; B52C
MapActors_31:
    MAP_ACTOR $00, $03, $00, $00, $0080, $0080, Map_obj_1C_D3BF+1632; B52E
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $00F0, Map_obj_1C_D3BF+1728; B538
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $00F0, Map_obj_1C_D3BF+1824; B542
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $00F0, Map_obj_1C_D3BF+1920; B54C
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $00F0, Map_obj_1C_D3BF+2016; B556
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $00F0, Map_obj_1C_D3BF+2112; B560
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $00F0, Map_obj_1C_D3BF+2112; B56A
    MAP_ACTOR $0F, $01, $0B, $00, $0060, $0280, Map_obj_1C_D3BF+2208; B574
    .byte $FF                                                   ; B57E end
MapNT_31_0:
    .incbin "gfx/maps/31_0.nt"              ; B57F-B93E (960 bytes)
MapNT_31_1:
    .incbin "gfx/maps/31_1.nt"              ; B93F-BCFE (960 bytes)
MapNT_31_2:
    .incbin "gfx/maps/31_2.nt"              ; BCFF-C0BE (960 bytes)
MapNT_31_3:
    .incbin "gfx/maps/31_3.nt"              ; C0BF-C47E (960 bytes)
MapNT_31_4:
    .incbin "gfx/maps/31_4.nt"              ; C47F-C83E (960 bytes)
MapAttr_31_0:
    .incbin "gfx/maps/31_0.atr"             ; C83F-C87E (64 bytes)
MapAttr_31_1:
    .incbin "gfx/maps/31_1.atr"             ; C87F-C8BE (64 bytes)
MapAttr_31_2:
    .incbin "gfx/maps/31_2.atr"             ; C8BF-C8FE (64 bytes)
MapAttr_31_3:
    .incbin "gfx/maps/31_3.atr"             ; C8FF-C93E (64 bytes)
MapAttr_31_4:
    .incbin "gfx/maps/31_4.atr"             ; C93F-C97E (64 bytes)
MapCHR_31_0:
    .incbin "gfx/maps/bg_1C_C97F.chr"       ; C97F-D3BE (2624 bytes)
Map_obj_1C_D3BF:
    .incbin "gfx/maps/obj_1C_D3BF.chr"      ; D3BF-DC6E (2224 bytes)
MapColl_31:
    .incbin "data/collision/31.col"         ; DC6F-DEC6 (600 bytes)
MapHeader_32:
    .byte $02,$01,$00,$00,$00,$01,$00,$00,<(MapColl_32),>(MapColl_32),<(MapActors_32),>(MapActors_32),<(Map_obj_1C_E968),>(Map_obj_1C_E968); DEC7 map 32 header: 2x1 screens, 1 palettes/CHR sets, collision F190, actors DEE3, CHR E968
MapHeader_32_NT:
    .word MapNT_32_0, MapNT_32_1                                    ; DED5
MapHeader_32_Attr:
    .word MapAttr_32_0, MapAttr_32_1                                ; DED9
MapHeader_32_ObjPal:
    .word Map_obj_1C_E968+1488                                                ; DEDD
MapHeader_32_BgPal:
    .word Map_obj_1C_E968+1472                                                ; DEDF
MapHeader_32_BgChr:
    .word MapCHR_32_0                                               ; DEE1
MapActors_32:
    MAP_ACTOR $00, $03, $00, $00, $0080, $0080, Map_obj_1C_E968+1504; DEE3
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $00F0, Map_obj_1C_E968+1600; DEED
    MAP_ACTOR $00, $03, $00, $00, $00A0, $0080, Map_obj_1C_E968+1696; DEF7
    MAP_ACTOR $00, $06, $11, $00, $0030, $0070, Map_obj_1C_E968+1792; DF01
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $00F0, Map_obj_1C_E968+1888; DF0B
    MAP_ACTOR $04, $01, $00, $00, $0FF0, $00F0, Map_obj_1C_E968+1984; DF15
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $00F0, Map_obj_1C_E968+1992; DF1F
    MAP_ACTOR $00, $0C, $00, $00, $0150, $0070, Map_obj_1C_E968+1792; DF29
    MAP_ACTOR $04, $01, $00, $00, $0F80, $0060, Map_obj_1C_E968+1984; DF33
    MAP_ACTOR $00, $03, $00, $00, $0FE0, $0060, Map_obj_1C_E968+1696; DF3D
    .byte $FF                                                   ; DF47 end
MapNT_32_0:
    .incbin "gfx/maps/32_0.nt"              ; DF48-E307 (960 bytes)
MapNT_32_1:
    .incbin "gfx/maps/32_1.nt"              ; E308-E6C7 (960 bytes)
MapAttr_32_0:
    .incbin "gfx/maps/32_0.atr"             ; E6C8-E707 (64 bytes)
MapAttr_32_1:
    .incbin "gfx/maps/32_1.atr"             ; E708-E747 (64 bytes)
MapCHR_32_0:
    .incbin "gfx/maps/bg_1C_E748.chr"       ; E748-E967 (544 bytes)
Map_obj_1C_E968:
    .incbin "gfx/maps/obj_1C_E968.chr"      ; E968-F187 (2080 bytes)
    .byte $4F,$43,$4E,$43,$55,$41,$54,$41                           ; F188
MapColl_32:
    .incbin "data/collision/32.col"         ; F190-F27F (240 bytes)
; free space: $F280-$FFAF (3376 bytes of $00, the linker fills up to the fixed tail)

; ---- fixed from $FFB0 on (segment BANK1C_FIXED, placed by src/ff7.cfg): reset code, boot stub, vectors
.segment "BANK1C_FIXED"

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
