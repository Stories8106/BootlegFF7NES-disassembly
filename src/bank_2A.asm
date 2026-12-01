; Bank 2A  (file offset $150010)
; first written by tools/make_src.py (code/data split by tools/trace_code.py, data layouts by tools/src_data.py);
; edited by hand since. Address comments are where a line was in the original ROM
.include "ram.inc"
.include "macros.inc"
.segment "BANK2A"

MapHeaders:
    .word MapHeader_76, MapHeaders_01, MapHeader_79, MapHeaders_03                  ; 8000
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$40,$40                   ; 8008
MapHeader_76:
    .byte $01,$03,$00,$00,$00,$03,$00,$00,<(MapColl_76),>(MapColl_76),<(MapActors_76),>(MapActors_76),<(Map_obj_2A_8C71),>(Map_obj_2A_8C71); 8012 map 76 header: 1x3 screens, 3 palettes/CHR sets, collision 95B1, actors 8034, CHR 8C71
MapHeader_76_NT:
    .word MapNT_76_0, MapNT_76_1, MapNT_76_2                        ; 8020
MapHeader_76_Attr:
    .word MapAttr_76_0, MapAttr_76_1, MapAttr_76_2                  ; 8026
MapHeader_76_ObjPal:
    .word Map_obj_2A_8C71+1776                                                ; 802C
MapHeader_76_BgPal:
    .word Map_obj_2A_8C71+1728, Map_obj_2A_8C71+1744, Map_obj_2A_8C71+1760                        ; 802E
MapActors_76:
    MAP_ACTOR $00, $03, $00, $00, $0080, $0080, Map_obj_2A_8C71+1792; 8034
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $00F0, Map_obj_2A_8C71+1888; 803E
    MAP_ACTOR $00, $09, $22, $00, $0070, $0060, Map_obj_2A_8C71+1984; 8048
    MAP_ACTOR $00, $0C, $11, $00, $0030, $0150, Map_obj_2A_8C71+2080; 8052
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $00F0, Map_obj_2A_8C71+2176; 805C
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $00F0, Map_obj_2A_8C71+2272; 8066
    .byte $FF                                                   ; 8070 end
MapNT_76_0:
    .incbin "gfx/maps/76_0.nt"              ; 8071-8430 (960 bytes)
MapNT_76_1:
    .incbin "gfx/maps/76_1.nt"              ; 8431-87F0 (960 bytes)
MapNT_76_2:
    .incbin "gfx/maps/76_2.nt"              ; 87F1-8BB0 (960 bytes)
MapAttr_76_0:
    .incbin "gfx/maps/76_0.atr"             ; 8BB1-8BF0 (64 bytes)
MapAttr_76_1:
    .incbin "gfx/maps/76_1.atr"             ; 8BF1-8C30 (64 bytes)
MapAttr_76_2:
    .incbin "gfx/maps/76_2.atr"             ; 8C31-8C70 (64 bytes)
Map_obj_2A_8C71:
    .incbin "gfx/maps/obj_2A_8C71.chr"      ; 8C71-95B0 (2368 bytes)
MapColl_76:
    .incbin "data/collision/76.col"         ; 95B1-9718 (360 bytes)
MapHeaders_01:
    .word MapCHR_76_0, MapCHR_76_1, MapCHR_76_2                     ; 9719
MapCHR_76_0:
    .incbin "gfx/maps/bg_2A_971F.chr"       ; 971F-99BE (672 bytes)
MapCHR_76_1:
    .incbin "gfx/maps/bg_2A_99BF.chr"       ; 99BF-9CDE (800 bytes)
MapCHR_76_2:
    .incbin "gfx/maps/bg_2A_9CDF.chr"       ; 9CDF-9FCE (752 bytes)
MapHeader_79:
    .byte $01,$05,$00,$00,$00,$05,$00,$00,<(MapColl_79),>(MapColl_79),<(MapActors_79),>(MapActors_79),<(Map_obj_2A_B462),>(Map_obj_2A_B462); 9FCF map 79 header: 1x5 screens, 5 palettes/CHR sets, collision BAEA, actors 9FFD, CHR B462
MapHeader_79_NT:
    .word MapNT_79_0, MapNT_79_1, MapNT_79_2, MapNT_79_3            ; 9FDD
    .word MapNT_79_4                                                ; 9FE5
MapHeader_79_Attr:
    .word MapAttr_79_0, MapAttr_79_1, MapAttr_79_2, MapAttr_79_3    ; 9FE7
    .word MapAttr_79_4                                              ; 9FEF
MapHeader_79_ObjPal:
    .word Map_obj_2A_B462+1232                                                ; 9FF1
MapHeader_79_BgPal:
    .word Map_obj_2A_B462+1152, Map_obj_2A_B462+1168, Map_obj_2A_B462+1184, Map_obj_2A_B462+1200            ; 9FF3
    .word Map_obj_2A_B462+1216                                                ; 9FFB
MapActors_79:
    MAP_ACTOR $00, $03, $00, $00, $0080, $0080, Map_obj_2A_B462+1248; 9FFD
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $00F0, Map_obj_2A_B462+1344; A007
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $00F0, Map_obj_2A_B462+1440; A011
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $00F0, Map_obj_2A_B462+1536; A01B
    MAP_ACTOR $03, $04, $00, $00, $0080, $0040, Map_obj_2A_B462+1632; A025
    MAP_ACTOR $03, $05, $00, $00, $00C0, $0040, Map_obj_2A_B462+1632; A02F
    MAP_ACTOR $03, $03, $00, $00, $0080, $0130, Map_obj_2A_B462+1632; A039
    MAP_ACTOR $03, $02, $00, $00, $0070, $0230, Map_obj_2A_B462+1632; A043
    MAP_ACTOR $03, $01, $00, $00, $0070, $0310, Map_obj_2A_B462+1632; A04D
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $00F0, Map_obj_2A_B462+1440; A057
    .byte $FF                                                   ; A061 end
MapNT_79_0:
    .incbin "gfx/maps/79_0.nt"              ; A062-A421 (960 bytes)
MapNT_79_1:
    .incbin "gfx/maps/79_1.nt"              ; A422-A7E1 (960 bytes)
MapNT_79_2:
    .incbin "gfx/maps/79_2.nt"              ; A7E2-ABA1 (960 bytes)
MapNT_79_3:
    .incbin "gfx/maps/79_3.nt"              ; ABA2-AF61 (960 bytes)
MapNT_79_4:
    .incbin "gfx/maps/79_4.nt"              ; AF62-B321 (960 bytes)
MapAttr_79_0:
    .incbin "gfx/maps/79_0.atr"             ; B322-B361 (64 bytes)
MapAttr_79_1:
    .incbin "gfx/maps/79_1.atr"             ; B362-B3A1 (64 bytes)
MapAttr_79_2:
    .incbin "gfx/maps/79_2.atr"             ; B3A2-B3E1 (64 bytes)
MapAttr_79_3:
    .incbin "gfx/maps/79_3.atr"             ; B3E2-B421 (64 bytes)
MapAttr_79_4:
    .incbin "gfx/maps/79_4.atr"             ; B422-B461 (64 bytes)
Map_obj_2A_B462:
    .incbin "gfx/maps/obj_2A_B462.chr"      ; B462-BAE1 (1664 bytes)
    .byte $3E,$03,$3F,$03,$40,$01,$40,$41                           ; BAE2
MapColl_79:
    .incbin "data/collision/79.col"         ; BAEA-BD41 (600 bytes)
MapHeaders_03:
    .byte $4C,$BD,$1C,$C0,$AC,$C1,$7C,$C3                           ; BD42
    .word MapCHR_79_4                                               ; BD4A
MapCHR_79_0:
    .incbin "gfx/maps/bg_2A_BD4C.chr"       ; BD4C-C01B (720 bytes)
MapCHR_79_1:
    .incbin "gfx/maps/bg_2A_C01C.chr"       ; C01C-C1AB (400 bytes)
MapCHR_79_2:
    .incbin "gfx/maps/bg_2A_C1AC.chr"       ; C1AC-C37B (464 bytes)
MapCHR_79_3:
    .incbin "gfx/maps/bg_2A_C37C.chr"       ; C37C-C54B (464 bytes)
MapCHR_79_4:
    .incbin "gfx/maps/bg_2A_C54C.chr"       ; C54C-D54B (4096 bytes)
; free space: $D54C-$FFAF (10852 bytes of $00, the linker fills up to the fixed tail)

; ---- fixed from $FFB0 on (segment BANK2A_FIXED, placed by src/ff7.cfg): reset code, boot stub, vectors
.segment "BANK2A_FIXED"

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
