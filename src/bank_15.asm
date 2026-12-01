; Bank 15  (file offset $0A8010)
; first written by tools/make_src.py (code/data split by tools/trace_code.py, data layouts by tools/src_data.py);
; edited by hand since. Address comments are where a line was in the original ROM
.include "ram.inc"
.include "macros.inc"
.segment "BANK15"

MapHeaders:
    .word MapHeader_14, MapHeader_15, MapHeader_16, MapHeader_17    ; 8000
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$40,$40                   ; 8008
MapHeader_14:
    .byte $02,$02,$00,$00,$00,$01,$00,$00,<(MapColl_14),>(MapColl_14),<(MapActors_14),>(MapActors_14),<(Map_obj_15_941D),>(Map_obj_15_941D); 8012 map 14 header: 2x2 screens, 1 palettes/CHR sets, collision 9EDD, actors 8036, CHR 941D
MapHeader_14_NT:
    .word MapNT_14_0, MapNT_14_1, MapNT_14_2, MapNT_14_3            ; 8020
MapHeader_14_Attr:
    .word MapAttr_14_0, MapAttr_14_1, MapAttr_14_2, MapAttr_14_3    ; 8028
MapHeader_14_ObjPal:
    .word Map_obj_15_941D+2064                                                ; 8030
MapHeader_14_BgPal:
    .word Map_obj_15_941D+2048                                                ; 8032
MapHeader_14_BgChr:
    .word MapCHR_14_0                                               ; 8034
MapActors_14:
    MAP_ACTOR $00, $03, $00, $00, $0080, $0080, Map_obj_15_941D+2080; 8036
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $00F0, Map_obj_15_941D+2176; 8040
    MAP_ACTOR $00, $06, $00, $00, $0180, $0140, Map_obj_15_941D+2272; 804A
    MAP_ACTOR $00, $0C, $00, $00, $0190, $0150, Map_obj_15_941D+2368; 8054
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $00F0, Map_obj_15_941D+2464; 805E
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $00F0, Map_obj_15_941D+2560; 8068
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $00F0, Map_obj_15_941D+2656; 8072
    .byte $FF                                                   ; 807C end
MapNT_14_0:
    .incbin "gfx/maps/14_0.nt"              ; 807D-843C (960 bytes)
MapNT_14_1:
    .incbin "gfx/maps/14_1.nt"              ; 843D-87FC (960 bytes)
MapNT_14_2:
    .incbin "gfx/maps/14_2.nt"              ; 87FD-8BBC (960 bytes)
MapNT_14_3:
    .incbin "gfx/maps/14_3.nt"              ; 8BBD-8F7C (960 bytes)
MapAttr_14_0:
    .incbin "gfx/maps/14_0.atr"             ; 8F7D-8FBC (64 bytes)
MapAttr_14_1:
    .incbin "gfx/maps/14_1.atr"             ; 8FBD-8FFC (64 bytes)
MapAttr_14_2:
    .incbin "gfx/maps/14_2.atr"             ; 8FFD-903C (64 bytes)
MapAttr_14_3:
    .incbin "gfx/maps/14_3.atr"             ; 903D-907C (64 bytes)
MapCHR_14_0:
    .incbin "gfx/maps/bg_15_907D.chr"       ; 907D-941C (928 bytes)
Map_obj_15_941D:
    .incbin "gfx/maps/obj_15_941D.chr"      ; 941D-9EDC (2752 bytes)
MapColl_14:
    .incbin "data/collision/14.col"         ; 9EDD-A0BC (480 bytes)
MapHeader_15:
    .byte $01,$02,$00,$00,$00,$01,$00,$00,<(MapColl_15),>(MapColl_15),<(MapActors_15),>(MapActors_15),<(Map_obj_15_ABB2),>(Map_obj_15_ABB2); A0BD map 15 header: 1x2 screens, 1 palettes/CHR sets, collision B0F2, actors A0D9, CHR ABB2
MapHeader_15_NT:
    .word MapNT_15_0, MapNT_15_1                                    ; A0CB
MapHeader_15_Attr:
    .word MapAttr_15_0, MapAttr_15_1                                ; A0CF
MapHeader_15_ObjPal:
    .word Map_obj_15_ABB2+944                                                 ; A0D3
MapHeader_15_BgPal:
    .word Map_obj_15_ABB2+928                                                 ; A0D5
MapHeader_15_BgChr:
    .word MapCHR_15_0                                               ; A0D7
MapActors_15:
    MAP_ACTOR $00, $03, $00, $00, $0080, $0080, Map_obj_15_ABB2+960; A0D9
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $00F0, Map_obj_15_ABB2+1056; A0E3
    MAP_ACTOR $00, $03, $00, $00, $0060, $0050, Map_obj_15_ABB2+1152; A0ED
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $00F0, Map_obj_15_ABB2+1248; A0F7
    .byte $FF                                                   ; A101 end
MapNT_15_0:
    .incbin "gfx/maps/15_0.nt"              ; A102-A4C1 (960 bytes)
MapNT_15_1:
    .incbin "gfx/maps/15_1.nt"              ; A4C2-A881 (960 bytes)
MapAttr_15_0:
    .incbin "gfx/maps/15_0.atr"             ; A882-A8C1 (64 bytes)
MapAttr_15_1:
    .incbin "gfx/maps/15_1.atr"             ; A8C2-A901 (64 bytes)
MapCHR_15_0:
    .incbin "gfx/maps/bg_15_A902.chr"       ; A902-ABB1 (688 bytes)
Map_obj_15_ABB2:
    .incbin "gfx/maps/obj_15_ABB2.chr"      ; ABB2-B0F1 (1344 bytes)
MapColl_15:
    .incbin "data/collision/15.col"         ; B0F2-B1E1 (240 bytes)
MapHeader_16:
    .byte $01,$02,$00,$00,$00,$01,$00,$00,<(MapColl_16),>(MapColl_16),<(MapActors_16),>(MapActors_16),<(Map_obj_15_BCF7),>(Map_obj_15_BCF7); B1E2 map 16 header: 1x2 screens, 1 palettes/CHR sets, collision C237, actors B1FE, CHR BCF7
MapHeader_16_NT:
    .word MapNT_16_0, MapNT_16_1                                    ; B1F0
MapHeader_16_Attr:
    .word MapAttr_16_0, MapAttr_16_1                                ; B1F4
MapHeader_16_ObjPal:
    .word Map_obj_15_BCF7+944                                                 ; B1F8
MapHeader_16_BgPal:
    .word Map_obj_15_BCF7+928                                                 ; B1FA
MapHeader_16_BgChr:
    .word MapCHR_16_0                                               ; B1FC
MapActors_16:
    MAP_ACTOR $00, $03, $00, $00, $0080, $0080, Map_obj_15_BCF7+960; B1FE
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $00F0, Map_obj_15_BCF7+1056; B208
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $00F0, Map_obj_15_BCF7+1152; B212
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $00F0, Map_obj_15_BCF7+1248; B21C
    .byte $FF                                                   ; B226 end
MapNT_16_0:
    .incbin "gfx/maps/16_0.nt"              ; B227-B5E6 (960 bytes)
MapNT_16_1:
    .incbin "gfx/maps/16_1.nt"              ; B5E7-B9A6 (960 bytes)
MapAttr_16_0:
    .incbin "gfx/maps/16_0.atr"             ; B9A7-B9E6 (64 bytes)
MapAttr_16_1:
    .incbin "gfx/maps/16_1.atr"             ; B9E7-BA26 (64 bytes)
MapCHR_16_0:
    .incbin "gfx/maps/bg_15_BA27.chr"       ; BA27-BCF6 (720 bytes)
Map_obj_15_BCF7:
    .incbin "gfx/maps/obj_15_BCF7.chr"      ; BCF7-C236 (1344 bytes)
MapColl_16:
    .incbin "data/collision/16.col"         ; C237-C326 (240 bytes)
MapHeader_17:
    .byte $03,$03,$00,$00,$00,$01,$00,$00,<(MapColl_17),>(MapColl_17),<(MapActors_17),>(MapActors_17),<(Map_obj_15_E91C),>(Map_obj_15_E91C); C327 map 17 header: 3x3 screens, 1 palettes/CHR sets, collision EE8C, actors C35F, CHR E91C
MapHeader_17_NT:
    .word MapNT_17_0, MapNT_17_1, MapNT_17_2, MapNT_17_3            ; C335
    .word MapNT_17_4, MapNT_17_5, MapNT_17_6, MapNT_17_7            ; C33D
    .word MapNT_17_8                                                ; C345
MapHeader_17_Attr:
    .word MapAttr_17_0, MapAttr_17_1, MapAttr_17_2, MapAttr_17_3    ; C347
    .word MapAttr_17_4, MapAttr_17_5, MapAttr_17_6, MapAttr_17_7    ; C34F
    .word MapAttr_17_8                                              ; C357
MapHeader_17_ObjPal:
    .word Map_obj_15_E91C+1072                                                ; C359
MapHeader_17_BgPal:
    .word Map_obj_15_E91C+1056                                                ; C35B
MapHeader_17_BgChr:
    .word MapCHR_17_0                                               ; C35D
MapActors_17:
    MAP_ACTOR $00, $03, $00, $00, $0080, $0080, Map_obj_15_E91C+1088; C35F
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $00F0, Map_obj_15_E91C+1184; C369
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $00F0, Map_obj_15_E91C+1280; C373
    MAP_ACTOR $0F, $01, $08, $00, $00D0, $00D0, Map_obj_15_E91C+1376; C37D
    MAP_ACTOR $0F, $01, $09, $00, $0230, $00D0, Map_obj_15_E91C+1376; C387
    MAP_ACTOR $0F, $01, $0A, $00, $0180, $0160, Map_obj_15_E91C+1376; C391
    .byte $FF                                                   ; C39B end
MapNT_17_0:
    .incbin "gfx/maps/17_0.nt"              ; C39C-C75B (960 bytes)
MapNT_17_1:
    .incbin "gfx/maps/17_1.nt"              ; C75C-CB1B (960 bytes)
MapNT_17_2:
    .incbin "gfx/maps/17_2.nt"              ; CB1C-CEDB (960 bytes)
MapNT_17_3:
    .incbin "gfx/maps/17_3.nt"              ; CEDC-D29B (960 bytes)
MapNT_17_4:
    .incbin "gfx/maps/17_4.nt"              ; D29C-D65B (960 bytes)
MapNT_17_5:
    .incbin "gfx/maps/17_5.nt"              ; D65C-DA1B (960 bytes)
MapNT_17_6:
    .incbin "gfx/maps/17_6.nt"              ; DA1C-DDDB (960 bytes)
MapNT_17_7:
    .incbin "gfx/maps/17_7.nt"              ; DDDC-E19B (960 bytes)
MapNT_17_8:
    .incbin "gfx/maps/17_8.nt"              ; E19C-E55B (960 bytes)
MapAttr_17_0:
    .incbin "gfx/maps/17_0.atr"             ; E55C-E59B (64 bytes)
MapAttr_17_1:
    .incbin "gfx/maps/17_1.atr"             ; E59C-E5DB (64 bytes)
MapAttr_17_2:
    .incbin "gfx/maps/17_2.atr"             ; E5DC-E61B (64 bytes)
MapAttr_17_3:
    .incbin "gfx/maps/17_3.atr"             ; E61C-E65B (64 bytes)
MapAttr_17_4:
    .incbin "gfx/maps/17_4.atr"             ; E65C-E69B (64 bytes)
MapAttr_17_5:
    .incbin "gfx/maps/17_5.atr"             ; E69C-E6DB (64 bytes)
MapAttr_17_6:
    .incbin "gfx/maps/17_6.atr"             ; E6DC-E71B (64 bytes)
MapAttr_17_7:
    .incbin "gfx/maps/17_7.atr"             ; E71C-E75B (64 bytes)
MapAttr_17_8:
    .incbin "gfx/maps/17_8.atr"             ; E75C-E79B (64 bytes)
MapCHR_17_0:
    .incbin "gfx/maps/bg_15_E79C.chr"       ; E79C-E91B (384 bytes)
Map_obj_15_E91C:
    .incbin "gfx/maps/obj_15_E91C.chr"      ; E91C-EE8B (1392 bytes)
MapColl_17:
    .incbin "data/collision/17.col"         ; EE8C-F2C3 (1080 bytes)
; free space: $F2C4-$FFAF (3308 bytes of $00, the linker fills up to the fixed tail)

; ---- fixed from $FFB0 on (segment BANK15_FIXED, placed by src/ff7.cfg): reset code, boot stub, vectors
.segment "BANK15_FIXED"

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
