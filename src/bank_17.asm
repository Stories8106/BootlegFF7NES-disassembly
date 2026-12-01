; Bank 17  (file offset $0B8010)
; first written by tools/make_src.py (code/data split by tools/trace_code.py, data layouts by tools/src_data.py);
; edited by hand since. Address comments are where a line was in the original ROM
.include "ram.inc"
.include "macros.inc"
.segment "BANK17"

MapHeaders:
    .word MapHeader_1B, MapHeader_1D, MapHeader_1E, MapHeader_1F    ; 8000
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$40,$40                   ; 8008
MapHeader_1B:
    .byte $01,$01,$00,$00,$00,$01,$00,$00,<(MapColl_1B),>(MapColl_1B),<(MapActors_1B),>(MapActors_1B),<(Map_obj_17_8675),>(Map_obj_17_8675); 8012 map 1B header: 1x1 screens, 1 palettes/CHR sets, collision 8FA5, actors 802A, CHR 8675
MapHeader_1B_NT:
    .word MapNT_1B_0                                                ; 8020
MapHeader_1B_Attr:
    .word MapNT_1B_0+960                                            ; 8022
MapHeader_1B_ObjPal:
    .word Map_obj_17_8675+1664                                                ; 8024
MapHeader_1B_BgPal:
    .word Map_obj_17_8675+1648                                                ; 8026
MapHeader_1B_BgChr:
    .word MapCHR_1B_0                                               ; 8028
MapActors_1B:
    MAP_ACTOR $00, $03, $00, $00, $0080, $0080, Map_obj_17_8675+1680; 802A
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $00F0, Map_obj_17_8675+1776; 8034
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $00F0, Map_obj_17_8675+1872; 803E
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $00F0, Map_obj_17_8675+1968; 8048
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $00F0, Map_obj_17_8675+2064; 8052
    MAP_ACTOR $00, $03, $00, $00, $0040, $0050, Map_obj_17_8675+2160; 805C
    MAP_ACTOR $00, $0C, $00, $00, $0080, $0050, Map_obj_17_8675+2160; 8066
    MAP_ACTOR $00, $03, $00, $00, $0050, $0060, Map_obj_17_8675+2256; 8070
    MAP_ACTOR $00, $0C, $00, $00, $0070, $0060, Map_obj_17_8675+2256; 807A
    .byte $FF                                                   ; 8084 end
MapNT_1B_0:
    .incbin "gfx/maps/1B_0.nam"             ; 8085-8484 (1024 bytes)
MapCHR_1B_0:
    .incbin "gfx/maps/bg_17_8485.chr"       ; 8485-8674 (496 bytes)
Map_obj_17_8675:
    .incbin "gfx/maps/obj_17_8675.chr"      ; 8675-8FA4 (2352 bytes)
MapColl_1B:
    .incbin "data/collision/1B.col"         ; 8FA5-901C (120 bytes)
MapHeader_1D:
    .byte $01,$03,$00,$00,$00,$01,$00,$00,<(MapColl_1D),>(MapColl_1D),<(MapActors_1D),>(MapActors_1D),<(Map_obj_17_9F94),>(Map_obj_17_9F94); 901D map 1D header: 1x3 screens, 1 palettes/CHR sets, collision A854, actors 903D, CHR 9F94
MapHeader_1D_NT:
    .word MapNT_1D_0, MapNT_1D_1, MapNT_1D_2                        ; 902B
MapHeader_1D_Attr:
    .word MapAttr_1D_0, MapAttr_1D_1, MapAttr_1D_2                  ; 9031
MapHeader_1D_ObjPal:
    .word Map_obj_17_9F94+1648                                                ; 9037
MapHeader_1D_BgPal:
    .word Map_obj_17_9F94+1632                                                ; 9039
MapHeader_1D_BgChr:
    .word MapCHR_1D_0                                               ; 903B
MapActors_1D:
    MAP_ACTOR $00, $03, $00, $00, $0080, $0080, Map_obj_17_9F94+1664; 903D
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $00F0, Map_obj_17_9F94+1760; 9047
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $00F0, Map_obj_17_9F94+1856; 9051
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $00F0, Map_obj_17_9F94+1952; 905B
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $00F0, Map_obj_17_9F94+2048; 9065
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $00F0, Map_obj_17_9F94+2144; 906F
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $00F0, Map_obj_17_9F94+2144; 9079
    .byte $FF                                                   ; 9083 end
MapNT_1D_0:
    .incbin "gfx/maps/1D_0.nt"              ; 9084-9443 (960 bytes)
MapNT_1D_1:
    .incbin "gfx/maps/1D_1.nt"              ; 9444-9803 (960 bytes)
MapNT_1D_2:
    .incbin "gfx/maps/1D_2.nt"              ; 9804-9BC3 (960 bytes)
MapAttr_1D_0:
    .incbin "gfx/maps/1D_0.atr"             ; 9BC4-9C03 (64 bytes)
MapAttr_1D_1:
    .incbin "gfx/maps/1D_1.atr"             ; 9C04-9C43 (64 bytes)
MapAttr_1D_2:
    .incbin "gfx/maps/1D_2.atr"             ; 9C44-9C83 (64 bytes)
MapCHR_1D_0:
    .incbin "gfx/maps/bg_17_9C84.chr"       ; 9C84-9F93 (784 bytes)
Map_obj_17_9F94:
    .incbin "gfx/maps/obj_17_9F94.chr"      ; 9F94-A853 (2240 bytes)
MapColl_1D:
    .incbin "data/collision/1D.col"         ; A854-A9BB (360 bytes)
MapHeader_1E:
    .byte $02,$02,$00,$00,$00,$01,$00,$00,<(MapColl_1E),>(MapColl_1E),<(MapActors_1E),>(MapActors_1E),<(Map_obj_17_BCA7),>(Map_obj_17_BCA7); A9BC map 1E header: 2x2 screens, 1 palettes/CHR sets, collision C577, actors A9E0, CHR BCA7
MapHeader_1E_NT:
    .word MapNT_1E_0, MapNT_1E_1, MapNT_1E_2, MapNT_1E_3            ; A9CA
MapHeader_1E_Attr:
    .word MapAttr_1E_0, MapAttr_1E_1, MapAttr_1E_2, MapAttr_1E_3    ; A9D2
MapHeader_1E_ObjPal:
    .word Map_obj_17_BCA7+1664                                                ; A9DA
MapHeader_1E_BgPal:
    .word Map_obj_17_BCA7+1648                                                ; A9DC
MapHeader_1E_BgChr:
    .word MapCHR_1E_0                                               ; A9DE
MapActors_1E:
    MAP_ACTOR $00, $03, $00, $00, $0080, $0080, Map_obj_17_BCA7+1680; A9E0
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $00F0, Map_obj_17_BCA7+1776; A9EA
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $00F0, Map_obj_17_BCA7+1872; A9F4
    MAP_ACTOR $00, $0C, $22, $00, $0090, $0080, Map_obj_17_BCA7+1968; A9FE
    MAP_ACTOR $00, $03, $33, $00, $0180, $00A0, Map_obj_17_BCA7+2064; AA08
    MAP_ACTOR $00, $06, $31, $00, $0070, $0130, Map_obj_17_BCA7+2160; AA12
    MAP_ACTOR $00, $09, $33, $00, $0150, $0130, Map_obj_17_BCA7+2160; AA1C
    .byte $FF                                                   ; AA26 end
MapNT_1E_0:
    .incbin "gfx/maps/1E_0.nt"              ; AA27-ADE6 (960 bytes)
MapNT_1E_1:
    .incbin "gfx/maps/1E_1.nt"              ; ADE7-B1A6 (960 bytes)
MapNT_1E_2:
    .incbin "gfx/maps/1E_2.nt"              ; B1A7-B566 (960 bytes)
MapNT_1E_3:
    .incbin "gfx/maps/1E_3.nt"              ; B567-B926 (960 bytes)
MapAttr_1E_0:
    .incbin "gfx/maps/1E_0.atr"             ; B927-B966 (64 bytes)
MapAttr_1E_1:
    .incbin "gfx/maps/1E_1.atr"             ; B967-B9A6 (64 bytes)
MapAttr_1E_2:
    .incbin "gfx/maps/1E_2.atr"             ; B9A7-B9E6 (64 bytes)
MapAttr_1E_3:
    .incbin "gfx/maps/1E_3.atr"             ; B9E7-BA26 (64 bytes)
MapCHR_1E_0:
    .incbin "gfx/maps/bg_17_BA27.chr"       ; BA27-BCA6 (640 bytes)
Map_obj_17_BCA7:
    .incbin "gfx/maps/obj_17_BCA7.chr"      ; BCA7-C576 (2256 bytes)
MapColl_1E:
    .incbin "data/collision/1E.col"         ; C577-C756 (480 bytes)
MapHeader_1F:
    .byte $02,$02,$00,$00,$00,$01,$00,$00,<(MapColl_1F),>(MapColl_1F),<(MapActors_1F),>(MapActors_1F),<(Map_obj_17_DD52),>(Map_obj_17_DD52); C757 map 1F header: 2x2 screens, 1 palettes/CHR sets, collision E51A, actors C77B, CHR DD52
MapHeader_1F_NT:
    .word MapNT_1F_0, MapNT_1F_1, MapNT_1F_2, MapNT_1F_3            ; C765
MapHeader_1F_Attr:
    .word MapAttr_1F_0, MapAttr_1F_1, MapAttr_1F_2, MapAttr_1F_3    ; C76D
MapHeader_1F_ObjPal:
    .word Map_obj_17_DD52+1488                                                ; C775
MapHeader_1F_BgPal:
    .word Map_obj_17_DD52+1472                                                ; C777
MapHeader_1F_BgChr:
    .word MapCHR_1F_0                                               ; C779
MapActors_1F:
    MAP_ACTOR $00, $03, $00, $00, $0080, $0080, Map_obj_17_DD52+1504; C77B
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $00F0, Map_obj_17_DD52+1600; C785
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $00F0, Map_obj_17_DD52+1696; C78F
    MAP_ACTOR $00, $09, $33, $00, $0040, $00F0, Map_obj_17_DD52+1792; C799
    MAP_ACTOR $00, $03, $00, $00, $0060, $0140, Map_obj_17_DD52+1888; C7A3
    MAP_ACTOR $04, $01, $00, $00, $00B0, $00A0, Map_obj_17_DD52+1984; C7AD
    MAP_ACTOR $04, $01, $00, $00, $00B0, $0140, Map_obj_17_DD52+1984; C7B7
    .byte $FF                                                   ; C7C1 end
MapNT_1F_0:
    .incbin "gfx/maps/1F_0.nt"              ; C7C2-CB81 (960 bytes)
MapNT_1F_1:
    .incbin "gfx/maps/1F_1.nt"              ; CB82-CF41 (960 bytes)
MapNT_1F_2:
    .incbin "gfx/maps/1F_2.nt"              ; CF42-D301 (960 bytes)
MapNT_1F_3:
    .incbin "gfx/maps/1F_3.nt"              ; D302-D6C1 (960 bytes)
MapAttr_1F_0:
    .incbin "gfx/maps/1F_0.atr"             ; D6C2-D701 (64 bytes)
MapAttr_1F_1:
    .incbin "gfx/maps/1F_1.atr"             ; D702-D741 (64 bytes)
MapAttr_1F_2:
    .incbin "gfx/maps/1F_2.atr"             ; D742-D781 (64 bytes)
MapAttr_1F_3:
    .incbin "gfx/maps/1F_3.atr"             ; D782-D7C1 (64 bytes)
MapCHR_1F_0:
    .incbin "gfx/maps/bg_17_D7C2.chr"       ; D7C2-DD51 (1424 bytes)
Map_obj_17_DD52:
    .incbin "gfx/maps/obj_17_DD52.chr"      ; DD52-E511 (1984 bytes)
    .byte $00,$00,$00,$00,$00,$00,$00,$00                           ; E512
MapColl_1F:
    .incbin "data/collision/1F.col"         ; E51A-E6F9 (480 bytes)
; free space: $E6FA-$FFAF (6326 bytes of $00, the linker fills up to the fixed tail)

; ---- fixed from $FFB0 on (segment BANK17_FIXED, placed by src/ff7.cfg): reset code, boot stub, vectors
.segment "BANK17_FIXED"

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
