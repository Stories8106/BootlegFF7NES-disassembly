; Bank 12  (file offset $090010)
; first written by tools/make_src.py (code/data split by tools/trace_code.py, data layouts by tools/src_data.py);
; edited by hand since. Address comments are where a line was in the original ROM
.include "ram.inc"
.include "macros.inc"
.segment "BANK12"

MapHeaders:
    .word MapHeader_09, MapHeader_0A, MapHeader_0B, MapHeader_0E    ; 8000
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$40,$40                   ; 8008
MapHeader_09:
    .byte $02,$02,$00,$00,$00,$01,$00,$00,<(MapColl_09),>(MapColl_09),<(MapActors_09),>(MapActors_09),<(Map_obj_12_9797),>(Map_obj_12_9797); 8012 map 09 header: 2x2 screens, 1 palettes/CHR sets, collision A31F, actors 8036, CHR 9797
MapHeader_09_NT:
    .word MapNT_09_0, MapNT_09_1, MapNT_09_2, MapNT_09_3            ; 8020
MapHeader_09_Attr:
    .word MapAttr_09_0, MapAttr_09_1, MapAttr_09_2, MapAttr_09_3    ; 8028
MapHeader_09_ObjPal:
    .word Map_obj_12_9797+2192                                                ; 8030
MapHeader_09_BgPal:
    .word Map_obj_12_9797+2176                                                ; 8032
MapHeader_09_BgChr:
    .word MapCHR_09_0                                               ; 8034
MapActors_09:
    MAP_ACTOR $00, $03, $00, $00, $0080, $0080, Map_obj_12_9797+2208; 8036
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $00F0, Map_obj_12_9797+2304; 8040
    MAP_ACTOR $00, $06, $11, $00, $0120, $00E0, Map_obj_12_9797+2400; 804A
    MAP_ACTOR $00, $03, $00, $00, $0040, $0080, Map_obj_12_9797+2496; 8054
    MAP_ACTOR $00, $0C, $22, $00, $0040, $00E0, Map_obj_12_9797+2592; 805E
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $00F0, Map_obj_12_9797+2688; 8068
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $00F0, Map_obj_12_9797+2784; 8072
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $00F0, Map_obj_12_9797+2880; 807C
    .byte $FF                                                   ; 8086 end
MapNT_09_0:
    .incbin "gfx/maps/09_0.nt"              ; 8087-8446 (960 bytes)
MapNT_09_1:
    .incbin "gfx/maps/09_1.nt"              ; 8447-8806 (960 bytes)
MapNT_09_2:
    .incbin "gfx/maps/09_2.nt"              ; 8807-8BC6 (960 bytes)
MapNT_09_3:
    .incbin "gfx/maps/09_3.nt"              ; 8BC7-8F86 (960 bytes)
MapAttr_09_0:
    .incbin "gfx/maps/09_0.atr"             ; 8F87-8FC6 (64 bytes)
MapAttr_09_1:
    .incbin "gfx/maps/09_1.atr"             ; 8FC7-9006 (64 bytes)
MapAttr_09_2:
    .incbin "gfx/maps/09_2.atr"             ; 9007-9046 (64 bytes)
MapAttr_09_3:
    .incbin "gfx/maps/09_3.atr"             ; 9047-9086 (64 bytes)
MapCHR_09_0:
    .incbin "gfx/maps/bg_12_9087.chr"       ; 9087-9796 (1808 bytes)
Map_obj_12_9797:
    .incbin "gfx/maps/obj_12_9797.chr"      ; 9797-A316 (2944 bytes)
    .byte $76,$02,$77,$02,$86,$02,$87,$02                           ; A317
MapColl_09:
    .incbin "data/collision/09.col"         ; A31F-A4FE (480 bytes)
MapHeader_0A:
    .byte $01,$01,$00,$00,$00,$01,$00,$00,<(MapColl_0A),>(MapColl_0A),<(MapActors_0A),>(MapActors_0A),<(Map_obj_12_AD9C),>(Map_obj_12_AD9C); A4FF map 0A header: 1x1 screens, 1 palettes/CHR sets, collision B0BC, actors A517, CHR AD9C
MapHeader_0A_NT:
    .word MapNT_0A_0                                                ; A50D
MapHeader_0A_Attr:
    .word MapNT_0A_0+960                                            ; A50F
MapHeader_0A_ObjPal:
    .word Map_obj_12_AD9C+592                                                 ; A511
MapHeader_0A_BgPal:
    .word Map_obj_12_AD9C+576                                                 ; A513
MapHeader_0A_BgChr:
    .word MapCHR_0A_0                                               ; A515
MapActors_0A:
    MAP_ACTOR $00, $03, $00, $00, $0080, $0080, Map_obj_12_AD9C+608; A517
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $00F0, Map_obj_12_AD9C+704; A521
    .byte $FF                                                   ; A52B end
MapNT_0A_0:
    .incbin "gfx/maps/0A_0.nam"             ; A52C-A92B (1024 bytes)
MapCHR_0A_0:
    .incbin "gfx/maps/bg_12_A92C.chr"       ; A92C-AD9B (1136 bytes)
Map_obj_12_AD9C:
    .incbin "gfx/maps/obj_12_AD9C.chr"      ; AD9C-B0BB (800 bytes)
MapColl_0A:
    .incbin "data/collision/0A.col"         ; B0BC-B133 (120 bytes)
MapHeader_0B:
    .byte $01,$0B,$00,$00,$00,$01,$00,$00,<(MapColl_0B),>(MapColl_0B),<(MapActors_0B),>(MapActors_0B),<(Map_obj_12_E0E3),>(Map_obj_12_E0E3); B134 map 0B header: 1x11 screens, 1 palettes/CHR sets, collision E543, actors B174, CHR E0E3
MapHeader_0B_NT:
    .word MapNT_0B_0, MapNT_0B_1, MapNT_0B_2, MapNT_0B_3            ; B142
    .word MapNT_0B_4, MapNT_0B_5, MapNT_0B_6, MapNT_0B_7            ; B14A
    .word MapNT_0B_8, MapNT_0B_9, MapNT_0B_10                       ; B152
MapHeader_0B_Attr:
    .word MapAttr_0B_0, MapAttr_0B_1, MapAttr_0B_2, MapAttr_0B_3    ; B158
    .word MapAttr_0B_4, MapAttr_0B_5, MapAttr_0B_6, MapAttr_0B_7    ; B160
    .word MapAttr_0B_8, MapAttr_0B_9, MapAttr_0B_10                 ; B168
MapHeader_0B_ObjPal:
    .word Map_obj_12_E0E3+816                                                 ; B16E
MapHeader_0B_BgPal:
    .word Map_obj_12_E0E3+800                                                 ; B170
MapHeader_0B_BgChr:
    .word MapCHR_0B_0                                               ; B172
MapActors_0B:
    MAP_ACTOR $00, $03, $00, $00, $0080, $0080, Map_obj_12_E0E3+832; B174
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $00F0, Map_obj_12_E0E3+928; B17E
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $00F0, Map_obj_12_E0E3+1024; B188
    .byte $FF                                                   ; B192 end
MapNT_0B_0:
    .incbin "gfx/maps/0B_0.nt"              ; B193-B552 (960 bytes)
MapNT_0B_1:
    .incbin "gfx/maps/0B_1.nt"              ; B553-B912 (960 bytes)
MapNT_0B_2:
    .incbin "gfx/maps/0B_2.nt"              ; B913-BCD2 (960 bytes)
MapNT_0B_3:
    .incbin "gfx/maps/0B_3.nt"              ; BCD3-C092 (960 bytes)
MapNT_0B_4:
    .incbin "gfx/maps/0B_4.nt"              ; C093-C452 (960 bytes)
MapNT_0B_5:
    .incbin "gfx/maps/0B_5.nt"              ; C453-C812 (960 bytes)
MapNT_0B_6:
    .incbin "gfx/maps/0B_6.nt"              ; C813-CBD2 (960 bytes)
MapNT_0B_7:
    .incbin "gfx/maps/0B_7.nt"              ; CBD3-CF92 (960 bytes)
MapNT_0B_8:
    .incbin "gfx/maps/0B_8.nt"              ; CF93-D352 (960 bytes)
MapNT_0B_9:
    .incbin "gfx/maps/0B_9.nt"              ; D353-D712 (960 bytes)
MapNT_0B_10:
    .incbin "gfx/maps/0B_10.nt"             ; D713-DAD2 (960 bytes)
MapAttr_0B_0:
    .incbin "gfx/maps/0B_0.atr"             ; DAD3-DB12 (64 bytes)
MapAttr_0B_1:
    .incbin "gfx/maps/0B_1.atr"             ; DB13-DB52 (64 bytes)
MapAttr_0B_2:
    .incbin "gfx/maps/0B_2.atr"             ; DB53-DB92 (64 bytes)
MapAttr_0B_3:
    .incbin "gfx/maps/0B_3.atr"             ; DB93-DBD2 (64 bytes)
MapAttr_0B_4:
    .incbin "gfx/maps/0B_4.atr"             ; DBD3-DC12 (64 bytes)
MapAttr_0B_5:
    .incbin "gfx/maps/0B_5.atr"             ; DC13-DC52 (64 bytes)
MapAttr_0B_6:
    .incbin "gfx/maps/0B_6.atr"             ; DC53-DC92 (64 bytes)
MapAttr_0B_7:
    .incbin "gfx/maps/0B_7.atr"             ; DC93-DCD2 (64 bytes)
MapAttr_0B_8:
    .incbin "gfx/maps/0B_8.atr"             ; DCD3-DD12 (64 bytes)
MapAttr_0B_9:
    .incbin "gfx/maps/0B_9.atr"             ; DD13-DD52 (64 bytes)
MapAttr_0B_10:
    .incbin "gfx/maps/0B_10.atr"            ; DD53-DD92 (64 bytes)
MapCHR_0B_0:
    .incbin "gfx/maps/bg_12_DD93.chr"       ; DD93-E0E2 (848 bytes)
Map_obj_12_E0E3:
    .incbin "gfx/maps/obj_12_E0E3.chr"      ; E0E3-E542 (1120 bytes)
MapColl_0B:
    .incbin "data/collision/0B.col"         ; E543-EA6A (1320 bytes)
MapHeader_0E:
    .byte $01,$01,$00,$00,$00,$01,$00,$00,<(MapColl_0E),>(MapColl_0E),<(MapActors_0E),>(MapActors_0E),<(Map_obj_12_F2F2),>(Map_obj_12_F2F2); EA6B map 0E header: 1x1 screens, 1 palettes/CHR sets, collision F752, actors EA83, CHR F2F2
MapHeader_0E_NT:
    .word MapNT_0E_0                                                ; EA79
MapHeader_0E_Attr:
    .word MapNT_0E_0+960                                            ; EA7B
MapHeader_0E_ObjPal:
    .word Map_obj_12_F2F2+816                                                 ; EA7D
MapHeader_0E_BgPal:
    .word Map_obj_12_F2F2+800                                                 ; EA7F
MapHeader_0E_BgChr:
    .word MapCHR_0E_0                                               ; EA81
MapActors_0E:
    MAP_ACTOR $00, $03, $00, $00, $0080, $0080, Map_obj_12_F2F2+832; EA83
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $00F0, Map_obj_12_F2F2+928; EA8D
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $00F0, Map_obj_12_F2F2+1024; EA97
    .byte $FF                                                   ; EAA1 end
MapNT_0E_0:
    .incbin "gfx/maps/0E_0.nam"             ; EAA2-EEA1 (1024 bytes)
MapCHR_0E_0:
    .incbin "gfx/maps/bg_12_EEA2.chr"       ; EEA2-F2F1 (1104 bytes)
Map_obj_12_F2F2:
    .incbin "gfx/maps/obj_12_F2F2.chr"      ; F2F2-F751 (1120 bytes)
MapColl_0E:
    .incbin "data/collision/0E.col"         ; F752-F7C9 (120 bytes)
; free space: $F7CA-$FFAF (2022 bytes of $00, the linker fills up to the fixed tail)

; ---- fixed from $FFB0 on (segment BANK12_FIXED, placed by src/ff7.cfg): reset code, boot stub, vectors
.segment "BANK12_FIXED"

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
