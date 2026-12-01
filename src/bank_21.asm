; Bank 21  (file offset $108010)
; first written by tools/make_src.py (code/data split by tools/trace_code.py, data layouts by tools/src_data.py);
; edited by hand since. Address comments are where a line was in the original ROM
.include "ram.inc"
.include "macros.inc"
.segment "BANK21"

MapHeaders:
    .word MapHeader_42, MapHeader_45, MapHeader_4D, MapHeaders_03           ; 8000
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$40,$40                   ; 8008
MapHeader_42:
    .byte $04,$04,$00,$00,$00,$01,$00,$00,<(MapColl_42),>(MapColl_42),<(MapActors_42),>(MapActors_42),<(Map_obj_21_F671),>(Map_obj_21_F671); 8012 map 42 header: 4x4 screens, 1 palettes/CHR sets, collision C7AF, actors 8066, CHR F671
MapHeader_42_NT:
    .word MapNT_42_0, MapNT_42_1, MapNT_42_2, MapNT_42_3            ; 8020
    .word MapNT_42_4, MapNT_42_5, MapNT_42_6, MapNT_42_7            ; 8028
    .word MapNT_42_8, MapNT_42_9, MapNT_42_10, MapNT_42_11          ; 8030
    .word MapNT_42_12, MapNT_42_13, MapNT_42_14, MapNT_42_15        ; 8038
MapHeader_42_Attr:
    .word MapAttr_42_0, MapAttr_42_1, MapAttr_42_2, MapAttr_42_3    ; 8040
    .word MapAttr_42_4, MapAttr_42_5, MapAttr_42_6, MapAttr_42_7    ; 8048
    .word MapAttr_42_8, MapAttr_42_9, MapAttr_42_10, MapAttr_42_11  ; 8050
    .word MapAttr_42_12, MapAttr_42_13, MapAttr_42_14, MapAttr_42_15; 8058
MapHeader_42_ObjPal:
    .word MapCHR_42_0+1424                                          ; 8060
MapHeader_42_BgPal:
    .word MapCHR_42_0+1408                                          ; 8062
MapHeader_42_BgChr:
    .word MapCHR_42_0                                               ; 8064
MapActors_42:
    MAP_ACTOR $00, $03, $00, $00, $0080, $0080, MapCHR_42_0+1440; 8066
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $00F0, MapCHR_42_0+1536; 8070
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $00F0, MapCHR_42_0+1632; 807A
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $00F0, MapCHR_42_0+1728; 8084
    .byte $FF                                                   ; 808E end
MapNT_42_0:
    .incbin "gfx/maps/42_0.nt"              ; 808F-844E (960 bytes)
MapNT_42_1:
    .incbin "gfx/maps/42_1.nt"              ; 844F-880E (960 bytes)
MapNT_42_2:
    .incbin "gfx/maps/42_2.nt"              ; 880F-8BCE (960 bytes)
MapNT_42_3:
    .incbin "gfx/maps/42_3.nt"              ; 8BCF-8F8E (960 bytes)
MapNT_42_4:
    .incbin "gfx/maps/42_4.nt"              ; 8F8F-934E (960 bytes)
MapNT_42_5:
    .incbin "gfx/maps/42_5.nt"              ; 934F-970E (960 bytes)
MapNT_42_6:
    .incbin "gfx/maps/42_6.nt"              ; 970F-9ACE (960 bytes)
MapNT_42_7:
    .incbin "gfx/maps/42_7.nt"              ; 9ACF-9E8E (960 bytes)
MapNT_42_8:
    .incbin "gfx/maps/42_8.nt"              ; 9E8F-A24E (960 bytes)
MapNT_42_9:
    .incbin "gfx/maps/42_9.nt"              ; A24F-A60E (960 bytes)
MapNT_42_10:
    .incbin "gfx/maps/42_10.nt"             ; A60F-A9CE (960 bytes)
MapNT_42_11:
    .incbin "gfx/maps/42_11.nt"             ; A9CF-AD8E (960 bytes)
MapNT_42_12:
    .incbin "gfx/maps/42_12.nt"             ; AD8F-B14E (960 bytes)
MapNT_42_13:
    .incbin "gfx/maps/42_13.nt"             ; B14F-B50E (960 bytes)
MapNT_42_14:
    .incbin "gfx/maps/42_14.nt"             ; B50F-B8CE (960 bytes)
MapNT_42_15:
    .incbin "gfx/maps/42_15.nt"             ; B8CF-BC8E (960 bytes)
MapAttr_42_0:
    .incbin "gfx/maps/42_0.atr"             ; BC8F-BCCE (64 bytes)
MapAttr_42_1:
    .incbin "gfx/maps/42_1.atr"             ; BCCF-BD0E (64 bytes)
MapAttr_42_2:
    .incbin "gfx/maps/42_2.atr"             ; BD0F-BD4E (64 bytes)
MapAttr_42_3:
    .incbin "gfx/maps/42_3.atr"             ; BD4F-BD8E (64 bytes)
MapAttr_42_4:
    .incbin "gfx/maps/42_4.atr"             ; BD8F-BDCE (64 bytes)
MapAttr_42_5:
    .incbin "gfx/maps/42_5.atr"             ; BDCF-BE0E (64 bytes)
MapAttr_42_6:
    .incbin "gfx/maps/42_6.atr"             ; BE0F-BE4E (64 bytes)
MapAttr_42_7:
    .incbin "gfx/maps/42_7.atr"             ; BE4F-BE8E (64 bytes)
MapAttr_42_8:
    .incbin "gfx/maps/42_8.atr"             ; BE8F-BECE (64 bytes)
MapAttr_42_9:
    .incbin "gfx/maps/42_9.atr"             ; BECF-BF0E (64 bytes)
MapAttr_42_10:
    .incbin "gfx/maps/42_10.atr"            ; BF0F-BF4E (64 bytes)
MapAttr_42_11:
    .incbin "gfx/maps/42_11.atr"            ; BF4F-BF8E (64 bytes)
MapAttr_42_12:
    .incbin "gfx/maps/42_12.atr"            ; BF8F-BFCE (64 bytes)
MapAttr_42_13:
    .incbin "gfx/maps/42_13.atr"            ; BFCF-C00E (64 bytes)
MapAttr_42_14:
    .incbin "gfx/maps/42_14.atr"            ; C00F-C04E (64 bytes)
MapAttr_42_15:
    .incbin "gfx/maps/42_15.atr"            ; C04F-C08E (64 bytes)
MapCHR_42_0:
    .incbin "gfx/maps/bg_21_C08F.chr"       ; C08F-C7AE (1824 bytes)
MapColl_42:
    .incbin "data/collision/42.col"         ; C7AF-CF2E (1920 bytes)
MapHeader_45:
    .byte $02,$03,$00,$00,$00,$01,$00,$00,<(MapColl_45),>(MapColl_45),<(MapActors_45),>(MapActors_45),<(Map_obj_21_EB3A),>(Map_obj_21_EB3A); CF2F map 45 header: 2x3 screens, 1 palettes/CHR sets, collision EF3A, actors CF5B, CHR EB3A
MapHeader_45_NT:
    .word MapNT_45_0, MapNT_45_1, MapNT_45_2, MapNT_45_3            ; CF3D
    .word MapNT_45_4, MapNT_45_5                                    ; CF45
MapHeader_45_Attr:
    .word MapAttr_45_0, MapAttr_45_1, MapAttr_45_2, MapAttr_45_3    ; CF49
    .word MapAttr_45_4, MapAttr_45_5                                ; CF51
MapHeader_45_ObjPal:
    .word Map_obj_21_EB3A+720                                                 ; CF55
MapHeader_45_BgPal:
    .word Map_obj_21_EB3A+704                                                 ; CF57
MapHeader_45_BgChr:
    .word MapCHR_45_0                                               ; CF59
MapActors_45:
    MAP_ACTOR $00, $03, $00, $00, $0080, $0080, Map_obj_21_EB3A+736; CF5B
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $00F0, Map_obj_21_EB3A+832; CF65
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $00F0, Map_obj_21_EB3A+928; CF6F
    .byte $FF                                                   ; CF79 end
MapNT_45_0:
    .incbin "gfx/maps/45_0.nt"              ; CF7A-D339 (960 bytes)
MapNT_45_1:
    .incbin "gfx/maps/45_1.nt"              ; D33A-D6F9 (960 bytes)
MapNT_45_2:
    .incbin "gfx/maps/45_2.nt"              ; D6FA-DAB9 (960 bytes)
MapNT_45_3:
    .incbin "gfx/maps/45_3.nt"              ; DABA-DE79 (960 bytes)
MapNT_45_4:
    .incbin "gfx/maps/45_4.nt"              ; DE7A-E239 (960 bytes)
MapNT_45_5:
    .incbin "gfx/maps/45_5.nt"              ; E23A-E5F9 (960 bytes)
MapAttr_45_0:
    .incbin "gfx/maps/45_0.atr"             ; E5FA-E639 (64 bytes)
MapAttr_45_1:
    .incbin "gfx/maps/45_1.atr"             ; E63A-E679 (64 bytes)
MapAttr_45_2:
    .incbin "gfx/maps/45_2.atr"             ; E67A-E6B9 (64 bytes)
MapAttr_45_3:
    .incbin "gfx/maps/45_3.atr"             ; E6BA-E6F9 (64 bytes)
MapAttr_45_4:
    .incbin "gfx/maps/45_4.atr"             ; E6FA-E739 (64 bytes)
MapAttr_45_5:
    .incbin "gfx/maps/45_5.atr"             ; E73A-E779 (64 bytes)
MapCHR_45_0:
    .incbin "gfx/maps/bg_21_E77A.chr"       ; E77A-EB39 (960 bytes)
Map_obj_21_EB3A:
    .incbin "gfx/maps/obj_21_EB3A.chr"      ; EB3A-EF39 (1024 bytes)
MapColl_45:
    .incbin "data/collision/45.col"         ; EF3A-F209 (720 bytes)
MapHeader_4D:
    .byte $01,$01,$00,$00,$00,$01,$00,$00,<(MapColl_4D),>(MapColl_4D),<(MapActors_4D),>(MapActors_4D),<(Map_obj_21_F651),>(Map_obj_21_F651); F20A map 4D header: 1x1 screens, 1 palettes/CHR sets, collision FB31, actors F222, CHR F651
MapHeader_4D_NT:
    .word MapNT_4D_0                                                ; F218
MapHeader_4D_Attr:
    .word MapNT_4D_0+960                                            ; F21A
MapHeader_4D_ObjPal:
    .word Map_obj_21_F671+912                                                 ; F21C
MapHeader_4D_BgPal:
    .word Map_obj_21_F671+896                                                 ; F21E
MapHeader_4D_BgChr:
    .word MapCHR_4D_0                                               ; F220
MapActors_4D:
    MAP_ACTOR $00, $03, $00, $00, $0080, $0080, Map_obj_21_F671+928; F222
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $00F0, Map_obj_21_F671+1024; F22C
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $00F0, Map_obj_21_F671+1120; F236
    .byte $FF                                                   ; F240 end
MapNT_4D_0:
    .incbin "gfx/maps/4D_0.nam"             ; F241-F640 (1024 bytes)
MapCHR_4D_0:
    .incbin "gfx/maps/bg_21_F641.chr"       ; F641-F650 (16 bytes)
Map_obj_21_F651:
    .incbin "gfx/maps/obj_21_F651.chr"      ; F651-F670 (32 bytes)
Map_obj_21_F671:
    .incbin "gfx/maps/obj_21_F671.chr"      ; F671-FB30 (1216 bytes)
MapColl_4D:
    .incbin "data/collision/4D.col"         ; FB31-FBA8 (120 bytes)
MapHeaders_03:
    .word MapCHR_86_0, MapCHR_86_1                                  ; FBA9
MapCHR_86_0:
    .incbin "gfx/maps/bg_21_FBAD.chr"       ; FBAD-FCCC (288 bytes)
MapCHR_86_1:
    .incbin "gfx/maps/bg_21_FCCD.chr"       ; FCCD-FFAC (736 bytes)
    .byte $AE,$4A,$04                                               ; FFAD

; ---- fixed from $FFB0 on (segment BANK21_FIXED, placed by src/ff7.cfg): reset code, boot stub, vectors
.segment "BANK21_FIXED"

    .byte $EA,$04,$EA,$0E,$EE,$EE,$EE,$0E,$EE,$EE,$EE,$0E,$E0,$00,$00,$00; FFB0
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
