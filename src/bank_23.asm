; Bank 23  (file offset $118010)
; first written by tools/make_src.py (code/data split by tools/trace_code.py, data layouts by tools/src_data.py);
; edited by hand since. Address comments are where a line was in the original ROM
.include "ram.inc"
.include "macros.inc"
.segment "BANK23"

MapHeaders:
    .word MapHeader_49, MapHeader_4B, MapHeader_4C, MapHeader_4E    ; 8000
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$40,$40                   ; 8008
MapHeader_49:
    .byte $01,$0C,$00,$00,$00,$01,$00,$00,<(MapColl_49),>(MapColl_49),<(MapActors_49),>(MapActors_49),<(Map_obj_23_B24D),>(Map_obj_23_B24D); 8012 map 49 header: 1x12 screens, 1 palettes/CHR sets, collision BBDD, actors 8056, CHR B24D
MapHeader_49_NT:
    .word MapNT_49_0, MapNT_49_1, MapNT_49_2, MapNT_49_3            ; 8020
    .word MapNT_49_4, MapNT_49_5, MapNT_49_6, MapNT_49_7            ; 8028
    .word MapNT_49_8, MapNT_49_9, MapNT_49_10, MapNT_49_11          ; 8030
MapHeader_49_Attr:
    .word MapAttr_49_0, MapAttr_49_1, MapAttr_49_2, MapAttr_49_3    ; 8038
    .word MapAttr_49_4, MapAttr_49_5, MapAttr_49_6, MapAttr_49_7    ; 8040
    .word MapAttr_49_8, MapAttr_49_9, MapAttr_49_10, MapAttr_49_11  ; 8048
MapHeader_49_ObjPal:
    .word Map_obj_23_B24D+1760                                                ; 8050
MapHeader_49_BgPal:
    .word Map_obj_23_B24D+1744                                                ; 8052
MapHeader_49_BgChr:
    .word MapCHR_49_0                                               ; 8054
MapActors_49:
    MAP_ACTOR $00, $03, $00, $00, $0080, $0080, Map_obj_23_B24D+1776; 8056
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $00F0, Map_obj_23_B24D+1872; 8060
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $00F0, Map_obj_23_B24D+1968; 806A
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $00F0, Map_obj_23_B24D+2064; 8074
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $00F0, Map_obj_23_B24D+2160; 807E
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $00F0, Map_obj_23_B24D+2256; 8088
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $00F0, Map_obj_23_B24D+2352; 8092
    .byte $FF                                                   ; 809C end
MapNT_49_0:
    .incbin "gfx/maps/49_0.nt"              ; 809D-845C (960 bytes)
MapNT_49_1:
    .incbin "gfx/maps/49_1.nt"              ; 845D-881C (960 bytes)
MapNT_49_2:
    .incbin "gfx/maps/49_2.nt"              ; 881D-8BDC (960 bytes)
MapNT_49_3:
    .incbin "gfx/maps/49_3.nt"              ; 8BDD-8F9C (960 bytes)
MapNT_49_4:
    .incbin "gfx/maps/49_4.nt"              ; 8F9D-935C (960 bytes)
MapNT_49_5:
    .incbin "gfx/maps/49_5.nt"              ; 935D-971C (960 bytes)
MapNT_49_6:
    .incbin "gfx/maps/49_6.nt"              ; 971D-9ADC (960 bytes)
MapNT_49_7:
    .incbin "gfx/maps/49_7.nt"              ; 9ADD-9E9C (960 bytes)
MapNT_49_8:
    .incbin "gfx/maps/49_8.nt"              ; 9E9D-A25C (960 bytes)
MapNT_49_9:
    .incbin "gfx/maps/49_9.nt"              ; A25D-A61C (960 bytes)
MapNT_49_10:
    .incbin "gfx/maps/49_10.nt"             ; A61D-A9DC (960 bytes)
MapNT_49_11:
    .incbin "gfx/maps/49_11.nt"             ; A9DD-AD9C (960 bytes)
MapAttr_49_0:
    .incbin "gfx/maps/49_0.atr"             ; AD9D-ADDC (64 bytes)
MapAttr_49_1:
    .incbin "gfx/maps/49_1.atr"             ; ADDD-AE1C (64 bytes)
MapAttr_49_2:
    .incbin "gfx/maps/49_2.atr"             ; AE1D-AE5C (64 bytes)
MapAttr_49_3:
    .incbin "gfx/maps/49_3.atr"             ; AE5D-AE9C (64 bytes)
MapAttr_49_4:
    .incbin "gfx/maps/49_4.atr"             ; AE9D-AEDC (64 bytes)
MapAttr_49_5:
    .incbin "gfx/maps/49_5.atr"             ; AEDD-AF1C (64 bytes)
MapAttr_49_6:
    .incbin "gfx/maps/49_6.atr"             ; AF1D-AF5C (64 bytes)
MapAttr_49_7:
    .incbin "gfx/maps/49_7.atr"             ; AF5D-AF9C (64 bytes)
MapAttr_49_8:
    .incbin "gfx/maps/49_8.atr"             ; AF9D-AFDC (64 bytes)
MapAttr_49_9:
    .incbin "gfx/maps/49_9.atr"             ; AFDD-B01C (64 bytes)
MapAttr_49_10:
    .incbin "gfx/maps/49_10.atr"            ; B01D-B05C (64 bytes)
MapAttr_49_11:
    .incbin "gfx/maps/49_11.atr"            ; B05D-B09C (64 bytes)
MapCHR_49_0:
    .incbin "gfx/maps/bg_23_B09D.chr"       ; B09D-B24C (432 bytes)
Map_obj_23_B24D:
    .incbin "gfx/maps/obj_23_B24D.chr"      ; B24D-BBDC (2448 bytes)
MapColl_49:
    .incbin "data/collision/49.col"         ; BBDD-C17C (1440 bytes)
MapHeader_4B:
    .byte $01,$02,$00,$00,$00,$01,$00,$00,<(MapColl_4B),>(MapColl_4B),<(MapActors_4B),>(MapActors_4B),<(Map_obj_23_C9E0),>(Map_obj_23_C9E0); C17D map 4B header: 1x2 screens, 1 palettes/CHR sets, collision D530, actors C199, CHR C9E0
MapHeader_4B_NT:
    .word MapNT_4B_0, MapNT_4B_1                                    ; C18B
MapHeader_4B_Attr:
    .word MapAttr_4B_0, MapAttr_4B_1                                ; C18F
MapHeader_4B_ObjPal:
    .word Map_obj_23_C9E0+2208                                                ; C193
MapHeader_4B_BgPal:
    .word Map_obj_23_C9E0+2192                                                ; C195
MapHeader_4B_BgChr:
    .word MapCHR_4B_0                                               ; C197
MapActors_4B:
    MAP_ACTOR $00, $03, $00, $00, $0080, $0080, Map_obj_23_C9E0+2224; C199
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $00F0, Map_obj_23_C9E0+2320; C1A3
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $00F0, Map_obj_23_C9E0+2416; C1AD
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $00F0, Map_obj_23_C9E0+2512; C1B7
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $00F0, Map_obj_23_C9E0+2608; C1C1
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $00F0, Map_obj_23_C9E0+2704; C1CB
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $00F0, Map_obj_23_C9E0+2800; C1D5
    .byte $FF                                                   ; C1DF end
MapNT_4B_0:
    .incbin "gfx/maps/4B_0.nt"              ; C1E0-C59F (960 bytes)
MapNT_4B_1:
    .incbin "gfx/maps/4B_1.nt"              ; C5A0-C95F (960 bytes)
MapAttr_4B_0:
    .incbin "gfx/maps/4B_0.atr"             ; C960-C99F (64 bytes)
MapAttr_4B_1:
    .incbin "gfx/maps/4B_1.atr"             ; C9A0-C9DF (64 bytes)
Map_obj_23_C9E0:
    .incbin "gfx/maps/obj_23_C9E0.chr"      ; C9E0-D52F (2896 bytes)
MapColl_4B:
    .incbin "data/collision/4B.col"         ; D530-D61F (240 bytes)
MapHeader_4C:
    .byte $01,$01,$00,$00,$00,$01,$00,$00,<(MapColl_4C),>(MapColl_4C),<(MapActors_4C),>(MapActors_4C),<(Map_obj_23_DC43),>(Map_obj_23_DC43); D620 map 4C header: 1x1 screens, 1 palettes/CHR sets, collision E983, actors D638, CHR DC43
MapHeader_4C_NT:
    .word MapNT_4C_0                                                ; D62E
MapHeader_4C_Attr:
    .word MapNT_4C_0+960                                            ; D630
MapHeader_4C_ObjPal:
    .word Map_obj_23_DC43+2640                                                ; D632
MapHeader_4C_BgPal:
    .word Map_obj_23_DC43+2624                                                ; D634
MapHeader_4C_BgChr:
    .word MapCHR_4C_0                                               ; D636
MapActors_4C:
    MAP_ACTOR $00, $03, $00, $00, $0080, $0080, Map_obj_23_DC43+2656; D638
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $00F0, Map_obj_23_DC43+2752; D642
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $00F0, Map_obj_23_DC43+2848; D64C
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $00F0, Map_obj_23_DC43+2944; D656
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $00F0, Map_obj_23_DC43+3040; D660
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $00F0, Map_obj_23_DC43+3136; D66A
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $00F0, Map_obj_23_DC43+3232; D674
    MAP_ACTOR $03, $03, $00, $00, $0FF0, $00F0, Map_obj_23_DC43+3328; D67E
    MAP_ACTOR $03, $03, $00, $00, $0FF0, $00F0, Map_obj_23_DC43+3360; D688
    .byte $FF                                                   ; D692 end
MapNT_4C_0:
    .incbin "gfx/maps/4C_0.nam"             ; D693-DA92 (1024 bytes)
MapCHR_4C_0:
    .incbin "gfx/maps/bg_23_DA93.chr"       ; DA93-DC42 (432 bytes)
Map_obj_23_DC43:
    .incbin "gfx/maps/obj_23_DC43.chr"      ; DC43-E982 (3392 bytes)
MapColl_4C:
    .incbin "data/collision/4C.col"         ; E983-E9FA (120 bytes)
MapHeader_4E:
    .byte $01,$01,$00,$00,$00,$01,$00,$00,<(MapColl_4E),>(MapColl_4E),<(MapActors_4E),>(MapActors_4E),<(Map_obj_23_EFE0),>(Map_obj_23_EFE0); E9FB map 4E header: 1x1 screens, 1 palettes/CHR sets, collision F5E0, actors EA13, CHR EFE0
MapHeader_4E_NT:
    .word MapNT_4E_0                                                ; EA09
MapHeader_4E_Attr:
    .word MapNT_4E_0+960                                            ; EA0B
MapHeader_4E_ObjPal:
    .word Map_obj_23_EFE0+1136                                                ; EA0D
MapHeader_4E_BgPal:
    .word Map_obj_23_EFE0+1120                                                ; EA0F
MapHeader_4E_BgChr:
    .word MapCHR_4E_0                                               ; EA11
MapActors_4E:
    MAP_ACTOR $00, $03, $00, $00, $0080, $0080, Map_obj_23_EFE0+1152; EA13
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $00F0, Map_obj_23_EFE0+1248; EA1D
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $00F0, Map_obj_23_EFE0+1344; EA27
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $00F0, Map_obj_23_EFE0+1440; EA31
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $00F0, Map_obj_23_EFE0+1440; EA3B
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $00F0, Map_obj_23_EFE0+1440; EA45
    .byte $FF                                                   ; EA4F end
MapNT_4E_0:
    .incbin "gfx/maps/4E_0.nam"             ; EA50-EE4F (1024 bytes)
MapCHR_4E_0:
    .incbin "gfx/maps/bg_23_EE50.chr"       ; EE50-EFDF (400 bytes)
Map_obj_23_EFE0:
    .incbin "gfx/maps/obj_23_EFE0.chr"      ; EFE0-F5DF (1536 bytes)
MapColl_4E:
    .incbin "data/collision/4E.col"         ; F5E0-F657 (120 bytes)
    .res 24, $00                                                    ; F658
MapCHR_4B_0:
    .incbin "gfx/maps/bg_23_F670.chr"       ; F670-FFAF (2368 bytes)

; ---- fixed from $FFB0 on (segment BANK23_FIXED, placed by src/ff7.cfg): reset code, boot stub, vectors
.segment "BANK23_FIXED"

    .res 16, $FF                                                    ; FFB0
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
