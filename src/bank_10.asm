; Bank 10  (file offset $080010)
; first written by tools/make_src.py (code/data split by tools/trace_code.py, data layouts by tools/src_data.py);
; edited by hand since. Address comments are where a line was in the original ROM
.include "ram.inc"
.include "macros.inc"
.segment "BANK10"

MapHeaders:
    .word MapHeader_01, MapHeader_02, MapHeader_03, MapHeader_04    ; 8000
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$40,$40                   ; 8008
MapHeader_01:
    .byte $01,$02,$01,$00,$00,$01,$00,$00,<(MapColl_01),>(MapColl_01),<(MapActors_01),>(MapActors_01),<(Map_obj_10_8BF5),>(Map_obj_10_8BF5); 8012 map 01 header: 1x2 screens, 1 palettes/CHR sets, collision 9645, actors 802E, CHR 8BF5
MapHeader_01_NT:
    .word MapNT_01_0, MapNT_01_1                                    ; 8020
MapHeader_01_Attr:
    .word MapAttr_01_0, MapAttr_01_1                                ; 8024
MapHeader_01_ObjPal:
    .word Map_obj_10_8BF5+1856                                                ; 8028
MapHeader_01_BgPal:
    .word Map_obj_10_8BF5+1840                                                ; 802A
MapHeader_01_BgChr:
    .word MapCHR_01_0                                               ; 802C
MapActors_01:
    MAP_ACTOR $00, $03, $00, $00, $0080, $0080, Map_obj_10_8BF5+1872; 802E
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $00F0, Map_obj_10_8BF5+1968; 8038
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $00F0, Map_obj_10_8BF5+2064; 8042
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $00F0, Map_obj_10_8BF5+2160; 804C
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $00F0, Map_obj_10_8BF5+2256; 8056
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $00F0, Map_obj_10_8BF5+2352; 8060
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $00F0, Map_obj_10_8BF5+2064; 806A
    .byte $FF                                                   ; 8074 end
MapNT_01_0:
    .incbin "gfx/maps/01_0.nt"              ; 8075-8434 (960 bytes)
MapNT_01_1:
    .incbin "gfx/maps/01_1.nt"              ; 8435-87F4 (960 bytes)
MapAttr_01_0:
    .incbin "gfx/maps/01_0.atr"             ; 87F5-8834 (64 bytes)
MapAttr_01_1:
    .incbin "gfx/maps/01_1.atr"             ; 8835-8874 (64 bytes)
MapCHR_01_0:
    .incbin "gfx/maps/bg_10_8875.chr"       ; 8875-8BF4 (896 bytes)
Map_obj_10_8BF5:
    .incbin "gfx/maps/obj_10_8BF5.chr"      ; 8BF5-9644 (2640 bytes)
MapColl_01:
    .incbin "data/collision/01.col"         ; 9645-9734 (240 bytes)
MapHeader_02:
    .byte $01,$03,$00,$00,$00,$01,$00,$00,<(MapColl_02),>(MapColl_02),<(MapActors_02),>(MapActors_02),<(Map_obj_10_A698),>(Map_obj_10_A698); 9735 map 02 header: 1x3 screens, 1 palettes/CHR sets, collision AE58, actors 9755, CHR A698
MapHeader_02_NT:
    .word MapNT_02_0, MapNT_02_1, MapNT_02_2                        ; 9743
MapHeader_02_Attr:
    .word MapAttr_02_0, MapAttr_02_1, MapAttr_02_2                  ; 9749
MapHeader_02_ObjPal:
    .word Map_obj_10_A698+1488                                                ; 974F
MapHeader_02_BgPal:
    .word Map_obj_10_A698+1472                                                ; 9751
MapHeader_02_BgChr:
    .word MapCHR_02_0                                               ; 9753
MapActors_02:
    MAP_ACTOR $00, $03, $00, $00, $0080, $0080, Map_obj_10_A698+1504; 9755
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $00F0, Map_obj_10_A698+1600; 975F
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $00F0, Map_obj_10_A698+1696; 9769
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $00F0, Map_obj_10_A698+1792; 9773
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $00F0, Map_obj_10_A698+1888; 977D
    .byte $FF                                                   ; 9787 end
MapNT_02_0:
    .incbin "gfx/maps/02_0.nt"              ; 9788-9B47 (960 bytes)
MapNT_02_1:
    .incbin "gfx/maps/02_1.nt"              ; 9B48-9F07 (960 bytes)
MapNT_02_2:
    .incbin "gfx/maps/02_2.nt"              ; 9F08-A2C7 (960 bytes)
MapAttr_02_0:
    .incbin "gfx/maps/02_0.atr"             ; A2C8-A307 (64 bytes)
MapAttr_02_1:
    .incbin "gfx/maps/02_1.atr"             ; A308-A347 (64 bytes)
MapAttr_02_2:
    .incbin "gfx/maps/02_2.atr"             ; A348-A387 (64 bytes)
MapCHR_02_0:
    .incbin "gfx/maps/bg_10_A388.chr"       ; A388-A697 (784 bytes)
Map_obj_10_A698:
    .incbin "gfx/maps/obj_10_A698.chr"      ; A698-AE57 (1984 bytes)
MapColl_02:
    .incbin "data/collision/02.col"         ; AE58-AFBF (360 bytes)
MapHeader_03:
    .byte $02,$03,$00,$00,$00,$01,$00,$00,<(MapColl_03),>(MapColl_03),<(MapActors_03),>(MapActors_03),<(Map_obj_10_CAEB),>(Map_obj_10_CAEB); AFC0 map 03 header: 2x3 screens, 1 palettes/CHR sets, collision D2E3, actors AFEC, CHR CAEB
MapHeader_03_NT:
    .word MapNT_03_0, MapNT_03_1, MapNT_03_2, MapNT_03_3            ; AFCE
    .word MapNT_03_4, MapNT_03_5                                    ; AFD6
MapHeader_03_Attr:
    .word MapAttr_03_0, MapAttr_03_1, MapAttr_03_2, MapAttr_03_3    ; AFDA
    .word MapAttr_03_4, MapAttr_03_5                                ; AFE2
MapHeader_03_ObjPal:
    .word Map_obj_10_CAEB+1520                                                ; AFE6
MapHeader_03_BgPal:
    .word Map_obj_10_CAEB+1504                                                ; AFE8
MapHeader_03_BgChr:
    .word MapCHR_03_0                                               ; AFEA
MapActors_03:
    MAP_ACTOR $00, $03, $00, $00, $0080, $0080, Map_obj_10_CAEB+1536; AFEC
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $00F0, Map_obj_10_CAEB+1632; AFF6
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $00F0, Map_obj_10_CAEB+1728; B000
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $00F0, Map_obj_10_CAEB+1824; B00A
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $00F0, Map_obj_10_CAEB+1920; B014
    MAP_ACTOR $00, $01, $00, $00, $0060, $00C0, Map_obj_10_CAEB+2016; B01E
    MAP_ACTOR $00, $01, $00, $00, $0070, $00C0, Map_obj_10_CAEB+2016; B028
    MAP_ACTOR $00, $01, $00, $00, $0080, $00C0, Map_obj_10_CAEB+2016; B032
    MAP_ACTOR $00, $01, $00, $00, $0060, $00D0, Map_obj_10_CAEB+2016; B03C
    MAP_ACTOR $00, $01, $00, $00, $0070, $00D0, Map_obj_10_CAEB+2016; B046
    MAP_ACTOR $00, $01, $00, $00, $0080, $00D0, Map_obj_10_CAEB+2016; B050
    .byte $FF                                                   ; B05A end
MapNT_03_0:
    .incbin "gfx/maps/03_0.nt"              ; B05B-B41A (960 bytes)
MapNT_03_1:
    .incbin "gfx/maps/03_1.nt"              ; B41B-B7DA (960 bytes)
MapNT_03_2:
    .incbin "gfx/maps/03_2.nt"              ; B7DB-BB9A (960 bytes)
MapNT_03_3:
    .incbin "gfx/maps/03_3.nt"              ; BB9B-BF5A (960 bytes)
MapNT_03_4:
    .incbin "gfx/maps/03_4.nt"              ; BF5B-C31A (960 bytes)
MapNT_03_5:
    .incbin "gfx/maps/03_5.nt"              ; C31B-C6DA (960 bytes)
MapAttr_03_0:
    .incbin "gfx/maps/03_0.atr"             ; C6DB-C71A (64 bytes)
MapAttr_03_1:
    .incbin "gfx/maps/03_1.atr"             ; C71B-C75A (64 bytes)
MapAttr_03_2:
    .incbin "gfx/maps/03_2.atr"             ; C75B-C79A (64 bytes)
MapAttr_03_3:
    .incbin "gfx/maps/03_3.atr"             ; C79B-C7DA (64 bytes)
MapAttr_03_4:
    .incbin "gfx/maps/03_4.atr"             ; C7DB-C81A (64 bytes)
MapAttr_03_5:
    .incbin "gfx/maps/03_5.atr"             ; C81B-C85A (64 bytes)
MapCHR_03_0:
    .incbin "gfx/maps/bg_10_C85B.chr"       ; C85B-CAEA (656 bytes)
Map_obj_10_CAEB:
    .incbin "gfx/maps/obj_10_CAEB.chr"      ; CAEB-D2DA (2032 bytes)
    .byte $5C,$00,$5C,$00,$5D,$03,$5D,$03                           ; D2DB
MapColl_03:
    .incbin "data/collision/03.col"         ; D2E3-D5B2 (720 bytes)
MapHeader_04:
    .byte $02,$02,$00,$00,$00,$01,$00,$00,<(MapColl_04),>(MapColl_04),<(MapActors_04),>(MapActors_04),<(Map_obj_10_E85E),>(Map_obj_10_E85E); D5B3 map 04 header: 2x2 screens, 1 palettes/CHR sets, collision F0AE, actors D5D7, CHR E85E
MapHeader_04_NT:
    .word MapNT_04_0, MapNT_04_1, MapNT_04_2, MapNT_04_3            ; D5C1
MapHeader_04_Attr:
    .word MapAttr_04_0, MapAttr_04_1, MapAttr_04_2, MapAttr_04_3    ; D5C9
MapHeader_04_ObjPal:
    .word Map_obj_10_E85E+1616                                                ; D5D1
MapHeader_04_BgPal:
    .word Map_obj_10_E85E+1600                                                ; D5D3
MapHeader_04_BgChr:
    .word MapCHR_04_0                                               ; D5D5
MapActors_04:
    MAP_ACTOR $00, $03, $00, $00, $0080, $0080, Map_obj_10_E85E+1632; D5D7
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $00F0, Map_obj_10_E85E+1728; D5E1
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $00F0, Map_obj_10_E85E+1824; D5EB
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $00F0, Map_obj_10_E85E+1920; D5F5
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $00F0, Map_obj_10_E85E+2016; D5FF
    MAP_ACTOR $0F, $01, $01, $00, $0030, $0090, Map_obj_10_E85E+2112; D609
    MAP_ACTOR $0F, $01, $02, $00, $0090, $0180, Map_obj_10_E85E+2112; D613
    .byte $FF                                                   ; D61D end
MapNT_04_0:
    .incbin "gfx/maps/04_0.nt"              ; D61E-D9DD (960 bytes)
MapNT_04_1:
    .incbin "gfx/maps/04_1.nt"              ; D9DE-DD9D (960 bytes)
MapNT_04_2:
    .incbin "gfx/maps/04_2.nt"              ; DD9E-E15D (960 bytes)
MapNT_04_3:
    .incbin "gfx/maps/04_3.nt"              ; E15E-E51D (960 bytes)
MapAttr_04_0:
    .incbin "gfx/maps/04_0.atr"             ; E51E-E55D (64 bytes)
MapAttr_04_1:
    .incbin "gfx/maps/04_1.atr"             ; E55E-E59D (64 bytes)
MapAttr_04_2:
    .incbin "gfx/maps/04_2.atr"             ; E59E-E5DD (64 bytes)
MapAttr_04_3:
    .incbin "gfx/maps/04_3.atr"             ; E5DE-E61D (64 bytes)
MapCHR_04_0:
    .incbin "gfx/maps/bg_10_E61E.chr"       ; E61E-E85D (576 bytes)
Map_obj_10_E85E:
    .incbin "gfx/maps/obj_10_E85E.chr"      ; E85E-F0AD (2128 bytes)
MapColl_04:
    .incbin "data/collision/04.col"         ; F0AE-F28D (480 bytes)
; free space: $F28E-$FFAF (3362 bytes of $00, the linker fills up to the fixed tail)

; ---- fixed from $FFB0 on (segment BANK10_FIXED, placed by src/ff7.cfg): reset code, boot stub, vectors
.segment "BANK10_FIXED"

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
