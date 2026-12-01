; Bank 2C  (file offset $160010)
; first written by tools/make_src.py (code/data split by tools/trace_code.py, data layouts by tools/src_data.py);
; edited by hand since. Address comments are where a line was in the original ROM
.include "ram.inc"
.include "macros.inc"
.segment "BANK2C"

MapHeaders:
    .word MapHeader_86, MapHeader_88, MapHeaders_02, MapHeader_8D           ; 8000
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$40,$40                   ; 8008
MapHeader_86:
    .byte $01,$02,$00,$00,$00,$02,$00,$00,<(MapColl_86),>(MapColl_86),<(MapActors_86),>(MapActors_86),<(Map_obj_2C_8875),>(Map_obj_2C_8875); 8012 map 86 header: 1x2 screens, 2 palettes/CHR sets, collision 9285, actors 802E, CHR 8875
MapHeader_86_NT:
    .word MapNT_86_0, MapNT_86_1                                    ; 8020
MapHeader_86_Attr:
    .word MapAttr_86_0, MapAttr_86_1                                ; 8024
MapHeader_86_ObjPal:
    .word Map_obj_2C_8875+1888                                                ; 8028
MapHeader_86_BgPal:
    .word Map_obj_2C_8875+1856, Map_obj_2C_8875+1872                                    ; 802A
MapActors_86:
    MAP_ACTOR $00, $03, $00, $00, $0080, $0080, Map_obj_2C_8875+1904; 802E
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $00F0, Map_obj_2C_8875+2000; 8038
    MAP_ACTOR $00, $03, $00, $00, $0070, $0080, Map_obj_2C_8875+2096; 8042
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $00F0, Map_obj_2C_8875+2192; 804C
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $00F0, Map_obj_2C_8875+2288; 8056
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $00F0, Map_obj_2C_8875+2384; 8060
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $00F0, Map_obj_2C_8875+2480; 806A
    .byte $FF                                                   ; 8074 end
MapNT_86_0:
    .incbin "gfx/maps/86_0.nt"              ; 8075-8434 (960 bytes)
MapNT_86_1:
    .incbin "gfx/maps/86_1.nt"              ; 8435-87F4 (960 bytes)
MapAttr_86_0:
    .incbin "gfx/maps/86_0.atr"             ; 87F5-8834 (64 bytes)
MapAttr_86_1:
    .incbin "gfx/maps/86_1.atr"             ; 8835-8874 (64 bytes)
Map_obj_2C_8875:
    .incbin "gfx/maps/obj_2C_8875.chr"      ; 8875-9284 (2576 bytes)
MapColl_86:
    .incbin "data/collision/86.col"         ; 9285-9374 (240 bytes)
MapHeader_88:
    .byte $01,$05,$00,$00,$00,$05,$00,$00,<(MapColl_88),>(MapColl_88),<(MapActors_88),>(MapActors_88),<(Map_obj_2C_A812),>(Map_obj_2C_A812); 9375 map 88 header: 1x5 screens, 5 palettes/CHR sets, collision B30A, actors 93A3, CHR A812
MapHeader_88_NT:
    .word MapNT_88_0, MapNT_88_1, MapNT_88_2, MapNT_88_3            ; 9383
    .word MapNT_88_4                                                ; 938B
MapHeader_88_Attr:
    .word MapAttr_88_0, MapAttr_88_1, MapAttr_88_2, MapAttr_88_3    ; 938D
    .word MapAttr_88_4                                              ; 9395
MapHeader_88_ObjPal:
    .word Map_obj_2C_A812+2176                                                ; 9397
MapHeader_88_BgPal:
    .word Map_obj_2C_A812+2096, Map_obj_2C_A812+2112, Map_obj_2C_A812+2128, Map_obj_2C_A812+2144            ; 9399
    .word Map_obj_2C_A812+2160                                                ; 93A1
MapActors_88:
    MAP_ACTOR $00, $03, $00, $00, $0080, $0080, Map_obj_2C_A812+2192; 93A3
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $00F0, Map_obj_2C_A812+2288; 93AD
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $00F0, Map_obj_2C_A812+2384; 93B7
    MAP_ACTOR $00, $06, $00, $00, $0050, $0430, Map_obj_2C_A812+2480; 93C1
    MAP_ACTOR $00, $06, $00, $00, $0080, $0420, Map_obj_2C_A812+2576; 93CB
    MAP_ACTOR $03, $01, $00, $00, $0070, $0130, Map_obj_2C_A812+2672; 93D5
    MAP_ACTOR $03, $02, $00, $00, $0070, $0220, Map_obj_2C_A812+2672; 93DF
    MAP_ACTOR $03, $03, $00, $00, $0080, $0310, Map_obj_2C_A812+2672; 93E9
    MAP_ACTOR $03, $04, $00, $00, $0080, $0040, Map_obj_2C_A812+2672; 93F3
    MAP_ACTOR $03, $05, $00, $00, $00C0, $0040, Map_obj_2C_A812+2672; 93FD
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $0040, Map_obj_2C_A812+2712; 9407
    .byte $FF                                                   ; 9411 end
MapNT_88_0:
    .incbin "gfx/maps/88_0.nt"              ; 9412-97D1 (960 bytes)
MapNT_88_1:
    .incbin "gfx/maps/88_1.nt"              ; 97D2-9B91 (960 bytes)
MapNT_88_2:
    .incbin "gfx/maps/88_2.nt"              ; 9B92-9F51 (960 bytes)
MapNT_88_3:
    .incbin "gfx/maps/88_3.nt"              ; 9F52-A311 (960 bytes)
MapNT_88_4:
    .incbin "gfx/maps/88_4.nt"              ; A312-A6D1 (960 bytes)
MapAttr_88_0:
    .incbin "gfx/maps/88_0.atr"             ; A6D2-A711 (64 bytes)
MapAttr_88_1:
    .incbin "gfx/maps/88_1.atr"             ; A712-A751 (64 bytes)
MapAttr_88_2:
    .incbin "gfx/maps/88_2.atr"             ; A752-A791 (64 bytes)
MapAttr_88_3:
    .incbin "gfx/maps/88_3.atr"             ; A792-A7D1 (64 bytes)
MapAttr_88_4:
    .incbin "gfx/maps/88_4.atr"             ; A7D2-A811 (64 bytes)
Map_obj_2C_A812:
    .incbin "gfx/maps/obj_2C_A812.chr"      ; A812-B301 (2800 bytes)
    .byte $76,$43,$75,$43,$7B,$43,$7A,$43                           ; B302
MapColl_88:
    .incbin "data/collision/88.col"         ; B30A-B561 (600 bytes)
MapHeaders_02:
    .word MapCHR_88_0, MapCHR_88_1, MapCHR_88_2, MapCHR_88_3        ; B562
    .word MapCHR_88_4                                               ; B56A
MapCHR_88_0:
    .incbin "gfx/maps/bg_2C_B56C.chr"       ; B56C-B83B (720 bytes)
MapCHR_88_1:
    .incbin "gfx/maps/bg_2C_B83C.chr"       ; B83C-BA0B (464 bytes)
MapCHR_88_2:
    .incbin "gfx/maps/bg_2C_BA0C.chr"       ; BA0C-BBDB (464 bytes)
MapCHR_88_3:
    .incbin "gfx/maps/bg_2C_BBDC.chr"       ; BBDC-BD6B (400 bytes)
MapCHR_88_4:
    .incbin "gfx/maps/bg_2C_BD6C.chr"       ; BD6C-BFBB (592 bytes)
MapHeader_8D:
    .byte $01,$04,$00,$00,$00,$04,$00,$00,<(MapColl_8D),>(MapColl_8D),<(MapActors_8D),>(MapActors_8D),<(Map_obj_2C_D02B),>(Map_obj_2C_D02B); BFBC map 8D header: 1x4 screens, 4 palettes/CHR sets, collision D88B, actors BFE4, CHR D02B
MapHeader_8D_NT:
    .word MapNT_8D_0, MapNT_8D_1, MapNT_8D_2, MapNT_8D_3            ; BFCA
MapHeader_8D_Attr:
    .word MapAttr_8D_0, MapAttr_8D_1, MapAttr_8D_2, MapAttr_8D_3    ; BFD2
MapHeader_8D_ObjPal:
    .word Map_obj_2C_D02B+1632                                                ; BFDA
MapHeader_8D_BgPal:
    .word Map_obj_2C_D02B+1568, Map_obj_2C_D02B+1584, Map_obj_2C_D02B+1600, Map_obj_2C_D02B+1616            ; BFDC
MapActors_8D:
    MAP_ACTOR $00, $03, $00, $00, $0080, $0080, Map_obj_2C_D02B+1648; BFE4
    MAP_ACTOR $00, $05, $00, $00, $0060, $0070, Map_obj_2C_D02B+1744; BFEE
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $00F0, Map_obj_2C_D02B+1840; BFF8
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $00F0, Map_obj_2C_D02B+1936; C002
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $00F0, Map_obj_2C_D02B+2032; C00C
    MAP_ACTOR $03, $01, $00, $00, $0080, $0310, Map_obj_2C_D02B+2128; C016
    MAP_ACTOR $03, $02, $00, $00, $00C0, $0310, MapActors_8D+151; C020
    MAP_ACTOR $00, $08, $00, $00, $0080, $0220, MapActors_8D+247; C02A
    MAP_ACTOR $03, $05, $00, $00, $0FF0, $0FF0, MapActors_8D+343; C034
    MAP_ACTOR $03, $05, $00, $00, $0FF0, $0FF0, MapActors_8D+439; C03E
    MAP_ACTOR $03, $05, $00, $00, $0FF0, $0FF0, MapActors_8D+535; C048
    MAP_ACTOR $03, $05, $00, $00, $0FF0, $0FF0, MapActors_8D+631; C052
    MAP_ACTOR $03, $05, $00, $00, $0FF0, $0FF0, MapActors_8D+727; C05C
    MAP_ACTOR $03, $05, $00, $00, $0FF0, $0FF0, MapActors_8D+823; C066
    MAP_ACTOR $03, $05, $00, $00, $0FF0, $0FF0, MapActors_8D+919; C070
    .byte $FF                                                   ; C07A end
; data after the actor list, nothing found reading it
    .byte $00,$01,$00,$01,$00,$02,$00,$02,$2B,$03,$2C,$03,$2D,$03,$2E,$03; C07B
    .byte $00,$01,$00,$01,$00,$02,$00,$02,$00,$01,$00,$01,$00,$02,$00,$02; C08B
    .byte $00,$01,$00,$01,$00,$02,$00,$02,$00,$01,$00,$01,$00,$02,$00,$02; C09B
    .byte $00,$01,$00,$01,$00,$02,$00,$02,$00,$01,$00,$01,$00,$02,$00,$02; C0AB
    .byte $00,$01,$00,$01,$00,$02,$00,$02,$00,$01,$00,$01,$00,$02,$00,$02; C0BB
    .byte $00,$01,$00,$01,$00,$02,$00,$02,$00,$01,$00,$01,$00,$02,$00,$02; C0CB
    .byte $33,$02,$34,$02,$39,$02,$3A,$02,$33,$02,$34,$02,$3B,$02,$3C,$02; C0DB
    .byte $33,$02,$34,$02,$39,$02,$3A,$02,$35,$02,$36,$02,$3D,$02,$3E,$02; C0EB
    .byte $35,$02,$36,$02,$3E,$42,$3D,$42,$35,$02,$36,$02,$3D,$02,$3E,$02; C0FB
    .byte $37,$02,$38,$02,$3F,$02,$40,$02,$37,$02,$38,$02,$40,$42,$3F,$42; C10B
    .byte $37,$02,$38,$02,$3F,$02,$40,$02,$5D,$02,$5E,$02,$5F,$02,$60,$02; C11B
    .byte $5D,$02,$5E,$02,$5F,$02,$60,$02,$5D,$02,$5E,$02,$5F,$02,$60,$02; C12B
    .byte $FF,$01,$FF,$01,$EE,$02,$EE,$02,$FF,$01,$FF,$01,$EE,$02,$EE,$02; C13B
    .byte $FF,$01,$FF,$01,$EE,$02,$EE,$02,$41,$00,$42,$00,$43,$01,$44,$01; C14B
    .byte $41,$00,$42,$00,$44,$41,$43,$41,$41,$00,$42,$00,$43,$01,$44,$01; C15B
    .byte $FF,$01,$FF,$01,$EE,$02,$EE,$02,$FF,$01,$FF,$01,$FE,$02,$FE,$02; C16B
    .byte $FF,$01,$FF,$01,$EE,$02,$EE,$02,$FF,$01,$FF,$01,$EE,$02,$EE,$02; C17B
    .byte $FF,$01,$FF,$01,$EE,$02,$EE,$02,$FF,$01,$FF,$01,$EE,$02,$EE,$02; C18B
    .byte $00,$01,$00,$01,$00,$02,$00,$02,$03,$01,$03,$01,$03,$02,$03,$02; C19B
    .byte $00,$01,$00,$01,$00,$02,$00,$02,$45,$03,$46,$03,$47,$03,$48,$03; C1AB
    .byte $45,$03,$46,$03,$48,$43,$47,$43,$45,$03,$46,$03,$47,$03,$48,$03; C1BB
    .byte $00,$01,$00,$01,$00,$02,$00,$02,$00,$01,$00,$01,$00,$02,$00,$02; C1CB
    .byte $00,$01,$00,$01,$00,$02,$00,$02,$00,$01,$00,$01,$00,$02,$00,$02; C1DB
    .byte $00,$01,$00,$01,$00,$02,$00,$02,$00,$01,$00,$01,$00,$02,$00,$02; C1EB
    .byte $00,$01,$00,$01,$00,$02,$00,$02,$03,$01,$03,$01,$03,$02,$03,$02; C1FB
    .byte $00,$01,$00,$01,$00,$02,$00,$02,$49,$01,$4A,$01,$4B,$01,$4C,$01; C20B
    .byte $4A,$41,$49,$41,$4C,$41,$4B,$41,$49,$01,$4A,$01,$4B,$01,$4C,$01; C21B
    .byte $00,$01,$00,$01,$00,$02,$00,$02,$00,$01,$00,$01,$00,$02,$00,$02; C22B
    .byte $00,$01,$00,$01,$00,$02,$00,$02,$00,$01,$00,$01,$00,$02,$00,$02; C23B
    .byte $00,$01,$00,$01,$00,$02,$00,$02,$00,$01,$00,$01,$00,$02,$00,$02; C24B
    .byte $00,$01,$00,$01,$00,$02,$00,$02,$03,$01,$03,$01,$03,$02,$03,$02; C25B
    .byte $00,$01,$00,$01,$00,$02,$00,$02,$4D,$02,$4E,$02,$4F,$01,$50,$01; C26B
    .byte $4D,$02,$4E,$02,$50,$41,$4F,$41,$4D,$02,$4E,$02,$4F,$01,$50,$01; C27B
    .byte $00,$01,$00,$01,$00,$02,$00,$02,$00,$01,$00,$01,$00,$02,$00,$02; C28B
    .byte $00,$01,$00,$01,$00,$02,$00,$02,$00,$01,$00,$01,$00,$02,$00,$02; C29B
    .byte $00,$01,$00,$01,$00,$02,$00,$02,$00,$01,$00,$01,$00,$02,$00,$02; C2AB
    .byte $00,$01,$00,$01,$00,$02,$00,$02,$03,$01,$03,$01,$03,$02,$03,$02; C2BB
    .byte $00,$01,$00,$01,$00,$02,$00,$02,$51,$03,$52,$03,$53,$03,$54,$03; C2CB
    .byte $52,$43,$51,$43,$54,$43,$53,$43,$51,$03,$52,$03,$53,$03,$54,$03; C2DB
    .byte $00,$01,$00,$01,$00,$02,$00,$02,$00,$01,$00,$01,$00,$02,$00,$02; C2EB
    .byte $00,$01,$00,$01,$00,$02,$00,$02,$00,$01,$00,$01,$00,$02,$00,$02; C2FB
    .byte $00,$01,$00,$01,$00,$02,$00,$02,$00,$01,$00,$01,$00,$02,$00,$02; C30B
    .byte $00,$01,$00,$01,$00,$02,$00,$02,$03,$01,$03,$01,$03,$02,$03,$02; C31B
    .byte $00,$01,$00,$01,$00,$02,$00,$02,$55,$01,$56,$01,$57,$03,$58,$03; C32B
    .byte $55,$01,$56,$01,$58,$43,$57,$43,$55,$01,$56,$01,$57,$03,$58,$03; C33B
    .byte $00,$01,$00,$01,$00,$02,$00,$02,$00,$01,$00,$01,$00,$02,$00,$02; C34B
    .byte $00,$01,$00,$01,$00,$02,$00,$02,$00,$01,$00,$01,$00,$02,$00,$02; C35B
    .byte $00,$01,$00,$01,$00,$02,$00,$02,$00,$01,$00,$01,$00,$02,$00,$02; C36B
    .byte $00,$01,$00,$01,$00,$02,$00,$02,$03,$01,$03,$01,$03,$02,$03,$02; C37B
    .byte $00,$01,$00,$01,$00,$02,$00,$02,$59,$03,$5A,$03,$5B,$01,$5C,$01; C38B
    .byte $59,$03,$5A,$03,$5C,$41,$5B,$41,$59,$03,$5A,$03,$5B,$01,$5C,$01; C39B
    .byte $00,$01,$00,$01,$00,$02,$00,$02,$00,$01,$00,$01,$00,$02,$00,$02; C3AB
    .byte $00,$01,$00,$01,$00,$02,$00,$02,$00,$01,$00,$01,$00,$02,$00,$02; C3BB
    .byte $00,$01,$00,$01,$00,$02,$00,$02,$00,$01,$00,$01,$00,$02,$00,$02; C3CB
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00; C3DB
MapNT_8D_1:
    .incbin "gfx/maps/8D_1.nt"              ; C3EB-C7AA (960 bytes)
MapNT_8D_2:
    .incbin "gfx/maps/8D_2.nt"              ; C7AB-CB6A (960 bytes)
MapNT_8D_3:
    .incbin "gfx/maps/8D_3.nt"              ; CB6B-CF2A (960 bytes)
MapAttr_8D_0:
    .incbin "gfx/maps/8D_0.atr"             ; CF2B-CF6A (64 bytes)
MapAttr_8D_1:
    .incbin "gfx/maps/8D_1.atr"             ; CF6B-CFAA (64 bytes)
MapAttr_8D_2:
    .incbin "gfx/maps/8D_2.atr"             ; CFAB-CFEA (64 bytes)
MapAttr_8D_3:
    .incbin "gfx/maps/8D_3.atr"             ; CFEB-D02A (64 bytes)
Map_obj_2C_D02B:
    .incbin "gfx/maps/obj_2C_D02B.chr"      ; D02B-D88A (2144 bytes)
MapColl_8D:
    .incbin "data/collision/8D.col"         ; D88B-DA6A (480 bytes)
    .res 21, $00                                                    ; DA6B
MapNT_8D_0:
    .incbin "gfx/maps/8D_0.nt"              ; DA80-DE3F (960 bytes)
; free space: $DE40-$FFAF (8560 bytes of $00, the linker fills up to the fixed tail)

; ---- fixed from $FFB0 on (segment BANK2C_FIXED, placed by src/ff7.cfg): reset code, boot stub, vectors
.segment "BANK2C_FIXED"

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
