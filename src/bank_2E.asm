; Bank 2E  (file offset $170010)
; first written by tools/make_src.py (code/data split by tools/trace_code.py, data layouts by tools/src_data.py);
; edited by hand since. Address comments are where a line was in the original ROM
.include "ram.inc"
.include "macros.inc"
.segment "BANK2E"

MapHeaders:
    .word MapHeaders_00, MapHeader_9E, MapHeaders_02, MapHeader_A4                  ; 8000
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$40,$40,$06               ; 8008
MapHeaders_00:
    .word MapCHR_98_0, MapCHR_98_1, MapCHR_98_2, MapCHR_98_3        ; 8013
    .word MapCHR_98_4, MapCHR_98_5                                  ; 801B
MapCHR_98_0:
    .incbin "gfx/maps/bg_2E_801F.chr"       ; 801F-82EE (720 bytes)
MapCHR_98_1:
    .incbin "gfx/maps/bg_2E_82EF.chr"       ; 82EF-84BE (464 bytes)
MapCHR_98_2:
    .incbin "gfx/maps/bg_2E_84BF.chr"       ; 84BF-864E (400 bytes)
MapCHR_98_3:
    .incbin "gfx/maps/bg_2E_864F.chr"       ; 864F-881E (464 bytes)
MapCHR_98_4:
    .incbin "gfx/maps/bg_2E_881F.chr"       ; 881F-8B0E (752 bytes)
MapCHR_98_5:
    .incbin "gfx/maps/bg_2E_8B0F.chr"       ; 8B0F-8CAE (416 bytes)
MapHeader_9E:
    .byte $01,$06,$00,$00,$00,$06,$00,$00,<(MapColl_9E),>(MapColl_9E),<(MapActors_9E),>(MapActors_9E),<(Map_obj_2E_A55C),>(Map_obj_2E_A55C); 8CAF map 9E header: 1x6 screens, 6 palettes/CHR sets, collision B0BC, actors 8CE3, CHR A55C
MapHeader_9E_NT:
    .word MapNT_9E_0, MapNT_9E_1, MapNT_9E_2, MapNT_9E_3            ; 8CBD
    .word MapNT_9E_4, MapNT_9E_5                                    ; 8CC5
MapHeader_9E_Attr:
    .word MapAttr_9E_0, MapAttr_9E_1, MapAttr_9E_2, MapAttr_9E_3    ; 8CC9
    .word MapAttr_9E_4, MapAttr_9E_5                                ; 8CD1
MapHeader_9E_ObjPal:
    .word Map_obj_2E_A55C+2272                                                ; 8CD5
MapHeader_9E_BgPal:
    .word Map_obj_2E_A55C+2176, Map_obj_2E_A55C+2192, Map_obj_2E_A55C+2208, Map_obj_2E_A55C+2224            ; 8CD7
    .word Map_obj_2E_A55C+2240, Map_obj_2E_A55C+2256                                    ; 8CDF
MapActors_9E:
    MAP_ACTOR $00, $03, $00, $00, $0080, $0080, Map_obj_2E_A55C+2288; 8CE3
    MAP_ACTOR $00, $09, $11, $00, $00D0, $04F0, Map_obj_2E_A55C+2384; 8CED
    MAP_ACTOR $00, $06, $00, $00, $0040, $04E0, Map_obj_2E_A55C+2480; 8CF7
    MAP_ACTOR $00, $03, $00, $00, $0070, $0030, Map_obj_2E_A55C+2576; 8D01
    MAP_ACTOR $00, $05, $00, $00, $0030, $0410, Map_obj_2E_A55C+2672; 8D0B
    MAP_ACTOR $00, $05, $00, $00, $0070, $0520, Map_obj_2E_A55C+2768; 8D15
    MAP_ACTOR $03, $01, $00, $00, $0070, $0310, Map_obj_2E_A55C+2864; 8D1F
    MAP_ACTOR $03, $02, $00, $00, $0070, $0130, Map_obj_2E_A55C+2864; 8D29
    MAP_ACTOR $03, $03, $00, $00, $0080, $0220, Map_obj_2E_A55C+2864; 8D33
    MAP_ACTOR $03, $04, $00, $00, $0080, $0400, Map_obj_2E_A55C+2864; 8D3D
    MAP_ACTOR $03, $05, $00, $00, $00C0, $0400, Map_obj_2E_A55C+2864; 8D47
    MAP_ACTOR $04, $01, $00, $00, $FFC0, $04F0, Map_obj_2E_A55C+2904; 8D51
    .byte $FF                                                   ; 8D5B end
MapNT_9E_0:
    .incbin "gfx/maps/9E_0.nt"              ; 8D5C-911B (960 bytes)
MapNT_9E_1:
    .incbin "gfx/maps/9E_1.nt"              ; 911C-94DB (960 bytes)
MapNT_9E_2:
    .incbin "gfx/maps/9E_2.nt"              ; 94DC-989B (960 bytes)
MapNT_9E_3:
    .incbin "gfx/maps/9E_3.nt"              ; 989C-9C5B (960 bytes)
MapNT_9E_4:
    .incbin "gfx/maps/9E_4.nt"              ; 9C5C-A01B (960 bytes)
MapNT_9E_5:
    .incbin "gfx/maps/9E_5.nt"              ; A01C-A3DB (960 bytes)
MapAttr_9E_0:
    .incbin "gfx/maps/9E_0.atr"             ; A3DC-A41B (64 bytes)
MapAttr_9E_1:
    .incbin "gfx/maps/9E_1.atr"             ; A41C-A45B (64 bytes)
MapAttr_9E_2:
    .incbin "gfx/maps/9E_2.atr"             ; A45C-A49B (64 bytes)
MapAttr_9E_3:
    .incbin "gfx/maps/9E_3.atr"             ; A49C-A4DB (64 bytes)
MapAttr_9E_4:
    .incbin "gfx/maps/9E_4.atr"             ; A4DC-A51B (64 bytes)
MapAttr_9E_5:
    .incbin "gfx/maps/9E_5.atr"             ; A51C-A55B (64 bytes)
Map_obj_2E_A55C:
    .incbin "gfx/maps/obj_2E_A55C.chr"      ; A55C-B0BB (2912 bytes)
MapColl_9E:
    .incbin "data/collision/9E.col"         ; B0BC-B38B (720 bytes)
MapHeaders_02:
    .word MapCHR_9E_0, MapCHR_9E_1, MapCHR_9E_2, MapCHR_9E_3        ; B38C
    .word MapCHR_9E_4, MapCHR_9E_5                                  ; B394
MapCHR_9E_0:
    .incbin "gfx/maps/bg_2E_B398.chr"       ; B398-B797 (1024 bytes)
MapCHR_9E_1:
    .incbin "gfx/maps/bg_2E_B798.chr"       ; B798-B967 (464 bytes)
MapCHR_9E_2:
    .incbin "gfx/maps/bg_2E_B968.chr"       ; B968-BAF7 (400 bytes)
MapCHR_9E_3:
    .incbin "gfx/maps/bg_2E_BAF8.chr"       ; BAF8-BCC7 (464 bytes)
MapCHR_9E_4:
    .incbin "gfx/maps/bg_2E_BCC8.chr"       ; BCC8-BF97 (720 bytes)
MapCHR_9E_5:
    .incbin "gfx/maps/bg_2E_BF98.chr"       ; BF98-C1E7 (592 bytes)
MapHeader_A4:
    .byte $01,$01,$00,$00,$00,$01,$00,$00,<(MapColl_A4),>(MapColl_A4),<(MapActors_A4),>(MapActors_A4),<(Map_obj_2E_C625),>(Map_obj_2E_C625); C1E8 map A4 header: 1x1 screens, 1 palettes/CHR sets, collision C945, actors C200, CHR C625
MapHeader_A4_NT:
    .word MapNT_A4_0                                                ; C1F6
MapHeader_A4_Attr:
    .word MapAttr_A4_0                                              ; C1F8
MapHeader_A4_ObjPal:
    .word Map_obj_2E_C625+592                                                 ; C1FA
MapHeader_A4_BgPal:
    .word Map_obj_2E_C625+576                                                 ; C1FC
MapHeader_A4_BgChr:
    .word MapCHR_A4_0                                               ; C1FE
MapActors_A4:
    MAP_ACTOR $00, $03, $00, $00, $0080, $0080, Map_obj_2E_C625+608; C200
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $00F0, Map_obj_2E_C625+704; C20A
    .byte $FF                                                   ; C214 end
; data after the actor list, nothing found reading it
    .byte $00,$00,$00,$00,$49,$12,$5B,$5B,$1B,$5B,$5B,$00,$00,$00,$00,$00; C215
    .byte $00,$00,$00,$00,$3F,$40,$4A,$40,$49,$40,$2B,$00,$40,$20,$25,$20; C225
    .byte $26,$20,$54,$00,$AE,$06,$E2,$06,$66,$06,$EA,$00,$50,$00,$14,$00; C235
    .byte $90,$00,$14,$00,$7F,$60,$66,$6D,$6B,$60,$7D,$00,$00,$00,$00,$00; C245
    .byte $00,$00,$02,$00,$FE,$06,$D2,$B6,$62,$02,$46,$00,$00,$00,$04,$00; C255
    .byte $04,$04,$B8,$00,$7E,$66,$72,$6A,$62,$7E,$00,$81,$00,$3C,$3C,$3C; C265
    .byte $3C,$00,$81,$E3,$DD,$B6,$BE,$AA,$B2,$DD,$E3,$00,$00,$1C,$9C,$1C; C275
    .byte $1C,$00,$E0,$00,$10,$1F,$10,$10,$10,$1F,$10,$4B,$50,$5F,$50,$57; C285
    .byte $50,$5F,$50,$00,$08,$F8,$08,$08,$08,$F8,$08,$53,$0B,$FB,$0B,$4B; C295
    .byte $0B,$FB,$0B,$0F,$1F,$1F,$00,$00,$1F,$10,$10,$40,$40,$40,$5F,$40; C2A5
    .byte $5F,$50,$53,$F0,$F8,$F8,$00,$00,$F8,$08,$08,$03,$03,$03,$FB,$03; C2B5
    .byte $FB,$0B,$4B,$00,$00,$04,$03,$00,$00,$00,$00,$7F,$40,$5B,$58,$5C; C2C5
    .byte $40,$7F,$40,$00,$00,$20,$C0,$00,$00,$00,$00,$FE,$02,$DA,$1A,$3A; C2D5
    .byte $02,$FE,$02,$00,$00,$00,$00,$00,$01,$7A,$00,$00,$7F,$7F,$7F,$7E; C2E5
    .byte $7C,$78,$00,$00,$00,$02,$02,$02,$82,$5E,$00,$00,$FE,$FE,$FE,$7E; C2F5
    .byte $3E,$1E,$00,$00,$00,$3B,$12,$13,$00,$00,$00,$7F,$7F,$44,$6D,$6C; C305
    .byte $7F,$7F,$40,$00,$00,$A8,$90,$90,$00,$00,$00,$FE,$FE,$56,$6E,$6E; C315
    .byte $FE,$FE,$02,$00,$7F,$40,$40,$00,$7F,$40,$40,$00,$7F,$7F,$7F,$00; C325
    .byte $7F,$7F,$7F,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00; C335
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00; C345
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00; C355
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00; C365
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00; C375
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00; C385
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00; C395
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00; C3A5
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00; C3B5
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00; C3C5
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00; C3D5
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00; C3E5
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00; C3F5
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00; C405
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00; C415
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00; C425
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00; C435
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00; C445
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00; C455
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00; C465
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00; C475
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00; C485
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00; C495
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00; C4A5
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00; C4B5
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00; C4C5
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00; C4D5
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00; C4E5
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00; C4F5
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00; C505
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00; C515
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00; C525
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00; C535
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00; C545
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00; C555
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00; C565
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00; C575
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00; C585
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00; C595
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00; C5A5
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00; C5B5
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00; C5C5
MapAttr_A4_0:
    .incbin "gfx/maps/A4_0.atr"             ; C5D5-C614 (64 bytes)
MapCHR_A4_0:
    .incbin "gfx/maps/bg_2E_C615.chr"       ; C615-C624 (16 bytes)
Map_obj_2E_C625:
    .incbin "gfx/maps/obj_2E_C625.chr"      ; C625-C944 (800 bytes)
MapColl_A4:
    .incbin "data/collision/A4.col"         ; C945-C9BC (120 bytes)
MapNT_A4_0:
    .incbin "gfx/maps/A4_0.nt"              ; C9BD-CD7C (960 bytes)
    .res 12803, $00                                                 ; CD7D
    .byte $78,$D8,$A9,$00,$8D,$00,$20,$8D,$01,$20,$20,$C2,$FF,$20,$C2,$FF; FF80
    .byte $20,$C2,$FF,$20,$C2,$FF,$20,$C2,$FF,$20,$C2,$FF,$20,$C2,$FF,$A2; FF90
    .byte $00,$BD,$AD,$FF,$9D,$00,$04,$E8,$D0,$F7,$4C,$00,$04,$A9,$04,$8D; FFA0

; ---- fixed from $FFB0 on (segment BANK2E_FIXED, placed by src/ff7.cfg): reset code, boot stub, vectors
.segment "BANK2E_FIXED"

    .byte $00,$53,$A9,$00,$8D,$00,$50,$A9,$00,$8D,$00,$52,$8D,$00,$51,$6C; FFB0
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
