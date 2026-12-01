; Bank 1F  (file offset $0F8010)
; first written by tools/make_src.py (code/data split by tools/trace_code.py, data layouts by tools/src_data.py);
; edited by hand since. Address comments are where a line was in the original ROM
.include "ram.inc"
.include "macros.inc"
.segment "BANK1F"

MapHeaders:
    .word MapHeader_3B, MapHeader_3C, MapHeader_3E, MapHeader_43    ; 8000
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$40,$40                   ; 8008
MapHeader_3B:
    .byte $02,$02,$00,$00,$00,$01,$00,$00,<(MapColl_3B),>(MapColl_3B),<(MapActors_3B),>(MapActors_3B),<(Map_obj_1F_95AB),>(Map_obj_1F_95AB); 8012 map 3B header: 2x2 screens, 1 palettes/CHR sets, collision A123, actors 8036, CHR 95AB
MapHeader_3B_NT:
    .word MapNT_3B_0, MapNT_3B_1, MapNT_3B_2, MapNT_3B_3            ; 8020
MapHeader_3B_Attr:
    .word MapAttr_3B_0, MapAttr_3B_1, MapAttr_3B_2, MapAttr_3B_3    ; 8028
MapHeader_3B_ObjPal:
    .word Map_obj_1F_95AB+2240                                                ; 8030
MapHeader_3B_BgPal:
    .word Map_obj_1F_95AB+2224                                                ; 8032
MapHeader_3B_BgChr:
    .word MapCHR_3B_0                                               ; 8034
MapActors_3B:
    MAP_ACTOR $00, $03, $00, $00, $0080, $0080, Map_obj_1F_95AB+2256; 8036
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $00F0, Map_obj_1F_95AB+2352; 8040
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $00F0, Map_obj_1F_95AB+2448; 804A
    MAP_ACTOR $03, $03, $00, $00, $0FF0, $00F0, Map_obj_1F_95AB+2544; 8054
    MAP_ACTOR $03, $03, $00, $00, $0FF0, $00F0, Map_obj_1F_95AB+2576; 805E
    MAP_ACTOR $03, $03, $00, $00, $0FF0, $00F0, Map_obj_1F_95AB+2608; 8068
    MAP_ACTOR $00, $06, $00, $00, $00F0, $0160, Map_obj_1F_95AB+2640; 8072
    MAP_ACTOR $00, $09, $00, $00, $0040, $01C0, Map_obj_1F_95AB+2736; 807C
    MAP_ACTOR $00, $06, $00, $00, $0170, $0140, Map_obj_1F_95AB+2832; 8086
    MAP_ACTOR $04, $01, $00, $00, $0FF0, $01E0, Map_obj_1F_95AB+2928; 8090
    .byte $FF                                                   ; 809A end
MapNT_3B_0:
    .incbin "gfx/maps/3B_0.nt"              ; 809B-845A (960 bytes)
MapNT_3B_1:
    .incbin "gfx/maps/3B_1.nt"              ; 845B-881A (960 bytes)
MapNT_3B_2:
    .incbin "gfx/maps/3B_2.nt"              ; 881B-8BDA (960 bytes)
MapNT_3B_3:
    .incbin "gfx/maps/3B_3.nt"              ; 8BDB-8F9A (960 bytes)
MapAttr_3B_0:
    .incbin "gfx/maps/3B_0.atr"             ; 8F9B-8FDA (64 bytes)
MapAttr_3B_1:
    .incbin "gfx/maps/3B_1.atr"             ; 8FDB-901A (64 bytes)
MapAttr_3B_2:
    .incbin "gfx/maps/3B_2.atr"             ; 901B-905A (64 bytes)
MapAttr_3B_3:
    .incbin "gfx/maps/3B_3.atr"             ; 905B-909A (64 bytes)
MapCHR_3B_0:
    .incbin "gfx/maps/bg_1F_909B.chr"       ; 909B-95AA (1296 bytes)
Map_obj_1F_95AB:
    .incbin "gfx/maps/obj_1F_95AB.chr"      ; 95AB-A11A (2928 bytes)
    .byte $82,$01,$82,$41,$89,$02,$8A,$02                           ; A11B
MapColl_3B:
    .incbin "data/collision/3B.col"         ; A123-A302 (480 bytes)
MapHeader_3C:
    .byte $02,$03,$00,$00,$00,$01,$00,$00,<(MapColl_3C),>(MapColl_3C),<(MapActors_3C),>(MapActors_3C),<(Map_obj_1F_BEEE),>(Map_obj_1F_BEEE); A303 map 3C header: 2x3 screens, 1 palettes/CHR sets, collision C2DE, actors A32F, CHR BEEE
MapHeader_3C_NT:
    .word MapNT_3C_0, MapNT_3C_1, MapNT_3C_2, MapNT_3C_3            ; A311
    .word MapNT_3C_4, MapNT_3C_5                                    ; A319
MapHeader_3C_Attr:
    .word MapAttr_3C_0, MapAttr_3C_1, MapAttr_3C_2, MapAttr_3C_3    ; A31D
    .word MapAttr_3C_4, MapAttr_3C_5                                ; A325
MapHeader_3C_ObjPal:
    .word Map_obj_1F_BEEE+704                                                 ; A329
MapHeader_3C_BgPal:
    .word Map_obj_1F_BEEE+688                                                 ; A32B
MapHeader_3C_BgChr:
    .word MapCHR_3C_0                                               ; A32D
MapActors_3C:
    MAP_ACTOR $00, $03, $00, $00, $0080, $0080, Map_obj_1F_BEEE+720; A32F
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $00F0, Map_obj_1F_BEEE+816; A339
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $00F0, Map_obj_1F_BEEE+912; A343
    .byte $FF                                                   ; A34D end
MapNT_3C_0:
    .incbin "gfx/maps/3C_0.nt"              ; A34E-A70D (960 bytes)
MapNT_3C_1:
    .incbin "gfx/maps/3C_1.nt"              ; A70E-AACD (960 bytes)
MapNT_3C_2:
    .incbin "gfx/maps/3C_2.nt"              ; AACE-AE8D (960 bytes)
MapNT_3C_3:
    .incbin "gfx/maps/3C_3.nt"              ; AE8E-B24D (960 bytes)
MapNT_3C_4:
    .incbin "gfx/maps/3C_4.nt"              ; B24E-B60D (960 bytes)
MapNT_3C_5:
    .incbin "gfx/maps/3C_5.nt"              ; B60E-B9CD (960 bytes)
MapAttr_3C_0:
    .incbin "gfx/maps/3C_0.atr"             ; B9CE-BA0D (64 bytes)
MapAttr_3C_1:
    .incbin "gfx/maps/3C_1.atr"             ; BA0E-BA4D (64 bytes)
MapAttr_3C_2:
    .incbin "gfx/maps/3C_2.atr"             ; BA4E-BA8D (64 bytes)
MapAttr_3C_3:
    .incbin "gfx/maps/3C_3.atr"             ; BA8E-BACD (64 bytes)
MapAttr_3C_4:
    .incbin "gfx/maps/3C_4.atr"             ; BACE-BB0D (64 bytes)
MapAttr_3C_5:
    .incbin "gfx/maps/3C_5.atr"             ; BB0E-BB4D (64 bytes)
MapCHR_3C_0:
    .incbin "gfx/maps/bg_1F_BB4E.chr"       ; BB4E-BEED (928 bytes)
Map_obj_1F_BEEE:
    .incbin "gfx/maps/obj_1F_BEEE.chr"      ; BEEE-C2DD (1008 bytes)
MapColl_3C:
    .incbin "data/collision/3C.col"         ; C2DE-C5AD (720 bytes)
MapHeader_3E:
    .byte $02,$02,$00,$00,$00,$01,$00,$00,<(MapColl_3E),>(MapColl_3E),<(MapActors_3E),>(MapActors_3E),<(Map_obj_1F_DC03),>(Map_obj_1F_DC03); C5AE map 3E header: 2x2 screens, 1 palettes/CHR sets, collision E633, actors C5D2, CHR DC03
MapHeader_3E_NT:
    .word MapNT_3E_0, MapNT_3E_1, MapNT_3E_2, MapNT_3E_3            ; C5BC
MapHeader_3E_Attr:
    .word MapAttr_3E_0, MapAttr_3E_1, MapAttr_3E_2, MapAttr_3E_3    ; C5C4
MapHeader_3E_ObjPal:
    .word Map_obj_1F_DC03+1920                                                ; C5CC
MapHeader_3E_BgPal:
    .word Map_obj_1F_DC03+1904                                                ; C5CE
MapHeader_3E_BgChr:
    .word MapCHR_3E_0                                               ; C5D0
MapActors_3E:
    MAP_ACTOR $00, $03, $00, $00, $0080, $0080, Map_obj_1F_DC03+1936; C5D2
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $00F0, Map_obj_1F_DC03+2032; C5DC
    MAP_ACTOR $00, $06, $00, $00, $FF60, $00F0, Map_obj_1F_DC03+2128; C5E6
    MAP_ACTOR $00, $03, $22, $00, $0160, $00A0, Map_obj_1F_DC03+2224; C5F0
    MAP_ACTOR $00, $06, $00, $00, $0070, $0070, Map_obj_1F_DC03+2320; C5FA
    MAP_ACTOR $00, $09, $00, $00, $0FF0, $0150, Map_obj_1F_DC03+2416; C604
    MAP_ACTOR $00, $09, $00, $00, $0FF0, $0150, Map_obj_1F_DC03+2512; C60E
    MAP_ACTOR $00, $06, $33, $00, $0190, $0170, Map_obj_1F_DC03+2224; C618
    .byte $FF                                                   ; C622 end
MapNT_3E_0:
    .incbin "gfx/maps/3E_0.nt"              ; C623-C9E2 (960 bytes)
MapNT_3E_1:
    .incbin "gfx/maps/3E_1.nt"              ; C9E3-CDA2 (960 bytes)
MapNT_3E_2:
    .incbin "gfx/maps/3E_2.nt"              ; CDA3-D162 (960 bytes)
MapNT_3E_3:
    .incbin "gfx/maps/3E_3.nt"              ; D163-D522 (960 bytes)
MapAttr_3E_0:
    .incbin "gfx/maps/3E_0.atr"             ; D523-D562 (64 bytes)
MapAttr_3E_1:
    .incbin "gfx/maps/3E_1.atr"             ; D563-D5A2 (64 bytes)
MapAttr_3E_2:
    .incbin "gfx/maps/3E_2.atr"             ; D5A3-D5E2 (64 bytes)
MapAttr_3E_3:
    .incbin "gfx/maps/3E_3.atr"             ; D5E3-D622 (64 bytes)
MapCHR_3E_0:
    .incbin "gfx/maps/bg_1F_D623.chr"       ; D623-DC02 (1504 bytes)
Map_obj_1F_DC03:
    .incbin "gfx/maps/obj_1F_DC03.chr"      ; DC03-E632 (2608 bytes)
MapColl_3E:
    .incbin "data/collision/3E.col"         ; E633-E812 (480 bytes)
MapHeader_43:
    .byte $02,$01,$00,$00,$00,$01,$00,$00,<(MapColl_43),>(MapColl_43),<(MapActors_43),>(MapActors_43),<(Map_obj_1F_F5A0),>(Map_obj_1F_F5A0); E813 map 43 header: 2x1 screens, 1 palettes/CHR sets, collision FA60, actors E82F, CHR F5A0
MapHeader_43_NT:
    .word MapNT_43_0, MapNT_43_1                                    ; E821
MapHeader_43_Attr:
    .word MapAttr_43_0, MapAttr_43_1                                ; E825
MapHeader_43_ObjPal:
    .word Map_obj_1F_F5A0+912                                                 ; E829
MapHeader_43_BgPal:
    .word Map_obj_1F_F5A0+896                                                 ; E82B
MapHeader_43_BgChr:
    .word MapCHR_43_0                                               ; E82D
MapActors_43:
    MAP_ACTOR $00, $03, $00, $00, $0080, $0080, Map_obj_1F_F5A0+928; E82F
    MAP_ACTOR $00, $06, $00, $00, $0040, $0080, Map_obj_1F_F5A0+1024; E839
    MAP_ACTOR $00, $03, $00, $00, $0130, $0030, Map_obj_1F_F5A0+1120; E843
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $00F0, Map_obj_1F_F5A0+1120; E84D
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $00F0, Map_obj_1F_F5A0+1120; E857
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $00F0, Map_obj_1F_F5A0+1120; E861
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $00F0, Map_obj_1F_F5A0+1120; E86B
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $00F0, Map_obj_1F_F5A0+1120; E875
    .byte $FF                                                   ; E87F end
MapNT_43_0:
    .incbin "gfx/maps/43_0.nt"              ; E880-EC3F (960 bytes)
MapNT_43_1:
    .incbin "gfx/maps/43_1.nt"              ; EC40-EFFF (960 bytes)
MapAttr_43_0:
    .incbin "gfx/maps/43_0.atr"             ; F000-F03F (64 bytes)
MapAttr_43_1:
    .incbin "gfx/maps/43_1.atr"             ; F040-F07F (64 bytes)
MapCHR_43_0:
    .incbin "gfx/maps/bg_1F_F080.chr"       ; F080-F59F (1312 bytes)
Map_obj_1F_F5A0:
    .incbin "gfx/maps/obj_1F_F5A0.chr"      ; F5A0-FA5F (1216 bytes)
MapColl_43:
    .incbin "data/collision/43.col"         ; FA60-FB4F (240 bytes)
; free space: $FB50-$FFAF (1120 bytes of $00, the linker fills up to the fixed tail)

; ---- fixed from $FFB0 on (segment BANK1F_FIXED, placed by src/ff7.cfg): reset code, boot stub, vectors
.segment "BANK1F_FIXED"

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
