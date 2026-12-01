; Bank 03  (file offset $018010)
; first written by tools/make_src.py (code/data split by tools/trace_code.py, data layouts by tools/src_data.py);
; edited by hand since. Address comments are where a line was in the original ROM
.include "ram.inc"
.include "macros.inc"
.import GfxRecordTable
.segment "BANK03"

    .byte $EA,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00; 8000
WaitNMI:
    lda  #$FF                       ; 8010
    sta  zp_nmi_wait                ; 8012
@loop:
    lda  zp_nmi_wait                ; 8014
    bne  @loop                      ; 8016
    rts                             ; 8018

WaitXFrames:
    jsr  WaitNMI                    ; 8019
    dex                             ; 801C
    bne  WaitXFrames                ; 801D
    rts                             ; 801F

    .byte $AD,$02,$20,$A9,$00,$8D,$06,$20,$8D,$06,$20,$60           ; 8020
NMI_b03:
    pha                             ; 802C
    txa                             ; 802D
    pha                             ; 802E
    tya                             ; 802F
    pha                             ; 8030
    lda  #$00                       ; 8031
    sta  OAMADDR                    ; 8033
    lda  #$02                       ; 8036
    sta  OAMDMA                     ; 8038
    jsr  FlushVramQueue             ; 803B
    lda  zp_ppuctrl                 ; 803E
    sta  PPUCTRL                    ; 8040
    lda  zp_ppumask                 ; 8043
    sta  PPUMASK                    ; 8045
    lda  zp_scroll_x                ; 8048
    sta  PPUSCROLL                  ; 804A
    lda  zp_scroll_y                ; 804D
    sta  PPUSCROLL                  ; 804F
    jsr  ReadJoypad                 ; 8052
    lda  $7C                        ; 8055
    bne  @skip                      ; 8057
    jsr  SoundUpdate                ; 8059
@skip:
    jsr  ActorAnimTick              ; 805C
    lda  $7B                        ; 805F
    bne  @skip2                     ; 8061
@skip2:
    lda  #$00                       ; 8063
    sta  $7B                        ; 8065
    inc  zp_frame_lo                ; 8067
    bne  @skip3                     ; 8069
    inc  $4C                        ; 806B
@skip3:
    lda  #$00                       ; 806D
    sta  zp_nmi_wait                ; 806F
    inc  zp_rng_lo                  ; 8071
    pla                             ; 8073
    tay                             ; 8074
    pla                             ; 8075
    tax                             ; 8076
    pla                             ; 8077
    rti                             ; 8078

IRQ_b03:
    rti                             ; 8079

FlushVramQueue:
    lda  zp_vram_queue_on           ; 807A
    beq  @skip3                     ; 807C
    lda  vram_queue                 ; 807E
    beq  @skip3                     ; 8081
    ldx  #$01                       ; 8083
@loop:
    lda  vram_queue,x               ; 8085
    and  #$C0                       ; 8088
    cmp  #$C0                       ; 808A
    beq  @skip4                     ; 808C
    lda  vram_queue,x               ; 808E
    bpl  @skip                      ; 8091
    lda  zp_ppuctrl                 ; 8093
    ora  #$04                       ; 8095
    sta  PPUCTRL                    ; 8097
    bne  @skip2                     ; 809A
@skip:
    lda  zp_ppuctrl                 ; 809C
    and  #$FB                       ; 809E
    sta  PPUCTRL                    ; 80A0
@skip2:
    lda  vram_queue,x               ; 80A3
    and  #$7F                       ; 80A6
    tay                             ; 80A8
    inx                             ; 80A9
    lda  vram_queue,x               ; 80AA
    sta  PPUADDR                    ; 80AD
    inx                             ; 80B0
    lda  vram_queue,x               ; 80B1
    sta  PPUADDR                    ; 80B4
    inx                             ; 80B7
@loop2:
    lda  vram_queue,x               ; 80B8
    sta  PPUDATA                    ; 80BB
    inx                             ; 80BE
    dey                             ; 80BF
    bne  @loop2                     ; 80C0
    dec  vram_queue                 ; 80C2
    bne  @loop                      ; 80C5
    lda  #$00                       ; 80C7
    sta  PPUADDR                    ; 80C9
    sta  PPUADDR                    ; 80CC
    sta  zp_vram_queue_on           ; 80CF
    rts                             ; 80D1

@skip3:
    jsr  AnimTilesTick                    ; 80D2
    rts                             ; 80D5

@skip4:
    ldy  #$08                       ; 80D6
@loop3:
    inx                             ; 80D8
    lda  vram_queue,x               ; 80D9
    sta  PPUADDR                    ; 80DC
    inx                             ; 80DF
    lda  vram_queue,x               ; 80E0
    sta  PPUADDR                    ; 80E3
    inx                             ; 80E6
    lda  vram_queue,x               ; 80E7
    sta  PPUDATA                    ; 80EA
    dey                             ; 80ED
    bne  @loop3                     ; 80EE
    lda  #$00                       ; 80F0
    sta  vram_queue                 ; 80F2
    sta  zp_vram_queue_on           ; 80F5
    sta  PPUADDR                    ; 80F7
    sta  PPUADDR                    ; 80FA
    rts                             ; 80FD

; 8 reads of 4016 into 20
ReadJoypad:
    ldx  #$01                       ; 80FE
    stx  JOY1                       ; 8100
    dex                             ; 8103
    stx  JOY1                       ; 8104
    ldy  #$08                       ; 8107
@loop:
    pha                             ; 8109
    lda  JOY1                       ; 810A
    lsr  a                          ; 810D
    pla                             ; 810E
    rol  a                          ; 810F
    dey                             ; 8110
    bne  @loop                      ; 8111
    sta  zp_joy                     ; 8113
    ldx  #$00                       ; 8115
    lda  zp_joy                     ; 8117
    eor  zp_joy_prev                ; 8119
    and  zp_joy                     ; 811B
    sta  zp_joy_new                 ; 811D
    lda  zp_joy                     ; 811F
    sta  zp_joy_prev                ; 8121
    rts                             ; 8123

    ldx  #$00                       ; 8124
    lda  #$F0                       ; 8126
@loop2:
    sta  $0200,x                    ; 8128
    inx                             ; 812B
    inx                             ; 812C
    inx                             ; 812D
    inx                             ; 812E
    bne  @loop2                     ; 812F
    rts                             ; 8131

HideUnusedSprites:
    lda  $2A                        ; 8132
    beq  @done                      ; 8134
    asl  a                          ; 8136
    asl  a                          ; 8137
    sta  $2A                        ; 8138
    ldx  #$00                       ; 813A
    lda  #$F0                       ; 813C
@loop:
    sta  $0200,x                    ; 813E
    inx                             ; 8141
    inx                             ; 8142
    inx                             ; 8143
    inx                             ; 8144
    dec  $2A                        ; 8145
    bne  @loop                      ; 8147
@done:
    rts                             ; 8149

DrawAllActors:
    lda  $0300                      ; 814A
    cmp  #$FF                       ; 814D
    beq  @done                      ; 814F
    lda  #$AD                       ; 8151
    sta  $0200                      ; 8153
    lda  #$00                       ; 8156
    sta  $0201                      ; 8158
    lda  #$51                       ; 815B
    sta  $0202                      ; 815D
    lda  #$60                       ; 8160
    sta  $0203                      ; 8162
    jsr  $0200                      ; 8165
    and  #$04                       ; 8168
    bne  @skip                      ; 816A
    lda  #$FC                       ; 816C
    sta  $02                        ; 816E
    lda  #$FF                       ; 8170
    sta  $03                        ; 8172
    ldy  #$00                       ; 8174
    lda  ($02),y                    ; 8176
    pha                             ; 8178
    iny                             ; 8179
    lda  ($02),y                    ; 817A
    sta  $03                        ; 817C
    pla                             ; 817E
    sta  $02                        ; 817F
    jmp  ($02)                      ; 8181

@skip:
    jsr  HideUnusedSprites                    ; 8184
    lda  #$00                       ; 8187
    sta  $23                        ; 8189
    lda  #$03                       ; 818B
    sta  $24                        ; 818D
    lda  #$00                       ; 818F
    sta  $2A                        ; 8191
@loop:
    ldy  #$00                       ; 8193
    lda  ($23),y                    ; 8195
    cmp  #$FF                       ; 8197
    beq  @done                      ; 8199
    jsr  DrawActor                  ; 819B
    lda  $23                        ; 819E
    clc                             ; 81A0
    adc  #$0A                       ; 81A1
    sta  $23                        ; 81A3
    lda  $24                        ; 81A5
    adc  #$00                       ; 81A7
    sta  $24                        ; 81A9
    jmp  @loop                      ; 81AB

@done:
    rts                             ; 81AE

DrawActor:
    ldy  #$00                       ; 81AF
    lda  ($23),y                    ; 81B1
    and  #$40                       ; 81B3
    beq  @skip                      ; 81B5
    ldy  #$04                       ; 81B7
    lda  ($23),y                    ; 81B9
    sta  $27                        ; 81BB
    ldy  #$06                       ; 81BD
    lda  ($23),y                    ; 81BF
    sta  $28                        ; 81C1
    jmp  @skip2                     ; 81C3

@skip:
    ldy  #$04                       ; 81C6
    lda  ($23),y                    ; 81C8
    sec                             ; 81CA
    sbc  zp_cam_x_lo                ; 81CB
    sta  $27                        ; 81CD
    ldy  #$05                       ; 81CF
    lda  ($23),y                    ; 81D1
    sbc  zp_cam_x_hi                ; 81D3
    bcc  @done                      ; 81D5
    bne  @done                      ; 81D7
    lda  $27                        ; 81D9
    cmp  #$F8                       ; 81DB
    bcs  @done                      ; 81DD
    ldy  #$06                       ; 81DF
    lda  ($23),y                    ; 81E1
    sec                             ; 81E3
    sbc  zp_cam_y_lo                ; 81E4
    sta  $28                        ; 81E6
    ldy  #$07                       ; 81E8
    lda  ($23),y                    ; 81EA
    sbc  zp_cam_y_hi                ; 81EC
    bcc  @done                      ; 81EE
    bne  @done                      ; 81F0
    lda  $28                        ; 81F2
    cmp  #$E8                       ; 81F4
    bcs  @done                      ; 81F6
@skip2:
    ldy  #$08                       ; 81F8
    lda  ($23),y                    ; 81FA
    sta  $25                        ; 81FC
    iny                             ; 81FE
    lda  ($23),y                    ; 81FF
    sta  $26                        ; 8201
    ldy  #$01                       ; 8203
    lda  ($23),y                    ; 8205
    sta  $29                        ; 8207
    jsr  ActorFrame                 ; 8209
    jsr  ActorBgPriority                    ; 820C
    inc  $2A                        ; 820F
@done:
    rts                             ; 8211

; actor pose byte 1 -> 8-byte frame (4 tiles + attributes)
ActorFrame:
    lda  $29                        ; 8212
    asl  a                          ; 8214
    asl  a                          ; 8215
    asl  a                          ; 8216
    tay                             ; 8217
    lda  $2A                        ; 8218
    asl  a                          ; 821A
    asl  a                          ; 821B
    asl  a                          ; 821C
    asl  a                          ; 821D
    tax                             ; 821E
    lda  $28                        ; 821F
    jsr  SpriteClipCheck                    ; 8221
    sta  $0200,x                    ; 8224
    inx                             ; 8227
    jsr  $0120                      ; 8228
    sta  $0200,x                    ; 822B
    inx                             ; 822E
    iny                             ; 822F
    jsr  $0120                      ; 8230
    sta  $0200,x                    ; 8233
    inx                             ; 8236
    iny                             ; 8237
    lda  $27                        ; 8238
    sta  $0200,x                    ; 823A
    inx                             ; 823D
    lda  $28                        ; 823E
    jsr  SpriteClipCheck8                    ; 8240
    sta  $0200,x                    ; 8243
    inx                             ; 8246
    jsr  $0120                      ; 8247
    sta  $0200,x                    ; 824A
    inx                             ; 824D
    iny                             ; 824E
    jsr  $0120                      ; 824F
    sta  $0200,x                    ; 8252
    inx                             ; 8255
    iny                             ; 8256
    lda  $27                        ; 8257
    clc                             ; 8259
    adc  #$08                       ; 825A
    sta  $0200,x                    ; 825C
    inx                             ; 825F
    lda  $28                        ; 8260
    clc                             ; 8262
    adc  #$08                       ; 8263
    jsr  SpriteClipCheck                    ; 8265
    sta  $0200,x                    ; 8268
    inx                             ; 826B
    jsr  $0120                      ; 826C
    sta  $0200,x                    ; 826F
    inx                             ; 8272
    iny                             ; 8273
    jsr  $0120                      ; 8274
    sta  $0200,x                    ; 8277
    inx                             ; 827A
    iny                             ; 827B
    lda  $27                        ; 827C
    sta  $0200,x                    ; 827E
    inx                             ; 8281
    lda  $28                        ; 8282
    clc                             ; 8284
    adc  #$08                       ; 8285
    jsr  SpriteClipCheck8                    ; 8287
    sta  $0200,x                    ; 828A
    inx                             ; 828D
    jsr  $0120                      ; 828E
    sta  $0200,x                    ; 8291
    inx                             ; 8294
    iny                             ; 8295
    jsr  $0120                      ; 8296
    sta  $0200,x                    ; 8299
    inx                             ; 829C
    iny                             ; 829D
    lda  $27                        ; 829E
    clc                             ; 82A0
    adc  #$08                       ; 82A1
    sta  $0200,x                    ; 82A3
    rts                             ; 82A6

SpriteClipCheck:
    pha                             ; 82A7
    lda  $CF                        ; 82A8
    beq  @skip                      ; 82AA
    pla                             ; 82AC
    pha                             ; 82AD
    cmp  $D2                        ; 82AE
    bcc  @skip                      ; 82B0
    cmp  $D3                        ; 82B2
    bcs  @skip                      ; 82B4
    lda  $27                        ; 82B6
    cmp  $D0                        ; 82B8
    bcc  @skip                      ; 82BA
    cmp  $D1                        ; 82BC
    bcs  @skip                      ; 82BE
    pla                             ; 82C0
    lda  #$F4                       ; 82C1
    pha                             ; 82C3
@skip:
    pla                             ; 82C4
    sec                             ; 82C5
    sbc  #$03                       ; 82C6
    rts                             ; 82C8

SpriteClipCheck8:
    pha                             ; 82C9
    lda  $CF                        ; 82CA
    beq  @skip                      ; 82CC
    pla                             ; 82CE
    pha                             ; 82CF
    cmp  $D2                        ; 82D0
    bcc  @skip                      ; 82D2
    cmp  $D3                        ; 82D4
    bcs  @skip                      ; 82D6
    lda  $27                        ; 82D8
    clc                             ; 82DA
    adc  #$08                       ; 82DB
    cmp  $D0                        ; 82DD
    bcc  @skip                      ; 82DF
    cmp  $D1                        ; 82E1
    bcs  @skip                      ; 82E3
    pla                             ; 82E5
    lda  #$F4                       ; 82E6
    pha                             ; 82E8
@skip:
    pla                             ; 82E9
    sec                             ; 82EA
    sbc  #$03                       ; 82EB
    rts                             ; 82ED

SetClipWindowB0:
    lda  #$FF                       ; 82EE
    sta  $CF                        ; 82F0
    lda  #$B0                       ; 82F2
    sta  $D2                        ; 82F4
    lda  #$E0                       ; 82F6
    sta  $D3                        ; 82F8
    lda  #$10                       ; 82FA
    sta  $D0                        ; 82FC
    lda  #$F0                       ; 82FE
    sta  $D1                        ; 8300
    rts                             ; 8302

OldTextBoxClipSet:
    lda  #$FF                       ; 8303
    sta  $CF                        ; 8305
    lda  #$20                       ; 8307
    sta  $D2                        ; 8309
    lda  #$80                       ; 830B
    sta  $D3                        ; 830D
    lda  #$A0                       ; 830F
    sta  $D0                        ; 8311
    lda  #$E0                       ; 8313
    sta  $D1                        ; 8315
    rts                             ; 8317

SetClipWindow20:
    lda  #$FF                       ; 8318
    sta  $CF                        ; 831A
    lda  #$20                       ; 831C
    sta  $D2                        ; 831E
    lda  #$40                       ; 8320
    sta  $D3                        ; 8322
    lda  #$40                       ; 8324
    sta  $D0                        ; 8326
    lda  #$C0                       ; 8328
    sta  $D1                        ; 832A
    rts                             ; 832C

ClearClipWindow:
    lda  #$00                       ; 832D
    sta  $CF                        ; 832F
    rts                             ; 8331

ActorBgPriority:
    lda  $2A                        ; 8332
    asl  a                          ; 8334
    asl  a                          ; 8335
    asl  a                          ; 8336
    asl  a                          ; 8337
    tax                             ; 8338
    ldy  #$03                       ; 8339
    lda  ($23),y                    ; 833B
    beq  @done                      ; 833D
    cmp  #$01                       ; 833F
    beq  @skip                      ; 8341
    lda  $0202,x                    ; 8343
    ora  #$20                       ; 8346
    sta  $0202,x                    ; 8348
    lda  $0206,x                    ; 834B
    ora  #$20                       ; 834E
    sta  $0206,x                    ; 8350
@skip:
    lda  $020A,x                    ; 8353
    ora  #$20                       ; 8356
    sta  $020A,x                    ; 8358
    lda  $020E,x                    ; 835B
    ora  #$20                       ; 835E
    sta  $020E,x                    ; 8360
@done:
    rts                             ; 8363

; $44 counts 1-16; at 1/5/9/13 changes the pose of actors with bit 6 of byte 0 (03:83A5)
ActorAnimTick:
    lda  zp_anim_step               ; 8364
    bne  @skip                      ; 8366
    lda  zp_anim_request            ; 8368
    beq  @done                      ; 836A
    lda  #$00                       ; 836C
    sta  zp_anim_request            ; 836E
@skip:
    inc  zp_anim_step               ; 8370
    lda  zp_anim_step               ; 8372
    cmp  #$01                       ; 8374
    bne  @skip2                     ; 8376
    jsr  ActorAnimFlags                    ; 8378
    jmp  @done                      ; 837B

@skip2:
    cmp  #$05                       ; 837E
    bne  @skip3                     ; 8380
    jsr  ActorAnimFlags                    ; 8382
    jmp  @done                      ; 8385

@skip3:
    cmp  #$09                       ; 8388
    bne  @skip4                     ; 838A
    jsr  ActorAnimFlags                    ; 838C
    jmp  @done                      ; 838F

@skip4:
    cmp  #$0D                       ; 8392
    bne  @skip5                     ; 8394
    jsr  ActorAnimFlags                    ; 8396
    jmp  @done                      ; 8399

@skip5:
    cmp  #$10                       ; 839C
    bne  @done                      ; 839E
    lda  #$00                       ; 83A0
    sta  zp_anim_step               ; 83A2
@done:
    rts                             ; 83A4

ActorAnimFlags:
    ldy  #$00                       ; 83A5
@loop:
    lda  $0300,y                    ; 83A7
    cmp  #$FF                       ; 83AA
    beq  @done                      ; 83AC
    and  #$40                       ; 83AE
    bne  @skip                      ; 83B0
    tya                             ; 83B2
    clc                             ; 83B3
    adc  #$0A                       ; 83B4
    tay                             ; 83B6
    jmp  @loop                      ; 83B7

@skip:
    iny                             ; 83BA
    lda  zp_anim_step               ; 83BB
    cmp  #$01                       ; 83BD
    bne  @skip2                     ; 83BF
    lda  $0300,y                    ; 83C1
    sec                             ; 83C4
    sbc  #$01                       ; 83C5
    sta  $0300,y                    ; 83C7
    jmp  @skip5                     ; 83CA

@skip2:
    cmp  #$05                       ; 83CD
    bne  @skip3                     ; 83CF
    lda  $0300,y                    ; 83D1
    clc                             ; 83D4
    adc  #$01                       ; 83D5
    sta  $0300,y                    ; 83D7
    jmp  @skip5                     ; 83DA

@skip3:
    cmp  #$09                       ; 83DD
    bne  @skip4                     ; 83DF
    lda  $0300,y                    ; 83E1
    sec                             ; 83E4
    sbc  #$02                       ; 83E5
    sta  $0300,y                    ; 83E7
    jmp  @skip5                     ; 83EA

@skip4:
    cmp  #$0D                       ; 83ED
    bne  @skip5                     ; 83EF
    lda  $0300,y                    ; 83F1
    clc                             ; 83F4
    adc  #$02                       ; 83F5
    sta  $0300,y                    ; 83F7
@skip5:
    tya                             ; 83FA
    clc                             ; 83FB
    adc  #$09                       ; 83FC
    tay                             ; 83FE
    jmp  @loop                      ; 83FF

@done:
    rts                             ; 8402

    .byte $A9,$00                                                   ; 8403
NpcWalkTick:
    jsr  NpcWalkPhase                    ; 8405
    inc  $45                        ; 8408
    lda  $45                        ; 840A
    cmp  #$13                       ; 840C
    bne  @done                      ; 840E
    lda  #$00                       ; 8410
    sta  $45                        ; 8412
    inc  $74                        ; 8414
    jsr  NpcPickWalkers                    ; 8416
@done:
    rts                             ; 8419

NpcWalkPhase:
    lda  $45                        ; 841A
    cmp  #$00                       ; 841C
    bne  @skip                      ; 841E
    jsr  NpcPickWalkers                    ; 8420
    jmp  @done                      ; 8423

@skip:
    cmp  #$01                       ; 8426
    bne  @skip2                     ; 8428
    jsr  NpcFaceStep                    ; 842A
    jmp  @done                      ; 842D

@skip2:
    cmp  #$02                       ; 8430
    bne  @skip3                     ; 8432
    jsr  NpcCheckAhead                    ; 8434
    jmp  @done                      ; 8437

@skip3:
    jsr  NpcStepFrames                    ; 843A
@done:
    rts                             ; 843D

    .byte $A0,$00,$B9,$00,$03,$C9,$FF,$F0,$27,$29,$DF,$99,$00,$03,$C8,$C8; 843E
    .byte $B9,$00,$03,$10,$11,$29,$7F,$99,$00,$03,$88,$88,$B9,$00,$03,$09; 844E
    .byte $20,$99,$00,$03,$D0,$02,$88,$88,$98,$18,$69,$0A,$A8,$4C,$40,$84; 845E
    .byte $60                                                       ; 846E
NpcStepFrames:
    ldy  #$00                       ; 846F
@loop:
    lda  $0300,y                    ; 8471
    cmp  #$FF                       ; 8474
    beq  @done                      ; 8476
    and  #$20                       ; 8478
    beq  @skip                      ; 847A
    lda  $0300,y                    ; 847C
    and  #$1F                       ; 847F
    sta  $5F                        ; 8481
    cmp  #$03                       ; 8483
    bcs  @skip                      ; 8485
    jsr  NpcStepPixel                    ; 8487
    jmp  @skip                      ; 848A

@skip:
    tya                             ; 848D
    clc                             ; 848E
    adc  #$0A                       ; 848F
    tay                             ; 8491
    jmp  @loop                      ; 8492

@done:
    rts                             ; 8495

NpcWalkPose:
    lda  $45                        ; 8496
    cmp  #$03                       ; 8498
    bne  @skip                      ; 849A
    lda  $62                        ; 849C
    jmp  @skip3                     ; 849E

@skip:
    cmp  #$0B                       ; 84A1
    bne  @skip2                     ; 84A3
    lda  $63                        ; 84A5
    jmp  @skip3                     ; 84A7

@skip2:
    cmp  #$12                       ; 84AA
    bne  @done                      ; 84AC
    lda  $0300,y                    ; 84AE
    and  #$DF                       ; 84B1
    sta  $0300,y                    ; 84B3
    lda  $64                        ; 84B6
@skip3:
    iny                             ; 84B8
    sta  $0300,y                    ; 84B9
@done:
    rts                             ; 84BC

NpcStepPixel:
    ldx  #$53                       ; 84BD
    lda  $5F                        ; 84BF
@loop:
    clc                             ; 84C1
    adc  $5F                        ; 84C2
    dex                             ; 84C4
    bne  @loop                      ; 84C5
    sta  $5F                        ; 84C7
    tya                             ; 84C9
    pha                             ; 84CA
    iny                             ; 84CB
    lda  $0300,y                    ; 84CC
    clc                             ; 84CF
    adc  $5F                        ; 84D0
    tax                             ; 84D2
    lda  NpcStepTable,x                    ; 84D3
    sta  $5E                        ; 84D6
    txa                             ; 84D8
    clc                             ; 84D9
    adc  #$0C                       ; 84DA
    tax                             ; 84DC
    lda  NpcStepTable,x                    ; 84DD
    sta  $5F                        ; 84E0
    txa                             ; 84E2
    clc                             ; 84E3
    adc  #$0C                       ; 84E4
    tax                             ; 84E6
    lda  NpcStepTable,x                    ; 84E7
    sta  $60                        ; 84EA
    txa                             ; 84EC
    clc                             ; 84ED
    adc  #$0C                       ; 84EE
    tax                             ; 84F0
    lda  NpcStepTable,x                    ; 84F1
    sta  $61                        ; 84F4
    txa                             ; 84F6
    clc                             ; 84F7
    adc  #$0C                       ; 84F8
    tax                             ; 84FA
    lda  NpcStepTable,x                    ; 84FB
    sta  $62                        ; 84FE
    txa                             ; 8500
    clc                             ; 8501
    adc  #$0C                       ; 8502
    tax                             ; 8504
    lda  NpcStepTable,x                    ; 8505
    sta  $63                        ; 8508
    txa                             ; 850A
    clc                             ; 850B
    adc  #$0C                       ; 850C
    tax                             ; 850E
    lda  NpcStepTable,x                    ; 850F
    sta  $64                        ; 8512
    iny                             ; 8514
    iny                             ; 8515
    iny                             ; 8516
    lda  $0300,y                    ; 8517
    clc                             ; 851A
    adc  $5E                        ; 851B
    sta  $0300,y                    ; 851D
    iny                             ; 8520
    lda  $0300,y                    ; 8521
    adc  $5F                        ; 8524
    sta  $0300,y                    ; 8526
    iny                             ; 8529
    lda  $0300,y                    ; 852A
    clc                             ; 852D
    adc  $60                        ; 852E
    sta  $0300,y                    ; 8530
    iny                             ; 8533
    lda  $0300,y                    ; 8534
    adc  $61                        ; 8537
    sta  $0300,y                    ; 8539
    pla                             ; 853C
    tay                             ; 853D
    pha                             ; 853E
    jsr  NpcWalkPose                    ; 853F
    pla                             ; 8542
    tay                             ; 8543
    rts                             ; 8544

; by $5F (0-2) x 84 bytes: 7 rows of 12, one byte per pose 0-11: x step (lo, hi), y step (lo, hi) added to the actor's position, then $62-$64 for NpcWalkPose
NpcStepTable:
    .byte $01,$01,$01,$00,$00,$00,$00,$00,$00,$FF,$FF,$FF       ; 8545 $5F=0 x step lo
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$FF,$FF,$FF       ; 8551 $5F=0 x step hi
    .byte $00,$00,$00,$01,$01,$01,$FF,$FF,$FF,$00,$00,$00       ; 855D $5F=0 y step lo
    .byte $00,$00,$00,$00,$00,$00,$FF,$FF,$FF,$00,$00,$00       ; 8569 $5F=0 y step hi
    .byte $00,$00,$00,$03,$03,$03,$06,$06,$06,$09,$09,$09       ; 8575 $5F=0 $62
    .byte $01,$01,$01,$04,$04,$04,$07,$07,$07,$0A,$0A,$0A       ; 8581 $5F=0 $63
    .byte $02,$02,$02,$05,$05,$05,$08,$08,$08,$0B,$0B,$0B       ; 858D $5F=0 $64
    .byte $01,$01,$01,$00,$00,$FF,$FF,$FF,$00,$00,$00,$00       ; 8599 $5F=1 x step lo
    .byte $00,$00,$00,$00,$00,$FF,$FF,$FF,$00,$00,$00,$00       ; 85A5 $5F=1 x step hi
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00       ; 85B1 $5F=1 y step lo
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00       ; 85BD $5F=1 y step hi
    .byte $00,$00,$00,$00,$00,$05,$05,$05,$00,$00,$00,$00       ; 85C9 $5F=1 $62
    .byte $01,$01,$01,$00,$00,$06,$06,$06,$00,$00,$00,$00       ; 85D5 $5F=1 $63
    .byte $02,$02,$02,$00,$00,$07,$07,$07,$00,$00,$00,$00       ; 85E1 $5F=1 $64
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00       ; 85ED $5F=2 x step lo
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00       ; 85F9 $5F=2 x step hi
    .byte $00,$01,$01,$01,$FF,$FF,$FF,$00,$00,$00,$00,$00       ; 8605 $5F=2 y step lo
    .byte $00,$00,$00,$00,$FF,$FF,$FF,$00,$00,$00,$00,$00       ; 8611 $5F=2 y step hi
    .byte $00,$01,$01,$01,$04,$04,$04,$00,$00,$00,$00,$00       ; 861D $5F=2 $62
    .byte $00,$02,$02,$02,$05,$05,$05,$00,$00,$00,$00,$00       ; 8629 $5F=2 $63
    .byte $00,$03,$03,$03,$06,$06,$06,$00,$00,$00,$00,$00       ; 8635 $5F=2 $64
NpcFaceStep:
    ldy  #$00                       ; 8641
@loop:
    lda  $0300,y                    ; 8643
    cmp  #$FF                       ; 8646
    beq  @done                      ; 8648
    and  #$20                       ; 864A
    beq  @skip4                     ; 864C
    lda  $0300,y                    ; 864E
    and  #$1F                       ; 8651
    sta  $64                        ; 8653
    cmp  #$00                       ; 8655
    bne  @skip                      ; 8657
    jsr  NpcFaceHome                    ; 8659
    jmp  @skip4                     ; 865C

@skip:
    cmp  #$01                       ; 865F
    bne  @skip2                     ; 8661
    jsr  PacerTurnH                    ; 8663
    jmp  @skip4                     ; 8666

@skip2:
    cmp  #$02                       ; 8669
    bne  @skip3                     ; 866B
    jsr  PacerTurnV                    ; 866D
    jmp  @skip4                     ; 8670

@skip3:
    cmp  #$03                       ; 8673
    bne  @skip4                     ; 8675
    jsr  NpcTurnInPlace                    ; 8677
    jmp  @skip4                     ; 867A

@skip4:
    tya                             ; 867D
    clc                             ; 867E
    adc  #$0A                       ; 867F
    tay                             ; 8681
    jmp  @loop                      ; 8682

@done:
    rts                             ; 8685

PacerTurnH:
    iny                             ; 8686
    lda  $0300,y                    ; 8687
    cmp  #$03                       ; 868A
    bne  @skip                      ; 868C
    lda  #$02                       ; 868E
    sta  $0300,y                    ; 8690
    bne  @skip2                     ; 8693
@skip:
    cmp  #$04                       ; 8695
    bne  @skip2                     ; 8697
    lda  #$07                       ; 8699
    sta  $0300,y                    ; 869B
@skip2:
    dey                             ; 869E
    jsr  NpcFaceHome                    ; 869F
    rts                             ; 86A2

PacerTurnV:
    iny                             ; 86A3
    lda  $0300,y                    ; 86A4
    cmp  #$00                       ; 86A7
    bne  @skip                      ; 86A9
    lda  #$03                       ; 86AB
    sta  $0300,y                    ; 86AD
    bne  @skip2                     ; 86B0
@skip:
    cmp  #$07                       ; 86B2
    bne  @skip2                     ; 86B4
    lda  #$06                       ; 86B6
    sta  $0300,y                    ; 86B8
@skip2:
    dey                             ; 86BB
    jsr  NpcFaceHome                    ; 86BC
    rts                             ; 86BF

NpcFaceHome:
    tya                             ; 86C0
    pha                             ; 86C1
    iny                             ; 86C2
    iny                             ; 86C3
    lda  $0300,y                    ; 86C4
    and  #$70                       ; 86C7
    sta  $63                        ; 86C9
    iny                             ; 86CB
    iny                             ; 86CC
    ldx  #$00                       ; 86CD
    lda  $077A,x                    ; 86CF
    sta  $25                        ; 86D2
    inx                             ; 86D4
    lda  $077A,x                    ; 86D5
    sta  $26                        ; 86D8
    jsr  $0120                      ; 86DA
    and  #$F0                       ; 86DD
    sta  $5F                        ; 86DF
    iny                             ; 86E1
    jsr  $0120                      ; 86E2
    sta  $60                        ; 86E5
    iny                             ; 86E7
    jsr  $0120                      ; 86E8
    and  #$F0                       ; 86EB
    sta  $61                        ; 86ED
    iny                             ; 86EF
    jsr  $0120                      ; 86F0
    sta  $62                        ; 86F3
    dey                             ; 86F5
    dey                             ; 86F6
    dey                             ; 86F7
    lda  $0300,y                    ; 86F8
    sec                             ; 86FB
    sbc  $5F                        ; 86FC
    sta  $5F                        ; 86FE
    iny                             ; 8700
    lda  $0300,y                    ; 8701
    sbc  $60                        ; 8704
    sta  $60                        ; 8706
    bcs  @skip                      ; 8708
    lda  $5F                        ; 870A
    eor  #$FF                       ; 870C
    clc                             ; 870E
    adc  #$01                       ; 870F
    sta  $5F                        ; 8711
    lda  $60                        ; 8713
    eor  #$FF                       ; 8715
    adc  #$00                       ; 8717
    sta  $60                        ; 8719
    lda  $5F                        ; 871B
    cmp  $63                        ; 871D
    bcc  @skip2                     ; 871F
    lda  #$00                       ; 8721
    jmp  @skip4                     ; 8723

@skip:
    lda  $5F                        ; 8726
    cmp  $63                        ; 8728
    bcc  @skip2                     ; 872A
    lda  #$01                       ; 872C
    jmp  @skip4                     ; 872E

@skip2:
    iny                             ; 8731
    lda  $0300,y                    ; 8732
    sec                             ; 8735
    sbc  $61                        ; 8736
    sta  $61                        ; 8738
    iny                             ; 873A
    lda  $0300,y                    ; 873B
    sbc  $62                        ; 873E
    sta  $62                        ; 8740
    bcs  @skip3                     ; 8742
    lda  $61                        ; 8744
    eor  #$FF                       ; 8746
    clc                             ; 8748
    adc  #$01                       ; 8749
    sta  $61                        ; 874B
    lda  $62                        ; 874D
    eor  #$FF                       ; 874F
    adc  #$00                       ; 8751
    sta  $62                        ; 8753
    lda  $61                        ; 8755
    cmp  $63                        ; 8757
    bcc  @skip5                     ; 8759
    lda  #$02                       ; 875B
    jmp  @skip4                     ; 875D

@skip3:
    lda  $61                        ; 8760
    cmp  $63                        ; 8762
    bcc  @skip5                     ; 8764
    lda  #$03                       ; 8766
@skip4:
    tax                             ; 8768
    pla                             ; 8769
    pha                             ; 876A
    tay                             ; 876B
    iny                             ; 876C
    lda  $64                        ; 876D
    asl  a                          ; 876F
    asl  a                          ; 8770
    sta  $64                        ; 8771
    txa                             ; 8773
    clc                             ; 8774
    adc  $64                        ; 8775
    tax                             ; 8777
    lda  NpcHomePoses,x                    ; 8778
    sta  $0300,y                    ; 877B
@skip5:
    pla                             ; 877E
    tay                             ; 877F
    rts                             ; 8780

NpcTurnInPlace:
    iny                             ; 8781
    lda  $0300,y                    ; 8782
    tax                             ; 8785
    lda  NpcTurnPoses,x                    ; 8786
    sta  $0300,y                    ; 8789
    dey                             ; 878C
    lda  $0300,y                    ; 878D
    and  #$DF                       ; 8790
    sta  $0300,y                    ; 8792
    rts                             ; 8795

; pose -> next pose for walk kind 3 (turns in place: 0->3, 1->2, 2->1, 3->0; rest 0)
NpcTurnPoses:
    .byte $03,$02,$01,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00; 8796
    .byte $00                                                       ; 87A6
NpcOnScreen:
    txa                             ; 87A7
    pha                             ; 87A8
    tya                             ; 87A9
    pha                             ; 87AA
    lda  $0304                      ; 87AB
    clc                             ; 87AE
    adc  zp_cam_x_lo                ; 87AF
    sta  $5F                        ; 87B1
    lda  #$00                       ; 87B3
    adc  zp_cam_x_hi                ; 87B5
    sta  $60                        ; 87B7
    lda  $0306                      ; 87B9
    clc                             ; 87BC
    adc  zp_cam_y_lo                ; 87BD
    sta  $61                        ; 87BF
    lda  #$00                       ; 87C1
    adc  zp_cam_y_hi                ; 87C3
    sta  $62                        ; 87C5
    iny                             ; 87C7
    iny                             ; 87C8
    lda  $0300,y                    ; 87C9
    sec                             ; 87CC
    sbc  $5F                        ; 87CD
    sta  $5F                        ; 87CF
    iny                             ; 87D1
    lda  $0300,y                    ; 87D2
    sbc  $60                        ; 87D5
    sta  $60                        ; 87D7
    bcs  @skip                      ; 87D9
    lda  $5F                        ; 87DB
    eor  #$FF                       ; 87DD
    clc                             ; 87DF
    adc  #$01                       ; 87E0
    sta  $5F                        ; 87E2
    lda  $60                        ; 87E4
    eor  #$FF                       ; 87E6
    adc  #$00                       ; 87E8
    sta  $60                        ; 87EA
    lda  #$00                       ; 87EC
    sta  $5E                        ; 87EE
    beq  @skip2                     ; 87F0
@skip:
    lda  #$01                       ; 87F2
    sta  $5E                        ; 87F4
@skip2:
    iny                             ; 87F6
    lda  $0300,y                    ; 87F7
    sec                             ; 87FA
    sbc  $61                        ; 87FB
    sta  $61                        ; 87FD
    iny                             ; 87FF
    lda  $0300,y                    ; 8800
    sbc  $62                        ; 8803
    sta  $62                        ; 8805
    bcs  @skip3                     ; 8807
    lda  $61                        ; 8809
    eor  #$FF                       ; 880B
    clc                             ; 880D
    adc  #$01                       ; 880E
    sta  $61                        ; 8810
    lda  $62                        ; 8812
    eor  #$FF                       ; 8814
    adc  #$00                       ; 8816
    sta  $62                        ; 8818
    lda  #$00                       ; 881A
    sta  $64                        ; 881C
    beq  @skip4                     ; 881E
@skip3:
    lda  #$01                       ; 8820
    sta  $64                        ; 8822
@skip4:
    lda  $60                        ; 8824
    cmp  #$02                       ; 8826
    bcs  @skip10                    ; 8828
    lda  $62                        ; 882A
    cmp  #$02                       ; 882C
    bcs  @skip10                    ; 882E
    lda  $5F                        ; 8830
    cmp  $7A                        ; 8832
    bcs  @skip9                     ; 8834
    lda  $61                        ; 8836
    cmp  $7A                        ; 8838
    bcs  @skip9                     ; 883A
    pla                             ; 883C
    pha                             ; 883D
    tay                             ; 883E
    dey                             ; 883F
    lda  $5F                        ; 8840
    cmp  $61                        ; 8842
    bcc  @skip6                     ; 8844
    lda  $5E                        ; 8846
    bne  @skip5                     ; 8848
    lda  #$00                       ; 884A
    jmp  @skip8                     ; 884C

@skip5:
    lda  #$01                       ; 884F
    jmp  @skip8                     ; 8851

@skip6:
    lda  $64                        ; 8854
    bne  @skip7                     ; 8856
    lda  #$02                       ; 8858
    jmp  @skip8                     ; 885A

@skip7:
    lda  #$03                       ; 885D
    jmp  @skip8                     ; 885F

@skip8:
    tax                             ; 8862
    lda  $63                        ; 8863
    asl  a                          ; 8865
    asl  a                          ; 8866
    sta  $63                        ; 8867
    txa                             ; 8869
    clc                             ; 886A
    adc  $63                        ; 886B
    tax                             ; 886D
    lda  NpcHomePoses,x                    ; 886E
    sta  $0300,y                    ; 8871
    jmp  @skip10                    ; 8874

@skip9:
    pla                             ; 8877
    tay                             ; 8878
    pla                             ; 8879
    tax                             ; 887A
    sec                             ; 887B
    rts                             ; 887C

@skip10:
    pla                             ; 887D
    tay                             ; 887E
    pla                             ; 887F
    tax                             ; 8880
    clc                             ; 8881
    rts                             ; 8882

; 7 rows of 4 poses: row = $64 (from the actor's walk kind), column = direction back home (0-3): the pose NpcFaceHome gives a walker that went past its range
NpcHomePoses:
    .byte $02,$0B,$05,$08                                       ; 8883 row 0
    .byte $02,$07,$03,$04                                       ; 8887 row 1
    .byte $00,$07,$03,$06                                       ; 888B row 2
    .byte $00,$03,$01,$02                                       ; 888F row 3
    .byte $00,$00,$00,$00                                       ; 8893 row 4
    .byte $00,$07,$03,$04                                       ; 8897 row 5
    .byte $00,$00,$01,$01                                       ; 889B row 6
NpcOnSchedule:
    tya                             ; 889F
    pha                             ; 88A0
    ldy  #$10                       ; 88A1
@loop:
    lda  NpcSchedules,x                    ; 88A3
    inx                             ; 88A6
    cmp  $74                        ; 88A7
    beq  @skip                      ; 88A9
    dey                             ; 88AB
    bne  @loop                      ; 88AC
    pla                             ; 88AE
    tay                             ; 88AF
    clc                             ; 88B0
    rts                             ; 88B1

@skip:
    pla                             ; 88B2
    tay                             ; 88B3
    sec                             ; 88B4
    rts                             ; 88B5

NpcPickWalkers:
    lda  $74                        ; 88B6
    cmp  #$50                       ; 88B8
    bcc  @skip                      ; 88BA
    lda  #$00                       ; 88BC
    sta  $74                        ; 88BE
@skip:
    ldy  #$00                       ; 88C0
@loop:
    lda  $0300,y                    ; 88C2
    cmp  #$FF                       ; 88C5
    beq  @done                      ; 88C7
    and  #$DF                       ; 88C9
    sta  $0300,y                    ; 88CB
    lda  $0300,y                    ; 88CE
    and  #$1F                       ; 88D1
    cmp  #$07                       ; 88D3
    bcs  @skip3                     ; 88D5
    sta  $63                        ; 88D7
    iny                             ; 88D9
    iny                             ; 88DA
    lda  $0300,y                    ; 88DB
    bmi  @skip2                     ; 88DE
    beq  @skip2                     ; 88E0
    and  #$0F                       ; 88E2
    sec                             ; 88E4
    sbc  #$01                       ; 88E5
    pha                             ; 88E7
    iny                             ; 88E8
    iny                             ; 88E9
    lda  $0300,y                    ; 88EA
    and  #$F0                       ; 88ED
    sta  $0300,y                    ; 88EF
    iny                             ; 88F2
    iny                             ; 88F3
    lda  $0300,y                    ; 88F4
    and  #$F0                       ; 88F7
    sta  $0300,y                    ; 88F9
    dey                             ; 88FC
    dey                             ; 88FD
    dey                             ; 88FE
    dey                             ; 88FF
    pla                             ; 8900
    asl  a                          ; 8901
    asl  a                          ; 8902
    asl  a                          ; 8903
    asl  a                          ; 8904
    tax                             ; 8905
    jsr  NpcOnScreen                    ; 8906
    bcc  @skip2                     ; 8909
    jsr  NpcOnSchedule                    ; 890B
    bcc  @skip2                     ; 890E
    dey                             ; 8910
    dey                             ; 8911
    lda  $0300,y                    ; 8912
    ora  #$20                       ; 8915
    sta  $0300,y                    ; 8917
    jmp  @skip3                     ; 891A

@skip2:
    dey                             ; 891D
    dey                             ; 891E
@skip3:
    tya                             ; 891F
    clc                             ; 8920
    adc  #$0A                       ; 8921
    tay                             ; 8923
    jmp  @loop                      ; 8924

@done:
    rts                             ; 8927

; 10 lists of 16 cycle numbers ($74): NpcOnSchedule sets carry when the cycle is in the actor's list (X = list*16)
NpcSchedules:
    .byte $00,$05,$0A,$0F,$14,$19,$1E,$23,$28,$2D,$32,$37,$3C,$41,$46,$4B; 8928 list 0
    .byte $01,$06,$0B,$10,$15,$1A,$1F,$24,$29,$2E,$33,$38,$3D,$42,$47,$4C; 8938 list 1
    .byte $02,$07,$0C,$11,$16,$1B,$20,$25,$2A,$2F,$34,$39,$3E,$43,$48,$4D; 8948 list 2
    .byte $03,$08,$0D,$12,$17,$1C,$21,$26,$2B,$30,$35,$3A,$3F,$44,$49,$4E; 8958 list 3
    .byte $04,$09,$0E,$13,$18,$1D,$22,$27,$2C,$31,$36,$3B,$40,$45,$4A,$4F; 8968 list 4
    .byte $00,$05,$0A,$0F,$14,$19,$1E,$23,$28,$2D,$32,$37,$3C,$41,$46,$4B; 8978 list 5
    .byte $01,$06,$0B,$10,$15,$1A,$1F,$24,$29,$2E,$33,$38,$3D,$42,$47,$4C; 8988 list 6
    .byte $02,$07,$0C,$11,$16,$1B,$20,$25,$2A,$2F,$34,$39,$3E,$43,$48,$4D; 8998 list 7
    .byte $03,$08,$0D,$12,$17,$1C,$21,$26,$2B,$30,$35,$3A,$3F,$44,$49,$4E; 89A8 list 8
    .byte $04,$09,$0E,$13,$18,$1D,$22,$27,$2C,$31,$36,$3B,$40,$45,$4A,$4F; 89B8 list 9
WandererCheckAhead:
    tya                             ; 89C8
    pha                             ; 89C9
    iny                             ; 89CA
    lda  $0300,y                    ; 89CB
    cmp  #$02                       ; 89CE
    bne  @skip                      ; 89D0
    jsr  NpcFreeRight                    ; 89D2
    bcs  @skip4                     ; 89D5
    pla                             ; 89D7
    pha                             ; 89D8
    tay                             ; 89D9
    iny                             ; 89DA
    lda  #$05                       ; 89DB
    sta  $0300,y                    ; 89DD
    dey                             ; 89E0
    lda  $0300,y                    ; 89E1
    and  #$DF                       ; 89E4
    sta  $0300,y                    ; 89E6
    jmp  @skip4                     ; 89E9

@skip:
    cmp  #$05                       ; 89EC
    bne  @skip2                     ; 89EE
    jsr  NpcFreeDown                    ; 89F0
    bcs  @skip4                     ; 89F3
    pla                             ; 89F5
    pha                             ; 89F6
    tay                             ; 89F7
    iny                             ; 89F8
    lda  #$0B                       ; 89F9
    sta  $0300,y                    ; 89FB
    dey                             ; 89FE
    lda  $0300,y                    ; 89FF
    and  #$DF                       ; 8A02
    sta  $0300,y                    ; 8A04
    jmp  @skip4                     ; 8A07

@skip2:
    cmp  #$08                       ; 8A0A
    bne  @skip3                     ; 8A0C
    jsr  NpcFreeUp                    ; 8A0E
    bcs  @skip4                     ; 8A11
    pla                             ; 8A13
    pha                             ; 8A14
    tay                             ; 8A15
    iny                             ; 8A16
    lda  #$02                       ; 8A17
    sta  $0300,y                    ; 8A19
    dey                             ; 8A1C
    lda  $0300,y                    ; 8A1D
    and  #$DF                       ; 8A20
    sta  $0300,y                    ; 8A22
    jmp  @skip4                     ; 8A25

@skip3:
    cmp  #$0B                       ; 8A28
    bne  @skip4                     ; 8A2A
    jsr  NpcFreeLeft                    ; 8A2C
    bcs  @skip4                     ; 8A2F
    pla                             ; 8A31
    pha                             ; 8A32
    tay                             ; 8A33
    iny                             ; 8A34
    lda  #$08                       ; 8A35
    sta  $0300,y                    ; 8A37
    dey                             ; 8A3A
    lda  $0300,y                    ; 8A3B
    and  #$DF                       ; 8A3E
    sta  $0300,y                    ; 8A40
    jmp  @skip4                     ; 8A43

@skip4:
    pla                             ; 8A46
    tay                             ; 8A47
    rts                             ; 8A48

PacerCheckH:
    tya                             ; 8A49
    pha                             ; 8A4A
    lda  $0300,y                    ; 8A4B
    cmp  #$02                       ; 8A4E
    bne  @skip                      ; 8A50
    jsr  NpcFreeRight                    ; 8A52
    bcs  @skip2                     ; 8A55
    pla                             ; 8A57
    pha                             ; 8A58
    tay                             ; 8A59
    iny                             ; 8A5A
    lda  #$07                       ; 8A5B
    sta  $0300,y                    ; 8A5D
    dey                             ; 8A60
    lda  $0300,y                    ; 8A61
    and  #$DF                       ; 8A64
    sta  $0300,y                    ; 8A66
    jmp  @skip2                     ; 8A69

@skip:
    cmp  #$07                       ; 8A6C
    bne  @skip2                     ; 8A6E
    jsr  NpcFreeLeft                    ; 8A70
    bcs  @skip2                     ; 8A73
    pla                             ; 8A75
    pha                             ; 8A76
    tay                             ; 8A77
    iny                             ; 8A78
    lda  #$02                       ; 8A79
    sta  $0300,y                    ; 8A7B
    dey                             ; 8A7E
    lda  $0300,y                    ; 8A7F
    and  #$DF                       ; 8A82
    sta  $0300,y                    ; 8A84
    jmp  @skip2                     ; 8A87

@skip2:
    pla                             ; 8A8A
    tay                             ; 8A8B
    rts                             ; 8A8C

PacerCheckV:
    tya                             ; 8A8D
    pha                             ; 8A8E
    lda  $0300,y                    ; 8A8F
    cmp  #$03                       ; 8A92
    bne  @skip                      ; 8A94
    jsr  NpcFreeDown                    ; 8A96
    bcs  @skip2                     ; 8A99
    pla                             ; 8A9B
    pha                             ; 8A9C
    tay                             ; 8A9D
    iny                             ; 8A9E
    lda  #$06                       ; 8A9F
    sta  $0300,y                    ; 8AA1
    dey                             ; 8AA4
    lda  $0300,y                    ; 8AA5
    and  #$DF                       ; 8AA8
    sta  $0300,y                    ; 8AAA
    jmp  @skip2                     ; 8AAD

@skip:
    cmp  #$06                       ; 8AB0
    bne  @skip2                     ; 8AB2
    jsr  NpcFreeUp                    ; 8AB4
    bcs  @skip2                     ; 8AB7
    pla                             ; 8AB9
    pha                             ; 8ABA
    tay                             ; 8ABB
    iny                             ; 8ABC
    lda  #$03                       ; 8ABD
    sta  $0300,y                    ; 8ABF
    dey                             ; 8AC2
    lda  $0300,y                    ; 8AC3
    and  #$DF                       ; 8AC6
    sta  $0300,y                    ; 8AC8
    jmp  @skip2                     ; 8ACB

@skip2:
    pla                             ; 8ACE
    tay                             ; 8ACF
    rts                             ; 8AD0

NpcCheckAhead:
    ldy  #$00                       ; 8AD1
@loop:
    lda  $0300,y                    ; 8AD3
    cmp  #$FF                       ; 8AD6
    beq  @done                      ; 8AD8
    and  #$20                       ; 8ADA
    beq  @skip3                     ; 8ADC
    lda  $0300,y                    ; 8ADE
    and  #$1F                       ; 8AE1
    sta  $64                        ; 8AE3
    cmp  #$00                       ; 8AE5
    bne  @skip                      ; 8AE7
    jsr  WandererCheckAhead                    ; 8AE9
    jmp  @skip3                     ; 8AEC

@skip:
    cmp  #$01                       ; 8AEF
    bne  @skip2                     ; 8AF1
    jsr  PacerCheckH                    ; 8AF3
    jmp  @skip3                     ; 8AF6

@skip2:
    cmp  #$02                       ; 8AF9
    bne  @skip3                     ; 8AFB
    jsr  PacerCheckV                    ; 8AFD
    jmp  @skip3                     ; 8B00

@skip3:
    tya                             ; 8B03
    clc                             ; 8B04
    adc  #$0A                       ; 8B05
    tay                             ; 8B07
    jmp  @loop                      ; 8B08

@done:
    rts                             ; 8B0B

Shr4_61:
    clc                             ; 8B0C
    ror  $62                        ; 8B0D
    ror  $61                        ; 8B0F
    clc                             ; 8B11
    ror  $62                        ; 8B12
    ror  $61                        ; 8B14
    clc                             ; 8B16
    ror  $62                        ; 8B17
    ror  $61                        ; 8B19
    clc                             ; 8B1B
    ror  $62                        ; 8B1C
    ror  $61                        ; 8B1E
    ldx  #$00                       ; 8B20
    lda  $0778,x                    ; 8B22
    sta  $25                        ; 8B25
    inx                             ; 8B27
    lda  $0778,x                    ; 8B28
    sta  $26                        ; 8B2B
    lda  $00                        ; 8B2D
    asl  a                          ; 8B2F
    asl  a                          ; 8B30
    asl  a                          ; 8B31
    sta  $5E                        ; 8B32
    rts                             ; 8B34

Shr4_63:
    clc                             ; 8B35
    ror  $64                        ; 8B36
    ror  $63                        ; 8B38
    clc                             ; 8B3A
    ror  $64                        ; 8B3B
    ror  $63                        ; 8B3D
    clc                             ; 8B3F
    ror  $64                        ; 8B40
    ror  $63                        ; 8B42
    clc                             ; 8B44
    ror  $64                        ; 8B45
    ror  $63                        ; 8B47
    clc                             ; 8B49
    ror  $64                        ; 8B4A
    ror  $63                        ; 8B4C
    rts                             ; 8B4E

NpcFreeLeft:
    jsr  NpcReadPos                    ; 8B4F
    lda  $61                        ; 8B52
    beq  @skip                      ; 8B54
    tax                             ; 8B56
@loop:
    lda  $25                        ; 8B57
    clc                             ; 8B59
    adc  $5E                        ; 8B5A
    sta  $25                        ; 8B5C
    lda  $26                        ; 8B5E
    adc  #$00                       ; 8B60
    sta  $26                        ; 8B62
    dex                             ; 8B64
    bne  @loop                      ; 8B65
@skip:
    jsr  Shr4_63                    ; 8B67
    bcs  @skip2                     ; 8B6A
    dec  $63                        ; 8B6C
    ldy  $63                        ; 8B6E
    jsr  $0120                      ; 8B70
    and  #$0F                       ; 8B73
    jmp  @skip3                     ; 8B75

@skip2:
    ldy  $63                        ; 8B78
    jsr  $0120                      ; 8B7A
    lsr  a                          ; 8B7D
    lsr  a                          ; 8B7E
    lsr  a                          ; 8B7F
    lsr  a                          ; 8B80
    and  #$0F                       ; 8B81
@skip3:
    cmp  #$00                       ; 8B83
    bne  @skip4                     ; 8B85
    clc                             ; 8B87
    rts                             ; 8B88

@skip4:
    sec                             ; 8B89
    rts                             ; 8B8A

NpcReadPos:
    iny                             ; 8B8B
    iny                             ; 8B8C
    iny                             ; 8B8D
    lda  $0300,y                    ; 8B8E
    sta  $63                        ; 8B91
    iny                             ; 8B93
    lda  $0300,y                    ; 8B94
    sta  $64                        ; 8B97
    iny                             ; 8B99
    lda  $0300,y                    ; 8B9A
    sta  $61                        ; 8B9D
    iny                             ; 8B9F
    lda  $0300,y                    ; 8BA0
    sta  $62                        ; 8BA3
    jsr  Shr4_61                    ; 8BA5
    rts                             ; 8BA8

NpcFreeRight:
    jsr  NpcReadPos                    ; 8BA9
    lda  $61                        ; 8BAC
    beq  @skip                      ; 8BAE
    tax                             ; 8BB0
@loop:
    lda  $25                        ; 8BB1
    clc                             ; 8BB3
    adc  $5E                        ; 8BB4
    sta  $25                        ; 8BB6
    lda  $26                        ; 8BB8
    adc  #$00                       ; 8BBA
    sta  $26                        ; 8BBC
    dex                             ; 8BBE
    bne  @loop                      ; 8BBF
@skip:
    jsr  Shr4_63                    ; 8BC1
    bcs  @skip2                     ; 8BC4
    ldy  $63                        ; 8BC6
    jsr  $0120                      ; 8BC8
    and  #$0F                       ; 8BCB
    jmp  @skip3                     ; 8BCD

@skip2:
    inc  $63                        ; 8BD0
    ldy  $63                        ; 8BD2
    jsr  $0120                      ; 8BD4
    lsr  a                          ; 8BD7
    lsr  a                          ; 8BD8
    lsr  a                          ; 8BD9
    lsr  a                          ; 8BDA
    and  #$0F                       ; 8BDB
@skip3:
    cmp  #$00                       ; 8BDD
    bne  @skip4                     ; 8BDF
    clc                             ; 8BE1
    rts                             ; 8BE2

@skip4:
    sec                             ; 8BE3
    rts                             ; 8BE4

NpcFreeUp:
    jsr  NpcReadPos                    ; 8BE5
    lda  $61                        ; 8BE8
    cmp  #$01                       ; 8BEA
    beq  @skip                      ; 8BEC
    tax                             ; 8BEE
    dex                             ; 8BEF
@loop:
    lda  $25                        ; 8BF0
    clc                             ; 8BF2
    adc  $5E                        ; 8BF3
    sta  $25                        ; 8BF5
    lda  $26                        ; 8BF7
    adc  #$00                       ; 8BF9
    sta  $26                        ; 8BFB
    dex                             ; 8BFD
    bne  @loop                      ; 8BFE
@skip:
    jsr  Shr4_63                    ; 8C00
    bcs  @skip2                     ; 8C03
    ldy  $63                        ; 8C05
    jsr  $0120                      ; 8C07
    lsr  a                          ; 8C0A
    lsr  a                          ; 8C0B
    lsr  a                          ; 8C0C
    lsr  a                          ; 8C0D
    and  #$0F                       ; 8C0E
    jmp  @skip3                     ; 8C10

@skip2:
    ldy  $63                        ; 8C13
    jsr  $0120                      ; 8C15
    and  #$0F                       ; 8C18
@skip3:
    cmp  #$00                       ; 8C1A
    bne  @skip4                     ; 8C1C
    clc                             ; 8C1E
    rts                             ; 8C1F

@skip4:
    sec                             ; 8C20
    rts                             ; 8C21

NpcFreeDown:
    jsr  NpcReadPos                    ; 8C22
    ldx  $61                        ; 8C25
    inx                             ; 8C27
@loop:
    lda  $25                        ; 8C28
    clc                             ; 8C2A
    adc  $5E                        ; 8C2B
    sta  $25                        ; 8C2D
    lda  $26                        ; 8C2F
    adc  #$00                       ; 8C31
    sta  $26                        ; 8C33
    dex                             ; 8C35
    bne  @loop                      ; 8C36
    jsr  Shr4_63                    ; 8C38
    bcs  @skip                      ; 8C3B
    ldy  $63                        ; 8C3D
    jsr  $0120                      ; 8C3F
    lsr  a                          ; 8C42
    lsr  a                          ; 8C43
    lsr  a                          ; 8C44
    lsr  a                          ; 8C45
    and  #$0F                       ; 8C46
    jmp  @skip2                     ; 8C48

@skip:
    ldy  $63                        ; 8C4B
    jsr  $0120                      ; 8C4D
    and  #$0F                       ; 8C50
@skip2:
    cmp  #$00                       ; 8C52
    bne  @skip3                     ; 8C54
    clc                             ; 8C56
    rts                             ; 8C57

@skip3:
    sec                             ; 8C58
    rts                             ; 8C59

; effect 29 then DrawMessage; no static caller
MapMessageWithSfx:
    .byte $A9,$00                                                   ; 8C5A
SfxMessageBox:
    pha                             ; 8C5C
    jsr  ClipActorsForBox                    ; 8C5D
    lda  #$1D                       ; 8C60
    jsr  PlaySfx                    ; 8C62
    jsr  WaitNMI                    ; 8C65
    lda  #$0B                       ; 8C68
    sta  $85                        ; 8C6A
    lda  #$02                       ; 8C6C
    sta  $84                        ; 8C6E
    lda  #$06                       ; 8C70
    sta  $DA                        ; 8C72
    lda  #$1C                       ; 8C74
    sta  $77                        ; 8C76
    lda  #$00                       ; 8C78
    sta  $78                        ; 8C7A
    lda  #$00                       ; 8C7C
    sta  $12                        ; 8C7E
    lda  #$00                       ; 8C80
    sta  $11                        ; 8C82
    jsr  DrawBoxRow                    ; 8C84
    lda  #$01                       ; 8C87
    sta  $11                        ; 8C89
    jsr  DrawBoxRow                    ; 8C8B
    lda  #$02                       ; 8C8E
    sta  $11                        ; 8C90
    jsr  DrawBoxRow                    ; 8C92
    jsr  LoadArrowTileDown                    ; 8C95
    pla                             ; 8C98
    jsr  DrawMessage                ; 8C99
    ldx  #$14                       ; 8C9C
    jsr  WaitXFrames                ; 8C9E
    rts                             ; 8CA1

OpenMessageBox:
    jsr  HidePortraitSprites                    ; 8CA2
    lda  #$FF                       ; 8CA5
    sta  $12                        ; 8CA7
    lda  #$00                       ; 8CA9
    sta  $11                        ; 8CAB
    jsr  DrawBoxRow                    ; 8CAD
    lda  #$01                       ; 8CB0
    sta  $11                        ; 8CB2
    jsr  DrawBoxRow                    ; 8CB4
    lda  #$02                       ; 8CB7
    sta  $11                        ; 8CB9
    jsr  DrawBoxRow                    ; 8CBB
    jsr  UnclipActors                    ; 8CBE
    rts                             ; 8CC1

BoxRowAddr:
    lda  zp_scroll_y                ; 8CC2
    lsr  a                          ; 8CC4
    lsr  a                          ; 8CC5
    lsr  a                          ; 8CC6
    lsr  a                          ; 8CC7
    clc                             ; 8CC8
    adc  $11                        ; 8CC9
    adc  $85                        ; 8CCB
    sta  $07                        ; 8CCD
    cmp  #$0F                       ; 8CCF
    bcc  @skip                      ; 8CD1
    sec                             ; 8CD3
    sbc  #$0F                       ; 8CD4
    sta  $07                        ; 8CD6
    pha                             ; 8CD8
    lda  zp_map_screen              ; 8CD9
    clc                             ; 8CDB
    adc  $00                        ; 8CDC
    sta  $08                        ; 8CDE
    bne  @skip2                     ; 8CE0
@skip:
    pha                             ; 8CE2
    lda  zp_map_screen              ; 8CE3
    sta  $08                        ; 8CE5
@skip2:
    lda  #$00                       ; 8CE7
    sta  $0A                        ; 8CE9
    pla                             ; 8CEB
    lsr  a                          ; 8CEC
    ror  $0A                        ; 8CED
    lsr  a                          ; 8CEF
    ror  $0A                        ; 8CF0
    sta  $09                        ; 8CF2
    rts                             ; 8CF4

DrawBoxRow:
    jsr  BoxRowAddr                    ; 8CF5
    jsr  CurrentNametable           ; 8CF8
    sta  $0B                        ; 8CFB
    lda  zp_scroll_x                ; 8CFD
    lsr  a                          ; 8CFF
    lsr  a                          ; 8D00
    lsr  a                          ; 8D01
    clc                             ; 8D02
    adc  $84                        ; 8D03
    sta  $06                        ; 8D05
    clc                             ; 8D07
    adc  $77                        ; 8D08
    cmp  #$21                       ; 8D0A
    bcs  @skip                      ; 8D0C
    lda  $77                        ; 8D0E
    sta  $0C                        ; 8D10
    lda  #$00                       ; 8D12
    sta  $0D                        ; 8D14
    ldx  #$01                       ; 8D16
    jsr  BoxRowTiles                    ; 8D18
    lda  $04                        ; 8D1B
    pha                             ; 8D1D
    lda  $05                        ; 8D1E
    pha                             ; 8D20
    jsr  CurrentAttrHi                    ; 8D21
    sta  $0B                        ; 8D24
    jsr  BoxRowAttrs                    ; 8D26
    pla                             ; 8D29
    sta  $05                        ; 8D2A
    pla                             ; 8D2C
    sta  $04                        ; 8D2D
    lda  #$03                       ; 8D2F
    sta  vram_queue                 ; 8D31
    lda  #$FF                       ; 8D34
    sta  zp_vram_queue_on           ; 8D36
    jsr  WaitNMI                    ; 8D38
    rts                             ; 8D3B

@skip:
    lda  $06                        ; 8D3C
    cmp  #$20                       ; 8D3E
    bcc  @skip2                     ; 8D40
    jmp  @skip3                     ; 8D42

@skip2:
    lda  #$20                       ; 8D45
    sec                             ; 8D47
    sbc  $06                        ; 8D48
    sta  $0C                        ; 8D4A
    lda  #$00                       ; 8D4C
    sta  $0D                        ; 8D4E
    ldx  #$01                       ; 8D50
    jsr  BoxRowTiles                    ; 8D52
    lda  $04                        ; 8D55
    pha                             ; 8D57
    lda  $05                        ; 8D58
    pha                             ; 8D5A
    jsr  CurrentAttrHi                    ; 8D5B
    sta  $0B                        ; 8D5E
    jsr  BoxRowAttrs                    ; 8D60
    lda  $77                        ; 8D63
    sec                             ; 8D65
    sbc  $0C                        ; 8D66
    sta  $0C                        ; 8D68
    lda  #$00                       ; 8D6A
    sta  $06                        ; 8D6C
    lda  $08                        ; 8D6E
    clc                             ; 8D70
    adc  #$01                       ; 8D71
    sta  $08                        ; 8D73
    jsr  OtherNametable             ; 8D75
    sta  $0B                        ; 8D78
    lda  $77                        ; 8D7A
    sec                             ; 8D7C
    sbc  $0C                        ; 8D7D
    sta  $0D                        ; 8D7F
    jsr  BoxRowTiles                    ; 8D81
    jsr  OtherAttrHi                    ; 8D84
    sta  $0B                        ; 8D87
    jsr  BoxRowAttrs                    ; 8D89
    pla                             ; 8D8C
    sta  $05                        ; 8D8D
    pla                             ; 8D8F
    sta  $04                        ; 8D90
    lda  #$06                       ; 8D92
    sta  vram_queue                 ; 8D94
    lda  #$FF                       ; 8D97
    sta  zp_vram_queue_on           ; 8D99
    jsr  WaitNMI                    ; 8D9B
    rts                             ; 8D9E

@skip3:
    sec                             ; 8D9F
    sbc  #$20                       ; 8DA0
    sta  $06                        ; 8DA2
    lda  $08                        ; 8DA4
    clc                             ; 8DA6
    adc  #$01                       ; 8DA7
    sta  $08                        ; 8DA9
    jsr  OtherNametable             ; 8DAB
    sta  $0B                        ; 8DAE
    lda  $77                        ; 8DB0
    sta  $0C                        ; 8DB2
    lda  #$00                       ; 8DB4
    sta  $0D                        ; 8DB6
    ldx  #$01                       ; 8DB8
    jsr  BoxRowTiles                    ; 8DBA
    lda  $04                        ; 8DBD
    pha                             ; 8DBF
    lda  $05                        ; 8DC0
    pha                             ; 8DC2
    jsr  OtherAttrHi                    ; 8DC3
    sta  $0B                        ; 8DC6
    jsr  BoxRowAttrs                    ; 8DC8
    pla                             ; 8DCB
    sta  $05                        ; 8DCC
    pla                             ; 8DCE
    sta  $04                        ; 8DCF
    lda  #$03                       ; 8DD1
    sta  vram_queue                 ; 8DD3
    lda  #$FF                       ; 8DD6
    sta  zp_vram_queue_on           ; 8DD8
    jsr  WaitNMI                    ; 8DDA
    rts                             ; 8DDD

BoxRowTiles:
    ldy  $11                        ; 8DDE
    beq  @skip                      ; 8DE0
@loop:
    lda  $0D                        ; 8DE2
    clc                             ; 8DE4
    adc  $77                        ; 8DE5
    adc  $77                        ; 8DE7
    sta  $0D                        ; 8DE9
    dey                             ; 8DEB
    bne  @loop                      ; 8DEC
@skip:
    lda  $12                        ; 8DEE
    beq  @skip2                     ; 8DF0
    lda  $08                        ; 8DF2
    asl  a                          ; 8DF4
    tay                             ; 8DF5
    lda  $0780,y                    ; 8DF6
    sta  $04                        ; 8DF9
    iny                             ; 8DFB
    lda  $0780,y                    ; 8DFC
    sta  $05                        ; 8DFF
    lda  $04                        ; 8E01
    clc                             ; 8E03
    adc  $0A                        ; 8E04
    sta  $04                        ; 8E06
    lda  $05                        ; 8E08
    adc  $09                        ; 8E0A
    sta  $05                        ; 8E0C
@skip2:
    lda  $0C                        ; 8E0E
    sta  vram_queue,x               ; 8E10
    inx                             ; 8E13
    lda  $0A                        ; 8E14
    clc                             ; 8E16
    adc  $06                        ; 8E17
    pha                             ; 8E19
    lda  $0B                        ; 8E1A
    adc  $09                        ; 8E1C
    sta  vram_queue,x               ; 8E1E
    inx                             ; 8E21
    pla                             ; 8E22
    sta  vram_queue,x               ; 8E23
    inx                             ; 8E26
    ldy  $0D                        ; 8E27
    lda  $12                        ; 8E29
    beq  @skip3                     ; 8E2B
    ldy  $06                        ; 8E2D
@skip3:
    lda  $0C                        ; 8E2F
    pha                             ; 8E31
@loop2:
    lda  $12                        ; 8E32
    bne  @skip8                     ; 8E34
    lda  $78                        ; 8E36
    beq  @skip4                     ; 8E38
    cmp  #$01                       ; 8E3A
    beq  @skip5                     ; 8E3C
    cmp  #$02                       ; 8E3E
    beq  @skip6                     ; 8E40
@skip4:
    lda  BoxFrame28x6,y                    ; 8E42
    jmp  @skip7                     ; 8E45

@skip5:
    lda  BoxFrame8x12,y                    ; 8E48
    jmp  @skip7                     ; 8E4B

@skip6:
    lda  BoxFrame16x4,y                    ; 8E4E
@skip7:
    clc                             ; 8E51
    adc  #$A6                       ; 8E52
    bne  @skip9                     ; 8E54
@skip8:
    jsr  $0110                      ; 8E56
@skip9:
    sta  vram_queue,x               ; 8E59
    inx                             ; 8E5C
    iny                             ; 8E5D
    dec  $0C                        ; 8E5E
    bne  @loop2                     ; 8E60
    pla                             ; 8E62
    sta  $0C                        ; 8E63
    sta  vram_queue,x               ; 8E65
    inx                             ; 8E68
    lda  $0A                        ; 8E69
    clc                             ; 8E6B
    adc  $06                        ; 8E6C
    adc  #$20                       ; 8E6E
    pha                             ; 8E70
    lda  $0B                        ; 8E71
    adc  $09                        ; 8E73
    sta  vram_queue,x               ; 8E75
    inx                             ; 8E78
    pla                             ; 8E79
    sta  vram_queue,x               ; 8E7A
    inx                             ; 8E7D
    lda  $12                        ; 8E7E
    beq  @skip10                    ; 8E80
    lda  $04                        ; 8E82
    clc                             ; 8E84
    adc  #$20                       ; 8E85
    sta  $04                        ; 8E87
    lda  $05                        ; 8E89
    adc  #$00                       ; 8E8B
    sta  $05                        ; 8E8D
@skip10:
    lda  $0D                        ; 8E8F
    clc                             ; 8E91
    adc  $77                        ; 8E92
    tay                             ; 8E94
    lda  $12                        ; 8E95
    beq  @skip11                    ; 8E97
    ldy  $06                        ; 8E99
@skip11:
    lda  $0C                        ; 8E9B
    pha                             ; 8E9D
@loop3:
    lda  $12                        ; 8E9E
    bne  @skip16                    ; 8EA0
    lda  $78                        ; 8EA2
    beq  @skip12                    ; 8EA4
    cmp  #$01                       ; 8EA6
    beq  @skip13                    ; 8EA8
    cmp  #$02                       ; 8EAA
    beq  @skip14                    ; 8EAC
@skip12:
    lda  BoxFrame28x6,y                    ; 8EAE
    jmp  @skip15                    ; 8EB1

@skip13:
    lda  BoxFrame8x12,y                    ; 8EB4
    jmp  @skip15                    ; 8EB7

@skip14:
    lda  BoxFrame16x4,y                    ; 8EBA
@skip15:
    clc                             ; 8EBD
    adc  #$A6                       ; 8EBE
    bne  @skip17                    ; 8EC0
@skip16:
    jsr  $0110                      ; 8EC2
@skip17:
    sta  vram_queue,x               ; 8EC5
    inx                             ; 8EC8
    iny                             ; 8EC9
    dec  $0C                        ; 8ECA
    bne  @loop3                     ; 8ECC
    pla                             ; 8ECE
    sta  $0C                        ; 8ECF
    rts                             ; 8ED1

; box frame style 0 ($78=0): 6 rows of 28 cells, value + A6 = tile (1-3 top, 4-6 middle, 7-9 bottom); the dialogue box (8C76: $77=1C wide)
BoxFrame28x6:
    .byte $01,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02; 8ED2
    .byte $02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$03,$04,$05,$05,$05; 8EE2
    .res 23, $05                                                    ; 8EF2
    .byte $06,$04,$05,$05,$05,$05,$05,$05,$05,$05,$05,$05,$05,$05,$05,$05; 8F09
    .byte $05,$05,$05,$05,$05,$05,$05,$05,$05,$05,$05,$05,$06,$04,$05,$05; 8F19
    .res 24, $05                                                    ; 8F29
    .byte $06,$04,$05,$05,$05,$05,$05,$05,$05,$05,$05,$05,$05,$05,$05,$05; 8F41
    .byte $05,$05,$05,$05,$05,$05,$05,$05,$05,$05,$05,$05,$06,$07,$08,$08; 8F51
    .res 24, $08                                                    ; 8F61
    .byte $09                                                       ; 8F79
; box frame style 1 ($78=1): 12 rows of 8 cells, value + A6 = tile; the old text box's choice window (9863: $77=08)
BoxFrame8x12:
    .byte $01,$02,$02,$02,$02,$02,$02,$03,$04,$05,$05,$05,$05,$05,$05,$06; 8F7A
    .byte $04,$05,$05,$05,$05,$05,$05,$06,$04,$05,$05,$05,$05,$05,$05,$06; 8F8A
    .byte $04,$05,$05,$05,$05,$05,$05,$06,$04,$05,$05,$05,$05,$05,$05,$06; 8F9A
    .byte $04,$05,$05,$05,$05,$05,$05,$06,$04,$05,$05,$05,$05,$05,$05,$06; 8FAA
    .byte $04,$05,$05,$05,$05,$05,$05,$06,$04,$05,$05,$05,$05,$05,$05,$06; 8FBA
    .byte $04,$05,$05,$05,$05,$05,$05,$06,$07,$08,$08,$08,$08,$08,$08,$09; 8FCA
; A = 20 or 24 (PPUCTRL bit 0)
CurrentNametable:
    lda  zp_ppuctrl                 ; 8FDA
    and  #$01                       ; 8FDC
    bne  @skip                      ; 8FDE
    lda  #$20                       ; 8FE0
    bne  @done                      ; 8FE2
@skip:
    lda  #$24                       ; 8FE4
@done:
    rts                             ; 8FE6

; A = 24 or 20
OtherNametable:
    lda  zp_ppuctrl                 ; 8FE7
    and  #$01                       ; 8FE9
    bne  @skip                      ; 8FEB
    lda  #$24                       ; 8FED
    bne  @done                      ; 8FEF
@skip:
    lda  #$20                       ; 8FF1
@done:
    rts                             ; 8FF3

CurrentAttrHi:
    lda  zp_ppuctrl                 ; 8FF4
    and  #$01                       ; 8FF6
    bne  @skip                      ; 8FF8
    lda  #$23                       ; 8FFA
    bne  @done                      ; 8FFC
@skip:
    lda  #$27                       ; 8FFE
@done:
    rts                             ; 9000

OtherAttrHi:
    lda  zp_ppuctrl                 ; 9001
    and  #$01                       ; 9003
    bne  @skip                      ; 9005
    lda  #$27                       ; 9007
    bne  @done                      ; 9009
@skip:
    lda  #$23                       ; 900B
@done:
    rts                             ; 900D

BoxRowAttrs:
    lda  $08                        ; 900E
    asl  a                          ; 9010
    tay                             ; 9011
    lda  $07A8,y                    ; 9012
    sta  $04                        ; 9015
    iny                             ; 9017
    lda  $07A8,y                    ; 9018
    sta  $05                        ; 901B
    lda  $07                        ; 901D
    lsr  a                          ; 901F
    asl  a                          ; 9020
    asl  a                          ; 9021
    asl  a                          ; 9022
    sta  $0E                        ; 9023
    lda  $06                        ; 9025
    lsr  a                          ; 9027
    lsr  a                          ; 9028
    clc                             ; 9029
    adc  $0E                        ; 902A
    sta  $0E                        ; 902C
    lda  $11                        ; 902E
    bne  @skip2                     ; 9030
    lda  $07                        ; 9032
    and  #$01                       ; 9034
    bne  @skip                      ; 9036
    lda  #$0F                       ; 9038
    sta  $76                        ; 903A
    lda  #$0C                       ; 903C
    sta  $10                        ; 903E
    lda  #$03                       ; 9040
    sta  $0F                        ; 9042
    jmp  @skip4                     ; 9044

@skip:
    lda  #$F0                       ; 9047
    sta  $76                        ; 9049
    lda  #$C0                       ; 904B
    sta  $10                        ; 904D
    lda  #$30                       ; 904F
    sta  $0F                        ; 9051
    jmp  @skip4                     ; 9053

@skip2:
    lda  $07                        ; 9056
    and  #$01                       ; 9058
    bne  @skip3                     ; 905A
    lda  #$0F                       ; 905C
    sta  $76                        ; 905E
    lda  #$0C                       ; 9060
    sta  $10                        ; 9062
    lda  #$03                       ; 9064
    sta  $0F                        ; 9066
    jmp  @skip4                     ; 9068

@skip3:
    lda  #$FF                       ; 906B
    sta  $76                        ; 906D
    lda  #$CC                       ; 906F
    sta  $10                        ; 9071
    lda  #$33                       ; 9073
    sta  $0F                        ; 9075
@skip4:
    lda  $06                        ; 9077
    lsr  a                          ; 9079
    and  #$01                       ; 907A
    bne  @skip10                    ; 907C
    lda  $0C                        ; 907E
    lsr  a                          ; 9080
    lsr  a                          ; 9081
    bcc  @skip5                     ; 9082
    clc                             ; 9084
    adc  #$01                       ; 9085
@skip5:
    sta  $0D                        ; 9087
    sta  vram_queue,x               ; 9089
    inx                             ; 908C
    lda  $0B                        ; 908D
    sta  vram_queue,x               ; 908F
    inx                             ; 9092
    lda  #$C0                       ; 9093
    clc                             ; 9095
    adc  $0E                        ; 9096
    sta  vram_queue,x               ; 9098
    inx                             ; 909B
    ldy  $0E                        ; 909C
@loop:
    lda  $12                        ; 909E
    bne  @skip6                     ; 90A0
    jsr  $0110                      ; 90A2
    ora  $76                        ; 90A5
    bne  @skip7                     ; 90A7
@skip6:
    jsr  $0110                      ; 90A9
@skip7:
    sta  vram_queue,x               ; 90AC
    inx                             ; 90AF
    iny                             ; 90B0
    dec  $0D                        ; 90B1
    bne  @loop                      ; 90B3
    lda  $12                        ; 90B5
    beq  @skip8                     ; 90B7
    sec                             ; 90B9
    rts                             ; 90BA

@skip8:
    lda  $0C                        ; 90BB
    lsr  a                          ; 90BD
    lsr  a                          ; 90BE
    bcs  @skip9                     ; 90BF
    sec                             ; 90C1
    rts                             ; 90C2

@skip9:
    dey                             ; 90C3
    dex                             ; 90C4
    jsr  $0110                      ; 90C5
    ora  $0F                        ; 90C8
    sta  vram_queue,x               ; 90CA
    inx                             ; 90CD
    iny                             ; 90CE
    sec                             ; 90CF
    rts                             ; 90D0

@skip10:
    lda  $0C                        ; 90D1
    lsr  a                          ; 90D3
    lsr  a                          ; 90D4
    clc                             ; 90D5
    adc  #$01                       ; 90D6
    sta  $0D                        ; 90D8
    sta  vram_queue,x               ; 90DA
    inx                             ; 90DD
    lda  $0B                        ; 90DE
    sta  vram_queue,x               ; 90E0
    inx                             ; 90E3
    lda  #$C0                       ; 90E4
    clc                             ; 90E6
    adc  $0E                        ; 90E7
    sta  vram_queue,x               ; 90E9
    inx                             ; 90EC
    ldy  $0E                        ; 90ED
    lda  $12                        ; 90EF
    bne  @skip11                    ; 90F1
    jsr  $0110                      ; 90F3
    ora  $10                        ; 90F6
    bne  @skip12                    ; 90F8
@skip11:
    jsr  $0110                      ; 90FA
@skip12:
    sta  vram_queue,x               ; 90FD
    inx                             ; 9100
    iny                             ; 9101
    dec  $0D                        ; 9102
    bne  @skip13                    ; 9104
    sec                             ; 9106
    rts                             ; 9107

@skip13:
    lda  $12                        ; 9108
    bne  @skip14                    ; 910A
    jsr  $0110                      ; 910C
    ora  $76                        ; 910F
    bne  @skip15                    ; 9111
@skip14:
    jsr  $0110                      ; 9113
@skip15:
    sta  vram_queue,x               ; 9116
    inx                             ; 9119
    iny                             ; 911A
    dec  $0D                        ; 911B
    bne  @skip13                    ; 911D
    lda  $12                        ; 911F
    beq  @skip16                    ; 9121
    sec                             ; 9123
    rts                             ; 9124

@skip16:
    lda  $0C                        ; 9125
    lsr  a                          ; 9127
    lsr  a                          ; 9128
    bcc  @skip17                    ; 9129
    sec                             ; 912B
    rts                             ; 912C

@skip17:
    dey                             ; 912D
    dex                             ; 912E
    jsr  $0110                      ; 912F
    ora  $0F                        ; 9132
    sta  vram_queue,x               ; 9134
    inx                             ; 9137
    iny                             ; 9138
    sec                             ; 9139
    rts                             ; 913A

CopyTextStub:
    ldy  #$00                       ; 913B
@loop:
    lda  DrawCharTop_Tail2,y                    ; 913D
    sta  stub_0400,y                ; 9140
    iny                             ; 9143
    bne  @loop                      ; 9144
    rts                             ; 9146

; A=id; $56=set
DrawMessage:
    jsr  LookupString               ; 9147
    jsr  CheckPortrait              ; 914A
    bcs  @skip                      ; 914D
    lda  #$04                       ; 914F
    sta  $DA                        ; 9151
@skip:
    jsr  CopyTextStub                    ; 9153
    lda  #$00                       ; 9156
    sta  zp_text_cursor             ; 9158
    sta  $D8                        ; 915A
    sta  $6C                        ; 915C
@loop:
    lda  $6A                        ; 915E
    sta  $0141                      ; 9160
    lda  #$03                       ; 9163
    sta  $0149                      ; 9165
    ldy  #$00                       ; 9168
    jsr  FarRead_Text               ; 916A
    sta  $0D                        ; 916D
    cmp  #$0D                       ; 916F
    bne  @skip2                     ; 9171
    jmp  @skip11                    ; 9173

@skip2:
    bcs  @skip3                     ; 9176
    jmp  @skip11                    ; 9178

@skip3:
    cmp  #$B0                       ; 917B
    bcc  @skip4                     ; 917D
    iny                             ; 917F
    jsr  FarRead_Text               ; 9180
    sta  $0C                        ; 9183
    lda  #$00                       ; 9185
    sta  $53                        ; 9187
    lda  $02                        ; 9189
    clc                             ; 918B
    adc  #$02                       ; 918C
    sta  $02                        ; 918E
    lda  $03                        ; 9190
    adc  #$00                       ; 9192
    sta  $03                        ; 9194
    jmp  @skip5                     ; 9196

@skip4:
    jsr  NewlineCheck               ; 9199
    nop                             ; 919C
    lda  $02                        ; 919D
    clc                             ; 919F
    adc  #$01                       ; 91A0
    sta  $02                        ; 91A2
    lda  $03                        ; 91A4
    adc  #$00                       ; 91A6
    sta  $03                        ; 91A8
@skip5:
    lda  zp_text_cursor             ; 91AA
    cmp  #$13                       ; 91AC
    bcs  @skip6                     ; 91AE
    jsr  DrawCharTop                ; 91B0
    jmp  @skip8                     ; 91B3

@skip6:
    lda  $6C                        ; 91B6
    bne  @skip7                     ; 91B8
    lda  #$FF                       ; 91BA
    sta  $6C                        ; 91BC
    lda  #$00                       ; 91BE
    sta  $D8                        ; 91C0
    lda  #$14                       ; 91C2
    nop                             ; 91C4
    nop                             ; 91C5
@skip7:
    jsr  DrawCharRows                    ; 91C6
@skip8:
    inc  zp_text_cursor             ; 91C9
    inc  $D8                        ; 91CB
    lda  $53                        ; 91CD
    bne  @skip9                     ; 91CF
    inc  zp_text_cursor             ; 91D1
    inc  $D8                        ; 91D3
@skip9:
    lda  zp_text_cursor             ; 91D5
    cmp  #$4F                       ; 91D7
    bcs  @skip10                    ; 91D9
    jmp  @loop                      ; 91DB

@skip10:
    jsr  WaitPageButton             ; 91DE
    jsr  ClearTextRows                    ; 91E1
    lda  #$00                       ; 91E4
    sta  zp_text_cursor             ; 91E6
    sta  $D8                        ; 91E8
    sta  $6C                        ; 91EA
    jmp  @loop                      ; 91EC

@skip11:
    lda  zp_text_cursor             ; 91EF
    beq  @skip12                    ; 91F1
    jsr  WaitPageButton             ; 91F3
@skip12:
    jsr  OpenMessageBox                    ; 91F6
    rts                             ; 91F9

WaitPageButton:
    lda  #$00                       ; 91FA
    sta  $0B                        ; 91FC
    sta  $0C                        ; 91FE
    lda  #$05                       ; 9200
    sta  $0D                        ; 9202
    jsr  SetArrowPos                    ; 9204
    lda  #$0F                       ; 9207
    sta  $54                        ; 9209
@loop:
    jsr  PageArrowBob                    ; 920B
    jsr  WaitNMI                    ; 920E
    dec  $54                        ; 9211
    bne  @skip                      ; 9213
    lda  #$0F                       ; 9215
    sta  $54                        ; 9217
    lda  zp_joy_new                 ; 9219
    and  #$C0                       ; 921B
    beq  @loop                      ; 921D
    bne  @skip2                     ; 921F
    lda  zp_joy                     ; 9221
    and  #$C0                       ; 9223
    beq  @loop                      ; 9225
    bne  @skip2                     ; 9227
@skip:
    lda  zp_joy_new                 ; 9229
    and  #$C0                       ; 922B
    beq  @loop                      ; 922D
@skip2:
    jsr  HideArrowSprite                    ; 922F
    rts                             ; 9232

DialogueSetPtr:
    lda  zp_dialogue_set            ; 9233
    asl  a                          ; 9235
    tax                             ; 9236
    lda  DialogueSets,x             ; 9237
    sta  $6A                        ; 923A
    lda  DialogueSetGroup,x         ; 923C
    sta  $6B                        ; 923F
    rts                             ; 9241

; 16 dialogue sets x (bank, group): DialogueSetPtr puts the bank in $6A and the group in $6B (zp_dialogue_set picks the set)
DialogueSets:
    .byte $07,$00                                               ; 9242 set 0
    .byte $07,$01                                               ; 9244 set 1
    .byte $07,$02                                               ; 9246 set 2
    .byte $0F,$00                                               ; 9248 set 3
    .byte $0F,$01                                               ; 924A set 4
    .byte $0A,$00                                               ; 924C set 5
    .byte $0A,$01                                               ; 924E set 6
    .byte $0B,$00                                               ; 9250 set 7
    .byte $0B,$01                                               ; 9252 set 8
    .byte $0B,$02                                               ; 9254 set 9
    .byte $0C,$00                                               ; 9256 set A
    .byte $0C,$01                                               ; 9258 set B
    .byte $0D,$00                                               ; 925A set C
    .byte $0D,$01                                               ; 925C set D
    .byte $0D,$02                                               ; 925E set E
    .byte $0A,$02                                               ; 9260 set F
DialogueSetGroup = DialogueSets+1
LookupString:
    pha                             ; 9262
    jsr  DialogueSetPtr                    ; 9263
    lda  #$00                       ; 9266
    sta  $02                        ; 9268
    lda  #$80                       ; 926A
    sta  $03                        ; 926C
    lda  $6B                        ; 926E
    asl  a                          ; 9270
    tay                             ; 9271
    lda  $6A                        ; 9272
    sta  $0141                      ; 9274
    lda  #$03                       ; 9277
    sta  $0149                      ; 9279
    jsr  FarRead_Text               ; 927C
    pha                             ; 927F
    iny                             ; 9280
    jsr  FarRead_Text               ; 9281
    sta  $03                        ; 9284
    pla                             ; 9286
    sta  $02                        ; 9287
    lda  #$00                       ; 9289
    sta  $6C                        ; 928B
    pla                             ; 928D
    asl  a                          ; 928E
    rol  $6C                        ; 928F
    clc                             ; 9291
    adc  $02                        ; 9292
    sta  $02                        ; 9294
    lda  $03                        ; 9296
    adc  $6C                        ; 9298
    sta  $03                        ; 929A
    ldy  #$00                       ; 929C
    jsr  FarRead_Text               ; 929E
    pha                             ; 92A1
    iny                             ; 92A2
    jsr  FarRead_Text               ; 92A3
    sta  $03                        ; 92A6
    pla                             ; 92A8
    sta  $02                        ; 92A9
    rts                             ; 92AB

DrawCharRows:
    jsr  CursorWrap                 ; 92AC
    nop                             ; 92AF
    lda  #$00                       ; 92B0
    sta  $78                        ; 92B2
    jsr  QueueCharTiles                    ; 92B4
    lda  #$02                       ; 92B7
    sta  $11                        ; 92B9
    lda  #$01                       ; 92BB
    sta  $78                        ; 92BD
    jsr  QueueCharTiles                    ; 92BF
    jmp  DrawCharTop_Tail                      ; 92C2

DrawCharTop:
    jsr  CursorWrap                 ; 92C5
    nop                             ; 92C8
    lda  #$00                       ; 92C9
    sta  $78                        ; 92CB
    jsr  QueueCharTiles                    ; 92CD
    lda  #$01                       ; 92D0
    sta  $11                        ; 92D2
    lda  #$01                       ; 92D4
    sta  $78                        ; 92D6
    jsr  QueueCharTiles                    ; 92D8
DrawCharTop_Tail:
    jsr  WideGlyphAddr03                    ; 92DB
    lda  $53                        ; 92DE
    bne  @skip2                     ; 92E0
    lda  $12                        ; 92E2
    bne  @skip                      ; 92E4
    ldx  #$0B                       ; 92E6
    lda  #$40                       ; 92E8
    sta  vram_queue,x               ; 92EA
    bne  @skip3                     ; 92ED
@skip:
    ldx  #$11                       ; 92EF
    lda  #$40                       ; 92F1
    sta  vram_queue,x               ; 92F3
    bne  @skip3                     ; 92F6
@skip2:
    ldx  #$09                       ; 92F8
    lda  #$20                       ; 92FA
    sta  vram_queue,x               ; 92FC
@skip3:
    lda  #$00                       ; 92FF
    sta  $0D                        ; 9301
    lda  zp_text_cursor             ; 9303
    asl  a                          ; 9305
    nop                             ; 9306
    nop                             ; 9307
    nop                             ; 9308
    rol  $0D                        ; 9309
    asl  a                          ; 930B
    rol  $0D                        ; 930C
    asl  a                          ; 930E
    rol  $0D                        ; 930F
    asl  a                          ; 9311
    rol  $0D                        ; 9312
    clc                             ; 9314
    adc  #$00                       ; 9315
    pha                             ; 9317
    lda  $0D                        ; 9318
    adc  #$0B                       ; 931A
    inx                             ; 931C
    sta  vram_queue,x               ; 931D
    pla                             ; 9320
    inx                             ; 9321
    sta  vram_queue,x               ; 9322
    jsr  stub_0400                  ; 9325
    lda  $53                        ; 9328
    beq  @skip4                     ; 932A
    lda  #$03                       ; 932C
    bne  @skip6                     ; 932E
@skip4:
    lda  $12                        ; 9330
    beq  @skip5                     ; 9332
    lda  #$00                       ; 9334
    sta  $12                        ; 9336
    lda  #$05                       ; 9338
    bne  @skip6                     ; 933A
@skip5:
    lda  #$03                       ; 933C
@skip6:
    sta  vram_queue                 ; 933E
    lda  #$FF                       ; 9341
    sta  zp_vram_queue_on           ; 9343
    jsr  WaitNMI                    ; 9345
    rts                             ; 9348

DrawCharTop_Tail2:
; copied to $0400 and run there
.scope
.org $0400
    lda  $43                        ; 9349 (RAM 0400)
    clc                             ; 934B (RAM 0402)
    adc  #$08                       ; 934C (RAM 0403)
    sta  M163_PRGLO                 ; 934E (RAM 0405)
    lda  $53                        ; 9351 (RAM 0408)
    beq  R0428                      ; 9353 (RAM 040A)
    ldy  #$08                       ; 9355 (RAM 040C)
    lda  #$FF                       ; 9357 (RAM 040E)
R0410:
    inx                             ; 9359 (RAM 0410)
    sta  $0710,x                    ; 935A (RAM 0411)
    dey                             ; 935D (RAM 0414)
    bne  R0410                      ; 935E (RAM 0415)
    ldy  #$08                       ; 9360 (RAM 0417)
    lda  #$00                       ; 9362 (RAM 0419)
R041B:
    inx                             ; 9364 (RAM 041B)
    sta  vram_queue,x               ; 9365 (RAM 041C)
    dey                             ; 9368 (RAM 041F)
    bne  R041B                      ; 9369 (RAM 0420)
    lda  #$01                       ; 936B (RAM 0422)
    sta  $0D                        ; 936D (RAM 0424)
    bne  R042C                      ; 936F (RAM 0426)
R0428:
    lda  #$04                       ; 9371 (RAM 0428)
    sta  $0D                        ; 9373 (RAM 042A)
R042C:
    ldy  #$00                       ; 9375 (RAM 042C)
R042E:
    lda  ($04),y                    ; 9377 (RAM 042E)
    eor  #$FF                       ; 9379 (RAM 0430)
    inx                             ; 937B (RAM 0432)
    sta  SetBank0,x                 ; 937C (RAM 0433)
    iny                             ; 937F (RAM 0436)
    cpy  #$08                       ; 9380 (RAM 0437)
    bne  R042E                      ; 9382 (RAM 0439)
    lda  #$00                       ; 9384 (RAM 043B)
R043D:
    inx                             ; 9386 (RAM 043D)
    sta  vram_queue,x               ; 9387 (RAM 043E)
    iny                             ; 938A (RAM 0441)
    cpy  #$10                       ; 938B (RAM 0442)
    bne  R043D                      ; 938D (RAM 0444)
    lda  $04                        ; 938F (RAM 0446)
    clc                             ; 9391 (RAM 0448)
    adc  #$10                       ; 9392 (RAM 0449)
    sta  $04                        ; 9394 (RAM 044B)
    lda  $05                        ; 9396 (RAM 044D)
    adc  #$00                       ; 9398 (RAM 044F)
    sta  $05                        ; 939A (RAM 0451)
    dec  $0D                        ; 939C (RAM 0453)
    bne  R042C                      ; 939E (RAM 0455)
    lda  #$03                       ; 93A0 (RAM 0457)
    sta  M163_PRGLO                 ; 93A2 (RAM 0459)
    lda  #$00                       ; 93A5 (RAM 045C)
    sta  M163_PRGHI                 ; 93A7 (RAM 045E)
    rts                             ; 93AA (RAM 0461)

.reloc
.endscope

; bank 0F 8000+ch*16
FontAddr:
    lda  #$07                       ; 93AB
    sta  $43                        ; 93AD
    lda  #$00                       ; 93AF
    sta  $0C                        ; 93B1
    lda  $0D                        ; 93B3
    asl  a                          ; 93B5
    rol  $0C                        ; 93B6
    asl  a                          ; 93B8
    rol  $0C                        ; 93B9
    asl  a                          ; 93BB
    rol  $0C                        ; 93BC
    asl  a                          ; 93BE
    rol  $0C                        ; 93BF
    clc                             ; 93C1
    adc  #$00                       ; 93C2
    sta  $04                        ; 93C4
    lda  $0C                        ; 93C6
    adc  #$80                       ; 93C8
    sta  $05                        ; 93CA
    rts                             ; 93CC

WideGlyphAddr03:
    lda  $53                        ; 93CD
    beq  @skip                      ; 93CF
    jmp  FontAddr                   ; 93D1

@skip:
    lda  #$00                       ; 93D4
    sta  $43                        ; 93D6
    lda  $0C                        ; 93D8
    sec                             ; 93DA
    sbc  #$A1                       ; 93DB
    sta  $0C                        ; 93DD
    lda  $0D                        ; 93DF
    sec                             ; 93E1
    sbc  #$B0                       ; 93E2
    sta  $0D                        ; 93E4
    beq  @skip2                     ; 93E6
    tay                             ; 93E8
    lda  #$00                       ; 93E9
    sta  $07                        ; 93EB
    sta  $0D                        ; 93ED
@loop:
    lda  $0D                        ; 93EF
    clc                             ; 93F1
    adc  #$5E                       ; 93F2
    sta  $0D                        ; 93F4
    lda  $07                        ; 93F6
    adc  #$00                       ; 93F8
    sta  $07                        ; 93FA
    dey                             ; 93FC
    bne  @loop                      ; 93FD
    lda  $0C                        ; 93FF
    clc                             ; 9401
    adc  $0D                        ; 9402
    sta  $0C                        ; 9404
    lda  $07                        ; 9406
    adc  #$00                       ; 9408
    sta  $0D                        ; 940A
    ldy  #$00                       ; 940C
@loop2:
    lda  $0D                        ; 940E
    cmp  #$04                       ; 9410
    bcc  @skip2                     ; 9412
    sec                             ; 9414
    sbc  #$04                       ; 9415
    sta  $0D                        ; 9417
    inc  $43                        ; 9419
    bne  @loop2                     ; 941B
@skip2:
    lda  $0C                        ; 941D
    pha                             ; 941F
    lsr  $0C                        ; 9420
    asl  $0C                        ; 9422
    asl  $0C                        ; 9424
    rol  $0D                        ; 9426
    asl  $0C                        ; 9428
    rol  $0D                        ; 942A
    asl  $0C                        ; 942C
    rol  $0D                        ; 942E
    asl  $0C                        ; 9430
    rol  $0D                        ; 9432
    asl  $0C                        ; 9434
    rol  $0D                        ; 9436
    lda  $0D                        ; 9438
    clc                             ; 943A
    adc  #$80                       ; 943B
    sta  $0D                        ; 943D
    sta  $05                        ; 943F
    lda  $0C                        ; 9441
    sta  $04                        ; 9443
    lda  $04                        ; 9445
    sec                             ; 9447
    sbc  #$C0                       ; 9448
    lda  $05                        ; 944A
    sbc  #$FF                       ; 944C
    bcc  @skip3                     ; 944E
    txa                             ; 9450
    pha                             ; 9451
    lda  $43                        ; 9452
    asl  a                          ; 9454
    asl  a                          ; 9455
    tax                             ; 9456
    lda  WideGlyphSlots,x                    ; 9457
    sta  $05                        ; 945A
    inx                             ; 945C
    lda  WideGlyphSlots,x                    ; 945D
    sta  $04                        ; 9460
    inx                             ; 9462
    lda  WideGlyphSlots,x                    ; 9463
    sta  $43                        ; 9466
    pla                             ; 9468
    tax                             ; 9469
@skip3:
    pla                             ; 946A
    and  #$01                       ; 946B
    beq  @done                      ; 946D
    lda  $04                        ; 946F
    clc                             ; 9471
    adc  #$08                       ; 9472
    sta  $04                        ; 9474
@done:
    rts                             ; 9476

; 8 x 4 bytes, by $43: a glyph source pointer (hi, lo: FE00-FFC0 in steps of 40) used instead when the computed one reaches FFC0 or more, then the new $43 (always 5); the fourth byte is unused
WideGlyphSlots:
    .byte $FE,$00,$05,$00,$FE,$40,$05,$00,$FE,$80,$05,$00,$FE,$C0,$05,$00; 9477
    .byte $FF,$00,$05,$00,$FF,$40,$05,$00,$FF,$80,$05,$00,$FF,$C0,$05,$00; 9487
QueueCharTiles:
    jsr  BoxRowAddr                    ; 9497
    jsr  CurrentNametable           ; 949A
    sta  $0B                        ; 949D
    lda  #$00                       ; 949F
    sta  $12                        ; 94A1
    lda  zp_scroll_x                ; 94A3
    lsr  a                          ; 94A5
    lsr  a                          ; 94A6
    lsr  a                          ; 94A7
    clc                             ; 94A8
    adc  $84                        ; 94A9
    adc  $DA                        ; 94AB
    adc  $D8                        ; 94AD
    sta  $06                        ; 94AF
    cmp  #$20                       ; 94B1
    bcc  @skip                      ; 94B3
    sbc  #$20                       ; 94B5
    sta  $06                        ; 94B7
    jsr  OtherNametable             ; 94B9
    sta  $0B                        ; 94BC
    bne  @skip2                     ; 94BE
@skip:
    cmp  #$1F                       ; 94C0
    bne  @skip2                     ; 94C2
    lda  $53                        ; 94C4
    bne  @skip2                     ; 94C6
    lda  #$FF                       ; 94C8
    sta  $12                        ; 94CA
@skip2:
    lda  $78                        ; 94CC
    bne  @skip6                     ; 94CE
    ldx  #$01                       ; 94D0
    lda  $53                        ; 94D2
    bne  @skip3                     ; 94D4
    lda  $12                        ; 94D6
    bne  @skip3                     ; 94D8
    lda  #$02                       ; 94DA
    sta  vram_queue,x               ; 94DC
    bne  @skip4                     ; 94DF
@skip3:
    lda  #$01                       ; 94E1
    sta  vram_queue,x               ; 94E3
@skip4:
    lda  $0A                        ; 94E6
    clc                             ; 94E8
    adc  $06                        ; 94E9
    adc  #$20                       ; 94EB
    pha                             ; 94ED
    lda  $0B                        ; 94EE
    adc  $09                        ; 94F0
    inx                             ; 94F2
    sta  vram_queue,x               ; 94F3
    pla                             ; 94F6
    inx                             ; 94F7
    sta  vram_queue,x               ; 94F8
    jsr  QueueCharAttrBits                    ; 94FB
    clc                             ; 94FE
    adc  #$B0                       ; 94FF
    tay                             ; 9501
    inx                             ; 9502
    sta  vram_queue,x               ; 9503
    lda  $53                        ; 9506
    bne  @done                      ; 9508
    lda  $12                        ; 950A
    bne  @skip5                     ; 950C
    iny                             ; 950E
    inx                             ; 950F
    tya                             ; 9510
    sta  vram_queue,x               ; 9511
@done:
    rts                             ; 9514

@skip5:
    jsr  QueueGlyphWrapLow                    ; 9515
    rts                             ; 9518

@skip6:
    lda  $53                        ; 9519
    bne  @skip7                     ; 951B
    lda  $12                        ; 951D
    bne  @skip7                     ; 951F
    ldx  #$06                       ; 9521
    lda  #$02                       ; 9523
    sta  vram_queue,x               ; 9525
    bne  @skip8                     ; 9528
@skip7:
    ldx  #$05                       ; 952A
    lda  #$01                       ; 952C
    sta  vram_queue,x               ; 952E
@skip8:
    lda  $0702                      ; 9531
    sta  $0706                      ; 9534
    lda  $0703                      ; 9537
    sta  $0707                      ; 953A
    lda  $0704                      ; 953D
    sta  $0708                      ; 9540
    inx                             ; 9543
    inx                             ; 9544
    inx                             ; 9545
    iny                             ; 9546
    iny                             ; 9547
    iny                             ; 9548
    nop                             ; 9549
    nop                             ; 954A
    nop                             ; 954B
    nop                             ; 954C
    nop                             ; 954D
    nop                             ; 954E
    nop                             ; 954F
    nop                             ; 9550
    nop                             ; 9551
    nop                             ; 9552
    nop                             ; 9553
    nop                             ; 9554
    nop                             ; 9555
    lda  $53                        ; 9556
    bne  @done2                     ; 9558
    lda  $12                        ; 955A
    bne  @skip9                     ; 955C
    iny                             ; 955E
    inx                             ; 955F
    tya                             ; 9560
    sta  vram_queue,x               ; 9561
@done2:
    rts                             ; 9564

@skip9:
    jsr  QueueGlyphWrapHigh                    ; 9565
    rts                             ; 9568

QueueGlyphWrapLow:
    jsr  OtherNametable             ; 9569
    sta  $0B                        ; 956C
    ldx  #$09                       ; 956E
    lda  #$01                       ; 9570
    sta  vram_queue,x               ; 9572
    lda  $0A                        ; 9575
    clc                             ; 9577
    adc  #$20                       ; 9578
    pha                             ; 957A
    lda  $0B                        ; 957B
    adc  $09                        ; 957D
    inx                             ; 957F
    sta  vram_queue,x               ; 9580
    pla                             ; 9583
    inx                             ; 9584
    sta  vram_queue,x               ; 9585
    lda  zp_text_cursor             ; 9588
    asl  a                          ; 958A
    clc                             ; 958B
    adc  #$B0                       ; 958C
    tay                             ; 958E
    iny                             ; 958F
    tya                             ; 9590
    inx                             ; 9591
    sta  vram_queue,x               ; 9592
    rts                             ; 9595

QueueGlyphWrapHigh:
    jsr  OtherNametable             ; 9596
    sta  $0B                        ; 9599
    ldx  #$0D                       ; 959B
    lda  #$01                       ; 959D
    sta  vram_queue,x               ; 959F
    lda  $0B                        ; 95A2
    clc                             ; 95A4
    adc  $09                        ; 95A5
    inx                             ; 95A7
    sta  vram_queue,x               ; 95A8
    lda  $0A                        ; 95AB
    inx                             ; 95AD
    sta  vram_queue,x               ; 95AE
    lda  zp_text_cursor             ; 95B1
    asl  a                          ; 95B3
    clc                             ; 95B4
    adc  #$B0                       ; 95B5
    tay                             ; 95B7
    iny                             ; 95B8
    iny                             ; 95B9
    iny                             ; 95BA
    inx                             ; 95BB
    tya                             ; 95BC
    sta  vram_queue,x               ; 95BD
    rts                             ; 95C0

ClearTextRows:
    lda  #$00                       ; 95C1
    sta  $11                        ; 95C3
    lda  #$00                       ; 95C5
    sta  $78                        ; 95C7
    jsr  ClearTextRow                    ; 95C9
    lda  #$01                       ; 95CC
    sta  $11                        ; 95CE
    lda  #$01                       ; 95D0
    sta  $78                        ; 95D2
    jsr  ClearTextRow                    ; 95D4
    lda  #$01                       ; 95D7
    sta  $11                        ; 95D9
    lda  #$00                       ; 95DB
    sta  $78                        ; 95DD
    jsr  ClearTextRow                    ; 95DF
    lda  #$02                       ; 95E2
    sta  $11                        ; 95E4
    lda  #$01                       ; 95E6
    sta  $78                        ; 95E8
    jsr  ClearTextRow                    ; 95EA
    rts                             ; 95ED

ClearTextRow:
    jsr  BoxRowAddr                    ; 95EE
    lda  zp_scroll_x                ; 95F1
    lsr  a                          ; 95F3
    lsr  a                          ; 95F4
    lsr  a                          ; 95F5
    clc                             ; 95F6
    adc  $84                        ; 95F7
    adc  $DA                        ; 95F9
    sta  $06                        ; 95FB
    adc  #$14                       ; 95FD
    cmp  #$21                       ; 95FF
    bcs  @skip                      ; 9601
    jsr  CurrentNametable           ; 9603
    sta  $0B                        ; 9606
    lda  #$14                       ; 9608
    sta  $0C                        ; 960A
    ldx  #$00                       ; 960C
    jsr  QueueClearTile                    ; 960E
    lda  #$01                       ; 9611
    sta  vram_queue                 ; 9613
    lda  #$FF                       ; 9616
    sta  zp_vram_queue_on           ; 9618
    jsr  WaitNMI                    ; 961A
    rts                             ; 961D

@skip:
    lda  $06                        ; 961E
    sec                             ; 9620
    sbc  #$20                       ; 9621
    bcc  @skip2                     ; 9623
    sta  $06                        ; 9625
    jsr  OtherNametable             ; 9627
    sta  $0B                        ; 962A
    lda  #$14                       ; 962C
    sta  $0C                        ; 962E
    ldx  #$00                       ; 9630
    jsr  QueueClearTile                    ; 9632
    lda  #$01                       ; 9635
    sta  vram_queue                 ; 9637
    lda  #$FF                       ; 963A
    sta  zp_vram_queue_on           ; 963C
    jsr  WaitNMI                    ; 963E
    rts                             ; 9641

@skip2:
    lda  #$20                       ; 9642
    sec                             ; 9644
    sbc  $06                        ; 9645
    sta  $0C                        ; 9647
    jsr  CurrentNametable           ; 9649
    sta  $0B                        ; 964C
    ldx  #$00                       ; 964E
    jsr  QueueClearTile                    ; 9650
    lda  #$14                       ; 9653
    sec                             ; 9655
    sbc  $0C                        ; 9656
    sta  $0C                        ; 9658
    lda  #$00                       ; 965A
    sta  $06                        ; 965C
    jsr  OtherNametable             ; 965E
    sta  $0B                        ; 9661
    jsr  QueueClearTile                    ; 9663
    lda  #$02                       ; 9666
    sta  vram_queue                 ; 9668
    lda  #$FF                       ; 966B
    sta  zp_vram_queue_on           ; 966D
    jsr  WaitNMI                    ; 966F
    rts                             ; 9672

QueueClearTile:
    lda  $0C                        ; 9673
    inx                             ; 9675
    sta  vram_queue,x               ; 9676
    lda  $78                        ; 9679
    bne  @skip                      ; 967B
    lda  $0A                        ; 967D
    clc                             ; 967F
    adc  $06                        ; 9680
    adc  #$20                       ; 9682
    pha                             ; 9684
    bne  @skip2                     ; 9685
@skip:
    lda  $0A                        ; 9687
    clc                             ; 9689
    adc  $06                        ; 968A
    pha                             ; 968C
@skip2:
    lda  $0B                        ; 968D
    adc  $09                        ; 968F
    inx                             ; 9691
    sta  vram_queue,x               ; 9692
    pla                             ; 9695
    inx                             ; 9696
    sta  vram_queue,x               ; 9697
    lda  $0C                        ; 969A
    sta  $0D                        ; 969C
    lda  #$AB                       ; 969E
@loop:
    inx                             ; 96A0
    sta  vram_queue,x               ; 96A1
    dec  $0D                        ; 96A4
    bne  @loop                      ; 96A6
    rts                             ; 96A8

CheckPortrait:
    ldy  #$00                       ; 96A9
    jsr  FarRead_Text               ; 96AB
    cmp  #$40                       ; 96AE
    beq  @skip                      ; 96B0
    clc                             ; 96B2
    rts                             ; 96B3

@skip:
    iny                             ; 96B4
    jsr  FarRead_Text               ; 96B5
    sec                             ; 96B8
    sbc  #$30                       ; 96B9
    nop                             ; 96BB
    nop                             ; 96BC
    nop                             ; 96BD
    nop                             ; 96BE
    nop                             ; 96BF
    nop                             ; 96C0
    nop                             ; 96C1
    nop                             ; 96C2
    nop                             ; 96C3
    nop                             ; 96C4
    nop                             ; 96C5
    nop                             ; 96C6
    nop                             ; 96C7
    nop                             ; 96C8
    nop                             ; 96C9
    nop                             ; 96CA
    nop                             ; 96CB
    nop                             ; 96CC
    nop                             ; 96CD
    nop                             ; 96CE
    nop                             ; 96CF
    nop                             ; 96D0
    nop                             ; 96D1
    nop                             ; 96D2
    nop                             ; 96D3
    nop                             ; 96D4
    nop                             ; 96D5
    nop                             ; 96D6
    nop                             ; 96D7
    nop                             ; 96D8
    nop                             ; 96D9
    nop                             ; 96DA
    nop                             ; 96DB
    nop                             ; 96DC
    nop                             ; 96DD
    nop                             ; 96DE
    nop                             ; 96DF
    nop                             ; 96E0
    nop                             ; 96E1
    nop                             ; 96E2
    nop                             ; 96E3
    nop                             ; 96E4
    sta  $07                        ; 96E5
    lda  $03                        ; 96E7
    pha                             ; 96E9
    lda  $02                        ; 96EA
    pha                             ; 96EC
    lda  $07                        ; 96ED
    jsr  LookupPortrait             ; 96EF
    jsr  PortraitTiles                    ; 96F2
    jsr  DialoguePortraitSprites                    ; 96F5
    pla                             ; 96F8
    clc                             ; 96F9
    adc  #$02                       ; 96FA
    sta  $02                        ; 96FC
    pla                             ; 96FE
    adc  #$00                       ; 96FF
    sta  $03                        ; 9701
    sec                             ; 9703
    rts                             ; 9704

PortraitTiles:
    lda  $03                        ; 9705
    pha                             ; 9707
    lda  $02                        ; 9708
    pha                             ; 970A
    lda  $02                        ; 970B
    clc                             ; 970D
    adc  #$04                       ; 970E
    sta  $02                        ; 9710
    lda  $03                        ; 9712
    adc  #$00                       ; 9714
    sta  $03                        ; 9716
    lda  #$1F                       ; 9718
    sta  $99                        ; 971A
    lda  #$00                       ; 971C
    sta  $98                        ; 971E
    lda  #$04                       ; 9720
    sta  $9C                        ; 9722
@loop:
    ldx  #$01                       ; 9724
    lda  #$40                       ; 9726
    sta  vram_queue,x               ; 9728
    inx                             ; 972B
    lda  $99                        ; 972C
    sta  vram_queue,x               ; 972E
    inx                             ; 9731
    lda  $98                        ; 9732
    sta  vram_queue,x               ; 9734
    inx                             ; 9737
    ldy  #$00                       ; 9738
@loop2:
    jsr  $0130                      ; 973A
    sta  vram_queue,x               ; 973D
    inx                             ; 9740
    iny                             ; 9741
    cpy  #$40                       ; 9742
    bne  @loop2                     ; 9744
    lda  #$01                       ; 9746
    sta  vram_queue                 ; 9748
    lda  #$FF                       ; 974B
    sta  zp_vram_queue_on           ; 974D
    jsr  WaitNMI                    ; 974F
    lda  $02                        ; 9752
    clc                             ; 9754
    adc  #$40                       ; 9755
    sta  $02                        ; 9757
    lda  $03                        ; 9759
    adc  #$00                       ; 975B
    sta  $03                        ; 975D
    lda  $98                        ; 975F
    clc                             ; 9761
    adc  #$40                       ; 9762
    sta  $98                        ; 9764
    lda  $99                        ; 9766
    adc  #$00                       ; 9768
    sta  $99                        ; 976A
    dec  $9C                        ; 976C
    bne  @loop                      ; 976E
    pla                             ; 9770
    sta  $02                        ; 9771
    pla                             ; 9773
    sta  $03                        ; 9774
    rts                             ; 9776

; bank 35
LookupPortrait:
    pha                             ; 9777
    lda  #$35                       ; 9778
    pha                             ; 977A
    lda  #>(GfxRecordTable)         ; 977B
    sta  $03                        ; 977D
    lda  #<(GfxRecordTable)         ; 977F
    sta  $02                        ; 9781
    pla                             ; 9783
    sta  $0131                      ; 9784
    lda  #$03                       ; 9787
    sta  $0139                      ; 9789
    pla                             ; 978C
    asl  a                          ; 978D
    tay                             ; 978E
    jsr  $0130                      ; 978F
    pha                             ; 9792
    iny                             ; 9793
    jsr  $0130                      ; 9794
    sta  $03                        ; 9797
    pla                             ; 9799
    sta  $02                        ; 979A
    rts                             ; 979C

DialoguePortraitSprites:
    lda  #$18                       ; 979D
    sta  zp_sprite_x                ; 979F
    lda  #$B7                       ; 97A1
    sta  zp_battle_cursor_y         ; 97A3
    lda  zp_sprite_x                ; 97A5
    sta  $9A                        ; 97A7
    lda  zp_battle_cursor_y         ; 97A9
    sta  $9B                        ; 97AB
    ldy  #$00                       ; 97AD
    sty  $6D                        ; 97AF
    ldx  #$B0                       ; 97B1
    lda  #$04                       ; 97B3
    sta  $9D                        ; 97B5
@loop:
    lda  #$04                       ; 97B7
    sta  $9C                        ; 97B9
@loop2:
    lda  $9B                        ; 97BB
    sta  $0200,x                    ; 97BD
    inx                             ; 97C0
    tya                             ; 97C1
    clc                             ; 97C2
    adc  #$F0                       ; 97C3
    sta  $0200,x                    ; 97C5
    inx                             ; 97C8
    iny                             ; 97C9
    tya                             ; 97CA
    pha                             ; 97CB
    ldy  $6D                        ; 97CC
    lda  PortraitSpriteAttrIdx,y                    ; 97CE
    tay                             ; 97D1
    jsr  $0130                      ; 97D2
    sta  $0200,x                    ; 97D5
    inx                             ; 97D8
    inc  $6D                        ; 97D9
    pla                             ; 97DB
    tay                             ; 97DC
    lda  $9A                        ; 97DD
    sta  $0200,x                    ; 97DF
    inx                             ; 97E2
    lda  $9A                        ; 97E3
    clc                             ; 97E5
    adc  #$08                       ; 97E6
    sta  $9A                        ; 97E8
    dec  $9C                        ; 97EA
    bne  @loop2                     ; 97EC
    lda  zp_sprite_x                ; 97EE
    sta  $9A                        ; 97F0
    lda  $9B                        ; 97F2
    clc                             ; 97F4
    adc  #$08                       ; 97F5
    sta  $9B                        ; 97F7
    dec  $9D                        ; 97F9
    bne  @loop                      ; 97FB
    jsr  WaitNMI                    ; 97FD
    rts                             ; 9800

; 16 portrait sprites (4 x 4, row by row, counted by $6D): Y for the far read at 0130, so row n's attribute is byte n of the portrait's data
PortraitSpriteAttrIdx:
    .byte $00,$00,$00,$00,$01,$01,$01,$01,$02,$02,$02,$02,$03,$03,$03,$03; 9801
HidePortraitSprites:
    lda  #$10                       ; 9811
    sta  $9C                        ; 9813
    ldx  #$B0                       ; 9815
    lda  #$F0                       ; 9817
@loop:
    sta  $0200,x                    ; 9819
    inx                             ; 981C
    inx                             ; 981D
    inx                             ; 981E
    inx                             ; 981F
    dec  $9C                        ; 9820
    bne  @loop                      ; 9822
    rts                             ; 9824

ClipActorsForBox:
    jsr  SetClipWindowB0                    ; 9825
    lda  #$FF                       ; 9828
    sta  $7B                        ; 982A
    jsr  DrawAllActors                    ; 982C
    rts                             ; 982F

OldTextBoxClip:
    jsr  OldTextBoxClipSet                      ; 9830
    lda  #$FF                       ; 9833
    sta  $7B                        ; 9835
    jsr  DrawAllActors              ; 9837
    rts                             ; 983A

ClipActorsForBanner:
    jsr  SetClipWindow20                    ; 983B
    lda  #$FF                       ; 983E
    sta  $7B                        ; 9840
    jsr  DrawAllActors                    ; 9842
    rts                             ; 9845

UnclipActors:
    jsr  ClearClipWindow                    ; 9846
    lda  #$FF                       ; 9849
    sta  $7B                        ; 984B
    jsr  DrawAllActors                    ; 984D
    rts                             ; 9850

OldTextBoxEntry:
    pha                             ; 9851
    jsr  OldTextBoxClip                      ; 9852
    lda  #$02                       ; 9855
    sta  $85                        ; 9857
    lda  #$14                       ; 9859
    sta  $84                        ; 985B
    lda  #$02                       ; 985D
    sta  $DA                        ; 985F
    lda  #$08                       ; 9861
    sta  $77                        ; 9863
    lda  #$01                       ; 9865
    sta  $78                        ; 9867
    lda  #$00                       ; 9869
    sta  $12                        ; 986B
    lda  #$00                       ; 986D
    sta  $11                        ; 986F
    jsr  DrawBoxRow                 ; 9871
    lda  #$01                       ; 9874
    sta  $11                        ; 9876
    jsr  DrawBoxRow                 ; 9878
    lda  #$02                       ; 987B
    sta  $11                        ; 987D
    jsr  DrawBoxRow                 ; 987F
    lda  #$03                       ; 9882
    sta  $11                        ; 9884
    jsr  DrawBoxRow                 ; 9886
    lda  #$04                       ; 9889
    sta  $11                        ; 988B
    jsr  DrawBoxRow                 ; 988D
    lda  #$05                       ; 9890
    sta  $11                        ; 9892
    jsr  DrawBoxRow                 ; 9894
    pla                             ; 9897
    jsr  OldTextBox                 ; 9898
    jsr  OldTextBoxChoice                      ; 989B
    lda  $0D                        ; 989E
    pha                             ; 98A0
    jsr  HideArrowSprite                    ; 98A1
    jsr  RestoreBoxRows                    ; 98A4
    pla                             ; 98A7
    sta  $0D                        ; 98A8
    sta  $AF                        ; 98AA
    rts                             ; 98AC

RestoreBoxRows:
    lda  #$FF                       ; 98AD
    sta  $12                        ; 98AF
    lda  #$00                       ; 98B1
    sta  $11                        ; 98B3
    jsr  DrawBoxRow                    ; 98B5
    lda  #$01                       ; 98B8
    sta  $11                        ; 98BA
    jsr  DrawBoxRow                    ; 98BC
    lda  #$02                       ; 98BF
    sta  $11                        ; 98C1
    jsr  DrawBoxRow                    ; 98C3
    lda  #$03                       ; 98C6
    sta  $11                        ; 98C8
    jsr  DrawBoxRow                    ; 98CA
    lda  #$04                       ; 98CD
    sta  $11                        ; 98CF
    jsr  DrawBoxRow                    ; 98D1
    lda  #$05                       ; 98D4
    sta  $11                        ; 98D6
    jsr  DrawBoxRow                    ; 98D8
    jsr  UnclipActors                    ; 98DB
    rts                             ; 98DE

; dead code: nothing calls or jumps here (an older text-box routine; OldTextBoxChar below is its helper)
OldTextBox:
    pha                             ; 98DF
    lda  #$00                       ; 98E0
    sta  $02                        ; 98E2
    lda  #$80                       ; 98E4
    sta  $03                        ; 98E6
    lda  #$06                       ; 98E8
    sta  $0141                      ; 98EA
    lda  #$03                       ; 98ED
    sta  $0149                      ; 98EF
    lda  zp_dialogue_set            ; 98F2
    asl  a                          ; 98F4
    tay                             ; 98F5
    jsr  FarRead_Text               ; 98F6
    pha                             ; 98F9
    iny                             ; 98FA
    jsr  FarRead_Text               ; 98FB
    sta  $03                        ; 98FE
    pla                             ; 9900
    sta  $02                        ; 9901
    lda  #$00                       ; 9903
    sta  $6C                        ; 9905
    pla                             ; 9907
    asl  a                          ; 9908
    rol  $6C                        ; 9909
    clc                             ; 990B
    adc  $02                        ; 990C
    sta  $02                        ; 990E
    lda  $03                        ; 9910
    adc  $6C                        ; 9912
    sta  $03                        ; 9914
    ldy  #$00                       ; 9916
    jsr  FarRead_Text               ; 9918
    pha                             ; 991B
    iny                             ; 991C
    jsr  FarRead_Text               ; 991D
    sta  $03                        ; 9920
    pla                             ; 9922
    sta  $02                        ; 9923
    jsr  CopyTextStub               ; 9925
    lda  #$00                       ; 9928
    sta  $53                        ; 992A
    lda  #$00                       ; 992C
    sta  zp_text_cursor             ; 992E
RestoreBoxRows_Loop:
    lda  $6A                        ; 9930
    sta  $0141                      ; 9932
    lda  #$03                       ; 9935
    sta  $0149                      ; 9937
    ldy  #$00                       ; 993A
    jsr  FarRead_Text               ; 993C
    sta  $0D                        ; 993F
    cmp  #$0D                       ; 9941
    bne  RestoreBoxRows_Skip                      ; 9943
    rts                             ; 9945

RestoreBoxRows_Skip:
    iny                             ; 9946
    jsr  FarRead_Text               ; 9947
    sta  $0C                        ; 994A
    lda  #$00                       ; 994C
    sta  $D8                        ; 994E
    jsr  OldTextBoxChar                      ; 9950
    inc  zp_text_cursor             ; 9953
    inc  zp_text_cursor             ; 9955
    lda  $6A                        ; 9957
    sta  $0141                      ; 9959
    lda  #$03                       ; 995C
    sta  $0149                      ; 995E
    ldy  #$02                       ; 9961
    jsr  FarRead_Text               ; 9963
    sta  $0D                        ; 9966
    iny                             ; 9968
    jsr  FarRead_Text               ; 9969
    sta  $0C                        ; 996C
    lda  #$02                       ; 996E
    sta  $D8                        ; 9970
    jsr  OldTextBoxChar                      ; 9972
    inc  zp_text_cursor             ; 9975
    inc  zp_text_cursor             ; 9977
    lda  $02                        ; 9979
    clc                             ; 997B
    adc  #$04                       ; 997C
    sta  $02                        ; 997E
    lda  $03                        ; 9980
    adc  #$00                       ; 9982
    sta  $03                        ; 9984
    jmp  RestoreBoxRows_Loop                      ; 9986

OldTextBoxChar:
    lda  zp_text_cursor             ; 9989
    lsr  a                          ; 998B
    lsr  a                          ; 998C
    sta  $11                        ; 998D
    lda  #$00                       ; 998F
    sta  $78                        ; 9991
    jsr  QueueCharTiles                    ; 9993
    lda  zp_text_cursor             ; 9996
    lsr  a                          ; 9998
    lsr  a                          ; 9999
    clc                             ; 999A
    adc  #$01                       ; 999B
    sta  $11                        ; 999D
    lda  #$01                       ; 999F
    sta  $78                        ; 99A1
    jsr  QueueCharTiles                    ; 99A3
    jmp  DrawCharTop_Tail                      ; 99A6

PageArrowBob:
    lda  $0B                        ; 99A9
    cmp  #$07                       ; 99AB
    bne  @skip2                     ; 99AD
    lda  #$00                       ; 99AF
    sta  $0B                        ; 99B1
    lda  $0C                        ; 99B3
    bne  @skip                      ; 99B5
    inc  $0C                        ; 99B7
    lda  $02F8                      ; 99B9
    sec                             ; 99BC
    sbc  #$01                       ; 99BD
    sta  $02F8                      ; 99BF
    rts                             ; 99C2

@skip:
    dec  $0C                        ; 99C3
    lda  $02F8                      ; 99C5
    clc                             ; 99C8
    adc  #$01                       ; 99C9
    sta  $02F8                      ; 99CB
    rts                             ; 99CE

@skip2:
    inc  $0B                        ; 99CF
    rts                             ; 99D1

OldTextBoxChoice:
    jsr  LoadArrowTileRight           ; 99D2
    lda  #$00                       ; 99D5
    sta  $0B                        ; 99D7
    sta  $0C                        ; 99D9
    lda  $AF                        ; 99DB
OldTextBoxChoice_Loop:
    sta  $0D                        ; 99DD
    jsr  SetArrowPos             ; 99DF
OldTextBoxChoice_Loop2:
    jsr  PageArrowBob               ; 99E2
    jsr  WaitNMI                    ; 99E5
    lda  $22                        ; 99E8
    lsr  a                          ; 99EA
    lsr  a                          ; 99EB
    lsr  a                          ; 99EC
    bcc  OldTextBoxChoice_Skip                      ; 99ED
    lda  $0D                        ; 99EF
    clc                             ; 99F1
    adc  #$01                       ; 99F2
    cmp  #$05                       ; 99F4
    bne  OldTextBoxChoice_Loop                      ; 99F6
    lda  #$00                       ; 99F8
    beq  OldTextBoxChoice_Loop                      ; 99FA
OldTextBoxChoice_Skip:
    lsr  a                          ; 99FC
    bcc  OldTextBoxChoice_Skip2                      ; 99FD
    lda  $0D                        ; 99FF
    sec                             ; 9A01
    sbc  #$01                       ; 9A02
    cmp  #$FF                       ; 9A04
    bne  OldTextBoxChoice_Loop                      ; 9A06
    lda  #$04                       ; 9A08
    bne  OldTextBoxChoice_Loop                      ; 9A0A
OldTextBoxChoice_Skip2:
    lsr  a                          ; 9A0C
    lsr  a                          ; 9A0D
    lsr  a                          ; 9A0E
    bcc  OldTextBoxChoice_Skip3                      ; 9A0F
    lda  #$08                       ; 9A11
    sta  $0D                        ; 9A13
    clc                             ; 9A15
    rts                             ; 9A16

OldTextBoxChoice_Skip3:
    lsr  a                          ; 9A17
    bcc  OldTextBoxChoice_Loop2                      ; 9A18
    sec                             ; 9A1A
    rts                             ; 9A1B

LoadArrowTileRight:
    ldx  #$00                       ; 9A1C
@loop:
    lda  ArrowTileRight,x                    ; 9A1E
    sta  vram_queue,x               ; 9A21
    inx                             ; 9A24
    cpx  #$14                       ; 9A25
    bne  @loop                      ; 9A27
    lda  #$FF                       ; 9A29
    sta  zp_vram_queue_on           ; 9A2B
    jsr  WaitNMI                    ; 9A2D
    rts                             ; 9A30

; VRAM queue block: sprite tile EF as a right-pointing arrow (choice cursor)
ArrowTileRight:
    .byte $01,$10,$1E,$F0                                       ; 9A31 1 write, 16 bytes, to 1EF0
    .byte $00,$00,$00,$70                                       ; 9A35 plane 0 rows 0-3
    .byte $01,$F2,$04,$08                                       ; 9A39 plane 0 rows 4-7
    .byte $08,$0C,$FE,$FF                                       ; 9A3D plane 1 rows 0-3
    .byte $FF,$FE,$0C,$08                                       ; 9A41 plane 1 rows 4-7
LoadArrowTileDown:
    ldx  #$00                       ; 9A45
@loop:
    lda  ArrowTileDown,x                    ; 9A47
    sta  vram_queue,x               ; 9A4A
    inx                             ; 9A4D
    cpx  #$14                       ; 9A4E
    bne  @loop                      ; 9A50
    lda  #$FF                       ; 9A52
    sta  zp_vram_queue_on           ; 9A54
    jsr  WaitNMI                    ; 9A56
    rts                             ; 9A59

; VRAM queue block: sprite tile EF as a down-pointing arrow (dialogue box, 8C95)
ArrowTileDown:
    .byte $01,$10,$1E,$F0                                       ; 9A5A 1 write, 16 bytes, to 1EF0
    .byte $04,$14,$14,$04                                       ; 9A5E plane 0 rows 0-3
    .byte $01,$02,$04,$08                                       ; 9A62 plane 0 rows 4-7
    .byte $3C,$3C,$3C,$3C                                       ; 9A66 plane 1 rows 0-3
    .byte $FF,$7E,$3C,$18                                       ; 9A6A plane 1 rows 4-7
SetArrowPos:
    lda  $0D                        ; 9A6E
    asl  a                          ; 9A70
    tax                             ; 9A71
    lda  ArrowPositions,x                    ; 9A72
    sta  $02FB                      ; 9A75
    inx                             ; 9A78
    lda  ArrowPositions,x                    ; 9A79
    sta  $02F8                      ; 9A7C
    lda  #$EF                       ; 9A7F
    sta  $02F9                      ; 9A81
    lda  #$00                       ; 9A84
    sta  $02FA                      ; 9A86
    jsr  WaitNMI                    ; 9A89
    rts                             ; 9A8C

; 10 x (x, y) for the arrow sprite, by $0D: 0-4 choice rows at x A8 (y 2C-6C), 5 = E0,D0, 6-9 = x 44/34, y B7/BF
ArrowPositions:
    .byte $A8,$2C                                               ; 9A8D pos 0
    .byte $A8,$3C                                               ; 9A8F pos 1
    .byte $A8,$4C                                               ; 9A91 pos 2
    .byte $A8,$5C                                               ; 9A93 pos 3
    .byte $A8,$6C                                               ; 9A95 pos 4
    .byte $E0,$D0                                               ; 9A97 pos 5
    .byte $44,$B7                                               ; 9A99 pos 6
    .byte $44,$BF                                               ; 9A9B pos 7
    .byte $34,$B7                                               ; 9A9D pos 8
    .byte $34,$BF                                               ; 9A9F pos 9
HideArrowSprite:
    lda  #$F0                       ; 9AA1
    sta  $02F8                      ; 9AA3
    rts                             ; 9AA6

; op 23/1A choice box; returns $0D = answer (0 first
OptionBox:
    pha                             ; 9AA7
    jsr  ClipActorsForBox                    ; 9AA8
    lda  #$0B                       ; 9AAB
    sta  $85                        ; 9AAD
    lda  #$02                       ; 9AAF
    sta  $84                        ; 9AB1
    lda  #$04                       ; 9AB3
    sta  $DA                        ; 9AB5
    lda  #$1C                       ; 9AB7
    sta  $77                        ; 9AB9
    lda  #$00                       ; 9ABB
    sta  $78                        ; 9ABD
    lda  #$00                       ; 9ABF
    sta  $12                        ; 9AC1
    lda  #$00                       ; 9AC3
    sta  $11                        ; 9AC5
    jsr  DrawBoxRow                    ; 9AC7
    lda  #$01                       ; 9ACA
    sta  $11                        ; 9ACC
    jsr  DrawBoxRow                    ; 9ACE
    lda  #$02                       ; 9AD1
    sta  $11                        ; 9AD3
    jsr  DrawBoxRow                    ; 9AD5
    lda  $D9                        ; 9AD8
    cmp  #$FF                       ; 9ADA
    beq  @skip                      ; 9ADC
    jsr  LookupPortrait             ; 9ADE
    jsr  PortraitTiles                    ; 9AE1
    jsr  DialoguePortraitSprites                    ; 9AE4
    lda  #$FF                       ; 9AE7
    sta  $D9                        ; 9AE9
    lda  #$06                       ; 9AEB
    sta  $DA                        ; 9AED
@skip:
    pla                             ; 9AEF
    jsr  DrawOptionText             ; 9AF0
    jsr  OptionLoop                 ; 9AF3
    lda  $0D                        ; 9AF6
    pha                             ; 9AF8
    jsr  HideArrowSprite                    ; 9AF9
    jsr  OpenMessageBox                    ; 9AFC
    ldx  #$14                       ; 9AFF
    jsr  WaitXFrames                ; 9B01
    pla                             ; 9B04
    sta  $0D                        ; 9B05
    rts                             ; 9B07

; two-option box text, 16 cells per option
DrawOptionText:
    jsr  LookupString               ; 9B08
    jsr  CopyTextStub                    ; 9B0B
    lda  #$02                       ; 9B0E
    sta  zp_text_cursor             ; 9B10
    sta  $D8                        ; 9B12
    ldy  #$00                       ; 9B14
@loop:
    lda  #$00                       ; 9B16
    sta  $53                        ; 9B18
    jsr  FarRead_Text               ; 9B1A
    sta  $0D                        ; 9B1D
    cmp  #$B0                       ; 9B1F
    bcs  @skip                      ; 9B21
    lda  #$01                       ; 9B23
    sta  $53                        ; 9B25
    bne  @skip2                     ; 9B27
@skip:
    iny                             ; 9B29
    jsr  FarRead_Text               ; 9B2A
    sta  $0C                        ; 9B2D
@skip2:
    iny                             ; 9B2F
    lda  $03                        ; 9B30
    pha                             ; 9B32
    lda  $02                        ; 9B33
    pha                             ; 9B35
    lda  $0141                      ; 9B36
    pha                             ; 9B39
    tya                             ; 9B3A
    pha                             ; 9B3B
    jsr  DrawCharTop                ; 9B3C
    pla                             ; 9B3F
    tay                             ; 9B40
    pla                             ; 9B41
    sta  $0141                      ; 9B42
    pla                             ; 9B45
    sta  $02                        ; 9B46
    pla                             ; 9B48
    sta  $03                        ; 9B49
    inc  zp_text_cursor             ; 9B4B
    inc  $D8                        ; 9B4D
    lda  $53                        ; 9B4F
    bne  @skip3                     ; 9B51
    inc  zp_text_cursor             ; 9B53
    inc  $D8                        ; 9B55
@skip3:
    lda  zp_text_cursor             ; 9B57
    cmp  #$12                       ; 9B59
    bcs  @skip4                     ; 9B5B
    jmp  @loop                      ; 9B5D

@skip4:
    lda  #$16                       ; 9B60
    sta  zp_text_cursor             ; 9B62
    lda  #$02                       ; 9B64
    sta  $D8                        ; 9B66
@loop2:
    lda  #$00                       ; 9B68
    sta  $53                        ; 9B6A
    jsr  FarRead_Text               ; 9B6C
    sta  $0D                        ; 9B6F
    cmp  #$B0                       ; 9B71
    bcs  @skip5                     ; 9B73
    lda  #$01                       ; 9B75
    sta  $53                        ; 9B77
    bne  @skip6                     ; 9B79
@skip5:
    iny                             ; 9B7B
    jsr  FarRead_Text               ; 9B7C
    sta  $0C                        ; 9B7F
@skip6:
    iny                             ; 9B81
    lda  $03                        ; 9B82
    pha                             ; 9B84
    lda  $02                        ; 9B85
    pha                             ; 9B87
    lda  $0141                      ; 9B88
    pha                             ; 9B8B
    tya                             ; 9B8C
    pha                             ; 9B8D
    jsr  DrawCharRows                    ; 9B8E
    pla                             ; 9B91
    tay                             ; 9B92
    pla                             ; 9B93
    sta  $0141                      ; 9B94
    pla                             ; 9B97
    sta  $02                        ; 9B98
    pla                             ; 9B9A
    sta  $03                        ; 9B9B
    inc  zp_text_cursor             ; 9B9D
    inc  $D8                        ; 9B9F
    lda  $53                        ; 9BA1
    bne  @skip7                     ; 9BA3
    inc  zp_text_cursor             ; 9BA5
    inc  $D8                        ; 9BA7
@skip7:
    lda  zp_text_cursor             ; 9BA9
    cmp  #$26                       ; 9BAB
    bcs  @done                      ; 9BAD
    jmp  @loop2                     ; 9BAF

@done:
    rts                             ; 9BB2

; cursor $0D 06/08 first 07/09 second; Up/Down EOR 1; A = cursor
OptionLoop:
    jsr  LoadArrowTileRight                    ; 9BB3
    lda  #$00                       ; 9BB6
    sta  $0B                        ; 9BB8
    sta  $0C                        ; 9BBA
    lda  $DA                        ; 9BBC
    cmp  #$04                       ; 9BBE
    bne  @skip                      ; 9BC0
    lda  #$08                       ; 9BC2
    bne  @skip2                     ; 9BC4
@skip:
    lda  #$06                       ; 9BC6
@skip2:
    sta  $0D                        ; 9BC8
    jsr  SetArrowPos                    ; 9BCA
@loop:
    jsr  PageArrowBob                    ; 9BCD
    jsr  WaitNMI                    ; 9BD0
    lda  zp_joy_new                 ; 9BD3
    lsr  a                          ; 9BD5
    lsr  a                          ; 9BD6
    lsr  a                          ; 9BD7
    bcc  @skip3                     ; 9BD8
    lda  $0D                        ; 9BDA
    eor  #$01                       ; 9BDC
    jmp  @skip2                     ; 9BDE

@skip3:
    lsr  a                          ; 9BE1
    bcc  @skip4                     ; 9BE2
    lda  $0D                        ; 9BE4
    eor  #$01                       ; 9BE6
    jmp  @skip2                     ; 9BE8

@skip4:
    lsr  a                          ; 9BEB
    lsr  a                          ; 9BEC
    lsr  a                          ; 9BED
    bcc  @skip5                     ; 9BEE
    lda  #$01                       ; 9BF0
    sta  $0D                        ; 9BF2
    clc                             ; 9BF4
    rts                             ; 9BF5

@skip5:
    lsr  a                          ; 9BF6
    bcc  @loop                      ; 9BF7
    lda  $0D                        ; 9BF9
    and  #$01                       ; 9BFB
    sta  $0D                        ; 9BFD
    sec                             ; 9BFF
    rts                             ; 9C00

LocationBanner:
    pha                             ; 9C01
    jsr  ClipActorsForBanner                    ; 9C02
    lda  #$02                       ; 9C05
    sta  $85                        ; 9C07
    lda  #$08                       ; 9C09
    sta  $84                        ; 9C0B
    lda  #$02                       ; 9C0D
    sta  $DA                        ; 9C0F
    lda  #$10                       ; 9C11
    sta  $77                        ; 9C13
    lda  #$02                       ; 9C15
    sta  $78                        ; 9C17
    lda  #$00                       ; 9C19
    sta  $12                        ; 9C1B
    lda  #$00                       ; 9C1D
    sta  $11                        ; 9C1F
    jsr  DrawBoxRow                    ; 9C21
    lda  #$01                       ; 9C24
    sta  $11                        ; 9C26
    jsr  DrawBoxRow                    ; 9C28
    pla                             ; 9C2B
    jsr  DrawBannerText             ; 9C2C
    ldx  #$32                       ; 9C2F
    jsr  WaitXFrames                ; 9C31
    lda  #$FF                       ; 9C34
    sta  $12                        ; 9C36
    lda  #$00                       ; 9C38
    sta  $11                        ; 9C3A
    jsr  DrawBoxRow                    ; 9C3C
    lda  #$01                       ; 9C3F
    sta  $11                        ; 9C41
    jsr  DrawBoxRow                    ; 9C43
    jsr  UnclipActors                    ; 9C46
    rts                             ; 9C49

; box frame style 2 ($78=2): 4 rows of 16 cells, value + A6 = tile
BoxFrame16x4:
    .byte $01,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$03; 9C4A
    .byte $04,$05,$05,$05,$05,$05,$05,$05,$05,$05,$05,$05,$05,$05,$05,$06; 9C5A
    .byte $04,$05,$05,$05,$05,$05,$05,$05,$05,$05,$05,$05,$05,$05,$05,$06; 9C6A
    .byte $07,$08,$08,$08,$08,$08,$08,$08,$08,$08,$08,$08,$08,$08,$08,$09; 9C7A
; location banner: one row, at most 11 cells
DrawBannerText:
    jsr  LookupString               ; 9C8A
    jsr  CopyTextStub                    ; 9C8D
    lda  #$00                       ; 9C90
    sta  zp_text_cursor             ; 9C92
    sta  $D8                        ; 9C94
@loop:
    lda  $6A                        ; 9C96
    sta  $0141                      ; 9C98
    lda  #$03                       ; 9C9B
    sta  $0149                      ; 9C9D
    ldy  #$00                       ; 9CA0
    jsr  FarRead_Text               ; 9CA2
    sta  $0D                        ; 9CA5
    cmp  #$0D                       ; 9CA7
    bne  @skip                      ; 9CA9
    jmp  @done                      ; 9CAB

@skip:
    bcs  @skip2                     ; 9CAE
    jmp  @done                      ; 9CB0

@skip2:
    cmp  #$B0                       ; 9CB3
    bcc  @skip3                     ; 9CB5
    iny                             ; 9CB7
    jsr  FarRead_Text               ; 9CB8
    sta  $0C                        ; 9CBB
    lda  #$00                       ; 9CBD
    sta  $53                        ; 9CBF
    lda  $02                        ; 9CC1
    clc                             ; 9CC3
    adc  #$02                       ; 9CC4
    sta  $02                        ; 9CC6
    lda  $03                        ; 9CC8
    adc  #$00                       ; 9CCA
    sta  $03                        ; 9CCC
    jmp  @skip4                     ; 9CCE

@skip3:
    lda  #$01                       ; 9CD1
    sta  $53                        ; 9CD3
    lda  $02                        ; 9CD5
    clc                             ; 9CD7
    adc  #$01                       ; 9CD8
    sta  $02                        ; 9CDA
    lda  $03                        ; 9CDC
    adc  #$00                       ; 9CDE
    sta  $03                        ; 9CE0
@skip4:
    jsr  DrawCharTop                ; 9CE2
    inc  zp_text_cursor             ; 9CE5
    inc  $D8                        ; 9CE7
    lda  $53                        ; 9CE9
    bne  @skip5                     ; 9CEB
    inc  zp_text_cursor             ; 9CED
    inc  $D8                        ; 9CEF
@skip5:
    lda  zp_text_cursor             ; 9CF1
    cmp  #$0B                       ; 9CF3
    bcs  @done                      ; 9CF5
    jmp  @loop                      ; 9CF7

@done:
    rts                             ; 9CFA

    .byte $A9,$00                                                   ; 9CFB
NoOp9CFD:
    rts                             ; 9CFD

; A = effect 0-44; BF/C0 = B142[A]; 6F00 = 0E
PlaySfx:
    asl  a                          ; 9CFE
    tay                             ; 9CFF
    lda  SfxTable,y                 ; 9D00
    sta  $BF                        ; 9D03
    iny                             ; 9D05
    lda  SfxTable,y                 ; 9D06
    sta  $C0                        ; 9D09
    lda  #$0E                       ; 9D0B
    sta  $6F00                      ; 9D0D
    jsr  SoundCommand               ; 9D10
    rts                             ; 9D13

; every NMI via FC18; jsr A1D3
SoundUpdate:
    jsr  SoundTick                  ; 9D14
    rts                             ; 9D17

; A = song 0-30; 6F15 = A; pointer B8A1
PlaySong:
    sta  cur_song                   ; 9D18
    asl  a                          ; 9D1B
    tay                             ; 9D1C
    lda  SongTable,y                ; 9D1D
    sta  $BF                        ; 9D20
    iny                             ; 9D22
    lda  SongTable,y                ; 9D23
    sta  $C0                        ; 9D26
    lda  #$01                       ; 9D28
    sta  $6F00                      ; 9D2A
    jsr  SoundCommand               ; 9D2D
    rts                             ; 9D30

; 6F00 = 4 -> 9E64
StopSound:
    lda  #$04                       ; 9D31
    sta  $6F00                      ; 9D33
    jsr  SoundCommand               ; 9D36
    rts                             ; 9D39

; runs 9D5F[6F00] twice
SoundCommand:
    lda  $C1                        ; 9D3A
    pha                             ; 9D3C
    lda  $C2                        ; 9D3D
    pha                             ; 9D3F
    lda  $6F00                      ; 9D40
    asl  a                          ; 9D43
    tax                             ; 9D44
    lda  SoundCommandTable,x        ; 9D45
    sta  $C1                        ; 9D48
    lda  SoundCommandTable+1,x                    ; 9D4A
    sta  $C2                        ; 9D4D
    jsr  JumpC1                    ; 9D4F
    jsr  JumpC1                    ; 9D52
    pla                             ; 9D55
    sta  $C2                        ; 9D56
    pla                             ; 9D58
    sta  $C1                        ; 9D59
    rts                             ; 9D5B

JumpC1:
    jmp  ($C1)                      ; 9D5C

; 16 routines; only 1 (9DA8) and 4 (9E64) used
SoundCommandTable:
    .word SoundCommandTable_00, SoundCommandTable_01, SoundCommandTable_02, SoundCommandTable_03                            ; 9D5F
    .word SoundCommandTable_04, SoundCommandTable_05, SoundCommandTable_06, SoundCommandTable_07                            ; 9D67
    .word SoundCommandTable_08, SoundCommandTable_09, SoundCommandTable_0A, SoundCommandTable_0B                            ; 9D6F
    .word SoundCommandTable_0C, SoundCommandTable_0D, StartSfx, SoundCommandTable_0F                         ; 9D77
SoundCommandTable_00:
    jsr  ClearSoundBusy             ; 9D7F
    lda  $BF                        ; 9D82
    sta  zp_track_lo                ; 9D84
    lda  $C0                        ; 9D86
    sta  zp_track_hi                ; 9D88
    lda  #$00                       ; 9D8A
    sta  $6EFF                      ; 9D8C
    jsr  SoundControl               ; 9D8F
    lda  #$FF                       ; 9D92
    sta  $6E0B                      ; 9D94
    lda  #$7F                       ; 9D97
    sta  $6EFF                      ; 9D99
    jsr  SoundControl               ; 9D9C
    lda  #$00                       ; 9D9F
    sta  $6E05                      ; 9DA1
    jsr  SetSoundBusy                    ; 9DA4
    rts                             ; 9DA7

SoundCommandTable_01:
    jsr  ClearSoundBusy                    ; 9DA8
    lda  $BF                        ; 9DAB
    sta  zp_track_lo                ; 9DAD
    lda  $C0                        ; 9DAF
    sta  zp_track_hi                ; 9DB1
    lda  #$00                       ; 9DB3
    sta  $6EFF                      ; 9DB5
    jsr  SoundControl               ; 9DB8
    lda  #$FF                       ; 9DBB
    sta  $6E0B                      ; 9DBD
    lda  #$7F                       ; 9DC0
    sta  $6EFF                      ; 9DC2
    jsr  SoundControl               ; 9DC5
    lda  #$FF                       ; 9DC8
    sta  $6E05                      ; 9DCA
    jsr  SetSoundBusy                    ; 9DCD
    rts                             ; 9DD0

SoundCommandTable_02:
    lda  $6F0F                      ; 9DD1
    pha                             ; 9DD4
    lda  #$00                       ; 9DD5
    sta  $6EFF                      ; 9DD7
    jsr  SoundControl               ; 9DDA
    lda  #$00                       ; 9DDD
    sta  $6E0B                      ; 9DDF
    ldx  $6F02                      ; 9DE2
    stx  $6EFF                      ; 9DE5
    txa                             ; 9DE8
    asl  a                          ; 9DE9
    clc                             ; 9DEA
    adc  $6F02                      ; 9DEB
    tax                             ; 9DEE
    lda  SfxTable,x                 ; 9DEF
    sta  $6F03                      ; 9DF2
    inx                             ; 9DF5
    lda  SfxTable,x                 ; 9DF6
    sta  zp_track_lo                ; 9DF9
    inx                             ; 9DFB
    lda  SfxTable,x                 ; 9DFC
    sta  zp_track_hi                ; 9DFF
    lda  $6EFE                      ; 9E01
    and  #$7F                       ; 9E04
    sta  $6EFE                      ; 9E06
    lda  $6F03                      ; 9E09
    jsr  StartSoundData             ; 9E0C
    pla                             ; 9E0F
    lda  #$00                       ; 9E10
    sta  $6E05                      ; 9E12
    jsr  SetSoundBusy                    ; 9E15
    rts                             ; 9E18

SoundCommandTable_03:
    jsr  ClearSoundBusy                    ; 9E19
    lda  $6F0F                      ; 9E1C
    pha                             ; 9E1F
    lda  #$00                       ; 9E20
    sta  $6EFF                      ; 9E22
    jsr  SoundControl               ; 9E25
    lda  #$00                       ; 9E28
    sta  $6E0B                      ; 9E2A
    ldx  $6F02                      ; 9E2D
    stx  $6EFF                      ; 9E30
    txa                             ; 9E33
    asl  a                          ; 9E34
    clc                             ; 9E35
    adc  $6F02                      ; 9E36
    tax                             ; 9E39
    lda  SfxTable,x                 ; 9E3A
    sta  $6F03                      ; 9E3D
    inx                             ; 9E40
    lda  SfxTable,x                 ; 9E41
    sta  zp_track_lo                ; 9E44
    inx                             ; 9E46
    lda  SfxTable,x                 ; 9E47
    sta  zp_track_hi                ; 9E4A
    lda  $6EFE                      ; 9E4C
    and  #$7F                       ; 9E4F
    sta  $6EFE                      ; 9E51
    lda  $6F03                      ; 9E54
    jsr  StartSoundData             ; 9E57
    pla                             ; 9E5A
    lda  #$FF                       ; 9E5B
    sta  $6E05                      ; 9E5D
    jsr  SetSoundBusy                    ; 9E60
    rts                             ; 9E63

SoundCommandTable_04:
    lda  #$FC                       ; 9E64
    sta  $6EFF                      ; 9E66
    jsr  SoundControl               ; 9E69
    lda  #$FD                       ; 9E6C
    sta  $6EFF                      ; 9E6E
    jsr  SoundControl               ; 9E71
    lda  $6F0E                      ; 9E74
    and  #$FE                       ; 9E77
    sta  $6F0E                      ; 9E79
    rts                             ; 9E7C

SoundCommandTable_05:
    lda  $6E06                      ; 9E7D
    sta  $6F02                      ; 9E80
    rts                             ; 9E83
SoundCommandTable_06:
    lda  $6EFE                      ; 9E84
    and  #$7F                       ; 9E87
    sta  $6EFE                      ; 9E89
    ldx  #$03                       ; 9E8C
@loop:
    lda  $6EAC,x                    ; 9E8E
    clc                             ; 9E91
    adc  $6F02                      ; 9E92
    sta  $6EAC,x                    ; 9E95
    dex                             ; 9E98
    bpl  @loop                      ; 9E99
    lda  $6EFE                      ; 9E9B
    ora  #$80                       ; 9E9E
    sta  $6EFE                      ; 9EA0
    rts                             ; 9EA3

SoundCommandTable_07:
    lda  $6EFE                      ; 9EA4
    and  #$7F                       ; 9EA7
    sta  $6EFE                      ; 9EA9
    lda  $6E39                      ; 9EAC
    clc                             ; 9EAF
    adc  $6F02                      ; 9EB0
    sta  $6E39                      ; 9EB3
    sta  $6E3A                      ; 9EB6
    lda  $6EFE                      ; 9EB9
    ora  #$80                       ; 9EBC
    sta  $6EFE                      ; 9EBE
    rts                             ; 9EC1

SoundCommandTable_08:
    lda  #$00                       ; 9EC2
    beq  SoundCommandTable_Skip                      ; 9EC4
SoundCommandTable_09:
    lda  #$01                       ; 9EC6
    bne  SoundCommandTable_Skip                      ; 9EC8
SoundCommandTable_0A:
    lda  #$03                       ; 9ECA
SoundCommandTable_Skip:
    sta  $6E09                      ; 9ECC
    lda  $6EFE                      ; 9ECF
    and  #$7F                       ; 9ED2
    sta  $6EFE                      ; 9ED4
    ldx  $6E09                      ; 9ED7
    lda  $6E64,x                    ; 9EDA
    clc                             ; 9EDD
    adc  $6F02                      ; 9EDE
    sta  $6E64,x                    ; 9EE1
    lda  $6EFE                      ; 9EE4
    ora  #$80                       ; 9EE7
    sta  $6EFE                      ; 9EE9
    rts                             ; 9EEC

; 6EFF: 00 reset FF resume FE pause FD FC FB; 1-7F start
SoundControl:
    lda  $6EFE                      ; 9EED
    and  #$7F                       ; 9EF0
    sta  $6EFE                      ; 9EF2
    ldx  $6EFF                      ; 9EF5
    beq  @skip                      ; 9EF8
    bpl  @skip8                     ; 9EFA
    inx                             ; 9EFC
    beq  @skip6                     ; 9EFD
    inx                             ; 9EFF
    beq  @skip5                     ; 9F00
    inx                             ; 9F02
    beq  @skip4                     ; 9F03
    inx                             ; 9F05
    beq  @skip3                     ; 9F06
    inx                             ; 9F08
    beq  @skip2                     ; 9F09
@skip:
    jsr  SoundReset                 ; 9F0B
    jmp  StartTracks_Tail                      ; 9F0E

@skip2:
    lda  $6EFE                      ; 9F11
    and  #$DF                       ; 9F14
    sta  $6EFE                      ; 9F16
    jmp  StartTracks_Tail2                      ; 9F19

@skip3:
    lda  $6E21                      ; 9F1C
    pha                             ; 9F1F
    jsr  SoundReset                 ; 9F20
    pla                             ; 9F23
    sta  $6E21                      ; 9F24
    jmp  StartTracks_Tail                      ; 9F27

@skip4:
    lda  $6EFE                      ; 9F2A
    ora  #$40                       ; 9F2D
    sta  $6EFE                      ; 9F2F
@skip5:
    lda  $6E20                      ; 9F32
    sta  $6E21                      ; 9F35
    lda  #$00                       ; 9F38
    sta  APUSTATUS                  ; 9F3A
    jmp  StartTracks_Tail2                      ; 9F3D

@skip6:
    lda  $6EFE                      ; 9F40
    and  #$BF                       ; 9F43
    sta  $6EFE                      ; 9F45
    lda  $6E21                      ; 9F48
    beq  @skip7                     ; 9F4B
    cmp  $6E20                      ; 9F4D
    beq  @skip7                     ; 9F50
    tax                             ; 9F52
    jmp  @skip8                     ; 9F53

@skip7:
    ldx  #$07                       ; 9F56
@loop:
    stx  $6E38                      ; 9F58
    jsr  TrackCmdD3                 ; 9F5B
    ldx  $6E38                      ; 9F5E
    dex                             ; 9F61
    cpx  #$03                       ; 9F62
    bne  @loop                      ; 9F64
    jmp  StartTracks_Tail                      ; 9F66

@skip8:
    lda  $6E0B                      ; 9F69
    bne  StartSoundData             ; 9F6C
    dex                             ; 9F6E
    txa                             ; 9F6F
    asl  a                          ; 9F70
    tax                             ; 9F71
    lda  SoundD9Entries,x                    ; 9F72
    sta  zp_track_lo                ; 9F75
    lda  SoundD9Ptrs,x                    ; 9F77
    sta  zp_track_hi                ; 9F7A
; parse song header at C7
StartSoundData:
    ldy  #$00                       ; 9F7C
    lda  (zp_track_lo),y            ; 9F7E
    bmi  @skip3                     ; 9F80
    sta  zp_snd_ptr_lo              ; 9F82
    lda  zp_track_lo                ; 9F84
    sta  $6E02                      ; 9F86
    sta  $6E18                      ; 9F89
    lda  zp_track_hi                ; 9F8C
    sta  $6E03                      ; 9F8E
    sta  $6E19                      ; 9F91
    iny                             ; 9F94
    lda  (zp_track_lo),y            ; 9F95
    bpl  @skip                      ; 9F97
    iny                             ; 9F99
    lda  (zp_track_lo),y            ; 9F9A
    sta  $6E22                      ; 9F9C
    lda  $6EFF                      ; 9F9F
    sta  $6E23                      ; 9FA2
    lda  $6EFE                      ; 9FA5
    ora  #$20                       ; 9FA8
    sta  $6EFE                      ; 9FAA
@loop:
    iny                             ; 9FAD
    lda  (zp_track_lo),y            ; 9FAE
    bmi  StartTracks                    ; 9FB0
@skip:
    tax                             ; 9FB2
    lda  zp_snd_ptr_lo              ; 9FB3
    cmp  $6E20,x                    ; 9FB5
    bcc  @skip2                     ; 9FB8
    iny                             ; 9FBA
    iny                             ; 9FBB
    bne  @loop                      ; 9FBC
@skip2:
    jmp  StartTracks_Tail2                      ; 9FBE

@skip3:
    lda  $6EFF                      ; 9FC1
    cmp  $6E20                      ; 9FC4
    bne  @skip4                     ; 9FC7
    jmp  StartTracks_Tail                      ; 9FC9

@skip4:
    sta  $6E20                      ; 9FCC
    lda  #$FF                       ; 9FCF
    sta  $6E3B                      ; 9FD1
    sta  $6E39                      ; 9FD4
    sta  $6E3A                      ; 9FD7
    lda  $6EFE                      ; 9FDA
    ora  #$02                       ; 9FDD
    and  #$BF                       ; 9FDF
    sta  $6EFE                      ; 9FE1
    lda  zp_track_lo                ; 9FE4
    sta  $6E00                      ; 9FE6
    sta  $6E18                      ; 9FE9
    lda  zp_track_hi                ; 9FEC
    sta  $6E01                      ; 9FEE
    sta  $6E19                      ; 9FF1
StartTracks:
    ldy  #$01                       ; 9FF4
    lda  (zp_track_lo),y            ; 9FF6
    bpl  @skip                      ; 9FF8
    iny                             ; 9FFA
    iny                             ; 9FFB
@skip:
    lda  (zp_track_lo),y            ; 9FFC
    bmi  StartTracks_Tail                      ; 9FFE
    tax                             ; A000
    cpx  #$04                       ; A001
    bcc  @skip2                     ; A003
    lda  zp_snd_ptr_lo              ; A005
    sta  $6E20,x                    ; A007
    bne  @skip4                     ; A00A
@skip2:
    cpx  #$03                       ; A00C
    bcs  @skip3                     ; A00E
    lda  #$1E                       ; A010
    sta  $6EC2,x                    ; A012
    lda  #$96                       ; A015
    sta  $6ECB,x                    ; A017
@skip3:
    lda  #$F0                       ; A01A
    sta  $6EA4,x                    ; A01C
    lda  #$00                       ; A01F
    sta  $6EAC,x                    ; A021
@skip4:
    iny                             ; A024
    lda  (zp_track_lo),y            ; A025
    clc                             ; A027
    adc  $6E18                      ; A028
    sta  $6E3C,x                    ; A02B
    iny                             ; A02E
    lda  (zp_track_lo),y            ; A02F
    adc  $6E19                      ; A031
    sta  $6E44,x                    ; A034
    lda  #$00                       ; A037
    sta  $6E6C,x                    ; A039
    sta  $6E74,x                    ; A03C
    sta  $6E5C,x                    ; A03F
    lda  #$01                       ; A042
    sta  $6E4C,x                    ; A044
    lda  #$80                       ; A047
    sta  $6E28,x                    ; A049
    lda  #$01                       ; A04C
    sta  $6E30,x                    ; A04E
    sta  $6E04                      ; A051
    cpx  #$04                       ; A054
    bcs  @skip5                     ; A056
    sta  $6EF4                      ; A058
    sta  $6E1C,x                    ; A05B
@skip5:
    lda  #$FF                       ; A05E
    sta  $6EF6,x                    ; A060
    sta  $6E10,x                    ; A063
    iny                             ; A066
    bne  @skip                      ; A067
StartTracks_Tail:
    lda  #$0F                       ; A069
    sta  APUSTATUS                  ; A06B
StartTracks_Tail2:
    lda  $6EFE                      ; A06E
    ora  #$80                       ; A071
    sta  $6EFE                      ; A073
    rts                             ; A076

; clear 6E00-6EFF; APU stub at 6EF0
SoundReset:
    lda  #$00                       ; A077
    sta  APUSTATUS                  ; A079
    sta  $6F11                      ; A07C
    ldx  #$00                       ; A07F
@loop:
    sta  $6E00,x                    ; A081
    inx                             ; A084
    bne  @loop                      ; A085
    lda  #$8D                       ; A087
    sta  apu_write_stub             ; A089
    lda  #$40                       ; A08C
    sta  $6EF2                      ; A08E
    lda  #$60                       ; A091
    sta  $6EF3                      ; A093
    rts                             ; A096

SetSoundBusy:
    lda  $6F0E                      ; A097
    ora  #$01                       ; A09A
    sta  $6F0E                      ; A09C
    rts                             ; A09F

ClearSoundBusy:
    lda  $6F0E                      ; A0A0
    and  #$FE                       ; A0A3
    sta  $6F0E                      ; A0A5
    rts                             ; A0A8

SoundCommandTable_0B:
    jsr  ClearSoundBusy                    ; A0A9
    lda  $6F0F                      ; A0AC
    pha                             ; A0AF
    bit  $6EFE                      ; A0B0
    bmi  @skip                      ; A0B3
    lda  #$00                       ; A0B5
    sta  $6EFF                      ; A0B7
    jsr  SoundControl               ; A0BA
@skip:
    lda  #$00                       ; A0BD
    sta  $6E0B                      ; A0BF
    ldx  $6F02                      ; A0C2
    stx  $6EFF                      ; A0C5
    txa                             ; A0C8
    asl  a                          ; A0C9
    clc                             ; A0CA
    adc  $6F02                      ; A0CB
    tax                             ; A0CE
    lda  SfxTable,x                 ; A0CF
    sta  $6F05                      ; A0D2
    inx                             ; A0D5
    lda  SfxTable,x                 ; A0D6
    sta  zp_track_lo                ; A0D9
    inx                             ; A0DB
    lda  SfxTable,x                 ; A0DC
    sta  zp_track_hi                ; A0DF
    lda  $6EFE                      ; A0E1
    and  #$7F                       ; A0E4
    sta  $6EFE                      ; A0E6
    lda  $6F05                      ; A0E9
    jsr  StartSoundData             ; A0EC
    pla                             ; A0EF
    jsr  SetSoundBusy                    ; A0F0
    rts                             ; A0F3

SoundCommandTable_0C:
    jsr  ClearSoundBusy                    ; A0F4
    lda  $BF                        ; A0F7
    sta  zp_track_lo                ; A0F9
    lda  $C0                        ; A0FB
    sta  zp_track_hi                ; A0FD
    lda  #$00                       ; A0FF
    sta  $6EFF                      ; A101
    jsr  SoundControl               ; A104
    lda  #$FF                       ; A107
    sta  $6E0B                      ; A109
    lda  $6F10                      ; A10C
    sta  $6F03                      ; A10F
    lda  $6F0F                      ; A112
    pha                             ; A115
    lda  $6F03                      ; A116
    lda  #$7F                       ; A119
    sta  $6EFF                      ; A11B
    jsr  SoundControl               ; A11E
    pla                             ; A121
    lda  #$00                       ; A122
    sta  $6E05                      ; A124
    rts                             ; A127

SoundCommandTable_0D:
    jsr  ClearSoundBusy                    ; A128
    lda  $6F0F                      ; A12B
    pha                             ; A12E
    lda  #$00                       ; A12F
    sta  $6EFF                      ; A131
    jsr  SoundControl               ; A134
    lda  #$00                       ; A137
    sta  $6E0B                      ; A139
    ldx  $6F02                      ; A13C
    stx  $6EFF                      ; A13F
    txa                             ; A142
    asl  a                          ; A143
    clc                             ; A144
    adc  $6F02                      ; A145
    tax                             ; A148
    lda  SfxTable,x                 ; A149
    sta  $6F05                      ; A14C
    inx                             ; A14F
    lda  SfxTable,x                 ; A150
    sta  zp_track_lo                ; A153
    inx                             ; A155
    lda  SfxTable,x                 ; A156
    sta  zp_track_hi                ; A159
    lda  $6EFE                      ; A15B
    and  #$7F                       ; A15E
    sta  $6EFE                      ; A160
    lda  $6F05                      ; A163
    jsr  StartSoundData             ; A166
    pla                             ; A169
    jsr  SetSoundBusy                    ; A16A
    rts                             ; A16D

; command 0E: play BF/C0 with priority 6F10
StartSfx:
    jsr  ClearSoundBusy                    ; A16E
    bit  $6EFE                      ; A171
    bmi  @skip                      ; A174
    lda  #$00                       ; A176
    sta  $6EFF                      ; A178
    jsr  SoundControl               ; A17B
@skip:
    lda  $6F10                      ; A17E
    sta  $6F05                      ; A181
    lda  $BF                        ; A184
    sta  zp_track_lo                ; A186
    lda  $C0                        ; A188
    sta  zp_track_hi                ; A18A
    lda  $6EFE                      ; A18C
    and  #$7F                       ; A18F
    sta  $6EFE                      ; A191
    lda  $6F0F                      ; A194
    pha                             ; A197
    lda  $6F05                      ; A198
    jsr  StartSoundData             ; A19B
    pla                             ; A19E
    jsr  SetSoundBusy                    ; A19F
    rts                             ; A1A2

SoundCommandTable_0F:
    jsr  ClearSoundBusy                    ; A1A3
    lda  $6F0F                      ; A1A6
    pha                             ; A1A9
    lda  #$00                       ; A1AA
    sta  $6EFF                      ; A1AC
    jsr  SoundControl               ; A1AF
    lda  $6F10                      ; A1B2
    sta  $6F05                      ; A1B5
    lda  $BF                        ; A1B8
    sta  zp_track_lo                ; A1BA
    lda  $C0                        ; A1BC
    sta  zp_track_hi                ; A1BE
    lda  $6EFE                      ; A1C0
    and  #$7F                       ; A1C3
    sta  $6EFE                      ; A1C5
    lda  $6F05                      ; A1C8
    jsr  StartSoundData             ; A1CB
    pla                             ; A1CE
    jsr  SetSoundBusy                    ; A1CF
    rts                             ; A1D2

; per frame: tracks 7-4 every frame; 3-0 on tempo carry
SoundTick:
    bit  $6EFE                      ; A1D3
    bpl  @done                      ; A1D6
    lda  $6EFE                      ; A1D8
    and  #$20                       ; A1DB
    beq  @skip                      ; A1DD
    lda  $6EFE                      ; A1DF
    and  #$40                       ; A1E2
    bne  @skip                      ; A1E4
    dec  $6E22                      ; A1E6
    bne  @skip                      ; A1E9
    lda  $6E23                      ; A1EB
    sta  $6EFF                      ; A1EE
    jsr  SoundControl               ; A1F1
@skip:
    lda  $6E04                      ; A1F4
    beq  @done                      ; A1F7
    ldx  #$07                       ; A1F9
@loop:
    stx  $6E38                      ; A1FB
    lda  $6E30,x                    ; A1FE
    beq  @skip2                     ; A201
    jsr  TrackWait                    ; A203
@skip2:
    lda  $6E28,x                    ; A206
    beq  @skip3                     ; A209
    jsr  ChannelUpdate                    ; A20B
@skip3:
    dex                             ; A20E
    cpx  #$03                       ; A20F
    bne  @loop                      ; A211
    bit  $6EFE                      ; A213
    bvs  @done                      ; A216
@loop2:
    stx  $6E38                      ; A218
    jsr  VibratoTick                    ; A21B
    jsr  ChannelUpdate                    ; A21E
    jsr  EnvelopeTick                    ; A221
    ldx  $6E38                      ; A224
    dex                             ; A227
    bpl  @loop2                     ; A228
    lda  $6E39                      ; A22A
    clc                             ; A22D
    adc  $6E3B                      ; A22E
    sta  $6E3B                      ; A231
    bcc  @done                      ; A234
    ldx  #$03                       ; A236
@loop3:
    lda  $6E30,x                    ; A238
    beq  @skip4                     ; A23B
    stx  $6E38                      ; A23D
    jsr  TrackGateTick                    ; A240
@skip4:
    dex                             ; A243
    bpl  @loop3                     ; A244
@done:
    rts                             ; A246

TrackWait:
    dec  $6E4C,x                    ; A247
    beq  ReadTrack                  ; A24A
    rts                             ; A24C

TrackGateTick:
    lda  $6E1C,x                    ; A24D
    cmp  #$01                       ; A250
    bne  @skip2                     ; A252
    dec  $6E9C,x                    ; A254
    bne  @skip                      ; A257
    lda  $6E28,x                    ; A259
    ora  #$80                       ; A25C
    sta  $6E28,x                    ; A25E
@skip:
    dec  $6E4C,x                    ; A261
    beq  @skip3                     ; A264
    rts                             ; A266

@skip2:
    dec  $6E4C,x                    ; A267
    bne  @done                      ; A26A
    lda  $6E94,x                    ; A26C
    sta  $6E4C,x                    ; A26F
    dec  $6E1C,x                    ; A272
@done:
    rts                             ; A275

@skip3:
    cpx  #$03                       ; A276
    bcs  @skip4                     ; A278
@skip4:
    lda  #$FE                       ; A27A
    sec                             ; A27C
    ldx  $6E38                      ; A27D
    beq  @skip5                     ; A280
@loop:
    rol  a                          ; A282
    dex                             ; A283
    bne  @loop                      ; A284
@skip5:
    and  $6E08                      ; A286
    sta  $6E08                      ; A289
    clc                             ; A28C
    ldx  $6E38                      ; A28D
    lda  $6EF4                      ; A290
    sta  $6E1C,x                    ; A293
    lda  $6E30,x                    ; A296
    and  #$FB                       ; A299
    sta  $6E30,x                    ; A29B
; read bytes until a note/rest ends the tick
ReadTrack:
    lda  $6E3C,x                    ; A29E
    sta  zp_track_lo                ; A2A1
    lda  $6E44,x                    ; A2A3
    sta  zp_track_hi                ; A2A6
    lda  zp_track_hi                ; A2A8
    cmp  $6E10,x                    ; A2AA
    bcc  @skip                      ; A2AD
    lda  zp_track_lo                ; A2AF
    cmp  $6EF6,x                    ; A2B1
    bcc  @skip                      ; A2B4
    lda  $6E7C,x                    ; A2B6
    sta  zp_track_lo                ; A2B9
    lda  $6E84,x                    ; A2BB
    sta  zp_track_hi                ; A2BE
    lda  #$FF                       ; A2C0
    sta  $6EF6,x                    ; A2C2
    sta  $6E10,x                    ; A2C5
@skip:
    ldy  #$00                       ; A2C8
@loop:
    jsr  TrackRepeatByte                    ; A2CA
    bcc  @loop                      ; A2CD
    jsr  AdvanceTrackPtr                    ; A2CF
    lda  zp_track_lo                ; A2D2
    sta  $6E3C,x                    ; A2D4
    lda  zp_track_hi                ; A2D7
    sta  $6E44,x                    ; A2D9
    rts                             ; A2DC

TrackRepeatByte:
    lda  $6E30,x                    ; A2DD
    and  #$02                       ; A2E0
    beq  TrackByte                  ; A2E2
    tya                             ; A2E4
    pha                             ; A2E5
    jsr  TrackByte                  ; A2E6
    dec  $6E8C,x                    ; A2E9
    beq  @skip                      ; A2EC
    pla                             ; A2EE
    tay                             ; A2EF
    rts                             ; A2F0

@skip:
    lda  $6E30,x                    ; A2F1
    and  #$FD                       ; A2F4
    sta  $6E30,x                    ; A2F6
    pla                             ; A2F9
    rts                             ; A2FA

; 00-3F length; 40-BF note; C0-E5 command
TrackByte:
    lda  (zp_track_lo),y            ; A2FB
    cmp  #$40                       ; A2FD
    bcc  @skip2                     ; A2FF
    cmp  #$C0                       ; A301
    bcc  @skip                      ; A303
    jmp  TrackCommand               ; A305

@skip:
    cpx  #$04                       ; A308
    bcs  TrackByte_Tail2                      ; A30A
    bcc  TrackByte_Skip2                      ; A30C
@skip2:
    cpx  #$04                       ; A30E
    bcs  TrackByte_Skip                      ; A310
    bcc  @skip3                     ; A312
@skip3:
    sta  $6E94,x                    ; A314
TrackByte_Tail:
    sta  zp_snd_ptr_lo              ; A317
    lda  $6EA4,x                    ; A319
    sta  zp_snd_ptr_hi              ; A31C
    jsr  MulC5                    ; A31E
    lda  zp_snd_ptr_lo              ; A321
    bne  @skip                      ; A323
    lda  #$01                       ; A325
@skip:
    sta  $6E98,x                    ; A327
    iny                             ; A32A
    clc                             ; A32B
    rts                             ; A32C

TrackByte_Skip:
    sta  $6E4C,x                    ; A32D
    iny                             ; A330
    sec                             ; A331
    rts                             ; A332

TrackByte_Tail2:
    sta  $6E54,x                    ; A333
    lda  $6E28,x                    ; A336
    ora  #$20                       ; A339
    sta  $6E28,x                    ; A33B
    iny                             ; A33E
    clc                             ; A33F
    rts                             ; A340

TrackByte_Skip2:
    pha                             ; A341
    adc  $6EAC,x                    ; A342
    jsr  SplitNote                  ; A345
    nop                             ; A348
    nop                             ; A349
    cpx  #$03                       ; A34A
    bcs  @skip                      ; A34C
    clc                             ; A34E
    adc  $6F11                      ; A34F
    sta  $6E54,x                    ; A352
@skip:
    lda  $6E30,x                    ; A355
    and  #$08                       ; A358
    beq  @skip2                     ; A35A
    lda  #$FF                       ; A35C
    bne  @skip3                     ; A35E
@skip2:
    lda  $6E98,x                    ; A360
@skip3:
    sta  $6E9C,x                    ; A363
    lda  $6E94,x                    ; A366
    sta  $6E4C,x                    ; A369
    pla                             ; A36C
    bpl  @skip7                     ; A36D
    iny                             ; A36F
    lda  (zp_track_lo),y            ; A370
    sta  zp_snd_ptr_lo              ; A372
    lda  #$40                       ; A374
    bit  zp_snd_ptr_lo              ; A376
    beq  @skip5                     ; A378
    lda  $6E94,x                    ; A37A
    cmp  $6EA0,x                    ; A37D
    bcc  @skip4                     ; A380
    lda  $6EA0,x                    ; A382
@skip4:
    sta  $6E9C,x                    ; A385
@skip5:
    lda  #$80                       ; A388
    bit  zp_snd_ptr_lo              ; A38A
    beq  @skip6                     ; A38C
    lda  #$FF                       ; A38E
    sta  $6E9C,x                    ; A390
    lda  $6F06,x                    ; A393
    bne  @skip6                     ; A396
    lda  #$00                       ; A398
    sta  $6EBC,x                    ; A39A
@skip6:
    lda  #$20                       ; A39D
    bit  zp_snd_ptr_lo              ; A39F
    beq  @skip8                     ; A3A1
    lda  $6E30,x                    ; A3A3
    ora  #$04                       ; A3A6
    sta  $6E30,x                    ; A3A8
@skip7:
    cpx  #$03                       ; A3AB
    bcs  @skip8                     ; A3AD
    lda  $6F06,x                    ; A3AF
    bne  @skip9                     ; A3B2
    lda  #$00                       ; A3B4
    sta  $6EBC,x                    ; A3B6
@skip8:
    cpx  #$03                       ; A3B9
    bcs  @skip10                    ; A3BB
    lda  $6E30,x                    ; A3BD
    and  #$80                       ; A3C0
    bne  @skip10                    ; A3C2
    jsr  VibratoReset                    ; A3C4
@skip9:
    lda  #$00                       ; A3C7
    sta  $6F06,x                    ; A3C9
@skip10:
    lda  $6E28,x                    ; A3CC
    ora  #$30                       ; A3CF
    sta  $6E28,x                    ; A3D1
    iny                             ; A3D4
    sec                             ; A3D5
    rts                             ; A3D6

; dispatch via A3ED
TrackCommand:
    and  #$3F                       ; A3D7
    asl  a                          ; A3D9
    tax                             ; A3DA
    lda  TrackCommandTable,x        ; A3DB
    sta  zp_snd_ptr_lo              ; A3DE
    lda  TrackCommandTable+1,x      ; A3E0
    sta  zp_snd_ptr_hi              ; A3E3
    ldx  $6E38                      ; A3E5
    iny                             ; A3E8
    clc                             ; A3E9
    jmp  (zp_snd_ptr_lo)            ; A3EA

; C0-E5
TrackCommandTable:
    .word TrackCmdC0, TrackCmdC1, TrackCmdC2, TrackCmdC3            ; A3ED
    .word TrackCmdC4, TrackCmdC5, TrackCmdC6, TrackCmdC7            ; A3F5
    .word TrackCmdC8, TrackCmdC9, TrackCmdCA, TrackCmdCB            ; A3FD
    .word TrackCmdCC, TrackCmdCD, TrackCmdCE, TrackCmdCF            ; A405
    .word Op_EndSong, TrackCmdD1, TrackCmdD2, TrackCmdD3            ; A40D
    .word TrackCmdD4, TrackCmdD5, TrackCmdD6, TrackCmdD7            ; A415
    .word TrackCmdD8, TrackCmdD9, TrackCmdDA, TrackCmdDB            ; A41D
    .word TrackCmdDC, TrackCmdDD, TrackCmdDE, TrackCmdDF            ; A425
    .word TrackCmdE0, TrackCmdE1, TrackCmdE2, TrackCmdE3            ; A42D
    .word TrackCmdE4, TrackCmdE5                                    ; A435
TrackCmdC0:
    lda  (zp_track_lo),y            ; A439
    jmp  TrackByte_Tail2                      ; A43B

TrackCmdC1:
    lda  (zp_track_lo),y            ; A43E
    adc  $6E54,x                    ; A440
    jmp  TrackByte_Tail2                      ; A443

TrackCmdC2:
    lda  (zp_track_lo),y            ; A446
    bcc  TrackCmdC3_Tail                      ; A448
TrackCmdC3:
    lda  (zp_track_lo),y            ; A44A
    bmi  @skip                      ; A44C
    adc  $6E5C,x                    ; A44E
    bcc  TrackCmdC3_Tail                      ; A451
    inc  $6E54,x                    ; A453
    bcs  TrackCmdC3_Tail                      ; A456
@skip:
    adc  $6E5C,x                    ; A458
    bcs  TrackCmdC3_Tail                      ; A45B
    dec  $6E54,x                    ; A45D
TrackCmdC3_Tail:
    sta  $6E5C,x                    ; A460
    lda  $6E28,x                    ; A463
    ora  #$20                       ; A466
    sta  $6E28,x                    ; A468
    iny                             ; A46B
    clc                             ; A46C
    rts                             ; A46D

TrackCmdC4:
    lda  (zp_track_lo),y            ; A46E
    bcc  TrackCmdC5_Tail                      ; A470
TrackCmdC5:
    lda  (zp_track_lo),y            ; A472
    adc  $6E64,x                    ; A474
TrackCmdC5_Tail:
    sta  $6E64,x                    ; A477
    lda  $6E28,x                    ; A47A
    ora  #$08                       ; A47D
    sta  $6E28,x                    ; A47F
    iny                             ; A482
    clc                             ; A483
    rts                             ; A484

TrackCmdC6:
    lda  (zp_track_lo),y            ; A485
    sta  $6EA8,x                    ; A487
    iny                             ; A48A
    rts                             ; A48B

TrackCmdC7:
    lda  (zp_track_lo),y            ; A48C
    sta  $6EA4,x                    ; A48E
    lda  $6E94,x                    ; A491
    jmp  TrackByte_Tail                      ; A494

TrackCmdC8:
    lda  (zp_track_lo),y            ; A497
    sta  $6EA0,x                    ; A499
    iny                             ; A49C
    rts                             ; A49D

TrackCmdC9:
    lda  $6E94,x                    ; A49E
    sta  $6E4C,x                    ; A4A1
    lda  #$01                       ; A4A4
    ldx  $6E38                      ; A4A6
    beq  @skip                      ; A4A9
@loop:
    asl  a                          ; A4AB
    dex                             ; A4AC
    bne  @loop                      ; A4AD
@skip:
    ora  $6E08                      ; A4AF
    sta  $6E08                      ; A4B2
    ldx  $6E38                      ; A4B5
    sec                             ; A4B8
    bcs  TrackCmdCB                 ; A4B9
TrackCmdCA:
    lda  $6E28,x                    ; A4BB
    ora  #$10                       ; A4BE
    sta  $6E28,x                    ; A4C0
    rts                             ; A4C3

TrackCmdCB:
    lda  $6E28,x                    ; A4C4
    ora  #$80                       ; A4C7
    sta  $6E28,x                    ; A4C9
    rts                             ; A4CC

TrackCmdCC:
    lda  (zp_track_lo),y            ; A4CD
    sta  $6E39                      ; A4CF
    sta  $6E3A                      ; A4D2
    iny                             ; A4D5
    rts                             ; A4D6

TrackCmdCD:
    cpx  #$03                       ; A4D7
    beq  @skip                      ; A4D9
    txa                             ; A4DB
    and  #$03                       ; A4DC
    cmp  #$02                       ; A4DE
    bne  @skip2                     ; A4E0
    iny                             ; A4E2
    iny                             ; A4E3
    clc                             ; A4E4
    rts                             ; A4E5

@skip:
    dex                             ; A4E6
    lda  (zp_track_lo),y            ; A4E7
    and  #$3F                       ; A4E9
    asl  a                          ; A4EB
    tax                             ; A4EC
    lda  DrumTables,x               ; A4ED
    sta  $6EEE                      ; A4F0
    lda  DrumTables+1,x                    ; A4F3
    sta  $6EEF                      ; A4F6
    lda  $6EDA                      ; A4F9
    ora  #$30                       ; A4FC
    sta  $6EDA                      ; A4FE
    iny                             ; A501
    iny                             ; A502
    clc                             ; A503
    rts                             ; A504

@skip2:
    lda  (zp_track_lo),y            ; A505
    sta  $6E0C                      ; A507
    cpx  #$04                       ; A50A
    bcs  @skip3                     ; A50C
    sta  $6E1A,x                    ; A50E
@skip3:
    iny                             ; A511
    lda  (zp_track_lo),y            ; A512
    sta  $6E0A                      ; A514
    iny                             ; A517
    tya                             ; A518
    pha                             ; A519
    lda  $6E0C                      ; A51A
    bpl  @skip4                     ; A51D
    lda  $6F03                      ; A51F
    pha                             ; A522
    lda  $6E0C                      ; A523
    and  #$3F                       ; A526
    asl  a                          ; A528
    tay                             ; A529
    lda  ($CD),y                    ; A52A
    sta  zp_snd_ptr_lo              ; A52C
    iny                             ; A52E
    lda  ($CD),y                    ; A52F
    sta  zp_snd_ptr_hi              ; A531
    lda  $6E0A                      ; A533
    asl  a                          ; A536
    asl  a                          ; A537
    clc                             ; A538
    adc  zp_snd_ptr_lo              ; A539
    sta  zp_snd_ptr_lo              ; A53B
    lda  zp_snd_ptr_hi              ; A53D
    adc  #$00                       ; A53F
    sta  zp_snd_ptr_hi              ; A541
    jmp  @skip7                     ; A543

@skip4:
    bit  $6E0C                      ; A546
    bvc  @skip5                     ; A549
    lda  $6E0C                      ; A54B
    and  #$3F                       ; A54E
    asl  a                          ; A550
    tax                             ; A551
    lda  DrumTables,x               ; A552
    sta  zp_snd_ptr_lo              ; A555
    lda  DrumTables+1,x                    ; A557
    sta  zp_snd_ptr_hi              ; A55A
    jmp  @skip6                     ; A55C

@skip5:
    lda  $6E0C                      ; A55F
    asl  a                          ; A562
    tax                             ; A563
    lda  EnvelopeTables,x           ; A564
    sta  zp_snd_ptr_lo              ; A567
    lda  EnvelopeTables+1,x                    ; A569
    sta  zp_snd_ptr_hi              ; A56C
@skip6:
    lda  $6E0A                      ; A56E
    asl  a                          ; A571
    asl  a                          ; A572
    clc                             ; A573
    adc  zp_snd_ptr_lo              ; A574
    sta  zp_snd_ptr_lo              ; A576
    lda  zp_snd_ptr_hi              ; A578
    adc  #$00                       ; A57A
    sta  zp_snd_ptr_hi              ; A57C
@skip7:
    ldx  $6E38                      ; A57E
    cpx  #$04                       ; A581
    bcs  @skip8                     ; A583
    ldy  #$00                       ; A585
    lda  (zp_snd_ptr_lo),y          ; A587
    sta  $6EB3,x                    ; A589
    iny                             ; A58C
    lda  (zp_snd_ptr_lo),y          ; A58D
    sta  $6EB6,x                    ; A58F
    ldx  $6E38                      ; A592
@skip8:
    ldy  #$02                       ; A595
    lda  (zp_snd_ptr_lo),y          ; A597
    ora  #$30                       ; A599
    pha                             ; A59B
    iny                             ; A59C
    lda  (zp_snd_ptr_lo),y          ; A59D
    pha                             ; A59F
    txa                             ; A5A0
    asl  a                          ; A5A1
    asl  a                          ; A5A2
    tay                             ; A5A3
    pla                             ; A5A4
    sta  $6ECF,y                    ; A5A5
    pla                             ; A5A8
    sta  $6ECE,y                    ; A5A9
    lda  $6E28,x                    ; A5AC
    ora  #$40                       ; A5AF
    sta  $6E28,x                    ; A5B1
    lda  $6E0C                      ; A5B4
    bpl  @skip9                     ; A5B7
    pla                             ; A5B9
@skip9:
    pla                             ; A5BA
    tay                             ; A5BB
    clc                             ; A5BC
    rts                             ; A5BD

TrackCmdCE:
    lda  $6E6C,x                    ; A5BE
    bne  @skip                      ; A5C1
    lda  (zp_track_lo),y            ; A5C3
    sta  $6E6C,x                    ; A5C5
@skip:
    iny                             ; A5C8
    dec  $6E6C,x                    ; A5C9
    bne  TrackCmdCF_Tail                      ; A5CC
    iny                             ; A5CE
    iny                             ; A5CF
    rts                             ; A5D0

TrackCmdCF:
    lda  $6E74,x                    ; A5D1
    bne  @skip                      ; A5D4
    lda  (zp_track_lo),y            ; A5D6
    sta  $6E74,x                    ; A5D8
@skip:
    iny                             ; A5DB
    dec  $6E74,x                    ; A5DC
    bne  TrackCmdCF_Tail                      ; A5DF
    iny                             ; A5E1
    iny                             ; A5E2
    rts                             ; A5E3

TrackCmdCF_Tail:
    lda  (zp_track_lo),y            ; A5E4
    pha                             ; A5E6
    iny                             ; A5E7
    lda  (zp_track_lo),y            ; A5E8
    sta  zp_track_hi                ; A5EA
    pla                             ; A5EC
    sta  zp_track_lo                ; A5ED
    cpx  #$04                       ; A5EF
    bcs  @skip                      ; A5F1
    ldx  #$00                       ; A5F3
    beq  @skip2                     ; A5F5
@skip:
    ldx  #$02                       ; A5F7
@skip2:
    lda  zp_track_lo                ; A5F9
    clc                             ; A5FB
    adc  $6E00,x                    ; A5FC
    sta  zp_track_lo                ; A5FF
    lda  zp_track_hi                ; A601
    adc  $6E01,x                    ; A603
    sta  zp_track_hi                ; A606
    clc                             ; A608
    ldx  $6E38                      ; A609
    ldy  #$00                       ; A60C
    rts                             ; A60E

; restart song if 6E05 else stop
Op_EndSong:
    lda  $6E05                      ; A60F
    bne  RestartSong                ; A612
    ldx  $6E38                      ; A614
    lda  #$0F                       ; A617
@loop:
    lsr  a                          ; A619
    inx                             ; A61A
    cpx  #$04                       ; A61B
    bcc  @loop                      ; A61D
    sta  APUSTATUS                  ; A61F
    lda  #$00                       ; A622
    sta  $6E04                      ; A624
    lda  #$FF                       ; A627
    sta  $6E06                      ; A629
    lda  $6F0E                      ; A62C
    and  #$FE                       ; A62F
    sta  $6F0E                      ; A631
    lda  $6EFE                      ; A634
    and  #$7F                       ; A637
    sta  $6EFE                      ; A639
    sec                             ; A63C
    rts                             ; A63D

RestartSong:
    lda  $6E00                      ; A63E
    sta  $6E18                      ; A641
    sta  zp_track_lo                ; A644
    lda  $6E01                      ; A646
    sta  $6E19                      ; A649
    sta  zp_track_hi                ; A64C
    lda  $6EFE                      ; A64E
    and  #$7F                       ; A651
    sta  $6EFE                      ; A653
    jsr  StartTracks                    ; A656
    pla                             ; A659
    pla                             ; A65A
    pla                             ; A65B
    pla                             ; A65C
    rts                             ; A65D

TrackCmdD1:
    lda  (zp_track_lo),y            ; A65E
    pha                             ; A660
    iny                             ; A661
    lda  (zp_track_lo),y            ; A662
    pha                             ; A664
    iny                             ; A665
    lda  (zp_track_lo),y            ; A666
    clc                             ; A668
    adc  $6E00                      ; A669
    sta  $6EF6,x                    ; A66C
    iny                             ; A66F
    lda  (zp_track_lo),y            ; A670
    adc  $6E01                      ; A672
    sta  $6E10,x                    ; A675
    iny                             ; A678
    jsr  AdvanceTrackPtr                    ; A679
    lda  zp_track_lo                ; A67C
    sta  $6E7C,x                    ; A67E
    lda  zp_track_hi                ; A681
    sta  $6E84,x                    ; A683
    pla                             ; A686
    sta  zp_track_hi                ; A687
    pla                             ; A689
    sta  zp_track_lo                ; A68A
    clc                             ; A68C
    adc  $6E00                      ; A68D
    sta  zp_track_lo                ; A690
    lda  zp_track_hi                ; A692
    adc  $6E01                      ; A694
    sta  zp_track_hi                ; A697
    ldx  $6E38                      ; A699
    lda  $6E94,x                    ; A69C
    sta  $6E4C,x                    ; A69F
    ldy  #$00                       ; A6A2
    clc                             ; A6A4
    rts                             ; A6A5

TrackCmdD2:
    lda  (zp_track_lo),y            ; A6A6
    clc                             ; A6A8
    adc  $6EAC,x                    ; A6A9
    sta  $6EAC,x                    ; A6AC
    iny                             ; A6AF
    clc                             ; A6B0
    rts                             ; A6B1

    .byte $60                                                       ; A6B2
TrackCmdD3:
    lda  #$80                       ; A6B3
    sta  $6E28,x                    ; A6B5
    lda  #$00                       ; A6B8
    sta  $6E30,x                    ; A6BA
    cpx  #$04                       ; A6BD
    bcs  @skip2                     ; A6BF
    lda  $6E30                      ; A6C1
    ora  $6E31                      ; A6C4
    ora  $6E32                      ; A6C7
    ora  $6E33                      ; A6CA
    bne  @skip                      ; A6CD
    lda  $6EFE                      ; A6CF
    and  #$FD                       ; A6D2
    sta  $6EFE                      ; A6D4
@skip:
    sec                             ; A6D7
    rts                             ; A6D8

@skip2:
    bit  $6EFE                      ; A6D9
    bvs  @skip3                     ; A6DC
    txa                             ; A6DE
    and  #$03                       ; A6DF
    tax                             ; A6E1
    lda  $6E30,x                    ; A6E2
    beq  @skip3                     ; A6E5
    txa                             ; A6E7
    asl  a                          ; A6E8
    asl  a                          ; A6E9
    tay                             ; A6EA
    lda  $6ECE,y                    ; A6EB
    jsr  ApuWrite                   ; A6EE
    iny                             ; A6F1
    lda  $6ECE,y                    ; A6F2
    jsr  ApuWrite                   ; A6F5
    iny                             ; A6F8
    lda  $6ECE,y                    ; A6F9
    jsr  ApuWrite                   ; A6FC
    iny                             ; A6FF
    lda  $6ECE,y                    ; A700
    jsr  ApuWrite                   ; A703
    ldx  $6E38                      ; A706
    lda  #$00                       ; A709
    sta  $6E28,x                    ; A70B
@skip3:
    ldx  $6E38                      ; A70E
    sta  $6E20,x                    ; A711
    sec                             ; A714
    rts                             ; A715

TrackCmdD4:
    txa                             ; A716
    asl  a                          ; A717
    asl  a                          ; A718
    tax                             ; A719
    inx                             ; A71A
    lda  (zp_track_lo),y            ; A71B
    sta  $6ECE,x                    ; A71D
    ldx  $6E38                      ; A720
    lda  $6E28,x                    ; A723
    ora  #$04                       ; A726
    sta  $6E28,x                    ; A728
    iny                             ; A72B
    rts                             ; A72C

TrackCmdD5:
    lda  #$00                       ; A72D
    sta  APUSTATUS                  ; A72F
    lda  $6EFE                      ; A732
    ora  #$40                       ; A735
    sta  $6EFE                      ; A737
    rts                             ; A73A

TrackCmdD6:
    lda  $6E30,x                    ; A73B
    ora  #$08                       ; A73E
    sta  $6E30,x                    ; A740
    lda  $6E28,x                    ; A743
    ora  #$80                       ; A746
    sta  $6E28,x                    ; A748
    rts                             ; A74B

TrackCmdD7:
    lda  $6E30,x                    ; A74C
    and  #$F7                       ; A74F
    sta  $6E30,x                    ; A751
    lda  $6E28,x                    ; A754
    ora  #$80                       ; A757
    sta  $6E28,x                    ; A759
    rts                             ; A75C

TrackCmdD8:
    lda  (zp_track_lo),y            ; A75D
    sta  $6EAC,x                    ; A75F
    iny                             ; A762
    rts                             ; A763

TrackCmdD9:
    lda  (zp_track_lo),y            ; A764
    sta  $6EFF                      ; A766
    tya                             ; A769
    pha                             ; A76A
    lda  zp_track_lo                ; A76B
    pha                             ; A76D
    lda  zp_track_hi                ; A76E
    pha                             ; A770
    lda  $6EFF                      ; A771
    asl  a                          ; A774
    clc                             ; A775
    adc  $6EFF                      ; A776
    tax                             ; A779
    inx                             ; A77A
    lda  SoundD9Entries,x                    ; A77B
    sta  zp_track_lo                ; A77E
    inx                             ; A780
    lda  SoundD9Entries,x                    ; A781
    sta  zp_track_hi                ; A784
    lda  $6EFE                      ; A786
    and  #$7F                       ; A789
    sta  $6EFE                      ; A78B
    jsr  StartSoundData             ; A78E
    pla                             ; A791
    sta  zp_track_hi                ; A792
    pla                             ; A794
    sta  zp_track_lo                ; A795
    pla                             ; A797
    tay                             ; A798
    iny                             ; A799
    clc                             ; A79A
    rts                             ; A79B

TrackCmdDA:
    lda  (zp_track_lo),y            ; A79C
    sta  $6E8C,x                    ; A79E
    lda  $6E30,x                    ; A7A1
    ora  #$02                       ; A7A4
    sta  $6E30,x                    ; A7A6
    iny                             ; A7A9
    clc                             ; A7AA
    rts                             ; A7AB

TrackCmdDB:
    cpx  #$03                       ; A7AC
    bcs  @skip                      ; A7AE
    lda  (zp_track_lo),y            ; A7B0
    sta  $6F08,x                    ; A7B2
    iny                             ; A7B5
    lda  (zp_track_lo),y            ; A7B6
    sta  $6EC5,x                    ; A7B8
    iny                             ; A7BB
    lda  (zp_track_lo),y            ; A7BC
    sta  $6EC2,x                    ; A7BE
    iny                             ; A7C1
    lda  (zp_track_lo),y            ; A7C2
    sta  $6ECB,x                    ; A7C4
    lda  $6E30,x                    ; A7C7
    ora  #$10                       ; A7CA
    sta  $6E30,x                    ; A7CC
    iny                             ; A7CF
    clc                             ; A7D0
    rts                             ; A7D1

@skip:
    iny                             ; A7D2
    iny                             ; A7D3
    iny                             ; A7D4
    iny                             ; A7D5
    iny                             ; A7D6
    lda  $6E30,x                    ; A7D7
    ora  #$10                       ; A7DA
    sta  $6E30,x                    ; A7DC
    clc                             ; A7DF
    rts                             ; A7E0

TrackCmdDC:
    lda  $6E30,x                    ; A7E1
    ora  #$10                       ; A7E4
    sta  $6E30,x                    ; A7E6
    clc                             ; A7E9
    rts                             ; A7EA

TrackCmdDD:
    lda  $6E30,x                    ; A7EB
    and  #$EF                       ; A7EE
    sta  $6E30,x                    ; A7F0
    clc                             ; A7F3
    rts                             ; A7F4

TrackCmdDE:
    lda  (zp_track_lo),y            ; A7F5
    sta  $6EF4                      ; A7F7
    sta  $6E1C,x                    ; A7FA
    iny                             ; A7FD
    clc                             ; A7FE
    rts                             ; A7FF

TrackCmdDF:
    lda  (zp_track_lo),y            ; A800
    lsr  a                          ; A802
    bcc  @skip                      ; A803
    lda  $6E74,x                    ; A805
    cmp  #$01                       ; A808
    bne  @skip2                     ; A80A
    dec  $6E74,x                    ; A80C
    beq  @skip3                     ; A80F
@skip:
    lda  $6E6C,x                    ; A811
    cmp  #$01                       ; A814
    bne  @skip2                     ; A816
    dec  $6E6C,x                    ; A818
    beq  @skip3                     ; A81B
@skip2:
    iny                             ; A81D
    iny                             ; A81E
    iny                             ; A81F
    clc                             ; A820
    rts                             ; A821

@skip3:
    iny                             ; A822
    jmp  TrackCmdCF_Tail                      ; A823

    .byte $85,$C8,$18,$60                                           ; A826
TrackCmdE0:
    cpx  #$04                       ; A82A
    bcc  @done                      ; A82C
    txa                             ; A82E
    asl  a                          ; A82F
    asl  a                          ; A830
    tax                             ; A831
    inx                             ; A832
    lda  (zp_track_lo),y            ; A833
    sta  $6ECE,x                    ; A835
    ldx  $6E38                      ; A838
    lda  $6E28,x                    ; A83B
    ora  #$40                       ; A83E
    sta  $6E28,x                    ; A840
    clc                             ; A843
    iny                             ; A844
@done:
    rts                             ; A845

TrackCmdE1:
    cpx  #$04                       ; A846
    bcc  @done                      ; A848
    txa                             ; A84A
    asl  a                          ; A84B
    asl  a                          ; A84C
    tax                             ; A84D
    inx                             ; A84E
    inx                             ; A84F
    lda  (zp_track_lo),y            ; A850
    sta  $6ECE,x                    ; A852
    ldx  $6E38                      ; A855
    lda  $6E28,x                    ; A858
    ora  #$40                       ; A85B
    sta  $6E28,x                    ; A85D
    iny                             ; A860
    clc                             ; A861
@done:
    rts                             ; A862

TrackCmdE2:
    cpx  #$04                       ; A863
    bcc  @done                      ; A865
    txa                             ; A867
    asl  a                          ; A868
    asl  a                          ; A869
    tax                             ; A86A
    inx                             ; A86B
    inx                             ; A86C
    inx                             ; A86D
    lda  (zp_track_lo),y            ; A86E
    sta  $6ECE,x                    ; A870
    ldx  $6E38                      ; A873
    iny                             ; A876
    clc                             ; A877
@done:
    rts                             ; A878

TrackCmdE3:
    cpx  #$04                       ; A879
    bcc  @done                      ; A87B
    txa                             ; A87D
    asl  a                          ; A87E
    asl  a                          ; A87F
    tax                             ; A880
    lda  (zp_track_lo),y            ; A881
    sta  $6ECE,x                    ; A883
    ldx  $6E38                      ; A886
    lda  $6E28,x                    ; A889
    ora  #$40                       ; A88C
    sta  $6E28,x                    ; A88E
    iny                             ; A891
    clc                             ; A892
@done:
    rts                             ; A893

TrackCmdE4:
    lda  $6E28,x                    ; A894
    and  #$7F                       ; A897
    ora  #$02                       ; A899
    sta  $6E28,x                    ; A89B
    rts                             ; A89E

TrackCmdE5:
    lda  #$80                       ; A89F
    sta  $6F06,x                    ; A8A1
    rts                             ; A8A4

ChannelUpdate:
    lda  $6E28,x                    ; A8A5
    and  #$80                       ; A8A8
    beq  @skip                      ; A8AA
    jsr  ChannelRestart                    ; A8AC
@skip:
    lda  $6E28,x                    ; A8AF
    and  #$40                       ; A8B2
    beq  @skip2                     ; A8B4
    jsr  WriteSweep                    ; A8B6
@skip2:
    lda  $6E28,x                    ; A8B9
    and  #$20                       ; A8BC
    beq  @skip3                     ; A8BE
    jsr  WritePitch                    ; A8C0
@skip3:
    lda  $6E28,x                    ; A8C3
    and  #$08                       ; A8C6
    beq  @skip4                     ; A8C8
    jsr  ChannelNeedsKey                    ; A8CA
@skip4:
    lda  $6E28,x                    ; A8CD
    and  #$04                       ; A8D0
    beq  @skip5                     ; A8D2
    jsr  WriteChannelReg1                    ; A8D4
@skip5:
    lda  $6E28,x                    ; A8D7
    and  #$10                       ; A8DA
    beq  @skip6                     ; A8DC
    jsr  ChannelKeyOn                    ; A8DE
@skip6:
    lda  $6E28,x                    ; A8E1
    and  #$02                       ; A8E4
    beq  @skip7                     ; A8E6
    jsr  WriteSfxRegs                    ; A8E8
@skip7:
    lda  $6E28,x                    ; A8EB
    and  #$01                       ; A8EE
    beq  @skip8                     ; A8F0
    jsr  PitchSlide                    ; A8F2
@skip8:
    lda  #$00                       ; A8F5
    sta  $6E28,x                    ; A8F7
    rts                             ; A8FA

EnvelopeTick:
    cpx  #$02                       ; A8FB
    bcc  @skip2                     ; A8FD
    cpx  #$03                       ; A8FF
    beq  @skip                      ; A901
    rts                             ; A903

@skip:
    dex                             ; A904
@skip2:
    lda  $6EB9,x                    ; A905
    bne  @skip3                     ; A908
    rts                             ; A90A

@skip3:
    ldx  $6E38                      ; A90B
    cpx  #$03                       ; A90E
    bne  @skip4                     ; A910
    dex                             ; A912
    bne  @skip5                     ; A913
    rts                             ; A915

@skip4:
    lda  $6E1A,x                    ; A916
    bmi  @skip7                     ; A919
    and  #$40                       ; A91B
    beq  @skip6                     ; A91D
@skip5:
    lda  $6EB9,x                    ; A91F
    jsr  EnvelopeStep                    ; A922
    rts                             ; A925

@skip6:
    jmp  ChannelVolume                    ; A926

@skip7:
    lda  $6F03                      ; A929
    pha                             ; A92C
    lda  $6E1A,x                    ; A92D
    and  #$40                       ; A930
    beq  @skip8                     ; A932
    lda  $6EB9,x                    ; A934
    jsr  EnvelopeStep                    ; A937
    pla                             ; A93A
    rts                             ; A93B

@skip8:
    jsr  ChannelVolume                    ; A93C
    pla                             ; A93F
    rts                             ; A940

EnvelopeStep:
    tay                             ; A941
    lda  $6EB3,x                    ; A942
    sta  zp_track_lo                ; A945
    lda  $6EB6,x                    ; A947
    sta  zp_track_hi                ; A94A
    tya                             ; A94C
    bmi  @skip4                     ; A94D
    cmp  #$02                       ; A94F
    beq  @skip                      ; A951
    cmp  #$01                       ; A953
    beq  @skip3                     ; A955
    lda  (zp_track_lo),y            ; A957
    clc                             ; A959
    adc  $6EB0,x                    ; A95A
    sta  $6EB0,x                    ; A95D
    dec  $6EBC,x                    ; A960
    bne  @skip10                    ; A963
    iny                             ; A965
    iny                             ; A966
    bne  @skip8                     ; A967
@skip:
    dey                             ; A969
    lda  (zp_track_lo),y            ; A96A
    cmp  $6EB0,x                    ; A96C
    bcs  @skip2                     ; A96F
    sta  $6EB0,x                    ; A971
@skip2:
    iny                             ; A974
    tya                             ; A975
    ora  #$80                       ; A976
    sta  $6EB9,x                    ; A978
    bne  @skip10                    ; A97B
@skip3:
    dey                             ; A97D
    lda  (zp_track_lo),y            ; A97E
    sta  $6EB0,x                    ; A980
    ldy  #$03                       ; A983
    bne  @skip8                     ; A985
@skip4:
    and  #$7F                       ; A987
    tay                             ; A989
    lda  (zp_track_lo),y            ; A98A
    bmi  @skip5                     ; A98C
    clc                             ; A98E
    adc  $6EB0,x                    ; A98F
    bcc  @skip7                     ; A992
    lda  #$FF                       ; A994
    bcs  @skip6                     ; A996
@skip5:
    adc  $6EB0,x                    ; A998
    bcs  @skip7                     ; A99B
    lda  #$00                       ; A99D
@skip6:
    sta  $6EB0,x                    ; A99F
    lda  #$00                       ; A9A2
    sta  $6EB9,x                    ; A9A4
    beq  @skip10                    ; A9A7
@skip7:
    sta  $6EB0,x                    ; A9A9
    bcs  @skip10                    ; A9AC
@skip8:
    tya                             ; A9AE
    sta  $6EB9,x                    ; A9AF
    iny                             ; A9B2
    lda  (zp_track_lo),y            ; A9B3
    sta  $6EBC,x                    ; A9B5
    bne  @skip10                    ; A9B8
    dey                             ; A9BA
    lda  (zp_track_lo),y            ; A9BB
    bne  @skip9                     ; A9BD
    sta  $6EB9,x                    ; A9BF
    beq  @skip10                    ; A9C2
@skip9:
    lda  $6EB9,x                    ; A9C4
    ora  #$80                       ; A9C7
    sta  $6EB9,x                    ; A9C9
@skip10:
    stx  zp_track_lo                ; A9CC
    ldx  $6E38                      ; A9CE
    lda  $6E30,x                    ; A9D1
    and  #$04                       ; A9D4
    beq  @skip11                    ; A9D6
    lda  $6EA8,x                    ; A9D8
@skip11:
    sec                             ; A9DB
    adc  $6E64,x                    ; A9DC
    sta  zp_snd_ptr_hi              ; A9DF
    ldx  zp_track_lo                ; A9E1
    lda  $6EB0,x                    ; A9E3
    sta  zp_snd_ptr_lo              ; A9E6
    jsr  MulC5                    ; A9E8
    lsr  zp_snd_ptr_lo              ; A9EB
    lsr  zp_snd_ptr_lo              ; A9ED
    lsr  zp_snd_ptr_lo              ; A9EF
    lda  $6E38                      ; A9F1
    tax                             ; A9F4
    asl  a                          ; A9F5
    asl  a                          ; A9F6
    tay                             ; A9F7
    lda  $6ECE,y                    ; A9F8
    and  #$F0                       ; A9FB
    ora  zp_snd_ptr_lo              ; A9FD
    jmp  ApuWrite                   ; A9FF

ChannelVolume:
    cpx  #$02                       ; AA02
    bcs  @skip                      ; AA04
    txa                             ; AA06
    clc                             ; AA07
    adc  #$01                       ; AA08
    and  $6E08                      ; AA0A
    beq  @skip                      ; AA0D
    lda  #$00                       ; AA0F
    beq  @skip2                     ; AA11
@skip:
    lda  $6E64,x                    ; AA13
    and  #$0F                       ; AA16
@skip2:
    sta  $6EB0,x                    ; AA18
    lda  $6EB3,x                    ; AA1B
    sta  zp_track_lo                ; AA1E
    lda  $6EB6,x                    ; AA20
    sta  zp_track_hi                ; AA23
    lda  #$00                       ; AA25
    sta  $6EF5                      ; AA27
    lda  $6EBC,x                    ; AA2A
    pha                             ; AA2D
    ldy  #$03                       ; AA2E
@loop:
    asl  a                          ; AA30
    bcc  @skip3                     ; AA31
    sbc  $6E64,x                    ; AA33
    sec                             ; AA36
    bcs  @skip4                     ; AA37
@skip3:
    cmp  $6E64,x                    ; AA39
    bcc  @skip4                     ; AA3C
    sbc  $6E64,x                    ; AA3E
@skip4:
    rol  $6EF5                      ; AA41
    dey                             ; AA44
    bpl  @loop                      ; AA45
    pla                             ; AA47
    sta  $6EBC,x                    ; AA48
    inc  $6EBC,x                    ; AA4B
    lda  $6EBC,x                    ; AA4E
    cmp  $6E64,x                    ; AA51
    bcc  @skip5                     ; AA54
    lda  $6E64,x                    ; AA56
    sta  $6EBC,x                    ; AA59
@skip5:
    ldy  $6EF5                      ; AA5C
    lda  (zp_track_lo),y            ; AA5F
    ora  $6EB0,x                    ; AA61
    tay                             ; AA64
    lda  VolumeScale,y                    ; AA65
    sta  zp_snd_ptr_lo              ; AA68
    lda  $6E38                      ; AA6A
    tax                             ; AA6D
    asl  a                          ; AA6E
    asl  a                          ; AA6F
    tay                             ; AA70
    lda  $6ECE,y                    ; AA71
    and  #$F0                       ; AA74
    ora  zp_snd_ptr_lo              ; AA76
    jmp  ApuWrite                   ; AA78

ChannelRestart:
    lda  $6E30,x                    ; AA7B
    and  #$7F                       ; AA7E
    sta  $6E30,x                    ; AA80
    txa                             ; AA83
    and  #$03                       ; AA84
    cmp  #$02                       ; AA86
    beq  ChannelRestart_Skip2                      ; AA88
    cpx  #$04                       ; AA8A
    bcs  ChannelRestart_Skip                      ; AA8C
    lda  #$02                       ; AA8E
    jmp  ChannelRestart_Tail                      ; AA90

ChannelRestart_Tail:
    stx  zp_snd_ptr_lo              ; AA93
    cpx  #$03                       ; AA95
    bne  @skip                      ; AA97
    dex                             ; AA99
@skip:
    sta  $6EB9,x                    ; AA9A
    ldx  zp_snd_ptr_lo              ; AA9D
    rts                             ; AA9F

ChannelRestart_Skip:
    txa                             ; AAA0
    asl  a                          ; AAA1
    asl  a                          ; AAA2
    tay                             ; AAA3
    lda  $6ECE,y                    ; AAA4
    and  #$F0                       ; AAA7
    jmp  ApuWrite                   ; AAA9

ChannelRestart_Skip2:
    txa                             ; AAAC
    asl  a                          ; AAAD
    asl  a                          ; AAAE
    tay                             ; AAAF
    lda  #$80                       ; AAB0
    jmp  ApuWrite                   ; AAB2

WriteSweep:
    txa                             ; AAB5
    asl  a                          ; AAB6
    asl  a                          ; AAB7
    tay                             ; AAB8
    lda  $6ECE,y                    ; AAB9
    jsr  ApuWrite                   ; AABC
    iny                             ; AABF
    lda  $6ECE,y                    ; AAC0
    jmp  ApuWrite                   ; AAC3

WritePitch:
    txa                             ; AAC6
    and  #$03                       ; AAC7
    cmp  #$03                       ; AAC9
    bne  @skip2                     ; AACB
    cpx  #$03                       ; AACD
    beq  @skip                      ; AACF
    lda  $6E54,x                    ; AAD1
@loop:
    pha                             ; AAD4
    txa                             ; AAD5
    asl  a                          ; AAD6
    asl  a                          ; AAD7
    tay                             ; AAD8
    iny                             ; AAD9
    iny                             ; AADA
    pla                             ; AADB
    jmp  ApuWrite                   ; AADC

@skip:
    lda  $6EEE                      ; AADF
    sta  zp_snd_ptr_lo              ; AAE2
    lda  $6EEF                      ; AAE4
    sta  zp_snd_ptr_hi              ; AAE7
    lda  $6E54,x                    ; AAE9
    asl  a                          ; AAEC
    asl  a                          ; AAED
    tay                             ; AAEE
    lda  (zp_snd_ptr_lo),y          ; AAEF
    sta  $6EB5                      ; AAF1
    iny                             ; AAF4
    lda  (zp_snd_ptr_lo),y          ; AAF5
    sta  $6EB8                      ; AAF7
    iny                             ; AAFA
    lda  (zp_snd_ptr_lo),y          ; AAFB
    jmp  @loop                      ; AAFD

@skip2:
    cpx  #$04                       ; AB00
    bcs  VibratoDown_Tail                      ; AB02
    lda  $6EBF,x                    ; AB04
    bmi  VibratoDown                ; AB07
    clc                             ; AB09
    adc  $6E5C,x                    ; AB0A
    sta  zp_snd_ptr_lo              ; AB0D
    lda  $6E54,x                    ; AB0F
    adc  #$00                       ; AB12
    jmp  VibratoDown_Tail2                      ; AB14

; borrow skips 6FE0: note 40 -> period 0 (driver bug)
VibratoDown:
    clc                             ; AB17
    adc  $6E5C,x                    ; AB18
    sta  zp_snd_ptr_lo              ; AB1B
    lda  $6E54,x                    ; AB1D
    sbc  #$00                       ; AB20
    jmp  VibratoDown_Tail2                      ; AB22

VibratoDown_Tail:
    lda  $6E5C,x                    ; AB25
    sta  zp_snd_ptr_lo              ; AB28
    lda  $6E54,x                    ; AB2A
VibratoDown_Tail2:
    jsr  NoteIndex                  ; AB2D
    lda  PeriodLo,y                 ; AB30
    sta  zp_track_lo                ; AB33
    jsr  PeriodHiOf                 ; AB35
    sta  zp_track_hi                ; AB38
    lda  zp_snd_ptr_lo              ; AB3A
    beq  @skip                      ; AB3C
    lda  zp_track_lo                ; AB3E
    sec                             ; AB40
    sbc  PeriodLoNext,y             ; AB41
    sta  zp_snd_ptr_hi              ; AB44
    jsr  MulC5                    ; AB46
    lda  zp_track_lo                ; AB49
    sec                             ; AB4B
    sbc  zp_snd_ptr_lo              ; AB4C
    sta  zp_track_lo                ; AB4E
    lda  zp_track_hi                ; AB50
    sbc  #$00                       ; AB52
    sta  zp_track_hi                ; AB54
@skip:
    txa                             ; AB56
    asl  a                          ; AB57
    asl  a                          ; AB58
    tay                             ; AB59
    iny                             ; AB5A
    iny                             ; AB5B
    lda  zp_track_lo                ; AB5C
    jsr  ApuWrite                   ; AB5E
    iny                             ; AB61
    lda  $6ECC,y                    ; AB62
    bmi  ApuWriteC8                    ; AB65
    lda  zp_track_hi                ; AB67
    sta  $6ECE,y                    ; AB69
    cmp  $6ECE,y                    ; AB6C
    bne  ApuWriteC8                    ; AB6F
    rts                             ; AB71

ApuWriteC8:
    lda  zp_track_hi                ; AB72
; store shadow 6ECE+y; STA $40xx via WRAM 6EF0
ApuWrite:
    sta  $6ECE,y                    ; AB74
    cpx  #$04                       ; AB77
    bcs  @skip                      ; AB79
    lda  $6E34,x                    ; AB7B
    bne  @done                      ; AB7E
    sty  $6EF1                      ; AB80
    beq  @skip2                     ; AB83
@skip:
    tya                             ; AB85
    and  #$0F                       ; AB86
    sta  $6EF1                      ; AB88
@skip2:
    lda  $6ECE,y                    ; AB8B
    jmp  apu_write_stub             ; AB8E

@done:
    rts                             ; AB91

ChannelKeyOn:
    lda  $6E30,x                    ; AB92
    bpl  @skip                      ; AB95
    rts                             ; AB97

@skip:
    ora  #$80                       ; AB98
    sta  $6E30,x                    ; AB9A
    txa                             ; AB9D
    and  #$03                       ; AB9E
    cmp  #$02                       ; ABA0
    beq  @skip3                     ; ABA2
    cpx  #$04                       ; ABA4
    bcc  @skip2                     ; ABA6
    jsr  WriteChannelRegs23                    ; ABA8
    jmp  ChannelNeedsKey_Tail                      ; ABAB

@skip2:
    jsr  WriteChannelRegs23                    ; ABAE
    lda  #$01                       ; ABB1
    jmp  ChannelRestart_Tail                      ; ABB3

@skip3:
    jsr  WriteChannelRegs23                    ; ABB6
    txa                             ; ABB9
    asl  a                          ; ABBA
    asl  a                          ; ABBB
    tay                             ; ABBC
    lda  #$81                       ; ABBD
    jmp  ApuWrite                   ; ABBF

WriteChannelRegs23:
    txa                             ; ABC2
    asl  a                          ; ABC3
    asl  a                          ; ABC4
    tay                             ; ABC5
    iny                             ; ABC6
    iny                             ; ABC7
    lda  $6ECE,y                    ; ABC8
    jsr  ApuWrite                   ; ABCB
    iny                             ; ABCE
    lda  $6ECE,y                    ; ABCF
    jmp  ApuWrite                   ; ABD2

ChannelNeedsKey:
    txa                             ; ABD5
    and  #$03                       ; ABD6
    cmp  #$02                       ; ABD8
    beq  @done                      ; ABDA
    cpx  #$04                       ; ABDC
    bcc  @done                      ; ABDE
    lda  $6E30,x                    ; ABE0
    bmi  ChannelNeedsKey_Tail                      ; ABE3
@done:
    rts                             ; ABE5

ChannelNeedsKey_Tail:
    lda  $6E64,x                    ; ABE6
    lsr  a                          ; ABE9
    lsr  a                          ; ABEA
    lsr  a                          ; ABEB
    and  #$0F                       ; ABEC
    ora  #$30                       ; ABEE
    pha                             ; ABF0
    txa                             ; ABF1
    asl  a                          ; ABF2
    asl  a                          ; ABF3
    tay                             ; ABF4
    lda  $6ECE,y                    ; ABF5
    and  #$F0                       ; ABF8
    sta  $6ECE,y                    ; ABFA
    pla                             ; ABFD
    ora  $6ECE,y                    ; ABFE
    jmp  ApuWrite                   ; AC01

WriteChannelReg1:
    txa                             ; AC04
    asl  a                          ; AC05
    asl  a                          ; AC06
    tay                             ; AC07
    iny                             ; AC08
    lda  $6ECE,y                    ; AC09
    jmp  ApuWrite                   ; AC0C

WriteSfxRegs:
    ldx  $6E38                      ; AC0F
    cpx  #$04                       ; AC12
    bcs  @skip                      ; AC14
    rts                             ; AC16

@skip:
    jsr  WriteChannelRegs23                    ; AC17
    cpx  #$06                       ; AC1A
    beq  @skip2                     ; AC1C
    txa                             ; AC1E
    asl  a                          ; AC1F
    asl  a                          ; AC20
    tay                             ; AC21
    lda  $6ECE,y                    ; AC22
    jmp  ApuWrite                   ; AC25

@skip2:
    txa                             ; AC28
    asl  a                          ; AC29
    asl  a                          ; AC2A
    tay                             ; AC2B
    lda  #$81                       ; AC2C
    jmp  ApuWrite                   ; AC2E

PitchSlide:
    cpx  #$03                       ; AC31
    bcs  @done                      ; AC33
    lda  $6EBF,x                    ; AC35
    bmi  @skip                      ; AC38
    clc                             ; AC3A
    adc  $6E5C,x                    ; AC3B
    sta  zp_snd_ptr_lo              ; AC3E
    lda  $6E54,x                    ; AC40
    adc  #$00                       ; AC43
    jmp  @skip2                     ; AC45

@skip:
    clc                             ; AC48
    adc  $6E5C,x                    ; AC49
    sta  zp_snd_ptr_lo              ; AC4C
    lda  $6E54,x                    ; AC4E
    sbc  #$00                       ; AC51
@skip2:
    jsr  NoteIndex                  ; AC53
    lda  PeriodLo,y                 ; AC56
    sta  zp_track_lo                ; AC59
    jsr  PeriodHiOf                 ; AC5B
    sta  zp_track_hi                ; AC5E
    lda  PeriodLo,y                 ; AC60
    sec                             ; AC63
    sbc  PeriodLoNext,y             ; AC64
    sta  zp_snd_ptr_hi              ; AC67
    jsr  MulC5                    ; AC69
    lda  zp_track_lo                ; AC6C
    sec                             ; AC6E
    sbc  zp_snd_ptr_lo              ; AC6F
    sta  zp_track_lo                ; AC71
    lda  zp_track_hi                ; AC73
    sbc  #$00                       ; AC75
    sta  zp_track_hi                ; AC77
    txa                             ; AC79
    asl  a                          ; AC7A
    asl  a                          ; AC7B
    tay                             ; AC7C
    iny                             ; AC7D
    iny                             ; AC7E
    lda  zp_track_lo                ; AC7F
    jsr  ApuWrite                   ; AC81
    iny                             ; AC84
    lda  zp_track_hi                ; AC85
    cmp  $6ECE,y                    ; AC87
    beq  @done                      ; AC8A
    jsr  ApuWriteC8                    ; AC8C
@done:
    rts                             ; AC8F

VibratoTick:
    cpx  #$03                       ; AC90
    beq  @done                      ; AC92
    lda  $6E30,x                    ; AC94
    and  #$10                       ; AC97
    beq  @done                      ; AC99
    dec  $6F0B,x                    ; AC9B
    bpl  @done                      ; AC9E
    lda  #$00                       ; ACA0
    sta  $6F0B,x                    ; ACA2
    dec  $6EC8,x                    ; ACA5
    bpl  @skip3                     ; ACA8
    lda  $6EC5,x                    ; ACAA
    sta  $6EC8,x                    ; ACAD
    lda  $6ECB,x                    ; ACB0
    lsr  a                          ; ACB3
    sta  zp_snd_ptr_hi              ; ACB4
    clc                             ; ACB6
    adc  $6EBF,x                    ; ACB7
    sta  zp_snd_ptr_lo              ; ACBA
    lda  $6EC2,x                    ; ACBC
    bmi  @skip                      ; ACBF
    clc                             ; ACC1
    adc  zp_snd_ptr_lo              ; ACC2
    cmp  $6ECB,x                    ; ACC4
    bcc  @skip2                     ; ACC7
    lda  #$00                       ; ACC9
    sec                             ; ACCB
    sbc  $6EC2,x                    ; ACCC
    sta  $6EC2,x                    ; ACCF
    lda  $6ECB,x                    ; ACD2
    jmp  @skip2                     ; ACD5

@skip:
    clc                             ; ACD8
    adc  zp_snd_ptr_lo              ; ACD9
    bcs  @skip2                     ; ACDB
    lda  #$00                       ; ACDD
    sec                             ; ACDF
    sbc  $6EC2,x                    ; ACE0
    sta  $6EC2,x                    ; ACE3
@skip2:
    sec                             ; ACE6
    sbc  zp_snd_ptr_hi              ; ACE7
    sta  $6EBF,x                    ; ACE9
@skip3:
    lda  $6E28,x                    ; ACEC
    ora  #$01                       ; ACEF
    sta  $6E28,x                    ; ACF1
@done:
    rts                             ; ACF4

VibratoReset:
    lda  $6F08,x                    ; ACF5
    sta  $6F0B,x                    ; ACF8
    lda  $6EC5,x                    ; ACFB
    sta  $6EC8,x                    ; ACFE
    cmp  #$FF                       ; AD01
    bne  @skip                      ; AD03
    lda  #$F8                       ; AD05
    bne  @skip4                     ; AD07
@skip:
    cmp  #$FE                       ; AD09
    bne  @skip2                     ; AD0B
    lda  #$F0                       ; AD0D
    bne  @skip4                     ; AD0F
@skip2:
    cmp  #$FD                       ; AD11
    bne  @skip3                     ; AD13
    lda  #$10                       ; AD15
    bne  @skip4                     ; AD17
@skip3:
    lda  #$00                       ; AD19
@skip4:
    sta  $6EBF,x                    ; AD1B
    lda  $6EC2,x                    ; AD1E
    bpl  @done                      ; AD21
    lda  #$00                       ; AD23
    sec                             ; AD25
    sbc  $6EC2,x                    ; AD26
    sta  $6EC2,x                    ; AD29
    lda  $6E28,x                    ; AD2C
    ora  #$20                       ; AD2F
    sta  $6E28,x                    ; AD31
@done:
    rts                             ; AD34

AdvanceTrackPtr:
    tya                             ; AD35
    clc                             ; AD36
    adc  zp_track_lo                ; AD37
    sta  zp_track_lo                ; AD39
    bcc  @skip                      ; AD3B
    inc  zp_track_hi                ; AD3D
@skip:
    ldy  #$00                       ; AD3F
    rts                             ; AD41

MulC5:
    lda  zp_snd_ptr_lo              ; AD42
    bne  @skip                      ; AD44
    rts                             ; AD46

@skip:
    txa                             ; AD47
    pha                             ; AD48
    lda  #$00                       ; AD49
    ldx  #$08                       ; AD4B
@loop:
    lsr  zp_snd_ptr_lo              ; AD4D
    bcc  @skip2                     ; AD4F
    clc                             ; AD51
    adc  zp_snd_ptr_hi              ; AD52
@skip2:
    ror  a                          ; AD54
    dex                             ; AD55
    bne  @loop                      ; AD56
    sta  zp_snd_ptr_lo              ; AD58
    pla                             ; AD5A
    tax                             ; AD5B
    rts                             ; AD5C

; pulse period low byte by note (0 = A1), 94 notes; the high bits are PeriodHiOf
PeriodLo:
    .byte $F1,$80,$13,$AD,$4D,$F3,$9D,$4D,$00,$B8,$75,$35       ; AD5D notes 00-0B
    .byte $F8,$BF,$89,$56,$26,$F9,$CE,$A6,$7F,$5C,$3A,$1A       ; AD69 notes 0C-17
    .byte $FB,$DF,$C4,$AB,$93,$7C,$67,$52,$3F,$2D,$1C,$0C       ; AD75 notes 18-23
    .byte $FD,$EF,$E2,$D2,$C9,$BD,$B3,$A9,$9F,$96,$8E,$86       ; AD81 notes 24-2F
    .byte $7E,$77,$70,$6A,$64,$5E,$59,$54,$4F,$4B,$46,$42       ; AD8D notes 30-3B
    .byte $3F,$3B,$38,$34,$31,$2F,$2C,$29,$27,$25,$23,$21       ; AD99 notes 3C-47
    .byte $1F,$1D,$1B,$1A,$18,$17,$15,$14,$13,$12,$11,$10       ; ADA5 notes 48-53
    .byte $0F,$0E,$0D,$0C,$0C,$0B,$0A,$0A,$09,$08               ; ADB1 notes 54-5F
; PeriodLo of the next note up: VibratoDown takes this note minus the next one (one semitone) and scales it (MulC5)
PeriodLoNext = PeriodLo+1
; pulse period high bits for notes 00-17 (PeriodHiOf returns 1 for 18-23 and 0 for 24+, so bytes 18-35 are never read)
PeriodHi:
    .byte $07,$07,$07,$06,$06,$05,$05,$05,$04,$04,$04,$04,$03,$03,$03,$03; ADBB
    .byte $03,$02,$02,$02,$02,$02,$02,$02,$00,$00,$00,$00,$00,$00,$00,$00; ADCB
    .byte $00,$00,$00,$00                                           ; ADDB
; noise INSTR
DrumTables:
    .word InstrD0, InstrD0, InstrD2, InstrD3                    ; ADDF
    .word InstrD4, InstrD5                                      ; ADE7
InstrD0:
    INSTR_REC EnvSteps0, $F0, $08                               ; ADEB
EnvSteps0:
    .byte $FF,$1E,$FF,$F6,$05,$FB,$0A,$14,$02,$FE,$00           ; ADEF
InstrD2:
    INSTR_REC $0000, $F0, $08                                   ; ADFA
    INSTR_REC $0000, $B0, $08                                   ; ADFE
    INSTR_REC $0000, $70, $08                                   ; AE02
    INSTR_REC $0000, $30, $08                                   ; AE06
    INSTR_REC $0000, $30, $81                                   ; AE0A
    INSTR_REC $0000, $30, $89                                   ; AE0E
    INSTR_REC $0000, $30, $96                                   ; AE12
    INSTR_REC $0000, $30, $FA                                   ; AE16
    INSTR_REC $0000, $30, $99                                   ; AE1A
    INSTR_REC $0000, $30, $AA                                   ; AE1E
    INSTR_REC $0000, $30, $EF                                   ; AE22
    INSTR_REC $0000, $B0, $8F                                   ; AE26
InstrD3:
    INSTR_REC EnvSteps1, $F0, $08                               ; AE2A
    INSTR_REC EnvSteps1, $B0, $08                               ; AE2E
    INSTR_REC EnvSteps1, $70, $08                               ; AE32
    INSTR_REC EnvSteps1, $30, $08                               ; AE36
EnvSteps1:
    .byte $FF,$22,$FF,$00,$0A,$00,$00                           ; AE3A
InstrD4:
    INSTR_REC EnvSteps2, $F0, $94                               ; AE41
    INSTR_REC EnvSteps2, $B0, $94                               ; AE45
    INSTR_REC EnvSteps2, $70, $94                               ; AE49
    INSTR_REC EnvSteps2, $30, $94                               ; AE4D
EnvSteps2:
    .byte $FF,$1E,$FF,$EC,$06,$FE,$00                           ; AE51
InstrD5:
    INSTR_REC EnvSteps3, $0F, $00                               ; AE58
    INSTR_REC EnvSteps4, $06, $00                               ; AE5C
    INSTR_REC EnvSteps5, $0F, $00                               ; AE60
    INSTR_REC EnvSteps5, $0E, $00                               ; AE64
    INSTR_REC EnvSteps5, $FD, $00                               ; AE68
    INSTR_REC EnvSteps5, $0C, $00                               ; AE6C
    INSTR_REC EnvSteps5, $0B, $00                               ; AE70
    INSTR_REC EnvSteps5, $05, $00                               ; AE74
    INSTR_REC EnvSteps5, $04, $00                               ; AE78
    INSTR_REC EnvSteps5, $03, $00                               ; AE7C
    INSTR_REC EnvSteps5, $02, $00                               ; AE80
    INSTR_REC EnvSteps5, $00, $00                               ; AE84
    INSTR_REC EnvSteps6, $0C, $00                               ; AE88
    INSTR_REC EnvSteps7, $06, $00                               ; AE8C
EnvSteps3:
    .byte $F0,$03,$FF,$00,$01,$A6,$02,$FF,$00                   ; AE90
EnvSteps4:
    .byte $B4,$03,$FF,$A6,$00                                   ; AE99
; step envelope (as EnvSteps0) shared by InstrD5 entries 2-11
EnvSteps5:
    .byte $FF,$0E,$FF,$E7,$08,$F2,$00,$FF,$1E,$FF,$E2,$05,$FE,$00,$7F,$05; AE9E
    .byte $FF,$10,$05,$F6,$04,$FF,$00                           ; AEAE
EnvSteps6:
    .byte $FF,$14,$FF,$E7,$06,$FB,$00                           ; AEB5
EnvSteps7:
    .byte $E1,$0A,$FF,$E7,$08,$FB,$00                           ; AEBC
; INSTR
EnvelopeTables:
    .word InstrE0, InstrE1, InstrE2, InstrE3                    ; AEC3
    .word InstrE4, InstrE5, InstrE6, InstrE7                    ; AECB
    .word InstrE8, InstrE9                                      ; AED3
InstrE0:
    INSTR_REC VolCurve0, $00, $00                               ; AED7
InstrE1:
    INSTR_REC VolCurve1, $F0, $08                               ; AEDB
    INSTR_REC VolCurve1, $B0, $08                               ; AEDF
    INSTR_REC VolCurve1, $70, $08                               ; AEE3
    INSTR_REC VolCurve1, $30, $08                               ; AEE7
InstrE2:
    INSTR_REC VolCurve2, $F0, $08                               ; AEEB
    INSTR_REC VolCurve2, $B0, $08                               ; AEEF
    INSTR_REC VolCurve2, $70, $08                               ; AEF3
    INSTR_REC VolCurve2, $30, $08                               ; AEF7
InstrE3:
    INSTR_REC VolCurve3, $F0, $08                               ; AEFB
    INSTR_REC VolCurve3, $B0, $08                               ; AEFF
    INSTR_REC VolCurve3, $70, $08                               ; AF03
    INSTR_REC VolCurve3, $30, $08                               ; AF07
InstrE4:
    INSTR_REC VolCurve4, $F0, $08                               ; AF0B
    INSTR_REC VolCurve4, $B0, $08                               ; AF0F
    INSTR_REC VolCurve4, $70, $08                               ; AF13
    INSTR_REC VolCurve4, $30, $08                               ; AF17
InstrE5:
    INSTR_REC VolCurve5, $F0, $08                               ; AF1B
    INSTR_REC VolCurve5, $B0, $08                               ; AF1F
    INSTR_REC VolCurve5, $70, $08                               ; AF23
    INSTR_REC VolCurve5, $30, $08                               ; AF27
InstrE6:
    INSTR_REC VolCurve6, $F0, $08                               ; AF2B
    INSTR_REC VolCurve6, $B0, $08                               ; AF2F
    INSTR_REC VolCurve6, $70, $08                               ; AF33
    INSTR_REC VolCurve6, $30, $08                               ; AF37
InstrE7:
    INSTR_REC VolCurve7, $F0, $08                               ; AF3B
    INSTR_REC VolCurve7, $B0, $08                               ; AF3F
    INSTR_REC VolCurve7, $70, $08                               ; AF43
    INSTR_REC VolCurve7, $30, $08                               ; AF47
InstrE8:
    INSTR_REC VolCurve8, $F0, $08                               ; AF4B
    INSTR_REC VolCurve8, $B0, $08                               ; AF4F
    INSTR_REC VolCurve8, $70, $08                               ; AF53
    INSTR_REC VolCurve8, $30, $08                               ; AF57
InstrE9:
    INSTR_REC VolCurve9, $F0, $08                               ; AF5B
    INSTR_REC VolCurve9, $B0, $08                               ; AF5F
    INSTR_REC VolCurve9, $70, $08                               ; AF63
    INSTR_REC VolCurve9, $30, $08                               ; AF67
VolCurve0:
    .byte $00,$10,$20,$30,$40,$50,$60,$70,$80,$90,$A0,$B0,$C0,$D0,$E0,$F0; AF6B
; volume curve (as VolCurve0): linear fade F -> 0
VolCurve1:
    .byte $F0,$E0,$D0,$C0,$B0,$A0,$90,$80,$70,$60,$50,$40,$30,$20,$10,$00; AF7B
; volume curve: quick swell 4-8-F, then fade to 1
VolCurve2:
    .byte $40,$80,$F0,$D0,$C0,$B0,$A0,$90,$80,$70,$60,$50,$40,$30,$20,$10; AF8B
; volume curve: dip F -> 8 -> F
VolCurve3:
    .byte $F0,$E0,$D0,$C0,$B0,$A0,$90,$80,$80,$90,$A0,$B0,$C0,$D0,$E0,$F0; AF9B
; volume curve: swell 8 -> F -> 8
VolCurve4:
    .byte $80,$90,$A0,$B0,$C0,$D0,$E0,$F0,$F0,$E0,$D0,$C0,$B0,$A0,$90,$80; AFAB
; volume curve: two fast fades (F -> 1, E -> 0)
VolCurve5:
    .byte $F0,$D0,$B0,$90,$70,$50,$30,$10,$E0,$C0,$A0,$80,$60,$40,$20,$00; AFBB
; volume curve: F, dip to C, back to E, then fade to 0
VolCurve6:
    .byte $F0,$E0,$D0,$C0,$C0,$D0,$E0,$D0,$C0,$A0,$80,$60,$40,$20,$10,$00; AFCB
; volume curve: fade with a bump (F 9 B 7 ... 0)
VolCurve7:
    .byte $F0,$D0,$B0,$90,$A0,$B0,$90,$70,$60,$50,$40,$30,$20,$10,$10,$00; AFDB
; volume curve: hold 4, rise to F, fall to 8 (crescendo)
VolCurve8:
    .byte $40,$40,$40,$40,$40,$40,$40,$60,$60,$70,$80,$A0,$C0,$F0,$B0,$80; AFEB
; volume curve: two accents (F F A 8 twice), then fade to 2
VolCurve9:
    .byte $F0,$F0,$A0,$80,$F0,$F0,$A0,$80,$70,$70,$60,$60,$50,$50,$40,$20; AFFB
; 16 x 16 volume table: index = curve level (high nibble, from a VolCurve) | channel volume ($6EB0) -> 30 | round(level x volume / 15) (constant-volume APU byte)
VolumeScale:
    .byte $30,$30,$30,$30,$30,$30,$30,$30,$30,$30,$30,$30,$30,$30,$30,$30; B00B level 0
    .byte $30,$30,$30,$30,$30,$30,$30,$30,$31,$31,$31,$31,$31,$31,$31,$31; B01B level 1
    .byte $30,$30,$30,$30,$31,$31,$31,$31,$31,$31,$31,$31,$32,$32,$32,$32; B02B level 2
    .byte $30,$30,$30,$31,$31,$31,$31,$31,$32,$32,$32,$32,$32,$33,$33,$33; B03B level 3
    .byte $30,$30,$31,$31,$31,$31,$32,$32,$32,$32,$33,$33,$33,$33,$34,$34; B04B level 4
    .byte $30,$30,$31,$31,$31,$32,$32,$32,$33,$33,$33,$34,$34,$34,$35,$35; B05B level 5
    .byte $30,$30,$31,$31,$32,$32,$32,$33,$33,$34,$34,$34,$35,$35,$36,$36; B06B level 6
    .byte $30,$30,$31,$31,$32,$32,$33,$33,$34,$34,$35,$35,$36,$36,$37,$37; B07B level 7
    .byte $30,$31,$31,$32,$32,$33,$33,$34,$34,$35,$35,$36,$36,$37,$37,$38; B08B level 8
    .byte $30,$31,$31,$32,$32,$33,$34,$34,$35,$35,$36,$37,$37,$38,$38,$39; B09B level 9
    .byte $30,$31,$31,$32,$33,$33,$34,$35,$35,$36,$37,$37,$38,$39,$39,$3A; B0AB level A
    .byte $30,$31,$31,$32,$33,$34,$34,$35,$36,$37,$37,$38,$39,$3A,$3A,$3B; B0BB level B
    .byte $30,$31,$32,$32,$33,$34,$35,$36,$36,$37,$38,$39,$3A,$3A,$3B,$3C; B0CB level C
    .byte $30,$31,$32,$33,$33,$34,$35,$36,$37,$38,$39,$3A,$3A,$3B,$3C,$3D; B0DB level D
    .byte $30,$31,$32,$33,$34,$35,$36,$37,$37,$38,$39,$3A,$3B,$3C,$3D,$3E; B0EB level E
    .byte $30,$31,$32,$33,$34,$35,$36,$37,$38,$39,$3A,$3B,$3C,$3D,$3E,$3F; B0FB level F
; opcode D9's 3-byte entries, by $6EFF: a byte the opcode skips, then a sound header pointer (entry 0: 00, SoundD9_0; entry 1's bytes 13 00 A0 point at nothing). 9F72 also reads (lo, hi) pairs here and at +1 (SoundD9Ptrs), X = 2 x ($6E21 - 1)
SoundD9Entries:
    .byte $00                                                       ; B10B
; SoundD9Entries + 1: the high byte of 9F72's (lo, hi) pairs
SoundD9Ptrs:
    .word SoundD9_0                                                 ; B10C
    .byte $13,$00,$A0                                               ; B10E
; sound header (effect priority 4F; tracks 5 and 7): read only by opcode D9 (A77B: 3-byte entries from B10B), in no song
SoundD9_0:
    .byte $4F,$05,$08,$00,$07,$18,$00,$FF,$CD,$42,$01               ; B111
    .byte $4C,$C4,$78,$CA,$C1,$FF,$01,$CE,$03,$0F,$00,$CB,$D3,$C4,$64,$4C; B11C
    .byte $CA,$01,$48,$C4,$3C,$C5,$FE,$01,$CE,$0A,$20,$00,$41,$C5,$FB,$01; B12C
    .byte $CE,$08,$28,$00,$CB,$D3                                   ; B13C
; 45 words; effect headers B19C-B8A0
SfxTable:
    .word Sfx_00, Sfx_01, Sfx_02, Sfx_03                            ; B142
    .word Sfx_04, Sfx_05, Sfx_06, Sfx_07                            ; B14A
    .word Sfx_08, Sfx_09, Sfx_0A, Sfx_0B                            ; B152
    .word Sfx_0C, Sfx_0D, Sfx_0E, Sfx_0F                            ; B15A
    .word Sfx_10, Sfx_11, Sfx_12, Sfx_13                            ; B162
    .word Sfx_13, Sfx_13, Sfx_16, Sfx_17                            ; B16A
    .word Sfx_18, Sfx_19, Sfx_1A, Sfx_1B                            ; B172
    .word Sfx_1C, Sfx_1D, Sfx_1E, Sfx_1F                            ; B17A
    .word Sfx_20, Sfx_21, Sfx_22, Sfx_23                            ; B182
    .word Sfx_24, Sfx_25, Sfx_26, Sfx_27                            ; B18A
    .word Sfx_28, Sfx_29, Sfx_2A, Sfx_2B                            ; B192
    .word Sfx_2C                                                    ; B19A
Sfx_00:
    .byte $40,$07,<(Sfx_00_ch7-Sfx_00),>(Sfx_00_ch7-Sfx_00),$05,<(Sfx_00_ch5-Sfx_00),>(Sfx_00_ch5-Sfx_00),$FF; B19C sfx 0 header: ch7 +0008, ch5 +001C
Sfx_00_ch7:
    VOL $64                                 ; B1A4
    P4E                                     ; B1A6
    KEY_ON                                  ; B1A7
Sfx_00_loop1:
    PITCH_REL $FF                           ; B1A8
    W1                                      ; B1AA
    LOOP_A $04, Sfx_00_loop1-Sfx_00         ; B1AB
Sfx_00_loop2:
    VOL_REL $F6                             ; B1AF
    W2                                      ; B1B1
    LOOP_A $02, Sfx_00_loop2-Sfx_00         ; B1B2
    RELEASE                                 ; B1B6
    END_TRACK                               ; B1B7
Sfx_00_ch5:
    INSTR $42, $00                          ; B1B8
    VOL $78                                 ; B1BB
    KEY_ON                                  ; B1BD
    P4C                                     ; B1BE
    W2                                      ; B1BF
    RELEASE                                 ; B1C0
    KEY_ON                                  ; B1C1
    P47                                     ; B1C2
    W2                                      ; B1C3
    RELEASE                                 ; B1C4
    END_TRACK                               ; B1C5
Sfx_01:
    .byte $40,$05,<(Sfx_01_ch5-Sfx_01),>(Sfx_01_ch5-Sfx_01),$07,<(Sfx_01_ch7-Sfx_01),>(Sfx_01_ch7-Sfx_01),$FF; B1C6 sfx 1 header: ch5 +0028, ch7 +0008
Sfx_01_ch7:
    VOL $6E                                 ; B1CE
    P4C                                     ; B1D0
    KEY_ON                                  ; B1D1
    W2                                      ; B1D2
    RELEASE                                 ; B1D3
    W1                                      ; B1D4
    KEY_ON                                  ; B1D5
    P4F                                     ; B1D6
    W2                                      ; B1D7
    VOL_REL $EC                             ; B1D8
    P4B                                     ; B1DA
    W2                                      ; B1DB
Sfx_01_loop1:
    VOL_REL $F6                             ; B1DC
    W1                                      ; B1DE
    LOOP_A $06, Sfx_01_loop1-Sfx_01         ; B1DF
    VOL $2D                                 ; B1E3
Sfx_01_loop2:
    VOL_REL $FE                             ; B1E5
    W1                                      ; B1E7
    LOOP_A $05, Sfx_01_loop2-Sfx_01         ; B1E8
    RELEASE                                 ; B1EC
    END_TRACK                               ; B1ED
Sfx_01_ch5:
    INSTR $42, $01                          ; B1EE
    VOL $6E                                 ; B1F1
    SWEEP $8D                               ; B1F3
    P46                                     ; B1F5
    KEY_ON                                  ; B1F6
    W1                                      ; B1F7
    P52                                     ; B1F8
    W1                                      ; B1F9
    P47                                     ; B1FA
    W1                                      ; B1FB
    P53                                     ; B1FC
    W1                                      ; B1FD
    P48                                     ; B1FE
    W1                                      ; B1FF
    P54                                     ; B200
    W1                                      ; B201
    P4B                                     ; B202
    W1                                      ; B203
    END_TRACK                               ; B204
Sfx_02:
    .byte $42,$07,<(Sfx_02_ch7-Sfx_02),>(Sfx_02_ch7-Sfx_02),$FF; B205 sfx 2 header: ch7 +0005
Sfx_02_ch7:
    VOL $7F                                 ; B20A
    P4A                                     ; B20C
    KEY_ON                                  ; B20D
    W3                                      ; B20E
    RELEASE                                 ; B20F
    W1                                      ; B210
    P45                                     ; B211
    KEY_ON                                  ; B212
    W6                                      ; B213
    RELEASE                                 ; B214
    END_TRACK                               ; B215
Sfx_03:
    .byte $40,$07,<(Sfx_03_ch7-Sfx_03),>(Sfx_03_ch7-Sfx_03),$FF; B216 sfx 3 header: ch7 +0005
Sfx_03_ch7:
    VOL $7F                                 ; B21B
    P4E                                     ; B21D
    KEY_ON                                  ; B21E
    W3                                      ; B21F
    RELEASE                                 ; B220
    W1                                      ; B221
    P4C                                     ; B222
    KEY_ON                                  ; B223
    W5                                      ; B224
    RELEASE                                 ; B225
    END_TRACK                               ; B226
Sfx_04:
    .byte $40,$07,<(Sfx_04_ch7-Sfx_04),>(Sfx_04_ch7-Sfx_04),$FF; B227 sfx 4 header: ch7 +0005
Sfx_04_ch7:
    VOL $7F                                 ; B22C
    P4D                                     ; B22E
    KEY_ON                                  ; B22F
    W2                                      ; B230
    RELEASE                                 ; B231
    W1                                      ; B232
    VOL $5A                                 ; B233
    P45                                     ; B235
    KEY_ON                                  ; B236
Sfx_04_loop1:
    VOL_REL $07                             ; B237
    W1                                      ; B239
    LOOP_A $03, Sfx_04_loop1-Sfx_04         ; B23A
Sfx_04_loop2:
    PITCH_REL $01                           ; B23E
    VOL_REL $FB                             ; B240
    W1                                      ; B242
    LOOP_A $03, Sfx_04_loop2-Sfx_04         ; B243
    END_TRACK                               ; B247
Sfx_05:
    .byte $41,$07,<(Sfx_05_ch7-Sfx_05),>(Sfx_05_ch7-Sfx_05),$06,<(Sfx_05_ch6-Sfx_05),>(Sfx_05_ch6-Sfx_05),$FF; B248 sfx 5 header: ch7 +0008, ch6 +0016
Sfx_05_ch7:
    VOL $64                                 ; B250
    PITCH $0E                               ; B252
    KEY_ON                                  ; B254
    W4                                      ; B255
    RELEASE                                 ; B256
    W2                                      ; B257
    PITCH $0E                               ; B258
    KEY_ON                                  ; B25A
    W8                                      ; B25B
    RELEASE                                 ; B25C
    END_TRACK                               ; B25D
Sfx_05_ch6:
    P58                                     ; B25E
    KEY_ON                                  ; B25F
    W4                                      ; B260
    RELEASE                                 ; B261
    W2                                      ; B262
    PITCH $5A                               ; B263
    KEY_ON                                  ; B265
    W8                                      ; B266
    RELEASE                                 ; B267
    END_TRACK                               ; B268
Sfx_06:
    .byte $40,$07,<(Sfx_06_ch7-Sfx_06),>(Sfx_06_ch7-Sfx_06),$FF; B269 sfx 6 header: ch7 +0005
Sfx_06_ch7:
    VOL $7F                                 ; B26E
    P4D                                     ; B270
    KEY_ON                                  ; B271
    W2                                      ; B272
    RELEASE                                 ; B273
    W2                                      ; B274
    P4C                                     ; B275
    KEY_ON                                  ; B276
    W3                                      ; B277
    RELEASE                                 ; B278
    END_TRACK                               ; B279
Sfx_07:
    .byte $40,$07,<(Sfx_07_ch7-Sfx_07),>(Sfx_07_ch7-Sfx_07),$FF; B27A sfx 7 header: ch7 +0005
Sfx_07_ch7:
    VOL $7F                                 ; B27F
    P47                                     ; B281
    KEY_ON                                  ; B282
    W1                                      ; B283
    P4B                                     ; B284
    W1                                      ; B285
    P4C                                     ; B286
    RELEASE                                 ; B287
    W1                                      ; B288
    VOL $64                                 ; B289
    KEY_ON                                  ; B28B
Sfx_07_loop1:
    W1                                      ; B28C
    VOL_REL $F1                             ; B28D
    LOOP_A $04, Sfx_07_loop1-Sfx_07         ; B28F
    RELEASE                                 ; B293
    W1                                      ; B294
    KEY_ON                                  ; B295
    W2                                      ; B296
    RELEASE                                 ; B297
    END_TRACK                               ; B298
Sfx_08:
    .byte $40,$07,<(Sfx_08+7-Sfx_08),>(Sfx_08+7-Sfx_08),$05,<(Sfx_08_ch5-Sfx_08),>(Sfx_08_ch5-Sfx_08),$C4; B299 sfx 8 header: ch7 +0007, ch5 +002A
    .byte $0A                                                       ; B2A1
    P49                                     ; B2A2
    W1                                      ; B2A3
    KEY_ON                                  ; B2A4
    W5                                      ; B2A5
Sfx_08_loop1:
    VOL_REL $14                             ; B2A6
    PITCH_REL $FF                           ; B2A8
    W1                                      ; B2AA
    LOOP_A $05, Sfx_08_loop1-Sfx_08         ; B2AB
Sfx_08_loop2:
    VOL_REL $E2                             ; B2AF
    PITCH_REL $01                           ; B2B1
    W1                                      ; B2B3
    LOOP_A $03, Sfx_08_loop2-Sfx_08         ; B2B4
    VOL_REL $FB                             ; B2B8
    W5                                      ; B2BA
    VOL_REL $FC                             ; B2BB
    W4                                      ; B2BD
    VOL_REL $FD                             ; B2BE
    W3                                      ; B2C0
    RELEASE                                 ; B2C1
    END_TRACK                               ; B2C2
Sfx_08_ch5:
    INSTR $42, $00                          ; B2C3
    VOL $0A                                 ; B2C6
    P67                                     ; B2C8
    SWEEP $8D                               ; B2C9
    W1                                      ; B2CB
    KEY_ON                                  ; B2CC
Sfx_08_loop3:
    VOL_REL $14                             ; B2CD
    W1                                      ; B2CF
    LOOP_A $05, Sfx_08_loop3-Sfx_08         ; B2D0
Sfx_08_loop4:
    P67                                     ; B2D4
    KEY_ON                                  ; B2D5
    W2                                      ; B2D6
    P6B                                     ; B2D7
    W2                                      ; B2D8
    VOL_REL $EC                             ; B2D9
    LOOP_A $02, Sfx_08_loop4-Sfx_08         ; B2DB
    P67                                     ; B2DF
    VOL_REL $E7                             ; B2E0
    W4                                      ; B2E2
    VOL_REL $ED                             ; B2E3
    W6                                      ; B2E5
    VOL_REL $F6                             ; B2E6
    W4                                      ; B2E8
    VOL_REL $F8                             ; B2E9
    W5                                      ; B2EB
    VOL_REL $FD                             ; B2EC
    W3                                      ; B2EE
    RELEASE                                 ; B2EF
    END_TRACK                               ; B2F0
Sfx_09:
    .byte $4F,$04,<(Sfx_09_ch4-Sfx_09),>(Sfx_09_ch4-Sfx_09),$05,<(Sfx_09_ch5-Sfx_09),>(Sfx_09_ch5-Sfx_09),$FF; B2F1 sfx 9 header: ch4 +0008, ch5 +001A
Sfx_09_ch4:
    INSTR $42, $00                          ; B2F9
    VOL $7F                                 ; B2FC
Sfx_09_loop1:
    P4F                                     ; B2FE
    KEY_ON                                  ; B2FF
    W4                                      ; B300
    P53                                     ; B301
    W4                                      ; B302
    VOL_REL $EC                             ; B303
    LOOP_A $05, Sfx_09_loop1-Sfx_09         ; B305
    RELEASE                                 ; B309
    END_TRACK                               ; B30A
Sfx_09_ch5:
    INSTR $42, $00                          ; B30B
    VOL $7F                                 ; B30E
Sfx_09_loop2:
    P53                                     ; B310
    KEY_ON                                  ; B311
    W4                                      ; B312
    P56                                     ; B313
    W4                                      ; B314
    VOL_REL $EC                             ; B315
    LOOP_A $05, Sfx_09_loop2-Sfx_09         ; B317
    RELEASE                                 ; B31B
    END_TRACK                               ; B31C
Sfx_0A:
    .byte $40,$05,<(Sfx_0A_ch5-Sfx_0A),>(Sfx_0A_ch5-Sfx_0A),$04,<(Sfx_0A_ch4-Sfx_0A),>(Sfx_0A_ch4-Sfx_0A),$FF; B31D sfx 10 header: ch5 +0008, ch4 +0015
Sfx_0A_ch5:
    INSTR $42, $00                          ; B325
    VOL $7F                                 ; B328
    P4F                                     ; B32A
    KEY_ON                                  ; B32B
    W3                                      ; B32C
    SWEEP $8C                               ; B32D
    W9                                      ; B32F
    RELEASE                                 ; B330
    END_TRACK                               ; B331
Sfx_0A_ch4:
    INSTR $42, $00                          ; B332
    VOL $7F                                 ; B335
    P50                                     ; B337
    KEY_ON                                  ; B338
    W3                                      ; B339
    SWEEP $8C                               ; B33A
    W9                                      ; B33C
    RELEASE                                 ; B33D
    END_TRACK                               ; B33E
Sfx_0B:
    .byte $4F,$05,<(Sfx_0B_ch5-Sfx_0B),>(Sfx_0B_ch5-Sfx_0B),$FF; B33F sfx 11 header: ch5 +0005
Sfx_0B_ch5:
    INSTR $42, $01                          ; B344
    VOL $7F                                 ; B347
    P5D                                     ; B349
    KEY_ON                                  ; B34A
    W1                                      ; B34B
    VOL $50                                 ; B34C
Sfx_0B_loop1:
    PITCH_REL $03                           ; B34E
    W1                                      ; B350
    VOL_REL $F9                             ; B351
    LOOP_A $0A, Sfx_0B_loop1-Sfx_0B         ; B353
    RELEASE                                 ; B357
    VOL $37                                 ; B358
    P5D                                     ; B35A
    KEY_ON                                  ; B35B
Sfx_0B_loop2:
    PITCH_REL $03                           ; B35C
    W1                                      ; B35E
    VOL_REL $FA                             ; B35F
    LOOP_A $09, Sfx_0B_loop2-Sfx_0B         ; B361
    RELEASE                                 ; B365
    VOL $19                                 ; B366
    P5D                                     ; B368
    KEY_ON                                  ; B369
Sfx_0B_loop3:
    PITCH_REL $03                           ; B36A
    W1                                      ; B36C
    VOL_REL $FD                             ; B36D
    LOOP_A $07, Sfx_0B_loop3-Sfx_0B         ; B36F
    RELEASE                                 ; B373
    END_TRACK                               ; B374
Sfx_0C:
    .byte $41,$05,<(Sfx_0C_ch5-Sfx_0C),>(Sfx_0C_ch5-Sfx_0C),$06,<(Sfx_0C_ch6-Sfx_0C),>(Sfx_0C_ch6-Sfx_0C),$07,<(Sfx_0C_ch7-Sfx_0C),>(Sfx_0C_ch7-Sfx_0C),$FF; B375 sfx 12 header: ch5 +000B, ch6 +0026, ch7 +0034
Sfx_0C_ch5:
    INSTR $42, $00                          ; B380
    VOL $7F                                 ; B383
    P46                                     ; B385
    KEY_ON                                  ; B386
Sfx_0C_loop1:
    FINE_REL $7F                            ; B387
    W1                                      ; B389
    LOOP_A $0A, Sfx_0C_loop1-Sfx_0C         ; B38A
Sfx_0C_loop2:
    PITCH_REL $01                           ; B38E
    W1                                      ; B390
    PITCH_REL $FF                           ; B391
    W1                                      ; B393
    LOOP_A $0B, Sfx_0C_loop2-Sfx_0C         ; B394
    W1                                      ; B398
    RELEASE                                 ; B399
    END_TRACK                               ; B39A
Sfx_0C_ch6:
    KEY_ON                                  ; B39B
    P56                                     ; B39C
    W2                                      ; B39D
    RELEASE                                 ; B39E
    KEY_ON                                  ; B39F
    P51                                     ; B3A0
    W2                                      ; B3A1
    RELEASE                                 ; B3A2
    LOOP_A $08, Sfx_0C_ch6-Sfx_0C           ; B3A3
    RELEASE                                 ; B3A7
    END_TRACK                               ; B3A8
Sfx_0C_ch7:
    VOL $3C                                 ; B3A9
    P4A                                     ; B3AB
    KEY_ON                                  ; B3AC
Sfx_0C_loop3:
    VOL_REL $F6                             ; B3AD
    W1                                      ; B3AF
    LOOP_A $0A, Sfx_0C_loop3-Sfx_0C         ; B3B0
    RELEASE                                 ; B3B4
    W22                                     ; B3B5
    VOL $69                                 ; B3B6
    P4E                                     ; B3B8
    KEY_ON                                  ; B3B9
Sfx_0C_loop4:
    VOL_REL $F6                             ; B3BA
    W1                                      ; B3BC
    LOOP_A $0A, Sfx_0C_loop4-Sfx_0C         ; B3BD
    RELEASE                                 ; B3C1
    END_TRACK                               ; B3C2
Sfx_0D:
    .byte $40,$05,<(Sfx_0D_ch5-Sfx_0D),>(Sfx_0D_ch5-Sfx_0D),$07,<(Sfx_0D_ch7-Sfx_0D),>(Sfx_0D_ch7-Sfx_0D),$FF; B3C3 sfx 13 header: ch5 +0008, ch7 +003A
Sfx_0D_ch5:
    INSTR $42, $03                          ; B3CB
    VOL $64                                 ; B3CE
    P7F                                     ; B3D0
    KEY_ON                                  ; B3D1
    W1                                      ; B3D2
    RELEASE                                 ; B3D3
    W1                                      ; B3D4
    P73                                     ; B3D5
    KEY_ON                                  ; B3D6
Sfx_0D_loop1:
    W1                                      ; B3D7
    PITCH_REL $03                           ; B3D8
    VOL_REL $E2                             ; B3DA
    LOOP_A $03, Sfx_0D_loop1-Sfx_0D         ; B3DC
    VOL $64                                 ; B3E0
    P7F                                     ; B3E2
    KEY_ON                                  ; B3E3
    W1                                      ; B3E4
    RELEASE                                 ; B3E5
    W1                                      ; B3E6
    P7D                                     ; B3E7
    KEY_ON                                  ; B3E8
Sfx_0D_loop2:
    W1                                      ; B3E9
    FINE_REL $D8                            ; B3EA
    VOL_REL $E2                             ; B3EC
    LOOP_A $03, Sfx_0D_loop2-Sfx_0D         ; B3EE
Sfx_0D_loop3:
    W1                                      ; B3F2
    VOL_REL $FF                             ; B3F3
    FINE_REL $14                            ; B3F5
    LOOP_A $08, Sfx_0D_loop3-Sfx_0D         ; B3F7
    RELEASE                                 ; B3FB
    END_TRACK                               ; B3FC
Sfx_0D_ch7:
    VOL $7F                                 ; B3FD
    P44                                     ; B3FF
    KEY_ON                                  ; B400
    W1                                      ; B401
    RELEASE                                 ; B402
    W1                                      ; B403
    P42                                     ; B404
    VOL $3E                                 ; B405
    KEY_ON                                  ; B407
Sfx_0D_loop4:
    VOL_REL $EC                             ; B408
    W1                                      ; B40A
    LOOP_A $03, Sfx_0D_loop4-Sfx_0D         ; B40B
    VOL $7F                                 ; B40F
    P44                                     ; B411
    KEY_ON                                  ; B412
    W1                                      ; B413
    RELEASE                                 ; B414
    W1                                      ; B415
    P42                                     ; B416
    VOL $3E                                 ; B417
    KEY_ON                                  ; B419
Sfx_0D_loop5:
    VOL_REL $F6                             ; B41A
    W1                                      ; B41C
    LOOP_A $06, Sfx_0D_loop5-Sfx_0D         ; B41D
    RELEASE                                 ; B421
    END_TRACK                               ; B422
Sfx_0E:
    .byte $40,$05,<(Sfx_0E_ch5-Sfx_0E),>(Sfx_0E_ch5-Sfx_0E),$FF; B423 sfx 14 header: ch5 +0005
Sfx_0E_ch5:
    INSTR $42, $01                          ; B428
    SWEEP $91                               ; B42B
    VOL $00                                 ; B42D
    PITCH $60                               ; B42F
    KEY_ON                                  ; B431
Sfx_0E_loop1:
    VOL_REL $3C                             ; B432
    W2                                      ; B434
    LOOP_A $02, Sfx_0E_loop1-Sfx_0E         ; B435
    RELEASE                                 ; B439
    VOL $00                                 ; B43A
    PITCH $64                               ; B43C
    KEY_ON                                  ; B43E
Sfx_0E_loop2:
    VOL_REL $32                             ; B43F
    W2                                      ; B441
    LOOP_A $02, Sfx_0E_loop2-Sfx_0E         ; B442
    RELEASE                                 ; B446
    VOL $00                                 ; B447
    PITCH $58                               ; B449
    KEY_ON                                  ; B44B
Sfx_0E_loop3:
    VOL_REL $14                             ; B44C
    W1                                      ; B44E
    LOOP_A $03, Sfx_0E_loop3-Sfx_0E         ; B44F
    RELEASE                                 ; B453
    END_TRACK                               ; B454
Sfx_0F:
    .byte $40,$07,<(Sfx_0F_ch7-Sfx_0F),>(Sfx_0F_ch7-Sfx_0F),$FF; B455 sfx 15 header: ch7 +0005
Sfx_0F_ch7:
    VOL $14                                 ; B45A
    P47                                     ; B45C
    KEY_ON                                  ; B45D
Sfx_0F_loop1:
    W1                                      ; B45E
    VOL_REL $14                             ; B45F
    LOOP_A $05, Sfx_0F_loop1-Sfx_0F         ; B461
    RELEASE                                 ; B465
    VOL $64                                 ; B466
    KEY_ON                                  ; B468
Sfx_0F_loop2:
    VOL_REL $EA                             ; B469
    PITCH_REL $01                           ; B46B
    W1                                      ; B46D
    LOOP_A $04, Sfx_0F_loop2-Sfx_0F         ; B46E
    RELEASE                                 ; B472
    VOL $46                                 ; B473
    KEY_ON                                  ; B475
Sfx_0F_loop3:
    VOL_REL $E2                             ; B476
    W1                                      ; B478
    LOOP_A $02, Sfx_0F_loop3-Sfx_0F         ; B479
    RELEASE                                 ; B47D
    VOL $28                                 ; B47E
    KEY_ON                                  ; B480
Sfx_0F_loop4:
    VOL_REL $F1                             ; B481
    W1                                      ; B483
    LOOP_A $02, Sfx_0F_loop4-Sfx_0F         ; B484
    RELEASE                                 ; B488
    END_TRACK                               ; B489
Sfx_10:
    .byte $42,$05,<(Sfx_10+7-Sfx_10),>(Sfx_10+7-Sfx_10),$07,<(Sfx_10_ch7-Sfx_10),>(Sfx_10_ch7-Sfx_10),$CD; B48A sfx 16 header: ch5 +0007, ch7 +0026
    .byte $42,$01                                                   ; B492
    VOL $3C                                 ; B494
    P4D                                     ; B496
    KEY_ON                                  ; B497
    W1                                      ; B498
Sfx_10_loop1:
    FINE_REL $96                            ; B499
    VOL_REL $14                             ; B49B
    W1                                      ; B49D
    LOOP_A $03, Sfx_10_loop1-Sfx_10         ; B49E
    W1                                      ; B4A2
    RELEASE                                 ; B4A3
    VOL $50                                 ; B4A4
    KEY_ON                                  ; B4A6
Sfx_10_loop2:
    VOL_REL $DD                             ; B4A7
    W1                                      ; B4A9
    LOOP_A $02, Sfx_10_loop2-Sfx_10         ; B4AA
    RELEASE                                 ; B4AE
    END_TRACK                               ; B4AF
Sfx_10_ch7:
    VOL $00                                 ; B4B0
    P4D                                     ; B4B2
    KEY_ON                                  ; B4B3
Sfx_10_loop3:
    PITCH_REL $FF                           ; B4B4
    VOL_REL $07                             ; B4B6
    W1                                      ; B4B8
    LOOP_A $07, Sfx_10_loop3-Sfx_10         ; B4B9
    RELEASE                                 ; B4BD
    KEY_ON                                  ; B4BE
    VOL $1E                                 ; B4BF
    P42                                     ; B4C1
Sfx_10_loop4:
    VOL_REL $FC                             ; B4C2
    W1                                      ; B4C4
    LOOP_A $06, Sfx_10_loop4-Sfx_10         ; B4C5
    RELEASE                                 ; B4C9
    END_TRACK                               ; B4CA
Sfx_11:
    .byte $42,$07,<(Sfx_11_ch7-Sfx_11),>(Sfx_11_ch7-Sfx_11),$FF; B4CB sfx 17 header: ch7 +0005
Sfx_11_ch7:
    VOL $7F                                 ; B4D0
    P4C                                     ; B4D2
    KEY_ON                                  ; B4D3
    W4                                      ; B4D4
    RELEASE                                 ; B4D5
    W2                                      ; B4D6
    KEY_ON                                  ; B4D7
    P4A                                     ; B4D8
    W4                                      ; B4D9
    RELEASE                                 ; B4DA
    W2                                      ; B4DB
    KEY_ON                                  ; B4DC
    W5                                      ; B4DD
Sfx_11_loop1:
    VOL_REL $F8                             ; B4DE
    PITCH_REL $FF                           ; B4E0
    W1                                      ; B4E2
    LOOP_A $08, Sfx_11_loop1-Sfx_11         ; B4E3
Sfx_11_loop2:
    VOL_REL $F6                             ; B4E7
    W2                                      ; B4E9
    LOOP_B $05, Sfx_11_loop2-Sfx_11         ; B4EA
    RELEASE                                 ; B4EE
    END_TRACK                               ; B4EF
Sfx_12:
    .byte $40,$05,<(Sfx_12_ch5-Sfx_12),>(Sfx_12_ch5-Sfx_12),$07,<(Sfx_12_ch7-Sfx_12),>(Sfx_12_ch7-Sfx_12),$FF; B4F0 sfx 18 header: ch5 +0008, ch7 +001A
Sfx_12_ch5:
    INSTR $42, $01                          ; B4F8
    VOL $64                                 ; B4FB
    SWEEP $92                               ; B4FD
Sfx_12_loop1:
    P53                                     ; B4FF
    KEY_ON                                  ; B500
    W4                                      ; B501
    RELEASE                                 ; B502
    VOL_REL $F6                             ; B503
    LOOP_A $06, Sfx_12_loop1-Sfx_12         ; B505
    END_TRACK                               ; B509
Sfx_12_ch7:
    VOL $78                                 ; B50A
Sfx_12_loop3:
    P4D                                     ; B50C
    KEY_ON                                  ; B50D
Sfx_12_loop2:
    PITCH_REL $FF                           ; B50E
    W2                                      ; B510
    LOOP_A $02, Sfx_12_loop2-Sfx_12         ; B511
    RELEASE                                 ; B515
    W2                                      ; B516
    VOL_REL $F6                             ; B517
    LOOP_B $06, Sfx_12_loop3-Sfx_12         ; B519
    END_TRACK                               ; B51D
Sfx_13:
    .byte $40,$05,<(Sfx_13_ch5-Sfx_13),>(Sfx_13_ch5-Sfx_13),$07,<(Sfx_13_ch7-Sfx_13),>(Sfx_13_ch7-Sfx_13),$FF; B51E sfx 19 header: ch5 +0008, ch7 +002C
Sfx_13_ch5:
    INSTR $42, $00                          ; B526
    VOL $7F                                 ; B529
    P7D                                     ; B52B
    KEY_ON                                  ; B52C
Sfx_13_loop1:
    W1                                      ; B52D
    FINE_REL $E8                            ; B52E
    VOL_REL $FC                             ; B530
    LOOP_A $02, Sfx_13_loop1-Sfx_13         ; B532
Sfx_13_loop2:
    W1                                      ; B536
    VOL_REL $F8                             ; B537
    FINE_REL $E2                            ; B539
    LOOP_A $05, Sfx_13_loop2-Sfx_13         ; B53B
Sfx_13_loop3:
    W3                                      ; B53F
    VOL_REL $FB                             ; B540
    FINE_REL $0C                            ; B542
    LOOP_A $04, Sfx_13_loop3-Sfx_13         ; B544
    RELEASE                                 ; B548
    END_TRACK                               ; B549
Sfx_13_ch7:
    VOL $6E                                 ; B54A
    P4C                                     ; B54C
    KEY_ON                                  ; B54D
    W2                                      ; B54E
    P47                                     ; B54F
    VOL $3E                                 ; B550
Sfx_13_loop4:
    VOL_REL $EC                             ; B552
    W1                                      ; B554
    LOOP_A $03, Sfx_13_loop4-Sfx_13         ; B555
    W1                                      ; B559
    RELEASE                                 ; B55A
    END_TRACK                               ; B55B
Sfx_16:
    .byte $41,$05,<(Sfx_16_ch5-Sfx_16),>(Sfx_16_ch5-Sfx_16),$FF; B55C sfx 22 header: ch5 +0005
Sfx_16_ch5:
    INSTR $42, $00                          ; B561
    VOL $7F                                 ; B564
    P50                                     ; B566
    KEY_ON                                  ; B567
Sfx_16_loop1:
    FINE_REL $E4                            ; B568
    W3                                      ; B56A
    FINE_REL $F0                            ; B56B
    W3                                      ; B56D
    LOOP_A $02, Sfx_16_loop1-Sfx_16         ; B56E
    RELEASE                                 ; B572
    END_TRACK                               ; B573
Sfx_17:
    .byte $41,$05,<(Sfx_17_ch5-Sfx_17),>(Sfx_17_ch5-Sfx_17),$FF; B574 sfx 23 header: ch5 +0005
Sfx_17_ch5:
    INSTR $42, $00                          ; B579
    VOL $7F                                 ; B57C
    FINE_REL $78                            ; B57E
    KEY_ON                                  ; B580
Sfx_17_loop1:
    W6                                      ; B581
    P76                                     ; B582
    VOL_REL $7F                             ; B583
    W2                                      ; B585
    FINE_REL $3C                            ; B586
    VOL_REL $0C                             ; B588
    W3                                      ; B58A
    P78                                     ; B58B
    LOOP_A $01, Sfx_17_loop1-Sfx_17         ; B58C
    RELEASE                                 ; B590
    END_TRACK                               ; B591
Sfx_18:
    .byte $41,$05,<(Sfx_18_ch5-Sfx_18),>(Sfx_18_ch5-Sfx_18),$FF; B592 sfx 24 header: ch5 +0005
Sfx_18_ch5:
    INSTR $42, $00                          ; B597
    VOL $4F                                 ; B59A
    FINE_REL $78                            ; B59C
    KEY_ON                                  ; B59E
    W3                                      ; B59F
Sfx_18_loop1:
    P74                                     ; B5A0
    FINE_REL $A8                            ; B5A1
    VOL_REL $10                             ; B5A3
    W3                                      ; B5A5
    P76                                     ; B5A6
    VOL_REL $0C                             ; B5A7
    W4                                      ; B5A9
    P7D                                     ; B5AA
    LOOP_A $01, Sfx_18_loop1-Sfx_18         ; B5AB
    RELEASE                                 ; B5AF
    END_TRACK                               ; B5B0
Sfx_19:
    .byte $41,$05,<(Sfx_19_ch5-Sfx_19),>(Sfx_19_ch5-Sfx_19),$FF; B5B1 sfx 25 header: ch5 +0005
Sfx_19_ch5:
    INSTR $42, $04                          ; B5B6
    VOL $4F                                 ; B5B9
    FINE_REL $78                            ; B5BB
    KEY_ON                                  ; B5BD
    W3                                      ; B5BE
Sfx_19_loop1:
    P66                                     ; B5BF
    FINE_REL $A8                            ; B5C0
    VOL_REL $10                             ; B5C2
    W3                                      ; B5C4
    P67                                     ; B5C5
    VOL_REL $0C                             ; B5C6
    W4                                      ; B5C8
    P66                                     ; B5C9
    LOOP_A $01, Sfx_19_loop1-Sfx_19         ; B5CA
    RELEASE                                 ; B5CE
    END_TRACK                               ; B5CF
Sfx_1A:
    .byte $41,$05,<(Sfx_1A_ch5-Sfx_1A),>(Sfx_1A_ch5-Sfx_1A),$FF; B5D0 sfx 26 header: ch5 +0005
Sfx_1A_ch5:
    INSTR $42, $05                          ; B5D5
    VOL $5F                                 ; B5D8
    FINE_REL $78                            ; B5DA
    KEY_ON                                  ; B5DC
Sfx_1A_loop1:
    W1                                      ; B5DD
    P74                                     ; B5DE
    VOL_REL $E2                             ; B5DF
    W5                                      ; B5E1
    P7D                                     ; B5E2
    VOL_REL $F0                             ; B5E3
    W15                                     ; B5E5
    P7D                                     ; B5E6
    LOOP_A $01, Sfx_1A_loop1-Sfx_1A         ; B5E7
    RELEASE                                 ; B5EB
    END_TRACK                               ; B5EC
Sfx_1B:
    .byte $41,$05,<(Sfx_1B_ch5-Sfx_1B),>(Sfx_1B_ch5-Sfx_1B),$FF; B5ED sfx 27 header: ch5 +0005
Sfx_1B_ch5:
    INSTR $42, $06                          ; B5F2
    VOL $5F                                 ; B5F5
    FINE_REL $78                            ; B5F7
    KEY_ON                                  ; B5F9
Sfx_1B_loop1:
    W1                                      ; B5FA
    P7E                                     ; B5FB
    VOL_REL $E2                             ; B5FC
    W5                                      ; B5FE
    P7D                                     ; B5FF
    LOOP_A $03, Sfx_1B_loop1-Sfx_1B         ; B600
    RELEASE                                 ; B604
    END_TRACK                               ; B605
Sfx_1C:
    .byte $41,$04,<(Sfx_1C_ch4-Sfx_1C),>(Sfx_1C_ch4-Sfx_1C),$05,<(Sfx_1C_ch5-Sfx_1C),>(Sfx_1C_ch5-Sfx_1C),$FF; B606 sfx 28 header: ch4 +0008, ch5 +0014
Sfx_1C_ch4:
    INSTR $42, $07                          ; B60E
    VOL $7F                                 ; B611
    FINE_REL $2E                            ; B613
    KEY_ON                                  ; B615
    W16                                     ; B616
    P79                                     ; B617
    RELEASE                                 ; B618
    END_TRACK                               ; B619
Sfx_1C_ch5:
    INSTR $42, $09                          ; B61A
    VOL $58                                 ; B61D
    FINE_REL $4F                            ; B61F
    KEY_ON                                  ; B621
    W16                                     ; B622
    P68                                     ; B623
    RELEASE                                 ; B624
    END_TRACK                               ; B625
Sfx_1D:
    .byte $41,$04,<(Sfx_1D_ch4-Sfx_1D),>(Sfx_1D_ch4-Sfx_1D),$05,<(Sfx_1D_ch5-Sfx_1D),>(Sfx_1D_ch5-Sfx_1D),$FF; B626 sfx 29 header: ch4 +0008, ch5 +0014
Sfx_1D_ch4:
    INSTR $42, $08                          ; B62E
    VOL $7F                                 ; B631
    FINE_REL $2E                            ; B633
    KEY_ON                                  ; B635
    W16                                     ; B636
    P79                                     ; B637
    RELEASE                                 ; B638
    END_TRACK                               ; B639
Sfx_1D_ch5:
    INSTR $42, $08                          ; B63A
    VOL $58                                 ; B63D
    FINE_REL $4F                            ; B63F
    KEY_ON                                  ; B641
    W16                                     ; B642
    P68                                     ; B643
    RELEASE                                 ; B644
    END_TRACK                               ; B645
Sfx_1E:
    .byte $41,$04,<(Sfx_1E_ch4-Sfx_1E),>(Sfx_1E_ch4-Sfx_1E),$FF; B646 sfx 30 header: ch4 +0008
    .byte $14,$00,$FF                                               ; B64B
Sfx_1E_ch4:
    INSTR $42, $06                          ; B64E
    VOL $7F                                 ; B651
    FINE_REL $1E                            ; B653
    KEY_ON                                  ; B655
    W3                                      ; B656
    P5C                                     ; B657
    VOL_REL $E2                             ; B658
    W3                                      ; B65A
    P5F                                     ; B65B
    FINE_REL $3E                            ; B65C
    W3                                      ; B65E
    P5C                                     ; B65F
    RELEASE                                 ; B660
    END_TRACK                               ; B661
Sfx_1F:
    .byte $41,$05,<(Sfx_1F_ch5-Sfx_1F),>(Sfx_1F_ch5-Sfx_1F),$FF; B662 sfx 31 header: ch5 +0005
Sfx_1F_ch5:
    INSTR $42, $07                          ; B667
    VOL $6F                                 ; B66A
    FINE_REL $8E                            ; B66C
    KEY_ON                                  ; B66E
    W1                                      ; B66F
    P68                                     ; B670
    VOL_REL $FC                             ; B671
    FINE_REL $78                            ; B673
    W2                                      ; B675
    P58                                     ; B676
    VOL_REL $EC                             ; B677
    FINE_REL $E0                            ; B679
    W4                                      ; B67B
    P5C                                     ; B67C
    RELEASE                                 ; B67D
    END_TRACK                               ; B67E
Sfx_20:
    .byte $40,$05,<(Sfx_20_ch5-Sfx_20),>(Sfx_20_ch5-Sfx_20),$07,<(Sfx_20_ch7-Sfx_20),>(Sfx_20_ch7-Sfx_20),$FF; B67F sfx 32 header: ch5 +0008, ch7 +002C
Sfx_20_ch5:
    INSTR $42, $03                          ; B687
    VOL $7F                                 ; B68A
    P7D                                     ; B68C
    KEY_ON                                  ; B68D
Sfx_20_loop1:
    W1                                      ; B68E
    FINE_REL $78                            ; B68F
    VOL_REL $E2                             ; B691
    LOOP_A $02, Sfx_20_loop1-Sfx_20         ; B693
Sfx_20_loop2:
    W1                                      ; B697
    VOL_REL $F8                             ; B698
    FINE_REL $E2                            ; B69A
    LOOP_A $05, Sfx_20_loop2-Sfx_20         ; B69C
Sfx_20_loop3:
    W3                                      ; B6A0
    VOL_REL $FB                             ; B6A1
    FINE_REL $0C                            ; B6A3
    LOOP_A $04, Sfx_20_loop3-Sfx_20         ; B6A5
    RELEASE                                 ; B6A9
    END_TRACK                               ; B6AA
Sfx_20_ch7:
    VOL $6E                                 ; B6AB
    P4C                                     ; B6AD
    KEY_ON                                  ; B6AE
    W2                                      ; B6AF
    P47                                     ; B6B0
    VOL $3E                                 ; B6B1
Sfx_20_loop4:
    VOL_REL $EC                             ; B6B3
    W1                                      ; B6B5
    LOOP_A $03, Sfx_20_loop4-Sfx_20         ; B6B6
    W1                                      ; B6BA
    RELEASE                                 ; B6BB
    END_TRACK                               ; B6BC
Sfx_21:
    .byte $41,$05,<(Sfx_21_ch5-Sfx_21),>(Sfx_21_ch5-Sfx_21),$FF; B6BD sfx 33 header: ch5 +0005
Sfx_21_ch5:
    INSTR $42, $00                          ; B6C2
    VOL $7F                                 ; B6C5
    P56                                     ; B6C7
    KEY_ON                                  ; B6C8
Sfx_21_loop1:
    FINE_REL $7F                            ; B6C9
    W3                                      ; B6CB
    FINE_REL $81                            ; B6CC
    W3                                      ; B6CE
    LOOP_A $08, Sfx_21_loop1-Sfx_21         ; B6CF
    RELEASE                                 ; B6D3
    END_TRACK                               ; B6D4
Sfx_22:
    .byte $40,$05,<(Sfx_22_ch5-Sfx_22),>(Sfx_22_ch5-Sfx_22),$FF; B6D5 sfx 34 header: ch5 +0005
Sfx_22_ch5:
    INSTR $42, $05                          ; B6DA
    VOL $7F                                 ; B6DD
    FINE_REL $78                            ; B6DF
    KEY_ON                                  ; B6E1
    W2                                      ; B6E2
    P72                                     ; B6E3
    VOL_REL $EC                             ; B6E4
    W3                                      ; B6E6
    P79                                     ; B6E7
    VOL_REL $F0                             ; B6E8
    W2                                      ; B6EA
    P79                                     ; B6EB
    RELEASE                                 ; B6EC
    END_TRACK                               ; B6ED
Sfx_23:
    .byte $40,$05,<(Sfx_23_ch5-Sfx_23),>(Sfx_23_ch5-Sfx_23),$FF; B6EE sfx 35 header: ch5 +0008
    .byte $2C,$00,$FF                                               ; B6F3
Sfx_23_ch5:
    VOL $FE                                 ; B6F6
    FINE_REL $2D                            ; B6F8
    INSTR $42, $06                          ; B6FA
    W1                                      ; B6FD
Sfx_23_loop1:
    P50                                     ; B6FE
    KEY_ON                                  ; B6FF
    W5                                      ; B700
    P58                                     ; B701
    VOL_REL $FC                             ; B702
    FINE_REL $78                            ; B704
    RELEASE                                 ; B706
    VOL $70                                 ; B707
    FINE_REL $E0                            ; B709
    KEY_ON                                  ; B70B
    W6                                      ; B70C
    P5F                                     ; B70D
    LOOP_A $02, Sfx_23_loop1-Sfx_23         ; B70E
    RELEASE                                 ; B712
    END_TRACK                               ; B713
Sfx_24:
    .byte $40,$05,<(Sfx_24_ch5-Sfx_24),>(Sfx_24_ch5-Sfx_24),$FF; B714 sfx 36 header: ch5 +0005
Sfx_24_ch5:
    INSTR $42, $0A                          ; B719
    VOL $FE                                 ; B71C
    FINE_REL $4F                            ; B71E
Sfx_24_loop1:
    KEY_ON                                  ; B720
    W1                                      ; B721
    P6D                                     ; B722
    PITCH_REL $FF                           ; B723
    RELEASE                                 ; B725
    FINE_REL $78                            ; B726
    LOOP_A $05, Sfx_24_loop1-Sfx_24         ; B728
    RELEASE                                 ; B72C
    END_TRACK                               ; B72D
Sfx_25:
    .byte $40,$05,<(Sfx_25_ch5-Sfx_25),>(Sfx_25_ch5-Sfx_25),$FF; B72E sfx 37 header: ch5 +0005
Sfx_25_ch5:
    INSTR $42, $00                          ; B733
    VOL $7F                                 ; B736
    SFX_REG1 $C9                            ; B738
    SFX_REG2 $27                            ; B73A
    SFX_REG3 $08                            ; B73C
    KEY_ON                                  ; B73E
    W5                                      ; B73F
Sfx_25_loop1:
    CMD_E4                                  ; B740
    W4                                      ; B741
    LOOP_A $03, Sfx_25_loop1-Sfx_25         ; B742
    RELEASE                                 ; B746
    END_TRACK                               ; B747
    .byte $10,$CB,$D3                                               ; B748
Sfx_26:
    .byte $40,$05,<(Sfx_26_ch5-Sfx_26),>(Sfx_26_ch5-Sfx_26),$FF; B74B sfx 38 header: ch5 +0005
Sfx_26_ch5:
    INSTR $42, $00                          ; B750
    VOL $20                                 ; B753
    SFX_REG0 $18                            ; B755
    SFX_REG1 $91                            ; B757
    SFX_REG2 $37                            ; B759
    SFX_REG3 $08                            ; B75B
    KEY_ON                                  ; B75D
    W6                                      ; B75E
    RELEASE                                 ; B75F
    END_TRACK                               ; B760
Sfx_27:
    .byte $4F,$05,<(Sfx_27_ch5-Sfx_27),>(Sfx_27_ch5-Sfx_27),$FF; B761 sfx 39 header: ch5 +0005
Sfx_27_ch5:
    INSTR $42, $00                          ; B766
    VOL $20                                 ; B769
    SFX_REG0 $1F                            ; B76B
    SFX_REG1 $8B                            ; B76D
    SFX_REG2 $EF                            ; B76F
    SFX_REG3 $08                            ; B771
    KEY_ON                                  ; B773
    W7                                      ; B774
    RELEASE                                 ; B775
    END_TRACK                               ; B776
Sfx_28:
    .byte $4F,$05,<(Sfx_28_ch5-Sfx_28),>(Sfx_28_ch5-Sfx_28),$07,<(Sfx_28_ch7-Sfx_28),>(Sfx_28_ch7-Sfx_28),$FF; B777 sfx 40 header: ch5 +0008, ch7 +0019
Sfx_28_ch5:
    INSTR $42, $00                          ; B77F
    VOL $FF                                 ; B782
    SFX_REG0 $F0                            ; B784
    SFX_REG1 $F4                            ; B786
    SFX_REG2 $16                            ; B788
    SFX_REG3 $08                            ; B78A
    KEY_ON                                  ; B78C
    W48                                     ; B78D
    RELEASE                                 ; B78E
    END_TRACK                               ; B78F
Sfx_28_ch7:
    VOL $3F                                 ; B790
    SFX_REG0 $15                            ; B792
    SFX_REG1 $F4                            ; B794
    SFX_REG2 $05                            ; B796
    SFX_REG3 $00                            ; B798
    KEY_ON                                  ; B79A
    W48                                     ; B79B
    RELEASE                                 ; B79C
    END_TRACK                               ; B79D
Sfx_29:
    .byte $4E,$05,<(Sfx_29_ch5-Sfx_29),>(Sfx_29_ch5-Sfx_29),$FF; B79E sfx 41 header: ch5 +0005
Sfx_29_ch5:
    INSTR $42, $03                          ; B7A3
    VOL $7F                                 ; B7A6
    SFX_REG0 $0F                            ; B7A8
    SFX_REG1 $82                            ; B7AA
    SFX_REG2 $31                            ; B7AC
    SFX_REG3 $08                            ; B7AE
    CMD_E4                                  ; B7B0
    W48                                     ; B7B1
    RELEASE                                 ; B7B2
    END_TRACK                               ; B7B3
Sfx_2A:
    .byte $40,$06,<(Sfx_2A_ch6-Sfx_2A),>(Sfx_2A_ch6-Sfx_2A),$FF; B7B4 sfx 42 header: ch6 +0005
Sfx_2A_ch6:
    SFX_REG0 $8F                            ; B7B9
    SFX_REG1 $00                            ; B7BB
    SFX_REG2 $10                            ; B7BD
    SFX_REG3 $08                            ; B7BF
    CMD_E4                                  ; B7C1
    W1                                      ; B7C2
    SFX_REG2 $13                            ; B7C3
    CMD_E4                                  ; B7C5
    W1                                      ; B7C6
    SFX_REG2 $16                            ; B7C7
    CMD_E4                                  ; B7C9
    W1                                      ; B7CA
    SFX_REG2 $19                            ; B7CB
    CMD_E4                                  ; B7CD
    W1                                      ; B7CE
    RELEASE                                 ; B7CF
    END_TRACK                               ; B7D0
Sfx_2B:
    .byte $41,$06,<(Sfx_2B_ch6-Sfx_2B),>(Sfx_2B_ch6-Sfx_2B),$FF; B7D1 sfx 43 header: ch6 +0005
Sfx_2B_ch6:
    SFX_REG0 $8F                            ; B7D6
    SFX_REG1 $00                            ; B7D8
    SFX_REG2 $10                            ; B7DA
    SFX_REG3 $08                            ; B7DC
    CMD_E4                                  ; B7DE
    W1                                      ; B7DF
    SFX_REG2 $13                            ; B7E0
    CMD_E4                                  ; B7E2
    W1                                      ; B7E3
    SFX_REG2 $16                            ; B7E4
    CMD_E4                                  ; B7E6
    W1                                      ; B7E7
    SFX_REG2 $19                            ; B7E8
    CMD_E4                                  ; B7EA
    W1                                      ; B7EB
    RELEASE                                 ; B7EC
    W1                                      ; B7ED
Sfx_2B_loop1:
    SFX_REG0 $8F                            ; B7EE
    SFX_REG1 $00                            ; B7F0
    SFX_REG2 $10                            ; B7F2
    SFX_REG3 $08                            ; B7F4
    CMD_E4                                  ; B7F6
    W1                                      ; B7F7
    SFX_REG2 $13                            ; B7F8
    CMD_E4                                  ; B7FA
    W1                                      ; B7FB
    SFX_REG2 $16                            ; B7FC
    CMD_E4                                  ; B7FE
    W1                                      ; B7FF
    SFX_REG2 $19                            ; B800
    CMD_E4                                  ; B802
    W1                                      ; B803
    LOOP_A $04, Sfx_2B_loop1-Sfx_2B         ; B804
    RELEASE                                 ; B808
    W20                                     ; B809
    SFX_REG0 $8F                            ; B80A
    SFX_REG1 $00                            ; B80C
    SFX_REG2 $10                            ; B80E
    SFX_REG3 $08                            ; B810
    CMD_E4                                  ; B812
    W1                                      ; B813
    SFX_REG2 $13                            ; B814
    CMD_E4                                  ; B816
    W1                                      ; B817
    SFX_REG2 $16                            ; B818
    CMD_E4                                  ; B81A
    W1                                      ; B81B
    SFX_REG2 $19                            ; B81C
    CMD_E4                                  ; B81E
    W1                                      ; B81F
    RELEASE                                 ; B820
    END_TRACK                               ; B821
Sfx_2C:
    .byte $41,$06,<(Sfx_2C_ch6-Sfx_2C),>(Sfx_2C_ch6-Sfx_2C),$FF; B822 sfx 44 header: ch6 +0005
Sfx_2C_ch6:
    SFX_REG0 $8F                            ; B827
    SFX_REG1 $00                            ; B829
    SFX_REG2 $10                            ; B82B
    SFX_REG3 $08                            ; B82D
    CMD_E4                                  ; B82F
    W2                                      ; B830
    SFX_REG2 $13                            ; B831
    CMD_E4                                  ; B833
    W2                                      ; B834
    SFX_REG2 $16                            ; B835
    CMD_E4                                  ; B837
    W2                                      ; B838
    SFX_REG2 $19                            ; B839
    CMD_E4                                  ; B83B
    W2                                      ; B83C
    RELEASE                                 ; B83D
    W2                                      ; B83E
Sfx_2C_loop1:
    SFX_REG0 $8F                            ; B83F
    SFX_REG1 $00                            ; B841
    SFX_REG2 $10                            ; B843
    SFX_REG3 $08                            ; B845
    CMD_E4                                  ; B847
    W2                                      ; B848
    SFX_REG2 $13                            ; B849
    CMD_E4                                  ; B84B
    W2                                      ; B84C
    SFX_REG2 $16                            ; B84D
    CMD_E4                                  ; B84F
    W2                                      ; B850
    SFX_REG2 $19                            ; B851
    CMD_E4                                  ; B853
    W2                                      ; B854
    LOOP_A $01, Sfx_2C_loop1-Sfx_2C         ; B855
    RELEASE                                 ; B859
    W1                                      ; B85A
    SFX_REG0 $8F                            ; B85B
    SFX_REG1 $00                            ; B85D
    SFX_REG2 $22                            ; B85F
    SFX_REG3 $08                            ; B861
    CMD_E4                                  ; B863
    W2                                      ; B864
    SFX_REG2 $29                            ; B865
    CMD_E4                                  ; B867
    W2                                      ; B868
    SFX_REG2 $2E                            ; B869
    CMD_E4                                  ; B86B
    W2                                      ; B86C
    SFX_REG2 $34                            ; B86D
    CMD_E4                                  ; B86F
    W2                                      ; B870
    RELEASE                                 ; B871
    W1                                      ; B872
    SFX_REG0 $8F                            ; B873
    SFX_REG1 $00                            ; B875
    SFX_REG2 $10                            ; B877
    SFX_REG3 $08                            ; B879
    CMD_E4                                  ; B87B
    W2                                      ; B87C
    SFX_REG2 $13                            ; B87D
    CMD_E4                                  ; B87F
    W2                                      ; B880
    SFX_REG2 $16                            ; B881
    CMD_E4                                  ; B883
    W2                                      ; B884
    SFX_REG2 $19                            ; B885
    CMD_E4                                  ; B887
    W2                                      ; B888
    SFX_REG0 $8F                            ; B889
    SFX_REG1 $00                            ; B88B
    SFX_REG2 $10                            ; B88D
    SFX_REG3 $08                            ; B88F
    CMD_E4                                  ; B891
    W2                                      ; B892
    SFX_REG2 $13                            ; B893
    CMD_E4                                  ; B895
    W2                                      ; B896
    SFX_REG2 $16                            ; B897
    CMD_E4                                  ; B899
    W2                                      ; B89A
    SFX_REG2 $19                            ; B89B
    CMD_E4                                  ; B89D
    W2                                      ; B89E
    RELEASE                                 ; B89F
    END_TRACK                               ; B8A0
; 31 songs (29 = 23
SongTable:
    .word Song_00, Song_01, Song_02, Song_03                        ; B8A1
    .word Song_04, Song_05, Song_06, Song_07                        ; B8A9
    .word Song_08, Song_09, Song_0A, Song_0B                        ; B8B1
    .word Song_0C, Song_0D, Song_0E, Song_0F                        ; B8B9
    .word Song_10, Song_11, Song_12, Song_13                        ; B8C1
    .word Song_14, Song_15, Song_16, Song_17                        ; B8C9
    .word Song_18, Song_19, Song_1A, Song_1B                        ; B8D1
    .word Song_1C, Song_17, Song_05                                 ; B8D9
Song_01:
    .byte $FF,$00,<(Song_01_ch0-Song_01),>(Song_01_ch0-Song_01),$01,<(Song_01_ch1-Song_01),>(Song_01_ch1-Song_01),$02,<(Song_01_ch2-Song_01),>(Song_01_ch2-Song_01),$03,<(Song_01_ch0-Song_01),>(Song_01_ch0-Song_01),$FF; B8DF song 1 header: ch0 +009D, ch1 +0081, ch2 +000E, ch3 +009D
Song_01_ch2:
    TEMPO $C8                               ; B8ED
    GATE $FF                                ; B8EF
    VOL $6B                                 ; B8F1
    VIBRATO $07, $00, $00, $00              ; B8F3
    RELTIME $0A                             ; B8F8
    TRANSPOSE $0C                           ; B8FA
Song_01_B8FC:
    L1                                      ; B8FC
Song_01_loop1:
    NOTE C3                                 ; B8FD
    NOTE D3                                 ; B8FE
    NOTE E3                                 ; B8FF
    NOTE G3                                 ; B900
    TRANSPOSE_REL $0C                       ; B901
    LOOP_A $04, Song_01_loop1-Song_01       ; B903
Song_01_loop2:
    NOTE C3                                 ; B907 C4
    NOTE G2                                 ; B908 G3
    NOTE E2                                 ; B909 E3
    NOTE D2                                 ; B90A D3
    TRANSPOSE_REL $F4                       ; B90B
    LOOP_A $04, Song_01_loop2-Song_01       ; B90D
Song_01_loop3:
    NOTE A2                                 ; B911
    NOTE B2                                 ; B912
    NOTE C3                                 ; B913
    NOTE E3                                 ; B914
    TRANSPOSE_REL $0C                       ; B915
    LOOP_A $04, Song_01_loop3-Song_01       ; B917
Song_01_loop4:
    NOTE A2                                 ; B91B A3
    NOTE E2                                 ; B91C E3
    NOTE C2                                 ; B91D C3
    NOTE B1                                 ; B91E B2
    TRANSPOSE_REL $F4                       ; B91F
    LOOP_A $04, Song_01_loop4-Song_01       ; B921
    LOOP_B $02, Song_01_loop1-Song_01       ; B925
Song_01_loop5:
    NOTE A2                                 ; B929
    NOTE C3                                 ; B92A
    NOTE F3                                 ; B92B
    NOTE G3                                 ; B92C
    TRANSPOSE_REL $0C                       ; B92D
    LOOP_A $04, Song_01_loop5-Song_01       ; B92F
Song_01_loop6:
    TRANSPOSE_REL $F4                       ; B933
    NOTE A3                                 ; B935
    NOTE G3                                 ; B936
    NOTE F3                                 ; B937
    NOTE C3                                 ; B938
    LOOP_A $04, Song_01_loop6-Song_01       ; B939
    TRANSPOSE_REL $02                       ; B93D
    LOOP_B $02, Song_01_loop5-Song_01       ; B93F
    TRANSPOSE_REL $FE                       ; B943
Song_01_loop7:
    NOTE Gs2                                ; B945
    NOTE C3                                 ; B946
    NOTE Ds3                                ; B947
    NOTE G3                                 ; B948
    TRANSPOSE_REL $0C                       ; B949
    LOOP_A $04, Song_01_loop7-Song_01       ; B94B
Song_01_loop8:
    NOTE Gs2                                ; B94F Gs3
    NOTE G2                                 ; B950 G3
    NOTE Ds2                                ; B951 Ds3
    NOTE C2                                 ; B952 C3
    TRANSPOSE_REL $F4                       ; B953
    LOOP_A $04, Song_01_loop8-Song_01       ; B955
    TRANSPOSE_REL $02                       ; B959
    LOOP_B $02, Song_01_loop7-Song_01       ; B95B
    END_SONG                                ; B95F
Song_01_ch1:
    TEMPO $FE                               ; B960
    GATE $FF                                ; B962
    VOL $04                                 ; B964
    VIBRATO $07, $00, $00, $00              ; B966
    INSTR $03, $01                          ; B96B
    RELTIME $0A                             ; B96E
    TRANSPOSE $00                           ; B970
Song_01_loop9:
    LOOP_BREAK $CE, Song_01_B8FC-Song_01    ; B972
    L2                                      ; B976
    REST                                    ; B977
    LOOP_A $02, Song_01_loop9-Song_01       ; B978
Song_01_ch0:
    L0                                      ; B97C
    REST                                    ; B97D
    REST                                    ; B97E
    END_SONG                                ; B97F
Song_00:
    .byte $FF,$00,<(Song_00_ch0-Song_00),>(Song_00_ch0-Song_00),$01,<(Song_00_ch1-Song_00),>(Song_00_ch1-Song_00),$02,<(Song_00_ch2-Song_00),>(Song_00_ch2-Song_00),$03,<(Song_00_ch3-Song_00),>(Song_00_ch3-Song_00),$FF; B980 song 0 header: ch0 +000E, ch1 +00A7, ch2 +0106, ch3 +014A
Song_00_ch0:
    TEMPO $EE                               ; B98E
    GATE $FF                                ; B990
    VOL $FF                                 ; B992
    INSTR $03, $00                          ; B994
    VIBRATO $07, $00, $1E, $78              ; B997
    TRANSPOSE $00                           ; B99C
    RELTIME $06                             ; B99E
    INSTR $03, $01                          ; B9A0
    TRANSPOSE $0C                           ; B9A3
    L8                                      ; B9A5
    L4                                      ; B9A6
    REST                                    ; B9A7
    L2                                      ; B9A8
    NOTE Fs4                                ; B9A9 Fs5
    L4                                      ; B9AA
    REST                                    ; B9AB
    L2                                      ; B9AC
    NOTE A4                                 ; B9AD A5
    L8                                      ; B9AE
    REST                                    ; B9AF
    L2                                      ; B9B0
    NOTE Gs4                                ; B9B1 Gs5
    L4                                      ; B9B2
    REST                                    ; B9B3
    L2                                      ; B9B4
    NOTE G4                                 ; B9B5 G5
    L4                                      ; B9B6
    REST                                    ; B9B7
    L2                                      ; B9B8
    NOTE Fs4                                ; B9B9 Fs5
    L14                                     ; B9BA
    NOTE C5                                 ; B9BB C6
    L16                                     ; B9BC
    NOTE B4                                 ; B9BD B5
    L32                                     ; B9BE
    NOTE As4                                ; B9BF As5
    L4                                      ; B9C0
    REST                                    ; B9C1
    L2                                      ; B9C2
    NOTE Fs4                                ; B9C3 Fs5
    L4                                      ; B9C4
    REST                                    ; B9C5
    L2                                      ; B9C6
    NOTE A4                                 ; B9C7 A5
    L8                                      ; B9C8
    REST                                    ; B9C9
    L2                                      ; B9CA
    NOTE Gs4                                ; B9CB Gs5
    L4                                      ; B9CC
    REST                                    ; B9CD
    L2                                      ; B9CE
    NOTE G4                                 ; B9CF G5
    L4                                      ; B9D0
    REST                                    ; B9D1
Song_00_loop1:
    L1                                      ; B9D2
    NOTE Fs5                                ; B9D3 Fs6
    NOTE Gs5                                ; B9D4 Gs6
    NOTE A5                                 ; B9D5 A6
    NOTE B5                                 ; B9D6 B6
    NOTE C6                                 ; B9D7 C7
    NOTE B5                                 ; B9D8 B6
    NOTE A5                                 ; B9D9 A6
    NOTE Gs5                                ; B9DA Gs6
    LOOP_A $02, Song_00_loop1-Song_00       ; B9DB
    NOTE Fs5                                ; B9DF Fs6
    NOTE Gs5                                ; B9E0 Gs6
    NOTE A5                                 ; B9E1 A6
    NOTE B5                                 ; B9E2 B6
    NOTE C6                                 ; B9E3 C7
    NOTE Cs6                                ; B9E4 Cs7
    NOTE Ds6                                ; B9E5 Ds7
    NOTE E6                                 ; B9E6 E7
    NOTE Fs6                                ; B9E7 Fs7
    NOTE F6                                 ; B9E8 F7
    NOTE Fs6                                ; B9E9 Fs7
    NOTE Gs6                                ; B9EA Gs7
    NOTE A6                                 ; B9EB A7
    NOTE Gs6                                ; B9EC Gs7
    NOTE A6                                 ; B9ED A7
    NOTE B6                                 ; B9EE B7
    NOTE C7                                 ; B9EF C8
    NOTE B6                                 ; B9F0 B7
    NOTE A6                                 ; B9F1 A7
    NOTE Fs6                                ; B9F2 Fs7
    NOTE Cs7, $7E                           ; B9F3 Cs8
    NOTE A6                                 ; B9F5 A7
    NOTE Gs6                                ; B9F6 Gs7
    NOTE D7, $80                            ; B9F7 D8
    NOTE B6                                 ; B9F9 B7
    NOTE A6                                 ; B9FA A7
    NOTE Gs6                                ; B9FB Gs7
    NOTE A6                                 ; B9FC A7
    NOTE Gs6                                ; B9FD Gs7
    NOTE Fs6                                ; B9FE Fs7
    NOTE F6                                 ; B9FF F7
    NOTE Fs6                                ; BA00 Fs7
    NOTE Gs6                                ; BA01 Gs7
    NOTE Fs6                                ; BA02 Fs7
    NOTE F6                                 ; BA03 F7
    NOTE Cs6                                ; BA04 Cs7
    NOTE Ds6                                ; BA05 Ds7
    NOTE F6                                 ; BA06 F7
    NOTE Fs6                                ; BA07 Fs7
    NOTE Cs6                                ; BA08 Cs7
    NOTE B5                                 ; BA09 B6
    NOTE Cs6                                ; BA0A Cs7
    NOTE B5                                 ; BA0B B6
    NOTE A5                                 ; BA0C A6
    NOTE Gs5                                ; BA0D Gs6
    NOTE Fs5                                ; BA0E Fs6
    L6                                      ; BA0F
    REST                                    ; BA10
    L2                                      ; BA11
    NOTE G4                                 ; BA12 G5
    REST                                    ; BA13
    REST                                    ; BA14
    NOTE As4                                ; BA15 As5
    L8                                      ; BA16
    REST                                    ; BA17
    L2                                      ; BA18
    NOTE A4                                 ; BA19 A5
    REST                                    ; BA1A
    REST                                    ; BA1B
    NOTE Gs4                                ; BA1C Gs5
    REST                                    ; BA1D
    REST                                    ; BA1E
    NOTE G4                                 ; BA1F G5
    L14                                     ; BA20
    NOTE Cs5                                ; BA21 Cs6
    L16                                     ; BA22
    NOTE C5                                 ; BA23 C6
    L32                                     ; BA24
    NOTE B4                                 ; BA25 B5
    END_SONG                                ; BA26
Song_00_ch1:
    TEMPO $EE                               ; BA27
    GATE $FF                                ; BA29
    VOL $FF                                 ; BA2B
    INSTR $03, $00                          ; BA2D
    VIBRATO $07, $00, $1E, $78              ; BA30
    TRANSPOSE $00                           ; BA35
    RELTIME $06                             ; BA37
    INSTR $03, $01                          ; BA39
    TRANSPOSE $0C                           ; BA3C
    L8                                      ; BA3E
    L4                                      ; BA3F
    REST                                    ; BA40
    L2                                      ; BA41
    NOTE Cs4                                ; BA42 Cs5
    L4                                      ; BA43
    REST                                    ; BA44
    L2                                      ; BA45
    NOTE E4                                 ; BA46 E5
    L8                                      ; BA47
    REST                                    ; BA48
    L2                                      ; BA49
    NOTE Ds4                                ; BA4A Ds5
    L4                                      ; BA4B
    REST                                    ; BA4C
    L2                                      ; BA4D
    NOTE D4                                 ; BA4E D5
    L4                                      ; BA4F
    REST                                    ; BA50
    L2                                      ; BA51
    NOTE Cs4                                ; BA52 Cs5
    L14                                     ; BA53
    NOTE Fs2                                ; BA54 Fs3
    L16                                     ; BA55
    NOTE B2                                 ; BA56 B3
    L32                                     ; BA57
    NOTE E3                                 ; BA58 E4
    L4                                      ; BA59
    REST                                    ; BA5A
    L2                                      ; BA5B
    NOTE Cs4                                ; BA5C Cs5
    L4                                      ; BA5D
    REST                                    ; BA5E
    L2                                      ; BA5F
    NOTE E4                                 ; BA60 E5
    L8                                      ; BA61
    REST                                    ; BA62
    L2                                      ; BA63
    NOTE Ds4                                ; BA64 Ds5
    L4                                      ; BA65
    REST                                    ; BA66
    L2                                      ; BA67
    NOTE D4                                 ; BA68 D5
    L4                                      ; BA69
    REST                                    ; BA6A
    L2                                      ; BA6B
    NOTE Cs4                                ; BA6C Cs5
    L33                                     ; BA6D
    REST                                    ; BA6E
    REST                                    ; BA6F
    L2                                      ; BA70
    NOTE D4                                 ; BA71 D5
    REST                                    ; BA72
    REST                                    ; BA73
    NOTE F4                                 ; BA74 F5
    L8                                      ; BA75
    REST                                    ; BA76
    L2                                      ; BA77
    NOTE E4                                 ; BA78 E5
    REST                                    ; BA79
    REST                                    ; BA7A
    NOTE Ds4                                ; BA7B Ds5
    REST                                    ; BA7C
    REST                                    ; BA7D
    NOTE D4                                 ; BA7E D5
    L14                                     ; BA7F
    NOTE G2                                 ; BA80 G3
    L16                                     ; BA81
    NOTE C3                                 ; BA82 C4
    L32                                     ; BA83
    NOTE F3                                 ; BA84 F4
    END_SONG                                ; BA85
Song_00_ch2:
    TEMPO $EE                               ; BA86
    GATE $FF                                ; BA88
    VOL $FF                                 ; BA8A
    INSTR $03, $00                          ; BA8C
    VIBRATO $07, $00, $1E, $78              ; BA8F
    TRANSPOSE $00                           ; BA94
    RELTIME $06                             ; BA96
    INSTR $03, $01                          ; BA98
    TRANSPOSE $0C                           ; BA9B
    L8                                      ; BA9D
    L4                                      ; BA9E
    NOTE Fs3                                ; BA9F
Song_00_loop2:
    L1                                      ; BAA0
    NOTE Fs3                                ; BAA1
    REST                                    ; BAA2
    LOOP_A $27, Song_00_loop2-Song_00       ; BAA3
    L2                                      ; BAA7
    NOTE Fs3                                ; BAA8
    NOTE Fs3                                ; BAA9
    NOTE Fs3                                ; BAAA
    NOTE Fs3                                ; BAAB
    NOTE Fs3                                ; BAAC
    NOTE Fs3                                ; BAAD
    NOTE Fs3                                ; BAAE
    L4                                      ; BAAF
    NOTE Fs3                                ; BAB0
Song_00_loop3:
    L1                                      ; BAB1
    NOTE Fs3                                ; BAB2
    REST                                    ; BAB3
    LOOP_B $2E, Song_00_loop3-Song_00       ; BAB4
    L4                                      ; BAB8
    NOTE G3                                 ; BAB9
Song_00_loop4:
    L1                                      ; BABA
    NOTE G3                                 ; BABB
    REST                                    ; BABC
    LOOP_A $27, Song_00_loop4-Song_00       ; BABD
    L2                                      ; BAC1
    NOTE G3                                 ; BAC2
    NOTE G3                                 ; BAC3
    NOTE G3                                 ; BAC4
    NOTE G3                                 ; BAC5
    NOTE G3                                 ; BAC6
    NOTE G3                                 ; BAC7
    NOTE G3                                 ; BAC8
    END_SONG                                ; BAC9
Song_00_ch3:
    TEMPO $EE                               ; BACA
    GATE $FF                                ; BACC
    VOL $FF                                 ; BACE
    INSTR $03, $00                          ; BAD0
    VIBRATO_5 $07, $00, $1E, $78, $D8       ; BAD3
    L0                                      ; BAD9
    RELTIME $06                             ; BADA
    INSTR $03, $01                          ; BADC
    TRANSPOSE $0C                           ; BADF
    L8                                      ; BAE1
    L63                                     ; BAE2
    REST                                    ; BAE3
    REST                                    ; BAE4
    REST                                    ; BAE5
    REST                                    ; BAE6
    REST                                    ; BAE7
    END_SONG                                ; BAE8
    .res 111, $30                                                   ; BAE9
Song_06:
    .byte $FF,$00,<(Song_06_ch0-Song_06),>(Song_06_ch0-Song_06),$01,<(Song_06_ch1-Song_06),>(Song_06_ch1-Song_06),$02,<(Song_06_ch2-Song_06),>(Song_06_ch2-Song_06),$03,<(Song_06_ch3-Song_06),>(Song_06_ch3-Song_06),$FF; BB58 song 6 header: ch0 +0014, ch1 +0118, ch2 +023C, ch3 +000E
Song_06_ch3:
    L0                                      ; BB66
    REST                                    ; BB67
    REST                                    ; BB68
    REST                                    ; BB69
    REST                                    ; BB6A
    END_SONG                                ; BB6B
Song_06_ch0:
    TEMPO $FF                               ; BB6C
    GATE $FF                                ; BB6E
    VOL $6B                                 ; BB70
    VIBRATO $07, $00, $00, $00              ; BB72
    INSTR $03, $00                          ; BB77
    RELTIME $0A                             ; BB7A
    TRANSPOSE $00                           ; BB7C
Song_06_loop3:
    L1                                      ; BB7E
Song_06_loop1:
    NOTE F5                                 ; BB7F
    L2                                      ; BB80
    REST                                    ; BB81
    L1                                      ; BB82
    LOOP_A $03, Song_06_loop1-Song_06       ; BB83
    NOTE F5                                 ; BB87
    NOTE C5                                 ; BB88
    NOTE Ds5                                ; BB89
    NOTE Fs5                                ; BB8A
    NOTE F5                                 ; BB8B
    NOTE Ds5                                ; BB8C
    NOTE Fs5                                ; BB8D
Song_06_loop2:
    NOTE F5                                 ; BB8E
    L2                                      ; BB8F
    REST                                    ; BB90
    L1                                      ; BB91
    LOOP_A $03, Song_06_loop2-Song_06       ; BB92
    LOOP_BREAK $CF, Song_06_break1-Song_06  ; BB96
    NOTE F5                                 ; BB9A
    L2                                      ; BB9B
    NOTE Ds5                                ; BB9C
    NOTE Ds5                                ; BB9D
    NOTE Ds5                                ; BB9E
    LOOP_B $02, Song_06_loop3-Song_06       ; BB9F
Song_06_break1:
    NOTE F5                                 ; BBA3
    NOTE Ds5                                ; BBA4
    NOTE C5                                 ; BBA5
    NOTE Ds5                                ; BBA6
    NOTE C5                                 ; BBA7
    NOTE Ds5                                ; BBA8
    NOTE C5                                 ; BBA9
Song_06_loop4:
    L3                                      ; BBAA
    NOTE F3                                 ; BBAB
    NOTE G3                                 ; BBAC
    NOTE Gs3                                ; BBAD
    NOTE As3                                ; BBAE
    L2                                      ; BBAF
    NOTE C4                                 ; BBB0
    NOTE Ds4                                ; BBB1
    TRANSPOSE_REL $0C                       ; BBB2
    LOOP_A $03, Song_06_loop4-Song_06       ; BBB4
    TRANSPOSE $00                           ; BBB8
Song_06_loop5:
    L1                                      ; BBBA
    NOTE F4                                 ; BBBB
    NOTE F5                                 ; BBBC
    NOTE F5                                 ; BBBD
    LOOP_A $03, Song_06_loop5-Song_06       ; BBBE
    NOTE F4                                 ; BBC2
    NOTE G4                                 ; BBC3
    NOTE Gs4                                ; BBC4
    NOTE As4                                ; BBC5
    NOTE Gs4                                ; BBC6
    NOTE G4                                 ; BBC7
    NOTE As4                                ; BBC8
    NOTE Gs4                                ; BBC9
    NOTE F5                                 ; BBCA
    NOTE G5                                 ; BBCB
    NOTE Gs5                                ; BBCC
    NOTE As5                                ; BBCD
    NOTE Gs5                                ; BBCE
    NOTE G5                                 ; BBCF
    NOTE As5                                ; BBD0
    NOTE Gs5                                ; BBD1
    NOTE F5                                 ; BBD2
    NOTE Ds5                                ; BBD3
    L2                                      ; BBD4
    NOTE Fs5                                ; BBD5
    L1                                      ; BBD6
    NOTE Fs5                                ; BBD7
    L2                                      ; BBD8
    NOTE Ds5                                ; BBD9
    LOOP_B $02, Song_06_loop4-Song_06       ; BBDA
    L1                                      ; BBDE
Song_06_loop6:
    NOTE F4                                 ; BBDF
    NOTE F5                                 ; BBE0
    NOTE F5                                 ; BBE1
    LOOP_A $03, Song_06_loop6-Song_06       ; BBE2
    NOTE F4                                 ; BBE6
    NOTE G4                                 ; BBE7
    NOTE Gs4                                ; BBE8
    NOTE As4                                ; BBE9
    NOTE Gs4                                ; BBEA
    NOTE G4                                 ; BBEB
    NOTE As4                                ; BBEC
    NOTE Gs4                                ; BBED
    NOTE F5                                 ; BBEE
    NOTE G5                                 ; BBEF
    NOTE Gs5                                ; BBF0
    NOTE As5                                ; BBF1
    NOTE Gs5                                ; BBF2
    NOTE G5                                 ; BBF3
    NOTE C5                                 ; BBF4
    NOTE F5                                 ; BBF5
    NOTE Ds5                                ; BBF6
    NOTE F5                                 ; BBF7
    NOTE G5                                 ; BBF8
    NOTE Gs5                                ; BBF9
    NOTE G5                                 ; BBFA
    NOTE Gs5                                ; BBFB
    NOTE As5                                ; BBFC
    REST                                    ; BBFD
    NOTE C6                                 ; BBFE
    NOTE As5                                ; BBFF
    NOTE C6                                 ; BC00
    NOTE As5                                ; BC01
    NOTE Gs5                                ; BC02
    NOTE F5                                 ; BC03
    NOTE G5                                 ; BC04
    L2                                      ; BC05
    NOTE Gs5                                ; BC06
    L1                                      ; BC07
    NOTE Cs5                                ; BC08
    L2                                      ; BC09
    NOTE C5                                 ; BC0A
    NOTE Ds5                                ; BC0B
    NOTE F5                                 ; BC0C
    L1                                      ; BC0D
    REST                                    ; BC0E
    NOTE Gs4                                ; BC0F
    NOTE G4                                 ; BC10
    L2                                      ; BC11
    NOTE Gs4                                ; BC12
    L1                                      ; BC13
    NOTE As4                                ; BC14
    NOTE C5                                 ; BC15
    NOTE Cs5                                ; BC16
    L2                                      ; BC17
    NOTE Ds5                                ; BC18
    L1                                      ; BC19
    NOTE Cs5                                ; BC1A
    L2                                      ; BC1B
    NOTE Ds5                                ; BC1C
    L1                                      ; BC1D
    NOTE F5                                 ; BC1E
    NOTE G5                                 ; BC1F
    NOTE Gs5                                ; BC20
    REST                                    ; BC21
    NOTE Gs5                                ; BC22
    NOTE Ds5                                ; BC23
    NOTE F5                                 ; BC24
    NOTE G5                                 ; BC25
    NOTE F5                                 ; BC26
    NOTE Ds5                                ; BC27
    NOTE Cs5                                ; BC28
    NOTE F5                                 ; BC29
    NOTE As4                                ; BC2A
    NOTE C5                                 ; BC2B
    NOTE Cs5                                ; BC2C
    NOTE Ds5                                ; BC2D
    NOTE Cs5                                ; BC2E
    NOTE F5                                 ; BC2F
    NOTE Cs5                                ; BC30
    REST                                    ; BC31
    L2                                      ; BC32
    NOTE Cs5                                ; BC33
    L3                                      ; BC34
    NOTE C5                                 ; BC35
    NOTE As4                                ; BC36
    L1                                      ; BC37
    NOTE As4                                ; BC38
    NOTE C5                                 ; BC39
    NOTE Cs5                                ; BC3A
    NOTE Ds5                                ; BC3B
    NOTE F5                                 ; BC3C
    NOTE G5                                 ; BC3D
    NOTE Gs5                                ; BC3E
Song_06_loop7:
    REST                                    ; BC3F
    NOTE F5                                 ; BC40
    L2                                      ; BC41
    NOTE Gs5                                ; BC42
    L1                                      ; BC43
    NOTE G5                                 ; BC44
    L2                                      ; BC45
    NOTE As5                                ; BC46
    L1                                      ; BC47
    NOTE Gs5                                ; BC48
    L2                                      ; BC49
    NOTE C6                                 ; BC4A
    L1                                      ; BC4B
    NOTE As5                                ; BC4C
    L2                                      ; BC4D
    NOTE Cs6                                ; BC4E
    L1                                      ; BC4F
    NOTE C6                                 ; BC50
    NOTE Gs5                                ; BC51
    NOTE F5                                 ; BC52
    LOOP_A $02, Song_06_loop7-Song_06       ; BC53
    REST                                    ; BC57
    NOTE Ds5                                ; BC58
    L2                                      ; BC59
    NOTE G5                                 ; BC5A
    L1                                      ; BC5B
    NOTE F5                                 ; BC5C
    L2                                      ; BC5D
    NOTE Gs5                                ; BC5E
    L1                                      ; BC5F
    NOTE G5                                 ; BC60
    L2                                      ; BC61
    NOTE As5                                ; BC62
    L1                                      ; BC63
    NOTE Gs5                                ; BC64
    L2                                      ; BC65
    NOTE C6                                 ; BC66
    L1                                      ; BC67
    NOTE As5                                ; BC68
    NOTE G5                                 ; BC69
    NOTE Ds5                                ; BC6A
    LOOP_B $02, Song_06_loop7-Song_06       ; BC6B
    END_SONG                                ; BC6F
Song_06_ch1:
    TEMPO $FF                               ; BC70
    GATE $FF                                ; BC72
    VOL $6B                                 ; BC74
    VIBRATO $07, $00, $00, $00              ; BC76
    INSTR $03, $01                          ; BC7B
    RELTIME $0A                             ; BC7E
    TRANSPOSE $00                           ; BC80
Song_06_loop10:
    L1                                      ; BC82
Song_06_loop8:
    NOTE C5                                 ; BC83
    L2                                      ; BC84
    REST                                    ; BC85
    L1                                      ; BC86
    LOOP_A $03, Song_06_loop8-Song_06       ; BC87
    NOTE F5                                 ; BC8B
    NOTE C5                                 ; BC8C
    NOTE Ds5                                ; BC8D
    NOTE Fs5                                ; BC8E
    NOTE F5                                 ; BC8F
    NOTE Ds5                                ; BC90
    NOTE Fs5                                ; BC91
Song_06_loop9:
    NOTE C5                                 ; BC92
    L2                                      ; BC93
    REST                                    ; BC94
    L1                                      ; BC95
    LOOP_A $03, Song_06_loop9-Song_06       ; BC96
    LOOP_BREAK $CF, Song_06_break2-Song_06  ; BC9A
    REST                                    ; BC9E
    L2                                      ; BC9F
    NOTE C5                                 ; BCA0
    NOTE As4                                ; BCA1
    NOTE As4                                ; BCA2
    LOOP_B $02, Song_06_loop10-Song_06      ; BCA3
Song_06_break2:
    NOTE F5                                 ; BCA7
    NOTE Ds5                                ; BCA8
    NOTE C5                                 ; BCA9
    NOTE Ds5                                ; BCAA
    NOTE C5                                 ; BCAB
    NOTE Ds5                                ; BCAC
    NOTE C5                                 ; BCAD
Song_06_loop12:
    L3                                      ; BCAE
    NOTE F3                                 ; BCAF
    NOTE G3                                 ; BCB0
    NOTE Gs3                                ; BCB1
    NOTE As3                                ; BCB2
    L2                                      ; BCB3
    NOTE C4                                 ; BCB4
    NOTE Ds4                                ; BCB5
    L3                                      ; BCB6
    NOTE Cs4                                ; BCB7
    NOTE As3                                ; BCB8
    NOTE C4                                 ; BCB9
    NOTE Ds4                                ; BCBA
    L2                                      ; BCBB
    NOTE F4                                 ; BCBC
    NOTE Gs4                                ; BCBD
    L3                                      ; BCBE
    NOTE Cs5                                ; BCBF
    NOTE As4                                ; BCC0
    NOTE Cs5                                ; BCC1
    NOTE Ds5                                ; BCC2
    L4                                      ; BCC3
    NOTE F5                                 ; BCC4
Song_06_loop11:
    L1                                      ; BCC5
    NOTE C4                                 ; BCC6
    NOTE C5                                 ; BCC7
    NOTE C5                                 ; BCC8
    LOOP_A $03, Song_06_loop11-Song_06      ; BCC9
    NOTE F4                                 ; BCCD
    NOTE G4                                 ; BCCE
    NOTE Gs4                                ; BCCF
    NOTE As4                                ; BCD0
    NOTE Gs4                                ; BCD1
    NOTE G4                                 ; BCD2
    NOTE As4                                ; BCD3
    NOTE Gs4                                ; BCD4
    NOTE F5                                 ; BCD5
    NOTE G5                                 ; BCD6
    NOTE Gs5                                ; BCD7
    NOTE As5                                ; BCD8
    NOTE Gs5                                ; BCD9
    NOTE G5                                 ; BCDA
    NOTE As5                                ; BCDB
    NOTE Gs5                                ; BCDC
    NOTE F5                                 ; BCDD
    NOTE Ds5                                ; BCDE
    L2                                      ; BCDF
    NOTE Fs5                                ; BCE0
    L1                                      ; BCE1
    NOTE Fs5                                ; BCE2
    L2                                      ; BCE3
    NOTE Ds5                                ; BCE4
    LOOP_B $02, Song_06_loop12-Song_06      ; BCE5
    L1                                      ; BCE9
Song_06_loop13:
    NOTE C4                                 ; BCEA
    NOTE C5                                 ; BCEB
    NOTE C5                                 ; BCEC
    LOOP_A $03, Song_06_loop13-Song_06      ; BCED
    NOTE F4                                 ; BCF1
    NOTE G4                                 ; BCF2
    NOTE Gs4                                ; BCF3
    NOTE As4                                ; BCF4
    NOTE Gs4                                ; BCF5
    NOTE G4                                 ; BCF6
    NOTE As4                                ; BCF7
    NOTE Gs4                                ; BCF8
    NOTE F5                                 ; BCF9
    NOTE G5                                 ; BCFA
    NOTE Gs5                                ; BCFB
    NOTE As5                                ; BCFC
    NOTE Gs5                                ; BCFD
    NOTE G5                                 ; BCFE
    NOTE C5                                 ; BCFF
    NOTE F5                                 ; BD00
    NOTE Ds5                                ; BD01
    NOTE F5                                 ; BD02
    NOTE G5                                 ; BD03
    NOTE Gs5                                ; BD04
    NOTE G5                                 ; BD05
    NOTE Gs5                                ; BD06
    NOTE As5                                ; BD07
    REST                                    ; BD08
    NOTE C6                                 ; BD09
    NOTE As5                                ; BD0A
    NOTE C6                                 ; BD0B
    NOTE As5                                ; BD0C
    NOTE Gs5                                ; BD0D
    NOTE F5                                 ; BD0E
    NOTE G5                                 ; BD0F
    L2                                      ; BD10
    NOTE Gs5                                ; BD11
    L1                                      ; BD12
    NOTE Cs5                                ; BD13
    L2                                      ; BD14
    NOTE C5                                 ; BD15
    NOTE Ds5                                ; BD16
    NOTE F5                                 ; BD17
    L1                                      ; BD18
    REST                                    ; BD19
    NOTE F4                                 ; BD1A
    NOTE Ds4                                ; BD1B
    L2                                      ; BD1C
    NOTE F4                                 ; BD1D
    L1                                      ; BD1E
    NOTE G4                                 ; BD1F
    NOTE Gs4                                ; BD20
    NOTE As4                                ; BD21
    L2                                      ; BD22
    NOTE C5                                 ; BD23
    L1                                      ; BD24
    NOTE As4                                ; BD25
    L2                                      ; BD26
    NOTE C5                                 ; BD27
    L1                                      ; BD28
    NOTE C5                                 ; BD29
    NOTE Ds5                                ; BD2A
    NOTE F5                                 ; BD2B
    REST                                    ; BD2C
    NOTE Gs5                                ; BD2D
    NOTE Ds5                                ; BD2E
    NOTE F5                                 ; BD2F
    NOTE G5                                 ; BD30
    NOTE F5                                 ; BD31
    NOTE Ds5                                ; BD32
    NOTE Cs5                                ; BD33
    NOTE F5                                 ; BD34
    NOTE As4                                ; BD35
    NOTE C5                                 ; BD36
    NOTE Cs5                                ; BD37
    NOTE Ds5                                ; BD38
    NOTE Cs5                                ; BD39
    NOTE F5                                 ; BD3A
    NOTE Cs5                                ; BD3B
    REST                                    ; BD3C
    L2                                      ; BD3D
    NOTE F4                                 ; BD3E
    L3                                      ; BD3F
    NOTE Ds4                                ; BD40
    NOTE Cs4                                ; BD41
    L1                                      ; BD42
    NOTE F4                                 ; BD43
    NOTE Gs4                                ; BD44
    NOTE As4                                ; BD45
    NOTE C5                                 ; BD46
    NOTE Cs5                                ; BD47
    NOTE Ds5                                ; BD48
    NOTE F5                                 ; BD49
    L14                                     ; BD4A
    NOTE F4                                 ; BD4B
    L2                                      ; BD4C
    NOTE F4                                 ; BD4D
    L14                                     ; BD4E
    NOTE Cs4                                ; BD4F
    L2                                      ; BD50
    NOTE Cs4                                ; BD51
    L14                                     ; BD52
    NOTE Ds4                                ; BD53
    L2                                      ; BD54
    NOTE Ds4                                ; BD55
    L1                                      ; BD56
    REST                                    ; BD57
    NOTE C5                                 ; BD58
    L2                                      ; BD59
    NOTE F5                                 ; BD5A
    L1                                      ; BD5B
    NOTE Ds5                                ; BD5C
    L2                                      ; BD5D
    NOTE G5                                 ; BD5E
    L1                                      ; BD5F
    NOTE F5                                 ; BD60
    L2                                      ; BD61
    NOTE Gs5                                ; BD62
    L1                                      ; BD63
    NOTE G5                                 ; BD64
    L2                                      ; BD65
    NOTE Gs5                                ; BD66
    L1                                      ; BD67
    NOTE G5                                 ; BD68
    NOTE Gs5                                ; BD69
    NOTE F5                                 ; BD6A
    REST                                    ; BD6B
    NOTE Cs5                                ; BD6C
    L2                                      ; BD6D
    NOTE F5                                 ; BD6E
    L1                                      ; BD6F
    NOTE Ds5                                ; BD70
    L2                                      ; BD71
    NOTE G5                                 ; BD72
    L1                                      ; BD73
    NOTE F5                                 ; BD74
    L2                                      ; BD75
    NOTE C6                                 ; BD76
    L1                                      ; BD77
    NOTE G5                                 ; BD78
    L2                                      ; BD79
    NOTE As5                                ; BD7A
    L1                                      ; BD7B
    NOTE Gs5                                ; BD7C
    NOTE Gs5                                ; BD7D
    NOTE F5                                 ; BD7E
    REST                                    ; BD7F
    NOTE As4                                ; BD80
    L2                                      ; BD81
    NOTE Ds5                                ; BD82
    L1                                      ; BD83
    NOTE F5                                 ; BD84
    L2                                      ; BD85
    NOTE F5                                 ; BD86
    L1                                      ; BD87
    NOTE Ds5                                ; BD88
    L2                                      ; BD89
    NOTE G5                                 ; BD8A
    L1                                      ; BD8B
    NOTE F5                                 ; BD8C
    L2                                      ; BD8D
    NOTE C6                                 ; BD8E
    L1                                      ; BD8F
    NOTE G5                                 ; BD90
    NOTE E5                                 ; BD91
    NOTE As4                                ; BD92
    END_SONG                                ; BD93
Song_06_ch2:
    TEMPO $FF                               ; BD94
    GATE $FF                                ; BD96
    VOL $6E                                 ; BD98
    VIBRATO $07, $00, $00, $00              ; BD9A
    RELTIME $0A                             ; BD9F
    TRANSPOSE $00                           ; BDA1
    L3                                      ; BDA3
    NOTE F5                                 ; BDA4 F4
    L1                                      ; BDA5
    NOTE F5                                 ; BDA6 F4
    L2                                      ; BDA7
    REST                                    ; BDA8
    NOTE F5                                 ; BDA9 F4
    L1                                      ; BDAA
    REST                                    ; BDAB
    L3                                      ; BDAC
    NOTE F5                                 ; BDAD F4
    L2                                      ; BDAE
    NOTE F5                                 ; BDAF F4
    NOTE Ds5                                ; BDB0 Ds4
    L1                                      ; BDB1
    NOTE C6                                 ; BDB2 C5
    L2                                      ; BDB3
    NOTE F6                                 ; BDB4 F5
    L1                                      ; BDB5
    NOTE C6                                 ; BDB6 C5
    L2                                      ; BDB7
    REST                                    ; BDB8
    NOTE C6                                 ; BDB9 C5
    REST                                    ; BDBA
    NOTE C6                                 ; BDBB C5
    NOTE As5                                ; BDBC As4
    NOTE As5                                ; BDBD As4
    L3                                      ; BDBE
    NOTE C6                                 ; BDBF C5
    L1                                      ; BDC0
    NOTE C6                                 ; BDC1 C5
    L2                                      ; BDC2
    REST                                    ; BDC3
    NOTE C6                                 ; BDC4 C5
    L1                                      ; BDC5
    REST                                    ; BDC6
    L3                                      ; BDC7
    NOTE C6                                 ; BDC8 C5
    L2                                      ; BDC9
    NOTE C6                                 ; BDCA C5
    NOTE Cs6                                ; BDCB Cs5
    L3                                      ; BDCC
    NOTE C6                                 ; BDCD C5
    L1                                      ; BDCE
    NOTE C6                                 ; BDCF C5
    L2                                      ; BDD0
    REST                                    ; BDD1
    NOTE C6                                 ; BDD2 C5
    L1                                      ; BDD3
    REST                                    ; BDD4
    NOTE C6                                 ; BDD5 C5
    L2                                      ; BDD6
    NOTE As5                                ; BDD7 As4
    NOTE As5                                ; BDD8 As4
    NOTE As5                                ; BDD9 As4
    L3                                      ; BDDA
    NOTE C6                                 ; BDDB C5
    L1                                      ; BDDC
    NOTE C6                                 ; BDDD C5
    L2                                      ; BDDE
    REST                                    ; BDDF
    NOTE C6                                 ; BDE0 C5
    L1                                      ; BDE1
    REST                                    ; BDE2
    L3                                      ; BDE3
    NOTE C6                                 ; BDE4 C5
    L2                                      ; BDE5
    REST                                    ; BDE6
    NOTE As5                                ; BDE7 As4
    L3                                      ; BDE8
    NOTE F5                                 ; BDE9 F4
    L1                                      ; BDEA
    NOTE Gs5                                ; BDEB Gs4
    L2                                      ; BDEC
    REST                                    ; BDED
    NOTE Gs5                                ; BDEE Gs4
    L1                                      ; BDEF
    REST                                    ; BDF0
    L3                                      ; BDF1
    NOTE Gs5                                ; BDF2 Gs4
    L2                                      ; BDF3
    NOTE Gs5                                ; BDF4 Gs4
    L2                                      ; BDF5
    NOTE G5                                 ; BDF6 G4
    L3                                      ; BDF7
    NOTE F5                                 ; BDF8 F4
    L1                                      ; BDF9
    NOTE F5                                 ; BDFA F4
    L2                                      ; BDFB
    REST                                    ; BDFC
    NOTE F5                                 ; BDFD F4
    L1                                      ; BDFE
    REST                                    ; BDFF
    L3                                      ; BE00
    NOTE F5                                 ; BE01 F4
    L4                                      ; BE02
    NOTE F5                                 ; BE03 F4
    L0                                      ; BE04
    REST                                    ; BE05
    REST                                    ; BE06
    END_SONG                                ; BE07
Song_07:
    .byte $FF,$00,<(Song_07_ch0-Song_07),>(Song_07_ch0-Song_07),$01,<(Song_07_ch1-Song_07),>(Song_07_ch1-Song_07),$02,<(Song_07_ch2-Song_07),>(Song_07_ch2-Song_07),$03,<(Song_07_ch3-Song_07),>(Song_07_ch3-Song_07),$FF; BE08 song 7 header: ch0 +000E, ch1 +0183, ch2 +03AB, ch3 +04CD
Song_07_ch0:
    TEMPO $DD                               ; BE16
    GATE $FF                                ; BE18
    VOL $0F                                 ; BE1A
    INSTR $04, $10                          ; BE1C
    VIBRATO $07, $00, $1E, $78              ; BE1F
    TRANSPOSE $00                           ; BE24
    RELTIME $06                             ; BE26
    INSTR $03, $01                          ; BE28
    TRANSPOSE $00                           ; BE2B
    L32                                     ; BE2D
    REST                                    ; BE2E
    REST                                    ; BE2F
    REST                                    ; BE30
    L48                                     ; BE31
    NOTE As5                                ; BE32
    L18                                     ; BE33
    NOTE Gs5                                ; BE34
    L2                                      ; BE35
    NOTE As5                                ; BE36
    NOTE As5                                ; BE37
    NOTE As5                                ; BE38
    L18                                     ; BE39
    NOTE Gs5                                ; BE3A
    L2                                      ; BE3B
    NOTE Cs6                                ; BE3C
    NOTE Cs6                                ; BE3D
    NOTE Cs6                                ; BE3E
    NOTE As5                                ; BE3F
    L1                                      ; BE40
    NOTE F5                                 ; BE41
    NOTE Ds5                                ; BE42
    NOTE F5                                 ; BE43
    NOTE As5                                ; BE44
    NOTE A5                                 ; BE45
    NOTE Ds5                                ; BE46
    NOTE F5                                 ; BE47
    NOTE B5                                 ; BE48
    NOTE A5                                 ; BE49
    NOTE F5                                 ; BE4A
    L2                                      ; BE4B
    NOTE Cs6                                ; BE4C
    L1                                      ; BE4D
    NOTE Gs5                                ; BE4E
    NOTE F5                                 ; BE4F
    NOTE Gs5                                ; BE50
    NOTE Cs6                                ; BE51
    NOTE B5                                 ; BE52
    NOTE Ds5                                ; BE53
    NOTE Gs5                                ; BE54
    NOTE Ds6                                ; BE55
    NOTE C6                                 ; BE56
    NOTE Gs5                                ; BE57
    L9                                      ; BE58
    NOTE Cs6                                ; BE59
    L3                                      ; BE5A
    NOTE Gs5                                ; BE5B
    L6                                      ; BE5C
    NOTE Fs5                                ; BE5D
    NOTE F5                                 ; BE5E
    L3                                      ; BE5F
    NOTE Cs6                                ; BE60
    L21                                     ; BE61
    REST                                    ; BE62
    L2                                      ; BE63
    NOTE As5                                ; BE64
    L1                                      ; BE65
    NOTE F5                                 ; BE66
    NOTE Ds5                                ; BE67
    NOTE F5                                 ; BE68
    NOTE As5                                ; BE69
    NOTE A5                                 ; BE6A
    NOTE Ds5                                ; BE6B
    NOTE F5                                 ; BE6C
    NOTE C6                                 ; BE6D
    NOTE A5                                 ; BE6E
    NOTE F5                                 ; BE6F
    L2                                      ; BE70
    NOTE Cs6                                ; BE71
    L1                                      ; BE72
    NOTE Gs5                                ; BE73
    NOTE F5                                 ; BE74
    NOTE Gs5                                ; BE75
    NOTE Cs6                                ; BE76
    NOTE C6                                 ; BE77
    NOTE Ds5                                ; BE78
    NOTE Gs5                                ; BE79
    NOTE Ds6                                ; BE7A
    NOTE C6                                 ; BE7B
    NOTE Gs5                                ; BE7C
    L9                                      ; BE7D
    NOTE As5                                ; BE7E
    L3                                      ; BE7F
    NOTE Gs5                                ; BE80
    L6                                      ; BE81
    NOTE Fs5                                ; BE82
    NOTE F5                                 ; BE83
    L3                                      ; BE84
    NOTE Cs6                                ; BE85
    L1                                      ; BE86
    REST                                    ; BE87
    NOTE As4                                ; BE88
    NOTE Cs5                                ; BE89
    REST                                    ; BE8A
    REST                                    ; BE8B
    REST                                    ; BE8C
    NOTE As4                                ; BE8D
    NOTE Cs5                                ; BE8E
    NOTE F5                                 ; BE8F
    NOTE As4                                ; BE90
    REST                                    ; BE91
    NOTE As4                                ; BE92
    NOTE Cs5                                ; BE93
    NOTE F5                                 ; BE94
    NOTE As5                                ; BE95
    NOTE Cs5                                ; BE96
    NOTE As4                                ; BE97
    NOTE Cs5                                ; BE98
    NOTE F5                                 ; BE99
    NOTE As5                                ; BE9A
    NOTE Cs6                                ; BE9B
    NOTE As4                                ; BE9C
    NOTE C5                                 ; BE9D
    NOTE Cs5                                ; BE9E
    NOTE Ds5                                ; BE9F
    NOTE Cs5                                ; BEA0
    NOTE C5                                 ; BEA1
    NOTE Cs5                                ; BEA2
    NOTE Ds5                                ; BEA3
    NOTE F5                                 ; BEA4
    NOTE G5                                 ; BEA5
    NOTE F5                                 ; BEA6
    NOTE Ds5                                ; BEA7
    NOTE F5                                 ; BEA8
    NOTE Ds5                                ; BEA9
    NOTE Cs5                                ; BEAA
    NOTE Ds5                                ; BEAB
    NOTE Cs5                                ; BEAC
    NOTE C5                                 ; BEAD
    NOTE Cs5                                ; BEAE
    NOTE C5                                 ; BEAF
    NOTE As4                                ; BEB0
    NOTE A4                                 ; BEB1
    NOTE C5                                 ; BEB2
    NOTE Ds5                                ; BEB3
    NOTE As4                                ; BEB4
    NOTE C5                                 ; BEB5
    NOTE Cs5                                ; BEB6
    NOTE Ds5                                ; BEB7
    NOTE Cs5                                ; BEB8
    NOTE C5                                 ; BEB9
    NOTE Cs5                                ; BEBA
    NOTE Ds5                                ; BEBB
    NOTE F5                                 ; BEBC
    NOTE G5                                 ; BEBD
    NOTE F5                                 ; BEBE
    NOTE Ds5                                ; BEBF
    NOTE F5                                 ; BEC0
    NOTE Cs5                                ; BEC1
    NOTE As4                                ; BEC2
    NOTE A4                                 ; BEC3
    NOTE C5                                 ; BEC4
    NOTE Ds5                                ; BEC5
    NOTE Cs5                                ; BEC6
    NOTE As4                                ; BEC7
    NOTE A4                                 ; BEC8
    L3                                      ; BEC9
    NOTE As4                                ; BECA
    L1                                      ; BECB
    NOTE As4                                ; BECC
    NOTE C5                                 ; BECD
    NOTE Cs5                                ; BECE
    NOTE Ds5                                ; BECF
    NOTE Cs5                                ; BED0
    NOTE C5                                 ; BED1
    NOTE Cs5                                ; BED2
    NOTE Ds5                                ; BED3
    NOTE F5                                 ; BED4
    NOTE G5                                 ; BED5
    NOTE F5                                 ; BED6
    NOTE Ds5                                ; BED7
    NOTE F5                                 ; BED8
    NOTE Ds5                                ; BED9
    NOTE Cs5                                ; BEDA
    NOTE Ds5                                ; BEDB
    NOTE Cs5                                ; BEDC
    NOTE C5                                 ; BEDD
    NOTE Cs5                                ; BEDE
    NOTE C5                                 ; BEDF
    NOTE As4                                ; BEE0
    NOTE A4                                 ; BEE1
    NOTE C5                                 ; BEE2
    NOTE Ds5                                ; BEE3
    NOTE As4                                ; BEE4
    NOTE C5                                 ; BEE5
    NOTE Cs5                                ; BEE6
    NOTE Ds5                                ; BEE7
    NOTE Cs5                                ; BEE8
    NOTE C5                                 ; BEE9
    NOTE Cs5                                ; BEEA
    NOTE Ds5                                ; BEEB
    NOTE F5                                 ; BEEC
    NOTE G5                                 ; BEED
    NOTE F5                                 ; BEEE
    NOTE Ds5                                ; BEEF
    NOTE F5                                 ; BEF0
    NOTE Cs5                                ; BEF1
    NOTE As4                                ; BEF2
    NOTE A4                                 ; BEF3
    NOTE C5                                 ; BEF4
    NOTE Ds5                                ; BEF5
    NOTE Cs5                                ; BEF6
    NOTE As4                                ; BEF7
    NOTE A4                                 ; BEF8
    L3                                      ; BEF9
    NOTE As4                                ; BEFA
    L6                                      ; BEFB
    NOTE Gs5                                ; BEFC
    L3                                      ; BEFD
    NOTE Gs5                                ; BEFE
    NOTE Gs5                                ; BEFF
    L12                                     ; BF00
    NOTE Gs5                                ; BF01
    L3                                      ; BF02
    NOTE C6                                 ; BF03
    NOTE C6                                 ; BF04
    NOTE Cs6                                ; BF05
    NOTE Ds6                                ; BF06
    L12                                     ; BF07
    NOTE F6                                 ; BF08
    L6                                      ; BF09
    NOTE As5                                ; BF0A
    L3                                      ; BF0B
    NOTE As5                                ; BF0C
    NOTE As5                                ; BF0D
    L12                                     ; BF0E
    NOTE As5                                ; BF0F
    L3                                      ; BF10
    NOTE D6                                 ; BF11
    NOTE D6                                 ; BF12
    NOTE Ds6                                ; BF13
    NOTE F6                                 ; BF14
    L9                                      ; BF15
    NOTE Fs6                                ; BF16
    L1                                      ; BF17
    NOTE As4                                ; BF18
    REST                                    ; BF19
    NOTE As4                                ; BF1A
    L3                                      ; BF1B
    NOTE Gs4                                ; BF1C
    L1                                      ; BF1D
    NOTE As4                                ; BF1E
    REST                                    ; BF1F
    NOTE As4                                ; BF20
    L3                                      ; BF21
    NOTE B4                                 ; BF22
    NOTE As4                                ; BF23
    NOTE As4                                ; BF24
    L1                                      ; BF25
    NOTE C5                                 ; BF26
    REST                                    ; BF27
    NOTE C5                                 ; BF28
    L3                                      ; BF29
    NOTE As4                                ; BF2A
    L1                                      ; BF2B
    NOTE As4                                ; BF2C
    REST                                    ; BF2D
    REST                                    ; BF2E
    L6                                      ; BF2F
    NOTE As4                                ; BF30
    L3                                      ; BF31
    NOTE Gs4                                ; BF32
    L13                                     ; BF33
    NOTE As4                                ; BF34
    L1                                      ; BF35
    REST                                    ; BF36
    NOTE As4                                ; BF37
    L3                                      ; BF38
    NOTE Gs4                                ; BF39
    L1                                      ; BF3A
    NOTE As4                                ; BF3B
    REST                                    ; BF3C
    NOTE As4                                ; BF3D
    L3                                      ; BF3E
    NOTE C5                                 ; BF3F
    L1                                      ; BF40
    NOTE As4                                ; BF41
    REST                                    ; BF42
    NOTE As4                                ; BF43
    NOTE As4                                ; BF44
    NOTE As4                                ; BF45
    NOTE As4                                ; BF46
    NOTE C5                                 ; BF47
    REST                                    ; BF48
    NOTE C5                                 ; BF49
    L4                                      ; BF4A
    NOTE As4                                ; BF4B
    L2                                      ; BF4C
    REST                                    ; BF4D
    L6                                      ; BF4E
    NOTE As4                                ; BF4F
    L3                                      ; BF50
    NOTE Gs4                                ; BF51
    L12                                     ; BF52
    NOTE As4                                ; BF53
    L6                                      ; BF54
    NOTE As3                                ; BF55
    NOTE Gs3                                ; BF56
    NOTE Ds4                                ; BF57
    NOTE Cs4                                ; BF58
    L1                                      ; BF59
    NOTE Fs4                                ; BF5A
    REST                                    ; BF5B
    REST                                    ; BF5C
    L6                                      ; BF5D
    NOTE As4                                ; BF5E
    L3                                      ; BF5F
    NOTE Gs4                                ; BF60
    L12                                     ; BF61
    NOTE Fs4                                ; BF62
    L6                                      ; BF63
    NOTE F3                                 ; BF64
    NOTE Ds3                                ; BF65
    NOTE As3                                ; BF66
    NOTE Gs3                                ; BF67
    L1                                      ; BF68
    NOTE Cs4                                ; BF69
    REST                                    ; BF6A
    REST                                    ; BF6B
    L6                                      ; BF6C
    NOTE F4                                 ; BF6D
    L3                                      ; BF6E
    NOTE Ds4                                ; BF6F
    L12                                     ; BF70
    NOTE Cs4                                ; BF71
    L6                                      ; BF72
    NOTE As4                                ; BF73
    NOTE Gs4                                ; BF74
    NOTE Ds5                                ; BF75
    NOTE Cs5                                ; BF76
    L3                                      ; BF77
    NOTE Fs5                                ; BF78
    L6                                      ; BF79
    NOTE As5                                ; BF7A
    L3                                      ; BF7B
    NOTE Gs5                                ; BF7C
    L12                                     ; BF7D
    NOTE Fs5                                ; BF7E
    L6                                      ; BF7F
    NOTE F4                                 ; BF80
    NOTE Ds4                                ; BF81
    NOTE As4                                ; BF82
    NOTE Gs4                                ; BF83
    NOTE Gs4                                ; BF84
    NOTE As4                                ; BF85
    L12                                     ; BF86
    NOTE C5                                 ; BF87
    L24                                     ; BF88
    NOTE Cs5                                ; BF89
    END_SONG                                ; BF8A
Song_07_ch1:
    TEMPO $DD                               ; BF8B
    GATE $FF                                ; BF8D
    VOL $0A                                 ; BF8F
    INSTR $04, $10                          ; BF91
    VIBRATO $07, $00, $1E, $78              ; BF94
    TRANSPOSE $00                           ; BF99
    RELTIME $06                             ; BF9B
    INSTR $03, $01                          ; BF9D
    TRANSPOSE $00                           ; BFA0
    L32                                     ; BFA2
    REST                                    ; BFA3
    REST                                    ; BFA4
    REST                                    ; BFA5
    L18                                     ; BFA6
    NOTE F5                                 ; BFA7
    L2                                      ; BFA8
    NOTE Ds5                                ; BFA9
    NOTE Ds5                                ; BFAA
    NOTE Ds5                                ; BFAB
    L18                                     ; BFAC
    NOTE F5                                 ; BFAD
    L2                                      ; BFAE
    NOTE G5                                 ; BFAF
    NOTE G5                                 ; BFB0
    NOTE G5                                 ; BFB1
    L18                                     ; BFB2
    NOTE E5                                 ; BFB3
    L2                                      ; BFB4
    NOTE Fs5                                ; BFB5
    NOTE Fs5                                ; BFB6
    NOTE Fs5                                ; BFB7
    L18                                     ; BFB8
    NOTE E5                                 ; BFB9
    L2                                      ; BFBA
    NOTE As5                                ; BFBB
    NOTE As5                                ; BFBC
    NOTE As5                                ; BFBD
    L1                                      ; BFBE
    NOTE F4                                 ; BFBF
    NOTE As4                                ; BFC0
    NOTE Cs5                                ; BFC1
    NOTE F5                                 ; BFC2
    NOTE As5                                ; BFC3
    NOTE Cs6                                ; BFC4
    NOTE F4                                 ; BFC5
    NOTE A4                                 ; BFC6
    NOTE C5                                 ; BFC7
    NOTE F5                                 ; BFC8
    NOTE A5                                 ; BFC9
    NOTE B5                                 ; BFCA
    NOTE F4                                 ; BFCB
    NOTE Gs4                                ; BFCC
    NOTE Cs5                                ; BFCD
    NOTE F5                                 ; BFCE
    NOTE Gs5                                ; BFCF
    NOTE Cs6                                ; BFD0
    NOTE Ds4                                ; BFD1
    NOTE Gs4                                ; BFD2
    NOTE B4                                 ; BFD3
    NOTE Ds5                                ; BFD4
    NOTE Gs5                                ; BFD5
    NOTE B5                                 ; BFD6
    NOTE Cs6                                ; BFD7
    NOTE As5                                ; BFD8
    NOTE Fs5                                ; BFD9
    NOTE As5                                ; BFDA
    NOTE Fs5                                ; BFDB
    NOTE Cs5                                ; BFDC
    NOTE Fs5                                ; BFDD
    NOTE Cs5                                ; BFDE
    NOTE As4                                ; BFDF
    NOTE F5                                 ; BFE0
    NOTE Cs5                                ; BFE1
    NOTE Gs4                                ; BFE2
    NOTE As5                                ; BFE3
    NOTE Fs5                                ; BFE4
    NOTE Ds5                                ; BFE5
    NOTE Fs5                                ; BFE6
    NOTE Ds5                                ; BFE7
    NOTE As4                                ; BFE8
    NOTE F5                                 ; BFE9
    NOTE B4                                 ; BFEA
    NOTE A4                                 ; BFEB
    NOTE B4                                 ; BFEC
    NOTE A4                                 ; BFED
    NOTE F4                                 ; BFEE
    NOTE Cs4                                ; BFEF
    NOTE As3                                ; BFF0
    NOTE Cs4                                ; BFF1
    NOTE F4                                 ; BFF2
    NOTE As4                                ; BFF3
    NOTE Cs5                                ; BFF4
    NOTE F4                                 ; BFF5
    NOTE Cs4                                ; BFF6
    NOTE F4                                 ; BFF7
    NOTE As4                                ; BFF8
    NOTE Cs5                                ; BFF9
    NOTE F5                                 ; BFFA
    NOTE As4                                ; BFFB
    NOTE F4                                 ; BFFC
    NOTE As4                                ; BFFD
    NOTE Cs5                                ; BFFE
    NOTE F5                                 ; BFFF
    NOTE As5                                ; C000
    NOTE Cs5                                ; C001
    NOTE As4                                ; C002
    NOTE Cs5                                ; C003
    NOTE F5                                 ; C004
    NOTE As5                                ; C005
    NOTE Cs6                                ; C006
    NOTE F4                                 ; C007
    NOTE As4                                ; C008
    NOTE Cs5                                ; C009
    NOTE F5                                 ; C00A
    NOTE As5                                ; C00B
    NOTE Cs6                                ; C00C
    NOTE F4                                 ; C00D
    NOTE A4                                 ; C00E
    NOTE B4                                 ; C00F
    NOTE F5                                 ; C010
    NOTE A5                                 ; C011
    NOTE B5                                 ; C012
    NOTE F4                                 ; C013
    NOTE Gs4                                ; C014
    NOTE Cs5                                ; C015
    NOTE F5                                 ; C016
    NOTE Gs5                                ; C017
    NOTE Cs6                                ; C018
    NOTE Ds4                                ; C019
    NOTE Gs4                                ; C01A
    NOTE B4                                 ; C01B
    NOTE Ds5                                ; C01C
    NOTE Gs5                                ; C01D
    NOTE B4                                 ; C01E
    NOTE Cs6                                ; C01F
    NOTE As5                                ; C020
    NOTE Fs5                                ; C021
    NOTE As5                                ; C022
    NOTE Fs5                                ; C023
    NOTE Cs5                                ; C024
    NOTE Fs5                                ; C025
    NOTE Cs5                                ; C026
    NOTE As4                                ; C027
    NOTE F5                                 ; C028
    NOTE Cs5                                ; C029
    NOTE Gs4                                ; C02A
    NOTE As5                                ; C02B
    NOTE Fs5                                ; C02C
    NOTE Ds5                                ; C02D
    NOTE Fs5                                ; C02E
    NOTE Ds5                                ; C02F
    NOTE As4                                ; C030
    NOTE F5                                 ; C031
    NOTE B4                                 ; C032
    NOTE A4                                 ; C033
    NOTE B4                                 ; C034
    NOTE A4                                 ; C035
    NOTE F4                                 ; C036
    NOTE Cs4                                ; C037
    NOTE As3                                ; C038
    NOTE Cs4                                ; C039
    NOTE F4                                 ; C03A
    NOTE As4                                ; C03B
    NOTE Cs5                                ; C03C
    NOTE F4                                 ; C03D
    NOTE Cs4                                ; C03E
    NOTE F4                                 ; C03F
    NOTE As4                                ; C040
    NOTE Cs5                                ; C041
    NOTE F5                                 ; C042
    NOTE As4                                ; C043
    NOTE F4                                 ; C044
    NOTE As4                                ; C045
    NOTE Cs5                                ; C046
    NOTE F5                                 ; C047
    NOTE As5                                ; C048
    NOTE Cs5                                ; C049
    NOTE As4                                ; C04A
    NOTE Cs5                                ; C04B
    NOTE F5                                 ; C04C
    NOTE As5                                ; C04D
    NOTE Cs6                                ; C04E
    L48                                     ; C04F
    REST                                    ; C050
    L1                                      ; C051
    NOTE Cs5                                ; C052
    NOTE Ds5                                ; C053
    NOTE F5                                 ; C054
    NOTE G5                                 ; C055
    NOTE F5                                 ; C056
    NOTE Ds5                                ; C057
    NOTE F5                                 ; C058
    NOTE G5                                 ; C059
    NOTE Gs5                                ; C05A
    NOTE As5                                ; C05B
    NOTE Gs5                                ; C05C
    NOTE G5                                 ; C05D
    NOTE Gs5                                ; C05E
    NOTE G5                                 ; C05F
    NOTE F5                                 ; C060
    NOTE G5                                 ; C061
    NOTE F5                                 ; C062
    NOTE Ds5                                ; C063
    NOTE F5                                 ; C064
    NOTE Ds5                                ; C065
    NOTE Cs5                                ; C066
    NOTE C5                                 ; C067
    NOTE F5                                 ; C068
    NOTE A5                                 ; C069
    NOTE Cs5                                ; C06A
    NOTE Ds5                                ; C06B
    NOTE F5                                 ; C06C
    NOTE G5                                 ; C06D
    NOTE F5                                 ; C06E
    NOTE Ds5                                ; C06F
    NOTE F5                                 ; C070
    NOTE G5                                 ; C071
    NOTE Gs5                                ; C072
    NOTE As5                                ; C073
    NOTE Gs5                                ; C074
    NOTE G5                                 ; C075
    NOTE Gs5                                ; C076
    NOTE F5                                 ; C077
    NOTE Cs5                                ; C078
    NOTE C5                                 ; C079
    NOTE F5                                 ; C07A
    NOTE A5                                 ; C07B
    NOTE F5                                 ; C07C
    NOTE Cs5                                ; C07D
    NOTE C5                                 ; C07E
    L3                                      ; C07F
    NOTE Cs5                                ; C080
    L1                                      ; C081
    NOTE Gs4                                ; C082
    NOTE Ds4                                ; C083
    NOTE Gs4                                ; C084
    NOTE Ds4                                ; C085
    NOTE Gs4                                ; C086
    NOTE C5                                 ; C087
    NOTE Gs4                                ; C088
    NOTE C5                                 ; C089
    NOTE Cs5                                ; C08A
    NOTE As4                                ; C08B
    NOTE Cs5                                ; C08C
    NOTE Ds5                                ; C08D
    NOTE C5                                 ; C08E
    NOTE Ds5                                ; C08F
    NOTE Gs5                                ; C090
    NOTE F5                                 ; C091
    NOTE Cs5                                ; C092
    NOTE F5                                 ; C093
    NOTE Cs5                                ; C094
    NOTE Gs4                                ; C095
    NOTE Cs5                                ; C096
    NOTE Gs4                                ; C097
    NOTE F4                                 ; C098
    NOTE Gs4                                ; C099
    NOTE F4                                 ; C09A
    NOTE Cs4                                ; C09B
    NOTE Gs4                                ; C09C
    NOTE Ds4                                ; C09D
    NOTE Gs4                                ; C09E
    NOTE C5                                 ; C09F
    NOTE Gs4                                ; C0A0
    NOTE C5                                 ; C0A1
    NOTE Cs5                                ; C0A2
    NOTE Ds5                                ; C0A3
    NOTE C5                                 ; C0A4
    NOTE Ds5                                ; C0A5
    NOTE Gs5                                ; C0A6
    NOTE F5                                 ; C0A7
    NOTE Cs5                                ; C0A8
    NOTE F5                                 ; C0A9
    NOTE Cs5                                ; C0AA
    NOTE Gs4                                ; C0AB
    NOTE Cs5                                ; C0AC
    NOTE Gs4                                ; C0AD
    NOTE Cs4                                ; C0AE
    NOTE As4                                ; C0AF
    NOTE F4                                 ; C0B0
    NOTE As4                                ; C0B1
    NOTE D5                                 ; C0B2
    NOTE As4                                ; C0B3
    NOTE D5                                 ; C0B4
    NOTE Ds5                                ; C0B5
    NOTE C5                                 ; C0B6
    NOTE Ds5                                ; C0B7
    NOTE F5                                 ; C0B8
    NOTE D5                                 ; C0B9
    NOTE F5                                 ; C0BA
    NOTE As5                                ; C0BB
    NOTE Fs5                                ; C0BC
    NOTE Ds5                                ; C0BD
    NOTE Fs5                                ; C0BE
    NOTE Ds5                                ; C0BF
    NOTE As4                                ; C0C0
    NOTE Ds5                                ; C0C1
    NOTE As4                                ; C0C2
    NOTE Fs4                                ; C0C3
    NOTE As4                                ; C0C4
    NOTE Fs4                                ; C0C5
    NOTE Ds4                                ; C0C6
    NOTE As4                                ; C0C7
    NOTE F4                                 ; C0C8
    NOTE As4                                ; C0C9
    NOTE D5                                 ; C0CA
    NOTE As4                                ; C0CB
    NOTE D5                                 ; C0CC
    NOTE Ds5                                ; C0CD
    NOTE C5                                 ; C0CE
    NOTE Ds5                                ; C0CF
    NOTE F5                                 ; C0D0
    NOTE D5                                 ; C0D1
    NOTE F5                                 ; C0D2
    NOTE C6                                 ; C0D3
    NOTE Fs5                                ; C0D4
    NOTE Ds5                                ; C0D5
    NOTE Fs5                                ; C0D6
    NOTE Ds5                                ; C0D7
    NOTE C5                                 ; C0D8
    NOTE Ds5                                ; C0D9
    NOTE C5                                 ; C0DA
    NOTE Fs4                                ; C0DB
    NOTE C5                                 ; C0DC
    NOTE Fs4                                ; C0DD
    NOTE Ds4                                ; C0DE
    NOTE Ds4                                ; C0DF
    REST                                    ; C0E0
    NOTE Ds4                                ; C0E1
    L6                                      ; C0E2
    NOTE As4                                ; C0E3
    L1                                      ; C0E4
    NOTE Gs4                                ; C0E5
    NOTE As4                                ; C0E6
    NOTE C5                                 ; C0E7
    L3                                      ; C0E8
    NOTE As4                                ; C0E9
    NOTE Fs4                                ; C0EA
    NOTE Gs4                                ; C0EB
    L1                                      ; C0EC
    NOTE Fs4                                ; C0ED
    NOTE F4                                 ; C0EE
    NOTE Ds4                                ; C0EF
    NOTE F4                                 ; C0F0
    REST                                    ; C0F1
    NOTE Cs4                                ; C0F2
    L6                                      ; C0F3
    NOTE Ds4                                ; C0F4
    L1                                      ; C0F5
    NOTE Cs4                                ; C0F6
    NOTE Ds4                                ; C0F7
    NOTE F4                                 ; C0F8
    L12                                     ; C0F9
    NOTE Ds4                                ; C0FA
    L1                                      ; C0FB
    NOTE As3                                ; C0FC
    REST                                    ; C0FD
    NOTE As3                                ; C0FE
    L6                                      ; C0FF
    NOTE F4                                 ; C100
    L1                                      ; C101
    NOTE Ds4                                ; C102
    NOTE F4                                 ; C103
    NOTE Fs4                                ; C104
    L3                                      ; C105
    NOTE F4                                 ; C106
    NOTE Cs4                                ; C107
    NOTE Ds4                                ; C108
    L1                                      ; C109
    NOTE Cs4                                ; C10A
    NOTE C4                                 ; C10B
    NOTE As3                                ; C10C
    NOTE C4                                 ; C10D
    REST                                    ; C10E
    NOTE Gs3                                ; C10F
    L6                                      ; C110
    NOTE As3                                ; C111
    L1                                      ; C112
    NOTE Gs3                                ; C113
    NOTE As3                                ; C114
    NOTE C4                                 ; C115
    L12                                     ; C116
    NOTE As3                                ; C117
    L1                                      ; C118
    NOTE Ds4                                ; C119
    REST                                    ; C11A
    NOTE Ds4                                ; C11B
    L6                                      ; C11C
    NOTE As4                                ; C11D
    L1                                      ; C11E
    NOTE Gs4                                ; C11F
    NOTE As4                                ; C120
    NOTE C5                                 ; C121
    L3                                      ; C122
    NOTE As4                                ; C123
    NOTE Fs4                                ; C124
    NOTE Gs4                                ; C125
    L1                                      ; C126
    NOTE Fs4                                ; C127
    NOTE F4                                 ; C128
    NOTE Ds4                                ; C129
    NOTE F4                                 ; C12A
    REST                                    ; C12B
    NOTE Cs4                                ; C12C
    L6                                      ; C12D
    NOTE Ds4                                ; C12E
    L1                                      ; C12F
    NOTE Cs4                                ; C130
    NOTE Ds4                                ; C131
    NOTE F4                                 ; C132
    L12                                     ; C133
    NOTE Ds4                                ; C134
    L1                                      ; C135
    NOTE As3                                ; C136
    REST                                    ; C137
    NOTE As3                                ; C138
    L6                                      ; C139
    NOTE F4                                 ; C13A
    L1                                      ; C13B
    NOTE Ds4                                ; C13C
    NOTE F4                                 ; C13D
    NOTE Fs4                                ; C13E
    L3                                      ; C13F
    NOTE F4                                 ; C140
    NOTE Cs4                                ; C141
    NOTE Ds4                                ; C142
    L1                                      ; C143
    NOTE Cs4                                ; C144
    NOTE C4                                 ; C145
    NOTE As3                                ; C146
    NOTE C4                                 ; C147
    REST                                    ; C148
    NOTE Gs3                                ; C149
    L6                                      ; C14A
    NOTE As3                                ; C14B
    L1                                      ; C14C
    NOTE Gs3                                ; C14D
    NOTE As3                                ; C14E
    NOTE C4                                 ; C14F
    L12                                     ; C150
    NOTE As3                                ; C151
    L1                                      ; C152
    NOTE Ds4                                ; C153
    REST                                    ; C154
    NOTE Ds4                                ; C155
    L6                                      ; C156
    NOTE As4                                ; C157
    L1                                      ; C158
    NOTE Gs4                                ; C159
    NOTE As4                                ; C15A
    NOTE C5                                 ; C15B
    L3                                      ; C15C
    NOTE As4                                ; C15D
    NOTE Fs4                                ; C15E
    NOTE Gs4                                ; C15F
    L1                                      ; C160
    NOTE Fs4                                ; C161
    NOTE F4                                 ; C162
    NOTE Ds4                                ; C163
    NOTE F4                                 ; C164
    REST                                    ; C165
    NOTE Cs4                                ; C166
    L6                                      ; C167
    NOTE Ds4                                ; C168
    L1                                      ; C169
    NOTE Cs4                                ; C16A
    NOTE Ds4                                ; C16B
    NOTE F4                                 ; C16C
    L12                                     ; C16D
    NOTE Ds4                                ; C16E
    L1                                      ; C16F
    NOTE As3                                ; C170
    REST                                    ; C171
    NOTE As3                                ; C172
    L6                                      ; C173
    NOTE F4                                 ; C174
    L1                                      ; C175
    NOTE Ds4                                ; C176
    NOTE F4                                 ; C177
    NOTE Fs4                                ; C178
    L3                                      ; C179
    NOTE F4                                 ; C17A
    NOTE Cs4                                ; C17B
    NOTE Ds4                                ; C17C
    L1                                      ; C17D
    NOTE Cs4                                ; C17E
    NOTE C4                                 ; C17F
    NOTE As3                                ; C180
    NOTE Gs3                                ; C181
    NOTE Cs4                                ; C182
    NOTE F4                                 ; C183
    NOTE Gs4                                ; C184
    NOTE Cs5                                ; C185
    NOTE F5                                 ; C186
    NOTE G5                                 ; C187
    NOTE Ds5                                ; C188
    NOTE As4                                ; C189
    NOTE G4                                 ; C18A
    NOTE Ds4                                ; C18B
    NOTE As3                                ; C18C
    NOTE Gs3                                ; C18D
    NOTE C4                                 ; C18E
    NOTE Ds4                                ; C18F
    NOTE Gs4                                ; C190
    NOTE C5                                 ; C191
    NOTE Ds5                                ; C192
    NOTE A5                                 ; C193
    NOTE Ds5                                ; C194
    NOTE C5                                 ; C195
    NOTE A4                                 ; C196
    NOTE Ds4                                ; C197
    NOTE C4                                 ; C198
    NOTE As3                                ; C199
    NOTE Ds4                                ; C19A
    NOTE F4                                 ; C19B
    NOTE As4                                ; C19C
    NOTE Ds5                                ; C19D
    NOTE F5                                 ; C19E
    NOTE As5                                ; C19F
    NOTE F5                                 ; C1A0
    NOTE Ds5                                ; C1A1
    NOTE As4                                ; C1A2
    NOTE F4                                 ; C1A3
    NOTE Ds4                                ; C1A4
    NOTE As3                                ; C1A5
    NOTE Ds4                                ; C1A6
    NOTE F4                                 ; C1A7
    NOTE As4                                ; C1A8
    NOTE F4                                 ; C1A9
    NOTE Ds4                                ; C1AA
    NOTE As3                                ; C1AB
    NOTE F3                                 ; C1AC
    NOTE Ds3                                ; C1AD
    NOTE As2                                ; C1AE
    NOTE F2                                 ; C1AF
    NOTE Ds2                                ; C1B0
    NOTE Cs2                                ; C1B1
    END_SONG                                ; C1B2
Song_07_ch2:
    TEMPO $DD                               ; C1B3
    GATE $FF                                ; C1B5
    VOL $0F                                 ; C1B7
    INSTR $04, $10                          ; C1B9
    VIBRATO $07, $00, $1E, $78              ; C1BC
    TRANSPOSE $00                           ; C1C1
    RELTIME $06                             ; C1C3
    INSTR $03, $01                          ; C1C5
    TRANSPOSE $00                           ; C1C8
    L3                                      ; C1CA
    NOTE As4                                ; C1CB As3
    NOTE Cs5                                ; C1CC Cs4
    NOTE As4                                ; C1CD As3
    NOTE Ds5                                ; C1CE Ds4
    NOTE As4                                ; C1CF As3
    L1                                      ; C1D0
    NOTE E5                                 ; C1D1 E4
    NOTE Ds5                                ; C1D2 Ds4
    NOTE Cs5                                ; C1D3 Cs4
    NOTE Ds5                                ; C1D4 Ds4
    NOTE Cs5                                ; C1D5 Cs4
    NOTE B4                                 ; C1D6 B3
    L2                                      ; C1D7
    NOTE Cs5                                ; C1D8 Cs4
    L1                                      ; C1D9
    NOTE B4                                 ; C1DA B3
    L3                                      ; C1DB
    NOTE As4                                ; C1DC As3
    NOTE Cs5                                ; C1DD Cs4
    NOTE As4                                ; C1DE As3
    NOTE Ds5                                ; C1DF Ds4
    NOTE As4                                ; C1E0 As3
    L1                                      ; C1E1
    NOTE E5                                 ; C1E2 E4
    NOTE Ds5                                ; C1E3 Ds4
    NOTE Cs5                                ; C1E4 Cs4
    NOTE Ds5                                ; C1E5 Ds4
    NOTE Cs5                                ; C1E6 Cs4
    NOTE B4                                 ; C1E7 B3
    L2                                      ; C1E8
    NOTE Cs5                                ; C1E9 Cs4
    L1                                      ; C1EA
    NOTE B4                                 ; C1EB B3
    L3                                      ; C1EC
    NOTE Cs5                                ; C1ED Cs4
    NOTE E5                                 ; C1EE E4
    NOTE Cs5                                ; C1EF Cs4
    NOTE Fs5                                ; C1F0 Fs4
    NOTE Cs5                                ; C1F1 Cs4
    L1                                      ; C1F2
    NOTE G5                                 ; C1F3 G4
    NOTE Fs5                                ; C1F4 Fs4
    NOTE E5                                 ; C1F5 E4
    NOTE Fs5                                ; C1F6 Fs4
    NOTE E5                                 ; C1F7 E4
    NOTE Ds5                                ; C1F8 Ds4
    L2                                      ; C1F9
    NOTE E5                                 ; C1FA E4
    L1                                      ; C1FB
    NOTE Ds5                                ; C1FC Ds4
    L3                                      ; C1FD
    NOTE Cs5                                ; C1FE Cs4
    NOTE E5                                 ; C1FF E4
    NOTE Cs5                                ; C200 Cs4
    NOTE Fs5                                ; C201 Fs4
    NOTE Cs5                                ; C202 Cs4
    L1                                      ; C203
    NOTE G5                                 ; C204 G4
    NOTE Fs5                                ; C205 Fs4
    NOTE E5                                 ; C206 E4
    NOTE Fs5                                ; C207 Fs4
    NOTE E5                                 ; C208 E4
    NOTE Ds5                                ; C209 Ds4
    NOTE E5                                 ; C20A E4
    NOTE Ds5                                ; C20B Ds4
    NOTE Cs5                                ; C20C Cs4
    L3                                      ; C20D
    NOTE As4                                ; C20E As3
    NOTE Cs5                                ; C20F Cs4
    NOTE As4                                ; C210 As3
    NOTE Ds5                                ; C211 Ds4
    NOTE As4                                ; C212 As3
    L1                                      ; C213
    NOTE E5                                 ; C214 E4
    NOTE Ds5                                ; C215 Ds4
    NOTE Cs5                                ; C216 Cs4
    NOTE Ds5                                ; C217 Ds4
    NOTE Cs5                                ; C218 Cs4
    NOTE C5                                 ; C219 C4
    L2                                      ; C21A
    NOTE Cs5                                ; C21B Cs4
    L1                                      ; C21C
    NOTE C5                                 ; C21D C4
    L3                                      ; C21E
    NOTE As4                                ; C21F As3
    NOTE Cs5                                ; C220 Cs4
    NOTE As4                                ; C221 As3
    NOTE Ds5                                ; C222 Ds4
    NOTE As4                                ; C223 As3
    L1                                      ; C224
    NOTE E5                                 ; C225 E4
    NOTE Ds5                                ; C226 Ds4
    NOTE Cs5                                ; C227 Cs4
    NOTE Ds5                                ; C228 Ds4
    NOTE Cs5                                ; C229 Cs4
    NOTE C5                                 ; C22A C4
    L2                                      ; C22B
    NOTE Cs5                                ; C22C Cs4
    L1                                      ; C22D
    NOTE C5                                 ; C22E C4
    L3                                      ; C22F
    NOTE Cs5                                ; C230 Cs4
    NOTE E5                                 ; C231 E4
    NOTE Cs5                                ; C232 Cs4
    NOTE Fs5                                ; C233 Fs4
    NOTE Cs5                                ; C234 Cs4
    L1                                      ; C235
    NOTE G5                                 ; C236 G4
    NOTE Fs5                                ; C237 Fs4
    NOTE E5                                 ; C238 E4
    NOTE Fs5                                ; C239 Fs4
    NOTE E5                                 ; C23A E4
    NOTE Ds5                                ; C23B Ds4
    L2                                      ; C23C
    NOTE E5                                 ; C23D E4
    L1                                      ; C23E
    NOTE Ds5                                ; C23F Ds4
    L3                                      ; C240
    NOTE Cs5                                ; C241 Cs4
    NOTE E5                                 ; C242 E4
    NOTE Cs5                                ; C243 Cs4
    NOTE Fs5                                ; C244 Fs4
    NOTE Cs5                                ; C245 Cs4
    L1                                      ; C246
    NOTE G5                                 ; C247 G4
    NOTE Fs5                                ; C248 Fs4
    NOTE E5                                 ; C249 E4
    NOTE Fs5                                ; C24A Fs4
    NOTE E5                                 ; C24B E4
    NOTE Ds5                                ; C24C Ds4
    NOTE E5                                 ; C24D E4
    NOTE Ds5                                ; C24E Ds4
    NOTE Cs5                                ; C24F Cs4
    L6                                      ; C250
    NOTE As4                                ; C251 As3
    NOTE B4                                 ; C252 B3
    NOTE Cs5                                ; C253 Cs4
    NOTE Ds5                                ; C254 Ds4
    L9                                      ; C255
    NOTE Fs4                                ; C256 Fs3
    L3                                      ; C257
    NOTE Gs4                                ; C258 Gs3
    L6                                      ; C259
    NOTE As4                                ; C25A As3
    NOTE F4                                 ; C25B F3
    L30                                     ; C25C
    NOTE As4                                ; C25D As3
    L6                                      ; C25E
    NOTE C5                                 ; C25F C4
    NOTE Cs5                                ; C260 Cs4
    NOTE Ds5                                ; C261 Ds4
    L9                                      ; C262
    NOTE Fs4                                ; C263 Fs3
    L3                                      ; C264
    NOTE Gs4                                ; C265 Gs3
    L6                                      ; C266
    NOTE As4                                ; C267 As3
    NOTE F4                                 ; C268 F3
    L24                                     ; C269
    NOTE As4                                ; C26A As3
    L3                                      ; C26B
    REST                                    ; C26C
    REST                                    ; C26D
    L2                                      ; C26E
    NOTE As4                                ; C26F As3
    NOTE As4                                ; C270 As3
    REST                                    ; C271
    L6                                      ; C272
    REST                                    ; C273
    L2                                      ; C274
    NOTE As4                                ; C275 As3
    NOTE As4                                ; C276 As3
    REST                                    ; C277
    L6                                      ; C278
    REST                                    ; C279
    L2                                      ; C27A
    NOTE As4                                ; C27B As3
    NOTE As4                                ; C27C As3
    REST                                    ; C27D
    L6                                      ; C27E
    REST                                    ; C27F
    L2                                      ; C280
    NOTE As4                                ; C281 As3
    NOTE As4                                ; C282 As3
    REST                                    ; C283
    L6                                      ; C284
    REST                                    ; C285
    L2                                      ; C286
    NOTE As4                                ; C287 As3
    NOTE As4                                ; C288 As3
    REST                                    ; C289
    L6                                      ; C28A
    REST                                    ; C28B
    L2                                      ; C28C
    NOTE As4                                ; C28D As3
    NOTE As4                                ; C28E As3
    REST                                    ; C28F
    L6                                      ; C290
    REST                                    ; C291
    L2                                      ; C292
    NOTE As4                                ; C293 As3
    NOTE As4                                ; C294 As3
    REST                                    ; C295
    L6                                      ; C296
    REST                                    ; C297
    L2                                      ; C298
    NOTE As4                                ; C299 As3
    NOTE As4                                ; C29A As3
    REST                                    ; C29B
    L6                                      ; C29C
    NOTE Gs4                                ; C29D Gs3
    L3                                      ; C29E
    NOTE As4                                ; C29F As3
    NOTE C5                                 ; C2A0 C4
    L12                                     ; C2A1
    NOTE Cs5                                ; C2A2 Cs4
    L24                                     ; C2A3
    REST                                    ; C2A4
    L6                                      ; C2A5
    NOTE As4                                ; C2A6 As3
    L3                                      ; C2A7
    NOTE C5                                 ; C2A8 C4
    NOTE D5                                 ; C2A9 D4
    L12                                     ; C2AA
    NOTE Ds5                                ; C2AB Ds4
    L23                                     ; C2AC
    REST                                    ; C2AD
    REST                                    ; C2AE
    REST                                    ; C2AF
    L1                                      ; C2B0
    NOTE Ds5                                ; C2B1 Ds4
    NOTE Cs5                                ; C2B2 Cs4
    NOTE B4                                 ; C2B3 B3
    L36                                     ; C2B4
    REST                                    ; C2B5
    L3                                      ; C2B6
    NOTE As4                                ; C2B7 As3
    NOTE C5                                 ; C2B8 C4
    NOTE Cs5                                ; C2B9 Cs4
    NOTE D5                                 ; C2BA D4
    L45                                     ; C2BB
    REST                                    ; C2BC
    L1                                      ; C2BD
    NOTE Ds5                                ; C2BE Ds4
    NOTE Cs5                                ; C2BF Cs4
    NOTE C5                                 ; C2C0 C4
    L36                                     ; C2C1
    REST                                    ; C2C2
    L3                                      ; C2C3
    NOTE As4                                ; C2C4 As3
    NOTE C5                                 ; C2C5 C4
    NOTE Cs5                                ; C2C6 Cs4
    NOTE D5                                 ; C2C7 D4
    L45                                     ; C2C8
    REST                                    ; C2C9
    L1                                      ; C2CA
    NOTE Ds5                                ; C2CB Ds4
    NOTE Cs5                                ; C2CC Cs4
    NOTE C5                                 ; C2CD C4
    L45                                     ; C2CE
    REST                                    ; C2CF
    REST                                    ; C2D0
    REST                                    ; C2D1
    REST                                    ; C2D2
    REST                                    ; C2D3
    END_SONG                                ; C2D4
Song_07_ch3:
    TEMPO $1A                               ; C2D5
    GATE $FF                                ; C2D7
    VOL $00                                 ; C2D9
    INSTR $04, $10                          ; C2DB
    VIBRATO_5 $07, $00, $1E, $78, $D8       ; C2DE
    L0                                      ; C2E4
    RELTIME $06                             ; C2E5
    INSTR $03, $01                          ; C2E7
    TRANSPOSE $00                           ; C2EA
    L63                                     ; C2EC
    REST                                    ; C2ED
    REST                                    ; C2EE
    REST                                    ; C2EF
    REST                                    ; C2F0
    REST                                    ; C2F1
    REST                                    ; C2F2
    REST                                    ; C2F3
    REST                                    ; C2F4
    REST                                    ; C2F5
    REST                                    ; C2F6
    REST                                    ; C2F7
    REST                                    ; C2F8
    REST                                    ; C2F9
    REST                                    ; C2FA
    REST                                    ; C2FB
    REST                                    ; C2FC
    REST                                    ; C2FD
    END_SONG                                ; C2FE
Song_08:
    .byte $FF,$00,<(Song_08_ch0-Song_08),>(Song_08_ch0-Song_08),$01,<(Song_08_ch1-Song_08),>(Song_08_ch1-Song_08),$02,<(Song_08_ch2-Song_08),>(Song_08_ch2-Song_08),$03,<(Song_08_ch3-Song_08),>(Song_08_ch3-Song_08),$FF; C2FF song 8 header: ch0 +000E, ch1 +006C, ch2 +00CA, ch3 +012E
Song_08_ch0:
    TEMPO $AA                               ; C30D
    GATE $FF                                ; C30F
    VOL $6E                                 ; C311
    INSTR $03, $00                          ; C313
    VIBRATO $07, $00, $1E, $78              ; C316
    TRANSPOSE $00                           ; C31B
    RELTIME $06                             ; C31D
    INSTR $03, $01                          ; C31F
    TRANSPOSE $00                           ; C322
    L1                                      ; C324
    NOTE Ds5                                ; C325
    NOTE Ds5                                ; C326
    NOTE Ds5                                ; C327
    L3                                      ; C328
    NOTE Ds5                                ; C329
    NOTE B4                                 ; C32A
    NOTE Cs5                                ; C32B
    L1                                      ; C32C
    NOTE Ds5                                ; C32D
    REST                                    ; C32E
    NOTE Cs5                                ; C32F
    L9                                      ; C330
    NOTE Ds5                                ; C331
Song_08_loop1:
    L3                                      ; C332
    NOTE As4                                ; C333
    NOTE Gs4                                ; C334
    NOTE As4                                ; C335
    L1                                      ; C336
    NOTE Gs4                                ; C337
    L3                                      ; C338
    NOTE Cs5                                ; C339
    L1                                      ; C33A
    NOTE Cs5                                ; C33B
    L3                                      ; C33C
    NOTE C5                                 ; C33D
    L1                                      ; C33E
    NOTE Cs5                                ; C33F
    L3                                      ; C340
    NOTE C5                                 ; C341
    L1                                      ; C342
    NOTE C5                                 ; C343
    L3                                      ; C344
    NOTE As4                                ; C345
    NOTE Gs4                                ; C346
    NOTE G4                                 ; C347
    L1                                      ; C348
    NOTE Gs4                                ; C349
    L12                                     ; C34A
    NOTE F4                                 ; C34B
    L3                                      ; C34C
    NOTE As4                                ; C34D
    NOTE Gs4                                ; C34E
    NOTE As4                                ; C34F
    L1                                      ; C350
    NOTE Gs4                                ; C351
    L3                                      ; C352
    NOTE Cs5                                ; C353
    L1                                      ; C354
    NOTE Cs5                                ; C355
    L3                                      ; C356
    NOTE C5                                 ; C357
    L1                                      ; C358
    NOTE Cs5                                ; C359
    L3                                      ; C35A
    NOTE C5                                 ; C35B
    L1                                      ; C35C
    NOTE C5                                 ; C35D
    L3                                      ; C35E
    NOTE As4                                ; C35F
    NOTE Gs4                                ; C360
    NOTE G4                                 ; C361
    L1                                      ; C362
    NOTE Gs4                                ; C363
    L12                                     ; C364
    NOTE Ds5                                ; C365
    LOOP_A $99, Song_08_loop1-Song_08       ; C366
    END_SONG                                ; C36A
Song_08_ch1:
    TEMPO $AA                               ; C36B
    GATE $FF                                ; C36D
    VOL $6E                                 ; C36F
    INSTR $03, $00                          ; C371
    VIBRATO $07, $00, $1E, $78              ; C374
    TRANSPOSE $00                           ; C379
    RELTIME $06                             ; C37B
    INSTR $03, $01                          ; C37D
    TRANSPOSE $00                           ; C380
    L1                                      ; C382
    NOTE As4                                ; C383
    NOTE As4                                ; C384
    NOTE As4                                ; C385
    L3                                      ; C386
    NOTE As4                                ; C387
    NOTE Gs4                                ; C388
    NOTE Gs4                                ; C389
    L1                                      ; C38A
    NOTE As4                                ; C38B
    REST                                    ; C38C
    NOTE As4                                ; C38D
    L9                                      ; C38E
    NOTE As4                                ; C38F
Song_08_loop2:
    L3                                      ; C390
    NOTE G4                                 ; C391
    NOTE F4                                 ; C392
    NOTE G4                                 ; C393
    L1                                      ; C394
    NOTE F4                                 ; C395
    L3                                      ; C396
    NOTE Gs4                                ; C397
    L1                                      ; C398
    NOTE Gs4                                ; C399
    L3                                      ; C39A
    NOTE Gs4                                ; C39B
    L1                                      ; C39C
    NOTE Gs4                                ; C39D
    L3                                      ; C39E
    NOTE Gs4                                ; C39F
    L1                                      ; C3A0
    NOTE Gs4                                ; C3A1
    L3                                      ; C3A2
    NOTE G4                                 ; C3A3
    NOTE F4                                 ; C3A4
    NOTE Ds4                                ; C3A5
    L1                                      ; C3A6
    NOTE F4                                 ; C3A7
    L12                                     ; C3A8
    NOTE Cs4                                ; C3A9
    L3                                      ; C3AA
    NOTE G4                                 ; C3AB
    NOTE F4                                 ; C3AC
    NOTE G4                                 ; C3AD
    L1                                      ; C3AE
    NOTE F4                                 ; C3AF
    L3                                      ; C3B0
    NOTE Gs4                                ; C3B1
    L1                                      ; C3B2
    NOTE Gs4                                ; C3B3
    L3                                      ; C3B4
    NOTE Gs4                                ; C3B5
    L1                                      ; C3B6
    NOTE Gs4                                ; C3B7
    L3                                      ; C3B8
    NOTE Gs4                                ; C3B9
    L1                                      ; C3BA
    NOTE Gs4                                ; C3BB
    L3                                      ; C3BC
    NOTE G4                                 ; C3BD
    NOTE F4                                 ; C3BE
    NOTE Ds4                                ; C3BF
    L1                                      ; C3C0
    NOTE F4                                 ; C3C1
    L12                                     ; C3C2
    NOTE Fs4                                ; C3C3
    LOOP_A $99, Song_08_loop2-Song_08       ; C3C4
    END_SONG                                ; C3C8
Song_08_ch2:
    TEMPO $CA                               ; C3C9
    GATE $FF                                ; C3CB
    VOL $6E                                 ; C3CD
    INSTR $03, $00                          ; C3CF
    VIBRATO $07, $00, $1E, $78              ; C3D2
    TRANSPOSE $00                           ; C3D7
    RELTIME $06                             ; C3D9
    INSTR $03, $01                          ; C3DB
    TRANSPOSE $00                           ; C3DE
    L1                                      ; C3E0
    NOTE Gs4                                ; C3E1 Gs3
    NOTE Gs4                                ; C3E2 Gs3
    NOTE Gs4                                ; C3E3 Gs3
    L3                                      ; C3E4
    NOTE Fs4                                ; C3E5 Fs3
    NOTE Gs4                                ; C3E6 Gs3
    NOTE Gs4                                ; C3E7 Gs3
    L1                                      ; C3E8
    NOTE Ds4                                ; C3E9 Ds3
    REST                                    ; C3EA
    NOTE Ds4                                ; C3EB Ds3
    L9                                      ; C3EC
    NOTE Ds4                                ; C3ED Ds3
Song_08_loop3:
    L2                                      ; C3EE
    NOTE Ds4                                ; C3EF Ds3
    L1                                      ; C3F0
    NOTE Ds5                                ; C3F1 Ds4
    L1                                      ; C3F2
    NOTE Ds4                                ; C3F3 Ds3
    L1                                      ; C3F4
    NOTE Ds5                                ; C3F5 Ds4
    L2                                      ; C3F6
    NOTE Ds4                                ; C3F7 Ds3
    L1                                      ; C3F8
    NOTE Ds5                                ; C3F9 Ds4
    L1                                      ; C3FA
    NOTE Ds4                                ; C3FB Ds3
    L4                                      ; C3FC
    NOTE Cs4                                ; C3FD Cs3
    L1                                      ; C3FE
    NOTE Cs5                                ; C3FF Cs4
    L2                                      ; C400
    NOTE Ds4                                ; C401 Ds3
    L1                                      ; C402
    NOTE Ds5                                ; C403 Ds4
    L1                                      ; C404
    NOTE F4                                 ; C405 F3
    L1                                      ; C406
    NOTE F5                                 ; C407 F4
    L2                                      ; C408
    NOTE Cs4                                ; C409 Cs3
    L1                                      ; C40A
    NOTE Cs5                                ; C40B Cs4
    L1                                      ; C40C
    NOTE Ds4                                ; C40D Ds3
    L1                                      ; C40E
    NOTE Ds5                                ; C40F Ds4
    L2                                      ; C410
    NOTE Ds4                                ; C411 Ds3
    L1                                      ; C412
    NOTE Ds5                                ; C413 Ds4
    L1                                      ; C414
    NOTE Ds4                                ; C415 Ds3
    L1                                      ; C416
    NOTE Ds5                                ; C417 Ds4
    L2                                      ; C418
    NOTE Ds4                                ; C419 Ds3
    L4                                      ; C41A
    NOTE As3                                ; C41B As2
    L1                                      ; C41C
    NOTE As4                                ; C41D As3
    L2                                      ; C41E
    NOTE C4                                 ; C41F C3
    L1                                      ; C420
    NOTE C5                                 ; C421 C4
    L2                                      ; C422
    NOTE Cs4                                ; C423 Cs3
    L1                                      ; C424
    NOTE Cs5                                ; C425 Cs4
    L2                                      ; C426
    NOTE F4                                 ; C427 F3
    LOOP_A $99, Song_08_loop3-Song_08       ; C428
    END_SONG                                ; C42C
Song_08_ch3:
    TEMPO $BA                               ; C42D
    GATE $FF                                ; C42F
    VOL $00                                 ; C431
    INSTR $03, $00                          ; C433
    VIBRATO_5 $07, $00, $1E, $78, $D8       ; C436
    L0                                      ; C43C
    RELTIME $06                             ; C43D
    INSTR $03, $01                          ; C43F
    TRANSPOSE $00                           ; C442
    DRUM 0                                  ; C444
    REST                                    ; C445
    REST                                    ; C446
    REST                                    ; C447
    REST                                    ; C448
    END_SONG                                ; C449
Song_02:
    .byte $FF,$00,<(Song_02_ch0-Song_02),>(Song_02_ch0-Song_02),$01,<(Song_02_ch1-Song_02),>(Song_02_ch1-Song_02),$02,<(Song_02_ch2-Song_02),>(Song_02_ch2-Song_02),$03,<(Song_02_ch3-Song_02),>(Song_02_ch3-Song_02),$FF; C44A song 2 header: ch0 +000E, ch1 +009E, ch2 +00DB, ch3 +00F6
Song_02_ch0:
    TEMPO $70                               ; C458
    GATE $FF                                ; C45A
    VOL $6E                                 ; C45C
    INSTR $03, $00                          ; C45E
    VIBRATO $07, $00, $1E, $78              ; C461
    TRANSPOSE $00                           ; C466
    RELTIME $06                             ; C468
    INSTR $03, $01                          ; C46A
    TRANSPOSE $00                           ; C46D
    L1                                      ; C46F
    NOTE C3                                 ; C470
    NOTE Ds4                                ; C471
    NOTE C3                                 ; C472
    NOTE F4                                 ; C473
    REST                                    ; C474
    NOTE F3                                 ; C475
    NOTE F3                                 ; C476
    L6                                      ; C477
    REST                                    ; C478
    L1                                      ; C479
    NOTE Gs4                                ; C47A
    REST                                    ; C47B
    L5                                      ; C47C
    NOTE F5                                 ; C47D
    L1                                      ; C47E
    NOTE C3                                 ; C47F
    NOTE Ds4                                ; C480
    NOTE C3                                 ; C481
    NOTE Fs4                                ; C482
    NOTE F4                                 ; C483
    NOTE Ds4                                ; C484
    NOTE Fs4                                ; C485
    NOTE F4                                 ; C486
    REST                                    ; C487
    NOTE F3                                 ; C488
    NOTE F3                                 ; C489
    L6                                      ; C48A
    REST                                    ; C48B
    L1                                      ; C48C
    NOTE As3                                ; C48D
    REST                                    ; C48E
    L5                                      ; C48F
    NOTE Fs5                                ; C490
    L1                                      ; C491
    NOTE C3                                 ; C492
    NOTE Ds4                                ; C493
    NOTE C3                                 ; C494
    NOTE F4                                 ; C495
    REST                                    ; C496
    NOTE F3                                 ; C497
    NOTE F3                                 ; C498
    L6                                      ; C499
    REST                                    ; C49A
    L1                                      ; C49B
    NOTE Gs4                                ; C49C
    REST                                    ; C49D
    L5                                      ; C49E
    NOTE Fs5                                ; C49F
    L1                                      ; C4A0
    NOTE Ds3                                ; C4A1
    REST                                    ; C4A2
    NOTE Ds3                                ; C4A3
    NOTE Ds3                                ; C4A4
    L7                                      ; C4A5
    REST                                    ; C4A6
    L1                                      ; C4A7
    NOTE Ds3                                ; C4A8
    NOTE Ds3                                ; C4A9
    REST                                    ; C4AA
    NOTE Ds3                                ; C4AB
    NOTE Ds3                                ; C4AC
    REST                                    ; C4AD
    REST                                    ; C4AE
    NOTE Ds3                                ; C4AF
    NOTE Ds3                                ; C4B0
    REST                                    ; C4B1
    REST                                    ; C4B2
    NOTE Ds3                                ; C4B3
    NOTE Ds3                                ; C4B4
    REST                                    ; C4B5
    REST                                    ; C4B6
    NOTE Ds3                                ; C4B7
    NOTE Ds3                                ; C4B8
    REST                                    ; C4B9
    REST                                    ; C4BA
    NOTE Ds3                                ; C4BB
    NOTE Ds3                                ; C4BC
    REST                                    ; C4BD
    REST                                    ; C4BE
    NOTE Ds3                                ; C4BF
    NOTE Ds3                                ; C4C0
    REST                                    ; C4C1
    REST                                    ; C4C2
    REST                                    ; C4C3
    NOTE Ds3                                ; C4C4
    NOTE Ds3                                ; C4C5
    L10                                     ; C4C6
    REST                                    ; C4C7
    L1                                      ; C4C8
    NOTE Ds3                                ; C4C9
    NOTE Ds3                                ; C4CA
    REST                                    ; C4CB
    NOTE Ds3                                ; C4CC
    NOTE Ds3                                ; C4CD
    REST                                    ; C4CE
    REST                                    ; C4CF
    REST                                    ; C4D0
    NOTE Ds3                                ; C4D1
    NOTE Ds3                                ; C4D2
    REST                                    ; C4D3
    REST                                    ; C4D4
    REST                                    ; C4D5
    NOTE Ds3                                ; C4D6
    NOTE Ds3                                ; C4D7
    REST                                    ; C4D8
    REST                                    ; C4D9
    NOTE Ds3                                ; C4DA
    NOTE Ds3                                ; C4DB
    REST                                    ; C4DC
    REST                                    ; C4DD
    NOTE Ds3                                ; C4DE
    NOTE Ds3                                ; C4DF
    REST                                    ; C4E0
    REST                                    ; C4E1
    NOTE Ds3                                ; C4E2
    NOTE F3                                 ; C4E3
    REST                                    ; C4E4
    REST                                    ; C4E5
    REST                                    ; C4E6
    END_SONG                                ; C4E7
Song_02_ch1:
    TEMPO $70                               ; C4E8
    GATE $FF                                ; C4EA
    VOL $07                                 ; C4EC
    INSTR $03, $00                          ; C4EE
    VIBRATO $07, $00, $1E, $78              ; C4F1
    TRANSPOSE $00                           ; C4F6
    RELTIME $06                             ; C4F8
    INSTR $03, $01                          ; C4FA
    TRANSPOSE $00                           ; C4FD
    L12                                     ; C4FF
    REST                                    ; C500
    L1                                      ; C501
    NOTE F4                                 ; C502
    REST                                    ; C503
    NOTE Ds5                                ; C504
    L21                                     ; C505
    REST                                    ; C506
    L1                                      ; C507
    NOTE Ds4                                ; C508
    REST                                    ; C509
    NOTE C4                                 ; C50A
    L17                                     ; C50B
    REST                                    ; C50C
    L1                                      ; C50D
    NOTE Ds4                                ; C50E
    REST                                    ; C50F
    NOTE Cs5                                ; C510
    L5                                      ; C511
    REST                                    ; C512
    L4                                      ; C513
    NOTE Ds5                                ; C514
    NOTE F5                                 ; C515
    NOTE Fs5                                ; C516
    NOTE F6                                 ; C517
    NOTE Ds6                                ; C518
    NOTE D6                                 ; C519
    L19                                     ; C51A
    REST                                    ; C51B
    L4                                      ; C51C
    NOTE Fs5                                ; C51D
    NOTE Gs5                                ; C51E
    NOTE A5                                 ; C51F
    NOTE Gs6                                ; C520
    NOTE D6                                 ; C521
    L20                                     ; C522
    NOTE C7                                 ; C523
    END_SONG                                ; C524
Song_02_ch2:
    TEMPO $30                               ; C525
    GATE $FF                                ; C527
    VOL $00                                 ; C529
    VIBRATO $07, $00, $1E, $78              ; C52B
    TRANSPOSE $00                           ; C530
    RELTIME $06                             ; C532
    REST                                    ; C534
    REST                                    ; C535
    REST                                    ; C536
    REST                                    ; C537
    REST                                    ; C538
    REST                                    ; C539
    REST                                    ; C53A
    REST                                    ; C53B
    REST                                    ; C53C
    REST                                    ; C53D
    REST                                    ; C53E
    END_SONG                                ; C53F
Song_02_ch3:
    TEMPO $70                               ; C540
    GATE $FF                                ; C542
    VOL $6E                                 ; C544
    INSTR $45, $00                          ; C546
    TRANSPOSE $00                           ; C549
    RELTIME $06                             ; C54B
Song_02_loop1:
    L1                                      ; C54D
    DRUM 7                                  ; C54E
    DRUM 5                                  ; C54F
    LOOP_A $21, Song_02_loop1-Song_02       ; C550
    DRUM 9                                  ; C554
    DRUM 9                                  ; C555
    DRUM 7                                  ; C556
Song_02_loop2:
    DRUM 9                                  ; C557
    DRUM 9                                  ; C558
    DRUM 9                                  ; C559
    DRUM 7                                  ; C55A
    LOOP_B $12, Song_02_loop2-Song_02       ; C55B
    DRUM 9                                  ; C55F
    DRUM 7                                  ; C560
    DRUM 10                                 ; C561
    END_SONG                                ; C562
Song_17:
    .byte $FF,$00,<(Song_17_ch0-Song_17),>(Song_17_ch0-Song_17),$01,<(Song_17_ch1-Song_17),>(Song_17_ch1-Song_17),$02,<(Song_17_ch2-Song_17),>(Song_17_ch2-Song_17),$03,<(Song_17_ch3-Song_17),>(Song_17_ch3-Song_17),$FF; C563 song 23 header: ch0 +000E, ch1 +0059, ch2 +00AC, ch3 +0107
Song_17_ch0:
    TEMPO $60                               ; C571
    GATE $FF                                ; C573
    VOL $6D                                 ; C575
    INSTR $03, $00                          ; C577
    VIBRATO $07, $00, $1E, $78              ; C57A
    TRANSPOSE $00                           ; C57F
    RELTIME $06                             ; C581
    INSTR $03, $01                          ; C583
    TRANSPOSE $0C                           ; C586
    L8                                      ; C588
    L1                                      ; C589
    NOTE Cs5                                ; C58A Cs6
    NOTE F5                                 ; C58B F6
    L6                                      ; C58C
    NOTE Ds5                                ; C58D Ds6
    L1                                      ; C58E
    NOTE Gs4                                ; C58F Gs5
    NOTE A4                                 ; C590 A5
    L6                                      ; C591
    NOTE As4                                ; C592 As5
    L1                                      ; C593
    NOTE F4                                 ; C594 F5
    NOTE Gs4                                ; C595 Gs5
    L3                                      ; C596
    NOTE As4                                ; C597 As5
    L1                                      ; C598
    NOTE As4                                ; C599 As5
    NOTE Gs4                                ; C59A Gs5
    NOTE As4                                ; C59B As5
    L2                                      ; C59C
    NOTE Cs5                                ; C59D Cs6
    NOTE Ds5                                ; C59E Ds6
    L4                                      ; C59F
    NOTE As4                                ; C5A0 As5
    L1                                      ; C5A1
    NOTE As4                                ; C5A2 As5
    NOTE Cs5                                ; C5A3 Cs6
    NOTE C5                                 ; C5A4 C6
    L4                                      ; C5A5
    NOTE B4                                 ; C5A6 B5
    L1                                      ; C5A7
    REST                                    ; C5A8
    NOTE Fs4                                ; C5A9 Fs5
    NOTE G4                                 ; C5AA G5
    L6                                      ; C5AB
    NOTE Gs4                                ; C5AC Gs5
    L1                                      ; C5AD
    NOTE Gs4                                ; C5AE Gs5
    NOTE As4                                ; C5AF As5
    L2                                      ; C5B0
    NOTE B4                                 ; C5B1 B5
    L1                                      ; C5B2
    NOTE As4                                ; C5B3 As5
    NOTE B4                                 ; C5B4 B5
    NOTE Cs5                                ; C5B5 Cs6
    NOTE Ds5                                ; C5B6 Ds6
    L2                                      ; C5B7
    NOTE Fs5                                ; C5B8 Fs6
    L6                                      ; C5B9
    NOTE F5                                 ; C5BA F6
    END_SONG                                ; C5BB
Song_17_ch1:
    TEMPO $60                               ; C5BC
    GATE $FF                                ; C5BE
    VOL $6D                                 ; C5C0
    INSTR $03, $00                          ; C5C2
    VIBRATO $07, $00, $1E, $78              ; C5C5
    TRANSPOSE $00                           ; C5CA
    RELTIME $06                             ; C5CC
    INSTR $03, $01                          ; C5CE
    TRANSPOSE $0C                           ; C5D1
    L8                                      ; C5D3
    L1                                      ; C5D4
    REST                                    ; C5D5
    L2                                      ; C5D6
    NOTE G4                                 ; C5D7 G5
    L1                                      ; C5D8
    NOTE Gs4                                ; C5D9 Gs5
    REST                                    ; C5DA
    L3                                      ; C5DB
    NOTE Gs4                                ; C5DC Gs5
    L2                                      ; C5DD
    NOTE Gs4                                ; C5DE Gs5
    NOTE G4                                 ; C5DF G5
    NOTE G4                                 ; C5E0 G5
    L1                                      ; C5E1
    NOTE G4                                 ; C5E2 G5
    L2                                      ; C5E3
    REST                                    ; C5E4
    NOTE G4                                 ; C5E5 G5
    L1                                      ; C5E6
    NOTE Gs4                                ; C5E7 Gs5
    REST                                    ; C5E8
    L3                                      ; C5E9
    NOTE Gs4                                ; C5EA Gs5
    L2                                      ; C5EB
    NOTE Gs4                                ; C5EC Gs5
    NOTE G4                                 ; C5ED G5
    NOTE G4                                 ; C5EE G5
    L1                                      ; C5EF
    NOTE G4                                 ; C5F0 G5
    L2                                      ; C5F1
    REST                                    ; C5F2
    NOTE G4                                 ; C5F3
    L1                                      ; C5F4
    NOTE Fs4                                ; C5F5
    REST                                    ; C5F6
    L3                                      ; C5F7
    NOTE Fs4                                ; C5F8
    L2                                      ; C5F9
    NOTE Fs4                                ; C5FA
    NOTE F4                                 ; C5FB
    NOTE F4                                 ; C5FC
    L1                                      ; C5FD
    NOTE F4                                 ; C5FE
    L2                                      ; C5FF
    REST                                    ; C600
    NOTE F4                                 ; C601
    L1                                      ; C602
    NOTE Fs4                                ; C603
    REST                                    ; C604
    L3                                      ; C605
    NOTE Fs4                                ; C606
    L2                                      ; C607
    NOTE Fs4                                ; C608
    NOTE F4                                 ; C609
    NOTE F4                                 ; C60A
    L1                                      ; C60B
    NOTE F4                                 ; C60C
    REST                                    ; C60D
    END_SONG                                ; C60E
Song_17_ch2:
    TEMPO $60                               ; C60F
    GATE $FF                                ; C611
    VOL $6D                                 ; C613
    INSTR $03, $00                          ; C615
    VIBRATO $07, $00, $1E, $78              ; C618
    TRANSPOSE $00                           ; C61D
    RELTIME $06                             ; C61F
    INSTR $03, $01                          ; C621
    TRANSPOSE $0C                           ; C624
    L8                                      ; C626
    L2                                      ; C627
    NOTE Ds4                                ; C628
    L1                                      ; C629
    NOTE Ds4                                ; C62A
    L3                                      ; C62B
    NOTE As3                                ; C62C
    L1                                      ; C62D
    NOTE As3                                ; C62E
    L3                                      ; C62F
    NOTE As3                                ; C630
    L1                                      ; C631
    NOTE As3                                ; C632
    L3                                      ; C633
    NOTE Ds4                                ; C634
    L2                                      ; C635
    NOTE Ds4                                ; C636
    L1                                      ; C637
    NOTE G3                                 ; C638
    NOTE Gs3                                ; C639
    NOTE A3                                 ; C63A
    L3                                      ; C63B
    NOTE As3                                ; C63C
    L1                                      ; C63D
    NOTE As3                                ; C63E
    L3                                      ; C63F
    NOTE As3                                ; C640
    L1                                      ; C641
    NOTE As3                                ; C642
    L3                                      ; C643
    NOTE Ds4                                ; C644
    L1                                      ; C645
    NOTE Ds4                                ; C646
    L2                                      ; C647
    NOTE Ds4                                ; C648
    L1                                      ; C649
    NOTE As3                                ; C64A
    NOTE A3                                 ; C64B
    L3                                      ; C64C
    NOTE Gs3                                ; C64D
    L1                                      ; C64E
    NOTE Gs3                                ; C64F
    L3                                      ; C650
    NOTE Gs3                                ; C651
    L1                                      ; C652
    NOTE Gs3                                ; C653
    L3                                      ; C654
    NOTE Cs4                                ; C655
    L2                                      ; C656
    NOTE Cs4                                ; C657
    L1                                      ; C658
    NOTE F3                                 ; C659
    NOTE Fs3                                ; C65A
    NOTE G3                                 ; C65B
    L3                                      ; C65C
    NOTE Gs3                                ; C65D
    L1                                      ; C65E
    NOTE Gs3                                ; C65F
    L3                                      ; C660
    NOTE Gs3                                ; C661
    L1                                      ; C662
    NOTE Gs3                                ; C663
    L3                                      ; C664
    NOTE Cs4                                ; C665
    L1                                      ; C666
    NOTE Cs4                                ; C667
    NOTE Cs4                                ; C668
    END_SONG                                ; C669
Song_17_ch3:
    TEMPO $60                               ; C66A
    GATE $FF                                ; C66C
    VOL $6D                                 ; C66E
    INSTR $03, $00                          ; C670
    RELTIME $06                             ; C673
    INSTR $03, $01                          ; C675
    TRANSPOSE $0C                           ; C678
    L8                                      ; C67A
    L63                                     ; C67B
    REST                                    ; C67C
    REST                                    ; C67D
    END_SONG                                ; C67E
    .byte $00,$00,$00,$00,$00,$00,$A9,$00,$A9,$00                   ; C67F
StreamColumnRight:
    jsr  SaveWorldBank                    ; C689
    lda  zp_ppuctrl                 ; C68C
    and  #$01                       ; C68E
    bne  @skip                      ; C690
    lda  #$24                       ; C692
    bne  @skip2                     ; C694
@skip:
    lda  #$20                       ; C696
@skip2:
    sta  $07                        ; C698
    ldx  zp_map_screen              ; C69A
    inx                             ; C69C
    txa                             ; C69D
    asl  a                          ; C69E
    tax                             ; C69F
    lda  $0780,x                    ; C6A0
    sta  $02                        ; C6A3
    inx                             ; C6A5
    lda  $0780,x                    ; C6A6
    sta  $03                        ; C6A9
    jsr  ScreenRight                    ; C6AB
    lda  zp_scroll_x                ; C6AE
    lsr  a                          ; C6B0
    lsr  a                          ; C6B1
    lsr  a                          ; C6B2
    tay                             ; C6B3
    clc                             ; C6B4
    adc  $02                        ; C6B5
    sta  $02                        ; C6B7
    pha                             ; C6B9
    lda  $03                        ; C6BA
    adc  #$00                       ; C6BC
    sta  $03                        ; C6BE
    pha                             ; C6C0
    ldx  #$01                       ; C6C1
    lda  #$9E                       ; C6C3
    sta  vram_queue,x               ; C6C5
    inx                             ; C6C8
    lda  $07                        ; C6C9
    sta  vram_queue,x               ; C6CB
    inx                             ; C6CE
    tya                             ; C6CF
    pha                             ; C6D0
    sta  vram_queue,x               ; C6D1
    ldy  #$00                       ; C6D4
    lda  #$1E                       ; C6D6
    sta  $06                        ; C6D8
@loop:
    inx                             ; C6DA
    jsr  FarRead_02                 ; C6DB
    sta  vram_queue,x               ; C6DE
    clc                             ; C6E1
    lda  $02                        ; C6E2
    adc  #$20                       ; C6E4
    sta  $02                        ; C6E6
    lda  $03                        ; C6E8
    adc  #$00                       ; C6EA
    sta  $03                        ; C6EC
    dec  $06                        ; C6EE
    bne  @loop                      ; C6F0
    inx                             ; C6F2
    lda  #$9E                       ; C6F3
    sta  vram_queue,x               ; C6F5
    inx                             ; C6F8
    lda  $07                        ; C6F9
    sta  vram_queue,x               ; C6FB
    inx                             ; C6FE
    pla                             ; C6FF
    tay                             ; C700
    iny                             ; C701
    tya                             ; C702
    sta  vram_queue,x               ; C703
    pla                             ; C706
    sta  $03                        ; C707
    pla                             ; C709
    sta  $02                        ; C70A
    ldy  #$01                       ; C70C
    lda  #$1E                       ; C70E
    sta  $06                        ; C710
@loop2:
    inx                             ; C712
    jsr  FarRead_02                 ; C713
    sta  vram_queue,x               ; C716
    clc                             ; C719
    lda  $02                        ; C71A
    adc  #$20                       ; C71C
    sta  $02                        ; C71E
    lda  $03                        ; C720
    adc  #$00                       ; C722
    sta  $03                        ; C724
    dec  $06                        ; C726
    bne  @loop2                     ; C728
    jsr  RestoreWorldBank                    ; C72A
    ldx  zp_map_screen              ; C72D
    inx                             ; C72F
    txa                             ; C730
    clc                             ; C731
    adc  $00                        ; C732
    tax                             ; C734
    txa                             ; C735
    asl  a                          ; C736
    tax                             ; C737
    lda  $0780,x                    ; C738
    sta  $02                        ; C73B
    inx                             ; C73D
    lda  $0780,x                    ; C73E
    sta  $03                        ; C741
    jsr  ScreenDownRightBank                    ; C743
    lda  zp_scroll_y                ; C746
    bne  @skip3                     ; C748
    jmp  @skip4                     ; C74A

@skip3:
    lda  zp_scroll_y                ; C74D
    lsr  a                          ; C74F
    lsr  a                          ; C750
    lsr  a                          ; C751
    sta  $08                        ; C752
    lda  zp_scroll_x                ; C754
    lsr  a                          ; C756
    lsr  a                          ; C757
    lsr  a                          ; C758
    clc                             ; C759
    adc  $02                        ; C75A
    sta  $02                        ; C75C
    pha                             ; C75E
    lda  $03                        ; C75F
    adc  #$00                       ; C761
    sta  $03                        ; C763
    pha                             ; C765
    ldx  #$03                       ; C766
    ldy  #$00                       ; C768
    lda  $08                        ; C76A
    sta  $06                        ; C76C
@loop3:
    inx                             ; C76E
    jsr  FarRead_02                 ; C76F
    sta  vram_queue,x               ; C772
    clc                             ; C775
    lda  $02                        ; C776
    adc  #$20                       ; C778
    sta  $02                        ; C77A
    lda  $03                        ; C77C
    adc  #$00                       ; C77E
    sta  $03                        ; C780
    dec  $06                        ; C782
    bne  @loop3                     ; C784
    ldx  #$24                       ; C786
    pla                             ; C788
    sta  $03                        ; C789
    pla                             ; C78B
    sta  $02                        ; C78C
    ldy  #$01                       ; C78E
    lda  $08                        ; C790
    sta  $06                        ; C792
@loop4:
    inx                             ; C794
    jsr  FarRead_02                 ; C795
    sta  vram_queue,x               ; C798
    clc                             ; C79B
    lda  $02                        ; C79C
    adc  #$20                       ; C79E
    sta  $02                        ; C7A0
    lda  $03                        ; C7A2
    adc  #$00                       ; C7A4
    sta  $03                        ; C7A6
    dec  $06                        ; C7A8
    bne  @loop4                     ; C7AA
@skip4:
    jsr  RestoreWorldBank                    ; C7AC
    lda  zp_ppuctrl                 ; C7AF
    and  #$01                       ; C7B1
    bne  @skip5                     ; C7B3
    lda  #$27                       ; C7B5
    bne  @skip6                     ; C7B7
@skip5:
    lda  #$23                       ; C7B9
@skip6:
    sta  $07                        ; C7BB
    lda  zp_map_screen              ; C7BD
    clc                             ; C7BF
    adc  #$01                       ; C7C0
    asl  a                          ; C7C2
    tax                             ; C7C3
    lda  $07A8,x                    ; C7C4
    sta  $02                        ; C7C7
    inx                             ; C7C9
    lda  $07A8,x                    ; C7CA
    sta  $03                        ; C7CD
    jsr  ScreenRightBoth                    ; C7CF
    lda  zp_scroll_x                ; C7D2
    lsr  a                          ; C7D4
    lsr  a                          ; C7D5
    lsr  a                          ; C7D6
    lsr  a                          ; C7D7
    lsr  a                          ; C7D8
    sta  $08                        ; C7D9
    ldx  #$43                       ; C7DB
    lda  #$C1                       ; C7DD
    sta  vram_queue,x               ; C7DF
    lda  $07                        ; C7E2
    inx                             ; C7E4
    sta  vram_queue,x               ; C7E5
    lda  #$C0                       ; C7E8
    clc                             ; C7EA
    adc  $08                        ; C7EB
    sta  $09                        ; C7ED
    inx                             ; C7EF
    sta  vram_queue,x               ; C7F0
    lda  $09                        ; C7F3
    clc                             ; C7F5
    adc  #$08                       ; C7F6
    sta  $09                        ; C7F8
    lda  $08                        ; C7FA
    tay                             ; C7FC
    jsr  FarRead_02                 ; C7FD
    inx                             ; C800
    sta  vram_queue,x               ; C801
    lda  $02                        ; C804
    clc                             ; C806
    adc  #$08                       ; C807
    sta  $02                        ; C809
    lda  $03                        ; C80B
    adc  #$00                       ; C80D
    sta  $03                        ; C80F
    lda  #$07                       ; C811
    sta  $0A                        ; C813
@loop5:
    lda  $07                        ; C815
    inx                             ; C817
    sta  vram_queue,x               ; C818
    inx                             ; C81B
    lda  $09                        ; C81C
    sta  vram_queue,x               ; C81E
    inx                             ; C821
    jsr  FarRead_02                 ; C822
    sta  vram_queue,x               ; C825
    lda  $02                        ; C828
    clc                             ; C82A
    adc  #$08                       ; C82B
    sta  $02                        ; C82D
    lda  $03                        ; C82F
    adc  #$00                       ; C831
    sta  $03                        ; C833
    lda  $09                        ; C835
    clc                             ; C837
    adc  #$08                       ; C838
    sta  $09                        ; C83A
    dec  $0A                        ; C83C
    bne  @loop5                     ; C83E
    lda  zp_map_screen              ; C840
    clc                             ; C842
    adc  #$01                       ; C843
    asl  a                          ; C845
    tax                             ; C846
    lda  $07A8,x                    ; C847
    sta  $02                        ; C84A
    inx                             ; C84C
    lda  $07A8,x                    ; C84D
    sta  $03                        ; C850
    lda  zp_map_screen              ; C852
    clc                             ; C854
    adc  #$01                       ; C855
    adc  $00                        ; C857
    asl  a                          ; C859
    tax                             ; C85A
    lda  $07A8,x                    ; C85B
    sta  $04                        ; C85E
    inx                             ; C860
    lda  $07A8,x                    ; C861
    sta  $05                        ; C864
    jsr  ScreenRightBoth                    ; C866
    lda  zp_scroll_y                ; C869
    lsr  a                          ; C86B
    lsr  a                          ; C86C
    lsr  a                          ; C86D
    lsr  a                          ; C86E
    lsr  a                          ; C86F
    sta  $07                        ; C870
    bcc  @skip7                     ; C872
    lda  #$FF                       ; C874
    bne  @skip8                     ; C876
@skip7:
    lda  #$00                       ; C878
@skip8:
    sta  $11                        ; C87A
    ldx  #$46                       ; C87C
    lda  zp_scroll_y                ; C87E
    beq  @skip10                    ; C880
    cmp  #$10                       ; C882
    bne  @skip9                     ; C884
    jsr  FarRead_02                 ; C886
    and  #$F0                       ; C889
    sta  $0A                        ; C88B
    jsr  $0110                      ; C88D
    and  #$0F                       ; C890
    ora  $0A                        ; C892
    sta  vram_queue,x               ; C894
    jmp  @skip10                    ; C897

@skip9:
    jsr  $0110                      ; C89A
    sta  vram_queue,x               ; C89D
    inx                             ; C8A0
    inx                             ; C8A1
    inx                             ; C8A2
    lda  $02                        ; C8A3
    clc                             ; C8A5
    adc  #$08                       ; C8A6
    sta  $02                        ; C8A8
    lda  $03                        ; C8AA
    adc  #$00                       ; C8AC
    sta  $03                        ; C8AE
    lda  $04                        ; C8B0
    clc                             ; C8B2
    adc  #$08                       ; C8B3
    sta  $04                        ; C8B5
    lda  $05                        ; C8B7
    adc  #$00                       ; C8B9
    sta  $05                        ; C8BB
    dec  $07                        ; C8BD
    bne  @skip9                     ; C8BF
    lda  $11                        ; C8C1
    beq  @skip10                    ; C8C3
    jsr  FarRead_02                 ; C8C5
    and  #$F0                       ; C8C8
    sta  $0A                        ; C8CA
    jsr  $0110                      ; C8CC
    and  #$0F                       ; C8CF
    ora  $0A                        ; C8D1
    sta  vram_queue,x               ; C8D3
@skip10:
    lda  #$03                       ; C8D6
    sta  vram_queue                 ; C8D8
    lda  #$FF                       ; C8DB
    sta  zp_vram_queue_on           ; C8DD
    jsr  RestoreWorldBank                    ; C8DF
    rts                             ; C8E2

StreamColumnLeft:
    jsr  SaveWorldBank                    ; C8E3
    lda  zp_scroll_x                ; C8E6
    bne  @skip                      ; C8E8
    jmp  StreamColumnLeft_Skip                      ; C8EA

@skip:
    lda  zp_ppuctrl                 ; C8ED
    and  #$01                       ; C8EF
    bne  @skip2                     ; C8F1
    lda  #$20                       ; C8F3
    bne  @skip3                     ; C8F5
@skip2:
    lda  #$24                       ; C8F7
@skip3:
    sta  $07                        ; C8F9
    ldx  zp_map_screen              ; C8FB
    txa                             ; C8FD
    asl  a                          ; C8FE
    tax                             ; C8FF
    lda  $0780,x                    ; C900
    sta  $02                        ; C903
    inx                             ; C905
    lda  $0780,x                    ; C906
StreamColumnLeft_C909:
    sta  $03                        ; C909
    jsr  ScreenBankCur                    ; C90B
    lda  zp_scroll_x                ; C90E
    lsr  a                          ; C910
    lsr  a                          ; C911
    lsr  a                          ; C912
    sec                             ; C913
    sbc  #$02                       ; C914
    tay                             ; C916
    clc                             ; C917
    adc  $02                        ; C918
    sta  $02                        ; C91A
    pha                             ; C91C
    lda  $03                        ; C91D
    adc  #$00                       ; C91F
    sta  $03                        ; C921
    pha                             ; C923
    ldx  #$01                       ; C924
    lda  #$9E                       ; C926
    sta  vram_queue,x               ; C928
    inx                             ; C92B
    lda  $07                        ; C92C
    sta  vram_queue,x               ; C92E
    inx                             ; C931
    tya                             ; C932
    pha                             ; C933
    sta  vram_queue,x               ; C934
    ldy  #$00                       ; C937
    lda  #$1E                       ; C939
    sta  $06                        ; C93B
@loop:
    inx                             ; C93D
    jsr  FarRead_02                 ; C93E
    sta  vram_queue,x               ; C941
    clc                             ; C944
    lda  $02                        ; C945
    adc  #$20                       ; C947
    sta  $02                        ; C949
    lda  $03                        ; C94B
    adc  #$00                       ; C94D
    sta  $03                        ; C94F
    dec  $06                        ; C951
    bne  @loop                      ; C953
    inx                             ; C955
    lda  #$9E                       ; C956
    sta  vram_queue,x               ; C958
    inx                             ; C95B
    lda  $07                        ; C95C
    sta  vram_queue,x               ; C95E
    inx                             ; C961
    pla                             ; C962
    tay                             ; C963
    iny                             ; C964
StreamColumnLeft_C965:
    tya                             ; C965
    sta  vram_queue,x               ; C966
    pla                             ; C969
    sta  $03                        ; C96A
    pla                             ; C96C
    sta  $02                        ; C96D
    ldy  #$01                       ; C96F
    lda  #$1E                       ; C971
    sta  $06                        ; C973
@loop:
    inx                             ; C975
    jsr  FarRead_02                 ; C976
    sta  vram_queue,x               ; C979
    clc                             ; C97C
    lda  $02                        ; C97D
    adc  #$20                       ; C97F
    sta  $02                        ; C981
    lda  $03                        ; C983
    adc  #$00                       ; C985
    sta  $03                        ; C987
    dec  $06                        ; C989
    bne  @loop                      ; C98B
    jsr  RestoreWorldBank                    ; C98D
    lda  zp_map_screen              ; C990
    clc                             ; C992
    adc  $00                        ; C993
    tax                             ; C995
    txa                             ; C996
    asl  a                          ; C997
    tax                             ; C998
    lda  $0780,x                    ; C999
    sta  $02                        ; C99C
    inx                             ; C99E
    lda  $0780,x                    ; C99F
    sta  $03                        ; C9A2
    jsr  ScreenDownBank                    ; C9A4
    lda  zp_scroll_y                ; C9A7
    bne  @skip                      ; C9A9
    jmp  @skip2                     ; C9AB

@skip:
    lda  zp_scroll_y                ; C9AE
    lsr  a                          ; C9B0
    lsr  a                          ; C9B1
    lsr  a                          ; C9B2
    sta  $08                        ; C9B3
    lda  zp_scroll_x                ; C9B5
    lsr  a                          ; C9B7
    lsr  a                          ; C9B8
    lsr  a                          ; C9B9
    sec                             ; C9BA
    sbc  #$02                       ; C9BB
    clc                             ; C9BD
    adc  $02                        ; C9BE
    sta  $02                        ; C9C0
    pha                             ; C9C2
    lda  $03                        ; C9C3
    adc  #$00                       ; C9C5
    sta  $03                        ; C9C7
    pha                             ; C9C9
    ldx  #$03                       ; C9CA
    ldy  #$00                       ; C9CC
    lda  $08                        ; C9CE
    sta  $06                        ; C9D0
@loop2:
    inx                             ; C9D2
    jsr  FarRead_02                 ; C9D3
    sta  vram_queue,x               ; C9D6
    clc                             ; C9D9
    lda  $02                        ; C9DA
    adc  #$20                       ; C9DC
    sta  $02                        ; C9DE
    lda  $03                        ; C9E0
    adc  #$00                       ; C9E2
    sta  $03                        ; C9E4
    dec  $06                        ; C9E6
    bne  @loop2                     ; C9E8
    ldx  #$24                       ; C9EA
    pla                             ; C9EC
    sta  $03                        ; C9ED
    pla                             ; C9EF
    sta  $02                        ; C9F0
    ldy  #$01                       ; C9F2
    lda  $08                        ; C9F4
    sta  $06                        ; C9F6
@loop3:
    inx                             ; C9F8
    jsr  FarRead_02                 ; C9F9
    sta  vram_queue,x               ; C9FC
    clc                             ; C9FF
    lda  $02                        ; CA00
    adc  #$20                       ; CA02
    sta  $02                        ; CA04
    lda  $03                        ; CA06
    adc  #$00                       ; CA08
    sta  $03                        ; CA0A
    dec  $06                        ; CA0C
    bne  @loop3                     ; CA0E
@skip2:
    jsr  RestoreWorldBank                    ; CA10
    lda  zp_ppuctrl                 ; CA13
    and  #$01                       ; CA15
    bne  @skip3                     ; CA17
    lda  #$23                       ; CA19
    bne  @skip4                     ; CA1B
@skip3:
    lda  #$27                       ; CA1D
@skip4:
    sta  $07                        ; CA1F
    lda  zp_map_screen              ; CA21
    asl  a                          ; CA23
    tax                             ; CA24
    lda  $07A8,x                    ; CA25
    sta  $02                        ; CA28
    inx                             ; CA2A
    lda  $07A8,x                    ; CA2B
    sta  $03                        ; CA2E
    jsr  AttrPtrDown                    ; CA30
    lda  zp_scroll_x                ; CA33
    lsr  a                          ; CA35
    lsr  a                          ; CA36
    lsr  a                          ; CA37
    lsr  a                          ; CA38
    lsr  a                          ; CA39
    bcs  @skip5                     ; CA3A
    sec                             ; CA3C
    sbc  #$01                       ; CA3D
@skip5:
    sta  $08                        ; CA3F
    ldx  #$43                       ; CA41
    lda  #$C1                       ; CA43
    sta  vram_queue,x               ; CA45
    lda  $07                        ; CA48
    inx                             ; CA4A
    sta  vram_queue,x               ; CA4B
    lda  #$C0                       ; CA4E
    clc                             ; CA50
    adc  $08                        ; CA51
    sta  $09                        ; CA53
    inx                             ; CA55
    sta  vram_queue,x               ; CA56
    lda  $09                        ; CA59
    clc                             ; CA5B
    adc  #$08                       ; CA5C
    sta  $09                        ; CA5E
    lda  $08                        ; CA60
    tay                             ; CA62
    jsr  FarRead_02                 ; CA63
    inx                             ; CA66
    sta  vram_queue,x               ; CA67
    lda  $02                        ; CA6A
    clc                             ; CA6C
    adc  #$08                       ; CA6D
    sta  $02                        ; CA6F
    lda  $03                        ; CA71
    adc  #$00                       ; CA73
    sta  $03                        ; CA75
    lda  #$07                       ; CA77
    sta  $0A                        ; CA79
@loop4:
    lda  $07                        ; CA7B
    inx                             ; CA7D
    sta  vram_queue,x               ; CA7E
    inx                             ; CA81
    lda  $09                        ; CA82
    sta  vram_queue,x               ; CA84
    inx                             ; CA87
    jsr  FarRead_02                 ; CA88
    sta  vram_queue,x               ; CA8B
    lda  $02                        ; CA8E
    clc                             ; CA90
    adc  #$08                       ; CA91
    sta  $02                        ; CA93
    lda  $03                        ; CA95
    adc  #$00                       ; CA97
    sta  $03                        ; CA99
    lda  $09                        ; CA9B
    clc                             ; CA9D
    adc  #$08                       ; CA9E
    sta  $09                        ; CAA0
    dec  $0A                        ; CAA2
    bne  @loop4                     ; CAA4
    lda  zp_map_screen              ; CAA6
    asl  a                          ; CAA8
    tax                             ; CAA9
    lda  $07A8,x                    ; CAAA
    sta  $02                        ; CAAD
    inx                             ; CAAF
    lda  $07A8,x                    ; CAB0
    sta  $03                        ; CAB3
    lda  zp_map_screen              ; CAB5
    adc  $00                        ; CAB7
    asl  a                          ; CAB9
    tax                             ; CABA
    lda  $07A8,x                    ; CABB
    sta  $04                        ; CABE
    inx                             ; CAC0
    lda  $07A8,x                    ; CAC1
    sta  $05                        ; CAC4
    jsr  AttrPtrDown                    ; CAC6
    lda  zp_scroll_y                ; CAC9
    lsr  a                          ; CACB
    lsr  a                          ; CACC
    lsr  a                          ; CACD
    lsr  a                          ; CACE
    lsr  a                          ; CACF
    sta  $07                        ; CAD0
    bcc  @skip6                     ; CAD2
    lda  #$FF                       ; CAD4
    bne  @skip7                     ; CAD6
@skip6:
    lda  #$00                       ; CAD8
@skip7:
    sta  $11                        ; CADA
    ldx  #$46                       ; CADC
    lda  zp_scroll_y                ; CADE
    beq  @skip9                     ; CAE0
    cmp  #$10                       ; CAE2
    bne  @skip8                     ; CAE4
    jsr  FarRead_02                 ; CAE6
    and  #$F0                       ; CAE9
    sta  $0A                        ; CAEB
    jsr  $0110                      ; CAED
    and  #$0F                       ; CAF0
    ora  $0A                        ; CAF2
    sta  vram_queue,x               ; CAF4
    jmp  @skip9                     ; CAF7

@skip8:
    jsr  $0110                      ; CAFA
    sta  vram_queue,x               ; CAFD
    inx                             ; CB00
    inx                             ; CB01
    inx                             ; CB02
    lda  $02                        ; CB03
    clc                             ; CB05
    adc  #$08                       ; CB06
    sta  $02                        ; CB08
    lda  $03                        ; CB0A
    adc  #$00                       ; CB0C
    sta  $03                        ; CB0E
    lda  $04                        ; CB10
    clc                             ; CB12
    adc  #$08                       ; CB13
    sta  $04                        ; CB15
    lda  $05                        ; CB17
    adc  #$00                       ; CB19
    sta  $05                        ; CB1B
    dec  $07                        ; CB1D
    bne  @skip8                     ; CB1F
    lda  $11                        ; CB21
    beq  @skip9                     ; CB23
    jsr  FarRead_02                 ; CB25
    and  #$F0                       ; CB28
    sta  $0A                        ; CB2A
    jsr  $0110                      ; CB2C
    and  #$0F                       ; CB2F
    ora  $0A                        ; CB31
    sta  vram_queue,x               ; CB33
@skip9:
    lda  #$03                       ; CB36
    sta  vram_queue                 ; CB38
    lda  #$FF                       ; CB3B
    sta  zp_vram_queue_on           ; CB3D
    jsr  RestoreWorldBank                    ; CB3F
    rts                             ; CB42

StreamColumnLeft_Skip:
    lda  zp_ppuctrl                 ; CB43
    and  #$01                       ; CB45
    bne  @skip                      ; CB47
    lda  #$24                       ; CB49
    bne  @skip2                     ; CB4B
@skip:
    lda  #$20                       ; CB4D
@skip2:
    sta  $07                        ; CB4F
    lda  zp_map_screen              ; CB51
    sec                             ; CB53
    sbc  #$01                       ; CB54
    tax                             ; CB56
    txa                             ; CB57
    asl  a                          ; CB58
    tax                             ; CB59
    lda  $0780,x                    ; CB5A
    sta  $02                        ; CB5D
    inx                             ; CB5F
    lda  $0780,x                    ; CB60
    sta  $03                        ; CB63
    jsr  ScreenLeftBank                    ; CB65
    lda  #$1E                       ; CB68
    tay                             ; CB6A
    clc                             ; CB6B
    adc  $02                        ; CB6C
    sta  $02                        ; CB6E
    pha                             ; CB70
    lda  $03                        ; CB71
    adc  #$00                       ; CB73
    sta  $03                        ; CB75
    pha                             ; CB77
    ldx  #$01                       ; CB78
    lda  #$9E                       ; CB7A
    sta  vram_queue,x               ; CB7C
    inx                             ; CB7F
    lda  $07                        ; CB80
    sta  vram_queue,x               ; CB82
    inx                             ; CB85
    tya                             ; CB86
    pha                             ; CB87
    sta  vram_queue,x               ; CB88
    ldy  #$00                       ; CB8B
    lda  #$1E                       ; CB8D
    sta  $06                        ; CB8F
@loop:
    inx                             ; CB91
    jsr  FarRead_02                 ; CB92
    sta  vram_queue,x               ; CB95
    clc                             ; CB98
    lda  $02                        ; CB99
    adc  #$20                       ; CB9B
    sta  $02                        ; CB9D
    lda  $03                        ; CB9F
    adc  #$00                       ; CBA1
    sta  $03                        ; CBA3
    dec  $06                        ; CBA5
    bne  @loop                      ; CBA7
    inx                             ; CBA9
    lda  #$9E                       ; CBAA
    sta  vram_queue,x               ; CBAC
    inx                             ; CBAF
    lda  $07                        ; CBB0
    sta  vram_queue,x               ; CBB2
    inx                             ; CBB5
    pla                             ; CBB6
    tay                             ; CBB7
    iny                             ; CBB8
    tya                             ; CBB9
    sta  vram_queue,x               ; CBBA
    pla                             ; CBBD
    sta  $03                        ; CBBE
    pla                             ; CBC0
    sta  $02                        ; CBC1
    ldy  #$01                       ; CBC3
    lda  #$1E                       ; CBC5
    sta  $06                        ; CBC7
@loop2:
    inx                             ; CBC9
    jsr  FarRead_02                 ; CBCA
    sta  vram_queue,x               ; CBCD
    clc                             ; CBD0
    lda  $02                        ; CBD1
    adc  #$20                       ; CBD3
    sta  $02                        ; CBD5
    lda  $03                        ; CBD7
    adc  #$00                       ; CBD9
    sta  $03                        ; CBDB
    dec  $06                        ; CBDD
    bne  @loop2                     ; CBDF
    jsr  RestoreWorldBank                    ; CBE1
    lda  zp_map_screen              ; CBE4
    sec                             ; CBE6
    sbc  #$01                       ; CBE7
    clc                             ; CBE9
    adc  $00                        ; CBEA
    tax                             ; CBEC
    txa                             ; CBED
    asl  a                          ; CBEE
    tax                             ; CBEF
    lda  $0780,x                    ; CBF0
    sta  $02                        ; CBF3
    inx                             ; CBF5
    lda  $0780,x                    ; CBF6
    sta  $03                        ; CBF9
    jsr  ScreenDownLeftBank                    ; CBFB
    lda  zp_scroll_y                ; CBFE
    bne  @skip3                     ; CC00
    jmp  @skip4                     ; CC02

@skip3:
    lda  zp_scroll_y                ; CC05
    lsr  a                          ; CC07
    lsr  a                          ; CC08
    lsr  a                          ; CC09
    sta  $08                        ; CC0A
    lda  #$1E                       ; CC0C
    clc                             ; CC0E
    adc  $02                        ; CC0F
    sta  $02                        ; CC11
    pha                             ; CC13
    lda  $03                        ; CC14
    adc  #$00                       ; CC16
    sta  $03                        ; CC18
    pha                             ; CC1A
    ldx  #$03                       ; CC1B
    ldy  #$00                       ; CC1D
    lda  $08                        ; CC1F
    sta  $06                        ; CC21
@loop3:
    inx                             ; CC23
    jsr  FarRead_02                 ; CC24
    sta  vram_queue,x               ; CC27
    clc                             ; CC2A
    lda  $02                        ; CC2B
    adc  #$20                       ; CC2D
    sta  $02                        ; CC2F
    lda  $03                        ; CC31
    adc  #$00                       ; CC33
    sta  $03                        ; CC35
    dec  $06                        ; CC37
    bne  @loop3                     ; CC39
    ldx  #$24                       ; CC3B
    pla                             ; CC3D
    sta  $03                        ; CC3E
    pla                             ; CC40
    sta  $02                        ; CC41
    ldy  #$01                       ; CC43
    lda  $08                        ; CC45
    sta  $06                        ; CC47
@loop4:
    inx                             ; CC49
    jsr  FarRead_02                 ; CC4A
    sta  vram_queue,x               ; CC4D
    clc                             ; CC50
    lda  $02                        ; CC51
    adc  #$20                       ; CC53
    sta  $02                        ; CC55
    lda  $03                        ; CC57
    adc  #$00                       ; CC59
    sta  $03                        ; CC5B
    dec  $06                        ; CC5D
    bne  @loop4                     ; CC5F
@skip4:
    jsr  RestoreWorldBank                    ; CC61
    lda  zp_ppuctrl                 ; CC64
    and  #$01                       ; CC66
    bne  @skip5                     ; CC68
    lda  #$27                       ; CC6A
    bne  @skip6                     ; CC6C
@skip5:
    lda  #$23                       ; CC6E
@skip6:
    sta  $07                        ; CC70
    lda  zp_map_screen              ; CC72
    sec                             ; CC74
    sbc  #$01                       ; CC75
    asl  a                          ; CC77
    tax                             ; CC78
    lda  $07A8,x                    ; CC79
    sta  $02                        ; CC7C
    inx                             ; CC7E
    lda  $07A8,x                    ; CC7F
    sta  $03                        ; CC82
    jsr  AttrPtrLeft                    ; CC84
    lda  #$07                       ; CC87
    sta  $08                        ; CC89
    ldx  #$43                       ; CC8B
    lda  #$C1                       ; CC8D
    sta  vram_queue,x               ; CC8F
    lda  $07                        ; CC92
    inx                             ; CC94
    sta  vram_queue,x               ; CC95
    lda  #$C0                       ; CC98
    clc                             ; CC9A
    adc  $08                        ; CC9B
    sta  $09                        ; CC9D
    inx                             ; CC9F
    sta  vram_queue,x               ; CCA0
    lda  $09                        ; CCA3
    clc                             ; CCA5
    adc  #$08                       ; CCA6
    sta  $09                        ; CCA8
    lda  $08                        ; CCAA
    tay                             ; CCAC
    jsr  FarRead_02                 ; CCAD
    inx                             ; CCB0
    sta  vram_queue,x               ; CCB1
    lda  $02                        ; CCB4
    clc                             ; CCB6
    adc  #$08                       ; CCB7
    sta  $02                        ; CCB9
    lda  $03                        ; CCBB
    adc  #$00                       ; CCBD
    sta  $03                        ; CCBF
    lda  #$07                       ; CCC1
    sta  $0A                        ; CCC3
@loop5:
    lda  $07                        ; CCC5
    inx                             ; CCC7
    sta  vram_queue,x               ; CCC8
    inx                             ; CCCB
    lda  $09                        ; CCCC
    sta  vram_queue,x               ; CCCE
    inx                             ; CCD1
    jsr  FarRead_02                 ; CCD2
    sta  vram_queue,x               ; CCD5
    lda  $02                        ; CCD8
    clc                             ; CCDA
    adc  #$08                       ; CCDB
    sta  $02                        ; CCDD
    lda  $03                        ; CCDF
    adc  #$00                       ; CCE1
    sta  $03                        ; CCE3
    lda  $09                        ; CCE5
    clc                             ; CCE7
    adc  #$08                       ; CCE8
    sta  $09                        ; CCEA
    dec  $0A                        ; CCEC
    bne  @loop5                     ; CCEE
    lda  zp_map_screen              ; CCF0
    sec                             ; CCF2
    sbc  #$01                       ; CCF3
    asl  a                          ; CCF5
    tax                             ; CCF6
    lda  $07A8,x                    ; CCF7
    sta  $02                        ; CCFA
    inx                             ; CCFC
    lda  $07A8,x                    ; CCFD
    sta  $03                        ; CD00
    lda  zp_map_screen              ; CD02
    sec                             ; CD04
    sbc  #$01                       ; CD05
    clc                             ; CD07
    adc  $00                        ; CD08
    asl  a                          ; CD0A
    tax                             ; CD0B
    lda  $07A8,x                    ; CD0C
    sta  $04                        ; CD0F
    inx                             ; CD11
    lda  $07A8,x                    ; CD12
    sta  $05                        ; CD15
    jsr  AttrPtrLeft                    ; CD17
    lda  zp_scroll_y                ; CD1A
    lsr  a                          ; CD1C
    lsr  a                          ; CD1D
    lsr  a                          ; CD1E
    lsr  a                          ; CD1F
    lsr  a                          ; CD20
    sta  $07                        ; CD21
    bcc  @skip7                     ; CD23
    lda  #$FF                       ; CD25
    bne  @skip8                     ; CD27
@skip7:
    lda  #$00                       ; CD29
@skip8:
    sta  $11                        ; CD2B
    ldx  #$46                       ; CD2D
    lda  zp_scroll_y                ; CD2F
    beq  @skip10                    ; CD31
    cmp  #$10                       ; CD33
    bne  @skip9                     ; CD35
    jsr  FarRead_02                 ; CD37
    and  #$F0                       ; CD3A
    sta  $0A                        ; CD3C
    jsr  $0110                      ; CD3E
    and  #$0F                       ; CD41
    ora  $0A                        ; CD43
    sta  vram_queue,x               ; CD45
    jmp  @skip10                    ; CD48

@skip9:
    jsr  $0110                      ; CD4B
    sta  vram_queue,x               ; CD4E
    inx                             ; CD51
    inx                             ; CD52
    inx                             ; CD53
    lda  $02                        ; CD54
    clc                             ; CD56
    adc  #$08                       ; CD57
    sta  $02                        ; CD59
    lda  $03                        ; CD5B
    adc  #$00                       ; CD5D
    sta  $03                        ; CD5F
    lda  $04                        ; CD61
    clc                             ; CD63
    adc  #$08                       ; CD64
    sta  $04                        ; CD66
    lda  $05                        ; CD68
    adc  #$00                       ; CD6A
    sta  $05                        ; CD6C
    dec  $07                        ; CD6E
    bne  @skip9                     ; CD70
    lda  $11                        ; CD72
    beq  @skip10                    ; CD74
    jsr  FarRead_02                 ; CD76
    and  #$F0                       ; CD79
    sta  $0A                        ; CD7B
    jsr  $0110                      ; CD7D
    and  #$0F                       ; CD80
    ora  $0A                        ; CD82
    sta  vram_queue,x               ; CD84
@skip10:
    jsr  RestoreWorldBank                    ; CD87
    lda  #$03                       ; CD8A
    sta  vram_queue                 ; CD8C
    lda  #$FF                       ; CD8F
    sta  zp_vram_queue_on           ; CD91
    jsr  RestoreWorldBank                    ; CD93
    rts                             ; CD96

StreamRowDown:
    jsr  SaveWorldBank                    ; CD97
    lda  #$00                       ; CD9A
    sta  $08                        ; CD9C
    lda  zp_ppuctrl                 ; CD9E
    and  #$01                       ; CDA0
    bne  @skip                      ; CDA2
    lda  #$20                       ; CDA4
    bne  @skip2                     ; CDA6
@skip:
    lda  #$24                       ; CDA8
@skip2:
    sta  $07                        ; CDAA
    lda  zp_map_screen              ; CDAC
    clc                             ; CDAE
    adc  $00                        ; CDAF
    tax                             ; CDB1
    txa                             ; CDB2
    asl  a                          ; CDB3
    tax                             ; CDB4
    lda  $0780,x                    ; CDB5
    sta  $02                        ; CDB8
    inx                             ; CDBA
    lda  $0780,x                    ; CDBB
    sta  $03                        ; CDBE
    jsr  ScreenDownBank                    ; CDC0
    lda  zp_scroll_y                ; CDC3
    clc                             ; CDC5
    adc  zp_scroll_y                ; CDC6
    sta  $06                        ; CDC8
    lda  $08                        ; CDCA
    adc  #$00                       ; CDCC
    sta  $08                        ; CDCE
    lda  $06                        ; CDD0
    clc                             ; CDD2
    adc  $06                        ; CDD3
    sta  $06                        ; CDD5
    lda  $08                        ; CDD7
    adc  $08                        ; CDD9
    sta  $08                        ; CDDB
    lda  $06                        ; CDDD
    clc                             ; CDDF
    adc  $02                        ; CDE0
    sta  $02                        ; CDE2
    lda  $03                        ; CDE4
    adc  $08                        ; CDE6
    sta  $03                        ; CDE8
    lda  zp_scroll_x                ; CDEA
    lsr  a                          ; CDEC
    lsr  a                          ; CDED
    lsr  a                          ; CDEE
    sta  $09                        ; CDEF
    ldx  #$01                       ; CDF1
    lda  #$20                       ; CDF3
    sec                             ; CDF5
    sbc  $09                        ; CDF6
    sta  $0A                        ; CDF8
    sta  vram_queue,x               ; CDFA
    inx                             ; CDFD
    lda  $07                        ; CDFE
    clc                             ; CE00
    adc  $08                        ; CE01
    sta  vram_queue,x               ; CE03
    inx                             ; CE06
    lda  $06                        ; CE07
    clc                             ; CE09
    adc  $09                        ; CE0A
    sta  vram_queue,x               ; CE0C
    lda  $0A                        ; CE0F
    pha                             ; CE11
    ldy  $09                        ; CE12
@loop:
    inx                             ; CE14
    jsr  FarRead_02                 ; CE15
    sta  vram_queue,x               ; CE18
    iny                             ; CE1B
    dec  $0A                        ; CE1C
    bne  @loop                      ; CE1E
    pla                             ; CE20
    sta  $0A                        ; CE21
    inx                             ; CE23
    lda  $0A                        ; CE24
    sta  vram_queue,x               ; CE26
    inx                             ; CE29
    lda  $06                        ; CE2A
    clc                             ; CE2C
    adc  $09                        ; CE2D
    adc  #$20                       ; CE2F
    pha                             ; CE31
    lda  $07                        ; CE32
    adc  $08                        ; CE34
    sta  vram_queue,x               ; CE36
    inx                             ; CE39
    pla                             ; CE3A
    sta  vram_queue,x               ; CE3B
    lda  $09                        ; CE3E
    clc                             ; CE40
    adc  #$20                       ; CE41
    tay                             ; CE43
@loop2:
    inx                             ; CE44
    jsr  FarRead_02                 ; CE45
    sta  vram_queue,x               ; CE48
    iny                             ; CE4B
    dec  $0A                        ; CE4C
    bne  @loop2                     ; CE4E
    txa                             ; CE50
    pha                             ; CE51
    jsr  RestoreWorldBank                    ; CE52
    lda  zp_map_screen              ; CE55
    asl  a                          ; CE57
    tax                             ; CE58
    lda  $07A8,x                    ; CE59
    sta  $02                        ; CE5C
    inx                             ; CE5E
    lda  $07A8,x                    ; CE5F
    sta  $03                        ; CE62
    lda  zp_map_screen              ; CE64
    clc                             ; CE66
    adc  $00                        ; CE67
    asl  a                          ; CE69
    tax                             ; CE6A
    lda  $07A8,x                    ; CE6B
    sta  $04                        ; CE6E
    inx                             ; CE70
    lda  $07A8,x                    ; CE71
    sta  $05                        ; CE74
    jsr  AttrPtrDown                    ; CE76
    lda  zp_scroll_y                ; CE79
    lsr  a                          ; CE7B
    lsr  a                          ; CE7C
    lsr  a                          ; CE7D
    lsr  a                          ; CE7E
    lsr  a                          ; CE7F
    sta  $0A                        ; CE80
    bcc  @skip3                     ; CE82
    lda  #$FF                       ; CE84
    sta  $11                        ; CE86
    bne  @skip4                     ; CE88
@skip3:
    lda  #$00                       ; CE8A
    sta  $11                        ; CE8C
@skip4:
    lda  zp_scroll_x                ; CE8E
    lsr  a                          ; CE90
    lsr  a                          ; CE91
    lsr  a                          ; CE92
    lsr  a                          ; CE93
    lsr  a                          ; CE94
    sta  $0B                        ; CE95
    bcc  @skip5                     ; CE97
    lda  #$FF                       ; CE99
    sta  $12                        ; CE9B
    bne  @skip6                     ; CE9D
@skip5:
    lda  #$00                       ; CE9F
    sta  $12                        ; CEA1
@skip6:
    lda  zp_ppuctrl                 ; CEA3
    and  #$01                       ; CEA5
    bne  @skip7                     ; CEA7
    lda  #$23                       ; CEA9
    bne  @skip8                     ; CEAB
@skip7:
    lda  #$27                       ; CEAD
@skip8:
    sta  $07                        ; CEAF
    lda  $0A                        ; CEB1
    asl  a                          ; CEB3
    asl  a                          ; CEB4
    asl  a                          ; CEB5
    clc                             ; CEB6
    adc  $0B                        ; CEB7
    sta  $0A                        ; CEB9
    lda  $02                        ; CEBB
    clc                             ; CEBD
    adc  $0A                        ; CEBE
    sta  $02                        ; CEC0
    lda  $03                        ; CEC2
    adc  #$00                       ; CEC4
    sta  $03                        ; CEC6
    lda  $04                        ; CEC8
    clc                             ; CECA
    adc  $0A                        ; CECB
    sta  $04                        ; CECD
    lda  $05                        ; CECF
    adc  #$00                       ; CED1
    sta  $05                        ; CED3
    pla                             ; CED5
    tax                             ; CED6
    inx                             ; CED7
    lda  #$08                       ; CED8
    sec                             ; CEDA
    sbc  $0B                        ; CEDB
    sta  $0B                        ; CEDD
    sta  vram_queue,x               ; CEDF
    inx                             ; CEE2
    lda  $07                        ; CEE3
    sta  vram_queue,x               ; CEE5
    inx                             ; CEE8
    lda  #$C0                       ; CEE9
    clc                             ; CEEB
    adc  $0A                        ; CEEC
    sta  vram_queue,x               ; CEEE
    lda  $11                        ; CEF1
    bne  @skip11                    ; CEF3
    lda  $12                        ; CEF5
    beq  @skip9                     ; CEF7
    ldy  #$00                       ; CEF9
    jsr  FarRead_02                 ; CEFB
    and  #$F3                       ; CEFE
    sta  $0C                        ; CF00
    jsr  $0110                      ; CF02
    and  #$0C                       ; CF05
    ora  $0C                        ; CF07
    inx                             ; CF09
    sta  vram_queue,x               ; CF0A
    dec  $0B                        ; CF0D
    beq  @skip14                    ; CF0F
    bne  @skip10                    ; CF11
@skip9:
    ldy  #$00                       ; CF13
    jsr  FarRead_02                 ; CF15
    and  #$F0                       ; CF18
    sta  $0C                        ; CF1A
    jsr  $0110                      ; CF1C
    and  #$0F                       ; CF1F
    ora  $0C                        ; CF21
    inx                             ; CF23
    sta  vram_queue,x               ; CF24
    dec  $0B                        ; CF27
    beq  @skip14                    ; CF29
@skip10:
    iny                             ; CF2B
    jsr  FarRead_02                 ; CF2C
    and  #$F0                       ; CF2F
    sta  $0C                        ; CF31
    jsr  $0110                      ; CF33
    and  #$0F                       ; CF36
    ora  $0C                        ; CF38
    inx                             ; CF3A
    sta  vram_queue,x               ; CF3B
    dec  $0B                        ; CF3E
    bne  @skip10                    ; CF40
    beq  @skip14                    ; CF42
@skip11:
    lda  $12                        ; CF44
    beq  @skip12                    ; CF46
    ldy  #$00                       ; CF48
    jsr  FarRead_02                 ; CF4A
    and  #$33                       ; CF4D
    sta  $0C                        ; CF4F
    jsr  $0110                      ; CF51
    and  #$CC                       ; CF54
    ora  $0C                        ; CF56
    inx                             ; CF58
    sta  vram_queue,x               ; CF59
    dec  $0B                        ; CF5C
    beq  @skip14                    ; CF5E
    bne  @skip13                    ; CF60
@skip12:
    ldy  #$00                       ; CF62
    jsr  $0110                      ; CF64
    inx                             ; CF67
    sta  vram_queue,x               ; CF68
    dec  $0B                        ; CF6B
    beq  @skip14                    ; CF6D
@skip13:
    iny                             ; CF6F
    jsr  $0110                      ; CF70
    inx                             ; CF73
    sta  vram_queue,x               ; CF74
    dec  $0B                        ; CF77
    bne  @skip13                    ; CF79
    beq  @skip14                    ; CF7B
@skip14:
    lda  zp_scroll_x                ; CF7D
    bne  @skip15                    ; CF7F
    jmp  @skip28                    ; CF81

@skip15:
    txa                             ; CF84
    pha                             ; CF85
    lda  zp_ppuctrl                 ; CF86
    and  #$01                       ; CF88
    bne  @skip16                    ; CF8A
    lda  #$24                       ; CF8C
    bne  @skip17                    ; CF8E
@skip16:
    lda  #$20                       ; CF90
@skip17:
    sta  $07                        ; CF92
    lda  zp_map_screen              ; CF94
    clc                             ; CF96
    adc  #$01                       ; CF97
    clc                             ; CF99
    adc  $00                        ; CF9A
    tax                             ; CF9C
    txa                             ; CF9D
    asl  a                          ; CF9E
    tax                             ; CF9F
    lda  $0780,x                    ; CFA0
    sta  $02                        ; CFA3
    inx                             ; CFA5
    lda  $0780,x                    ; CFA6
    sta  $03                        ; CFA9
    jsr  ScreenDownRightBank                    ; CFAB
    lda  $06                        ; CFAE
    clc                             ; CFB0
    adc  $02                        ; CFB1
    sta  $02                        ; CFB3
    lda  $03                        ; CFB5
    adc  $08                        ; CFB7
    sta  $03                        ; CFB9
    pla                             ; CFBB
    tax                             ; CFBC
    inx                             ; CFBD
    lda  $09                        ; CFBE
    sta  vram_queue,x               ; CFC0
    inx                             ; CFC3
    lda  $07                        ; CFC4
    clc                             ; CFC6
    adc  $08                        ; CFC7
    sta  vram_queue,x               ; CFC9
    inx                             ; CFCC
    lda  $06                        ; CFCD
    sta  vram_queue,x               ; CFCF
    ldy  #$00                       ; CFD2
@loop3:
    inx                             ; CFD4
    jsr  FarRead_02                 ; CFD5
    sta  vram_queue,x               ; CFD8
    iny                             ; CFDB
    cpy  $09                        ; CFDC
    bne  @loop3                     ; CFDE
    inx                             ; CFE0
    lda  $09                        ; CFE1
    sta  vram_queue,x               ; CFE3
    inx                             ; CFE6
    lda  $06                        ; CFE7
    clc                             ; CFE9
    adc  #$20                       ; CFEA
    pha                             ; CFEC
    lda  $07                        ; CFED
    adc  $08                        ; CFEF
    sta  vram_queue,x               ; CFF1
    inx                             ; CFF4
    pla                             ; CFF5
    sta  vram_queue,x               ; CFF6
    ldy  #$20                       ; CFF9
@loop4:
    inx                             ; CFFB
    jsr  FarRead_02                 ; CFFC
    sta  vram_queue,x               ; CFFF
    iny                             ; D002
    dec  $09                        ; D003
    bne  @loop4                     ; D005
    txa                             ; D007
    pha                             ; D008
    jsr  RestoreWorldBank                    ; D009
    lda  zp_map_screen              ; D00C
    clc                             ; D00E
    adc  #$01                       ; D00F
    asl  a                          ; D011
    tax                             ; D012
    lda  $07A8,x                    ; D013
    sta  $02                        ; D016
    inx                             ; D018
    lda  $07A8,x                    ; D019
    sta  $03                        ; D01C
    lda  zp_map_screen              ; D01E
    clc                             ; D020
    adc  #$01                       ; D021
    adc  $00                        ; D023
    asl  a                          ; D025
    tax                             ; D026
    lda  $07A8,x                    ; D027
    sta  $04                        ; D02A
    inx                             ; D02C
    lda  $07A8,x                    ; D02D
    sta  $05                        ; D030
    jsr  ScreenRightBoth                    ; D032
    lda  zp_scroll_y                ; D035
    lsr  a                          ; D037
    lsr  a                          ; D038
    lsr  a                          ; D039
    lsr  a                          ; D03A
    lsr  a                          ; D03B
    asl  a                          ; D03C
    asl  a                          ; D03D
    asl  a                          ; D03E
    sta  $0A                        ; D03F
    lda  zp_scroll_x                ; D041
    lsr  a                          ; D043
    lsr  a                          ; D044
    lsr  a                          ; D045
    lsr  a                          ; D046
    lsr  a                          ; D047
    sta  $0B                        ; D048
    lda  zp_ppuctrl                 ; D04A
    and  #$01                       ; D04C
    bne  @skip18                    ; D04E
    lda  #$27                       ; D050
    bne  @skip19                    ; D052
@skip18:
    lda  #$23                       ; D054
@skip19:
    sta  $07                        ; D056
    lda  $02                        ; D058
    clc                             ; D05A
    adc  $0A                        ; D05B
    sta  $02                        ; D05D
    lda  $03                        ; D05F
    adc  #$00                       ; D061
    sta  $03                        ; D063
    lda  $04                        ; D065
    clc                             ; D067
    adc  $0A                        ; D068
    sta  $04                        ; D06A
    lda  $05                        ; D06C
    adc  #$00                       ; D06E
    sta  $05                        ; D070
    pla                             ; D072
    tax                             ; D073
    inx                             ; D074
    lda  $12                        ; D075
    beq  @skip20                    ; D077
    inc  $0B                        ; D079
@skip20:
    lda  $0B                        ; D07B
    sta  vram_queue,x               ; D07D
    inx                             ; D080
    lda  $07                        ; D081
    sta  vram_queue,x               ; D083
    inx                             ; D086
    lda  #$C0                       ; D087
    clc                             ; D089
    adc  $0A                        ; D08A
    sta  vram_queue,x               ; D08C
    lda  $12                        ; D08F
    beq  @skip22                    ; D091
    lda  $0B                        ; D093
    cmp  #$01                       ; D095
    bne  @skip22                    ; D097
    lda  $11                        ; D099
    bne  @skip21                    ; D09B
    ldy  #$00                       ; D09D
    jsr  FarRead_02                 ; D09F
    and  #$FC                       ; D0A2
    sta  $0C                        ; D0A4
    jsr  $0110                      ; D0A6
    and  #$03                       ; D0A9
    ora  $0C                        ; D0AB
    inx                             ; D0AD
    sta  vram_queue,x               ; D0AE
    jmp  @skip27                    ; D0B1

@skip21:
    ldy  #$00                       ; D0B4
    jsr  FarRead_02                 ; D0B6
    and  #$CC                       ; D0B9
    sta  $0C                        ; D0BB
    jsr  $0110                      ; D0BD
    and  #$33                       ; D0C0
    ora  $0C                        ; D0C2
    inx                             ; D0C4
    sta  vram_queue,x               ; D0C5
    jmp  @skip27                    ; D0C8

@skip22:
    lda  $12                        ; D0CB
    beq  @skip23                    ; D0CD
    dec  $0B                        ; D0CF
@skip23:
    lda  $11                        ; D0D1
    bne  @skip24                    ; D0D3
    ldy  #$00                       ; D0D5
@loop5:
    jsr  FarRead_02                 ; D0D7
    and  #$F0                       ; D0DA
    sta  $0C                        ; D0DC
    jsr  $0110                      ; D0DE
    and  #$0F                       ; D0E1
    ora  $0C                        ; D0E3
    inx                             ; D0E5
    sta  vram_queue,x               ; D0E6
    iny                             ; D0E9
    dec  $0B                        ; D0EA
    bne  @loop5                     ; D0EC
    beq  @skip25                    ; D0EE
@skip24:
    ldy  #$00                       ; D0F0
@loop6:
    jsr  $0110                      ; D0F2
    inx                             ; D0F5
    sta  vram_queue,x               ; D0F6
    iny                             ; D0F9
    dec  $0B                        ; D0FA
    bne  @loop6                     ; D0FC
@skip25:
    lda  $12                        ; D0FE
    beq  @skip27                    ; D100
    lda  $11                        ; D102
    bne  @skip26                    ; D104
    jsr  FarRead_02                 ; D106
    and  #$FC                       ; D109
    sta  $0C                        ; D10B
    jsr  $0110                      ; D10D
    and  #$03                       ; D110
    ora  $0C                        ; D112
    inx                             ; D114
    sta  vram_queue,x               ; D115
    jmp  @skip27                    ; D118

@skip26:
    jsr  FarRead_02                 ; D11B
    and  #$CC                       ; D11E
    sta  $0C                        ; D120
    jsr  $0110                      ; D122
    and  #$33                       ; D125
    ora  $0C                        ; D127
    inx                             ; D129
    sta  vram_queue,x               ; D12A
@skip27:
    lda  #$06                       ; D12D
    bne  @skip29                    ; D12F
@skip28:
    lda  #$03                       ; D131
@skip29:
    sta  vram_queue                 ; D133
    jsr  RestoreWorldBank                    ; D136
    rts                             ; D139

StreamRowUp:
    jsr  SaveWorldBank                    ; D13A
    lda  #$00                       ; D13D
    sta  $08                        ; D13F
    lda  zp_scroll_y                ; D141
    bne  @skip2                     ; D143
    lda  zp_world_map               ; D145
    bne  @skip                      ; D147
    lda  zp_map_screen              ; D149
    sec                             ; D14B
    sbc  $00                        ; D14C
    sta  zp_map_screen              ; D14E
    jmp  @skip2                     ; D150

@skip:
    lda  zp_map_screen              ; D153
    sec                             ; D155
    sbc  $00                        ; D156
    and  #$F0                       ; D158
    sta  $06                        ; D15A
    lda  zp_map_screen              ; D15C
    and  #$0F                       ; D15E
    ora  $06                        ; D160
    sta  zp_map_screen              ; D162
@skip2:
    lda  zp_ppuctrl                 ; D164
    and  #$01                       ; D166
    bne  @skip3                     ; D168
    lda  #$20                       ; D16A
    bne  @skip4                     ; D16C
@skip3:
    lda  #$24                       ; D16E
@skip4:
    sta  $07                        ; D170
    lda  zp_map_screen              ; D172
    tax                             ; D174
    txa                             ; D175
    asl  a                          ; D176
    tax                             ; D177
    lda  $0780,x                    ; D178
    sta  $02                        ; D17B
    inx                             ; D17D
    lda  $0780,x                    ; D17E
    sta  $03                        ; D181
    jsr  ScreenBankCur                    ; D183
    lda  zp_scroll_y                ; D186
    bne  @skip5                     ; D188
    lda  #$F0                       ; D18A
    clc                             ; D18C
    adc  #$F0                       ; D18D
    bne  @skip6                     ; D18F
@skip5:
    lda  zp_scroll_y                ; D191
    clc                             ; D193
    adc  zp_scroll_y                ; D194
@skip6:
    sta  $06                        ; D196
    lda  $08                        ; D198
    adc  #$00                       ; D19A
    sta  $08                        ; D19C
    lda  $06                        ; D19E
    sec                             ; D1A0
    sbc  #$20                       ; D1A1
    sta  $06                        ; D1A3
    lda  $08                        ; D1A5
    sbc  #$00                       ; D1A7
    sta  $08                        ; D1A9
    lda  $06                        ; D1AB
    clc                             ; D1AD
    adc  $06                        ; D1AE
    sta  $06                        ; D1B0
    lda  $08                        ; D1B2
    adc  $08                        ; D1B4
    sta  $08                        ; D1B6
    lda  $06                        ; D1B8
    clc                             ; D1BA
    adc  $02                        ; D1BB
    sta  $02                        ; D1BD
    lda  $03                        ; D1BF
    adc  $08                        ; D1C1
    sta  $03                        ; D1C3
    lda  zp_scroll_x                ; D1C5
    lsr  a                          ; D1C7
    lsr  a                          ; D1C8
    lsr  a                          ; D1C9
    sta  $09                        ; D1CA
    ldx  #$01                       ; D1CC
    lda  #$20                       ; D1CE
    sec                             ; D1D0
    sbc  $09                        ; D1D1
    sta  $0A                        ; D1D3
    sta  vram_queue,x               ; D1D5
    inx                             ; D1D8
    lda  $07                        ; D1D9
    clc                             ; D1DB
    adc  $08                        ; D1DC
    sta  vram_queue,x               ; D1DE
    inx                             ; D1E1
    lda  $06                        ; D1E2
    clc                             ; D1E4
    adc  $09                        ; D1E5
    sta  vram_queue,x               ; D1E7
    lda  $0A                        ; D1EA
    pha                             ; D1EC
    ldy  $09                        ; D1ED
@loop:
    inx                             ; D1EF
    jsr  FarRead_02                 ; D1F0
    sta  vram_queue,x               ; D1F3
    iny                             ; D1F6
    dec  $0A                        ; D1F7
    bne  @loop                      ; D1F9
    pla                             ; D1FB
    sta  $0A                        ; D1FC
    inx                             ; D1FE
    lda  $0A                        ; D1FF
    sta  vram_queue,x               ; D201
    inx                             ; D204
    lda  $06                        ; D205
    clc                             ; D207
    adc  $09                        ; D208
    adc  #$20                       ; D20A
    pha                             ; D20C
    lda  $07                        ; D20D
    adc  $08                        ; D20F
    sta  vram_queue,x               ; D211
    inx                             ; D214
    pla                             ; D215
    sta  vram_queue,x               ; D216
    lda  $09                        ; D219
    clc                             ; D21B
    adc  #$20                       ; D21C
    tay                             ; D21E
@loop2:
    inx                             ; D21F
    jsr  FarRead_02                 ; D220
    sta  vram_queue,x               ; D223
    iny                             ; D226
    dec  $0A                        ; D227
    bne  @loop2                     ; D229
    txa                             ; D22B
    pha                             ; D22C
    jsr  RestoreWorldBank                    ; D22D
    lda  zp_map_screen              ; D230
    asl  a                          ; D232
    tax                             ; D233
    lda  $07A8,x                    ; D234
    sta  $02                        ; D237
    inx                             ; D239
    lda  $07A8,x                    ; D23A
    sta  $03                        ; D23D
    lda  zp_map_screen              ; D23F
    clc                             ; D241
    adc  $00                        ; D242
    asl  a                          ; D244
    tax                             ; D245
    lda  $07A8,x                    ; D246
    sta  $04                        ; D249
    inx                             ; D24B
    lda  $07A8,x                    ; D24C
    sta  $05                        ; D24F
    jsr  AttrPtrDown                    ; D251
    lda  zp_scroll_y                ; D254
    bne  @skip7                     ; D256
    lda  #$F0                       ; D258
@skip7:
    lsr  a                          ; D25A
    lsr  a                          ; D25B
    lsr  a                          ; D25C
    lsr  a                          ; D25D
    lsr  a                          ; D25E
    sta  $0A                        ; D25F
    bcc  @skip8                     ; D261
    lda  #$FF                       ; D263
    sta  $11                        ; D265
    bne  @skip9                     ; D267
@skip8:
    dec  $0A                        ; D269
    lda  #$00                       ; D26B
    sta  $11                        ; D26D
@skip9:
    lda  zp_scroll_x                ; D26F
    lsr  a                          ; D271
    lsr  a                          ; D272
    lsr  a                          ; D273
    lsr  a                          ; D274
    lsr  a                          ; D275
    sta  $0B                        ; D276
    bcc  @skip10                    ; D278
    lda  #$FF                       ; D27A
    sta  $12                        ; D27C
    bne  @skip11                    ; D27E
@skip10:
    lda  #$00                       ; D280
    sta  $12                        ; D282
@skip11:
    lda  zp_ppuctrl                 ; D284
    and  #$01                       ; D286
    bne  @skip12                    ; D288
    lda  #$23                       ; D28A
    bne  @skip13                    ; D28C
@skip12:
    lda  #$27                       ; D28E
@skip13:
    sta  $07                        ; D290
    lda  $0A                        ; D292
    asl  a                          ; D294
    asl  a                          ; D295
    asl  a                          ; D296
    clc                             ; D297
    adc  $0B                        ; D298
    sta  $0A                        ; D29A
    lda  $02                        ; D29C
    clc                             ; D29E
    adc  $0A                        ; D29F
    sta  $02                        ; D2A1
    lda  $03                        ; D2A3
    adc  #$00                       ; D2A5
    sta  $03                        ; D2A7
    lda  $04                        ; D2A9
    clc                             ; D2AB
    adc  $0A                        ; D2AC
    sta  $04                        ; D2AE
    lda  $05                        ; D2B0
    adc  #$00                       ; D2B2
    sta  $05                        ; D2B4
    pla                             ; D2B6
    tax                             ; D2B7
    inx                             ; D2B8
    lda  #$08                       ; D2B9
    sec                             ; D2BB
    sbc  $0B                        ; D2BC
    sta  $0B                        ; D2BE
    sta  vram_queue,x               ; D2C0
    inx                             ; D2C3
    lda  $07                        ; D2C4
    sta  vram_queue,x               ; D2C6
    inx                             ; D2C9
    lda  #$C0                       ; D2CA
    clc                             ; D2CC
    adc  $0A                        ; D2CD
    sta  vram_queue,x               ; D2CF
    lda  $11                        ; D2D2
    bne  @skip16                    ; D2D4
    lda  $12                        ; D2D6
    beq  @skip14                    ; D2D8
    ldy  #$00                       ; D2DA
    jsr  FarRead_02                 ; D2DC
    and  #$F3                       ; D2DF
    sta  $0C                        ; D2E1
    jsr  $0110                      ; D2E3
    and  #$0C                       ; D2E6
    ora  $0C                        ; D2E8
    inx                             ; D2EA
    sta  vram_queue,x               ; D2EB
    dec  $0B                        ; D2EE
    beq  @skip19                    ; D2F0
    bne  @skip15                    ; D2F2
@skip14:
    ldy  #$00                       ; D2F4
    jsr  FarRead_02                 ; D2F6
    and  #$F0                       ; D2F9
    sta  $0C                        ; D2FB
    jsr  $0110                      ; D2FD
    and  #$0F                       ; D300
    ora  $0C                        ; D302
    inx                             ; D304
    sta  vram_queue,x               ; D305
    dec  $0B                        ; D308
    beq  @skip19                    ; D30A
@skip15:
    iny                             ; D30C
    jsr  FarRead_02                 ; D30D
    and  #$F0                       ; D310
    sta  $0C                        ; D312
    jsr  $0110                      ; D314
    and  #$0F                       ; D317
    ora  $0C                        ; D319
    inx                             ; D31B
    sta  vram_queue,x               ; D31C
    dec  $0B                        ; D31F
    bne  @skip15                    ; D321
    beq  @skip19                    ; D323
@skip16:
    lda  $12                        ; D325
    beq  @skip17                    ; D327
    ldy  #$00                       ; D329
    jsr  FarRead_02                 ; D32B
    inx                             ; D32E
    sta  vram_queue,x               ; D32F
    dec  $0B                        ; D332
    beq  @skip19                    ; D334
    bne  @skip18                    ; D336
@skip17:
    ldy  #$00                       ; D338
    jsr  FarRead_02                 ; D33A
    inx                             ; D33D
    sta  vram_queue,x               ; D33E
    dec  $0B                        ; D341
    beq  @skip19                    ; D343
@skip18:
    iny                             ; D345
    jsr  FarRead_02                 ; D346
    inx                             ; D349
    sta  vram_queue,x               ; D34A
    dec  $0B                        ; D34D
    bne  @skip18                    ; D34F
    beq  @skip19                    ; D351
@skip19:
    lda  zp_scroll_x                ; D353
    bne  @skip20                    ; D355
    jmp  @skip35                    ; D357

@skip20:
    txa                             ; D35A
    pha                             ; D35B
    lda  zp_ppuctrl                 ; D35C
    and  #$01                       ; D35E
    bne  @skip21                    ; D360
    lda  #$24                       ; D362
    bne  @skip22                    ; D364
@skip21:
    lda  #$20                       ; D366
@skip22:
    sta  $07                        ; D368
    lda  zp_map_screen              ; D36A
    clc                             ; D36C
    adc  #$01                       ; D36D
    tax                             ; D36F
    txa                             ; D370
    asl  a                          ; D371
    tax                             ; D372
    lda  $0780,x                    ; D373
    sta  $02                        ; D376
    inx                             ; D378
    lda  $0780,x                    ; D379
    sta  $03                        ; D37C
    jsr  ScreenRight                    ; D37E
    lda  $06                        ; D381
    clc                             ; D383
    adc  $02                        ; D384
    sta  $02                        ; D386
    lda  $03                        ; D388
    adc  $08                        ; D38A
    sta  $03                        ; D38C
    pla                             ; D38E
    tax                             ; D38F
    inx                             ; D390
    lda  $09                        ; D391
    sta  vram_queue,x               ; D393
    inx                             ; D396
    lda  $07                        ; D397
    clc                             ; D399
    adc  $08                        ; D39A
    sta  vram_queue,x               ; D39C
    inx                             ; D39F
    lda  $06                        ; D3A0
    sta  vram_queue,x               ; D3A2
    ldy  #$00                       ; D3A5
@loop3:
    inx                             ; D3A7
    jsr  FarRead_02                 ; D3A8
    sta  vram_queue,x               ; D3AB
    iny                             ; D3AE
    cpy  $09                        ; D3AF
    bne  @loop3                     ; D3B1
    inx                             ; D3B3
    lda  $09                        ; D3B4
    sta  vram_queue,x               ; D3B6
    inx                             ; D3B9
    lda  $06                        ; D3BA
    clc                             ; D3BC
    adc  #$20                       ; D3BD
    pha                             ; D3BF
    lda  $07                        ; D3C0
    adc  $08                        ; D3C2
    sta  vram_queue,x               ; D3C4
    inx                             ; D3C7
    pla                             ; D3C8
    sta  vram_queue,x               ; D3C9
    ldy  #$20                       ; D3CC
@loop4:
    inx                             ; D3CE
    jsr  FarRead_02                 ; D3CF
    sta  vram_queue,x               ; D3D2
    iny                             ; D3D5
    dec  $09                        ; D3D6
    bne  @loop4                     ; D3D8
    txa                             ; D3DA
    pha                             ; D3DB
    jsr  RestoreWorldBank                    ; D3DC
    lda  zp_map_screen              ; D3DF
    clc                             ; D3E1
    adc  #$01                       ; D3E2
    asl  a                          ; D3E4
    tax                             ; D3E5
    lda  $07A8,x                    ; D3E6
    sta  $02                        ; D3E9
    inx                             ; D3EB
    lda  $07A8,x                    ; D3EC
    sta  $03                        ; D3EF
    lda  zp_map_screen              ; D3F1
    clc                             ; D3F3
    adc  #$01                       ; D3F4
    adc  $00                        ; D3F6
    asl  a                          ; D3F8
    tax                             ; D3F9
    lda  $07A8,x                    ; D3FA
    sta  $04                        ; D3FD
    inx                             ; D3FF
    lda  $07A8,x                    ; D400
    sta  $05                        ; D403
    jsr  AttrPtrRight                    ; D405
    lda  zp_scroll_y                ; D408
    bne  @skip23                    ; D40A
    lda  #$F0                       ; D40C
@skip23:
    lsr  a                          ; D40E
    lsr  a                          ; D40F
    lsr  a                          ; D410
    lsr  a                          ; D411
    lsr  a                          ; D412
    sta  $0A                        ; D413
    bcs  @skip24                    ; D415
    dec  $0A                        ; D417
@skip24:
    lda  zp_scroll_x                ; D419
    lsr  a                          ; D41B
    lsr  a                          ; D41C
    lsr  a                          ; D41D
    lsr  a                          ; D41E
    lsr  a                          ; D41F
    sta  $0B                        ; D420
    lda  $0A                        ; D422
    asl  a                          ; D424
    asl  a                          ; D425
    asl  a                          ; D426
    sta  $0A                        ; D427
    lda  zp_ppuctrl                 ; D429
    and  #$01                       ; D42B
    bne  @skip25                    ; D42D
    lda  #$27                       ; D42F
    bne  @skip26                    ; D431
@skip25:
    lda  #$23                       ; D433
@skip26:
    sta  $07                        ; D435
    lda  $02                        ; D437
    clc                             ; D439
    adc  $0A                        ; D43A
    sta  $02                        ; D43C
    lda  $03                        ; D43E
    adc  #$00                       ; D440
    sta  $03                        ; D442
    lda  $04                        ; D444
    clc                             ; D446
    adc  $0A                        ; D447
    sta  $04                        ; D449
    lda  $05                        ; D44B
    adc  #$00                       ; D44D
    sta  $05                        ; D44F
    pla                             ; D451
    tax                             ; D452
    inx                             ; D453
    lda  $12                        ; D454
    beq  @skip27                    ; D456
    inc  $0B                        ; D458
@skip27:
    lda  $0B                        ; D45A
    sta  vram_queue,x               ; D45C
    inx                             ; D45F
    lda  $07                        ; D460
    sta  vram_queue,x               ; D462
    inx                             ; D465
    lda  #$C0                       ; D466
    clc                             ; D468
    adc  $0A                        ; D469
    sta  vram_queue,x               ; D46B
    lda  $12                        ; D46E
    beq  @skip29                    ; D470
    lda  $0B                        ; D472
    cmp  #$01                       ; D474
    bne  @skip29                    ; D476
    lda  $11                        ; D478
    bne  @skip28                    ; D47A
    ldy  #$00                       ; D47C
    jsr  FarRead_02                 ; D47E
    and  #$FC                       ; D481
    sta  $0C                        ; D483
    jsr  $0110                      ; D485
    and  #$03                       ; D488
    ora  $0C                        ; D48A
    inx                             ; D48C
    sta  vram_queue,x               ; D48D
    jmp  @skip34                    ; D490

@skip28:
    ldy  #$00                       ; D493
    jsr  FarRead_02                 ; D495
    inx                             ; D498
    sta  vram_queue,x               ; D499
    jmp  @skip34                    ; D49C

@skip29:
    lda  $12                        ; D49F
    beq  @skip30                    ; D4A1
    dec  $0B                        ; D4A3
@skip30:
    lda  $11                        ; D4A5
    bne  @skip31                    ; D4A7
    ldy  #$00                       ; D4A9
@loop5:
    jsr  FarRead_02                 ; D4AB
    and  #$F0                       ; D4AE
    sta  $0C                        ; D4B0
    jsr  $0110                      ; D4B2
    and  #$0F                       ; D4B5
    ora  $0C                        ; D4B7
    inx                             ; D4B9
    sta  vram_queue,x               ; D4BA
    iny                             ; D4BD
    dec  $0B                        ; D4BE
    bne  @loop5                     ; D4C0
    beq  @skip32                    ; D4C2
@skip31:
    ldy  #$00                       ; D4C4
@loop6:
    jsr  FarRead_02                 ; D4C6
    inx                             ; D4C9
    sta  vram_queue,x               ; D4CA
    iny                             ; D4CD
    dec  $0B                        ; D4CE
    bne  @loop6                     ; D4D0
@skip32:
    lda  $12                        ; D4D2
    beq  @skip34                    ; D4D4
    lda  $11                        ; D4D6
    bne  @skip33                    ; D4D8
    jsr  FarRead_02                 ; D4DA
    and  #$FC                       ; D4DD
    sta  $0C                        ; D4DF
    jsr  $0110                      ; D4E1
    and  #$03                       ; D4E4
    ora  $0C                        ; D4E6
    inx                             ; D4E8
    sta  vram_queue,x               ; D4E9
    jmp  @skip34                    ; D4EC

@skip33:
    jsr  FarRead_02                 ; D4EF
    inx                             ; D4F2
    sta  vram_queue,x               ; D4F3
@skip34:
    lda  #$06                       ; D4F6
    bne  @skip36                    ; D4F8
@skip35:
    lda  #$03                       ; D4FA
@skip36:
    sta  vram_queue                 ; D4FC
    jsr  RestoreWorldBank                    ; D4FF
    rts                             ; D502

ScreenRight:
    lda  zp_map_screen              ; D503
    clc                             ; D505
    adc  #$01                       ; D506
    and  #$0F                       ; D508
    sta  $0D                        ; D50A
    lda  zp_map_screen              ; D50C
    and  #$F0                       ; D50E
    ora  $0D                        ; D510
    sta  $0D                        ; D512
; world map: $50 = bank 37 + screen/32
WorldScreenBank:
    lda  zp_world_map               ; D514
    beq  @done                      ; D516
    ldy  #$37                       ; D518
    lda  $0D                        ; D51A
@loop:
    cmp  #$20                       ; D51C
    bcc  @skip                      ; D51E
    sec                             ; D520
    sbc  #$20                       ; D521
    iny                             ; D523
    bne  @loop                      ; D524
@skip:
    sty  $50                        ; D526
    asl  a                          ; D528
    tay                             ; D529
    lda  #$80                       ; D52A
    sta  $03                        ; D52C
    lda  #$00                       ; D52E
    sta  $02                        ; D530
    jsr  FarRead_02                 ; D532
    pha                             ; D535
    iny                             ; D536
    jsr  FarRead_02                 ; D537
    sta  $03                        ; D53A
    pla                             ; D53C
    sta  $02                        ; D53D
@done:
    rts                             ; D53F

ScreenDownRightBank:
    lda  zp_map_screen              ; D540
    clc                             ; D542
    adc  $00                        ; D543
    and  #$F0                       ; D545
    sta  $0D                        ; D547
    lda  zp_map_screen              ; D549
    clc                             ; D54B
    adc  #$01                       ; D54C
    and  #$0F                       ; D54E
    ora  $0D                        ; D550
    sta  $0D                        ; D552
    jsr  WorldScreenBank            ; D554
    rts                             ; D557

ScreenBankCur:
    lda  zp_map_screen              ; D558
    sta  $0D                        ; D55A
    jsr  WorldScreenBank            ; D55C
    rts                             ; D55F

ScreenDownBank:
    lda  zp_map_screen              ; D560
    clc                             ; D562
    adc  $00                        ; D563
    and  #$F0                       ; D565
    sta  $0D                        ; D567
    lda  zp_map_screen              ; D569
    and  #$0F                       ; D56B
    ora  $0D                        ; D56D
    sta  $0D                        ; D56F
    jsr  WorldScreenBank            ; D571
    rts                             ; D574

ScreenLeftBank:
    lda  zp_map_screen              ; D575
    sec                             ; D577
    sbc  #$01                       ; D578
    and  #$0F                       ; D57A
    sta  $0D                        ; D57C
    lda  zp_map_screen              ; D57E
    and  #$F0                       ; D580
    ora  $0D                        ; D582
    sta  $0D                        ; D584
    jsr  WorldScreenBank            ; D586
    rts                             ; D589

ScreenDownLeftBank:
    lda  zp_map_screen              ; D58A
    clc                             ; D58C
    adc  $00                        ; D58D
    and  #$F0                       ; D58F
    sta  $0D                        ; D591
    lda  zp_map_screen              ; D593
    sec                             ; D595
    sbc  #$01                       ; D596
    and  #$0F                       ; D598
    ora  $0D                        ; D59A
    sta  $0D                        ; D59C
    jsr  WorldScreenBank            ; D59E
    rts                             ; D5A1

SaveWorldBank:
    lda  zp_world_map               ; D5A2
    beq  @done                      ; D5A4
    lda  $50                        ; D5A6
    sta  $51                        ; D5A8
@done:
    rts                             ; D5AA

RestoreWorldBank:
    lda  zp_world_map               ; D5AB
    beq  @done                      ; D5AD
    lda  $51                        ; D5AF
    sta  $50                        ; D5B1
@done:
    rts                             ; D5B3

ScreenRightBoth:
    lda  zp_map_screen              ; D5B4
    clc                             ; D5B6
    adc  #$01                       ; D5B7
    and  #$0F                       ; D5B9
    sta  $0D                        ; D5BB
    lda  zp_map_screen              ; D5BD
    and  #$F0                       ; D5BF
    ora  $0D                        ; D5C1
    sta  $0D                        ; D5C3
    lda  zp_map_screen              ; D5C5
    clc                             ; D5C7
    adc  #$01                       ; D5C8
    and  #$0F                       ; D5CA
    sta  $0E                        ; D5CC
    lda  zp_map_screen              ; D5CE
    clc                             ; D5D0
    adc  $00                        ; D5D1
    and  #$F0                       ; D5D3
    ora  $0E                        ; D5D5
    sta  $0E                        ; D5D7
ScreenAttrPtr:
    tya                             ; D5D9
    pha                             ; D5DA
    lda  zp_world_map               ; D5DB
    beq  @skip                      ; D5DD
    ldx  #$00                       ; D5DF
    lda  $07A8,x                    ; D5E1
    sta  $02                        ; D5E4
    inx                             ; D5E6
    lda  $07A8,x                    ; D5E7
    sta  $03                        ; D5EA
    lda  $02                        ; D5EC
    clc                             ; D5EE
    adc  $0D                        ; D5EF
    sta  $02                        ; D5F1
    lda  $03                        ; D5F3
    adc  #$00                       ; D5F5
    sta  $03                        ; D5F7
    lda  $02                        ; D5F9
    clc                             ; D5FB
    adc  $0D                        ; D5FC
    sta  $02                        ; D5FE
    lda  $03                        ; D600
    adc  #$00                       ; D602
    sta  $03                        ; D604
    ldy  #$00                       ; D606
    jsr  FarRead_02                 ; D608
    pha                             ; D60B
    iny                             ; D60C
    jsr  FarRead_02                 ; D60D
    sta  $03                        ; D610
    pla                             ; D612
    sta  $02                        ; D613
    ldx  #$00                       ; D615
    lda  $07A8,x                    ; D617
    sta  $04                        ; D61A
    inx                             ; D61C
    lda  $07A8,x                    ; D61D
    sta  $05                        ; D620
    lda  $04                        ; D622
    clc                             ; D624
    adc  $0E                        ; D625
    sta  $04                        ; D627
    lda  $05                        ; D629
    adc  #$00                       ; D62B
    sta  $05                        ; D62D
    lda  $04                        ; D62F
    clc                             ; D631
    adc  $0E                        ; D632
    sta  $04                        ; D634
    lda  $05                        ; D636
    adc  #$00                       ; D638
    sta  $05                        ; D63A
    ldy  #$00                       ; D63C
    jsr  $0110                      ; D63E
    pha                             ; D641
    iny                             ; D642
    jsr  $0110                      ; D643
    sta  $05                        ; D646
    pla                             ; D648
    sta  $04                        ; D649
@skip:
    pla                             ; D64B
    tay                             ; D64C
    rts                             ; D64D

AttrPtrDown:
    lda  zp_map_screen              ; D64E
    sta  $0D                        ; D650
    lda  zp_map_screen              ; D652
    clc                             ; D654
    adc  $00                        ; D655
    and  #$F0                       ; D657
    sta  $0E                        ; D659
    lda  zp_map_screen              ; D65B
    and  #$0F                       ; D65D
    ora  $0E                        ; D65F
    sta  $0E                        ; D661
    jsr  ScreenAttrPtr                    ; D663
    rts                             ; D666

AttrPtrLeft:
    lda  zp_map_screen              ; D667
    sec                             ; D669
    sbc  #$01                       ; D66A
    and  #$0F                       ; D66C
    sta  $0D                        ; D66E
    lda  zp_map_screen              ; D670
    and  #$F0                       ; D672
    ora  $0D                        ; D674
    sta  $0D                        ; D676
    lda  zp_map_screen              ; D678
    sec                             ; D67A
    sbc  #$01                       ; D67B
    and  #$0F                       ; D67D
    sta  $0E                        ; D67F
    lda  zp_map_screen              ; D681
    clc                             ; D683
    adc  $00                        ; D684
    and  #$F0                       ; D686
    ora  $0E                        ; D688
    sta  $0E                        ; D68A
    jsr  ScreenAttrPtr                    ; D68C
    rts                             ; D68F

AttrPtrRight:
    lda  zp_map_screen              ; D690
    clc                             ; D692
    adc  #$01                       ; D693
    and  #$0F                       ; D695
    sta  $0D                        ; D697
    lda  zp_map_screen              ; D699
    and  #$F0                       ; D69B
    ora  $0D                        ; D69D
    sta  $0D                        ; D69F
    lda  zp_map_screen              ; D6A1
    clc                             ; D6A3
    adc  #$01                       ; D6A4
    and  #$0F                       ; D6A6
    sta  $0E                        ; D6A8
    lda  zp_map_screen              ; D6AA
    clc                             ; D6AC
    adc  $00                        ; D6AD
    and  #$F0                       ; D6AF
    ora  $0E                        ; D6B1
    sta  $0E                        ; D6B3
    jsr  ScreenAttrPtr                    ; D6B5
    rts                             ; D6B8

    .byte $A9,$00                                                   ; D6B9
AnimTilesTick:
    lda  $D4                        ; D6BB
    bne  @skip                      ; D6BD
    rts                             ; D6BF

@skip:
    ldx  zp_map_id                  ; D6C0
    lda  AnimTileMapTypes,x                    ; D6C2
    bne  @skip2                     ; D6C5
    rts                             ; D6C7

@skip2:
    inc  $BC                        ; D6C8
    lda  $BC                        ; D6CA
    cmp  #$1E                       ; D6CC
    bcs  @skip3                     ; D6CE
    rts                             ; D6D0

@skip3:
    lda  #$00                       ; D6D1
    sta  $BC                        ; D6D3
    inc  $BD                        ; D6D5
    lda  $BD                        ; D6D7
    cmp  #$08                       ; D6D9
    bcc  @skip4                     ; D6DB
    lda  #$00                       ; D6DD
    sta  $BD                        ; D6DF
@skip4:
    lda  AnimTileMapTypes,x                    ; D6E1
    asl  a                          ; D6E4
    tay                             ; D6E5
    lda  AnimTilesTickTable,y                    ; D6E6
    sta  $0E                        ; D6E9
    lda  AnimTilesTickTable+1,y                    ; D6EB
    sta  $0F                        ; D6EE
    lda  #$00                       ; D6F0
    sta  PPUADDR                    ; D6F2
    sta  PPUADDR                    ; D6F5
    lda  $BD                        ; D6F8
    asl  a                          ; D6FA
    asl  a                          ; D6FB
    adc  #$03                       ; D6FC
    tay                             ; D6FE
    lda  ($0E),y                    ; D6FF
    pha                             ; D701
    dey                             ; D702
    lda  ($0E),y                    ; D703
    pha                             ; D705
    dey                             ; D706
    lda  ($0E),y                    ; D707
    pha                             ; D709
    dey                             ; D70A
    lda  ($0E),y                    ; D70B
    jsr  UploadAnimTile             ; D70D
    pla                             ; D710
    jsr  UploadAnimTile             ; D711
    pla                             ; D714
    jsr  UploadAnimTile             ; D715
    pla                             ; D718
    jsr  UploadAnimTile             ; D719
    rts                             ; D71C

UploadAnimTile:
    sec                             ; D71D
    sbc  #$01                       ; D71E
    asl  a                          ; D720
    asl  a                          ; D721
    asl  a                          ; D722
    asl  a                          ; D723
    tay                             ; D724
    ldx  #$10                       ; D725
@loop:
    lda  $0500,y                    ; D727
    sta  PPUDATA                    ; D72A
    iny                             ; D72D
    dex                             ; D72E
    bne  @loop                      ; D72F
    rts                             ; D731

; by animated-tile type (AnimTileMapTypes; entry 0 unused = type 1): 8 steps of 4 tile slots
AnimTilesTickTable:
    .word AnimTilesTickSteps_1, AnimTilesTickSteps_1, AnimTilesTickSteps_2, AnimTilesTickSteps_3                            ; D732
    .word AnimTilesTickSteps_4, AnimTilesTickSteps_5, AnimTilesTickSteps_6                                   ; D73A
; animated-tile type 1: 8 steps (30 frames each) x 4 bytes = which 16-byte tile of the 0500 buffer goes to tiles 3,2,1,0 (read from byte 3 down)
AnimTilesTickSteps_1:
    .byte $01,$02,$03,$04                                       ; D740 step 0
    .byte $05,$06,$07,$08                                       ; D744 step 1
    .byte $09,$0A,$0B,$0C                                       ; D748 step 2
    .byte $0D,$0E,$0F,$10                                       ; D74C step 3
    .byte $04,$03,$02,$01                                       ; D750 step 4
    .byte $08,$07,$06,$05                                       ; D754 step 5
    .byte $0C,$0B,$0A,$09                                       ; D758 step 6
    .byte $10,$0F,$0E,$0D                                       ; D75C step 7
; animated-tile type 2: 8 steps (30 frames each) x 4 bytes = which 16-byte tile of the 0500 buffer goes to tiles 3,2,1,0 (read from byte 3 down)
AnimTilesTickSteps_2:
    .byte $01,$02,$03,$04                                       ; D760 step 0
    .byte $05,$06,$07,$08                                       ; D764 step 1
    .byte $09,$0A,$0B,$0C                                       ; D768 step 2
    .byte $0D,$0E,$0F,$10                                       ; D76C step 3
    .byte $04,$03,$02,$01                                       ; D770 step 4
    .byte $08,$07,$06,$05                                       ; D774 step 5
    .byte $0C,$0B,$0A,$09                                       ; D778 step 6
    .byte $10,$0F,$0E,$0D                                       ; D77C step 7
; animated-tile type 3: 8 steps (30 frames each) x 4 bytes = which 16-byte tile of the 0500 buffer goes to tiles 3,2,1,0 (read from byte 3 down)
AnimTilesTickSteps_3:
    .byte $01,$02,$03,$04                                       ; D780 step 0
    .byte $05,$06,$07,$08                                       ; D784 step 1
    .byte $09,$0A,$0B,$0C                                       ; D788 step 2
    .byte $0D,$0E,$0F,$10                                       ; D78C step 3
    .byte $02,$01,$04,$03                                       ; D790 step 4
    .byte $06,$05,$08,$07                                       ; D794 step 5
    .byte $0A,$09,$0C,$0B                                       ; D798 step 6
    .byte $0E,$0D,$10,$0F                                       ; D79C step 7
; animated-tile type 4: 8 steps (30 frames each) x 4 bytes = which 16-byte tile of the 0500 buffer goes to tiles 3,2,1,0 (read from byte 3 down)
AnimTilesTickSteps_4:
    .byte $01,$02,$03,$04                                       ; D7A0 step 0
    .byte $05,$06,$07,$08                                       ; D7A4 step 1
    .byte $09,$0A,$0B,$0C                                       ; D7A8 step 2
    .byte $0D,$0E,$0F,$10                                       ; D7AC step 3
    .byte $04,$03,$02,$01                                       ; D7B0 step 4
    .byte $08,$07,$06,$05                                       ; D7B4 step 5
    .byte $0C,$0B,$0A,$09                                       ; D7B8 step 6
    .byte $10,$0F,$0E,$0D                                       ; D7BC step 7
; animated-tile type 5: 8 steps (30 frames each) x 4 bytes = which 16-byte tile of the 0500 buffer goes to tiles 3,2,1,0 (read from byte 3 down)
AnimTilesTickSteps_5:
    .byte $01,$02,$03,$04                                       ; D7C0 step 0
    .byte $05,$06,$07,$08                                       ; D7C4 step 1
    .byte $09,$0A,$0B,$0C                                       ; D7C8 step 2
    .byte $0D,$0E,$0F,$10                                       ; D7CC step 3
    .byte $03,$04,$01,$02                                       ; D7D0 step 4
    .byte $07,$08,$05,$06                                       ; D7D4 step 5
    .byte $0B,$0C,$09,$0A                                       ; D7D8 step 6
    .byte $0F,$10,$0D,$0E                                       ; D7DC step 7
; animated-tile type 6: 8 steps (30 frames each) x 4 bytes = which 16-byte tile of the 0500 buffer goes to tiles 3,2,1,0 (read from byte 3 down)
AnimTilesTickSteps_6:
    .byte $01,$02,$03,$04                                       ; D7E0 step 0
    .byte $05,$06,$07,$08                                       ; D7E4 step 1
    .byte $09,$0A,$0B,$0C                                       ; D7E8 step 2
    .byte $0D,$0E,$0F,$10                                       ; D7EC step 3
    .byte $0D,$0E,$0F,$10                                       ; D7F0 step 4
    .byte $09,$0A,$0B,$0C                                       ; D7F4 step 5
    .byte $05,$06,$07,$08                                       ; D7F8 step 6
    .byte $01,$02,$03,$04                                       ; D7FC step 7
; copy of 00:E748: animated-tile type by map (0 = none; 170 maps); AnimTilesTick reads it
AnimTileMapTypes:
    .byte $06,$00,$01,$00,$00,$00,$00,$00,$00,$00,$00,$02,$02,$00,$00,$00; D800
    .byte $00,$00,$00,$00,$00,$00,$00,$02,$00,$00,$00,$00,$00,$00,$00,$00; D810
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$02; D820
    .byte $00,$00,$00,$03,$04,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00; D830
    .byte $00,$00,$00,$00,$00,$00,$05,$00,$00,$00,$00,$00,$00,$00,$00,$00; D840
    .byte $00,$00,$00,$00,$00,$06,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00; D850
    .res 74, $00                                                    ; D860
; 6 unused bytes (A9 00 would be lda #0; nothing reaches them)
    .byte $A9,$00,$00,$00,$00,$00                                   ; D8AA
; 5C
NewlineCheck:
    lda  #$01                       ; D8B0
    sta  $53                        ; D8B2
    lda  $0D                        ; D8B4
    cmp  #$5C                       ; D8B6
    bne  @done                      ; D8B8
    lda  #$00                       ; D8BA
@loop:
    cmp  zp_text_cursor             ; D8BC
    bcs  @skip                      ; D8BE
    clc                             ; D8C0
    adc  #$14                       ; D8C1
    jmp  @loop                      ; D8C3

@skip:
    sec                             ; D8C6
    sbc  #$02                       ; D8C7
    sta  zp_text_cursor             ; D8C9
@done:
    rts                             ; D8CB

    .res 20, $00                                                    ; D8CC
; dead code: nothing jumps or calls here
Dead_D8E0:
    lda  $11                        ; D8E0
    asl  a                          ; D8E2
    asl  a                          ; D8E3
    asl  a                          ; D8E4
    asl  a                          ; D8E5
    asl  a                          ; D8E6
    sta  $01C0                      ; D8E7
    lda  $0703                      ; D8EA
    sec                             ; D8ED
    sbc  $01C0                      ; D8EE
    sta  $0703                      ; D8F1
    lda  $0702                      ; D8F4
    sbc  #$00                       ; D8F7
    sta  $0702                      ; D8F9
    lda  zp_text_cursor             ; D8FC
    rts                             ; D8FE

    .res 17, $00                                                    ; D8FF
CursorWrap:
    lda  zp_text_cursor             ; D910
    ldy  #$00                       ; D912
@loop:
    cmp  #$14                       ; D914
    bcc  @skip                      ; D916
    sec                             ; D918
    sbc  #$14                       ; D919
    iny                             ; D91B
    jmp  @loop                      ; D91C

@skip:
    tya                             ; D91F
    ldy  #$00                       ; D920
    sta  $11                        ; D922
    asl  a                          ; D924
    asl  a                          ; D925
    clc                             ; D926
    adc  $11                        ; D927
    asl  a                          ; D929
    asl  a                          ; D92A
    sta  $D8                        ; D92B
    lda  zp_text_cursor             ; D92D
    sec                             ; D92F
    sbc  $D8                        ; D930
    sta  $D8                        ; D932
    cmp  #$13                       ; D934
    bne  @done                      ; D936
    clc                             ; D938
    lda  #$00                       ; D939
    sta  $D8                        ; D93B
    lda  $11                        ; D93D
    adc  #$01                       ; D93F
    sta  $11                        ; D941
    lda  zp_text_cursor             ; D943
    adc  #$01                       ; D945
    sta  zp_text_cursor             ; D947
@done:
    rts                             ; D949

    .res 22, $00                                                    ; D94A
QueueCharAttrBits:
    lda  $11                        ; D960
    beq  @skip3                     ; D962
    tay                             ; D964
@loop:
    lda  $0702                      ; D965
    and  #$0F                       ; D968
    asl  a                          ; D96A
    asl  a                          ; D96B
    asl  a                          ; D96C
    asl  a                          ; D96D
    sta  $0704                      ; D96E
    lda  $0703                      ; D971
    and  #$F0                       ; D974
    lsr  a                          ; D976
    lsr  a                          ; D977
    lsr  a                          ; D978
    lsr  a                          ; D979
    ora  $0704                      ; D97A
    sta  $0704                      ; D97D
    lda  $0704                      ; D980
    and  #$3E                       ; D983
    bne  @skip                      ; D985
    lda  $0704                      ; D987
    eor  #$BA                       ; D98A
    jmp  @skip2                     ; D98C

@skip:
    lda  $0704                      ; D98F
    sec                             ; D992
    sbc  #$02                       ; D993
@skip2:
    sta  $0704                      ; D995
    lda  #$00                       ; D998
    sta  $0705                      ; D99A
    lda  $0704                      ; D99D
    lsr  a                          ; D9A0
    ror  $0705                      ; D9A1
    lsr  a                          ; D9A4
    ror  $0705                      ; D9A5
    lsr  a                          ; D9A8
    ror  $0705                      ; D9A9
    lsr  a                          ; D9AC
    ror  $0705                      ; D9AD
    sta  $0704                      ; D9B0
    lda  $0702                      ; D9B3
    and  #$F0                       ; D9B6
    ora  $0704                      ; D9B8
    sta  $0702                      ; D9BB
    lda  $0703                      ; D9BE
    and  #$0F                       ; D9C1
    ora  $0705                      ; D9C3
    sta  $0703                      ; D9C6
    dey                             ; D9C9
    bne  @loop                      ; D9CA
@skip3:
    lda  zp_text_cursor             ; D9CC
    rts                             ; D9CE

    .byte $00                                                       ; D9CF
Song_03:
    .byte $FF,$00,<(Song_03_ch0-Song_03),>(Song_03_ch0-Song_03),$01,<(Song_03_ch1-Song_03),>(Song_03_ch1-Song_03),$02,<(Song_03_ch2-Song_03),>(Song_03_ch2-Song_03),$03,<(Song_03_ch3-Song_03),>(Song_03_ch3-Song_03),$FF; D9D0 song 3 header: ch0 +000E, ch1 +009F, ch2 +013E, ch3 +01C7
Song_03_ch0:
    TEMPO $47                               ; D9DE
    GATE $FF                                ; D9E0
    VOL $6D                                 ; D9E2
    INSTR $03, $00                          ; D9E4
    VIBRATO $07, $00, $1E, $78              ; D9E7
    TRANSPOSE $00                           ; D9EC
    RELTIME $06                             ; D9EE
    INSTR $03, $01                          ; D9F0
    TRANSPOSE $0C                           ; D9F3
    L8                                      ; D9F5
    L5                                      ; D9F6
    NOTE F5                                 ; D9F7 F6
    L2                                      ; D9F8
    NOTE G5                                 ; D9F9 G6
    NOTE A5                                 ; D9FA A6
    L4                                      ; D9FB
    NOTE E6                                 ; D9FC E7
    L6                                      ; D9FD
    NOTE D6                                 ; D9FE D7
    L2                                      ; D9FF
    NOTE F5                                 ; DA00 F6
    NOTE G5                                 ; DA01 G6
    NOTE A5                                 ; DA02 A6
    NOTE C6                                 ; DA03 C7
    NOTE As5                                ; DA04 As6
    NOTE F5                                 ; DA05 F6
    NOTE G5                                 ; DA06 G6
    L4                                      ; DA07
    NOTE F5                                 ; DA08 F6
    L2                                      ; DA09
    NOTE G5                                 ; DA0A G6
    NOTE A5                                 ; DA0B A6
    L4                                      ; DA0C
    NOTE E6                                 ; DA0D E7
    L6                                      ; DA0E
    NOTE D6                                 ; DA0F D7
    L2                                      ; DA10
    NOTE F5                                 ; DA11 F6
    NOTE G5                                 ; DA12 G6
    NOTE A5                                 ; DA13 A6
    L4                                      ; DA14
    NOTE C6                                 ; DA15 C7
    L2                                      ; DA16
    NOTE As5                                ; DA17 As6
    NOTE D5                                 ; DA18 D6
    L6                                      ; DA19
    NOTE A5                                 ; DA1A A6
    L2                                      ; DA1B
    NOTE G5                                 ; DA1C G6
    L4                                      ; DA1D
    NOTE F5                                 ; DA1E F6
    NOTE E5                                 ; DA1F E6
    L10                                     ; DA20
    REST                                    ; DA21
    L2                                      ; DA22
    NOTE A5                                 ; DA23 A6
    NOTE As5                                ; DA24 As6
    NOTE A5                                 ; DA25 A6
    L1                                      ; DA26
    NOTE A5                                 ; DA27 A6
    NOTE G5                                 ; DA28 G6
    NOTE G5                                 ; DA29 G6
    NOTE A5                                 ; DA2A A6
    L8                                      ; DA2B
    NOTE As5                                ; DA2C As6
    L2                                      ; DA2D
    REST                                    ; DA2E
    L1                                      ; DA2F
    NOTE A5                                 ; DA30 A6
    NOTE G5                                 ; DA31 G6
    NOTE F5                                 ; DA32 F6
    NOTE G5                                 ; DA33 G6
    L12                                     ; DA34
    NOTE A5                                 ; DA35 A6
    L2                                      ; DA36
    REST                                    ; DA37
    L1                                      ; DA38
    NOTE C6                                 ; DA39 C7
    NOTE As5                                ; DA3A As6
    NOTE C6                                 ; DA3B C7
    NOTE D6                                 ; DA3C D7
    L8                                      ; DA3D
    NOTE F5                                 ; DA3E F6
    L2                                      ; DA3F
    NOTE F5                                 ; DA40 F6
    NOTE G5                                 ; DA41 G6
    L11                                     ; DA42
    NOTE A5                                 ; DA43 A6
    L1                                      ; DA44
    REST                                    ; DA45
    NOTE A5                                 ; DA46 A6
    NOTE As5                                ; DA47 As6
    NOTE A5                                 ; DA48 A6
    NOTE A5                                 ; DA49 A6
    NOTE G5                                 ; DA4A G6
    NOTE G5                                 ; DA4B G6
    NOTE A5                                 ; DA4C A6
    L8                                      ; DA4D
    NOTE As5                                ; DA4E As6
    L1                                      ; DA4F
    REST                                    ; DA50
    REST                                    ; DA51
    NOTE A5                                 ; DA52 A6
    NOTE G5                                 ; DA53 G6
    L4                                      ; DA54
    NOTE D5                                 ; DA55 D6
    L2                                      ; DA56
    NOTE E5                                 ; DA57 E6
    NOTE F5                                 ; DA58 F6
    L4                                      ; DA59
    NOTE D6                                 ; DA5A D7
    NOTE A5                                 ; DA5B A6
    L1                                      ; DA5C
    NOTE F6                                 ; DA5D F7
    NOTE E6                                 ; DA5E E7
    NOTE E6                                 ; DA5F E7
    NOTE D6                                 ; DA60 D7
    L8                                      ; DA61
    NOTE D6                                 ; DA62 D7
    L1                                      ; DA63
    REST                                    ; DA64
    NOTE D6                                 ; DA65 D7
    NOTE E6                                 ; DA66 E7
    NOTE D6                                 ; DA67 D7
    NOTE C6                                 ; DA68 C7
    NOTE G5                                 ; DA69 G6
    NOTE G5                                 ; DA6A G6
    NOTE A5                                 ; DA6B A6
    L13                                     ; DA6C
    NOTE As5                                ; DA6D As6
    END_SONG                                ; DA6E
Song_03_ch1:
    TEMPO $47                               ; DA6F
    GATE $FF                                ; DA71
    VOL $66                                 ; DA73
    INSTR $03, $00                          ; DA75
    VIBRATO $07, $00, $1E, $78              ; DA78
    TRANSPOSE $00                           ; DA7D
    RELTIME $06                             ; DA7F
    INSTR $03, $01                          ; DA81
    TRANSPOSE $0C                           ; DA84
    L8                                      ; DA86
    L5                                      ; DA87
    NOTE F4                                 ; DA88 F5
    L2                                      ; DA89
    NOTE G4                                 ; DA8A G5
    NOTE A4                                 ; DA8B A5
    L4                                      ; DA8C
    NOTE E5                                 ; DA8D E6
    L6                                      ; DA8E
    NOTE D5                                 ; DA8F D6
    L2                                      ; DA90
    NOTE F4                                 ; DA91 F5
    NOTE G4                                 ; DA92 G5
    NOTE A4                                 ; DA93 A5
    NOTE C5                                 ; DA94 C6
    NOTE As4                                ; DA95 As5
    NOTE F4                                 ; DA96 F5
    NOTE G4                                 ; DA97 G5
    L4                                      ; DA98
    NOTE F4                                 ; DA99 F5
    L2                                      ; DA9A
    NOTE G4                                 ; DA9B G5
    NOTE A4                                 ; DA9C A5
    L4                                      ; DA9D
    NOTE E5                                 ; DA9E E6
    L6                                      ; DA9F
    NOTE D5                                 ; DAA0 D6
    L2                                      ; DAA1
    NOTE F4                                 ; DAA2 F5
    NOTE G4                                 ; DAA3 G5
    NOTE A4                                 ; DAA4 A5
    L4                                      ; DAA5
    NOTE C5                                 ; DAA6 C6
    L2                                      ; DAA7
    NOTE As4                                ; DAA8 As5
    NOTE D4                                 ; DAA9 D5
    L6                                      ; DAAA
    NOTE A4                                 ; DAAB A5
    L2                                      ; DAAC
    NOTE G4                                 ; DAAD G5
    L4                                      ; DAAE
    NOTE F4                                 ; DAAF F5
    NOTE E4                                 ; DAB0 E5
Song_03_loop1:
    L1                                      ; DAB1
    REST                                    ; DAB2
    NOTE F4                                 ; DAB3 F5
    NOTE A4                                 ; DAB4 A5
    NOTE F4                                 ; DAB5 F5
    LOOP_A $04, Song_03_loop1-Song_03       ; DAB6
Song_03_loop2:
    NOTE G3                                 ; DABA G4
    NOTE D4                                 ; DABB D5
    NOTE G4                                 ; DABC G5
    NOTE D4                                 ; DABD D5
    LOOP_B $04, Song_03_loop2-Song_03       ; DABE
    REST                                    ; DAC2
Song_03_loop3:
    NOTE C4                                 ; DAC3 C5
    NOTE F4                                 ; DAC4 F5
    NOTE C4                                 ; DAC5 C5
    NOTE F3                                 ; DAC6 F4
    LOOP_A $03, Song_03_loop3-Song_03       ; DAC7
    NOTE C4                                 ; DACB C5
    NOTE F4                                 ; DACC F5
    NOTE C4                                 ; DACD C5
    NOTE As3                                ; DACE As4
    NOTE D4                                 ; DACF D5
    NOTE F4                                 ; DAD0 F5
    NOTE D4                                 ; DAD1 D5
    NOTE As3                                ; DAD2 As4
    NOTE D4                                 ; DAD3 D5
    NOTE F4                                 ; DAD4 F5
    NOTE D4                                 ; DAD5 D5
    REST                                    ; DAD6
    NOTE F4                                 ; DAD7 F5
    NOTE As4                                ; DAD8 As5
    NOTE F4                                 ; DAD9 F5
    REST                                    ; DADA
    NOTE F4                                 ; DADB F5
    NOTE As4                                ; DADC As5
    NOTE F4                                 ; DADD F5
    L4                                      ; DADE
    NOTE C4                                 ; DADF C5
    L2                                      ; DAE0
    NOTE F4                                 ; DAE1 F5
    NOTE A4                                 ; DAE2 A5
    L4                                      ; DAE3
    NOTE E4                                 ; DAE4 E5
    L12                                     ; DAE5
    NOTE F4                                 ; DAE6 F5
    L1                                      ; DAE7
    REST                                    ; DAE8
    NOTE G4                                 ; DAE9 G5
    NOTE As4                                ; DAEA As5
    NOTE G4                                 ; DAEB G5
    REST                                    ; DAEC
    NOTE G4                                 ; DAED G5
    NOTE As4                                ; DAEE As5
    NOTE G4                                 ; DAEF G5
    REST                                    ; DAF0
    NOTE F4                                 ; DAF1 F5
    NOTE A4                                 ; DAF2 A5
    NOTE F4                                 ; DAF3 F5
    REST                                    ; DAF4
    NOTE F4                                 ; DAF5 F5
    NOTE A4                                 ; DAF6 A5
    NOTE F4                                 ; DAF7 F5
    REST                                    ; DAF8
    NOTE F4                                 ; DAF9 F5
    NOTE A4                                 ; DAFA A5
    NOTE F4                                 ; DAFB F5
    REST                                    ; DAFC
    NOTE F4                                 ; DAFD F5
    NOTE A4                                 ; DAFE A5
    NOTE F4                                 ; DAFF F5
    L4                                      ; DB00
    NOTE D4                                 ; DB01 D5
    L2                                      ; DB02
    NOTE F4                                 ; DB03 F5
    NOTE C5                                 ; DB04 C6
    L8                                      ; DB05
    NOTE As4                                ; DB06 As5
    L3                                      ; DB07
    NOTE G4                                 ; DB08 G5
    L1                                      ; DB09
    NOTE F4                                 ; DB0A F5
    L13                                     ; DB0B
    NOTE E4                                 ; DB0C E5
    END_SONG                                ; DB0D
Song_03_ch2:
    TEMPO $47                               ; DB0E
    GATE $FF                                ; DB10
    VOL $6D                                 ; DB12
    INSTR $03, $00                          ; DB14
    VIBRATO $07, $00, $1E, $78              ; DB17
    TRANSPOSE $00                           ; DB1C
    RELTIME $06                             ; DB1E
    INSTR $03, $01                          ; DB20
    TRANSPOSE $0C                           ; DB23
    L8                                      ; DB25
    L9                                      ; DB26
    NOTE F3                                 ; DB27
    L8                                      ; DB28
    NOTE D3                                 ; DB29
    NOTE F3                                 ; DB2A
    L4                                      ; DB2B
    NOTE Cs3                                ; DB2C
    NOTE Ds3                                ; DB2D
    L8                                      ; DB2E
    NOTE F3                                 ; DB2F
    NOTE D3                                 ; DB30
    NOTE F3                                 ; DB31
    NOTE As2                                ; DB32
    NOTE G3                                 ; DB33
    NOTE C3                                 ; DB34
    L1                                      ; DB35
Song_03_loop4:
    NOTE F3                                 ; DB36
    NOTE C4                                 ; DB37
    NOTE F4                                 ; DB38
    NOTE C4                                 ; DB39
    LOOP_A $04, Song_03_loop4-Song_03       ; DB3A
    L16                                     ; DB3E
    NOTE D4                                 ; DB3F
    L4                                      ; DB40
    NOTE F3                                 ; DB41
    L2                                      ; DB42
    NOTE G3                                 ; DB43
    NOTE A3                                 ; DB44
    L4                                      ; DB45
    NOTE E4                                 ; DB46
    L12                                     ; DB47
    NOTE D4                                 ; DB48
    L1                                      ; DB49
    NOTE As3                                ; DB4A
    NOTE D4                                 ; DB4B
    NOTE F4                                 ; DB4C
    NOTE D4                                 ; DB4D
    NOTE As3                                ; DB4E
    NOTE D4                                 ; DB4F
    NOTE F4                                 ; DB50
    NOTE D4                                 ; DB51
    NOTE F3                                 ; DB52
    NOTE C4                                 ; DB53
    NOTE F4                                 ; DB54
    NOTE C4                                 ; DB55
    NOTE F3                                 ; DB56
    NOTE C4                                 ; DB57
    NOTE F4                                 ; DB58
    NOTE C4                                 ; DB59
    NOTE F3                                 ; DB5A
    NOTE C4                                 ; DB5B
    NOTE F4                                 ; DB5C
    NOTE C4                                 ; DB5D
    NOTE F3                                 ; DB5E
    NOTE C4                                 ; DB5F
    NOTE F4                                 ; DB60
    NOTE C4                                 ; DB61
    NOTE G3                                 ; DB62
    NOTE As3                                ; DB63
    NOTE D4                                 ; DB64
    NOTE As3                                ; DB65
    NOTE G3                                 ; DB66
    NOTE As3                                ; DB67
    NOTE D4                                 ; DB68
    NOTE As3                                ; DB69
    NOTE G3                                 ; DB6A
    NOTE As3                                ; DB6B
    NOTE D4                                 ; DB6C
    NOTE As3                                ; DB6D
    NOTE G3                                 ; DB6E
    NOTE As3                                ; DB6F
    NOTE D4                                 ; DB70
    NOTE As3                                ; DB71
    NOTE D3                                 ; DB72
    NOTE A3                                 ; DB73
    NOTE D4                                 ; DB74
    NOTE A3                                 ; DB75
    NOTE D3                                 ; DB76
    NOTE A3                                 ; DB77
    NOTE D4                                 ; DB78
    NOTE A3                                 ; DB79
    NOTE D3                                 ; DB7A
    NOTE A3                                 ; DB7B
    NOTE D4                                 ; DB7C
    NOTE A3                                 ; DB7D
    NOTE D3                                 ; DB7E
    NOTE A3                                 ; DB7F
    NOTE D4                                 ; DB80
    NOTE A3                                 ; DB81
    L10                                     ; DB82
    NOTE As2                                ; DB83
    L2                                      ; DB84
    NOTE As3                                ; DB85
    NOTE C4                                 ; DB86
    NOTE D4                                 ; DB87
    L3                                      ; DB88
    NOTE E4                                 ; DB89
    L1                                      ; DB8A
    NOTE C4                                 ; DB8B
    L3                                      ; DB8C
    NOTE As3                                ; DB8D
    L1                                      ; DB8E
    NOTE A3                                 ; DB8F
    L3                                      ; DB90
    NOTE G3                                 ; DB91
    L1                                      ; DB92
    NOTE F3                                 ; DB93
    L5                                      ; DB94
    NOTE E3                                 ; DB95
    END_SONG                                ; DB96
Song_03_ch3:
    TEMPO $47                               ; DB97
    GATE $FF                                ; DB99
    VOL $6D                                 ; DB9B
    INSTR $03, $00                          ; DB9D
    VIBRATO_5 $07, $00, $1E, $78, $D8       ; DBA0
    L0                                      ; DBA6
    RELTIME $06                             ; DBA7
    INSTR $03, $01                          ; DBA9
    TRANSPOSE $0C                           ; DBAC
    L8                                      ; DBAE
    L63                                     ; DBAF
    REST                                    ; DBB0
    REST                                    ; DBB1
    REST                                    ; DBB2
    REST                                    ; DBB3
    REST                                    ; DBB4
    END_SONG                                ; DBB5
Song_04:
    .byte $FF,$00,<(Song_04_ch0-Song_04),>(Song_04_ch0-Song_04),$01,<(Song_04_ch1-Song_04),>(Song_04_ch1-Song_04),$02,<(Song_04_ch2-Song_04),>(Song_04_ch2-Song_04),$03,<(Song_04_ch3-Song_04),>(Song_04_ch3-Song_04),$FF; DBB6 song 4 header: ch0 +000E, ch1 +0062, ch2 +00BB, ch3 +00D6
Song_04_ch0:
    TEMPO $C8                               ; DBC4
    GATE $FF                                ; DBC6
    VOL $6E                                 ; DBC8
    INSTR $03, $00                          ; DBCA
    VIBRATO $07, $00, $1E, $78              ; DBCD
    TRANSPOSE $00                           ; DBD2
    RELTIME $06                             ; DBD4
    INSTR $03, $01                          ; DBD6
    TRANSPOSE $00                           ; DBD9
    L4                                      ; DBDB
    NOTE As5                                ; DBDC
    NOTE Gs5                                ; DBDD
    NOTE G5                                 ; DBDE
    NOTE Gs5                                ; DBDF
    L8                                      ; DBE0
    NOTE As5                                ; DBE1
    L4                                      ; DBE2
    NOTE C5                                 ; DBE3
    NOTE Ds5                                ; DBE4
    NOTE G5                                 ; DBE5
    NOTE F5                                 ; DBE6
    L20                                     ; DBE7
    NOTE F5                                 ; DBE8
    L4                                      ; DBE9
    REST                                    ; DBEA
    NOTE F5                                 ; DBEB
    NOTE C6                                 ; DBEC
    NOTE As5                                ; DBED
    NOTE Gs5                                ; DBEE
    L12                                     ; DBEF
    NOTE As5                                ; DBF0
    L2                                      ; DBF1
    NOTE C6                                 ; DBF2
    NOTE D6                                 ; DBF3
    L4                                      ; DBF4
    NOTE Ds6                                ; DBF5
    NOTE C6                                 ; DBF6
    L20                                     ; DBF7
    NOTE C6                                 ; DBF8
    L4                                      ; DBF9
    REST                                    ; DBFA
    NOTE C6                                 ; DBFB
    NOTE Cs6                                ; DBFC
    NOTE C6                                 ; DBFD
    NOTE As5                                ; DBFE
    L12                                     ; DBFF
    NOTE Gs5                                ; DC00
    L4                                      ; DC01
    NOTE As5                                ; DC02
    NOTE C6                                 ; DC03
    NOTE C5                                 ; DC04
    NOTE Cs5                                ; DC05
    NOTE Ds5                                ; DC06
    NOTE G5                                 ; DC07
    L12                                     ; DC08
    NOTE F5                                 ; DC09
    L4                                      ; DC0A
    NOTE F5                                 ; DC0B
    NOTE C6                                 ; DC0C
    NOTE As5                                ; DC0D
    NOTE Gs5                                ; DC0E
    L12                                     ; DC0F
    NOTE As5                                ; DC10
    L8                                      ; DC11
    NOTE G5                                 ; DC12
    L24                                     ; DC13
    NOTE Gs5                                ; DC14
    L4                                      ; DC15
    REST                                    ; DC16
    END_SONG                                ; DC17
Song_04_ch1:
    TEMPO $FE                               ; DC18
    GATE $FF                                ; DC1A
    VOL $0E                                 ; DC1C
    INSTR $03, $00                          ; DC1E
    VIBRATO $07, $00, $1E, $78              ; DC21
    TRANSPOSE $00                           ; DC26
    RELTIME $06                             ; DC28
    INSTR $03, $01                          ; DC2A
    TRANSPOSE $00                           ; DC2D
    L4                                      ; DC2F
    REST                                    ; DC30
    NOTE Gs3                                ; DC31
    NOTE C4                                 ; DC32
    NOTE Gs3                                ; DC33
    NOTE Gs4                                ; DC34
    NOTE Gs3                                ; DC35
    NOTE C4                                 ; DC36
    NOTE Gs3                                ; DC37
    REST                                    ; DC38
    NOTE Gs3                                ; DC39
    NOTE C4                                 ; DC3A
    NOTE Gs3                                ; DC3B
    NOTE F4                                 ; DC3C
    NOTE Gs3                                ; DC3D
    NOTE C4                                 ; DC3E
    NOTE Gs3                                ; DC3F
    REST                                    ; DC40
    NOTE As3                                ; DC41
    NOTE Cs4                                ; DC42
    NOTE F4                                 ; DC43
    REST                                    ; DC44
    NOTE As3                                ; DC45
    NOTE Ds4                                ; DC46
    NOTE G4                                 ; DC47
    REST                                    ; DC48
    NOTE C4                                 ; DC49
    NOTE Ds4                                ; DC4A
    NOTE C4                                 ; DC4B
    NOTE G4                                 ; DC4C
    NOTE C4                                 ; DC4D
    NOTE Ds4                                ; DC4E
    NOTE C4                                 ; DC4F
    REST                                    ; DC50
    NOTE C4                                 ; DC51
    NOTE F4                                 ; DC52
    NOTE Gs4                                ; DC53
    REST                                    ; DC54
    NOTE B3                                 ; DC55
    NOTE E4                                 ; DC56
    NOTE Gs4                                ; DC57
    REST                                    ; DC58
    NOTE Gs3                                ; DC59
    NOTE C4                                 ; DC5A
    NOTE Gs4                                ; DC5B
    REST                                    ; DC5C
    NOTE Gs3                                ; DC5D
    NOTE C4                                 ; DC5E
    NOTE F4                                 ; DC5F
    REST                                    ; DC60
    NOTE As3                                ; DC61
    NOTE Cs4                                ; DC62
    NOTE F4                                 ; DC63
    REST                                    ; DC64
    NOTE As3                                ; DC65
    NOTE Ds4                                ; DC66
    NOTE G4                                 ; DC67
    REST                                    ; DC68
    NOTE Gs3                                ; DC69
    NOTE C4                                 ; DC6A
    NOTE Gs3                                ; DC6B
    NOTE Gs4                                ; DC6C
    NOTE Gs3                                ; DC6D
    NOTE C4                                 ; DC6E
    NOTE Gs3                                ; DC6F
    END_SONG                                ; DC70
Song_04_ch2:
    TEMPO $FE                               ; DC71
    GATE $FF                                ; DC73
    VOL $6E                                 ; DC75
    VIBRATO $07, $00, $1E, $78              ; DC77
    TRANSPOSE $00                           ; DC7C
    RELTIME $06                             ; DC7E
    L32                                     ; DC80
    NOTE C5                                 ; DC81 C4
    NOTE Gs4                                ; DC82 Gs3
    NOTE As4                                ; DC83 As3
    NOTE C5                                 ; DC84 C4
    NOTE Cs5                                ; DC85 Cs4
    NOTE C5                                 ; DC86 C4
    NOTE F5                                 ; DC87 F4
    L16                                     ; DC88
    NOTE E5                                 ; DC89 E4
    NOTE Ds5                                ; DC8A Ds4
    END_SONG                                ; DC8B
Song_04_ch3:
    TEMPO $FE                               ; DC8C
    GATE $FF                                ; DC8E
    VOL $4E                                 ; DC90
    INSTR $45, $00                          ; DC92
    TRANSPOSE $00                           ; DC95
    RELTIME $06                             ; DC97
    L32                                     ; DC99
    REST                                    ; DC9A
    REST                                    ; DC9B
    REST                                    ; DC9C
    REST                                    ; DC9D
    REST                                    ; DC9E
    REST                                    ; DC9F
    REST                                    ; DCA0
    REST                                    ; DCA1
    END_SONG                                ; DCA2
Song_05:
    .byte $FF,$00,<(Song_05_ch0-Song_05),>(Song_05_ch0-Song_05),$01,<(Song_05_ch1-Song_05),>(Song_05_ch1-Song_05),$02,<(Song_05_ch2-Song_05),>(Song_05_ch2-Song_05),$03,<(Song_05_ch3-Song_05),>(Song_05_ch3-Song_05),$FF; DCA3 song 5 header: ch0 +000E, ch1 +004A, ch2 +0074, ch3 +008D
Song_05_ch0:
    TEMPO $CC                               ; DCB1
    GATE $FF                                ; DCB3
    VOL $FF                                 ; DCB5
    INSTR $03, $00                          ; DCB7
    VIBRATO $07, $00, $1E, $78              ; DCBA
    TRANSPOSE $00                           ; DCBF
    RELTIME $06                             ; DCC1
    INSTR $03, $01                          ; DCC3
    TRANSPOSE $0C                           ; DCC6
    L8                                      ; DCC8
    L8                                      ; DCC9
    NOTE C5                                 ; DCCA C6
    NOTE G4                                 ; DCCB G5
    NOTE Gs4                                ; DCCC Gs5
    NOTE Cs5                                ; DCCD Cs6
    L48                                     ; DCCE
    NOTE C5                                 ; DCCF C6
    NOTE C5                                 ; DCD0 C6
    L8                                      ; DCD1
    NOTE Cs3                                ; DCD2 Cs4
    NOTE F3                                 ; DCD3 F4
    NOTE G3                                 ; DCD4 G4
    L24                                     ; DCD5
    NOTE B3                                 ; DCD6 B4
    L16                                     ; DCD7
    NOTE As4                                ; DCD8 As5
    L63                                     ; DCD9
    NOTE A4                                 ; DCDA A5
    L8                                      ; DCDB
    NOTE Cs3                                ; DCDC Cs4
    NOTE F3                                 ; DCDD F4
    NOTE G3                                 ; DCDE G4
    NOTE B3                                 ; DCDF B4
    NOTE As3                                ; DCE0 As4
    NOTE G3                                 ; DCE1 G4
    NOTE F4                                 ; DCE2 F5
    NOTE E4                                 ; DCE3 E5
    L32                                     ; DCE4
    NOTE As5                                ; DCE5 As6
    NOTE A5                                 ; DCE6 A6
    NOTE Gs5                                ; DCE7 Gs6
    NOTE G5                                 ; DCE8 G6
    L32                                     ; DCE9
    NOTE Fs5                                ; DCEA Fs6
    NOTE Fs5                                ; DCEB Fs6
    END_SONG                                ; DCEC
Song_05_ch1:
    TEMPO $CC                               ; DCED
    GATE $FF                                ; DCEF
    VOL $FF                                 ; DCF1
    INSTR $03, $00                          ; DCF3
    VIBRATO $07, $00, $1E, $78              ; DCF6
    TRANSPOSE $00                           ; DCFB
    RELTIME $06                             ; DCFD
    INSTR $03, $01                          ; DCFF
    TRANSPOSE $0C                           ; DD02
    L8                                      ; DD04
    L44                                     ; DD05
    REST                                    ; DD06
    REST                                    ; DD07
    REST                                    ; DD08
    REST                                    ; DD09
    L40                                     ; DD0A
    NOTE F4                                 ; DD0B F5
    NOTE F4                                 ; DD0C F5
    L63                                     ; DD0D
    REST                                    ; DD0E
    L32                                     ; DD0F
    NOTE D5                                 ; DD10 D6
    NOTE Cs5                                ; DD11 Cs6
    NOTE C5                                 ; DD12 C6
    NOTE B4                                 ; DD13 B5
    L63                                     ; DD14
    NOTE As4                                ; DD15 As5
    END_SONG                                ; DD16
Song_05_ch2:
    TEMPO $CC                               ; DD17
    GATE $FF                                ; DD19
    VOL $FF                                 ; DD1B
    VIBRATO $07, $00, $1E, $78              ; DD1D
    TRANSPOSE $00                           ; DD22
    RELTIME $06                             ; DD24
    TRANSPOSE $0C                           ; DD26
    L8                                      ; DD28
Song_05_loop1:
    L63                                     ; DD29
    REST                                    ; DD2A
    LOOP_A $09, Song_05_loop1-Song_05       ; DD2B
    END_SONG                                ; DD2F
Song_05_ch3:
    TEMPO $CC                               ; DD30
    GATE $FF                                ; DD32
    VOL $FF                                 ; DD34
    INSTR $03, $00                          ; DD36
    RELTIME $06                             ; DD39
    INSTR $03, $01                          ; DD3B
    TRANSPOSE $0C                           ; DD3E
    L8                                      ; DD40
Song_05_loop2:
    L63                                     ; DD41
    REST                                    ; DD42
    LOOP_A $09, Song_05_loop2-Song_05       ; DD43
    END_SONG                                ; DD47
    .res 151, $00                                                   ; DD48
Song_09:
    .byte $FF,$00,<(Song_09_ch0-Song_09),>(Song_09_ch0-Song_09),$01,<(Song_09_ch1-Song_09),>(Song_09_ch1-Song_09),$02,<(Song_09_ch2-Song_09),>(Song_09_ch2-Song_09),$03,<(Song_09_ch3-Song_09),>(Song_09_ch3-Song_09),$FF; DDDF song 9 header: ch0 +000E, ch1 +00F1, ch2 +0213, ch3 +032D
Song_09_ch0:
    TEMPO $69                               ; DDED
    GATE $FF                                ; DDEF
    VOL $4E                                 ; DDF1
    INSTR $03, $00                          ; DDF3
    VIBRATO $07, $00, $1E, $78              ; DDF6
    TRANSPOSE $00                           ; DDFB
    RELTIME $06                             ; DDFD
    INSTR $03, $01                          ; DDFF
    TRANSPOSE $00                           ; DE02
    L2                                      ; DE04
    NOTE F5                                 ; DE05
    NOTE F5                                 ; DE06
    L3                                      ; DE07
    NOTE F5                                 ; DE08
    L1                                      ; DE09
    NOTE Ds5                                ; DE0A
    NOTE F5                                 ; DE0B
    L3                                      ; DE0C
    NOTE Gs5                                ; DE0D
    L1                                      ; DE0E
    NOTE Gs5                                ; DE0F
    NOTE As5                                ; DE10
    NOTE Gs5                                ; DE11
    L2                                      ; DE12
    NOTE C6                                 ; DE13
    NOTE C6                                 ; DE14
    L1                                      ; DE15
    NOTE C6                                 ; DE16
    NOTE As5                                ; DE17
    NOTE Gs5                                ; DE18
    L2                                      ; DE19
    NOTE As5                                ; DE1A
    L6                                      ; DE1B
    NOTE C6                                 ; DE1C
    L1                                      ; DE1D
    REST                                    ; DE1E
    L3                                      ; DE1F
    NOTE As5                                ; DE20
    L1                                      ; DE21
    NOTE Gs5                                ; DE22
    NOTE As5                                ; DE23
    L3                                      ; DE24
    NOTE C6                                 ; DE25
    L1                                      ; DE26
    NOTE Gs5                                ; DE27
    NOTE F5                                 ; DE28
    L4                                      ; DE29
    NOTE F5                                 ; DE2A
    L2                                      ; DE2B
    NOTE Ds5                                ; DE2C
    L1                                      ; DE2D
    NOTE Gs5                                ; DE2E
    NOTE F5                                 ; DE2F
    NOTE Ds5                                ; DE30
    L13                                     ; DE31
    NOTE F5                                 ; DE32
    L12                                     ; DE33
    REST                                    ; DE34
    L2                                      ; DE35
    NOTE C5                                 ; DE36
    NOTE Ds5                                ; DE37
    NOTE F5                                 ; DE38
    NOTE F5                                 ; DE39
    L3                                      ; DE3A
    NOTE F5                                 ; DE3B
    L1                                      ; DE3C
    NOTE Ds5                                ; DE3D
    NOTE F5                                 ; DE3E
    L3                                      ; DE3F
    NOTE Gs5                                ; DE40
    L1                                      ; DE41
    REST                                    ; DE42
    NOTE Gs5                                ; DE43
    NOTE As5                                ; DE44
    NOTE Gs5                                ; DE45
    L2                                      ; DE46
    NOTE C6                                 ; DE47
    NOTE C6                                 ; DE48
    L1                                      ; DE49
    NOTE C6                                 ; DE4A
    NOTE As5                                ; DE4B
    NOTE Gs5                                ; DE4C
    L2                                      ; DE4D
    NOTE As5                                ; DE4E
    L6                                      ; DE4F
    NOTE C6                                 ; DE50
    L1                                      ; DE51
    REST                                    ; DE52
    L3                                      ; DE53
    NOTE As5                                ; DE54
    L1                                      ; DE55
    NOTE Gs5                                ; DE56
    NOTE As5                                ; DE57
    L3                                      ; DE58
    NOTE C6                                 ; DE59
    L1                                      ; DE5A
    NOTE Gs5                                ; DE5B
    NOTE F5                                 ; DE5C
    L4                                      ; DE5D
    NOTE F5                                 ; DE5E
    L2                                      ; DE5F
    NOTE Ds5                                ; DE60
    L1                                      ; DE61
    NOTE Gs5                                ; DE62
    NOTE F5                                 ; DE63
    NOTE Ds5                                ; DE64
    L13                                     ; DE65
    NOTE F5                                 ; DE66
    L12                                     ; DE67
    REST                                    ; DE68
    L2                                      ; DE69
    NOTE C6                                 ; DE6A
    NOTE Ds6                                ; DE6B
    NOTE F6                                 ; DE6C
    NOTE F6                                 ; DE6D
    L1                                      ; DE6E
    NOTE F6                                 ; DE6F
    L2                                      ; DE70
    NOTE G6                                 ; DE71
    L1                                      ; DE72
    NOTE F6                                 ; DE73
    L5                                      ; DE74
    NOTE Ds6                                ; DE75
    L1                                      ; DE76
    REST                                    ; DE77
    NOTE C6                                 ; DE78
    NOTE Ds6                                ; DE79
    L2                                      ; DE7A
    NOTE F6                                 ; DE7B
    NOTE F6                                 ; DE7C
    L1                                      ; DE7D
    NOTE Gs6                                ; DE7E
    L2                                      ; DE7F
    NOTE G6                                 ; DE80
    L1                                      ; DE81
    NOTE F6                                 ; DE82
    L7                                      ; DE83
    NOTE Ds6                                ; DE84
    L1                                      ; DE85
    REST                                    ; DE86
    L3                                      ; DE87
    NOTE As5                                ; DE88
    L1                                      ; DE89
    NOTE Gs5                                ; DE8A
    NOTE As5                                ; DE8B
    L3                                      ; DE8C
    NOTE C6                                 ; DE8D
    NOTE Cs6                                ; DE8E
    L1                                      ; DE8F
    NOTE C6                                 ; DE90
    NOTE Cs6                                ; DE91
    L3                                      ; DE92
    NOTE Ds6                                ; DE93
    L9                                      ; DE94
    NOTE C6                                 ; DE95
    L3                                      ; DE96
    REST                                    ; DE97
    L2                                      ; DE98
    NOTE C6                                 ; DE99
    NOTE Ds6                                ; DE9A
    NOTE F6                                 ; DE9B
    NOTE F6                                 ; DE9C
    L1                                      ; DE9D
    NOTE F6                                 ; DE9E
    L2                                      ; DE9F
    NOTE G6                                 ; DEA0
    L1                                      ; DEA1
    NOTE F6                                 ; DEA2
    L5                                      ; DEA3
    NOTE Ds6                                ; DEA4
    L1                                      ; DEA5
    REST                                    ; DEA6
    NOTE C6                                 ; DEA7
    NOTE Ds6                                ; DEA8
    L2                                      ; DEA9
    NOTE F6                                 ; DEAA
    NOTE F6                                 ; DEAB
    L1                                      ; DEAC
    NOTE Gs6                                ; DEAD
    L2                                      ; DEAE
    NOTE G6                                 ; DEAF
    L1                                      ; DEB0
    NOTE F6                                 ; DEB1
    L7                                      ; DEB2
    NOTE Ds6                                ; DEB3
    L1                                      ; DEB4
    REST                                    ; DEB5
    L3                                      ; DEB6
    NOTE As5                                ; DEB7
    L1                                      ; DEB8
    NOTE Gs5                                ; DEB9
    NOTE As5                                ; DEBA
    L3                                      ; DEBB
    NOTE C6                                 ; DEBC
    NOTE Cs6                                ; DEBD
    L1                                      ; DEBE
    NOTE C6                                 ; DEBF
    NOTE Cs6                                ; DEC0
    L3                                      ; DEC1
    NOTE Ds6                                ; DEC2
    L24                                     ; DEC3
    NOTE F6                                 ; DEC4
    L4                                      ; DEC5
    REST                                    ; DEC6
    L1                                      ; DEC7
    NOTE Gs6                                ; DEC8
    L2                                      ; DEC9
    NOTE Ds6                                ; DECA
    L33                                     ; DECB
    NOTE F6                                 ; DECC
    L32                                     ; DECD
    REST                                    ; DECE
    END_SONG                                ; DECF
Song_09_ch1:
    TEMPO $69                               ; DED0
    GATE $FF                                ; DED2
    VOL $3E                                 ; DED4
    INSTR $03, $00                          ; DED6
    VIBRATO $07, $00, $1E, $78              ; DED9
    TRANSPOSE $00                           ; DEDE
    RELTIME $06                             ; DEE0
    INSTR $03, $01                          ; DEE2
    TRANSPOSE $00                           ; DEE5
    L2                                      ; DEE7
    NOTE F4                                 ; DEE8
    L1                                      ; DEE9
    NOTE C4                                 ; DEEA
    NOTE Ds4                                ; DEEB
    L2                                      ; DEEC
    NOTE Gs4                                ; DEED
    L1                                      ; DEEE
    NOTE C4                                 ; DEEF
    NOTE Ds4                                ; DEF0
    L2                                      ; DEF1
    NOTE F4                                 ; DEF2
    L1                                      ; DEF3
    NOTE C4                                 ; DEF4
    NOTE Ds4                                ; DEF5
    L2                                      ; DEF6
    NOTE Gs4                                ; DEF7
    L1                                      ; DEF8
    NOTE C4                                 ; DEF9
    NOTE Ds4                                ; DEFA
    L2                                      ; DEFB
    NOTE G4                                 ; DEFC
    L1                                      ; DEFD
    NOTE C4                                 ; DEFE
    NOTE Ds4                                ; DEFF
    L2                                      ; DF00
    NOTE C5                                 ; DF01
    L1                                      ; DF02
    NOTE C4                                 ; DF03
    NOTE Ds4                                ; DF04
    L2                                      ; DF05
    NOTE C5                                 ; DF06
    L1                                      ; DF07
    NOTE C4                                 ; DF08
    NOTE Ds4                                ; DF09
    L2                                      ; DF0A
    NOTE F4                                 ; DF0B
    L1                                      ; DF0C
    NOTE C4                                 ; DF0D
    NOTE Ds4                                ; DF0E
    L2                                      ; DF0F
    NOTE As4                                ; DF10
    L1                                      ; DF11
    NOTE As3                                ; DF12
    NOTE Cs4                                ; DF13
    L2                                      ; DF14
    NOTE F4                                 ; DF15
    L1                                      ; DF16
    NOTE As3                                ; DF17
    NOTE Cs4                                ; DF18
    L2                                      ; DF19
    NOTE As4                                ; DF1A
    L1                                      ; DF1B
    NOTE As3                                ; DF1C
    NOTE Cs4                                ; DF1D
    L2                                      ; DF1E
    NOTE F4                                 ; DF1F
    L1                                      ; DF20
    NOTE C4                                 ; DF21
    NOTE Ds4                                ; DF22
    L2                                      ; DF23
    NOTE Gs4                                ; DF24
    L1                                      ; DF25
    NOTE C4                                 ; DF26
    NOTE Ds4                                ; DF27
    L2                                      ; DF28
    NOTE F4                                 ; DF29
    L1                                      ; DF2A
    NOTE C4                                 ; DF2B
    NOTE Ds4                                ; DF2C
    L2                                      ; DF2D
    NOTE Gs4                                ; DF2E
    L1                                      ; DF2F
    NOTE C4                                 ; DF30
    NOTE Ds4                                ; DF31
    L2                                      ; DF32
    NOTE F4                                 ; DF33
    L1                                      ; DF34
    NOTE C4                                 ; DF35
    NOTE Ds4                                ; DF36
    L2                                      ; DF37
    NOTE Gs4                                ; DF38
    L1                                      ; DF39
    NOTE C4                                 ; DF3A
    NOTE Ds4                                ; DF3B
    L2                                      ; DF3C
    NOTE F4                                 ; DF3D
    L1                                      ; DF3E
    NOTE C4                                 ; DF3F
    NOTE Ds4                                ; DF40
    L2                                      ; DF41
    NOTE Gs4                                ; DF42
    L1                                      ; DF43
    NOTE C4                                 ; DF44
    NOTE Ds4                                ; DF45
    L2                                      ; DF46
    NOTE F4                                 ; DF47
    L1                                      ; DF48
    NOTE C4                                 ; DF49
    NOTE Ds4                                ; DF4A
    L2                                      ; DF4B
    NOTE Gs4                                ; DF4C
    L1                                      ; DF4D
    NOTE C4                                 ; DF4E
    NOTE Ds4                                ; DF4F
    L2                                      ; DF50
    NOTE F4                                 ; DF51
    L1                                      ; DF52
    NOTE C4                                 ; DF53
    NOTE Ds4                                ; DF54
    L2                                      ; DF55
    NOTE Gs4                                ; DF56
    L1                                      ; DF57
    NOTE C4                                 ; DF58
    NOTE Ds4                                ; DF59
    L2                                      ; DF5A
    NOTE Gs4                                ; DF5B
    L1                                      ; DF5C
    NOTE C4                                 ; DF5D
    NOTE Ds4                                ; DF5E
    L2                                      ; DF5F
    NOTE C5                                 ; DF60
    L1                                      ; DF61
    NOTE C4                                 ; DF62
    NOTE Ds4                                ; DF63
    L2                                      ; DF64
    NOTE Gs4                                ; DF65
    L1                                      ; DF66
    NOTE C4                                 ; DF67
    NOTE Ds4                                ; DF68
    L2                                      ; DF69
    NOTE C5                                 ; DF6A
    L1                                      ; DF6B
    NOTE C4                                 ; DF6C
    NOTE Ds4                                ; DF6D
    L2                                      ; DF6E
    NOTE F4                                 ; DF6F
    L1                                      ; DF70
    NOTE As3                                ; DF71
    NOTE Cs4                                ; DF72
    L2                                      ; DF73
    NOTE As4                                ; DF74
    L1                                      ; DF75
    NOTE As3                                ; DF76
    NOTE Cs4                                ; DF77
    L2                                      ; DF78
    NOTE F4                                 ; DF79
    L1                                      ; DF7A
    NOTE As3                                ; DF7B
    NOTE Cs4                                ; DF7C
    L2                                      ; DF7D
    NOTE As4                                ; DF7E
    L1                                      ; DF7F
    NOTE As3                                ; DF80
    NOTE Cs4                                ; DF81
    L2                                      ; DF82
    NOTE F4                                 ; DF83
    L1                                      ; DF84
    NOTE C4                                 ; DF85
    NOTE Ds4                                ; DF86
    L2                                      ; DF87
    NOTE Gs4                                ; DF88
    L1                                      ; DF89
    NOTE C4                                 ; DF8A
    NOTE Ds4                                ; DF8B
    L2                                      ; DF8C
    NOTE F4                                 ; DF8D
    L1                                      ; DF8E
    NOTE C4                                 ; DF8F
    NOTE Ds4                                ; DF90
    L2                                      ; DF91
    NOTE Gs4                                ; DF92
    L1                                      ; DF93
    NOTE C4                                 ; DF94
    NOTE Ds4                                ; DF95
    L2                                      ; DF96
    NOTE F4                                 ; DF97
    L1                                      ; DF98
    NOTE C4                                 ; DF99
    NOTE Ds4                                ; DF9A
    L2                                      ; DF9B
    NOTE Gs4                                ; DF9C
    L1                                      ; DF9D
    NOTE C4                                 ; DF9E
    NOTE Ds4                                ; DF9F
    L2                                      ; DFA0
    NOTE F4                                 ; DFA1
    L1                                      ; DFA2
    NOTE C4                                 ; DFA3
    NOTE Ds4                                ; DFA4
    L2                                      ; DFA5
    NOTE Gs4                                ; DFA6
    L3                                      ; DFA7
    NOTE C4                                 ; DFA8
    NOTE Ds4                                ; DFA9
    L4                                      ; DFAA
    NOTE F5                                 ; DFAB
    NOTE C5                                 ; DFAC
    L8                                      ; DFAD
    NOTE Ds5                                ; DFAE
    L4                                      ; DFAF
    NOTE F5                                 ; DFB0
    NOTE C5                                 ; DFB1
    L8                                      ; DFB2
    NOTE Ds5                                ; DFB3
    L2                                      ; DFB4
    NOTE As4                                ; DFB5
    L1                                      ; DFB6
    NOTE Gs4                                ; DFB7
    NOTE As4                                ; DFB8
    L3                                      ; DFB9
    NOTE C5                                 ; DFBA
    NOTE Cs5                                ; DFBB
    L1                                      ; DFBC
    NOTE C5                                 ; DFBD
    NOTE Cs5                                ; DFBE
    L3                                      ; DFBF
    NOTE Ds5                                ; DFC0
    L16                                     ; DFC1
    NOTE C5                                 ; DFC2
    L4                                      ; DFC3
    NOTE F5                                 ; DFC4
    NOTE C5                                 ; DFC5
    L8                                      ; DFC6
    NOTE Ds5                                ; DFC7
    L4                                      ; DFC8
    NOTE F5                                 ; DFC9
    NOTE C5                                 ; DFCA
    L8                                      ; DFCB
    NOTE Ds5                                ; DFCC
    L3                                      ; DFCD
    NOTE As4                                ; DFCE
    L1                                      ; DFCF
    NOTE Gs4                                ; DFD0
    NOTE As4                                ; DFD1
    L3                                      ; DFD2
    NOTE C5                                 ; DFD3
    NOTE Cs5                                ; DFD4
    L1                                      ; DFD5
    NOTE C5                                 ; DFD6
    NOTE Cs5                                ; DFD7
    L3                                      ; DFD8
    NOTE Ds5                                ; DFD9
    L27                                     ; DFDA
    NOTE F5                                 ; DFDB
    L1                                      ; DFDC
    REST                                    ; DFDD
    NOTE F5                                 ; DFDE
    L2                                      ; DFDF
    NOTE F5                                 ; DFE0
    L1                                      ; DFE1
    REST                                    ; DFE2
Song_09_loop1:
    L2                                      ; DFE3
    NOTE F4                                 ; DFE4
    L1                                      ; DFE5
    NOTE C4                                 ; DFE6
    NOTE Ds4                                ; DFE7
    L2                                      ; DFE8
    NOTE Gs4                                ; DFE9
    L1                                      ; DFEA
    NOTE C4                                 ; DFEB
    NOTE Ds4                                ; DFEC
    LOOP_A $08, Song_09_loop1-Song_09       ; DFED
    END_SONG                                ; DFF1
Song_09_ch2:
    TEMPO $69                               ; DFF2
    GATE $FF                                ; DFF4
    VOL $FF                                 ; DFF6
    INSTR $03, $00                          ; DFF8
    VIBRATO $07, $00, $1E, $78              ; DFFB
    TRANSPOSE $00                           ; E000
    RELTIME $06                             ; E002
    INSTR $03, $01                          ; E004
    TRANSPOSE $00                           ; E007
    L1                                      ; E009
    NOTE Ds4                                ; E00A Ds3
    NOTE F4                                 ; E00B F3
    NOTE F4                                 ; E00C F3
    NOTE F4                                 ; E00D F3
    NOTE F4                                 ; E00E F3
    L7                                      ; E00F
    REST                                    ; E010
    L2                                      ; E011
    NOTE F4                                 ; E012 F3
    NOTE Ds4                                ; E013 Ds3
    L1                                      ; E014
    NOTE G4                                 ; E015 G3
    NOTE Gs4                                ; E016 Gs3
    NOTE Gs4                                ; E017 Gs3
    NOTE Gs4                                ; E018 Gs3
    NOTE Gs4                                ; E019 Gs3
    L7                                      ; E01A
    REST                                    ; E01B
    L2                                      ; E01C
    NOTE Gs4                                ; E01D Gs3
    NOTE C5                                 ; E01E C4
    L1                                      ; E01F
    NOTE Gs4                                ; E020 Gs3
    NOTE As4                                ; E021 As3
    NOTE As4                                ; E022
    NOTE As4                                ; E023
    NOTE As4                                ; E024
    L7                                      ; E025
    REST                                    ; E026
    L2                                      ; E027
    NOTE As4                                ; E028
    NOTE Ds4                                ; E029
    L1                                      ; E02A
    NOTE Ds4                                ; E02B
    NOTE F4                                 ; E02C
    NOTE F4                                 ; E02D
    NOTE F4                                 ; E02E
    NOTE F4                                 ; E02F
    L7                                      ; E030
    REST                                    ; E031
    L2                                      ; E032
    NOTE F4                                 ; E033
    NOTE Ds4                                ; E034
    L1                                      ; E035
    NOTE Ds4                                ; E036
    NOTE F4                                 ; E037
    NOTE F4                                 ; E038
    NOTE F4                                 ; E039
    NOTE F4                                 ; E03A
    L7                                      ; E03B
    REST                                    ; E03C
    L2                                      ; E03D
    NOTE F4                                 ; E03E
    NOTE Ds4                                ; E03F
    L1                                      ; E040
    NOTE Ds4                                ; E041
    NOTE F4                                 ; E042
    NOTE F4                                 ; E043
    NOTE F4                                 ; E044
    NOTE F4                                 ; E045
    L7                                      ; E046
    REST                                    ; E047
    L2                                      ; E048
    NOTE F4                                 ; E049
    NOTE Ds4                                ; E04A
    L1                                      ; E04B
    NOTE G4                                 ; E04C
    NOTE Gs4                                ; E04D
    NOTE Gs4                                ; E04E
    NOTE Gs4                                ; E04F
    NOTE Gs4                                ; E050
    L7                                      ; E051
    REST                                    ; E052
    L2                                      ; E053
    NOTE Gs4                                ; E054
    NOTE C5                                 ; E055
    L1                                      ; E056
    NOTE Gs4                                ; E057
    NOTE As4                                ; E058
    NOTE As4                                ; E059
    NOTE As4                                ; E05A
    NOTE As4                                ; E05B
    L7                                      ; E05C
    REST                                    ; E05D
    L2                                      ; E05E
    NOTE As4                                ; E05F
    NOTE Ds4                                ; E060
    L1                                      ; E061
    NOTE Ds4                                ; E062
    NOTE F4                                 ; E063
    NOTE F4                                 ; E064
    NOTE F4                                 ; E065
    NOTE F4                                 ; E066
    L7                                      ; E067
    REST                                    ; E068
    L2                                      ; E069
    NOTE F4                                 ; E06A
    NOTE Ds4                                ; E06B
    L1                                      ; E06C
    NOTE Ds4                                ; E06D
    NOTE F4                                 ; E06E
    NOTE F4                                 ; E06F
    NOTE F4                                 ; E070
    NOTE F4                                 ; E071
    L7                                      ; E072
    REST                                    ; E073
    L2                                      ; E074
    NOTE F4                                 ; E075
    NOTE Ds4                                ; E076
    L1                                      ; E077
    NOTE Ds4                                ; E078
    NOTE F4                                 ; E079
    NOTE F4                                 ; E07A
    NOTE F4                                 ; E07B
    NOTE F4                                 ; E07C
    L7                                      ; E07D
    REST                                    ; E07E
    L2                                      ; E07F
    NOTE C4                                 ; E080
    NOTE Ds4                                ; E081
    L1                                      ; E082
    NOTE Ds4                                ; E083
    NOTE F4                                 ; E084
    NOTE F4                                 ; E085
    NOTE F4                                 ; E086
    NOTE F4                                 ; E087
    L7                                      ; E088
    REST                                    ; E089
    L2                                      ; E08A
    NOTE C4                                 ; E08B
    NOTE Ds4                                ; E08C
    L1                                      ; E08D
    NOTE Gs4                                ; E08E
    NOTE As4                                ; E08F
    NOTE As4                                ; E090
    NOTE As4                                ; E091
    NOTE As4                                ; E092
    L7                                      ; E093
    REST                                    ; E094
    L4                                      ; E095
    NOTE Cs4                                ; E096
    L1                                      ; E097
    NOTE G4                                 ; E098
    NOTE Gs4                                ; E099
    NOTE Gs4                                ; E09A
    NOTE Gs4                                ; E09B
    NOTE Gs4                                ; E09C
    L7                                      ; E09D
    REST                                    ; E09E
    L2                                      ; E09F
    NOTE C4                                 ; E0A0
    NOTE Ds4                                ; E0A1
    L1                                      ; E0A2
    NOTE Ds4                                ; E0A3
    NOTE F4                                 ; E0A4
    NOTE F4                                 ; E0A5
    NOTE F4                                 ; E0A6
    NOTE F4                                 ; E0A7
    L7                                      ; E0A8
    REST                                    ; E0A9
    L2                                      ; E0AA
    NOTE C4                                 ; E0AB
    NOTE Ds4                                ; E0AC
    L1                                      ; E0AD
    NOTE Ds4                                ; E0AE
    NOTE F4                                 ; E0AF
    NOTE F4                                 ; E0B0
    NOTE F4                                 ; E0B1
    NOTE F4                                 ; E0B2
    L7                                      ; E0B3
    REST                                    ; E0B4
    L2                                      ; E0B5
    NOTE C4                                 ; E0B6
    NOTE Ds4                                ; E0B7
    L8                                      ; E0B8
    NOTE As3                                ; E0B9
    L9                                      ; E0BA
    NOTE Cs4                                ; E0BB
    L1                                      ; E0BC
    REST                                    ; E0BD
    NOTE Cs4                                ; E0BE
    NOTE Cs4                                ; E0BF
    L2                                      ; E0C0
    NOTE Cs4                                ; E0C1
    L1                                      ; E0C2
    NOTE Cs4                                ; E0C3
    NOTE Cs4                                ; E0C4
    L2                                      ; E0C5
    NOTE Cs4                                ; E0C6
    L1                                      ; E0C7
    NOTE Cs4                                ; E0C8
    NOTE Cs4                                ; E0C9
    L2                                      ; E0CA
    NOTE Cs4                                ; E0CB
    NOTE Cs4                                ; E0CC
    L2                                      ; E0CD
    NOTE Cs4                                ; E0CE
    L1                                      ; E0CF
    NOTE Cs4                                ; E0D0
    NOTE Cs4                                ; E0D1
    L2                                      ; E0D2
    NOTE Cs4                                ; E0D3
    L1                                      ; E0D4
    NOTE Cs4                                ; E0D5
    NOTE Cs4                                ; E0D6
    L2                                      ; E0D7
    NOTE Cs4                                ; E0D8
    L1                                      ; E0D9
    NOTE Cs4                                ; E0DA
    NOTE Cs4                                ; E0DB
    NOTE Cs4                                ; E0DC
    NOTE As3                                ; E0DD
    NOTE As3                                ; E0DE
    NOTE As3                                ; E0DF
    NOTE Ds4                                ; E0E0
    NOTE F4                                 ; E0E1
    REST                                    ; E0E2
    NOTE F4                                 ; E0E3
    NOTE F4                                 ; E0E4
    L7                                      ; E0E5
    REST                                    ; E0E6
    L2                                      ; E0E7
    NOTE C4                                 ; E0E8
    NOTE Ds4                                ; E0E9
    L1                                      ; E0EA
    NOTE Ds4                                ; E0EB
    NOTE F4                                 ; E0EC
    NOTE F4                                 ; E0ED
    NOTE F4                                 ; E0EE
    NOTE F4                                 ; E0EF
    L7                                      ; E0F0
    REST                                    ; E0F1
    L2                                      ; E0F2
    NOTE C4                                 ; E0F3
    NOTE Ds4                                ; E0F4
    L1                                      ; E0F5
    NOTE Ds4                                ; E0F6
    NOTE F4                                 ; E0F7
    NOTE F4                                 ; E0F8
    NOTE F4                                 ; E0F9
    NOTE F4                                 ; E0FA
    L7                                      ; E0FB
    REST                                    ; E0FC
    L2                                      ; E0FD
    NOTE C4                                 ; E0FE
    NOTE Ds4                                ; E0FF
    L1                                      ; E100
    NOTE Ds4                                ; E101
    NOTE F4                                 ; E102
    NOTE F4                                 ; E103
    NOTE F4                                 ; E104
    NOTE F4                                 ; E105
    L7                                      ; E106
    REST                                    ; E107
    L2                                      ; E108
    NOTE C4                                 ; E109
    NOTE Ds4                                ; E10A
    END_SONG                                ; E10B
Song_09_ch3:
    TEMPO $69                               ; E10C
    GATE $FF                                ; E10E
    VOL $19                                 ; E110
    INSTR $03, $00                          ; E112
    RELTIME $06                             ; E115
    INSTR $03, $01                          ; E117
    TRANSPOSE $00                           ; E11A
Song_09_loop2:
    L63                                     ; E11C
    REST                                    ; E11D
    LOOP_A $3F, Song_09_loop2-Song_09       ; E11E
    END_SONG                                ; E122
Song_0A:
    .byte $FF,$00,<(Song_0A_ch0-Song_0A),>(Song_0A_ch0-Song_0A),$01,<(Song_0A_ch1-Song_0A),>(Song_0A_ch1-Song_0A),$02,<(Song_0A_ch2-Song_0A),>(Song_0A_ch2-Song_0A),$03,<(Song_0A_ch3-Song_0A),>(Song_0A_ch3-Song_0A),$FF; E123 song 10 header: ch0 +000E, ch1 +00CB, ch2 +00F0, ch3 +010F
Song_0A_ch0:
    TEMPO $60                               ; E131
    GATE $FF                                ; E133
    VOL $FF                                 ; E135
    INSTR $03, $00                          ; E137
    VIBRATO $07, $00, $1E, $78              ; E13A
    TRANSPOSE $00                           ; E13F
    RELTIME $06                             ; E141
    INSTR $03, $01                          ; E143
    TRANSPOSE $0C                           ; E146
    L8                                      ; E148
    L2                                      ; E149
    REST                                    ; E14A
    L1                                      ; E14B
    NOTE E5                                 ; E14C E6
    NOTE Ds5                                ; E14D Ds6
    L6                                      ; E14E
    NOTE E5                                 ; E14F E6
    L1                                      ; E150
    NOTE A4                                 ; E151 A5
    NOTE B4                                 ; E152 B5
    L2                                      ; E153
    NOTE Cs5                                ; E154 Cs6
    L1                                      ; E155
    NOTE E5                                 ; E156 E6
    NOTE Ds5                                ; E157 Ds6
    L2                                      ; E158
    NOTE E5                                 ; E159 E6
    L1                                      ; E15A
    NOTE B4                                 ; E15B B5
    NOTE Cs5                                ; E15C Cs6
    L2                                      ; E15D
    NOTE Ds5                                ; E15E Ds6
    L1                                      ; E15F
    NOTE Cs5                                ; E160 Cs6
    NOTE B4                                 ; E161 B5
    NOTE A4                                 ; E162 A5
    NOTE Cs5                                ; E163 Cs6
    NOTE A4                                 ; E164 A5
    NOTE Cs5                                ; E165 Cs6
    L4                                      ; E166
    NOTE Fs4                                ; E167 Fs5
    L2                                      ; E168
    REST                                    ; E169
    NOTE Cs4                                ; E16A Cs5
    NOTE B3                                 ; E16B B4
    NOTE Cs4                                ; E16C Cs5
    NOTE A3                                 ; E16D A4
    NOTE Gs3                                ; E16E Gs4
    NOTE Fs3                                ; E16F Fs4
    NOTE E3                                 ; E170 E4
    NOTE Ds3                                ; E171 Ds4
    NOTE Fs3                                ; E172 Fs4
    NOTE E3                                 ; E173 E4
    NOTE Cs3                                ; E174 Cs4
    NOTE B2                                 ; E175 B3
    NOTE A2                                 ; E176 A3
    NOTE Gs2                                ; E177 Gs3
    NOTE Fs2                                ; E178 Fs3
    L2                                      ; E179
    REST                                    ; E17A
    L1                                      ; E17B
    NOTE E5                                 ; E17C E6
    NOTE Ds5                                ; E17D Ds6
    L6                                      ; E17E
    NOTE E5                                 ; E17F E6
    L1                                      ; E180
    NOTE A4                                 ; E181 A5
    NOTE B4                                 ; E182 B5
    L2                                      ; E183
    NOTE Cs5                                ; E184 Cs6
    L1                                      ; E185
    NOTE E5                                 ; E186 E6
    NOTE Ds5                                ; E187 Ds6
    L2                                      ; E188
    NOTE E5                                 ; E189 E6
    L1                                      ; E18A
    NOTE B4                                 ; E18B B5
    NOTE Cs5                                ; E18C Cs6
    L2                                      ; E18D
    NOTE Ds5                                ; E18E Ds6
    L1                                      ; E18F
    NOTE Cs5                                ; E190 Cs6
    NOTE B4                                 ; E191 B5
    NOTE A4                                 ; E192 A5
    NOTE Cs5                                ; E193 Cs6
    NOTE A4                                 ; E194 A5
    NOTE Cs5                                ; E195 Cs6
    L4                                      ; E196
    NOTE Fs4                                ; E197 Fs5
    L2                                      ; E198
    REST                                    ; E199
    L1                                      ; E19A
    NOTE E3                                 ; E19B E4
    NOTE A3                                 ; E19C A4
    L2                                      ; E19D
    NOTE B3                                 ; E19E B4
    NOTE A3                                 ; E19F A4
    NOTE Gs3                                ; E1A0 Gs4
    L1                                      ; E1A1
    NOTE Fs3                                ; E1A2 Fs4
    NOTE A3                                 ; E1A3 A4
    L2                                      ; E1A4
    NOTE Gs3                                ; E1A5 Gs4
    NOTE E3                                 ; E1A6 E4
    NOTE Ds3                                ; E1A7 Ds4
    L1                                      ; E1A8
    NOTE Cs3                                ; E1A9 Cs4
    NOTE Ds3                                ; E1AA Ds4
    L12                                     ; E1AB
    NOTE E3                                 ; E1AC E4
    L2                                      ; E1AD
    REST                                    ; E1AE
    NOTE A4                                 ; E1AF A5
    NOTE D5                                 ; E1B0 D6
    L2                                      ; E1B1
    NOTE E5                                 ; E1B2 E6
    NOTE D5                                 ; E1B3 D6
    NOTE Cs5                                ; E1B4 Cs6
    L1                                      ; E1B5
    NOTE B4                                 ; E1B6 B5
    NOTE D5                                 ; E1B7 D6
    L2                                      ; E1B8
    NOTE Cs5                                ; E1B9 Cs6
    NOTE A4                                 ; E1BA A5
    NOTE Gs4                                ; E1BB Gs5
    L1                                      ; E1BC
    NOTE Fs4                                ; E1BD Fs5
    NOTE Gs4                                ; E1BE Gs5
    L12                                     ; E1BF
    NOTE A4                                 ; E1C0 A5
    L2                                      ; E1C1
    REST                                    ; E1C2
    L1                                      ; E1C3
    NOTE D5                                 ; E1C4 D6
    NOTE G5                                 ; E1C5 G6
    L2                                      ; E1C6
    NOTE A5                                 ; E1C7 A6
    NOTE G5                                 ; E1C8 G6
    L4                                      ; E1C9
    NOTE Fs5                                ; E1CA Fs6
    L2                                      ; E1CB
    REST                                    ; E1CC
    L1                                      ; E1CD
    NOTE As4                                ; E1CE As5
    NOTE Ds5                                ; E1CF Ds6
    L2                                      ; E1D0
    NOTE F5                                 ; E1D1 F6
    NOTE Ds5                                ; E1D2 Ds6
    L8                                      ; E1D3
    NOTE D5                                 ; E1D4 D6
    L24                                     ; E1D5
    REST                                    ; E1D6
    L1                                      ; E1D7
    NOTE D3                                 ; E1D8 D4
    NOTE E3                                 ; E1D9 E4
    NOTE Fs3                                ; E1DA Fs4
    NOTE Gs3                                ; E1DB Gs4
    NOTE A3                                 ; E1DC A4
    NOTE B3                                 ; E1DD B4
    NOTE Cs4                                ; E1DE Cs5
    NOTE D4                                 ; E1DF D5
    L8                                      ; E1E0
    NOTE Cs4                                ; E1E1 Cs5
    L1                                      ; E1E2
    NOTE D5                                 ; E1E3 D6
    NOTE E5                                 ; E1E4 E6
    NOTE Fs5                                ; E1E5 Fs6
    NOTE Gs5                                ; E1E6 Gs6
    NOTE A5                                 ; E1E7 A6
    NOTE B5                                 ; E1E8 B6
    NOTE Cs6                                ; E1E9 Cs7
    NOTE D6                                 ; E1EA D7
    L8                                      ; E1EB
    NOTE Cs6                                ; E1EC Cs7
    END_SONG                                ; E1ED
Song_0A_ch1:
    TEMPO $60                               ; E1EE
    GATE $FF                                ; E1F0
    VOL $FF                                 ; E1F2
    INSTR $03, $00                          ; E1F4
    VIBRATO $07, $00, $1E, $78              ; E1F7
    TRANSPOSE $00                           ; E1FC
    RELTIME $06                             ; E1FE
    INSTR $03, $01                          ; E200
    TRANSPOSE $0C                           ; E203
    L8                                      ; E205
Song_0A_loop1:
    L2                                      ; E206
    REST                                    ; E207
    L6                                      ; E208
    NOTE B3                                 ; E209 B4
    L2                                      ; E20A
    REST                                    ; E20B
    L6                                      ; E20C
    NOTE Cs4                                ; E20D Cs5
    LOOP_A $11, Song_0A_loop1-Song_0A       ; E20E
    END_SONG                                ; E212
Song_0A_ch2:
    TEMPO $60                               ; E213
    GATE $FF                                ; E215
    VOL $04                                 ; E217
    INSTR $03, $00                          ; E219
    VIBRATO $07, $00, $1E, $78              ; E21C
    TRANSPOSE $00                           ; E221
    RELTIME $06                             ; E223
    INSTR $03, $01                          ; E225
    TRANSPOSE $0C                           ; E228
    L8                                      ; E22A
Song_0A_loop2:
    L8                                      ; E22B
    NOTE Fs3                                ; E22C
    LOOP_B $20, Song_0A_loop2-Song_0A       ; E22D
    END_SONG                                ; E231
Song_0A_ch3:
    TEMPO $60                               ; E232
    GATE $FF                                ; E234
    VOL $0D                                 ; E236
    INSTR $03, $00                          ; E238
    VIBRATO_5 $07, $00, $1E, $78, $D8       ; E23B
    L0                                      ; E241
    RELTIME $06                             ; E242
    INSTR $03, $01                          ; E244
    TRANSPOSE $0C                           ; E247
    L8                                      ; E249
    L63                                     ; E24A
    REST                                    ; E24B
    REST                                    ; E24C
    REST                                    ; E24D
    REST                                    ; E24E
    REST                                    ; E24F
    END_SONG                                ; E250
Song_0B:
    .byte $FF,$00,<(Song_0B_ch0-Song_0B),>(Song_0B_ch0-Song_0B),$01,<(Song_0B_ch1-Song_0B),>(Song_0B_ch1-Song_0B),$02,<(Song_0B_ch2-Song_0B),>(Song_0B_ch2-Song_0B),$03,<(Song_0B_ch3-Song_0B),>(Song_0B_ch3-Song_0B),$FF; E251 song 11 header: ch0 +000E, ch1 +00DB, ch2 +014B, ch3 +01B9
Song_0B_ch0:
    TEMPO $C8                               ; E25F
    GATE $FF                                ; E261
    VOL $6D                                 ; E263
    INSTR $03, $00                          ; E265
    VIBRATO $07, $00, $1E, $78              ; E268
    TRANSPOSE $00                           ; E26D
    RELTIME $06                             ; E26F
    INSTR $03, $01                          ; E271
    TRANSPOSE $0C                           ; E274
    L8                                      ; E276
Song_0B_loop1:
    L60                                     ; E277
    REST                                    ; E278
    L3                                      ; E279
    NOTE Ds5                                ; E27A Ds6
    L1                                      ; E27B
    REST                                    ; E27C
    REST                                    ; E27D
    NOTE Ds5                                ; E27E Ds6
    L2                                      ; E27F
    NOTE C5                                 ; E280 C6
    L1                                      ; E281
    NOTE Gs4                                ; E282 Gs5
    REST                                    ; E283
    REST                                    ; E284
    NOTE Ds5                                ; E285 Ds6
    L2                                      ; E286
    NOTE C5                                 ; E287 C6
    L1                                      ; E288
    NOTE Gs4                                ; E289 Gs5
    NOTE C5                                 ; E28A C6
    REST                                    ; E28B
    REST                                    ; E28C
    REST                                    ; E28D
    REST                                    ; E28E
    NOTE Gs4                                ; E28F Gs5
    L3                                      ; E290
    REST                                    ; E291
    NOTE C5                                 ; E292 C6
    NOTE As4                                ; E293 As5
    NOTE Gs4                                ; E294 Gs5
    L1                                      ; E295
    REST                                    ; E296
    REST                                    ; E297
    NOTE As4                                ; E298 As5
    L2                                      ; E299
    NOTE Gs4                                ; E29A Gs5
    L1                                      ; E29B
    NOTE Fs4                                ; E29C Fs5
    L3                                      ; E29D
    NOTE Gs4                                ; E29E Gs5
    NOTE Fs4                                ; E29F Fs5
    NOTE Gs4                                ; E2A0 Gs5
    L1                                      ; E2A1
    REST                                    ; E2A2
    REST                                    ; E2A3
    NOTE C5                                 ; E2A4 C6
    L2                                      ; E2A5
    NOTE Ds5                                ; E2A6 Ds6
    L1                                      ; E2A7
    NOTE F5                                 ; E2A8 F6
    L6                                      ; E2A9
    NOTE Fs5                                ; E2AA Fs6
    LOOP_B $02, Song_0B_loop1-Song_0B       ; E2AB
    L3                                      ; E2AF
    NOTE Fs5                                ; E2B0 Fs6
    NOTE F5                                 ; E2B1 F6
    L1                                      ; E2B2
    REST                                    ; E2B3
    REST                                    ; E2B4
    NOTE F5                                 ; E2B5 F6
    L2                                      ; E2B6
    NOTE Cs5                                ; E2B7 Cs6
    L1                                      ; E2B8
    NOTE As4                                ; E2B9 As5
    L2                                      ; E2BA
    NOTE G4                                 ; E2BB G5
    L1                                      ; E2BC
    NOTE As4                                ; E2BD As5
    L2                                      ; E2BE
    NOTE Cs5                                ; E2BF Cs6
    L1                                      ; E2C0
    NOTE F5                                 ; E2C1 F6
    L3                                      ; E2C2
    NOTE Ds5                                ; E2C3 Ds6
    L1                                      ; E2C4
    REST                                    ; E2C5
    REST                                    ; E2C6
    L3                                      ; E2C7
    NOTE Gs5                                ; E2C8 Gs6
    L1                                      ; E2C9
    REST                                    ; E2CA
    L6                                      ; E2CB
    NOTE Ds5                                ; E2CC Ds6
    L3                                      ; E2CD
    NOTE Cs5                                ; E2CE Cs6
    L1                                      ; E2CF
    REST                                    ; E2D0
    REST                                    ; E2D1
    NOTE Cs5                                ; E2D2 Cs6
    L2                                      ; E2D3
    NOTE As4                                ; E2D4 As5
    L1                                      ; E2D5
    NOTE G4                                 ; E2D6 G5
    L2                                      ; E2D7
    NOTE Ds4                                ; E2D8 Ds5
    L1                                      ; E2D9
    NOTE G4                                 ; E2DA G5
    L2                                      ; E2DB
    NOTE As4                                ; E2DC As5
    L1                                      ; E2DD
    NOTE Cs5                                ; E2DE Cs6
    L3                                      ; E2DF
    NOTE C5                                 ; E2E0 C6
    L2                                      ; E2E1
    REST                                    ; E2E2
    L3                                      ; E2E3
    NOTE Cs5                                ; E2E4 Cs6
    L1                                      ; E2E5
    REST                                    ; E2E6
    L3                                      ; E2E7
    NOTE Ds5                                ; E2E8 Ds6
    NOTE Fs5                                ; E2E9 Fs6
    NOTE F5                                 ; E2EA F6
    L1                                      ; E2EB
    REST                                    ; E2EC
    REST                                    ; E2ED
    NOTE F5                                 ; E2EE F6
    L2                                      ; E2EF
    NOTE Cs5                                ; E2F0 Cs6
    L1                                      ; E2F1
    NOTE As4                                ; E2F2 As5
    L2                                      ; E2F3
    NOTE G4                                 ; E2F4 G5
    L1                                      ; E2F5
    NOTE As4                                ; E2F6 As5
    L2                                      ; E2F7
    NOTE Cs5                                ; E2F8 Cs6
    L1                                      ; E2F9
    NOTE F5                                 ; E2FA F6
    L3                                      ; E2FB
    NOTE Ds5                                ; E2FC Ds6
    L2                                      ; E2FD
    REST                                    ; E2FE
    L3                                      ; E2FF
    NOTE Gs5                                ; E300 Gs6
    L1                                      ; E301
    REST                                    ; E302
    L6                                      ; E303
    NOTE Ds5                                ; E304 Ds6
    L3                                      ; E305
    NOTE As4                                ; E306 As5
    L1                                      ; E307
    REST                                    ; E308
    REST                                    ; E309
    NOTE C5                                 ; E30A C6
    L2                                      ; E30B
    NOTE As4                                ; E30C As5
    L1                                      ; E30D
    NOTE Gs4                                ; E30E Gs5
    L2                                      ; E30F
    NOTE As4                                ; E310 As5
    L1                                      ; E311
    NOTE C5                                 ; E312 C6
    L2                                      ; E313
    NOTE Cs5                                ; E314 Cs6
    L1                                      ; E315
    NOTE C5                                 ; E316 C6
    L3                                      ; E317
    NOTE As4                                ; E318 As5
    L1                                      ; E319
    REST                                    ; E31A
    REST                                    ; E31B
    NOTE C5                                 ; E31C C6
    L2                                      ; E31D
    NOTE Cs5                                ; E31E Cs6
    L1                                      ; E31F
    NOTE Ds5                                ; E320 Ds6
    L3                                      ; E321
    NOTE F5                                 ; E322 F6
    NOTE Cs5                                ; E323 Cs6
    NOTE D5                                 ; E324 D6
    L1                                      ; E325
    NOTE Ds5                                ; E326 Ds6
    L4                                      ; E327
    REST                                    ; E328
    L19                                     ; E329
    NOTE Fs5                                ; E32A Fs6
    END_SONG                                ; E32B
Song_0B_ch1:
    TEMPO $C8                               ; E32C
    GATE $FF                                ; E32E
    VOL $6D                                 ; E330
    INSTR $03, $00                          ; E332
    VIBRATO $07, $00, $1E, $78              ; E335
    TRANSPOSE $00                           ; E33A
    RELTIME $06                             ; E33C
    INSTR $03, $01                          ; E33E
    TRANSPOSE $0C                           ; E341
    L8                                      ; E343
    L1                                      ; E344
    REST                                    ; E345
    REST                                    ; E346
    NOTE Fs4                                ; E347
    REST                                    ; E348
    REST                                    ; E349
    REST                                    ; E34A
    NOTE Fs4                                ; E34B
    REST                                    ; E34C
    REST                                    ; E34D
    L3                                      ; E34E
    NOTE F4                                 ; E34F
    NOTE Ds4                                ; E350
    .byte $CE,$08,$F3,$00               ; E351
    .byte $CF,$02,$F3,$00               ; E355
    L3                                      ; E359
    NOTE C5                                 ; E35A
    L12                                     ; E35B
    NOTE F4                                 ; E35C
    L3                                      ; E35D
    NOTE F4                                 ; E35E
    L9                                      ; E35F
    NOTE Fs4                                ; E360
    L3                                      ; E361
    NOTE F4                                 ; E362
    NOTE Ds4                                ; E363
    L9                                      ; E364
    NOTE F4                                 ; E365
    L3                                      ; E366
    NOTE Gs4                                ; E367
    NOTE G4                                 ; E368
    L9                                      ; E369
    NOTE Fs4                                ; E36A
    L2                                      ; E36B
    NOTE D4                                 ; E36C
    L1                                      ; E36D
    NOTE Ds4                                ; E36E
    L3                                      ; E36F
    NOTE Gs4                                ; E370
    L12                                     ; E371
    NOTE F4                                 ; E372
    L3                                      ; E373
    NOTE F4                                 ; E374
    L9                                      ; E375
    NOTE Fs4                                ; E376
    L3                                      ; E377
    NOTE F4                                 ; E378
    NOTE Ds4                                ; E379
    L1                                      ; E37A
    REST                                    ; E37B
    REST                                    ; E37C
    NOTE F4                                 ; E37D
    REST                                    ; E37E
    REST                                    ; E37F
    NOTE F4                                 ; E380
    REST                                    ; E381
    REST                                    ; E382
    L3                                      ; E383
    NOTE F4                                 ; E384
    NOTE F4                                 ; E385
    L1                                      ; E386
    REST                                    ; E387
    REST                                    ; E388
    NOTE Fs4                                ; E389
    REST                                    ; E38A
    REST                                    ; E38B
    REST                                    ; E38C
    REST                                    ; E38D
    NOTE Fs4                                ; E38E
    REST                                    ; E38F
    REST                                    ; E390
    L3                                      ; E391
    NOTE Gs4                                ; E392
    NOTE Fs4                                ; E393
    NOTE F4                                 ; E394
    L1                                      ; E395
    NOTE Ds4                                ; E396
    L4                                      ; E397
    REST                                    ; E398
    L19                                     ; E399
    NOTE Fs4                                ; E39A
    END_SONG                                ; E39B
Song_0B_ch2:
    TEMPO $C8                               ; E39C
    GATE $FF                                ; E39E
    VOL $6D                                 ; E3A0
    INSTR $03, $00                          ; E3A2
    VIBRATO $07, $00, $1E, $78              ; E3A5
    TRANSPOSE $00                           ; E3AA
    RELTIME $06                             ; E3AC
    INSTR $03, $01                          ; E3AE
    TRANSPOSE $0C                           ; E3B1
    L8                                      ; E3B3
Song_0B_loop2:
    L2                                      ; E3B4
    NOTE Gs2                                ; E3B5
    L1                                      ; E3B6
    REST                                    ; E3B7
    REST                                    ; E3B8
    REST                                    ; E3B9
    NOTE Gs2                                ; E3BA
    L3                                      ; E3BB
    REST                                    ; E3BC
    NOTE Ds2                                ; E3BD
    NOTE Fs2                                ; E3BE
    LOOP_A $08, Song_0B_loop2-Song_0B       ; E3BF
    LOOP_B $02, Song_0B_loop2-Song_0B       ; E3C3
    L3                                      ; E3C7
    NOTE Gs2                                ; E3C8
    NOTE Cs3                                ; E3C9
    NOTE Gs2                                ; E3CA
    NOTE A2                                 ; E3CB
    NOTE As2                                ; E3CC
    NOTE Ds2                                ; E3CD
    NOTE Gs2                                ; E3CE
    NOTE D3                                 ; E3CF
    NOTE Ds3                                ; E3D0
    NOTE Fs3                                ; E3D1
    NOTE C3                                 ; E3D2
    NOTE Cs3                                ; E3D3
    NOTE As2                                ; E3D4
    NOTE Gs2                                ; E3D5
    L2                                      ; E3D6
    NOTE G2                                 ; E3D7
    L1                                      ; E3D8
    NOTE Ds3                                ; E3D9
    L3                                      ; E3DA
    NOTE G2                                 ; E3DB
    NOTE Gs2                                ; E3DC
    NOTE Fs3                                ; E3DD
    NOTE F3                                 ; E3DE
    NOTE Ds3                                ; E3DF
    NOTE C3                                 ; E3E0
    NOTE Cs3                                ; E3E1
    NOTE Gs2                                ; E3E2
    NOTE A2                                 ; E3E3
    NOTE As2                                ; E3E4
    NOTE Ds2                                ; E3E5
    NOTE Gs2                                ; E3E6
    NOTE As2                                ; E3E7
    NOTE B2                                 ; E3E8
    NOTE C3                                 ; E3E9
    L2                                      ; E3EA
    NOTE Gs2                                ; E3EB
    L1                                      ; E3EC
    NOTE F2                                 ; E3ED
    L2                                      ; E3EE
    NOTE Fs2                                ; E3EF
    L3                                      ; E3F0
    REST                                    ; E3F1
    L1                                      ; E3F2
    NOTE Fs2                                ; E3F3
    L3                                      ; E3F4
    REST                                    ; E3F5
    NOTE Cs3                                ; E3F6
    NOTE C3                                 ; E3F7
    L2                                      ; E3F8
    NOTE Ds3                                ; E3F9
    REST                                    ; E3FA
    L1                                      ; E3FB
    REST                                    ; E3FC
    NOTE Ds3                                ; E3FD
    L3                                      ; E3FE
    REST                                    ; E3FF
    NOTE F2                                 ; E400
    NOTE Fs2                                ; E401
    NOTE G2                                 ; E402
    L1                                      ; E403
    NOTE Gs2                                ; E404
    L4                                      ; E405
    REST                                    ; E406
    L19                                     ; E407
    NOTE Ds2                                ; E408
    END_SONG                                ; E409
Song_0B_ch3:
    TEMPO $C8                               ; E40A
    GATE $FF                                ; E40C
    VOL $6D                                 ; E40E
    INSTR $03, $00                          ; E410
    VIBRATO_5 $07, $00, $1E, $78, $D8       ; E413
    L0                                      ; E419
    RELTIME $06                             ; E41A
    INSTR $03, $01                          ; E41C
    TRANSPOSE $0C                           ; E41F
    L8                                      ; E421
    L63                                     ; E422
    REST                                    ; E423
    REST                                    ; E424
    REST                                    ; E425
    REST                                    ; E426
    REST                                    ; E427
    REST                                    ; E428
    REST                                    ; E429
    REST                                    ; E42A
    END_SONG                                ; E42B
Song_0C:
    .byte $FF,$00,<(Song_0C_ch0-Song_0C),>(Song_0C_ch0-Song_0C),$01,<(Song_0C_ch1-Song_0C),>(Song_0C_ch1-Song_0C),$02,<(Song_0C_ch2-Song_0C),>(Song_0C_ch2-Song_0C),$03,<(Song_0C_ch3-Song_0C),>(Song_0C_ch3-Song_0C),$FF; E42C song 12 header: ch0 +000E, ch1 +00CE, ch2 +0131, ch3 +0142
Song_0C_ch0:
    TEMPO $30                               ; E43A
    GATE $FF                                ; E43C
    VOL $6E                                 ; E43E
    INSTR $03, $00                          ; E440
    VIBRATO $07, $00, $1E, $78              ; E443
    TRANSPOSE $00                           ; E448
    RELTIME $06                             ; E44A
    INSTR $03, $01                          ; E44C
    TRANSPOSE $00                           ; E44F
    L8                                      ; E451
    NOTE Fs5                                ; E452
    L10                                     ; E453
    NOTE Ds5                                ; E454
    L6                                      ; E455
    NOTE Fs5                                ; E456
    L2                                      ; E457
    NOTE Gs5                                ; E458
    L10                                     ; E459
    NOTE Ds5                                ; E45A
    L9                                      ; E45B
    NOTE E5                                 ; E45C
    L10                                     ; E45D
    NOTE Cs5                                ; E45E
    L6                                      ; E45F
    NOTE E5                                 ; E460
    L2                                      ; E461
    NOTE Fs5                                ; E462
    L13                                     ; E463
    NOTE Cs5                                ; E464
    L1                                      ; E465
    NOTE Cs4                                ; E466
    NOTE Fs4                                ; E467
    NOTE A4                                 ; E468
    NOTE B4                                 ; E469
    NOTE Cs5                                ; E46A
    NOTE B4                                 ; E46B
    NOTE E5                                 ; E46C
    NOTE Ds5                                ; E46D
    L3                                      ; E46E
    NOTE Fs5                                ; E46F
    L2                                      ; E470
    NOTE Ds5                                ; E471
    NOTE As4                                ; E472
    NOTE Fs4                                ; E473
    L1                                      ; E474
    NOTE Cs5                                ; E475
    NOTE Fs5                                ; E476
    NOTE A5                                 ; E477
    NOTE B5                                 ; E478
    NOTE Cs6                                ; E479
    NOTE B5                                 ; E47A
    NOTE E6                                 ; E47B
    NOTE Ds6                                ; E47C
    NOTE Fs6                                ; E47D
    NOTE F6                                 ; E47E
    NOTE Ds6                                ; E47F
    NOTE As5                                ; E480
    NOTE Fs5                                ; E481
    NOTE F5                                 ; E482
    NOTE Ds5                                ; E483
    NOTE As4                                ; E484
    NOTE Fs4                                ; E485
    NOTE Gs4                                ; E486
    NOTE A4                                 ; E487
    NOTE Cs5                                ; E488
    NOTE Fs5                                ; E489
    NOTE Gs5                                ; E48A
    NOTE A5                                 ; E48B
    NOTE Cs6                                ; E48C
    NOTE Ds6                                ; E48D
    NOTE As5                                ; E48E
    NOTE Fs5                                ; E48F
    NOTE F5                                 ; E490
    NOTE Ds5                                ; E491
    NOTE As4                                ; E492
    NOTE Fs4                                ; E493
    NOTE F4                                 ; E494
    NOTE Fs4                                ; E495
    NOTE Gs4                                ; E496
    NOTE A4                                 ; E497
    NOTE Cs5                                ; E498
    NOTE Fs5                                ; E499
    NOTE Gs5                                ; E49A
    NOTE A5                                 ; E49B
    NOTE Cs6                                ; E49C
    NOTE Ds6                                ; E49D
    NOTE As5                                ; E49E
    NOTE Fs5                                ; E49F
    NOTE F5                                 ; E4A0
    NOTE Ds5                                ; E4A1
    NOTE As4                                ; E4A2
    NOTE Fs4                                ; E4A3
    NOTE F4                                 ; E4A4
    NOTE A3                                 ; E4A5
    NOTE C4                                 ; E4A6
    NOTE Cs4                                ; E4A7
    NOTE E4                                 ; E4A8
    NOTE A4                                 ; E4A9
    NOTE B4                                 ; E4AA
    NOTE Cs5                                ; E4AB
    NOTE E5                                 ; E4AC
    NOTE F5                                 ; E4AD
    NOTE Ds5                                ; E4AE
    NOTE Cs5                                ; E4AF
    NOTE Gs4                                ; E4B0
    NOTE F4                                 ; E4B1
    NOTE Ds4                                ; E4B2
    NOTE Cs4                                ; E4B3
    NOTE Gs3                                ; E4B4
    NOTE A3                                 ; E4B5
    NOTE B3                                 ; E4B6
    NOTE Cs4                                ; E4B7
    NOTE E4                                 ; E4B8
    NOTE A4                                 ; E4B9
    NOTE B4                                 ; E4BA
    NOTE Cs5                                ; E4BB
    NOTE E5                                 ; E4BC
    NOTE F5                                 ; E4BD
    NOTE Ds5                                ; E4BE
    NOTE Cs5                                ; E4BF
    NOTE Gs4                                ; E4C0
    L8                                      ; E4C1
    NOTE F4                                 ; E4C2
    L7                                      ; E4C3
    NOTE Fs5                                ; E4C4
    L2                                      ; E4C5
    NOTE As5                                ; E4C6
    L1                                      ; E4C7
    NOTE Cs5                                ; E4C8
    NOTE Fs5                                ; E4C9
    NOTE Gs5                                ; E4CA
    NOTE As5                                ; E4CB
    NOTE Gs5                                ; E4CC
    NOTE E5                                 ; E4CD
    L5                                      ; E4CE
    NOTE E6                                 ; E4CF
    L1                                      ; E4D0
    NOTE Cs6                                ; E4D1
    NOTE Fs5                                ; E4D2
    NOTE Gs5                                ; E4D3
    NOTE As5                                ; E4D4
    NOTE As5                                ; E4D5
    NOTE Fs5                                ; E4D6
    NOTE Gs5                                ; E4D7
    NOTE As5                                ; E4D8
    NOTE B5                                 ; E4D9
    NOTE A5                                 ; E4DA
    NOTE Fs5                                ; E4DB
    L5                                      ; E4DC
    NOTE D5                                 ; E4DD
    L2                                      ; E4DE
    NOTE Fs5                                ; E4DF
    L1                                      ; E4E0
    NOTE Gs5                                ; E4E1
    NOTE As5                                ; E4E2
    NOTE As5                                ; E4E3
    NOTE Cs5                                ; E4E4
    NOTE Fs5                                ; E4E5
    NOTE Gs5                                ; E4E6
    NOTE As5                                ; E4E7
    NOTE Gs5                                ; E4E8
    NOTE E5                                 ; E4E9
    L7                                      ; E4EA
    NOTE E6                                 ; E4EB
    L2                                      ; E4EC
    NOTE E5                                 ; E4ED
    NOTE Ds5                                ; E4EE
    NOTE Fs5                                ; E4EF
    L8                                      ; E4F0
    NOTE E5                                 ; E4F1
    L2                                      ; E4F2
    REST                                    ; E4F3
    NOTE E5                                 ; E4F4
    NOTE Ds5                                ; E4F5
    NOTE Fs5                                ; E4F6
    L16                                     ; E4F7
    NOTE E5                                 ; E4F8
    END_SONG                                ; E4F9
Song_0C_ch1:
    TEMPO $30                               ; E4FA
    GATE $FF                                ; E4FC
    VOL $0F                                 ; E4FE
    INSTR $03, $00                          ; E500
    VIBRATO $07, $00, $1E, $78              ; E503
    TRANSPOSE $00                           ; E508
    RELTIME $06                             ; E50A
    INSTR $03, $01                          ; E50C
    TRANSPOSE $00                           ; E50F
    L8                                      ; E511
    NOTE Fs3                                ; E512
    L10                                     ; E513
    NOTE Ds3                                ; E514
    L6                                      ; E515
    NOTE Fs3                                ; E516
    L2                                      ; E517
    NOTE Fs3                                ; E518
    L10                                     ; E519
    NOTE Ds3                                ; E51A
    L9                                      ; E51B
    NOTE Ds3                                ; E51C
    L10                                     ; E51D
    NOTE Cs3                                ; E51E
    L6                                      ; E51F
    NOTE Cs3                                ; E520
    L2                                      ; E521
    NOTE Cs3                                ; E522
    L6                                      ; E523
    NOTE Cs3                                ; E524
    L6                                      ; E525
    NOTE F3                                 ; E526
    NOTE Cs3                                ; E527
    L8                                      ; E528
    NOTE A3                                 ; E529
    NOTE Fs3                                ; E52A
    NOTE A3                                 ; E52B
    NOTE As2                                ; E52C
    NOTE Fs5                                ; E52D
    NOTE Ds5                                ; E52E
    L6                                      ; E52F
    NOTE Fs5                                ; E530
    L2                                      ; E531
    NOTE Gs5                                ; E532
    L8                                      ; E533
    NOTE Ds5                                ; E534
    NOTE E5                                 ; E535
    NOTE Cs5                                ; E536
    L6                                      ; E537
    NOTE E5                                 ; E538
    L2                                      ; E539
    NOTE Fs5                                ; E53A
    L13                                     ; E53B
    NOTE Cs5                                ; E53C
    L8                                      ; E53D
    NOTE Fs4                                ; E53E
    NOTE E4                                 ; E53F
    NOTE Fs4                                ; E540
    L3                                      ; E541
    NOTE D5                                 ; E542
    L5                                      ; E543
    REST                                    ; E544
    L2                                      ; E545
    NOTE Fs5                                ; E546
    L6                                      ; E547
    REST                                    ; E548
    L2                                      ; E549
    NOTE E5                                 ; E54A
    L6                                      ; E54B
    REST                                    ; E54C
    L1                                      ; E54D
    REST                                    ; E54E
    L2                                      ; E54F
    NOTE E4                                 ; E550
    NOTE Ds4                                ; E551
    NOTE Fs4                                ; E552
    L8                                      ; E553
    NOTE E4                                 ; E554
    L2                                      ; E555
    REST                                    ; E556
    NOTE E4                                 ; E557
    NOTE Ds4                                ; E558
    NOTE Fs4                                ; E559
    L13                                     ; E55A
    NOTE E4                                 ; E55B
    END_SONG                                ; E55C
Song_0C_ch2:
    TEMPO $30                               ; E55D
    GATE $FF                                ; E55F
    VOL $00                                 ; E561
    VIBRATO $07, $00, $1E, $78              ; E563
    TRANSPOSE $00                           ; E568
    RELTIME $3F                             ; E56A
    REST                                    ; E56C
    END_SONG                                ; E56D
Song_0C_ch3:
    TEMPO $FE                               ; E56E
    GATE $FF                                ; E570
    VOL $00                                 ; E572
    INSTR $45, $00                          ; E574
    TRANSPOSE $00                           ; E577
    RELTIME $3F                             ; E579
    REST                                    ; E57B
    END_SONG                                ; E57C
Song_0D:
    .byte $FF,$00,<(Song_0D_ch0-Song_0D),>(Song_0D_ch0-Song_0D),$01,<(Song_0D_ch1-Song_0D),>(Song_0D_ch1-Song_0D),$02,<(Song_0D_ch2-Song_0D),>(Song_0D_ch2-Song_0D),$03,<(Song_0D_ch3-Song_0D),>(Song_0D_ch3-Song_0D),$FF; E57D song 13 header: ch0 +000E, ch1 +0109, ch2 +0270, ch3 +02EB
Song_0D_ch0:
    TEMPO $A0                               ; E58B
    GATE $FF                                ; E58D
    VOL $0D                                 ; E58F
    INSTR $03, $00                          ; E591
    VIBRATO $07, $00, $1E, $78              ; E594
    TRANSPOSE $00                           ; E599
    RELTIME $06                             ; E59B
    INSTR $03, $01                          ; E59D
    TRANSPOSE $0C                           ; E5A0
    L8                                      ; E5A2
    L3                                      ; E5A3
    REST                                    ; E5A4
    L1                                      ; E5A5
    NOTE Fs4                                ; E5A6 Fs5
    REST                                    ; E5A7
    NOTE Fs4                                ; E5A8 Fs5
    REST                                    ; E5A9
    REST                                    ; E5AA
    REST                                    ; E5AB
    NOTE Fs4                                ; E5AC Fs5
    REST                                    ; E5AD
    NOTE Fs4                                ; E5AE Fs5
    REST                                    ; E5AF
    REST                                    ; E5B0
    REST                                    ; E5B1
    NOTE G4                                 ; E5B2 G5
    REST                                    ; E5B3
    NOTE G4                                 ; E5B4 G5
    REST                                    ; E5B5
    REST                                    ; E5B6
    REST                                    ; E5B7
    NOTE G4                                 ; E5B8 G5
    REST                                    ; E5B9
    NOTE G4                                 ; E5BA G5
    REST                                    ; E5BB
    REST                                    ; E5BC
    REST                                    ; E5BD
    NOTE Fs4                                ; E5BE Fs5
    REST                                    ; E5BF
    NOTE Fs4                                ; E5C0 Fs5
    REST                                    ; E5C1
    REST                                    ; E5C2
    REST                                    ; E5C3
    NOTE Fs4                                ; E5C4 Fs5
    REST                                    ; E5C5
    NOTE Fs4                                ; E5C6 Fs5
    REST                                    ; E5C7
    REST                                    ; E5C8
    REST                                    ; E5C9
    NOTE G4                                 ; E5CA G5
    REST                                    ; E5CB
    NOTE G4                                 ; E5CC G5
    REST                                    ; E5CD
    NOTE G4                                 ; E5CE G5
    REST                                    ; E5CF
    NOTE G4                                 ; E5D0 G5
    REST                                    ; E5D1
    NOTE G4                                 ; E5D2 G5
    REST                                    ; E5D3
    REST                                    ; E5D4
    REST                                    ; E5D5
    NOTE Fs4                                ; E5D6 Fs5
    REST                                    ; E5D7
    NOTE Fs4                                ; E5D8 Fs5
    REST                                    ; E5D9
    REST                                    ; E5DA
    REST                                    ; E5DB
    NOTE Fs4                                ; E5DC Fs5
    REST                                    ; E5DD
    NOTE Fs4                                ; E5DE Fs5
    REST                                    ; E5DF
    REST                                    ; E5E0
    REST                                    ; E5E1
    NOTE G4                                 ; E5E2 G5
    REST                                    ; E5E3
    NOTE G4                                 ; E5E4 G5
    REST                                    ; E5E5
    REST                                    ; E5E6
    REST                                    ; E5E7
    NOTE G4                                 ; E5E8 G5
    REST                                    ; E5E9
    NOTE G4                                 ; E5EA G5
    REST                                    ; E5EB
    REST                                    ; E5EC
    REST                                    ; E5ED
    NOTE Fs4                                ; E5EE Fs5
    REST                                    ; E5EF
    NOTE Fs4                                ; E5F0 Fs5
    REST                                    ; E5F1
    REST                                    ; E5F2
    REST                                    ; E5F3
    NOTE Fs4                                ; E5F4 Fs5
    REST                                    ; E5F5
    NOTE Fs4                                ; E5F6 Fs5
    REST                                    ; E5F7
    REST                                    ; E5F8
    REST                                    ; E5F9
    NOTE G4                                 ; E5FA G5
    REST                                    ; E5FB
    NOTE G4                                 ; E5FC G5
    L2                                      ; E5FD
    NOTE G4                                 ; E5FE G5
    L1                                      ; E5FF
    REST                                    ; E600
    L2                                      ; E601
    NOTE F4                                 ; E602 F5
    L1                                      ; E603
    REST                                    ; E604
    L27                                     ; E605
    NOTE Fs4                                ; E606 Fs5
    L3                                      ; E607
    REST                                    ; E608
    L12                                     ; E609
    REST                                    ; E60A
    L2                                      ; E60B
    NOTE G3                                 ; E60C G4
    L1                                      ; E60D
    REST                                    ; E60E
    L2                                      ; E60F
    NOTE F3                                 ; E610 F4
    L1                                      ; E611
    REST                                    ; E612
    L26                                     ; E613
    NOTE Fs3                                ; E614 Fs4
    L10                                     ; E615
    REST                                    ; E616
    L1                                      ; E617
    REST                                    ; E618
    REST                                    ; E619
    REST                                    ; E61A
    NOTE E4                                 ; E61B E5
    REST                                    ; E61C
    NOTE E4                                 ; E61D E5
    REST                                    ; E61E
    NOTE E4                                 ; E61F E5
    REST                                    ; E620
    NOTE E4                                 ; E621 E5
    REST                                    ; E622
    NOTE E4                                 ; E623 E5
    REST                                    ; E624
    REST                                    ; E625
    REST                                    ; E626
    NOTE D4                                 ; E627 D5
    REST                                    ; E628
    NOTE D4                                 ; E629 D5
    REST                                    ; E62A
    REST                                    ; E62B
    REST                                    ; E62C
    NOTE D4                                 ; E62D D5
    REST                                    ; E62E
    NOTE D4                                 ; E62F D5
    REST                                    ; E630
    REST                                    ; E631
    REST                                    ; E632
    NOTE E4                                 ; E633 E5
    REST                                    ; E634
    NOTE E4                                 ; E635 E5
    L2                                      ; E636
    NOTE Gs4                                ; E637 Gs5
    L1                                      ; E638
    REST                                    ; E639
    L2                                      ; E63A
    NOTE E4                                 ; E63B E5
    L1                                      ; E63C
    REST                                    ; E63D
    L12                                     ; E63E
    NOTE Fs4                                ; E63F Fs5
    L1                                      ; E640
    NOTE E4                                 ; E641 E5
    NOTE D4                                 ; E642 D5
    NOTE Cs4                                ; E643 Cs5
    NOTE C4                                 ; E644 C5
    NOTE B3                                 ; E645 B4
    NOTE Cs4                                ; E646 Cs5
    L2                                      ; E647
    NOTE D4                                 ; E648 D5
    L1                                      ; E649
    NOTE C4                                 ; E64A C5
    L2                                      ; E64B
    NOTE A3                                 ; E64C A4
    L1                                      ; E64D
    NOTE Cs4                                ; E64E Cs5
    L18                                     ; E64F
    NOTE B3                                 ; E650 B4
    L2                                      ; E651
    NOTE Gs3                                ; E652 Gs4
    L1                                      ; E653
    REST                                    ; E654
    L2                                      ; E655
    NOTE E3                                 ; E656 E4
    L1                                      ; E657
    REST                                    ; E658
    L10                                     ; E659
    NOTE Fs3                                ; E65A Fs4
    L1                                      ; E65B
    REST                                    ; E65C
    NOTE E3                                 ; E65D E4
    L2                                      ; E65E
    NOTE Fs3                                ; E65F Fs4
    L3                                      ; E660
    NOTE B3                                 ; E661 B4
    L1                                      ; E662
    NOTE A3                                 ; E663 A4
    L2                                      ; E664
    NOTE B3                                 ; E665 B4
    L4                                      ; E666
    NOTE Cs4                                ; E667 Cs5
    L1                                      ; E668
    NOTE D4                                 ; E669 D5
    NOTE Cs4                                ; E66A Cs5
    NOTE C4                                 ; E66B C5
    L23                                     ; E66C
    NOTE B3                                 ; E66D B4
    L1                                      ; E66E
    REST                                    ; E66F
    NOTE D4                                 ; E670 D5
    REST                                    ; E671
    NOTE D4                                 ; E672 D5
    REST                                    ; E673
    REST                                    ; E674
    REST                                    ; E675
    NOTE D4                                 ; E676 D5
    REST                                    ; E677
    NOTE D4                                 ; E678 D5
    REST                                    ; E679
    REST                                    ; E67A
    REST                                    ; E67B
    NOTE D4                                 ; E67C D5
    REST                                    ; E67D
    NOTE D4                                 ; E67E D5
    REST                                    ; E67F
    NOTE D4                                 ; E680 D5
    REST                                    ; E681
    NOTE D4                                 ; E682 D5
    REST                                    ; E683
    NOTE D4                                 ; E684 D5
    END_SONG                                ; E685
Song_0D_ch1:
    TEMPO $A0                               ; E686
    GATE $FF                                ; E688
    VOL $05                                 ; E68A
    INSTR $03, $00                          ; E68C
    VIBRATO $07, $00, $1E, $78              ; E68F
    TRANSPOSE $00                           ; E694
    RELTIME $06                             ; E696
    INSTR $03, $01                          ; E698
    TRANSPOSE $0C                           ; E69B
    L8                                      ; E69D
    L3                                      ; E69E
    REST                                    ; E69F
    L1                                      ; E6A0
    NOTE D4                                 ; E6A1 D5
    REST                                    ; E6A2
    NOTE D4                                 ; E6A3 D5
    REST                                    ; E6A4
    REST                                    ; E6A5
    REST                                    ; E6A6
    NOTE D4                                 ; E6A7 D5
    REST                                    ; E6A8
    NOTE D4                                 ; E6A9 D5
    REST                                    ; E6AA
    REST                                    ; E6AB
    REST                                    ; E6AC
    NOTE Ds4                                ; E6AD Ds5
    REST                                    ; E6AE
    NOTE Ds4                                ; E6AF Ds5
    REST                                    ; E6B0
    REST                                    ; E6B1
    REST                                    ; E6B2
    NOTE Ds4                                ; E6B3 Ds5
    REST                                    ; E6B4
    NOTE Ds4                                ; E6B5 Ds5
    REST                                    ; E6B6
    REST                                    ; E6B7
    REST                                    ; E6B8
    NOTE D4                                 ; E6B9 D5
    REST                                    ; E6BA
    NOTE D4                                 ; E6BB D5
    REST                                    ; E6BC
    REST                                    ; E6BD
    REST                                    ; E6BE
    NOTE D4                                 ; E6BF D5
    REST                                    ; E6C0
    NOTE D4                                 ; E6C1 D5
    REST                                    ; E6C2
    REST                                    ; E6C3
    REST                                    ; E6C4
    NOTE E4                                 ; E6C5 E5
    REST                                    ; E6C6
    NOTE E4                                 ; E6C7 E5
    REST                                    ; E6C8
    NOTE E4                                 ; E6C9 E5
    REST                                    ; E6CA
    NOTE E4                                 ; E6CB E5
    REST                                    ; E6CC
    NOTE E4                                 ; E6CD E5
    REST                                    ; E6CE
    REST                                    ; E6CF
    REST                                    ; E6D0
    NOTE D4                                 ; E6D1 D5
    REST                                    ; E6D2
    NOTE D4                                 ; E6D3 D5
    REST                                    ; E6D4
    REST                                    ; E6D5
    REST                                    ; E6D6
    NOTE D4                                 ; E6D7 D5
    REST                                    ; E6D8
    NOTE D4                                 ; E6D9 D5
    REST                                    ; E6DA
    REST                                    ; E6DB
    REST                                    ; E6DC
    NOTE E4                                 ; E6DD E5
    REST                                    ; E6DE
    NOTE E4                                 ; E6DF E5
    REST                                    ; E6E0
    REST                                    ; E6E1
    REST                                    ; E6E2
    NOTE E4                                 ; E6E3 E5
    REST                                    ; E6E4
    NOTE E4                                 ; E6E5 E5
    REST                                    ; E6E6
    REST                                    ; E6E7
    REST                                    ; E6E8
    NOTE D4                                 ; E6E9 D5
    REST                                    ; E6EA
    NOTE D4                                 ; E6EB D5
    REST                                    ; E6EC
    REST                                    ; E6ED
    REST                                    ; E6EE
    NOTE D4                                 ; E6EF D5
    REST                                    ; E6F0
    NOTE D4                                 ; E6F1 D5
    REST                                    ; E6F2
    REST                                    ; E6F3
    REST                                    ; E6F4
    NOTE E4                                 ; E6F5 E5
    REST                                    ; E6F6
    NOTE E4                                 ; E6F7 E5
    REST                                    ; E6F8
    NOTE E4                                 ; E6F9 E5
    REST                                    ; E6FA
    NOTE G4                                 ; E6FB G5
    REST                                    ; E6FC
    NOTE G4                                 ; E6FD G5
    REST                                    ; E6FE
    REST                                    ; E6FF
    REST                                    ; E700
    NOTE D4                                 ; E701 D5
    REST                                    ; E702
    NOTE D4                                 ; E703 D5
    REST                                    ; E704
    REST                                    ; E705
    REST                                    ; E706
    NOTE D4                                 ; E707 D5
    REST                                    ; E708
    NOTE D4                                 ; E709 D5
    REST                                    ; E70A
    REST                                    ; E70B
    REST                                    ; E70C
    NOTE E4                                 ; E70D E5
    REST                                    ; E70E
    NOTE E4                                 ; E70F E5
    REST                                    ; E710
    REST                                    ; E711
    REST                                    ; E712
    NOTE E4                                 ; E713 E5
    REST                                    ; E714
    NOTE E4                                 ; E715 E5
    REST                                    ; E716
    REST                                    ; E717
    REST                                    ; E718
    NOTE Fs4                                ; E719 Fs5
    REST                                    ; E71A
    NOTE Fs4                                ; E71B Fs5
    REST                                    ; E71C
    REST                                    ; E71D
    REST                                    ; E71E
    NOTE Fs4                                ; E71F Fs5
    REST                                    ; E720
    NOTE Fs4                                ; E721 Fs5
    REST                                    ; E722
    REST                                    ; E723
    REST                                    ; E724
    NOTE G4                                 ; E725 G5
    REST                                    ; E726
    NOTE G4                                 ; E727 G5
    REST                                    ; E728
    NOTE G4                                 ; E729 G5
    REST                                    ; E72A
    NOTE G4                                 ; E72B G5
    REST                                    ; E72C
    NOTE G4                                 ; E72D G5
    REST                                    ; E72E
    REST                                    ; E72F
    REST                                    ; E730
    NOTE Fs4                                ; E731 Fs5
    REST                                    ; E732
    NOTE Fs4                                ; E733 Fs5
    REST                                    ; E734
    REST                                    ; E735
    REST                                    ; E736
    NOTE Fs4                                ; E737 Fs5
    REST                                    ; E738
    NOTE Fs4                                ; E739 Fs5
    REST                                    ; E73A
    REST                                    ; E73B
    REST                                    ; E73C
    NOTE G4                                 ; E73D G5
    REST                                    ; E73E
    NOTE G4                                 ; E73F G5
    REST                                    ; E740
    REST                                    ; E741
    REST                                    ; E742
    NOTE G4                                 ; E743 G5
    REST                                    ; E744
    NOTE G4                                 ; E745 G5
    REST                                    ; E746
    REST                                    ; E747
    REST                                    ; E748
    NOTE Fs4                                ; E749 Fs5
    REST                                    ; E74A
    NOTE Fs4                                ; E74B Fs5
    REST                                    ; E74C
    REST                                    ; E74D
    REST                                    ; E74E
    NOTE Fs4                                ; E74F Fs5
    REST                                    ; E750
    NOTE Fs4                                ; E751 Fs5
    REST                                    ; E752
    REST                                    ; E753
    REST                                    ; E754
    NOTE G4                                 ; E755 G5
    REST                                    ; E756
    NOTE G4                                 ; E757 G5
    REST                                    ; E758
    NOTE G4                                 ; E759 G5
    REST                                    ; E75A
    NOTE G4                                 ; E75B G5
    REST                                    ; E75C
    NOTE G4                                 ; E75D G5
    REST                                    ; E75E
    REST                                    ; E75F
    REST                                    ; E760
    NOTE Fs4                                ; E761 Fs5
    REST                                    ; E762
    NOTE Fs4                                ; E763 Fs5
    REST                                    ; E764
    REST                                    ; E765
    REST                                    ; E766
    NOTE Fs4                                ; E767 Fs5
    REST                                    ; E768
    NOTE Fs4                                ; E769 Fs5
    REST                                    ; E76A
    REST                                    ; E76B
    REST                                    ; E76C
    NOTE Gs4                                ; E76D Gs5
    REST                                    ; E76E
    NOTE Gs4                                ; E76F Gs5
    REST                                    ; E770
    REST                                    ; E771
    REST                                    ; E772
    NOTE Gs4                                ; E773 Gs5
    NOTE Gs4                                ; E774 Gs5
    REST                                    ; E775
    REST                                    ; E776
    REST                                    ; E777
    NOTE D4                                 ; E778 D5
    REST                                    ; E779
    NOTE D4                                 ; E77A D5
    REST                                    ; E77B
    REST                                    ; E77C
    REST                                    ; E77D
    NOTE D4                                 ; E77E D5
    REST                                    ; E77F
    NOTE D4                                 ; E780 D5
    REST                                    ; E781
    REST                                    ; E782
    REST                                    ; E783
    NOTE Fs4                                ; E784 Fs5
    REST                                    ; E785
    NOTE Fs4                                ; E786 Fs5
    REST                                    ; E787
    NOTE E4                                 ; E788 E5
    REST                                    ; E789
    NOTE E4                                 ; E78A E5
    REST                                    ; E78B
    NOTE E4                                 ; E78C E5
    REST                                    ; E78D
    REST                                    ; E78E
    REST                                    ; E78F
    NOTE Fs4                                ; E790 Fs5
    REST                                    ; E791
    NOTE Fs4                                ; E792 Fs5
    REST                                    ; E793
    REST                                    ; E794
    REST                                    ; E795
    NOTE Fs4                                ; E796 Fs5
    REST                                    ; E797
    NOTE Fs4                                ; E798 Fs5
    REST                                    ; E799
    REST                                    ; E79A
    REST                                    ; E79B
    NOTE Gs4                                ; E79C Gs5
    REST                                    ; E79D
    NOTE Gs4                                ; E79E Gs5
    REST                                    ; E79F
    REST                                    ; E7A0
    REST                                    ; E7A1
    NOTE Gs4                                ; E7A2 Gs5
    REST                                    ; E7A3
    NOTE Gs4                                ; E7A4 Gs5
    REST                                    ; E7A5
    REST                                    ; E7A6
    REST                                    ; E7A7
    NOTE Fs4                                ; E7A8 Fs5
    REST                                    ; E7A9
    NOTE Fs4                                ; E7AA Fs5
    REST                                    ; E7AB
    REST                                    ; E7AC
    REST                                    ; E7AD
    NOTE Fs4                                ; E7AE Fs5
    NOTE Fs4                                ; E7AF Fs5
    REST                                    ; E7B0
    REST                                    ; E7B1
    REST                                    ; E7B2
    NOTE Fs4                                ; E7B3 Fs5
    REST                                    ; E7B4
    NOTE Fs4                                ; E7B5 Fs5
    REST                                    ; E7B6
    NOTE E4                                 ; E7B7 E5
    REST                                    ; E7B8
    NOTE E4                                 ; E7B9 E5
    REST                                    ; E7BA
    NOTE E4                                 ; E7BB E5
    REST                                    ; E7BC
    REST                                    ; E7BD
    REST                                    ; E7BE
    NOTE Fs4                                ; E7BF Fs5
    REST                                    ; E7C0
    NOTE Fs4                                ; E7C1 Fs5
    REST                                    ; E7C2
    REST                                    ; E7C3
    REST                                    ; E7C4
    NOTE Fs4                                ; E7C5 Fs5
    REST                                    ; E7C6
    NOTE Fs4                                ; E7C7 Fs5
    REST                                    ; E7C8
    REST                                    ; E7C9
    REST                                    ; E7CA
    NOTE Fs4                                ; E7CB Fs5
    REST                                    ; E7CC
    NOTE Fs4                                ; E7CD Fs5
    REST                                    ; E7CE
    REST                                    ; E7CF
    REST                                    ; E7D0
    NOTE Fs4                                ; E7D1 Fs5
    REST                                    ; E7D2
    NOTE Fs4                                ; E7D3 Fs5
    REST                                    ; E7D4
    REST                                    ; E7D5
    REST                                    ; E7D6
    NOTE Fs4                                ; E7D7 Fs5
    REST                                    ; E7D8
    NOTE Fs4                                ; E7D9 Fs5
    REST                                    ; E7DA
    REST                                    ; E7DB
    REST                                    ; E7DC
    NOTE Fs4                                ; E7DD Fs5
    REST                                    ; E7DE
    NOTE Fs4                                ; E7DF Fs5
    REST                                    ; E7E0
    REST                                    ; E7E1
    REST                                    ; E7E2
    NOTE Fs4                                ; E7E3 Fs5
    REST                                    ; E7E4
    NOTE Fs4                                ; E7E5 Fs5
    REST                                    ; E7E6
    NOTE Fs4                                ; E7E7 Fs5
    REST                                    ; E7E8
    NOTE Fs4                                ; E7E9 Fs5
    REST                                    ; E7EA
    NOTE Fs4                                ; E7EB Fs5
    END_SONG                                ; E7EC
Song_0D_ch2:
    TEMPO $A0                               ; E7ED
    GATE $FF                                ; E7EF
    VOL $02                                 ; E7F1
    INSTR $03, $00                          ; E7F3
    VIBRATO $07, $00, $1E, $78              ; E7F6
    TRANSPOSE $00                           ; E7FB
    RELTIME $06                             ; E7FD
    INSTR $03, $01                          ; E7FF
    TRANSPOSE $0C                           ; E802
    L8                                      ; E804
Song_0D_loop1:
    L1                                      ; E805
    NOTE B2                                 ; E806
    REST                                    ; E807
    REST                                    ; E808
    NOTE B2                                 ; E809
    REST                                    ; E80A
    REST                                    ; E80B
    L2                                      ; E80C
    NOTE Fs2                                ; E80D
    REST                                    ; E80E
    REST                                    ; E80F
    L1                                      ; E810
    NOTE G2                                 ; E811
    REST                                    ; E812
    REST                                    ; E813
    NOTE G2                                 ; E814
    REST                                    ; E815
    REST                                    ; E816
    L2                                      ; E817
    NOTE C3                                 ; E818
    REST                                    ; E819
    REST                                    ; E81A
    REST                                    ; E81B
    L4                                      ; E81C
    NOTE B2                                 ; E81D
    L1                                      ; E81E
    NOTE Fs2                                ; E81F
    REST                                    ; E820
    REST                                    ; E821
    NOTE Fs2                                ; E822
    REST                                    ; E823
    REST                                    ; E824
    NOTE G2                                 ; E825
    REST                                    ; E826
    REST                                    ; E827
    NOTE G2                                 ; E828
    REST                                    ; E829
    REST                                    ; E82A
    L2                                      ; E82B
    NOTE C3                                 ; E82C
    REST                                    ; E82D
    REST                                    ; E82E
    LOOP_A $04, Song_0D_loop1-Song_0D       ; E82F
    L18                                     ; E833
    NOTE C3                                 ; E834
    L1                                      ; E835
    NOTE Cs3                                ; E836
    REST                                    ; E837
    NOTE Cs3                                ; E838
    REST                                    ; E839
    REST                                    ; E83A
    L13                                     ; E83B
    NOTE B2                                 ; E83C
    L3                                      ; E83D
    REST                                    ; E83E
    NOTE G2                                 ; E83F
    REST                                    ; E840
    NOTE A2                                 ; E841
    REST                                    ; E842
    L15                                     ; E843
    NOTE B2                                 ; E844
    L1                                      ; E845
    NOTE Cs3                                ; E846
    REST                                    ; E847
    NOTE Cs3                                ; E848
    REST                                    ; E849
    REST                                    ; E84A
    L13                                     ; E84B
    NOTE B2                                 ; E84C
    L3                                      ; E84D
    REST                                    ; E84E
    NOTE G2                                 ; E84F
    L2                                      ; E850
    REST                                    ; E851
    NOTE A2                                 ; E852
    L2                                      ; E853
    REST                                    ; E854
    L1                                      ; E855
    NOTE B2                                 ; E856
    L6                                      ; E857
    NOTE B3                                 ; E858
    NOTE Fs4                                ; E859
    L6                                      ; E85A
    NOTE E4                                 ; E85B
    L3                                      ; E85C
    NOTE Cs4                                ; E85D
    NOTE D4                                 ; E85E
    NOTE E4                                 ; E85F
    NOTE D4                                 ; E860
    NOTE Cs4                                ; E861
    L6                                      ; E862
    NOTE C4                                 ; E863
    L4                                      ; E864
    NOTE A3                                 ; E865
    NOTE B3                                 ; E866
    END_SONG                                ; E867
Song_0D_ch3:
    TEMPO $C0                               ; E868
    GATE $FF                                ; E86A
    VOL $0D                                 ; E86C
    INSTR $03, $00                          ; E86E
    VIBRATO_5 $07, $00, $1E, $78, $D8       ; E871
    L0                                      ; E877
    RELTIME $06                             ; E878
    INSTR $03, $01                          ; E87A
    TRANSPOSE $0C                           ; E87D
    L8                                      ; E87F
    L63                                     ; E880
    REST                                    ; E881
    REST                                    ; E882
    REST                                    ; E883
    REST                                    ; E884
    REST                                    ; E885
    REST                                    ; E886
    REST                                    ; E887
    REST                                    ; E888
    REST                                    ; E889
    REST                                    ; E88A
    REST                                    ; E88B
    END_SONG                                ; E88C
Song_0E:
    .byte $FF,$00,<(Song_0E_ch0-Song_0E),>(Song_0E_ch0-Song_0E),$01,<(Song_0E_ch1-Song_0E),>(Song_0E_ch1-Song_0E),$02,<(Song_0E_ch2-Song_0E),>(Song_0E_ch2-Song_0E),$03,<(Song_0E_ch3-Song_0E),>(Song_0E_ch3-Song_0E),$FF; E88D song 14 header: ch0 +000E, ch1 +00B8, ch2 +017E, ch3 +01BE
Song_0E_ch0:
    TEMPO $80                               ; E89B
    GATE $FF                                ; E89D
    VOL $FF                                 ; E89F
    INSTR $03, $00                          ; E8A1
    VIBRATO $07, $00, $1E, $78              ; E8A4
    TRANSPOSE $00                           ; E8A9
    RELTIME $06                             ; E8AB
    INSTR $03, $01                          ; E8AD
    TRANSPOSE $0C                           ; E8B0
    L8                                      ; E8B2
    L2                                      ; E8B3
    NOTE Cs5                                ; E8B4 Cs6
    NOTE As5                                ; E8B5 As6
    NOTE Gs5                                ; E8B6 Gs6
    NOTE As5                                ; E8B7 As6
    L8                                      ; E8B8
    NOTE Cs5                                ; E8B9 Cs6
    L2                                      ; E8BA
    NOTE Cs5                                ; E8BB Cs6
    NOTE As5                                ; E8BC As6
    NOTE Gs5                                ; E8BD Gs6
    NOTE As5                                ; E8BE As6
    L8                                      ; E8BF
    NOTE Cs6                                ; E8C0 Cs7
    L2                                      ; E8C1
    NOTE As5                                ; E8C2 As6
    NOTE Fs6                                ; E8C3 Fs7
    NOTE F6                                 ; E8C4 F7
    L24                                     ; E8C5
    NOTE Ds6                                ; E8C6 Ds7
    L2                                      ; E8C7
    REST                                    ; E8C8
    NOTE Ds5                                ; E8C9 Ds6
    NOTE B5                                 ; E8CA B6
    NOTE As5                                ; E8CB As6
    NOTE B5                                 ; E8CC B6
    L8                                      ; E8CD
    NOTE Ds5                                ; E8CE Ds6
    L2                                      ; E8CF
    NOTE Ds5                                ; E8D0 Ds6
    NOTE B5                                 ; E8D1 B6
    NOTE As5                                ; E8D2 As6
    NOTE B5                                 ; E8D3 B6
    L8                                      ; E8D4
    NOTE Gs5                                ; E8D5 Gs6
    L2                                      ; E8D6
    NOTE Gs5                                ; E8D7 Gs6
    NOTE Fs5                                ; E8D8 Fs6
    NOTE Gs5                                ; E8D9 Gs6
    L28                                     ; E8DA
    NOTE As5                                ; E8DB As6
    L4                                      ; E8DC
    NOTE As5                                ; E8DD As6
    L2                                      ; E8DE
    NOTE As5                                ; E8DF As6
    NOTE Gs5                                ; E8E0 Gs6
    NOTE G5                                 ; E8E1 G6
    NOTE Gs5                                ; E8E2 Gs6
    L4                                      ; E8E3
    NOTE B5                                 ; E8E4 B6
    L2                                      ; E8E5
    NOTE As5                                ; E8E6 As6
    NOTE Gs5                                ; E8E7 Gs6
    L4                                      ; E8E8
    NOTE Gs5                                ; E8E9 Gs6
    L8                                      ; E8EA
    NOTE Fs5                                ; E8EB Fs6
    L2                                      ; E8EC
    NOTE Ds5                                ; E8ED Ds6
    NOTE Fs5                                ; E8EE Fs6
    L26                                     ; E8EF
    NOTE Gs5                                ; E8F0 Gs6
    L2                                      ; E8F1
    NOTE Cs3                                ; E8F2 Cs4
    NOTE As3                                ; E8F3 As4
    NOTE Gs3                                ; E8F4 Gs4
    NOTE As3                                ; E8F5 As4
    L8                                      ; E8F6
    NOTE Cs3                                ; E8F7 Cs4
    L2                                      ; E8F8
    NOTE Cs3                                ; E8F9 Cs4
    NOTE As3                                ; E8FA As4
    NOTE Gs3                                ; E8FB Gs4
    NOTE As3                                ; E8FC As4
    L8                                      ; E8FD
    NOTE D3                                 ; E8FE D4
    L2                                      ; E8FF
    NOTE D3                                 ; E900 D4
    NOTE E3                                 ; E901 E4
    NOTE D3                                 ; E902 D4
    L24                                     ; E903
    NOTE Cs3                                ; E904 Cs4
    L2                                      ; E905
    REST                                    ; E906
    NOTE Cs3                                ; E907 Cs4
    NOTE As3                                ; E908 As4
    NOTE Gs3                                ; E909 Gs4
    NOTE As3                                ; E90A As4
    L8                                      ; E90B
    NOTE Cs3                                ; E90C Cs4
    L2                                      ; E90D
    NOTE Cs3                                ; E90E Cs4
    NOTE As3                                ; E90F As4
    NOTE Gs3                                ; E910 Gs4
    NOTE As3                                ; E911 As4
    L8                                      ; E912
    NOTE Cs4                                ; E913 Cs5
    L2                                      ; E914
    NOTE As3                                ; E915 As4
    NOTE Fs4                                ; E916 Fs5
    NOTE F4                                 ; E917 F5
    L24                                     ; E918
    NOTE Ds4                                ; E919 Ds5
    L2                                      ; E91A
    REST                                    ; E91B
    NOTE Ds5                                ; E91C Ds6
    NOTE B5                                 ; E91D B6
    NOTE As5                                ; E91E As6
    NOTE B5                                 ; E91F B6
    L8                                      ; E920
    NOTE Ds5                                ; E921 Ds6
    L2                                      ; E922
    NOTE Ds5                                ; E923 Ds6
    NOTE B5                                 ; E924 B6
    NOTE As5                                ; E925 As6
    NOTE B5                                 ; E926 B6
    L8                                      ; E927
    NOTE Gs5                                ; E928 Gs6
    L2                                      ; E929
    NOTE Gs5                                ; E92A Gs6
    NOTE Fs5                                ; E92B Fs6
    NOTE Gs5                                ; E92C Gs6
    L28                                     ; E92D
    NOTE As5                                ; E92E As6
    L4                                      ; E92F
    NOTE Cs6                                ; E930 Cs7
    L2                                      ; E931
    NOTE Cs6                                ; E932 Cs7
    NOTE B5                                 ; E933 B6
    NOTE As5                                ; E934 As6
    NOTE B5                                 ; E935 B6
    L4                                      ; E936
    NOTE Ds6                                ; E937 Ds7
    L2                                      ; E938
    NOTE Cs6                                ; E939 Cs7
    NOTE B5                                 ; E93A B6
    L12                                     ; E93B
    NOTE As5                                ; E93C As6
    L2                                      ; E93D
    NOTE Fs5                                ; E93E Fs6
    NOTE As5                                ; E93F As6
    L28                                     ; E940
    NOTE B5                                 ; E941 B6
    L4                                      ; E942
    REST                                    ; E943
    END_SONG                                ; E944
Song_0E_ch1:
    TEMPO $80                               ; E945
    GATE $FF                                ; E947
    VOL $09                                 ; E949
    INSTR $03, $00                          ; E94B
    VIBRATO $07, $00, $1E, $78              ; E94E
    TRANSPOSE $00                           ; E953
    RELTIME $06                             ; E955
    INSTR $03, $01                          ; E957
    TRANSPOSE $0C                           ; E95A
    L8                                      ; E95C
    L6                                      ; E95D
    NOTE As4                                ; E95E As5
    L2                                      ; E95F
    REST                                    ; E960
    NOTE Cs4                                ; E961 Cs5
    NOTE Fs4                                ; E962 Fs5
    L10                                     ; E963
    NOTE As4                                ; E964 As5
    L2                                      ; E965
    REST                                    ; E966
    NOTE F4                                 ; E967 F5
    NOTE As4                                ; E968 As5
    L10                                     ; E969
    NOTE Cs5                                ; E96A Cs6
    L2                                      ; E96B
    REST                                    ; E96C
    NOTE Ds4                                ; E96D Ds5
    NOTE Fs4                                ; E96E Fs5
    NOTE B4                                 ; E96F B5
    REST                                    ; E970
    NOTE Ds4                                ; E971 Ds5
    NOTE Fs4                                ; E972 Fs5
    NOTE B4                                 ; E973 B5
    REST                                    ; E974
    NOTE Ds4                                ; E975 Ds5
    NOTE Gs4                                ; E976 Gs5
    L10                                     ; E977
    NOTE B4                                 ; E978 B5
    L2                                      ; E979
    REST                                    ; E97A
    NOTE Ds4                                ; E97B Ds5
    NOTE Gs4                                ; E97C Gs5
    L6                                      ; E97D
    NOTE B4                                 ; E97E B5
    L4                                      ; E97F
    NOTE Ds5                                ; E980 Ds6
    L2                                      ; E981
    NOTE Ds5                                ; E982 Ds6
    NOTE F5                                 ; E983 F6
    NOTE Cs5                                ; E984 Cs6
    L10                                     ; E985
    NOTE B4                                 ; E986 B5
    L2                                      ; E987
    NOTE Cs5                                ; E988 Cs6
    NOTE Cs4                                ; E989 Cs5
    NOTE Fs4                                ; E98A Fs5
    L6                                      ; E98B
    NOTE As4                                ; E98C As5
    L4                                      ; E98D
    NOTE B4                                 ; E98E B5
    L6                                      ; E98F
    NOTE Cs5                                ; E990 Cs6
    NOTE B4                                 ; E991 B5
    L4                                      ; E992
    NOTE As4                                ; E993 As5
    L2                                      ; E994
    REST                                    ; E995
    NOTE As3                                ; E996 As4
    NOTE E4                                 ; E997 E5
    L10                                     ; E998
    NOTE Gs4                                ; E999 Gs5
    L2                                      ; E99A
    REST                                    ; E99B
    NOTE As3                                ; E99C As4
    NOTE Ds4                                ; E99D Ds5
    L10                                     ; E99E
    NOTE Fs4                                ; E99F Fs5
    L2                                      ; E9A0
    REST                                    ; E9A1
    NOTE Ds4                                ; E9A2 Ds5
    NOTE Gs4                                ; E9A3 Gs5
    L4                                      ; E9A4
    NOTE C5                                 ; E9A5 C6
    L2                                      ; E9A6
    NOTE As4                                ; E9A7 As5
    NOTE C5                                 ; E9A8 C6
    L18                                     ; E9A9
    NOTE Ds5                                ; E9AA Ds6
    L16                                     ; E9AB
    NOTE As4                                ; E9AC As5
    L2                                      ; E9AD
    REST                                    ; E9AE
    NOTE D4                                 ; E9AF D5
    NOTE Fs4                                ; E9B0 Fs5
    L6                                      ; E9B1
    NOTE B4                                 ; E9B2 B5
    L2                                      ; E9B3
    REST                                    ; E9B4
    NOTE Fs4                                ; E9B5 Fs5
    REST                                    ; E9B6
    NOTE Cs4                                ; E9B7 Cs5
    NOTE Fs4                                ; E9B8 Fs5
    L10                                     ; E9B9
    NOTE As4                                ; E9BA As5
    L2                                      ; E9BB
    REST                                    ; E9BC
    NOTE Cs4                                ; E9BD Cs5
    NOTE Fs4                                ; E9BE Fs5
    L10                                     ; E9BF
    NOTE As4                                ; E9C0 As5
    L2                                      ; E9C1
    REST                                    ; E9C2
    NOTE Cs4                                ; E9C3 Cs5
    NOTE Fs4                                ; E9C4 Fs5
    L10                                     ; E9C5
    NOTE As4                                ; E9C6 As5
    L2                                      ; E9C7
    REST                                    ; E9C8
    NOTE F4                                 ; E9C9 F5
    NOTE As4                                ; E9CA As5
    L10                                     ; E9CB
    NOTE Cs5                                ; E9CC Cs6
    L2                                      ; E9CD
    REST                                    ; E9CE
    NOTE Ds4                                ; E9CF Ds5
    NOTE Fs4                                ; E9D0 Fs5
    NOTE B4                                 ; E9D1 B5
    REST                                    ; E9D2
    NOTE Ds4                                ; E9D3 Ds5
    NOTE Fs4                                ; E9D4 Fs5
    NOTE B4                                 ; E9D5 B5
    REST                                    ; E9D6
    NOTE Ds4                                ; E9D7 Ds5
    L12                                     ; E9D8
    NOTE Gs4                                ; E9D9 Gs5
    L2                                      ; E9DA
    REST                                    ; E9DB
    NOTE Ds4                                ; E9DC Ds5
    NOTE Gs4                                ; E9DD Gs5
    L6                                      ; E9DE
    NOTE B3                                 ; E9DF B4
    L4                                      ; E9E0
    NOTE Ds5                                ; E9E1 Ds6
    L2                                      ; E9E2
    NOTE Ds5                                ; E9E3 Ds6
    NOTE F5                                 ; E9E4 F6
    NOTE Cs5                                ; E9E5 Cs6
    L10                                     ; E9E6
    NOTE B4                                 ; E9E7 B5
    L2                                      ; E9E8
    NOTE Cs5                                ; E9E9 Cs6
    NOTE Cs4                                ; E9EA Cs5
    NOTE Fs4                                ; E9EB Fs5
    L6                                      ; E9EC
    NOTE As4                                ; E9ED As5
    L4                                      ; E9EE
    NOTE B4                                 ; E9EF B5
    L6                                      ; E9F0
    NOTE Cs5                                ; E9F1 Cs6
    NOTE B4                                 ; E9F2 B5
    L4                                      ; E9F3
    NOTE As4                                ; E9F4 As5
    L2                                      ; E9F5
    REST                                    ; E9F6
    NOTE B3                                 ; E9F7 B4
    NOTE E4                                 ; E9F8 E5
    L12                                     ; E9F9
    NOTE Gs4                                ; E9FA Gs5
    L2                                      ; E9FB
    NOTE As3                                ; E9FC As4
    NOTE Ds4                                ; E9FD Ds5
    L12                                     ; E9FE
    NOTE Fs4                                ; E9FF Fs5
    L2                                      ; EA00
    NOTE Ds4                                ; EA01 Ds5
    NOTE Gs4                                ; EA02 Gs5
    L4                                      ; EA03
    NOTE C5                                 ; EA04 C6
    L2                                      ; EA05
    NOTE As4                                ; EA06 As5
    NOTE C5                                 ; EA07 C6
    L18                                     ; EA08
    NOTE Ds5                                ; EA09 Ds6
    END_SONG                                ; EA0A
Song_0E_ch2:
    TEMPO $80                               ; EA0B
    GATE $FF                                ; EA0D
    VOL $FF                                 ; EA0F
    INSTR $03, $00                          ; EA11
    VIBRATO $07, $00, $1E, $78              ; EA14
    TRANSPOSE $00                           ; EA19
    RELTIME $06                             ; EA1B
    INSTR $03, $01                          ; EA1D
    TRANSPOSE $0C                           ; EA20
    L8                                      ; EA22
    L6                                      ; EA23
    NOTE Fs3                                ; EA24
    L16                                     ; EA25
    NOTE As3                                ; EA26
    L8                                      ; EA27
    NOTE B3                                 ; EA28
    NOTE As3                                ; EA29
    L16                                     ; EA2A
    NOTE Gs3                                ; EA2B
    NOTE Gs3                                ; EA2C
    NOTE Cs3                                ; EA2D
    L32                                     ; EA2E
    NOTE Fs3                                ; EA2F
    L16                                     ; EA30
    NOTE E3                                 ; EA31
    NOTE Ds3                                ; EA32
    L32                                     ; EA33
    NOTE Gs3                                ; EA34
    L16                                     ; EA35
    NOTE Fs3                                ; EA36
    NOTE Fs3                                ; EA37
    NOTE Fs3                                ; EA38
    NOTE Fs3                                ; EA39
    NOTE Fs3                                ; EA3A
    NOTE As3                                ; EA3B
    L8                                      ; EA3C
    NOTE B3                                 ; EA3D
    NOTE As3                                ; EA3E
    L16                                     ; EA3F
    NOTE Gs3                                ; EA40
    NOTE Gs3                                ; EA41
    NOTE Cs3                                ; EA42
    L32                                     ; EA43
    NOTE Fs3                                ; EA44
    L16                                     ; EA45
    NOTE E3                                 ; EA46
    NOTE Ds3                                ; EA47
    L63                                     ; EA48
    NOTE Gs3                                ; EA49
    END_SONG                                ; EA4A
Song_0E_ch3:
    TEMPO $A0                               ; EA4B
    GATE $FF                                ; EA4D
    VOL $08                                 ; EA4F
    INSTR $03, $00                          ; EA51
    VIBRATO_5 $07, $00, $1E, $78, $D8       ; EA54
    L0                                      ; EA5A
    RELTIME $06                             ; EA5B
    INSTR $03, $01                          ; EA5D
    TRANSPOSE $0C                           ; EA60
    L8                                      ; EA62
    L63                                     ; EA63
    REST                                    ; EA64
    REST                                    ; EA65
    REST                                    ; EA66
    REST                                    ; EA67
    REST                                    ; EA68
    REST                                    ; EA69
    REST                                    ; EA6A
    REST                                    ; EA6B
    END_SONG                                ; EA6C
Song_0F:
    .byte $FF,$00,<(Song_0F_ch0-Song_0F),>(Song_0F_ch0-Song_0F),$01,<(Song_0F_ch1-Song_0F),>(Song_0F_ch1-Song_0F),$02,<(Song_0F_ch2-Song_0F),>(Song_0F_ch2-Song_0F),$03,<(Song_0F_ch3-Song_0F),>(Song_0F_ch3-Song_0F),$FF; EA6D song 15 header: ch0 +000E, ch1 +00B4, ch2 +017D, ch3 +019D
Song_0F_ch0:
    TEMPO $A0                               ; EA7B
    GATE $FF                                ; EA7D
    VOL $FF                                 ; EA7F
    INSTR $03, $00                          ; EA81
    VIBRATO $07, $00, $1E, $78              ; EA84
    TRANSPOSE $00                           ; EA89
    RELTIME $06                             ; EA8B
    INSTR $03, $01                          ; EA8D
    TRANSPOSE $0C                           ; EA90
    L8                                      ; EA92
Song_0F_loop1:
    L4                                      ; EA93
    NOTE Gs3                                ; EA94 Gs4
    NOTE Ds3                                ; EA95 Ds4
    NOTE F3                                 ; EA96 F4
    NOTE G3                                 ; EA97 G4
    L1                                      ; EA98
    NOTE Gs3                                ; EA99 Gs4
    REST                                    ; EA9A
    NOTE Ds4                                ; EA9B Ds5
    REST                                    ; EA9C
    NOTE C4                                 ; EA9D C5
    REST                                    ; EA9E
    NOTE Gs3                                ; EA9F Gs4
    REST                                    ; EAA0
    NOTE As3                                ; EAA1 As4
    NOTE C4                                 ; EAA2 C5
    NOTE Cs4                                ; EAA3 Cs5
    NOTE Cs4                                ; EAA4 Cs5
    NOTE As3                                ; EAA5 As4
    REST                                    ; EAA6
    L2                                      ; EAA7
    NOTE Cs4                                ; EAA8 Cs5
    L4                                      ; EAA9
    NOTE Gs3                                ; EAAA Gs4
    NOTE Ds3                                ; EAAB Ds4
    NOTE F3                                 ; EAAC F4
    NOTE G3                                 ; EAAD G4
    L1                                      ; EAAE
    NOTE Gs3                                ; EAAF Gs4
    REST                                    ; EAB0
    NOTE C4                                 ; EAB1 C5
    REST                                    ; EAB2
    L4                                      ; EAB3
    NOTE Cs4                                ; EAB4 Cs5
    L2                                      ; EAB5
    REST                                    ; EAB6
    L1                                      ; EAB7
    NOTE Ds4                                ; EAB8 Ds5
    REST                                    ; EAB9
    L4                                      ; EABA
    NOTE Gs3                                ; EABB Gs4
    LOOP_B $02, Song_0F_loop1-Song_0F       ; EABC
    L1                                      ; EAC0
    NOTE Ds3                                ; EAC1 Ds4
    REST                                    ; EAC2
    NOTE Ds3                                ; EAC3 Ds4
    REST                                    ; EAC4
    NOTE Ds3                                ; EAC5 Ds4
    NOTE D3                                 ; EAC6 D4
    NOTE Ds3                                ; EAC7 Ds4
    NOTE C3                                 ; EAC8 C4
    NOTE As2                                ; EAC9 As3
    REST                                    ; EACA
    L2                                      ; EACB
    NOTE Gs3                                ; EACC Gs4
    L1                                      ; EACD
    NOTE D3                                 ; EACE D4
    REST                                    ; EACF
    L2                                      ; EAD0
    NOTE As2                                ; EAD1 As3
    REST                                    ; EAD2
    NOTE C3                                 ; EAD3 C4
    REST                                    ; EAD4
    NOTE As2                                ; EAD5 As3
    NOTE As2                                ; EAD6 As3
    NOTE A2                                 ; EAD7 A3
    L4                                      ; EAD8
    NOTE As2                                ; EAD9 As3
    L2                                      ; EADA
    NOTE F3                                 ; EADB F4
    REST                                    ; EADC
    NOTE C3                                 ; EADD C4
    REST                                    ; EADE
    L6                                      ; EADF
    NOTE F3                                 ; EAE0 F4
    L2                                      ; EAE1
    NOTE C3                                 ; EAE2 C4
    NOTE F3                                 ; EAE3 F4
    REST                                    ; EAE4
    NOTE C3                                 ; EAE5 C4
    REST                                    ; EAE6
    NOTE F3                                 ; EAE7 F4
    NOTE Ds3                                ; EAE8 Ds4
    NOTE F3                                 ; EAE9 F4
    NOTE G3                                 ; EAEA G4
    NOTE Gs3                                ; EAEB Gs4
    REST                                    ; EAEC
    NOTE Ds3                                ; EAED Ds4
    REST                                    ; EAEE
    L6                                      ; EAEF
    NOTE Gs3                                ; EAF0 Gs4
    L2                                      ; EAF1
    NOTE Ds3                                ; EAF2 Ds4
    NOTE Gs3                                ; EAF3 Gs4
    REST                                    ; EAF4
    NOTE Ds3                                ; EAF5 Ds4
    REST                                    ; EAF6
    NOTE Gs3                                ; EAF7 Gs4
    NOTE Ds3                                ; EAF8 Ds4
    NOTE Gs3                                ; EAF9 Gs4
    NOTE G3                                 ; EAFA G4
    NOTE F3                                 ; EAFB F4
    REST                                    ; EAFC
    NOTE C3                                 ; EAFD C4
    REST                                    ; EAFE
    L6                                      ; EAFF
    NOTE F3                                 ; EB00 F4
    L2                                      ; EB01
    NOTE C3                                 ; EB02 C4
    NOTE F3                                 ; EB03 F4
    REST                                    ; EB04
    NOTE C3                                 ; EB05 C4
    REST                                    ; EB06
    NOTE F3                                 ; EB07 F4
    NOTE Ds3                                ; EB08 Ds4
    NOTE F3                                 ; EB09 F4
    NOTE G3                                 ; EB0A G4
    NOTE Gs3                                ; EB0B Gs4
    REST                                    ; EB0C
    NOTE Ds3                                ; EB0D Ds4
    REST                                    ; EB0E
    L6                                      ; EB0F
    NOTE Gs3                                ; EB10 Gs4
    L2                                      ; EB11
    NOTE Ds3                                ; EB12 Ds4
    L4                                      ; EB13
    NOTE Gs3                                ; EB14 Gs4
    L1                                      ; EB15
    NOTE As3                                ; EB16 As4
    REST                                    ; EB17
    NOTE F3                                 ; EB18 F4
    REST                                    ; EB19
    NOTE Gs3                                ; EB1A Gs4
    REST                                    ; EB1B
    NOTE C4                                 ; EB1C C5
    REST                                    ; EB1D
    L4                                      ; EB1E
    NOTE Ds3                                ; EB1F Ds4
    END_SONG                                ; EB20
Song_0F_ch1:
    TEMPO $A0                               ; EB21
    GATE $FF                                ; EB23
    VOL $FF                                 ; EB25
    INSTR $03, $00                          ; EB27
    VIBRATO $07, $00, $1E, $78              ; EB2A
    TRANSPOSE $00                           ; EB2F
    RELTIME $06                             ; EB31
    INSTR $03, $01                          ; EB33
    TRANSPOSE $0C                           ; EB36
    L8                                      ; EB38
Song_0F_loop2:
    L1                                      ; EB39
    NOTE Ds5                                ; EB3A Ds6
    REST                                    ; EB3B
    NOTE Gs5                                ; EB3C Gs6
    REST                                    ; EB3D
    L2                                      ; EB3E
    NOTE G5                                 ; EB3F G6
    L1                                      ; EB40
    NOTE Gs5                                ; EB41 Gs6
    NOTE As5                                ; EB42 As6
    NOTE C6                                 ; EB43 C7
    REST                                    ; EB44
    NOTE Gs5                                ; EB45 Gs6
    REST                                    ; EB46
    NOTE As5                                ; EB47 As6
    NOTE C6                                 ; EB48 C7
    NOTE Cs6                                ; EB49 Cs7
    NOTE F6                                 ; EB4A F7
    NOTE Ds6                                ; EB4B Ds7
    REST                                    ; EB4C
    NOTE Gs5                                ; EB4D Gs6
    REST                                    ; EB4E
    NOTE Ds6                                ; EB4F Ds7
    REST                                    ; EB50
    NOTE Gs5                                ; EB51 Gs6
    REST                                    ; EB52
    NOTE As5                                ; EB53 As6
    NOTE Gs5                                ; EB54 Gs6
    NOTE G5                                 ; EB55 G6
    NOTE Gs5                                ; EB56 Gs6
    NOTE As5                                ; EB57 As6
    REST                                    ; EB58
    L2                                      ; EB59
    NOTE F5                                 ; EB5A F6
    L1                                      ; EB5B
    NOTE Ds5                                ; EB5C Ds6
    REST                                    ; EB5D
    NOTE Gs5                                ; EB5E Gs6
    REST                                    ; EB5F
    L2                                      ; EB60
    NOTE G5                                 ; EB61 G6
    L1                                      ; EB62
    NOTE Gs5                                ; EB63 Gs6
    NOTE As5                                ; EB64 As6
    NOTE C6                                 ; EB65 C7
    REST                                    ; EB66
    NOTE Gs5                                ; EB67 Gs6
    REST                                    ; EB68
    L2                                      ; EB69
    NOTE As5                                ; EB6A As6
    L1                                      ; EB6B
    NOTE C6                                 ; EB6C C7
    NOTE Cs6                                ; EB6D Cs7
    NOTE Ds6                                ; EB6E Ds7
    REST                                    ; EB6F
    NOTE Gs5                                ; EB70 Gs6
    REST                                    ; EB71
    NOTE F6                                 ; EB72 F7
    REST                                    ; EB73
    NOTE Gs5                                ; EB74 Gs6
    REST                                    ; EB75
    NOTE C6                                 ; EB76 C7
    NOTE As5                                ; EB77 As6
    NOTE Gs5                                ; EB78 Gs6
    NOTE G5                                 ; EB79 G6
    L4                                      ; EB7A
    NOTE Gs5                                ; EB7B Gs6
    LOOP_A $02, Song_0F_loop2-Song_0F       ; EB7C
    L1                                      ; EB80
    NOTE G5                                 ; EB81 G6
    NOTE Gs5                                ; EB82 Gs6
    NOTE As5                                ; EB83 As6
    NOTE C6                                 ; EB84 C7
    NOTE As5                                ; EB85 As6
    REST                                    ; EB86
    L2                                      ; EB87
    NOTE Ds6                                ; EB88 Ds7
    NOTE D6                                 ; EB89 D7
    NOTE F6                                 ; EB8A F7
    NOTE As5                                ; EB8B As6
    L1                                      ; EB8C
    NOTE C6                                 ; EB8D
    NOTE D6                                 ; EB8E
    L2                                      ; EB8F
    NOTE Ds6                                ; EB90
    NOTE C6                                 ; EB91
    NOTE As5                                ; EB92
    NOTE Gs5                                ; EB93
    NOTE G5                                 ; EB94
    NOTE A5                                 ; EB95
    L4                                      ; EB96
    NOTE As5                                ; EB97
    L2                                      ; EB98
    NOTE F5                                 ; EB99
    NOTE Gs5                                ; EB9A
    NOTE G5                                 ; EB9B
    NOTE Ds5                                ; EB9C
    L4                                      ; EB9D
    NOTE F5                                 ; EB9E
    L3                                      ; EB9F
    NOTE F5                                 ; EBA0
    L1                                      ; EBA1
    NOTE Ds5                                ; EBA2
    L2                                      ; EBA3
    NOTE F5                                 ; EBA4
    NOTE Gs5                                ; EBA5
    NOTE G5                                 ; EBA6
    NOTE Ds5                                ; EBA7
    L4                                      ; EBA8
    NOTE F5                                 ; EBA9
    NOTE F5                                 ; EBAA
    L2                                      ; EBAB
    NOTE Gs5                                ; EBAC
    NOTE C6                                 ; EBAD
    NOTE As5                                ; EBAE
    NOTE G5                                 ; EBAF
    L4                                      ; EBB0
    NOTE Gs5                                ; EBB1
    L3                                      ; EBB2
    NOTE Gs5                                ; EBB3
    L1                                      ; EBB4
    NOTE G5                                 ; EBB5
    L2                                      ; EBB6
    NOTE Gs5                                ; EBB7
    NOTE C6                                 ; EBB8
    NOTE As5                                ; EBB9
    NOTE G5                                 ; EBBA
    L4                                      ; EBBB
    NOTE Gs5                                ; EBBC
    NOTE Gs5                                ; EBBD
    L2                                      ; EBBE
    NOTE F5                                 ; EBBF
    NOTE Gs5                                ; EBC0
    NOTE G5                                 ; EBC1
    NOTE Ds5                                ; EBC2
    L4                                      ; EBC3
    NOTE F5                                 ; EBC4
    L3                                      ; EBC5
    NOTE F5                                 ; EBC6
    L1                                      ; EBC7
    NOTE Ds5                                ; EBC8
    L2                                      ; EBC9
    NOTE F5                                 ; EBCA
    NOTE Gs5                                ; EBCB
    NOTE G5                                 ; EBCC
    NOTE Ds5                                ; EBCD
    L4                                      ; EBCE
    NOTE F5                                 ; EBCF
    NOTE F5                                 ; EBD0
    L2                                      ; EBD1
    NOTE Gs5                                ; EBD2
    NOTE C6                                 ; EBD3
    NOTE As5                                ; EBD4
    NOTE G5                                 ; EBD5
    L4                                      ; EBD6
    NOTE Gs5                                ; EBD7
    L3                                      ; EBD8
    NOTE Gs5                                ; EBD9
    L1                                      ; EBDA
    NOTE G5                                 ; EBDB
    L2                                      ; EBDC
    NOTE Gs5                                ; EBDD
    NOTE C6                                 ; EBDE
    L1                                      ; EBDF
    NOTE As5                                ; EBE0
    NOTE C6                                 ; EBE1
    NOTE Cs6                                ; EBE2
    NOTE F6                                 ; EBE3
    L2                                      ; EBE4
    NOTE Ds6                                ; EBE5
    NOTE Gs5                                ; EBE6
    L4                                      ; EBE7
    NOTE G5                                 ; EBE8
    END_SONG                                ; EBE9
Song_0F_ch2:
    TEMPO $A0                               ; EBEA
    GATE $FF                                ; EBEC
    VOL $0D                                 ; EBEE
    INSTR $03, $00                          ; EBF0
    VIBRATO $07, $00, $1E, $78              ; EBF3
    TRANSPOSE $00                           ; EBF8
    RELTIME $06                             ; EBFA
    INSTR $03, $01                          ; EBFC
    TRANSPOSE $0C                           ; EBFF
    L8                                      ; EC01
    L63                                     ; EC02
    REST                                    ; EC03
    REST                                    ; EC04
    REST                                    ; EC05
    REST                                    ; EC06
    REST                                    ; EC07
    REST                                    ; EC08
    END_SONG                                ; EC09
Song_0F_ch3:
    TEMPO $A0                               ; EC0A
    GATE $FF                                ; EC0C
    VOL $0D                                 ; EC0E
    INSTR $03, $00                          ; EC10
    VIBRATO_5 $07, $00, $1E, $78, $D8       ; EC13
    L0                                      ; EC19
    RELTIME $06                             ; EC1A
    INSTR $03, $01                          ; EC1C
    TRANSPOSE $0C                           ; EC1F
    L8                                      ; EC21
    L63                                     ; EC22
    REST                                    ; EC23
    REST                                    ; EC24
    REST                                    ; EC25
    REST                                    ; EC26
    REST                                    ; EC27
    REST                                    ; EC28
    END_SONG                                ; EC29
Song_10:
    .byte $FF,$00,<(Song_10_ch0-Song_10),>(Song_10_ch0-Song_10),$01,<(Song_10_ch1-Song_10),>(Song_10_ch1-Song_10),$02,<(Song_10_ch2-Song_10),>(Song_10_ch2-Song_10),$03,<(Song_10_ch3-Song_10),>(Song_10_ch3-Song_10),$FF; EC2A song 16 header: ch0 +000E, ch1 +00AD, ch2 +0143, ch3 +01AD
Song_10_ch0:
    TEMPO $BB                               ; EC38
    GATE $FF                                ; EC3A
    VOL $FF                                 ; EC3C
    INSTR $03, $00                          ; EC3E
    VIBRATO $07, $00, $1E, $78              ; EC41
    TRANSPOSE $00                           ; EC46
    RELTIME $06                             ; EC48
    INSTR $03, $01                          ; EC4A
    TRANSPOSE $0C                           ; EC4D
    L8                                      ; EC4F
    L2                                      ; EC50
    REST                                    ; EC51
    NOTE Gs4                                ; EC52 Gs5
    L1                                      ; EC53
    NOTE C5                                 ; EC54 C6
    REST                                    ; EC55
    NOTE Gs4                                ; EC56 Gs5
    L3                                      ; EC57
    REST                                    ; EC58
    L2                                      ; EC59
    NOTE A4                                 ; EC5A A5
    L1                                      ; EC5B
    NOTE C5                                 ; EC5C C6
    REST                                    ; EC5D
    NOTE A4                                 ; EC5E A5
    REST                                    ; EC5F
    L2                                      ; EC60
    NOTE G4                                 ; EC61 G5
    L1                                      ; EC62
    NOTE C5                                 ; EC63 C6
    REST                                    ; EC64
    NOTE G4                                 ; EC65 G5
    REST                                    ; EC66
Song_10_loop1:
    L2                                      ; EC67
    REST                                    ; EC68
    NOTE Fs4                                ; EC69 Fs5
    L1                                      ; EC6A
    NOTE A4                                 ; EC6B A5
    REST                                    ; EC6C
    NOTE Fs4                                ; EC6D Fs5
    REST                                    ; EC6E
    LOOP_A $04, Song_10_loop1-Song_10       ; EC6F
    L4                                      ; EC73
    REST                                    ; EC74
    NOTE E4                                 ; EC75 E5
    L1                                      ; EC76
    NOTE F4                                 ; EC77 F5
    L11                                     ; EC78
    REST                                    ; EC79
    L4                                      ; EC7A
    NOTE C5                                 ; EC7B C6
    L1                                      ; EC7C
    NOTE Cs5                                ; EC7D Cs6
    L11                                     ; EC7E
    REST                                    ; EC7F
    L4                                      ; EC80
    NOTE E4                                 ; EC81 E5
    L1                                      ; EC82
    NOTE F4                                 ; EC83 F5
    L3                                      ; EC84
    REST                                    ; EC85
    L1                                      ; EC86
    NOTE F4                                 ; EC87 F5
    NOTE G4                                 ; EC88 G5
    NOTE Gs4                                ; EC89 Gs5
    NOTE As4                                ; EC8A As5
    NOTE C5                                 ; EC8B C6
    L3                                      ; EC8C
    REST                                    ; EC8D
    L1                                      ; EC8E
    NOTE E5                                 ; EC8F E6
    L3                                      ; EC90
    REST                                    ; EC91
    L1                                      ; EC92
    NOTE F5                                 ; EC93 F6
    L7                                      ; EC94
    REST                                    ; EC95
    L6                                      ; EC96
    NOTE Gs5                                ; EC97 Gs6
    L1                                      ; EC98
    NOTE As5                                ; EC99 As6
    NOTE Gs5                                ; EC9A Gs6
    L8                                      ; EC9B
    NOTE G5                                 ; EC9C G6
    L6                                      ; EC9D
    NOTE Fs5                                ; EC9E Fs6
    L1                                      ; EC9F
    NOTE Gs5                                ; ECA0 Gs6
    NOTE Fs5                                ; ECA1 Fs6
    L16                                     ; ECA2
    NOTE E5                                 ; ECA3 E6
    L2                                      ; ECA4
    NOTE B4                                 ; ECA5 B5
    L1                                      ; ECA6
    NOTE Gs4                                ; ECA7 Gs5
    L2                                      ; ECA8
    NOTE Fs5                                ; ECA9 Fs6
    L1                                      ; ECAA
    NOTE Ds5                                ; ECAB Ds6
    NOTE B4                                 ; ECAC B5
    NOTE Gs4                                ; ECAD Gs5
    L2                                      ; ECAE
    NOTE B4                                 ; ECAF B5
    L1                                      ; ECB0
    NOTE G4                                 ; ECB1 G5
    L2                                      ; ECB2
    NOTE Fs5                                ; ECB3 Fs6
    L1                                      ; ECB4
    NOTE Cs5                                ; ECB5 Cs6
    NOTE B4                                 ; ECB6 B5
    NOTE G4                                 ; ECB7 G5
Song_10_loop2:
    L2                                      ; ECB8
    NOTE B4                                 ; ECB9 B5
    L1                                      ; ECBA
    NOTE Gs4                                ; ECBB Gs5
    L2                                      ; ECBC
    NOTE Fs5                                ; ECBD Fs6
    L1                                      ; ECBE
    NOTE Ds5                                ; ECBF Ds6
    NOTE B4                                 ; ECC0 B5
    NOTE Gs4                                ; ECC1 Gs5
    LOOP_A $06, Song_10_loop2-Song_10       ; ECC2
Song_10_loop3:
    L2                                      ; ECC6
    NOTE Gs4                                ; ECC7 Gs5
    L1                                      ; ECC8
    NOTE F4                                 ; ECC9 F5
    L2                                      ; ECCA
    NOTE Ds5                                ; ECCB Ds6
    L1                                      ; ECCC
    NOTE C5                                 ; ECCD C6
    NOTE Gs4                                ; ECCE Gs5
    NOTE F4                                 ; ECCF F5
    LOOP_B $06, Song_10_loop3-Song_10       ; ECD0
    L16                                     ; ECD4
    REST                                    ; ECD5
    END_SONG                                ; ECD6
Song_10_ch1:
    TEMPO $BB                               ; ECD7
    GATE $FF                                ; ECD9
    VOL $FF                                 ; ECDB
    INSTR $03, $00                          ; ECDD
    VIBRATO $07, $00, $1E, $78              ; ECE0
    TRANSPOSE $00                           ; ECE5
    RELTIME $06                             ; ECE7
    INSTR $03, $01                          ; ECE9
    TRANSPOSE $0C                           ; ECEC
    L8                                      ; ECEE
    L2                                      ; ECEF
    NOTE F4                                 ; ECF0 F5
    NOTE Gs4                                ; ECF1 Gs5
    NOTE C5                                 ; ECF2 C6
    NOTE F5                                 ; ECF3 F6
    L1                                      ; ECF4
    NOTE E5                                 ; ECF5 E6
    L7                                      ; ECF6
    REST                                    ; ECF7
    L4                                      ; ECF8
    NOTE Ds5                                ; ECF9 Ds6
    L2                                      ; ECFA
    NOTE As4                                ; ECFB As5
    NOTE C5                                 ; ECFC C6
    L30                                     ; ECFD
    NOTE Cs5                                ; ECFE Cs6
    L4                                      ; ECFF
    REST                                    ; ED00
    NOTE C4                                 ; ED01 C5
    L1                                      ; ED02
    NOTE C4                                 ; ED03 C5
    L11                                     ; ED04
    REST                                    ; ED05
    L4                                      ; ED06
    NOTE G4                                 ; ED07 G5
    L1                                      ; ED08
    NOTE Gs4                                ; ED09 Gs5
    L11                                     ; ED0A
    REST                                    ; ED0B
    L4                                      ; ED0C
    NOTE C3                                 ; ED0D C4
    L1                                      ; ED0E
    NOTE C3                                 ; ED0F C4
    L3                                      ; ED10
    REST                                    ; ED11
    L1                                      ; ED12
    NOTE Gs3                                ; ED13 Gs4
    NOTE C4                                 ; ED14 C5
    NOTE F4                                 ; ED15 F5
    NOTE G4                                 ; ED16 G5
    NOTE Gs4                                ; ED17 Gs5
    L15                                     ; ED18
    REST                                    ; ED19
    L8                                      ; ED1A
    NOTE B4                                 ; ED1B B5
    NOTE C5                                 ; ED1C C6
    NOTE As4                                ; ED1D As5
    L16                                     ; ED1E
    NOTE A4                                 ; ED1F A5
    L4                                      ; ED20
    REST                                    ; ED21
    L1                                      ; ED22
    NOTE B3                                 ; ED23 B4
    REST                                    ; ED24
    NOTE B3                                 ; ED25 B4
    L5                                      ; ED26
    REST                                    ; ED27
    L1                                      ; ED28
    NOTE Cs4                                ; ED29 Cs5
    L5                                      ; ED2A
    REST                                    ; ED2B
    L4                                      ; ED2C
    NOTE B3                                 ; ED2D B4
    L1                                      ; ED2E
    NOTE B3                                 ; ED2F B4
    L5                                      ; ED30
    REST                                    ; ED31
    L1                                      ; ED32
    NOTE Cs4                                ; ED33 Cs5
    REST                                    ; ED34
    NOTE Cs4                                ; ED35 Cs5
    REST                                    ; ED36
    L4                                      ; ED37
    REST                                    ; ED38
    L1                                      ; ED39
    NOTE B3                                 ; ED3A B4
    REST                                    ; ED3B
    NOTE B3                                 ; ED3C B4
    REST                                    ; ED3D
    L4                                      ; ED3E
    REST                                    ; ED3F
    L1                                      ; ED40
    NOTE Cs4                                ; ED41 Cs5
    L3                                      ; ED42
    REST                                    ; ED43
    L1                                      ; ED44
    NOTE B3                                 ; ED45 B4
    L19                                     ; ED46
    REST                                    ; ED47
    L1                                      ; ED48
    NOTE Gs3                                ; ED49 Gs4
    REST                                    ; ED4A
    NOTE Gs3                                ; ED4B Gs4
    L5                                      ; ED4C
    REST                                    ; ED4D
    L1                                      ; ED4E
    NOTE As3                                ; ED4F As4
    L5                                      ; ED50
    REST                                    ; ED51
    L4                                      ; ED52
    NOTE Gs3                                ; ED53 Gs4
    L1                                      ; ED54
    NOTE Gs3                                ; ED55 Gs4
    L5                                      ; ED56
    REST                                    ; ED57
    L1                                      ; ED58
    NOTE As3                                ; ED59 As4
    REST                                    ; ED5A
    NOTE As3                                ; ED5B As4
    L5                                      ; ED5C
    REST                                    ; ED5D
    L1                                      ; ED5E
    NOTE Gs3                                ; ED5F Gs4
    REST                                    ; ED60
    NOTE Gs3                                ; ED61 Gs4
    L5                                      ; ED62
    REST                                    ; ED63
    L1                                      ; ED64
    NOTE As3                                ; ED65 As4
    L3                                      ; ED66
    REST                                    ; ED67
    L1                                      ; ED68
    NOTE Gs3                                ; ED69 Gs4
    L15                                     ; ED6A
    REST                                    ; ED6B
    END_SONG                                ; ED6C
Song_10_ch2:
    TEMPO $BB                               ; ED6D
    GATE $FF                                ; ED6F
    VOL $FF                                 ; ED71
    INSTR $03, $00                          ; ED73
    VIBRATO $07, $00, $1E, $78              ; ED76
    TRANSPOSE $00                           ; ED7B
    RELTIME $06                             ; ED7D
    INSTR $03, $01                          ; ED7F
    TRANSPOSE $0C                           ; ED82
    L8                                      ; ED84
    L8                                      ; ED85
    NOTE F4                                 ; ED86
    NOTE E4                                 ; ED87
    NOTE Ds4                                ; ED88
    L32                                     ; ED89
    NOTE Cs4                                ; ED8A
    L12                                     ; ED8B
    NOTE F4                                 ; ED8C
    L4                                      ; ED8D
    NOTE F4                                 ; ED8E
    L12                                     ; ED8F
    NOTE F4                                 ; ED90
    L4                                      ; ED91
    NOTE F4                                 ; ED92
    L14                                     ; ED93
    NOTE F4                                 ; ED94
    L4                                      ; ED95
    REST                                    ; ED96
    L2                                      ; ED97
    NOTE C4                                 ; ED98
    REST                                    ; ED99
    NOTE F3                                 ; ED9A
    L6                                      ; ED9B
    REST                                    ; ED9C
    L2                                      ; ED9D
    NOTE Gs4                                ; ED9E
    NOTE B4                                 ; ED9F
    NOTE Ds5                                ; EDA0
    NOTE Gs5                                ; EDA1
    L1                                      ; EDA2
    NOTE G5                                 ; EDA3
    L3                                      ; EDA4
    REST                                    ; EDA5
    L1                                      ; EDA6
    NOTE Ds5                                ; EDA7
    L3                                      ; EDA8
    REST                                    ; EDA9
    L4                                      ; EDAA
    NOTE Fs5                                ; EDAB
    L2                                      ; EDAC
    NOTE Cs5                                ; EDAD
    NOTE Ds5                                ; EDAE
    L16                                     ; EDAF
    NOTE E5                                 ; EDB0
Song_10_loop4:
    L2                                      ; EDB1
    NOTE Gs3                                ; EDB2
    L6                                      ; EDB3
    REST                                    ; EDB4
    L2                                      ; EDB5
    NOTE Ds3                                ; EDB6
    L6                                      ; EDB7
    REST                                    ; EDB8
    LOOP_A $03, Song_10_loop4-Song_10       ; EDB9
    L2                                      ; EDBD
    NOTE Gs3                                ; EDBE
    REST                                    ; EDBF
    L4                                      ; EDC0
    NOTE Gs3                                ; EDC1
    NOTE G3                                 ; EDC2
    NOTE Fs3                                ; EDC3
Song_10_loop5:
    L2                                      ; EDC4
    NOTE F3                                 ; EDC5
    L6                                      ; EDC6
    REST                                    ; EDC7
    L2                                      ; EDC8
    NOTE C3                                 ; EDC9
    L6                                      ; EDCA
    REST                                    ; EDCB
    LOOP_B $03, Song_10_loop5-Song_10       ; EDCC
    L2                                      ; EDD0
    NOTE F3                                 ; EDD1
    L6                                      ; EDD2
    REST                                    ; EDD3
    L8                                      ; EDD4
    NOTE F2                                 ; EDD5
    END_SONG                                ; EDD6
Song_10_ch3:
    TEMPO $BB                               ; EDD7
    GATE $FF                                ; EDD9
    VOL $FF                                 ; EDDB
    INSTR $03, $00                          ; EDDD
    VIBRATO_5 $07, $00, $1E, $78, $D8       ; EDE0
    L0                                      ; EDE6
    RELTIME $06                             ; EDE7
    INSTR $03, $01                          ; EDE9
    TRANSPOSE $0C                           ; EDEC
    L8                                      ; EDEE
    L63                                     ; EDEF
    REST                                    ; EDF0
    REST                                    ; EDF1
    REST                                    ; EDF2
    REST                                    ; EDF3
    REST                                    ; EDF4
    REST                                    ; EDF5
    REST                                    ; EDF6
    END_SONG                                ; EDF7
Song_12:
    .byte $FF,$00,<(Song_12_ch0-Song_12),>(Song_12_ch0-Song_12),$01,<(Song_12_ch1-Song_12),>(Song_12_ch1-Song_12),$02,<(Song_12_ch2-Song_12),>(Song_12_ch2-Song_12),$03,<(Song_12_ch3-Song_12),>(Song_12_ch3-Song_12),$FF; EDF8 song 18 header: ch0 +000E, ch1 +003B, ch2 +0068, ch3 +00DB
Song_12_ch0:
    TEMPO $BB                               ; EE06
    GATE $FF                                ; EE08
    VOL $FF                                 ; EE0A
    INSTR $03, $00                          ; EE0C
    VIBRATO $07, $00, $1E, $78              ; EE0F
    TRANSPOSE $00                           ; EE14
    RELTIME $06                             ; EE16
    INSTR $03, $01                          ; EE18
    TRANSPOSE $0C                           ; EE1B
    L8                                      ; EE1D
    L4                                      ; EE1E
    NOTE E5                                 ; EE1F E6
    NOTE Fs5                                ; EE20 Fs6
    NOTE As5                                ; EE21 As6
    L32                                     ; EE22
    NOTE Gs5                                ; EE23 Gs6
    L16                                     ; EE24
    NOTE D5                                 ; EE25 D6
    NOTE C5                                 ; EE26 C6
    L32                                     ; EE27
    NOTE F5                                 ; EE28 F6
    NOTE F5                                 ; EE29 F6
    L16                                     ; EE2A
    NOTE D5                                 ; EE2B D6
    NOTE C5                                 ; EE2C C6
    NOTE F5                                 ; EE2D F6
    NOTE Ds5                                ; EE2E Ds6
    L32                                     ; EE2F
    NOTE G5                                 ; EE30 G6
    NOTE G5                                 ; EE31 G6
    END_SONG                                ; EE32
Song_12_ch1:
    TEMPO $BB                               ; EE33
    GATE $FF                                ; EE35
    VOL $FF                                 ; EE37
    INSTR $03, $00                          ; EE39
    VIBRATO $07, $00, $1E, $78              ; EE3C
    TRANSPOSE $00                           ; EE41
    RELTIME $06                             ; EE43
    INSTR $03, $01                          ; EE45
    TRANSPOSE $0C                           ; EE48
    L8                                      ; EE4A
    L4                                      ; EE4B
    NOTE G4                                 ; EE4C G5
    NOTE A4                                 ; EE4D A5
    NOTE B4                                 ; EE4E B5
    L32                                     ; EE4F
    NOTE A4                                 ; EE50 A5
    L16                                     ; EE51
    NOTE G4                                 ; EE52 G5
    NOTE F4                                 ; EE53 F5
    L32                                     ; EE54
    NOTE As4                                ; EE55 As5
    NOTE As4                                ; EE56 As5
    L16                                     ; EE57
    NOTE G4                                 ; EE58 G5
    NOTE F4                                 ; EE59 F5
    NOTE As4                                ; EE5A As5
    NOTE Gs4                                ; EE5B Gs5
    L32                                     ; EE5C
    NOTE C5                                 ; EE5D C6
    NOTE C5                                 ; EE5E C6
    END_SONG                                ; EE5F
Song_12_ch2:
    TEMPO $BB                               ; EE60
    GATE $FF                                ; EE62
    VOL $FF                                 ; EE64
    INSTR $03, $00                          ; EE66
    VIBRATO $07, $00, $1E, $78              ; EE69
    TRANSPOSE $00                           ; EE6E
    RELTIME $06                             ; EE70
    INSTR $03, $01                          ; EE72
    TRANSPOSE $0C                           ; EE75
    L8                                      ; EE77
    L4                                      ; EE78
    NOTE Cs3                                ; EE79
    NOTE Ds3                                ; EE7A
    NOTE E3                                 ; EE7B
    L16                                     ; EE7C
    NOTE F3                                 ; EE7D
    L1                                      ; EE7E
    NOTE B3                                 ; EE7F
    NOTE As3                                ; EE80
    L24                                     ; EE81
    NOTE B3                                 ; EE82
    L36                                     ; EE83
    REST                                    ; EE84
    L3                                      ; EE85
    NOTE Fs3                                ; EE86
    L1                                      ; EE87
    NOTE C3                                 ; EE88
    L3                                      ; EE89
    NOTE Cs3                                ; EE8A
    L4                                      ; EE8B
    NOTE F3                                 ; EE8C
    L1                                      ; EE8D
    NOTE Ds3                                ; EE8E
    L3                                      ; EE8F
    NOTE As2                                ; EE90
    L1                                      ; EE91
    NOTE C3                                 ; EE92
    L16                                     ; EE93
    NOTE Cs3                                ; EE94
    L1                                      ; EE95
    REST                                    ; EE96
    NOTE Gs2                                ; EE97
    NOTE A2                                 ; EE98
    NOTE As2                                ; EE99
    NOTE Cs3                                ; EE9A
    NOTE C3                                 ; EE9B
    NOTE B2                                 ; EE9C
    NOTE As2                                ; EE9D
    NOTE A2                                 ; EE9E
    NOTE Fs2                                ; EE9F
    NOTE Gs2                                ; EEA0
    NOTE As2                                ; EEA1
    NOTE D3                                 ; EEA2
    NOTE As2                                ; EEA3
    NOTE C3                                 ; EEA4
    NOTE F3                                 ; EEA5
    L11                                     ; EEA6
    REST                                    ; EEA7
    L1                                      ; EEA8
    NOTE D3                                 ; EEA9
    L3                                      ; EEAA
    NOTE Cs3                                ; EEAB
    L9                                      ; EEAC
    NOTE C3                                 ; EEAD
    L3                                      ; EEAE
    REST                                    ; EEAF
    L1                                      ; EEB0
    NOTE C3                                 ; EEB1
    L3                                      ; EEB2
    NOTE B2                                 ; EEB3
    L9                                      ; EEB4
    NOTE As2                                ; EEB5
    L3                                      ; EEB6
    REST                                    ; EEB7
    L1                                      ; EEB8
    NOTE As2                                ; EEB9
    L3                                      ; EEBA
    NOTE A2                                 ; EEBB
    L9                                      ; EEBC
    NOTE Gs2                                ; EEBD
    L3                                      ; EEBE
    REST                                    ; EEBF
    L1                                      ; EEC0
    NOTE Gs2                                ; EEC1
    L3                                      ; EEC2
    NOTE Fs2                                ; EEC3
    L25                                     ; EEC4
    NOTE F2                                 ; EEC5
    L8                                      ; EEC6
    REST                                    ; EEC7
    L1                                      ; EEC8
    NOTE Gs3                                ; EEC9
    L2                                      ; EECA
    NOTE A3                                 ; EECB
    L1                                      ; EECC
    NOTE Gs3                                ; EECD
    L12                                     ; EECE
    NOTE A3                                 ; EECF
    L16                                     ; EED0
    REST                                    ; EED1
    END_SONG                                ; EED2
Song_12_ch3:
    TEMPO $BB                               ; EED3
    GATE $FF                                ; EED5
    VOL $FF                                 ; EED7
    INSTR $03, $00                          ; EED9
    VIBRATO_5 $07, $00, $1E, $78, $D8       ; EEDC
    L0                                      ; EEE2
    RELTIME $06                             ; EEE3
    INSTR $03, $01                          ; EEE5
    TRANSPOSE $0C                           ; EEE8
    L8                                      ; EEEA
    L63                                     ; EEEB
    REST                                    ; EEEC
    REST                                    ; EEED
    REST                                    ; EEEE
    REST                                    ; EEEF
    REST                                    ; EEF0
    END_SONG                                ; EEF1
Song_13:
    .byte $FF,$00,<(Song_13_ch0-Song_13),>(Song_13_ch0-Song_13),$01,<(Song_13_ch1-Song_13),>(Song_13_ch1-Song_13),$02,<(Song_13_ch2-Song_13),>(Song_13_ch2-Song_13),$03,<(Song_13_ch3-Song_13),>(Song_13_ch3-Song_13),$FF; EEF2 song 19 header: ch0 +000E, ch1 +0082, ch2 +0102, ch3 +0188
Song_13_ch0:
    TEMPO $88                               ; EF00
    GATE $FF                                ; EF02
    VOL $FF                                 ; EF04
    INSTR $03, $00                          ; EF06
    VIBRATO $07, $00, $1E, $78              ; EF09
    TRANSPOSE $00                           ; EF0E
    RELTIME $06                             ; EF10
    INSTR $03, $01                          ; EF12
    TRANSPOSE $0C                           ; EF15
    L8                                      ; EF17
Song_13_loop1:
    L3                                      ; EF18
    REST                                    ; EF19
    L1                                      ; EF1A
    NOTE Ds5                                ; EF1B Ds6
    REST                                    ; EF1C
    L6                                      ; EF1D
    NOTE Cs5                                ; EF1E Cs6
    L4                                      ; EF1F
    REST                                    ; EF20
    L1                                      ; EF21
    NOTE Gs4                                ; EF22 Gs5
    REST                                    ; EF23
    L6                                      ; EF24
    NOTE Fs4                                ; EF25 Fs5
    L4                                      ; EF26
    REST                                    ; EF27
    L1                                      ; EF28
    NOTE Ds5                                ; EF29 Ds6
    REST                                    ; EF2A
    L6                                      ; EF2B
    NOTE Cs5                                ; EF2C Cs6
    L3                                      ; EF2D
    REST                                    ; EF2E
    L4                                      ; EF2F
    NOTE G4                                 ; EF30 G5
    L2                                      ; EF31
    REST                                    ; EF32
    L4                                      ; EF33
    NOTE A4                                 ; EF34 A5
    L3                                      ; EF35
    REST                                    ; EF36
    L1                                      ; EF37
    NOTE Ds5                                ; EF38 Ds6
    REST                                    ; EF39
    L6                                      ; EF3A
    NOTE Cs5                                ; EF3B Cs6
    L4                                      ; EF3C
    REST                                    ; EF3D
    L1                                      ; EF3E
    NOTE Gs4                                ; EF3F Gs5
    REST                                    ; EF40
    L6                                      ; EF41
    NOTE Fs4                                ; EF42 Fs5
    L1                                      ; EF43
    REST                                    ; EF44
    L12                                     ; EF45
    NOTE G5                                 ; EF46 G6
    NOTE Fs5                                ; EF47 Fs6
    L24                                     ; EF48
    NOTE E5                                 ; EF49 E6
    LOOP_A $02, Song_13_loop1-Song_13       ; EF4A
    L3                                      ; EF4E
    REST                                    ; EF4F
    L1                                      ; EF50
    NOTE E4                                 ; EF51 E5
    L4                                      ; EF52
    REST                                    ; EF53
    NOTE Fs4                                ; EF54 Fs5
    L5                                      ; EF55
    NOTE E4                                 ; EF56 E5
    L8                                      ; EF57
    NOTE Fs4                                ; EF58 Fs5
    L2                                      ; EF59
    REST                                    ; EF5A
    L1                                      ; EF5B
    NOTE Gs4                                ; EF5C Gs5
    L4                                      ; EF5D
    REST                                    ; EF5E
    NOTE As4                                ; EF5F As5
    L5                                      ; EF60
    NOTE Gs4                                ; EF61 Gs5
    L8                                      ; EF62
    NOTE As4                                ; EF63 As5
    L2                                      ; EF64
    REST                                    ; EF65
    L1                                      ; EF66
    NOTE G4                                 ; EF67 G5
    L4                                      ; EF68
    REST                                    ; EF69
    NOTE A4                                 ; EF6A A5
    L2                                      ; EF6B
    NOTE B4                                 ; EF6C B5
    L1                                      ; EF6D
    NOTE B4                                 ; EF6E B5
    L3                                      ; EF6F
    REST                                    ; EF70
    L18                                     ; EF71
    NOTE B5                                 ; EF72 B6
    END_SONG                                ; EF73
Song_13_ch1:
    TEMPO $88                               ; EF74
    GATE $FF                                ; EF76
    VOL $FF                                 ; EF78
    INSTR $03, $00                          ; EF7A
    VIBRATO $07, $00, $1E, $78              ; EF7D
    TRANSPOSE $00                           ; EF82
    RELTIME $06                             ; EF84
    INSTR $03, $01                          ; EF86
    TRANSPOSE $0C                           ; EF89
    L8                                      ; EF8B
Song_13_loop2:
    L3                                      ; EF8C
    REST                                    ; EF8D
    L1                                      ; EF8E
    NOTE E4                                 ; EF8F E5
    REST                                    ; EF90
    L6                                      ; EF91
    NOTE E4                                 ; EF92 E5
    L4                                      ; EF93
    REST                                    ; EF94
    L1                                      ; EF95
    NOTE A3                                 ; EF96 A4
    REST                                    ; EF97
    L6                                      ; EF98
    NOTE A3                                 ; EF99 A4
    L4                                      ; EF9A
    REST                                    ; EF9B
    L1                                      ; EF9C
    NOTE E4                                 ; EF9D E5
    REST                                    ; EF9E
    L6                                      ; EF9F
    NOTE E4                                 ; EFA0 E5
    L3                                      ; EFA1
    REST                                    ; EFA2
    L4                                      ; EFA3
    NOTE B3                                 ; EFA4 B4
    L2                                      ; EFA5
    REST                                    ; EFA6
    L4                                      ; EFA7
    NOTE Cs4                                ; EFA8 Cs5
    L3                                      ; EFA9
    REST                                    ; EFAA
    L1                                      ; EFAB
    NOTE E4                                 ; EFAC E5
    REST                                    ; EFAD
    L6                                      ; EFAE
    NOTE E4                                 ; EFAF E5
    L4                                      ; EFB0
    REST                                    ; EFB1
    L1                                      ; EFB2
    NOTE A3                                 ; EFB3 A4
    REST                                    ; EFB4
    L6                                      ; EFB5
    NOTE A3                                 ; EFB6 A4
    L6                                      ; EFB7
    REST                                    ; EFB8
    L7                                      ; EFB9
    NOTE D4                                 ; EFBA D5
    L5                                      ; EFBB
    REST                                    ; EFBC
    L7                                      ; EFBD
    NOTE Cs4                                ; EFBE Cs5
    L3                                      ; EFBF
    REST                                    ; EFC0
    L1                                      ; EFC1
    NOTE C4                                 ; EFC2 C5
    L4                                      ; EFC3
    REST                                    ; EFC4
    NOTE D4                                 ; EFC5 D5
    L5                                      ; EFC6
    NOTE C4                                 ; EFC7 C5
    L7                                      ; EFC8
    NOTE D4                                 ; EFC9 D5
    LOOP_A $02, Song_13_loop2-Song_13       ; EFCA
    L3                                      ; EFCE
    REST                                    ; EFCF
    L1                                      ; EFD0
    NOTE Fs3                                ; EFD1 Fs4
    L4                                      ; EFD2
    REST                                    ; EFD3
    NOTE Gs3                                ; EFD4 Gs4
    L5                                      ; EFD5
    NOTE Fs3                                ; EFD6 Fs4
    L8                                      ; EFD7
    NOTE Gs3                                ; EFD8 Gs4
    L2                                      ; EFD9
    REST                                    ; EFDA
    L1                                      ; EFDB
    NOTE A3                                 ; EFDC A4
    L4                                      ; EFDD
    REST                                    ; EFDE
    NOTE B3                                 ; EFDF B4
    L5                                      ; EFE0
    NOTE A3                                 ; EFE1 A4
    L8                                      ; EFE2
    NOTE B3                                 ; EFE3 B4
    L2                                      ; EFE4
    REST                                    ; EFE5
    L1                                      ; EFE6
    NOTE A3                                 ; EFE7 A4
    L4                                      ; EFE8
    REST                                    ; EFE9
    NOTE B3                                 ; EFEA B4
    L2                                      ; EFEB
    NOTE C4                                 ; EFEC C5
    L1                                      ; EFED
    NOTE C4                                 ; EFEE C5
    L3                                      ; EFEF
    REST                                    ; EFF0
    L18                                     ; EFF1
    NOTE C5                                 ; EFF2 C6
    END_SONG                                ; EFF3
Song_13_ch2:
    TEMPO $88                               ; EFF4
    GATE $FF                                ; EFF6
    VOL $FF                                 ; EFF8
    INSTR $03, $00                          ; EFFA
    VIBRATO $07, $00, $1E, $78              ; EFFD
    TRANSPOSE $00                           ; F002
    RELTIME $06                             ; F004
    INSTR $03, $01                          ; F006
    TRANSPOSE $0C                           ; F009
    L8                                      ; F00B
Song_13_loop3:
    L2                                      ; F00C
    NOTE Cs3                                ; F00D
    L1                                      ; F00E
    NOTE Gs3                                ; F00F
    NOTE B3                                 ; F010
    REST                                    ; F011
    L7                                      ; F012
    NOTE Cs4                                ; F013
    L1                                      ; F014
    REST                                    ; F015
    NOTE Fs3                                ; F016
    NOTE Cs3                                ; F017
    L2                                      ; F018
    NOTE Gs2                                ; F019
    L6                                      ; F01A
    NOTE A2                                 ; F01B
    L1                                      ; F01C
    NOTE B2                                 ; F01D
    L2                                      ; F01E
    NOTE Cs3                                ; F01F
    L1                                      ; F020
    NOTE Gs3                                ; F021
    NOTE B3                                 ; F022
    REST                                    ; F023
    L5                                      ; F024
    NOTE Cs4                                ; F025
    L1                                      ; F026
    NOTE Cs4                                ; F027
    NOTE B3                                 ; F028
    L2                                      ; F029
    NOTE A3                                 ; F02A
    NOTE E3                                 ; F02B
    L1                                      ; F02C
    NOTE A2                                 ; F02D
    NOTE As2                                ; F02E
    L2                                      ; F02F
    NOTE B2                                 ; F030
    L3                                      ; F031
    NOTE A3                                 ; F032
    L1                                      ; F033
    NOTE Ds3                                ; F034
    L2                                      ; F035
    NOTE Cs3                                ; F036
    L1                                      ; F037
    NOTE Gs3                                ; F038
    NOTE B3                                 ; F039
    REST                                    ; F03A
    L7                                      ; F03B
    NOTE Cs4                                ; F03C
    L1                                      ; F03D
    REST                                    ; F03E
    NOTE Fs3                                ; F03F
    NOTE Cs3                                ; F040
    L2                                      ; F041
    NOTE Gs2                                ; F042
    L6                                      ; F043
    NOTE A2                                 ; F044
    L1                                      ; F045
    REST                                    ; F046
    L11                                     ; F047
    NOTE E3                                 ; F048
    L1                                      ; F049
    NOTE E3                                 ; F04A
    L11                                     ; F04B
    NOTE Ds3                                ; F04C
    L1                                      ; F04D
    NOTE Ds3                                ; F04E
    L20                                     ; F04F
    NOTE D3                                 ; F050
    L1                                      ; F051
    NOTE B2                                 ; F052
    L3                                      ; F053
    NOTE Cs3                                ; F054
    LOOP_A $02, Song_13_loop3-Song_13       ; F055
    L20                                     ; F059
    NOTE D3                                 ; F05A
    L1                                      ; F05B
    NOTE D3                                 ; F05C
    L2                                      ; F05D
    NOTE E3                                 ; F05E
    L19                                     ; F05F
    NOTE Fs3                                ; F060
    L1                                      ; F061
    NOTE Fs2                                ; F062
    L2                                      ; F063
    NOTE Gs2                                ; F064
    L4                                      ; F065
    NOTE A2                                 ; F066
    L2                                      ; F067
    NOTE E3                                 ; F068
    L1                                      ; F069
    NOTE A2                                 ; F06A
    L2                                      ; F06B
    NOTE B2                                 ; F06C
    L1                                      ; F06D
    NOTE Fs3                                ; F06E
    L2                                      ; F06F
    NOTE A2                                 ; F070
    L1                                      ; F071
    NOTE G2                                 ; F072
    L2                                      ; F073
    NOTE Gs2                                ; F074
    L1                                      ; F075
    NOTE Gs2                                ; F076
    L21                                     ; F077
    REST                                    ; F078
    END_SONG                                ; F079
Song_13_ch3:
    TEMPO $88                               ; F07A
    GATE $FF                                ; F07C
    VOL $FF                                 ; F07E
    INSTR $03, $00                          ; F080
    VIBRATO_5 $07, $00, $1E, $78, $D8       ; F083
    L0                                      ; F089
    RELTIME $06                             ; F08A
    INSTR $03, $01                          ; F08C
    TRANSPOSE $0C                           ; F08F
    L8                                      ; F091
    L63                                     ; F092
    REST                                    ; F093
    REST                                    ; F094
    REST                                    ; F095
    REST                                    ; F096
    REST                                    ; F097
    REST                                    ; F098
    END_SONG                                ; F099
Song_14:
    .byte $FF,$00,<(Song_14_ch0-Song_14),>(Song_14_ch0-Song_14),$01,<(Song_14_ch1-Song_14),>(Song_14_ch1-Song_14),$02,<(Song_14_ch2-Song_14),>(Song_14_ch2-Song_14),$03,<(Song_14_ch3-Song_14),>(Song_14_ch3-Song_14),$FF; F09A song 20 header: ch0 +000E, ch1 +00A7, ch2 +014C, ch3 +018E
Song_14_ch0:
    TEMPO $AA                               ; F0A8
    GATE $FF                                ; F0AA
    VOL $FF                                 ; F0AC
    INSTR $03, $00                          ; F0AE
    VIBRATO $07, $00, $1E, $78              ; F0B1
    TRANSPOSE $00                           ; F0B6
    RELTIME $06                             ; F0B8
    INSTR $03, $01                          ; F0BA
    TRANSPOSE $0C                           ; F0BD
    L8                                      ; F0BF
    L3                                      ; F0C0
    NOTE G5                                 ; F0C1 G6
    NOTE As5                                ; F0C2 As6
    L18                                     ; F0C3
    NOTE Ds6                                ; F0C4 Ds7
    L3                                      ; F0C5
    NOTE Cs6                                ; F0C6 Cs7
    NOTE As5                                ; F0C7 As6
    L13                                     ; F0C8
    NOTE F5                                 ; F0C9 F6
    L1                                      ; F0CA
    REST                                    ; F0CB
    L2                                      ; F0CC
    NOTE Ds5                                ; F0CD Ds6
    NOTE F5                                 ; F0CE F6
    L12                                     ; F0CF
    NOTE Ds5                                ; F0D0 Ds6
    L3                                      ; F0D1
    NOTE Fs5                                ; F0D2 Fs6
    NOTE F5                                 ; F0D3 F6
    NOTE Ds5                                ; F0D4 Ds6
    NOTE F5                                 ; F0D5 F6
    L33                                     ; F0D6
    NOTE Ds5                                ; F0D7 Ds6
    NOTE Ds5                                ; F0D8 Ds6
    L3                                      ; F0D9
    NOTE Ds4                                ; F0DA Ds5
    NOTE F4                                 ; F0DB F5
    L17                                     ; F0DC
    NOTE G4                                 ; F0DD G5
    L1                                      ; F0DE
    REST                                    ; F0DF
    L3                                      ; F0E0
    NOTE G4                                 ; F0E1 G5
    NOTE Gs4                                ; F0E2 Gs5
    L16                                     ; F0E3
    NOTE As4                                ; F0E4 As5
    L2                                      ; F0E5
    REST                                    ; F0E6
    L3                                      ; F0E7
    NOTE C5                                 ; F0E8 C6
    NOTE D5                                 ; F0E9 D6
    L6                                      ; F0EA
    NOTE Ds5                                ; F0EB Ds6
    L12                                     ; F0EC
    NOTE C5                                 ; F0ED C6
    L6                                      ; F0EE
    NOTE Gs4                                ; F0EF Gs5
    L2                                      ; F0F0
    NOTE As4                                ; F0F1 As5
    NOTE C5                                 ; F0F2 C6
    L15                                     ; F0F3
    NOTE As4                                ; F0F4 As5
    L1                                      ; F0F5
    REST                                    ; F0F6
    L3                                      ; F0F7
    NOTE As4                                ; F0F8 As5
    NOTE G4                                 ; F0F9 G5
    L37                                     ; F0FA
    NOTE D4                                 ; F0FB D5
    L5                                      ; F0FC
    REST                                    ; F0FD
    L3                                      ; F0FE
    NOTE C5                                 ; F0FF C6
    NOTE As4                                ; F100 As5
    L38                                     ; F101
    NOTE Ds4                                ; F102 Ds5
    L5                                      ; F103
    REST                                    ; F104
    L3                                      ; F105
    NOTE As4                                ; F106 As5
    NOTE G4                                 ; F107 G5
    L39                                     ; F108
    NOTE D4                                 ; F109 D5
    L3                                      ; F10A
    REST                                    ; F10B
    NOTE C5                                 ; F10C C6
    NOTE D5                                 ; F10D D6
    L30                                     ; F10E
    NOTE Ds5                                ; F10F Ds6
    L6                                      ; F110
    NOTE Ds6                                ; F111 Ds7
    NOTE D6                                 ; F112 D7
    NOTE C6                                 ; F113 C7
    L12                                     ; F114
    NOTE As5                                ; F115 As6
    L15                                     ; F116
    NOTE G5                                 ; F117 G6
    L3                                      ; F118
    REST                                    ; F119
    L6                                      ; F11A
    NOTE Ds6                                ; F11B Ds7
    NOTE D6                                 ; F11C D7
    NOTE C6                                 ; F11D C7
    L9                                      ; F11E
    NOTE D6                                 ; F11F D7
    L3                                      ; F120
    NOTE G6                                 ; F121 G7
    L15                                     ; F122
    NOTE G6                                 ; F123 G7
    L4                                      ; F124
    REST                                    ; F125
    L6                                      ; F126
    NOTE Ds6                                ; F127 Ds7
    NOTE D6                                 ; F128 D7
    NOTE C6                                 ; F129 C7
    L12                                     ; F12A
    NOTE As5                                ; F12B As6
    L25                                     ; F12C
    NOTE F5                                 ; F12D F6
    L5                                      ; F12E
    REST                                    ; F12F
    L3                                      ; F130
    NOTE F5                                 ; F131 F6
    NOTE G5                                 ; F132 G6
    NOTE Gs5                                ; F133 Gs6
    NOTE G5                                 ; F134 G6
    NOTE F5                                 ; F135 F6
    L24                                     ; F136
    NOTE Ds5                                ; F137 Ds6
    L3                                      ; F138
    REST                                    ; F139
    NOTE Gs5                                ; F13A Gs6
    NOTE G5                                 ; F13B G6
    NOTE Ds5                                ; F13C Ds6
    NOTE F5                                 ; F13D F6
    L48                                     ; F13E
    NOTE Ds5                                ; F13F Ds6
    END_SONG                                ; F140
Song_14_ch1:
    TEMPO $AA                               ; F141
    GATE $FF                                ; F143
    VOL $AA                                 ; F145
    INSTR $03, $00                          ; F147
    VIBRATO $07, $00, $1E, $78              ; F14A
    TRANSPOSE $00                           ; F14F
    RELTIME $06                             ; F151
    INSTR $03, $01                          ; F153
    TRANSPOSE $0C                           ; F156
    L8                                      ; F158
    L3                                      ; F159
    REST                                    ; F15A
    REST                                    ; F15B
    NOTE G4                                 ; F15C
    NOTE As4                                ; F15D
    NOTE Ds5                                ; F15E
    NOTE G5                                 ; F15F
    L6                                      ; F160
    NOTE G5                                 ; F161
    NOTE G5                                 ; F162
    L3                                      ; F163
    NOTE F4                                 ; F164
    NOTE As4                                ; F165
    NOTE Cs5                                ; F166
    NOTE F5                                 ; F167
    L9                                      ; F168
    REST                                    ; F169
    L3                                      ; F16A
    NOTE B3                                 ; F16B
    NOTE Fs4                                ; F16C
    NOTE B4                                 ; F16D
    NOTE Ds5                                ; F16E
    NOTE B4                                 ; F16F
    NOTE Fs4                                ; F170
    NOTE Ds4                                ; F171
    L9                                      ; F172
    NOTE B3                                 ; F173
    L1                                      ; F174
    NOTE B3                                 ; F175
    NOTE Ds4                                ; F176
    NOTE Gs4                                ; F177
    L3                                      ; F178
    NOTE B4                                 ; F179
    L1                                      ; F17A
    NOTE Ds4                                ; F17B
    NOTE Gs4                                ; F17C
    NOTE B4                                 ; F17D
    L6                                      ; F17E
    NOTE Ds5                                ; F17F
    REST                                    ; F180
    L3                                      ; F181
    NOTE Ds4                                ; F182
    NOTE G4                                 ; F183
    NOTE As4                                ; F184
    NOTE Ds5                                ; F185
    L12                                     ; F186
    REST                                    ; F187
    L3                                      ; F188
    NOTE Ds4                                ; F189
    NOTE G4                                 ; F18A
    NOTE As4                                ; F18B
    NOTE Ds5                                ; F18C
    L9                                      ; F18D
    REST                                    ; F18E
    L3                                      ; F18F
    NOTE G4                                 ; F190
    NOTE C5                                 ; F191
    L15                                     ; F192
    NOTE Ds5                                ; F193
    L3                                      ; F194
    NOTE D4                                 ; F195
    NOTE G4                                 ; F196
    NOTE As4                                ; F197
    L15                                     ; F198
    NOTE D5                                 ; F199
    L3                                      ; F19A
    NOTE Ds4                                ; F19B
    NOTE Gs4                                ; F19C
    NOTE C5                                 ; F19D
    L15                                     ; F19E
    NOTE Ds5                                ; F19F
    L3                                      ; F1A0
    NOTE Ds4                                ; F1A1
    NOTE G4                                 ; F1A2
    NOTE As4                                ; F1A3
    L15                                     ; F1A4
    NOTE Ds5                                ; F1A5
    L15                                     ; F1A6
    REST                                    ; F1A7
    L12                                     ; F1A8
    NOTE D5                                 ; F1A9
    NOTE C5                                 ; F1AA
    NOTE As4                                ; F1AB
    NOTE C5                                 ; F1AC
    NOTE C4                                 ; F1AD
    NOTE As3                                ; F1AE
    NOTE Gs3                                ; F1AF
    L3                                      ; F1B0
    NOTE D4                                 ; F1B1
    NOTE G4                                 ; F1B2
    NOTE As4                                ; F1B3
    L15                                     ; F1B4
    NOTE D5                                 ; F1B5
    L12                                     ; F1B6
    NOTE C5                                 ; F1B7
    NOTE As4                                ; F1B8
    L24                                     ; F1B9
    NOTE C5                                 ; F1BA
    L3                                      ; F1BB
    NOTE Ds4                                ; F1BC
    NOTE Gs4                                ; F1BD
    NOTE C5                                 ; F1BE
    L15                                     ; F1BF
    NOTE Ds5                                ; F1C0
    L12                                     ; F1C1
    REST                                    ; F1C2
    L6                                      ; F1C3
    NOTE G4                                 ; F1C4
    NOTE Ds4                                ; F1C5
    L12                                     ; F1C6
    NOTE C4                                 ; F1C7
    L6                                      ; F1C8
    NOTE Ds4                                ; F1C9
    NOTE F4                                 ; F1CA
    L9                                      ; F1CB
    NOTE G4                                 ; F1CC
    L3                                      ; F1CD
    NOTE As4                                ; F1CE
    L18                                     ; F1CF
    NOTE As4                                ; F1D0
    L30                                     ; F1D1
    REST                                    ; F1D2
    L12                                     ; F1D3
    NOTE F4                                 ; F1D4
    NOTE Ds4                                ; F1D5
    NOTE D4                                 ; F1D6
    L12                                     ; F1D7
    NOTE Ds3                                ; F1D8
    L6                                      ; F1D9
    NOTE F3                                 ; F1DA
    NOTE G3                                 ; F1DB
    L13                                     ; F1DC
    NOTE Gs3                                ; F1DD
    L3                                      ; F1DE
    NOTE F4                                 ; F1DF
    NOTE Ds4                                ; F1E0
    NOTE C4                                 ; F1E1
    NOTE D4                                 ; F1E2
    L48                                     ; F1E3
    NOTE Ds4                                ; F1E4
    END_SONG                                ; F1E5
Song_14_ch2:
    TEMPO $AA                               ; F1E6
    GATE $FF                                ; F1E8
    VOL $FF                                 ; F1EA
    INSTR $03, $00                          ; F1EC
    VIBRATO $07, $00, $1E, $78              ; F1EF
    TRANSPOSE $00                           ; F1F4
    RELTIME $06                             ; F1F6
    INSTR $03, $01                          ; F1F8
    TRANSPOSE $0C                           ; F1FB
    L8                                      ; F1FD
    L24                                     ; F1FE
    NOTE Ds3                                ; F1FF
    NOTE As2                                ; F200
    NOTE B2                                 ; F201
    NOTE Gs2                                ; F202
    L48                                     ; F203
    NOTE Ds3                                ; F204
    L24                                     ; F205
    NOTE C4                                 ; F206
    NOTE As3                                ; F207
    NOTE Gs3                                ; F208
    NOTE As3                                ; F209
    L49                                     ; F20A
    NOTE As3                                ; F20B
    NOTE Gs3                                ; F20C
    NOTE As3                                ; F20D
    NOTE Gs3                                ; F20E
    L24                                     ; F20F
    NOTE Ds3                                ; F210
    L12                                     ; F211
    NOTE Gs2                                ; F212
    L6                                      ; F213
    NOTE C3                                 ; F214
    NOTE Gs2                                ; F215
    L12                                     ; F216
    NOTE G2                                 ; F217
    L6                                      ; F218
    NOTE A2                                 ; F219
    NOTE As2                                ; F21A
    L12                                     ; F21B
    NOTE C3                                 ; F21C
    L6                                      ; F21D
    NOTE D3                                 ; F21E
    NOTE Ds3                                ; F21F
    L24                                     ; F220
    NOTE F3                                 ; F221
    NOTE As2                                ; F222
    NOTE Gs2                                ; F223
    NOTE F2                                 ; F224
    L48                                     ; F225
    NOTE Ds2                                ; F226
    END_SONG                                ; F227
Song_14_ch3:
    TEMPO $88                               ; F228
    GATE $FF                                ; F22A
    VOL $FF                                 ; F22C
    INSTR $03, $00                          ; F22E
    VIBRATO_5 $07, $00, $1E, $78, $D8       ; F231
    L0                                      ; F237
    RELTIME $06                             ; F238
    INSTR $03, $01                          ; F23A
    TRANSPOSE $0C                           ; F23D
    L8                                      ; F23F
    L63                                     ; F240
    REST                                    ; F241
    REST                                    ; F242
    REST                                    ; F243
    REST                                    ; F244
    REST                                    ; F245
    REST                                    ; F246
    REST                                    ; F247
    REST                                    ; F248
    REST                                    ; F249
    REST                                    ; F24A
    REST                                    ; F24B
    END_SONG                                ; F24C
Song_15:
    .byte $FF,$00,<(Song_15_ch0-Song_15),>(Song_15_ch0-Song_15),$01,<(Song_15_ch1-Song_15),>(Song_15_ch1-Song_15),$02,<(Song_15_ch2-Song_15),>(Song_15_ch2-Song_15),$03,<(Song_15_ch3-Song_15),>(Song_15_ch3-Song_15),$FF; F24D song 21 header: ch0 +000E, ch1 +0044, ch2 +0094, ch3 +00B8
Song_15_ch0:
    TEMPO $66                               ; F25B
    GATE $FF                                ; F25D
    VOL $FF                                 ; F25F
    INSTR $03, $00                          ; F261
    VIBRATO $07, $00, $1E, $78              ; F264
    TRANSPOSE $00                           ; F269
    RELTIME $06                             ; F26B
    INSTR $03, $01                          ; F26D
    TRANSPOSE $0C                           ; F270
    L8                                      ; F272
    L24                                     ; F273
    REST                                    ; F274
    L6                                      ; F275
    NOTE Ds5                                ; F276 Ds6
    REST                                    ; F277
    L12                                     ; F278
    NOTE Gs4                                ; F279 Gs5
    NOTE Ds5                                ; F27A Ds6
    L3                                      ; F27B
    NOTE F5                                 ; F27C F6
    L6                                      ; F27D
    NOTE Gs5                                ; F27E Gs6
    L3                                      ; F27F
    NOTE Fs5                                ; F280 Fs6
    L12                                     ; F281
    NOTE Ds5                                ; F282 Ds6
    REST                                    ; F283
    NOTE Ds5                                ; F284 Ds6
    REST                                    ; F285
    NOTE Ds5                                ; F286 Ds6
    L3                                      ; F287
    NOTE F5                                 ; F288 F6
    L6                                      ; F289
    NOTE Gs5                                ; F28A Gs6
    L3                                      ; F28B
    NOTE Fs5                                ; F28C Fs6
    L12                                     ; F28D
    NOTE Ds5                                ; F28E Ds6
    REST                                    ; F28F
    END_SONG                                ; F290
Song_15_ch1:
    TEMPO $66                               ; F291
    GATE $FF                                ; F293
    VOL $FF                                 ; F295
    INSTR $03, $00                          ; F297
    VIBRATO $07, $00, $1E, $78              ; F29A
    TRANSPOSE $00                           ; F29F
    RELTIME $06                             ; F2A1
    INSTR $03, $01                          ; F2A3
    TRANSPOSE $0C                           ; F2A6
    L24                                     ; F2A8
    REST                                    ; F2A9
    L6                                      ; F2AA
    NOTE Ds4                                ; F2AB Ds5
    REST                                    ; F2AC
    L12                                     ; F2AD
    NOTE F4                                 ; F2AE F5
    NOTE As4                                ; F2AF As5
    L3                                      ; F2B0
    NOTE Cs5                                ; F2B1 Cs6
    L6                                      ; F2B2
    NOTE Ds5                                ; F2B3 Ds6
    L3                                      ; F2B4
    NOTE Ds5                                ; F2B5 Ds6
Song_15_loop1:
    L1                                      ; F2B6
    NOTE Ds4                                ; F2B7 Ds5
    REST                                    ; F2B8
    REST                                    ; F2B9
    NOTE As4                                ; F2BA As5
    NOTE B4                                 ; F2BB B5
    NOTE Gs4                                ; F2BC Gs5
    NOTE As4                                ; F2BD As5
    REST                                    ; F2BE
    REST                                    ; F2BF
    NOTE Fs4                                ; F2C0 Fs5
    REST                                    ; F2C1
    REST                                    ; F2C2
    LOOP_A $02, Song_15_loop1-Song_15       ; F2C3
    L12                                     ; F2C7
    NOTE As4                                ; F2C8 As5
    L3                                      ; F2C9
    NOTE Cs5                                ; F2CA Cs6
    L6                                      ; F2CB
    NOTE Ds5                                ; F2CC Ds6
    L3                                      ; F2CD
    NOTE Ds5                                ; F2CE Ds6
Song_15_loop2:
    L1                                      ; F2CF
    NOTE Ds4                                ; F2D0 Ds5
    REST                                    ; F2D1
    REST                                    ; F2D2
    NOTE As4                                ; F2D3 As5
    NOTE B4                                 ; F2D4 B5
    NOTE Gs4                                ; F2D5 Gs5
    NOTE As4                                ; F2D6 As5
    REST                                    ; F2D7
    REST                                    ; F2D8
    NOTE Fs4                                ; F2D9 Fs5
    REST                                    ; F2DA
    REST                                    ; F2DB
    LOOP_B $03, Song_15_loop2-Song_15       ; F2DC
    END_SONG                                ; F2E0
Song_15_ch2:
    TEMPO $66                               ; F2E1
    GATE $FF                                ; F2E3
    VOL $FF                                 ; F2E5
    INSTR $03, $00                          ; F2E7
    VIBRATO $07, $00, $1E, $78              ; F2EA
    TRANSPOSE $00                           ; F2EF
    RELTIME $06                             ; F2F1
    INSTR $03, $01                          ; F2F3
    TRANSPOSE $0C                           ; F2F6
    L8                                      ; F2F8
Song_15_loop3:
    L2                                      ; F2F9
    NOTE Ds3                                ; F2FA
    NOTE As3                                ; F2FB
    NOTE Ds4                                ; F2FC
    NOTE B3                                 ; F2FD
    NOTE Gs3                                ; F2FE
    NOTE As3                                ; F2FF
    LOOP_A $1C, Song_15_loop3-Song_15       ; F300
    END_SONG                                ; F304
Song_15_ch3:
    TEMPO $66                               ; F305
    GATE $FF                                ; F307
    VOL $FF                                 ; F309
    INSTR $03, $00                          ; F30B
    VIBRATO_5 $07, $00, $1E, $78, $D8       ; F30E
    L0                                      ; F314
    RELTIME $06                             ; F315
    INSTR $03, $01                          ; F317
    TRANSPOSE $0C                           ; F31A
    L63                                     ; F31C
    REST                                    ; F31D
    REST                                    ; F31E
    REST                                    ; F31F
    END_SONG                                ; F320
Song_16:
    .byte $FF,$00,<(Song_16_ch0-Song_16),>(Song_16_ch0-Song_16),$01,<(Song_16_ch1-Song_16),>(Song_16_ch1-Song_16),$02,<(Song_16_ch2-Song_16),>(Song_16_ch2-Song_16),$03,<(Song_16_ch3-Song_16),>(Song_16_ch3-Song_16),$FF; F321 song 22 header: ch0 +000E, ch1 +0045, ch2 +0088, ch3 +00CD
Song_16_ch0:
    TEMPO $BB                               ; F32F
    GATE $FF                                ; F331
    VOL $FF                                 ; F333
    INSTR $03, $00                          ; F335
    VIBRATO $07, $00, $1E, $78              ; F338
    TRANSPOSE $00                           ; F33D
    RELTIME $06                             ; F33F
    INSTR $03, $01                          ; F341
    TRANSPOSE $0C                           ; F344
    L8                                      ; F346
    L8                                      ; F347
    NOTE B4                                 ; F348 B5
    NOTE Cs5                                ; F349 Cs6
    L4                                      ; F34A
    NOTE D5                                 ; F34B D6
    NOTE E5                                 ; F34C E6
    NOTE Fs5                                ; F34D Fs6
    NOTE Gs5                                ; F34E Gs6
    L16                                     ; F34F
    NOTE As5                                ; F350 As6
    NOTE As5                                ; F351 As6
    NOTE Fs4                                ; F352 Fs5
    NOTE G4                                 ; F353 G5
    NOTE Fs4                                ; F354 Fs5
    NOTE Fs4                                ; F355 Fs5
    L8                                      ; F356
    NOTE B4                                 ; F357 B5
    NOTE Cs5                                ; F358 Cs6
    L4                                      ; F359
    NOTE Ds5                                ; F35A Ds6
    NOTE F5                                 ; F35B F6
    NOTE G5                                 ; F35C G6
    NOTE Gs5                                ; F35D Gs6
    L16                                     ; F35E
    NOTE As5                                ; F35F As6
    NOTE As5                                ; F360 As6
    NOTE Gs4                                ; F361 Gs5
    NOTE G4                                 ; F362 G5
    NOTE Gs4                                ; F363 Gs5
    NOTE Gs4                                ; F364 Gs5
    END_SONG                                ; F365
Song_16_ch1:
    TEMPO $BB                               ; F366
    GATE $FF                                ; F368
    VOL $FF                                 ; F36A
    INSTR $03, $00                          ; F36C
    VIBRATO $07, $00, $1E, $78              ; F36F
    TRANSPOSE $00                           ; F374
    RELTIME $06                             ; F376
    INSTR $03, $01                          ; F378
    TRANSPOSE $0C                           ; F37B
    L8                                      ; F37D
    L3                                      ; F37E
    NOTE B2                                 ; F37F B3
    L1                                      ; F380
    REST                                    ; F381
    L11                                     ; F382
    NOTE B2                                 ; F383 B3
    L1                                      ; F384
    REST                                    ; F385
    L5                                      ; F386
    NOTE B2                                 ; F387 B3
    L1                                      ; F388
    REST                                    ; F389
    L10                                     ; F38A
    NOTE B2                                 ; F38B B3
    L16                                     ; F38C
    NOTE B3                                 ; F38D B4
    NOTE Cs4                                ; F38E Cs5
    NOTE Fs3                                ; F38F Fs4
    NOTE G3                                 ; F390 G4
    NOTE Fs3                                ; F391 Fs4
    NOTE Fs3                                ; F392 Fs4
    L3                                      ; F393
    NOTE Gs2                                ; F394 Gs3
    L1                                      ; F395
    REST                                    ; F396
    L11                                     ; F397
    NOTE Gs2                                ; F398 Gs3
    L1                                      ; F399
    REST                                    ; F39A
    L5                                      ; F39B
    NOTE Gs2                                ; F39C Gs3
    L1                                      ; F39D
    REST                                    ; F39E
    L10                                     ; F39F
    NOTE Gs2                                ; F3A0 Gs3
    L16                                     ; F3A1
    NOTE B3                                 ; F3A2 B4
    NOTE Cs4                                ; F3A3 Cs5
    NOTE Gs3                                ; F3A4 Gs4
    NOTE As3                                ; F3A5 As4
    NOTE Gs3                                ; F3A6 Gs4
    NOTE Gs3                                ; F3A7 Gs4
    END_SONG                                ; F3A8
Song_16_ch2:
    TEMPO $BB                               ; F3A9
    GATE $FF                                ; F3AB
    VOL $FF                                 ; F3AD
    INSTR $03, $00                          ; F3AF
    VIBRATO $07, $00, $1E, $78              ; F3B2
    TRANSPOSE $00                           ; F3B7
    RELTIME $06                             ; F3B9
    INSTR $03, $01                          ; F3BB
    TRANSPOSE $0C                           ; F3BE
    L8                                      ; F3C0
    L3                                      ; F3C1
    NOTE B2                                 ; F3C2
    L1                                      ; F3C3
    REST                                    ; F3C4
    L11                                     ; F3C5
    NOTE B2                                 ; F3C6
    L1                                      ; F3C7
    REST                                    ; F3C8
    L5                                      ; F3C9
    NOTE B2                                 ; F3CA
    L1                                      ; F3CB
    REST                                    ; F3CC
    L42                                     ; F3CD
    NOTE B2                                 ; F3CE
    L8                                      ; F3CF
    REST                                    ; F3D0
    L24                                     ; F3D1
    NOTE B3                                 ; F3D2
    L8                                      ; F3D3
    REST                                    ; F3D4
    L24                                     ; F3D5
    NOTE B3                                 ; F3D6
    L3                                      ; F3D7
    NOTE Gs2                                ; F3D8
    L1                                      ; F3D9
    REST                                    ; F3DA
    L11                                     ; F3DB
    NOTE Gs2                                ; F3DC
    L1                                      ; F3DD
    REST                                    ; F3DE
    L5                                      ; F3DF
    NOTE Gs2                                ; F3E0
    L1                                      ; F3E1
    REST                                    ; F3E2
    L42                                     ; F3E3
    NOTE Gs2                                ; F3E4
    L8                                      ; F3E5
    REST                                    ; F3E6
    L24                                     ; F3E7
    NOTE Gs3                                ; F3E8
    L8                                      ; F3E9
    REST                                    ; F3EA
    L24                                     ; F3EB
    NOTE Gs3                                ; F3EC
    END_SONG                                ; F3ED
Song_16_ch3:
    TEMPO $BB                               ; F3EE
    GATE $FF                                ; F3F0
    VOL $FF                                 ; F3F2
    INSTR $03, $00                          ; F3F4
    VIBRATO_5 $07, $00, $1E, $78, $D8       ; F3F7
    L0                                      ; F3FD
    RELTIME $06                             ; F3FE
    INSTR $03, $01                          ; F400
    TRANSPOSE $0C                           ; F403
    L8                                      ; F405
    L63                                     ; F406
    REST                                    ; F407
    REST                                    ; F408
    REST                                    ; F409
    REST                                    ; F40A
    REST                                    ; F40B
    REST                                    ; F40C
    REST                                    ; F40D
    REST                                    ; F40E
    END_SONG                                ; F40F
Song_18:
    .byte $FF,$00,<(Song_18_ch0-Song_18),>(Song_18_ch0-Song_18),$01,<(Song_18_ch1-Song_18),>(Song_18_ch1-Song_18),$02,<(Song_18_ch2-Song_18),>(Song_18_ch2-Song_18),$03,<(Song_18_ch3-Song_18),>(Song_18_ch3-Song_18),$FF; F410 song 24 header: ch0 +000E, ch1 +004F, ch2 +0093, ch3 +00D8
Song_18_ch0:
    TEMPO $66                               ; F41E
    GATE $FF                                ; F420
    VOL $FF                                 ; F422
    INSTR $03, $00                          ; F424
    VIBRATO $07, $00, $1E, $78              ; F427
    TRANSPOSE $00                           ; F42C
    RELTIME $06                             ; F42E
    INSTR $03, $01                          ; F430
    TRANSPOSE $0C                           ; F433
    L8                                      ; F435
    L24                                     ; F436
    REST                                    ; F437
    L2                                      ; F438
    NOTE A4                                 ; F439 A5
    NOTE B4                                 ; F43A B5
    NOTE E5                                 ; F43B E6
    L14                                     ; F43C
    NOTE Fs5                                ; F43D Fs6
    L2                                      ; F43E
    NOTE F5                                 ; F43F F6
    NOTE Ds5                                ; F440 Ds6
    L24                                     ; F441
    NOTE As4                                ; F442 As5
    L2                                      ; F443
    NOTE As4                                ; F444 As5
    NOTE C5                                 ; F445 C6
    NOTE Ds5                                ; F446 Ds6
    L18                                     ; F447
    NOTE G5                                 ; F448 G6
    L2                                      ; F449
    NOTE Fs5                                ; F44A Fs6
    NOTE Cs5                                ; F44B Cs6
    NOTE A4                                 ; F44C A5
    L18                                     ; F44D
    NOTE Gs4                                ; F44E Gs5
    L2                                      ; F44F
    NOTE As4                                ; F450 As5
    NOTE C5                                 ; F451 C6
    NOTE Ds5                                ; F452 Ds6
    L4                                      ; F453
    NOTE G5                                 ; F454 G6
    L2                                      ; F455
    NOTE F5                                 ; F456 F6
    L8                                      ; F457
    NOTE G5                                 ; F458 G6
    L2                                      ; F459
    NOTE G5                                 ; F45A G6
    NOTE F5                                 ; F45B F6
    L24                                     ; F45C
    NOTE G5                                 ; F45D G6
    END_SONG                                ; F45E
Song_18_ch1:
    TEMPO $66                               ; F45F
    GATE $FF                                ; F461
    VOL $77                                 ; F463
    INSTR $03, $00                          ; F465
    VIBRATO $07, $00, $1E, $78              ; F468
    TRANSPOSE $00                           ; F46D
    RELTIME $06                             ; F46F
    INSTR $03, $01                          ; F471
    TRANSPOSE $0C                           ; F474
    L8                                      ; F476
Song_18_loop1:
    L2                                      ; F477
    NOTE As4                                ; F478 As5
    NOTE G5                                 ; F479 G6
    NOTE F5                                 ; F47A F6
    LOOP_A $04, Song_18_loop1-Song_18       ; F47B
Song_18_loop2:
    NOTE G4                                 ; F47F G5
    NOTE Fs5                                ; F480 Fs6
    NOTE E5                                 ; F481 E6
    LOOP_B $04, Song_18_loop2-Song_18       ; F482
Song_18_loop3:
    NOTE Fs4                                ; F486 Fs5
    NOTE F5                                 ; F487 F6
    NOTE Ds5                                ; F488 Ds6
    LOOP_B $04, Song_18_loop3-Song_18       ; F489
Song_18_loop4:
    NOTE Gs4                                ; F48D Gs5
    NOTE G5                                 ; F48E G6
    NOTE F5                                 ; F48F F6
    LOOP_B $04, Song_18_loop4-Song_18       ; F490
Song_18_loop5:
    NOTE A4                                 ; F494 A5
    NOTE Gs5                                ; F495 Gs6
    NOTE Fs5                                ; F496 Fs6
    LOOP_A $04, Song_18_loop5-Song_18       ; F497
Song_18_loop6:
    NOTE Gs4                                ; F49B Gs5
    NOTE G5                                 ; F49C G6
    NOTE F5                                 ; F49D F6
    LOOP_A $08, Song_18_loop6-Song_18       ; F49E
    END_SONG                                ; F4A2
Song_18_ch2:
    TEMPO $66                               ; F4A3
    GATE $FF                                ; F4A5
    VOL $FF                                 ; F4A7
    INSTR $03, $00                          ; F4A9
    VIBRATO $07, $00, $1E, $78              ; F4AC
    TRANSPOSE $00                           ; F4B1
    RELTIME $06                             ; F4B3
Song_18_F4B5:
    INSTR $03, $01                          ; F4B5
    TRANSPOSE $0C                           ; F4B8
    L8                                      ; F4BA
    L1                                      ; F4BB
    NOTE C4                                 ; F4BC
    REST                                    ; F4BD
    LOOP_A $0C, Song_18_F4B5+2-Song_18             ; F4BE
Song_18_loop7:
    NOTE D4                                 ; F4C2
    REST                                    ; F4C3
    LOOP_B $0C, Song_18_loop7-Song_18       ; F4C4
Song_18_loop8:
    NOTE Cs4                                ; F4C8
    REST                                    ; F4C9
    LOOP_B $0C, Song_18_loop8-Song_18       ; F4CA
Song_18_loop9:
    NOTE Ds4                                ; F4CE
    REST                                    ; F4CF
    LOOP_A $0C, Song_18_loop9-Song_18       ; F4D0
Song_18_loop10:
    NOTE E4                                 ; F4D4
    REST                                    ; F4D5
    LOOP_B $0C, Song_18_loop10-Song_18      ; F4D6
Song_18_loop11:
    NOTE Ds4                                ; F4DA
    REST                                    ; F4DB
    LOOP_A $0C, Song_18_loop11-Song_18      ; F4DC
    L1                                      ; F4E0
Song_18_loop12:
    NOTE C4                                 ; F4E1
    REST                                    ; F4E2
    LOOP_A $0C, Song_18_loop12-Song_18      ; F4E3
    END_SONG                                ; F4E7
Song_18_ch3:
    TEMPO $66                               ; F4E8
    GATE $FF                                ; F4EA
    VOL $FF                                 ; F4EC
    INSTR $03, $00                          ; F4EE
    VIBRATO_5 $07, $00, $1E, $78, $D8       ; F4F1
    L0                                      ; F4F7
    RELTIME $06                             ; F4F8
    INSTR $03, $01                          ; F4FA
    TRANSPOSE $0C                           ; F4FD
    L8                                      ; F4FF
    L63                                     ; F500
    REST                                    ; F501
    REST                                    ; F502
    REST                                    ; F503
    END_SONG                                ; F504
Song_19:
    .byte $FF,$00,<(Song_19_ch0-Song_19),>(Song_19_ch0-Song_19),$01,<(Song_19_ch1-Song_19),>(Song_19_ch1-Song_19),$02,<(Song_19_ch2-Song_19),>(Song_19_ch2-Song_19),$03,<(Song_19_ch3-Song_19),>(Song_19_ch3-Song_19),$FF; F505 song 25 header: ch0 +000E, ch1 +0061, ch2 +015E, ch3 +01DD
Song_19_ch0:
    TEMPO $BB                               ; F513
    GATE $FF                                ; F515
    VOL $FF                                 ; F517
    INSTR $03, $00                          ; F519
    VIBRATO $07, $00, $1E, $78              ; F51C
    TRANSPOSE $00                           ; F521
    RELTIME $06                             ; F523
    INSTR $03, $01                          ; F525
    TRANSPOSE $0C                           ; F528
    L8                                      ; F52A
    L8                                      ; F52B
    NOTE F5                                 ; F52C F6
    L4                                      ; F52D
    NOTE Gs5                                ; F52E Gs6
    L8                                      ; F52F
    NOTE C6                                 ; F530 C7
    L4                                      ; F531
    NOTE Gs5                                ; F532 Gs6
    L24                                     ; F533
    NOTE C6                                 ; F534 C7
    L8                                      ; F535
    NOTE Ds5                                ; F536 Ds6
    L4                                      ; F537
    NOTE G5                                 ; F538 G6
    L8                                      ; F539
    NOTE C6                                 ; F53A C7
    L4                                      ; F53B
    NOTE G5                                 ; F53C G6
    L24                                     ; F53D
    NOTE C6                                 ; F53E C7
    L8                                      ; F53F
    NOTE F5                                 ; F540 F6
    L4                                      ; F541
    NOTE Gs5                                ; F542 Gs6
    L8                                      ; F543
    NOTE C6                                 ; F544 C7
    L4                                      ; F545
    NOTE Gs5                                ; F546 Gs6
    L24                                     ; F547
    NOTE C6                                 ; F548 C7
    L8                                      ; F549
    NOTE Ds5                                ; F54A Ds6
    L4                                      ; F54B
    NOTE Gs5                                ; F54C Gs6
    L8                                      ; F54D
    NOTE C6                                 ; F54E C7
    L4                                      ; F54F
    NOTE Gs5                                ; F550 Gs6
    L24                                     ; F551
    NOTE C6                                 ; F552 C7
    L8                                      ; F553
    NOTE Cs5                                ; F554 Cs6
    L4                                      ; F555
    NOTE F5                                 ; F556 F6
    L8                                      ; F557
    NOTE C6                                 ; F558 C7
    L4                                      ; F559
    NOTE F5                                 ; F55A F6
    L20                                     ; F55B
    NOTE C6                                 ; F55C C7
    L4                                      ; F55D
    NOTE As5                                ; F55E As6
    L8                                      ; F55F
    NOTE G5                                 ; F560 G6
    L4                                      ; F561
    NOTE As5                                ; F562 As6
    L40                                     ; F563
    NOTE G5                                 ; F564 G6
    END_SONG                                ; F565
Song_19_ch1:
    TEMPO $BB                               ; F566
    GATE $FF                                ; F568
    VOL $FF                                 ; F56A
    INSTR $03, $00                          ; F56C
    VIBRATO $07, $00, $1E, $78              ; F56F
    TRANSPOSE $00                           ; F574
    RELTIME $06                             ; F576
    INSTR $03, $01                          ; F578
    TRANSPOSE $0C                           ; F57B
    L8                                      ; F57D
    L1                                      ; F57E
    NOTE C5                                 ; F57F C6
    REST                                    ; F580
    REST                                    ; F581
    REST                                    ; F582
Song_19_loop1:
    NOTE Ds5                                ; F583 Ds6
    REST                                    ; F584
    REST                                    ; F585
    REST                                    ; F586
    LOOP_A $05, Song_19_loop1-Song_19       ; F587
    L1                                      ; F58B
    NOTE G5                                 ; F58C G6
    REST                                    ; F58D
    REST                                    ; F58E
    REST                                    ; F58F
    NOTE Ds5                                ; F590 Ds6
    REST                                    ; F591
    REST                                    ; F592
    REST                                    ; F593
    NOTE Ds5                                ; F594 Ds6
    REST                                    ; F595
    REST                                    ; F596
    REST                                    ; F597
    NOTE C5                                 ; F598 C6
    REST                                    ; F599
    REST                                    ; F59A
    REST                                    ; F59B
    NOTE Ds5                                ; F59C Ds6
    REST                                    ; F59D
    REST                                    ; F59E
    REST                                    ; F59F
    NOTE Ds5                                ; F5A0 Ds6
    REST                                    ; F5A1
    REST                                    ; F5A2
    REST                                    ; F5A3
    NOTE As4                                ; F5A4 As5
    REST                                    ; F5A5
    REST                                    ; F5A6
    REST                                    ; F5A7
    NOTE D5                                 ; F5A8 D6
    REST                                    ; F5A9
    REST                                    ; F5AA
    REST                                    ; F5AB
Song_19_loop2:
    NOTE D5                                 ; F5AC D6
    REST                                    ; F5AD
    REST                                    ; F5AE
    REST                                    ; F5AF
    LOOP_B $05, Song_19_loop2-Song_19       ; F5B0
    L1                                      ; F5B4
    NOTE F5                                 ; F5B5 F6
    REST                                    ; F5B6
    REST                                    ; F5B7
    REST                                    ; F5B8
    NOTE D5                                 ; F5B9 D6
    REST                                    ; F5BA
    REST                                    ; F5BB
    REST                                    ; F5BC
    NOTE D5                                 ; F5BD D6
    REST                                    ; F5BE
    REST                                    ; F5BF
    REST                                    ; F5C0
    NOTE As4                                ; F5C1 As5
    REST                                    ; F5C2
    REST                                    ; F5C3
    REST                                    ; F5C4
    NOTE D5                                 ; F5C5 D6
    REST                                    ; F5C6
    REST                                    ; F5C7
    REST                                    ; F5C8
    NOTE D5                                 ; F5C9 D6
    REST                                    ; F5CA
    REST                                    ; F5CB
    REST                                    ; F5CC
    NOTE C5                                 ; F5CD C6
    REST                                    ; F5CE
    REST                                    ; F5CF
    REST                                    ; F5D0
Song_19_loop3:
    NOTE Ds5                                ; F5D1 Ds6
    REST                                    ; F5D2
    REST                                    ; F5D3
    REST                                    ; F5D4
    LOOP_A $05, Song_19_loop3-Song_19       ; F5D5
    L1                                      ; F5D9
    NOTE G5                                 ; F5DA G6
    REST                                    ; F5DB
    REST                                    ; F5DC
    REST                                    ; F5DD
    NOTE Ds5                                ; F5DE Ds6
    REST                                    ; F5DF
    REST                                    ; F5E0
    REST                                    ; F5E1
    NOTE Ds5                                ; F5E2 Ds6
    REST                                    ; F5E3
    REST                                    ; F5E4
    REST                                    ; F5E5
    NOTE C5                                 ; F5E6 C6
    REST                                    ; F5E7
    REST                                    ; F5E8
    REST                                    ; F5E9
    NOTE Ds5                                ; F5EA Ds6
    REST                                    ; F5EB
    REST                                    ; F5EC
    REST                                    ; F5ED
    NOTE Ds5                                ; F5EE Ds6
    REST                                    ; F5EF
    REST                                    ; F5F0
    REST                                    ; F5F1
    NOTE G4                                 ; F5F2 G5
    REST                                    ; F5F3
    REST                                    ; F5F4
    REST                                    ; F5F5
Song_19_loop4:
    NOTE As4                                ; F5F6 As5
    REST                                    ; F5F7
    REST                                    ; F5F8
    REST                                    ; F5F9
    LOOP_A $05, Song_19_loop4-Song_19       ; F5FA
    L1                                      ; F5FE
    NOTE D5                                 ; F5FF D6
    REST                                    ; F600
    REST                                    ; F601
    REST                                    ; F602
    NOTE As4                                ; F603 As5
    REST                                    ; F604
    REST                                    ; F605
    REST                                    ; F606
    NOTE As4                                ; F607 As5
    REST                                    ; F608
    REST                                    ; F609
    REST                                    ; F60A
    NOTE G4                                 ; F60B G5
    REST                                    ; F60C
    REST                                    ; F60D
    REST                                    ; F60E
    NOTE As4                                ; F60F As5
    REST                                    ; F610
    REST                                    ; F611
    REST                                    ; F612
    NOTE As4                                ; F613 As5
    REST                                    ; F614
    REST                                    ; F615
    REST                                    ; F616
    NOTE Gs4                                ; F617 Gs5
    REST                                    ; F618
    REST                                    ; F619
    REST                                    ; F61A
Song_19_loop5:
    NOTE C5                                 ; F61B C6
    REST                                    ; F61C
    REST                                    ; F61D
    REST                                    ; F61E
    L1                                      ; F61F
    LOOP_A $05, Song_19_loop5-Song_19       ; F620
    L1                                      ; F624
    NOTE Ds5                                ; F625 Ds6
    REST                                    ; F626
    REST                                    ; F627
    REST                                    ; F628
    NOTE C5                                 ; F629 C6
    REST                                    ; F62A
    REST                                    ; F62B
    REST                                    ; F62C
    NOTE C5                                 ; F62D C6
    REST                                    ; F62E
    REST                                    ; F62F
    REST                                    ; F630
    NOTE Gs4                                ; F631 Gs5
    REST                                    ; F632
    REST                                    ; F633
    REST                                    ; F634
    NOTE C5                                 ; F635 C6
    REST                                    ; F636
    REST                                    ; F637
    REST                                    ; F638
    NOTE C5                                 ; F639 C6
    REST                                    ; F63A
    REST                                    ; F63B
    REST                                    ; F63C
    NOTE G4                                 ; F63D G5
    REST                                    ; F63E
    REST                                    ; F63F
    REST                                    ; F640
Song_19_loop6:
    NOTE As4                                ; F641 As5
    REST                                    ; F642
    REST                                    ; F643
    REST                                    ; F644
    LOOP_B $05, Song_19_loop6-Song_19       ; F645
    L1                                      ; F649
    NOTE D5                                 ; F64A D6
    REST                                    ; F64B
    REST                                    ; F64C
    REST                                    ; F64D
    NOTE As4                                ; F64E As5
    REST                                    ; F64F
    REST                                    ; F650
    REST                                    ; F651
    NOTE As4                                ; F652 As5
    REST                                    ; F653
    REST                                    ; F654
    REST                                    ; F655
    NOTE G4                                 ; F656 G5
    REST                                    ; F657
    REST                                    ; F658
    REST                                    ; F659
    NOTE As4                                ; F65A As5
    REST                                    ; F65B
    REST                                    ; F65C
    REST                                    ; F65D
    NOTE As4                                ; F65E As5
    REST                                    ; F65F
    REST                                    ; F660
    REST                                    ; F661
    END_SONG                                ; F662
Song_19_ch2:
    TEMPO $BB                               ; F663
    GATE $FF                                ; F665
    VOL $FF                                 ; F667
    INSTR $03, $00                          ; F669
    VIBRATO $07, $00, $1E, $78              ; F66C
    TRANSPOSE $00                           ; F671
    RELTIME $06                             ; F673
    INSTR $03, $01                          ; F675
    TRANSPOSE $0C                           ; F678
    L8                                      ; F67A
Song_19_loop7:
    L1                                      ; F67B
    NOTE Cs4                                ; F67C
    REST                                    ; F67D
    REST                                    ; F67E
    REST                                    ; F67F
    NOTE F4                                 ; F680
    REST                                    ; F681
    REST                                    ; F682
    REST                                    ; F683
    NOTE Cs3                                ; F684
    REST                                    ; F685
    REST                                    ; F686
    REST                                    ; F687
    LOOP_A $04, Song_19_loop7-Song_19       ; F688
    L1                                      ; F68C
Song_19_loop8:
    NOTE C4                                 ; F68D
    REST                                    ; F68E
    REST                                    ; F68F
    REST                                    ; F690
    NOTE Ds4                                ; F691
    REST                                    ; F692
    REST                                    ; F693
    REST                                    ; F694
    NOTE C3                                 ; F695
    REST                                    ; F696
    REST                                    ; F697
    REST                                    ; F698
    LOOP_B $04, Song_19_loop8-Song_19       ; F699
Song_19_loop9:
    L1                                      ; F69D
    NOTE Cs4                                ; F69E
    REST                                    ; F69F
    REST                                    ; F6A0
    REST                                    ; F6A1
    NOTE F4                                 ; F6A2
    REST                                    ; F6A3
    REST                                    ; F6A4
    REST                                    ; F6A5
    NOTE Cs3                                ; F6A6
    REST                                    ; F6A7
    REST                                    ; F6A8
    REST                                    ; F6A9
    LOOP_A $04, Song_19_loop9-Song_19       ; F6AA
Song_19_loop10:
    L1                                      ; F6AE
    NOTE Gs3                                ; F6AF
    REST                                    ; F6B0
    REST                                    ; F6B1
    REST                                    ; F6B2
    NOTE C4                                 ; F6B3
    REST                                    ; F6B4
    REST                                    ; F6B5
    REST                                    ; F6B6
    NOTE Gs2                                ; F6B7
    REST                                    ; F6B8
    REST                                    ; F6B9
    REST                                    ; F6BA
    LOOP_B $04, Song_19_loop10-Song_19      ; F6BB
Song_19_loop11:
    L1                                      ; F6BF
    NOTE As3                                ; F6C0
    REST                                    ; F6C1
    REST                                    ; F6C2
    REST                                    ; F6C3
    NOTE Cs4                                ; F6C4
    REST                                    ; F6C5
    REST                                    ; F6C6
    REST                                    ; F6C7
    NOTE As2                                ; F6C8
    REST                                    ; F6C9
    REST                                    ; F6CA
    REST                                    ; F6CB
    LOOP_A $04, Song_19_loop11-Song_19      ; F6CC
Song_19_loop12:
    L1                                      ; F6D0
    NOTE Gs3                                ; F6D1
    REST                                    ; F6D2
    REST                                    ; F6D3
    REST                                    ; F6D4
    NOTE C4                                 ; F6D5
    REST                                    ; F6D6
    REST                                    ; F6D7
    REST                                    ; F6D8
    NOTE Gs2                                ; F6D9
    REST                                    ; F6DA
    REST                                    ; F6DB
    REST                                    ; F6DC
    LOOP_B $04, Song_19_loop12-Song_19      ; F6DD
    END_SONG                                ; F6E1
Song_19_ch3:
    TEMPO $BB                               ; F6E2
    GATE $FF                                ; F6E4
    VOL $FF                                 ; F6E6
    INSTR $03, $00                          ; F6E8
    VIBRATO_5 $07, $00, $1E, $78, $D8       ; F6EB
    L0                                      ; F6F1
    RELTIME $06                             ; F6F2
    INSTR $03, $01                          ; F6F4
    TRANSPOSE $0C                           ; F6F7
    L8                                      ; F6F9
    L63                                     ; F6FA
    REST                                    ; F6FB
    REST                                    ; F6FC
    REST                                    ; F6FD
    REST                                    ; F6FE
    REST                                    ; F6FF
    REST                                    ; F700
    END_SONG                                ; F701
Song_1A:
    .byte $FF,$00,<(Song_1A_ch0-Song_1A),>(Song_1A_ch0-Song_1A),$01,<(Song_1A_ch1-Song_1A),>(Song_1A_ch1-Song_1A),$02,<(Song_1A_ch2-Song_1A),>(Song_1A_ch2-Song_1A),$03,<(Song_1A_ch3-Song_1A),>(Song_1A_ch3-Song_1A),$FF; F702 song 26 header: ch0 +000E, ch1 +0090, ch2 +00B0, ch3 +00D2
Song_1A_ch0:
    TEMPO $77                               ; F710
    GATE $FF                                ; F712
    VOL $FF                                 ; F714
    INSTR $03, $00                          ; F716
    VIBRATO $07, $00, $1E, $78              ; F719
    TRANSPOSE $00                           ; F71E
    RELTIME $06                             ; F720
    INSTR $03, $01                          ; F722
    TRANSPOSE $0C                           ; F725
    L8                                      ; F727
    L16                                     ; F728
    REST                                    ; F729
    L14                                     ; F72A
    NOTE Cs6                                ; F72B Cs7
    L1                                      ; F72C
    NOTE B5                                 ; F72D B6
    NOTE A5                                 ; F72E A6
    L9                                      ; F72F
    NOTE Gs5                                ; F730 Gs6
    L1                                      ; F731
    REST                                    ; F732
    NOTE Gs5                                ; F733 Gs6
    NOTE A5                                 ; F734 A6
    L2                                      ; F735
    NOTE B5                                 ; F736 B6
    L1                                      ; F737
    NOTE A5                                 ; F738 A6
    NOTE Gs5                                ; F739 Gs6
    L9                                      ; F73A
    NOTE Fs5                                ; F73B Fs6
    L1                                      ; F73C
    REST                                    ; F73D
    NOTE Fs5                                ; F73E Fs6
    NOTE Gs5                                ; F73F Gs6
    L2                                      ; F740
    NOTE A5                                 ; F741 A6
    L1                                      ; F742
    NOTE Gs5                                ; F743 Gs6
    NOTE Fs5                                ; F744 Fs6
    L9                                      ; F745
    NOTE E5                                 ; F746 E6
    L1                                      ; F747
    REST                                    ; F748
    NOTE E5                                 ; F749 E6
    NOTE Fs5                                ; F74A Fs6
    L2                                      ; F74B
    NOTE Gs5                                ; F74C Gs6
    L1                                      ; F74D
    NOTE Fs5                                ; F74E Fs6
    NOTE E5                                 ; F74F E6
    L25                                     ; F750
    NOTE Ds5                                ; F751 Ds6
    L1                                      ; F752
    REST                                    ; F753
    NOTE Ds5                                ; F754 Ds6
    NOTE E5                                 ; F755 E6
    L2                                      ; F756
    NOTE Fs5                                ; F757 Fs6
    NOTE A5                                 ; F758 A6
    L32                                     ; F759
    NOTE Gs5                                ; F75A Gs6
    L14                                     ; F75B
    NOTE Cs6                                ; F75C Cs7
    L1                                      ; F75D
    NOTE B5                                 ; F75E B6
    NOTE A5                                 ; F75F A6
    L9                                      ; F760
    NOTE Gs5                                ; F761 Gs6
    L1                                      ; F762
    REST                                    ; F763
    NOTE Gs5                                ; F764 Gs6
    NOTE A5                                 ; F765 A6
    L2                                      ; F766
    NOTE B5                                 ; F767 B6
    L1                                      ; F768
    NOTE A5                                 ; F769 A6
    NOTE Gs5                                ; F76A Gs6
    L9                                      ; F76B
    NOTE Fs5                                ; F76C Fs6
    L1                                      ; F76D
    REST                                    ; F76E
    NOTE Fs5                                ; F76F Fs6
    NOTE Gs5                                ; F770 Gs6
    L2                                      ; F771
    NOTE A5                                 ; F772 A6
    L1                                      ; F773
    NOTE Gs5                                ; F774 Gs6
    NOTE Fs5                                ; F775 Fs6
    L9                                      ; F776
    NOTE E5                                 ; F777 E6
    L1                                      ; F778
    REST                                    ; F779
    NOTE E5                                 ; F77A E6
    NOTE Fs5                                ; F77B Fs6
    L2                                      ; F77C
    NOTE Gs5                                ; F77D Gs6
    L1                                      ; F77E
    NOTE Fs5                                ; F77F Fs6
    NOTE E5                                 ; F780 E6
    L26                                     ; F781
    NOTE Ds5                                ; F782 Ds6
    L1                                      ; F783
    NOTE E5                                 ; F784 E6
    NOTE Ds5                                ; F785 Ds6
    NOTE E5                                 ; F786 E6
    NOTE Fs5                                ; F787 Fs6
    NOTE E5                                 ; F788 E6
    NOTE Ds5                                ; F789 Ds6
    L2                                      ; F78A
    NOTE E5                                 ; F78B E6
    NOTE Ds5                                ; F78C Ds6
    L24                                     ; F78D
    NOTE Cs5                                ; F78E Cs6
    L4                                      ; F78F
    REST                                    ; F790
    END_SONG                                ; F791
Song_1A_ch1:
    TEMPO $77                               ; F792
    GATE $FF                                ; F794
    VOL $44                                 ; F796
    INSTR $03, $00                          ; F798
    VIBRATO $07, $00, $1E, $78              ; F79B
    TRANSPOSE $00                           ; F7A0
    RELTIME $06                             ; F7A2
    INSTR $03, $01                          ; F7A4
    TRANSPOSE $0C                           ; F7A7
    L8                                      ; F7A9
Song_1A_loop1:
    L4                                      ; F7AA
    NOTE Cs5                                ; F7AB Cs6
    NOTE E5                                 ; F7AC E6
    LOOP_A $44, Song_1A_loop1-Song_1A       ; F7AD
    END_SONG                                ; F7B1
Song_1A_ch2:
    TEMPO $77                               ; F7B2
    GATE $FF                                ; F7B4
    VOL $FF                                 ; F7B6
    INSTR $03, $00                          ; F7B8
    VIBRATO $07, $00, $1E, $78              ; F7BB
    TRANSPOSE $00                           ; F7C0
    RELTIME $06                             ; F7C2
    INSTR $03, $01                          ; F7C4
    TRANSPOSE $0C                           ; F7C7
    L8                                      ; F7C9
Song_1A_loop2:
    L2                                      ; F7CA
    NOTE Cs3                                ; F7CB
    NOTE Gs3                                ; F7CC
    NOTE Fs3                                ; F7CD
    NOTE A3                                 ; F7CE
    LOOP_A $22, Song_1A_loop2-Song_1A       ; F7CF
    END_SONG                                ; F7D3
Song_1A_ch3:
    TEMPO $77                               ; F7D4
    GATE $FF                                ; F7D6
    VOL $FF                                 ; F7D8
    INSTR $03, $00                          ; F7DA
    VIBRATO_5 $07, $00, $1E, $78, $D8       ; F7DD
    L0                                      ; F7E3
    RELTIME $06                             ; F7E4
    INSTR $03, $01                          ; F7E6
    TRANSPOSE $0C                           ; F7E9
    L8                                      ; F7EB
    L63                                     ; F7EC
    REST                                    ; F7ED
    REST                                    ; F7EE
    REST                                    ; F7EF
    REST                                    ; F7F0
    REST                                    ; F7F1
    END_SONG                                ; F7F2
Song_1B:
    .byte $FF,$00,<(Song_1B_ch0-Song_1B),>(Song_1B_ch0-Song_1B),$01,<(Song_1B_ch1-Song_1B),>(Song_1B_ch1-Song_1B),$02,<(Song_1B_ch2-Song_1B),>(Song_1B_ch2-Song_1B),$03,<(Song_1B_ch3-Song_1B),>(Song_1B_ch3-Song_1B),$FF; F7F3 song 27 header: ch0 +000E, ch1 +0082, ch2 +0128, ch3 +015B
Song_1B_ch0:
    TEMPO $50                               ; F801
    GATE $FF                                ; F803
    VOL $FF                                 ; F805
    INSTR $03, $00                          ; F807
    VIBRATO $07, $00, $1E, $78              ; F80A
    TRANSPOSE $00                           ; F80F
    RELTIME $06                             ; F811
    INSTR $03, $01                          ; F813
    TRANSPOSE $0C                           ; F816
    L8                                      ; F818
    L1                                      ; F819
    NOTE F5                                 ; F81A F6
    REST                                    ; F81B
    NOTE F5                                 ; F81C F6
    REST                                    ; F81D
    NOTE F5                                 ; F81E F6
    L2                                      ; F81F
    NOTE G5                                 ; F820 G6
    L1                                      ; F821
    NOTE F5                                 ; F822 F6
    L8                                      ; F823
    NOTE Ds5                                ; F824 Ds6
    L1                                      ; F825
    NOTE F5                                 ; F826 F6
    REST                                    ; F827
    NOTE F5                                 ; F828 F6
    REST                                    ; F829
    NOTE Gs5                                ; F82A Gs6
    L2                                      ; F82B
    NOTE G5                                 ; F82C G6
    L1                                      ; F82D
    NOTE F5                                 ; F82E F6
    L8                                      ; F82F
    NOTE Ds5                                ; F830 Ds6
    L3                                      ; F831
    NOTE As4                                ; F832 As5
    L1                                      ; F833
    NOTE Gs4                                ; F834 Gs5
    NOTE As4                                ; F835 As5
    L3                                      ; F836
    NOTE C5                                 ; F837 C6
    NOTE Cs5                                ; F838 Cs6
    L1                                      ; F839
    NOTE C5                                 ; F83A C6
    NOTE Cs5                                ; F83B Cs6
    L3                                      ; F83C
    NOTE Ds5                                ; F83D Ds6
    L8                                      ; F83E
    NOTE C5                                 ; F83F C6
    REST                                    ; F840
    L1                                      ; F841
    NOTE F5                                 ; F842 F6
    REST                                    ; F843
    NOTE F5                                 ; F844 F6
    REST                                    ; F845
    NOTE F5                                 ; F846 F6
    L2                                      ; F847
    NOTE G5                                 ; F848 G6
    L1                                      ; F849
    NOTE F5                                 ; F84A F6
    L8                                      ; F84B
    NOTE Ds5                                ; F84C Ds6
    L1                                      ; F84D
    NOTE F5                                 ; F84E F6
    REST                                    ; F84F
    NOTE F5                                 ; F850 F6
    REST                                    ; F851
    NOTE Gs5                                ; F852 Gs6
    L2                                      ; F853
    NOTE G5                                 ; F854 G6
    L1                                      ; F855
    NOTE F5                                 ; F856 F6
    L8                                      ; F857
    NOTE Ds5                                ; F858 Ds6
    L3                                      ; F859
    NOTE As4                                ; F85A As5
    L1                                      ; F85B
    NOTE Gs4                                ; F85C Gs5
    NOTE As4                                ; F85D As5
    L3                                      ; F85E
    NOTE C5                                 ; F85F C6
    NOTE Cs5                                ; F860 Cs6
    L1                                      ; F861
    NOTE C5                                 ; F862 C6
    NOTE Cs5                                ; F863 Cs6
    L3                                      ; F864
    NOTE Ds5                                ; F865 Ds6
    L8                                      ; F866
    NOTE F5                                 ; F867 F6
    L2                                      ; F868
    REST                                    ; F869
    NOTE Gs5                                ; F86A Gs6
    NOTE G5                                 ; F86B G6
    NOTE Ds5                                ; F86C Ds6
    L16                                     ; F86D
    NOTE C5                                 ; F86E C6
    NOTE D5                                 ; F86F D6
    NOTE C5                                 ; F870 C6
    L8                                      ; F871
    NOTE D5                                 ; F872 D6
    NOTE E5                                 ; F873 E6
    END_SONG                                ; F874
Song_1B_ch1:
    TEMPO $50                               ; F875
    GATE $FF                                ; F877
    VOL $99                                 ; F879
    INSTR $03, $00                          ; F87B
    VIBRATO $07, $00, $1E, $78              ; F87E
    TRANSPOSE $00                           ; F883
    RELTIME $06                             ; F885
    INSTR $03, $01                          ; F887
    TRANSPOSE $0C                           ; F88A
    L8                                      ; F88C
    L4                                      ; F88D
    NOTE C5                                 ; F88E C6
    NOTE C5                                 ; F88F C6
    L8                                      ; F890
    NOTE C5                                 ; F891 C6
    L4                                      ; F892
    NOTE C5                                 ; F893 C6
    NOTE C5                                 ; F894 C6
    L8                                      ; F895
    NOTE C5                                 ; F896 C6
    L1                                      ; F897
    REST                                    ; F898
    NOTE As3                                ; F899 As4
    NOTE Cs4                                ; F89A Cs5
    NOTE F4                                 ; F89B F5
    L4                                      ; F89C
    NOTE Fs4                                ; F89D Fs5
    L1                                      ; F89E
    REST                                    ; F89F
    NOTE As3                                ; F8A0 As4
    NOTE Ds4                                ; F8A1 Ds5
    NOTE G4                                 ; F8A2 G5
    L4                                      ; F8A3
    NOTE As4                                ; F8A4 As5
    L1                                      ; F8A5
    REST                                    ; F8A6
    NOTE C4                                 ; F8A7 C5
    NOTE Ds4                                ; F8A8 Ds5
    NOTE G4                                 ; F8A9 G5
    L4                                      ; F8AA
    NOTE Gs4                                ; F8AB Gs5
    L1                                      ; F8AC
    REST                                    ; F8AD
    NOTE C4                                 ; F8AE C5
    NOTE E4                                 ; F8AF E5
    NOTE G4                                 ; F8B0 G5
    L4                                      ; F8B1
    NOTE As4                                ; F8B2 As5
    L4                                      ; F8B3
    NOTE C5                                 ; F8B4 C6
    NOTE C5                                 ; F8B5 C6
    L8                                      ; F8B6
    NOTE C5                                 ; F8B7 C6
    L4                                      ; F8B8
    NOTE C5                                 ; F8B9 C6
    NOTE C5                                 ; F8BA C6
    L8                                      ; F8BB
    NOTE C5                                 ; F8BC C6
    L1                                      ; F8BD
    REST                                    ; F8BE
    NOTE F4                                 ; F8BF F5
    NOTE As4                                ; F8C0 As5
    NOTE Cs5                                ; F8C1 Cs6
    L4                                      ; F8C2
    NOTE F5                                 ; F8C3 F6
    L1                                      ; F8C4
    REST                                    ; F8C5
    NOTE Gs4                                ; F8C6 Gs5
    NOTE Cs5                                ; F8C7 Cs6
    NOTE F5                                 ; F8C8 F6
    L4                                      ; F8C9
    NOTE Gs5                                ; F8CA Gs6
    L1                                      ; F8CB
    REST                                    ; F8CC
    NOTE As4                                ; F8CD As5
    NOTE Ds5                                ; F8CE Ds6
    NOTE G5                                 ; F8CF G6
    L4                                      ; F8D0
    NOTE As5                                ; F8D1 As6
    L1                                      ; F8D2
    REST                                    ; F8D3
    NOTE As4                                ; F8D4 As5
    NOTE Ds5                                ; F8D5 Ds6
    NOTE G5                                 ; F8D6 G6
    L4                                      ; F8D7
    NOTE As5                                ; F8D8 As6
    L1                                      ; F8D9
    REST                                    ; F8DA
    NOTE Gs4                                ; F8DB Gs5
    NOTE C5                                 ; F8DC C6
    NOTE F5                                 ; F8DD F6
    NOTE G5                                 ; F8DE G6
    NOTE F5                                 ; F8DF F6
    NOTE C5                                 ; F8E0 C6
    NOTE Gs4                                ; F8E1 Gs5
    NOTE Gs5                                ; F8E2 Gs6
    NOTE F5                                 ; F8E3 F6
    NOTE C5                                 ; F8E4 C6
    NOTE As5                                ; F8E5 As6
    NOTE F5                                 ; F8E6 F6
    NOTE C5                                 ; F8E7 C6
    NOTE Gs5                                ; F8E8 Gs6
    NOTE F5                                 ; F8E9 F6
    REST                                    ; F8EA
    NOTE F4                                 ; F8EB F5
    NOTE As4                                ; F8EC As5
    NOTE D5                                 ; F8ED D6
    NOTE F5                                 ; F8EE F6
    NOTE D5                                 ; F8EF D6
    NOTE As4                                ; F8F0 As5
    NOTE F4                                 ; F8F1 F5
    NOTE D5                                 ; F8F2 D6
    NOTE As4                                ; F8F3 As5
    NOTE F4                                 ; F8F4 F5
    NOTE Ds5                                ; F8F5 Ds6
    NOTE As4                                ; F8F6 As5
    NOTE F4                                 ; F8F7 F5
    NOTE D5                                 ; F8F8 D6
    NOTE As4                                ; F8F9 As5
    REST                                    ; F8FA
    NOTE Gs4                                ; F8FB Gs5
    NOTE C5                                 ; F8FC C6
    NOTE F5                                 ; F8FD F6
    NOTE G5                                 ; F8FE G6
    NOTE F5                                 ; F8FF F6
    NOTE C5                                 ; F900 C6
    NOTE Gs4                                ; F901 Gs5
    NOTE Gs5                                ; F902 Gs6
    NOTE F5                                 ; F903 F6
    NOTE C5                                 ; F904 C6
    NOTE As5                                ; F905 As6
    NOTE F5                                 ; F906 F6
    NOTE C5                                 ; F907 C6
    NOTE Gs5                                ; F908 Gs6
    NOTE F5                                 ; F909 F6
    REST                                    ; F90A
    NOTE F4                                 ; F90B F5
    NOTE As4                                ; F90C As5
    NOTE D5                                 ; F90D D6
    NOTE F5                                 ; F90E F6
    NOTE D5                                 ; F90F D6
    NOTE As4                                ; F910 As5
    NOTE F4                                 ; F911 F5
    REST                                    ; F912
    NOTE G4                                 ; F913 G5
    NOTE C5                                 ; F914 C6
    NOTE E5                                 ; F915 E6
    NOTE G5                                 ; F916 G6
    NOTE E5                                 ; F917 E6
    NOTE C5                                 ; F918 C6
    NOTE G4                                 ; F919 G5
    END_SONG                                ; F91A
Song_1B_ch2:
    TEMPO $50                               ; F91B
    GATE $FF                                ; F91D
    VOL $55                                 ; F91F
    INSTR $03, $00                          ; F921
    VIBRATO $07, $00, $1E, $78              ; F924
    TRANSPOSE $00                           ; F929
    RELTIME $06                             ; F92B
    INSTR $03, $01                          ; F92D
    TRANSPOSE $0C                           ; F930
    L8                                      ; F932
    L8                                      ; F933
    NOTE F4                                 ; F934
    NOTE Ds4                                ; F935
    NOTE F4                                 ; F936
    NOTE Ds4                                ; F937
    NOTE As3                                ; F938
    NOTE As3                                ; F939
    NOTE C4                                 ; F93A
    NOTE E4                                 ; F93B
    NOTE F4                                 ; F93C
    NOTE Ds4                                ; F93D
    NOTE F4                                 ; F93E
    NOTE Ds4                                ; F93F
    NOTE As3                                ; F940
    NOTE Cs4                                ; F941
    NOTE Ds4                                ; F942
    L4                                      ; F943
    NOTE Gs4                                ; F944
    NOTE G4                                 ; F945
    L16                                     ; F946
    NOTE Ds4                                ; F947
    NOTE D4                                 ; F948
    NOTE Ds4                                ; F949
    L8                                      ; F94A
    NOTE D4                                 ; F94B
    NOTE E4                                 ; F94C
    END_SONG                                ; F94D
Song_1B_ch3:
    TEMPO $50                               ; F94E
    GATE $FF                                ; F950
    VOL $FF                                 ; F952
    INSTR $03, $00                          ; F954
    VIBRATO_5 $07, $00, $1E, $78, $D8       ; F957
    L0                                      ; F95D
    RELTIME $06                             ; F95E
    INSTR $03, $01                          ; F960
    TRANSPOSE $0C                           ; F963
    L8                                      ; F965
    L63                                     ; F966
    REST                                    ; F967
    REST                                    ; F968
    REST                                    ; F969
    REST                                    ; F96A
    REST                                    ; F96B
    END_SONG                                ; F96C
Song_1C:
    .byte $FF,$00,<(Song_1C_ch0-Song_1C),>(Song_1C_ch0-Song_1C),$01,<(Song_1C_ch1-Song_1C),>(Song_1C_ch1-Song_1C),$02,<(Song_1C_ch2-Song_1C),>(Song_1C_ch2-Song_1C),$03,<(Song_1C_ch3-Song_1C),>(Song_1C_ch3-Song_1C),$FF; F96D song 28 header: ch0 +000E, ch1 +0080, ch2 +00D1, ch3 +0174
Song_1C_ch0:
    TEMPO $99                               ; F97B
    GATE $FF                                ; F97D
    VOL $FF                                 ; F97F
    INSTR $03, $00                          ; F981
    VIBRATO $07, $00, $1E, $78              ; F984
    TRANSPOSE $00                           ; F989
    RELTIME $06                             ; F98B
    INSTR $03, $01                          ; F98D
    TRANSPOSE $0C                           ; F990
    L8                                      ; F992
    L12                                     ; F993
    REST                                    ; F994
    L1                                      ; F995
    NOTE A5                                 ; F996 A6
    REST                                    ; F997
    NOTE G5                                 ; F998 G6
    REST                                    ; F999
    L16                                     ; F99A
    NOTE Gs5                                ; F99B Gs6
    L12                                     ; F99C
    REST                                    ; F99D
    L1                                      ; F99E
    NOTE A4                                 ; F99F A5
    REST                                    ; F9A0
    NOTE G4                                 ; F9A1 G5
    REST                                    ; F9A2
    L16                                     ; F9A3
    NOTE Gs4                                ; F9A4 Gs5
    L8                                      ; F9A5
    NOTE E5                                 ; F9A6 E6
    NOTE Fs5                                ; F9A7 Fs6
    NOTE Ds5                                ; F9A8 Ds6
    NOTE E5                                 ; F9A9 E6
    NOTE E5                                 ; F9AA E6
    NOTE Fs5                                ; F9AB Fs6
    NOTE Ds5                                ; F9AC Ds6
    NOTE E5                                 ; F9AD E6
Song_1C_loop2:
    L32                                     ; F9AE
    REST                                    ; F9AF
Song_1C_loop1:
    L1                                      ; F9B0
    REST                                    ; F9B1
    REST                                    ; F9B2
    NOTE Gs5                                ; F9B3 Gs6
    REST                                    ; F9B4
    REST                                    ; F9B5
    REST                                    ; F9B6
    NOTE Gs5                                ; F9B7 Gs6
    REST                                    ; F9B8
    REST                                    ; F9B9
    REST                                    ; F9BA
    NOTE Gs5                                ; F9BB Gs6
    REST                                    ; F9BC
    L4                                      ; F9BD
    NOTE As5                                ; F9BE As6
    LOOP_A $02, Song_1C_loop1-Song_1C       ; F9BF
    LOOP_B $03, Song_1C_loop2-Song_1C       ; F9C3
    L1                                      ; F9C7
    NOTE Cs6                                ; F9C8 Cs7
    NOTE Ds6                                ; F9C9 Ds7
    L2                                      ; F9CA
    NOTE E6                                 ; F9CB E7
    L1                                      ; F9CC
    NOTE Ds6                                ; F9CD Ds7
    REST                                    ; F9CE
    NOTE Cs6                                ; F9CF Cs7
    REST                                    ; F9D0
    NOTE B5                                 ; F9D1 B6
    REST                                    ; F9D2
    L2                                      ; F9D3
    NOTE A5                                 ; F9D4 A6
    L1                                      ; F9D5
    NOTE Gs5                                ; F9D6 Gs6
    REST                                    ; F9D7
    NOTE Fs5                                ; F9D8 Fs6
    REST                                    ; F9D9
    NOTE E5                                 ; F9DA E6
    REST                                    ; F9DB
    L6                                      ; F9DC
    NOTE D5                                 ; F9DD D6
    L2                                      ; F9DE
    NOTE Cs5                                ; F9DF Cs6
    NOTE C5                                 ; F9E0 C6
    L1                                      ; F9E1
    NOTE Gs5                                ; F9E2 Gs6
    REST                                    ; F9E3
    NOTE Ds5                                ; F9E4 Ds6
    REST                                    ; F9E5
    NOTE Fs5                                ; F9E6 Fs6
    REST                                    ; F9E7
    NOTE E5                                 ; F9E8 E6
    REST                                    ; F9E9
    L16                                     ; F9EA
    NOTE Cs5                                ; F9EB Cs6
    END_SONG                                ; F9EC
Song_1C_ch1:
    TEMPO $99                               ; F9ED
    GATE $FF                                ; F9EF
    VOL $FF                                 ; F9F1
    INSTR $03, $00                          ; F9F3
    VIBRATO $07, $00, $1E, $78              ; F9F6
    TRANSPOSE $00                           ; F9FB
    RELTIME $06                             ; F9FD
    INSTR $03, $01                          ; F9FF
    TRANSPOSE $0C                           ; FA02
    L8                                      ; FA04
    L32                                     ; FA05
    REST                                    ; FA06
    REST                                    ; FA07
    REST                                    ; FA08
    REST                                    ; FA09
Song_1C_loop3:
    L4                                      ; FA0A
    NOTE Cs3                                ; FA0B Cs4
    NOTE Gs3                                ; FA0C Gs4
    L6                                      ; FA0D
    NOTE Fs3                                ; FA0E Fs4
    L1                                      ; FA0F
    NOTE Ds3                                ; FA10 Ds4
    REST                                    ; FA11
    L2                                      ; FA12
    NOTE E3                                 ; FA13 E4
    L1                                      ; FA14
    NOTE Fs3                                ; FA15 Fs4
    REST                                    ; FA16
    NOTE E3                                 ; FA17 E4
    REST                                    ; FA18
    NOTE Ds3                                ; FA19 Ds4
    REST                                    ; FA1A
    REST                                    ; FA1B
    REST                                    ; FA1C
    NOTE Cs3                                ; FA1D Cs4
    REST                                    ; FA1E
    REST                                    ; FA1F
    REST                                    ; FA20
    NOTE B2                                 ; FA21 B3
    REST                                    ; FA22
    L16                                     ; FA23
    NOTE Cs3                                ; FA24 Cs4
    REST                                    ; FA25
    LOOP_A $03, Song_1C_loop3-Song_1C       ; FA26
    L18                                     ; FA2A
    REST                                    ; FA2B
    L2                                      ; FA2C
    NOTE C4                                 ; FA2D C5
    NOTE B3                                 ; FA2E B4
    NOTE As3                                ; FA2F As4
    NOTE A3                                 ; FA30 A4
    NOTE Gs3                                ; FA31 Gs4
    L1                                      ; FA32
    NOTE Ds4                                ; FA33 Ds5
    REST                                    ; FA34
    NOTE C4                                 ; FA35 C5
    REST                                    ; FA36
    NOTE Ds4                                ; FA37 Ds5
    REST                                    ; FA38
    NOTE Cs4                                ; FA39 Cs5
    REST                                    ; FA3A
    L16                                     ; FA3B
    NOTE Gs3                                ; FA3C Gs4
    END_SONG                                ; FA3D
Song_1C_ch2:
    TEMPO $99                               ; FA3E
    GATE $FF                                ; FA40
    VOL $FF                                 ; FA42
    INSTR $03, $00                          ; FA44
    VIBRATO $07, $00, $1E, $78              ; FA47
    TRANSPOSE $00                           ; FA4C
    RELTIME $06                             ; FA4E
    INSTR $03, $01                          ; FA50
    TRANSPOSE $0C                           ; FA53
    L8                                      ; FA55
Song_1C_loop4:
    L2                                      ; FA56
    NOTE Cs3                                ; FA57
    L1                                      ; FA58
    NOTE E4                                 ; FA59
    REST                                    ; FA5A
    L2                                      ; FA5B
    NOTE Gs2                                ; FA5C
    L1                                      ; FA5D
    NOTE E4                                 ; FA5E
    REST                                    ; FA5F
    L2                                      ; FA60
    NOTE A2                                 ; FA61
    L1                                      ; FA62
    NOTE E4                                 ; FA63
    REST                                    ; FA64
    L2                                      ; FA65
    NOTE D3                                 ; FA66
    L1                                      ; FA67
    NOTE E4                                 ; FA68
    REST                                    ; FA69
Song_1C_FA6A:
    LOOP_A $08, Song_1C_loop4-Song_1C       ; FA6A
    L2                                      ; FA6E
    NOTE Cs3                                ; FA6F
    L1                                      ; FA70
    NOTE E4                                 ; FA71
    REST                                    ; FA72
    L2                                      ; FA73
    NOTE Gs2                                ; FA74
    L1                                      ; FA75
    NOTE E4                                 ; FA76
    REST                                    ; FA77
    L2                                      ; FA78
    NOTE A2                                 ; FA79
    L1                                      ; FA7A
    NOTE E4                                 ; FA7B
    REST                                    ; FA7C
    L2                                      ; FA7D
    NOTE D3                                 ; FA7E
    L1                                      ; FA7F
    NOTE E4                                 ; FA80
    REST                                    ; FA81
    LOOP_B $02, Song_1C_FA6A+3-Song_1C             ; FA82
    L2                                      ; FA86
    NOTE Cs3                                ; FA87
    L1                                      ; FA88
    NOTE E4                                 ; FA89
    REST                                    ; FA8A
    L2                                      ; FA8B
    NOTE Gs2                                ; FA8C
    L1                                      ; FA8D
    NOTE E4                                 ; FA8E
    REST                                    ; FA8F
    L2                                      ; FA90
    NOTE A2                                 ; FA91
    L1                                      ; FA92
    NOTE B3                                 ; FA93
    NOTE C4                                 ; FA94
    L2                                      ; FA95
    NOTE Cs4                                ; FA96
    L1                                      ; FA97
    NOTE Ds3                                ; FA98
    NOTE D3                                 ; FA99
    L2                                      ; FA9A
    NOTE Cs3                                ; FA9B
    L1                                      ; FA9C
    NOTE E4                                 ; FA9D
    REST                                    ; FA9E
    L2                                      ; FA9F
    NOTE Gs2                                ; FAA0
    L1                                      ; FAA1
    NOTE E4                                 ; FAA2
    REST                                    ; FAA3
    L2                                      ; FAA4
    NOTE A2                                 ; FAA5
    L1                                      ; FAA6
    NOTE B3                                 ; FAA7
    NOTE C4                                 ; FAA8
    L2                                      ; FAA9
    NOTE Cs4                                ; FAAA
    NOTE D3                                 ; FAAB
    LOOP_A $03, Song_1C_FA6A+3-Song_1C             ; FAAC
    NOTE D3                                 ; FAB0
    NOTE Cs4                                ; FAB1
    L1                                      ; FAB2
    NOTE B3                                 ; FAB3
    REST                                    ; FAB4
    NOTE A3                                 ; FAB5
    REST                                    ; FAB6
    NOTE Gs3                                ; FAB7
    REST                                    ; FAB8
    L2                                      ; FAB9
    NOTE Fs3                                ; FABA
    L1                                      ; FABB
    NOTE E3                                 ; FABC
    REST                                    ; FABD
    NOTE Ds3                                ; FABE
    REST                                    ; FABF
    NOTE Cs3                                ; FAC0
    REST                                    ; FAC1
    L6                                      ; FAC2
    NOTE D3                                 ; FAC3
    L1                                      ; FAC4
    NOTE Cs3                                ; FAC5
    REST                                    ; FAC6
    NOTE C3                                 ; FAC7
    L3                                      ; FAC8
    REST                                    ; FAC9
    L4                                      ; FACA
    NOTE Gs2                                ; FACB
    L2                                      ; FACC
    NOTE Cs3                                ; FACD
    L1                                      ; FACE
    NOTE E4                                 ; FACF
    REST                                    ; FAD0
    L2                                      ; FAD1
    NOTE Gs2                                ; FAD2
    L1                                      ; FAD3
    NOTE E4                                 ; FAD4
    REST                                    ; FAD5
    L2                                      ; FAD6
    NOTE A2                                 ; FAD7
    L1                                      ; FAD8
    NOTE E4                                 ; FAD9
    REST                                    ; FADA
    L2                                      ; FADB
    NOTE D3                                 ; FADC
    L1                                      ; FADD
    NOTE E4                                 ; FADE
    REST                                    ; FADF
    END_SONG                                ; FAE0
Song_1C_ch3:
    TEMPO $FF                               ; FAE1
    GATE $FF                                ; FAE3
    VOL $FF                                 ; FAE5
    INSTR $03, $00                          ; FAE7
    VIBRATO_5 $07, $00, $1E, $78, $D8       ; FAEA
    L0                                      ; FAF0
    RELTIME $06                             ; FAF1
    INSTR $03, $01                          ; FAF3
    TRANSPOSE $0C                           ; FAF6
    L8                                      ; FAF8
    L63                                     ; FAF9
    REST                                    ; FAFA
    REST                                    ; FAFB
    REST                                    ; FAFC
    REST                                    ; FAFD
    REST                                    ; FAFE
    REST                                    ; FAFF
    REST                                    ; FB00
    END_SONG                                ; FB01
Song_11:
    .byte $FF,$00,<(Song_11_ch0-Song_11),>(Song_11_ch0-Song_11),$01,<(Song_11_ch1-Song_11),>(Song_11_ch1-Song_11),$02,<(Song_11_ch2-Song_11),>(Song_11_ch2-Song_11),$03,<(Song_11_ch3-Song_11),>(Song_11_ch3-Song_11),$FF; FB02 song 17 header: ch0 +000E, ch1 +004F, ch2 +00A4, ch3 +00C6
Song_11_ch0:
    TEMPO $AA                               ; FB10
    GATE $FF                                ; FB12
    VOL $FF                                 ; FB14
    INSTR $03, $00                          ; FB16
    VIBRATO $07, $00, $1E, $78              ; FB19
    TRANSPOSE $00                           ; FB1E
    RELTIME $06                             ; FB20
    INSTR $03, $01                          ; FB22
    TRANSPOSE $0C                           ; FB25
    L8                                      ; FB27
    L8                                      ; FB28
    NOTE Ds5                                ; FB29 Ds6
    NOTE F5                                 ; FB2A F6
    L4                                      ; FB2B
    NOTE Fs5                                ; FB2C Fs6
    NOTE Gs5                                ; FB2D Gs6
    NOTE As5                                ; FB2E As6
    NOTE C6                                 ; FB2F C7
    L32                                     ; FB30
    NOTE D6                                 ; FB31 D7
    L8                                      ; FB32
    NOTE Cs5                                ; FB33 Cs6
    NOTE Ds5                                ; FB34 Ds6
    L4                                      ; FB35
    NOTE E5                                 ; FB36 E6
    NOTE Fs5                                ; FB37 Fs6
    NOTE Gs5                                ; FB38 Gs6
    NOTE As5                                ; FB39 As6
    L32                                     ; FB3A
    NOTE C6                                 ; FB3B C7
    L8                                      ; FB3C
    NOTE As4                                ; FB3D As5
    NOTE C5                                 ; FB3E C6
    L4                                      ; FB3F
    NOTE Cs5                                ; FB40 Cs6
    NOTE Ds5                                ; FB41 Ds6
    NOTE F5                                 ; FB42 F6
    NOTE G5                                 ; FB43 G6
    L32                                     ; FB44
    NOTE A5                                 ; FB45 A6
    L8                                      ; FB46
    NOTE F5                                 ; FB47 F6
    NOTE G5                                 ; FB48 G6
    L4                                      ; FB49
    NOTE Gs5                                ; FB4A Gs6
    NOTE As5                                ; FB4B As6
    NOTE C6                                 ; FB4C C7
    NOTE D6                                 ; FB4D D7
    L32                                     ; FB4E
    NOTE E6                                 ; FB4F E7
    END_SONG                                ; FB50
Song_11_ch1:
    TEMPO $AA                               ; FB51
    GATE $FF                                ; FB53
    VOL $FF                                 ; FB55
    INSTR $07, $00                          ; FB57
    VIBRATO $07, $00, $1E, $78              ; FB5A
    TRANSPOSE $00                           ; FB5F
    RELTIME $06                             ; FB61
    INSTR $03, $01                          ; FB63
    TRANSPOSE $0C                           ; FB66
    L8                                      ; FB68
    L1                                      ; FB69
    REST                                    ; FB6A
Song_11_loop1:
    L1                                      ; FB6B
    NOTE Fs3                                ; FB6C Fs4
    NOTE As3                                ; FB6D As4
    NOTE B3                                 ; FB6E B4
    NOTE As3                                ; FB6F As4
    NOTE Fs3                                ; FB70 Fs4
    NOTE Ds3                                ; FB71 Ds4
    LOOP_A $05, Song_11_loop1-Song_11       ; FB72
    L32                                     ; FB76
    NOTE Fs4                                ; FB77 Fs5
    L1                                      ; FB78
    REST                                    ; FB79
Song_11_loop2:
    L1                                      ; FB7A
    NOTE E3                                 ; FB7B E4
    NOTE Gs3                                ; FB7C Gs4
    NOTE A3                                 ; FB7D A4
    NOTE Gs3                                ; FB7E Gs4
    NOTE E3                                 ; FB7F E4
    NOTE Cs3                                ; FB80 Cs4
    LOOP_B $06, Song_11_loop2-Song_11       ; FB81
    L28                                     ; FB85
    NOTE E4                                 ; FB86 E5
    L1                                      ; FB87
    REST                                    ; FB88
Song_11_loop3:
    L1                                      ; FB89
    NOTE Cs3                                ; FB8A Cs4
    NOTE F3                                 ; FB8B F4
    NOTE Fs3                                ; FB8C Fs4
    NOTE F3                                 ; FB8D F4
    NOTE Cs3                                ; FB8E Cs4
    NOTE As2                                ; FB8F As3
    LOOP_A $06, Song_11_loop3-Song_11       ; FB90
    L26                                     ; FB94
    NOTE Cs4                                ; FB95 Cs5
    L1                                      ; FB96
    REST                                    ; FB97
Song_11_loop4:
    L1                                      ; FB98
    NOTE Gs3                                ; FB99 Gs4
    NOTE C4                                 ; FB9A C5
    NOTE Cs4                                ; FB9B Cs5
    NOTE C4                                 ; FB9C C5
    NOTE Gs3                                ; FB9D Gs4
    NOTE F3                                 ; FB9E F4
    LOOP_B $06, Song_11_loop4-Song_11       ; FB9F
    L23                                     ; FBA3
    NOTE G4                                 ; FBA4 G5
    END_SONG                                ; FBA5
Song_11_ch2:
    TEMPO $AA                               ; FBA6
    GATE $FF                                ; FBA8
    VOL $FF                                 ; FBAA
    INSTR $08, $10                          ; FBAC
    VIBRATO $07, $00, $1E, $78              ; FBAF
    TRANSPOSE $00                           ; FBB4
    RELTIME $06                             ; FBB6
    INSTR $03, $01                          ; FBB8
    TRANSPOSE $0C                           ; FBBB
    L8                                      ; FBBD
    L32                                     ; FBBE
    NOTE Ds3                                ; FBBF
    NOTE Ds3                                ; FBC0
    NOTE Cs3                                ; FBC1
    NOTE Cs3                                ; FBC2
    NOTE As2                                ; FBC3
    NOTE As2                                ; FBC4
    NOTE F3                                 ; FBC5
    NOTE F3                                 ; FBC6
    END_SONG                                ; FBC7
Song_11_ch3:
    TEMPO $AA                               ; FBC8
    GATE $FF                                ; FBCA
    VOL $FF                                 ; FBCC
    INSTR $03, $00                          ; FBCE
    VIBRATO_5 $07, $00, $1E, $78, $D8       ; FBD1
    L0                                      ; FBD7
    RELTIME $06                             ; FBD8
    INSTR $03, $01                          ; FBDA
    TRANSPOSE $0C                           ; FBDD
    L8                                      ; FBDF
    L63                                     ; FBE0
    REST                                    ; FBE1
    REST                                    ; FBE2
    REST                                    ; FBE3
    REST                                    ; FBE4
    REST                                    ; FBE5
    END_SONG                                ; FBE6
; free space: $FBE7-$FBFF (25 bytes of $00, the linker fills up to the fixed tail)

; ---- fixed from $FC00 on (segment BANK03_FIXED, placed by src/ff7.cfg): the far-call page, reset code, boot stub, vectors
.segment "BANK03_FIXED"

; bank 03's copy of the far-call veneers (the Far_* stubs at FC00-FC77 of banks 00 02 04 0E): a caller runs the first
; lda #$03 / sta M163_PRGLO in its own bank, then execution carries on here with the real call and the switch back.
; So in this bank each veneer's opening 5 bytes and closing rts never run, and they stay .byte.
FarVeneers03:
    .byte $A9,$03,$8D,$00,$50                                       ; FC00
    lda  #$03                       ; FC05
    sta  $0129                      ; FC07
    jsr  NpcWalkTick                    ; FC0A
    lda  zp_cur_bank                ; FC0D
    sta  $0129                      ; FC0F
    lda  zp_cur_bank                ; FC12
    sta  M163_PRGLO                 ; FC14
    .byte $60,$A9,$03,$8D,$00,$50                                   ; FC17
    jsr  SoundUpdate                ; FC1D
    lda  zp_cur_bank                ; FC20
    sta  M163_PRGLO                 ; FC22
    .byte $60,$48,$A9,$03,$8D,$00,$50                               ; FC25
    pla                             ; FC2C
    jsr  PlaySong                   ; FC2D
    lda  zp_cur_bank                ; FC30
    sta  M163_PRGLO                 ; FC32
    .byte $60,$A9,$03,$8D,$00,$50                                   ; FC35
    jsr  StopSound                  ; FC3B
    lda  zp_cur_bank                ; FC3E
    sta  M163_PRGLO                 ; FC40
    .byte $60,$A9,$03,$8D,$00,$50                                   ; FC43
    lda  #$03                       ; FC49
    sta  $0129                      ; FC4B
    jsr  DrawAllActors                    ; FC4E
    lda  zp_cur_bank                ; FC51
    sta  $0129                      ; FC53
    lda  zp_cur_bank                ; FC56
    sta  M163_PRGLO                 ; FC58
    .byte $60,$A9,$03,$8D,$00,$50                                   ; FC5B
    jsr  ReadJoypad                 ; FC61
    lda  zp_cur_bank                ; FC64
    sta  M163_PRGLO                 ; FC66
    .byte $60,$A9,$03,$8D,$00,$50                                   ; FC69
    jsr  ActorAnimTick              ; FC6F
    lda  zp_cur_bank                ; FC72
    sta  M163_PRGLO                 ; FC74
    .byte $60                                                       ; FC77
FarPage03:
    lda  #$03                       ; FC78
    sta  M163_PRGLO                 ; FC7A
    lda  #$03                       ; FC7D
    sta  $0119                      ; FC7F
    jsr  FarPage03                    ; FC82
    lda  zp_cur_bank                ; FC85
    sta  $0119                      ; FC87
    lda  zp_cur_bank                ; FC8A
    sta  M163_PRGLO                 ; FC8C
    rts                             ; FC8F

    .byte $A9,$03,$8D,$00,$50                                       ; FC90
    lda  #$03                       ; FC95
    sta  $0119                      ; FC97
    sta  $0109                      ; FC9A
    jsr  StreamRowDown                    ; FC9D
    lda  zp_cur_bank                ; FCA0
    sta  $0119                      ; FCA2
    sta  $0109                      ; FCA5
    lda  zp_cur_bank                ; FCA8
    sta  M163_PRGLO                 ; FCAA
    .byte $60,$A9,$03,$8D,$00,$50                                   ; FCAD
    lda  #$03                       ; FCB3
    sta  $0119                      ; FCB5
    sta  $0109                      ; FCB8
    jsr  StreamColumnRight                    ; FCBB
    lda  zp_cur_bank                ; FCBE
    sta  $0119                      ; FCC0
    sta  $0109                      ; FCC3
    lda  zp_cur_bank                ; FCC6
    sta  M163_PRGLO                 ; FCC8
    .byte $60,$A9,$03,$8D,$00,$50                                   ; FCCB
    lda  #$03                       ; FCD1
    sta  $0119                      ; FCD3
    sta  $0109                      ; FCD6
    jsr  StreamColumnLeft                    ; FCD9
    lda  zp_cur_bank                ; FCDC
    sta  $0119                      ; FCDE
    sta  $0109                      ; FCE1
    lda  zp_cur_bank                ; FCE4
    sta  M163_PRGLO                 ; FCE6
    .byte $60,$A9,$03,$8D,$00,$50                                   ; FCE9
    lda  #$03                       ; FCEF
    sta  $0119                      ; FCF1
    sta  $0109                      ; FCF4
    jsr  StreamRowUp                    ; FCF7
    lda  zp_cur_bank                ; FCFA
    sta  $0119                      ; FCFC
    sta  $0109                      ; FCFF
    lda  zp_cur_bank                ; FD02
    sta  M163_PRGLO                 ; FD04
    .byte $60,$85,$0D,$20,$10,$80,$AD,$41,$01,$48,$AD,$49,$01,$48,$A9,$03; FD07
    .byte $8D,$00,$50                                               ; FD17
    lda  #$03                       ; FD1A
    sta  $0119                      ; FD1C
    sta  $0109                      ; FD1F
    sta  $0139                      ; FD22
    sta  $0129                      ; FD25
    lda  $0D                        ; FD28
    jsr  SfxMessageBox                    ; FD2A
    jsr  WaitNMI                    ; FD2D
    pla                             ; FD30
    sta  $0149                      ; FD31
    pla                             ; FD34
    sta  $0141                      ; FD35
    lda  zp_cur_bank                ; FD38
    sta  $0119                      ; FD3A
    sta  $0109                      ; FD3D
    sta  $0139                      ; FD40
    sta  $0129                      ; FD43
    lda  zp_cur_bank                ; FD46
    sta  M163_PRGLO                 ; FD48
    .byte $60,$85,$0D,$20,$10,$80,$AD,$41,$01,$48,$AD,$49,$01,$48,$A9,$03; FD4B
    .byte $8D,$00,$50                                               ; FD5B
    lda  #$03                       ; FD5E
    sta  $0119                      ; FD60
    sta  $0109                      ; FD63
    sta  $0139                      ; FD66
    sta  $0129                      ; FD69
    lda  $0D                        ; FD6C
    jsr  OptionBox                  ; FD6E
    sta  $0D                        ; FD71
    jsr  WaitNMI                    ; FD73
    pla                             ; FD76
    sta  $0149                      ; FD77
    pla                             ; FD7A
    sta  $0141                      ; FD7B
    lda  zp_cur_bank                ; FD7E
    sta  $0119                      ; FD80
    sta  $0109                      ; FD83
    sta  $0139                      ; FD86
    sta  $0129                      ; FD89
    lda  zp_cur_bank                ; FD8C
    sta  M163_PRGLO                 ; FD8E
    lda  $0D                        ; FD91
    rts                             ; FD93

    sta  $0D                        ; FD94
    jsr  WaitNMI                    ; FD96
    lda  $0141                      ; FD99
    pha                             ; FD9C
    lda  $0149                      ; FD9D
    pha                             ; FDA0
    lda  #$03                       ; FDA1
    sta  M163_PRGLO                 ; FDA3
    lda  #$03                       ; FDA6
    sta  $0119                      ; FDA8
    sta  $0109                      ; FDAB
    sta  $0139                      ; FDAE
    sta  $0129                      ; FDB1
    lda  $0D                        ; FDB4
    jsr  OldTextBoxEntry                      ; FDB6
    sta  $0D                        ; FDB9
    jsr  WaitNMI                    ; FDBB
    pla                             ; FDBE
    sta  $0149                      ; FDBF
    pla                             ; FDC2
    sta  $0141                      ; FDC3
    lda  zp_cur_bank                ; FDC6
    sta  $0119                      ; FDC8
    sta  $0109                      ; FDCB
    sta  $0139                      ; FDCE
    sta  $0129                      ; FDD1
    lda  zp_cur_bank                ; FDD4
    sta  M163_PRGLO                 ; FDD6
    lda  $0D                        ; FDD9
    rts                             ; FDDB

    .byte $85,$0D,$20,$10,$80,$AD,$41,$01,$48,$AD,$49,$01,$48,$A9,$03,$8D; FDDC
    .byte $00,$50                                                   ; FDEC
    lda  #$03                       ; FDEE
    sta  $0119                      ; FDF0
    sta  $0109                      ; FDF3
    sta  $0139                      ; FDF6
    sta  $0129                      ; FDF9
    lda  $0D                        ; FDFC
    jsr  LocationBanner             ; FDFE
    jsr  WaitNMI                    ; FE01
    pla                             ; FE04
    sta  $0149                      ; FE05
    pla                             ; FE08
    sta  $0141                      ; FE09
    lda  zp_cur_bank                ; FE0C
    sta  $0119                      ; FE0E
    sta  $0109                      ; FE11
    sta  $0139                      ; FE14
    sta  $0129                      ; FE17
    lda  zp_cur_bank                ; FE1A
    sta  M163_PRGLO                 ; FE1C
    .byte $60                                                       ; FE1F
Far_MapArrival:
    jsr  WaitNMI                    ; FE20
    lda  #$02                       ; FE23
    sta  $0119                      ; FE25
    sta  $0109                      ; FE28
    sta  $0139                      ; FE2B
    sta  $0129                      ; FE2E
    lda  #$02                       ; FE31
    sta  zp_cur_bank                ; FE33
    lda  #$02                       ; FE35
    sta  M163_PRGLO                 ; FE37
    jsr  Far_MapArrival                    ; FE3A
    jsr  WaitNMI                    ; FE3D
    lda  #$00                       ; FE40
    sta  $0119                      ; FE42
    sta  $0109                      ; FE45
    sta  $0139                      ; FE48
    sta  $0129                      ; FE4B
    lda  #$00                       ; FE4E
    sta  zp_cur_bank                ; FE50
    lda  #$00                       ; FE52
    sta  M163_PRGLO                 ; FE54
    rts                             ; FE57

Far_ShowMapBanner:
    jsr  WaitNMI                    ; FE58
    lda  #$02                       ; FE5B
    sta  $0119                      ; FE5D
    sta  $0109                      ; FE60
    sta  $0139                      ; FE63
    sta  $0129                      ; FE66
    lda  #$02                       ; FE69
    sta  zp_cur_bank                ; FE6B
    lda  #$02                       ; FE6D
    sta  M163_PRGLO                 ; FE6F
    jsr  Far_ShowMapBanner                    ; FE72
    jsr  WaitNMI                    ; FE75
    lda  #$00                       ; FE78
    sta  $0119                      ; FE7A
    sta  $0109                      ; FE7D
    sta  $0139                      ; FE80
    sta  $0129                      ; FE83
    lda  #$00                       ; FE86
    sta  zp_cur_bank                ; FE88
    lda  #$00                       ; FE8A
    sta  M163_PRGLO                 ; FE8C
    rts                             ; FE8F

FarUnused_FE90:
    jsr  WaitNMI                    ; FE90
    lda  $0141                      ; FE93
    pha                             ; FE96
    lda  $0149                      ; FE97
    pha                             ; FE9A
    lda  #$03                       ; FE9B
    sta  M163_PRGLO                 ; FE9D
    lda  #$03                       ; FEA0
    sta  $0119                      ; FEA2
    sta  $0109                      ; FEA5
    sta  $0139                      ; FEA8
    sta  $0129                      ; FEAB
    jsr  FarUnused_FE90                    ; FEAE
    jsr  WaitNMI                    ; FEB1
    pla                             ; FEB4
    sta  $0149                      ; FEB5
    pla                             ; FEB8
    sta  $0141                      ; FEB9
    lda  #$00                       ; FEBC
    sta  $0119                      ; FEBE
    sta  $0109                      ; FEC1
    sta  $0139                      ; FEC4
    sta  $0129                      ; FEC7
    lda  zp_cur_bank                ; FECA
    sta  M163_PRGLO                 ; FECC
    rts                             ; FECF

    .byte $A9,$03,$8D,$00,$50                                       ; FED0
    jsr  NoOp9CFD                    ; FED5
    lda  #$00                       ; FED8
    sta  M163_PRGLO                 ; FEDA
    .byte $60                                                       ; FEDD
; far entry (also in banks 00 04 0E)
PlaySfxFar:
    .byte $48,$A9,$03,$8D,$00,$50                                   ; FEDE
    pla                             ; FEE4
    jsr  PlaySfx                    ; FEE5
    lda  zp_cur_bank                ; FEE8
    sta  M163_PRGLO                 ; FEEA
    .byte $60                                                       ; FEED
Far_LoadMapObjects:
    pha                             ; FEEE
    lda  #$00                       ; FEEF
    sta  $0119                      ; FEF1
    sta  $0109                      ; FEF4
    sta  $0139                      ; FEF7
    sta  $0129                      ; FEFA
    lda  #$00                       ; FEFD
    sta  zp_cur_bank                ; FEFF
    lda  #$00                       ; FF01
    sta  M163_PRGLO                 ; FF03
    pla                             ; FF06
    jsr  Far_LoadMapObjects                    ; FF07
    rts                             ; FF0A

    .byte $AD,$02,$20,$30,$FB,$AD,$02,$20,$10,$FB,$60               ; FF0B
; 6E54 = n&3F
SplitNote:
    pha                             ; FF16
    cmp  #$80                       ; FF17
    bcc  @skip                      ; FF19
    lda  #$40                       ; FF1B
    jmp  @skip2                     ; FF1D

@skip:
    lda  #$00                       ; FF20
@skip2:
    sta  $6FE0,x                    ; FF22
    pla                             ; FF25
    and  #$3F                       ; FF26
    sta  $6E54,x                    ; FF28
    rts                             ; FF2B

; Y = (A & 3F) + 6FE0
NoteIndex:
    and  #$3F                       ; FF2C
    clc                             ; FF2E
    adc  $6FE0,x                    ; FF2F
    tay                             ; FF32
    rts                             ; FF33

PeriodHiOf:
    lda  #$00                       ; FF34
    cpy  #$24                       ; FF36
    bcs  @done                      ; FF38
    cpy  #$18                       ; FF3A
    bcc  @skip                      ; FF3C
    lda  #$01                       ; FF3E
    rts                             ; FF40

@skip:
    lda  PeriodHi,y                 ; FF41
@done:
    rts                             ; FF44

    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00               ; FF45
; fix 22: Y = 6FE0 + (6E54 & 3F) + (A - 6E54); free space 03:FF45-FF7F before it
VibNoteIndex:
    .res 48, $00                                                    ; FF50
    .byte $78,$D8,$A9,$00,$8D,$00,$20,$8D,$01,$20,$20,$0B,$FF,$20,$0B,$FF; FF80
    .byte $20,$0B,$FF,$20,$0B,$FF,$20,$0B,$FF,$20,$0B,$FF,$20,$0B,$FF; FF90
    ldx  #$00                       ; FF9F
@loop:
    lda  Vectors_01,x                    ; FFA1
    sta  stub_0400,x                ; FFA4
    inx                             ; FFA7
    bne  @loop                      ; FFA8
    jmp  stub_0400                  ; FFAA

; (BootStub = Vectors_01+19)
Vectors_01:
; copied to $0400 and run there
.scope
.org $0400
    lda  #$04                       ; FFAD (RAM 0400)
    sta  M163_MODE                  ; FFAF (RAM 0402)
    lda  #$00                       ; FFB2 (RAM 0405)
    sta  M163_PRGLO                 ; FFB4 (RAM 0407)
    lda  #$00                       ; FFB7 (RAM 040A)
    sta  M163_PRGHI                 ; FFB9 (RAM 040C)
    sta  M163_PROT                  ; FFBC (RAM 040F)
    jmp  ($D878)                    ; FFBF (RAM 0412)

.reloc
.endscope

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
    lda  VibNoteIndex_Skip,x                    ; FFDB
    sta  stub_0400,x                ; FFDE
    inx                             ; FFE1
    bne  @loop3                     ; FFE2
    jmp  stub_0400                  ; FFE4

VibNoteIndex_Skip:
; copied to $0400 and run there
.scope
.org $0400
    lda  #$04                       ; FFE7 (RAM 0400)
    sta  M163_MODE                  ; FFE9 (RAM 0402)
    lda  #$00                       ; FFEC (RAM 0405)
    sta  M163_PRGLO                 ; FFEE (RAM 0407)
    sta  M163_PRGHI                 ; FFF1 (RAM 040A)
    sta  M163_PROT                  ; FFF4 (RAM 040D)
    jmp  ($FFFC)                    ; FFF7 (RAM 0410)

.reloc
.endscope

Vectors:
    .word NMI_b03, Vectors_01+19, IRQ_b03                                ; FFFA
