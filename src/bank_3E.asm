; Bank 3E  (file offset $1F0010)
; first written by tools/make_src.py (code/data split by tools/trace_code.py, data layouts by tools/src_data.py);
; edited by hand since. Address comments are where a line was in the original ROM
.include "ram.inc"
.segment "BANK3E"

WorldNT07:
    .word World_nt_E0, World_nt_E1, World_nt_E2, World_nt_E3                                ; 8000
    .word World_nt_E4, World_nt_E5, World_nt_E6, World_nt_E7                                ; 8008
    .word World_nt_E8, World_nt_E9, World_nt_EA, World_nt_EB                                ; 8010
    .word World_nt_EC, World_nt_ED, World_nt_EE, World_nt_EF                                ; 8018
    .word World_nt_F0, World_nt_F1, World_nt_F2, World_nt_F3                                ; 8020
    .word World_nt_F4, World_nt_F5, World_nt_F6, World_nt_F7                                ; 8028
    .word World_nt_F8, World_nt_F9, World_nt_FA, World_nt_FB                                ; 8030
    .word World_nt_FC, World_nt_FD, World_nt_FE, World_nt_FF                                ; 8038
World_nt_E0:
    .incbin "gfx/world/nt_E0.nt"            ; 8040-83FF (960 bytes)
World_nt_E1:
    .incbin "gfx/world/nt_E1.nt"            ; 8400-87BF (960 bytes)
World_nt_E2:
    .incbin "gfx/world/nt_E2.nt"            ; 87C0-8B7F (960 bytes)
World_nt_E3:
    .incbin "gfx/world/nt_E3.nt"            ; 8B80-8F3F (960 bytes)
World_nt_E4:
    .incbin "gfx/world/nt_E4.nt"            ; 8F40-92FF (960 bytes)
World_nt_E5:
    .incbin "gfx/world/nt_E5.nt"            ; 9300-96BF (960 bytes)
World_nt_E6:
    .incbin "gfx/world/nt_E6.nt"            ; 96C0-9A7F (960 bytes)
World_nt_E7:
    .incbin "gfx/world/nt_E7.nt"            ; 9A80-9E3F (960 bytes)
World_nt_E8:
    .incbin "gfx/world/nt_E8.nt"            ; 9E40-A1FF (960 bytes)
World_nt_E9:
    .incbin "gfx/world/nt_E9.nt"            ; A200-A5BF (960 bytes)
World_nt_EA:
    .incbin "gfx/world/nt_EA.nt"            ; A5C0-A97F (960 bytes)
World_nt_EB:
    .incbin "gfx/world/nt_EB.nt"            ; A980-AD3F (960 bytes)
World_nt_EC:
    .incbin "gfx/world/nt_EC.nt"            ; AD40-B0FF (960 bytes)
World_nt_ED:
    .incbin "gfx/world/nt_ED.nt"            ; B100-B4BF (960 bytes)
World_nt_EE:
    .incbin "gfx/world/nt_EE.nt"            ; B4C0-B87F (960 bytes)
World_nt_EF:
    .incbin "gfx/world/nt_EF.nt"            ; B880-BC3F (960 bytes)
World_nt_F0:
    .incbin "gfx/world/nt_F0.nt"            ; BC40-BFFF (960 bytes)
World_nt_F1:
    .incbin "gfx/world/nt_F1.nt"            ; C000-C3BF (960 bytes)
World_nt_F2:
    .incbin "gfx/world/nt_F2.nt"            ; C3C0-C77F (960 bytes)
World_nt_F3:
    .incbin "gfx/world/nt_F3.nt"            ; C780-CB3F (960 bytes)
World_nt_F4:
    .incbin "gfx/world/nt_F4.nt"            ; CB40-CEFF (960 bytes)
World_nt_F5:
    .incbin "gfx/world/nt_F5.nt"            ; CF00-D2BF (960 bytes)
World_nt_F6:
    .incbin "gfx/world/nt_F6.nt"            ; D2C0-D67F (960 bytes)
World_nt_F7:
    .incbin "gfx/world/nt_F7.nt"            ; D680-DA3F (960 bytes)
World_nt_F8:
    .incbin "gfx/world/nt_F8.nt"            ; DA40-DDFF (960 bytes)
World_nt_F9:
    .incbin "gfx/world/nt_F9.nt"            ; DE00-E1BF (960 bytes)
World_nt_FA:
    .incbin "gfx/world/nt_FA.nt"            ; E1C0-E57F (960 bytes)
World_nt_FB:
    .incbin "gfx/world/nt_FB.nt"            ; E580-E93F (960 bytes)
World_nt_FC:
    .incbin "gfx/world/nt_FC.nt"            ; E940-ECFF (960 bytes)
World_nt_FD:
    .incbin "gfx/world/nt_FD.nt"            ; ED00-F0BF (960 bytes)
World_nt_FE:
    .incbin "gfx/world/nt_FE.nt"            ; F0C0-F47F (960 bytes)
World_nt_FF:
    .incbin "gfx/world/nt_FF.nt"            ; F480-F83F (960 bytes)
    .byte $FF,$40,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00; F840
; free space: $F850-$FFAF (1888 bytes of $00, the linker fills up to the fixed tail)

; ---- fixed from $FFB0 on (segment BANK3E_FIXED, placed by src/ff7.cfg): reset code, boot stub, vectors
.segment "BANK3E_FIXED"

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
