; Bank 2F  (file offset $178010)
; first written by tools/make_src.py (code/data split by tools/trace_code.py, data layouts by tools/src_data.py);
; edited by hand since. Address comments are where a line was in the original ROM
.include "ram.inc"
.include "macros.inc"
.segment "BANK2F"

MapHeaders:
    .word MapHeader_A5, MapHeaders_01, $0000, $0000                         ; 8000
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$40,$40                   ; 8008
MapHeader_A5:
    .byte $01,$01,$00,$00,$00,$01,$00,$00,<(MapColl_A5),>(MapColl_A5),<(MapActors_A5),>(MapActors_A5),<(Map_obj_2F_8479),>(Map_obj_2F_8479); 8012 map A5 header: 1x1 screens, 1 palettes/CHR sets, collision 8959, actors 802A, CHR 8479
MapHeader_A5_NT:
    .word MapNT_A5_0                                                ; 8020
MapHeader_A5_Attr:
    .word MapNT_A5_0+960                                            ; 8022
MapHeader_A5_ObjPal:
    .word Map_obj_2F_8479+944                                                 ; 8024
MapHeader_A5_BgPal:
    .word Map_obj_2F_8479+928                                                 ; 8026
MapHeader_A5_BgChr:
    .word MapCHR_A5_0                                               ; 8028
MapActors_A5:
    MAP_ACTOR $00, $03, $00, $00, $0080, $0080, Map_obj_2F_8479+960; 802A
    MAP_ACTOR $00, $03, $00, $00, $0FF0, $00F0, Map_obj_2F_8479+1056; 8034
    MAP_ACTOR $00, $03, $00, $00, $0090, $0070, Map_obj_2F_8479+1152; 803E
    .byte $FF                                                   ; 8048 end
MapNT_A5_0:
    .incbin "gfx/maps/A5_0.nam"             ; 8049-8448 (1024 bytes)
MapCHR_A5_0:
    .incbin "gfx/maps/bg_2F_8449.chr"       ; 8449-8478 (48 bytes)
Map_obj_2F_8479:
    .incbin "gfx/maps/obj_2F_8479.chr"      ; 8479-8958 (1248 bytes)
MapColl_A5:
    .incbin "data/collision/A5.col"         ; 8959-89D0 (120 bytes)
MapHeaders_01:
    .byte $FF,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00; 89D1
; free space: $89E1-$FFAF (30159 bytes of $00, the linker fills up to the fixed tail)

; ---- fixed from $FFB0 on (segment BANK2F_FIXED, placed by src/ff7.cfg): reset code, boot stub, vectors
.segment "BANK2F_FIXED"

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
