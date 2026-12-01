; Bank 3A  (file offset $1D0010)
; first written by tools/make_src.py (code/data split by tools/trace_code.py, data layouts by tools/src_data.py);
; edited by hand since. Address comments are where a line was in the original ROM
.include "ram.inc"
.segment "BANK3A"

WorldNT03:
    .word World_nt_60, World_nt_61, World_nt_62, World_nt_63                                ; 8000
    .word World_nt_64, World_nt_65, World_nt_66, World_nt_67                                ; 8008
    .word World_nt_68, World_nt_69, World_nt_6A, World_nt_6B                                ; 8010
    .word World_nt_6C, World_nt_6D, World_nt_6E, World_nt_6F                                ; 8018
    .word World_nt_70, World_nt_71, World_nt_72, World_nt_73                                ; 8020
    .word World_nt_74, World_nt_75, World_nt_76, World_nt_77                                ; 8028
    .word World_nt_78, World_nt_79, World_nt_7A, World_nt_7B                                ; 8030
    .word World_nt_7C, World_nt_7D, World_nt_7E, World_nt_7F                                ; 8038
World_nt_60:
    .incbin "gfx/world/nt_60.nt"            ; 8040-83FF (960 bytes)
World_nt_61:
    .incbin "gfx/world/nt_61.nt"            ; 8400-87BF (960 bytes)
World_nt_62:
    .incbin "gfx/world/nt_62.nt"            ; 87C0-8B7F (960 bytes)
World_nt_63:
    .incbin "gfx/world/nt_63.nt"            ; 8B80-8F3F (960 bytes)
World_nt_64:
    .incbin "gfx/world/nt_64.nt"            ; 8F40-92FF (960 bytes)
World_nt_65:
    .incbin "gfx/world/nt_65.nt"            ; 9300-96BF (960 bytes)
World_nt_66:
    .incbin "gfx/world/nt_66.nt"            ; 96C0-9A7F (960 bytes)
World_nt_67:
    .incbin "gfx/world/nt_67.nt"            ; 9A80-9E3F (960 bytes)
World_nt_68:
    .incbin "gfx/world/nt_68.nt"            ; 9E40-A1FF (960 bytes)
World_nt_69:
    .incbin "gfx/world/nt_69.nt"            ; A200-A5BF (960 bytes)
World_nt_6A:
    .incbin "gfx/world/nt_6A.nt"            ; A5C0-A97F (960 bytes)
World_nt_6B:
    .incbin "gfx/world/nt_6B.nt"            ; A980-AD3F (960 bytes)
World_nt_6C:
    .incbin "gfx/world/nt_6C.nt"            ; AD40-B0FF (960 bytes)
World_nt_6D:
    .incbin "gfx/world/nt_6D.nt"            ; B100-B4BF (960 bytes)
World_nt_6E:
    .incbin "gfx/world/nt_6E.nt"            ; B4C0-B87F (960 bytes)
World_nt_6F:
    .incbin "gfx/world/nt_6F.nt"            ; B880-BC3F (960 bytes)
World_nt_70:
    .incbin "gfx/world/nt_70.nt"            ; BC40-BFFF (960 bytes)
World_nt_71:
    .incbin "gfx/world/nt_71.nt"            ; C000-C3BF (960 bytes)
World_nt_72:
    .incbin "gfx/world/nt_72.nt"            ; C3C0-C77F (960 bytes)
World_nt_73:
    .incbin "gfx/world/nt_73.nt"            ; C780-CB3F (960 bytes)
World_nt_74:
    .incbin "gfx/world/nt_74.nt"            ; CB40-CEFF (960 bytes)
World_nt_75:
    .incbin "gfx/world/nt_75.nt"            ; CF00-D2BF (960 bytes)
World_nt_76:
    .incbin "gfx/world/nt_76.nt"            ; D2C0-D67F (960 bytes)
World_nt_77:
    .incbin "gfx/world/nt_77.nt"            ; D680-DA3F (960 bytes)
World_nt_78:
    .incbin "gfx/world/nt_78.nt"            ; DA40-DDFF (960 bytes)
World_nt_79:
    .incbin "gfx/world/nt_79.nt"            ; DE00-E1BF (960 bytes)
World_nt_7A:
    .incbin "gfx/world/nt_7A.nt"            ; E1C0-E57F (960 bytes)
World_nt_7B:
    .incbin "gfx/world/nt_7B.nt"            ; E580-E93F (960 bytes)
World_nt_7C:
    .incbin "gfx/world/nt_7C.nt"            ; E940-ECFF (960 bytes)
World_nt_7D:
    .incbin "gfx/world/nt_7D.nt"            ; ED00-F0BF (960 bytes)
World_nt_7E:
    .incbin "gfx/world/nt_7E.nt"            ; F0C0-F47F (960 bytes)
World_nt_7F:
    .incbin "gfx/world/nt_7F.nt"            ; F480-F83F (960 bytes)
    .byte $FF,$40,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00; F840
; free space: $F850-$FFAF (1888 bytes of $00, the linker fills up to the fixed tail)

; ---- fixed from $FFB0 on (segment BANK3A_FIXED, placed by src/ff7.cfg): reset code, boot stub, vectors
.segment "BANK3A_FIXED"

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
