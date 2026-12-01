; Bank 22  (file offset $110010)
; first written by tools/make_src.py (code/data split by tools/trace_code.py, data layouts by tools/src_data.py);
; edited by hand since. Address comments are where a line was in the original ROM
.include "ram.inc"
.include "macros.inc"
.segment "BANK22"

MapHeaders:
    .word MapHeader_46, MapHeader_47, MapHeader_48, MapHeader_4A    ; 8000
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$40,$40                   ; 8008
MapHeader_46:
    .byte $01,$02,$00,$00,$00,$01,$00,$00,<(MapColl_46),>(MapColl_46),<(MapActors_46),>(MapActors_46),<(Map_obj_22_8D4B),>(Map_obj_22_8D4B); 8012 map 46 header: 1x2 screens, 1 palettes/CHR sets, collision 943B, actors 802E, CHR 8D4B
MapHeader_46_NT:
    .word MapNT_46_0, MapNT_46_1                                    ; 8020
MapHeader_46_Attr:
    .word MapAttr_46_0, MapAttr_46_1                                ; 8024
MapHeader_46_ObjPal:
    .word Map_obj_22_8D4B+1184                                                ; 8028
MapHeader_46_BgPal:
    .word Map_obj_22_8D4B+1168                                                ; 802A
MapHeader_46_BgChr:
    .word MapCHR_46_0                                               ; 802C
MapActors_46:
    MAP_ACTOR $00, $03, $00, $00, $0080, $0080, Map_obj_22_8D4B+1200; 802E
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $00F0, Map_obj_22_8D4B+1296; 8038
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $00F0, Map_obj_22_8D4B+1392; 8042
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $00F0, Map_obj_22_8D4B+1488; 804C
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $00F0, Map_obj_22_8D4B+1584; 8056
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $00F0, Map_obj_22_8D4B+1680; 8060
    .byte $FF                                                   ; 806A end
MapNT_46_0:
    .incbin "gfx/maps/46_0.nt"              ; 806B-842A (960 bytes)
MapNT_46_1:
    .incbin "gfx/maps/46_1.nt"              ; 842B-87EA (960 bytes)
MapAttr_46_0:
    .incbin "gfx/maps/46_0.atr"             ; 87EB-882A (64 bytes)
MapAttr_46_1:
    .incbin "gfx/maps/46_1.atr"             ; 882B-886A (64 bytes)
MapCHR_46_0:
    .incbin "gfx/maps/bg_22_886B.chr"       ; 886B-8D4A (1248 bytes)
Map_obj_22_8D4B:
    .incbin "gfx/maps/obj_22_8D4B.chr"      ; 8D4B-943A (1776 bytes)
MapColl_46:
    .incbin "data/collision/46.col"         ; 943B-952A (240 bytes)
MapHeader_47:
    .byte $01,$03,$00,$00,$00,$01,$00,$00,<(MapColl_47),>(MapColl_47),<(MapActors_47),>(MapActors_47),<(Map_obj_22_A4EC),>(Map_obj_22_A4EC); 952B map 47 header: 1x3 screens, 1 palettes/CHR sets, collision AEDC, actors 954B, CHR A4EC
MapHeader_47_NT:
    .word MapNT_47_0, MapNT_47_1, MapNT_47_2                        ; 9539
MapHeader_47_Attr:
    .word MapAttr_47_0, MapAttr_47_1, MapAttr_47_2                  ; 953F
MapHeader_47_ObjPal:
    .word Map_obj_22_A4EC+1936                                                ; 9545
MapHeader_47_BgPal:
    .word Map_obj_22_A4EC+1920                                                ; 9547
MapHeader_47_BgChr:
    .word MapCHR_47_0                                               ; 9549
MapActors_47:
    MAP_ACTOR $00, $03, $00, $00, $0080, $0080, Map_obj_22_A4EC+1952; 954B
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $00F0, Map_obj_22_A4EC+2048; 9555
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $00F0, Map_obj_22_A4EC+2144; 955F
    MAP_ACTOR $00, $09, $00, $00, $0010, $0180, Map_obj_22_A4EC+2240; 9569
    MAP_ACTOR $00, $09, $22, $00, $0070, $0190, Map_obj_22_A4EC+2336; 9573
    MAP_ACTOR $0F, $01, $0E, $00, $0050, $0290, Map_obj_22_A4EC+2432; 957D
    MAP_ACTOR $0F, $01, $0F, $00, $00E0, $01B0, Map_obj_22_A4EC+2432; 9587
    MAP_ACTOR $00, $03, $00, $00, $0050, $0010, Map_obj_22_A4EC+2448; 9591
    .byte $FF                                                   ; 959B end
MapNT_47_0:
    .incbin "gfx/maps/47_0.nt"              ; 959C-995B (960 bytes)
MapNT_47_1:
    .incbin "gfx/maps/47_1.nt"              ; 995C-9D1B (960 bytes)
MapNT_47_2:
    .incbin "gfx/maps/47_2.nt"              ; 9D1C-A0DB (960 bytes)
MapAttr_47_0:
    .incbin "gfx/maps/47_0.atr"             ; A0DC-A11B (64 bytes)
MapAttr_47_1:
    .incbin "gfx/maps/47_1.atr"             ; A11C-A15B (64 bytes)
MapAttr_47_2:
    .incbin "gfx/maps/47_2.atr"             ; A15C-A19B (64 bytes)
MapCHR_47_0:
    .incbin "gfx/maps/bg_22_A19C.chr"       ; A19C-A4EB (848 bytes)
Map_obj_22_A4EC:
    .incbin "gfx/maps/obj_22_A4EC.chr"      ; A4EC-AEDB (2544 bytes)
MapColl_47:
    .incbin "data/collision/47.col"         ; AEDC-B043 (360 bytes)
MapHeader_48:
    .byte $02,$02,$00,$00,$00,$01,$00,$00,<(MapColl_48),>(MapColl_48),<(MapActors_48),>(MapActors_48),<(Map_obj_22_C2F7),>(Map_obj_22_C2F7); B044 map 48 header: 2x2 screens, 1 palettes/CHR sets, collision C777, actors B068, CHR C2F7
MapHeader_48_NT:
    .word MapNT_48_0, MapNT_48_1, MapNT_48_2, MapNT_48_3            ; B052
MapHeader_48_Attr:
    .word MapAttr_48_0, MapAttr_48_1, MapAttr_48_2, MapAttr_48_3    ; B05A
MapHeader_48_ObjPal:
    .word Map_obj_22_C2F7+848                                                 ; B062
MapHeader_48_BgPal:
    .word Map_obj_22_C2F7+832                                                 ; B064
MapHeader_48_BgChr:
    .word MapCHR_48_0                                               ; B066
MapActors_48:
    MAP_ACTOR $00, $03, $00, $00, $0080, $0080, Map_obj_22_C2F7+864; B068
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $00F0, Map_obj_22_C2F7+960; B072
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $00F0, Map_obj_22_C2F7+1056; B07C
    .byte $FF                                                   ; B086 end
MapNT_48_0:
    .incbin "gfx/maps/48_0.nt"              ; B087-B446 (960 bytes)
MapNT_48_1:
    .incbin "gfx/maps/48_1.nt"              ; B447-B806 (960 bytes)
MapNT_48_2:
    .incbin "gfx/maps/48_2.nt"              ; B807-BBC6 (960 bytes)
MapNT_48_3:
    .incbin "gfx/maps/48_3.nt"              ; BBC7-BF86 (960 bytes)
MapAttr_48_0:
    .incbin "gfx/maps/48_0.atr"             ; BF87-BFC6 (64 bytes)
MapAttr_48_1:
    .incbin "gfx/maps/48_1.atr"             ; BFC7-C006 (64 bytes)
MapAttr_48_2:
    .incbin "gfx/maps/48_2.atr"             ; C007-C046 (64 bytes)
MapAttr_48_3:
    .incbin "gfx/maps/48_3.atr"             ; C047-C086 (64 bytes)
MapCHR_48_0:
    .incbin "gfx/maps/bg_22_C087.chr"       ; C087-C2F6 (624 bytes)
Map_obj_22_C2F7:
    .incbin "gfx/maps/obj_22_C2F7.chr"      ; C2F7-C776 (1152 bytes)
MapColl_48:
    .incbin "data/collision/48.col"         ; C777-C956 (480 bytes)
MapHeader_4A:
    .byte $01,$03,$00,$00,$00,$01,$00,$00,<(MapColl_4A),>(MapColl_4A),<(MapActors_4A),>(MapActors_4A),<(Map_obj_22_DCC6),>(Map_obj_22_DCC6); C957 map 4A header: 1x3 screens, 1 palettes/CHR sets, collision E816, actors C977, CHR DCC6
MapHeader_4A_NT:
    .word MapNT_4A_0, MapNT_4A_1, MapNT_4A_2                        ; C965
MapHeader_4A_Attr:
    .word MapAttr_4A_0, MapAttr_4A_1, MapAttr_4A_2                  ; C96B
MapHeader_4A_ObjPal:
    .word Map_obj_22_DCC6+2112                                                ; C971
MapHeader_4A_BgPal:
    .word Map_obj_22_DCC6+2096                                                ; C973
MapHeader_4A_BgChr:
    .word MapCHR_4A_0                                               ; C975
MapActors_4A:
    MAP_ACTOR $00, $03, $00, $00, $0080, $0080, Map_obj_22_DCC6+2128; C977
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $00F0, Map_obj_22_DCC6+2224; C981
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $00F0, Map_obj_22_DCC6+2320; C98B
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $00F0, Map_obj_22_DCC6+2416; C995
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $00F0, Map_obj_22_DCC6+2512; C99F
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $00F0, Map_obj_22_DCC6+2608; C9A9
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $00F0, Map_obj_22_DCC6+2704; C9B3
    MAP_ACTOR $00, $06, $00, $00, $0FF0, $00F0, Map_obj_22_DCC6+2800; C9BD
    .byte $FF                                                   ; C9C7 end
MapNT_4A_0:
    .incbin "gfx/maps/4A_0.nt"              ; C9C8-CD87 (960 bytes)
MapNT_4A_1:
    .incbin "gfx/maps/4A_1.nt"              ; CD88-D147 (960 bytes)
MapNT_4A_2:
    .incbin "gfx/maps/4A_2.nt"              ; D148-D507 (960 bytes)
MapAttr_4A_0:
    .incbin "gfx/maps/4A_0.atr"             ; D508-D547 (64 bytes)
MapAttr_4A_1:
    .incbin "gfx/maps/4A_1.atr"             ; D548-D587 (64 bytes)
MapAttr_4A_2:
    .incbin "gfx/maps/4A_2.atr"             ; D588-D5C7 (64 bytes)
MapCHR_4A_0:
    .incbin "gfx/maps/bg_22_D5C8.chr"       ; D5C8-DCB7 (1776 bytes)
    .byte $83,$69,$05,$54,$A3,$D1,$F5,$94,$4B,$A9,$95,$54,$33,$5D   ; DCB8
Map_obj_22_DCC6:
    .incbin "gfx/maps/obj_22_DCC6.chr"      ; DCC6-E815 (2896 bytes)
MapColl_4A:
    .incbin "data/collision/4A.col"         ; E816-E97D (360 bytes)
    .res 24, $11                                                    ; E97E
    .res 16, $00                                                    ; E996
    .byte $07,$07,$0F,$0C,$06,$03,$02,$03,$07,$07,$09,$0B,$07,$03,$03,$03; E9A6
    .byte $F8,$F0,$F0,$70,$50,$90,$10,$F0,$08,$F0,$D0,$D0,$F0,$F0,$F0,$10; E9B6
    .byte $07,$07,$0F,$13,$12,$0C,$19,$0F,$07,$07,$09,$1D,$1F,$0F,$17,$0B; E9C6
    .byte $F8,$F0,$F0,$F0,$10,$08,$8C,$F8,$08,$F0,$D0,$D0,$F0,$F8,$F4,$C8; E9D6
    .byte $06,$35,$2E,$2A,$17,$0D,$0F,$27,$06,$37,$3D,$3B,$1E,$0F,$09,$24; E9E6
    .byte $C0,$A0,$50,$F0,$F0,$A0,$E0,$F0,$C0,$E0,$B0,$B0,$10,$E0,$20,$90; E9F6
    .byte $57,$8F,$97,$AF,$4F,$07,$07,$03,$74,$F8,$FF,$E9,$48,$04,$07,$02; EA06
    .byte $F0,$F8,$F8,$F0,$F0,$F0,$E0,$E0,$90,$08,$B8,$50,$90,$90,$E0,$20; EA16
    .byte $2F,$2F,$27,$2F,$3F,$3F,$1F,$1F,$3C,$38,$3F,$3A,$34,$24,$1E,$13; EA26
    .byte $F0,$F8,$F8,$F0,$F0,$F0,$F0,$F8,$90,$08,$B8,$50,$10,$10,$30,$C8; EA36
    .byte $00,$18,$17,$19,$0C,$18,$1C,$0C,$00,$18,$1F,$17,$0F,$1F,$17,$0B; EA46
    .byte $00,$18,$E8,$98,$30,$18,$38,$30,$00,$18,$F8,$E8,$F0,$F8,$E8,$D0; EA56
    .byte $0F,$0B,$15,$33,$77,$7F,$3F,$07,$0A,$0C,$1E,$3E,$4C,$48,$3D,$07; EA66
    .byte $F0,$D0,$A8,$C8,$E8,$F8,$F8,$F8,$50,$30,$78,$78,$18,$38,$98,$A8; EA76
; free space: $EA86-$FFAF (5418 bytes of $00, the linker fills up to the fixed tail)

; ---- fixed from $FFB0 on (segment BANK22_FIXED, placed by src/ff7.cfg): reset code, boot stub, vectors
.segment "BANK22_FIXED"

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
