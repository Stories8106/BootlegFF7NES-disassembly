; Bank 08  (file offset $040010)
; first written by tools/make_src.py (code/data split by tools/trace_code.py, data layouts by tools/src_data.py);
; edited by hand since. Address comments are where a line was in the original ROM
.include "ram.inc"
.segment "BANK08"

    .incbin "gfx/glyphs/08.chr"             ; 8000-FF7F (32640 bytes)
    .byte $1F,$10,$1F,$11,$11,$7F,$40,$9F,$10,$11,$11,$3D,$21,$21,$7D,$91; FF80
    .byte $F0,$10,$10,$10,$10,$FE,$02,$F4,$08,$FC,$08,$08,$F8,$08,$08,$F8; FF90
    .byte $10,$1F,$10,$1F,$10,$10,$10,$10,$11,$FD,$11,$13,$15,$19,$11,$01; FFA0

; ---- fixed from $FFB0 on (segment BANK08_FIXED, placed by src/ff7.cfg): reset code, boot stub, vectors
.segment "BANK08_FIXED"

    .byte $10,$F0,$10,$F0,$10,$10,$50,$20,$04,$8C,$50,$20,$10,$4E,$84,$00; FFB0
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
