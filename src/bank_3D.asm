; Bank 3D  (file offset $1E8010)
; first written by tools/make_src.py (code/data split by tools/trace_code.py, data layouts by tools/src_data.py);
; edited by hand since. Address comments are where a line was in the original ROM
.include "ram.inc"
.segment "BANK3D"

WorldNT06:
    .word World_nt_C0, World_nt_C1, World_nt_C2, World_nt_C3                                ; 8000
    .word World_nt_C4, World_nt_C5, World_nt_C6, World_nt_C7                                ; 8008
    .word World_nt_C8, World_nt_C9, World_nt_CA, World_nt_CB                                ; 8010
    .word World_nt_CC, World_nt_CD, World_nt_CE, World_nt_CF                                ; 8018
    .word World_nt_D0, World_nt_D1, World_nt_D2, World_nt_D3                                ; 8020
    .word World_nt_D4, World_nt_D5, World_nt_D6, World_nt_D7                                ; 8028
    .word World_nt_D8, World_nt_D9, World_nt_DA, World_nt_DB                                ; 8030
    .word World_nt_DC, World_nt_DD, World_nt_DE, World_nt_DF                                ; 8038
World_nt_C0:
    .incbin "gfx/world/nt_C0.nt"            ; 8040-83FF (960 bytes)
World_nt_C1:
    .incbin "gfx/world/nt_C1.nt"            ; 8400-87BF (960 bytes)
World_nt_C2:
    .incbin "gfx/world/nt_C2.nt"            ; 87C0-8B7F (960 bytes)
World_nt_C3:
    .incbin "gfx/world/nt_C3.nt"            ; 8B80-8F3F (960 bytes)
World_nt_C4:
    .incbin "gfx/world/nt_C4.nt"            ; 8F40-92FF (960 bytes)
World_nt_C5:
    .incbin "gfx/world/nt_C5.nt"            ; 9300-96BF (960 bytes)
World_nt_C6:
    .incbin "gfx/world/nt_C6.nt"            ; 96C0-9A7F (960 bytes)
World_nt_C7:
    .incbin "gfx/world/nt_C7.nt"            ; 9A80-9E3F (960 bytes)
World_nt_C8:
    .incbin "gfx/world/nt_C8.nt"            ; 9E40-A1FF (960 bytes)
World_nt_C9:
    .incbin "gfx/world/nt_C9.nt"            ; A200-A5BF (960 bytes)
World_nt_CA:
    .incbin "gfx/world/nt_CA.nt"            ; A5C0-A97F (960 bytes)
World_nt_CB:
    .incbin "gfx/world/nt_CB.nt"            ; A980-AD3F (960 bytes)
World_nt_CC:
    .incbin "gfx/world/nt_CC.nt"            ; AD40-B0FF (960 bytes)
World_nt_CD:
    .incbin "gfx/world/nt_CD.nt"            ; B100-B4BF (960 bytes)
World_nt_CE:
    .incbin "gfx/world/nt_CE.nt"            ; B4C0-B87F (960 bytes)
World_nt_CF:
    .incbin "gfx/world/nt_CF.nt"            ; B880-BC3F (960 bytes)
World_nt_D0:
    .incbin "gfx/world/nt_D0.nt"            ; BC40-BFFF (960 bytes)
World_nt_D1:
    .incbin "gfx/world/nt_D1.nt"            ; C000-C3BF (960 bytes)
World_nt_D2:
    .incbin "gfx/world/nt_D2.nt"            ; C3C0-C77F (960 bytes)
World_nt_D3:
    .incbin "gfx/world/nt_D3.nt"            ; C780-CB3F (960 bytes)
World_nt_D4:
    .incbin "gfx/world/nt_D4.nt"            ; CB40-CEFF (960 bytes)
World_nt_D5:
    .incbin "gfx/world/nt_D5.nt"            ; CF00-D2BF (960 bytes)
World_nt_D6:
    .incbin "gfx/world/nt_D6.nt"            ; D2C0-D67F (960 bytes)
World_nt_D7:
    .incbin "gfx/world/nt_D7.nt"            ; D680-DA3F (960 bytes)
World_nt_D8:
    .incbin "gfx/world/nt_D8.nt"            ; DA40-DDFF (960 bytes)
World_nt_D9:
    .incbin "gfx/world/nt_D9.nt"            ; DE00-E1BF (960 bytes)
World_nt_DA:
    .incbin "gfx/world/nt_DA.nt"            ; E1C0-E57F (960 bytes)
World_nt_DB:
    .incbin "gfx/world/nt_DB.nt"            ; E580-E93F (960 bytes)
World_nt_DC:
    .incbin "gfx/world/nt_DC.nt"            ; E940-ECFF (960 bytes)
World_nt_DD:
    .incbin "gfx/world/nt_DD.nt"            ; ED00-F0BF (960 bytes)
World_nt_DE:
    .incbin "gfx/world/nt_DE.nt"            ; F0C0-F47F (960 bytes)
World_nt_DF:
    .incbin "gfx/world/nt_DF.nt"            ; F480-F83F (960 bytes)
    .byte $FF,$40,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00; F840
; free space: $F850-$FFAF (1888 bytes of $00, the linker fills up to the fixed tail)

; ---- fixed from $FFB0 on (segment BANK3D_FIXED, placed by src/ff7.cfg): reset code, boot stub, vectors
.segment "BANK3D_FIXED"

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
