; Bank 24  (file offset $120010)
; first written by tools/make_src.py (code/data split by tools/trace_code.py, data layouts by tools/src_data.py);
; edited by hand since. Address comments are where a line was in the original ROM
.include "ram.inc"
.include "macros.inc"
.segment "BANK24"

MapHeaders:
    .word MapHeader_4F, MapHeader_50, MapHeader_51, MapHeader_52    ; 8000
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$40,$40                   ; 8008
MapHeader_4F:
    .byte $02,$02,$00,$00,$00,$01,$00,$00,<(MapColl_4F),>(MapColl_4F),<(MapActors_4F),>(MapActors_4F),<(Map_obj_24_939F),>(Map_obj_24_939F); 8012 map 4F header: 2x2 screens, 1 palettes/CHR sets, collision 9BC7, actors 8036, CHR 939F
MapHeader_4F_NT:
    .word MapNT_4F_0, MapNT_4F_1, MapNT_4F_2, MapNT_4F_3            ; 8020
MapHeader_4F_Attr:
    .word MapAttr_4F_0, MapAttr_4F_1, MapAttr_4F_2, MapAttr_4F_3    ; 8028
MapHeader_4F_ObjPal:
    .word Map_obj_24_939F+1568                                                ; 8030
MapHeader_4F_BgPal:
    .word Map_obj_24_939F+1552                                                ; 8032
MapHeader_4F_BgChr:
    .word MapCHR_4F_0                                               ; 8034
MapActors_4F:
    MAP_ACTOR $00, $03, $00, $00, $0080, $0080, Map_obj_24_939F+1584; 8036
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $0000, Map_obj_24_939F+1680; 8040
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $0000, Map_obj_24_939F+1776; 804A
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $0000, Map_obj_24_939F+1872; 8054
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $0000, Map_obj_24_939F+1968; 805E
    MAP_ACTOR $04, $01, $00, $00, $0FF0, $0000, Map_obj_24_939F+2064; 8068
    MAP_ACTOR $03, $01, $00, $00, $0FF0, $0000, Map_obj_24_939F+2072; 8072
    MAP_ACTOR $04, $01, $00, $00, $0FF0, $0000, Map_obj_24_939F+2064; 807C
    MAP_ACTOR $04, $01, $00, $00, $0FF0, $0000, Map_obj_24_939F+2064; 8086
    MAP_ACTOR $04, $01, $00, $00, $0FF0, $0000, Map_obj_24_939F+2064; 8090
    MAP_ACTOR $04, $01, $00, $00, $0FF0, $0000, Map_obj_24_939F+2064; 809A
    MAP_ACTOR $04, $01, $00, $00, $0FF0, $0000, Map_obj_24_939F+2064; 80A4
    .byte $FF                                                   ; 80AE end
MapNT_4F_0:
    .incbin "gfx/maps/4F_0.nt"              ; 80AF-846E (960 bytes)
MapNT_4F_1:
    .incbin "gfx/maps/4F_1.nt"              ; 846F-882E (960 bytes)
MapNT_4F_2:
    .incbin "gfx/maps/4F_2.nt"              ; 882F-8BEE (960 bytes)
MapNT_4F_3:
    .incbin "gfx/maps/4F_3.nt"              ; 8BEF-8FAE (960 bytes)
MapAttr_4F_0:
    .incbin "gfx/maps/4F_0.atr"             ; 8FAF-8FEE (64 bytes)
MapAttr_4F_1:
    .incbin "gfx/maps/4F_1.atr"             ; 8FEF-902E (64 bytes)
MapAttr_4F_2:
    .incbin "gfx/maps/4F_2.atr"             ; 902F-906E (64 bytes)
MapAttr_4F_3:
    .incbin "gfx/maps/4F_3.atr"             ; 906F-90AE (64 bytes)
MapCHR_4F_0:
    .incbin "gfx/maps/bg_24_90AF.chr"       ; 90AF-939E (752 bytes)
Map_obj_24_939F:
    .incbin "gfx/maps/obj_24_939F.chr"      ; 939F-9BBE (2080 bytes)
    .byte $5A,$01,$5B,$01,$5F,$01,$60,$01                           ; 9BBF
MapColl_4F:
    .incbin "data/collision/4F.col"         ; 9BC7-9DA6 (480 bytes)
MapHeader_50:
    .byte $02,$02,$00,$00,$00,$01,$00,$00,<(MapColl_50),>(MapColl_50),<(MapActors_50),>(MapActors_50),<(Map_obj_24_B1E6),>(Map_obj_24_B1E6); 9DA7 map 50 header: 2x2 screens, 1 palettes/CHR sets, collision B366, actors 9DCB, CHR B1E6
MapHeader_50_NT:
    .word MapNT_50_0, MapNT_50_1, MapNT_50_2, MapNT_50_3            ; 9DB5
MapHeader_50_Attr:
    .word MapAttr_50_0, MapAttr_50_1, MapAttr_50_2, MapAttr_50_3    ; 9DBD
MapHeader_50_ObjPal:
    .word Map_obj_24_B1E6+272                                                 ; 9DC5
MapHeader_50_BgPal:
    .word Map_obj_24_B1E6+256                                                 ; 9DC7
MapHeader_50_BgChr:
    .word MapCHR_50_0                                               ; 9DC9
MapActors_50:
    MAP_ACTOR $00, $03, $00, $00, $0080, $0080, Map_obj_24_B1E6+288; 9DCB
    .byte $FF                                                   ; 9DD5 end
MapNT_50_0:
    .incbin "gfx/maps/50_0.nt"              ; 9DD6-A195 (960 bytes)
MapNT_50_1:
    .incbin "gfx/maps/50_1.nt"              ; A196-A555 (960 bytes)
MapNT_50_2:
    .incbin "gfx/maps/50_2.nt"              ; A556-A915 (960 bytes)
MapNT_50_3:
    .incbin "gfx/maps/50_3.nt"              ; A916-ACD5 (960 bytes)
MapAttr_50_0:
    .incbin "gfx/maps/50_0.atr"             ; ACD6-AD15 (64 bytes)
MapAttr_50_1:
    .incbin "gfx/maps/50_1.atr"             ; AD16-AD55 (64 bytes)
MapAttr_50_2:
    .incbin "gfx/maps/50_2.atr"             ; AD56-AD95 (64 bytes)
MapAttr_50_3:
    .incbin "gfx/maps/50_3.atr"             ; AD96-ADD5 (64 bytes)
MapCHR_50_0:
    .incbin "gfx/maps/bg_24_ADD6.chr"       ; ADD6-B1E5 (1040 bytes)
Map_obj_24_B1E6:
    .incbin "gfx/maps/obj_24_B1E6.chr"      ; B1E6-B365 (384 bytes)
MapColl_50:
    .incbin "data/collision/50.col"         ; B366-B545 (480 bytes)
MapHeader_51:
    .byte $04,$01,$00,$00,$00,$01,$00,$00,<(MapColl_51),>(MapColl_51),<(MapActors_51),>(MapActors_51),<(Map_obj_24_C985),>(Map_obj_24_C985); B546 map 51 header: 4x1 screens, 1 palettes/CHR sets, collision CB05, actors B56A, CHR C985
MapHeader_51_NT:
    .word MapNT_51_0, MapNT_51_1, MapNT_51_2, MapNT_51_3            ; B554
MapHeader_51_Attr:
    .word MapAttr_51_0, MapAttr_51_1, MapAttr_51_2, MapAttr_51_3    ; B55C
MapHeader_51_ObjPal:
    .word Map_obj_24_C985+272                                                 ; B564
MapHeader_51_BgPal:
    .word Map_obj_24_C985+256                                                 ; B566
MapHeader_51_BgChr:
    .word MapCHR_51_0                                               ; B568
MapActors_51:
    MAP_ACTOR $00, $03, $00, $00, $0080, $0080, Map_obj_24_C985+288; B56A
    .byte $FF                                                   ; B574 end
MapNT_51_0:
    .incbin "gfx/maps/51_0.nt"              ; B575-B934 (960 bytes)
MapNT_51_1:
    .incbin "gfx/maps/51_1.nt"              ; B935-BCF4 (960 bytes)
MapNT_51_2:
    .incbin "gfx/maps/51_2.nt"              ; BCF5-C0B4 (960 bytes)
MapNT_51_3:
    .incbin "gfx/maps/51_3.nt"              ; C0B5-C474 (960 bytes)
MapAttr_51_0:
    .incbin "gfx/maps/51_0.atr"             ; C475-C4B4 (64 bytes)
MapAttr_51_1:
    .incbin "gfx/maps/51_1.atr"             ; C4B5-C4F4 (64 bytes)
MapAttr_51_2:
    .incbin "gfx/maps/51_2.atr"             ; C4F5-C534 (64 bytes)
MapAttr_51_3:
    .incbin "gfx/maps/51_3.atr"             ; C535-C574 (64 bytes)
    .res 1040, $00                                                  ; C575
Map_obj_24_C985:
    .incbin "gfx/maps/obj_24_C985.chr"      ; C985-CB04 (384 bytes)
MapColl_51:
    .incbin "data/collision/51.col"         ; CB05-CCE4 (480 bytes)
MapHeader_52:
    .byte $04,$01,$00,$00,$00,$01,$00,$00,<(MapColl_52),>(MapColl_52),<(MapActors_52),>(MapActors_52),<(Map_obj_24_E124),>(Map_obj_24_E124); CCE5 map 52 header: 4x1 screens, 1 palettes/CHR sets, collision E2A4, actors CD09, CHR E124
MapHeader_52_NT:
    .word MapNT_52_0, MapNT_52_1, MapNT_52_2, MapNT_52_3            ; CCF3
MapHeader_52_Attr:
    .word MapAttr_52_0, MapAttr_52_1, MapAttr_52_2, MapAttr_52_3    ; CCFB
MapHeader_52_ObjPal:
    .word Map_obj_24_E124+272                                                 ; CD03
MapHeader_52_BgPal:
    .word Map_obj_24_E124+256                                                 ; CD05
MapHeader_52_BgChr:
    .word MapCHR_52_0                                               ; CD07
MapActors_52:
    MAP_ACTOR $00, $03, $00, $00, $0080, $0080, Map_obj_24_E124+288; CD09
    .byte $FF                                                   ; CD13 end
MapNT_52_0:
    .incbin "gfx/maps/52_0.nt"              ; CD14-D0D3 (960 bytes)
MapNT_52_1:
    .incbin "gfx/maps/52_1.nt"              ; D0D4-D493 (960 bytes)
MapNT_52_2:
    .incbin "gfx/maps/52_2.nt"              ; D494-D853 (960 bytes)
MapNT_52_3:
    .incbin "gfx/maps/52_3.nt"              ; D854-DC13 (960 bytes)
MapAttr_52_0:
    .incbin "gfx/maps/52_0.atr"             ; DC14-DC53 (64 bytes)
MapAttr_52_1:
    .incbin "gfx/maps/52_1.atr"             ; DC54-DC93 (64 bytes)
MapAttr_52_2:
    .incbin "gfx/maps/52_2.atr"             ; DC94-DCD3 (64 bytes)
MapAttr_52_3:
    .incbin "gfx/maps/52_3.atr"             ; DCD4-DD13 (64 bytes)
MapCHR_52_0:
    .incbin "gfx/maps/bg_24_DD14.chr"       ; DD14-E123 (1040 bytes)
Map_obj_24_E124:
    .incbin "gfx/maps/obj_24_E124.chr"      ; E124-E2A3 (384 bytes)
MapColl_52:
    .res 198, $00                                                   ; E2A4
    .byte $01,$11,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00; E36A
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$01,$11,$11,$11,$11,$11; E37A
    .byte $11,$11,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00; E38A
    .byte $00,$11,$11,$10,$00,$00,$00,$00,$00,$00,$11,$11,$11,$11,$11,$11; E39A
    .res 26, $11                                                    ; E3AA
    .byte $01,$11,$11,$11,$11,$11,$11,$11,$10,$33,$33,$33,$33,$33,$33,$00; E3C4
    .byte $01,$11,$11,$11,$11,$11,$11,$11,$00,$00,$00,$00,$00,$00,$00,$00; E3D4
    .byte $01,$11,$11,$00,$00,$00,$11,$11,$00,$00,$00,$00,$00,$00,$00,$00; E3E4
    .byte $00,$00,$01,$11,$11,$11,$11,$11,$00,$00,$00,$00,$00,$00,$00,$00; E3F4
    .res 18, $00                                                    ; E404
    .byte $01,$10,$00,$00,$10,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00; E416
    .res 26, $00                                                    ; E426
MapCHR_51_0:
    .incbin "gfx/maps/bg_24_E440.chr"       ; E440-F43F (4096 bytes)
; free space: $F440-$FFAF (2928 bytes of $00, the linker fills up to the fixed tail)

; ---- fixed from $FFB0 on (segment BANK24_FIXED, placed by src/ff7.cfg): reset code, boot stub, vectors
.segment "BANK24_FIXED"

    .res 16, $FF                                                    ; FFB0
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
