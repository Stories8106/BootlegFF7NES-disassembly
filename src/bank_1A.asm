; Bank 1A  (file offset $0D0010)
; first written by tools/make_src.py (code/data split by tools/trace_code.py, data layouts by tools/src_data.py);
; edited by hand since. Address comments are where a line was in the original ROM
.include "ram.inc"
.include "macros.inc"
.segment "BANK1A"

MapHeaders:
    .word MapHeader_28, MapHeader_29, MapHeader_2A, MapHeader_2B    ; 8000
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$40,$40                   ; 8008
MapHeader_28:
    .byte $02,$02,$00,$00,$00,$01,$00,$00,<(MapColl_28),>(MapColl_28),<(MapActors_28),>(MapActors_28),<(Map_obj_1A_91F7),>(Map_obj_1A_91F7); 8012 map 28 header: 2x2 screens, 1 palettes/CHR sets, collision 9DA7, actors 8036, CHR 91F7
MapHeader_28_NT:
    .word MapNT_28_0, MapNT_28_1, MapNT_28_2, MapNT_28_3            ; 8020
MapHeader_28_Attr:
    .word MapAttr_28_0, MapAttr_28_1, MapAttr_28_2, MapAttr_28_3    ; 8028
MapHeader_28_ObjPal:
    .word Map_obj_1A_91F7+2272                                                ; 8030
MapHeader_28_BgPal:
    .word Map_obj_1A_91F7+2256                                                ; 8032
MapHeader_28_BgChr:
    .word MapCHR_28_0                                               ; 8034
MapActors_28:
    MAP_ACTOR $00, $03, $00, $00, $0080, $0080, Map_obj_1A_91F7+2288; 8036
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $0000, Map_obj_1A_91F7+2384; 8040
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $0000, Map_obj_1A_91F7+2480; 804A
    MAP_ACTOR $03, $01, $00, $00, $0FF0, $0000, Map_obj_1A_91F7+2576; 8054
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $0000, Map_obj_1A_91F7+2608; 805E
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $0000, Map_obj_1A_91F7+2704; 8068
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $0000, Map_obj_1A_91F7+2800; 8072
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $0000, Map_obj_1A_91F7+2896; 807C
    .byte $FF                                                   ; 8086 end
MapNT_28_0:
    .incbin "gfx/maps/28_0.nt"              ; 8087-8446 (960 bytes)
MapNT_28_1:
    .incbin "gfx/maps/28_1.nt"              ; 8447-8806 (960 bytes)
MapNT_28_2:
    .incbin "gfx/maps/28_2.nt"              ; 8807-8BC6 (960 bytes)
MapNT_28_3:
    .incbin "gfx/maps/28_3.nt"              ; 8BC7-8F86 (960 bytes)
MapAttr_28_0:
    .incbin "gfx/maps/28_0.atr"             ; 8F87-8FC6 (64 bytes)
MapAttr_28_1:
    .incbin "gfx/maps/28_1.atr"             ; 8FC7-9006 (64 bytes)
MapAttr_28_2:
    .incbin "gfx/maps/28_2.atr"             ; 9007-9046 (64 bytes)
MapAttr_28_3:
    .incbin "gfx/maps/28_3.atr"             ; 9047-9086 (64 bytes)
MapCHR_28_0:
    .incbin "gfx/maps/bg_1A_9087.chr"       ; 9087-91F6 (368 bytes)
Map_obj_1A_91F7:
    .incbin "gfx/maps/obj_1A_91F7.chr"      ; 91F7-9DA6 (2992 bytes)
MapColl_28:
    .incbin "data/collision/28.col"         ; 9DA7-9F86 (480 bytes)
MapHeader_29:
    .byte $01,$03,$00,$00,$00,$01,$00,$00,<(MapColl_29),>(MapColl_29),<(MapActors_29),>(MapActors_29),<(Map_obj_1A_ADF4),>(Map_obj_1A_ADF4); 9F87 map 29 header: 1x3 screens, 1 palettes/CHR sets, collision B624, actors 9FA7, CHR ADF4
MapHeader_29_NT:
    .word MapNT_29_0, MapNT_29_1, MapNT_29_2                        ; 9F95
MapHeader_29_Attr:
    .word MapAttr_29_0, MapAttr_29_1, MapAttr_29_2                  ; 9F9B
MapHeader_29_ObjPal:
    .word Map_obj_1A_ADF4+1504                                                ; 9FA1
MapHeader_29_BgPal:
    .word Map_obj_1A_ADF4+1488                                                ; 9FA3
MapHeader_29_BgChr:
    .word MapCHR_29_0                                               ; 9FA5
MapActors_29:
    MAP_ACTOR $00, $03, $00, $00, $0080, $0080, Map_obj_1A_ADF4+1520; 9FA7
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $00F0, Map_obj_1A_ADF4+1616; 9FB1
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $00F0, Map_obj_1A_ADF4+1712; 9FBB
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $00F0, Map_obj_1A_ADF4+1808; 9FC5
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $00F0, Map_obj_1A_ADF4+1904; 9FCF
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $00F0, Map_obj_1A_ADF4+2000; 9FD9
    .byte $FF                                                   ; 9FE3 end
MapNT_29_0:
    .incbin "gfx/maps/29_0.nt"              ; 9FE4-A3A3 (960 bytes)
MapNT_29_1:
    .incbin "gfx/maps/29_1.nt"              ; A3A4-A763 (960 bytes)
MapNT_29_2:
    .incbin "gfx/maps/29_2.nt"              ; A764-AB23 (960 bytes)
MapAttr_29_0:
    .incbin "gfx/maps/29_0.atr"             ; AB24-AB63 (64 bytes)
MapAttr_29_1:
    .incbin "gfx/maps/29_1.atr"             ; AB64-ABA3 (64 bytes)
MapAttr_29_2:
    .incbin "gfx/maps/29_2.atr"             ; ABA4-ABE3 (64 bytes)
MapCHR_29_0:
    .incbin "gfx/maps/bg_1A_ABE4.chr"       ; ABE4-ADF3 (528 bytes)
Map_obj_1A_ADF4:
    .incbin "gfx/maps/obj_1A_ADF4.chr"      ; ADF4-B623 (2096 bytes)
MapColl_29:
    .incbin "data/collision/29.col"         ; B624-B78B (360 bytes)
MapHeader_2A:
    .byte $01,$03,$00,$00,$00,$01,$00,$00,<(MapColl_2A),>(MapColl_2A),<(MapActors_2A),>(MapActors_2A),<(Map_obj_1A_C9C5),>(Map_obj_1A_C9C5); B78C map 2A header: 1x3 screens, 1 palettes/CHR sets, collision D3B5, actors B7AC, CHR C9C5
MapHeader_2A_NT:
    .word MapNT_2A_0, MapNT_2A_1, MapNT_2A_2                        ; B79A
MapHeader_2A_Attr:
    .word MapAttr_2A_0, MapAttr_2A_1, MapAttr_2A_2                  ; B7A0
MapHeader_2A_ObjPal:
    .word Map_obj_1A_C9C5+1952                                                ; B7A6
MapHeader_2A_BgPal:
    .word Map_obj_1A_C9C5+1936                                                ; B7A8
MapHeader_2A_BgChr:
    .word MapCHR_2A_0                                               ; B7AA
MapActors_2A:
    MAP_ACTOR $00, $03, $00, $00, $0080, $0080, Map_obj_1A_C9C5+1968; B7AC
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $00F0, Map_obj_1A_C9C5+2064; B7B6
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $00F0, Map_obj_1A_C9C5+2160; B7C0
    MAP_ACTOR $00, $06, $24, $00, $0030, $00F0, Map_obj_1A_C9C5+2256; B7CA
    MAP_ACTOR $00, $03, $24, $00, $0080, $00A0, Map_obj_1A_C9C5+2352; B7D4
    MAP_ACTOR $00, $0C, $23, $00, $00D0, $00B0, Map_obj_1A_C9C5+2448; B7DE
    MAP_ACTOR $00, $09, $22, $00, $00D0, $0110, Map_obj_1A_C9C5+2256; B7E8
    MAP_ACTOR $00, $03, $22, $00, $0060, $0130, Map_obj_1A_C9C5+2352; B7F2
    MAP_ACTOR $00, $06, $22, $00, $0090, $0100, Map_obj_1A_C9C5+2448; B7FC
    MAP_ACTOR $00, $09, $22, $00, $00A0, $01F0, Map_obj_1A_C9C5+2256; B806
    MAP_ACTOR $00, $0C, $33, $00, $0090, $0250, Map_obj_1A_C9C5+2352; B810
    MAP_ACTOR $00, $03, $11, $00, $0070, $0210, Map_obj_1A_C9C5+2448; B81A
    .byte $FF                                                   ; B824 end
MapNT_2A_0:
    .incbin "gfx/maps/2A_0.nt"              ; B825-BBE4 (960 bytes)
MapNT_2A_1:
    .incbin "gfx/maps/2A_1.nt"              ; BBE5-BFA4 (960 bytes)
MapNT_2A_2:
    .incbin "gfx/maps/2A_2.nt"              ; BFA5-C364 (960 bytes)
MapAttr_2A_0:
    .incbin "gfx/maps/2A_0.atr"             ; C365-C3A4 (64 bytes)
MapAttr_2A_1:
    .incbin "gfx/maps/2A_1.atr"             ; C3A5-C3E4 (64 bytes)
MapAttr_2A_2:
    .incbin "gfx/maps/2A_2.atr"             ; C3E5-C424 (64 bytes)
MapCHR_2A_0:
    .incbin "gfx/maps/bg_1A_C425.chr"       ; C425-C9C4 (1440 bytes)
Map_obj_1A_C9C5:
    .incbin "gfx/maps/obj_1A_C9C5.chr"      ; C9C5-D3B4 (2544 bytes)
MapColl_2A:
    .incbin "data/collision/2A.col"         ; D3B5-D51C (360 bytes)
MapHeader_2B:
    .byte $01,$01,$00,$00,$00,$01,$00,$00,<(MapColl_2B),>(MapColl_2B),<(MapActors_2B),>(MapActors_2B),<(Map_obj_1A_DBFE),>(Map_obj_1A_DBFE); D51D map 2B header: 1x1 screens, 1 palettes/CHR sets, collision DEFE, actors D535, CHR DBFE
MapHeader_2B_NT:
    .word MapNT_2B_0                                                ; D52B
MapHeader_2B_Attr:
    .word MapNT_2B_0+960                                            ; D52D
MapHeader_2B_ObjPal:
    .word Map_obj_1A_DBFE+560                                                 ; D52F
MapHeader_2B_BgPal:
    .word Map_obj_1A_DBFE+544                                                 ; D531
MapHeader_2B_BgChr:
    .word MapCHR_2B_0                                               ; D533
MapActors_2B:
    MAP_ACTOR $00, $03, $00, $00, $0080, $0080, Map_obj_1A_DBFE+576; D535
    MAP_ACTOR $00, $03, $11, $00, $00C0, $00C0, Map_obj_1A_DBFE+672; D53F
    MAP_ACTOR $00, $06, $11, $00, $00E0, $00B0, Map_obj_1A_DBFE+672; D549
    MAP_ACTOR $00, $09, $11, $00, $00A0, $00B0, Map_obj_1A_DBFE+672; D553
    .byte $FF                                                   ; D55D end
MapNT_2B_0:
    .incbin "gfx/maps/2B_0.nam"             ; D55E-D95D (1024 bytes)
MapCHR_2B_0:
    .incbin "gfx/maps/bg_1A_D95E.chr"       ; D95E-DBFD (672 bytes)
Map_obj_1A_DBFE:
    .incbin "gfx/maps/obj_1A_DBFE.chr"      ; DBFE-DEFD (768 bytes)
MapColl_2B:
    .incbin "data/collision/2B.col"         ; DEFE-DF75 (120 bytes)
    .res 24, $00                                                    ; DF76
    .byte $0F,$00,$28,$20,$2F,$40,$02,$20,$00,$60,$6F,$60,$60,$60,$6F,$60; DF8E
    .byte $F0,$00,$14,$04,$F4,$02,$40,$00,$00,$06,$F6,$06,$06,$06,$F6,$06; DF9E
    .byte $E7,$10,$C1,$08,$C3,$00,$48,$10,$00,$18,$DB,$18,$18,$18,$DB,$18; DFAE
    .byte $FF,$00,$04,$00,$FF,$00,$44,$00,$00,$00,$FF,$00,$00,$00,$FF,$00; DFBE
    .byte $AF,$8F,$8F,$A9,$AF,$8F,$8D,$8F,$20,$20,$20,$26,$20,$20,$22,$20; DFCE
    .byte $8F,$4C,$0F,$6F,$0F,$09,$0F,$0F,$00,$63,$60,$60,$00,$26,$20,$20; DFDE
    .byte $F1,$B2,$F0,$F6,$90,$F0,$F0,$F0,$00,$46,$06,$06,$60,$04,$04,$04; DFEE
    .byte $F1,$35,$F1,$F5,$F5,$F5,$D5,$F1,$04,$C4,$04,$04,$04,$04,$24,$04; DFFE
    .byte $0F,$00,$28,$20,$0F,$00,$02,$20,$00,$60,$6F,$60,$00,$20,$2F,$20; E00E
    .byte $F0,$00,$14,$04,$F0,$00,$40,$04,$00,$06,$F6,$06,$00,$04,$F4,$04; E01E
    .byte $40,$B0,$B0,$80,$35,$B0,$B7,$B5,$80,$37,$37,$00,$B2,$30,$37,$35; E02E
    .byte $00,$0D,$0D,$01,$EC,$0D,$ED,$4D,$03,$EC,$EC,$00,$0D,$0C,$EC,$4C; E03E
    .byte $52,$40,$60,$78,$BF,$DF,$2F,$F0,$52,$40,$60,$78,$3F,$1F,$CF,$00; E04E
    .byte $AA,$02,$06,$1E,$FD,$F8,$F7,$0B,$AA,$02,$06,$1E,$FC,$FB,$F0,$04; E05E
    .byte $FC,$C3,$2D,$DD,$BB,$7B,$F7,$F7,$00,$03,$2D,$DD,$BB,$7B,$F7,$F7; E06E
    .byte $3F,$C3,$B4,$BB,$DD,$DE,$EF,$EF,$00,$C0,$B4,$BB,$DD,$DE,$EF,$EF; E07E
    .byte $FF,$CF,$FE,$BD,$FB,$F7,$EE,$DE,$00,$30,$00,$41,$03,$07,$0E,$1E; E08E
    .byte $FF,$FE,$7F,$BF,$D1,$EF,$77,$7B,$00,$01,$00,$80,$CE,$E0,$70,$78; E09E
    .byte $DD,$BD,$BB,$BB,$BB,$47,$78,$7D,$1D,$3D,$3B,$3B,$3B,$47,$78,$7D; E0AE
    .byte $BB,$BD,$DD,$DD,$DD,$E2,$1E,$DE,$B8,$BC,$DC,$DC,$DC,$E2,$1E,$DE; E0BE
    .byte $FB,$FB,$FB,$00,$BF,$BF,$BF,$00,$FB,$FB,$FB,$00,$BF,$BF,$BF,$00; E0CE
    .byte $3D,$4D,$61,$6C,$2F,$4F,$73,$7C,$3D,$4D,$61,$6C,$2F,$4F,$73,$7C; E0DE
    .byte $DC,$D2,$CA,$3A,$F8,$F2,$CE,$1E,$DC,$D2,$CA,$3A,$F8,$F2,$CE,$1E; E0EE
    .byte $FE,$FD,$99,$F4,$ED,$CB,$53,$DC,$00,$01,$61,$04,$0D,$0B,$93,$1C; E0FE
    .byte $7F,$A3,$9F,$6D,$77,$73,$4B,$3B,$00,$9C,$80,$62,$70,$70,$48,$38; E10E
    .byte $DD,$C5,$D0,$57,$D7,$D7,$C7,$D8,$1D,$05,$10,$97,$17,$17,$07,$18; E11E
    .byte $BB,$A3,$0A,$EB,$EB,$EB,$E3,$1B,$B8,$A0,$09,$E8,$E8,$E8,$E0,$18; E12E
    .byte $EF,$EF,$EF,$DF,$DF,$DF,$0F,$F0,$EF,$EF,$EF,$DF,$DF,$DF,$0F,$F0; E13E
    .byte $F7,$F7,$F7,$FB,$FB,$FB,$F0,$0B,$F7,$F7,$F7,$FB,$FB,$FB,$F0,$0B; E14E
    .res 16, $00                                                    ; E15E
    .byte $DB,$A5,$42,$42,$42,$42,$7E,$00,$DB,$A5,$42,$42,$42,$42,$7E,$00; E16E
    .byte $00,$00,$00,$1C,$00,$00,$00,$1C,$41,$7F,$41,$5D,$41,$7F,$41,$5D; E17E
    .byte $42,$42,$7E,$42,$42,$42,$7E,$42,$42,$42,$7E,$42,$42,$42,$7E,$42; E18E
    .byte $00,$00,$88,$88,$88,$00,$00,$00,$FF,$22,$AA,$AA,$AA,$22,$FF,$00; E19E
    .byte $E7,$D8,$A0,$A0,$A0,$18,$0F,$00,$07,$18,$27,$2F,$27,$58,$4F,$10; E1AE
    .byte $E7,$1B,$05,$05,$05,$18,$F0,$00,$E0,$18,$E4,$F4,$E4,$1A,$F2,$08; E1BE
    .byte $40,$20,$18,$07,$80,$C0,$E0,$F8,$55,$25,$58,$47,$10,$15,$05,$00; E1CE
    .byte $02,$04,$18,$E0,$01,$03,$07,$1F,$AA,$A4,$1A,$E2,$08,$A8,$A0,$00; E1DE
; free space: $E1EE-$FFAF (7618 bytes of $00, the linker fills up to the fixed tail)

; ---- fixed from $FFB0 on (segment BANK1A_FIXED, placed by src/ff7.cfg): reset code, boot stub, vectors
.segment "BANK1A_FIXED"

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
