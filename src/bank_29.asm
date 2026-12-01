; Bank 29  (file offset $148010)
; first written by tools/make_src.py (code/data split by tools/trace_code.py, data layouts by tools/src_data.py);
; edited by hand since. Address comments are where a line was in the original ROM
.include "ram.inc"
.include "macros.inc"
.segment "BANK29"

MapHeaders:
    .word MapHeader_6E, MapHeaders_01, MapHeader_74, MapHeaders_03                  ; 8000
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$40,$40                   ; 8008
MapHeader_6E:
    .byte $01,$06,$00,$00,$00,$06,$00,$00,<(MapColl_6E),>(MapColl_6E),<(MapActors_6E),>(MapActors_6E),<(Map_obj_29_98B5),>(Map_obj_29_98B5); 8012 map 6E header: 1x6 screens, 6 palettes/CHR sets, collision A35D, actors 8046, CHR 98B5
MapHeader_6E_NT:
    .word MapNT_6E_0, MapNT_6E_1, MapNT_6E_2, MapNT_6E_3            ; 8020
    .word MapNT_6E_4, MapNT_6E_5                                    ; 8028
MapHeader_6E_Attr:
    .word MapAttr_6E_0, MapAttr_6E_1, MapAttr_6E_2, MapAttr_6E_3    ; 802C
    .word MapAttr_6E_4, MapAttr_6E_5                                ; 8034
MapHeader_6E_ObjPal:
    .word Map_obj_29_98B5+2096                                                ; 8038
MapHeader_6E_BgPal:
    .word Map_obj_29_98B5+2000, Map_obj_29_98B5+2016, Map_obj_29_98B5+2032, Map_obj_29_98B5+2048            ; 803A
    .word Map_obj_29_98B5+2064, Map_obj_29_98B5+2080                                    ; 8042
MapActors_6E:
    MAP_ACTOR $00, $03, $00, $00, $0080, $0080, Map_obj_29_98B5+2112; 8046
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $00F0, Map_obj_29_98B5+2208; 8050
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $00F0, Map_obj_29_98B5+2304; 805A
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $00F0, Map_obj_29_98B5+2400; 8064
    MAP_ACTOR $00, $06, $00, $00, $00A0, $0040, Map_obj_29_98B5+2496; 806E
    MAP_ACTOR $00, $03, $00, $00, $0030, $0060, Map_obj_29_98B5+2592; 8078
    MAP_ACTOR $00, $01, $00, $00, $0070, $0220, Map_obj_29_98B5+2688; 8082
    MAP_ACTOR $00, $02, $00, $00, $0070, $0320, Map_obj_29_98B5+2688; 808C
    MAP_ACTOR $00, $03, $00, $00, $0080, $0130, Map_obj_29_98B5+2688; 8096
    MAP_ACTOR $00, $04, $00, $00, $0080, $04F0, Map_obj_29_98B5+2688; 80A0
    MAP_ACTOR $00, $05, $00, $00, $00C0, $04F0, Map_obj_29_98B5+2688; 80AA
    .byte $FF                                                   ; 80B4 end
MapNT_6E_0:
    .incbin "gfx/maps/6E_0.nt"              ; 80B5-8474 (960 bytes)
MapNT_6E_1:
    .incbin "gfx/maps/6E_1.nt"              ; 8475-8834 (960 bytes)
MapNT_6E_2:
    .incbin "gfx/maps/6E_2.nt"              ; 8835-8BF4 (960 bytes)
MapNT_6E_3:
    .incbin "gfx/maps/6E_3.nt"              ; 8BF5-8FB4 (960 bytes)
MapNT_6E_4:
    .incbin "gfx/maps/6E_4.nt"              ; 8FB5-9374 (960 bytes)
MapNT_6E_5:
    .incbin "gfx/maps/6E_5.nt"              ; 9375-9734 (960 bytes)
MapAttr_6E_0:
    .incbin "gfx/maps/6E_0.atr"             ; 9735-9774 (64 bytes)
MapAttr_6E_1:
    .incbin "gfx/maps/6E_1.atr"             ; 9775-97B4 (64 bytes)
MapAttr_6E_2:
    .incbin "gfx/maps/6E_2.atr"             ; 97B5-97F4 (64 bytes)
MapAttr_6E_3:
    .incbin "gfx/maps/6E_3.atr"             ; 97F5-9834 (64 bytes)
MapAttr_6E_4:
    .incbin "gfx/maps/6E_4.atr"             ; 9835-9874 (64 bytes)
MapAttr_6E_5:
    .incbin "gfx/maps/6E_5.atr"             ; 9875-98B4 (64 bytes)
Map_obj_29_98B5:
    .incbin "gfx/maps/obj_29_98B5.chr"      ; 98B5-A354 (2720 bytes)
    .byte $5F,$03,$60,$03,$6B,$02,$6C,$02                           ; A355
MapColl_6E:
    .incbin "data/collision/6E.col"         ; A35D-A62C (720 bytes)
MapHeaders_01:
    .byte $39,$A6,$C9,$A8,$59,$AA,$29,$AC,$F9,$AD,$B9,$B1           ; A62D
MapCHR_6E_0:
    .incbin "gfx/maps/bg_29_A639.chr"       ; A639-A8C8 (656 bytes)
MapCHR_6E_1:
    .incbin "gfx/maps/bg_29_A8C9.chr"       ; A8C9-AA58 (400 bytes)
MapCHR_6E_2:
    .incbin "gfx/maps/bg_29_AA59.chr"       ; AA59-AC28 (464 bytes)
MapCHR_6E_3:
    .incbin "gfx/maps/bg_29_AC29.chr"       ; AC29-ADF8 (464 bytes)
MapCHR_6E_4:
    .incbin "gfx/maps/bg_29_ADF9.chr"       ; ADF9-B1B8 (960 bytes)
MapCHR_6E_5:
    .incbin "gfx/maps/bg_29_B1B9.chr"       ; B1B9-B488 (720 bytes)
MapHeader_74:
    .byte $01,$02,$00,$00,$00,$02,$00,$00,<(MapColl_74),>(MapColl_74),<(MapActors_74),>(MapActors_74),<(Map_obj_29_BCEC),>(Map_obj_29_BCEC); B489 map 74 header: 1x2 screens, 2 palettes/CHR sets, collision C6FC, actors B4A5, CHR BCEC
MapHeader_74_NT:
    .word MapNT_74_0, MapNT_74_1                                    ; B497
MapHeader_74_Attr:
    .word MapAttr_74_0, MapAttr_74_1                                ; B49B
MapHeader_74_ObjPal:
    .word Map_obj_29_BCEC+1888                                                ; B49F
MapHeader_74_BgPal:
    .word Map_obj_29_BCEC+1856, Map_obj_29_BCEC+1872                                    ; B4A1
MapActors_74:
    MAP_ACTOR $00, $03, $00, $00, $0080, $0080, Map_obj_29_BCEC+1904; B4A5
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $00F0, Map_obj_29_BCEC+2000; B4AF
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $00F0, Map_obj_29_BCEC+2096; B4B9
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $00F0, Map_obj_29_BCEC+2192; B4C3
    MAP_ACTOR $00, $06, $00, $00, $0070, $0130, Map_obj_29_BCEC+2288; B4CD
    MAP_ACTOR $00, $03, $22, $00, $0060, $0160, Map_obj_29_BCEC+2384; B4D7
    MAP_ACTOR $00, $03, $43, $00, $0080, $0060, Map_obj_29_BCEC+2480; B4E1
    .byte $FF                                                   ; B4EB end
MapNT_74_0:
    .incbin "gfx/maps/74_0.nt"              ; B4EC-B8AB (960 bytes)
MapNT_74_1:
    .incbin "gfx/maps/74_1.nt"              ; B8AC-BC6B (960 bytes)
MapAttr_74_0:
    .incbin "gfx/maps/74_0.atr"             ; BC6C-BCAB (64 bytes)
MapAttr_74_1:
    .incbin "gfx/maps/74_1.atr"             ; BCAC-BCEB (64 bytes)
Map_obj_29_BCEC:
    .incbin "gfx/maps/obj_29_BCEC.chr"      ; BCEC-C6FB (2576 bytes)
MapColl_74:
    .incbin "data/collision/74.col"         ; C6FC-C7EB (240 bytes)
MapHeaders_03:
    .byte $F0,$C7,$70,$CB                                           ; C7EC
MapCHR_74_0:
    .incbin "gfx/maps/bg_29_C7F0.chr"       ; C7F0-CB6F (896 bytes)
MapCHR_74_1:
    .incbin "gfx/maps/bg_29_CB70.chr"       ; CB70-DB6F (4096 bytes)
; free space: $DB70-$FFAF (9280 bytes of $00, the linker fills up to the fixed tail)

; ---- fixed from $FFB0 on (segment BANK29_FIXED, placed by src/ff7.cfg): reset code, boot stub, vectors
.segment "BANK29_FIXED"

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
