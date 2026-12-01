; Bank 38  (file offset $1C0010)
; first written by tools/make_src.py (code/data split by tools/trace_code.py, data layouts by tools/src_data.py);
; edited by hand since. Address comments are where a line was in the original ROM
.include "ram.inc"
.segment "BANK38"

WorldNT01:
    .word World_nt_20, World_nt_21, World_nt_22, World_nt_23                                ; 8000
    .word World_nt_24, World_nt_25, World_nt_26, World_nt_27                                ; 8008
    .word World_nt_28, World_nt_29, World_nt_2A, World_nt_2B                                ; 8010
    .word World_nt_2C, World_nt_2D, World_nt_2E, World_nt_2F                                ; 8018
    .word World_nt_30, World_nt_31, World_nt_32, World_nt_33                                ; 8020
    .word World_nt_34, World_nt_35, World_nt_36, World_nt_37                                ; 8028
    .word World_nt_38, World_nt_39, World_nt_3A, World_nt_3B                                ; 8030
    .word World_nt_3C, World_nt_3D, World_nt_3E, World_nt_3F                                ; 8038
World_nt_20:
    .incbin "gfx/world/nt_20.nt"            ; 8040-83FF (960 bytes)
World_nt_21:
    .incbin "gfx/world/nt_21.nt"            ; 8400-87BF (960 bytes)
World_nt_22:
    .incbin "gfx/world/nt_22.nt"            ; 87C0-8B7F (960 bytes)
World_nt_23:
    .incbin "gfx/world/nt_23.nt"            ; 8B80-8F3F (960 bytes)
World_nt_24:
    .incbin "gfx/world/nt_24.nt"            ; 8F40-92FF (960 bytes)
World_nt_25:
    .incbin "gfx/world/nt_25.nt"            ; 9300-96BF (960 bytes)
World_nt_26:
    .incbin "gfx/world/nt_26.nt"            ; 96C0-9A7F (960 bytes)
World_nt_27:
    .incbin "gfx/world/nt_27.nt"            ; 9A80-9E3F (960 bytes)
World_nt_28:
    .incbin "gfx/world/nt_28.nt"            ; 9E40-A1FF (960 bytes)
World_nt_29:
    .incbin "gfx/world/nt_29.nt"            ; A200-A5BF (960 bytes)
World_nt_2A:
    .incbin "gfx/world/nt_2A.nt"            ; A5C0-A97F (960 bytes)
World_nt_2B:
    .incbin "gfx/world/nt_2B.nt"            ; A980-AD3F (960 bytes)
World_nt_2C:
    .incbin "gfx/world/nt_2C.nt"            ; AD40-B0FF (960 bytes)
World_nt_2D:
    .incbin "gfx/world/nt_2D.nt"            ; B100-B4BF (960 bytes)
World_nt_2E:
    .incbin "gfx/world/nt_2E.nt"            ; B4C0-B87F (960 bytes)
World_nt_2F:
    .incbin "gfx/world/nt_2F.nt"            ; B880-BC3F (960 bytes)
World_nt_30:
    .incbin "gfx/world/nt_30.nt"            ; BC40-BFFF (960 bytes)
World_nt_31:
    .incbin "gfx/world/nt_31.nt"            ; C000-C3BF (960 bytes)
World_nt_32:
    .incbin "gfx/world/nt_32.nt"            ; C3C0-C77F (960 bytes)
World_nt_33:
    .incbin "gfx/world/nt_33.nt"            ; C780-CB3F (960 bytes)
World_nt_34:
    .incbin "gfx/world/nt_34.nt"            ; CB40-CEFF (960 bytes)
World_nt_35:
    .incbin "gfx/world/nt_35.nt"            ; CF00-D2BF (960 bytes)
World_nt_36:
    .incbin "gfx/world/nt_36.nt"            ; D2C0-D67F (960 bytes)
World_nt_37:
    .incbin "gfx/world/nt_37.nt"            ; D680-DA3F (960 bytes)
World_nt_38:
    .incbin "gfx/world/nt_38.nt"            ; DA40-DDFF (960 bytes)
World_nt_39:
    .incbin "gfx/world/nt_39.nt"            ; DE00-E1BF (960 bytes)
World_nt_3A:
    .incbin "gfx/world/nt_3A.nt"            ; E1C0-E57F (960 bytes)
World_nt_3B:
    .incbin "gfx/world/nt_3B.nt"            ; E580-E93F (960 bytes)
World_nt_3C:
    .incbin "gfx/world/nt_3C.nt"            ; E940-ECFF (960 bytes)
World_nt_3D:
    .incbin "gfx/world/nt_3D.nt"            ; ED00-F0BF (960 bytes)
World_nt_3E:
    .incbin "gfx/world/nt_3E.nt"            ; F0C0-F47F (960 bytes)
World_nt_3F:
    .incbin "gfx/world/nt_3F.nt"            ; F480-F83F (960 bytes)
    .byte $FF,$40,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00; F840
; free space: $F850-$FFAF (1888 bytes of $00, the linker fills up to the fixed tail)

; ---- fixed from $FFB0 on (segment BANK38_FIXED, placed by src/ff7.cfg): reset code, boot stub, vectors
.segment "BANK38_FIXED"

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
