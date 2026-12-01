; Bank 3B  (file offset $1D8010)
; first written by tools/make_src.py (code/data split by tools/trace_code.py, data layouts by tools/src_data.py);
; edited by hand since. Address comments are where a line was in the original ROM
.include "ram.inc"
.segment "BANK3B"

WorldNT04:
    .word World_nt_80, World_nt_81, World_nt_82, World_nt_83                                ; 8000
    .word World_nt_84, World_nt_85, World_nt_86, World_nt_87                                ; 8008
    .word World_nt_88, World_nt_89, World_nt_8A, World_nt_8B                                ; 8010
    .word World_nt_8C, World_nt_8D, World_nt_8E, World_nt_8F                                ; 8018
    .word World_nt_90, World_nt_91, World_nt_92, World_nt_93                                ; 8020
    .word World_nt_94, World_nt_95, World_nt_96, World_nt_97                                ; 8028
    .word World_nt_98, World_nt_99, World_nt_9A, World_nt_9B                                ; 8030
    .word World_nt_9C, World_nt_9D, World_nt_9E, World_nt_9F                                ; 8038
World_nt_80:
    .incbin "gfx/world/nt_80.nt"            ; 8040-83FF (960 bytes)
World_nt_81:
    .incbin "gfx/world/nt_81.nt"            ; 8400-87BF (960 bytes)
World_nt_82:
    .incbin "gfx/world/nt_82.nt"            ; 87C0-8B7F (960 bytes)
World_nt_83:
    .incbin "gfx/world/nt_83.nt"            ; 8B80-8F3F (960 bytes)
World_nt_84:
    .incbin "gfx/world/nt_84.nt"            ; 8F40-92FF (960 bytes)
World_nt_85:
    .incbin "gfx/world/nt_85.nt"            ; 9300-96BF (960 bytes)
World_nt_86:
    .incbin "gfx/world/nt_86.nt"            ; 96C0-9A7F (960 bytes)
World_nt_87:
    .incbin "gfx/world/nt_87.nt"            ; 9A80-9E3F (960 bytes)
World_nt_88:
    .incbin "gfx/world/nt_88.nt"            ; 9E40-A1FF (960 bytes)
World_nt_89:
    .incbin "gfx/world/nt_89.nt"            ; A200-A5BF (960 bytes)
World_nt_8A:
    .incbin "gfx/world/nt_8A.nt"            ; A5C0-A97F (960 bytes)
World_nt_8B:
    .incbin "gfx/world/nt_8B.nt"            ; A980-AD3F (960 bytes)
World_nt_8C:
    .incbin "gfx/world/nt_8C.nt"            ; AD40-B0FF (960 bytes)
World_nt_8D:
    .incbin "gfx/world/nt_8D.nt"            ; B100-B4BF (960 bytes)
World_nt_8E:
    .incbin "gfx/world/nt_8E.nt"            ; B4C0-B87F (960 bytes)
World_nt_8F:
    .incbin "gfx/world/nt_8F.nt"            ; B880-BC3F (960 bytes)
World_nt_90:
    .incbin "gfx/world/nt_90.nt"            ; BC40-BFFF (960 bytes)
World_nt_91:
    .incbin "gfx/world/nt_91.nt"            ; C000-C3BF (960 bytes)
World_nt_92:
    .incbin "gfx/world/nt_92.nt"            ; C3C0-C77F (960 bytes)
World_nt_93:
    .incbin "gfx/world/nt_93.nt"            ; C780-CB3F (960 bytes)
World_nt_94:
    .incbin "gfx/world/nt_94.nt"            ; CB40-CEFF (960 bytes)
World_nt_95:
    .incbin "gfx/world/nt_95.nt"            ; CF00-D2BF (960 bytes)
World_nt_96:
    .incbin "gfx/world/nt_96.nt"            ; D2C0-D67F (960 bytes)
World_nt_97:
    .incbin "gfx/world/nt_97.nt"            ; D680-DA3F (960 bytes)
World_nt_98:
    .incbin "gfx/world/nt_98.nt"            ; DA40-DDFF (960 bytes)
World_nt_99:
    .incbin "gfx/world/nt_99.nt"            ; DE00-E1BF (960 bytes)
World_nt_9A:
    .incbin "gfx/world/nt_9A.nt"            ; E1C0-E57F (960 bytes)
World_nt_9B:
    .incbin "gfx/world/nt_9B.nt"            ; E580-E93F (960 bytes)
World_nt_9C:
    .incbin "gfx/world/nt_9C.nt"            ; E940-ECFF (960 bytes)
World_nt_9D:
    .incbin "gfx/world/nt_9D.nt"            ; ED00-F0BF (960 bytes)
World_nt_9E:
    .incbin "gfx/world/nt_9E.nt"            ; F0C0-F47F (960 bytes)
World_nt_9F:
    .incbin "gfx/world/nt_9F.nt"            ; F480-F83F (960 bytes)
    .byte $FF,$40,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00; F840
; free space: $F850-$FFAF (1888 bytes of $00, the linker fills up to the fixed tail)

; ---- fixed from $FFB0 on (segment BANK3B_FIXED, placed by src/ff7.cfg): reset code, boot stub, vectors
.segment "BANK3B_FIXED"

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
