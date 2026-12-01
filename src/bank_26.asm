; Bank 26  (file offset $130010)
; first written by tools/make_src.py (code/data split by tools/trace_code.py, data layouts by tools/src_data.py);
; edited by hand since. Address comments are where a line was in the original ROM
.include "ram.inc"
.include "macros.inc"
.segment "BANK26"

MapHeaders:
    .word MapHeader_57, MapHeader_58, MapHeader_59, MapHeader_5A    ; 8000
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$40,$40                   ; 8008
MapHeader_57:
    .byte $01,$01,$00,$00,$00,$01,$00,$00,<(MapColl_57),>(MapColl_57),<(MapActors_57),>(MapActors_57),<(Map_obj_26_857D),>(Map_obj_26_857D); 8012 map 57 header: 1x1 screens, 1 palettes/CHR sets, collision 8CCD, actors 802A, CHR 857D
MapHeader_57_NT:
    .word MapNT_57_0                                                ; 8020
MapHeader_57_Attr:
    .word MapNT_57_0+960                                            ; 8022
MapHeader_57_ObjPal:
    .word Map_obj_26_857D+1376                                                ; 8024
MapHeader_57_BgPal:
    .word Map_obj_26_857D+1360                                                ; 8026
MapHeader_57_BgChr:
    .word MapCHR_57_0                                               ; 8028
MapActors_57:
    MAP_ACTOR $00, $03, $00, $00, $0080, $0080, Map_obj_26_857D+1392; 802A
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $00F0, Map_obj_26_857D+1488; 8034
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $00F0, Map_obj_26_857D+1584; 803E
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $00F0, Map_obj_26_857D+1680; 8048
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $00F0, Map_obj_26_857D+1776; 8052
    .byte $FF                                                   ; 805C end
MapNT_57_0:
    .incbin "gfx/maps/57_0.nam"             ; 805D-845C (1024 bytes)
MapCHR_57_0:
    .incbin "gfx/maps/bg_26_845D.chr"       ; 845D-857C (288 bytes)
Map_obj_26_857D:
    .incbin "gfx/maps/obj_26_857D.chr"      ; 857D-8CCC (1872 bytes)
MapColl_57:
    .incbin "data/collision/57.col"         ; 8CCD-8D44 (120 bytes)
MapHeader_58:
    .byte $01,$01,$00,$00,$00,$01,$00,$00,<(MapColl_58),>(MapColl_58),<(MapActors_58),>(MapActors_58),<(Map_obj_26_930C),>(Map_obj_26_930C); 8D45 map 58 header: 1x1 screens, 1 palettes/CHR sets, collision 97EC, actors 8D5D, CHR 930C
MapHeader_58_NT:
    .word MapNT_58_0                                                ; 8D53
MapHeader_58_Attr:
    .word MapNT_58_0+960                                            ; 8D55
MapHeader_58_ObjPal:
    .word Map_obj_26_930C+944                                                 ; 8D57
MapHeader_58_BgPal:
    .word Map_obj_26_930C+928                                                 ; 8D59
MapHeader_58_BgChr:
    .word MapCHR_58_0                                               ; 8D5B
MapActors_58:
    MAP_ACTOR $00, $03, $00, $00, $0080, $0080, Map_obj_26_930C+960; 8D5D
    MAP_ACTOR $00, $0C, $11, $00, $00A0, $0050, Map_obj_26_930C+1056; 8D67
    MAP_ACTOR $00, $06, $11, $00, $0050, $0080, Map_obj_26_930C+1152; 8D71
    .byte $FF                                                   ; 8D7B end
MapNT_58_0:
    .incbin "gfx/maps/58_0.nam"             ; 8D7C-917B (1024 bytes)
MapCHR_58_0:
    .incbin "gfx/maps/bg_26_917C.chr"       ; 917C-930B (400 bytes)
Map_obj_26_930C:
    .incbin "gfx/maps/obj_26_930C.chr"      ; 930C-97EB (1248 bytes)
MapColl_58:
    .incbin "data/collision/58.col"         ; 97EC-9863 (120 bytes)
MapHeader_59:
    .byte $01,$01,$00,$00,$00,$01,$00,$00,<(MapColl_59),>(MapColl_59),<(MapActors_59),>(MapActors_59),<(Map_obj_26_9E7F),>(Map_obj_26_9E7F); 9864 map 59 header: 1x1 screens, 1 palettes/CHR sets, collision A58F, actors 987C, CHR 9E7F
MapHeader_59_NT:
    .word MapNT_59_0                                                ; 9872
MapHeader_59_Attr:
    .word MapNT_59_0+960                                            ; 9874
MapHeader_59_ObjPal:
    .word Map_obj_26_9E7F+1312                                                ; 9876
MapHeader_59_BgPal:
    .word Map_obj_26_9E7F+1296                                                ; 9878
MapHeader_59_BgChr:
    .word MapCHR_59_0                                               ; 987A
MapActors_59:
    MAP_ACTOR $00, $03, $00, $00, $0080, $0080, Map_obj_26_9E7F+1328; 987C
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $00F0, Map_obj_26_9E7F+1424; 9886
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $00F0, Map_obj_26_9E7F+1520; 9890
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $00F0, Map_obj_26_9E7F+1616; 989A
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $00F0, Map_obj_26_9E7F+1712; 98A4
; actor 5 starts here and runs into MapNT_59_0: the nametable's first 9 bytes are the rest of it and its 10th is the list's FF end
    .byte $00                                                   ; 98AE
MapNT_59_0:
    .incbin "gfx/maps/59_0.nam", 0, 7                           ; 98AF actor 5 bytes 1-7
    .word Map_obj_26_9E7F+1424                                  ; 98B6 actor 5 frame data
    .incbin "gfx/maps/59_0.nam", 9                              ; 98B8-9CAE (the list's FF end, then the rest of the nametable)
MapCHR_59_0:
    .incbin "gfx/maps/bg_26_9CAF.chr"       ; 9CAF-9E7E (464 bytes)
Map_obj_26_9E7F:
    .incbin "gfx/maps/obj_26_9E7F.chr"      ; 9E7F-A58E (1808 bytes)
MapColl_59:
    .incbin "data/collision/59.col"         ; A58F-A606 (120 bytes)
MapHeader_5A:
    .byte $01,$01,$00,$00,$00,$01,$00,$00,<(MapColl_5A),>(MapColl_5A),<(MapActors_5A),>(MapActors_5A),<(Map_obj_26_ADF4),>(Map_obj_26_ADF4); A607 map 5A header: 1x1 screens, 1 palettes/CHR sets, collision B134, actors A61F, CHR ADF4
MapHeader_5A_NT:
    .word MapNT_5A_0                                                ; A615
MapHeader_5A_Attr:
    .word MapNT_5A_0+960                                            ; A617
MapHeader_5A_ObjPal:
    .word Map_obj_26_ADF4+624                                                 ; A619
MapHeader_5A_BgPal:
    .word Map_obj_26_ADF4+608                                                 ; A61B
MapHeader_5A_BgChr:
    .word MapCHR_5A_0                                               ; A61D
MapActors_5A:
    MAP_ACTOR $00, $03, $00, $00, $0080, $0080, Map_obj_26_ADF4+640; A61F
    MAP_ACTOR $00, $06, $00, $00, $0080, $0080, Map_obj_26_ADF4+736; A629
    .byte $FF                                                   ; A633 end
MapNT_5A_0:
    .incbin "gfx/maps/5A_0.nam"             ; A634-AA33 (1024 bytes)
MapCHR_5A_0:
    .incbin "gfx/maps/bg_26_AA34.chr"       ; AA34-ADF3 (960 bytes)
Map_obj_26_ADF4:
    .incbin "gfx/maps/obj_26_ADF4.chr"      ; ADF4-B133 (832 bytes)
MapColl_5A:
    .incbin "data/collision/5A.col"         ; B134-B1AB (120 bytes)
; free space: $B1AC-$FFAF (19972 bytes of $00, the linker fills up to the fixed tail)

; ---- fixed from $FFB0 on (segment BANK26_FIXED, placed by src/ff7.cfg): reset code, boot stub, vectors
.segment "BANK26_FIXED"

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
