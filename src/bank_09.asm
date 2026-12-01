; Bank 09  (file offset $048010)
; first written by tools/make_src.py (code/data split by tools/trace_code.py, data layouts by tools/src_data.py);
; edited by hand since. Address comments are where a line was in the original ROM
.include "ram.inc"
.import NmiFlushVramQueue
.segment "BANK09"

Glyphs_09:
    .incbin "gfx/glyphs/09.chr"             ; 8000-EFFF (28672 bytes)
; called by battle (04:FF30); installs the routine at 7FF0 that F128 calls
Bank09_PartyAction:
    sta  $7000                      ; F000
    stx  $7001                      ; F003
    ldx  #$00                       ; F006
@loop:
    lda  Bank09_PartyActionData3,x                    ; F008
    sta  $7FF0,x                    ; F00B
    inx                             ; F00E
    cpx  #$10                       ; F00F
    bne  @loop                      ; F011
    lda  a:$97                      ; F013
    asl  a                          ; F016
    asl  a                          ; F017
    tax                             ; F018
    inx                             ; F019
    lda  action_slots,x             ; F01A
    sta  $7007                      ; F01D
    cmp  #$02                       ; F020
    beq  @skip                      ; F022
    cmp  #$01                       ; F024
    beq  @skip                      ; F026
    jsr  PartyActionArgs                    ; F028
    rts                             ; F02B

@skip:
    dex                             ; F02C
    lda  action_slots,x             ; F02D
    tax                             ; F030
    lda  party_ids,x                ; F031
    tax                             ; F034
    lda  Bank09_PartyActionData2,x                    ; F035
    sta  $7006                      ; F038
    txa                             ; F03B
    asl  a                          ; F03C
    tax                             ; F03D
    lda  Bank09_PartyActionData,x                    ; F03E
    sta  a:$FF                      ; F041
    inx                             ; F044
    lda  Bank09_PartyActionData,x                    ; F045
    sta  a:$FE                      ; F048
    lda  #$1B                       ; F04B
    sta  $7004                      ; F04D
    lda  #$00                       ; F050
    sta  $7005                      ; F052
    sta  $7003                      ; F055
@loop2:
    ldy  #$00                       ; F058
    lda  #$01                       ; F05A
    sta  vram_queue                 ; F05C
    lda  #$40                       ; F05F
    sta  $0701                      ; F061
    lda  $7004                      ; F064
    sta  $0702,y                    ; F067
    lda  $7005                      ; F06A
    sta  $0703,y                    ; F06D
    ldx  #$40                       ; F070
@loop3:
    lda  ($FE),y                    ; F072
    sta  $0704,y                    ; F074
    iny                             ; F077
    dex                             ; F078
    cpx  #$00                       ; F079
    bne  @loop3                     ; F07B
    lda  $7003                      ; F07D
    clc                             ; F080
    adc  #$04                       ; F081
    sta  $7003                      ; F083
    cmp  $7006                      ; F086
    bcs  PartyActionArgs                    ; F089
    tya                             ; F08B
    clc                             ; F08C
    adc  a:$FE                      ; F08D
    sta  a:$FE                      ; F090
    cmp  #$40                       ; F093
    bcs  @skip2                     ; F095
    inc  a:$FF                      ; F097
@skip2:
    lda  $7005                      ; F09A
    clc                             ; F09D
    adc  #$40                       ; F09E
    sta  $7005                      ; F0A0
    cmp  #$40                       ; F0A3
    bcs  @skip3                     ; F0A5
    inc  $7004                      ; F0A7
@skip3:
    inc  a:$2D                      ; F0AA
    jsr  WaitVBlankFlag                    ; F0AD
    jsr  $7FF0                      ; F0B0
    jmp  @loop2                     ; F0B3

    .byte $20,$BD,$F0,$20,$C3,$F0,$60                               ; F0B6
WaitVBlankFlag:
    lda  PPUSTATUS                  ; F0BD
    bpl  WaitVBlankFlag                    ; F0C0
    rts                             ; F0C2

PartyActionArgs:
    ldx  $7007                      ; F0C3
    lda  PartyActionArgsData,x                    ; F0C6
    tay                             ; F0C9
    lda  $7000                      ; F0CA
    ldx  $7001                      ; F0CD
    rts                             ; F0D0

PartyActionArgsData:
    .byte $01,$05,$06,$01                                           ; F0D1
Bank09_PartyActionData:
    .byte $E3,$00,$E4,$30,$E5,$70,$E6,$E0,$E8,$C0,$EB,$00,$ED,$80   ; F0D5
Bank09_EnemyActionData:
    .byte >(Glyphs_09+25552)                                            ; F0E3
Bank09_EnemyActionData2:
    .byte <(Glyphs_09+25552)                                            ; F0E4
    .byte >(Glyphs_09+25840)                                            ; F0E5
    .byte <(Glyphs_09+25840)                                            ; F0E6
    .byte >(Glyphs_09+28544)                                            ; F0E7
    .byte <(Glyphs_09+28544)                                            ; F0E8
    .byte >(Glyphs_09_F4F0)                                                  ; F0E9
    .byte <(Glyphs_09_F4F0)                                                  ; F0EA
    .byte >(Glyphs_09+27248)                                            ; F0EB
    .byte <(Glyphs_09+27248)                                            ; F0EC
    .byte >(Glyphs_09+27904)                                            ; F0ED
    .byte <(Glyphs_09+27904)                                            ; F0EE
    .byte $EE,$D0                                                   ; F0EF
Bank09_PartyActionData2:
    .byte $11,$11,$15,$19,$21,$1F,$25,$05,$07,$05,$08,$08,$07,$07   ; F0F1
Bank09_PartyActionData3:
    .byte $A9,$04,$8D,$00,$50,$20                                   ; F0FF
    .word NmiFlushVramQueue                                                   ; F105
    .byte $A9,$09,$8D,$00,$50,$60,$A3,$61,$64,$6F,$77,$61,$6E,$69,$65,$20; F107
    .byte $61,$6E,$69,$6D,$61,$63,$6A,$69,$20,$27,$44,$61,$6D,$61,$67,$65; F117
    .byte $27                                                       ; F127
; calls 7FF0, which only F000 installs
Bank09_EnemyAction:
    sta  $7000                      ; F128
    stx  $7001                      ; F12B
    sty  $7002                      ; F12E
    ldx  battle_actor               ; F131
    lda  party_ids,x                ; F134
    asl  a                          ; F137
    tay                             ; F138
    lda  Bank09_EnemyActionData2,y                    ; F139
    sta  $FE                        ; F13C
    lda  Bank09_EnemyActionData,y                    ; F13E
    sta  $FF                        ; F141
    lda  #$40                       ; F143
    sta  $7005                      ; F145
@loop:
    ldy  #$00                       ; F148
    lda  #$01                       ; F14A
    sta  vram_queue                 ; F14C
    lda  #$40                       ; F14F
    sta  $0701                      ; F151
    lda  #$1F                       ; F154
    sta  $0702,y                    ; F156
    lda  $7005                      ; F159
    sta  $0703,y                    ; F15C
    ldx  #$40                       ; F15F
@loop2:
    lda  ($FE),y                    ; F161
    sta  $0704,y                    ; F163
    iny                             ; F166
    dex                             ; F167
    cpx  #$00                       ; F168
    bne  @loop2                     ; F16A
    lda  $7005                      ; F16C
    clc                             ; F16F
    adc  #$40                       ; F170
    sta  $7005                      ; F172
    cmp  #$40                       ; F175
    beq  @skip                      ; F177
    inc  a:$2D                      ; F179
    lda  a:$FE                      ; F17C
    clc                             ; F17F
    adc  #$40                       ; F180
    sta  a:$FE                      ; F182
    lda  a:$FF                      ; F185
    adc  #$00                       ; F188
    sta  a:$FF                      ; F18A
    jsr  WaitVBlankFlag                    ; F18D
    jsr  $7FF0                      ; F190
    jmp  @loop                      ; F193

@skip:
    lda  $7000                      ; F196
    ldx  $7001                      ; F199
    ldy  $7002                      ; F19C
    rts                             ; F19F

    .res 848, $FF                                                   ; F1A0
Glyphs_09_F4F0:
    .byte $00,$00,$00,$00,$00,$00,$03,$03,$00,$00,$00,$00,$00,$00,$00,$00; F4F0
    .byte $00,$02,$05,$0E,$1F,$18,$17,$0F,$00,$00,$01,$00,$00,$00,$07,$0F; F500
    .byte $00,$F8,$AE,$51,$55,$55,$2D,$9C,$00,$F8,$AE,$51,$51,$51,$21,$80; F510
    .byte $01,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00; F520
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$80,$80,$40,$40,$20,$20,$10; F530
    .byte $3F,$7C,$20,$28,$18,$18,$60,$63,$3F,$7C,$21,$23,$03,$21,$10,$00; F540
    .byte $24,$70,$7C,$3C,$18,$00,$00,$40,$00,$00,$00,$80,$80,$C4,$1E,$9E; F550
    .byte $00,$00,$00,$00,$00,$02,$03,$03,$10,$08,$08,$04,$04,$00,$00,$00; F560
    .byte $03,$04,$0F,$0F,$1E,$0C,$00,$00,$00,$00,$00,$00,$00,$21,$71,$39; F570
    .byte $40,$20,$B0,$70,$70,$60,$00,$00,$9C,$00,$00,$00,$00,$80,$80,$00; F580
; free space: $F590-$FBFF (1648 bytes of $FF, the linker fills up to the fixed tail)

; ---- fixed from $FC00 on (segment BANK09_FIXED, placed by src/ff7.cfg): the far-call page, reset code, boot stub, vectors
.segment "BANK09_FIXED"

    .res 816, $FF                                                   ; FC00
    .byte $48,$A9,$09,$8D,$00,$50                                   ; FF30
    jsr  Bank09_PartyAction         ; FF36
    lda  #$04                       ; FF39
    sta  M163_PRGLO                 ; FF3B
    .byte $20,$3A,$94,$60,$FF,$FF,$FF,$FF,$FF,$FF                   ; FF3E
    jsr  Bank09_EnemyAction         ; FF48
    lda  #$04                       ; FF4B
    sta  M163_PRGLO                 ; FF4D
    .res 19, $FF                                                    ; FF50
    jsr  Bank09_EnemyAction         ; FF63
    lda  #$04                       ; FF66
    sta  M163_PRGLO                 ; FF68
    .res 69, $FF                                                    ; FF6B
Vectors_01:
    .res 16, $FF                                                    ; FFB0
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
    .word Vectors_00, Vectors_01, Vectors_00                                       ; FFFA
