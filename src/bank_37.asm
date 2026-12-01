; Bank 37  (file offset $1B8010)
; first written by tools/make_src.py (code/data split by tools/trace_code.py, data layouts by tools/src_data.py);
; edited by hand since. Address comments are where a line was in the original ROM
.include "ram.inc"
.segment "BANK37"

WorldNT00:
    .word World_nt_00, World_nt_01, World_nt_02, World_nt_03                                ; 8000
    .word World_nt_04, World_nt_05, World_nt_06, World_nt_07                                ; 8008
    .word World_nt_08, World_nt_09, World_nt_0A, World_nt_0B                                ; 8010
    .word World_nt_0C, World_nt_0D, World_nt_0E, World_nt_0F                                ; 8018
    .word World_nt_10, World_nt_11, World_nt_12, World_nt_13                                ; 8020
    .word World_nt_14, World_nt_15, World_nt_16, World_nt_17                                ; 8028
    .word World_nt_18, World_nt_19, World_nt_1A, World_nt_1B                                ; 8030
    .word World_nt_1C, World_nt_1D, World_nt_1E, World_nt_1F                                ; 8038
World_nt_00:
    .incbin "gfx/world/nt_00.nt"            ; 8040-83FF (960 bytes)
World_nt_01:
    .incbin "gfx/world/nt_01.nt"            ; 8400-87BF (960 bytes)
World_nt_02:
    .incbin "gfx/world/nt_02.nt"            ; 87C0-8B7F (960 bytes)
World_nt_03:
    .incbin "gfx/world/nt_03.nt"            ; 8B80-8F3F (960 bytes)
World_nt_04:
    .incbin "gfx/world/nt_04.nt"            ; 8F40-92FF (960 bytes)
World_nt_05:
    .incbin "gfx/world/nt_05.nt"            ; 9300-96BF (960 bytes)
World_nt_06:
    .incbin "gfx/world/nt_06.nt"            ; 96C0-9A7F (960 bytes)
World_nt_07:
    .incbin "gfx/world/nt_07.nt"            ; 9A80-9E3F (960 bytes)
World_nt_08:
    .incbin "gfx/world/nt_08.nt"            ; 9E40-A1FF (960 bytes)
World_nt_09:
    .incbin "gfx/world/nt_09.nt"            ; A200-A5BF (960 bytes)
World_nt_0A:
    .incbin "gfx/world/nt_0A.nt"            ; A5C0-A97F (960 bytes)
World_nt_0B:
    .incbin "gfx/world/nt_0B.nt"            ; A980-AD3F (960 bytes)
World_nt_0C:
    .incbin "gfx/world/nt_0C.nt"            ; AD40-B0FF (960 bytes)
World_nt_0D:
    .incbin "gfx/world/nt_0D.nt"            ; B100-B4BF (960 bytes)
World_nt_0E:
    .incbin "gfx/world/nt_0E.nt"            ; B4C0-B87F (960 bytes)
World_nt_0F:
    .incbin "gfx/world/nt_0F.nt"            ; B880-BC3F (960 bytes)
World_nt_10:
    .incbin "gfx/world/nt_10.nt"            ; BC40-BFFF (960 bytes)
World_nt_11:
    .incbin "gfx/world/nt_11.nt"            ; C000-C3BF (960 bytes)
World_nt_12:
    .incbin "gfx/world/nt_12.nt"            ; C3C0-C77F (960 bytes)
World_nt_13:
    .incbin "gfx/world/nt_13.nt"            ; C780-CB3F (960 bytes)
World_nt_14:
    .incbin "gfx/world/nt_14.nt"            ; CB40-CEFF (960 bytes)
World_nt_15:
    .incbin "gfx/world/nt_15.nt"            ; CF00-D2BF (960 bytes)
World_nt_16:
    .incbin "gfx/world/nt_16.nt"            ; D2C0-D67F (960 bytes)
World_nt_17:
    .incbin "gfx/world/nt_17.nt"            ; D680-DA3F (960 bytes)
World_nt_18:
    .incbin "gfx/world/nt_18.nt"            ; DA40-DDFF (960 bytes)
World_nt_19:
    .incbin "gfx/world/nt_19.nt"            ; DE00-E1BF (960 bytes)
World_nt_1A:
    .incbin "gfx/world/nt_1A.nt"            ; E1C0-E57F (960 bytes)
World_nt_1B:
    .incbin "gfx/world/nt_1B.nt"            ; E580-E93F (960 bytes)
World_nt_1C:
    .incbin "gfx/world/nt_1C.nt"            ; E940-ECFF (960 bytes)
World_nt_1D:
    .incbin "gfx/world/nt_1D.nt"            ; ED00-F0BF (960 bytes)
World_nt_1E:
    .incbin "gfx/world/nt_1E.nt"            ; F0C0-F47F (960 bytes)
World_nt_1F:
    .incbin "gfx/world/nt_1F.nt"            ; F480-F83F (960 bytes)
    .byte $FF,$40,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00; F840
; free space: $F850-$FFAF (1888 bytes of $00, the linker fills up to the fixed tail)

; ---- fixed from $FFB0 on (segment BANK37_FIXED, placed by src/ff7.cfg): reset code, boot stub, vectors
.segment "BANK37_FIXED"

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
