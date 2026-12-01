; Bank 39  (file offset $1C8010)
; first written by tools/make_src.py (code/data split by tools/trace_code.py, data layouts by tools/src_data.py);
; edited by hand since. Address comments are where a line was in the original ROM
.include "ram.inc"
.segment "BANK39"

WorldNT02:
    .word World_nt_40, World_nt_41, World_nt_42, World_nt_43                                ; 8000
    .word World_nt_44, World_nt_45, World_nt_46, World_nt_47                                ; 8008
    .word World_nt_48, World_nt_49, World_nt_4A, World_nt_4B                                ; 8010
    .word World_nt_4C, World_nt_4D, World_nt_4E, World_nt_4F                                ; 8018
    .word World_nt_50, World_nt_51, World_nt_52, World_nt_53                                ; 8020
    .word World_nt_54, World_nt_55, World_nt_56, World_nt_57                                ; 8028
    .word World_nt_58, World_nt_59, World_nt_5A, World_nt_5B                                ; 8030
    .word World_nt_5C, World_nt_5D, World_nt_5E, World_nt_5F                                ; 8038
World_nt_40:
    .incbin "gfx/world/nt_40.nt"            ; 8040-83FF (960 bytes)
World_nt_41:
    .incbin "gfx/world/nt_41.nt"            ; 8400-87BF (960 bytes)
World_nt_42:
    .incbin "gfx/world/nt_42.nt"            ; 87C0-8B7F (960 bytes)
World_nt_43:
    .incbin "gfx/world/nt_43.nt"            ; 8B80-8F3F (960 bytes)
World_nt_44:
    .incbin "gfx/world/nt_44.nt"            ; 8F40-92FF (960 bytes)
World_nt_45:
    .incbin "gfx/world/nt_45.nt"            ; 9300-96BF (960 bytes)
World_nt_46:
    .incbin "gfx/world/nt_46.nt"            ; 96C0-9A7F (960 bytes)
World_nt_47:
    .incbin "gfx/world/nt_47.nt"            ; 9A80-9E3F (960 bytes)
World_nt_48:
    .incbin "gfx/world/nt_48.nt"            ; 9E40-A1FF (960 bytes)
World_nt_49:
    .incbin "gfx/world/nt_49.nt"            ; A200-A5BF (960 bytes)
World_nt_4A:
    .incbin "gfx/world/nt_4A.nt"            ; A5C0-A97F (960 bytes)
World_nt_4B:
    .incbin "gfx/world/nt_4B.nt"            ; A980-AD3F (960 bytes)
World_nt_4C:
    .incbin "gfx/world/nt_4C.nt"            ; AD40-B0FF (960 bytes)
World_nt_4D:
    .incbin "gfx/world/nt_4D.nt"            ; B100-B4BF (960 bytes)
World_nt_4E:
    .incbin "gfx/world/nt_4E.nt"            ; B4C0-B87F (960 bytes)
World_nt_4F:
    .incbin "gfx/world/nt_4F.nt"            ; B880-BC3F (960 bytes)
World_nt_50:
    .incbin "gfx/world/nt_50.nt"            ; BC40-BFFF (960 bytes)
World_nt_51:
    .incbin "gfx/world/nt_51.nt"            ; C000-C3BF (960 bytes)
World_nt_52:
    .incbin "gfx/world/nt_52.nt"            ; C3C0-C77F (960 bytes)
World_nt_53:
    .incbin "gfx/world/nt_53.nt"            ; C780-CB3F (960 bytes)
World_nt_54:
    .incbin "gfx/world/nt_54.nt"            ; CB40-CEFF (960 bytes)
World_nt_55:
    .incbin "gfx/world/nt_55.nt"            ; CF00-D2BF (960 bytes)
World_nt_56:
    .incbin "gfx/world/nt_56.nt"            ; D2C0-D67F (960 bytes)
World_nt_57:
    .incbin "gfx/world/nt_57.nt"            ; D680-DA3F (960 bytes)
World_nt_58:
    .incbin "gfx/world/nt_58.nt"            ; DA40-DDFF (960 bytes)
World_nt_59:
    .incbin "gfx/world/nt_59.nt"            ; DE00-E1BF (960 bytes)
World_nt_5A:
    .incbin "gfx/world/nt_5A.nt"            ; E1C0-E57F (960 bytes)
World_nt_5B:
    .incbin "gfx/world/nt_5B.nt"            ; E580-E93F (960 bytes)
World_nt_5C:
    .incbin "gfx/world/nt_5C.nt"            ; E940-ECFF (960 bytes)
World_nt_5D:
    .incbin "gfx/world/nt_5D.nt"            ; ED00-F0BF (960 bytes)
World_nt_5E:
    .incbin "gfx/world/nt_5E.nt"            ; F0C0-F47F (960 bytes)
World_nt_5F:
    .incbin "gfx/world/nt_5F.nt"            ; F480-F83F (960 bytes)
    .byte $FF,$40,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00; F840
; free space: $F850-$FFAF (1888 bytes of $00, the linker fills up to the fixed tail)

; ---- fixed from $FFB0 on (segment BANK39_FIXED, placed by src/ff7.cfg): reset code, boot stub, vectors
.segment "BANK39_FIXED"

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
