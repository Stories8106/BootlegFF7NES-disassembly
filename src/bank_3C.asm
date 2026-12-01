; Bank 3C  (file offset $1E0010)
; first written by tools/make_src.py (code/data split by tools/trace_code.py, data layouts by tools/src_data.py);
; edited by hand since. Address comments are where a line was in the original ROM
.include "ram.inc"
.segment "BANK3C"

WorldNT05:
    .word World_nt_A0, World_nt_A1, World_nt_A2, World_nt_A3                                ; 8000
    .word World_nt_A4, World_nt_A5, World_nt_A6, World_nt_A7                                ; 8008
    .word World_nt_A8, World_nt_A9, World_nt_AA, World_nt_AB                                ; 8010
    .word World_nt_AC, World_nt_AD, World_nt_AE, World_nt_AF                                ; 8018
    .word World_nt_B0, World_nt_B1, World_nt_B2, World_nt_B3                                ; 8020
    .word World_nt_B4, World_nt_B5, World_nt_B6, World_nt_B7                                ; 8028
    .word World_nt_B8, World_nt_B9, World_nt_BA, World_nt_BB                                ; 8030
    .word World_nt_BC, World_nt_BD, World_nt_BE, World_nt_BF                                ; 8038
World_nt_A0:
    .incbin "gfx/world/nt_A0.nt"            ; 8040-83FF (960 bytes)
World_nt_A1:
    .incbin "gfx/world/nt_A1.nt"            ; 8400-87BF (960 bytes)
World_nt_A2:
    .incbin "gfx/world/nt_A2.nt"            ; 87C0-8B7F (960 bytes)
World_nt_A3:
    .incbin "gfx/world/nt_A3.nt"            ; 8B80-8F3F (960 bytes)
World_nt_A4:
    .incbin "gfx/world/nt_A4.nt"            ; 8F40-92FF (960 bytes)
World_nt_A5:
    .incbin "gfx/world/nt_A5.nt"            ; 9300-96BF (960 bytes)
World_nt_A6:
    .incbin "gfx/world/nt_A6.nt"            ; 96C0-9A7F (960 bytes)
World_nt_A7:
    .incbin "gfx/world/nt_A7.nt"            ; 9A80-9E3F (960 bytes)
World_nt_A8:
    .incbin "gfx/world/nt_A8.nt"            ; 9E40-A1FF (960 bytes)
World_nt_A9:
    .incbin "gfx/world/nt_A9.nt"            ; A200-A5BF (960 bytes)
World_nt_AA:
    .incbin "gfx/world/nt_AA.nt"            ; A5C0-A97F (960 bytes)
World_nt_AB:
    .incbin "gfx/world/nt_AB.nt"            ; A980-AD3F (960 bytes)
World_nt_AC:
    .incbin "gfx/world/nt_AC.nt"            ; AD40-B0FF (960 bytes)
World_nt_AD:
    .incbin "gfx/world/nt_AD.nt"            ; B100-B4BF (960 bytes)
World_nt_AE:
    .incbin "gfx/world/nt_AE.nt"            ; B4C0-B87F (960 bytes)
World_nt_AF:
    .incbin "gfx/world/nt_AF.nt"            ; B880-BC3F (960 bytes)
World_nt_B0:
    .incbin "gfx/world/nt_B0.nt"            ; BC40-BFFF (960 bytes)
World_nt_B1:
    .incbin "gfx/world/nt_B1.nt"            ; C000-C3BF (960 bytes)
World_nt_B2:
    .incbin "gfx/world/nt_B2.nt"            ; C3C0-C77F (960 bytes)
World_nt_B3:
    .incbin "gfx/world/nt_B3.nt"            ; C780-CB3F (960 bytes)
World_nt_B4:
    .incbin "gfx/world/nt_B4.nt"            ; CB40-CEFF (960 bytes)
World_nt_B5:
    .incbin "gfx/world/nt_B5.nt"            ; CF00-D2BF (960 bytes)
World_nt_B6:
    .incbin "gfx/world/nt_B6.nt"            ; D2C0-D67F (960 bytes)
World_nt_B7:
    .incbin "gfx/world/nt_B7.nt"            ; D680-DA3F (960 bytes)
World_nt_B8:
    .incbin "gfx/world/nt_B8.nt"            ; DA40-DDFF (960 bytes)
World_nt_B9:
    .incbin "gfx/world/nt_B9.nt"            ; DE00-E1BF (960 bytes)
World_nt_BA:
    .incbin "gfx/world/nt_BA.nt"            ; E1C0-E57F (960 bytes)
World_nt_BB:
    .incbin "gfx/world/nt_BB.nt"            ; E580-E93F (960 bytes)
World_nt_BC:
    .incbin "gfx/world/nt_BC.nt"            ; E940-ECFF (960 bytes)
World_nt_BD:
    .incbin "gfx/world/nt_BD.nt"            ; ED00-F0BF (960 bytes)
World_nt_BE:
    .incbin "gfx/world/nt_BE.nt"            ; F0C0-F47F (960 bytes)
World_nt_BF:
    .incbin "gfx/world/nt_BF.nt"            ; F480-F83F (960 bytes)
    .byte $FF,$40,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00; F840
; free space: $F850-$FFAF (1888 bytes of $00, the linker fills up to the fixed tail)

; ---- fixed from $FFB0 on (segment BANK3C_FIXED, placed by src/ff7.cfg): reset code, boot stub, vectors
.segment "BANK3C_FIXED"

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
