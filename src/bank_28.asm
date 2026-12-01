; Bank 28  (file offset $140010)
; first written by tools/make_src.py (code/data split by tools/trace_code.py, data layouts by tools/src_data.py);
; edited by hand since. Address comments are where a line was in the original ROM
.include "ram.inc"
.include "macros.inc"
.segment "BANK28"

MapHeaders:
    .word MapHeader_67, MapHeaders_01, MapHeader_6B, MapHeaders_03                  ; 8000
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$40,$40                   ; 8008
MapHeader_67:
    .byte $01,$04,$00,$00,$00,$04,$00,$00,<(MapColl_67),>(MapColl_67),<(MapActors_67),>(MapActors_67),<(Map_obj_28_90B3),>(Map_obj_28_90B3); 8012 map 67 header: 1x4 screens, 4 palettes/CHR sets, collision 9BD3, actors 803A, CHR 90B3
MapHeader_67_NT:
    .word MapNT_67_0, MapNT_67_1, MapNT_67_2, MapNT_67_3            ; 8020
MapHeader_67_Attr:
    .word MapAttr_67_0, MapAttr_67_1, MapAttr_67_2, MapAttr_67_3    ; 8028
MapHeader_67_ObjPal:
    .word Map_obj_28_90B3+2128                                                ; 8030
MapHeader_67_BgPal:
    .word Map_obj_28_90B3+2064, Map_obj_28_90B3+2080, Map_obj_28_90B3+2096, Map_obj_28_90B3+2112            ; 8032
MapActors_67:
    MAP_ACTOR $00, $03, $00, $00, $0080, $0080, Map_obj_28_90B3+2144; 803A
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $00F0, Map_obj_28_90B3+2240; 8044
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $00F0, Map_obj_28_90B3+2336; 804E
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $00F0, Map_obj_28_90B3+2432; 8058
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $00F0, Map_obj_28_90B3+2528; 8062
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $00F0, Map_obj_28_90B3+2624; 806C
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $00F0, Map_obj_28_90B3+2720; 8076
    MAP_ACTOR $04, $01, $00, $00, $0040, $0180, Map_obj_28_90B3+2816; 8080
    MAP_ACTOR $03, $01, $00, $00, $0070, $0040, Map_obj_28_90B3+2824; 808A
    MAP_ACTOR $03, $02, $00, $00, $00A0, $0310, Map_obj_28_90B3+2824; 8094
    MAP_ACTOR $03, $03, $00, $00, $0080, $0220, Map_obj_28_90B3+2824; 809E
    MAP_ACTOR $03, $02, $00, $00, $00C0, $0220, Map_obj_28_90B3+2824; 80A8
    .byte $FF                                                   ; 80B2 end
MapNT_67_0:
    .incbin "gfx/maps/67_0.nt"              ; 80B3-8472 (960 bytes)
MapNT_67_1:
    .incbin "gfx/maps/67_1.nt"              ; 8473-8832 (960 bytes)
MapNT_67_2:
    .incbin "gfx/maps/67_2.nt"              ; 8833-8BF2 (960 bytes)
MapNT_67_3:
    .incbin "gfx/maps/67_3.nt"              ; 8BF3-8FB2 (960 bytes)
MapAttr_67_0:
    .incbin "gfx/maps/67_0.atr"             ; 8FB3-8FF2 (64 bytes)
MapAttr_67_1:
    .incbin "gfx/maps/67_1.atr"             ; 8FF3-9032 (64 bytes)
MapAttr_67_2:
    .incbin "gfx/maps/67_2.atr"             ; 9033-9072 (64 bytes)
MapAttr_67_3:
    .incbin "gfx/maps/67_3.atr"             ; 9073-90B2 (64 bytes)
Map_obj_28_90B3:
    .incbin "gfx/maps/obj_28_90B3.chr"      ; 90B3-9BD2 (2848 bytes)
MapColl_67:
    .incbin "data/collision/67.col"         ; 9BD3-9DB2 (480 bytes)
MapHeaders_01:
    .byte $BB,$9D,$8B,$9F,$AB,$A1,$7B,$A4                           ; 9DB3
MapCHR_67_0:
    .incbin "gfx/maps/bg_28_9DBB.chr"       ; 9DBB-9F8A (464 bytes)
MapCHR_67_1:
    .incbin "gfx/maps/bg_28_9F8B.chr"       ; 9F8B-A1AA (544 bytes)
MapCHR_67_2:
    .incbin "gfx/maps/bg_28_A1AB.chr"       ; A1AB-A47A (720 bytes)
MapCHR_67_3:
    .incbin "gfx/maps/bg_28_A47B.chr"       ; A47B-A70A (656 bytes)
MapHeader_6B:
    .byte $01,$03,$00,$00,$00,$03,$00,$00,<(MapColl_6B),>(MapColl_6B),<(MapActors_6B),>(MapActors_6B),<(Map_obj_28_B37E),>(Map_obj_28_B37E); A70B map 6B header: 1x3 screens, 3 palettes/CHR sets, collision BC00, actors A72D, CHR B37E
MapHeader_6B_NT:
    .word MapNT_6B_0, MapNT_6B_1, MapNT_6B_2                        ; A719
MapHeader_6B_Attr:
    .word MapAttr_6B_0, MapAttr_6B_1, MapAttr_6B_2                  ; A71F
MapHeader_6B_ObjPal:
    .word Map_obj_28_B37E+1584                                                ; A725
MapHeader_6B_BgPal:
    .word Map_obj_28_B37E+1536, Map_obj_28_B37E+1552, Map_obj_28_B37E+1568                        ; A727
MapActors_6B:
    MAP_ACTOR $00, $03, $00, $00, $0080, $0080, Map_obj_28_B37E+1600; A72D
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $00F0, Map_obj_28_B37E+1696; A737
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $00F0, Map_obj_28_B37E+1792; A741
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $00F0, Map_obj_28_B37E+1888; A74B
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $00F0, Map_obj_28_B37E+1984; A755
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $00F0, Map_obj_28_B37E+2080; A75F
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $00F0, Map_obj_28_B37E+2080; A769
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $00F0, Map_obj_28_B37E+2080; A773
    .byte $FF                                                   ; A77D end
MapNT_6B_0:
    .incbin "gfx/maps/6B_0.nt"              ; A77E-AB3D (960 bytes)
MapNT_6B_1:
    .incbin "gfx/maps/6B_1.nt"              ; AB3E-AEFD (960 bytes)
MapNT_6B_2:
    .incbin "gfx/maps/6B_2.nt"              ; AEFE-B2BD (960 bytes)
MapAttr_6B_0:
    .incbin "gfx/maps/6B_0.atr"             ; B2BE-B2FD (64 bytes)
MapAttr_6B_1:
    .incbin "gfx/maps/6B_1.atr"             ; B2FE-B33D (64 bytes)
MapAttr_6B_2:
    .incbin "gfx/maps/6B_2.atr"             ; B33E-B37D (64 bytes)
Map_obj_28_B37E:
    .incbin "gfx/maps/obj_28_B37E.chr"      ; B37E-BBFD (2176 bytes)
    .byte $07,$95                                                   ; BBFE
MapColl_6B:
    .incbin "data/collision/6B.col"         ; BC00-BD67 (360 bytes)
MapHeaders_03:
    .word MapCHR_6B_0, MapCHR_6B_1, MapCHR_6B_2                     ; BD68
MapCHR_6B_0:
    .incbin "gfx/maps/bg_28_BD6E.chr"       ; BD6E-C01D (688 bytes)
MapCHR_6B_1:
    .incbin "gfx/maps/bg_28_C01E.chr"       ; C01E-C22D (528 bytes)
MapCHR_6B_2:
    .incbin "gfx/maps/bg_28_C22E.chr"       ; C22E-D22D (4096 bytes)
; free space: $D22E-$FFAF (11650 bytes of $00, the linker fills up to the fixed tail)

; ---- fixed from $FFB0 on (segment BANK28_FIXED, placed by src/ff7.cfg): reset code, boot stub, vectors
.segment "BANK28_FIXED"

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
