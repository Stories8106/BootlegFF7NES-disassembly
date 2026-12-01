; Bank 2B  (file offset $158010)
; first written by tools/make_src.py (code/data split by tools/trace_code.py, data layouts by tools/src_data.py);
; edited by hand since. Address comments are where a line was in the original ROM
.include "ram.inc"
.include "macros.inc"
.segment "BANK2B"

MapHeaders:
    .word MapHeader_7E, MapHeaders_01, MapHeader_82, MapHeaders_03                  ; 8000
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$40,$40                   ; 8008
MapHeader_7E:
    .byte $01,$04,$00,$00,$00,$04,$00,$00,<(MapColl_7E),>(MapColl_7E),<(MapActors_7E),>(MapActors_7E),<(Map_obj_2B_9095),>(Map_obj_2B_9095); 8012 map 7E header: 1x4 screens, 4 palettes/CHR sets, collision 982D, actors 803A, CHR 9095
MapHeader_7E_NT:
    .word MapNT_7E_0, MapNT_7E_1, MapNT_7E_2, MapNT_7E_3            ; 8020
MapHeader_7E_Attr:
    .word MapAttr_7E_0, MapAttr_7E_1, MapAttr_7E_2, MapAttr_7E_3    ; 8028
MapHeader_7E_ObjPal:
    .word Map_obj_2B_9095+1504                                                ; 8030
MapHeader_7E_BgPal:
    .word Map_obj_2B_9095+1440, Map_obj_2B_9095+1456, Map_obj_2B_9095+1472, Map_obj_2B_9095+1488            ; 8032
MapActors_7E:
    MAP_ACTOR $00, $03, $00, $00, $0080, $0080, Map_obj_2B_9095+1520; 803A
    MAP_ACTOR $00, $03, $22, $00, $0050, $0090, Map_obj_2B_9095+1616; 8044
    MAP_ACTOR $00, $03, $22, $00, $0080, $0260, Map_obj_2B_9095+1712; 804E
    MAP_ACTOR $00, $03, $11, $00, $0070, $0340, Map_obj_2B_9095+1808; 8058
    MAP_ACTOR $03, $01, $00, $00, $0070, $0070, Map_obj_2B_9095+1904; 8062
    MAP_ACTOR $03, $03, $00, $00, $0080, $0170, Map_obj_2B_9095+1904; 806C
    MAP_ACTOR $03, $02, $00, $00, $0070, $0230, Map_obj_2B_9095+1904; 8076
    MAP_ACTOR $03, $04, $00, $00, $0080, $0310, Map_obj_2B_9095+1904; 8080
    MAP_ACTOR $03, $05, $00, $00, $00C0, $0310, Map_obj_2B_9095+1904; 808A
    .byte $FF                                                   ; 8094 end
MapNT_7E_0:
    .incbin "gfx/maps/7E_0.nt"              ; 8095-8454 (960 bytes)
MapNT_7E_1:
    .incbin "gfx/maps/7E_1.nt"              ; 8455-8814 (960 bytes)
MapNT_7E_2:
    .incbin "gfx/maps/7E_2.nt"              ; 8815-8BD4 (960 bytes)
MapNT_7E_3:
    .incbin "gfx/maps/7E_3.nt"              ; 8BD5-8F94 (960 bytes)
MapAttr_7E_0:
    .incbin "gfx/maps/7E_0.atr"             ; 8F95-8FD4 (64 bytes)
MapAttr_7E_1:
    .incbin "gfx/maps/7E_1.atr"             ; 8FD5-9014 (64 bytes)
MapAttr_7E_2:
    .incbin "gfx/maps/7E_2.atr"             ; 9015-9054 (64 bytes)
MapAttr_7E_3:
    .incbin "gfx/maps/7E_3.atr"             ; 9055-9094 (64 bytes)
Map_obj_2B_9095:
    .incbin "gfx/maps/obj_2B_9095.chr"      ; 9095-9824 (1936 bytes)
    .byte $51,$03,$52,$03,$58,$02,$59,$02                           ; 9825
MapColl_7E:
    .incbin "data/collision/7E.col"         ; 982D-9A0C (480 bytes)
MapHeaders_01:
    .word MapCHR_7E_0, MapCHR_7E_1, MapCHR_7E_2, MapCHR_7E_3        ; 9A0D
MapCHR_7E_0:
    .incbin "gfx/maps/bg_2B_9A15.chr"       ; 9A15-9BE4 (464 bytes)
MapCHR_7E_1:
    .incbin "gfx/maps/bg_2B_9BE5.chr"       ; 9BE5-9D74 (400 bytes)
MapCHR_7E_2:
    .incbin "gfx/maps/bg_2B_9D75.chr"       ; 9D75-9F44 (464 bytes)
MapCHR_7E_3:
    .incbin "gfx/maps/bg_2B_9F45.chr"       ; 9F45-A214 (720 bytes)
MapHeader_82:
    .byte $01,$04,$00,$00,$00,$04,$00,$00,<(MapColl_82),>(MapColl_82),<(MapActors_82),>(MapActors_82),<(Map_obj_2B_B2AC),>(Map_obj_2B_B2AC); A215 map 82 header: 1x4 screens, 4 palettes/CHR sets, collision BE14, actors A23D, CHR B2AC
MapHeader_82_NT:
    .word MapNT_82_0, MapNT_82_1, MapNT_82_2, MapNT_82_3            ; A223
MapHeader_82_Attr:
    .word MapAttr_82_0, MapAttr_82_1, MapAttr_82_2, MapAttr_82_3    ; A22B
MapHeader_82_ObjPal:
    .word Map_obj_2B_B2AC+2208                                                ; A233
MapHeader_82_BgPal:
    .word Map_obj_2B_B2AC+2144, Map_obj_2B_B2AC+2160, Map_obj_2B_B2AC+2176, Map_obj_2B_B2AC+2192            ; A235
MapActors_82:
    MAP_ACTOR $00, $03, $00, $00, $0080, $0080, Map_obj_2B_B2AC+2224; A23D
    MAP_ACTOR $00, $06, $33, $00, $0070, $0060, Map_obj_2B_B2AC+2320; A247
    MAP_ACTOR $00, $06, $00, $00, $0FF0, $02F0, Map_obj_2B_B2AC+2416; A251
    MAP_ACTOR $00, $09, $00, $00, $0FF0, $02F0, Map_obj_2B_B2AC+2512; A25B
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $00F0, Map_obj_2B_B2AC+2608; A265
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $00F0, Map_obj_2B_B2AC+2704; A26F
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $00F0, Map_obj_2B_B2AC+2800; A279
    MAP_ACTOR $03, $01, $00, $00, $0FF0, $00F0, Map_obj_2B_B2AC+2896; A283
    MAP_ACTOR $03, $02, $00, $00, $0FF0, $00F0, Map_obj_2B_B2AC+2896; A28D
    MAP_ACTOR $03, $03, $00, $00, $0FF0, $00F0, Map_obj_2B_B2AC+2896; A297
    MAP_ACTOR $00, $06, $00, $00, $00A0, $0340, Map_obj_2B_B2AC+2800; A2A1
    .byte $FF                                                   ; A2AB end
MapNT_82_0:
    .incbin "gfx/maps/82_0.nt"              ; A2AC-A66B (960 bytes)
MapNT_82_1:
    .incbin "gfx/maps/82_1.nt"              ; A66C-AA2B (960 bytes)
MapNT_82_2:
    .incbin "gfx/maps/82_2.nt"              ; AA2C-ADEB (960 bytes)
MapNT_82_3:
    .incbin "gfx/maps/82_3.nt"              ; ADEC-B1AB (960 bytes)
MapAttr_82_0:
    .incbin "gfx/maps/82_0.atr"             ; B1AC-B1EB (64 bytes)
MapAttr_82_1:
    .incbin "gfx/maps/82_1.atr"             ; B1EC-B22B (64 bytes)
MapAttr_82_2:
    .incbin "gfx/maps/82_2.atr"             ; B22C-B26B (64 bytes)
MapAttr_82_3:
    .incbin "gfx/maps/82_3.atr"             ; B26C-B2AB (64 bytes)
Map_obj_2B_B2AC:
    .incbin "gfx/maps/obj_2B_B2AC.chr"      ; B2AC-BE0B (2912 bytes)
    .byte $75,$03,$76,$03,$84,$03,$85,$03                           ; BE0C
MapColl_82:
    .incbin "data/collision/82.col"         ; BE14-BFF3 (480 bytes)
MapHeaders_03:
    .word MapCHR_82_0, MapCHR_82_1, MapCHR_82_2, MapCHR_82_3        ; BFF4
MapCHR_82_0:
    .incbin "gfx/maps/bg_2B_BFFC.chr"       ; BFFC-C23B (576 bytes)
MapCHR_82_1:
    .incbin "gfx/maps/bg_2B_C23C.chr"       ; C23C-C56B (816 bytes)
MapCHR_82_2:
    .incbin "gfx/maps/bg_2B_C56C.chr"       ; C56C-C7EB (640 bytes)
MapCHR_82_3:
    .incbin "gfx/maps/bg_2B_C7EC.chr"       ; C7EC-D7EB (4096 bytes)
; free space: $D7EC-$FFAF (10180 bytes of $00, the linker fills up to the fixed tail)

; ---- fixed from $FFB0 on (segment BANK2B_FIXED, placed by src/ff7.cfg): reset code, boot stub, vectors
.segment "BANK2B_FIXED"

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
