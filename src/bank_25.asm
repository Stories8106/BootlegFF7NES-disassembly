; Bank 25  (file offset $128010)
; first written by tools/make_src.py (code/data split by tools/trace_code.py, data layouts by tools/src_data.py);
; edited by hand since. Address comments are where a line was in the original ROM
.include "ram.inc"
.include "macros.inc"
.segment "BANK25"

MapHeaders:
    .word MapHeader_53, MapHeader_54, MapHeader_55, MapHeader_56    ; 8000
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$40,$40                   ; 8008
MapHeader_53:
    .byte $01,$01,$00,$00,$00,$01,$00,$00,<(MapColl_53),>(MapColl_53),<(MapActors_53),>(MapActors_53),<(Map_obj_25_8777),>(Map_obj_25_8777); 8012 map 53 header: 1x1 screens, 1 palettes/CHR sets, collision 8F87, actors 802A, CHR 8777
MapHeader_53_NT:
    .word MapNT_53_0                                                ; 8020
MapHeader_53_Attr:
    .word MapNT_53_0+960                                            ; 8022
MapHeader_53_ObjPal:
    .word Map_obj_25_8777+1568                                                ; 8024
MapHeader_53_BgPal:
    .word Map_obj_25_8777+1552                                                ; 8026
MapHeader_53_BgChr:
    .word MapCHR_53_0                                               ; 8028
MapActors_53:
    MAP_ACTOR $00, $03, $00, $00, $0080, $0080, Map_obj_25_8777+1584; 802A
    MAP_ACTOR $00, $09, $00, $00, $0070, $0070, Map_obj_25_8777+1680; 8034
    MAP_ACTOR $00, $0C, $00, $00, $0080, $0080, Map_obj_25_8777+1776; 803E
    MAP_ACTOR $00, $09, $00, $00, $0070, $0090, Map_obj_25_8777+1872; 8048
    MAP_ACTOR $00, $09, $00, $00, $0060, $00A0, Map_obj_25_8777+1968; 8052
    MAP_ACTOR $00, $09, $00, $00, $0080, $00A0, Map_obj_25_8777+1968; 805C
    .byte $FF                                                   ; 8066 end
MapNT_53_0:
    .incbin "gfx/maps/53_0.nam"             ; 8067-8466 (1024 bytes)
MapCHR_53_0:
    .incbin "gfx/maps/bg_25_8467.chr"       ; 8467-8776 (784 bytes)
Map_obj_25_8777:
    .incbin "gfx/maps/obj_25_8777.chr"      ; 8777-8F86 (2064 bytes)
MapColl_53:
    .incbin "data/collision/53.col"         ; 8F87-8FFE (120 bytes)
MapHeader_54:
    .byte $01,$01,$00,$00,$00,$01,$00,$00,<(MapColl_54),>(MapColl_54),<(MapActors_54),>(MapActors_54),<(Map_obj_25_9736),>(Map_obj_25_9736); 8FFF map 54 header: 1x1 screens, 1 palettes/CHR sets, collision A266, actors 9017, CHR 9736
MapHeader_54_NT:
    .word MapNT_54_0                                                ; 900D
MapHeader_54_Attr:
    .word MapNT_54_0+960                                            ; 900F
MapHeader_54_ObjPal:
    .word Map_obj_25_9736+2080                                                ; 9011
MapHeader_54_BgPal:
    .word Map_obj_25_9736+2064                                                ; 9013
MapHeader_54_BgChr:
    .word MapCHR_54_0                                               ; 9015
MapActors_54:
    MAP_ACTOR $00, $03, $00, $00, $0080, $0080, Map_obj_25_9736+2096; 9017
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $00F0, Map_obj_25_9736+2192; 9021
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $00F0, Map_obj_25_9736+2288; 902B
    MAP_ACTOR $00, $04, $00, $00, $0090, $00A0, Map_obj_25_9736+2384; 9035
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $00F0, Map_obj_25_9736+2480; 903F
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $00F0, Map_obj_25_9736+2576; 9049
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $00F0, Map_obj_25_9736+2672; 9053
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $00F0, Map_obj_25_9736+2576; 905D
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $00F0, Map_obj_25_9736+2576; 9067
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $00F0, Map_obj_25_9736+2576; 9071
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $00F0, Map_obj_25_9736+2768; 907B
    .byte $FF                                                   ; 9085 end
MapNT_54_0:
    .incbin "gfx/maps/54_0.nam"             ; 9086-9485 (1024 bytes)
MapCHR_54_0:
    .incbin "gfx/maps/bg_25_9486.chr"       ; 9486-9735 (688 bytes)
Map_obj_25_9736:
    .incbin "gfx/maps/obj_25_9736.chr"      ; 9736-A265 (2864 bytes)
MapColl_54:
    .incbin "data/collision/54.col"         ; A266-A2DD (120 bytes)
MapHeader_55:
    .byte $02,$01,$00,$00,$00,$01,$00,$00,<(MapColl_55),>(MapColl_55),<(MapActors_55),>(MapActors_55),<(Map_obj_25_B195),>(Map_obj_25_B195); A2DE map 55 header: 2x1 screens, 1 palettes/CHR sets, collision B375, actors A2FA, CHR B195
MapHeader_55_NT:
    .word MapNT_55_0, MapNT_55_1                                    ; A2EC
MapHeader_55_Attr:
    .word MapAttr_55_0, MapAttr_55_1                                ; A2F0
MapHeader_55_ObjPal:
    .word Map_obj_25_B195+368                                                 ; A2F4
MapHeader_55_BgPal:
    .word Map_obj_25_B195+352                                                 ; A2F6
MapHeader_55_BgChr:
    .word MapCHR_55_0                                               ; A2F8
MapActors_55:
    MAP_ACTOR $00, $03, $00, $00, $0080, $0080, Map_obj_25_B195+384; A2FA
    .byte $FF                                                   ; A304 end
MapNT_55_0:
    .incbin "gfx/maps/55_0.nt"              ; A305-A6C4 (960 bytes)
MapNT_55_1:
    .incbin "gfx/maps/55_1.nt"              ; A6C5-AA84 (960 bytes)
MapAttr_55_0:
    .incbin "gfx/maps/55_0.atr"             ; AA85-AAC4 (64 bytes)
MapAttr_55_1:
    .incbin "gfx/maps/55_1.atr"             ; AAC5-AB04 (64 bytes)
MapCHR_55_0:
    .incbin "gfx/maps/bg_25_AB05.chr"       ; AB05-B194 (1680 bytes)
Map_obj_25_B195:
    .incbin "gfx/maps/obj_25_B195.chr"      ; B195-B374 (480 bytes)
MapColl_55:
    .incbin "data/collision/55.col"         ; B375-B464 (240 bytes)
MapHeader_56:
    .byte $01,$01,$00,$00,$00,$01,$00,$00,<(MapColl_56),>(MapColl_56),<(MapActors_56),>(MapActors_56),<(Map_obj_25_BAE2),>(Map_obj_25_BAE2); B465 map 56 header: 1x1 screens, 1 palettes/CHR sets, collision BE02, actors B47D, CHR BAE2
MapHeader_56_NT:
    .word MapNT_56_0                                                ; B473
MapHeader_56_Attr:
    .word MapNT_56_0+960                                            ; B475
MapHeader_56_ObjPal:
    .word Map_obj_25_BAE2+592                                                 ; B477
MapHeader_56_BgPal:
    .word Map_obj_25_BAE2+576                                                 ; B479
MapHeader_56_BgChr:
    .word MapCHR_56_0                                               ; B47B
MapActors_56:
    MAP_ACTOR $00, $03, $00, $00, $0080, $0080, Map_obj_25_BAE2+608; B47D
    MAP_ACTOR $00, $03, $33, $00, $0070, $0060, Map_obj_25_BAE2+704; B487
    .byte $FF                                                   ; B491 end
MapNT_56_0:
    .incbin "gfx/maps/56_0.nam"             ; B492-B891 (1024 bytes)
MapCHR_56_0:
    .incbin "gfx/maps/bg_25_B892.chr"       ; B892-BAE1 (592 bytes)
Map_obj_25_BAE2:
    .incbin "gfx/maps/obj_25_BAE2.chr"      ; BAE2-BE01 (800 bytes)
MapColl_56:
    .incbin "data/collision/56.col"         ; BE02-BE79 (120 bytes)
    .res 25, $00                                                    ; BE7A
    .byte $55,$2A,$5F,$3F,$5F,$3F,$5F,$00,$2A,$55,$39,$59,$26,$46,$39,$00; BE93
    .byte $55,$AA,$FF,$FF,$FF,$FF,$FF,$00,$AA,$55,$99,$99,$66,$66,$99,$00; BEA3
    .byte $54,$AA,$FC,$FA,$FC,$FA,$FC,$00,$AA,$54,$9A,$9C,$62,$64,$9A,$5F; BEB3
    .byte $3F,$5F,$3F,$5F,$2A,$55,$00,$39,$46,$26,$59,$39,$55,$2A,$00,$FF; BEC3
    .byte $FF,$FF,$FF,$FF,$AA,$55,$00,$99,$66,$66,$99,$99,$55,$AA,$00,$FA; BED3
    .byte $FC,$FA,$FC,$FA,$54,$AA,$00,$9C,$62,$64,$9A,$9C,$AA,$54,$00,$67; BEE3
    .byte $80,$40,$C0,$C2,$40,$80,$40,$21,$10,$5F,$D0,$52,$10,$9F,$50,$77; BEF3
    .byte $01,$02,$01,$C2,$02,$01,$03,$21,$08,$F8,$08,$4A,$08,$F9,$0B,$6F; BF03
    .byte $9F,$5F,$C0,$C0,$40,$80,$43,$20,$00,$40,$DF,$40,$1F,$90,$53,$F7; BF13
    .byte $F9,$FA,$01,$02,$02,$01,$63,$01,$00,$00,$F8,$02,$F8,$09,$6B,$FF; BF23
    .byte $FF,$00,$28,$10,$38,$31,$B8,$00,$00,$00,$80,$05,$85,$8C,$05,$30; BF33
    .byte $38,$30,$39,$30,$38,$31,$B8,$8D,$85,$8D,$84,$8D,$85,$8C,$05,$30; BF43
    .byte $B9,$30,$B9,$B0,$38,$91,$43,$0C,$04,$0C,$84,$0C,$04,$89,$43,$00; BF53
    .byte $7F,$7F,$7F,$7F,$7F,$7F,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00; BF63
    .byte $FE,$FE,$FE,$FE,$FE,$FE,$00,$00,$00,$00,$00,$00,$00,$00,$00,$7F; BF73
    .byte $40,$5F,$5B,$58,$5C,$5F,$40,$00,$00,$00,$00,$04,$03,$00,$00,$FE; BF83
    .byte $02,$FA,$DA,$1A,$3A,$FA,$02,$00,$00,$00,$00,$20,$C0,$00,$00,$60; BF93
    .byte $80,$07,$8F,$87,$40,$40,$10,$27,$18,$20,$A0,$20,$18,$0F,$00,$07; BFA3
    .byte $01,$E0,$F1,$E0,$02,$02,$08,$E1,$18,$04,$04,$04,$18,$F0,$00,$15; BFB3
    .byte $05,$40,$40,$10,$55,$A5,$70,$40,$20,$18,$07,$00,$00,$A0,$70,$A8; BFC3
    .byte $A0,$02,$02,$08,$AA,$A5,$13,$02,$04,$18,$E0,$00,$00,$01,$13,$40; BFD3
    .byte $00,$07,$0F,$07,$40,$40,$10,$07,$18,$20,$20,$20,$18,$0F,$00,$15; BFE3
    .byte $05,$40,$40,$10,$55,$25,$70,$40,$20,$18,$07,$00,$00,$20,$70,$00; BFF3
; free space: $C003-$FFAF (16301 bytes of $00, the linker fills up to the fixed tail)

; ---- fixed from $FFB0 on (segment BANK25_FIXED, placed by src/ff7.cfg): reset code, boot stub, vectors
.segment "BANK25_FIXED"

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
