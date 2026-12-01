; Bank 02  (file offset $010010)
; first written by tools/make_src.py (code/data split by tools/trace_code.py, data layouts by tools/src_data.py);
; edited by hand since. Address comments are where a line was in the original ROM
.include "ram.inc"
.include "macros.inc"
.import AnimTileData, BattleEntry
.segment "BANK02"

TryStepLeft:
    jsr  FaceLeft                    ; 8000
    bcc  @done                      ; 8003
    lda  $BB                        ; 8005
    bne  @skip                      ; 8007
    jsr  CanStepLeft                    ; 8009
    bcc  @done                      ; 800C
    jsr  TilePassable               ; 800E
    bcc  @done                      ; 8011
@skip:
    lda  zp_world_map               ; 8013
    bne  @skip2                     ; 8015
    jsr  BlockedByActorLeft                    ; 8017
    bcc  @done                      ; 801A
@skip2:
    jsr  WalkLeftToCenter                    ; 801C
    bcc  @done                      ; 801F
    jsr  ScrollStepLeft                    ; 8021
    bcc  @done                      ; 8024
    jsr  StepLeftInScreen                    ; 8026
@done:
    rts                             ; 8029

StepLeftInScreen:
    jsr  StepVehicleCheck           ; 802A
    ldy  #$04                       ; 802D
    lda  $0300,y                    ; 802F
    cmp  #$10                       ; 8032
    bcc  @done                      ; 8034
    jsr  StopActorAnim              ; 8036
    lda  #$0B                       ; 8039
    sta  $0301                      ; 803B
    ldx  #$00                       ; 803E
@loop:
    lda  $0300,y                    ; 8040
    sec                             ; 8043
    sbc  #$01                       ; 8044
    sta  $0300,y                    ; 8046
    jsr  WalkPoseStep                    ; 8049
    jsr  WaitNMI                    ; 804C
    cpx  #$10                       ; 804F
    bne  @loop                      ; 8051
@done:
    rts                             ; 8053

WalkLeftToCenter:
    ldy  #$04                       ; 8054
    lda  $0300,y                    ; 8056
    cmp  #$90                       ; 8059
    bcc  @skip                      ; 805B
    jsr  StepLeftInScreen                    ; 805D
    clc                             ; 8060
    rts                             ; 8061

@skip:
    sec                             ; 8062
    rts                             ; 8063

ScrollStepLeft:
    lda  $0775                      ; 8064
    cmp  #$02                       ; 8067
    bcs  @skip2                     ; 8069
    lda  zp_world_map               ; 806B
    bne  @skip                      ; 806D
    jsr  AtLeftEdge                    ; 806F
    bcs  @skip2                     ; 8072
@skip:
    jsr  Far_SubC8E3                ; 8074
    jsr  RequestAnim                    ; 8077
    jsr  ScrollLeft16                    ; 807A
    jsr  StepVehicleCheck           ; 807D
    clc                             ; 8080
    rts                             ; 8081

@skip2:
    sec                             ; 8082
    rts                             ; 8083

CanStepLeft:
    lda  $BE                        ; 8084
    cmp  #$02                       ; 8086
    bne  @skip                      ; 8088
    clc                             ; 808A
    rts                             ; 808B

@skip:
    lda  $0304                      ; 808C
    clc                             ; 808F
    adc  zp_cam_x_lo                ; 8090
    sta  $07                        ; 8092
    lda  zp_cam_x_hi                ; 8094
    adc  #$00                       ; 8096
    and  #$0F                       ; 8098
    sta  $08                        ; 809A
    lda  zp_world_map               ; 809C
    bne  @skip2                     ; 809E
    lda  $07                        ; 80A0
    sec                             ; 80A2
    sbc  #$10                       ; 80A3
    lda  $08                        ; 80A5
    sbc  #$00                       ; 80A7
    bcs  @skip2                     ; 80A9
    jmp  @skip6                     ; 80AB

@skip2:
    lda  $07                        ; 80AE
    sec                             ; 80B0
    sbc  #$10                       ; 80B1
    sta  $07                        ; 80B3
    lda  $08                        ; 80B5
    sbc  #$00                       ; 80B7
    and  #$0F                       ; 80B9
    sta  $08                        ; 80BB
    lda  $0306                      ; 80BD
    clc                             ; 80C0
    adc  zp_cam_y_lo                ; 80C1
    sta  $09                        ; 80C3
    lda  zp_cam_y_hi                ; 80C5
    adc  #$00                       ; 80C7
    sta  $0A                        ; 80C9
    jsr  WrapMapY                   ; 80CB
    jsr  Shr4_09                    ; 80CE
    lda  $09                        ; 80D1
    beq  @skip3                     ; 80D3
    tax                             ; 80D5
@loop:
    lda  $02                        ; 80D6
    clc                             ; 80D8
    adc  $0B                        ; 80D9
    sta  $02                        ; 80DB
    lda  $03                        ; 80DD
    adc  #$00                       ; 80DF
    sta  $03                        ; 80E1
    dex                             ; 80E3
    bne  @loop                      ; 80E4
@skip3:
    jsr  Shr4_07                    ; 80E6
    bcc  @skip4                     ; 80E9
    ldy  $07                        ; 80EB
    jsr  ReadCollision              ; 80ED
    and  #$0F                       ; 80F0
    jmp  @skip5                     ; 80F2

@skip4:
    ldy  $07                        ; 80F5
    jsr  ReadCollision              ; 80F7
    lsr  a                          ; 80FA
    lsr  a                          ; 80FB
    lsr  a                          ; 80FC
    lsr  a                          ; 80FD
@skip5:
    sta  $0D                        ; 80FE
    cmp  #$00                       ; 8100
    bne  @skip7                     ; 8102
@skip6:
    lda  #$00                       ; 8104
    clc                             ; 8106
    rts                             ; 8107

@skip7:
    sec                             ; 8108
    rts                             ; 8109

FaceLeft:
    ldy  #$01                       ; 810A
    lda  $0300,y                    ; 810C
    cmp  #$09                       ; 810F
    bcs  @skip                      ; 8111
    jsr  StopActorAnim              ; 8113
    lda  #$0B                       ; 8116
    sta  $0300,y                    ; 8118
    clc                             ; 811B
    rts                             ; 811C

@skip:
    sec                             ; 811D
    rts                             ; 811E

TryStepDown:
    jsr  FaceDown                    ; 811F
    bcc  @done                      ; 8122
    lda  $BB                        ; 8124
    bne  @skip                      ; 8126
    jsr  CanStepDown                    ; 8128
    bcc  @done                      ; 812B
    jsr  TilePassable               ; 812D
    bcc  @done                      ; 8130
@skip:
    lda  zp_world_map               ; 8132
    bne  @skip2                     ; 8134
    jsr  BlockedByActorDown                    ; 8136
    bcc  @done                      ; 8139
@skip2:
    jsr  WalkDownToCenter                    ; 813B
    bcc  @done                      ; 813E
    jsr  ScrollStepDown                    ; 8140
    bcc  @done                      ; 8143
    jsr  StepDownInScreen                    ; 8145
@done:
    rts                             ; 8148

StepDownInScreen:
    jsr  StepVehicleCheck           ; 8149
    ldy  #$06                       ; 814C
    lda  $0300,y                    ; 814E
    cmp  #$D8                       ; 8151
    bcs  @done                      ; 8153
    jsr  StopActorAnim              ; 8155
    lda  #$05                       ; 8158
    sta  $0301                      ; 815A
    ldx  #$00                       ; 815D
@loop:
    lda  $0300,y                    ; 815F
    clc                             ; 8162
    adc  #$01                       ; 8163
    sta  $0300,y                    ; 8165
    jsr  WalkPoseStep                    ; 8168
    jsr  WaitNMI                    ; 816B
    cpx  #$10                       ; 816E
    bne  @loop                      ; 8170
@done:
    rts                             ; 8172

WalkDownToCenter:
    ldy  #$06                       ; 8173
    lda  $0300,y                    ; 8175
    cmp  #$70                       ; 8178
    bcs  @skip                      ; 817A
    jsr  StepDownInScreen                    ; 817C
    clc                             ; 817F
    rts                             ; 8180

@skip:
    sec                             ; 8181
    rts                             ; 8182

ScrollStepDown:
    lda  $0775                      ; 8183
    cmp  #$02                       ; 8186
    bcs  @skip2                     ; 8188
    lda  zp_world_map               ; 818A
    bne  @skip                      ; 818C
    jsr  AtBottomEdge                    ; 818E
    bcs  @skip2                     ; 8191
@skip:
    jsr  Far_SubCD97                ; 8193
    jsr  RequestAnim                    ; 8196
    jsr  ScrollDown16                    ; 8199
    jsr  StepVehicleCheck           ; 819C
    clc                             ; 819F
    rts                             ; 81A0

@skip2:
    sec                             ; 81A1
    rts                             ; 81A2

CanStepDown:
    lda  $BE                        ; 81A3
    cmp  #$04                       ; 81A5
    bne  @skip                      ; 81A7
    clc                             ; 81A9
    rts                             ; 81AA

@skip:
    lda  $0306                      ; 81AB
    clc                             ; 81AE
    adc  zp_cam_y_lo                ; 81AF
    sta  $09                        ; 81B1
    lda  zp_cam_y_hi                ; 81B3
    adc  #$00                       ; 81B5
    sta  $0A                        ; 81B7
    lda  $09                        ; 81B9
    clc                             ; 81BB
    adc  #$10                       ; 81BC
    sta  $09                        ; 81BE
    lda  $0A                        ; 81C0
    adc  #$00                       ; 81C2
    sta  $0A                        ; 81C4
    jsr  WrapMapY                   ; 81C6
    lda  zp_world_map               ; 81C9
    bne  @skip2                     ; 81CB
    ldx  $01                        ; 81CD
    lda  #$00                       ; 81CF
    sta  $07                        ; 81D1
    sta  $08                        ; 81D3
@loop:
    lda  $07                        ; 81D5
    clc                             ; 81D7
    adc  #$F0                       ; 81D8
    sta  $07                        ; 81DA
    lda  $08                        ; 81DC
    adc  #$00                       ; 81DE
    sta  $08                        ; 81E0
    dex                             ; 81E2
    bne  @loop                      ; 81E3
    lda  $07                        ; 81E5
    sec                             ; 81E7
    sbc  $09                        ; 81E8
    lda  $08                        ; 81EA
    sbc  $0A                        ; 81EC
    bcs  @skip2                     ; 81EE
    jmp  @skip6                     ; 81F0

@skip2:
    jsr  Shr4_09                    ; 81F3
    ldx  $09                        ; 81F6
    beq  @skip3                     ; 81F8
@loop2:
    lda  $02                        ; 81FA
    clc                             ; 81FC
    adc  $0B                        ; 81FD
    sta  $02                        ; 81FF
    lda  $03                        ; 8201
    adc  #$00                       ; 8203
    sta  $03                        ; 8205
    dex                             ; 8207
    bne  @loop2                     ; 8208
@skip3:
    lda  $0304                      ; 820A
    clc                             ; 820D
    adc  zp_cam_x_lo                ; 820E
    sta  $07                        ; 8210
    lda  zp_cam_x_hi                ; 8212
    adc  #$00                       ; 8214
    and  #$0F                       ; 8216
    sta  $08                        ; 8218
    jsr  Shr4_07                    ; 821A
    bcs  @skip4                     ; 821D
    ldy  $07                        ; 821F
    jsr  ReadCollision              ; 8221
    lsr  a                          ; 8224
    lsr  a                          ; 8225
    lsr  a                          ; 8226
    lsr  a                          ; 8227
    jmp  @skip5                     ; 8228

@skip4:
    ldy  $07                        ; 822B
    jsr  ReadCollision              ; 822D
    and  #$0F                       ; 8230
@skip5:
    sta  $0D                        ; 8232
    cmp  #$00                       ; 8234
    bne  @skip7                     ; 8236
@skip6:
    lda  #$00                       ; 8238
    clc                             ; 823A
    rts                             ; 823B

@skip7:
    sec                             ; 823C
    rts                             ; 823D

FaceDown:
    ldy  #$01                       ; 823E
    lda  $0300,y                    ; 8240
    cmp  #$03                       ; 8243
    bcc  @skip                      ; 8245
    cmp  #$06                       ; 8247
    bcc  @skip2                     ; 8249
@skip:
    jsr  StopActorAnim              ; 824B
    lda  #$05                       ; 824E
    sta  $0300,y                    ; 8250
    clc                             ; 8253
    rts                             ; 8254

@skip2:
    sec                             ; 8255
    rts                             ; 8256

TryStepRight:
    jsr  FaceRight                    ; 8257
    bcc  @done                      ; 825A
    lda  $BB                        ; 825C
    bne  @skip                      ; 825E
    jsr  CanStepRight                    ; 8260
    bcc  @done                      ; 8263
    jsr  TilePassable               ; 8265
    bcc  @done                      ; 8268
@skip:
    lda  zp_world_map               ; 826A
    bne  @skip2                     ; 826C
    jsr  BlockedByActorRight                    ; 826E
    bcc  @done                      ; 8271
@skip2:
    jsr  WalkRightToCenter                    ; 8273
    bcc  @done                      ; 8276
    jsr  ScrollStepRight                    ; 8278
    bcc  @done                      ; 827B
    jsr  StepRightInScreen                    ; 827D
@done:
    rts                             ; 8280

StepRightInScreen:
    jsr  StepVehicleCheck           ; 8281
    ldy  #$04                       ; 8284
    lda  $0300,y                    ; 8286
    cmp  #$F0                       ; 8289
    bcs  @done                      ; 828B
    jsr  StopActorAnim              ; 828D
    lda  #$02                       ; 8290
    sta  $0301                      ; 8292
    ldx  #$00                       ; 8295
@loop:
    lda  $0300,y                    ; 8297
    clc                             ; 829A
    adc  #$01                       ; 829B
    sta  $0300,y                    ; 829D
    jsr  WalkPoseStep                    ; 82A0
    jsr  WaitNMI                    ; 82A3
    cpx  #$10                       ; 82A6
    bne  @loop                      ; 82A8
@done:
    rts                             ; 82AA

WalkRightToCenter:
    ldy  #$04                       ; 82AB
    lda  $0300,y                    ; 82AD
    cmp  #$80                       ; 82B0
    bcs  @skip                      ; 82B2
    jsr  StepRightInScreen                    ; 82B4
    clc                             ; 82B7
    rts                             ; 82B8

@skip:
    sec                             ; 82B9
    rts                             ; 82BA

ScrollStepRight:
    lda  $0775                      ; 82BB
    cmp  #$02                       ; 82BE
    bcs  @skip2                     ; 82C0
    lda  zp_world_map               ; 82C2
    bne  @skip                      ; 82C4
    jsr  AtRightEdge                    ; 82C6
    bcs  @skip2                     ; 82C9
@skip:
    jsr  Far_SubC689                ; 82CB
    jsr  RequestAnim                    ; 82CE
    jsr  ScrollRight16                    ; 82D1
    jsr  StepVehicleCheck           ; 82D4
    clc                             ; 82D7
    rts                             ; 82D8

@skip2:
    sec                             ; 82D9
    rts                             ; 82DA

CanStepRight:
    lda  $BE                        ; 82DB
    cmp  #$01                       ; 82DD
    bne  @skip                      ; 82DF
    clc                             ; 82E1
    rts                             ; 82E2

@skip:
    lda  $0304                      ; 82E3
    clc                             ; 82E6
    adc  zp_cam_x_lo                ; 82E7
    sta  $07                        ; 82E9
    lda  zp_cam_x_hi                ; 82EB
    adc  #$00                       ; 82ED
    and  #$0F                       ; 82EF
    sta  $08                        ; 82F1
    lda  $07                        ; 82F3
    clc                             ; 82F5
    adc  #$10                       ; 82F6
    sta  $07                        ; 82F8
    lda  $08                        ; 82FA
    adc  #$00                       ; 82FC
    and  #$0F                       ; 82FE
    sta  $08                        ; 8300
    lda  zp_world_map               ; 8302
    bne  @skip2                     ; 8304
    lda  #$00                       ; 8306
    sec                             ; 8308
    sbc  $07                        ; 8309
    lda  $00                        ; 830B
    sbc  $08                        ; 830D
    bcs  @skip2                     ; 830F
    jmp  @skip6                     ; 8311

@skip2:
    lda  $0306                      ; 8314
    clc                             ; 8317
    adc  zp_cam_y_lo                ; 8318
    sta  $09                        ; 831A
    lda  zp_cam_y_hi                ; 831C
    adc  #$00                       ; 831E
    sta  $0A                        ; 8320
    jsr  WrapMapY                   ; 8322
    jsr  Shr4_09                    ; 8325
    lda  $09                        ; 8328
    beq  @skip3                     ; 832A
    tax                             ; 832C
@loop:
    lda  $02                        ; 832D
    clc                             ; 832F
    adc  $0B                        ; 8330
    sta  $02                        ; 8332
    lda  $03                        ; 8334
    adc  #$00                       ; 8336
    sta  $03                        ; 8338
    dex                             ; 833A
    bne  @loop                      ; 833B
@skip3:
    jsr  Shr4_07                    ; 833D
    bcc  @skip4                     ; 8340
    ldy  $07                        ; 8342
    jsr  ReadCollision              ; 8344
    and  #$0F                       ; 8347
    jmp  @skip5                     ; 8349

@skip4:
    ldy  $07                        ; 834C
    jsr  ReadCollision              ; 834E
    lsr  a                          ; 8351
    lsr  a                          ; 8352
    lsr  a                          ; 8353
    lsr  a                          ; 8354
@skip5:
    sta  $0D                        ; 8355
    cmp  #$00                       ; 8357
    bne  @skip7                     ; 8359
@skip6:
    lda  #$00                       ; 835B
    clc                             ; 835D
    rts                             ; 835E

@skip7:
    sec                             ; 835F
    rts                             ; 8360

StopActorAnim:
    lda  #$00                       ; 8361
    sta  zp_anim_request            ; 8363
    sta  zp_anim_step               ; 8365
    rts                             ; 8367

FaceRight:
    ldy  #$01                       ; 8368
    lda  $0300,y                    ; 836A
    cmp  #$03                       ; 836D
    bcc  @skip                      ; 836F
    jsr  StopActorAnim              ; 8371
    lda  #$02                       ; 8374
    sta  $0300,y                    ; 8376
    clc                             ; 8379
    rts                             ; 837A

@skip:
    sec                             ; 837B
    rts                             ; 837C

TryStepUp:
    jsr  FaceUp                    ; 837D
    bcc  @done                      ; 8380
    lda  $BB                        ; 8382
    bne  @skip                      ; 8384
    jsr  CanStepUp                    ; 8386
    bcc  @done                      ; 8389
    jsr  TilePassable               ; 838B
    bcc  @done                      ; 838E
@skip:
    lda  zp_world_map               ; 8390
    bne  @skip2                     ; 8392
    jsr  BlockedByActorUp                    ; 8394
    bcc  @done                      ; 8397
@skip2:
    jsr  WalkUpToCenter                    ; 8399
    bcc  @done                      ; 839C
    jsr  ScrollStepUp                    ; 839E
    bcc  @done                      ; 83A1
    jsr  StepUpInScreen                    ; 83A3
@done:
    rts                             ; 83A6

StepUpInScreen:
    jsr  StepVehicleCheck           ; 83A7
    ldy  #$06                       ; 83AA
    lda  $0300,y                    ; 83AC
    cmp  #$10                       ; 83AF
    bcc  @done                      ; 83B1
    jsr  StopActorAnim              ; 83B3
    lda  #$08                       ; 83B6
    sta  $0301                      ; 83B8
    ldx  #$00                       ; 83BB
@loop:
    lda  $0300,y                    ; 83BD
    sec                             ; 83C0
    sbc  #$01                       ; 83C1
    sta  $0300,y                    ; 83C3
    jsr  WalkPoseStep                    ; 83C6
    jsr  WaitNMI                    ; 83C9
    cpx  #$10                       ; 83CC
    bne  @loop                      ; 83CE
@done:
    rts                             ; 83D0

WalkUpToCenter:
    ldy  #$06                       ; 83D1
    lda  $0300,y                    ; 83D3
    cmp  #$80                       ; 83D6
    bcc  @skip                      ; 83D8
    jsr  StepUpInScreen                    ; 83DA
    clc                             ; 83DD
    rts                             ; 83DE

@skip:
    sec                             ; 83DF
    rts                             ; 83E0

ScrollStepUp:
    lda  $0775                      ; 83E1
    cmp  #$02                       ; 83E4
    bcs  @skip2                     ; 83E6
    lda  zp_world_map               ; 83E8
    bne  @skip                      ; 83EA
    jsr  AtTopEdge                    ; 83EC
    bcs  @skip2                     ; 83EF
@skip:
    jsr  Far_SubD13A                ; 83F1
    jsr  RequestAnim                    ; 83F4
    jsr  ScrollUp16                    ; 83F7
    jsr  StepVehicleCheck           ; 83FA
    clc                             ; 83FD
    rts                             ; 83FE

@skip2:
    sec                             ; 83FF
    rts                             ; 8400

CanStepUp:
    lda  $BE                        ; 8401
    cmp  #$08                       ; 8403
    bne  @skip                      ; 8405
    clc                             ; 8407
    rts                             ; 8408

@skip:
    lda  $0306                      ; 8409
    clc                             ; 840C
    adc  zp_cam_y_lo                ; 840D
    sta  $09                        ; 840F
    lda  zp_cam_y_hi                ; 8411
    adc  #$00                       ; 8413
    sta  $0A                        ; 8415
    jsr  WrapMapY                   ; 8417
    lda  zp_world_map               ; 841A
    bne  @skip2                     ; 841C
    lda  $09                        ; 841E
    sec                             ; 8420
    sbc  #$10                       ; 8421
    lda  $0A                        ; 8423
    sbc  #$00                       ; 8425
    bcs  @skip2                     ; 8427
    jmp  @skip7                     ; 8429

@skip2:
    lda  $09                        ; 842C
    sec                             ; 842E
    sbc  #$10                       ; 842F
    sta  $09                        ; 8431
    lda  $0A                        ; 8433
    sbc  #$00                       ; 8435
    sta  $0A                        ; 8437
    bpl  @skip3                     ; 8439
    lda  $09                        ; 843B
    clc                             ; 843D
    adc  #$00                       ; 843E
    sta  $09                        ; 8440
    lda  $0A                        ; 8442
    adc  #$0F                       ; 8444
    sta  $0A                        ; 8446
@skip3:
    jsr  Shr4_09                    ; 8448
    lda  $09                        ; 844B
    beq  @skip4                     ; 844D
    tax                             ; 844F
@loop:
    lda  $02                        ; 8450
    clc                             ; 8452
    adc  $0B                        ; 8453
    sta  $02                        ; 8455
    lda  $03                        ; 8457
    adc  #$00                       ; 8459
    sta  $03                        ; 845B
    dex                             ; 845D
    bne  @loop                      ; 845E
@skip4:
    lda  $0304                      ; 8460
    clc                             ; 8463
    adc  zp_cam_x_lo                ; 8464
    sta  $07                        ; 8466
    lda  zp_cam_x_hi                ; 8468
    adc  #$00                       ; 846A
    and  #$0F                       ; 846C
    sta  $08                        ; 846E
    jsr  Shr4_07                    ; 8470
    bcs  @skip5                     ; 8473
    ldy  $07                        ; 8475
    jsr  ReadCollision              ; 8477
    lsr  a                          ; 847A
    lsr  a                          ; 847B
    lsr  a                          ; 847C
    lsr  a                          ; 847D
    jmp  @skip6                     ; 847E

@skip5:
    ldy  $07                        ; 8481
    jsr  ReadCollision              ; 8483
    and  #$0F                       ; 8486
@skip6:
    sta  $0D                        ; 8488
    cmp  #$00                       ; 848A
    bne  @skip8                     ; 848C
@skip7:
    lda  #$00                       ; 848E
    clc                             ; 8490
    rts                             ; 8491

@skip8:
    sec                             ; 8492
    rts                             ; 8493

FaceUp:
    ldy  #$01                       ; 8494
    lda  $0300,y                    ; 8496
    cmp  #$06                       ; 8499
    bcc  @skip                      ; 849B
    cmp  #$09                       ; 849D
    bcc  @skip2                     ; 849F
@skip:
    jsr  StopActorAnim              ; 84A1
    lda  #$08                       ; 84A4
    sta  $0300,y                    ; 84A6
    clc                             ; 84A9
    rts                             ; 84AA

@skip2:
    sec                             ; 84AB
    rts                             ; 84AC

    ldx  #$00                       ; 84AD
    lda  $17                        ; 84AF
L84B1:
    cmp  $00                        ; 84B1
    bcc  L84BC                      ; 84B3
    sec                             ; 84B5
    sbc  $00                        ; 84B6
    inx                             ; 84B8
    jmp  L84B1                      ; 84B9

L84BC:
    sta  zp_cam_x_hi                ; 84BC
    lda  #$00                       ; 84BE
    sta  zp_cam_x_lo                ; 84C0
    lda  #$00                       ; 84C2
    sta  $06                        ; 84C4
    sta  $07                        ; 84C6
    txa                             ; 84C8
    beq  @skip3                     ; 84C9
@loop:
    lda  $06                        ; 84CB
    clc                             ; 84CD
    adc  #$F0                       ; 84CE
    sta  $06                        ; 84D0
    lda  $07                        ; 84D2
    adc  #$00                       ; 84D4
    sta  $07                        ; 84D6
    dex                             ; 84D8
    bne  @loop                      ; 84D9
@skip3:
    lda  $06                        ; 84DB
    sta  zp_cam_y_lo                ; 84DD
    lda  $07                        ; 84DF
    sta  zp_cam_y_hi                ; 84E1
    lda  zp_cam_x_lo                ; 84E3
    clc                             ; 84E5
    adc  $1D                        ; 84E6
    sta  zp_cam_x_lo                ; 84E8
    lda  zp_cam_x_hi                ; 84EA
    adc  #$00                       ; 84EC
    sta  zp_cam_x_hi                ; 84EE
    lda  zp_cam_y_lo                ; 84F0
    clc                             ; 84F2
    adc  $1E                        ; 84F3
    sta  zp_cam_y_lo                ; 84F5
    lda  zp_cam_y_hi                ; 84F7
    adc  #$00                       ; 84F9
    sta  zp_cam_y_hi                ; 84FB
    rts                             ; 84FD

AtRightEdge:
    lda  $00                        ; 84FE
    cmp  #$02                       ; 8500
    bcc  @skip                      ; 8502
    lda  zp_cam_x_lo                ; 8504
    bne  @skip2                     ; 8506
    lda  zp_cam_x_hi                ; 8508
    clc                             ; 850A
    adc  #$01                       ; 850B
    cmp  $00                        ; 850D
    bne  @skip2                     ; 850F
@skip:
    sec                             ; 8511
    rts                             ; 8512

@skip2:
    clc                             ; 8513
    rts                             ; 8514

AtLeftEdge:
    lda  zp_cam_x_lo                ; 8515
    bne  @skip                      ; 8517
    lda  zp_cam_x_hi                ; 8519
    bne  @skip                      ; 851B
    sec                             ; 851D
    rts                             ; 851E

@skip:
    clc                             ; 851F
    rts                             ; 8520

AtTopEdge:
    lda  zp_cam_y_lo                ; 8521
    bne  @skip                      ; 8523
    lda  zp_cam_y_hi                ; 8525
    bne  @skip                      ; 8527
    sec                             ; 8529
    rts                             ; 852A

@skip:
    clc                             ; 852B
    rts                             ; 852C

AtBottomEdge:
    lda  #$00                       ; 852D
    sta  $06                        ; 852F
    sta  $07                        ; 8531
    lda  $01                        ; 8533
    cmp  #$02                       ; 8535
    bcc  @skip                      ; 8537
    tax                             ; 8539
    dex                             ; 853A
@loop:
    lda  $06                        ; 853B
    clc                             ; 853D
    adc  #$F0                       ; 853E
    sta  $06                        ; 8540
    lda  $07                        ; 8542
    adc  #$00                       ; 8544
    sta  $07                        ; 8546
    dex                             ; 8548
    bne  @loop                      ; 8549
    lda  zp_cam_y_lo                ; 854B
    cmp  $06                        ; 854D
    bne  @skip2                     ; 854F
    lda  zp_cam_y_hi                ; 8551
    cmp  $07                        ; 8553
    bne  @skip2                     ; 8555
@skip:
    sec                             ; 8557
    rts                             ; 8558

@skip2:
    clc                             ; 8559
    rts                             ; 855A

RequestAnim:
    lda  #$FF                       ; 855B
    sta  zp_anim_request            ; 855D
    rts                             ; 855F

ScrollRight2:
    lda  zp_cam_x_lo                ; 8560
    clc                             ; 8562
    adc  #$02                       ; 8563
    sta  zp_cam_x_lo                ; 8565
    lda  zp_cam_x_hi                ; 8567
    adc  #$00                       ; 8569
    and  #$0F                       ; 856B
    sta  zp_cam_x_hi                ; 856D
    lda  #$FF                       ; 856F
    sta  $7B                        ; 8571
    jsr  Far_Sub814A                ; 8573
    rts                             ; 8576

ScrollRight16:
    lda  #$FF                       ; 8577
    sta  $1F                        ; 8579
    lda  zp_scroll_x                ; 857B
    clc                             ; 857D
    adc  #$02                       ; 857E
    sta  zp_scroll_x                ; 8580
    jsr  ScrollRight2               ; 8582
    jsr  WaitNMI                    ; 8585
    lda  zp_scroll_x                ; 8588
    clc                             ; 858A
    adc  #$02                       ; 858B
    sta  zp_scroll_x                ; 858D
    jsr  ScrollRight2               ; 858F
    jsr  WaitNMI                    ; 8592
    lda  zp_scroll_x                ; 8595
    clc                             ; 8597
    adc  #$02                       ; 8598
    sta  zp_scroll_x                ; 859A
    jsr  ScrollRight2               ; 859C
    jsr  WaitNMI                    ; 859F
    lda  zp_scroll_x                ; 85A2
    clc                             ; 85A4
    adc  #$02                       ; 85A5
    sta  zp_scroll_x                ; 85A7
    jsr  ScrollRight2               ; 85A9
    jsr  WaitNMI                    ; 85AC
    lda  zp_scroll_x                ; 85AF
    clc                             ; 85B1
    adc  #$02                       ; 85B2
    sta  zp_scroll_x                ; 85B4
    jsr  ScrollRight2               ; 85B6
    jsr  WaitNMI                    ; 85B9
    lda  zp_scroll_x                ; 85BC
    clc                             ; 85BE
    adc  #$02                       ; 85BF
    sta  zp_scroll_x                ; 85C1
    jsr  ScrollRight2               ; 85C3
    jsr  WaitNMI                    ; 85C6
    lda  zp_scroll_x                ; 85C9
    clc                             ; 85CB
    adc  #$02                       ; 85CC
    sta  zp_scroll_x                ; 85CE
    jsr  ScrollRight2               ; 85D0
    jsr  WaitNMI                    ; 85D3
    jsr  ScrollRight2               ; 85D6
    lda  zp_scroll_x                ; 85D9
    clc                             ; 85DB
    adc  #$02                       ; 85DC
    sta  zp_scroll_x                ; 85DE
    bne  @skip                      ; 85E0
    lda  zp_ppuctrl                 ; 85E2
    eor  #$01                       ; 85E4
    sta  zp_ppuctrl                 ; 85E6
    jsr  ScreenIndexRight                    ; 85E8
@skip:
    lda  #$00                       ; 85EB
    sta  $1F                        ; 85ED
    rts                             ; 85EF

ScrollLeft2:
    lda  zp_cam_x_lo                ; 85F0
    sec                             ; 85F2
    sbc  #$02                       ; 85F3
    sta  zp_cam_x_lo                ; 85F5
    lda  zp_cam_x_hi                ; 85F7
    sbc  #$00                       ; 85F9
    and  #$0F                       ; 85FB
    sta  zp_cam_x_hi                ; 85FD
    lda  #$FF                       ; 85FF
    sta  $7B                        ; 8601
    jsr  Far_Sub814A                ; 8603
    rts                             ; 8606

ScrollLeft16:
    lda  #$FF                       ; 8607
    sta  $1F                        ; 8609
    lda  zp_scroll_x                ; 860B
    bne  @skip                      ; 860D
    jsr  ScreenIndexLeft                    ; 860F
    lda  zp_ppuctrl                 ; 8612
    eor  #$01                       ; 8614
    sta  zp_ppuctrl                 ; 8616
@skip:
    lda  zp_scroll_x                ; 8618
    sec                             ; 861A
    sbc  #$02                       ; 861B
    sta  zp_scroll_x                ; 861D
    jsr  ScrollLeft2                ; 861F
    jsr  WaitNMI                    ; 8622
    lda  zp_scroll_x                ; 8625
    sec                             ; 8627
    sbc  #$02                       ; 8628
    sta  zp_scroll_x                ; 862A
    jsr  ScrollLeft2                ; 862C
    jsr  WaitNMI                    ; 862F
    lda  zp_scroll_x                ; 8632
    sec                             ; 8634
    sbc  #$02                       ; 8635
    sta  zp_scroll_x                ; 8637
    jsr  ScrollLeft2                ; 8639
    jsr  WaitNMI                    ; 863C
    lda  zp_scroll_x                ; 863F
    sec                             ; 8641
    sbc  #$02                       ; 8642
    sta  zp_scroll_x                ; 8644
    jsr  ScrollLeft2                ; 8646
    jsr  WaitNMI                    ; 8649
    lda  zp_scroll_x                ; 864C
    sec                             ; 864E
    sbc  #$02                       ; 864F
    sta  zp_scroll_x                ; 8651
    jsr  ScrollLeft2                ; 8653
    jsr  WaitNMI                    ; 8656
    lda  zp_scroll_x                ; 8659
    sec                             ; 865B
    sbc  #$02                       ; 865C
    sta  zp_scroll_x                ; 865E
    jsr  ScrollLeft2                ; 8660
    jsr  WaitNMI                    ; 8663
    lda  zp_scroll_x                ; 8666
    sec                             ; 8668
    sbc  #$02                       ; 8669
    sta  zp_scroll_x                ; 866B
    jsr  ScrollLeft2                ; 866D
    jsr  WaitNMI                    ; 8670
    lda  zp_scroll_x                ; 8673
    sec                             ; 8675
    sbc  #$02                       ; 8676
    sta  zp_scroll_x                ; 8678
    jsr  ScrollLeft2                ; 867A
    lda  #$00                       ; 867D
    sta  $1F                        ; 867F
    rts                             ; 8681

ScrollDown2:
    lda  zp_cam_y_lo                ; 8682
    clc                             ; 8684
    adc  #$02                       ; 8685
    sta  zp_cam_y_lo                ; 8687
    lda  zp_cam_y_hi                ; 8689
    adc  #$00                       ; 868B
    sta  zp_cam_y_hi                ; 868D
    lda  zp_cam_y_lo                ; 868F
    sec                             ; 8691
    sbc  #$00                       ; 8692
    lda  zp_cam_y_hi                ; 8694
    sbc  #$0F                       ; 8696
    bcc  @skip                      ; 8698
    lda  zp_cam_y_lo                ; 869A
    sec                             ; 869C
    sbc  #$00                       ; 869D
    sta  zp_cam_y_lo                ; 869F
    lda  zp_cam_y_hi                ; 86A1
    sbc  #$0F                       ; 86A3
    sta  zp_cam_y_hi                ; 86A5
@skip:
    lda  #$FF                       ; 86A7
    sta  $7B                        ; 86A9
    jsr  Far_Sub814A                ; 86AB
    rts                             ; 86AE

ScrollDown16:
    lda  #$FF                       ; 86AF
    sta  $1F                        ; 86B1
    lda  zp_scroll_y                ; 86B3
    clc                             ; 86B5
    adc  #$02                       ; 86B6
    sta  zp_scroll_y                ; 86B8
    jsr  ScrollDown2                ; 86BA
    jsr  WaitNMI                    ; 86BD
    lda  zp_scroll_y                ; 86C0
    clc                             ; 86C2
    adc  #$02                       ; 86C3
    sta  zp_scroll_y                ; 86C5
    jsr  ScrollDown2                ; 86C7
    jsr  WaitNMI                    ; 86CA
    lda  zp_scroll_y                ; 86CD
    clc                             ; 86CF
    adc  #$02                       ; 86D0
    sta  zp_scroll_y                ; 86D2
    jsr  ScrollDown2                ; 86D4
    jsr  WaitNMI                    ; 86D7
    lda  zp_scroll_y                ; 86DA
    clc                             ; 86DC
    adc  #$02                       ; 86DD
    sta  zp_scroll_y                ; 86DF
    jsr  ScrollDown2                ; 86E1
    jsr  WaitNMI                    ; 86E4
    lda  zp_scroll_y                ; 86E7
    clc                             ; 86E9
    adc  #$02                       ; 86EA
    sta  zp_scroll_y                ; 86EC
    jsr  ScrollDown2                ; 86EE
    jsr  WaitNMI                    ; 86F1
    lda  zp_scroll_y                ; 86F4
    clc                             ; 86F6
    adc  #$02                       ; 86F7
    sta  zp_scroll_y                ; 86F9
    jsr  ScrollDown2                ; 86FB
    jsr  WaitNMI                    ; 86FE
    lda  zp_scroll_y                ; 8701
    clc                             ; 8703
    adc  #$02                       ; 8704
    sta  zp_scroll_y                ; 8706
    jsr  ScrollDown2                ; 8708
    jsr  WaitNMI                    ; 870B
    jsr  ScrollDown2                ; 870E
    lda  zp_scroll_y                ; 8711
    clc                             ; 8713
    adc  #$02                       ; 8714
    sta  zp_scroll_y                ; 8716
    cmp  #$F0                       ; 8718
    bne  @skip                      ; 871A
    jsr  ScreenIndexDown                    ; 871C
    lda  #$00                       ; 871F
    sta  zp_scroll_y                ; 8721
@skip:
    lda  #$FF                       ; 8723
    sta  zp_vram_queue_on           ; 8725
    lda  #$00                       ; 8727
    sta  $1F                        ; 8729
    rts                             ; 872B

ScrollUp2:
    lda  zp_cam_y_lo                ; 872C
    sec                             ; 872E
    sbc  #$02                       ; 872F
    sta  zp_cam_y_lo                ; 8731
    lda  zp_cam_y_hi                ; 8733
    sbc  #$00                       ; 8735
    sta  zp_cam_y_hi                ; 8737
    bpl  @skip                      ; 8739
    lda  zp_cam_y_lo                ; 873B
    clc                             ; 873D
    adc  #$00                       ; 873E
    sta  zp_cam_y_lo                ; 8740
    lda  zp_cam_y_hi                ; 8742
    adc  #$0F                       ; 8744
    sta  zp_cam_y_hi                ; 8746
@skip:
    lda  #$FF                       ; 8748
    sta  $7B                        ; 874A
    jsr  Far_Sub814A                ; 874C
    rts                             ; 874F

ScrollUp16:
    lda  #$FF                       ; 8750
    sta  $1F                        ; 8752
    lda  zp_scroll_y                ; 8754
    bne  @skip                      ; 8756
    lda  #$F0                       ; 8758
@skip:
    sec                             ; 875A
    sbc  #$02                       ; 875B
    sta  zp_scroll_y                ; 875D
    jsr  ScrollUp2                  ; 875F
    jsr  WaitNMI                    ; 8762
    lda  zp_scroll_y                ; 8765
    sec                             ; 8767
    sbc  #$02                       ; 8768
    sta  zp_scroll_y                ; 876A
    jsr  ScrollUp2                  ; 876C
    jsr  WaitNMI                    ; 876F
    lda  zp_scroll_y                ; 8772
    sec                             ; 8774
    sbc  #$02                       ; 8775
    sta  zp_scroll_y                ; 8777
    jsr  ScrollUp2                  ; 8779
    jsr  WaitNMI                    ; 877C
    lda  zp_scroll_y                ; 877F
    sec                             ; 8781
    sbc  #$02                       ; 8782
    sta  zp_scroll_y                ; 8784
    jsr  ScrollUp2                  ; 8786
    jsr  WaitNMI                    ; 8789
    lda  zp_scroll_y                ; 878C
    sec                             ; 878E
    sbc  #$02                       ; 878F
    sta  zp_scroll_y                ; 8791
    jsr  ScrollUp2                  ; 8793
    jsr  WaitNMI                    ; 8796
    lda  zp_scroll_y                ; 8799
    sec                             ; 879B
    sbc  #$02                       ; 879C
    sta  zp_scroll_y                ; 879E
    jsr  ScrollUp2                  ; 87A0
    jsr  WaitNMI                    ; 87A3
    lda  zp_scroll_y                ; 87A6
    sec                             ; 87A8
    sbc  #$02                       ; 87A9
    sta  zp_scroll_y                ; 87AB
    jsr  ScrollUp2                  ; 87AD
    jsr  WaitNMI                    ; 87B0
    lda  zp_scroll_y                ; 87B3
    sec                             ; 87B5
    sbc  #$02                       ; 87B6
    sta  zp_scroll_y                ; 87B8
    jsr  ScrollUp2                  ; 87BA
    lda  #$FF                       ; 87BD
    sta  zp_vram_queue_on           ; 87BF
    lda  #$00                       ; 87C1
    sta  $1F                        ; 87C3
    rts                             ; 87C5

StepVehicleCheck:
    lda  vehicle                    ; 87C6
    cmp  #$01                       ; 87C9
    beq  @done                      ; 87CB
    dec  encounter_steps            ; 87CD
@done:
    rts                             ; 87D0

TilePassable:
    sta  $5C                        ; 87D1
    asl  a                          ; 87D3
    asl  a                          ; 87D4
    adc  $5C                        ; 87D5
    adc  vehicle                    ; 87D7
    tax                             ; 87DA
    lda  PassableTable,x                    ; 87DB
    beq  @skip                      ; 87DE
    ldx  $5C                        ; 87E0
    lda  KindBehindBg,x                    ; 87E2
    sta  $0303                      ; 87E5
    sec                             ; 87E8
    rts                             ; 87E9

@skip:
    clc                             ; 87EA
    rts                             ; 87EB

; [5*kind + vehicle]: nonzero = the player may stand on that collision kind (copy of 00:PassableTable)
PassableTable:
    .byte $00,$00,$00,$00,$00                                   ; 87EC kind 0
    .byte $01,$01,$00,$01,$00                                   ; 87F1 kind 1
    .byte $01,$01,$00,$01,$00                                   ; 87F6 kind 2
    .byte $01,$01,$00,$00,$00                                   ; 87FB kind 3
    .byte $00,$00,$01,$00,$01                                   ; 8800 kind 4
    .byte $00,$00,$01,$01,$01                                   ; 8805 kind 5
    .byte $01,$01,$00,$01,$00                                   ; 880A kind 6
; by collision kind 0-6: actor byte 3 when standing there (copy of 00:KindBehindBg)
KindBehindBg:
    .byte $00,$00,$01,$02,$00,$00,$00                               ; 880F
ReadCollision:
    lda  zp_world_map               ; 8816
    beq  @skip                      ; 8818
    lda  #$3F                       ; 881A
    sta  $0131                      ; 881C
    lda  #$00                       ; 881F
    sta  $0139                      ; 8821
    jsr  $0130                      ; 8824
    sta  $5C                        ; 8827
    rts                             ; 8829

@skip:
    jsr  FarRead_02                 ; 882A
    sta  $5C                        ; 882D
    rts                             ; 882F

WrapMapY:
    lda  $09                        ; 8830
    sec                             ; 8832
    sbc  #$00                       ; 8833
    lda  $0A                        ; 8835
    sbc  #$0F                       ; 8837
    bcc  @done                      ; 8839
    lda  $09                        ; 883B
    sec                             ; 883D
    sbc  #$00                       ; 883E
    sta  $09                        ; 8840
    lda  $0A                        ; 8842
    sbc  #$0F                       ; 8844
    sta  $0A                        ; 8846
@done:
    rts                             ; 8848

ScreenIndexLeft:
    lda  zp_world_map               ; 8849
    bne  @skip                      ; 884B
    dec  zp_map_screen              ; 884D
    rts                             ; 884F

@skip:
    lda  zp_map_screen              ; 8850
    sec                             ; 8852
    sbc  #$01                       ; 8853
    and  #$0F                       ; 8855
    sta  $06                        ; 8857
    lda  zp_map_screen              ; 8859
    and  #$F0                       ; 885B
    ora  $06                        ; 885D
    sta  zp_map_screen              ; 885F
    rts                             ; 8861

ScreenIndexDown:
    lda  zp_world_map               ; 8862
    bne  @skip                      ; 8864
    lda  zp_map_screen              ; 8866
    clc                             ; 8868
    adc  $00                        ; 8869
    sta  zp_map_screen              ; 886B
    rts                             ; 886D

@skip:
    lda  zp_map_screen              ; 886E
    clc                             ; 8870
    adc  $00                        ; 8871
    and  #$F0                       ; 8873
    sta  $06                        ; 8875
    lda  zp_map_screen              ; 8877
    and  #$0F                       ; 8879
    ora  $06                        ; 887B
    sta  zp_map_screen              ; 887D
    rts                             ; 887F

ScreenIndexRight:
    lda  zp_world_map               ; 8880
    bne  @skip                      ; 8882
    inc  zp_map_screen              ; 8884
    rts                             ; 8886

@skip:
    lda  zp_map_screen              ; 8887
    clc                             ; 8889
    adc  #$01                       ; 888A
    and  #$0F                       ; 888C
    sta  $06                        ; 888E
    lda  zp_map_screen              ; 8890
    and  #$F0                       ; 8892
    ora  $06                        ; 8894
    sta  zp_map_screen              ; 8896
    rts                             ; 8898

BlockedByActorLeft:
    lda  #$01                       ; 8899
    sta  $5D                        ; 889B
    ldx  #$17                       ; 889D
    ldy  #$0A                       ; 889F
@loop:
    lda  $0300,y                    ; 88A1
    cmp  #$FF                       ; 88A4
    beq  @skip2                     ; 88A6
    lda  $0304,y                    ; 88A8
    clc                             ; 88AB
    adc  #$10                       ; 88AC
    and  #$F0                       ; 88AE
    sta  $57                        ; 88B0
    lda  $0305,y                    ; 88B2
    adc  #$00                       ; 88B5
    sta  $58                        ; 88B7
    jsr  PlayerXIs57                ; 88B9
    bcs  @skip                      ; 88BC
    lda  $0306,y                    ; 88BE
    and  #$F0                       ; 88C1
    sta  $57                        ; 88C3
    lda  $0307,y                    ; 88C5
    sta  $58                        ; 88C8
    jsr  PlayerYIs57                ; 88CA
    bcc  @skip3                     ; 88CD
@skip:
    inc  $5D                        ; 88CF
    tya                             ; 88D1
    clc                             ; 88D2
    adc  #$0A                       ; 88D3
    tay                             ; 88D5
    dex                             ; 88D6
    bne  @loop                      ; 88D7
@skip2:
    lda  #$00                       ; 88D9
    sta  $5D                        ; 88DB
    sec                             ; 88DD
    rts                             ; 88DE

@skip3:
    clc                             ; 88DF
    rts                             ; 88E0

BlockedByActorRight:
    lda  #$01                       ; 88E1
    sta  $5D                        ; 88E3
    ldx  #$17                       ; 88E5
    ldy  #$0A                       ; 88E7
@loop:
    lda  $0300,y                    ; 88E9
    cmp  #$FF                       ; 88EC
    beq  @skip2                     ; 88EE
    lda  $0304,y                    ; 88F0
    sec                             ; 88F3
    sbc  #$10                       ; 88F4
    and  #$F0                       ; 88F6
    sta  $57                        ; 88F8
    lda  $0305,y                    ; 88FA
    sbc  #$00                       ; 88FD
    sta  $58                        ; 88FF
    jsr  PlayerXIs57                ; 8901
    bcs  @skip                      ; 8904
    lda  $0306,y                    ; 8906
    and  #$F0                       ; 8909
    sta  $57                        ; 890B
    lda  $0307,y                    ; 890D
    sta  $58                        ; 8910
    jsr  PlayerYIs57                ; 8912
    bcc  @skip3                     ; 8915
@skip:
    inc  $5D                        ; 8917
    tya                             ; 8919
    clc                             ; 891A
    adc  #$0A                       ; 891B
    tay                             ; 891D
    dex                             ; 891E
    bne  @loop                      ; 891F
@skip2:
    lda  #$00                       ; 8921
    sta  $5D                        ; 8923
    sec                             ; 8925
    rts                             ; 8926

@skip3:
    clc                             ; 8927
    rts                             ; 8928

BlockedByActorUp:
    lda  #$01                       ; 8929
    sta  $5D                        ; 892B
    ldx  #$17                       ; 892D
    ldy  #$0A                       ; 892F
@loop:
    lda  $0300,y                    ; 8931
    cmp  #$FF                       ; 8934
    beq  @skip2                     ; 8936
    lda  $0304,y                    ; 8938
    and  #$F0                       ; 893B
    sta  $57                        ; 893D
    lda  $0305,y                    ; 893F
    sta  $58                        ; 8942
    jsr  PlayerXIs57                ; 8944
    bcs  @skip                      ; 8947
    lda  $0306,y                    ; 8949
    clc                             ; 894C
    adc  #$10                       ; 894D
    and  #$F0                       ; 894F
    sta  $57                        ; 8951
    lda  $0307,y                    ; 8953
    adc  #$00                       ; 8956
    sta  $58                        ; 8958
    jsr  PlayerYIs57                ; 895A
    bcc  @skip3                     ; 895D
@skip:
    inc  $5D                        ; 895F
    tya                             ; 8961
    clc                             ; 8962
    adc  #$0A                       ; 8963
    tay                             ; 8965
    dex                             ; 8966
    bne  @loop                      ; 8967
@skip2:
    lda  #$00                       ; 8969
    sta  $5D                        ; 896B
    sec                             ; 896D
    rts                             ; 896E

@skip3:
    clc                             ; 896F
    rts                             ; 8970

BlockedByActorDown:
    lda  #$01                       ; 8971
    sta  $5D                        ; 8973
    ldx  #$17                       ; 8975
    ldy  #$0A                       ; 8977
@loop:
    lda  $0300,y                    ; 8979
    cmp  #$FF                       ; 897C
    beq  @skip2                     ; 897E
    lda  $0304,y                    ; 8980
    and  #$F0                       ; 8983
    sta  $57                        ; 8985
    lda  $0305,y                    ; 8987
    sta  $58                        ; 898A
    jsr  PlayerXIs57                ; 898C
    bcs  @skip                      ; 898F
    lda  $0306,y                    ; 8991
    sec                             ; 8994
    sbc  #$10                       ; 8995
    and  #$F0                       ; 8997
    sta  $57                        ; 8999
    lda  $0307,y                    ; 899B
    sbc  #$00                       ; 899E
    sta  $58                        ; 89A0
    jsr  PlayerYIs57                ; 89A2
    bcc  @skip3                     ; 89A5
@skip:
    inc  $5D                        ; 89A7
    tya                             ; 89A9
    clc                             ; 89AA
    adc  #$0A                       ; 89AB
    tay                             ; 89AD
    dex                             ; 89AE
    bne  @loop                      ; 89AF
@skip2:
    lda  #$00                       ; 89B1
    sta  $5D                        ; 89B3
    sec                             ; 89B5
    rts                             ; 89B6

@skip3:
    clc                             ; 89B7
    rts                             ; 89B8

PlayerYIs57:
    lda  $0306                      ; 89B9
    clc                             ; 89BC
    adc  zp_cam_y_lo                ; 89BD
    php                             ; 89BF
    and  #$F0                       ; 89C0
    cmp  $57                        ; 89C2
    bne  @skip                      ; 89C4
    lda  zp_cam_y_hi                ; 89C6
    plp                             ; 89C8
    adc  #$00                       ; 89C9
    cmp  $58                        ; 89CB
    bne  @skip2                     ; 89CD
    clc                             ; 89CF
    rts                             ; 89D0

@skip:
    plp                             ; 89D1
@skip2:
    sec                             ; 89D2
    rts                             ; 89D3

PlayerXIs57:
    lda  $0304                      ; 89D4
    clc                             ; 89D7
    adc  zp_cam_x_lo                ; 89D8
    php                             ; 89DA
    and  #$F0                       ; 89DB
    cmp  $57                        ; 89DD
    bne  @skip                      ; 89DF
    lda  zp_cam_x_hi                ; 89E1
    plp                             ; 89E3
    adc  #$00                       ; 89E4
    cmp  $58                        ; 89E6
    bne  @skip2                     ; 89E8
    clc                             ; 89EA
    rts                             ; 89EB

@skip:
    plp                             ; 89EC
@skip2:
    sec                             ; 89ED
    rts                             ; 89EE

MoveTwoActors:
    sta  $57                        ; 89EF
    tya                             ; 89F1
    jsr  ActorOffset                ; 89F2
    sta  $58                        ; 89F5
    txa                             ; 89F7
    jsr  ActorOffset                ; 89F8
    sta  $59                        ; 89FB
    ldx  #$00                       ; 89FD
@loop:
    jsr  MoveActorsStep                    ; 89FF
    jsr  WaitNMI                    ; 8A02
    inx                             ; 8A05
    cpx  #$10                       ; 8A06
    bne  @loop                      ; 8A08
    rts                             ; 8A0A

MoveActorsStep:
    jsr  RequestAnim                    ; 8A0B
    lda  $57                        ; 8A0E
    and  #$01                       ; 8A10
    beq  @skip                      ; 8A12
    lda  $59                        ; 8A14
    clc                             ; 8A16
    adc  #$04                       ; 8A17
    tay                             ; 8A19
    lda  $0300,y                    ; 8A1A
    clc                             ; 8A1D
    adc  #$01                       ; 8A1E
    sta  $0300,y                    ; 8A20
@skip:
    jsr  RequestAnim                    ; 8A23
    lda  $57                        ; 8A26
    and  #$02                       ; 8A28
    beq  @skip2                     ; 8A2A
    lda  $59                        ; 8A2C
    clc                             ; 8A2E
    adc  #$04                       ; 8A2F
    tay                             ; 8A31
    lda  $0300,y                    ; 8A32
    sec                             ; 8A35
    sbc  #$01                       ; 8A36
    sta  $0300,y                    ; 8A38
@skip2:
    jsr  RequestAnim                    ; 8A3B
    lda  $57                        ; 8A3E
    and  #$04                       ; 8A40
    beq  @skip3                     ; 8A42
    lda  $59                        ; 8A44
    clc                             ; 8A46
    adc  #$06                       ; 8A47
    tay                             ; 8A49
    lda  $0300,y                    ; 8A4A
    clc                             ; 8A4D
    adc  #$01                       ; 8A4E
    sta  $0300,y                    ; 8A50
@skip3:
    jsr  RequestAnim                    ; 8A53
    lda  $57                        ; 8A56
    and  #$08                       ; 8A58
    beq  @skip4                     ; 8A5A
    lda  $59                        ; 8A5C
    clc                             ; 8A5E
    adc  #$06                       ; 8A5F
    tay                             ; 8A61
    lda  $0300,y                    ; 8A62
    sec                             ; 8A65
    sbc  #$01                       ; 8A66
    sta  $0300,y                    ; 8A68
@skip4:
    jsr  RequestAnim                    ; 8A6B
    lda  $57                        ; 8A6E
    and  #$10                       ; 8A70
    beq  @skip5                     ; 8A72
    lda  $58                        ; 8A74
    clc                             ; 8A76
    adc  #$04                       ; 8A77
    tay                             ; 8A79
    lda  $0300,y                    ; 8A7A
    clc                             ; 8A7D
    adc  #$01                       ; 8A7E
    sta  $0300,y                    ; 8A80
@skip5:
    jsr  RequestAnim                    ; 8A83
    lda  $57                        ; 8A86
    and  #$20                       ; 8A88
    beq  @skip6                     ; 8A8A
    lda  $58                        ; 8A8C
    clc                             ; 8A8E
    adc  #$04                       ; 8A8F
    tay                             ; 8A91
    lda  $0300,y                    ; 8A92
    sec                             ; 8A95
    sbc  #$01                       ; 8A96
    sta  $0300,y                    ; 8A98
@skip6:
    jsr  RequestAnim                    ; 8A9B
    lda  $57                        ; 8A9E
    and  #$40                       ; 8AA0
    beq  @skip7                     ; 8AA2
    lda  $58                        ; 8AA4
    clc                             ; 8AA6
    adc  #$06                       ; 8AA7
    tay                             ; 8AA9
    lda  $0300,y                    ; 8AAA
    clc                             ; 8AAD
    adc  #$01                       ; 8AAE
    sta  $0300,y                    ; 8AB0
@skip7:
    jsr  RequestAnim                    ; 8AB3
    lda  $57                        ; 8AB6
    and  #$80                       ; 8AB8
    beq  @done                      ; 8ABA
    lda  $58                        ; 8ABC
    clc                             ; 8ABE
    adc  #$06                       ; 8ABF
    tay                             ; 8AC1
    lda  $0300,y                    ; 8AC2
    sec                             ; 8AC5
    sbc  #$01                       ; 8AC6
    sta  $0300,y                    ; 8AC8
@done:
    rts                             ; 8ACB

; dead code: nothing jumps or calls here (same bytes as 00:E4E3)
Dead_8ACC:
    lda  $5B                        ; 8ACC
    beq  @done2                     ; 8ACE
    lda  $5B                        ; 8AD0
    sta  zp_joy                     ; 8AD2
    lda  #$00                       ; 8AD4
    sta  $5B                        ; 8AD6
@done2:
    rts                             ; 8AD8

; dead code: nothing jumps or calls here (same bytes as 00:E4F0)
Dead_8AD9:
    lda  $060B                      ; 8AD9
    beq  @skip11                    ; 8ADC
    and  #$08                       ; 8ADE
    beq  @skip8                     ; 8AE0
    lda  zp_joy                     ; 8AE2
    and  #$08                       ; 8AE4
    beq  @skip8                     ; 8AE6
    lda  #$04                       ; 8AE8
    sta  zp_joy                     ; 8AEA
    jmp  @skip11                    ; 8AEC

@skip8:
    lda  $060B                      ; 8AEF
    and  #$04                       ; 8AF2
    beq  @skip9                     ; 8AF4
    lda  zp_joy                     ; 8AF6
    and  #$04                       ; 8AF8
    beq  @skip9                     ; 8AFA
    lda  #$08                       ; 8AFC
    sta  zp_joy                     ; 8AFE
    jmp  @skip11                    ; 8B00

@skip9:
    lda  $060B                      ; 8B03
    and  #$02                       ; 8B06
    beq  @skip10                    ; 8B08
    lda  zp_joy                     ; 8B0A
    and  #$02                       ; 8B0C
    beq  @skip10                    ; 8B0E
    lda  #$01                       ; 8B10
    sta  zp_joy                     ; 8B12
    jmp  @skip11                    ; 8B14

@skip10:
    lda  $060B                      ; 8B17
    and  #$01                       ; 8B1A
    beq  @skip11                    ; 8B1C
    lda  zp_joy                     ; 8B1E
    and  #$01                       ; 8B20
    beq  @skip11                    ; 8B22
    lda  #$02                       ; 8B24
    sta  zp_joy                     ; 8B26
@skip11:
    lda  #$00                       ; 8B28
    sta  $060B                      ; 8B2A
    rts                             ; 8B2D

; dead code: nothing calls or jumps here
RandCopy:
    txa                             ; 8B2E
    pha                             ; 8B2F
    lda  zp_math_a_lo               ; 8B30
    pha                             ; 8B32
    lda  zp_math_a_hi               ; 8B33
    pha                             ; 8B35
    lda  zp_rng_lo                  ; 8B36
    sta  zp_math_a_lo               ; 8B38
    lda  zp_rng_hi                  ; 8B3A
    sta  zp_math_a_hi               ; 8B3C
    lda  #$83                       ; 8B3E
    sta  zp_math_b_lo               ; 8B40
    lda  #$03                       ; 8B42
    sta  zp_math_b_hi               ; 8B44
    jsr  Mul16SignedCopy                      ; 8B46
    lda  #$7F                       ; 8B49
    and  zp_math_a_hi               ; 8B4B
    sta  zp_math_a_hi               ; 8B4D
    sta  zp_rng_hi                  ; 8B4F
    lda  zp_math_a_lo               ; 8B51
    sta  zp_rng_lo                  ; 8B53
    pla                             ; 8B55
    sta  zp_math_b_hi               ; 8B56
    pla                             ; 8B58
    sta  zp_math_b_lo               ; 8B59
    jsr  Mul16SignedCopy                      ; 8B5B
    asl  zp_math_a_hi               ; 8B5E
    rol  zp_prod_2                  ; 8B60
    rol  zp_prod_3                  ; 8B62
    lda  zp_prod_2                  ; 8B64
    sta  zp_math_a_lo               ; 8B66
    lda  zp_prod_3                  ; 8B68
    sta  zp_math_a_hi               ; 8B6A
    pla                             ; 8B6C
    tax                             ; 8B6D
    rts                             ; 8B6E

MoveActorsStep_Sub:
    lda  #$00                       ; 8B6F
    ldx  #$04                       ; 8B71
@loop:
    sta  zp_rng_hi,x                ; 8B73
    dex                             ; 8B75
    bne  @loop                      ; 8B76
    rts                             ; 8B78

; dead code: nothing calls or jumps here
Mul16SignedCopy:
    jsr  MoveActorsStep_Sub                      ; 8B79
    jsr  MoveActorsStep_Sub3                      ; 8B7C
    pha                             ; 8B7F
    ldx  #$10                       ; 8B80
    clc                             ; 8B82
MoveActorsStep_Loop:
    ror  zp_math_a_hi               ; 8B83
    ror  zp_math_a_lo               ; 8B85
    bcc  MoveActorsStep_Skip                      ; 8B87
    clc                             ; 8B89
    lda  zp_prod_2                  ; 8B8A
    adc  zp_math_b_lo               ; 8B8C
    sta  zp_prod_2                  ; 8B8E
    lda  zp_prod_3                  ; 8B90
    adc  zp_math_b_hi               ; 8B92
    sta  zp_prod_3                  ; 8B94
MoveActorsStep_Skip:
    ror  zp_prod_3                  ; 8B96
    ror  zp_prod_2                  ; 8B98
    ror  zp_prod_1                  ; 8B9A
    ror  zp_prod_0                  ; 8B9C
    dex                             ; 8B9E
    bne  MoveActorsStep_Loop                      ; 8B9F
    lda  zp_prod_0                  ; 8BA1
    sta  zp_math_a_lo               ; 8BA3
    lda  zp_prod_1                  ; 8BA5
    sta  zp_math_a_hi               ; 8BA7
    pla                             ; 8BA9
    beq  MoveActorsStep_Done                      ; 8BAA
    jmp  MoveActorsStep_Sub4                      ; 8BAC

MoveActorsStep_Done:
    rts                             ; 8BAF

MoveActorsStep_Sub3:
    lda  #$00                       ; 8BB0
    sta  zp_prod_0                  ; 8BB2
    lda  zp_math_a_hi               ; 8BB4
    bpl  MoveActorsStep_Skip2                      ; 8BB6
    jsr  MoveActorsStep_Sub4                      ; 8BB8
    lda  #$FF                       ; 8BBB
    sta  zp_prod_0                  ; 8BBD
MoveActorsStep_Skip2:
    lda  zp_math_b_hi               ; 8BBF
    bpl  MoveActorsStep_Skip3                      ; 8BC1
    jsr  MoveActorsStep_Sub5                      ; 8BC3
    lda  #$FF                       ; 8BC6
    sec                             ; 8BC8
    sbc  zp_prod_0                  ; 8BC9
    sta  zp_prod_0                  ; 8BCB
MoveActorsStep_Skip3:
    lda  zp_prod_0                  ; 8BCD
    rts                             ; 8BCF

MoveActorsStep_Sub4:
    sec                             ; 8BD0
    lda  #$00                       ; 8BD1
    sbc  zp_math_a_lo               ; 8BD3
    sta  zp_math_a_lo               ; 8BD5
    lda  #$00                       ; 8BD7
    sbc  zp_math_a_hi               ; 8BD9
    sta  zp_math_a_hi               ; 8BDB
    rts                             ; 8BDD

MoveActorsStep_Sub5:
    sec                             ; 8BDE
    lda  #$00                       ; 8BDF
    sbc  zp_math_b_lo               ; 8BE1
    sta  zp_math_b_lo               ; 8BE3
    lda  #$00                       ; 8BE5
    sbc  zp_math_b_hi               ; 8BE7
    sta  zp_math_b_hi               ; 8BE9
    rts                             ; 8BEB

RunScript:
    cmp  #$80                       ; 8BEC
    bcs  @skip                      ; 8BEE
    asl  a                          ; 8BF0
    tay                             ; 8BF1
    lda  ScriptTableA,y             ; 8BF2
    sta  zp_script_lo               ; 8BF5
    iny                             ; 8BF7
    lda  ScriptTableA,y             ; 8BF8
    sta  $A8                        ; 8BFB
    lda  #$00                       ; 8BFD
    jmp  ScriptAdvance              ; 8BFF

@skip:
    sec                             ; 8C02
    sbc  #$80                       ; 8C03
    asl  a                          ; 8C05
    tay                             ; 8C06
    lda  ScriptTableB,y             ; 8C07
    sta  zp_script_lo               ; 8C0A
    iny                             ; 8C0C
    lda  ScriptTableB,y             ; 8C0D
    sta  $A8                        ; 8C10
    lda  #$00                       ; 8C12
    jmp  ScriptAdvance              ; 8C14

RunEvent:
    asl  a                          ; 8C17
    tay                             ; 8C18
    lda  EventTable,y               ; 8C19
    sta  zp_script_lo               ; 8C1C
    iny                             ; 8C1E
    lda  EventTable,y               ; 8C1F
    sta  $A8                        ; 8C22
    lda  #$00                       ; 8C24
    jmp  ScriptAdvance              ; 8C26

ScriptAdvance:
    clc                             ; 8C29
    adc  zp_script_lo               ; 8C2A
    sta  zp_script_lo               ; 8C2C
    lda  $A8                        ; 8C2E
    adc  #$00                       ; 8C30
    sta  $A8                        ; 8C32
    ldy  #$00                       ; 8C34
    lda  (zp_script_lo),y           ; 8C36
    cmp  #$FF                       ; 8C38
    bne  ScrOp00_Tail                      ; 8C3A
ScrOp00:
    rts                             ; 8C3C

ScrOp00_Loop:
    lda  zp_script_lo               ; 8C3D
    pha                             ; 8C3F
    lda  $A8                        ; 8C40
    pha                             ; 8C42
    ldy  #$01                       ; 8C43
    lda  (zp_script_lo),y           ; 8C45
    jsr  RunScript                  ; 8C47
    pla                             ; 8C4A
    sta  $A8                        ; 8C4B
    pla                             ; 8C4D
    sta  zp_script_lo               ; 8C4E
    lda  #$02                       ; 8C50
    jmp  ScriptAdvance              ; 8C52

ScrOp00_Tail:
    cmp  #$FE                       ; 8C55
    beq  ScrOp00_Loop                      ; 8C57
    asl  a                          ; 8C59
    tax                             ; 8C5A
    lda  ScriptOpTable_b02,x        ; 8C5B
    sta  $02                        ; 8C5E
    inx                             ; 8C60
    lda  ScriptOpTable_b02,x        ; 8C61
    sta  $03                        ; 8C64
    jmp  ($02)                      ; 8C66

ScriptOpTable_b02:
    .word ScrOp00, ScrOp01_PosTrigger, ScrOp02_RequireSet, ScrOp03_RequireClear; 8C69
    .word ScrOp04_MsgList, ScrOp05_TakeDoor, ScrOp06_SetFlag, ScrOp07_ClearFlag; 8C71
    .word ScrOp08, ScrOp09_PlaceActor, ScrOp0A_HideActors, ScrOp0B_Wait; 8C79
    .word ScrOp0C_Move, ScrOp0D_RequireAButton, ScrOp0E, ScrOp0F    ; 8C81
    .word ScrOp10_RequireFacing, ScrOp11_FadeOut, ScrOp12_FadeIn, ScrOp13_Battle; 8C89
    .word ScrOp14_WalkAsPlayer, ScrOp15, ScrOp16, ScrOp17                        ; 8C91
    .word ScrOp18, ScrOp19, ScrOp1A_YesnoContinue, ScrOp1B_GiveKeyItem; 8C99
    .word ScrOp1C_PartyAdd, ScrOp1D, ScrOp1E_UseKeyItemHere, ScrOp1F_PartyRemove; 8CA1
    .word ScrOp20, ScrOp21_GiveGil, ScrOp22, ScrOp23_YesnoGoto      ; 8CA9
    .word ScrOp24_TakeGil, ScrOp25_RequireItem, ScrOp26, ScrOp27_WalkToCell    ; 8CB1
    .word ScrOp28_MsgOnce, ScrOp29_MsgRange, ScrOp2A, ScrOp2B       ; 8CB9
    .word ScrOp2C_RequireCounter, ScrOp2D_IncCounter, ScrOp2E_DecCounter, ScrOp2F; 8CC1
    .word ScrOp30, ScrOp31, ScrOp32, ScrOp33_IfClearRun             ; 8CC9
    .word ScrOp34, ScrOp35, ScrOp35, ScrOp37_SetVehicle             ; 8CD1
    .word ScrOp38_RequireVehicle, ScrOp39_ParkVehicle, ScrOp3A, ScrOp3B_Reset; 8CD9
    .word ScrOp3C, ScrOp3D, ScrOp3E, ScrOp3F                        ; 8CE1
ScrOp01_PosTrigger:
    ldy  #$01                       ; 8CE9
    lda  (zp_script_lo),y           ; 8CEB
    sta  zp_num_hi                  ; 8CED
    and  #$0F                       ; 8CEF
    sta  $A2                        ; 8CF1
    iny                             ; 8CF3
    lda  (zp_script_lo),y           ; 8CF4
    sta  $9F                        ; 8CF6
    iny                             ; 8CF8
    lda  (zp_script_lo),y           ; 8CF9
    sta  $9E                        ; 8CFB
    iny                             ; 8CFD
    lda  (zp_script_lo),y           ; 8CFE
    sta  $A1                        ; 8D00
    iny                             ; 8D02
    lda  (zp_script_lo),y           ; 8D03
    sta  $A0                        ; 8D05
    iny                             ; 8D07
    lda  (zp_script_lo),y           ; 8D08
    sta  zp_num_lo                  ; 8D0A
    lda  $A2                        ; 8D0C
    cmp  #$0F                       ; 8D0E
    beq  @skip                      ; 8D10
    ldy  $0301                      ; 8D12
    lda  FacingFromPose,y                    ; 8D15
    cmp  $A2                        ; 8D18
    bne  @skip4                     ; 8D1A
@skip:
    lda  $9F                        ; 8D1C
    cmp  #$FF                       ; 8D1E
    beq  @skip2                     ; 8D20
    lda  zp_num_lo                  ; 8D22
    lsr  a                          ; 8D24
    lsr  a                          ; 8D25
    lsr  a                          ; 8D26
    lsr  a                          ; 8D27
    sta  $9C                        ; 8D28
@loop:
    jsr  PlayerXIs9E                ; 8D2A
    bcs  @skip2                     ; 8D2D
    lda  $9C                        ; 8D2F
    beq  @skip4                     ; 8D31
    lda  $9E                        ; 8D33
    clc                             ; 8D35
    adc  #$10                       ; 8D36
    sta  $9E                        ; 8D38
    lda  $9F                        ; 8D3A
    adc  #$00                       ; 8D3C
    sta  $9F                        ; 8D3E
    dec  $9C                        ; 8D40
    jmp  @loop                      ; 8D42

@skip2:
    lda  $A1                        ; 8D45
    cmp  #$FF                       ; 8D47
    beq  @skip3                     ; 8D49
    lda  zp_num_lo                  ; 8D4B
    and  #$0F                       ; 8D4D
    sta  $9C                        ; 8D4F
@loop2:
    jsr  PlayerYIsA0                ; 8D51
    bcs  @skip3                     ; 8D54
    lda  $9C                        ; 8D56
    beq  @skip4                     ; 8D58
    lda  $A0                        ; 8D5A
    clc                             ; 8D5C
    adc  #$10                       ; 8D5D
    sta  $A0                        ; 8D5F
    lda  $A1                        ; 8D61
    adc  #$00                       ; 8D63
    sta  $A1                        ; 8D65
    dec  $9C                        ; 8D67
    jmp  @loop2                     ; 8D69

@skip3:
    jsr  StopActorAnim              ; 8D6C
    jsr  WaitNMI                    ; 8D6F
    jsr  PlayerFacing               ; 8D72
    lda  #$07                       ; 8D75
    jmp  ScriptAdvance              ; 8D77

@skip4:
    lda  zp_num_hi                  ; 8D7A
    and  #$F0                       ; 8D7C
    beq  @done                      ; 8D7E
    lda  #$00                       ; 8D80
    sta  $BE                        ; 8D82
@done:
    rts                             ; 8D84

ScrOp02_RequireSet:
    ldy  #$01                       ; 8D85
    lda  (zp_script_lo),y           ; 8D87
    jsr  TestFlag                   ; 8D89
    bcc  @done                      ; 8D8C
    lda  #$02                       ; 8D8E
    jmp  ScriptAdvance              ; 8D90

@done:
    rts                             ; 8D93

ScrOp03_RequireClear:
    ldy  #$01                       ; 8D94
    lda  (zp_script_lo),y           ; 8D96
    jsr  TestFlag                   ; 8D98
    bcs  @done                      ; 8D9B
    lda  #$02                       ; 8D9D
    jmp  ScriptAdvance              ; 8D9F

@done:
    rts                             ; 8DA2

ScrOp04_MsgList:
    ldy  #$01                       ; 8DA3
    lda  (zp_script_lo),y           ; 8DA5
    sta  zp_dialogue_set            ; 8DA7
    iny                             ; 8DA9
@loop:
    lda  (zp_script_lo),y           ; 8DAA
    cmp  #$FF                       ; 8DAC
    beq  @skip                      ; 8DAE
    sta  $8D                        ; 8DB0
    tya                             ; 8DB2
    pha                             ; 8DB3
    jsr  StopActorAnim              ; 8DB4
    jsr  WaitNMI                    ; 8DB7
    jsr  PlayerFacing               ; 8DBA
    lda  $8D                        ; 8DBD
    jsr  FarDrawMessage             ; 8DBF
    pla                             ; 8DC2
    tay                             ; 8DC3
    iny                             ; 8DC4
    jmp  @loop                      ; 8DC5

@skip:
    iny                             ; 8DC8
    tya                             ; 8DC9
    jmp  ScriptAdvance              ; 8DCA

ScrOp05_TakeDoor:
    ldy  #$01                       ; 8DCD
    lda  (zp_script_lo),y           ; 8DCF
    jsr  Far_LoadMapObjects                    ; 8DD1
    lda  #$01                       ; 8DD4
    jmp  ScriptAdvance              ; 8DD6

ScrOp06_SetFlag:
    ldy  #$01                       ; 8DD9
    lda  (zp_script_lo),y           ; 8DDB
    jsr  SetStoryFlag                    ; 8DDD
    lda  #$02                       ; 8DE0
    jmp  ScriptAdvance              ; 8DE2

ScrOp07_ClearFlag:
    ldy  #$01                       ; 8DE5
    lda  (zp_script_lo),y           ; 8DE7
    jsr  ClearStoryFlag                    ; 8DE9
    lda  #$02                       ; 8DEC
    jmp  ScriptAdvance              ; 8DEE

ScrOp08:
    jsr  StopActorAnim              ; 8DF1
    jsr  WaitNMI                    ; 8DF4
    ldy  #$01                       ; 8DF7
    lda  (zp_script_lo),y           ; 8DF9
    sta  $8D                        ; 8DFB
    iny                             ; 8DFD
    lda  (zp_script_lo),y           ; 8DFE
    sta  zp_num_lo                  ; 8E00
    iny                             ; 8E02
    lda  (zp_script_lo),y           ; 8E03
    sta  zp_num_mid                 ; 8E05
    lda  zp_num_lo                  ; 8E07
    cmp  #$80                       ; 8E09
    beq  @skip                      ; 8E0B
    cmp  #$40                       ; 8E0D
    beq  @skip2                     ; 8E0F
    cmp  #$20                       ; 8E11
    beq  @skip3                     ; 8E13
    cmp  #$10                       ; 8E15
    beq  @skip4                     ; 8E17
    rts                             ; 8E19

@skip:
    lda  $8D                        ; 8E1A
    jsr  ActorFaceUp                    ; 8E1C
    jsr  WaitNMI                    ; 8E1F
    jmp  @skip5                     ; 8E22

@skip2:
    lda  $8D                        ; 8E25
    jsr  ActorFaceDown                    ; 8E27
    jsr  WaitNMI                    ; 8E2A
    jmp  @skip5                     ; 8E2D

@skip3:
    lda  $8D                        ; 8E30
    jsr  ActorFaceLeft                    ; 8E32
    jsr  WaitNMI                    ; 8E35
    jmp  @skip5                     ; 8E38

@skip4:
    lda  $8D                        ; 8E3B
    jsr  ActorFaceRight                    ; 8E3D
    jsr  WaitNMI                    ; 8E40
    jmp  @skip5                     ; 8E43

@skip5:
    lda  zp_num_mid                 ; 8E46
    beq  @skip7                     ; 8E48
    lda  $8D                        ; 8E4A
    cmp  #$00                       ; 8E4C
    beq  @skip6                     ; 8E4E
    jsr  ActorToScreen              ; 8E50
@skip6:
    jsr  ActorBehindAhead                    ; 8E53
    ldx  $8D                        ; 8E56
    lda  zp_num_lo                  ; 8E58
    jsr  MoveActorDir                    ; 8E5A
    dec  zp_num_mid                 ; 8E5D
    bne  @skip6                     ; 8E5F
    lda  $8D                        ; 8E61
    cmp  #$00                       ; 8E63
    beq  @skip7                     ; 8E65
    jsr  ActorToMap                 ; 8E67
@skip7:
    lda  #$04                       ; 8E6A
    jmp  ScriptAdvance              ; 8E6C

ScrOp09_PlaceActor:
    ldy  #$01                       ; 8E6F
    lda  (zp_script_lo),y           ; 8E71
    asl  a                          ; 8E73
    sta  $8D                        ; 8E74
    asl  a                          ; 8E76
    asl  a                          ; 8E77
    clc                             ; 8E78
    adc  $8D                        ; 8E79
    tax                             ; 8E7B
    inx                             ; 8E7C
    iny                             ; 8E7D
    lda  (zp_script_lo),y           ; 8E7E
    sta  $0300,x                    ; 8E80
    inx                             ; 8E83
    inx                             ; 8E84
    inx                             ; 8E85
    inx                             ; 8E86
    iny                             ; 8E87
    lda  (zp_script_lo),y           ; 8E88
    cmp  #$FF                       ; 8E8A
    beq  @skip                      ; 8E8C
    sta  $0300,x                    ; 8E8E
    dex                             ; 8E91
    iny                             ; 8E92
    lda  (zp_script_lo),y           ; 8E93
    sta  $0300,x                    ; 8E95
    inx                             ; 8E98
    inx                             ; 8E99
    inx                             ; 8E9A
    iny                             ; 8E9B
    lda  (zp_script_lo),y           ; 8E9C
    sta  $0300,x                    ; 8E9E
    dex                             ; 8EA1
    iny                             ; 8EA2
    lda  (zp_script_lo),y           ; 8EA3
    sta  $0300,x                    ; 8EA5
@loop:
    lda  #$07                       ; 8EA8
    jmp  ScriptAdvance              ; 8EAA

@skip:
    dex                             ; 8EAD
    lda  $0304                      ; 8EAE
    clc                             ; 8EB1
    adc  zp_cam_x_lo                ; 8EB2
    sta  $0300,x                    ; 8EB4
    inx                             ; 8EB7
    lda  $0305                      ; 8EB8
    adc  zp_cam_x_hi                ; 8EBB
    sta  $0300,x                    ; 8EBD
    inx                             ; 8EC0
    lda  $0306                      ; 8EC1
    clc                             ; 8EC4
    adc  zp_cam_y_lo                ; 8EC5
    sta  $0300,x                    ; 8EC7
    inx                             ; 8ECA
    lda  $0307                      ; 8ECB
    adc  zp_cam_y_hi                ; 8ECE
    sta  $0300,x                    ; 8ED0
    jmp  @loop                      ; 8ED3

ScrOp0A_HideActors:
    ldy  #$01                       ; 8ED6
@loop:
    lda  (zp_script_lo),y           ; 8ED8
    cmp  #$FF                       ; 8EDA
    beq  @skip2                     ; 8EDC
    cmp  #$00                       ; 8EDE
    bne  @skip                      ; 8EE0
    tya                             ; 8EE2
    pha                             ; 8EE3
    lda  #$00                       ; 8EE4
    jsr  ActorToMap                 ; 8EE6
    pla                             ; 8EE9
    tay                             ; 8EEA
    lda  #$00                       ; 8EEB
@skip:
    asl  a                          ; 8EED
    sta  $8D                        ; 8EEE
    asl  a                          ; 8EF0
    asl  a                          ; 8EF1
    clc                             ; 8EF2
    adc  $8D                        ; 8EF3
    tax                             ; 8EF5
    inx                             ; 8EF6
    inx                             ; 8EF7
    inx                             ; 8EF8
    inx                             ; 8EF9
    inx                             ; 8EFA
    lda  $0300,x                    ; 8EFB
    ora  #$80                       ; 8EFE
    sta  $0300,x                    ; 8F00
    iny                             ; 8F03
    jmp  @loop                      ; 8F04

@skip2:
    iny                             ; 8F07
    tya                             ; 8F08
    jmp  ScriptAdvance              ; 8F09

ScrOp0B_Wait:
    ldy  #$01                       ; 8F0C
    lda  (zp_script_lo),y           ; 8F0E
    tay                             ; 8F10
@loop:
    jsr  WaitNMI                    ; 8F11
    dey                             ; 8F14
    bne  @loop                      ; 8F15
    lda  #$02                       ; 8F17
    jmp  ScriptAdvance              ; 8F19

ScrOp0B_Wait_Tail:
    jmp  ScrOp0C_Move_Tail                      ; 8F1C

ScrOp0C_Move:
    jsr  WaitNMI                    ; 8F1F
    ldy  #$02                       ; 8F22
    lda  (zp_script_lo),y           ; 8F24
    beq  ScrOp0C_Move_Loop                      ; 8F26
    sta  $8D                        ; 8F28
    ldy  #$01                       ; 8F2A
    lda  (zp_script_lo),y           ; 8F2C
    cmp  #$80                       ; 8F2E
    beq  ScrOp0C_Move_Loop2                      ; 8F30
    cmp  #$40                       ; 8F32
    beq  ScrOp0C_Move_Loop3                      ; 8F34
    cmp  #$20                       ; 8F36
    beq  ScrOp0C_Move_Loop4                      ; 8F38
    cmp  #$10                       ; 8F3A
    beq  ScrOp0B_Wait_Tail                      ; 8F3C
ScrOp0C_Move_Loop:
    jsr  PlayerFacing               ; 8F3E
    lda  #$03                       ; 8F41
    jmp  ScriptAdvance              ; 8F43

ScrOp0C_Move_Loop2:
    jsr  AtTopEdge                    ; 8F46
    bcs  @skip                      ; 8F49
    jsr  Far_SubD13A                ; 8F4B
    jsr  ScrollUp16                    ; 8F4E
    jsr  WaitNMI                    ; 8F51
    dec  $8D                        ; 8F54
    bne  ScrOp0C_Move_Loop2                      ; 8F56
@skip:
    jmp  ScrOp0C_Move_Loop                      ; 8F58

ScrOp0C_Move_Loop3:
    jsr  AtBottomEdge                    ; 8F5B
    bcs  @skip                      ; 8F5E
    jsr  Far_SubCD97                ; 8F60
    jsr  ScrollDown16                    ; 8F63
    jsr  WaitNMI                    ; 8F66
    dec  $8D                        ; 8F69
    bne  ScrOp0C_Move_Loop3                      ; 8F6B
@skip:
    jmp  ScrOp0C_Move_Loop                      ; 8F6D

ScrOp0C_Move_Loop4:
    jsr  AtLeftEdge                    ; 8F70
    bcs  @skip                      ; 8F73
    jsr  Far_SubC8E3                ; 8F75
    jsr  ScrollLeft16                    ; 8F78
    jsr  WaitNMI                    ; 8F7B
    dec  $8D                        ; 8F7E
    bne  ScrOp0C_Move_Loop4                      ; 8F80
@skip:
    jmp  ScrOp0C_Move_Loop                      ; 8F82

ScrOp0C_Move_Tail:
    jsr  AtRightEdge                    ; 8F85
    bcs  @skip                      ; 8F88
    jsr  Far_SubC689                ; 8F8A
    jsr  ScrollRight16                    ; 8F8D
    jsr  WaitNMI                    ; 8F90
    dec  $8D                        ; 8F93
    bne  ScrOp0C_Move_Tail                      ; 8F95
@skip:
    jmp  ScrOp0C_Move_Loop                      ; 8F97

ScrOp0D_RequireAButton:
    lda  $55                        ; 8F9A
    beq  @done                      ; 8F9C
    lda  #$01                       ; 8F9E
    jmp  ScriptAdvance              ; 8FA0

@done:
    rts                             ; 8FA3

ScrOp10_RequireFacing:
    ldy  #$01                       ; 8FA4
    lda  (zp_script_lo),y           ; 8FA6
    jsr  FacingActorTest            ; 8FA8
    bcc  @done                      ; 8FAB
    lda  #$02                       ; 8FAD
    jmp  ScriptAdvance              ; 8FAF

@done:
    rts                             ; 8FB2

FacingActorTest:
    beq  @skip                      ; 8FB3
    pha                             ; 8FB5
    asl  a                          ; 8FB6
    sta  $8D                        ; 8FB7
    asl  a                          ; 8FB9
    asl  a                          ; 8FBA
    clc                             ; 8FBB
    adc  $8D                        ; 8FBC
    tax                             ; 8FBE
    inx                             ; 8FBF
    inx                             ; 8FC0
    inx                             ; 8FC1
    inx                             ; 8FC2
    lda  $0300,x                    ; 8FC3
    sta  $9E                        ; 8FC6
    inx                             ; 8FC8
    lda  $0300,x                    ; 8FC9
    sta  $9F                        ; 8FCC
    inx                             ; 8FCE
    lda  $0300,x                    ; 8FCF
    sta  $A0                        ; 8FD2
    inx                             ; 8FD4
    lda  $0300,x                    ; 8FD5
    sta  $A1                        ; 8FD8
    pla                             ; 8FDA
    jsr  FacingOffsetTest           ; 8FDB
    bcc  @skip                      ; 8FDE
    sec                             ; 8FE0
    rts                             ; 8FE1

@skip:
    clc                             ; 8FE2
    rts                             ; 8FE3

FacingOffsetTest:
    sta  zp_num_lo                  ; 8FE4
    ldy  $0301                      ; 8FE6
    lda  FacingFromPose,y                    ; 8FE9
    cmp  #$02                       ; 8FEC
    beq  @skip3                     ; 8FEE
    cmp  #$05                       ; 8FF0
    beq  @skip                      ; 8FF2
    cmp  #$08                       ; 8FF4
    beq  @skip2                     ; 8FF6
    cmp  #$0B                       ; 8FF8
    beq  @skip4                     ; 8FFA
@loop:
    clc                             ; 8FFC
    rts                             ; 8FFD

@skip:
    lda  $A0                        ; 8FFE
    sec                             ; 9000
    sbc  #$10                       ; 9001
    sta  $A0                        ; 9003
    lda  $A1                        ; 9005
    sbc  #$00                       ; 9007
    sta  $A1                        ; 9009
    jsr  PlayerAt9E                 ; 900B
    bcc  @loop                      ; 900E
    lda  zp_num_lo                  ; 9010
    jsr  ActorFaceUp                    ; 9012
    sec                             ; 9015
    rts                             ; 9016

@skip2:
    lda  $A0                        ; 9017
    clc                             ; 9019
    adc  #$10                       ; 901A
    sta  $A0                        ; 901C
    lda  $A1                        ; 901E
    adc  #$00                       ; 9020
    sta  $A1                        ; 9022
    jsr  PlayerAt9E                 ; 9024
    bcc  @loop                      ; 9027
    lda  zp_num_lo                  ; 9029
    jsr  ActorFaceDown                    ; 902B
    sec                             ; 902E
    rts                             ; 902F

@skip3:
    lda  $9E                        ; 9030
    sec                             ; 9032
    sbc  #$10                       ; 9033
    sta  $9E                        ; 9035
    lda  $9F                        ; 9037
    sbc  #$00                       ; 9039
    sta  $9F                        ; 903B
    jsr  PlayerAt9E                 ; 903D
    bcc  @loop                      ; 9040
    lda  zp_num_lo                  ; 9042
    jsr  ActorFaceLeft                    ; 9044
    sec                             ; 9047
    rts                             ; 9048

@skip4:
    lda  $9E                        ; 9049
    clc                             ; 904B
    adc  #$10                       ; 904C
    sta  $9E                        ; 904E
    lda  $9F                        ; 9050
    adc  #$00                       ; 9052
    sta  $9F                        ; 9054
    jsr  PlayerAt9E                 ; 9056
    bcc  @loop                      ; 9059
    lda  zp_num_lo                  ; 905B
    jsr  ActorFaceRight                    ; 905D
    sec                             ; 9060
    rts                             ; 9061

PlayerAt9E:
    jsr  PlayerXIs9E                ; 9062
    bcc  @skip                      ; 9065
    jsr  PlayerYIsA0                ; 9067
    bcc  @skip                      ; 906A
    sec                             ; 906C
    rts                             ; 906D

@skip:
    clc                             ; 906E
    rts                             ; 906F

ScrOp11_FadeOut:
    lda  zp_scroll_x                ; 9070
    sta  $1D                        ; 9072
    lda  zp_scroll_y                ; 9074
    sta  $1E                        ; 9076
    lda  zp_ppuctrl                 ; 9078
    sta  $1C                        ; 907A
    jsr  FadeOut                    ; 907C
    lda  #$01                       ; 907F
    jmp  ScriptAdvance              ; 9081

ScrOp11_FadeOut_Tail:
    jsr  RestoreFieldScreen                    ; 9084
    lda  #$01                       ; 9087
    jmp  ScriptAdvance              ; 9089

ScrOp0E:
    ldy  #$01                       ; 908C
    lda  (zp_script_lo),y           ; 908E
    pha                             ; 9090
    jsr  ActorToScreen              ; 9091
    pla                             ; 9094
    pha                             ; 9095
    jsr  StopActorAnim              ; 9096
    jsr  WaitNMI                    ; 9099
    pla                             ; 909C
    jsr  PlayerFacing               ; 909D
    lda  #$02                       ; 90A0
    jmp  ScriptAdvance              ; 90A2

ScrOp0F:
    ldy  #$01                       ; 90A5
    lda  (zp_script_lo),y           ; 90A7
    jsr  ActorToMap                 ; 90A9
    lda  #$02                       ; 90AC
    jmp  ScriptAdvance              ; 90AE

ScrOp14_WalkAsPlayer:
    lda  #$00                       ; 90B1
    jsr  ActorToMap                 ; 90B3
    php                             ; 90B6
    ldy  #$01                       ; 90B7
    lda  (zp_script_lo),y           ; 90B9
    asl  a                          ; 90BB
    sta  $8D                        ; 90BC
    asl  a                          ; 90BE
    asl  a                          ; 90BF
    clc                             ; 90C0
    adc  $8D                        ; 90C1
    pha                             ; 90C3
    tay                             ; 90C4
    ldx  #$00                       ; 90C5
@loop:
    lda  $0300,x                    ; 90C7
    sta  $8D                        ; 90CA
    lda  $0300,y                    ; 90CC
    sta  $0300,x                    ; 90CF
    lda  $8D                        ; 90D2
    sta  $0300,y                    ; 90D4
    iny                             ; 90D7
    inx                             ; 90D8
    cpx  #$0A                       ; 90D9
    bne  @loop                      ; 90DB
    lda  #$00                       ; 90DD
    jsr  ActorToScreen              ; 90DF
    ldy  #$03                       ; 90E2
    lda  (zp_script_lo),y           ; 90E4
    tax                             ; 90E6
    ldy  #$02                       ; 90E7
    lda  (zp_script_lo),y           ; 90E9
    cmp  #$80                       ; 90EB
    beq  @skip2                     ; 90ED
    cmp  #$40                       ; 90EF
    beq  @skip3                     ; 90F1
    cmp  #$20                       ; 90F3
    beq  @skip4                     ; 90F5
    cmp  #$10                       ; 90F7
    beq  @skip5                     ; 90F9
@loop2:
    jsr  StopActorAnim              ; 90FB
    jsr  WaitNMI                    ; 90FE
    jsr  PlayerFacing               ; 9101
    lda  #$00                       ; 9104
    jsr  ActorToMap                 ; 9106
    pla                             ; 9109
    tay                             ; 910A
    ldx  #$00                       ; 910B
@loop3:
    lda  $0300,x                    ; 910D
    sta  $8D                        ; 9110
    lda  $0300,y                    ; 9112
    sta  $0300,x                    ; 9115
    lda  $8D                        ; 9118
    sta  $0300,y                    ; 911A
    iny                             ; 911D
    inx                             ; 911E
    cpx  #$0A                       ; 911F
    bne  @loop3                     ; 9121
    plp                             ; 9123
    bcs  @skip                      ; 9124
    lda  #$00                       ; 9126
    jsr  ActorToScreen              ; 9128
@skip:
    lda  #$00                       ; 912B
    sta  encounter_armed            ; 912D
    lda  #$04                       ; 9130
    jmp  ScriptAdvance              ; 9132

@skip2:
    txa                             ; 9135
    pha                             ; 9136
    jsr  TryStepUp                    ; 9137
    jsr  WaitNMI                    ; 913A
    pla                             ; 913D
    tax                             ; 913E
    dex                             ; 913F
    bne  @skip2                     ; 9140
    jmp  @loop2                     ; 9142

@skip3:
    txa                             ; 9145
    pha                             ; 9146
    jsr  TryStepDown                    ; 9147
    jsr  WaitNMI                    ; 914A
    pla                             ; 914D
    tax                             ; 914E
    dex                             ; 914F
    bne  @skip3                     ; 9150
    jmp  @loop2                     ; 9152

@skip4:
    txa                             ; 9155
    pha                             ; 9156
    jsr  TryStepLeft                    ; 9157
    jsr  WaitNMI                    ; 915A
    pla                             ; 915D
    tax                             ; 915E
    dex                             ; 915F
    bne  @skip4                     ; 9160
    jmp  @loop2                     ; 9162

@skip5:
    txa                             ; 9165
    pha                             ; 9166
    jsr  TryStepRight                    ; 9167
    jsr  WaitNMI                    ; 916A
    pla                             ; 916D
    tax                             ; 916E
    dex                             ; 916F
    bne  @skip5                     ; 9170
    jmp  @loop2                     ; 9172

ScrOp15:
    ldy  #$01                       ; 9175
    lda  (zp_script_lo),y           ; 9177
    cmp  $5D                        ; 9179
    bne  @done                      ; 917B
    lda  #$02                       ; 917D
    jmp  ScriptAdvance              ; 917F

@done:
    rts                             ; 9182

ScrOp17:
    lda  #$00                       ; 9183
    sta  $5D                        ; 9185
    lda  #$01                       ; 9187
    jmp  ScriptAdvance              ; 9189

ScrOp16:
    ldy  #$01                       ; 918C
    lda  (zp_script_lo),y           ; 918E
    sta  $8D                        ; 9190
    iny                             ; 9192
    lda  (zp_script_lo),y           ; 9193
    sta  zp_num_lo                  ; 9195
    iny                             ; 9197
    lda  (zp_script_lo),y           ; 9198
    sta  zp_num_mid                 ; 919A
    jsr  TwoActorsBehindAhead                    ; 919C
    ldy  $8D                        ; 919F
    ldx  zp_num_lo                  ; 91A1
    lda  zp_num_mid                 ; 91A3
    jsr  MoveTwoActors                    ; 91A5
    lda  #$04                       ; 91A8
    jmp  ScriptAdvance              ; 91AA

ScrOp19:
    ldy  #$01                       ; 91AD
    lda  (zp_script_lo),y           ; 91AF
    sta  $060B                      ; 91B1
    lda  #$02                       ; 91B4
    jmp  ScriptAdvance              ; 91B6

ScrOp18:
    ldy  #$01                       ; 91B9
    lda  (zp_script_lo),y           ; 91BB
    sta  zp_num_lo                  ; 91BD
    iny                             ; 91BF
    lda  (zp_script_lo),y           ; 91C0
    sta  zp_num_mid                 ; 91C2
    iny                             ; 91C4
    lda  (zp_script_lo),y           ; 91C5
    sta  zp_num_hi                  ; 91C7
    iny                             ; 91C9
    lda  (zp_script_lo),y           ; 91CA
    sta  $91                        ; 91CC
    iny                             ; 91CE
    lda  (zp_script_lo),y           ; 91CF
    sta  $92                        ; 91D1
    iny                             ; 91D3
    lda  (zp_script_lo),y           ; 91D4
    sta  $93                        ; 91D6
    lda  zp_num_lo                  ; 91D8
    beq  @skip5                     ; 91DA
@loop:
    lda  zp_scroll_x                ; 91DC
    clc                             ; 91DE
    adc  zp_num_hi                  ; 91DF
    sta  zp_scroll_x                ; 91E1
    lda  zp_num_hi                  ; 91E3
    beq  @skip                      ; 91E5
    ldx  zp_num_mid                 ; 91E7
    jsr  WaitXFrames                ; 91E9
@skip:
    lda  zp_scroll_y                ; 91EC
    clc                             ; 91EE
    adc  $91                        ; 91EF
    sta  zp_scroll_y                ; 91F1
    lda  $91                        ; 91F3
    beq  @skip2                     ; 91F5
    ldx  zp_num_mid                 ; 91F7
    jsr  WaitXFrames                ; 91F9
@skip2:
    lda  zp_scroll_x                ; 91FC
    sec                             ; 91FE
    sbc  $92                        ; 91FF
    sta  zp_scroll_x                ; 9201
    lda  $92                        ; 9203
    beq  @skip3                     ; 9205
    ldx  zp_num_mid                 ; 9207
    jsr  WaitXFrames                ; 9209
@skip3:
    lda  zp_scroll_y                ; 920C
    sec                             ; 920E
    sbc  $93                        ; 920F
    sta  zp_scroll_y                ; 9211
    lda  $93                        ; 9213
    beq  @skip4                     ; 9215
    ldx  zp_num_mid                 ; 9217
    jsr  WaitXFrames                ; 9219
@skip4:
    dec  zp_num_lo                  ; 921C
    bne  @loop                      ; 921E
@skip5:
    lda  #$07                       ; 9220
    jmp  ScriptAdvance              ; 9222

ScrOp13_Battle:
    ldy  #$01                       ; 9225
    lda  (zp_script_lo),y           ; 9227
    sta  zp_formation               ; 9229
    iny                             ; 922B
    lda  (zp_script_lo),y           ; 922C
    sta  enemy_invincible           ; 922E
    iny                             ; 9231
    lda  (zp_script_lo),y           ; 9232
    sta  battle_no_fadein           ; 9234
    jsr  StartBattle                    ; 9237
    lda  #$04                       ; 923A
    jmp  ScriptAdvance              ; 923C

PlayerXIs9E:
    lda  $0304                      ; 923F
    clc                             ; 9242
    adc  zp_cam_x_lo                ; 9243
    sta  $8D                        ; 9245
    lda  $0305                      ; 9247
    adc  zp_cam_x_hi                ; 924A
    cmp  $9F                        ; 924C
    bne  @skip                      ; 924E
    lda  $8D                        ; 9250
    cmp  $9E                        ; 9252
    bne  @skip                      ; 9254
    sec                             ; 9256
    rts                             ; 9257

@skip:
    clc                             ; 9258
    rts                             ; 9259

PlayerYIsA0:
    lda  $0306                      ; 925A
    clc                             ; 925D
    adc  zp_cam_y_lo                ; 925E
    sta  $8D                        ; 9260
    lda  $0307                      ; 9262
    adc  zp_cam_y_hi                ; 9265
    cmp  $A1                        ; 9267
    bne  @skip                      ; 9269
    lda  $8D                        ; 926B
    cmp  $A0                        ; 926D
    bne  @skip                      ; 926F
    sec                             ; 9271
    rts                             ; 9272

@skip:
    clc                             ; 9273
    rts                             ; 9274

ScrOp1A_YesnoContinue:
    ldy  #$01                       ; 9275
    lda  (zp_script_lo),y           ; 9277
    sta  zp_dialogue_set            ; 9279
    iny                             ; 927B
    lda  (zp_script_lo),y           ; 927C
    pha                             ; 927E
    iny                             ; 927F
    lda  (zp_script_lo),y           ; 9280
    sta  $D9                        ; 9282
    pla                             ; 9284
    jsr  Far_OptionBox                    ; 9285
    beq  @skip                      ; 9288
    rts                             ; 928A

@skip:
    lda  #$04                       ; 928B
    jmp  ScriptAdvance              ; 928D

ScrOp1B_GiveKeyItem:
    ldy  #$01                       ; 9290
    lda  (zp_script_lo),y           ; 9292
    sec                             ; 9294
    sbc  #$11                       ; 9295
    jsr  GiveKeyItem                    ; 9297
    lda  #$02                       ; 929A
    jmp  ScriptAdvance              ; 929C

ScrOp20:
    ldy  #$01                       ; 929F
    lda  (zp_script_lo),y           ; 92A1
    sec                             ; 92A3
    sbc  #$11                       ; 92A4
    jsr  RemoveKeyItem                    ; 92A6
    lda  #$02                       ; 92A9
    jmp  ScriptAdvance              ; 92AB

ScrOp1C_PartyAdd:
    ldy  #$01                       ; 92AE
    lda  (zp_script_lo),y           ; 92B0
    jsr  AddPartyMember             ; 92B2
    lda  #$03                       ; 92B5
    jmp  ScriptAdvance              ; 92B7

ScrOp1D:
    lda  #$00                       ; 92BA
    sta  $6F1A                      ; 92BC
    lda  #$01                       ; 92BF
    jmp  ScriptAdvance              ; 92C1

ScrOp1E_UseKeyItemHere:
    ldy  #$01                       ; 92C4
    lda  (zp_script_lo),y           ; 92C6
    sta  $6F1A                      ; 92C8
    iny                             ; 92CB
    lda  (zp_script_lo),y           ; 92CC
    sta  $6F1B                      ; 92CE
    iny                             ; 92D1
    lda  (zp_script_lo),y           ; 92D2
    sta  $6F1C                      ; 92D4
    lda  #$04                       ; 92D7
    jmp  ScriptAdvance              ; 92D9

ScrOp1F_PartyRemove:
    ldy  #$01                       ; 92DC
    lda  (zp_script_lo),y           ; 92DE
    jsr  RemovePartyMember          ; 92E0
    lda  #$02                       ; 92E3
    jmp  ScriptAdvance              ; 92E5

ScrOp21_GiveGil:
    ldy  #$01                       ; 92E8
    lda  (zp_script_lo),y           ; 92EA
    clc                             ; 92EC
    adc  gil                        ; 92ED
    sta  gil                        ; 92F0
    iny                             ; 92F3
    lda  (zp_script_lo),y           ; 92F4
    adc  gil+1                      ; 92F6
    sta  gil+1                      ; 92F9
    iny                             ; 92FC
    lda  (zp_script_lo),y           ; 92FD
    adc  gil+2                      ; 92FF
    sta  gil+2                      ; 9302
    bcc  @skip                      ; 9305
    lda  #$FF                       ; 9307
    sta  gil                        ; 9309
    sta  gil+1                      ; 930C
    sta  gil+2                      ; 930F
@skip:
    lda  #$04                       ; 9312
    jmp  ScriptAdvance              ; 9314

ScrOp24_TakeGil:
    ldy  #$01                       ; 9317
    lda  (zp_script_lo),y           ; 9319
    sta  zp_num_lo                  ; 931B
    iny                             ; 931D
    lda  (zp_script_lo),y           ; 931E
    sta  zp_num_mid                 ; 9320
    iny                             ; 9322
    lda  (zp_script_lo),y           ; 9323
    sta  zp_num_hi                  ; 9325
    lda  gil                        ; 9327
    sec                             ; 932A
    sbc  zp_num_lo                  ; 932B
    sta  gil                        ; 932D
    lda  gil+1                      ; 9330
    sbc  zp_num_mid                 ; 9333
    sta  gil+1                      ; 9335
    lda  gil+2                      ; 9338
    sbc  zp_num_hi                  ; 933B
    sta  gil+2                      ; 933D
    bcs  @skip                      ; 9340
    lda  #$00                       ; 9342
    sta  gil                        ; 9344
    sta  gil+1                      ; 9347
    sta  gil+2                      ; 934A
@skip:
    lda  #$06                       ; 934D
    jmp  ScriptAdvance              ; 934F

ScrOp22:
    lda  #$03                       ; 9352
    jmp  ScriptAdvance              ; 9354

ScrOp23_YesnoGoto:
    ldy  #$01                       ; 9357
    lda  (zp_script_lo),y           ; 9359
    sta  zp_dialogue_set            ; 935B
    iny                             ; 935D
    lda  (zp_script_lo),y           ; 935E
    pha                             ; 9360
    ldy  #$04                       ; 9361
    lda  (zp_script_lo),y           ; 9363
    sta  $D9                        ; 9365
    pla                             ; 9367
    jsr  Far_OptionBox                    ; 9368
    bne  @skip                      ; 936B
    lda  #$05                       ; 936D
    jmp  ScriptAdvance              ; 936F

@skip:
    ldy  #$03                       ; 9372
    lda  (zp_script_lo),y           ; 9374
    jsr  RunScript                  ; 9376
    rts                             ; 9379

ScrOp26:
    ldy  #$01                       ; 937A
    lda  (zp_script_lo),y           ; 937C
    sta  $07                        ; 937E
    iny                             ; 9380
    lda  (zp_script_lo),y           ; 9381
    sta  $08                        ; 9383
    iny                             ; 9385
    lda  (zp_script_lo),y           ; 9386
    sta  $09                        ; 9388
    lda  gil                        ; 938A
    sec                             ; 938D
    sbc  $07                        ; 938E
    lda  gil+1                      ; 9390
    sbc  $08                        ; 9393
    lda  gil+2                      ; 9395
    sbc  $09                        ; 9398
    bcc  @skip                      ; 939A
    lda  #$05                       ; 939C
    jmp  ScriptAdvance              ; 939E

@skip:
    ldy  #$04                       ; 93A1
    lda  (zp_script_lo),y           ; 93A3
    jsr  RunScript                  ; 93A5
    rts                             ; 93A8

ScrOp32:
    ldy  #$01                       ; 93A9
    lda  (zp_script_lo),y           ; 93AB
    jsr  TestKeyItem                    ; 93AD
    bcc  @skip                      ; 93B0
    rts                             ; 93B2

@skip:
    lda  #$02                       ; 93B3
    jmp  ScriptAdvance              ; 93B5

ScrOp25_RequireItem:
    ldy  #$01                       ; 93B8
    lda  (zp_script_lo),y           ; 93BA
    sec                             ; 93BC
    sbc  #$11                       ; 93BD
    jsr  TestKeyItem                    ; 93BF
    bcc  @skip                      ; 93C2
    lda  #$03                       ; 93C4
    jmp  ScriptAdvance              ; 93C6

@skip:
    ldy  #$02                       ; 93C9
    lda  (zp_script_lo),y           ; 93CB
    jsr  RunScript                  ; 93CD
    rts                             ; 93D0

ScrOp27_WalkToCell:
    ldy  #$01                       ; 93D1
    lda  (zp_script_lo),y           ; 93D3
    sta  $DF                        ; 93D5
    iny                             ; 93D7
    lda  (zp_script_lo),y           ; 93D8
    sta  $E0                        ; 93DA
    jsr  WalkPlayerToCell                    ; 93DC
    lda  #$03                       ; 93DF
    jmp  ScriptAdvance              ; 93E1

WalkPlayerToCell:
    lda  $0304                      ; 93E4
    clc                             ; 93E7
    adc  zp_cam_x_lo                ; 93E8
    sta  $E1                        ; 93EA
    lda  zp_cam_x_hi                ; 93EC
    adc  #$00                       ; 93EE
    lsr  a                          ; 93F0
    ror  $E1                        ; 93F1
    lsr  a                          ; 93F3
    ror  $E1                        ; 93F4
    lsr  a                          ; 93F6
    ror  $E1                        ; 93F7
    lsr  a                          ; 93F9
    ror  $E1                        ; 93FA
    lda  $0306                      ; 93FC
    clc                             ; 93FF
    adc  zp_cam_y_lo                ; 9400
    sta  $E2                        ; 9402
    lda  zp_cam_y_hi                ; 9404
    adc  #$00                       ; 9406
    lsr  a                          ; 9408
    ror  $E2                        ; 9409
    lsr  a                          ; 940B
    ror  $E2                        ; 940C
    lsr  a                          ; 940E
    ror  $E2                        ; 940F
    lsr  a                          ; 9411
    ror  $E2                        ; 9412
    lda  $DF                        ; 9414
    cmp  $E1                        ; 9416
    bcc  @skip                      ; 9418
    sbc  $E1                        ; 941A
    sta  $E3                        ; 941C
    lda  #$01                       ; 941E
    sta  $E5                        ; 9420
    bne  @skip2                     ; 9422
@skip:
    lda  $E1                        ; 9424
    sec                             ; 9426
    sbc  $DF                        ; 9427
    sta  $E3                        ; 9429
    lda  #$02                       ; 942B
    sta  $E5                        ; 942D
@skip2:
    lda  $E0                        ; 942F
    cmp  $E2                        ; 9431
    bcc  @skip3                     ; 9433
    sbc  $E2                        ; 9435
    sta  $E4                        ; 9437
    lda  #$04                       ; 9439
    sta  $E6                        ; 943B
    bne  @skip4                     ; 943D
@skip3:
    lda  $E2                        ; 943F
    sec                             ; 9441
    sbc  $E0                        ; 9442
    sta  $E4                        ; 9444
    lda  #$08                       ; 9446
    sta  $E6                        ; 9448
@skip4:
    lda  $E3                        ; 944A
    beq  @skip6                     ; 944C
    ldx  $0301                      ; 944E
    lda  PoseToPadDir,x                    ; 9451
    cmp  $E5                        ; 9454
    beq  @skip5                     ; 9456
    inc  $E3                        ; 9458
@skip5:
    lda  $E3                        ; 945A
    beq  @skip6                     ; 945C
    lda  $E5                        ; 945E
    sta  zp_joy                     ; 9460
    jsr  NoOpE33F                    ; 9462
    jsr  WaitNMI                    ; 9465
    dec  $E3                        ; 9468
    bne  @skip5                     ; 946A
@skip6:
    lda  $E4                        ; 946C
    beq  @done                      ; 946E
    ldx  $0301                      ; 9470
    lda  PoseToPadDir,x                    ; 9473
    cmp  $E6                        ; 9476
    beq  @skip7                     ; 9478
    inc  $E4                        ; 947A
@skip7:
    lda  $E4                        ; 947C
    beq  @done                      ; 947E
    lda  $E6                        ; 9480
    sta  zp_joy                     ; 9482
    jsr  NoOpE33F                    ; 9484
    jsr  WaitNMI                    ; 9487
    dec  $E4                        ; 948A
    bne  @skip7                     ; 948C
@done:
    rts                             ; 948E

; player pose $0301 (0-11, 3 per facing) -> joypad direction bit: 01 right, 04 down, 08 up, 02 left (copy of 00:PoseToPadDir)
PoseToPadDir:
    .byte $01,$01,$01,$04,$04,$04,$08,$08,$08,$02,$02,$02           ; 948F
ScrOp28_MsgOnce:
    ldy  #$01                       ; 949B
    lda  (zp_script_lo),y           ; 949D
    jsr  TestFlag                   ; 949F
    bcs  @skip                      ; 94A2
    ldy  #$01                       ; 94A4
    lda  (zp_script_lo),y           ; 94A6
    jsr  SetStoryFlag                    ; 94A8
    ldy  #$02                       ; 94AB
    lda  (zp_script_lo),y           ; 94AD
    sta  zp_dialogue_set            ; 94AF
    iny                             ; 94B1
    lda  (zp_script_lo),y           ; 94B2
    sta  $DD                        ; 94B4
    iny                             ; 94B6
    lda  (zp_script_lo),y           ; 94B7
    sta  $DE                        ; 94B9
@loop:
    lda  $DE                        ; 94BB
    jsr  FarDrawMessage             ; 94BD
    inc  $DE                        ; 94C0
    dec  $DD                        ; 94C2
    bne  @loop                      ; 94C4
    lda  #$06                       ; 94C6
    jmp  ScriptAdvance              ; 94C8

@skip:
    ldy  #$02                       ; 94CB
    lda  (zp_script_lo),y           ; 94CD
    sta  zp_dialogue_set            ; 94CF
    ldy  #$05                       ; 94D1
    lda  (zp_script_lo),y           ; 94D3
    jsr  FarDrawMessage             ; 94D5
    rts                             ; 94D8

ScrOp28_MsgOnce_Tail:
    ldy  #$01                       ; 94D9
    lda  (zp_script_lo),y           ; 94DB
    sta  zp_dialogue_set            ; 94DD
    iny                             ; 94DF
    lda  (zp_script_lo),y           ; 94E0
    sta  $DD                        ; 94E2
    iny                             ; 94E4
    lda  (zp_script_lo),y           ; 94E5
    sta  $DE                        ; 94E7
    jsr  StopActorAnim              ; 94E9
    jsr  WaitNMI                    ; 94EC
    jsr  PlayerFacing               ; 94EF
@loop:
    lda  $DD                        ; 94F2
    jsr  FarDrawMessage             ; 94F4
    inc  $DD                        ; 94F7
    dec  $DE                        ; 94F9
    bne  @loop                      ; 94FB
    lda  #$04                       ; 94FD
    jmp  ScriptAdvance              ; 94FF

ScrOp2A:
    ldy  #$01                       ; 9502
    lda  (zp_script_lo),y           ; 9504
    sta  $06                        ; 9506
    ldy  #$02                       ; 9508
    lda  (zp_script_lo),y           ; 950A
    sta  $07                        ; 950C
    lda  $06                        ; 950E
    asl  a                          ; 9510
    asl  a                          ; 9511
    asl  a                          ; 9512
    adc  $06                        ; 9513
    adc  $06                        ; 9515
    sta  $06                        ; 9517
    lda  $07                        ; 9519
    asl  a                          ; 951B
    asl  a                          ; 951C
    asl  a                          ; 951D
    adc  $07                        ; 951E
    adc  $07                        ; 9520
    sta  $07                        ; 9522
    ldy  $06                        ; 9524
    lda  $0308,y                    ; 9526
    pha                             ; 9529
    lda  $0309,y                    ; 952A
    pha                             ; 952D
    ldy  $07                        ; 952E
    lda  $0308,y                    ; 9530
    ldy  $06                        ; 9533
    sta  $0308,y                    ; 9535
    ldy  $07                        ; 9538
    lda  $0309,y                    ; 953A
    ldy  $06                        ; 953D
    sta  $0309,y                    ; 953F
    ldy  $07                        ; 9542
    pla                             ; 9544
    sta  $0309,y                    ; 9545
    pla                             ; 9548
    sta  $0308,y                    ; 9549
    lda  #$03                       ; 954C
    jmp  ScriptAdvance              ; 954E

ScrOp2B:
    ldy  #$01                       ; 9551
    lda  (zp_script_lo),y           ; 9553
    sta  $8D                        ; 9555
    pha                             ; 9557
    ldy  #$02                       ; 9558
@loop:
    lda  (zp_script_lo),y           ; 955A
    sta  $06FE,y                    ; 955C
    iny                             ; 955F
    dec  $8D                        ; 9560
    bne  @loop                      ; 9562
    lda  #$FF                       ; 9564
    sta  zp_vram_queue_on           ; 9566
    jsr  WaitNMI                    ; 9568
    pla                             ; 956B
    clc                             ; 956C
    adc  #$02                       ; 956D
    jmp  ScriptAdvance              ; 956F

ScrOp2C_RequireCounter:
    ldy  #$01                       ; 9572
    lda  (zp_script_lo),y           ; 9574
    cmp  script_counter             ; 9576
    beq  @skip                      ; 9579
    rts                             ; 957B

@skip:
    lda  #$02                       ; 957C
    jmp  ScriptAdvance              ; 957E

ScrOp2D_IncCounter:
    inc  script_counter             ; 9581
    lda  #$01                       ; 9584
    jmp  ScriptAdvance              ; 9586

ScrOp2E_DecCounter:
    dec  script_counter             ; 9589
    lda  #$01                       ; 958C
    jmp  ScriptAdvance              ; 958E

ScrOp2F:
    ldy  #$01                       ; 9591
    lda  (zp_script_lo),y           ; 9593
    sta  $BE                        ; 9595
    lda  #$02                       ; 9597
    jmp  ScriptAdvance              ; 9599

ScrOp30:
    jsr  NoOpE542                    ; 959C
    lda  #$01                       ; 959F
    jmp  ScriptAdvance              ; 95A1

AddPartyMember:
    ldx  #$00                       ; 95A4
@loop:
    cmp  party_ids,x                ; 95A6
    beq  @skip                      ; 95A9
    inx                             ; 95AB
    cpx  #$07                       ; 95AC
    bne  @loop                      ; 95AE
    rts                             ; 95B0

@skip:
    cpx  party_count                ; 95B1
    beq  @skip2                     ; 95B4
    bcc  @done                      ; 95B6
    ldy  party_count                ; 95B8
    lda  party_ids,x                ; 95BB
    pha                             ; 95BE
    lda  party_ids,y                ; 95BF
    sta  party_ids,x                ; 95C2
    pla                             ; 95C5
    sta  party_ids,y                ; 95C6
@skip2:
    inc  party_count                ; 95C9
@done:
    rts                             ; 95CC

RemovePartyMember:
    sta  zp_num_lo                  ; 95CD
    lda  party_count                ; 95CF
    cmp  #$02                       ; 95D2
    bcs  @skip                      ; 95D4
    rts                             ; 95D6

@skip:
    ldx  #$00                       ; 95D7
@loop:
    lda  party_ids,x                ; 95D9
    cmp  zp_num_lo                  ; 95DC
    beq  @skip2                     ; 95DE
    inx                             ; 95E0
    cpx  party_count                ; 95E1
    bcc  @loop                      ; 95E4
    rts                             ; 95E6

@skip2:
    stx  zp_num_lo                  ; 95E7
    jsr  RefillMemberHP             ; 95E9
    jsr  ResetMateriaPP             ; 95EC
    jsr  UnequipMateria             ; 95EF
    lda  party_count                ; 95F2
    clc                             ; 95F5
    sbc  zp_num_lo                  ; 95F6
    beq  @skip3                     ; 95F8
    bcc  @skip3                     ; 95FA
    sta  zp_num_lo                  ; 95FC
    txa                             ; 95FE
    tay                             ; 95FF
    iny                             ; 9600
@loop2:
    lda  party_ids,x                ; 9601
    pha                             ; 9604
    lda  party_ids,y                ; 9605
    sta  party_ids,x                ; 9608
    pla                             ; 960B
    sta  party_ids,y                ; 960C
    inx                             ; 960F
    iny                             ; 9610
    dec  zp_num_lo                  ; 9611
    bne  @loop2                     ; 9613
@skip3:
    dec  party_count                ; 9615
    rts                             ; 9618

ScrOp31:
    ldy  #$01                       ; 9619
    lda  (zp_script_lo),y           ; 961B
    sta  $0303                      ; 961D
    lda  #$02                       ; 9620
    jmp  ScriptAdvance              ; 9622

ScrOp33_IfClearRun:
    ldy  #$01                       ; 9625
    lda  (zp_script_lo),y           ; 9627
    jsr  TestFlag                   ; 9629
    bcs  @skip                      ; 962C
    ldy  #$02                       ; 962E
    lda  (zp_script_lo),y           ; 9630
    jsr  RunScript                  ; 9632
    rts                             ; 9635

@skip:
    lda  #$03                       ; 9636
    jmp  ScriptAdvance              ; 9638

ScrOp34:
    ldy  #$01                       ; 963B
    lda  (zp_script_lo),y           ; 963D
    sta  $06                        ; 963F
    lda  #$00                       ; 9641
    sta  $07                        ; 9643
    sty  $08                        ; 9645
@loop:
    inc  $08                        ; 9647
    ldy  $08                        ; 9649
    lda  (zp_script_lo),y           ; 964B
    cmp  #$FF                       ; 964D
    beq  @skip                      ; 964F
    jsr  TestFlag                   ; 9651
    bcc  @loop                      ; 9654
    inc  $07                        ; 9656
    bne  @loop                      ; 9658
@skip:
    lda  $07                        ; 965A
    cmp  $06                        ; 965C
    bcs  @skip2                     ; 965E
    rts                             ; 9660

@skip2:
    iny                             ; 9661
    tya                             ; 9662
    jmp  ScriptAdvance              ; 9663

ScrOp37_SetVehicle:
    ldy  #$01                       ; 9666
    lda  (zp_script_lo),y           ; 9668
    sta  vehicle                    ; 966A
    lda  #$02                       ; 966D
    jmp  ScriptAdvance              ; 966F

ScrOp38_RequireVehicle:
    ldy  #$01                       ; 9672
    lda  (zp_script_lo),y           ; 9674
    cmp  vehicle                    ; 9676
    beq  @skip                      ; 9679
    rts                             ; 967B

@skip:
    lda  #$02                       ; 967C
    jmp  ScriptAdvance              ; 967E

ScrOp39_ParkVehicle:
    ldy  #$01                       ; 9681
    lda  (zp_script_lo),y           ; 9683
    sec                             ; 9685
    sbc  #$02                       ; 9686
    sta  $06                        ; 9688
    asl  a                          ; 968A
    adc  $06                        ; 968B
    tay                             ; 968D
    lda  $0301                      ; 968E
    sta  vehicle_pos,y              ; 9691
    iny                             ; 9694
    lda  zp_cam_x_lo                ; 9695
    clc                             ; 9697
    adc  $0304                      ; 9698
    sta  $06                        ; 969B
    lda  zp_cam_x_hi                ; 969D
    adc  $0305                      ; 969F
    asl  $06                        ; 96A2
    rol  a                          ; 96A4
    asl  $06                        ; 96A5
    rol  a                          ; 96A7
    asl  $06                        ; 96A8
    rol  a                          ; 96AA
    asl  $06                        ; 96AB
    rol  a                          ; 96AD
    sta  vehicle_pos,y              ; 96AE
    iny                             ; 96B1
    lda  zp_cam_y_lo                ; 96B2
    clc                             ; 96B4
    adc  $0306                      ; 96B5
    sta  $06                        ; 96B8
    lda  zp_cam_y_hi                ; 96BA
    adc  $0307                      ; 96BC
    asl  $06                        ; 96BF
    rol  a                          ; 96C1
    asl  $06                        ; 96C2
    rol  a                          ; 96C4
    asl  $06                        ; 96C5
    rol  a                          ; 96C7
    asl  $06                        ; 96C8
    rol  a                          ; 96CA
    sta  vehicle_pos,y              ; 96CB
    lda  #$02                       ; 96CE
    jmp  ScriptAdvance              ; 96D0

ScrOp35:
    rts                             ; 96D3

ScrOp3A:
    ldy  #$01                       ; 96D4
    lda  (zp_script_lo),y           ; 96D6
    sta  $06                        ; 96D8
    lda  #$00                       ; 96DA
    sta  $07                        ; 96DC
    sty  $08                        ; 96DE
@loop:
    inc  $08                        ; 96E0
    ldy  $08                        ; 96E2
    lda  (zp_script_lo),y           ; 96E4
    cmp  #$FF                       ; 96E6
    beq  @skip                      ; 96E8
    jsr  TestFlag                   ; 96EA
    bcc  @loop                      ; 96ED
    inc  $07                        ; 96EF
    bne  @loop                      ; 96F1
@skip:
    lda  $07                        ; 96F3
    cmp  $06                        ; 96F5
    bcs  @skip2                     ; 96F7
    iny                             ; 96F9
    lda  (zp_script_lo),y           ; 96FA
    jsr  RunScript                  ; 96FC
    rts                             ; 96FF

@skip2:
    iny                             ; 9700
    iny                             ; 9701
    tya                             ; 9702
    jmp  ScriptAdvance              ; 9703

ScrOp3B_Reset:
    jmp  IRQ_b02_Tail                      ; 9706

    .byte $4C,$29,$8C                                               ; 9709
ScrOp3D:
    ldy  #$01                       ; 970C
    lda  (zp_script_lo),y           ; 970E
    sta  script_counter             ; 9710
    lda  #$02                       ; 9713
    jmp  ScriptAdvance              ; 9715

ScrOp3C:
    ldy  #$01                       ; 9718
    lda  (zp_script_lo),y           ; 971A
    cmp  $5C                        ; 971C
    bne  @done                      ; 971E
    lda  #$02                       ; 9720
    jmp  ScriptAdvance              ; 9722

@done:
    rts                             ; 9725

ScrOp3E:
    ldx  $0301                      ; 9726
    lda  PoseToMoveDir,x                    ; 9729
    ldx  #$00                       ; 972C
    jsr  MoveActorDir                    ; 972E
    jsr  WaitNMI                    ; 9731
    lda  #$01                       ; 9734
    jmp  ScriptAdvance              ; 9736

; player pose $0301 (0-11) -> MoveActorDir direction: 10 right, 40 down, 80 up, 20 left (copy of 00:PoseToMoveDir)
PoseToMoveDir:
    .byte $10,$10,$10,$40,$40,$40,$80,$80,$80,$20,$20,$20           ; 9739
ScrOp3F:
    ldy  #$01                       ; 9745
    lda  (zp_script_lo),y           ; 9747
    sec                             ; 9749
    sbc  #$02                       ; 974A
    sta  $06                        ; 974C
    asl  a                          ; 974E
    adc  $06                        ; 974F
    tax                             ; 9751
    lda  #$08                       ; 9752
    sta  vehicle_pos,x              ; 9754
    ldy  #$02                       ; 9757
    lda  (zp_script_lo),y           ; 9759
    sta  vehicle_pos+1,x            ; 975B
    ldy  #$03                       ; 975E
    lda  (zp_script_lo),y           ; 9760
    sta  vehicle_pos+2,x            ; 9762
    lda  #$04                       ; 9765
    jmp  ScriptAdvance              ; 9767

UnequipMateria:
    lda  party_ids,x                ; 976A
    tay                             ; 976D
    lda  materia,y                  ; 976E
    beq  @done                      ; 9771
    pha                             ; 9773
    lda  #$00                       ; 9774
    sta  materia,y                  ; 9776
    pla                             ; 9779
    tay                             ; 977A
    lda  weapon_use_hi+99,y         ; 977B
    ora  #$80                       ; 977E
    sta  weapon_use_hi+99,y         ; 9780
@done:
    rts                             ; 9783

RefillMemberHP:
    lda  party_ids,x                ; 9784
    tay                             ; 9787
    lda  char_maxhp_lo,y            ; 9788
    sta  char_hp_lo,y               ; 978B
    lda  char_maxhp_hi,y            ; 978E
    sta  char_hp_hi,y               ; 9791
    rts                             ; 9794

ResetMateriaPP:
    lda  party_ids,x                ; 9795
    tay                             ; 9798
    lda  materia,y                  ; 9799
    beq  @done                      ; 979C
    tay                             ; 979E
    lda  weapon_use_hi+99,y         ; 979F
    and  #$7F                       ; 97A2
    sta  $9C                        ; 97A4
    dey                             ; 97A6
    tya                             ; 97A7
    sta  $8D                        ; 97A8
    asl  a                          ; 97AA
    asl  a                          ; 97AB
    asl  a                          ; 97AC
    clc                             ; 97AD
    adc  $8D                        ; 97AE
    tay                             ; 97B0
@loop:
    lda  MateriaSpellPP,y           ; 97B1
    sta  spell_pp,y                 ; 97B4
    iny                             ; 97B7
    dec  $9C                        ; 97B8
    bne  @loop                      ; 97BA
@done:
    rts                             ; 97BC

; copy of 00:946D (spells 50/52 differ)
MateriaSpellPP:
    .byte $0A,$06,$08,$05,$07,$04,$05,$03,$02,$0A,$06,$08,$07,$07,$04,$05; 97BD
    .byte $05,$02,$0A,$06,$08,$05,$07,$04,$05,$03,$02,$0A,$06,$08,$07,$07; 97CD
    .byte $04,$05,$05,$02,$0A,$06,$08,$05,$07,$04,$05,$03,$02,$0F,$06,$0A; 97DD
    .byte $07,$0A,$04,$07,$05,$02,$0A,$06,$08,$05,$07,$04,$05,$03,$02; 97ED
ActorBehindAhead:
    lda  zp_world_map               ; 97FC
    beq  @skip                      ; 97FE
    rts                             ; 9800

@skip:
    lda  $8D                        ; 9801
    jsr  ActorOffset                ; 9803
    pha                             ; 9806
    lda  $0304,y                    ; 9807
    clc                             ; 980A
    adc  zp_cam_x_lo                ; 980B
    sta  $07                        ; 980D
    lda  zp_cam_x_hi                ; 980F
    adc  #$00                       ; 9811
    lsr  a                          ; 9813
    ror  $07                        ; 9814
    lsr  a                          ; 9816
    ror  $07                        ; 9817
    lsr  a                          ; 9819
    ror  $07                        ; 981A
    lsr  a                          ; 981C
    ror  $07                        ; 981D
    lda  $0306,y                    ; 981F
    clc                             ; 9822
    adc  zp_cam_y_lo                ; 9823
    sta  $09                        ; 9825
    lda  zp_cam_y_hi                ; 9827
    adc  #$00                       ; 9829
    lsr  a                          ; 982B
    ror  $09                        ; 982C
    lsr  a                          ; 982E
    ror  $09                        ; 982F
    lsr  a                          ; 9831
    ror  $09                        ; 9832
    lsr  a                          ; 9834
    ror  $09                        ; 9835
    lda  zp_num_lo                  ; 9837
    cmp  #$80                       ; 9839
    beq  @skip2                     ; 983B
    cmp  #$40                       ; 983D
    beq  @skip3                     ; 983F
    cmp  #$20                       ; 9841
    beq  @skip4                     ; 9843
    cmp  #$10                       ; 9845
    beq  @skip5                     ; 9847
@skip2:
    dec  $09                        ; 9849
    jmp  @skip6                     ; 984B

@skip3:
    inc  $09                        ; 984E
    jmp  @skip6                     ; 9850

@skip4:
    dec  $07                        ; 9853
    jmp  @skip6                     ; 9855

@skip5:
    inc  $07                        ; 9858
@skip6:
    lda  $0778                      ; 985A
    sta  $02                        ; 985D
    lda  $0779                      ; 985F
    sta  $03                        ; 9862
    lda  $00                        ; 9864
    asl  a                          ; 9866
    asl  a                          ; 9867
    asl  a                          ; 9868
    sta  $0B                        ; 9869
    ldy  $09                        ; 986B
    beq  @skip7                     ; 986D
@loop:
    lda  $02                        ; 986F
    clc                             ; 9871
    adc  $0B                        ; 9872
    sta  $02                        ; 9874
    lda  $03                        ; 9876
    adc  #$00                       ; 9878
    sta  $03                        ; 987A
    dey                             ; 987C
    bne  @loop                      ; 987D
@skip7:
    lda  $07                        ; 987F
    lsr  a                          ; 9881
    bcc  @skip8                     ; 9882
    tay                             ; 9884
    jsr  FarRead_02                 ; 9885
    and  #$0F                       ; 9888
    jmp  @skip9                     ; 988A

@skip8:
    tay                             ; 988D
    jsr  FarRead_02                 ; 988E
    lsr  a                          ; 9891
    lsr  a                          ; 9892
    lsr  a                          ; 9893
    lsr  a                          ; 9894
@skip9:
    tay                             ; 9895
    pla                             ; 9896
    tax                             ; 9897
    lda  KindBehindBg,y                    ; 9898
    sta  $0303,x                    ; 989B
    rts                             ; 989E

TwoActorsBehindAhead:
    lda  $8D                        ; 989F
    pha                             ; 98A1
    lda  zp_num_lo                  ; 98A2
    pha                             ; 98A4
    lda  zp_num_mid                 ; 98A5
    pha                             ; 98A7
    lda  zp_num_mid                 ; 98A8
    and  #$F0                       ; 98AA
    sta  zp_num_lo                  ; 98AC
    jsr  ActorBehindAhead                    ; 98AE
    pla                             ; 98B1
    sta  zp_num_mid                 ; 98B2
    pla                             ; 98B4
    sta  zp_num_lo                  ; 98B5
    pla                             ; 98B7
    sta  $8D                        ; 98B8
    lda  $8D                        ; 98BA
    pha                             ; 98BC
    lda  zp_num_lo                  ; 98BD
    pha                             ; 98BF
    lda  zp_num_mid                 ; 98C0
    pha                             ; 98C2
    lda  zp_num_lo                  ; 98C3
    sta  $8D                        ; 98C5
    lda  zp_num_mid                 ; 98C7
    asl  a                          ; 98C9
    asl  a                          ; 98CA
    asl  a                          ; 98CB
    asl  a                          ; 98CC
    sta  zp_num_lo                  ; 98CD
    jsr  ActorBehindAhead                    ; 98CF
    pla                             ; 98D2
    sta  zp_num_mid                 ; 98D3
    pla                             ; 98D5
    sta  zp_num_lo                  ; 98D6
    pla                             ; 98D8
    sta  $8D                        ; 98D9
    rts                             ; 98DB

MapArrive_00:
    jsr  PlaceVehicles                    ; 98DC
    lda  #$8E                       ; 98DF
    jsr  RunScript2                 ; 98E1
    lda  #$A4                       ; 98E4
    jsr  RunScript2                 ; 98E6
    lda  #$AA                       ; 98E9
    jsr  RunScript2                 ; 98EB
    lda  #$BF                       ; 98EE
    jsr  RunScript2                 ; 98F0
    lda  #$DE                       ; 98F3
    jsr  RunScript2                 ; 98F5
    lda  #$1A                       ; 98F8
    jsr  RunEvent2                  ; 98FA
    rts                             ; 98FD

PlaceVehicles:
    lda  #$00                       ; 98FE
    sta  $06                        ; 9900
    lda  #$03                       ; 9902
    sta  $07                        ; 9904
    ldy  #$14                       ; 9906
@loop:
    ldx  $06                        ; 9908
    lda  vehicle_pos,x              ; 990A
    beq  @skip                      ; 990D
    sta  $0301,y                    ; 990F
    lda  #$00                       ; 9912
    sta  $08                        ; 9914
    lda  vehicle_pos+1,x            ; 9916
    asl  a                          ; 9919
    rol  $08                        ; 991A
    asl  a                          ; 991C
    rol  $08                        ; 991D
    asl  a                          ; 991F
    rol  $08                        ; 9920
    asl  a                          ; 9922
    rol  $08                        ; 9923
    sta  $0304,y                    ; 9925
    lda  $08                        ; 9928
    sta  $0305,y                    ; 992A
    lda  #$00                       ; 992D
    sta  $08                        ; 992F
    lda  vehicle_pos+2,x            ; 9931
    asl  a                          ; 9934
    rol  $08                        ; 9935
    asl  a                          ; 9937
    rol  $08                        ; 9938
    asl  a                          ; 993A
    rol  $08                        ; 993B
    asl  a                          ; 993D
    rol  $08                        ; 993E
    sta  $0306,y                    ; 9940
    lda  $08                        ; 9943
    sta  $0307,y                    ; 9945
@skip:
    tya                             ; 9948
    clc                             ; 9949
    adc  #$0A                       ; 994A
    tay                             ; 994C
    inc  $06                        ; 994D
    inc  $06                        ; 994F
    inc  $06                        ; 9951
    dec  $07                        ; 9953
    bne  @loop                      ; 9955
    rts                             ; 9957

MapArrive_01:
    lda  #$7B                       ; 9958
    jsr  RunScript2                 ; 995A
    lda  #$01                       ; 995D
    jsr  TestFlagJ                    ; 995F
    bcc  @skip                      ; 9962
    rts                             ; 9964

@skip:
    lda  #$00                       ; 9965
    jsr  RunScript2                 ; 9967
    jsr  MapArrive01Tiles                    ; 996A
    rts                             ; 996D

MapArrive_02:
    lda  #$02                       ; 996E
    jsr  RunScript2                 ; 9970
    lda  #$14                       ; 9973
    jsr  RunScript2                 ; 9975
    rts                             ; 9978

MapArrive_03:
    lda  #$03                       ; 9979
    jsr  RunScript2                 ; 997B
    lda  #$05                       ; 997E
    jsr  RunScript2                 ; 9980
    lda  #$06                       ; 9983
    jsr  RunScript2                 ; 9985
    lda  #$09                       ; 9988
    jsr  RunScript2                 ; 998A
    lda  #$0C                       ; 998D
    jsr  RunScript2                 ; 998F
    rts                             ; 9992

MapArrive_04:
    lda  #$07                       ; 9993
    jsr  RunScript2                 ; 9995
    lda  #$0B                       ; 9998
    jsr  RunScript2                 ; 999A
    rts                             ; 999D

MapArrive_05:
    rts                             ; 999E

MapArrive_06:
    lda  #$08                       ; 999F
    jsr  RunScript2                 ; 99A1
    rts                             ; 99A4

MapArrive_07:
    lda  stage_counter              ; 99A5
    cmp  #$01                       ; 99A8
    bne  @skip                      ; 99AA
    lda  #$0F                       ; 99AC
    jsr  RunScript2                 ; 99AE
    rts                             ; 99B1

@skip:
    lda  stage_counter              ; 99B2
    cmp  #$05                       ; 99B5
    bne  @skip2                     ; 99B7
    lda  #$11                       ; 99B9
    jsr  RunScript2                 ; 99BB
    rts                             ; 99BE

@skip2:
    lda  stage_counter              ; 99BF
    cmp  #$08                       ; 99C2
    bne  @done                      ; 99C4
    lda  #$12                       ; 99C6
    jsr  RunScript2                 ; 99C8
    rts                             ; 99CB

@done:
    rts                             ; 99CC

MapArrive_08:
    lda  #$20                       ; 99CD
    jsr  RunScript2                 ; 99CF
    lda  #$1D                       ; 99D2
    jsr  RunEvent2                  ; 99D4
    rts                             ; 99D7

MapArrive_09:
    lda  #$51                       ; 99D8
    jsr  RunScript2                 ; 99DA
    lda  #$7C                       ; 99DD
    jsr  RunScript2                 ; 99DF
    rts                             ; 99E2

MapArrive_0A:
    rts                             ; 99E3

MapArrive_0B:
    lda  #$29                       ; 99E4
    jsr  RunScript2                 ; 99E6
    rts                             ; 99E9

MapArrive_0C:
    rts                             ; 99EA

MapArrive_0D:
    lda  #$2D                       ; 99EB
    jsr  RunScript2                 ; 99ED
    rts                             ; 99F0

MapArrive_0E:
    lda  #$2E                       ; 99F1
    jsr  RunScript2                 ; 99F3
    rts                             ; 99F6

MapArrive_0F:
    rts                             ; 99F7

MapArrive_10:
    rts                             ; 99F8

MapArrive_11:
    rts                             ; 99F9

MapArrive_12:
    lda  #$56                       ; 99FA
    jsr  RunScript2                 ; 99FC
    rts                             ; 99FF

MapArrive_13:
    rts                             ; 9A00

MapArrive_14:
    lda  #$3F                       ; 9A01
    jsr  RunScript2                 ; 9A03
    rts                             ; 9A06

MapArrive_15:
    lda  #$40                       ; 9A07
    jsr  RunScript2                 ; 9A09
    lda  #$80                       ; 9A0C
    jsr  RunScript2                 ; 9A0E
    rts                             ; 9A11

MapArrive_16:
    lda  #$40                       ; 9A12
    jsr  RunScript2                 ; 9A14
    lda  #$41                       ; 9A17
    jsr  RunScript2                 ; 9A19
    rts                             ; 9A1C

MapArrive_17:
    lda  #$4E                       ; 9A1D
    jsr  RunScript2                 ; 9A1F
    rts                             ; 9A22

MapArrive_18:
    rts                             ; 9A23

MapArrive_19:
    lda  #$52                       ; 9A24
    jsr  RunScript2                 ; 9A26
    lda  #$54                       ; 9A29
    jsr  RunScript2                 ; 9A2B
    rts                             ; 9A2E

MapArrive_1A:
    lda  #$7E                       ; 9A2F
    jsr  RunScript2                 ; 9A31
    rts                             ; 9A34

MapArrive_1B:
    lda  #$62                       ; 9A35
    jsr  RunScript2                 ; 9A37
    lda  #$7A                       ; 9A3A
    jsr  RunScript2                 ; 9A3C
    lda  #$86                       ; 9A3F
    jsr  RunScript2                 ; 9A41
    rts                             ; 9A44

MapArrive_1C:
    rts                             ; 9A45

MapArrive_1D:
    lda  #$67                       ; 9A46
    jsr  RunScript2                 ; 9A48
    rts                             ; 9A4B

MapArrive_1E:
    rts                             ; 9A4C

MapArrive_1F:
    rts                             ; 9A4D

MapArrive_20:
    rts                             ; 9A4E

MapArrive_21:
    rts                             ; 9A4F

MapArrive_22:
    lda  #$69                       ; 9A50
    jsr  RunScript2                 ; 9A52
    rts                             ; 9A55

MapArrive_23:
    lda  #$6A                       ; 9A56
    jsr  RunScript2                 ; 9A58
    rts                             ; 9A5B

MapArrive_24:
    lda  #$6B                       ; 9A5C
    jsr  RunScript2                 ; 9A5E
    lda  #$84                       ; 9A61
    jsr  RunScript2                 ; 9A63
    rts                             ; 9A66

MapArrive_25:
    lda  #$6C                       ; 9A67
    jsr  RunScript2                 ; 9A69
    lda  #$83                       ; 9A6C
    jsr  RunScript2                 ; 9A6E
    rts                             ; 9A71

MapArrive_26:
    lda  #$6D                       ; 9A72
    jsr  RunScript2                 ; 9A74
    rts                             ; 9A77

MapArrive_27:
    lda  #$4C                       ; 9A78
    jsr  RunScript2                 ; 9A7A
    lda  #$6F                       ; 9A7D
    jsr  RunScript2                 ; 9A7F
    lda  #$73                       ; 9A82
    jsr  RunScript2                 ; 9A84
    lda  #$75                       ; 9A87
    jsr  RunScript2                 ; 9A89
    lda  #$79                       ; 9A8C
    jsr  RunScript2                 ; 9A8E
    rts                             ; 9A91

MapArrive_28:
    lda  #$74                       ; 9A92
    jsr  RunScript2                 ; 9A94
    lda  #$77                       ; 9A97
    jsr  RunScript2                 ; 9A99
    rts                             ; 9A9C

MapArrive_29:
    rts                             ; 9A9D

MapArrive_2A:
    rts                             ; 9A9E

MapArrive_2B:
    rts                             ; 9A9F

MapArrive_2C:
    rts                             ; 9AA0

MapArrive_2D:
    lda  #$8F                       ; 9AA1
    jsr  RunScript2                 ; 9AA3
    lda  #$91                       ; 9AA6
    jsr  RunScript2                 ; 9AA8
    rts                             ; 9AAB

MapArrive_2E:
    lda  #$97                       ; 9AAC
    jsr  RunScript2                 ; 9AAE
    rts                             ; 9AB1

MapArrive_2F:
    lda  #$93                       ; 9AB2
    jsr  RunScript2                 ; 9AB4
    lda  #$99                       ; 9AB7
    jsr  RunScript2                 ; 9AB9
    rts                             ; 9ABC

MapArrive_30:
    lda  #$9A                       ; 9ABD
    jsr  RunScript2                 ; 9ABF
    lda  #$9E                       ; 9AC2
    jsr  RunScript2                 ; 9AC4
    rts                             ; 9AC7

MapArrive_31:
    lda  #$9E                       ; 9AC8
    jsr  RunScript2                 ; 9ACA
    lda  #$A0                       ; 9ACD
    jsr  RunScript2                 ; 9ACF
    lda  #$A3                       ; 9AD2
    jsr  RunScript2                 ; 9AD4
    rts                             ; 9AD7

MapArrive_32:
    lda  #$9E                       ; 9AD8
    jsr  RunScript2                 ; 9ADA
    lda  #$A8                       ; 9ADD
    jsr  RunScript2                 ; 9ADF
    lda  #$A9                       ; 9AE2
    jsr  RunScript2                 ; 9AE4
    rts                             ; 9AE7

MapArrive_33:
    lda  #$9E                       ; 9AE8
    jsr  RunScript2                 ; 9AEA
    lda  #$A6                       ; 9AED
    jsr  RunScript2                 ; 9AEF
    lda  #$A7                       ; 9AF2
    jsr  RunScript2                 ; 9AF4
    lda  #$06                       ; 9AF7
    jsr  RunEvent2                  ; 9AF9
    rts                             ; 9AFC

MapArrive_34:
    lda  #$AC                       ; 9AFD
    jsr  RunScript2                 ; 9AFF
    rts                             ; 9B02

MapArrive_35:
    lda  #$AE                       ; 9B03
    jsr  RunScript2                 ; 9B05
    lda  #$B1                       ; 9B08
    jsr  RunScript2                 ; 9B0A
    rts                             ; 9B0D

MapArrive_36:
    lda  #$B3                       ; 9B0E
    jsr  RunScript2                 ; 9B10
    lda  #$E0                       ; 9B13
    jsr  RunScript2                 ; 9B15
    lda  #$E7                       ; 9B18
    jsr  RunScript2                 ; 9B1A
    rts                             ; 9B1D

MapArrive_37:
    lda  #$E3                       ; 9B1E
    jsr  RunScript2                 ; 9B20
    rts                             ; 9B23

MapArrive_38:
    lda  #$BA                       ; 9B24
    jsr  RunScript2                 ; 9B26
    rts                             ; 9B29

MapArrive_39:
    lda  #$BD                       ; 9B2A
    jsr  RunScript2                 ; 9B2C
    rts                             ; 9B2F

MapArrive_3A:
    lda  #$C0                       ; 9B30
    jsr  RunScript2                 ; 9B32
    lda  #$C3                       ; 9B35
    jsr  RunScript2                 ; 9B37
    lda  #$F8                       ; 9B3A
    jsr  RunScript2                 ; 9B3C
    rts                             ; 9B3F

MapArrive_3B:
    lda  #$C8                       ; 9B40
    jsr  RunScript2                 ; 9B42
    lda  #$CA                       ; 9B45
    jsr  RunScript2                 ; 9B47
    lda  #$CB                       ; 9B4A
    jsr  RunScript2                 ; 9B4C
    lda  #$D0                       ; 9B4F
    jsr  RunScript2                 ; 9B51
    rts                             ; 9B54

MapArrive_3C:
    lda  #$CC                       ; 9B55
    jsr  RunScript2                 ; 9B57
    rts                             ; 9B5A

MapArrive_3D:
    lda  #$CF                       ; 9B5B
    jsr  RunScript2                 ; 9B5D
    rts                             ; 9B60

MapArrive_3E:
    rts                             ; 9B61

MapArrive_3F:
    lda  #$0B                       ; 9B62
    jsr  RunEvent2                  ; 9B64
    rts                             ; 9B67

MapArrive_40:
    lda  #$D7                       ; 9B68
    jsr  RunScript2                 ; 9B6A
    lda  #$DB                       ; 9B6D
    jsr  RunScript2                 ; 9B6F
    rts                             ; 9B72

MapArrive_41:
    lda  #$EB                       ; 9B73
    jsr  RunScript2                 ; 9B75
    rts                             ; 9B78

MapArrive_42:
    lda  #$ED                       ; 9B79
    jsr  RunScript2                 ; 9B7B
    rts                             ; 9B7E

MapArrive_43:
    rts                             ; 9B7F

MapArrive_44:
    rts                             ; 9B80

MapArrive_45:
    rts                             ; 9B81

MapArrive_46:
    lda  #$FC                       ; 9B82
    jsr  RunScript2                 ; 9B84
    rts                             ; 9B87

; $6021 = 0C
Arrive47_GlacierCount:
    lda  #$0C                       ; 9B88
    sta  script_counter             ; 9B8A
    rts                             ; 9B8D

; run bank 2 event E02: DEC $6021; at 1 TAKE_DOOR 0 -> map 5A (collapse)
Arrive48_Glacier:
    lda  #$02                       ; 9B8E
    jsr  RunEvent2                  ; 9B90
    rts                             ; 9B93

MapArrive_49:
    lda  #$08                       ; 9B94
    jsr  RunEvent2                  ; 9B96
    lda  #$0F                       ; 9B99
    jsr  RunEvent2                  ; 9B9B
    rts                             ; 9B9E

MapArrive_4A:
    lda  #$09                       ; 9B9F
    jsr  RunEvent2                  ; 9BA1
    lda  #$0D                       ; 9BA4
    jsr  RunEvent2                  ; 9BA6
    lda  #$11                       ; 9BA9
    jsr  RunEvent2                  ; 9BAB
    lda  #$15                       ; 9BAE
    jsr  RunEvent2                  ; 9BB0
    rts                             ; 9BB3

MapField2_4B:
    lda  #$17                       ; 9BB4
    jsr  RunEvent2                  ; 9BB6
    rts                             ; 9BB9

MapArrive_4C:
    lda  stage_counter              ; 9BBA
    cmp  #$03                       ; 9BBD
    bne  @skip                      ; 9BBF
    lda  #$23                       ; 9BC1
    jsr  RunScript2                 ; 9BC3
    rts                             ; 9BC6

@skip:
    cmp  #$05                       ; 9BC7
    bne  @skip2                     ; 9BC9
    lda  #$25                       ; 9BCB
    jsr  RunScript2                 ; 9BCD
    rts                             ; 9BD0

@skip2:
    cmp  #$07                       ; 9BD1
    bne  MapArrive_4D               ; 9BD3
    lda  #$27                       ; 9BD5
    jsr  RunScript2                 ; 9BD7
    rts                             ; 9BDA

MapArrive_4D:
    rts                             ; 9BDB

MapField2_51:
    lda  #$18                       ; 9BDC
    jsr  RunEvent2                  ; 9BDE
    rts                             ; 9BE1

    .byte $30,$30,$30,$30,$30,$30,$30,$30,$30,$60                   ; 9BE2
MapArrive_4E:
    lda  #$32                       ; 9BEC
    jsr  RunScript2                 ; 9BEE
    rts                             ; 9BF1

MapArrive_4F:
    lda  #$71                       ; 9BF2
    jsr  RunScript2                 ; 9BF4
    rts                             ; 9BF7

MapArrive_50:
    rts                             ; 9BF8

    .byte $60                                                       ; 9BF9
MapArrive_52:
    rts                             ; 9BFA

MapArrive_53:
    rts                             ; 9BFB

MapArrive_54:
    lda  #$B8                       ; 9BFC
    jsr  RunScript2                 ; 9BFE
    rts                             ; 9C01

MapArrive_55:
    rts                             ; 9C02

MapArrive_56:
    rts                             ; 9C03

MapArrive_57:
    lda  #$F1                       ; 9C04
    jsr  RunScript2                 ; 9C06
    rts                             ; 9C09

MapArrive_58:
    rts                             ; 9C0A

MapArrive_59:
    lda  #$FD                       ; 9C0B
    jsr  RunScript2                 ; 9C0D
    rts                             ; 9C10

MapArrive_5A:
    rts                             ; 9C11

MapArrive_5B:
    rts                             ; 9C12

MapArrive_5C:
    lda  #$15                       ; 9C13
    jsr  RunScript2                 ; 9C15
    lda  #$1B                       ; 9C18
    jsr  RunScript2                 ; 9C1A
    lda  #$1E                       ; 9C1D
    jsr  RunScript2                 ; 9C1F
    lda  #$22                       ; 9C22
    jsr  RunScript2                 ; 9C24
    rts                             ; 9C27

MapArrive_5D:
    rts                             ; 9C28

MapArrive_5E:
    rts                             ; 9C29

MapArrive_5F:
    rts                             ; 9C2A

MapArrive_60:
    lda  #$17                       ; 9C2B
    jsr  RunScript2                 ; 9C2D
    lda  #$1A                       ; 9C30
    jsr  RunScript2                 ; 9C32
    rts                             ; 9C35

MapArrive_61:
    lda  #$38                       ; 9C36
    jsr  RunScript2                 ; 9C38
    lda  #$5B                       ; 9C3B
    jsr  RunScript2                 ; 9C3D
    rts                             ; 9C40

MapArrive_62:
    rts                             ; 9C41

MapArrive_63:
    rts                             ; 9C42

MapArrive_64:
    rts                             ; 9C43

MapArrive_65:
    rts                             ; 9C44

MapArrive_66:
    lda  #$37                       ; 9C45
    jsr  RunScript2                 ; 9C47
    lda  #$59                       ; 9C4A
    jsr  RunScript2                 ; 9C4C
    lda  #$7D                       ; 9C4F
    jsr  RunScript2                 ; 9C51
    lda  #$81                       ; 9C54
    jsr  RunScript2                 ; 9C56
    rts                             ; 9C59

MapArrive_67:
    lda  #$3F                       ; 9C5A
    jsr  RunScript2                 ; 9C5C
    rts                             ; 9C5F

MapArrive_68:
    lda  #$3D                       ; 9C60
    jsr  RunScript2                 ; 9C62
    lda  #$3F                       ; 9C65
    jsr  RunScript2                 ; 9C67
    rts                             ; 9C6A

MapArrive_69:
    lda  #$3F                       ; 9C6B
    jsr  RunScript2                 ; 9C6D
    rts                             ; 9C70

MapArrive_6A:
    lda  #$3B                       ; 9C71
    jsr  RunScript2                 ; 9C73
    lda  #$3F                       ; 9C76
    jsr  RunScript2                 ; 9C78
    rts                             ; 9C7B

MapArrive_6B:
    lda  #$44                       ; 9C7C
    jsr  RunScript2                 ; 9C7E
    lda  #$40                       ; 9C81
    jsr  RunScript2                 ; 9C83
    lda  #$4A                       ; 9C86
    jsr  RunScript2                 ; 9C88
    rts                             ; 9C8B

MapArrive_6C:
    lda  #$43                       ; 9C8C
    jsr  RunScript2                 ; 9C8E
    lda  #$40                       ; 9C91
    jsr  RunScript2                 ; 9C93
    lda  #$48                       ; 9C96
    jsr  RunScript2                 ; 9C98
    rts                             ; 9C9B

MapArrive_6D:
    lda  #$46                       ; 9C9C
    jsr  RunScript2                 ; 9C9E
    rts                             ; 9CA1

MapArrive_6E:
    rts                             ; 9CA2

MapArrive_6F:
    rts                             ; 9CA3

MapArrive_70:
    rts                             ; 9CA4

MapArrive_71:
    rts                             ; 9CA5

MapArrive_72:
    rts                             ; 9CA6

MapArrive_73:
    lda  #$89                       ; 9CA7
    jsr  RunScript2                 ; 9CA9
    rts                             ; 9CAC

MapArrive_74:
    rts                             ; 9CAD

MapArrive_75:
    rts                             ; 9CAE

MapArrive_76:
    rts                             ; 9CAF

MapArrive_77:
    rts                             ; 9CB0

MapArrive_78:
    lda  #$94                       ; 9CB1
    jsr  RunScript2                 ; 9CB3
    rts                             ; 9CB6

MapArrive_79:
    lda  #$9F                       ; 9CB7
    jsr  RunScript2                 ; 9CB9
    rts                             ; 9CBC

MapArrive_7A:
    lda  #$9F                       ; 9CBD
    jsr  RunScript2                 ; 9CBF
    rts                             ; 9CC2

MapArrive_7B:
    lda  #$9F                       ; 9CC3
    jsr  RunScript2                 ; 9CC5
    rts                             ; 9CC8

MapArrive_7C:
    lda  #$9F                       ; 9CC9
    jsr  RunScript2                 ; 9CCB
    rts                             ; 9CCE

MapArrive_7D:
    lda  #$9C                       ; 9CCF
    jsr  RunScript2                 ; 9CD1
    lda  #$9F                       ; 9CD4
    jsr  RunScript2                 ; 9CD6
    lda  #$A1                       ; 9CD9
    jsr  RunScript2                 ; 9CDB
    rts                             ; 9CDE

MapArrive_7E:
    rts                             ; 9CDF

MapArrive_7F:
    rts                             ; 9CE0

MapArrive_80:
    rts                             ; 9CE1

MapArrive_81:
    rts                             ; 9CE2

MapArrive_82:
    rts                             ; 9CE3

MapArrive_83:
    lda  #$B6                       ; 9CE4
    jsr  RunScript2                 ; 9CE6
    rts                             ; 9CE9

MapArrive_84:
    lda  #$E5                       ; 9CEA
    jsr  RunScript2                 ; 9CEC
    rts                             ; 9CEF

MapArrive_85:
    lda  #$E1                       ; 9CF0
    jsr  RunScript2                 ; 9CF2
    lda  #$E9                       ; 9CF5
    jsr  RunScript2                 ; 9CF7
    rts                             ; 9CFA

MapArrive_86:
    rts                             ; 9CFB

MapArrive_87:
    rts                             ; 9CFC

MapArrive_88:
    lda  #$F6                       ; 9CFD
    jsr  RunScript2                 ; 9CFF
    rts                             ; 9D02

MapArrive_89:
    rts                             ; 9D03

MapArrive_8A:
    rts                             ; 9D04

MapArrive_8B:
    rts                             ; 9D05

MapArrive_8C:
    rts                             ; 9D06

MapArrive_8D:
    lda  #$C6                       ; 9D07
    jsr  RunScript2                 ; 9D09
    lda  #$C9                       ; 9D0C
    jsr  RunScript2                 ; 9D0E
    lda  #$1B                       ; 9D11
    jsr  RunEvent2                  ; 9D13
    rts                             ; 9D16

MapArrive_8E:
    rts                             ; 9D17

MapArrive_8F:
    rts                             ; 9D18

MapArrive_90:
    rts                             ; 9D19

MapArrive_91:
    lda  #$D2                       ; 9D1A
    jsr  RunScript2                 ; 9D1C
    rts                             ; 9D1F

MapArrive_92:
    rts                             ; 9D20

MapArrive_93:
    rts                             ; 9D21

MapArrive_94:
    rts                             ; 9D22

MapArrive_95:
    rts                             ; 9D23

MapArrive_96:
    rts                             ; 9D24

MapArrive_97:
    rts                             ; 9D25

MapArrive_98:
    rts                             ; 9D26

MapArrive_99:
    rts                             ; 9D27

MapArrive_9A:
    rts                             ; 9D28

MapArrive_9B:
    rts                             ; 9D29

MapArrive_9C:
    lda  #$D9                       ; 9D2A
    jsr  RunScript2                 ; 9D2C
    rts                             ; 9D2F

MapArrive_9D:
    lda  #$D5                       ; 9D30
    jsr  RunScript2                 ; 9D32
    rts                             ; 9D35

MapArrive_A3:
    lda  #$01                       ; 9D36
    jsr  RunEvent2                  ; 9D38
    rts                             ; 9D3B

MapArrive_9F:
    rts                             ; 9D3C

MapArrive_A0:
    rts                             ; 9D3D

MapArrive_A1:
    rts                             ; 9D3E

MapArrive_A2:
    rts                             ; 9D3F

MapArrive_9E:
    rts                             ; 9D40

MapArrive_A4:
    lda  #$13                       ; 9D41
    jsr  RunEvent2                  ; 9D43
    rts                             ; 9D46

MapArrive_A5:
    rts                             ; 9D47

MapArriveRts_9D48:
    .res 34, $60                                                    ; 9D48
MapField2_00:
    lda  #$A5                       ; 9D6A
    jsr  RunScript2                 ; 9D6C
    lda  #$AB                       ; 9D6F
    jsr  RunScript2                 ; 9D71
    rts                             ; 9D74

MapField2_01:
    lda  #$01                       ; 9D75
    jsr  TestFlagJ                    ; 9D77
    bcc  @skip                      ; 9D7A
    lda  #$0E                       ; 9D7C
    jsr  RunScript2                 ; 9D7E
    rts                             ; 9D81

@skip:
    jsr  MapField01Strip                    ; 9D82
    lda  #$01                       ; 9D85
    jsr  RunScript2                 ; 9D87
    rts                             ; 9D8A

MapField2_02:
    rts                             ; 9D8B

MapField2_03:
    lda  #$04                       ; 9D8C
    jsr  RunScript2                 ; 9D8E
    lda  #$0D                       ; 9D91
    jsr  RunScript2                 ; 9D93
    rts                             ; 9D96

MapField2_04:
    rts                             ; 9D97

MapField2_05:
    rts                             ; 9D98

MapField2_06:
    lda  #$0A                       ; 9D99
    jsr  RunScript2                 ; 9D9B
    rts                             ; 9D9E

; train: car 1 -> script 10 (opening scene), car 8 -> $6020=1 and script 13 (arrival, door 2 to map 08)
Map07Handler2:
    lda  stage_counter              ; 9D9F
    cmp  #$01                       ; 9DA2
    bne  @skip                      ; 9DA4
    lda  #$10                       ; 9DA6
    jsr  RunScript2                 ; 9DA8
    rts                             ; 9DAB

@skip:
    lda  stage_counter              ; 9DAC
    cmp  #$08                       ; 9DAF
    bne  @done                      ; 9DB1
    lda  #$01                       ; 9DB3
    sta  stage_counter              ; 9DB5
    lda  #$13                       ; 9DB8
    jsr  RunScript2                 ; 9DBA
@done:
    rts                             ; 9DBD

MapField2_08:
    lda  #$1A                       ; 9DBE
    jsr  TestFlag                   ; 9DC0
    bcs  @skip                      ; 9DC3
    rts                             ; 9DC5

@skip:
    lda  #$1B                       ; 9DC6
    jsr  TestFlag                   ; 9DC8
    bcc  @skip2                     ; 9DCB
    rts                             ; 9DCD

@skip2:
    lda  #$03                       ; 9DCE
    sta  stage_counter              ; 9DD0
    lda  #$10                       ; 9DD3
    jsr  ClearStoryFlag                    ; 9DD5
    lda  #$21                       ; 9DD8
    jsr  RunScript2                 ; 9DDA
    rts                             ; 9DDD

MapField2_09:
    rts                             ; 9DDE

MapField2_0A:
    lda  #$19                       ; 9DDF
    jsr  RunScript2                 ; 9DE1
    rts                             ; 9DE4

MapField2_0B:
    lda  #$2A                       ; 9DE5
    jsr  RunScript2                 ; 9DE7
    rts                             ; 9DEA

MapField2_0C:
    lda  #$2B                       ; 9DEB
    jsr  RunScript2                 ; 9DED
    rts                             ; 9DF0

MapField2_0D:
    lda  #$2C                       ; 9DF1
    jsr  RunScript2                 ; 9DF3
    rts                             ; 9DF6

MapField2_0E:
    lda  #$2F                       ; 9DF7
    jsr  RunScript2                 ; 9DF9
    rts                             ; 9DFC

MapField2_0F:
    lda  #$34                       ; 9DFD
    jsr  RunScript2                 ; 9DFF
    rts                             ; 9E02

MapField2_10:
    rts                             ; 9E03

MapField2_11:
    lda  #$35                       ; 9E04
    jsr  RunScript2                 ; 9E06
    lda  #$5D                       ; 9E09
    jsr  RunScript2                 ; 9E0B
    rts                             ; 9E0E

MapField2_12:
    lda  #$57                       ; 9E0F
    jsr  RunScript2                 ; 9E11
    rts                             ; 9E14

MapField2_13:
    rts                             ; 9E15

MapField2_14:
    lda  #$39                       ; 9E16
    jsr  RunScript2                 ; 9E18
    rts                             ; 9E1B

MapField2_15:
    lda  #$7F                       ; 9E1C
    jsr  RunScript2                 ; 9E1E
    rts                             ; 9E21

MapField2_16:
    lda  #$42                       ; 9E22
    jsr  RunScript2                 ; 9E24
    rts                             ; 9E27

MapField2_17:
    lda  #$4F                       ; 9E28
    jsr  RunScript2                 ; 9E2A
    rts                             ; 9E2D

MapField2_18:
    lda  #$50                       ; 9E2E
    jsr  RunScript2                 ; 9E30
    rts                             ; 9E33

MapField2_19:
    lda  #$53                       ; 9E34
    jsr  RunScript2                 ; 9E36
    lda  #$55                       ; 9E39
    jsr  RunScript2                 ; 9E3B
    rts                             ; 9E3E

MapField2_1A:
    lda  #$5F                       ; 9E3F
    jsr  RunScript2                 ; 9E41
    rts                             ; 9E44

MapField2_1B:
    lda  #$60                       ; 9E45
    jsr  RunScript2                 ; 9E47
    lda  #$82                       ; 9E4A
    jsr  RunScript2                 ; 9E4C
    rts                             ; 9E4F

MapField2_1C:
    lda  #$63                       ; 9E50
    jsr  RunScript2                 ; 9E52
    lda  #$64                       ; 9E55
    jsr  RunScript2                 ; 9E57
    lda  #$65                       ; 9E5A
    jsr  RunScript2                 ; 9E5C
    rts                             ; 9E5F

MapField2_1D:
    lda  #$66                       ; 9E60
    jsr  RunScript2                 ; 9E62
    rts                             ; 9E65

MapField2_1E:
    lda  #$68                       ; 9E66
    jsr  RunScript2                 ; 9E68
    rts                             ; 9E6B

MapField2_1F:
    rts                             ; 9E6C

MapField2_20:
    rts                             ; 9E6D

MapField2_21:
    rts                             ; 9E6E

MapField2_22:
    rts                             ; 9E6F

MapField2_23:
    rts                             ; 9E70

MapField2_24:
    lda  #$85                       ; 9E71
    jsr  RunScript2                 ; 9E73
    rts                             ; 9E76

MapField2_25:
    rts                             ; 9E77

MapField2_26:
    lda  #$6E                       ; 9E78
    jsr  RunScript2                 ; 9E7A
    lda  #$76                       ; 9E7D
    jsr  RunScript2                 ; 9E7F
    rts                             ; 9E82

MapField2_27:
    lda  #$4D                       ; 9E83
    jsr  RunScript2                 ; 9E85
    lda  #$70                       ; 9E88
    jsr  RunScript2                 ; 9E8A
    rts                             ; 9E8D

MapField2_28:
    lda  #$78                       ; 9E8E
    jsr  RunScript2                 ; 9E90
    rts                             ; 9E93

MapField2_29:
    lda  #$87                       ; 9E94
    jsr  RunScript2                 ; 9E96
    lda  #$88                       ; 9E99
    jsr  RunScript2                 ; 9E9B
    rts                             ; 9E9E

MapField2_2A:
    rts                             ; 9E9F

MapField2_2B:
    rts                             ; 9EA0

MapField2_2C:
    rts                             ; 9EA1

MapField2_2D:
    lda  #$90                       ; 9EA2
    jsr  RunScript2                 ; 9EA4
    rts                             ; 9EA7

MapField2_2E:
    lda  #$92                       ; 9EA8
    jsr  RunScript2                 ; 9EAA
    lda  #$96                       ; 9EAD
    jsr  RunScript2                 ; 9EAF
    lda  #$98                       ; 9EB2
    jsr  RunScript2                 ; 9EB4
    rts                             ; 9EB7

MapField2_2F:
    rts                             ; 9EB8

MapField2_30:
    lda  #$9B                       ; 9EB9
    jsr  RunScript2                 ; 9EBB
    rts                             ; 9EBE

MapField2_31:
    rts                             ; 9EBF

MapField2_32:
    lda  #$00                       ; 9EC0
    sta  zp_dialogue_set            ; 9EC2
    rts                             ; 9EC4

MapField2_33:
    lda  #$07                       ; 9EC5
    jsr  RunEvent2                  ; 9EC7
    rts                             ; 9ECA

MapField2_34:
    lda  #$AD                       ; 9ECB
    jsr  RunScript2                 ; 9ECD
    rts                             ; 9ED0

MapField2_35:
    lda  #$AF                       ; 9ED1
    jsr  RunScript2                 ; 9ED3
    lda  #$B2                       ; 9ED6
    jsr  RunScript2                 ; 9ED8
    rts                             ; 9EDB

MapField2_36:
    lda  #$B4                       ; 9EDC
    jsr  RunScript2                 ; 9EDE
    lda  #$E8                       ; 9EE1
    jsr  RunScript2                 ; 9EE3
    rts                             ; 9EE6

MapField2_37:
    lda  #$B5                       ; 9EE7
    jsr  RunScript2                 ; 9EE9
    lda  #$E4                       ; 9EEC
    jsr  RunScript2                 ; 9EEE
    rts                             ; 9EF1

MapField2_38:
    lda  #$BB                       ; 9EF2
    jsr  RunScript2                 ; 9EF4
    rts                             ; 9EF7

MapField2_39:
    rts                             ; 9EF8

MapField2_3A:
    lda  #$C1                       ; 9EF9
    jsr  RunScript2                 ; 9EFB
    lda  #$C4                       ; 9EFE
    jsr  RunScript2                 ; 9F00
    lda  #$F9                       ; 9F03
    jsr  RunScript2                 ; 9F05
    rts                             ; 9F08

MapField2_3B:
    lda  #$C5                       ; 9F09
    jsr  RunScript2                 ; 9F0B
    rts                             ; 9F0E

MapField2_3C:
    lda  #$CD                       ; 9F0F
    jsr  RunScript2                 ; 9F11
    rts                             ; 9F14

MapField2_3D:
    lda  #$CE                       ; 9F15
    jsr  RunScript2                 ; 9F17
    rts                             ; 9F1A

MapField2_3E:
    lda  #$D1                       ; 9F1B
    jsr  RunScript2                 ; 9F1D
    lda  #$0A                       ; 9F20
    jsr  RunEvent2                  ; 9F22
    rts                             ; 9F25

MapField2_3F:
    rts                             ; 9F26

    .byte $60,$60,$60,$60,$60                                       ; 9F27
MapField2_40:
    lda  #$D4                       ; 9F2C
    jsr  RunScript2                 ; 9F2E
    lda  #$D8                       ; 9F31
    jsr  RunScript2                 ; 9F33
    lda  #$DC                       ; 9F36
    jsr  RunScript2                 ; 9F38
    rts                             ; 9F3B

MapField2_41:
    lda  #$EC                       ; 9F3C
    jsr  RunScript2                 ; 9F3E
    lda  #$F3                       ; 9F41
    jsr  RunScript2                 ; 9F43
    rts                             ; 9F46

MapField2_42:
    lda  #$EE                       ; 9F47
    jsr  RunScript2                 ; 9F49
    lda  #$F0                       ; 9F4C
    jsr  RunScript2                 ; 9F4E
    rts                             ; 9F51

MapField2_43:
    rts                             ; 9F52

MapField2_44:
    rts                             ; 9F53

MapField2_45:
    lda  #$00                       ; 9F54
    jsr  RunEvent2                  ; 9F56
    rts                             ; 9F59

MapField2_46:
    rts                             ; 9F5A

MapField2_47:
    rts                             ; 9F5B

MapField2_48:
    lda  #$03                       ; 9F5C
    jsr  RunEvent2                  ; 9F5E
    rts                             ; 9F61

MapField2_49:
    lda  #$05                       ; 9F62
    jsr  RunEvent2                  ; 9F64
    lda  #$10                       ; 9F67
    jsr  RunEvent2                  ; 9F69
    rts                             ; 9F6C

MapField2_4A:
    lda  #$0E                       ; 9F6D
    jsr  RunEvent2                  ; 9F6F
    lda  #$12                       ; 9F72
    jsr  RunEvent2                  ; 9F74
    lda  #$16                       ; 9F77
    jsr  RunEvent2                  ; 9F79
    rts                             ; 9F7C

MapArrive_4B:
    rts                             ; 9F7D

MapField2_4C:
    lda  stage_counter              ; 9F7E
    cmp  #$03                       ; 9F81
    bne  @skip                      ; 9F83
    lda  #$24                       ; 9F85
    jsr  RunScript2                 ; 9F87
    rts                             ; 9F8A

@skip:
    cmp  #$05                       ; 9F8B
    bne  @skip2                     ; 9F8D
    lda  #$26                       ; 9F8F
    jsr  RunScript2                 ; 9F91
    rts                             ; 9F94

@skip2:
    cmp  #$07                       ; 9F95
    bne  @done                      ; 9F97
    lda  #$28                       ; 9F99
    jsr  RunScript2                 ; 9F9B
    rts                             ; 9F9E

@done:
    rts                             ; 9F9F

MapField2_4D:
    lda  #$31                       ; 9FA0
    jsr  RunScript2                 ; 9FA2
    lda  #$F5                       ; 9FA5
    jsr  RunScript2                 ; 9FA7
    lda  #$19                       ; 9FAA
    jsr  RunEvent2                  ; 9FAC
    rts                             ; 9FAF

MapField2_4E:
    lda  #$33                       ; 9FB0
    jsr  RunScript2                 ; 9FB2
    rts                             ; 9FB5

MapField2_4F:
    lda  #$72                       ; 9FB6
    jsr  RunScript2                 ; 9FB8
    rts                             ; 9FBB

MapField2_50:
    rts                             ; 9FBC

    .byte $60                                                       ; 9FBD
MapField2_52:
    rts                             ; 9FBE

MapField2_53:
    lda  #$B0                       ; 9FBF
    jsr  RunScript2                 ; 9FC1
    rts                             ; 9FC4

MapField2_54:
    lda  #$B9                       ; 9FC5
    jsr  RunScript2                 ; 9FC7
    lda  #$DF                       ; 9FCA
    jsr  RunScript2                 ; 9FCC
    rts                             ; 9FCF

MapField2_55:
    lda  #$DD                       ; 9FD0
    jsr  RunScript2                 ; 9FD2
    rts                             ; 9FD5

MapField2_56:
    rts                             ; 9FD6

MapField2_57:
    lda  #$EF                       ; 9FD7
    jsr  RunScript2                 ; 9FD9
    lda  #$F2                       ; 9FDC
    jsr  RunScript2                 ; 9FDE
    rts                             ; 9FE1

MapField2_58:
    rts                             ; 9FE2

MapField2_59:
    lda  #$1E                       ; 9FE3
    jsr  RunEvent2                  ; 9FE5
    lda  #$1F                       ; 9FE8
    jsr  RunEvent2                  ; 9FEA
    lda  #$FA                       ; 9FED
    jsr  RunScript2                 ; 9FEF
    lda  #$FE                       ; 9FF2
    jsr  RunScript2                 ; 9FF4
    rts                             ; 9FF7

MapField2_5A:
    lda  #$04                       ; 9FF8
    jsr  RunEvent2                  ; 9FFA
    rts                             ; 9FFD

MapField2_5B:
    rts                             ; 9FFE

MapField2_5C:
    lda  #$16                       ; 9FFF
    jsr  RunScript2                 ; A001
    lda  #$1A                       ; A004
    jsr  RunScript2                 ; A006
    lda  #$1C                       ; A009
    jsr  RunScript2                 ; A00B
    lda  #$1F                       ; A00E
    jsr  RunScript2                 ; A010
    rts                             ; A013

MapField2_5D:
    rts                             ; A014

MapField2_5E:
    rts                             ; A015

MapField2_5F:
    rts                             ; A016

MapField2_60:
    lda  #$18                       ; A017
    jsr  RunScript2                 ; A019
    lda  #$1D                       ; A01C
    jsr  RunScript2                 ; A01E
    rts                             ; A021

MapField2_61:
    lda  #$36                       ; A022
    jsr  RunScript2                 ; A024
    lda  #$58                       ; A027
    jsr  RunScript2                 ; A029
    lda  #$5C                       ; A02C
    jsr  RunScript2                 ; A02E
    rts                             ; A031

MapField2_62:
    rts                             ; A032

MapField2_63:
    rts                             ; A033

MapField2_64:
    rts                             ; A034

MapField2_65:
    rts                             ; A035

MapField2_66:
    lda  #$5A                       ; A036
    jsr  RunScript2                 ; A038
    rts                             ; A03B

MapField2_67:
    lda  #$5E                       ; A03C
    jsr  RunScript2                 ; A03E
    rts                             ; A041

MapField2_68:
    lda  #$3A                       ; A042
    jsr  RunScript2                 ; A044
    lda  #$3E                       ; A047
    jsr  RunScript2                 ; A049
    rts                             ; A04C

MapField2_69:
    rts                             ; A04D

MapField2_6A:
    lda  #$3C                       ; A04E
    jsr  RunScript2                 ; A050
    rts                             ; A053

MapField2_6B:
    lda  #$45                       ; A054
    jsr  RunScript2                 ; A056
    lda  #$4B                       ; A059
    jsr  RunScript2                 ; A05B
    rts                             ; A05E

MapField2_6C:
    lda  #$49                       ; A05F
    jsr  RunScript2                 ; A061
    rts                             ; A064

MapField2_6D:
    lda  #$47                       ; A065
    jsr  RunScript2                 ; A067
    rts                             ; A06A

MapField2_6E:
    rts                             ; A06B

MapField2_6F:
    rts                             ; A06C

MapField2_70:
    rts                             ; A06D

MapField2_71:
    rts                             ; A06E

MapField2_72:
    rts                             ; A06F

MapField2_73:
    lda  #$8A                       ; A070
    jsr  RunScript2                 ; A072
    rts                             ; A075

MapField2_74:
    rts                             ; A076

MapField2_75:
    lda  #$8B                       ; A077
    jsr  RunScript2                 ; A079
    rts                             ; A07C

MapField2_76:
    rts                             ; A07D

MapField2_77:
    rts                             ; A07E

MapField2_78:
    lda  #$95                       ; A07F
    jsr  RunScript2                 ; A081
    rts                             ; A084

MapField2_79:
    rts                             ; A085

MapField2_7A:
    rts                             ; A086

MapField2_7B:
    rts                             ; A087

MapField2_7C:
    rts                             ; A088

MapField2_7D:
    lda  #$9D                       ; A089
    jsr  RunScript2                 ; A08B
    lda  #$A2                       ; A08E
    jsr  RunScript2                 ; A090
    rts                             ; A093

MapField2_7E:
    rts                             ; A094

MapField2_7F:
    rts                             ; A095

MapField2_80:
    rts                             ; A096

MapField2_81:
    rts                             ; A097

MapField2_82:
    rts                             ; A098

MapField2_83:
    lda  #$B7                       ; A099
    jsr  RunScript2                 ; A09B
    rts                             ; A09E

MapField2_84:
    lda  #$E6                       ; A09F
    jsr  RunScript2                 ; A0A1
    rts                             ; A0A4

MapField2_85:
    lda  #$E2                       ; A0A5
    jsr  RunScript2                 ; A0A7
    lda  #$EA                       ; A0AA
    jsr  RunScript2                 ; A0AC
    rts                             ; A0AF

MapField2_86:
    lda  #$BE                       ; A0B0
    jsr  RunScript2                 ; A0B2
    rts                             ; A0B5

MapField2_87:
    lda  #$BC                       ; A0B6
    jsr  RunScript2                 ; A0B8
    rts                             ; A0BB

MapField2_88:
    lda  #$F7                       ; A0BC
    jsr  RunScript2                 ; A0BE
    rts                             ; A0C1

MapField2_89:
    rts                             ; A0C2

MapField2_8A:
    rts                             ; A0C3

MapField2_8B:
    rts                             ; A0C4

MapField2_8C:
    lda  #$C2                       ; A0C5
    jsr  RunScript2                 ; A0C7
    rts                             ; A0CA

MapField2_8D:
    lda  #$C7                       ; A0CB
    jsr  RunScript2                 ; A0CD
    rts                             ; A0D0

MapField2_8E:
    rts                             ; A0D1

MapField2_8F:
    rts                             ; A0D2

MapField2_90:
    rts                             ; A0D3

MapField2_91:
    lda  #$D3                       ; A0D4
    jsr  RunScript2                 ; A0D6
    rts                             ; A0D9

MapField2_92:
    rts                             ; A0DA

MapField2_93:
    rts                             ; A0DB

MapField2_94:
    rts                             ; A0DC

MapField2_95:
    rts                             ; A0DD

MapField2_96:
    rts                             ; A0DE

MapField2_97:
    rts                             ; A0DF

MapField2_98:
    rts                             ; A0E0

MapField2_99:
    rts                             ; A0E1

MapField2_9A:
    rts                             ; A0E2

MapField2_9B:
    rts                             ; A0E3

MapField2_9C:
    lda  #$DA                       ; A0E4
    jsr  RunScript2                 ; A0E6
    rts                             ; A0E9

MapField2_9D:
    lda  #$D6                       ; A0EA
    jsr  RunScript2                 ; A0EC
    rts                             ; A0EF

    .byte $60                                                       ; A0F0
MapField2_9F:
    rts                             ; A0F1

MapField2_A0:
    rts                             ; A0F2

MapField2_A1:
    rts                             ; A0F3

MapField2_A2:
    rts                             ; A0F4

MapField2_A3:
    rts                             ; A0F5

MapField2_A4:
    lda  #$14                       ; A0F6
    jsr  RunEvent2                  ; A0F8
    rts                             ; A0FB

MapField2_A5:
    lda  #$0F                       ; A0FC
    sta  zp_dialogue_set            ; A0FE
    lda  #$24                       ; A100
    jsr  FarDrawMessage             ; A102
    rts                             ; A105

MapField2Rts_A106:
    .res 34, $60                                                    ; A106
MapArrival:
    lda  #$00                       ; A128
    sta  $0303                      ; A12A
    jsr  LoadAnimTilesDoor          ; A12D
    jsr  CameraFromPlayer                    ; A130
    lda  zp_map_id                  ; A133
    beq  MapArrival2                ; A135
    lda  vehicle                    ; A137
    cmp  #$01                       ; A13A
    bne  MapArrival2                ; A13C
    lda  #$00                       ; A13E
    sta  vehicle                    ; A140
; JMP (table A16B maps < 80 / A26B 80+), run on each map load
MapArrival2:
    lda  zp_map_id                  ; A143
    cmp  #$80                       ; A145
    bcs  @skip                      ; A147
    asl  a                          ; A149
    tay                             ; A14A
    lda  MapArrivalTable,y          ; A14B
    sta  $02                        ; A14E
    iny                             ; A150
    lda  MapArrivalTable,y          ; A151
    sta  $03                        ; A154
    jmp  ($02)                      ; A156

@skip:
    sbc  #$80                       ; A159
    asl  a                          ; A15B
    tay                             ; A15C
    lda  MapArrivalTableHi,y        ; A15D
    sta  $02                        ; A160
    iny                             ; A162
    lda  MapArrivalTableHi,y        ; A163
    sta  $03                        ; A166
    jmp  ($02)                      ; A168

; per-map arrival code, maps 00-7F (MapArrival2)
MapArrivalTable:
    .word MapArrive_00, MapArrive_01, MapArrive_02, MapArrive_03    ; A16B
    .word MapArrive_04, MapArrive_05, MapArrive_06, MapArrive_07    ; A173
    .word MapArrive_08, MapArrive_09, MapArrive_0A, MapArrive_0B    ; A17B
    .word MapArrive_0C, MapArrive_0D, MapArrive_0E, MapArrive_0F    ; A183
    .word MapArrive_10, MapArrive_11, MapArrive_12, MapArrive_13    ; A18B
    .word MapArrive_14, MapArrive_15, MapArrive_16, MapArrive_17    ; A193
    .word MapArrive_18, MapArrive_19, MapArrive_1A, MapArrive_1B    ; A19B
    .word MapArrive_1C, MapArrive_1D, MapArrive_1E, MapArrive_1F    ; A1A3
    .word MapArrive_20, MapArrive_21, MapArrive_22, MapArrive_23    ; A1AB
    .word MapArrive_24, MapArrive_25, MapArrive_26, MapArrive_27    ; A1B3
    .word MapArrive_28, MapArrive_29, MapArrive_2A, MapArrive_2B    ; A1BB
    .word MapArrive_2C, MapArrive_2D, MapArrive_2E, MapArrive_2F    ; A1C3
    .word MapArrive_30, MapArrive_31, MapArrive_32, MapArrive_33    ; A1CB
    .word MapArrive_34, MapArrive_35, MapArrive_36, MapArrive_37    ; A1D3
    .word MapArrive_38, MapArrive_39, MapArrive_3A, MapArrive_3B    ; A1DB
    .word MapArrive_3C, MapArrive_3D, MapArrive_3E, MapArrive_3F    ; A1E3
    .word MapArrive_40, MapArrive_41, MapArrive_42, MapArrive_43    ; A1EB
    .word MapArrive_44, MapArrive_45, MapArrive_46, Arrive47_GlacierCount; A1F3
    .word Arrive48_Glacier, MapArrive_49, MapArrive_4A, MapArrive_4B; A1FB
    .word MapArrive_4C, MapArrive_4D, MapArrive_4E, MapArrive_4F    ; A203
    .word MapArrive_50, MapArrive_01, MapArrive_52, MapArrive_53    ; A20B
    .word MapArrive_54, MapArrive_55, MapArrive_56, MapArrive_57    ; A213
    .word MapArrive_58, MapArrive_59, MapArrive_5A, MapArrive_5B    ; A21B
    .word MapArrive_5C, MapArrive_5D, MapArrive_5E, MapArrive_5F    ; A223
    .word MapArrive_60, MapArrive_61, MapArrive_62, MapArrive_63    ; A22B
    .word MapArrive_64, MapArrive_65, MapArrive_66, MapArrive_67    ; A233
    .word MapArrive_68, MapArrive_69, MapArrive_6A, MapArrive_6B    ; A23B
    .word MapArrive_6C, MapArrive_6D, MapArrive_6E, MapArrive_6F    ; A243
    .word MapArrive_70, MapArrive_71, MapArrive_72, MapArrive_73    ; A24B
    .word MapArrive_74, MapArrive_75, MapArrive_76, MapArrive_77    ; A253
    .word MapArrive_78, MapArrive_79, MapArrive_7A, MapArrive_7B    ; A25B
    .word MapArrive_7C, MapArrive_7D, MapArrive_7E, MapArrive_7F    ; A263
; per-map arrival code, maps 80+
MapArrivalTableHi:
    .word MapArrive_80, MapArrive_81, MapArrive_82, MapArrive_83    ; A26B
    .word MapArrive_84, MapArrive_85, MapArrive_86, MapArrive_87    ; A273
    .word MapArrive_88, MapArrive_89, MapArrive_8A, MapArrive_8B    ; A27B
    .word MapArrive_8C, MapArrive_8D, MapArrive_8E, MapArrive_8F    ; A283
    .word MapArrive_90, MapArrive_91, MapArrive_92, MapArrive_93    ; A28B
    .word MapArrive_94, MapArrive_95, MapArrive_96, MapArrive_97    ; A293
    .word MapArrive_98, MapArrive_99, MapArrive_9A, MapArrive_9B    ; A29B
    .word MapArrive_9C, MapArrive_9D, MapArrive_9E, MapArrive_9F    ; A2A3
    .word MapArrive_A0, MapArrive_A1, MapArrive_A2, MapArrive_A3    ; A2AB
    .word MapArrive_A4, MapArrive_A5                                ; A2B3
    .word MapArriveRts_9D48, MapArriveRts_9D48+1, MapArriveRts_9D48+2, MapArriveRts_9D48+3; A2B7
    .word MapArriveRts_9D48+4, MapArriveRts_9D48+5, MapArriveRts_9D48+6, MapArriveRts_9D48+7; A2BF
    .word MapArriveRts_9D48+8, MapArriveRts_9D48+9, MapArriveRts_9D48+10, MapArriveRts_9D48+11; A2C7
    .word MapArriveRts_9D48+12, MapArriveRts_9D48+13, MapArriveRts_9D48+14, MapArriveRts_9D48+15; A2CF
    .word MapArriveRts_9D48+16, MapArriveRts_9D48+17, MapArriveRts_9D48+18, MapArriveRts_9D48+19; A2D7
    .word MapArriveRts_9D48+20, MapArriveRts_9D48+21, MapArriveRts_9D48+22, MapArriveRts_9D48+23; A2DF
    .word MapArriveRts_9D48+24, MapArriveRts_9D48+25, MapArriveRts_9D48+26, MapArriveRts_9D48+27; A2E7
    .word MapArriveRts_9D48+28, MapArriveRts_9D48+29, MapArriveRts_9D48+30, MapArriveRts_9D48+31; A2EF
    .word MapArriveRts_9D48+32, MapArriveRts_9D48+33            ; A2F7
ShowMapBanner:
    jsr  MapBannerCheck                    ; A2FB
; bank 2 per-map handler: table A326 (maps < 80) / A426 (80+), runs every field frame like 00:9BEB
MapHandler2:
    lda  zp_map_id                  ; A2FE
    cmp  #$80                       ; A300
    bcs  @skip                      ; A302
    asl  a                          ; A304
    tay                             ; A305
    lda  MapHandler2Table,y         ; A306
    sta  $02                        ; A309
    iny                             ; A30B
    lda  MapHandler2Table,y         ; A30C
    sta  $03                        ; A30F
    jmp  ($02)                      ; A311

@skip:
    sbc  #$80                       ; A314
    asl  a                          ; A316
    tay                             ; A317
    lda  MapHandler2TableHi,y       ; A318
    sta  $02                        ; A31B
    iny                             ; A31D
    lda  MapHandler2TableHi,y       ; A31E
    sta  $03                        ; A321
    jmp  ($02)                      ; A323

; bank 2 handler pointers, maps 00-7F
MapHandler2Table:
    .word MapField2_00, MapField2_01, MapField2_02, MapField2_03    ; A326
    .word MapField2_04, MapField2_05, MapField2_06, Map07Handler2   ; A32E
    .word MapField2_08, MapField2_09, MapField2_0A, MapField2_0B    ; A336
    .word MapField2_0C, MapField2_0D, MapField2_0E, MapField2_0F    ; A33E
    .word MapField2_10, MapField2_11, MapField2_12, MapField2_13    ; A346
    .word MapField2_14, MapField2_15, MapField2_16, MapField2_17    ; A34E
    .word MapField2_18, MapField2_19, MapField2_1A, MapField2_1B    ; A356
    .word MapField2_1C, MapField2_1D, MapField2_1E, MapField2_1F    ; A35E
    .word MapField2_20, MapField2_21, MapField2_22, MapField2_23    ; A366
    .word MapField2_24, MapField2_25, MapField2_26, MapField2_27    ; A36E
    .word MapField2_28, MapField2_29, MapField2_2A, MapField2_2B    ; A376
    .word MapField2_2C, MapField2_2D, MapField2_2E, MapField2_2F    ; A37E
    .word MapField2_30, MapField2_31, MapField2_32, MapField2_33    ; A386
    .word MapField2_34, MapField2_35, MapField2_36, MapField2_37    ; A38E
    .word MapField2_38, MapField2_39, MapField2_3A, MapField2_3B    ; A396
    .word MapField2_3C, MapField2_3D, MapField2_3E, MapField2_3F    ; A39E
    .word MapField2_40, MapField2_41, MapField2_42, MapField2_43    ; A3A6
    .word MapField2_44, MapField2_45, MapField2_46, MapField2_47    ; A3AE
    .word MapField2_48, MapField2_49, MapField2_4A, MapField2_4B    ; A3B6
    .word MapField2_4C, MapField2_4D, MapField2_4E, MapField2_4F    ; A3BE
    .word MapField2_50, MapField2_51, MapField2_52, MapField2_53    ; A3C6
    .word MapField2_54, MapField2_55, MapField2_56, MapField2_57    ; A3CE
    .word MapField2_58, MapField2_59, MapField2_5A, MapField2_5B    ; A3D6
    .word MapField2_5C, MapField2_5D, MapField2_5E, MapField2_5F    ; A3DE
    .word MapField2_60, MapField2_61, MapField2_62, MapField2_63    ; A3E6
    .word MapField2_64, MapField2_65, MapField2_66, MapField2_67    ; A3EE
    .word MapField2_68, MapField2_69, MapField2_6A, MapField2_6B    ; A3F6
    .word MapField2_6C, MapField2_6D, MapField2_6E, MapField2_6F    ; A3FE
    .word MapField2_70, MapField2_71, MapField2_72, MapField2_73    ; A406
    .word MapField2_74, MapField2_75, MapField2_76, MapField2_77    ; A40E
    .word MapField2_78, MapField2_79, MapField2_7A, MapField2_7B    ; A416
    .word MapField2_7C, MapField2_7D, MapField2_7E, MapField2_7F    ; A41E
; bank 2 handler pointers, maps 80-FF
MapHandler2TableHi:
    .word MapField2_80, MapField2_81, MapField2_82, MapField2_83    ; A426
    .word MapField2_84, MapField2_85, MapField2_86, MapField2_87    ; A42E
    .word MapField2_88, MapField2_89, MapField2_8A, MapField2_8B    ; A436
    .word MapField2_8C, MapField2_8D, MapField2_8E, MapField2_8F    ; A43E
    .word MapField2_90, MapField2_91, MapField2_92, MapField2_93    ; A446
    .word MapField2_94, MapField2_95, MapField2_96, MapField2_97    ; A44E
    .word MapField2_98, MapField2_99, MapField2_9A, MapField2_9B    ; A456
    .word MapField2_9C, MapField2_9D, MapField2_9E, MapField2_9F    ; A45E
    .word MapField2_A0, MapField2_A1, MapField2_A2, MapField2_A3    ; A466
    .word MapField2_A4, MapField2_A5                                ; A46E
    .word MapField2Rts_A106, MapField2Rts_A106+1, MapField2Rts_A106+2, MapField2Rts_A106+3; A472
    .word MapField2Rts_A106+4, MapField2Rts_A106+5, MapField2Rts_A106+6, MapField2Rts_A106+7; A47A
    .word MapField2Rts_A106+8, MapField2Rts_A106+9, MapField2Rts_A106+10, MapField2Rts_A106+11; A482
    .word MapField2Rts_A106+12, MapField2Rts_A106+13, MapField2Rts_A106+14, MapField2Rts_A106+15; A48A
    .word MapField2Rts_A106+16, MapField2Rts_A106+17, MapField2Rts_A106+18, MapField2Rts_A106+19; A492
    .word MapField2Rts_A106+20, MapField2Rts_A106+21, MapField2Rts_A106+22, MapField2Rts_A106+23; A49A
    .word MapField2Rts_A106+24, MapField2Rts_A106+25, MapField2Rts_A106+26, MapField2Rts_A106+27; A4A2
    .word MapField2Rts_A106+28, MapField2Rts_A106+29, MapField2Rts_A106+30, MapField2Rts_A106+31; A4AA
    .word MapField2Rts_A106+32, MapField2Rts_A106+33            ; A4B2
; JSR 8BEC: run bank 2 script A (80+ = second table)
RunScript2:
    jsr  RunScript                  ; A4B6
    rts                             ; A4B9

; JSR 8C17: run bank 2 event A
RunEvent2:
    jsr  RunEvent                   ; A4BA
    rts                             ; A4BD

TestFlagJ:
    jsr  TestFlag                   ; A4BE
    rts                             ; A4C1

; door path
LoadAnimTilesDoor:
    ldx  zp_map_id                  ; A4C2
    lda  AnimTileMapTypes,x         ; A4C4
    bne  @skip                      ; A4C7
    rts                             ; A4C9

@skip:
    lda  #$01                       ; A4CA
    sta  $0141                      ; A4CC
    lda  #$02                       ; A4CF
    sta  $0149                      ; A4D1
    lda  #>(AnimTileData)           ; A4D4
    sta  $03                        ; A4D6
    lda  #<(AnimTileData)           ; A4D8
    sta  $02                        ; A4DA
    ldy  #$00                       ; A4DC
    jsr  FarRead_Text               ; A4DE
    pha                             ; A4E1
    iny                             ; A4E2
    jsr  FarRead_Text               ; A4E3
    sta  $03                        ; A4E6
    pla                             ; A4E8
    sta  $02                        ; A4E9
    lda  AnimTileMapTypes,x         ; A4EB
    asl  a                          ; A4EE
    tay                             ; A4EF
    jsr  FarRead_Text               ; A4F0
    pha                             ; A4F3
    iny                             ; A4F4
    jsr  FarRead_Text               ; A4F5
    sta  $03                        ; A4F8
    pla                             ; A4FA
    sta  $02                        ; A4FB
    ldy  #$00                       ; A4FD
@loop:
    jsr  FarRead_Text               ; A4FF
    sta  $0500,y                    ; A502
    iny                             ; A505
    bne  @loop                      ; A506
    rts                             ; A508

MapArrive01Tiles:
    lda  #$22                       ; A509
    sta  $07                        ; A50B
    lda  #$18                       ; A50D
    sta  $08                        ; A50F
    lda  #$0E                       ; A511
    sta  $09                        ; A513
@loop:
    lda  $07                        ; A515
    sta  PPUADDR                    ; A517
    lda  $08                        ; A51A
    sta  PPUADDR                    ; A51C
    lda  #$2B                       ; A51F
    sta  PPUDATA                    ; A521
    lda  #$2C                       ; A524
    sta  PPUDATA                    ; A526
    lda  $08                        ; A529
    clc                             ; A52B
    adc  #$20                       ; A52C
    sta  $08                        ; A52E
    lda  $07                        ; A530
    adc  #$00                       ; A532
    sta  $07                        ; A534
    dec  $09                        ; A536
    bne  @loop                      ; A538
    rts                             ; A53A

MapField01Strip:
    lda  #$23                       ; A53B
    sta  $07                        ; A53D
    lda  #$B8                       ; A53F
    sta  $08                        ; A541
    lda  #$01                       ; A543
    sta  $09                        ; A545
@loop:
    ldx  #$08                       ; A547
    jsr  WaitXFrames                ; A549
    lda  $09                        ; A54C
    jsr  QueueLadderRows                    ; A54E
    lda  $08                        ; A551
    sec                             ; A553
    sbc  #$20                       ; A554
    sta  $08                        ; A556
    lda  $07                        ; A558
    sbc  #$00                       ; A55A
    sta  $07                        ; A55C
    inc  $09                        ; A55E
    lda  $09                        ; A560
    cmp  #$0F                       ; A562
    bcc  @loop                      ; A564
    rts                             ; A566

QueueLadderRows:
    sta  vram_queue                 ; A567
    asl  a                          ; A56A
    sta  $06                        ; A56B
    lda  #$00                       ; A56D
    sta  $0A                        ; A56F
    sta  $0B                        ; A571
    ldy  #$00                       ; A573
    ldx  #$01                       ; A575
@loop:
    lda  #$02                       ; A577
    sta  vram_queue,x               ; A579
    inx                             ; A57C
    lda  $08                        ; A57D
    clc                             ; A57F
    adc  $0B                        ; A580
    sta  $0701,x                    ; A582
    lda  $07                        ; A585
    adc  $0A                        ; A587
    sta  vram_queue,x               ; A589
    inx                             ; A58C
    inx                             ; A58D
    lda  LadderStripTiles,y                    ; A58E
    iny                             ; A591
    sta  vram_queue,x               ; A592
    inx                             ; A595
    lda  LadderStripTiles,y                    ; A596
    iny                             ; A599
    sta  vram_queue,x               ; A59A
    inx                             ; A59D
    lda  $0B                        ; A59E
    clc                             ; A5A0
    adc  #$20                       ; A5A1
    sta  $0B                        ; A5A3
    lda  $0A                        ; A5A5
    adc  #$00                       ; A5A7
    sta  $0A                        ; A5A9
    cpy  $06                        ; A5AB
    bcc  @loop                      ; A5AD
    lda  #$FF                       ; A5AF
    sta  zp_vram_queue_on           ; A5B1
    jsr  WaitNMI                    ; A5B3
    rts                             ; A5B6

; ladder strip tiles, 2 per row from the bottom row up (QueueLadderRows queues A rows, 32 bytes apart in VRAM): an end piece then a repeating pair
LadderStripTiles:
    .byte $2D,$2E                                               ; A5B7 row 0
    .byte $30,$31                                               ; A5B9 row 1
    .byte $32,$33                                               ; A5BB row 2
    .byte $34,$35                                               ; A5BD row 3
    .byte $32,$33                                               ; A5BF row 4
    .byte $34,$35                                               ; A5C1 row 5
    .byte $32,$33                                               ; A5C3 row 6
    .byte $34,$35                                               ; A5C5 row 7
    .byte $32,$33                                               ; A5C7 row 8
    .byte $34,$35                                               ; A5C9 row 9
    .byte $32,$33                                               ; A5CB row 10
    .byte $34,$35                                               ; A5CD row 11
    .byte $32,$33                                               ; A5CF row 12
    .byte $34,$35                                               ; A5D1 row 13
MapBannerCheck:
    lda  zp_map_id                  ; A5D3
    cmp  #$29                       ; A5D5
    bcs  @skip                      ; A5D7
    rts                             ; A5D9

@skip:
    cmp  #$4C                       ; A5DA
    bcc  @skip2                     ; A5DC
    rts                             ; A5DE

@skip2:
    sec                             ; A5DF
    sbc  #$28                       ; A5E0
    tax                             ; A5E2
    lda  MapHasBanner,x             ; A5E3
    bne  @skip3                     ; A5E6
    rts                             ; A5E8

@skip3:
    lda  #$0F                       ; A5E9
    sta  zp_dialogue_set            ; A5EB
    txa                             ; A5ED
    jsr  Far_LocationBanner                    ; A5EE
    rts                             ; A5F1

; nonzero = the map shows a location banner (set 15)
MapHasBanner:
    .byte $00,$01,$01,$01,$01,$01,$01,$00,$00,$00,$00,$00,$01,$01,$01,$00; A5F2
    .byte $01,$00,$01,$01,$00,$00,$01,$00,$01,$01,$00,$01,$01,$01,$00,$01; A602
    .byte $01,$01,$01,$01                                           ; A612
Script_00:
    HIDE_ACTORS {$00}                       ; A616
    END_SCRIPT                              ; A619
Script_01:
    PLACE_ACTOR $01, $0B, $01B0, $00B0      ; A61A
    OP_08 $01, $20, $02                     ; A621
    PLACE_ACTOR $00, $0B, $01B0, $00B0      ; A625
    OP_08 $01, $10, $00                     ; A62C
    MSG_LIST $00, {$00}                     ; A630
    OP_08 $01, $20, $00                     ; A634
    OP_0E $01                               ; A638
    OP_0E $00                               ; A63A
    OP_08 $00, $20, $01                     ; A63C
    OP_08 $00, $80, $00                     ; A640
    OP_08 $01, $80, $06                     ; A644
    OP_08 $01, $20, $02                     ; A648
    OP_08 $01, $80, $04                     ; A64C
    OP_08 $01, $20, $02                     ; A650
    OP_08 $01, $80, $02                     ; A654
    HIDE_ACTORS {$01}                       ; A658
    END_SCRIPT                              ; A65B
MapField2_9E:
    lda  #$E4                       ; A65C
    jsr  RunEvent2                  ; A65E
    rts                             ; A661

    .res 37, $30                                                    ; A662
    .byte $FF                                                       ; A687
Script_02:
    REQUIRE_CLEAR $03                       ; A688
    PLACE_ACTOR $02, $05, $0080, $0050      ; A68A
    PLACE_ACTOR $03, $05, $0090, $0050      ; A691
    PLACE_ACTOR $04, $05, $0070, $0050      ; A698
    END_SCRIPT                              ; A69F
Script_03:
    REQUIRE_CLEAR $04                       ; A6A0
    PLACE_ACTOR $01, $05, $0070, $0250      ; A6A2
    END_SCRIPT                              ; A6A9
Script_04:
    REQUIRE_CLEAR $04                       ; A6AA
    OP_08 $00, $80, $05                     ; A6AC
    MSG_LIST $00, {$0C, $0D, $0E, $0F, $10} ; A6B0
    OP_0E $01                               ; A6B8
    OP_16 $00, $01, $84                     ; A6BA
    OP_0F $01                               ; A6BE
    HIDE_ACTORS {$01}                       ; A6C0
    PARTY_ADD $01, $05                      ; A6C3
    MSG_LIST $00, {$11}                     ; A6C6
    SET_FLAG $04                            ; A6CA
    END_SCRIPT                              ; A6CC
Script_05:
    REQUIRE_SET $06                         ; A6CD
    HIDE_ACTORS {$05, $06, $07, $08, $09, $0A}; A6CF
    END_SCRIPT                              ; A6D7
Script_06:
    REQUIRE_SET $06                         ; A6D8
    REQUIRE_CLEAR $07                       ; A6DA
    PLACE_ACTOR $02, $02, $0060, $0040      ; A6DC
    END_SCRIPT                              ; A6E3
Script_07:
    REQUIRE_CLEAR $08                       ; A6E4
    PLACE_ACTOR $03, $02, $00E0, $0100      ; A6E6
    END_SCRIPT                              ; A6ED
Script_08:
    REQUIRE_CLEAR $08                       ; A6EE
    PLACE_ACTOR $01, $08, $0060, $0060      ; A6F0
    END_SCRIPT                              ; A6F7
Script_09:
    REQUIRE_CLEAR $08                       ; A6F8
    PLACE_ACTOR $02, $02, $0060, $0040      ; A6FA
    END_SCRIPT                              ; A701
Script_0A:
    MSG_LIST $00, {$25}                     ; A702
    OP_08 $01, $10, $01                     ; A706
    HIDE_ACTORS {$01}                       ; A70A
    SET_FLAG $08                            ; A70D
    END_SCRIPT                              ; A70F
Script_0B:
    REQUIRE_SET $08                         ; A710
    REQUIRE_CLEAR $09                       ; A712
    PLACE_ACTOR $03, $02, $00E0, $0100      ; A714
    PLACE_ACTOR $02, $05, $00E0, $00F0      ; A71B
    END_SCRIPT                              ; A722
Script_0C:
    REQUIRE_SET $09                     ; A723
    REQUIRE_CLEAR $0A                   ; A725
    PLACE_ACTOR $04, $05, $0090, $0040  ; A727
    END_SCRIPT                          ; A72E
Script_0D:
    REQUIRE_SET $09                         ; A72F
    REQUIRE_CLEAR $0A                       ; A731
    SET_FLAG $0A                            ; A733
    OP_08 $00, $80, $01                     ; A735
    PLACE_ACTOR $02, $08, $0070, $0050      ; A739
    OP_08 $02, $80, $01                     ; A740
    OP_0F $00                               ; A744
    PLACE_ACTOR $03, $08, $0070, $0050      ; A746
    OP_08 $02, $20, $00                     ; A74D
    OP_0E $02                               ; A751
    OP_0E $03                               ; A753
    OP_16 $02, $03, $28                     ; A755
    OP_0F $02                               ; A759
    OP_08 $02, $40, $00                     ; A75B
    PLACE_ACTOR $01, $08, $0070, $0050      ; A75F
    OP_08 $03, $10, $00                     ; A766
    OP_0E $01                               ; A76A
    OP_16 $03, $01, $18                     ; A76C
    OP_0F $01                               ; A770
    OP_0F $03                               ; A772
    OP_08 $01, $40, $00                     ; A774
    OP_08 $03, $40, $00                     ; A778
    MSG_LIST $00, {$2B, $2C, $2D, $2E}      ; A77C
    OP_08 $04, $10, $01                     ; A783
    OP_08 $04, $40, $07                     ; A787
    OP_08 $04, $20, $02                     ; A78B
    OP_08 $04, $40, $03                     ; A78F
    HIDE_ACTORS {$04}                       ; A793
    OP_08 $02, $20, $00                     ; A796
    OP_08 $03, $10, $00                     ; A79A
    OP_0E $02                               ; A79E
    OP_0E $03                               ; A7A0
    OP_16 $02, $03, $21                     ; A7A2
    OP_16 $02, $03, $21                     ; A7A6
    OP_08 $02, $40, $00                     ; A7AA
    OP_08 $03, $40, $00                     ; A7AE
    OP_16 $02, $03, $44                     ; A7B2
    OP_16 $02, $03, $44                     ; A7B6
    OP_16 $02, $03, $44                     ; A7BA
    OP_16 $02, $03, $44                     ; A7BE
    OP_16 $02, $03, $44                     ; A7C2
    OP_16 $02, $03, $44                     ; A7C6
    OP_16 $02, $03, $44                     ; A7CA
    OP_08 $02, $10, $00                     ; A7CE
    OP_08 $03, $20, $00                     ; A7D2
    OP_16 $02, $03, $12                     ; A7D6
    OP_16 $02, $03, $12                     ; A7DA
    OP_08 $02, $40, $00                     ; A7DE
    OP_08 $03, $40, $00                     ; A7E2
    OP_16 $02, $03, $44                     ; A7E6
    OP_16 $02, $03, $44                     ; A7EA
    OP_16 $02, $03, $44                     ; A7EE
    OP_0F $02                               ; A7F2
    OP_0F $03                               ; A7F4
    HIDE_ACTORS {$02, $03}                  ; A7F6
    MSG_LIST $00, {$2F, $30}                ; A7FA
    OP_08 $01, $20, $03                     ; A7FF
    OP_08 $01, $40, $07                     ; A803
    OP_08 $01, $10, $02                     ; A807
    OP_08 $01, $40, $03                     ; A80B
    HIDE_ACTORS {$01}                       ; A80F
    OP_0E $00                               ; A812
    PARTY_REMOVE $01                        ; A814
    END_SCRIPT                              ; A816
Script_0E:
    REQUIRE_SET $0A                         ; A817
    PLACE_ACTOR $03, $08, $0060, $00A0      ; A819
    PLACE_ACTOR $04, $05, $0070, $00F0      ; A820
    PLACE_ACTOR $05, $05, $0020, $0080      ; A827
    END_SCRIPT                              ; A82E
Script_0F:
    REQUIRE_CLEAR $0E                       ; A82F
    HIDE_ACTORS {$00}                       ; A831
    PLACE_ACTOR $01, $0B, $0090, $0030      ; A834
    PLACE_ACTOR $02, $02, $0070, $0030      ; A83B
    PLACE_ACTOR $03, $02, $0070, $0040      ; A842
    PLACE_ACTOR $04, $0B, $0090, $0040      ; A849
    END_SCRIPT                              ; A850
Script_10:
    REQUIRE_CLEAR $0E                       ; A851
    SET_FLAG $0E                            ; A853
    MSG_RANGE $00, $3D, $09                 ; A855
    PLACE_ACTOR $05, $02, $0080, $0010      ; A859
    PLACE_ACTOR $00, $05, $0080, $0000      ; A860
    OP_08 $00, $40, $02                     ; A867
    OP_08 $01, $80, $00                     ; A86B
    OP_08 $02, $80, $00                     ; A86F
    OP_08 $03, $80, $00                     ; A873
    OP_08 $04, $80, $00                     ; A877
    MSG_RANGE $00, $46, $09                 ; A87B
    OP_08 $01, $20, $01                     ; A87F
    OP_08 $01, $40, $0A                     ; A883
    HIDE_ACTORS {$01}                       ; A887
    HIDE_ACTORS {$01}                       ; A88A
    OP_08 $04, $20, $01                     ; A88D
    OP_08 $04, $80, $00                     ; A891
    MSG_LIST $00, {$4F}                     ; A895
    OP_08 $04, $40, $09                     ; A899
    HIDE_ACTORS {$04}                       ; A89D
    OP_08 $02, $10, $01                     ; A8A0
    OP_08 $02, $80, $00                     ; A8A4
    MSG_LIST $00, {$50}                     ; A8A8
    OP_08 $02, $40, $0A                     ; A8AC
    HIDE_ACTORS {$02}                       ; A8B0
    OP_08 $03, $10, $01                     ; A8B3
    OP_08 $03, $80, $01                     ; A8B7
    MSG_LIST $00, {$51}                     ; A8BB
    OP_08 $00, $20, $00                     ; A8BF
    OP_0E $00                               ; A8C3
    OP_0E $03                               ; A8C5
    OP_16 $00, $03, $18                     ; A8C7
    WAIT $60                                ; A8CB
    HIDE_ACTORS {$05}                       ; A8CD
    WAIT $12                                ; A8D0
    OP_08 $03, $10, $00                     ; A8D2
    MSG_LIST $00, {$52}                     ; A8D6
    OP_08 $03, $40, $0B                     ; A8DA
    HIDE_ACTORS {$03}                       ; A8DE
    END_SCRIPT                              ; A8E1
    .byte $30,$30,$30,$30,$30,$30,$30                           ; A8E2
; field script nothing points to (no table entry, CALL or pointer): never runs
DeadScript_A8E9:
    OP_08 $03, $10, $00                     ; A8E9
    MSG_LIST $00, {$52}                     ; A8ED
    OP_08 $03, $40, $09                     ; A8F1
    HIDE_ACTORS {$03}                       ; A8F5
    END_SCRIPT                              ; A8F8
Script_11:
    REQUIRE_CLEAR $0F                       ; A8F9
    PLACE_ACTOR $05, $0B, $00A0, $0030      ; A8FB
    PLACE_ACTOR $07, $00, $0060, $0050      ; A902
    PLACE_ACTOR $08, $03, $00A0, $00A0      ; A909
    END_SCRIPT                              ; A910
Script_12:
    REQUIRE_CLEAR $0F                       ; A911
    PLACE_ACTOR $01, $0B, $00A0, $0030      ; A913
    PLACE_ACTOR $02, $0B, $00A0, $0090      ; A91A
    PLACE_ACTOR $03, $02, $0070, $0020      ; A921
    PLACE_ACTOR $04, $02, $0060, $0080      ; A928
    END_SCRIPT                              ; A92F
Script_13:
    REQUIRE_CLEAR $0F                       ; A930
    SET_FLAG $0F                            ; A932
    MSG_RANGE $00, $56, $01                 ; A934
    OP_08 $00, $20, $00                     ; A938
    MSG_LIST $00, {$57}                     ; A93C
    OP_08 $03, $20, $00                     ; A940
    OP_16 $00, $03, $22                     ; A944
    OP_08 $03, $80, $00                     ; A948
    MSG_RANGE $00, $58, $01                 ; A94C
    WAIT $1E                                ; A950
    FADE_OUT                                ; A952
    FADE_IN                                 ; A953
    WAIT $1E                                ; A954
    FADE_OUT                                ; A956
    FADE_IN                                 ; A957
    WAIT $1E                                ; A958
    FADE_OUT                                ; A95A
    FADE_IN                                 ; A95B
    MSG_RANGE $00, $59, $01                 ; A95C
    FADE_OUT                                ; A960
    FADE_IN                                 ; A961
    WAIT $9E                                ; A962
    OP_08 $01, $10, $00                     ; A964
    MSG_RANGE $00, $5A, $01                 ; A968
    OP_08 $00, $10, $00                     ; A96C
    MSG_RANGE $00, $5B, $03                 ; A970
    OP_08 $01, $20, $00                     ; A974
    MSG_RANGE $00, $5E, $02                 ; A978
    OP_08 $00, $20, $00                     ; A97C
    WAIT $A0                                ; A980
    OP_18 $03, $03, $03, $03, $03, $03      ; A982
    WAIT $32                                ; A989
    OP_08 $01, $20, $02                     ; A98B
    OP_08 $01, $40, $00                     ; A98F
    MSG_RANGE $00, $60, $01                 ; A993
    OP_08 $00, $10, $01                     ; A997
    OP_08 $00, $40, $00                     ; A99B
    OP_08 $03, $10, $01                     ; A99F
    OP_08 $03, $40, $00                     ; A9A3
    OP_08 $02, $20, $02                     ; A9A7
    OP_08 $02, $80, $05                     ; A9AB
    OP_08 $04, $10, $01                     ; A9AF
    OP_08 $04, $80, $04                     ; A9B3
    MSG_RANGE $00, $61, $01                 ; A9B7
    OP_08 $04, $40, $03                     ; A9BB
    OP_08 $04, $20, $03                     ; A9BF
    HIDE_ACTORS {$04}                       ; A9C3
    OP_08 $02, $40, $03                     ; A9C6
    OP_08 $02, $20, $03                     ; A9CA
    HIDE_ACTORS {$02}                       ; A9CE
    OP_08 $03, $40, $05                     ; A9D1
    OP_08 $03, $20, $03                     ; A9D5
    HIDE_ACTORS {$03}                       ; A9D9
    OP_08 $01, $40, $04                     ; A9DC
    OP_08 $01, $20, $03                     ; A9E0
    HIDE_ACTORS {$01}                       ; A9E4
    OP_08 $00, $40, $05                     ; A9E7
    OP_08 $00, $20, $03                     ; A9EB
    HIDE_ACTORS {$00}                       ; A9EF
    TAKE_DOOR $02                           ; A9F2
    END_SCRIPT                              ; A9F4
    .res 63, $30                                                    ; A9F5
    .byte $FF                                                       ; AA34
Script_14:
    REQUIRE_CLEAR $0A                       ; AA35
    PLACE_ACTOR $04, $05, $0070, $0050      ; AA37
    END_SCRIPT                              ; AA3E
Script_15:
    REQUIRE_CLEAR $14                       ; AA3F
    PLACE_ACTOR $02, $05, $0090, $0160      ; AA41
    PLACE_ACTOR $03, $05, $0080, $0130      ; AA48
    PLACE_ACTOR $04, $02, $0020, $0170      ; AA4F
    PLACE_ACTOR $05, $0B, $0040, $0150      ; AA56
    PLACE_ACTOR $06, $02, $0020, $0150      ; AA5D
    END_SCRIPT                              ; AA64
Script_16:
    REQUIRE_CLEAR $11                       ; AA65
    SET_FLAG $11                            ; AA67
    OP_08 $00, $80, $03                     ; AA69
    OP_08 $00, $20, $04                     ; AA6D
    OP_08 $00, $80, $02                     ; AA71
    OP_08 $03, $80, $00                     ; AA75
    OP_08 $02, $20, $01                     ; AA79
    OP_08 $02, $80, $00                     ; AA7D
    MSG_LIST $00, {$6A}                     ; AA81
    OP_08 $02, $10, $01                     ; AA85
    OP_08 $02, $40, $00                     ; AA89
    MSG_RANGE $00, $6B, $05                 ; AA8D
    END_SCRIPT                              ; AA91
Script_17:
    REQUIRE_SET $14                         ; AA92
    REQUIRE_CLEAR $15                       ; AA94
    PLACE_ACTOR $06, $02, $0040, $0520      ; AA96
    PLACE_ACTOR $01, $0B, $0060, $0520      ; AA9D
    PLACE_ACTOR $04, $02, $0040, $0540      ; AAA4
    PLACE_ACTOR $05, $08, $0090, $0500      ; AAAB
    PLACE_ACTOR $03, $0B, $0070, $0530      ; AAB2
    END_SCRIPT                              ; AAB9
Script_18:
    REQUIRE_SET $14                         ; AABA
    REQUIRE_CLEAR $15                       ; AABC
    SET_FLAG $15                            ; AABE
    OP_08 $00, $40, $03                     ; AAC0
    OP_08 $00, $10, $01                     ; AAC4
    OP_08 $00, $40, $00                     ; AAC8
    OP_08 $06, $80, $00                     ; AACC
    OP_08 $04, $80, $00                     ; AAD0
    OP_08 $05, $20, $00                     ; AAD4
    MSG_RANGE $00, $91, $0B                 ; AAD8
    OP_08 $00, $20, $00                     ; AADC
    PLACE_ACTOR $02, $05, $0040, $04E0      ; AAE0
    OP_08 $02, $40, $03                     ; AAE7
    OP_08 $02, $10, $00                     ; AAEB
    MSG_RANGE $00, $9E, $02                 ; AAEF
    OP_08 $00, $10, $00                     ; AAF3
    MSG_RANGE $00, $A0, $01                 ; AAF7
    OP_08 $00, $80, $02                     ; AAFB
    OP_08 $00, $20, $01                     ; AAFF
    OP_08 $00, $80, $01                     ; AB03
    HIDE_ACTORS {$00}                       ; AB07
    OP_08 $02, $80, $03                     ; AB0A
    HIDE_ACTORS {$02}                       ; AB0E
    MOVE $80, $00                           ; AB11
    TAKE_DOOR $00                           ; AB14
    END_SCRIPT                              ; AB16
Script_19:
    REQUIRE_CLEAR $16                       ; AB17
    SET_FLAG $16                            ; AB19
    PLACE_ACTOR $01, $0B, $00F0, $0050      ; AB1B
    OP_08 $01, $20, $06                     ; AB22
    OP_08 $01, $40, $02                     ; AB26
    OP_08 $01, $20, $02                     ; AB2A
    OP_08 $01, $40, $01                     ; AB2E
    OP_08 $00, $80, $00                     ; AB32
    MSG_RANGE $00, $B0, $0F                 ; AB36
    TAKE_DOOR $00                           ; AB3A
    END_SCRIPT                              ; AB3C
Script_1A:
    REQUIRE_SET $15                         ; AB3D
    REQUIRE_CLEAR $18                       ; AB3F
    SET_FLAG $18                            ; AB41
    OP_08 $00, $40, $01                     ; AB43
    PLACE_ACTOR $02, $05, $0020, $0110      ; AB47
    OP_0E $02                               ; AB4E
    OP_16 $00, $02, $44                     ; AB50
    OP_16 $00, $02, $44                     ; AB54
    OP_16 $00, $02, $44                     ; AB58
    OP_0F $02                               ; AB5C
    OP_08 $02, $10, $02                     ; AB5E
    OP_08 $02, $40, $01                     ; AB62
    OP_08 $02, $20, $00                     ; AB66
    OP_08 $00, $10, $00                     ; AB6A
    MSG_RANGE $00, $A4, $09                 ; AB6E
    TAKE_DOOR $00                           ; AB72
    END_SCRIPT                              ; AB74
Script_1B:
    REQUIRE_SET $16                         ; AB75
    REQUIRE_CLEAR $17                       ; AB77
    PLACE_ACTOR $02, $0B, $0040, $0150      ; AB79
    END_SCRIPT                              ; AB80
Script_1C:
    REQUIRE_SET $16                         ; AB81
    REQUIRE_CLEAR $17                       ; AB83
    SET_FLAG $17                            ; AB85
    MSG_RANGE $00, $BF, $05                 ; AB87
    PLACE_ACTOR $01, $05, $0020, $0110      ; AB8B
    MSG_LIST $00, {$C4}                     ; AB92
    OP_08 $00, $80, $00                     ; AB96
    OP_08 $01, $40, $03                     ; AB9A
    MSG_RANGE $00, $C5, $06                 ; AB9E
    OP_08 $02, $40, $01                     ; ABA2
    OP_08 $02, $20, $02                     ; ABA6
    OP_08 $02, $80, $00                     ; ABAA
    OP_08 $00, $40, $00                     ; ABAE
    MSG_LIST $00, {$CB}                     ; ABB2
    GIVE_GIL $DC, $05, $00                  ; ABB6
    TAKE_DOOR $01                           ; ABBA
    END_SCRIPT                              ; ABBC
Script_1D:
    REQUIRE_SET $17                         ; ABBD
    REQUIRE_CLEAR $19                       ; ABBF
    SET_FLAG $19                            ; ABC1
    WAIT $1E                                ; ABC3
    FADE_OUT                                ; ABC5
    WAIT $1E                                ; ABC6
    FADE_IN                                 ; ABC8
    OP_08 $00, $40, $01                     ; ABC9
    OP_08 $00, $20, $03                     ; ABCD
    OP_08 $00, $80, $02                     ; ABD1
    TAKE_DOOR $00                           ; ABD5
    END_SCRIPT                              ; ABD7
Script_1E:
    REQUIRE_SET $19                         ; ABD8
    REQUIRE_CLEAR $1A                       ; ABDA
    PLACE_ACTOR $01, $08, $0020, $0150      ; ABDC
    PLACE_ACTOR $02, $0B, $0030, $0140      ; ABE3
    PLACE_ACTOR $03, $08, $0030, $0160      ; ABEA
    END_SCRIPT                              ; ABF1
Script_1F:
    REQUIRE_SET $19                         ; ABF2
    REQUIRE_CLEAR $1A                       ; ABF4
    SET_FLAG $1A                            ; ABF6
    OP_08 $00, $40, $03                     ; ABF8
    MSG_RANGE $00, $CC, $05                 ; ABFC
    OP_08 $02, $20, $01                     ; AC00
    HIDE_ACTORS {$02}                       ; AC04
    MSG_RANGE $00, $D1, $01                 ; AC07
    PARTY_ADD $02, $05                      ; AC0B
    END_SCRIPT                              ; AC0E
Script_20:
    REQUIRE_SET $1A                         ; AC0F
    REQUIRE_CLEAR $1B                       ; AC11
    PLACE_ACTOR $02, $0B, $0020, $0090      ; AC13
    PLACE_ACTOR $03, $0B, $0020, $00A0      ; AC1A
    PLACE_ACTOR $04, $0B, $0020, $00B0      ; AC21
    END_SCRIPT                              ; AC28
Script_21:
    REQUIRE_SET $1A                         ; AC29
    REQUIRE_CLEAR $1B                       ; AC2B
    SET_FLAG $1B                            ; AC2D
    OP_08 $00, $10, $01                     ; AC2F
    MSG_RANGE $0E, $6C, $01                 ; AC33
    OP_08 $03, $10, $00                     ; AC37
    OP_08 $02, $10, $00                     ; AC3B
    OP_0F $00                               ; AC3F
    OP_0E $02                               ; AC41
    OP_0E $03                               ; AC43
    OP_16 $02, $03, $11                     ; AC45
    OP_08 $02, $80, $00                     ; AC49
    OP_08 $03, $80, $00                     ; AC4D
    OP_16 $02, $03, $88                     ; AC51
    OP_16 $02, $03, $88                     ; AC55
    OP_16 $02, $03, $88                     ; AC59
    OP_16 $02, $03, $88                     ; AC5D
    OP_08 $02, $10, $00                     ; AC61
    OP_16 $02, $03, $18                     ; AC65
    OP_08 $03, $10, $00                     ; AC69
    OP_16 $02, $03, $11                     ; AC6D
    OP_16 $02, $03, $11                     ; AC71
    OP_16 $02, $03, $11                     ; AC75
    OP_16 $02, $03, $11                     ; AC79
    OP_08 $02, $80, $00                     ; AC7D
    WAIT $14                                ; AC81
    OP_0F $02                               ; AC83
    HIDE_ACTORS {$02}                       ; AC85
    OP_08 $03, $10, $01                     ; AC88
    OP_08 $03, $80, $00                     ; AC8C
    WAIT $14                                ; AC90
    OP_0F $03                               ; AC92
    HIDE_ACTORS {$03}                       ; AC94
    OP_08 $04, $80, $01                     ; AC97
    OP_08 $04, $20, $00                     ; AC9B
    MSG_RANGE $0E, $6D, $01                 ; AC9F
    OP_08 $04, $10, $01                     ; ACA3
    OP_08 $04, $80, $05                     ; ACA7
    OP_08 $04, $10, $05                     ; ACAB
    OP_08 $04, $40, $00                     ; ACAF
    OP_0E $00                               ; ACB3
    END_SCRIPT                              ; ACB5
Script_22:
    REQUIRE_SET $1A                         ; ACB6
    REQUIRE_CLEAR $1B                       ; ACB8
    PLACE_ACTOR $01, $02, $0020, $0150      ; ACBA
    PLACE_ACTOR $03, $0B, $0040, $0150      ; ACC1
    END_SCRIPT                              ; ACC8
Script_23:
    REQUIRE_CLEAR $1C                       ; ACC9
    PLACE_ACTOR $06, $0B, $0090, $0090      ; ACCB
    PLACE_ACTOR $05, $05, $00A0, $00A0      ; ACD2
    END_SCRIPT                              ; ACD9
Script_24:
    REQUIRE_CLEAR $1C                       ; ACDA
    SET_FLAG $1C                            ; ACDC
    PLACE_ACTOR $01, $05, $0080, $0000      ; ACDE
    OP_08 $01, $40, $08                     ; ACE5
    MSG_LIST $00, {$DB, $DC}                ; ACE9
    OP_08 $01, $40, $01                     ; ACEE
    OP_0F $00                               ; ACF2
    OP_0E $06                               ; ACF4
    OP_0E $01                               ; ACF6
    OP_16 $01, $06, $42                     ; ACF8
    OP_08 $06, $40, $00                     ; ACFC
    OP_08 $01, $10, $00                     ; AD00
    MSG_RANGE $00, $DD, $02                 ; AD04
    OP_08 $05, $80, $00                     ; AD08
    MSG_RANGE $00, $DF, $04                 ; AD0C
    OP_08 $05, $20, $00                     ; AD10
    MSG_RANGE $00, $E3, $03                 ; AD14
    OP_08 $01, $40, $03                     ; AD18
    HIDE_ACTORS {$01}                       ; AD1C
    OP_08 $06, $40, $04                     ; AD1F
    HIDE_ACTORS {$06}                       ; AD23
    END_SCRIPT                              ; AD26
; unused: two bytes after the END of Script_24
    .byte $FF,$FF                                                   ; AD27
Script_25:
    REQUIRE_CLEAR $1D                       ; AD29
    PLACE_ACTOR $01, $02, $0060, $0050      ; AD2B
    PLACE_ACTOR $04, $02, $0060, $0080      ; AD32
    PLACE_ACTOR $06, $0B, $00A0, $0050      ; AD39
    END_SCRIPT                              ; AD40
Script_26:
    REQUIRE_CLEAR $1D                       ; AD41
    SET_FLAG $1D                            ; AD43
    OP_08 $00, $40, $01                     ; AD45
    MSG_RANGE $00, $E6, $0A                 ; AD49
    FADE_OUT                                ; AD4D
    FADE_IN                                 ; AD4E
    FADE_OUT                                ; AD4F
    FADE_IN                                 ; AD50
    FADE_OUT                                ; AD51
    FADE_IN                                 ; AD52
    FADE_OUT                                ; AD53
    FADE_IN                                 ; AD54
    MSG_RANGE $00, $F0, $02                 ; AD55
    PLACE_ACTOR $03, $08, $0080, $00E0      ; AD59
    OP_08 $03, $80, $04                     ; AD60
    OP_08 $01, $10, $01                     ; AD64
    OP_08 $01, $40, $00                     ; AD68
    OP_08 $06, $20, $01                     ; AD6C
    OP_08 $06, $40, $00                     ; AD70
    OP_08 $04, $10, $01                     ; AD74
    OP_08 $04, $40, $00                     ; AD78
    MSG_RANGE $00, $F2, $05                 ; AD7C
    OP_08 $03, $40, $04                     ; AD80
    HIDE_ACTORS {$03}                       ; AD84
    OP_08 $04, $10, $01                     ; AD87
    OP_08 $04, $40, $05                     ; AD8B
    HIDE_ACTORS {$04}                       ; AD8F
    OP_08 $01, $10, $01                     ; AD92
    OP_08 $01, $40, $08                     ; AD96
    HIDE_ACTORS {$01}                       ; AD9A
    OP_08 $06, $20, $01                     ; AD9D
    OP_08 $06, $40, $08                     ; ADA1
    HIDE_ACTORS {$06}                       ; ADA5
    END_SCRIPT                              ; ADA8
Script_27:
    REQUIRE_CLEAR $1E                       ; ADA9
    PLACE_ACTOR $01, $08, $0070, $0070      ; ADAB
    PLACE_ACTOR $04, $08, $0080, $0080      ; ADB2
    PLACE_ACTOR $06, $08, $0090, $0070      ; ADB9
    PLACE_ACTOR $02, $08, $0070, $0080      ; ADC0
    PLACE_ACTOR $03, $08, $0090, $0080      ; ADC7
    END_SCRIPT                              ; ADCE
    .res 45, $30                                                    ; ADCF
    .byte $FF                                                       ; ADFC
Script_28:
    REQUIRE_CLEAR $1E                       ; ADFD
    SET_FLAG $1E                            ; ADFF
    OP_08 $00, $40, $04                     ; AE01
    MSG_RANGE $00, $F7, $04                 ; AE05
    MSG_RANGE $01, $00, $03                 ; AE09
    OP_08 $06, $10, $02                     ; AE0D
    HIDE_ACTORS {$06}                       ; AE11
    OP_08 $00, $40, $01                     ; AE14
    OP_08 $00, $20, $00                     ; AE18
    OP_08 $01, $10, $00                     ; AE1C
    MSG_RANGE $01, $03, $02                 ; AE20
    OP_08 $00, $10, $03                     ; AE24
    HIDE_ACTORS {$00}                       ; AE28
    OP_08 $01, $40, $00                     ; AE2B
    MSG_LIST $01, {$05}                     ; AE2F
    OP_08 $01, $20, $02                     ; AE33
    HIDE_ACTORS {$01}                       ; AE37
    PARTY_ADD $01, $05                      ; AE3A
    PARTY_ADD $02, $05                      ; AE3D
    TAKE_DOOR $02                           ; AE40
    END_SCRIPT                              ; AE42
Script_29:
    REQUIRE_CLEAR $1F                       ; AE43
    PLACE_ACTOR $01, $0B, $0080, $0700      ; AE45
    END_SCRIPT                              ; AE4C
Script_2A:
    REQUIRE_CLEAR $1F                       ; AE4D
    SET_FLAG $1F                            ; AE4F
    MSG_LIST $01, {$06}                     ; AE51
    OP_08 $01, $20, $01                     ; AE55
    HIDE_ACTORS {$01}                       ; AE59
    END_SCRIPT                              ; AE5C
Script_2B:
    REQUIRE_CLEAR $21                       ; AE5D
    PLACE_ACTOR $03, $05, $0660, $0070      ; AE5F
    PLACE_ACTOR $04, $05, $0670, $0070      ; AE66
    PLACE_ACTOR $05, $05, $0680, $0070      ; AE6D
    END_SCRIPT                              ; AE74
Script_2C:
    REQUIRE_CLEAR $22                       ; AE75
    SET_FLAG $22                            ; AE77
    OP_08 $00, $40, $01                     ; AE79
    PLACE_ACTOR $01, $05, $0100, $00F0      ; AE7D
    OP_08 $01, $40, $01                     ; AE84
    OP_08 $01, $10, $01                     ; AE88
    OP_08 $01, $20, $00                     ; AE8C
    PLACE_ACTOR $02, $05, $0100, $00F0      ; AE90
    OP_08 $02, $40, $01                     ; AE97
    OP_08 $02, $80, $00                     ; AE9B
    MSG_RANGE $01, $11, $02                 ; AE9F
    OP_08 $00, $40, $01                     ; AEA3
    HIDE_ACTORS {$02}                       ; AEA7
    OP_08 $01, $20, $01                     ; AEAA
    HIDE_ACTORS {$01}                       ; AEAE
    END_SCRIPT                              ; AEB1
Script_2D:
    REQUIRE_CLEAR $23                       ; AEB2
    PLACE_ACTOR $03, $01, $00F0, $0020      ; AEB4
    PLACE_ACTOR $04, $01, $0100, $0020      ; AEBB
    PLACE_ACTOR $05, $01, $0110, $0020      ; AEC2
    PLACE_ACTOR $06, $01, $00F0, $0030      ; AEC9
    PLACE_ACTOR $07, $01, $0100, $0030      ; AED0
    PLACE_ACTOR $08, $01, $0110, $0030      ; AED7
    END_SCRIPT                              ; AEDE
Script_2E:
    REQUIRE_SET $25                         ; AEDF
    REQUIRE_CLEAR $26                       ; AEE1
    PLACE_ACTOR $01, $08, $0068, $0080      ; AEE3
    PLACE_ACTOR $02, $08, $0078, $0080      ; AEEA
    END_SCRIPT                              ; AEF1
Script_2F:
    REQUIRE_SET $25                         ; AEF2
    REQUIRE_CLEAR $26                       ; AEF4
    SET_FLAG $26                            ; AEF6
    MSG_RANGE $01, $36, $0A                 ; AEF8
    OP_18 $06, $06, $06, $06, $06, $06      ; AEFC
    OP_08 $00, $40, $01                     ; AF03
    OP_08 $00, $10, $00                     ; AF07
    WAIT $32                                ; AF0B
    OP_08 $00, $80, $00                     ; AF0D
    WAIT $32                                ; AF11
    FADE_OUT                                ; AF13
    PARTY_REMOVE $01                        ; AF14
    PARTY_REMOVE $02                        ; AF16
    TAKE_DOOR $00                           ; AF18
    END_SCRIPT                              ; AF1A
Script_30:
    REQUIRE_CLEAR $27                       ; AF1B
    HIDE_ACTORS {$00}                       ; AF1D
    OP_08 $00, $80, $00                     ; AF20
    END_SCRIPT                              ; AF24
Script_31:
    REQUIRE_CLEAR $27                       ; AF25
    SET_FLAG $27                            ; AF27
    MSG_RANGE $01, $40, $0E                 ; AF29
    TAKE_DOOR $00                           ; AF2D
    END_SCRIPT                              ; AF2F
Script_32:
    REQUIRE_CLEAR $28                       ; AF30
    PLACE_ACTOR $01, $0B, $0080, $0070      ; AF32
    END_SCRIPT                              ; AF39
Script_33:
    REQUIRE_CLEAR $28                       ; AF3A
    SET_FLAG $28                            ; AF3C
    MSG_RANGE $01, $4E, $11                 ; AF3E
    PLACE_ACTOR $02, $08, $0070, $00E0      ; AF42
    OP_08 $02, $80, $04                     ; AF49
    MSG_RANGE $01, $5F, $01                 ; AF4D
    OP_08 $00, $40, $01                     ; AF51
    OP_08 $01, $40, $00                     ; AF55
    MSG_RANGE $01, $60, $01                 ; AF59
    OP_08 $01, $40, $01                     ; AF5D
    OP_08 $01, $20, $00                     ; AF61
    OP_08 $00, $10, $00                     ; AF65
    MSG_RANGE $01, $61, $05                 ; AF69
    PARTY_ADD $03, $05                      ; AF6D
    MSG_RANGE $01, $66, $01                 ; AF70
    OP_08 $00, $40, $00                     ; AF74
    OP_08 $01, $40, $00                     ; AF78
    MSG_RANGE $01, $67, $03                 ; AF7C
    PLACE_ACTOR $03, $08, $0070, $00E0      ; AF80
    OP_08 $03, $80, $03                     ; AF87
    OP_08 $03, $10, $01                     ; AF8B
    OP_08 $03, $80, $01                     ; AF8F
    PLACE_ACTOR $04, $08, $0070, $00E0      ; AF93
    OP_08 $04, $80, $01                     ; AF9A
    PLACE_ACTOR $05, $08, $0070, $00E0      ; AF9E
    OP_0F $00                               ; AFA5
    OP_0E $04                               ; AFA7
    OP_0E $05                               ; AFA9
    OP_16 $04, $05, $88                     ; AFAB
    OP_16 $04, $05, $88                     ; AFAF
    OP_08 $04, $10, $00                     ; AFB3
    OP_16 $04, $05, $18                     ; AFB7
    OP_08 $04, $80, $00                     ; AFBB
    OP_0F $04                               ; AFBF
    OP_0F $05                               ; AFC1
    OP_0E $00                               ; AFC3
    MSG_RANGE $01, $6A, $05                 ; AFC5
    OP_08 $01, $80, $00                     ; AFC9
    OP_08 $00, $80, $00                     ; AFCD
    OP_0E $01                               ; AFD1
    OP_16 $00, $01, $88                     ; AFD3
    OP_16 $00, $01, $88                     ; AFD7
    OP_08 $01, $40, $00                     ; AFDB
    OP_08 $00, $40, $00                     ; AFDF
    OP_0F $01                               ; AFE3
    OP_0F $00                               ; AFE5
    OP_0E $02                               ; AFE7
    OP_0E $03                               ; AFE9
    OP_16 $02, $03, $88                     ; AFEB
    OP_16 $02, $03, $88                     ; AFEF
    OP_0F $02                               ; AFF3
    OP_0F $03                               ; AFF5
    OP_0E $04                               ; AFF7
    OP_0E $05                               ; AFF9
    OP_16 $04, $05, $88                     ; AFFB
    OP_16 $04, $05, $88                     ; AFFF
    OP_0F $04                               ; B003
    OP_0F $05                               ; B005
    OP_0E $00                               ; B007
    MSG_RANGE $01, $6F, $06                 ; B009
    OP_08 $00, $40, $00                     ; B00D
    OP_08 $00, $40, $00                     ; B011
    BATTLE $08, $00, $FE                    ; B015
    HIDE_ACTORS {$02, $03, $04, $05}        ; B019
    FADE_IN                                 ; B01F
    OP_08 $01, $20, $00                     ; B020
    MSG_RANGE $01, $78, $01                 ; B024
    OP_08 $01, $20, $01                     ; B028
    HIDE_ACTORS {$01}                       ; B02C
    END_SCRIPT                              ; B02F
Script_34:
    REQUIRE_CLEAR $29                       ; B030
    SET_FLAG $29                            ; B032
    OP_08 $00, $40, $00                     ; B034
    PLACE_ACTOR $01, $02, $0060, $0040      ; B038
    OP_08 $01, $10, $01                     ; B03F
    OP_08 $01, $20, $00                     ; B043
    OP_08 $00, $10, $00                     ; B047
    MSG_RANGE $01, $79, $10                 ; B04B
    OP_08 $01, $20, $01                     ; B04F
    HIDE_ACTORS {$01}                       ; B053
    OP_08 $01, $40, $00                     ; B056
    END_SCRIPT                              ; B05A
Script_35:
    REQUIRE_CLEAR $2A                       ; B05B
    SET_FLAG $2A                            ; B05D
    PLACE_ACTOR $01, $0B, $01F0, $0140      ; B05F
    OP_08 $01, $20, $01                     ; B066
    OP_08 $01, $10, $00                     ; B06A
    MSG_RANGE $01, $89, $01                 ; B06E
    OP_08 $00, $20, $01                     ; B072
    HIDE_ACTORS {$01}                       ; B076
    END_SCRIPT                              ; B079
Script_36:
    REQUIRE_CLEAR $2B                       ; B07A
    SET_FLAG $2B                            ; B07C
    OP_08 $00, $80, $04                     ; B07E
    PLACE_ACTOR $01, $08, $0080, $00A0      ; B082
    OP_08 $01, $80, $01                     ; B089
    MSG_LIST $01, {$8A}                     ; B08D
    OP_08 $02, $20, $04                     ; B091
    OP_08 $02, $40, $00                     ; B095
    OP_0E $01                               ; B099
    OP_16 $01, $00, $88                     ; B09B
    OP_16 $01, $00, $88                     ; B09F
    OP_0F $01                               ; B0A3
    OP_08 $00, $20, $01                     ; B0A5
    OP_08 $00, $80, $01                     ; B0A9
    MSG_RANGE $01, $8B, $03                 ; B0AD
    OP_08 $02, $20, $01                     ; B0B1
    OP_08 $02, $40, $00                     ; B0B5
    MSG_RANGE $01, $8E, $01                 ; B0B9
    OP_08 $02, $20, $03                     ; B0BD
    OP_08 $02, $80, $05                     ; B0C1
    HIDE_ACTORS {$02}                       ; B0C5
    OP_08 $01, $20, $00                     ; B0C8
    MSG_LIST $01, {$8F}                     ; B0CC
    OP_08 $00, $10, $00                     ; B0D0
    MSG_RANGE $01, $90, $0B                 ; B0D4
    PLACE_ACTOR $02, $05, $0040, $0010      ; B0D8
    OP_08 $02, $40, $05                     ; B0DF
    OP_08 $02, $10, $04                     ; B0E3
    OP_08 $02, $40, $00                     ; B0E7
    OP_08 $00, $80, $00                     ; B0EB
    OP_08 $01, $80, $00                     ; B0EF
    MSG_RANGE $01, $9B, $03                 ; B0F3
    OP_08 $01, $10, $01                     ; B0F7
    OP_08 $01, $80, $02                     ; B0FB
    OP_08 $01, $20, $02                     ; B0FF
    OP_08 $01, $40, $01                     ; B103
    OP_08 $01, $20, $03                     ; B107
    OP_08 $01, $80, $05                     ; B10B
    HIDE_ACTORS {$01}                       ; B10F
    PARTY_REMOVE $03                        ; B112
    OP_08 $02, $20, $01                     ; B114
    OP_08 $02, $40, $00                     ; B118
    MSG_RANGE $01, $9E, $03                 ; B11C
    END_SCRIPT                              ; B120
Script_37:
    REQUIRE_CLEAR $2C                       ; B121
    PLACE_ACTOR $01, $0B, $00C0, $04F0      ; B123
    END_SCRIPT                              ; B12A
Script_38:
    REQUIRE_SET $2C                         ; B12B
    REQUIRE_CLEAR $2D                       ; B12D
    SET_FLAG $2D                            ; B12F
    END_SCRIPT                              ; B131
Script_39:
    REQUIRE_SET $2F                         ; B132
    REQUIRE_CLEAR $30                       ; B134
    SET_FLAG $30                            ; B136
    PLACE_ACTOR $01, $02, $0000, $0140      ; B138
    OP_08 $01, $10, $01                     ; B13F
    OP_08 $01, $20, $00                     ; B143
    MSG_LIST $01, {$C5}                     ; B147
    OP_08 $01, $20, $01                     ; B14B
    HIDE_ACTORS {$01}                       ; B14F
    END_SCRIPT                              ; B152
Script_3A:
    REQUIRE_SET $33                         ; B153
    REQUIRE_CLEAR $34                       ; B155
    SET_FLAG $34                            ; B157
    OP_08 $00, $80, $04                     ; B159
    PLACE_ACTOR $03, $0B, $0080, $0180      ; B15D
    OP_08 $00, $20, $00                     ; B164
    OP_08 $03, $20, $02                     ; B168
    MSG_RANGE $01, $EA, $0A                 ; B16C
    OP_08 $03, $10, $01                     ; B170
    MSG_RANGE $01, $F4, $01                 ; B174
    OP_08 $03, $10, $01                     ; B178
    HIDE_ACTORS {$03}                       ; B17C
    OP_08 $00, $40, $00                     ; B17F
    END_SCRIPT                              ; B183
Script_3B:
    REQUIRE_SET $34                         ; B184
    REQUIRE_CLEAR $35                       ; B186
    PLACE_ACTOR $04, $02, $0040, $0330      ; B188
    END_SCRIPT                              ; B18F
Script_3C:
    REQUIRE_SET $34                         ; B190
    REQUIRE_CLEAR $35                       ; B192
    SET_FLAG $35                            ; B194
    PLACE_ACTOR $03, $08, $0040, $03A0      ; B196
    OP_08 $03, $80, $01                     ; B19D
    OP_0E $03                               ; B1A1
    OP_16 $03, $00, $88                     ; B1A3
    OP_16 $03, $00, $88                     ; B1A7
    OP_16 $03, $00, $88                     ; B1AB
    OP_16 $03, $00, $88                     ; B1AF
    OP_16 $03, $00, $88                     ; B1B3
    OP_0F $03                               ; B1B7
    MSG_RANGE $01, $F5, $01                 ; B1B9
    OP_08 $04, $40, $00                     ; B1BD
    MSG_RANGE $01, $F6, $05                 ; B1C1
    OP_08 $00, $40, $01                     ; B1C5
    MSG_RANGE $02, $00, $08                 ; B1C9
    OP_08 $04, $20, $01                     ; B1CD
    OP_08 $04, $40, $04                     ; B1D1
    OP_08 $04, $10, $01                     ; B1D5
    OP_08 $04, $40, $03                     ; B1D9
    HIDE_ACTORS {$04}                       ; B1DD
    OP_08 $00, $80, $00                     ; B1E0
    OP_08 $03, $40, $02                     ; B1E4
    HIDE_ACTORS {$03}                       ; B1E8
    OP_08 $00, $40, $00                     ; B1EB
    END_SCRIPT                              ; B1EF
Script_3D:
    REQUIRE_SET $35                         ; B1F0
    PLACE_ACTOR $04, $05, $0080, $0160      ; B1F2
    END_SCRIPT                              ; B1F9
Script_3E:
    REQUIRE_SET $35                         ; B1FA
    REQUIRE_CLEAR $36                       ; B1FC
    SET_FLAG $36                            ; B1FE
    OP_08 $00, $80, $02                     ; B200
    PLACE_ACTOR $03, $08, $0080, $01A0      ; B204
    OP_08 $03, $80, $01                     ; B20B
    OP_0E $03                               ; B20F
    OP_16 $03, $00, $88                     ; B211
    OP_16 $03, $00, $88                     ; B215
    MSG_RANGE $02, $08, $01                 ; B219
    OP_0F $03                               ; B21D
    OP_08 $00, $10, $01                     ; B21F
    OP_08 $00, $80, $05                     ; B223
    OP_08 $00, $20, $05                     ; B227
    MSG_RANGE $02, $09, $03                 ; B22B
    OP_2A $00, $06                          ; B22F
    OP_08 $00, $10, $04                     ; B232
    OP_08 $00, $40, $02                     ; B236
    OP_08 $04, $20, $01                     ; B23A
    OP_08 $04, $80, $01                     ; B23E
    OP_08 $04, $10, $00                     ; B242
    OP_08 $03, $80, $01                     ; B246
    MSG_RANGE $02, $0C, $0A                 ; B24A
    MSG_RANGE $02, $16, $02                 ; B24E
    OP_08 $03, $20, $02                     ; B252
    OP_08 $03, $80, $03                     ; B256
    OP_08 $03, $20, $03                     ; B25A
    OP_08 $03, $10, $00                     ; B25E
    MSG_RANGE $02, $18, $01                 ; B262
    OP_2A $03, $05                          ; B266
    OP_08 $03, $10, $05                     ; B269
    OP_08 $03, $40, $01                     ; B26D
    OP_08 $00, $80, $00                     ; B271
    MSG_RANGE $02, $19, $03                 ; B275
    OP_08 $03, $40, $01                     ; B279
    HIDE_ACTORS {$03}                       ; B27D
    OP_08 $00, $40, $00                     ; B280
    END_SCRIPT                              ; B284
    .byte $FF                                                       ; B285
Script_3F:
    REQUIRE_SET $36                         ; B286
    REQUIRE_CLEAR $3B                       ; B288
    OP_2A $00, $06                          ; B28A
    END_SCRIPT                              ; B28D
Script_40:
    REQUIRE_SET $36                         ; B28E
    REQUIRE_CLEAR $3B                       ; B290
    OP_2A $00, $03                          ; B292
    END_SCRIPT                              ; B295
Script_41:
    REQUIRE_CLEAR $38                       ; B296
    PLACE_ACTOR $02, $05, $0080, $0160      ; B298
    END_SCRIPT                              ; B29F
Script_42:
    REQUIRE_CLEAR $38                       ; B2A0
    SET_FLAG $38                            ; B2A2
    OP_08 $00, $80, $03                     ; B2A4
    PLACE_ACTOR $01, $08, $0080, $01A0      ; B2A8
    OP_08 $01, $80, $01                     ; B2AF
    OP_0E $01                               ; B2B3
    OP_16 $01, $00, $88                     ; B2B5
    OP_16 $01, $00, $88                     ; B2B9
    MSG_LIST $02, {$1D}                     ; B2BD
    OP_08 $02, $80, $07                     ; B2C1
    HIDE_ACTORS {$02}                       ; B2C5
    OP_0F $01                               ; B2C8
    OP_08 $01, $40, $00                     ; B2CA
    MSG_RANGE $02, $1E, $01                 ; B2CE
    OP_08 $00, $80, $01                     ; B2D2
    HIDE_ACTORS {$01}                       ; B2D6
    END_SCRIPT                              ; B2D9
Script_43:
    REQUIRE_CLEAR $39                       ; B2DA
    PLACE_ACTOR $01, $05, $0030, $0140      ; B2DC
    END_SCRIPT                              ; B2E3
Script_44:
    REQUIRE_SET $39                         ; B2E4
    REQUIRE_CLEAR $3A                       ; B2E6
    PLACE_ACTOR $04, $05, $0070, $0040      ; B2E8
    PLACE_ACTOR $05, $05, $0060, $0040      ; B2EF
    PLACE_ACTOR $06, $05, $0080, $0040      ; B2F6
    END_SCRIPT                              ; B2FD
Script_45:
    REQUIRE_SET $39                         ; B2FE
    REQUIRE_CLEAR $3A                       ; B300
    SET_FLAG $3A                            ; B302
    PARTY_REMOVE $03                        ; B304
    OP_08 $00, $80, $05                     ; B306
    MSG_LIST $03, {$00}                     ; B30A
    PLACE_ACTOR $01, $02, $0070, $0070      ; B30E
    PLACE_ACTOR $02, $0B, $0070, $0070      ; B315
    OP_0F $00                               ; B31C
    OP_0E $01                               ; B31E
    OP_0E $02                               ; B320
    OP_16 $01, $02, $12                     ; B322
    OP_08 $01, $80, $00                     ; B326
    OP_08 $02, $80, $00                     ; B32A
    OP_0F $01                               ; B32E
    OP_0F $02                               ; B330
    OP_0E $00                               ; B332
    MSG_LIST $03, {$01}                     ; B334
    OP_08 $04, $40, $02                     ; B338
    OP_08 $04, $20, $01                     ; B33C
    OP_08 $04, $40, $00                     ; B340
    WAIT $1E                                ; B344
    MSG_LIST $03, {$02}                     ; B346
    OP_08 $04, $10, $02                     ; B34A
    OP_08 $04, $40, $00                     ; B34E
    WAIT $32                                ; B352
    MSG_LIST $03, {$03}                     ; B354
    OP_08 $04, $20, $01                     ; B358
    OP_08 $04, $40, $00                     ; B35C
    WAIT $1E                                ; B360
    MSG_LIST $03, {$04}                     ; B362
    OP_08 $04, $10, $01                     ; B366
    OP_08 $04, $40, $00                     ; B36A
    MSG_LIST $03, {$05, $06}                ; B36E
    OP_08 $04, $80, $00                     ; B373
    MSG_LIST $03, {$07, $08}                ; B377
    OP_08 $04, $40, $00                     ; B37C
    MSG_LIST $03, {$09}                     ; B380
    TAKE_DOOR $00                           ; B384
    END_SCRIPT                              ; B386
Script_46:
    REQUIRE_SET $3A                         ; B387
    REQUIRE_CLEAR $3B                       ; B389
    OP_2A $00, $03                          ; B38B
    PLACE_ACTOR $05, $05, $0050, $0260      ; B38E
    PLACE_ACTOR $06, $05, $00B0, $0260      ; B395
    PLACE_ACTOR $07, $08, $0080, $0280      ; B39C
    END_SCRIPT                              ; B3A3
Script_47:
    REQUIRE_SET $3A                         ; B3A4
    REQUIRE_CLEAR $3B                       ; B3A6
    SET_FLAG $3B                            ; B3A8
    MSG_LIST $03, {$0A}                     ; B3AA
    END_SCRIPT                              ; B3AE
Script_48:
    REQUIRE_SET $3B                         ; B3AF
    REQUIRE_CLEAR $3C                       ; B3B1
    PLACE_ACTOR $02, $05, $0040, $0150      ; B3B3
    PLACE_ACTOR $05, $08, $0030, $0160      ; B3BA
    PLACE_ACTOR $06, $08, $0040, $0160      ; B3C1
    PLACE_ACTOR $07, $08, $0050, $0160      ; B3C8
    END_SCRIPT                              ; B3CF
Script_49:
    REQUIRE_SET $3B                         ; B3D0
    REQUIRE_CLEAR $3C                       ; B3D2
    SET_FLAG $3C                            ; B3D4
    OP_08 $00, $20, $03                     ; B3D6
    MSG_RANGE $03, $16, $04                 ; B3DA
    OP_08 $00, $20, $06                     ; B3DE
    BATTLE $0B, $00, $FF                    ; B3E2
    HIDE_ACTORS {$05, $06, $07}             ; B3E6
    FADE_IN                                 ; B3EB
    OP_0E $02                               ; B3EC
    OP_16 $00, $02, $24                     ; B3EE
    OP_08 $02, $10, $00                     ; B3F2
    OP_0F $02                               ; B3F6
    MSG_LIST $03, {$1A, $1B}                ; B3F8
    OP_08 $02, $10, $01                     ; B3FD
    HIDE_ACTORS {$02}                       ; B401
    OP_08 $00, $10, $00                     ; B404
    TAKE_DOOR $00                           ; B408
    END_SCRIPT                              ; B40A
Script_4A:
    REQUIRE_SET $3C                         ; B40B
    REQUIRE_CLEAR $3D                       ; B40D
    HIDE_ACTORS {$00}                       ; B40F
    PLACE_ACTOR $04, $05, $0070, $0050      ; B412
    PLACE_ACTOR $01, $08, $0070, $0060      ; B419
    END_SCRIPT                              ; B420
Script_4B:
    REQUIRE_SET $3C                         ; B421
    REQUIRE_CLEAR $3D                       ; B423
    SET_FLAG $3D                            ; B425
    MSG_RANGE $03, $1C, $05                 ; B427
    PLACE_ACTOR $00, $08, $0070, $00C0      ; B42B
    OP_0E $00                               ; B432
    PLACE_ACTOR $02, $08, $0070, $00C0      ; B434
    OP_08 $00, $80, $01                     ; B43B
    OP_0E $02                               ; B43F
    OP_16 $00, $02, $88                     ; B441
    OP_16 $00, $02, $88                     ; B445
    OP_16 $00, $02, $88                     ; B449
    OP_16 $00, $02, $88                     ; B44D
    OP_0F $00                               ; B451
    OP_08 $01, $20, $00                     ; B453
    OP_08 $02, $10, $00                     ; B457
    OP_16 $01, $02, $21                     ; B45B
    OP_08 $01, $40, $00                     ; B45F
    OP_08 $02, $80, $00                     ; B463
    OP_16 $01, $02, $48                     ; B467
    OP_08 $01, $80, $00                     ; B46B
    MSG_RANGE $03, $21, $15                 ; B46F
    OP_08 $01, $10, $00                     ; B473
    OP_08 $00, $20, $00                     ; B477
    MSG_RANGE $03, $36, $03                 ; B47B
    OP_08 $00, $80, $00                     ; B47F
    OP_08 $01, $80, $00                     ; B483
    MSG_RANGE $03, $39, $04                 ; B487
    FADE_IN                                 ; B48B
    FADE_IN                                 ; B48C
    FADE_IN                                 ; B48D
    FADE_IN                                 ; B48E
    FADE_IN                                 ; B48F
    FADE_IN                                 ; B490
    PARTY_ADD $02, $05                      ; B491
    PARTY_ADD $03, $05                      ; B494
    TAKE_DOOR $01                           ; B497
    END_SCRIPT                              ; B499
Script_4C:
    REQUIRE_SET $3D                         ; B49A
    REQUIRE_CLEAR $3E                       ; B49C
    HIDE_ACTORS {$00}                       ; B49E
    PLACE_ACTOR $05, $05, $0080, $0090      ; B4A1
    PLACE_ACTOR $07, $08, $0080, $0120      ; B4A8
    PLACE_ACTOR $08, $0B, $0090, $00A0      ; B4AF
    END_SCRIPT                              ; B4B6
Script_4D:
    REQUIRE_SET $3D                         ; B4B7
    REQUIRE_CLEAR $3E                       ; B4B9
    SET_FLAG $3E                            ; B4BB
    OP_08 $07, $80, $06                     ; B4BD
    MSG_RANGE $03, $3D, $04                 ; B4C1
    OP_08 $05, $40, $01                     ; B4C5
    OP_08 $05, $10, $00                     ; B4C9
    MSG_RANGE $03, $41, $04                 ; B4CD
    OP_08 $05, $40, $00                     ; B4D1
    OP_08 $07, $40, $06                     ; B4D5
    HIDE_ACTORS {$07}                       ; B4D9
    OP_08 $05, $10, $00                     ; B4DC
    MSG_LIST $03, {$45}                     ; B4E0
    OP_08 $08, $40, $09                     ; B4E4
    HIDE_ACTORS {$08}                       ; B4E8
    OP_08 $05, $40, $00                     ; B4EB
    MSG_LIST $03, {$46}                     ; B4EF
    TAKE_DOOR $00                           ; B4F3
    END_SCRIPT                              ; B4F5
Script_4E:
    REQUIRE_SET $3E                         ; B4F6
    REQUIRE_CLEAR $3F                       ; B4F8
    PLACE_ACTOR $01, $02, $0020, $0240      ; B4FA
    PLACE_ACTOR $02, $02, $0020, $0250      ; B501
    END_SCRIPT                              ; B508
Script_4F:
    REQUIRE_SET $3E                         ; B509
    REQUIRE_CLEAR $3F                       ; B50B
    SET_FLAG $3F                            ; B50D
    MSG_LIST $03, {$47}                     ; B50F
    OP_08 $01, $20, $00                     ; B513
    MSG_LIST $03, {$48}                     ; B517
    OP_08 $00, $40, $01                     ; B51B
    OP_08 $00, $10, $00                     ; B51F
    OP_08 $02, $20, $00                     ; B523
    MSG_RANGE $03, $49, $03                 ; B527
    MSG_RANGE $03, $4E, $03                 ; B52B
    OP_08 $02, $20, $01                     ; B52F
    HIDE_ACTORS {$02}                       ; B533
    OP_08 $00, $80, $00                     ; B536
    OP_0E $01                               ; B53A
    OP_16 $00, $01, $82                     ; B53C
    OP_0F $01                               ; B540
    HIDE_ACTORS {$01}                       ; B542
    OP_08 $00, $10, $01                     ; B545
    MSG_LIST $03, {$4C, $4D}                ; B549
    END_SCRIPT                              ; B54E
Script_50:
    REQUIRE_SET $3F                         ; B54F
    REQUIRE_CLEAR $40                       ; B551
    SET_FLAG $40                            ; B553
    OP_08 $00, $40, $01                     ; B555
    PLACE_ACTOR $01, $05, $0060, $0030      ; B559
    OP_08 $01, $40, $01                     ; B560
    OP_08 $01, $10, $00                     ; B564
    PLACE_ACTOR $02, $05, $0060, $0030      ; B568
    OP_0F $00                               ; B56F
    OP_0E $01                               ; B571
    OP_0E $02                               ; B573
    OP_16 $01, $02, $14                     ; B575
    OP_08 $01, $20, $00                     ; B579
    OP_08 $02, $20, $01                     ; B57D
    OP_08 $02, $10, $00                     ; B581
    MSG_RANGE $03, $51, $03                 ; B585
    OP_16 $01, $02, $21                     ; B589
    OP_0F $01                               ; B58D
    HIDE_ACTORS {$01}                       ; B58F
    OP_0F $02                               ; B592
    OP_0E $00                               ; B594
    OP_08 $02, $80, $01                     ; B596
    HIDE_ACTORS {$02}                       ; B59A
    END_SCRIPT                              ; B59D
Script_51:
    REQUIRE_SET $41                         ; B59E
    HIDE_ACTORS {$02, $03, $04}             ; B5A0
    END_SCRIPT                              ; B5A5
Script_52:
    REQUIRE_SET $41                         ; B5A6
    REQUIRE_CLEAR $44                       ; B5A8
    PLACE_ACTOR $04, $00, $0050, $0230      ; B5AA
    PLACE_ACTOR $03, $00, $0050, $0420      ; B5B1
    PLACE_ACTOR $01, $05, $0070, $0800      ; B5B8
    END_SCRIPT                              ; B5BF
Script_53:
    REQUIRE_SET $41                         ; B5C0
    REQUIRE_CLEAR $44                       ; B5C2
    REQUIRE_SET $45                         ; B5C4
    SET_FLAG $44                            ; B5C6
    PLACE_ACTOR $02, $08, $0070, $0810      ; B5C8
    OP_08 $00, $20, $01                     ; B5CF
    OP_08 $00, $80, $00                     ; B5D3
    MSG_RANGE $03, $6D, $02                 ; B5D7
    OP_08 $01, $10, $00                     ; B5DB
    OP_08 $00, $10, $00                     ; B5DF
    OP_08 $02, $10, $00                     ; B5E3
    PLACE_ACTOR $06, $0B, $00F0, $0840      ; B5E7
    OP_08 $06, $20, $05                     ; B5EE
    OP_08 $06, $80, $05                     ; B5F2
    PLACE_ACTOR $05, $0B, $0090, $07F0      ; B5F6
    OP_08 $05, $20, $01                     ; B5FD
    OP_08 $05, $80, $01                     ; B601
    OP_08 $00, $80, $01                     ; B605
    OP_08 $01, $80, $00                     ; B609
    OP_08 $02, $80, $00                     ; B60D
    WAIT $1E                                ; B611
    OP_08 $05, $20, $01                     ; B613
    OP_08 $05, $80, $00                     ; B617
    WAIT $1E                                ; B61B
    OP_08 $05, $40, $00                     ; B61D
    MSG_RANGE $03, $6F, $03                 ; B621
    PARTY_ADD $01, $05                      ; B625
    PARTY_ADD $02, $05                      ; B628
    BATTLE $0C, $00, $00                    ; B62B
    MSG_LIST $03, {$72}                     ; B62F
    OP_08 $05, $10, $03                     ; B633
    HIDE_ACTORS {$05}                       ; B637
    OP_08 $02, $20, $02                     ; B63A
    OP_08 $02, $80, $03                     ; B63E
    OP_08 $02, $10, $02                     ; B642
    OP_08 $02, $80, $00                     ; B646
    WAIT $1E                                ; B64A
    OP_08 $02, $10, $01                     ; B64C
    OP_08 $02, $80, $00                     ; B650
    WAIT $1E                                ; B654
    OP_08 $02, $40, $00                     ; B656
    MSG_LIST $03, {$73}                     ; B65A
    WALK_AS_PLAYER $00, $80, $02                     ; B65E
    OP_08 $00, $10, $01                     ; B662
    OP_08 $02, $20, $00                     ; B666
    OP_08 $00, $80, $00                     ; B66A
    WAIT $1E                                ; B66E
    MSG_LIST $03, {$74}                     ; B670
    OP_08 $06, $80, $06                     ; B674
    OP_08 $06, $20, $02                     ; B678
    MSG_RANGE $03, $75, $01                 ; B67C
    OP_08 $02, $80, $00                     ; B680
    MSG_RANGE $03, $76, $02                 ; B684
    OP_08 $01, $80, $01                     ; B688
    MSG_RANGE $03, $78, $0A                 ; B68C
    OP_08 $06, $80, $01                     ; B690
    HIDE_ACTORS {$06}                       ; B694
    OP_18 $03, $05, $04, $04, $04, $04      ; B697
    FADE_OUT                                ; B69E
    WAIT $14                                ; B69F
    TAKE_DOOR $00                           ; B6A1
    END_SCRIPT                              ; B6A3
Script_54:
    REQUIRE_CLEAR $46                       ; B6A4
    REQUIRE_SET $44                         ; B6A6
    PLACE_ACTOR $02, $0B, $0080, $09C0      ; B6A8
    PLACE_ACTOR $01, $02, $00A0, $09E0      ; B6AF
    END_SCRIPT                              ; B6B6
Script_55:
    REQUIRE_SET $44                         ; B6B7
    REQUIRE_CLEAR $46                       ; B6B9
    SET_FLAG $46                            ; B6BB
    MSG_RANGE $03, $82, $02                 ; B6BD
    TAKE_DOOR $02                           ; B6C1
    END_SCRIPT                              ; B6C3
Script_56:
    REQUIRE_SET $46                         ; B6C4
    REQUIRE_CLEAR $47                       ; B6C6
    PLACE_ACTOR $03, $08, $00B0, $0050      ; B6C8
    PLACE_ACTOR $04, $02, $00A0, $0040      ; B6CF
    END_SCRIPT                              ; B6D6
Script_57:
    REQUIRE_SET $46                         ; B6D7
    REQUIRE_CLEAR $47                       ; B6D9
    SET_FLAG $47                            ; B6DB
    MSG_RANGE $03, $84, $26                 ; B6DD
    OP_0F $00                               ; B6E1
    OP_0E $04                               ; B6E3
    OP_0E $03                               ; B6E5
    OP_08 $03, $10, $00                     ; B6E7
    OP_16 $03, $04, $11                     ; B6EB
    OP_08 $03, $80, $00                     ; B6EF
    OP_16 $03, $04, $81                     ; B6F3
    OP_0F $03                               ; B6F7
    OP_0F $04                               ; B6F9
    HIDE_ACTORS {$03, $04}                  ; B6FB
    OP_0E $00                               ; B6FF
    END_SCRIPT                              ; B701
Script_58:
    REQUIRE_SET $47                         ; B702
    REQUIRE_CLEAR $48                       ; B704
    SET_FLAG $48                            ; B706
    OP_08 $00, $80, $08                     ; B708
    OP_08 $00, $10, $00                     ; B70C
    PLACE_ACTOR $03, $08, $0080, $0060      ; B710
    PLACE_ACTOR $04, $05, $0080, $0060      ; B717
    OP_0F $00                               ; B71E
    OP_0E $04                               ; B720
    OP_0E $03                               ; B722
    OP_16 $03, $04, $84                     ; B724
    OP_0E $00                               ; B728
    OP_0F $03                               ; B72A
    OP_0F $04                               ; B72C
    OP_08 $03, $10, $00                     ; B72E
    OP_08 $04, $10, $00                     ; B732
    OP_08 $02, $20, $03                     ; B736
    MSG_RANGE $03, $AA, $17                 ; B73A
    OP_08 $03, $20, $01                     ; B73E
    OP_08 $03, $40, $01                     ; B742
    OP_08 $03, $20, $03                     ; B746
    OP_08 $03, $80, $05                     ; B74A
    HIDE_ACTORS {$03}                       ; B74E
    MSG_RANGE $03, $C1, $02                 ; B751
    OP_08 $00, $20, $04                     ; B755
    OP_08 $00, $80, $05                     ; B759
    HIDE_ACTORS {$00}                       ; B75D
    TAKE_DOOR $00                           ; B760
    END_SCRIPT                              ; B762
Script_59:
    REQUIRE_SET $48                         ; B763
    REQUIRE_CLEAR $4A                       ; B765
    PLACE_ACTOR $0A, $03, $0090, $04F0      ; B767
    PLACE_ACTOR $03, $02, $0080, $04F0      ; B76E
    END_SCRIPT                              ; B775
Script_5A:
    REQUIRE_SET $48                         ; B776
    REQUIRE_CLEAR $49                       ; B778
    SET_FLAG $49                            ; B77A
    OP_08 $00, $40, $06                     ; B77C
    OP_08 $00, $10, $03                     ; B780
    OP_08 $00, $80, $03                     ; B784
    OP_08 $00, $10, $00                     ; B788
    MSG_RANGE $03, $C3, $02                 ; B78C
    OP_08 $00, $10, $02                     ; B790
    OP_08 $00, $80, $00                     ; B794
    MSG_RANGE $03, $C5, $03                 ; B798
    OP_08 $0A, $40, $00                     ; B79C
    MSG_RANGE $03, $C8, $03                 ; B7A0
    OP_08 $00, $20, $02                     ; B7A4
    OP_08 $00, $40, $03                     ; B7A8
    OP_08 $00, $20, $01                     ; B7AC
    END_SCRIPT                              ; B7B0
Script_5B:
    REQUIRE_SET $49                         ; B7B1
    REQUIRE_CLEAR $4A                       ; B7B3
    PLACE_ACTOR $04, $0B, $0060, $0060      ; B7B5
    END_SCRIPT                              ; B7BC
Script_5C:
    REQUIRE_SET $49                         ; B7BD
    REQUIRE_CLEAR $4A                       ; B7BF
    SET_FLAG $4A                            ; B7C1
    OP_0E $04                               ; B7C3
    OP_16 $00, $04, $42                     ; B7C5
    OP_08 $04, $80, $00                     ; B7C9
    OP_16 $00, $04, $48                     ; B7CD
    OP_16 $00, $04, $48                     ; B7D1
    OP_08 $00, $10, $00                     ; B7D5
    OP_08 $04, $20, $00                     ; B7D9
    MSG_RANGE $03, $CB, $05                 ; B7DD
    OP_0F $04                               ; B7E1
    OP_08 $00, $10, $01                     ; B7E3
    OP_08 $00, $40, $00                     ; B7E7
    HIDE_ACTORS {$04}                       ; B7EB
    PLACE_ACTOR $03, $05, $0040, $0010      ; B7EE
    OP_08 $03, $40, $05                     ; B7F5
    OP_08 $03, $10, $00                     ; B7F9
    OP_0E $03                               ; B7FD
    OP_16 $03, $00, $14                     ; B7FF
    OP_16 $03, $00, $14                     ; B803
    OP_08 $00, $10, $00                     ; B807
    OP_16 $03, $00, $11                     ; B80B
    OP_16 $03, $00, $11                     ; B80F
    OP_16 $03, $00, $11                     ; B813
    OP_0F $00                               ; B817
    OP_0E $02                               ; B819
    OP_08 $02, $20, $00                     ; B81B
    OP_16 $02, $03, $21                     ; B81F
    MSG_RANGE $03, $D0, $04                 ; B823
    OP_08 $03, $20, $02                     ; B827
    HIDE_ACTORS {$03}                       ; B82B
    END_SCRIPT                              ; B82E
Script_5D:
    REQUIRE_SET $4A                         ; B82F
    REQUIRE_CLEAR $4B                       ; B831
    SET_FLAG $4B                            ; B833
    OP_08 $00, $40, $00                     ; B835
    PLACE_ACTOR $06, $02, $0110, $00A0      ; B839
    PLACE_ACTOR $05, $0B, $0110, $00A0      ; B840
    OP_0F $00                               ; B847
    OP_0E $06                               ; B849
    OP_0E $05                               ; B84B
    OP_16 $06, $05, $12                     ; B84D
    OP_08 $06, $20, $00                     ; B851
    OP_08 $05, $10, $00                     ; B855
    OP_08 $06, $20, $00                     ; B859
    OP_08 $06, $20, $00                     ; B85D
    OP_08 $05, $10, $00                     ; B861
    MSG_RANGE $03, $D4, $02                 ; B865
    OP_0E $00                               ; B869
    OP_0F $06                               ; B86B
    OP_0F $05                               ; B86D
    OP_08 $06, $20, $01                     ; B86F
    HIDE_ACTORS {$06}                       ; B873
    OP_08 $05, $10, $01                     ; B876
    HIDE_ACTORS {$05}                       ; B87A
    WALK_AS_PLAYER $00, $40, $01                     ; B87D
    PARTY_ADD $01, $05                      ; B881
    PARTY_ADD $02, $05                      ; B884
    END_SCRIPT                              ; B887
Script_5E:
    REQUIRE_SET $4B                         ; B888
    REQUIRE_CLEAR $4C                       ; B88A
    OP_08 $00, $80, $06                     ; B88C
    MSG_RANGE $03, $D6, $06                 ; B890
    YESNO_CONTINUE $03, $DC, $FF            ; B894
    MSG_RANGE $03, $DF, $01                 ; B898
    TAKE_GIL $2C, $01, $00, $0E, $19        ; B89C
    GIVE_KEY_ITEM $12                       ; B8A2
    SET_FLAG $4C                            ; B8A4
    END_SCRIPT                              ; B8A6
Script_5F:
    REQUIRE_SET $4B                         ; B8A7
    REQUIRE_CLEAR $4D                       ; B8A9
    SET_FLAG $4D                            ; B8AB
    OP_08 $00, $10, $07                     ; B8AD
    OP_08 $00, $80, $02                     ; B8B1
    PLACE_ACTOR $01, $02, $0070, $0720      ; B8B5
    PLACE_ACTOR $02, $0B, $0070, $0720      ; B8BC
    OP_0F $00                               ; B8C3
    OP_0E $01                               ; B8C5
    OP_0E $02                               ; B8C7
    OP_16 $01, $02, $12                     ; B8C9
    OP_08 $01, $80, $00                     ; B8CD
    OP_08 $02, $80, $00                     ; B8D1
    MSG_RANGE $03, $E1, $09                 ; B8D5
    OP_08 $01, $20, $00                     ; B8D9
    OP_08 $02, $10, $00                     ; B8DD
    OP_16 $01, $02, $21                     ; B8E1
    OP_0F $01                               ; B8E5
    OP_0F $02                               ; B8E7
    OP_0E $00                               ; B8E9
    HIDE_ACTORS {$01, $02}                  ; B8EB
    END_SCRIPT                              ; B8EF
Script_60:
    REQUIRE_SET $4E                         ; B8F0
    REQUIRE_CLEAR $50                       ; B8F2
    SET_FLAG $50                            ; B8F4
    OP_08 $00, $20, $01                     ; B8F6
    OP_08 $00, $80, $03                     ; B8FA
    OP_08 $00, $20, $00                     ; B8FE
    PLACE_ACTOR $01, $08, $00B0, $0080      ; B902
    PLACE_ACTOR $02, $0B, $00B0, $0080      ; B909
    OP_0F $00                               ; B910
    OP_0E $01                               ; B912
    OP_0E $02                               ; B914
    OP_16 $01, $02, $82                     ; B916
    OP_08 $01, $40, $00                     ; B91A
    OP_08 $02, $10, $00                     ; B91E
    MSG_RANGE $03, $EE, $03                 ; B922
    OP_08 $02, $20, $00                     ; B926
    OP_08 $02, $20, $00                     ; B92A
    OP_08 $01, $20, $00                     ; B92E
    OP_16 $01, $02, $22                     ; B932
    MSG_LIST $03, {$F1}                     ; B936
    OP_08 $01, $40, $01                     ; B93A
    OP_08 $01, $20, $00                     ; B93E
    OP_08 $01, $20, $00                     ; B942
    OP_08 $02, $10, $00                     ; B946
    MSG_RANGE $03, $F2, $04                 ; B94A
    OP_0F $01                               ; B94E
    OP_0F $02                               ; B950
    OP_0E $00                               ; B952
    OP_08 $01, $10, $00                     ; B954
    OP_08 $02, $10, $00                     ; B958
    OP_08 $00, $20, $00                     ; B95C
    YESNO_GOTO $03, $F6, $61, $FF           ; B960
    MSG_RANGE $03, $F8, $02                 ; B965
    OP_08 $00, $20, $01                     ; B969
    HIDE_ACTORS {$01}                       ; B96D
    OP_08 $00, $20, $01                     ; B970
    HIDE_ACTORS {$02}                       ; B974
    OP_08 $00, $20, $03                     ; B977
    OP_08 $00, $80, $01                     ; B97B
    OP_08 $07, $40, $00                     ; B97F
    OP_08 $08, $40, $00                     ; B983
    MSG_LIST $03, {$FA}                     ; B987
    MSG_LIST $04, {$00}                     ; B98B
    OP_08 $07, $10, $00                     ; B98F
    MSG_LIST $04, {$01}                     ; B993
    OP_0F $00                               ; B997
    OP_0E $05                               ; B999
    OP_0E $06                               ; B99B
    OP_16 $05, $06, $12                     ; B99D
    OP_08 $05, $40, $00                     ; B9A1
    OP_08 $06, $40, $00                     ; B9A5
    MSG_LIST $04, {$02}                     ; B9A9
    OP_08 $07, $40, $00                     ; B9AD
    OP_0F $05                               ; B9B1
    OP_0F $06                               ; B9B3
    OP_0E $00                               ; B9B5
    BATTLE $0D, $00, $00                    ; B9B7
    HIDE_ACTORS {$05, $06, $07, $08}        ; B9BB
    SET_FLAG $51                            ; B9C1
    OP_08 $00, $80, $03                     ; B9C3
    TAKE_DOOR $00                           ; B9C7
    END_SCRIPT                              ; B9C9
Script_61:
    MSG_LIST $04, {$05, $06}                ; B9CA
    OP_08 $01, $10, $01                     ; B9CF
    OP_08 $02, $10, $02                     ; B9D3
    HIDE_ACTORS {$01, $02}                  ; B9D7
    OP_08 $00, $10, $02                     ; B9DB
    OP_08 $00, $80, $06                     ; B9DF
    HIDE_ACTORS {$05, $06, $07, $08}        ; B9E3
    INC_COUNTER                             ; B9E9
    TAKE_DOOR $01                           ; B9EA
    END_SCRIPT                              ; B9EC
Script_62:
    REQUIRE_SET $51                         ; B9ED
    HIDE_ACTORS {$05, $06, $07, $08}        ; B9EF
    END_SCRIPT                              ; B9F5
Script_63:
    REQUIRE_CLEAR $51                       ; B9F6
    REQUIRE_CLEAR $52                       ; B9F8
    REQUIRE_COUNTER $14                     ; B9FA
    SET_FLAG $52                            ; B9FC
    PLACE_ACTOR $01, $02, $0030, $0050      ; B9FE
    PLACE_ACTOR $02, $05, $0030, $0050      ; BA05
    OP_0F $00                               ; BA0C
    OP_0E $01                               ; BA0E
    OP_0E $02                               ; BA10
    OP_16 $01, $02, $14                     ; BA12
    OP_08 $01, $40, $00                     ; BA16
    OP_08 $02, $80, $00                     ; BA1A
    MSG_RANGE $04, $0C, $17                 ; BA1E
    OP_08 $01, $20, $00                     ; BA22
    OP_16 $01, $02, $28                     ; BA26
    OP_0E $00                               ; BA2A
    OP_0F $01                               ; BA2C
    OP_0F $02                               ; BA2E
    HIDE_ACTORS {$01, $02}                  ; BA30
    END_SCRIPT                              ; BA34
Script_64:
    REQUIRE_CLEAR $51                       ; BA35
    REQUIRE_CLEAR $53                       ; BA37
    REQUIRE_COUNTER $1E                     ; BA39
    SET_FLAG $53                            ; BA3B
    PLACE_ACTOR $01, $02, $0030, $0050      ; BA3D
    PLACE_ACTOR $02, $05, $0030, $0050      ; BA44
    OP_0F $00                               ; BA4B
    OP_0E $01                               ; BA4D
    OP_0E $02                               ; BA4F
    OP_16 $01, $02, $14                     ; BA51
    OP_08 $01, $40, $00                     ; BA55
    OP_08 $02, $80, $00                     ; BA59
    MSG_RANGE $04, $23, $05                 ; BA5D
    OP_08 $01, $20, $00                     ; BA61
    OP_16 $01, $02, $28                     ; BA65
    OP_0E $00                               ; BA69
    OP_0F $01                               ; BA6B
    OP_0F $02                               ; BA6D
    HIDE_ACTORS {$01, $02}                  ; BA6F
    END_SCRIPT                              ; BA73
Script_65:
    REQUIRE_CLEAR $51                       ; BA74
    REQUIRE_CLEAR $54                       ; BA76
    REQUIRE_COUNTER $28                     ; BA78
    SET_FLAG $54                            ; BA7A
    PLACE_ACTOR $01, $02, $0030, $0050      ; BA7C
    PLACE_ACTOR $02, $05, $0030, $0050      ; BA83
    OP_0F $00                               ; BA8A
    OP_0E $01                               ; BA8C
    OP_0E $02                               ; BA8E
    OP_16 $01, $02, $14                     ; BA90
    OP_08 $01, $40, $00                     ; BA94
    OP_08 $02, $80, $00                     ; BA98
    MSG_RANGE $04, $28, $07                 ; BA9C
    OP_08 $01, $20, $00                     ; BAA0
    OP_16 $01, $02, $28                     ; BAA4
    OP_0E $00                               ; BAA8
    OP_0F $01                               ; BAAA
    OP_0F $02                               ; BAAC
    HIDE_ACTORS {$01, $02}                  ; BAAE
    END_SCRIPT                              ; BAB2
Script_66:
    REQUIRE_CLEAR $51                       ; BAB3
    REQUIRE_CLEAR $55                       ; BAB5
    REQUIRE_COUNTER $3B                     ; BAB7
    SET_FLAG $55                            ; BAB9
    OP_08 $00, $40, $01                     ; BABB
    PLACE_ACTOR $01, $02, $0030, $0220      ; BABF
    PLACE_ACTOR $02, $0B, $0030, $0220      ; BAC6
    OP_0F $00                               ; BACD
    OP_0E $01                               ; BACF
    OP_0E $02                               ; BAD1
    OP_16 $01, $02, $12                     ; BAD3
    OP_08 $01, $40, $00                     ; BAD7
    OP_08 $02, $40, $00                     ; BADB
    OP_16 $01, $02, $44                     ; BADF
    OP_08 $01, $20, $00                     ; BAE3
    OP_08 $02, $10, $00                     ; BAE7
    MSG_RANGE $04, $2F, $02                 ; BAEB
    OP_16 $01, $02, $21                     ; BAEF
    OP_0E $00                               ; BAF3
    OP_0F $01                               ; BAF5
    OP_0F $02                               ; BAF7
    OP_08 $00, $40, $01                     ; BAF9
    HIDE_ACTORS {$01, $02}                  ; BAFD
    END_SCRIPT                              ; BB01
Script_67:
    REQUIRE_CLEAR $56                       ; BB02
    PLACE_ACTOR $05, $05, $00B0, $0250      ; BB04
    PLACE_ACTOR $06, $05, $00D0, $0250      ; BB0B
    END_SCRIPT                              ; BB12
Script_68:
    REQUIRE_SET $56                         ; BB13
    REQUIRE_CLEAR $57                       ; BB15
    SET_FLAG $57                            ; BB17
    OP_08 $00, $80, $02                     ; BB19
    OP_08 $00, $20, $02                     ; BB1D
    PLACE_ACTOR $01, $0B, $0100, $00C0      ; BB21
    OP_08 $01, $20, $01                     ; BB28
    OP_08 $01, $10, $00                     ; BB2C
    PLACE_ACTOR $02, $05, $0100, $00C0      ; BB30
    OP_08 $02, $40, $01                     ; BB37
    OP_08 $02, $80, $00                     ; BB3B
    MSG_RANGE $04, $34, $02                 ; BB3F
    OP_08 $01, $10, $01                     ; BB43
    HIDE_ACTORS {$01}                       ; BB47
    OP_08 $02, $80, $01                     ; BB4A
    HIDE_ACTORS {$02}                       ; BB4E
    END_SCRIPT                              ; BB51
Script_69:
    SET_FLAG $65                            ; BB52
    SET_FLAG $66                            ; BB54
    END_SCRIPT                              ; BB56
Script_6A:
    REQUIRE_CLEAR $6A                       ; BB57
    PLACE_ACTOR $03, $05, $00F0, $0050      ; BB59
    PLACE_ACTOR $04, $02, $00D0, $0060      ; BB60
    PLACE_ACTOR $05, $02, $00D0, $0070      ; BB67
    PLACE_ACTOR $06, $0B, $0110, $0060      ; BB6E
    PLACE_ACTOR $07, $0B, $0110, $0070      ; BB75
    END_SCRIPT                              ; BB7C
Script_6B:
    REQUIRE_SET $6A                         ; BB7D
    REQUIRE_CLEAR $6B                       ; BB7F
    PLACE_ACTOR $03, $0B, $0050, $00E0      ; BB81
    PLACE_ACTOR $04, $0B, $0060, $00F0      ; BB88
    PLACE_ACTOR $05, $02, $0020, $00E0      ; BB8F
    END_SCRIPT                              ; BB96
Script_6C:
    REQUIRE_SET $6C                         ; BB97
    REQUIRE_CLEAR $6D                       ; BB99
    PLACE_ACTOR $06, $02, $0050, $0110      ; BB9B
    PLACE_ACTOR $03, $0B, $0060, $0110      ; BBA2
    END_SCRIPT                              ; BBA9
Script_6D:
    REQUIRE_CLEAR $70                       ; BBAA
    PLACE_ACTOR $05, $0B, $01A0, $00F0      ; BBAC
    END_SCRIPT                              ; BBB3
Script_6E:
    REQUIRE_CLEAR $70                       ; BBB4
    SET_FLAG $70                            ; BBB6
    OP_0F $00                               ; BBB8
    MOVE $10, $05                           ; BBBA
    OP_08 $00, $80, $02                     ; BBBD
    OP_0E $00                               ; BBC1
    OP_08 $00, $10, $00                     ; BBC3
    OP_08 $05, $20, $03                     ; BBC7
    MSG_RANGE $04, $AA, $04                 ; BBCB
    WAIT $1E                                ; BBCF
    TAKE_DOOR $00                           ; BBD1
    OP_0E $FF                               ; BBD3
Script_6F:
    REQUIRE_SET $70                         ; BBD5
    REQUIRE_CLEAR $71                       ; BBD7
    PLACE_ACTOR $01, $02, $0090, $00C0      ; BBD9
    PLACE_ACTOR $02, $02, $0070, $00C0      ; BBE0
    PLACE_ACTOR $03, $02, $0060, $00C0      ; BBE7
    PLACE_ACTOR $05, $05, $0080, $0090      ; BBEE
    PLACE_ACTOR $07, $05, $0060, $00A0      ; BBF5
    PLACE_ACTOR $08, $08, $00A0, $00A0      ; BBFC
    END_SCRIPT                              ; BC03
Script_70:
    REQUIRE_SET $70                         ; BC04
    REQUIRE_CLEAR $71                       ; BC06
    SET_FLAG $71                            ; BC08
    WAIT $1E                                ; BC0A
    OP_08 $00, $10, $00                     ; BC0C
    MSG_RANGE $04, $AE, $01                 ; BC10
    OP_08 $00, $80, $00                     ; BC14
    MSG_RANGE $04, $AF, $0B                 ; BC18
    OP_08 $08, $80, $00                     ; BC1C
    MSG_RANGE $04, $BA, $03                 ; BC20
    TAKE_DOOR $01                           ; BC24
    END_SCRIPT                              ; BC26
Script_71:
    REQUIRE_CLEAR $72                       ; BC27
    PLACE_ACTOR $01, $05, $01B0, $00A0      ; BC29
    PLACE_ACTOR $02, $0B, $0170, $00A0      ; BC30
    PLACE_ACTOR $03, $05, $0110, $00A0      ; BC37
    PLACE_ACTOR $04, $08, $01D0, $00B0      ; BC3E
    PLACE_ACTOR $05, $00, $0030, $0160      ; BC45
    PLACE_ACTOR $07, $00, $0040, $0160      ; BC4C
    PLACE_ACTOR $08, $00, $0050, $0160      ; BC53
    PLACE_ACTOR $09, $00, $0170, $0090      ; BC5A
    PLACE_ACTOR $0A, $00, $0120, $0090      ; BC61
    PLACE_ACTOR $0B, $00, $01C0, $0090      ; BC68
    PLACE_ACTOR $06, $00, $0140, $0070      ; BC6F
    END_SCRIPT                              ; BC76
Script_72:
    REQUIRE_CLEAR $72                       ; BC77
    SET_FLAG $72                            ; BC79
    MSG_RANGE $04, $BD, $03                 ; BC7B
    WAIT $50                                ; BC7F
    MSG_RANGE $04, $C0, $01                 ; BC81
    OP_0F $00                               ; BC85
    MOVE $10, $05                           ; BC87
    MOVE $40, $04                           ; BC8A
    MSG_RANGE $04, $C3, $01                 ; BC8D
    OP_08 $01, $10, $02                     ; BC91
    OP_08 $01, $20, $02                     ; BC95
    MSG_RANGE $04, $C4, $01                 ; BC99
    OP_08 $01, $10, $02                     ; BC9D
    OP_08 $01, $40, $00                     ; BCA1
    MSG_RANGE $04, $C5, $07                 ; BCA5
    WAIT $32                                ; BCA9
    WAIT $32                                ; BCAB
    MOVE $20, $05                           ; BCAD
    OP_08 $03, $10, $00                     ; BCB0
    MSG_RANGE $04, $CC, $01                 ; BCB4
    OP_08 $00, $20, $01                     ; BCB8
    MSG_RANGE $04, $CD, $01                 ; BCBC
    OP_0E $03                               ; BCC0
    WALK_AS_PLAYER $03, $10, $01                     ; BCC2
    MSG_RANGE $04, $CE, $05                 ; BCC6
    OP_08 $02, $40, $01                     ; BCCA
    OP_08 $02, $20, $02                     ; BCCE
    MSG_RANGE $04, $D3, $0B                 ; BCD2
    WAIT $32                                ; BCD6
    MSG_RANGE $04, $DE, $01                 ; BCD8
    WAIT $1E                                ; BCDC
    FADE_OUT                                ; BCDE
    WAIT $64                                ; BCDF
    OP_0F $03                               ; BCE1
    HIDE_ACTORS {$09}                       ; BCE3
    PLACE_ACTOR $06, $01, $0140, $0070      ; BCE6
    OP_08 $00, $40, $00                     ; BCED
    OP_08 $03, $10, $01                     ; BCF1
    PLACE_ACTOR $02, $05, $0180, $00A0      ; BCF5
    FADE_IN                                 ; BCFC
    OP_0F $00                               ; BCFD
    MOVE $10, $05                           ; BCFF
    OP_0E $00                               ; BD02
    OP_08 $00, $10, $02                     ; BD04
    OP_08 $00, $80, $00                     ; BD08
    MSG_RANGE $04, $DF, $01                 ; BD0C
    OP_08 $00, $80, $03                     ; BD10
    OP_08 $00, $20, $00                     ; BD14
    MSG_RANGE $04, $E0, $01                 ; BD18
    OP_08 $00, $40, $03                     ; BD1C
    OP_08 $00, $10, $00                     ; BD20
    MSG_RANGE $04, $E1, $01                 ; BD24
    OP_08 $02, $20, $00                     ; BD28
    MSG_RANGE $04, $E2, $02                 ; BD2C
    OP_08 $00, $40, $01                     ; BD30
    OP_08 $00, $80, $00                     ; BD34
    OP_08 $02, $20, $01                     ; BD38
    OP_08 $02, $80, $03                     ; BD3C
    OP_08 $02, $20, $00                     ; BD40
    OP_08 $00, $80, $03                     ; BD44
    OP_08 $00, $10, $01                     ; BD48
    OP_08 $00, $80, $01                     ; BD4C
    OP_08 $00, $20, $00                     ; BD50
    OP_08 $02, $10, $00                     ; BD54
    MSG_RANGE $04, $E4, $02                 ; BD58
    OP_08 $02, $20, $02                     ; BD5C
    MSG_RANGE $04, $E6, $01                 ; BD60
    OP_08 $02, $10, $02                     ; BD64
    MSG_RANGE $04, $E7, $01                 ; BD68
    OP_08 $02, $20, $05                     ; BD6C
    OP_08 $02, $40, $01                     ; BD70
    HIDE_ACTORS {$0A}                       ; BD74
    OP_08 $02, $40, $02                     ; BD77
    OP_08 $02, $10, $00                     ; BD7B
    OP_08 $03, $20, $00                     ; BD7F
    OP_08 $00, $10, $04                     ; BD83
    OP_08 $00, $40, $01                     ; BD87
    HIDE_ACTORS {$0B}                       ; BD8B
    OP_08 $00, $40, $02                     ; BD8E
    OP_08 $00, $10, $00                     ; BD92
    OP_08 $01, $20, $00                     ; BD96
    OP_08 $04, $20, $00                     ; BD9A
    MSG_RANGE $04, $E8, $02                 ; BD9E
    OP_08 $00, $80, $03                     ; BDA2
    OP_08 $00, $10, $01                     ; BDA6
    OP_08 $00, $20, $00                     ; BDAA
    OP_16 $01, $04, $22                     ; BDAE
    OP_08 $01, $80, $03                     ; BDB2
    OP_08 $01, $20, $06                     ; BDB6
    OP_08 $04, $80, $04                     ; BDBA
    OP_08 $04, $20, $07                     ; BDBE
    MSG_RANGE $04, $EA, $02                 ; BDC2
    PARTY_REMOVE $04                        ; BDC6
    OP_08 $04, $20, $05                     ; BDC8
    HIDE_ACTORS {$04}                       ; BDCC
    OP_08 $01, $20, $06                     ; BDCF
    HIDE_ACTORS {$01}                       ; BDD3
    OP_0E $00                               ; BDD6
    OP_08 $00, $20, $0B                     ; BDD8
    OP_08 $00, $40, $02                     ; BDDC
    OP_08 $02, $40, $01                     ; BDE0
    OP_08 $02, $80, $00                     ; BDE4
    OP_08 $00, $40, $01                     ; BDE8
    MSG_RANGE $04, $ED, $01                 ; BDEC
    OP_08 $02, $80, $01                     ; BDF0
    HIDE_ACTORS {$02}                       ; BDF4
    OP_08 $03, $20, $01                     ; BDF7
    HIDE_ACTORS {$03}                       ; BDFB
    MSG_RANGE $04, $EC, $01                 ; BDFE
    PARTY_ADD $02, $05                      ; BE02
    PARTY_ADD $03, $05                      ; BE05
    OP_0F $00                               ; BE08
    MOVE $20, $06                           ; BE0A
    MOVE $80, $05                           ; BE0D
    MOVE $80, $00                           ; BE10
    WAIT $32                                ; BE13
    OP_0E $00                               ; BE15
    WAIT $32                                ; BE17
    OP_08 $00, $80, $03                     ; BE19
    OP_08 $00, $20, $00                     ; BE1D
    OP_08 $00, $20, $00                     ; BE21
    END_SCRIPT                              ; BE25
Script_73:
    REQUIRE_SET $72                         ; BE26
    REQUIRE_CLEAR $73                       ; BE28
    PLACE_ACTOR $06, $00, $0080, $0078      ; BE2A
    PLACE_ACTOR $03, $02, $0090, $00B0      ; BE31
    PLACE_ACTOR $01, $02, $00A0, $00B0      ; BE38
    PLACE_ACTOR $04, $05, $0050, $0040      ; BE3F
    PLACE_ACTOR $09, $01, $0080, $0068      ; BE46
    END_SCRIPT                              ; BE4D
Script_74:
    REQUIRE_SET $73                         ; BE4E
    REQUIRE_CLEAR $74                       ; BE50
    PLACE_ACTOR $05, $0B, $0080, $00B0      ; BE52
    PLACE_ACTOR $06, $02, $0070, $00B0      ; BE59
    PLACE_ACTOR $07, $0B, $00A0, $00A0      ; BE60
    END_SCRIPT                              ; BE67
Script_75:
    REQUIRE_SET $74                         ; BE68
    REQUIRE_CLEAR $75                       ; BE6A
    OP_2A $00, $0A                          ; BE6C
    END_SCRIPT                              ; BE6F
Script_76:
    REQUIRE_SET $75                         ; BE70
    REQUIRE_CLEAR $76                       ; BE72
    SET_FLAG $76                            ; BE74
    BATTLE $10, $00, $FE                    ; BE76
    PARTY_ADD $00, $05                      ; BE7A
    PARTY_REMOVE $01                        ; BE7D
    PARTY_REMOVE $03                        ; BE7F
    PARTY_REMOVE $04                        ; BE81
    TAKE_DOOR $01                           ; BE83
    END_SCRIPT                              ; BE85
Script_77:
    REQUIRE_SET $76                         ; BE86
    REQUIRE_CLEAR $77                       ; BE88
    PLACE_ACTOR $06, $08, $0080, $00B0      ; BE8A
    END_SCRIPT                              ; BE91
Script_78:
    REQUIRE_SET $76                         ; BE92
    REQUIRE_CLEAR $77                       ; BE94
    SET_FLAG $77                            ; BE96
    MSG_RANGE $05, $2F, $05                 ; BE98
    BATTLE $11, $00, $00                    ; BE9C
    MSG_RANGE $05, $34, $01                 ; BEA0
    PLACE_ACTOR $07, $02, $0160, $00B0      ; BEA4
    OP_08 $06, $10, $00                     ; BEAB
    OP_08 $07, $20, $0B                     ; BEAF
    OP_08 $06, $10, $02                     ; BEB3
    OP_08 $06, $10, $00                     ; BEB7
    HIDE_ACTORS {$06}                       ; BEBB
    OP_08 $07, $10, $05                     ; BEBE
    OP_08 $00, $10, $00                     ; BEC2
    OP_08 $07, $40, $06                     ; BEC6
    OP_08 $00, $40, $00                     ; BECA
    OP_08 $07, $10, $00                     ; BECE
    OP_08 $00, $40, $00                     ; BED2
    OP_08 $07, $40, $00                     ; BED6
    HIDE_ACTORS {$07}                       ; BEDA
    END_SCRIPT                              ; BEDD
Script_79:
    REQUIRE_SET $77                         ; BEDE
    REQUIRE_CLEAR $78                       ; BEE0
    PLACE_ACTOR $02, $03, $0080, $0130      ; BEE2
    END_SCRIPT                              ; BEE9
Script_7A:
    REQUIRE_SET $78                         ; BEEA
    REQUIRE_CLEAR $79                       ; BEEC
    PLACE_ACTOR $02, $08, $0060, $00A0      ; BEEE
    PLACE_ACTOR $03, $08, $0050, $00A0      ; BEF5
    PLACE_ACTOR $04, $08, $0070, $00A0      ; BEFC
    END_SCRIPT                              ; BF03
Script_7B:
    REQUIRE_SET $01                         ; BF04
    OP_31 $02                               ; BF06
    END_SCRIPT                              ; BF08
Script_7C:
    REQUIRE_CLEAR $40                       ; BF09
    PLACE_ACTOR $03, $05, $00C0, $0040      ; BF0B
    END_SCRIPT                              ; BF12
Script_7D:
    REQUIRE_SET $2C                         ; BF13
    REQUIRE_CLEAR $2E                       ; BF15
    PLACE_ACTOR $01, $05, $0090, $04E0      ; BF17
    END_SCRIPT                              ; BF1E
Script_7E:
    REQUIRE_CLEAR $4F                       ; BF1F
    PLACE_ACTOR $04, $00, $0070, $0062      ; BF21
    END_SCRIPT                              ; BF28
Script_7F:
    REQUIRE_SET $38                         ; BF29
    REQUIRE_CLEAR $3D                       ; BF2B
    OP_08 $02, $40, $00                     ; BF2D
    MSG_RANGE $0E, $11, $01                 ; BF31
    TAKE_DOOR $00                           ; BF35
    END_SCRIPT                              ; BF37
Script_80:
    REQUIRE_SET $40                         ; BF38
    HIDE_ACTORS {$02}                       ; BF3A
    END_SCRIPT                              ; BF3D
Script_81:
    REQUIRE_SET $4A                         ; BF3E
    REQUIRE_CLEAR $51                       ; BF40
    PLACE_ACTOR $0A, $03, $0090, $04F0      ; BF42
    END_SCRIPT                              ; BF49
Script_82:
    REQUIRE_CLEAR $57                       ; BF4A
    REQUIRE_CLEAR $51                       ; BF4C
    REQUIRE_SET $55                         ; BF4E
    SET_FLAG $51                            ; BF50
    OP_08 $07, $80, $00                     ; BF52
    OP_08 $08, $80, $00                     ; BF56
    OP_08 $07, $10, $00                     ; BF5A
    MSG_LIST $04, {$01}                     ; BF5E
    OP_0F $00                               ; BF62
    OP_0E $05                               ; BF64
    OP_0E $06                               ; BF66
    OP_16 $05, $06, $12                     ; BF68
    MSG_LIST $04, {$02}                     ; BF6C
    OP_0F $05                               ; BF70
    OP_0F $06                               ; BF72
    OP_0E $00                               ; BF74
    BATTLE $0D, $00, $FF                    ; BF76
    HIDE_ACTORS {$05, $06, $07, $08}        ; BF7A
    FADE_IN                                 ; BF80
    END_SCRIPT                              ; BF81
Script_83:
    REQUIRE_SET $6D                         ; BF82
    HIDE_ACTORS {$07}                       ; BF84
    END_SCRIPT                              ; BF87
Script_84:
    REQUIRE_SET $6A                         ; BF88
    REQUIRE_CLEAR $6C                       ; BF8A
    HIDE_ACTORS {$00}                       ; BF8C
    PLACE_ACTOR $03, $08, $01A0, $0110      ; BF8F
    END_SCRIPT                              ; BF96
Script_85:
    REQUIRE_SET $6A                         ; BF97
    REQUIRE_CLEAR $6C                       ; BF99
    SET_FLAG $6C                            ; BF9B
    OP_0E $03                               ; BF9D
    OP_08 $03, $80, $02                     ; BF9F
    OP_08 $03, $20, $02                     ; BFA3
    OP_08 $03, $40, $05                     ; BFA7
    OP_08 $03, $10, $03                     ; BFAB
    HIDE_ACTORS {$03}                       ; BFAF
    PLACE_ACTOR $03, $0B, $0050, $00E0      ; BFB2
    OP_08 $03, $20, $00                     ; BFB9
    OP_08 $03, $20, $00                     ; BFBD
    OP_08 $03, $20, $00                     ; BFC1
    OP_08 $03, $20, $00                     ; BFC5
    OP_08 $03, $20, $00                     ; BFC9
    OP_08 $03, $20, $00                     ; BFCD
    OP_08 $03, $20, $00                     ; BFD1
    OP_08 $03, $20, $00                     ; BFD5
    OP_08 $03, $20, $00                     ; BFD9
    OP_08 $03, $20, $00                     ; BFDD
    OP_08 $03, $20, $00                     ; BFE1
    OP_08 $03, $20, $00                     ; BFE5
    OP_0F $00                               ; BFE9
    PLACE_ACTOR $00, $08, $01A0, $0110      ; BFEB
    OP_0E $00                               ; BFF2
    END_SCRIPT                              ; BFF4
Script_86:
    REQUIRE_SET $73                         ; BFF5
    HIDE_ACTORS {$05, $06, $07, $08}        ; BFF7
    END_SCRIPT                              ; BFFD
Script_87:
    REQUIRE_CLEAR $81                       ; BFFE
    SET_FLAG $81                            ; C000
    PARTY_ADD $00, $05                      ; C002
    PARTY_REMOVE $01                        ; C005
    PARTY_REMOVE $02                        ; C007
    PARTY_REMOVE $03                        ; C009
    PARTY_REMOVE $04                        ; C00B
    PARTY_REMOVE $05                        ; C00D
    PARTY_REMOVE $06                        ; C00F
    OP_08 $00, $40, $03                     ; C011
    PLACE_ACTOR $01, $05, $FFFF, $FFFF      ; C015
    OP_08 $01, $40, $01                     ; C01C
    OP_08 $01, $20, $01                     ; C020
    OP_08 $01, $80, $00                     ; C024
    PLACE_ACTOR $02, $05, $FFFF, $FFFF      ; C028
    OP_08 $02, $40, $01                     ; C02F
    OP_08 $02, $80, $00                     ; C033
    PLACE_ACTOR $03, $02, $FFFF, $FFFF      ; C037
    PLACE_ACTOR $04, $0B, $FFFF, $FFFF      ; C03E
    OP_0F $00                               ; C045
    OP_0E $03                               ; C047
    OP_0E $04                               ; C049
    OP_16 $03, $04, $12                     ; C04B
    OP_08 $03, $40, $01                     ; C04F
    OP_08 $03, $80, $00                     ; C053
    OP_08 $04, $10, $00                     ; C057
    OP_0F $03                               ; C05B
    OP_0F $04                               ; C05D
    OP_0E $00                               ; C05F
    MSG_RANGE $0E, $1C, $01                 ; C061
    END_SCRIPT                              ; C065
Script_88:
    REQUIRE_SET $82                         ; C066
    OP_08 $00, $80, $04                     ; C068
    MSG_RANGE $0E, $24, $01                 ; C06C
    OP_08 $00, $40, $04                     ; C070
    TAKE_DOOR $00                           ; C074
    END_SCRIPT                              ; C076
Script_89:
    REQUIRE_CLEAR $84                       ; C077
    PLACE_ACTOR $01, $05, $0070, $0520      ; C079
    PLACE_ACTOR $02, $05, $0090, $0520      ; C080
    PLACE_ACTOR $03, $05, $0080, $0510      ; C087
    END_SCRIPT                              ; C08E
Script_8A:
    REQUIRE_CLEAR $84                       ; C08F
    SET_FLAG $84                            ; C091
    PLACE_ACTOR $04, $0B, $0080, $0520      ; C093
    OP_08 $00, $80, $04                     ; C09A
    MSG_RANGE $05, $60, $16                 ; C09E
    OP_16 $01, $02, $44                     ; C0A2
    OP_08 $01, $10, $00                     ; C0A6
    OP_08 $02, $20, $00                     ; C0AA
    OP_16 $01, $02, $12                     ; C0AE
    OP_0F $02                               ; C0B2
    HIDE_ACTORS {$01, $02}                  ; C0B4
    OP_0E $00                               ; C0B8
    OP_08 $03, $40, $02                     ; C0BA
    HIDE_ACTORS {$03, $04}                  ; C0BE
    END_SCRIPT                              ; C0C2
Script_8B:
    REQUIRE_CLEAR $85                       ; C0C3
    SET_FLAG $85                            ; C0C5
    OP_08 $00, $80, $08                     ; C0C7
    MSG_RANGE $05, $91, $0F                 ; C0CB
    YESNO_GOTO $05, $A5, $8C, $FF           ; C0CF
    OP_26 $D0, $07, $00, $8D                ; C0D4
    TAKE_GIL $D0, $07, $00, $0E, $25        ; C0D9
    GIVE_KEY_ITEM $13                       ; C0DF
    SET_FLAG $86                            ; C0E1
    MSG_RANGE $0E, $2A, $01                 ; C0E3
    OP_08 $00, $40, $01                     ; C0E7
    END_SCRIPT                              ; C0EB
Script_8C:
    MSG_RANGE $05, $A8, $01                 ; C0EC
    END_SCRIPT                              ; C0F0
Script_8D:
    MSG_RANGE $0E, $25, $03                 ; C0F1
    END_SCRIPT                              ; C0F5
Script_8E:
    REQUIRE_VEHICLE $01                     ; C0F6
    OP_2A $00, $01                          ; C0F8
    END_SCRIPT                              ; C0FB
Script_8F:
    REQUIRE_CLEAR $88                       ; C0FC
    PLACE_ACTOR $06, $00, $0120, $0180      ; C0FE
    PLACE_ACTOR $07, $01, $0130, $0180      ; C105
    PLACE_ACTOR $08, $02, $0140, $0180      ; C10C
    END_SCRIPT                              ; C113
Script_90:
    REQUIRE_CLEAR $88                       ; C114
    SET_FLAG $88                            ; C116
    WALK_AS_PLAYER $00, $80, $01                     ; C118
    PLACE_ACTOR $01, $02, $FFFF, $FFFF      ; C11C
    PLACE_ACTOR $02, $0B, $FFFF, $FFFF      ; C123
    OP_0F $00                               ; C12A
    OP_0E $01                               ; C12C
    OP_0E $02                               ; C12E
    OP_16 $01, $02, $12                     ; C130
    OP_08 $01, $80, $00                     ; C134
    OP_08 $02, $80, $00                     ; C138
    MSG_RANGE $05, $AB, $03                 ; C13C
    OP_08 $01, $20, $00                     ; C140
    OP_08 $02, $10, $00                     ; C144
    OP_16 $01, $02, $21                     ; C148
    OP_0F $01                               ; C14C
    OP_0F $02                               ; C14E
    OP_0E $00                               ; C150
    HIDE_ACTORS {$01, $02}                  ; C152
    END_SCRIPT                              ; C156
Script_91:
    REQUIRE_CLEAR $89                   ; C157
    PLACE_ACTOR $04, $05, $0020, $0350  ; C159
    PLACE_ACTOR $05, $05, $0040, $0350  ; C160
    END_SCRIPT                          ; C167
Script_92:
    REQUIRE_CLEAR $8A                       ; C168
    SET_FLAG $8A                            ; C16A
    OP_08 $00, $20, $02                     ; C16C
    MSG_RANGE $05, $CB, $01                 ; C170
    END_SCRIPT                              ; C174
Script_93:
    REQUIRE_CLEAR $8B                       ; C175
    PLACE_ACTOR $02, $08, $0040, $00C0      ; C177
    END_SCRIPT                              ; C17E
Script_94:
    REQUIRE_SET $8B                         ; C17F
    REQUIRE_CLEAR $8C                       ; C181
    PLACE_ACTOR $04, $05, $0070, $0250      ; C183
    END_SCRIPT                              ; C18A
Script_95:
    REQUIRE_SET $8B                         ; C18B
    REQUIRE_CLEAR $8C                       ; C18D
    SET_FLAG $8C                            ; C18F
    OP_08 $00, $80, $04                     ; C191
    PLACE_ACTOR $05, $02, $FFFF, $FFFF      ; C195
    OP_08 $05, $20, $01                     ; C19C
    OP_08 $05, $80, $00                     ; C1A0
    MSG_RANGE $05, $EB, $01                 ; C1A4
    OP_08 $04, $10, $01                     ; C1A8
    OP_08 $04, $40, $03                     ; C1AC
    OP_08 $04, $20, $01                     ; C1B0
    OP_08 $04, $40, $03                     ; C1B4
    HIDE_ACTORS {$04}                       ; C1B8
    OP_08 $05, $10, $00                     ; C1BB
    OP_08 $00, $20, $00                     ; C1BF
    MSG_RANGE $05, $EC, $02                 ; C1C3
    FADE_OUT                                ; C1C7
    OP_0F $00                               ; C1C8
    PLACE_ACTOR $00, $08, $00A0, $0220      ; C1CA
    PLACE_ACTOR $05, $09, $0080, $0220      ; C1D1
    PLACE_ACTOR $01, $05, $0090, $0250      ; C1D8
    WAIT $32                                ; C1DF
    OP_30                                   ; C1E1
    OP_0E $00                               ; C1E2
    OP_0E $05                               ; C1E4
    OP_2A $00, $04                          ; C1E6
    FADE_IN                                 ; C1E9
    MSG_RANGE $00, $7A, $09                 ; C1EA
    OP_08 $01, $80, $00                     ; C1EE
    MSG_RANGE $00, $83, $01                 ; C1F2
    OP_2A $04, $00                          ; C1F6
    OP_08 $00, $20, $01                     ; C1F9
    OP_08 $00, $40, $02                     ; C1FD
    OP_08 $05, $20, $01                     ; C201
    OP_08 $05, $40, $00                     ; C205
    MSG_RANGE $05, $EE, $04                 ; C209
    OP_08 $05, $40, $09                     ; C20D
    HIDE_ACTORS {$05}                       ; C211
    OP_08 $01, $20, $02                     ; C214
    OP_08 $01, $40, $05                     ; C218
    OP_08 $00, $20, $02                     ; C21C
    OP_08 $00, $80, $00                     ; C220
    WAIT $50                                ; C224
    OP_08 $01, $80, $03                     ; C226
    MSG_RANGE $05, $5F, $01                 ; C22A
    OP_08 $00, $40, $00                     ; C22E
    WAIT $10                                ; C232
    OP_08 $01, $40, $04                     ; C234
    HIDE_ACTORS {$01}                       ; C238
    OP_08 $00, $40, $07                     ; C23B
    HIDE_ACTORS {$00}                       ; C23F
    MOVE $00, $00                           ; C242
    OP_0E $00                               ; C245
    TAKE_DOOR $00                           ; C247
    END_SCRIPT                              ; C249
Script_96:
    REQUIRE_SET $8B                         ; C24A
    REQUIRE_CLEAR $8C                       ; C24C
    OP_0E $00                               ; C24E
    OP_08 $00, $80, $05                     ; C250
    WALK_AS_PLAYER $00, $10, $08                     ; C254
    OP_08 $00, $80, $03                     ; C258
    OP_0F $00                               ; C25C
    TAKE_DOOR $00                           ; C25E
    END_SCRIPT                              ; C260
Script_97:
    REQUIRE_SET $8C                         ; C261
    REQUIRE_CLEAR $8D                       ; C263
    PLACE_ACTOR $01, $04, $0140, $0160      ; C265
    PLACE_ACTOR $02, $0B, $0160, $0170      ; C26C
    PLACE_ACTOR $03, $04, $0150, $0160      ; C273
    PLACE_ACTOR $04, $04, $0160, $0160      ; C27A
    PLACE_ACTOR $05, $08, $00F0, $0170      ; C281
    END_SCRIPT                              ; C288
Script_98:
    REQUIRE_SET $8C                         ; C289
    REQUIRE_CLEAR $8D                       ; C28B
    SET_FLAG $8D                            ; C28D
    MSG_RANGE $05, $F2, $04                 ; C28F
    OP_08 $05, $10, $04                     ; C293
    OP_08 $00, $20, $00                     ; C297
    MSG_RANGE $05, $F6, $05                 ; C29B
    MSG_RANGE $06, $00, $07                 ; C29F
    PARTY_REMOVE $01                        ; C2A3
    PARTY_REMOVE $02                        ; C2A5
    PARTY_REMOVE $03                        ; C2A7
    PARTY_REMOVE $04                        ; C2A9
    OP_08 $05, $40, $05                     ; C2AB
    HIDE_ACTORS {$05}                       ; C2AF
    MSG_RANGE $06, $07, $05                 ; C2B2
    OP_08 $00, $20, $02                     ; C2B6
    OP_08 $00, $40, $06                     ; C2BA
    OP_0E $00                               ; C2BE
    OP_0E $00                               ; C2C0
    TAKE_DOOR $01                           ; C2C2
    END_SCRIPT                              ; C2C4
Script_99:
    REQUIRE_SET $8D                         ; C2C5
    REQUIRE_CLEAR $8E                       ; C2C7
    PLACE_ACTOR $02, $02, $0020, $00D0      ; C2C9
    PLACE_ACTOR $04, $05, $0030, $00C0      ; C2D0
    END_SCRIPT                              ; C2D7
Script_9A:
    REQUIRE_CLEAR $8F                       ; C2D8
    PLACE_ACTOR $02, $02, $0180, $00B0      ; C2DA
    END_SCRIPT                              ; C2E1
Script_9B:
    REQUIRE_CLEAR $8F                       ; C2E2
    OP_08 $02, $10, $06                     ; C2E4
    MSG_RANGE $06, $0E, $01                 ; C2E8
    OP_08 $02, $80, $01                     ; C2EC
    OP_0E $02                               ; C2F0
    OP_08 $02, $10, $06                     ; C2F2
    OP_08 $02, $80, $01                     ; C2F6
    OP_08 $02, $20, $00                     ; C2FA
    OP_08 $00, $80, $02                     ; C2FE
    OP_08 $00, $10, $04                     ; C302
    OP_08 $02, $80, $01                     ; C306
    HIDE_ACTORS {$02}                       ; C30A
    OP_08 $00, $10, $01                     ; C30D
    OP_08 $00, $80, $01                     ; C311
    OP_0E $00                               ; C315
    TAKE_DOOR $00                           ; C317
    END_SCRIPT                              ; C319
Script_9C:
    REQUIRE_CLEAR $8F                       ; C31A
    PLACE_ACTOR $01, $08, $0070, $0470      ; C31C
    END_SCRIPT                              ; C323
Script_9D:
    REQUIRE_CLEAR $8F                       ; C324
    SET_FLAG $8F                            ; C326
    OP_0E $01                               ; C328
    OP_08 $01, $80, $03                     ; C32A
    OP_08 $01, $40, $00                     ; C32E
    OP_08 $00, $80, $03                     ; C332
    MSG_RANGE $06, $0F, $01                 ; C336
    OP_08 $00, $20, $04                     ; C33A
    OP_08 $00, $80, $00                     ; C33E
    MSG_RANGE $06, $10, $04                 ; C342
    OP_2A $00, $03                          ; C346
    OP_08 $00, $10, $05                     ; C349
    OP_08 $00, $80, $01                     ; C34D
    OP_08 $00, $20, $00                     ; C351
    OP_08 $01, $10, $00                     ; C355
    MSG_RANGE $06, $14, $01                 ; C359
    PLACE_ACTOR $02, $08, $0070, $0470      ; C35D
    OP_08 $02, $80, $01                     ; C364
    PLACE_ACTOR $09, $08, $0070, $0470      ; C368
    OP_0F $00                               ; C36F
    OP_0F $01                               ; C371
    OP_0E $02                               ; C373
    OP_0E $09                               ; C375
    OP_16 $02, $09, $88                     ; C377
    OP_08 $02, $10, $00                     ; C37B
    OP_16 $02, $09, $18                     ; C37F
    OP_08 $02, $80, $00                     ; C383
    OP_08 $00, $40, $00                     ; C387
    OP_08 $01, $40, $00                     ; C38B
    MSG_RANGE $06, $15, $02                 ; C38F
    OP_08 $02, $20, $00                     ; C393
    OP_16 $02, $09, $24                     ; C397
    OP_08 $02, $40, $00                     ; C39B
    OP_16 $02, $09, $44                     ; C39F
    HIDE_ACTORS {$09}                       ; C3A3
    OP_08 $02, $40, $02                     ; C3A6
    HIDE_ACTORS {$02}                       ; C3AA
    OP_08 $01, $40, $04                     ; C3AD
    HIDE_ACTORS {$01}                       ; C3B1
    OP_08 $00, $20, $01                     ; C3B4
    OP_0E $00                               ; C3B8
    OP_08 $00, $40, $04                     ; C3BA
    HIDE_ACTORS {$00}                       ; C3BE
    OP_08 $00, $40, $00                     ; C3C1
    OP_08 $00, $40, $00                     ; C3C5
    OP_08 $00, $40, $00                     ; C3C9
    OP_08 $00, $40, $00                     ; C3CD
    OP_08 $00, $40, $00                     ; C3D1
    HIDE_ACTORS {$00}                       ; C3D5
    OP_08 $00, $40, $00                     ; C3D8
    WAIT $01                                ; C3DC
    TAKE_DOOR $00                           ; C3DE
    END_SCRIPT                              ; C3E0
Script_9E:
    REQUIRE_SET $8F                         ; C3E1
    OP_2A $00, $01                          ; C3E3
    END_SCRIPT                              ; C3E6
Script_9F:
    REQUIRE_SET $8F                         ; C3E7
    OP_2A $00, $03                          ; C3E9
    END_SCRIPT                              ; C3EC
Script_A0:
    REQUIRE_CLEAR $90                       ; C3ED
    PLACE_ACTOR $04, $02, $0030, $00A0      ; C3EF
    PLACE_ACTOR $05, $02, $0030, $0090      ; C3F6
    PLACE_ACTOR $06, $0B, $0060, $0090      ; C3FD
    PLACE_ACTOR $02, $05, $0040, $0050      ; C404
    PLACE_ACTOR $03, $05, $0050, $0050      ; C40B
    END_SCRIPT                              ; C412
Script_A1:
    REQUIRE_SET $8F                         ; C413
    REQUIRE_CLEAR $90                       ; C415
    REQUIRE_SET $F5                         ; C417
    PLACE_ACTOR $01, $02, $0070, $0440      ; C419
    END_SCRIPT                              ; C420
Script_A2:
    REQUIRE_SET $8F                         ; C421
    REQUIRE_CLEAR $90                       ; C423
    REQUIRE_SET $F5                         ; C425
    SET_FLAG $90                            ; C427
    MSG_RANGE $06, $24, $03                 ; C429
    OP_08 $01, $40, $04                     ; C42D
    HIDE_ACTORS {$01}                       ; C431
    END_SCRIPT                              ; C434
Script_A3:
    REQUIRE_SET $90                         ; C435
    REQUIRE_CLEAR $91                       ; C437
    PLACE_ACTOR $04, $02, $0030, $00A0      ; C439
    PLACE_ACTOR $05, $02, $0030, $0090      ; C440
    PLACE_ACTOR $06, $0B, $0060, $0090      ; C447
    END_SCRIPT                              ; C44E
Script_A4:
    REQUIRE_SET $90                         ; C44F
    REQUIRE_CLEAR $91                       ; C451
    SET_VEHICLE $02                         ; C453
    OP_2A $00, $02                          ; C455
    END_SCRIPT                              ; C458
Script_A5:
    REQUIRE_SET $90                         ; C459
    REQUIRE_CLEAR $91                       ; C45B
    MOVE $20, $10                           ; C45D
    OP_08 $00, $80, $00                     ; C460
    MOVE $80, $0A                           ; C464
    SET_FLAG $91                            ; C467
    SET_VEHICLE $00                         ; C469
    TAKE_DOOR $00                           ; C46B
    END_SCRIPT                              ; C46D
Script_A6:
    REQUIRE_CLEAR $96                       ; C46E
    PLACE_ACTOR $02, $05, $0120, $0060      ; C470
    PLACE_ACTOR $03, $02, $00A0, $0050      ; C477
    END_SCRIPT                              ; C47E
Script_A7:
    REQUIRE_SET $95                         ; C47F
    REQUIRE_CLEAR $96                       ; C481
    PLACE_ACTOR $04, $08, $0170, $0090      ; C483
    END_SCRIPT                              ; C48A
Script_A8:
    REQUIRE_SET $96                         ; C48B
    HIDE_ACTORS {$02, $03, $07}             ; C48D
    END_SCRIPT                              ; C492
Script_A9:
    REQUIRE_SET $96                         ; C493
    REQUIRE_CLEAR $98                       ; C495
    PLACE_ACTOR $05, $00, $0000, $00F0      ; C497
    PLACE_ACTOR $04, $0B, $0160, $0070      ; C49E
    END_SCRIPT                              ; C4A5
Script_AA:
    REQUIRE_SET $98                         ; C4A6
    REQUIRE_CLEAR $99                       ; C4A8
    SET_VEHICLE $02                         ; C4AA
    OP_2A $00, $02                          ; C4AC
    END_SCRIPT                              ; C4AF
Script_AB:
    REQUIRE_SET $98                         ; C4B0
    REQUIRE_CLEAR $99                       ; C4B2
    MOVE $80, $0B                           ; C4B4
    OP_08 $00, $20, $00                     ; C4B7
    MOVE $20, $02                           ; C4BB
    OP_08 $00, $40, $00                     ; C4BE
    MOVE $40, $01                           ; C4C2
    SET_VEHICLE $00                         ; C4C5
    TAKE_DOOR $01                           ; C4C7
    END_SCRIPT                              ; C4C9
Script_AC:
    REQUIRE_CLEAR $99                       ; C4CA
    PLACE_ACTOR $03, $01, $0230, $0100      ; C4CC
    PLACE_ACTOR $04, $00, $0220, $0110      ; C4D3
    PLACE_ACTOR $05, $01, $0240, $0100      ; C4DA
    PLACE_ACTOR $06, $02, $0240, $0120      ; C4E1
    PLACE_ACTOR $0A, $02, $02A0, $0160      ; C4E8
    END_SCRIPT                              ; C4EF
Script_AD:
    REQUIRE_CLEAR $99                       ; C4F0
    SET_FLAG $99                            ; C4F2
    MSG_RANGE $06, $78, $01                 ; C4F4
    OP_08 $05, $20, $00                     ; C4F8
    MSG_RANGE $06, $79, $01                 ; C4FC
    OP_08 $03, $10, $00                     ; C500
    MSG_RANGE $06, $7A, $01                 ; C504
    MSG_RANGE $06, $7B, $02                 ; C508
    OP_08 $03, $40, $00                     ; C50C
    OP_08 $05, $40, $00                     ; C510
    MSG_RANGE $06, $7D, $05                 ; C514
    HIDE_ACTORS {$03, $04, $05, $06}        ; C518
    OP_0F $00                               ; C51E
    OP_08 $00, $40, $00                     ; C520
    MOVE $40, $0A                           ; C524
    PLACE_ACTOR $01, $08, $0250, $00E0      ; C527
    PLACE_ACTOR $02, $08, $0240, $00E0      ; C52E
    OP_0E $01                               ; C535
    OP_0E $02                               ; C537
    OP_16 $01, $02, $88                     ; C539
    OP_16 $01, $02, $88                     ; C53D
    OP_16 $01, $02, $88                     ; C541
    OP_16 $01, $02, $88                     ; C545
    OP_16 $01, $02, $88                     ; C549
    OP_08 $01, $20, $00                     ; C54D
    OP_08 $02, $10, $00                     ; C551
    MSG_RANGE $06, $83, $09                 ; C555
    OP_08 $01, $10, $05                     ; C559
    OP_08 $01, $20, $00                     ; C55D
    MSG_RANGE $06, $8C, $01                 ; C561
    OP_08 $01, $80, $03                     ; C565
    HIDE_ACTORS {$01}                       ; C569
    WAIT $32                                ; C56C
    OP_08 $02, $10, $06                     ; C56E
    OP_08 $02, $80, $03                     ; C572
    HIDE_ACTORS {$02}                       ; C576
    OP_08 $0A, $40, $03                     ; C579
    OP_08 $0A, $20, $0C                     ; C57D
    HIDE_ACTORS {$0A}                       ; C581
    MOVE $80, $04                           ; C584
    MOVE $20, $03                           ; C587
    OP_0E $00                               ; C58A
    END_SCRIPT                              ; C58C
    .res 56, $30                                                    ; C58D
    .byte $FF                                                       ; C5C5
Script_AE:
    REQUIRE_CLEAR $9B                       ; C5C6
    PLACE_ACTOR $02, $02, $0160, $0090      ; C5C8
    PLACE_ACTOR $03, $08, $0170, $00A0      ; C5CF
    END_SCRIPT                              ; C5D6
Script_AF:
    REQUIRE_CLEAR $9B                       ; C5D7
    SET_FLAG $9B                            ; C5D9
    OP_08 $00, $40, $05                     ; C5DB
    PLACE_ACTOR $01, $05, $FFFF, $FFFF      ; C5DF
    OP_08 $01, $40, $02                     ; C5E6
    OP_08 $02, $10, $01                     ; C5EA
    OP_0F $00                               ; C5EE
    OP_0E $02                               ; C5F0
    OP_0E $03                               ; C5F2
    OP_08 $03, $10, $01                     ; C5F4
    OP_08 $02, $80, $00                     ; C5F8
    OP_08 $03, $80, $00                     ; C5FC
    OP_16 $02, $03, $88                     ; C600
    OP_08 $02, $10, $00                     ; C604
    MSG_RANGE $06, $9C, $07                 ; C608
    OP_08 $02, $40, $07                     ; C60C
    HIDE_ACTORS {$02}                       ; C610
    OP_08 $03, $40, $02                     ; C613
    OP_08 $03, $20, $01                     ; C617
    OP_08 $03, $40, $02                     ; C61B
    OP_08 $03, $80, $00                     ; C61F
    WAIT $32                                ; C623
    OP_08 $03, $40, $02                     ; C625
    HIDE_ACTORS {$03}                       ; C629
    OP_08 $01, $80, $00                     ; C62C
    MSG_RANGE $06, $A3, $01                 ; C630
    WAIT $20                                ; C634
    OP_08 $01, $40, $00                     ; C636
    WAIT $64                                ; C63A
    OP_08 $01, $80, $02                     ; C63C
    HIDE_ACTORS {$01}                       ; C640
    OP_0E $00                               ; C643
    OP_00                                   ; C645
    .byte $FF,$FF                                                   ; C646
Script_B0:
    MSG_RANGE $06, $B5, $01                 ; C648
    OP_08 $01, $40, $00                     ; C64C
    MSG_RANGE $06, $B6, $01                 ; C650
    OP_08 $01, $20, $00                     ; C654
    MSG_RANGE $06, $B7, $05                 ; C658
    OP_08 $01, $80, $00                     ; C65C
    TAKE_DOOR $00                           ; C660
    END_SCRIPT                              ; C662
Script_B1:
    REQUIRE_SET $9C                         ; C663
    REQUIRE_CLEAR $9D                       ; C665
    PLACE_ACTOR $01, $02, $0030, $0060      ; C667
    END_SCRIPT                              ; C66E
Script_B2:
    REQUIRE_SET $9C                         ; C66F
    REQUIRE_CLEAR $9D                       ; C671
    SET_FLAG $9D                            ; C673
    MSG_RANGE $06, $BC, $0A                 ; C675
    OP_08 $01, $10, $01                     ; C679
    HIDE_ACTORS {$01}                       ; C67D
    OP_08 $00, $20, $00                     ; C680
    OP_08 $00, $20, $02                     ; C684
    HIDE_ACTORS {$00}                       ; C688
    OP_0E $05                               ; C68B
    OP_0E $06                               ; C68D
    OP_16 $05, $06, $44                     ; C68F
    MOVE $40, $0F                           ; C693
    OP_16 $05, $06, $44                     ; C696
    OP_16 $05, $06, $44                     ; C69A
    OP_16 $05, $06, $44                     ; C69E
    OP_16 $05, $06, $44                     ; C6A2
    OP_16 $05, $06, $44                     ; C6A6
    OP_16 $05, $06, $44                     ; C6AA
    OP_16 $05, $06, $44                     ; C6AE
    TAKE_DOOR $01                           ; C6B2
    END_SCRIPT                              ; C6B4
Script_B3:
    REQUIRE_SET $9D                         ; C6B5
    REQUIRE_CLEAR $9E                       ; C6B7
    HIDE_ACTORS {$00}                       ; C6B9
    PLACE_ACTOR $05, $02, $00B0, $0050      ; C6BC
    PLACE_ACTOR $06, $02, $00B0, $0060      ; C6C3
    END_SCRIPT                              ; C6CA
Script_B4:
    REQUIRE_SET $9D                         ; C6CB
    REQUIRE_CLEAR $9E                       ; C6CD
    SET_FLAG $9E                            ; C6CF
    OP_0E $05                               ; C6D1
    OP_0E $06                               ; C6D3
    OP_16 $05, $06, $44                     ; C6D5
    OP_16 $05, $06, $44                     ; C6D9
    OP_16 $05, $06, $44                     ; C6DD
    OP_16 $05, $06, $44                     ; C6E1
    OP_0F $05                               ; C6E5
    OP_0F $06                               ; C6E7
    PLACE_ACTOR $00, $0B, $00A0, $00A0      ; C6E9
    OP_0E $00                               ; C6F0
    END_SCRIPT                              ; C6F2
Script_B5:
    REQUIRE_CLEAR $A0                       ; C6F3
    SET_FLAG $A0                            ; C6F5
    OP_08 $00, $80, $05                     ; C6F7
    PLACE_ACTOR $01, $08, $FFFF, $FFFF      ; C6FB
    OP_08 $01, $80, $01                     ; C702
    OP_08 $01, $10, $02                     ; C706
    PLACE_ACTOR $02, $08, $FFFF, $FFFF      ; C70A
    OP_08 $02, $80, $01                     ; C711
    OP_08 $02, $20, $01                     ; C715
    OP_08 $02, $10, $00                     ; C719
    PLACE_ACTOR $04, $0B, $FFFF, $FFFF      ; C71D
    OP_08 $04, $20, $01                     ; C724
    OP_08 $04, $10, $00                     ; C728
    PLACE_ACTOR $03, $08, $FFFF, $FFFF      ; C72C
    OP_08 $03, $80, $01                     ; C733
    OP_08 $03, $40, $00                     ; C737
    MSG_RANGE $07, $05, $01                 ; C73B
    OP_08 $03, $10, $00                     ; C73F
    MSG_RANGE $07, $06, $01                 ; C743
    OP_08 $03, $10, $01                     ; C747
    MSG_RANGE $07, $07, $01                 ; C74B
    MSG_RANGE $07, $08, $02                 ; C74F
    OP_08 $03, $20, $01                     ; C753
    OP_08 $03, $40, $00                     ; C757
    MSG_RANGE $07, $0A, $02                 ; C75B
    OP_08 $03, $20, $00                     ; C75F
    MSG_RANGE $07, $0C, $03                 ; C763
    OP_08 $03, $10, $01                     ; C767
    MSG_RANGE $07, $0F, $01                 ; C76B
    OP_08 $01, $10, $01                     ; C76F
    OP_08 $01, $20, $00                     ; C773
    MSG_RANGE $07, $10, $01                 ; C777
    OP_08 $01, $80, $08                     ; C77B
    HIDE_ACTORS {$01}                       ; C77F
    OP_08 $03, $20, $01                     ; C782
    MSG_RANGE $07, $11, $02                 ; C786
    OP_08 $03, $10, $03                     ; C78A
    OP_08 $03, $10, $04                     ; C78E
    HIDE_ACTORS {$03}                       ; C792
    OP_08 $02, $20, $02                     ; C795
    OP_08 $02, $80, $08                     ; C799
    HIDE_ACTORS {$02}                       ; C79D
    PARTY_REMOVE $01                        ; C7A0
    PARTY_REMOVE $02                        ; C7A2
    PARTY_REMOVE $03                        ; C7A4
    MSG_RANGE $08, $5C, $01                 ; C7A6
    OP_08 $00, $20, $00                     ; C7AA
    MSG_RANGE $01, $88, $01                 ; C7AE
    OP_08 $04, $10, $01                     ; C7B2
    HIDE_ACTORS {$04}                       ; C7B6
    OP_08 $00, $80, $00                     ; C7B9
    OP_00                                   ; C7BD
    .byte $00,$FF                                                   ; C7BE
Script_B6:
    REQUIRE_CLEAR $A2                       ; C7C0
    PLACE_ACTOR $06, $08, $0070, $0180      ; C7C2
    END_SCRIPT                              ; C7C9
Script_B7:
    REQUIRE_CLEAR $A2                       ; C7CA
    SET_FLAG $A2                            ; C7CC
    OP_08 $00, $80, $04                     ; C7CE
    PLACE_ACTOR $04, $02, $FFFF, $FFFF      ; C7D2
    OP_08 $04, $10, $01                     ; C7D9
    OP_08 $04, $80, $00                     ; C7DD
    MSG_RANGE $07, $27, $05                 ; C7E1
    OP_08 $06, $10, $02                     ; C7E5
    OP_08 $06, $20, $04                     ; C7E9
    OP_08 $06, $10, $02                     ; C7ED
    OP_08 $06, $80, $00                     ; C7F1
    MSG_RANGE $07, $2C, $02                 ; C7F5
    OP_08 $06, $20, $02                     ; C7F9
    OP_08 $06, $10, $04                     ; C7FD
    OP_08 $06, $20, $02                     ; C801
    OP_08 $06, $80, $00                     ; C805
    MSG_RANGE $07, $2E, $02                 ; C809
    OP_08 $06, $10, $02                     ; C80D
    OP_08 $06, $20, $04                     ; C811
    OP_08 $06, $10, $02                     ; C815
    OP_08 $06, $80, $00                     ; C819
    MSG_RANGE $07, $30, $06                 ; C81D
    OP_08 $04, $20, $00                     ; C821
    MSG_RANGE $07, $36, $02                 ; C825
    OP_0F $00                               ; C829
    OP_16 $06, $04, $42                     ; C82B
    HIDE_ACTORS {$06}                       ; C82F
    HIDE_ACTORS {$04}                       ; C832
    OP_0E $00                               ; C835
    PARTY_ADD $05, $05                      ; C837
    PARTY_ADD $04, $05                      ; C83A
    PARTY_ADD $04, $05                      ; C83D
    END_SCRIPT                              ; C840
Script_B8:
    REQUIRE_SET $A2                         ; C841
    REQUIRE_CLEAR $A3                       ; C843
    PLACE_ACTOR $03, $08, $0090, $00A0      ; C845
    PLACE_ACTOR $04, $05, $0030, $0080      ; C84C
    END_SCRIPT                              ; C853
Script_B9:
    REQUIRE_SET $A2                         ; C854
    REQUIRE_CLEAR $A3                       ; C856
    SET_FLAG $A3                            ; C858
    OP_08 $00, $80, $02                     ; C85A
    MSG_RANGE $07, $3D, $01                 ; C85E
    PLACE_ACTOR $02, $08, $FFFF, $FFFF      ; C862
    PLACE_ACTOR $06, $08, $FFFF, $FFFF      ; C869
    OP_08 $06, $10, $03                     ; C870
    OP_08 $06, $80, $02                     ; C874
    OP_08 $06, $10, $00                     ; C878
    OP_08 $02, $80, $01                     ; C87C
    OP_08 $02, $10, $03                     ; C880
    OP_08 $00, $10, $05                     ; C884
    OP_08 $00, $80, $01                     ; C888
    MSG_RANGE $07, $3E, $03                 ; C88C
    MSG_RANGE $07, $42, $02                 ; C890
    WAIT $32                                ; C894
    OP_08 $04, $80, $00                     ; C896
    MSG_RANGE $07, $44, $01                 ; C89A
    OP_08 $02, $20, $04                     ; C89E
    OP_08 $02, $80, $00                     ; C8A2
    MSG_RANGE $07, $41, $01                 ; C8A6
    OP_08 $00, $20, $05                     ; C8AA
    OP_08 $00, $80, $03                     ; C8AE
    OP_08 $00, $20, $00                     ; C8B2
    OP_08 $06, $40, $01                     ; C8B6
    OP_08 $06, $20, $03                     ; C8BA
    OP_08 $06, $80, $00                     ; C8BE
    MSG_RANGE $07, $45, $03                 ; C8C2
    OP_08 $04, $40, $00                     ; C8C6
    MSG_RANGE $07, $48, $01                 ; C8CA
    OP_08 $00, $40, $00                     ; C8CE
    OP_08 $02, $40, $00                     ; C8D2
    OP_08 $06, $40, $00                     ; C8D6
    PLACE_ACTOR $01, $08, $0040, $00E0      ; C8DA
    OP_08 $01, $80, $02                     ; C8E1
    PLACE_ACTOR $07, $08, $0040, $00E0      ; C8E5
    OP_08 $07, $80, $01                     ; C8EC
    MSG_RANGE $07, $49, $04                 ; C8F0
    OP_08 $06, $80, $09                     ; C8F4
    OP_08 $06, $20, $01                     ; C8F8
    OP_08 $06, $40, $00                     ; C8FC
    MSG_RANGE $07, $4D, $01                 ; C900
    OP_08 $02, $10, $01                     ; C904
    OP_08 $02, $80, $09                     ; C908
    OP_08 $02, $10, $01                     ; C90C
    OP_08 $02, $40, $00                     ; C910
    OP_08 $00, $80, $06                     ; C914
    MSG_RANGE $07, $4E, $01                 ; C918
    OP_08 $07, $80, $0A                     ; C91C
    OP_08 $00, $40, $00                     ; C920
    OP_08 $01, $80, $08                     ; C924
    OP_08 $01, $10, $01                     ; C928
    OP_08 $01, $80, $00                     ; C92C
    MSG_RANGE $07, $4F, $05                 ; C930
    OP_08 $00, $40, $00                     ; C934
    FADE_OUT                                ; C938
    WAIT $32                                ; C939
    PARTY_ADD $04, $05                      ; C93B
    TAKE_DOOR $00                           ; C93E
    END_SCRIPT                              ; C940
Script_BA:
    REQUIRE_CLEAR $A4                       ; C941
    PLACE_ACTOR $02, $0B, $0100, $00B0      ; C943
    PLACE_ACTOR $03, $02, $00E0, $00B0      ; C94A
    PLACE_ACTOR $01, $0B, $00F0, $00E0      ; C951
    PLACE_ACTOR $07, $00, $00E0, $00E0      ; C958
    END_SCRIPT                              ; C95F
Script_BB:
    REQUIRE_CLEAR $A4                       ; C960
    SET_FLAG $A4                            ; C962
    MSG_RANGE $07, $54, $05                 ; C964
    OP_08 $02, $40, $00                     ; C968
    MSG_RANGE $07, $59, $01                 ; C96C
    OP_08 $00, $40, $00                     ; C970
    OP_08 $03, $40, $00                     ; C974
    OP_0F $03                               ; C978
    OP_16 $02, $00, $44                     ; C97A
    OP_0E $03                               ; C97E
    OP_0F $00                               ; C980
    OP_16 $02, $03, $44                     ; C982
    OP_16 $02, $03, $44                     ; C986
    OP_08 $02, $20, $00                     ; C98A
    MSG_RANGE $07, $5A, $02                 ; C98E
    OP_08 $01, $80, $00                     ; C992
    MSG_RANGE $07, $5C, $01                 ; C996
    OP_08 $01, $40, $00                     ; C99A
    MSG_RANGE $07, $5D, $01                 ; C99E
    OP_0E $00                               ; C9A2
    OP_16 $00, $01, $44                     ; C9A4
    OP_08 $01, $40, $03                     ; C9A8
    HIDE_ACTORS {$01}                       ; C9AC
    OP_08 $03, $10, $01                     ; C9AF
    OP_08 $03, $40, $00                     ; C9B3
    MSG_RANGE $07, $5E, $02                 ; C9B7
    OP_08 $00, $20, $00                     ; C9BB
    MSG_RANGE $07, $60, $01                 ; C9BF
    OP_0F $00                               ; C9C3
    OP_16 $02, $03, $24                     ; C9C5
    OP_0E $00                               ; C9C9
    HIDE_ACTORS {$02, $03}                  ; C9CB
    END_SCRIPT                              ; C9CF
Script_BC:
    REQUIRE_CLEAR $A5                       ; C9D0
    SET_FLAG $A5                            ; C9D2
    PLACE_ACTOR $03, $0B, $0090, $0190      ; C9D4
    OP_08 $00, $10, $04                     ; C9DB
    PLACE_ACTOR $01, $02, $FFFF, $FFFF      ; C9DF
    OP_08 $01, $80, $01                     ; C9E6
    PLACE_ACTOR $06, $08, $FFFF, $FFFF      ; C9EA
    OP_08 $06, $80, $01                     ; C9F1
    OP_08 $01, $10, $00                     ; C9F5
    OP_08 $06, $10, $01                     ; C9F9
    MSG_RANGE $07, $6D, $03                 ; C9FD
    PLACE_ACTOR $05, $02, $0020, $0190      ; CA01
    OP_08 $05, $10, $04                     ; CA08
    MSG_RANGE $07, $70, $01                 ; CA0C
    PLACE_ACTOR $04, $08, $00A0, $01A0      ; CA10
    OP_08 $04, $80, $01                     ; CA17
    OP_08 $04, $20, $00                     ; CA1B
    OP_08 $03, $10, $00                     ; CA1F
    MSG_RANGE $07, $71, $02                 ; CA23
    OP_08 $06, $10, $01                     ; CA27
    OP_08 $06, $40, $00                     ; CA2B
    OP_08 $03, $80, $00                     ; CA2F
    MSG_RANGE $07, $73, $01                 ; CA33
    OP_08 $03, $40, $00                     ; CA37
    MSG_RANGE $07, $74, $02                 ; CA3B
    WAIT $32                                ; CA3F
    OP_08 $03, $20, $00                     ; CA41
    MSG_RANGE $07, $76, $0B                 ; CA45
    OP_08 $03, $20, $02                     ; CA49
    HIDE_ACTORS {$03}                       ; CA4D
    OP_08 $05, $10, $01                     ; CA50
    HIDE_ACTORS {$05}                       ; CA54
    OP_08 $01, $40, $01                     ; CA57
    HIDE_ACTORS {$01}                       ; CA5B
    OP_08 $04, $20, $03                     ; CA5E
    HIDE_ACTORS {$04}                       ; CA62
    OP_08 $06, $20, $02                     ; CA65
    OP_08 $06, $40, $01                     ; CA69
    HIDE_ACTORS {$06}                       ; CA6D
    WAIT $32                                ; CA70
    MOVE $10, $00                           ; CA72
    PARTY_ADD $02, $05                      ; CA75
    PARTY_ADD $03, $05                      ; CA78
    PARTY_ADD $01, $05                      ; CA7B
    END_SCRIPT                              ; CA7E
    .res 38, $00                                                    ; CA7F
    .byte $FF                                                       ; CAA5
Script_BD:
    REQUIRE_CLEAR $A7                       ; CAA6
    PLACE_ACTOR $02, $08, $0070, $0080      ; CAA8
    END_SCRIPT                              ; CAAF
Script_BE:
    REQUIRE_SET $A7                         ; CAB0
    REQUIRE_CLEAR $A8                       ; CAB2
    SET_FLAG $A8                            ; CAB4
    OP_08 $00, $80, $03                     ; CAB6
    OP_08 $02, $80, $01                     ; CABA
    OP_08 $02, $40, $00                     ; CABE
    PLACE_ACTOR $03, $08, $FFFF, $FFFF      ; CAC2
    OP_08 $03, $80, $01                     ; CAC9
    MSG_RANGE $07, $AC, $0B                 ; CACD
    OP_08 $00, $20, $01                     ; CAD1
    OP_08 $00, $80, $02                     ; CAD5
    OP_08 $00, $10, $00                     ; CAD9
    OP_08 $02, $20, $00                     ; CADD
    MSG_RANGE $07, $B7, $06                 ; CAE1
    SET_VEHICLE $03                         ; CAE5
    TAKE_DOOR $00                           ; CAE7
    END_SCRIPT                              ; CAE9
Script_BF:
    REQUIRE_VEHICLE $03                     ; CAEA
    OP_2A $00, $03                          ; CAEC
    END_SCRIPT                              ; CAEF
Script_C0:
    REQUIRE_CLEAR $A9                       ; CAF0
    PLACE_ACTOR $01, $08, $0030, $0280      ; CAF2
    PLACE_ACTOR $02, $05, $0030, $0270      ; CAF9
    END_SCRIPT                              ; CB00
Script_C1:
    REQUIRE_CLEAR $A9                       ; CB01
    SET_FLAG $A9                            ; CB03
    OP_08 $00, $20, $03                     ; CB05
    MSG_RANGE $07, $BD, $09                 ; CB09
    PLACE_ACTOR $03, $0B, $00F0, $0280      ; CB0D
    OP_08 $03, $20, $03                     ; CB14
    OP_08 $00, $10, $00                     ; CB18
    MSG_RANGE $07, $C6, $01                 ; CB1C
    OP_08 $03, $80, $01                     ; CB20
    OP_08 $03, $20, $08                     ; CB24
    OP_08 $01, $10, $00                     ; CB28
    OP_08 $02, $10, $00                     ; CB2C
    OP_08 $00, $20, $00                     ; CB30
    MSG_RANGE $07, $C7, $01                 ; CB34
    OP_08 $01, $80, $00                     ; CB38
    OP_08 $02, $40, $00                     ; CB3C
    MSG_RANGE $07, $C8, $03                 ; CB40
    OP_08 $03, $80, $09                     ; CB44
    HIDE_ACTORS {$03}                       ; CB48
    OP_08 $01, $10, $04                     ; CB4B
    OP_08 $02, $10, $04                     ; CB4F
    MSG_RANGE $07, $CB, $03                 ; CB53
    BATTLE $18, $00, $FF                    ; CB57
    HIDE_ACTORS {$01, $02}                  ; CB5B
    FADE_IN                                 ; CB5F
    PLACE_ACTOR $05, $05, $0040, $01E0      ; CB60
    OP_08 $05, $40, $0A                     ; CB67
    OP_08 $05, $80, $00                     ; CB6B
    PLACE_ACTOR $04, $05, $0030, $01E0      ; CB6F
    OP_08 $04, $40, $0A                     ; CB76
    OP_08 $04, $10, $00                     ; CB7A
    OP_08 $05, $20, $00                     ; CB7E
    MSG_RANGE $07, $D4, $01                 ; CB82
    OP_08 $00, $10, $02                     ; CB86
    OP_08 $00, $40, $02                     ; CB8A
    OP_08 $00, $80, $00                     ; CB8E
    MSG_RANGE $07, $D5, $0C                 ; CB92
    OP_08 $05, $10, $00                     ; CB96
    OP_0F $00                               ; CB9A
    OP_0E $04                               ; CB9C
    OP_0E $05                               ; CB9E
    OP_16 $04, $05, $11                     ; CBA0
    OP_16 $04, $05, $11                     ; CBA4
    OP_16 $04, $05, $11                     ; CBA8
    OP_16 $04, $05, $11                     ; CBAC
    OP_16 $04, $05, $11                     ; CBB0
    OP_16 $04, $05, $11                     ; CBB4
    OP_16 $04, $05, $11                     ; CBB8
    OP_16 $04, $05, $11                     ; CBBC
    OP_16 $04, $05, $11                     ; CBC0
    OP_16 $04, $05, $11                     ; CBC4
    OP_16 $04, $05, $11                     ; CBC8
    OP_0F $05                               ; CBCC
    HIDE_ACTORS {$05}                       ; CBCE
    OP_08 $04, $10, $01                     ; CBD1
    HIDE_ACTORS {$04}                       ; CBD5
    OP_0E $00                               ; CBD8
    OP_08 $00, $80, $02                     ; CBDA
    OP_08 $00, $10, $00                     ; CBDE
    MSG_RANGE $07, $E1, $01                 ; CBE2
    END_SCRIPT                              ; CBE6
    .res 33, $00                                                    ; CBE7
    .byte $FF                                                       ; CC08
Script_C2:
    REQUIRE_CLEAR $AA                       ; CC09
    SET_FLAG $AA                            ; CC0B
    OP_08 $00, $80, $05                     ; CC0D
    MSG_RANGE $07, $E9, $01                 ; CC11
    OP_08 $04, $40, $02                     ; CC15
    OP_08 $04, $20, $02                     ; CC19
    OP_08 $00, $10, $00                     ; CC1D
    MSG_RANGE $07, $EA, $05                 ; CC21
    PLACE_ACTOR $02, $05, $FFFF, $FFFF      ; CC25
    OP_08 $02, $40, $01                     ; CC2C
    OP_08 $02, $10, $01                     ; CC30
    OP_08 $02, $80, $00                     ; CC34
    MSG_RANGE $07, $EF, $01                 ; CC38
    OP_08 $04, $40, $00                     ; CC3C
    MSG_RANGE $07, $F0, $02                 ; CC40
    OP_08 $00, $40, $01                     ; CC44
    OP_08 $00, $10, $00                     ; CC48
    MSG_RANGE $07, $F2, $01                 ; CC4C
    OP_08 $02, $40, $01                     ; CC50
    OP_08 $00, $40, $00                     ; CC54
    OP_08 $04, $40, $00                     ; CC58
    OP_08 $02, $20, $01                     ; CC5C
    OP_08 $02, $40, $03                     ; CC60
    HIDE_ACTORS {$02}                       ; CC64
    PLACE_ACTOR $01, $05, $FFFF, $FFFF      ; CC67
    OP_08 $01, $40, $01                     ; CC6E
    MSG_RANGE $07, $F3, $01                 ; CC72
    OP_08 $01, $40, $04                     ; CC76
    HIDE_ACTORS {$01}                       ; CC7A
    MSG_RANGE $07, $F4, $01                 ; CC7D
    OP_08 $00, $40, $05                     ; CC81
    TAKE_DOOR $00                           ; CC85
    END_SCRIPT                              ; CC87
Script_C3:
    REQUIRE_SET $AA                         ; CC88
    REQUIRE_CLEAR $AB                       ; CC8A
    PLACE_ACTOR $09, $0B, $0060, $0060      ; CC8C
    PLACE_ACTOR $0A, $0B, $0070, $0060      ; CC93
    END_SCRIPT                              ; CC9A
Script_C4:
    REQUIRE_SET $AA                         ; CC9B
    REQUIRE_CLEAR $AB                       ; CC9D
    SET_FLAG $AB                            ; CC9F
    OP_08 $00, $20, $07                     ; CCA1
    OP_08 $00, $40, $00                     ; CCA5
    MSG_RANGE $07, $F4, $04                 ; CCA9
    OP_08 $09, $80, $00                     ; CCAD
    MSG_RANGE $07, $F8, $03                 ; CCB1
    MSG_RANGE $08, $00, $01                 ; CCB5
    OP_08 $09, $20, $00                     ; CCB9
    MSG_RANGE $08, $01, $03                 ; CCBD
    OP_08 $09, $80, $01                     ; CCC1
    MSG_RANGE $08, $04, $05                 ; CCC5
    OP_08 $0A, $80, $02                     ; CCC9
    OP_08 $0A, $20, $00                     ; CCCD
    MSG_RANGE $08, $09, $01                 ; CCD1
    OP_08 $00, $10, $00                     ; CCD5
    MSG_RANGE $08, $0A, $04                 ; CCD9
    OP_08 $0A, $20, $01                     ; CCDD
    HIDE_ACTORS {$0A}                       ; CCE1
    OP_08 $00, $40, $00                     ; CCE4
    OP_08 $09, $80, $01                     ; CCE8
    HIDE_ACTORS {$09}                       ; CCEC
    END_SCRIPT                              ; CCEF
    .res 116, $30                                                   ; CCF0
    .byte $FF                                                       ; CD64
Script_C8:
    REQUIRE_SET $AE                         ; CD65
    REQUIRE_CLEAR $AF                       ; CD67
    PLACE_ACTOR $01, $02, $0180, $0180      ; CD69
    PLACE_ACTOR $03, $01, $0180, $0170      ; CD70
    PLACE_ACTOR $04, $03, $01A0, $0180      ; CD77
    PLACE_ACTOR $05, $03, $01A0, $0170      ; CD7E
    PLACE_ACTOR $09, $00, $0190, $0160      ; CD85
    END_SCRIPT                              ; CD8C
Script_C9:
    REQUIRE_CLEAR $AF                       ; CD8D
    PLACE_ACTOR $01, $05, $0020, $0070      ; CD8F
    END_SCRIPT                              ; CD96
Script_CA:
    REQUIRE_SET $AF                     ; CD97
    REQUIRE_CLEAR $B0                   ; CD99
    HIDE_ACTORS {$07}                   ; CD9B
    PLACE_ACTOR $02, $05, $00A0, $0020  ; CD9E
    END_SCRIPT                          ; CDA5
Script_CB:
    REQUIRE_SET $AC                     ; CDA6
    REQUIRE_CLEAR $AD                   ; CDA8
    PLACE_ACTOR $01, $05, $0060, $0040  ; CDAA
    END_SCRIPT                          ; CDB1
Script_CC:
    REQUIRE_CLEAR $B1                       ; CDB2
    PLACE_ACTOR $01, $0B, $0040, $0280      ; CDB4
    PLACE_ACTOR $02, $02, $0030, $0280      ; CDBB
    END_SCRIPT                              ; CDC2
Script_CD:
    REQUIRE_CLEAR $B1                       ; CDC3
    SET_FLAG $B1                            ; CDC5
    MSG_RANGE $08, $58, $03                 ; CDC7
    OP_08 $01, $80, $01                     ; CDCB
    OP_08 $01, $20, $01                     ; CDCF
    HIDE_ACTORS {$01}                       ; CDD3
    OP_08 $02, $80, $01                     ; CDD6
    HIDE_ACTORS {$02}                       ; CDDA
    OP_08 $00, $10, $00                     ; CDDD
    END_SCRIPT                              ; CDE1
Event_00:
    REQUIRE_SET $E5                         ; CDE2
    REQUIRE_CLEAR $E6                       ; CDE4
    SET_FLAG $E6                            ; CDE6
    PLACE_ACTOR $01, $02, $FFFF, $FFFF      ; CDE8
    OP_08 $01, $10, $01                     ; CDEF
    OP_08 $01, $20, $00                     ; CDF3
    PLACE_ACTOR $02, $0B, $FFFF, $FFFF      ; CDF7
    OP_08 $02, $20, $01                     ; CDFE
    OP_08 $02, $10, $00                     ; CE02
    MSG_RANGE $0C, $68, $04                 ; CE06
    OP_0F $00                               ; CE0A
    OP_0E $01                               ; CE0C
    OP_0E $02                               ; CE0E
    OP_16 $01, $02, $21                     ; CE10
    OP_0F $01                               ; CE14
    OP_0F $02                               ; CE16
    HIDE_ACTORS {$01, $02}                  ; CE18
    OP_0E $00                               ; CE1C
    END_SCRIPT                              ; CE1E
    .res 24, $30                                                    ; CE1F
    .byte $FF                                                       ; CE37
Script_CF:
    REQUIRE_SET $B4                         ; CE38
    REQUIRE_CLEAR $B5                       ; CE3A
    PLACE_ACTOR $01, $08, $0050, $00A0      ; CE3C
    PLACE_ACTOR $02, $08, $0040, $00A0      ; CE43
    END_SCRIPT                              ; CE4A
Script_D0:
    REQUIRE_SET $B4                         ; CE4B
    REQUIRE_CLEAR $B5                       ; CE4D
    PLACE_ACTOR $03, $01, $0180, $0170      ; CE4F
    PLACE_ACTOR $04, $03, $01A0, $0180      ; CE56
    PLACE_ACTOR $05, $03, $01A0, $0170      ; CE5D
    PLACE_ACTOR $09, $00, $0190, $0160      ; CE64
    END_SCRIPT                              ; CE6B
Script_D1:
    REQUIRE_CLEAR $B7                       ; CE6C
    SET_FLAG $B7                            ; CE6E
    OP_08 $00, $80, $04                     ; CE70
    PLACE_ACTOR $01, $02, $FFFF, $FFFF      ; CE74
    OP_08 $01, $10, $01                     ; CE7B
    OP_08 $01, $20, $00                     ; CE7F
    MSG_RANGE $08, $8A, $07                 ; CE83
    OP_08 $01, $20, $01                     ; CE87
    HIDE_ACTORS {$01}                       ; CE8B
    END_SCRIPT                              ; CE8E
Script_D2:
    REQUIRE_CLEAR $B8                       ; CE8F
    PLACE_ACTOR $02, $05, $0070, $0070      ; CE91
    END_SCRIPT                              ; CE98
Script_D3:
    REQUIRE_CLEAR $B8                       ; CE99
    SET_FLAG $B8                            ; CE9B
    OP_08 $00, $80, $03                     ; CE9D
    MSG_RANGE $08, $A1, $07                 ; CEA1
    HIDE_ACTORS {$02}                       ; CEA5
    END_SCRIPT                              ; CEA8
Script_D4:
    REQUIRE_SET $B6                         ; CEA9
    REQUIRE_CLEAR $B9                       ; CEAB
    SET_FLAG $B9                            ; CEAD
    OP_08 $00, $80, $02                     ; CEAF
    MSG_RANGE $08, $A8, $01                 ; CEB3
    OP_0F $00                               ; CEB7
    MOVE $80, $1E                           ; CEB9
    MSG_RANGE $08, $A9, $01                 ; CEBC
    MOVE $40, $1E                           ; CEC0
    OP_0E $00                               ; CEC3
    END_SCRIPT                              ; CEC5
Script_D5:
    REQUIRE_SET $BA                         ; CEC6
    REQUIRE_CLEAR $BC                       ; CEC8
    PLACE_ACTOR $01, $05, $0070, $0500      ; CECA
    END_SCRIPT                              ; CED1
Script_D6:
    REQUIRE_SET $BA                         ; CED2
    REQUIRE_CLEAR $BB                       ; CED4
    SET_FLAG $BB                            ; CED6
    OP_08 $00, $80, $05                     ; CED8
    MSG_RANGE $08, $BF, $08                 ; CEDC
    OP_08 $01, $10, $02                     ; CEE0
    OP_08 $01, $20, $04                     ; CEE4
    OP_08 $01, $10, $02                     ; CEE8
    MSG_RANGE $08, $C7, $01                 ; CEEC
    OP_08 $01, $40, $00                     ; CEF0
    MSG_RANGE $08, $C8, $01                 ; CEF4
    OP_08 $01, $80, $00                     ; CEF8
    MSG_RANGE $08, $C9, $02                 ; CEFC
    OP_08 $01, $20, $02                     ; CF00
    MSG_RANGE $08, $CB, $01                 ; CF04
    END_SCRIPT                              ; CF08
Script_D7:
    REQUIRE_SET $BC                         ; CF09
    REQUIRE_CLEAR $BD                       ; CF0B
    PLACE_ACTOR $02, $05, $0060, $01F0      ; CF0D
    PLACE_ACTOR $01, $08, $0060, $0200      ; CF14
    END_SCRIPT                              ; CF1B
    .res 48, $30                                                    ; CF1C
    .byte $FF                                                       ; CF4C
Script_D9:
    REQUIRE_SET $BD                         ; CF4D
    REQUIRE_CLEAR $BE                       ; CF4F
    PLACE_ACTOR $02, $0B, $0090, $0400      ; CF51
    END_SCRIPT                              ; CF58
Script_DA:
    REQUIRE_SET $BD                         ; CF59
    REQUIRE_CLEAR $BE                       ; CF5B
    MSG_RANGE $08, $EC, $02                 ; CF5D
    OP_08 $00, $40, $03                     ; CF61
    OP_08 $00, $20, $02                     ; CF65
    OP_08 $00, $40, $07                     ; CF69
    TAKE_DOOR $01                           ; CF6D
    END_SCRIPT                              ; CF6F
    .byte $30,$30,$30,$30,$30,$30,$FF,$FF                           ; CF70
Script_DB:
    REQUIRE_SET $BD                         ; CF78
    REQUIRE_CLEAR $BE                       ; CF7A
    PLACE_ACTOR $03, $02, $0010, $0170      ; CF7C
    PLACE_ACTOR $02, $05, $0060, $01F0      ; CF83
    PLACE_ACTOR $01, $08, $0060, $0200      ; CF8A
    END_SCRIPT                              ; CF91
Script_DD:
    WALK_AS_PLAYER $00, $20, $0E                     ; CF92
    OP_08 $00, $80, $00                     ; CF96
    WAIT $09                                ; CF9A
    OP_08 $00, $40, $00                     ; CF9C
    WAIT $09                                ; CFA0
    OP_08 $00, $80, $00                     ; CFA2
    WAIT $09                                ; CFA6
    OP_08 $00, $40, $00                     ; CFA8
    WAIT $09                                ; CFAC
    OP_08 $00, $80, $00                     ; CFAE
    WAIT $09                                ; CFB2
    OP_08 $00, $40, $00                     ; CFB4
    WAIT $09                                ; CFB8
    OP_08 $00, $80, $00                     ; CFBA
    WAIT $09                                ; CFBE
    OP_08 $00, $40, $00                     ; CFC0
    WAIT $09                                ; CFC4
    OP_08 $00, $20, $00                     ; CFC6
    WAIT $64                                ; CFCA
    MSG_RANGE $08, $F7, $04                 ; CFCC
    MSG_RANGE $09, $00, $0E                 ; CFD0
    SET_VEHICLE $04                         ; CFD4
    TAKE_DOOR $00                           ; CFD6
    END_SCRIPT                              ; CFD8
    .res 50, $30                                                    ; CFD9
    .byte $FF                                                       ; D00B
Script_DE:
    REQUIRE_SET $BE                         ; D00C
    REQUIRE_CLEAR $BF                       ; D00E
    SET_FLAG $BF                            ; D010
    OP_2A $00, $04                          ; D012
    PARTY_ADD $06, $05                      ; D015
    END_SCRIPT                              ; D018
Script_DF:
    REQUIRE_SET $C0                         ; D019
    REQUIRE_CLEAR $C1                       ; D01B
    SET_FLAG $C1                            ; D01D
    OP_08 $00, $80, $02                     ; D01F
    OP_08 $00, $10, $09                     ; D023
    OP_08 $00, $80, $09                     ; D027
    MSG_RANGE $0A, $0F, $01                 ; D02B
    PLACE_ACTOR $01, $08, $0040, $00E0      ; D02F
    OP_08 $01, $80, $02                     ; D036
    OP_08 $01, $10, $09                     ; D03A
    OP_08 $01, $80, $08                     ; D03E
    MSG_RANGE $0A, $10, $01                 ; D042
    OP_08 $00, $40, $00                     ; D046
    MSG_RANGE $0A, $11, $06                 ; D04A
    FADE_OUT                                ; D04E
    PLACE_ACTOR $00, $08, $0040, $0040      ; D04F
    WAIT $32                                ; D056
    HIDE_ACTORS {$01}                       ; D058
    FADE_IN                                 ; D05B
    PLACE_ACTOR $0A, $05, $0040, $0010      ; D05C
    OP_08 $0A, $40, $02                     ; D063
    FADE_IN                                 ; D067
    FADE_IN                                 ; D068
    BATTLE $1E, $00, $FE                    ; D069
    HIDE_ACTORS {$0A}                       ; D06D
    FADE_IN                                 ; D070
    PLACE_ACTOR $0A, $05, $0040, $0010      ; D071
    OP_08 $0A, $40, $02                     ; D078
    FADE_IN                                 ; D07C
    FADE_IN                                 ; D07D
    BATTLE $1F, $00, $FE                    ; D07E
    HIDE_ACTORS {$0A}                       ; D082
    FADE_IN                                 ; D085
    PLACE_ACTOR $0A, $05, $0040, $0010      ; D086
    OP_08 $0A, $40, $02                     ; D08D
    FADE_IN                                 ; D091
    FADE_IN                                 ; D092
    BATTLE $20, $00, $FE                    ; D093
    HIDE_ACTORS {$0A}                       ; D097
    FADE_IN                                 ; D09A
    PLACE_ACTOR $0A, $05, $0040, $0010      ; D09B
    OP_08 $0A, $40, $02                     ; D0A2
    FADE_IN                                 ; D0A6
    FADE_IN                                 ; D0A7
    BATTLE $1F, $00, $FE                    ; D0A8
    HIDE_ACTORS {$0A}                       ; D0AC
    FADE_IN                                 ; D0AF
    PLACE_ACTOR $0A, $05, $0040, $0010      ; D0B0
    OP_08 $0A, $40, $02                     ; D0B7
    FADE_IN                                 ; D0BB
    FADE_IN                                 ; D0BC
    BATTLE $1F, $00, $FE                    ; D0BD
    HIDE_ACTORS {$0A}                       ; D0C1
    FADE_IN                                 ; D0C4
    PLACE_ACTOR $0A, $05, $0040, $0010      ; D0C5
    OP_08 $0A, $40, $02                     ; D0CC
    FADE_IN                                 ; D0D0
    FADE_IN                                 ; D0D1
    BATTLE $20, $00, $FE                    ; D0D2
    HIDE_ACTORS {$0A}                       ; D0D6
    PLACE_ACTOR $00, $08, $0040, $0030      ; D0D9
    PLACE_ACTOR $01, $08, $0040, $0060      ; D0E0
    FADE_IN                                 ; D0E7
    OP_08 $01, $80, $02                     ; D0E8
    OP_08 $00, $40, $00                     ; D0EC
    MSG_RANGE $0A, $17, $03                 ; D0F0
    OP_08 $01, $40, $0B                     ; D0F4
    HIDE_ACTORS {$01}                       ; D0F8
    MOVE $80, $00                           ; D0FB
    WAIT $02                                ; D0FE
    GIVE_KEY_ITEM $15                       ; D100
    OP_08 $00, $40, $00                     ; D102
    OP_08 $00, $40, $00                     ; D106
    OP_08 $00, $40, $00                     ; D10A
    OP_08 $00, $40, $00                     ; D10E
    OP_08 $00, $40, $00                     ; D112
    WAIT $32                                ; D116
    END_SCRIPT                              ; D118
    .byte $FF                                                       ; D119
Script_E0:
    REQUIRE_SET $C1                         ; D11A
    REQUIRE_CLEAR $C7                       ; D11C
    PLACE_ACTOR $09, $02, $0020, $0040      ; D11E
    END_SCRIPT                              ; D125
Script_E1:
    REQUIRE_SET $C2                         ; D126
    REQUIRE_CLEAR $C3                       ; D128
    PLACE_ACTOR $04, $05, $0070, $0350      ; D12A
    PLACE_ACTOR $05, $05, $0060, $0350      ; D131
    PLACE_ACTOR $06, $0B, $0080, $0360      ; D138
    PLACE_ACTOR $07, $00, $0070, $0370      ; D13F
    PLACE_ACTOR $08, $01, $0080, $0340      ; D146
    PLACE_ACTOR $09, $02, $0060, $0370      ; D14D
    END_SCRIPT                              ; D154
Script_E2:
    REQUIRE_SET $C2                         ; D155
    REQUIRE_CLEAR $C3                       ; D157
    SET_FLAG $C3                            ; D159
    MSG_RANGE $0A, $21, $18                 ; D15B
    OP_08 $05, $80, $04                     ; D15F
    OP_08 $05, $10, $05                     ; D163
    OP_08 $05, $80, $01                     ; D167
    HIDE_ACTORS {$05}                       ; D16B
    MSG_RANGE $0A, $39, $03                 ; D16E
    OP_08 $04, $40, $01                     ; D172
    OP_08 $04, $20, $00                     ; D176
    MSG_RANGE $0A, $3C, $03                 ; D17A
    OP_08 $04, $40, $00                     ; D17E
    MSG_RANGE $0A, $3F, $08                 ; D182
    FADE_OUT                                ; D186
    HIDE_ACTORS {$04, $06, $07, $08, $09}   ; D187
    PARTY_REMOVE $01                        ; D18E
    PARTY_REMOVE $02                        ; D190
    PARTY_REMOVE $04                        ; D192
    PARTY_REMOVE $05                        ; D194
    PARTY_REMOVE $06                        ; D196
    OP_0E $00                               ; D198
    OP_08 $00, $10, $01                     ; D19A
    OP_08 $00, $40, $00                     ; D19E
    FADE_IN                                 ; D1A2
    OP_08 $05, $40, $01                     ; D1A3
    OP_08 $05, $20, $05                     ; D1A7
    OP_08 $05, $40, $04                     ; D1AB
    OP_08 $00, $80, $00                     ; D1AF
    MSG_RANGE $0A, $47, $09                 ; D1B3
    OP_08 $05, $40, $01                     ; D1B7
    HIDE_ACTORS {$05}                       ; D1BB
    END_SCRIPT                              ; D1BE
Script_E3:
    REQUIRE_SET $C3                         ; D1BF
    REQUIRE_CLEAR $C5                       ; D1C1
    PLACE_ACTOR $05, $02, $00E0, $0110      ; D1C3
    END_SCRIPT                              ; D1CA
Script_E4:
    REQUIRE_SET $C3                         ; D1CB
    REQUIRE_CLEAR $C5                       ; D1CD
    REQUIRE_CLEAR $C4                       ; D1CF
    SET_FLAG $C4                            ; D1D1
    MSG_RANGE $0A, $50, $01                 ; D1D3
    PLACE_ACTOR $03, $05, $FFFF, $FFFF      ; D1D7
    OP_08 $03, $40, $01                     ; D1DE
    OP_08 $03, $80, $00                     ; D1E2
    MSG_RANGE $0A, $51, $01                 ; D1E6
    OP_08 $03, $80, $01                     ; D1EA
    HIDE_ACTORS {$03}                       ; D1EE
    END_SCRIPT                              ; D1F1
Script_E5:
    REQUIRE_SET $C3                         ; D1F2
    REQUIRE_CLEAR $C5                       ; D1F4
    PLACE_ACTOR $02, $09, $0070, $0270      ; D1F6
    HIDE_ACTORS {$03}                       ; D1FD
    END_SCRIPT                              ; D200
Script_E6:
    REQUIRE_SET $C3                         ; D201
    REQUIRE_CLEAR $C5                       ; D203
    SET_FLAG $C5                            ; D205
    OP_08 $00, $80, $04                     ; D207
    MSG_RANGE $0A, $52, $05                 ; D20B
    PLACE_ACTOR $05, $02, $FFFF, $FFFF      ; D20F
    OP_08 $05, $10, $01                     ; D216
    OP_08 $05, $20, $00                     ; D21A
    MSG_RANGE $0A, $57, $01                 ; D21E
    FADE_OUT                                ; D222
    HIDE_ACTORS {$02}                       ; D223
    HIDE_ACTORS {$05}                       ; D226
    OP_08 $00, $80, $03                     ; D229
    OP_08 $00, $40, $00                     ; D22D
    FADE_IN                                 ; D231
    MSG_RANGE $0A, $58, $01                 ; D232
    PLACE_ACTOR $03, $08, $0080, $02C0      ; D236
    OP_08 $03, $80, $07                     ; D23D
    OP_08 $03, $20, $00                     ; D241
    OP_08 $00, $10, $00                     ; D245
    MSG_RANGE $0A, $59, $0B                 ; D249
    OP_08 $00, $80, $00                     ; D24D
    PLACE_ACTOR $02, $08, $0070, $0230      ; D251
    PLACE_ACTOR $05, $05, $0080, $0230      ; D258
    OP_08 $03, $80, $00                     ; D25F
    MSG_RANGE $0A, $64, $05                 ; D263
    OP_08 $03, $20, $00                     ; D267
    OP_08 $00, $10, $00                     ; D26B
    MSG_RANGE $0A, $69, $01                 ; D26F
    OP_08 $03, $80, $00                     ; D273
    OP_08 $00, $80, $01                     ; D277
    WAIT $32                                ; D27B
    MSG_RANGE $0A, $6A, $01                 ; D27D
    FADE_IN                                 ; D281
    FADE_IN                                 ; D282
    FADE_IN                                 ; D283
    FADE_IN                                 ; D284
    FADE_OUT                                ; D285
    OP_08 $02, $40, $00                     ; D286
    FADE_IN                                 ; D28A
    MSG_RANGE $0A, $6B, $03                 ; D28B
    OP_08 $03, $40, $08                     ; D28F
    HIDE_ACTORS {$03}                       ; D293
    OP_08 $00, $40, $09                     ; D296
    OP_08 $02, $40, $0A                     ; D29A
    HIDE_ACTORS {$02}                       ; D29E
    MSG_RANGE $0A, $6E, $01                 ; D2A1
    OP_08 $05, $40, $01                     ; D2A5
    MSG_RANGE $0A, $6F, $01                 ; D2A9
    FADE_OUT                                ; D2AD
    OP_08 $05, $40, $01                     ; D2AE
    OP_08 $00, $80, $09                     ; D2B2
    OP_08 $00, $10, $01                     ; D2B6
    OP_08 $00, $40, $00                     ; D2BA
    OP_08 $05, $80, $00                     ; D2BE
    FADE_IN                                 ; D2C2
    MSG_RANGE $0A, $70, $0D                 ; D2C3
    OP_08 $05, $40, $01                     ; D2C7
    MSG_RANGE $0A, $DD, $05                 ; D2CB
    OP_08 $05, $80, $02                     ; D2CF
    HIDE_ACTORS {$05}                       ; D2D3
    WAIT $32                                ; D2D6
    END_SCRIPT                              ; D2D8
    .byte $FF                                                       ; D2D9
Script_E7:
    REQUIRE_SET $C5                     ; D2DA
    REQUIRE_CLEAR $C6                   ; D2DC
    PLACE_ACTOR $08, $05, $0070, $0060  ; D2DE
    PLACE_ACTOR $0A, $0B, $0070, $0070  ; D2E5
    END_SCRIPT                          ; D2EC
Script_E8:
    REQUIRE_SET $C5                         ; D2ED
    REQUIRE_CLEAR $C6                       ; D2EF
    SET_FLAG $C6                            ; D2F1
    OP_08 $00, $40, $01                     ; D2F3
    OP_08 $00, $10, $00                     ; D2F7
    PLACE_ACTOR $03, $02, $FFFF, $FFFF      ; D2FB
    OP_08 $03, $40, $01                     ; D302
    OP_08 $03, $10, $00                     ; D306
    MSG_RANGE $0A, $E2, $04                 ; D30A
    OP_08 $0A, $10, $08                     ; D30E
    HIDE_ACTORS {$0A}                       ; D312
    MSG_RANGE $0A, $E6, $01                 ; D315
    OP_08 $08, $20, $02                     ; D319
    MSG_RANGE $0A, $E7, $01                 ; D31D
    OP_0E $03                               ; D321
    MSG_RANGE $0A, $E8, $13                 ; D323
    MSG_RANGE $0B, $00, $02                 ; D327
    OP_08 $08, $80, $01                     ; D32B
    OP_08 $08, $20, $01                     ; D32F
    OP_08 $00, $20, $00                     ; D333
    OP_16 $00, $08, $22                     ; D337
    OP_08 $00, $10, $00                     ; D33B
    OP_08 $08, $80, $02                     ; D33F
    HIDE_ACTORS {$08}                       ; D343
    OP_08 $03, $80, $00                     ; D346
    MSG_RANGE $0B, $02, $02                 ; D34A
    OP_20 $15                               ; D34E
    TAKE_DOOR $02                           ; D350
    END_SCRIPT                              ; D352
Script_E9:
    REQUIRE_SET $C6                         ; D353
    REQUIRE_CLEAR $C7                       ; D355
    PLACE_ACTOR $04, $05, $0070, $0350      ; D357
    PLACE_ACTOR $05, $05, $0060, $0350      ; D35E
    PLACE_ACTOR $06, $0B, $0080, $0360      ; D365
    PLACE_ACTOR $07, $00, $0070, $0370      ; D36C
    PLACE_ACTOR $08, $01, $0080, $0340      ; D373
    PLACE_ACTOR $09, $02, $0060, $0370      ; D37A
    END_SCRIPT                              ; D381
Script_EA:
    REQUIRE_SET $C6                         ; D382
    REQUIRE_CLEAR $C7                       ; D384
    SET_FLAG $C7                            ; D386
    MSG_RANGE $0B, $04, $01                 ; D388
    OP_08 $00, $10, $01                     ; D38C
    HIDE_ACTORS {$04, $05, $06, $07, $08, $09}; D390
    PARTY_ADD $01, $05                      ; D398
    PARTY_ADD $02, $05                      ; D39B
    PARTY_ADD $03, $05                      ; D39E
    PARTY_ADD $04, $05                      ; D3A1
    PARTY_ADD $05, $05                      ; D3A4
    PARTY_ADD $06, $05                      ; D3A7
    END_SCRIPT                              ; D3AA
Script_EB:
    REQUIRE_SET $C7                         ; D3AB
    REQUIRE_CLEAR $C9                       ; D3AD
    PLACE_ACTOR $02, $0B, $0080, $0170      ; D3AF
    END_SCRIPT                              ; D3B6
Script_EC:
    REQUIRE_SET $C7                         ; D3B7
    REQUIRE_CLEAR $C8                       ; D3B9
    SET_FLAG $C8                            ; D3BB
    PLACE_ACTOR $01, $02, $FFFF, $FFFF      ; D3BD
    OP_08 $01, $10, $01                     ; D3C4
    OP_08 $01, $80, $00                     ; D3C8
    OP_0E $01                               ; D3CC
    OP_16 $00, $01, $88                     ; D3CE
    OP_16 $00, $01, $88                     ; D3D2
    OP_16 $00, $01, $88                     ; D3D6
    OP_16 $00, $01, $88                     ; D3DA
    OP_08 $00, $10, $00                     ; D3DE
    OP_08 $01, $20, $00                     ; D3E2
    MSG_RANGE $0B, $05, $03                 ; D3E6
    OP_0F $01                               ; D3EA
    OP_08 $01, $20, $01                     ; D3EC
    HIDE_ACTORS {$01}                       ; D3F0
    OP_08 $00, $80, $05                     ; D3F3
    END_SCRIPT                              ; D3F7
Script_ED:
    REQUIRE_SET $C9                         ; D3F8
    REQUIRE_CLEAR $CA                       ; D3FA
    PLACE_ACTOR $01, $02, $0360, $0350      ; D3FC
    PLACE_ACTOR $02, $0B, $0380, $0350      ; D403
    END_SCRIPT                              ; D40A
Script_EE:
    REQUIRE_SET $C9                         ; D40B
    REQUIRE_CLEAR $CA                       ; D40D
    SET_FLAG $CA                            ; D40F
    MSG_RANGE $0B, $17, $02                 ; D411
    OP_08 $01, $10, $01                     ; D415
    OP_08 $01, $80, $00                     ; D419
    MSG_RANGE $0B, $19, $01                 ; D41D
    OP_08 $01, $80, $01                     ; D421
    HIDE_ACTORS {$01}                       ; D425
    OP_08 $02, $20, $01                     ; D428
    OP_08 $02, $80, $01                     ; D42C
    HIDE_ACTORS {$02}                       ; D430
    END_SCRIPT                              ; D433
Script_EF:
    REQUIRE_SET $CA                         ; D434
    REQUIRE_CLEAR $CB                       ; D436
    PLACE_ACTOR $03, $08, $0080, $0060      ; D438
    END_SCRIPT                              ; D43F
Script_F0:
    REQUIRE_SET $CB                         ; D440
    REQUIRE_CLEAR $CC                       ; D442
    SET_FLAG $CC                            ; D444
    OP_08 $00, $40, $02                     ; D446
    MSG_RANGE $0B, $5B, $01                 ; D44A
    PLACE_ACTOR $01, $05, $FFFF, $FFFF      ; D44E
    OP_08 $01, $40, $01                     ; D455
    OP_08 $01, $10, $01                     ; D459
    OP_08 $01, $80, $00                     ; D45D
    FADE_IN                                 ; D461
    FADE_IN                                 ; D462
    FADE_IN                                 ; D463
    MSG_RANGE $0B, $5C, $02                 ; D464
    OP_08 $00, $80, $00                     ; D468
    OP_08 $01, $80, $00                     ; D46C
    WAIT $1E                                ; D470
    BATTLE $22, $00, $FF                    ; D472
    PLACE_ACTOR $02, $08, $0170, $0250      ; D476
    PLACE_ACTOR $03, $05, $0180, $0220      ; D47D
    FADE_IN                                 ; D484
    MSG_RANGE $0B, $5E, $03                 ; D485
    OP_08 $01, $80, $00                     ; D489
    MSG_RANGE $0B, $61, $01                 ; D48D
    OP_08 $00, $40, $00                     ; D491
    MSG_RANGE $0B, $62, $02                 ; D495
    OP_08 $00, $80, $00                     ; D499
    MSG_RANGE $0B, $64, $03                 ; D49D
    OP_08 $02, $40, $00                     ; D4A1
    MSG_RANGE $0B, $67, $01                 ; D4A5
    OP_08 $01, $80, $00                     ; D4A9
    MSG_RANGE $0B, $68, $01                 ; D4AD
    OP_08 $03, $80, $00                     ; D4B1
    WAIT $1E                                ; D4B5
    OP_08 $03, $20, $00                     ; D4B7
    WAIT $1E                                ; D4BB
    OP_08 $03, $80, $00                     ; D4BD
    WAIT $1E                                ; D4C1
    OP_08 $03, $10, $00                     ; D4C3
    WAIT $1E                                ; D4C7
    OP_08 $03, $40, $00                     ; D4C9
    OP_08 $01, $80, $00                     ; D4CD
    MSG_RANGE $0B, $69, $02                 ; D4D1
    OP_08 $02, $80, $00                     ; D4D5
    MSG_RANGE $0B, $6B, $03                 ; D4D9
    OP_08 $03, $80, $01                     ; D4DD
    TAKE_DOOR $00                           ; D4E1
    END_SCRIPT                              ; D4E3
Script_F1:
    REQUIRE_SET $CC                         ; D4E4
    REQUIRE_CLEAR $CD                       ; D4E6
    OP_2A $00, $04                          ; D4E8
    END_SCRIPT                              ; D4EB
Script_F2:
    REQUIRE_SET $CC                         ; D4EC
    REQUIRE_CLEAR $CD                       ; D4EE
    MSG_RANGE $0B, $6E, $01                 ; D4F0
    OP_08 $00, $80, $02                     ; D4F4
    OP_08 $00, $10, $0C                     ; D4F8
    MSG_RANGE $0B, $71, $02                 ; D4FC
    OP_08 $00, $20, $05                     ; D500
    OP_08 $00, $40, $00                     ; D504
    MSG_RANGE $0B, $73, $01                 ; D508
    WAIT $32                                ; D50C
    MSG_RANGE $0B, $74, $01                 ; D50E
    WAIT $32                                ; D512
    OP_08 $00, $10, $05                     ; D514
    WAIT $32                                ; D518
    MSG_RANGE $0B, $75, $01                 ; D51A
    WAIT $50                                ; D51E
    OP_18 $03, $05, $04, $04, $04, $04      ; D520
    PARTY_REMOVE $05                        ; D527
    TAKE_DOOR $01                           ; D529
    END_SCRIPT                              ; D52B
Script_FD:
    REQUIRE_SET $E4                         ; D52C
    REQUIRE_CLEAR $E5                       ; D52E
    PLACE_ACTOR $03, $08, $0070, $0060      ; D530
    PLACE_ACTOR $04, $02, $0070, $0050      ; D537
    PLACE_ACTOR $05, $0B, $0090, $0050      ; D53E
    PLACE_ACTOR $01, $08, $0080, $0060      ; D545
    PLACE_ACTOR $02, $08, $0090, $0060      ; D54C
    END_SCRIPT                              ; D553
Script_FE:
    REQUIRE_SET $E4                         ; D554
    REQUIRE_CLEAR $E5                       ; D556
    SET_FLAG $E5                            ; D558
    MSG_RANGE $0C, $59, $0F                 ; D55A
    OP_08 $00, $40, $01                     ; D55E
    OP_08 $01, $80, $01                     ; D562
    HIDE_ACTORS {$01}                       ; D566
    OP_08 $02, $80, $01                     ; D569
    OP_08 $02, $20, $01                     ; D56D
    HIDE_ACTORS {$02}                       ; D571
    OP_08 $04, $10, $01                     ; D574
    HIDE_ACTORS {$04}                       ; D578
    OP_08 $05, $20, $01                     ; D57B
    HIDE_ACTORS {$05}                       ; D57F
    OP_08 $03, $10, $01                     ; D582
    OP_08 $03, $80, $01                     ; D586
    HIDE_ACTORS {$03}                       ; D58A
    OP_08 $00, $40, $02                     ; D58D
    END_SCRIPT                              ; D591
; unused: leftover script bytes and $30 filler after END_SCRIPT (left by the hack's editor); nothing points here
    .byte $FF,$30,$30,$30,$30,$30,$30,$30,$30,$30,$30,$30,$30,$30,$30,$30; D592
    .byte $30,$30,$30,$30,$30,$FF                                   ; D5A2
Script_F4:
    REQUIRE_SET $CC                         ; D5A8
    REQUIRE_CLEAR $CD                       ; D5AA
    HIDE_ACTORS {$00}                       ; D5AC
    END_SCRIPT                              ; D5AF
Script_F5:
    REQUIRE_SET $CC                         ; D5B0
    REQUIRE_CLEAR $CD                       ; D5B2
    MSG_RANGE $0B, $94, $10                 ; D5B4
    TAKE_DOOR $01                           ; D5B8
    END_SCRIPT                              ; D5BA
Script_F6:
    REQUIRE_SET $CC                         ; D5BB
    REQUIRE_CLEAR $CD                       ; D5BD
    PLACE_ACTOR $01, $02, $0020, $0050      ; D5BF
    PLACE_ACTOR $0A, $08, $0030, $0060      ; D5C6
    END_SCRIPT                              ; D5CD
Script_F7:
    REQUIRE_SET $CC                     ; D5CE
    REQUIRE_CLEAR $CD                   ; D5D0
    SET_FLAG $CD                        ; D5D2
    MSG_RANGE $0C, $00, $04             ; D5D4
    OP_08 $00, $20, $00                 ; D5D8
    MSG_RANGE $0C, $04, $16             ; D5DC
    OP_08 $0A, $10, $02                 ; D5E0
    OP_08 $0A, $40, $01                 ; D5E4
    OP_08 $0A, $10, $03                 ; D5E8
    OP_08 $0A, $40, $05                 ; D5EC
    HIDE_ACTORS {$0A}                   ; D5F0
    OP_08 $01, $40, $01                 ; D5F3
    OP_08 $01, $10, $03                 ; D5F7
    OP_08 $01, $40, $01                 ; D5FB
    OP_08 $01, $10, $03                 ; D5FF
    OP_08 $01, $40, $05                 ; D603
    HIDE_ACTORS {$01}                   ; D607
    OP_08 $00, $40, $01                 ; D60A
    MSG_RANGE $0C, $1A, $01             ; D60E
    OP_08 $00, $10, $02                 ; D612
    OP_08 $00, $40, $01                 ; D616
    OP_08 $00, $10, $03                 ; D61A
    MSG_RANGE $0C, $1B, $01             ; D61E
    OP_08 $00, $40, $00                 ; D622
    .byte $3F,$03,$3F,$D9               ; D626
    .byte $3F,$04,$5B,$CD               ; D62A
    END_SCRIPT                          ; D62E
Script_F8:
    REQUIRE_SET $CD                         ; D62F
    REQUIRE_CLEAR $CE                       ; D631
    PLACE_ACTOR $0A, $0B, $0030, $0060      ; D633
    PLACE_ACTOR $0B, $00, $0020, $0070      ; D63A
    END_SCRIPT                              ; D641
Script_F9:
    REQUIRE_SET $CD                         ; D642
    REQUIRE_CLEAR $CE                       ; D644
    SET_FLAG $CE                            ; D646
    MSG_RANGE $0C, $1C, $07                 ; D648
    OP_08 $0A, $20, $01                     ; D64C
    HIDE_ACTORS {$0A, $0B}                  ; D650
    END_SCRIPT                              ; D654
; field script nothing points to (no table entry, CALL or pointer): never runs
DeadScript_D655:
    REQUIRE_SET $E2                         ; D655
    REQUIRE_CLEAR $E3                       ; D657
    OP_08 $00, $80, $06                     ; D659
    PLACE_ACTOR $01, $02, $FFFF, $FFFF      ; D65D
    OP_08 $01, $10, $02                     ; D664
    OP_08 $01, $80, $01                     ; D668
    OP_08 $01, $10, $00                     ; D66C
    MSG_RANGE $0C, $38, $01                 ; D670
    PLACE_ACTOR $02, $02, $FFFF, $FFFF      ; D674
    OP_08 $02, $10, $01                     ; D67B
    OP_08 $02, $20, $00                     ; D67F
    MSG_RANGE $0C, $39, $01                 ; D683
    YESNO_GOTO $0C, $3A, $FB, $01           ; D687
    FADE_OUT                                ; D68C
    WAIT $28                                ; D68D
    OP_30                                   ; D68F
    FADE_IN                                 ; D690
    SET_FLAG $E3                            ; D691
    MSG_RANGE $0C, $3D, $03                 ; D693
    OP_08 $01, $20, $02                     ; D697
    OP_08 $01, $40, $00                     ; D69B
    MSG_RANGE $0C, $40, $05                 ; D69F
    OP_08 $02, $20, $01                     ; D6A3
    HIDE_ACTORS {$02}                       ; D6A7
    OP_08 $01, $40, $01                     ; D6AA
    HIDE_ACTORS {$01}                       ; D6AE
    END_SCRIPT                              ; D6B1
; field script nothing points to (no table entry, CALL or pointer): never runs
DeadScript_D6B2:
    OP_08 $02, $20, $01                     ; D6B2
    HIDE_ACTORS {$02}                       ; D6B6
    OP_08 $01, $40, $01                     ; D6B9
    OP_08 $01, $20, $02                     ; D6BD
    HIDE_ACTORS {$01}                       ; D6C1
    END_SCRIPT                              ; D6C4
Script_FC:
    REQUIRE_SET $E3                         ; D6C5
    REQUIRE_CLEAR $E4                       ; D6C7
    PLACE_ACTOR $02, $02, $0070, $0080      ; D6C9
    END_SCRIPT                              ; D6D0
Event_04:
    REQUIRE_SET $EA                         ; D6D1
    REQUIRE_CLEAR $EB                       ; D6D3
    SET_FLAG $EB                            ; D6D5
    WAIT $64                                ; D6D7
    OP_08 $00, $20, $00                     ; D6D9
    WAIT $32                                ; D6DD
    OP_08 $00, $10, $00                     ; D6DF
    WAIT $32                                ; D6E3
    OP_08 $00, $40, $06                     ; D6E5
    OP_08 $00, $20, $04                     ; D6E9
    OP_08 $00, $80, $00                     ; D6ED
    MSG_RANGE $0C, $92, $07                 ; D6F1
    OP_08 $00, $20, $03                     ; D6F5
    OP_08 $00, $40, $00                     ; D6F9
    END_SCRIPT                              ; D6FD
    .byte $30,$FF,$FF                                               ; D6FE
ScriptTableA:
    .word Script_00, Script_01, Script_02, Script_03                ; D701
    .word Script_04, Script_05, Script_06, Script_07                ; D709
    .word Script_08, Script_09, Script_0A, Script_0B                ; D711
    .word Script_0C, Script_0D, Script_0E, Script_0F                ; D719
    .word Script_10, Script_11, Script_12, Script_13                ; D721
    .word Script_14, Script_15, Script_16, Script_17                ; D729
    .word Script_18, Script_19, Script_1A, Script_1B                ; D731
    .word Script_1C, Script_1D, Script_1E, Script_1F                ; D739
    .word Script_20, Script_21, Script_22, Script_23                ; D741
    .word Script_24, Script_25, Script_26, Script_27                ; D749
    .word Script_28, Script_29, Script_2A, Script_2B                ; D751
    .word Script_2C, Script_2D, Script_2E, Script_2F                ; D759
    .word Script_30, Script_31, Script_32, Script_33                ; D761
    .word Script_34, Script_35, Script_36, Script_37                ; D769
    .word Script_38, Script_39, Script_3A, Script_3B                ; D771
    .word Script_3C, Script_3D, Script_3E, Script_3F                ; D779
    .word Script_40, Script_41, Script_42, Script_43                ; D781
    .word Script_44, Script_45, Script_46, Script_47                ; D789
    .word Script_48, Script_49, Script_4A, Script_4B                ; D791
    .word Script_4C, Script_4D, Script_4E, Script_4F                ; D799
    .word Script_50, Script_51, Script_52, Script_53                ; D7A1
    .word Script_54, Script_55, Script_56, Script_57                ; D7A9
    .word Script_58, Script_59, Script_5A, Script_5B                ; D7B1
    .word Script_5C, Script_5D, Script_5E, Script_5F                ; D7B9
    .word Script_60, Script_61, Script_62, Script_63                ; D7C1
    .word Script_64, Script_65, Script_66, Script_67                ; D7C9
    .word Script_68, Script_69, Script_6A, Script_6B                ; D7D1
    .word Script_6C, Script_6D, Script_6E, Script_6F                ; D7D9
    .word Script_70, Script_71, Script_72, Script_73                ; D7E1
    .word Script_74, Script_75, Script_76, Script_77                ; D7E9
    .word Script_78, Script_79, Script_7A, Script_7B                ; D7F1
    .word Script_7C, Script_7D, Script_7E, Script_7F                ; D7F9
ScriptTableB:
    .word Script_80, Script_81, Script_82, Script_83                ; D801
    .word Script_84, Script_85, Script_86, Script_87                ; D809
    .word Script_88, Script_89, Script_8A, Script_8B                ; D811
    .word Script_8C, Script_8D, Script_8E, Script_8F                ; D819
    .word Script_90, Script_91, Script_92, Script_93                ; D821
    .word Script_94, Script_95, Script_96, Script_97                ; D829
    .word Script_98, Script_99, Script_9A, Script_9B                ; D831
    .word Script_9C, Script_9D, Script_9E, Script_9F                ; D839
    .word Script_A0, Script_A1, Script_A2, Script_A3                ; D841
    .word Script_A4, Script_A5, Script_A6, Script_A7                ; D849
    .word Script_A8, Script_A9, Script_AA, Script_AB                ; D851
    .word Script_AC, Script_AD, Script_AE, Script_AF                ; D859
    .word Script_B0, Script_B1, Script_B2, Script_B3                ; D861
    .word Script_B4, Script_B5, Script_B6, Script_B7                ; D869
    .word Script_B8, Script_B9, Script_BA, Script_BB                ; D871
    .word Script_BC, Script_BD, Script_BE, Script_BF                ; D879
    .word Script_C0, Script_C1, Script_C2, Script_C3                ; D881
    .word Script_C4, Script_C5, Script_C6, Script_C7                ; D889
    .word Script_C8, Script_C9, Script_CA, Script_CB                 ; D891
    .word Script_CC, Script_CD, Script_CE, Script_CF                ; D899
    .word Script_D0, Script_D1, Script_D2, Script_D3                ; D8A1
    .word Script_D4, Script_D5, Script_D6, Script_D7                ; D8A9
    .word Script_D8, Script_D9, Script_DA, Script_DB                ; D8B1
    .word Script_DC, Script_DD, Script_DE, Script_DF                ; D8B9
    .word Script_E0, Script_E1, Script_E2, Script_E3                ; D8C1
    .word Script_E4, Script_E5, Script_E6, Script_E7                ; D8C9
    .word Script_E8, Script_E9, Script_EA, Script_EB                ; D8D1
    .word Script_EC, Script_ED, Script_EE, Script_EF                ; D8D9
    .word Script_F0, Script_F1, Script_F2, Script_F3                ; D8E1
    .word Script_F4, Script_F5, Script_F6, Script_F7                ; D8E9
    .word Script_F8, Script_F9, Script_FA, Script_FB                ; D8F1
    .word Script_FC, Script_FD, Script_FE                           ; D8F9
EventTable:
    .word Event_00, Event_01, Event_02, Event_03                    ; D8FF
    .word Event_04, Event_05, Event_06, Event_07                    ; D907
    .word Event_08, Event_09, Event_0A, Event_0B                    ; D90F
    .word Event_0B, Event_0D, Event_0E, Event_0F                    ; D917
    .word Event_10, Event_11, Event_12, Event_13                    ; D91F
    .word Event_14, Event_15, Event_16, Event_17                    ; D927
    .word Event_18, Event_19, Event_1A, Event_1B                    ; D92F
    .word Event_1C, Event_1D, Event_1E, $3030                       ; D937
    .word Event_20, Event_21, Event_22, Event_23                    ; D93F
    .word Event_24, Event_25, Event_26, Event_27                    ; D947
    .word Event_28, Event_29, Event_2A, Event_2B                    ; D94F
    .word Event_2C, Event_2D, Event_2E, Event_2F                    ; D957
    .word Event_30, Event_31, Event_32, Event_33                    ; D95F
    .word Event_34, Event_35, Event_36, Event_37                    ; D967
    .word Event_38, Event_39, Event_3A, Event_3B                    ; D96F
    .word Event_3C, Event_3D, Event_3E, Event_3F                    ; D977
    .word Event_40, Event_41, Event_42, Event_43                    ; D97F
    .word Event_44, Event_45, Event_46, Event_47                    ; D987
    .word Event_48, Event_49, Event_4A, Event_4B                    ; D98F
    .word Event_4C, Event_4D, Event_4E, Event_4F                    ; D997
    .word Event_50, Event_51, Event_52, Event_53                    ; D99F
    .word Event_54, Event_55, Event_56, Event_57                    ; D9A7
    .word Event_58, Event_59, Event_5A, Event_5B                    ; D9AF
    .word Event_5C, Event_5D, Event_5E, Event_5F                    ; D9B7
    .word Event_60, Event_61, Event_62, Event_63                    ; D9BF
    .word Event_64, $3030, $3030, $3030                             ; D9C7
    .word $3030, $3030, $3030, $3030                                ; D9CF
    .word $3030, $3030, $3030, $3030                                ; D9D7
    .word $3030, $3030, $3030, $3030                                ; D9DF
    .word $3030, $3030, $3030, $3030                                ; D9E7
    .word $3030, $3030, $3030                                       ; D9EF
Event_64:
    REQUIRE_CLEAR $FF                       ; D9F5
    MSG_RANGE $0A, $B1, $01                 ; D9F7
    SET_FLAG $FF                            ; D9FB
    END_SCRIPT                              ; D9FD
    .byte $30,$30,$30,$30,$30,$FF                                   ; D9FE
Event_01:
    REQUIRE_SET $E6                         ; DA04
    REQUIRE_CLEAR $E7                       ; DA06
    PLACE_ACTOR $0B, $00, $00B0, $04D0      ; DA08
    END_SCRIPT                              ; DA0F
Event_02:
    DEC_COUNTER                             ; DA10
    REQUIRE_COUNTER $01                     ; DA11
    TAKE_DOOR $00                           ; DA13
    END_SCRIPT                              ; DA15
Event_03:
    REQUIRE_CLEAR $EA                       ; DA16
    SET_FLAG $EA                            ; DA18
    MSG_RANGE $0C, $8C, $02                 ; DA1A
    PLACE_ACTOR $01, $02, $FFFF, $FFFF      ; DA1E
    OP_08 $01, $10, $01                     ; DA25
    OP_08 $01, $20, $00                     ; DA29
    MSG_RANGE $0C, $8E, $01                 ; DA2D
    PLACE_ACTOR $02, $08, $FFFF, $FFFF      ; DA31
    OP_08 $02, $80, $01                     ; DA38
    OP_08 $02, $40, $00                     ; DA3C
    MSG_RANGE $0C, $8F, $03                 ; DA40
    OP_0F $00                               ; DA44
    OP_0E $01                               ; DA46
    OP_0E $02                               ; DA48
    OP_16 $01, $02, $24                     ; DA4A
    OP_0F $02                               ; DA4E
    OP_0F $01                               ; DA50
    HIDE_ACTORS {$01, $02}                  ; DA52
    OP_0E $00                               ; DA56
    END_SCRIPT                              ; DA58
; field script nothing points to (no table entry, CALL or pointer): never runs
DeadScript_DA59:
    REQUIRE_SET $EA                         ; DA59
    REQUIRE_CLEAR $EB                       ; DA5B
    SET_FLAG $EB                            ; DA5D
    MSG_RANGE $0C, $92, $07                 ; DA5F
    OP_08 $00, $40, $01                     ; DA63
    END_SCRIPT                              ; DA67
Event_05:
    REQUIRE_CLEAR $EC                       ; DA68
    SET_FLAG $EC                            ; DA6A
    WALK_AS_PLAYER $00, $80, $02                     ; DA6C
    PLACE_ACTOR $03, $05, $FFFF, $FFFF      ; DA70
    OP_08 $03, $80, $01                     ; DA77
    OP_08 $03, $40, $00                     ; DA7B
    MSG_RANGE $0C, $99, $05                 ; DA7F
    OP_08 $03, $40, $01                     ; DA83
    HIDE_ACTORS {$03}                       ; DA87
    END_SCRIPT                              ; DA8A
Event_06:
    REQUIRE_SET $ED                         ; DA8B
    REQUIRE_CLEAR $EE                       ; DA8D
    HIDE_ACTORS {$00}                       ; DA8F
    PLACE_ACTOR $06, $01, $0190, $0070      ; DA92
    PLACE_ACTOR $07, $02, $0190, $0080      ; DA99
    PLACE_ACTOR $08, $00, $0180, $0080      ; DAA0
    END_SCRIPT                              ; DAA7
Event_07:
    REQUIRE_SET $ED                         ; DAA8
    REQUIRE_CLEAR $EE                       ; DAAA
    SET_FLAG $EE                            ; DAAC
    MSG_RANGE $0C, $A6, $02                 ; DAAE
    OP_08 $07, $20, $00                     ; DAB2
    MSG_RANGE $0C, $A8, $02                 ; DAB6
    OP_08 $06, $20, $00                     ; DABA
    MSG_RANGE $0C, $AA, $05                 ; DABE
    TAKE_DOOR $00                           ; DAC2
    END_SCRIPT                              ; DAC4
    .byte $30,$30,$30,$30,$30,$30,$30,$30,$30,$30,$30,$FF           ; DAC5
Event_09:
    REQUIRE_SET $EF                         ; DAD1
    REQUIRE_CLEAR $F0                       ; DAD3
    TAKE_DOOR $00                           ; DAD5
    END_SCRIPT                              ; DAD7
; field script nothing points to (no table entry, CALL or pointer): never runs
DeadScript_DAD8:
    REQUIRE_SET $EF                         ; DAD8
    REQUIRE_CLEAR $F0                       ; DADA
    WALK_AS_PLAYER $00, $80, $0A            ; DADC
    PLACE_ACTOR $01, $02, $FFFF, $FFFF      ; DAE0
    OP_08 $01, $10, $01                     ; DAE7
    OP_08 $01, $20, $00                     ; DAEB
    MSG_RANGE $0C, $C3, $01                 ; DAEF
    OP_08 $00, $10, $00                     ; DAF3
    MSG_RANGE $0C, $C4, $03                 ; DAF7
    PLACE_ACTOR $05, $0B, $FFFF, $FFFF      ; DAFB
    OP_08 $05, $20, $01                     ; DB02
    OP_08 $05, $10, $00                     ; DB06
    MSG_RANGE $0C, $C6, $01                 ; DB0A
    OP_08 $00, $20, $00                     ; DB0E
    MSG_RANGE $0C, $C7, $01                 ; DB12
    OP_08 $01, $40, $00                     ; DB16
    MSG_RANGE $0C, $C8, $01                 ; DB1A
    OP_08 $00, $40, $00                     ; DB1E
    PLACE_ACTOR $02, $08, $0080, $01A0      ; DB22
    PLACE_ACTOR $06, $08, $0090, $01A0      ; DB29
    OP_0F $00                               ; DB30
    OP_0E $02                               ; DB32
    OP_0E $06                               ; DB34
    OP_16 $02, $06, $88                     ; DB36
    OP_16 $02, $06, $88                     ; DB3A
    OP_16 $02, $06, $88                     ; DB3E
    OP_16 $02, $06, $88                     ; DB42
    MSG_RANGE $0C, $C9, $01                 ; DB46
    OP_08 $05, $80, $01                     ; DB4A
    OP_08 $00, $20, $01                     ; DB4E
    OP_08 $01, $80, $01                     ; DB52
    OP_08 $01, $20, $01                     ; DB56
    OP_08 $05, $20, $01                     ; DB5A
    OP_08 $01, $20, $01                     ; DB5E
    OP_08 $00, $10, $00                     ; DB62
    OP_08 $01, $10, $00                     ; DB66
    OP_08 $05, $10, $00                     ; DB6A
    OP_16 $02, $06, $88                     ; DB6E
    OP_16 $02, $06, $88                     ; DB72
    OP_16 $02, $06, $88                     ; DB76
    OP_08 $06, $10, $00                     ; DB7A
    OP_08 $02, $10, $00                     ; DB7E
    OP_16 $02, $06, $11                     ; DB82
    OP_16 $02, $06, $11                     ; DB86
    MSG_RANGE $0C, $CA, $09                 ; DB8A
    TAKE_DOOR $00                           ; DB8E
    END_SCRIPT                              ; DB90
; field script nothing points to (no table entry, CALL or pointer): never runs
DeadScript_DB91:
    REQUIRE_SET $EF                         ; DB91
    REQUIRE_CLEAR $F0                       ; DB93
    PLACE_ACTOR $01, $02, $0070, $0120      ; DB95
    PLACE_ACTOR $03, $02, $0060, $0120      ; DB9C
    END_SCRIPT                              ; DBA3
; field script nothing points to (no table entry, CALL or pointer): never runs
DeadScript_DBA4:
    REQUIRE_SET $EF                         ; DBA4
    REQUIRE_CLEAR $F0                       ; DBA6
    SET_FLAG $F0                            ; DBA8
    MSG_RANGE $0C, $D3, $03                 ; DBAA
    PLACE_ACTOR $02, $0B, $0090, $0130      ; DBAE
    MSG_RANGE $0C, $D6, $07                 ; DBB5
    OP_08 $00, $10, $01                     ; DBB9
    MSG_RANGE $0C, $DD, $02                 ; DBBD
    OP_08 $01, $10, $01                     ; DBC1
    OP_08 $01, $40, $00                     ; DBC5
    MSG_RANGE $0C, $DF, $01                 ; DBC9
    OP_08 $00, $80, $00                     ; DBCD
    MSG_RANGE $0C, $E0, $04                 ; DBD1
    HIDE_ACTORS {$02}                       ; DBD5
    MSG_RANGE $0C, $E4, $08                 ; DBD8
    OP_18 $03, $05, $04, $04, $04, $04      ; DBDC
    PLACE_ACTOR $02, $0B, $0090, $0130      ; DBE3
    OP_08 $00, $10, $00                     ; DBEA
    OP_08 $01, $10, $00                     ; DBEE
    MSG_RANGE $0C, $EC, $01                 ; DBF2
    FADE_OUT                                ; DBF6
    HIDE_ACTORS {$02}                       ; DBF7
    WAIT $1E                                ; DBFA
    FADE_IN                                 ; DBFC
    OP_08 $01, $40, $00                     ; DBFD
    OP_08 $00, $80, $00                     ; DC01
    MSG_RANGE $0C, $ED, $01                 ; DC05
    FADE_OUT                                ; DC09
    PLACE_ACTOR $02, $02, $0070, $0130      ; DC0A
    WAIT $1E                                ; DC11
    FADE_IN                                 ; DC13
    MSG_RANGE $0C, $EE, $01                 ; DC14
    OP_08 $00, $20, $00                     ; DC18
    OP_08 $01, $20, $00                     ; DC1C
    MSG_RANGE $0C, $EF, $05                 ; DC20
    HIDE_ACTORS {$02}                       ; DC24
    MSG_RANGE $0C, $F4, $01                 ; DC27
    OP_08 $00, $80, $00                     ; DC2B
    OP_08 $01, $40, $00                     ; DC2F
    MSG_RANGE $0C, $F5, $06                 ; DC33
    MSG_RANGE $0D, $00, $02                 ; DC37
    TAKE_DOOR $00                           ; DC3B
    END_SCRIPT                              ; DC3D
Event_0D:
    REQUIRE_SET $F0                         ; DC3E
    REQUIRE_CLEAR $F1                       ; DC40
    HIDE_ACTORS {$00}                       ; DC42
    PLACE_ACTOR $01, $08, $0070, $00D0      ; DC45
    END_SCRIPT                              ; DC4C
    .res 70, $30                                                    ; DC4D
    .byte $FF                                                       ; DC93
Event_0F:
    REQUIRE_SET $F1                         ; DC94
    REQUIRE_CLEAR $F2                       ; DC96
    HIDE_ACTORS {$00}                       ; DC98
    END_SCRIPT                              ; DC9B
    .res 63, $30                                                    ; DC9C
    .byte $FF                                                       ; DCDB
Event_11:
    REQUIRE_SET $F1                         ; DCDC
    REQUIRE_CLEAR $F2                       ; DCDE
    HIDE_ACTORS {$00}                       ; DCE0
    PLACE_ACTOR $01, $05, $0080, $0260      ; DCE3
    PLACE_ACTOR $02, $08, $0070, $0280      ; DCEA
    PLACE_ACTOR $03, $08, $0080, $0280      ; DCF1
    END_SCRIPT                              ; DCF8
Event_15:
    REQUIRE_SET $F2                         ; DCF9
    REQUIRE_CLEAR $F3                       ; DCFB
    PLACE_ACTOR $05, $02, $0060, $0240      ; DCFD
    PLACE_ACTOR $04, $08, $0070, $0250      ; DD04
    PLACE_ACTOR $06, $0B, $0080, $0240      ; DD0B
    PLACE_ACTOR $02, $02, $0080, $0260      ; DD12
    PLACE_ACTOR $07, $08, $0060, $0260      ; DD19
    END_SCRIPT                              ; DD20
    .byte $30,$FF                                                   ; DD21
Event_16:
    REQUIRE_SET $F2                         ; DD23
    REQUIRE_CLEAR $F3                       ; DD25
    SET_FLAG $F3                            ; DD27
    MSG_RANGE $0D, $5B, $1E                 ; DD29
    MSG_RANGE $0A, $8A, $01                 ; DD2D
    MSG_LIST $0D, {$79, $7A, $7D}           ; DD31
    MSG_RANGE $0A, $8B, $01                 ; DD37
    MSG_LIST $0D, {$7E, $7B, $7C}           ; DD3B
    MSG_RANGE $0A, $8C, $02                 ; DD41
    MSG_RANGE $0D, $7F, $01                 ; DD45
    OP_08 $04, $80, $01                     ; DD49
    HIDE_ACTORS {$04}                       ; DD4D
    OP_08 $06, $20, $01                     ; DD50
    HIDE_ACTORS {$06}                       ; DD54
    OP_08 $05, $10, $01                     ; DD57
    HIDE_ACTORS {$05}                       ; DD5B
    OP_08 $07, $80, $02                     ; DD5E
    HIDE_ACTORS {$07}                       ; DD62
    OP_0F $00                               ; DD65
    OP_16 $02, $08, $88                     ; DD67
    OP_16 $02, $08, $88                     ; DD6B
    HIDE_ACTORS {$02}                       ; DD6F
    OP_0E $00                               ; DD72
    PARTY_ADD $01, $05                      ; DD74
    PARTY_ADD $04, $05                      ; DD77
    PARTY_ADD $05, $05                      ; DD7A
    PARTY_ADD $06, $05                      ; DD7D
    END_SCRIPT                              ; DD80
    .byte $FF                                                       ; DD81
Event_18:
    HIDE_ACTORS {$00}                       ; DD82
    FADE_IN                                 ; DD85
    MSG_RANGE $0D, $AC, $01                 ; DD86
    WAIT $64                                ; DD8A
    MOVE $10, $10                           ; DD8C
    PLACE_ACTOR $00, $02, $017A, $003A      ; DD8F
    WAIT $32                                ; DD96
    OP_08 $00, $40, $00                     ; DD98
    WAIT $32                                ; DD9C
    OP_08 $00, $80, $00                     ; DD9E
    WAIT $32                                ; DDA2
    OP_08 $00, $20, $00                     ; DDA4
    WAIT $32                                ; DDA8
    MSG_RANGE $0B, $6F, $01                 ; DDAA
    OP_08 $00, $80, $00                     ; DDAE
    WAIT $32                                ; DDB2
    OP_08 $00, $40, $00                     ; DDB4
    WAIT $32                                ; DDB8
    OP_08 $00, $10, $00                     ; DDBA
    WAIT $32                                ; DDBE
    HIDE_ACTORS {$00}                       ; DDC0
    WAIT $64                                ; DDC3
    MOVE $10, $10                           ; DDC5
    MSG_RANGE $0B, $70, $01                 ; DDC8
    WAIT $F0                                ; DDCC
    MOVE $10, $10                           ; DDCE
    MSG_RANGE $0D, $AD, $01                 ; DDD1
    WAIT $A0                                ; DDD5
    FADE_OUT                                ; DDD7
    RESET                                   ; DDD8
; unused: leftover script bytes and $30 filler after END_SCRIPT (left by the hack's editor); nothing points here
    .byte $FF,$FF,$29,$00,$01,$01,$FF,$30,$30,$30,$30,$30,$30,$30,$30,$30; DDD9
    .res 95, $30                                                    ; DDE9
    .byte $FF                                                       ; DE48
Event_13:
    REQUIRE_SET $F2                         ; DE49
    REQUIRE_CLEAR $F3                       ; DE4B
    PLACE_ACTOR $01, $0B, $0090, $0070      ; DE4D
    END_SCRIPT                              ; DE54
Event_14:
    REQUIRE_SET $F2                         ; DE55
    REQUIRE_CLEAR $F3                       ; DE57
    MSG_RANGE $0D, $49, $12                 ; DE59
    TAKE_DOOR $00                           ; DE5D
    END_SCRIPT                              ; DE5F
; unused: leftover script bytes and $30 filler after END_SCRIPT (left by the hack's editor); nothing points here
    .res 50, $30                                                    ; DE60
    .byte $80,$0F,$0F,$00,$0E,$04,$0E,$06,$16,$04,$06,$21,$0F,$04,$0F,$06; DE92
    .byte $0A,$04,$06,$FF,$08,$05,$80,$01,$0A,$05,$FF,$FF,$30,$30,$30,$30; DEA2
    .byte $30,$30,$30,$30,$30,$30,$30,$FF,$30,$30,$30,$30,$30,$30   ; DEB2
Event_19:
    OP_30                                   ; DEC0
    OP_30                                   ; DEC1
    OP_30                                   ; DEC2
    OP_30                                   ; DEC3
    OP_30                                   ; DEC4
    END_SCRIPT                              ; DEC5
    .byte $30,$30,$30,$FF                                           ; DEC6
Event_1A:
    REQUIRE_SET $A8                         ; DECA
    REQUIRE_CLEAR $F6                       ; DECC
    SET_FLAG $F6                            ; DECE
    HIDE_ACTORS {$03}                       ; DED0
    END_SCRIPT                              ; DED3
Event_1B:
    REQUIRE_SET $B0                         ; DED4
    REQUIRE_CLEAR $B6                       ; DED6
    HIDE_ACTORS {$01}                       ; DED8
    END_SCRIPT                              ; DEDB
Event_1C:
    REQUIRE_SET $6D                         ; DEDC
    REQUIRE_CLEAR $70                       ; DEDE
    SET_FLAG $70                            ; DEE0
    OP_08 $00, $40, $02                     ; DEE2
    OP_08 $00, $10, $00                     ; DEE6
    PLACE_ACTOR $06, $08, $0140, $00E0      ; DEEA
    OP_08 $06, $80, $02                     ; DEF1
    OP_08 $06, $20, $05                     ; DEF5
    MSG_RANGE $04, $AA, $04                 ; DEF9
    WAIT $1E                                ; DEFD
    TAKE_DOOR $00                           ; DEFF
    END_SCRIPT                              ; DF01
Event_1D:
    REQUIRE_SET $1B                         ; DF02
    REQUIRE_CLEAR $F6                       ; DF04
    PLACE_ACTOR $04, $05, $0080, $0050      ; DF06
    END_SCRIPT                              ; DF0D
; field script nothing points to (no table entry, CALL or pointer): never runs
DeadScript_DF0E:
    REQUIRE_SET $E3                     ; DF0E
    REQUIRE_CLEAR $E4                   ; DF10
    OP_08 $00, $80, $06                 ; DF12
    PLACE_ACTOR $01, $02, $FFFF, $FFFF  ; DF16
    OP_08 $01, $10, $02                 ; DF1D
    OP_08 $01, $80, $01                 ; DF21
    OP_08 $01, $10, $00                 ; DF25
    MSG_RANGE $0C, $38, $01             ; DF29
    PLACE_ACTOR $02, $02, $FFFF, $FFFF  ; DF2D
    OP_08 $02, $10, $01                 ; DF34
    OP_08 $02, $20, $00                 ; DF38
    MSG_RANGE $0C, $39, $01             ; DF3C
    YESNO_GOTO $0C, $3A, $FB, $01       ; DF40
    FADE_OUT                            ; DF45
    WAIT $28                            ; DF46
    OP_30                               ; DF48
    FADE_IN                             ; DF49
    SET_FLAG $E3                        ; DF4A
    OP_08 $01, $20, $02                 ; DF4C
    OP_08 $01, $40, $00                 ; DF50
    MSG_RANGE $0C, $40, $05             ; DF54
    OP_08 $02, $20, $01                 ; DF58
    HIDE_ACTORS {$02}                   ; DF5C
    OP_08 $01, $40, $01                 ; DF5F
    HIDE_ACTORS {$01}                   ; DF63
    END_SCRIPT                          ; DF66
    .byte $30,$30,$30,$30,$30,$30,$30                           ; DF67
    .res 80, $30                                                    ; DF6E
Event_20:
    END_SCRIPT                              ; DFBE
Event_21:
    END_SCRIPT                              ; DFBF
Event_22:
    END_SCRIPT                              ; DFC0
Event_23:
    END_SCRIPT                              ; DFC1
Event_24:
    END_SCRIPT                              ; DFC2
Event_25:
    END_SCRIPT                              ; DFC3
Event_26:
    END_SCRIPT                              ; DFC4
Event_27:
    END_SCRIPT                              ; DFC5
Event_28:
    END_SCRIPT                              ; DFC6
Event_29:
    END_SCRIPT                              ; DFC7
Event_2A:
    END_SCRIPT                              ; DFC8
Event_2B:
    END_SCRIPT                              ; DFC9
Event_2C:
    END_SCRIPT                              ; DFCA
Event_2D:
    END_SCRIPT                              ; DFCB
Event_2E:
    END_SCRIPT                              ; DFCC
Event_2F:
    END_SCRIPT                              ; DFCD
Event_30:
    END_SCRIPT                              ; DFCE
Event_31:
    END_SCRIPT                              ; DFCF
Event_32:
    REQUIRE_CLEAR $FE                       ; DFD0
    SET_VEHICLE $02                         ; DFD2
    OP_2A $00, $02                          ; DFD4
    SET_FLAG $FE                            ; DFD7
    END_SCRIPT                              ; DFD9
Event_33:
    END_SCRIPT                              ; DFDA
Event_34:
    END_SCRIPT                              ; DFDB
Event_35:
    END_SCRIPT                              ; DFDC
Event_36:
    END_SCRIPT                              ; DFDD
Event_37:
    END_SCRIPT                              ; DFDE
Event_38:
    END_SCRIPT                              ; DFDF
Event_39:
    END_SCRIPT                              ; DFE0
Event_3A:
    END_SCRIPT                              ; DFE1
Event_3B:
    END_SCRIPT                              ; DFE2
Event_3C:
    END_SCRIPT                              ; DFE3
Event_3D:
    END_SCRIPT                              ; DFE4
Event_3E:
    END_SCRIPT                              ; DFE5
Event_3F:
    END_SCRIPT                              ; DFE6
Event_40:
    END_SCRIPT                              ; DFE7
Event_41:
    END_SCRIPT                              ; DFE8
Event_42:
    END_SCRIPT                              ; DFE9
Event_43:
    END_SCRIPT                              ; DFEA
Event_44:
    END_SCRIPT                              ; DFEB
Event_45:
    END_SCRIPT                              ; DFEC
Event_46:
    END_SCRIPT                              ; DFED
Event_47:
    END_SCRIPT                              ; DFEE
Event_48:
    END_SCRIPT                              ; DFEF
Event_49:
    END_SCRIPT                              ; DFF0
Event_4A:
    END_SCRIPT                              ; DFF1
Event_4B:
    END_SCRIPT                              ; DFF2
Event_4C:
    END_SCRIPT                              ; DFF3
Event_4D:
    END_SCRIPT                              ; DFF4
Event_4E:
    END_SCRIPT                              ; DFF5
Event_4F:
    END_SCRIPT                              ; DFF6
Event_50:
    END_SCRIPT                              ; DFF7
Event_51:
    END_SCRIPT                              ; DFF8
Event_52:
    END_SCRIPT                              ; DFF9
Event_53:
    END_SCRIPT                              ; DFFA
Event_54:
    END_SCRIPT                              ; DFFB
Event_55:
    END_SCRIPT                              ; DFFC
Event_56:
    END_SCRIPT                              ; DFFD
Event_57:
    END_SCRIPT                              ; DFFE
Event_58:
    END_SCRIPT                              ; DFFF
Event_59:
    END_SCRIPT                              ; E000
Event_5A:
    END_SCRIPT                              ; E001
Event_5B:
    END_SCRIPT                              ; E002
Event_5C:
    END_SCRIPT                              ; E003
Event_5D:
    END_SCRIPT                              ; E004
Event_5E:
    END_SCRIPT                              ; E005
Event_5F:
    END_SCRIPT                              ; E006
Event_60:
    END_SCRIPT                              ; E007
Event_61:
    END_SCRIPT                              ; E008
Event_62:
    END_SCRIPT                              ; E009
Event_63:
    END_SCRIPT                              ; E00A
    .byte $FF                                                       ; E00B
; copy of 00:D100
TestFlag:
    sec                             ; E00C
    sbc  #$01                       ; E00D
    pha                             ; E00F
    and  #$07                       ; E010
    tax                             ; E012
    pla                             ; E013
    lsr  a                          ; E014
    lsr  a                          ; E015
    lsr  a                          ; E016
    tay                             ; E017
    lda  story_flags,y              ; E018
    and  BitMasks,x                    ; E01B
    beq  @skip                      ; E01E
    sec                             ; E020
    rts                             ; E021

@skip:
    clc                             ; E022
    rts                             ; E023

; bit masks 01-80 by bit number (copy of 00:BitMasks)
BitMasks:
    .byte $01,$02,$04,$08,$10,$20,$40,$80                           ; E024
SetStoryFlag:
    sec                             ; E02C
    sbc  #$01                       ; E02D
    pha                             ; E02F
    and  #$07                       ; E030
    tax                             ; E032
    pla                             ; E033
    lsr  a                          ; E034
    lsr  a                          ; E035
    lsr  a                          ; E036
    tay                             ; E037
    lda  story_flags,y              ; E038
    ora  BitMasks,x                    ; E03B
    sta  story_flags,y              ; E03E
    rts                             ; E041

ClearStoryFlag:
    sec                             ; E042
    sbc  #$01                       ; E043
    pha                             ; E045
    and  #$07                       ; E046
    tax                             ; E048
    pla                             ; E049
    lsr  a                          ; E04A
    lsr  a                          ; E04B
    lsr  a                          ; E04C
    tay                             ; E04D
    lda  BitMasks,x                    ; E04E
    eor  #$FF                       ; E051
    and  story_flags,y              ; E053
    sta  story_flags,y              ; E056
    rts                             ; E059

; dead code: nothing jumps or calls here (same bytes as 00:D14E)
Dead_E05A:
    bne  LE05E                      ; E05A
    clc                             ; E05C
    rts                             ; E05D

LE05E:
    sec                             ; E05E
    sbc  #$01                       ; E05F
    pha                             ; E061
    and  #$07                       ; E062
    tax                             ; E064
    pla                             ; E065
    lsr  a                          ; E066
    lsr  a                          ; E067
    lsr  a                          ; E068
    tay                             ; E069
    lda  chest_flags,y              ; E06A
    and  BitMasks,x             ; E06D
    bne  LE074                      ; E070
    clc                             ; E072
    rts                             ; E073

LE074:
    sec                             ; E074
    rts                             ; E075

; dead code: nothing jumps or calls here
Dead_E076:
    sec                             ; E076
    sbc  #$01                       ; E077
    pha                             ; E079
    and  #$07                       ; E07A
    tax                             ; E07C
    pla                             ; E07D
    lsr  a                          ; E07E
    lsr  a                          ; E07F
    lsr  a                          ; E080
    tay                             ; E081
    lda  chest_flags,y              ; E082
    ora  BitMasks,x                    ; E085
    sta  chest_flags,y              ; E088
    rts                             ; E08B

TestKeyItem:
    sec                             ; E08C
    sbc  #$01                       ; E08D
    pha                             ; E08F
    and  #$07                       ; E090
    tax                             ; E092
    pla                             ; E093
    lsr  a                          ; E094
    lsr  a                          ; E095
    lsr  a                          ; E096
    tay                             ; E097
    lda  key_items,y                ; E098
    and  BitMasks,x                    ; E09B
    beq  @skip                      ; E09E
    sec                             ; E0A0
    rts                             ; E0A1

@skip:
    clc                             ; E0A2
    rts                             ; E0A3

GiveKeyItem:
    sec                             ; E0A4
    sbc  #$01                       ; E0A5
    pha                             ; E0A7
    and  #$07                       ; E0A8
    tax                             ; E0AA
    pla                             ; E0AB
    lsr  a                          ; E0AC
    lsr  a                          ; E0AD
    lsr  a                          ; E0AE
    tay                             ; E0AF
    lda  key_items,y                ; E0B0
    ora  BitMasks,x                    ; E0B3
    sta  key_items,y                ; E0B6
    rts                             ; E0B9

RemoveKeyItem:
    sec                             ; E0BA
    sbc  #$01                       ; E0BB
    pha                             ; E0BD
    and  #$07                       ; E0BE
    tax                             ; E0C0
    pla                             ; E0C1
    lsr  a                          ; E0C2
    lsr  a                          ; E0C3
    lsr  a                          ; E0C4
    tay                             ; E0C5
    lda  BitMasks,x                    ; E0C6
    eor  #$FF                       ; E0C9
    and  key_items,y                ; E0CB
    sta  key_items,y                ; E0CE
    rts                             ; E0D1

AnimTilesTick:
    lda  $D4                        ; E0D2
    bne  @skip                      ; E0D4
    rts                             ; E0D6

@skip:
    ldx  zp_map_id                  ; E0D7
    lda  AnimTileMapTypes,x         ; E0D9
    bne  @skip2                     ; E0DC
    rts                             ; E0DE

@skip2:
    inc  $BC                        ; E0DF
    lda  $BC                        ; E0E1
    cmp  #$1E                       ; E0E3
    bcs  @skip3                     ; E0E5
    rts                             ; E0E7

@skip3:
    lda  #$00                       ; E0E8
    sta  $BC                        ; E0EA
    inc  $BD                        ; E0EC
    lda  $BD                        ; E0EE
    cmp  #$08                       ; E0F0
    bcc  @skip4                     ; E0F2
    lda  #$00                       ; E0F4
    sta  $BD                        ; E0F6
@skip4:
    lda  AnimTileMapTypes,x         ; E0F8
    asl  a                          ; E0FB
    tay                             ; E0FC
    lda  AnimTilesTickTable,y                    ; E0FD
    sta  $0E                        ; E100
    lda  AnimTilesTickTable+1,y                    ; E102
    sta  $0F                        ; E105
    lda  #$00                       ; E107
    sta  PPUADDR                    ; E109
    sta  PPUADDR                    ; E10C
    lda  $BD                        ; E10F
    asl  a                          ; E111
    asl  a                          ; E112
    adc  #$03                       ; E113
    tay                             ; E115
    lda  ($0E),y                    ; E116
    pha                             ; E118
    dey                             ; E119
    lda  ($0E),y                    ; E11A
    pha                             ; E11C
    dey                             ; E11D
    lda  ($0E),y                    ; E11E
    pha                             ; E120
    dey                             ; E121
    lda  ($0E),y                    ; E122
    jsr  UploadAnimTile             ; E124
    pla                             ; E127
    jsr  UploadAnimTile             ; E128
    pla                             ; E12B
    jsr  UploadAnimTile             ; E12C
    pla                             ; E12F
    jsr  UploadAnimTile             ; E130
    rts                             ; E133

UploadAnimTile:
    sec                             ; E134
    sbc  #$01                       ; E135
    asl  a                          ; E137
    asl  a                          ; E138
    asl  a                          ; E139
    asl  a                          ; E13A
    tay                             ; E13B
    ldx  #$10                       ; E13C
@loop:
    lda  $0500,y                    ; E13E
    sta  PPUDATA                    ; E141
    iny                             ; E144
    dex                             ; E145
    bne  @loop                      ; E146
    rts                             ; E148

; by animated-tile type (AnimTileMapTypes; entry 0 unused = type 1): 8 steps of 4 tile slots
AnimTilesTickTable:
    .word AnimTilesTickSteps_1, AnimTilesTickSteps_1, AnimTilesTickSteps_2, AnimTilesTickSteps_3                            ; E149
    .word AnimTilesTickSteps_4, AnimTilesTickSteps_5, AnimTilesTickSteps_6                                   ; E151
; animated-tile type 1: 8 steps (30 frames each) x 4 bytes = which 16-byte tile of the 0500 buffer goes to tiles 3,2,1,0 (read from byte 3 down)
AnimTilesTickSteps_1:
    .byte $01,$02,$03,$04                                       ; E157 step 0
    .byte $05,$06,$07,$08                                       ; E15B step 1
    .byte $09,$0A,$0B,$0C                                       ; E15F step 2
    .byte $0D,$0E,$0F,$10                                       ; E163 step 3
    .byte $04,$03,$02,$01                                       ; E167 step 4
    .byte $08,$07,$06,$05                                       ; E16B step 5
    .byte $0C,$0B,$0A,$09                                       ; E16F step 6
    .byte $10,$0F,$0E,$0D                                       ; E173 step 7
; animated-tile type 2: 8 steps (30 frames each) x 4 bytes = which 16-byte tile of the 0500 buffer goes to tiles 3,2,1,0 (read from byte 3 down)
AnimTilesTickSteps_2:
    .byte $01,$02,$03,$04                                       ; E177 step 0
    .byte $05,$06,$07,$08                                       ; E17B step 1
    .byte $09,$0A,$0B,$0C                                       ; E17F step 2
    .byte $0D,$0E,$0F,$10                                       ; E183 step 3
    .byte $04,$03,$02,$01                                       ; E187 step 4
    .byte $08,$07,$06,$05                                       ; E18B step 5
    .byte $0C,$0B,$0A,$09                                       ; E18F step 6
    .byte $10,$0F,$0E,$0D                                       ; E193 step 7
; animated-tile type 3: 8 steps (30 frames each) x 4 bytes = which 16-byte tile of the 0500 buffer goes to tiles 3,2,1,0 (read from byte 3 down)
AnimTilesTickSteps_3:
    .byte $01,$02,$03,$04                                       ; E197 step 0
    .byte $05,$06,$07,$08                                       ; E19B step 1
    .byte $09,$0A,$0B,$0C                                       ; E19F step 2
    .byte $0D,$0E,$0F,$10                                       ; E1A3 step 3
    .byte $02,$01,$04,$03                                       ; E1A7 step 4
    .byte $06,$05,$08,$07                                       ; E1AB step 5
    .byte $0A,$09,$0C,$0B                                       ; E1AF step 6
    .byte $0E,$0D,$10,$0F                                       ; E1B3 step 7
; animated-tile type 4: 8 steps (30 frames each) x 4 bytes = which 16-byte tile of the 0500 buffer goes to tiles 3,2,1,0 (read from byte 3 down)
AnimTilesTickSteps_4:
    .byte $01,$02,$03,$04                                       ; E1B7 step 0
    .byte $05,$06,$07,$08                                       ; E1BB step 1
    .byte $09,$0A,$0B,$0C                                       ; E1BF step 2
    .byte $0D,$0E,$0F,$10                                       ; E1C3 step 3
    .byte $04,$03,$02,$01                                       ; E1C7 step 4
    .byte $08,$07,$06,$05                                       ; E1CB step 5
    .byte $0C,$0B,$0A,$09                                       ; E1CF step 6
    .byte $10,$0F,$0E,$0D                                       ; E1D3 step 7
; animated-tile type 5: 8 steps (30 frames each) x 4 bytes = which 16-byte tile of the 0500 buffer goes to tiles 3,2,1,0 (read from byte 3 down)
AnimTilesTickSteps_5:
    .byte $01,$02,$03,$04                                       ; E1D7 step 0
    .byte $05,$06,$07,$08                                       ; E1DB step 1
    .byte $09,$0A,$0B,$0C                                       ; E1DF step 2
    .byte $0D,$0E,$0F,$10                                       ; E1E3 step 3
    .byte $03,$04,$01,$02                                       ; E1E7 step 4
    .byte $07,$08,$05,$06                                       ; E1EB step 5
    .byte $0B,$0C,$09,$0A                                       ; E1EF step 6
    .byte $0F,$10,$0D,$0E                                       ; E1F3 step 7
; animated-tile type 6: 8 steps (30 frames each) x 4 bytes = which 16-byte tile of the 0500 buffer goes to tiles 3,2,1,0 (read from byte 3 down)
AnimTilesTickSteps_6:
    .byte $01,$02,$03,$04                                       ; E1F7 step 0
    .byte $05,$06,$07,$08                                       ; E1FB step 1
    .byte $09,$0A,$0B,$0C                                       ; E1FF step 2
    .byte $0D,$0E,$0F,$10                                       ; E203 step 3
    .byte $0D,$0E,$0F,$10                                       ; E207 step 4
    .byte $09,$0A,$0B,$0C                                       ; E20B step 5
    .byte $05,$06,$07,$08                                       ; E20F step 6
    .byte $01,$02,$03,$04                                       ; E213 step 7
; copy of 00:E748
AnimTileMapTypes:
    .byte $06,$00,$01,$00,$00,$00,$00,$00,$00,$00,$00,$02,$02,$00,$00,$00; E217
    .byte $00,$00,$00,$00,$00,$00,$00,$02,$00,$00,$00,$00,$00,$00,$00,$00; E227
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$02; E237
    .byte $00,$00,$00,$03,$04,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00; E247
    .byte $00,$00,$00,$00,$00,$00,$05,$00,$00,$00,$00,$00,$00,$00,$00,$00; E257
    .byte $00,$00,$00,$00,$00,$06,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00; E267
    .res 74, $00                                                    ; E277
CameraFromPlayer:
    lda  $0304                      ; E2C1
    clc                             ; E2C4
    adc  zp_cam_x_lo                ; E2C5
    sta  $06                        ; E2C7
    lda  $0305                      ; E2C9
    adc  zp_cam_x_hi                ; E2CC
    asl  $06                        ; E2CE
    rol  a                          ; E2D0
    asl  $06                        ; E2D1
    rol  a                          ; E2D3
    asl  $06                        ; E2D4
    rol  a                          ; E2D6
    asl  $06                        ; E2D7
    rol  a                          ; E2D9
    sta  $F0                        ; E2DA
    lda  $0306                      ; E2DC
    clc                             ; E2DF
    adc  zp_cam_y_lo                ; E2E0
    sta  $06                        ; E2E2
    lda  $0307                      ; E2E4
    adc  zp_cam_y_hi                ; E2E7
    asl  $06                        ; E2E9
    rol  a                          ; E2EB
    asl  $06                        ; E2EC
    rol  a                          ; E2EE
    asl  $06                        ; E2EF
    rol  a                          ; E2F1
    asl  $06                        ; E2F2
    rol  a                          ; E2F4
    sta  $F1                        ; E2F5
    lda  #$00                       ; E2F7
    sta  $06                        ; E2F9
    lda  zp_map_id                  ; E2FB
@loop:
    cmp  #$0A                       ; E2FD
    bcc  @skip                      ; E2FF
    sbc  #$0A                       ; E301
    inc  $06                        ; E303
    bne  @loop                      ; E305
@skip:
    asl  $06                        ; E307
    asl  $06                        ; E309
    asl  $06                        ; E30B
    asl  $06                        ; E30D
    adc  $06                        ; E30F
    sta  $F2                        ; E311
    lda  $5D                        ; E313
    sta  $F3                        ; E315
    rts                             ; E317

; dead code: nothing jumps or calls here (same bytes as 00:E849)
Dead_E318:
    ldx  #$00                       ; E318
    sta  $06                        ; E31A
    lsr  a                          ; E31C
    lsr  a                          ; E31D
    lsr  a                          ; E31E
    beq  @skip2                     ; E31F
    tay                             ; E321
    lda  #$FF                       ; E322
@loop2:
    sta  story_flags,x              ; E324
    inx                             ; E327
    dey                             ; E328
    bne  @loop2                     ; E329
@skip2:
    lda  $06                        ; E32B
    and  #$07                       ; E32D
    tay                             ; E32F
    lda  LowBitMasks,y                    ; E330
    sta  story_flags,x              ; E333
    rts                             ; E336

; (1 << n) - 1 for n = 0-7 (copy of 00:LowBitMasks); read only by Dead_E318
LowBitMasks:
    .byte $00,$01,$03,$07,$0F,$1F,$3F,$7F                           ; E337
NoOpE33F:
    rts                             ; E33F

PlayerFacing:
    ldx  $0301                      ; E340
    lda  FacingFromPose,x                    ; E343
    sta  $0301                      ; E346
    rts                             ; E349

; player pose $0301 -> facing code 02 right, 05 down, 08 up, 0B left (copy of 00:FacingFromPose; op 01, FacingOffsetTest, PlayerFacing)
FacingFromPose:
    .byte $02,$02,$02,$05,$05,$05,$08,$08,$08,$0B,$0B,$0B           ; E34A
WaitNMI:
    lda  #$FF                       ; E356
    sta  zp_nmi_wait                ; E358
@loop:
    lda  zp_nmi_wait                ; E35A
    bne  @loop                      ; E35C
    rts                             ; E35E

RestoreFieldScreen:
    lda  #$FF                       ; E35F
    sta  $D4                        ; E361
    jsr  WaitNMI                    ; E363
    lda  $1D                        ; E366
    sta  zp_scroll_x                ; E368
    lda  $1E                        ; E36A
    sta  zp_scroll_y                ; E36C
    lda  $1C                        ; E36E
    sta  zp_ppuctrl                 ; E370
    lda  #$1E                       ; E372
    sta  zp_ppumask                 ; E374
    lda  #$00                       ; E376
    sta  $83                        ; E378
    jsr  WaitNMI                    ; E37A
    jsr  FadeInSteps                ; E37D
    jsr  WaitNMI                    ; E380
    rts                             ; E383

FadeInSteps:
    lda  #$00                       ; E384
    jsr  QueuePaletteLevel          ; E386
    ldx  #$05                       ; E389
    jsr  WaitXFrames                ; E38B
    lda  #$01                       ; E38E
    jsr  QueuePaletteLevel          ; E390
    ldx  #$03                       ; E393
    jsr  WaitXFrames                ; E395
    lda  #$02                       ; E398
    jsr  QueuePaletteLevel          ; E39A
    ldx  #$02                       ; E39D
    jsr  WaitXFrames                ; E39F
    lda  #$03                       ; E3A2
    jsr  QueuePaletteLevel          ; E3A4
    jsr  FadeInFixColors                    ; E3A7
    rts                             ; E3AA

FadeInFixColors:
    ldx  #$10                       ; E3AB
    lda  vram_queue,x               ; E3AD
    inx                             ; E3B0
    cmp  vram_queue,x               ; E3B1
    bne  @skip                      ; E3B4
    pha                             ; E3B6
    lda  #$30                       ; E3B7
    sta  vram_queue,x               ; E3B9
    pla                             ; E3BC
@skip:
    inx                             ; E3BD
    cmp  vram_queue,x               ; E3BE
    bne  @skip2                     ; E3C1
    pha                             ; E3C3
    lda  #$27                       ; E3C4
    sta  vram_queue,x               ; E3C6
    pla                             ; E3C9
@skip2:
    inx                             ; E3CA
    cmp  vram_queue,x               ; E3CB
    bne  @done                      ; E3CE
    lda  #$11                       ; E3D0
    sta  vram_queue,x               ; E3D2
@done:
    rts                             ; E3D5

; dead code: nothing jumps or calls here (same bytes as 00:EAB6)
Dead_E3D6:
    lda  $50                        ; E3D6
    lsr  a                          ; E3D8
    lsr  a                          ; E3D9
    lsr  a                          ; E3DA
    lsr  a                          ; E3DB
    sta  $80                        ; E3DC
    lda  $51                        ; E3DE
    lsr  a                          ; E3E0
    lsr  a                          ; E3E1
    lsr  a                          ; E3E2
    lsr  a                          ; E3E3
    sta  $81                        ; E3E4
    rts                             ; E3E6

    .byte $A5,$50,$85,$86,$A5,$51,$85,$87,$60                       ; E3E7
FadeOutSteps:
    lda  #$04                       ; E3F0
    jsr  QueuePaletteLevel          ; E3F2
    ldx  #$05                       ; E3F5
    jsr  WaitXFrames                ; E3F7
    lda  #$05                       ; E3FA
    jsr  QueuePaletteLevel          ; E3FC
    ldx  #$03                       ; E3FF
    jsr  WaitXFrames                ; E401
    lda  #$06                       ; E404
    jsr  QueuePaletteLevel          ; E406
    ldx  #$01                       ; E409
    jsr  WaitXFrames                ; E40B
    jsr  WaitNMI                    ; E40E
    jsr  QueuePaletteFill                    ; E411
    jsr  WaitNMI                    ; E414
    rts                             ; E417

QueuePaletteLevel:
    sta  $06                        ; E418
    ldx  #$01                       ; E41A
    lda  #$20                       ; E41C
    sta  vram_queue,x               ; E41E
    lda  #$3F                       ; E421
    inx                             ; E423
    sta  vram_queue,x               ; E424
    lda  #$00                       ; E427
    inx                             ; E429
    sta  vram_queue,x               ; E42A
    jsr  QueueMapPalette                    ; E42D
    lda  #$01                       ; E430
    sta  vram_queue                 ; E432
    lda  #$FF                       ; E435
    sta  zp_vram_queue_on           ; E437
    rts                             ; E439

QueueMapPalette:
    ldy  #$00                       ; E43A
    lda  $0775                      ; E43C
    cmp  #$02                       ; E43F
    bcc  @skip                      ; E441
    lda  zp_map_screen              ; E443
    asl  a                          ; E445
    tay                             ; E446
@skip:
    lda  $07D2,y                    ; E447
    sta  $02                        ; E44A
    iny                             ; E44C
    lda  $07D2,y                    ; E44D
    sta  $03                        ; E450
    ldy  #$00                       ; E452
@loop:
    jsr  FarRead_02                 ; E454
    sta  $08                        ; E457
    tya                             ; E459
    pha                             ; E45A
    jsr  FadeColor                  ; E45B
    inx                             ; E45E
    sta  vram_queue,x               ; E45F
    pla                             ; E462
    tay                             ; E463
    iny                             ; E464
    cpy  #$10                       ; E465
    bne  @loop                      ; E467
    ldy  #$00                       ; E469
    lda  $07D0,y                    ; E46B
    sta  $02                        ; E46E
    iny                             ; E470
    lda  $07D0,y                    ; E471
    sta  $03                        ; E474
    ldy  #$00                       ; E476
@loop2:
    jsr  FarRead_02                 ; E478
    sta  $08                        ; E47B
    tya                             ; E47D
    pha                             ; E47E
    jsr  FadeColor                  ; E47F
    inx                             ; E482
    sta  vram_queue,x               ; E483
    pla                             ; E486
    tay                             ; E487
    iny                             ; E488
    cpy  #$10                       ; E489
    bne  @loop2                     ; E48B
    rts                             ; E48D

FadeColor:
    lda  $08                        ; E48E
    and  #$0F                       ; E490
    sta  $07                        ; E492
    lda  $08                        ; E494
    lsr  a                          ; E496
    lsr  a                          ; E497
    lsr  a                          ; E498
    lsr  a                          ; E499
    cmp  #$00                       ; E49A
    beq  @skip                      ; E49C
    sec                             ; E49E
    sbc  #$01                       ; E49F
    asl  a                          ; E4A1
    asl  a                          ; E4A2
    asl  a                          ; E4A3
    clc                             ; E4A4
    adc  $06                        ; E4A5
    tay                             ; E4A7
    lda  FadeColorData,y                    ; E4A8
@skip:
    asl  a                          ; E4AB
    asl  a                          ; E4AC
    asl  a                          ; E4AD
    asl  a                          ; E4AE
    ora  $07                        ; E4AF
    rts                             ; E4B1

; fade: row = level-1 (levels 1-3), column = $06 (0-7): brightness steps (x 16) taken off the color (copy of 00:FadeColorData)
FadeColorData:
    .byte $00,$01,$01,$01,$00,$00,$00,$00                       ; E4B2 level 0
    .byte $00,$01,$02,$02,$01,$00,$00,$00                       ; E4BA level 1
    .byte $00,$01,$02,$03,$02,$01,$00,$00                       ; E4C2 level 2
ActorToScreen:
    jsr  ActorOffset                ; E4CA
    lda  $0300,y                    ; E4CD
    and  #$40                       ; E4D0
    beq  @skip                      ; E4D2
    sec                             ; E4D4
    rts                             ; E4D5

@skip:
    lda  $0300,y                    ; E4D6
    ora  #$40                       ; E4D9
    sta  $0300,y                    ; E4DB
    iny                             ; E4DE
    iny                             ; E4DF
    iny                             ; E4E0
    iny                             ; E4E1
    lda  $0300,y                    ; E4E2
    sec                             ; E4E5
    sbc  zp_cam_x_lo                ; E4E6
    sta  $0300,y                    ; E4E8
    iny                             ; E4EB
    lda  #$00                       ; E4EC
    sta  $0300,y                    ; E4EE
    iny                             ; E4F1
    lda  $0300,y                    ; E4F2
    sec                             ; E4F5
    sbc  zp_cam_y_lo                ; E4F6
    sta  $0300,y                    ; E4F8
    iny                             ; E4FB
    lda  #$00                       ; E4FC
    sta  $0300,y                    ; E4FE
    clc                             ; E501
    rts                             ; E502

ActorToMap:
    jsr  ActorOffset                ; E503
    lda  $0300,y                    ; E506
    and  #$40                       ; E509
    bne  @skip                      ; E50B
    sec                             ; E50D
    rts                             ; E50E

@skip:
    lda  $0300,y                    ; E50F
    and  #$BF                       ; E512
    sta  $0300,y                    ; E514
    iny                             ; E517
    iny                             ; E518
    iny                             ; E519
    iny                             ; E51A
    lda  $0300,y                    ; E51B
    clc                             ; E51E
    adc  zp_cam_x_lo                ; E51F
    sta  $0300,y                    ; E521
    iny                             ; E524
    lda  $0300,y                    ; E525
    adc  zp_cam_x_hi                ; E528
    sta  $0300,y                    ; E52A
    iny                             ; E52D
    lda  $0300,y                    ; E52E
    clc                             ; E531
    adc  zp_cam_y_lo                ; E532
    sta  $0300,y                    ; E534
    iny                             ; E537
    lda  $0300,y                    ; E538
    adc  zp_cam_y_hi                ; E53B
    sta  $0300,y                    ; E53D
    clc                             ; E540
    rts                             ; E541

NoOpE542:
    rts                             ; E542

    .byte $60                                                       ; E543
Shr4_09:
    clc                             ; E544
    ror  $0A                        ; E545
    ror  $09                        ; E547
    clc                             ; E549
    ror  $0A                        ; E54A
    ror  $09                        ; E54C
    clc                             ; E54E
    ror  $0A                        ; E54F
    ror  $09                        ; E551
    clc                             ; E553
    ror  $0A                        ; E554
    ror  $09                        ; E556
    ldx  #$00                       ; E558
    lda  $0778,x                    ; E55A
    sta  $02                        ; E55D
    inx                             ; E55F
    lda  $0778,x                    ; E560
    sta  $03                        ; E563
    lda  $00                        ; E565
    asl  a                          ; E567
    asl  a                          ; E568
    asl  a                          ; E569
    sta  $0B                        ; E56A
    rts                             ; E56C

Shr4_07:
    clc                             ; E56D
    ror  $08                        ; E56E
    ror  $07                        ; E570
    clc                             ; E572
    ror  $08                        ; E573
    ror  $07                        ; E575
    clc                             ; E577
    ror  $08                        ; E578
    ror  $07                        ; E57A
    clc                             ; E57C
    ror  $08                        ; E57D
    ror  $07                        ; E57F
    clc                             ; E581
    ror  $08                        ; E582
    ror  $07                        ; E584
    rts                             ; E586

WalkPoseStep:
    inx                             ; E587
    cpx  #$01                       ; E588
    bne  @skip                      ; E58A
    lda  $0301                      ; E58C
    sec                             ; E58F
    sbc  #$01                       ; E590
    sta  $0301                      ; E592
    jmp  @done                      ; E595

@skip:
    cpx  #$05                       ; E598
    bne  @skip2                     ; E59A
    lda  $0301                      ; E59C
    sec                             ; E59F
    sbc  #$01                       ; E5A0
    sta  $0301                      ; E5A2
    jmp  @done                      ; E5A5

@skip2:
    cpx  #$09                       ; E5A8
    bne  @skip3                     ; E5AA
    lda  $0301                      ; E5AC
    clc                             ; E5AF
    adc  #$01                       ; E5B0
    sta  $0301                      ; E5B2
    jmp  @done                      ; E5B5

@skip3:
    cpx  #$0D                       ; E5B8
    bne  @done                      ; E5BA
    lda  $0301                      ; E5BC
    sec                             ; E5BF
    sbc  #$01                       ; E5C0
    sta  $0301                      ; E5C2
@done:
    rts                             ; E5C5

ActorWalkPoseStep:
    inx                             ; E5C6
    cpx  #$01                       ; E5C7
    bne  @skip                      ; E5C9
    jsr  PoseDecMidCell                    ; E5CB
    iny                             ; E5CE
    lda  $0300,y                    ; E5CF
    sec                             ; E5D2
    sbc  #$01                       ; E5D3
    sta  $0300,y                    ; E5D5
    dey                             ; E5D8
    jmp  @done                      ; E5D9

@skip:
    cpx  #$05                       ; E5DC
    bne  @skip2                     ; E5DE
    jsr  PoseDecMidCell                    ; E5E0
    iny                             ; E5E3
    lda  $0300,y                    ; E5E4
    sec                             ; E5E7
    sbc  #$01                       ; E5E8
    sta  $0300,y                    ; E5EA
    dey                             ; E5ED
    jmp  @done                      ; E5EE

@skip2:
    cpx  #$09                       ; E5F1
    bne  @skip3                     ; E5F3
    jsr  PoseIncMidCell                    ; E5F5
    iny                             ; E5F8
    lda  $0300,y                    ; E5F9
    clc                             ; E5FC
    adc  #$01                       ; E5FD
    sta  $0300,y                    ; E5FF
    dey                             ; E602
    jmp  @done                      ; E603

@skip3:
    cpx  #$0D                       ; E606
    bne  @done                      ; E608
    jsr  PoseDecMidCell                    ; E60A
    iny                             ; E60D
    lda  $0300,y                    ; E60E
    sec                             ; E611
    sbc  #$01                       ; E612
    sta  $0300,y                    ; E614
    dey                             ; E617
@done:
    rts                             ; E618

PoseDecMidCell:
    lda  $06                        ; E619
    and  #$0F                       ; E61B
    beq  @done                      ; E61D
    lda  $0301                      ; E61F
    sec                             ; E622
    sbc  #$01                       ; E623
    sta  $0301                      ; E625
@done:
    rts                             ; E628

PoseIncMidCell:
    lda  $06                        ; E629
    and  #$0F                       ; E62B
    beq  @done                      ; E62D
    lda  $0301                      ; E62F
    clc                             ; E632
    adc  #$01                       ; E633
    sta  $0301                      ; E635
@done:
    rts                             ; E638

ActorFaceRight:
    jsr  ActorOffset                ; E639
    lda  $0300,y                    ; E63C
    and  #$1F                       ; E63F
    bne  @skip                      ; E641
    lda  #$02                       ; E643
    iny                             ; E645
    sta  $0300,y                    ; E646
    jmp  @done                      ; E649

@skip:
    cmp  #$01                       ; E64C
    bne  @skip2                     ; E64E
    lda  #$02                       ; E650
    iny                             ; E652
    sta  $0300,y                    ; E653
    jmp  @done                      ; E656

@skip2:
    cmp  #$02                       ; E659
    bne  @skip3                     ; E65B
    lda  #$00                       ; E65D
    iny                             ; E65F
    sta  $0300,y                    ; E660
    jmp  @done                      ; E663

@skip3:
    cmp  #$03                       ; E666
    bne  @done                      ; E668
    lda  #$00                       ; E66A
    iny                             ; E66C
    sta  $0300,y                    ; E66D
@done:
    rts                             ; E670

ActorFaceLeft:
    jsr  ActorOffset                ; E671
    lda  $0300,y                    ; E674
    and  #$1F                       ; E677
    bne  @skip                      ; E679
    lda  #$0B                       ; E67B
    iny                             ; E67D
    sta  $0300,y                    ; E67E
    jmp  @done                      ; E681

@skip:
    cmp  #$01                       ; E684
    bne  @skip2                     ; E686
    lda  #$07                       ; E688
    iny                             ; E68A
    sta  $0300,y                    ; E68B
    jmp  @done                      ; E68E

@skip2:
    cmp  #$02                       ; E691
    bne  @skip3                     ; E693
    lda  #$07                       ; E695
    iny                             ; E697
    sta  $0300,y                    ; E698
    jmp  @done                      ; E69B

@skip3:
    cmp  #$03                       ; E69E
    bne  @done                      ; E6A0
    lda  #$03                       ; E6A2
    iny                             ; E6A4
    sta  $0300,y                    ; E6A5
@done:
    rts                             ; E6A8

ActorFaceDown:
    jsr  ActorOffset                ; E6A9
    lda  $0300,y                    ; E6AC
    and  #$1F                       ; E6AF
    bne  @skip                      ; E6B1
    lda  #$05                       ; E6B3
    iny                             ; E6B5
    sta  $0300,y                    ; E6B6
    jmp  @done                      ; E6B9

@skip:
    cmp  #$01                       ; E6BC
    bne  @skip2                     ; E6BE
    lda  #$03                       ; E6C0
    iny                             ; E6C2
    sta  $0300,y                    ; E6C3
    jmp  @done                      ; E6C6

@skip2:
    cmp  #$02                       ; E6C9
    bne  @skip3                     ; E6CB
    lda  #$03                       ; E6CD
    iny                             ; E6CF
    sta  $0300,y                    ; E6D0
    jmp  @done                      ; E6D3

@skip3:
    cmp  #$03                       ; E6D6
    bne  @done                      ; E6D8
    lda  #$01                       ; E6DA
    iny                             ; E6DC
    sta  $0300,y                    ; E6DD
@done:
    rts                             ; E6E0

ActorFaceUp:
    jsr  ActorOffset                ; E6E1
    lda  $0300,y                    ; E6E4
    and  #$1F                       ; E6E7
    bne  @skip                      ; E6E9
    lda  #$08                       ; E6EB
    iny                             ; E6ED
    sta  $0300,y                    ; E6EE
    jmp  @done                      ; E6F1

@skip:
    cmp  #$01                       ; E6F4
    bne  @skip2                     ; E6F6
    lda  #$04                       ; E6F8
    iny                             ; E6FA
    sta  $0300,y                    ; E6FB
    jmp  @done                      ; E6FE

@skip2:
    cmp  #$02                       ; E701
    bne  @skip3                     ; E703
    lda  #$06                       ; E705
    iny                             ; E707
    sta  $0300,y                    ; E708
    jmp  @done                      ; E70B

@skip3:
    cmp  #$03                       ; E70E
    bne  @done                      ; E710
    lda  #$02                       ; E712
    iny                             ; E714
    sta  $0300,y                    ; E715
@done:
    rts                             ; E718

MoveActorDir:
    sta  $06                        ; E719
    tya                             ; E71B
    pha                             ; E71C
    txa                             ; E71D
    jsr  ActorOffset                ; E71E
    txa                             ; E721
    pha                             ; E722
    ldx  #$00                       ; E723
@loop:
    jsr  MoveActorPixel                    ; E725
    jsr  ActorWalkPoseStep                    ; E728
    jsr  WaitNMI                    ; E72B
    cpx  #$10                       ; E72E
    bne  @loop                      ; E730
    lda  $06                        ; E732
    and  #$0F                       ; E734
    beq  @skip                      ; E736
    lda  $0301                      ; E738
    clc                             ; E73B
    adc  #$02                       ; E73C
    sta  $0301                      ; E73E
@skip:
    iny                             ; E741
    lda  $0300,y                    ; E742
    clc                             ; E745
    adc  #$02                       ; E746
    sta  $0300,y                    ; E748
    dey                             ; E74B
    pla                             ; E74C
    tax                             ; E74D
    pla                             ; E74E
    tay                             ; E74F
    rts                             ; E750

MoveActorPixel:
    lda  $06                        ; E751
    and  #$01                       ; E753
    beq  @skip                      ; E755
    lda  $0304                      ; E757
    clc                             ; E75A
    adc  #$01                       ; E75B
    sta  $0304                      ; E75D
@skip:
    lda  $06                        ; E760
    and  #$02                       ; E762
    beq  @skip2                     ; E764
    lda  $0304                      ; E766
    sec                             ; E769
    sbc  #$01                       ; E76A
    sta  $0304                      ; E76C
@skip2:
    lda  $06                        ; E76F
    and  #$04                       ; E771
    beq  @skip3                     ; E773
    lda  $0306                      ; E775
    clc                             ; E778
    adc  #$01                       ; E779
    sta  $0306                      ; E77B
@skip3:
    lda  $06                        ; E77E
    and  #$08                       ; E780
    beq  @skip4                     ; E782
    lda  $0306                      ; E784
    sec                             ; E787
    sbc  #$01                       ; E788
    sta  $0306                      ; E78A
@skip4:
    lda  $06                        ; E78D
    and  #$10                       ; E78F
    beq  @skip5                     ; E791
    tya                             ; E793
    clc                             ; E794
    adc  #$04                       ; E795
    tay                             ; E797
    lda  $0300,y                    ; E798
    clc                             ; E79B
    adc  #$01                       ; E79C
    sta  $0300,y                    ; E79E
    tya                             ; E7A1
    sec                             ; E7A2
    sbc  #$04                       ; E7A3
    tay                             ; E7A5
@skip5:
    lda  $06                        ; E7A6
    and  #$20                       ; E7A8
    beq  @skip6                     ; E7AA
    tya                             ; E7AC
    clc                             ; E7AD
    adc  #$04                       ; E7AE
    tay                             ; E7B0
    lda  $0300,y                    ; E7B1
    sec                             ; E7B4
    sbc  #$01                       ; E7B5
    sta  $0300,y                    ; E7B7
    tya                             ; E7BA
    sec                             ; E7BB
    sbc  #$04                       ; E7BC
    tay                             ; E7BE
@skip6:
    lda  $06                        ; E7BF
    and  #$40                       ; E7C1
    beq  @skip7                     ; E7C3
    tya                             ; E7C5
    clc                             ; E7C6
    adc  #$06                       ; E7C7
    tay                             ; E7C9
    lda  $0300,y                    ; E7CA
    clc                             ; E7CD
    adc  #$01                       ; E7CE
    sta  $0300,y                    ; E7D0
    tya                             ; E7D3
    sec                             ; E7D4
    sbc  #$06                       ; E7D5
    tay                             ; E7D7
@skip7:
    lda  $06                        ; E7D8
    and  #$80                       ; E7DA
    beq  @done                      ; E7DC
    tya                             ; E7DE
    clc                             ; E7DF
    adc  #$06                       ; E7E0
    tay                             ; E7E2
    lda  $0300,y                    ; E7E3
    sec                             ; E7E6
    sbc  #$01                       ; E7E7
    sta  $0300,y                    ; E7E9
    tya                             ; E7EC
    sec                             ; E7ED
    sbc  #$06                       ; E7EE
    tay                             ; E7F0
@done:
    rts                             ; E7F1

ActorOffset:
    asl  a                          ; E7F2
    sta  $07                        ; E7F3
    asl  a                          ; E7F5
    asl  a                          ; E7F6
    clc                             ; E7F7
    adc  $07                        ; E7F8
    tay                             ; E7FA
    rts                             ; E7FB

    ldy  #$00                       ; E7FC
@loop:
    lda  ActorOffset_Skip,y                    ; E7FE
    sta  stub_0400,y                ; E801
    iny                             ; E804
    bne  @loop                      ; E805
    jsr  stub_0400                  ; E807
    rts                             ; E80A

ActorOffset_Skip:
; copied to $0400 and run there
.scope
.org $0400
    lda  $80                        ; E80B (RAM 0400)
    sta  M163_PRGHI                 ; E80D (RAM 0402)
    lda  $50                        ; E810 (RAM 0405)
    sta  M163_PRGLO                 ; E812 (RAM 0407)
    lda  $50                        ; E815 (RAM 040A)
    lsr  a                          ; E817 (RAM 040C)
    lsr  a                          ; E818 (RAM 040D)
    lsr  a                          ; E819 (RAM 040E)
    lsr  a                          ; E81A (RAM 040F)
    lsr  a                          ; E81B (RAM 0410)
    lsr  a                          ; E81C (RAM 0411)
    asl  a                          ; E81D (RAM 0412)
    tax                             ; E81E (RAM 0413)
    lda  $8000,x                    ; E81F (RAM 0414)
    sta  $02                        ; E822 (RAM 0417)
    inx                             ; E824 (RAM 0419)
    lda  $8000,x                    ; E825 (RAM 041A)
    sta  $03                        ; E828 (RAM 041D)
    ldy  #$00                       ; E82A (RAM 041F)
R0421:
    lda  ($02),y                    ; E82C (RAM 0421)
    sta  $0770,y                    ; E82E (RAM 0423)
    iny                             ; E831 (RAM 0426)
    cpy  #$0E                       ; E832 (RAM 0427)
    bne  R0421                      ; E834 (RAM 0429)
    lda  $0770                      ; E836 (RAM 042B)
    sta  $06                        ; E839 (RAM 042E)
    lda  #$00                       ; E83B (RAM 0430)
    sta  $07                        ; E83D (RAM 0432)
    lda  $0771                      ; E83F (RAM 0434)
    tax                             ; E842 (RAM 0437)
R0438:
    lda  $07                        ; E843 (RAM 0438)
    clc                             ; E845 (RAM 043A)
    adc  $06                        ; E846 (RAM 043B)
    sta  $07                        ; E848 (RAM 043D)
    dex                             ; E84A (RAM 043F)
    bne  R0438                      ; E84B (RAM 0440)
    asl  a                          ; E84D (RAM 0442)
    sta  $06                        ; E84E (RAM 0443)
    sta  $07                        ; E850 (RAM 0445)
    ldx  #$00                       ; E852 (RAM 0447)
R0449:
    lda  ($02),y                    ; E854 (RAM 0449)
    sta  $0780,x                    ; E856 (RAM 044B)
    iny                             ; E859 (RAM 044E)
    inx                             ; E85A (RAM 044F)
    dec  $06                        ; E85B (RAM 0450)
    bne  R0449                      ; E85D (RAM 0452)
    ldx  #$00                       ; E85F (RAM 0454)
R0456:
    lda  ($02),y                    ; E861 (RAM 0456)
    sta  $07A8,x                    ; E863 (RAM 0458)
    iny                             ; E866 (RAM 045B)
    inx                             ; E867 (RAM 045C)
    dec  $07                        ; E868 (RAM 045D)
    bne  R0456                      ; E86A (RAM 045F)
    lda  ($02),y                    ; E86C (RAM 0461)
    sta  $07D0                      ; E86E (RAM 0463)
    iny                             ; E871 (RAM 0466)
    lda  ($02),y                    ; E872 (RAM 0467)
    sta  $07D1                      ; E874 (RAM 0469)
    iny                             ; E877 (RAM 046C)
    lda  $0775                      ; E878 (RAM 046D)
    asl  a                          ; E87B (RAM 0470)
    sta  $06                        ; E87C (RAM 0471)
    sta  $07                        ; E87E (RAM 0473)
    ldx  #$00                       ; E880 (RAM 0475)
R0477:
    lda  ($02),y                    ; E882 (RAM 0477)
    sta  $07D2,x                    ; E884 (RAM 0479)
    iny                             ; E887 (RAM 047C)
    inx                             ; E888 (RAM 047D)
    dec  $06                        ; E889 (RAM 047E)
    bne  R0477                      ; E88B (RAM 0480)
    ldx  #$00                       ; E88D (RAM 0482)
R0484:
    lda  ($02),y                    ; E88F (RAM 0484)
    sta  $07E6,x                    ; E891 (RAM 0486)
    iny                             ; E894 (RAM 0489)
    inx                             ; E895 (RAM 048A)
    dec  $07                        ; E896 (RAM 048B)
    bne  R0484                      ; E898 (RAM 048D)
    lda  $0775                      ; E89A (RAM 048F)
    cmp  #$02                       ; E89D (RAM 0492)
    bcc  R04C1                      ; E89F (RAM 0494)
    lda  $81                        ; E8A1 (RAM 0496)
    sta  M163_PRGHI                 ; E8A3 (RAM 0498)
    lda  $51                        ; E8A6 (RAM 049B)
    sta  M163_PRGLO                 ; E8A8 (RAM 049D)
    lda  $51                        ; E8AB (RAM 04A0)
    lsr  a                          ; E8AD (RAM 04A2)
    lsr  a                          ; E8AE (RAM 04A3)
    lsr  a                          ; E8AF (RAM 04A4)
    lsr  a                          ; E8B0 (RAM 04A5)
    lsr  a                          ; E8B1 (RAM 04A6)
    lsr  a                          ; E8B2 (RAM 04A7)
    asl  a                          ; E8B3 (RAM 04A8)
    tax                             ; E8B4 (RAM 04A9)
    lda  $8000,x                    ; E8B5 (RAM 04AA)
    sta  $02                        ; E8B8 (RAM 04AD)
    inx                             ; E8BA (RAM 04AF)
    lda  $8000,x                    ; E8BB (RAM 04B0)
    sta  $03                        ; E8BE (RAM 04B3)
    ldy  #$00                       ; E8C0 (RAM 04B5)
R04B7:
    lda  ($02),y                    ; E8C2 (RAM 04B7)
    sta  $07E6,y                    ; E8C4 (RAM 04B9)
    iny                             ; E8C7 (RAM 04BC)
    cpy  #$14                       ; E8C8 (RAM 04BD)
    bne  R04B7                      ; E8CA (RAM 04BF)
R04C1:
    lda  #$00                       ; E8CC (RAM 04C1)
    sta  zp_world_map               ; E8CE (RAM 04C3)
    lda  $0777                      ; E8D0 (RAM 04C5)
    beq  R04D6                      ; E8D3 (RAM 04C8)
    lda  #$FF                       ; E8D5 (RAM 04CA)
    sta  zp_world_map               ; E8D7 (RAM 04CC)
    lda  #$10                       ; E8D9 (RAM 04CE)
    sta  $0770                      ; E8DB (RAM 04D0)
    sta  $0771                      ; E8DE (RAM 04D3)
R04D6:
    lda  #$02                       ; E8E1 (RAM 04D6)
    sta  M163_PRGLO                 ; E8E3 (RAM 04D8)
    lda  #$00                       ; E8E6 (RAM 04DB)
    sta  M163_PRGHI                 ; E8E8 (RAM 04DD)
    rts                             ; E8EB (RAM 04E0)

.reloc
.endscope

; dead code: nothing calls or jumps here
ReadMapHeaderCopy:
    ldx  #$00                       ; E8EC
    lda  $0770,x                    ; E8EE
    sta  $00                        ; E8F1
    inx                             ; E8F3
    lda  $0770,x                    ; E8F4
    sta  $01                        ; E8F7
    inx                             ; E8F9
    lda  $0770,x                    ; E8FA
    sta  zp_map_screen              ; E8FD
    inx                             ; E8FF
    lda  $0770,x                    ; E900
    and  #$F0                       ; E903
    sta  $1D                        ; E905
    inx                             ; E907
    lda  $0770,x                    ; E908
    and  #$F0                       ; E90B
    sta  $1E                        ; E90D
    rts                             ; E90F

QueuePaletteFill:
    ldx  #$00                       ; E910
    lda  #$20                       ; E912
    inx                             ; E914
    sta  vram_queue,x               ; E915
    inx                             ; E918
    lda  #$3F                       ; E919
    sta  vram_queue,x               ; E91B
    inx                             ; E91E
    lda  #$00                       ; E91F
    sta  vram_queue,x               ; E921
    ldy  #$20                       ; E924
@loop:
    lda  #$0E                       ; E926
    inx                             ; E928
    sta  vram_queue,x               ; E929
    dey                             ; E92C
    bne  @loop                      ; E92D
    lda  #$01                       ; E92F
    sta  vram_queue                 ; E931
    lda  #$FF                       ; E934
    sta  zp_vram_queue_on           ; E936
    rts                             ; E938

FadeOut:
    lda  #$00                       ; E939
    sta  $D4                        ; E93B
    jsr  WaitNMI                    ; E93D
    jsr  FadeOutSteps               ; E940
    jsr  WaitNMI                    ; E943
    lda  #$06                       ; E946
    sta  zp_ppumask                 ; E948
    jsr  WaitNMI                    ; E94A
    lda  #$FF                       ; E94D
    sta  $83                        ; E94F
    rts                             ; E951

FlushVramQueue:
    lda  zp_vram_queue_on           ; E952
    beq  @skip3                     ; E954
    lda  vram_queue                 ; E956
    beq  @skip3                     ; E959
    ldx  #$01                       ; E95B
@loop:
    lda  vram_queue,x               ; E95D
    and  #$C0                       ; E960
    cmp  #$C0                       ; E962
    beq  @skip4                     ; E964
    lda  vram_queue,x               ; E966
    bpl  @skip                      ; E969
    lda  zp_ppuctrl                 ; E96B
    ora  #$04                       ; E96D
    sta  PPUCTRL                    ; E96F
    bne  @skip2                     ; E972
@skip:
    lda  zp_ppuctrl                 ; E974
    and  #$FB                       ; E976
    sta  PPUCTRL                    ; E978
@skip2:
    lda  vram_queue,x               ; E97B
    and  #$7F                       ; E97E
    tay                             ; E980
    inx                             ; E981
    lda  vram_queue,x               ; E982
    sta  PPUADDR                    ; E985
    inx                             ; E988
    lda  vram_queue,x               ; E989
    sta  PPUADDR                    ; E98C
    inx                             ; E98F
@loop2:
    lda  vram_queue,x               ; E990
    sta  PPUDATA                    ; E993
    inx                             ; E996
    dey                             ; E997
    bne  @loop2                     ; E998
    dec  vram_queue                 ; E99A
    bne  @loop                      ; E99D
    lda  #$00                       ; E99F
    sta  PPUADDR                    ; E9A1
    sta  PPUADDR                    ; E9A4
    sta  zp_vram_queue_on           ; E9A7
    rts                             ; E9A9

@skip3:
    jsr  AnimTilesTick                    ; E9AA
    rts                             ; E9AD

@skip4:
    ldy  #$08                       ; E9AE
@loop3:
    inx                             ; E9B0
    lda  vram_queue,x               ; E9B1
    sta  PPUADDR                    ; E9B4
    inx                             ; E9B7
    lda  vram_queue,x               ; E9B8
    sta  PPUADDR                    ; E9BB
    inx                             ; E9BE
    lda  vram_queue,x               ; E9BF
    sta  PPUDATA                    ; E9C2
    dey                             ; E9C5
    bne  @loop3                     ; E9C6
    lda  #$00                       ; E9C8
    sta  vram_queue                 ; E9CA
    sta  zp_vram_queue_on           ; E9CD
    sta  PPUADDR                    ; E9CF
    sta  PPUADDR                    ; E9D2
    rts                             ; E9D5

; dead code: nothing jumps or calls here (same bytes as 00:F28E 01:FB5C)
Dead_E9D6:
    lda  #$3F                       ; E9D6
    sta  PPUADDR                    ; E9D8
    lda  #$00                       ; E9DB
    sta  PPUADDR                    ; E9DD
    ldx  #$20                       ; E9E0
@loop4:
    lda  #$0E                       ; E9E2
    sta  PPUDATA                    ; E9E4
    dex                             ; E9E7
    bne  @loop4                     ; E9E8
    lda  #$00                       ; E9EA
    sta  PPUADDR                    ; E9EC
    sta  PPUADDR                    ; E9EF
    rts                             ; E9F2

PlaySongJmp:
    jmp  Far_PlaySong               ; E9F3

    .byte $60                                                       ; E9F6
StopSoundJmp:
    jmp  Far_StopSound              ; E9F7

; dead code: nothing calls or jumps here
WaitVBlankCopy:
    rts                             ; E9FA

StopSoundJmp_Loop:
    lda  PPUSTATUS                  ; E9FB
    bmi  StopSoundJmp_Loop                      ; E9FE
StopSoundJmp_Loop2:
    lda  PPUSTATUS                  ; EA00
    bpl  StopSoundJmp_Loop2                      ; EA03
    rts                             ; EA05

    ldx  #$00                       ; EA06
    lda  #$F0                       ; EA08
@loop:
    sta  $0200,x                    ; EA0A
    inx                             ; EA0D
    inx                             ; EA0E
    inx                             ; EA0F
    inx                             ; EA10
    bne  @loop                      ; EA11
    rts                             ; EA13

WaitXFrames:
    jsr  WaitNMI                    ; EA14
    dex                             ; EA17
    bne  WaitXFrames                ; EA18
    rts                             ; EA1A

    .byte $20,$FB,$E9,$CA,$D0,$FA,$60                               ; EA1B
NMI_b02:
    pha                             ; EA22
    txa                             ; EA23
    pha                             ; EA24
    tya                             ; EA25
    pha                             ; EA26
    lda  #$00                       ; EA27
    sta  OAMADDR                    ; EA29
    lda  #$02                       ; EA2C
    sta  OAMDMA                     ; EA2E
    jsr  FlushVramQueue             ; EA31
    lda  zp_ppuctrl                 ; EA34
    sta  PPUCTRL                    ; EA36
    lda  zp_ppumask                 ; EA39
    sta  PPUMASK                    ; EA3B
    lda  zp_scroll_x                ; EA3E
    sta  PPUSCROLL                  ; EA40
    lda  zp_scroll_y                ; EA43
    sta  PPUSCROLL                  ; EA45
    jsr  Far_SoundUpdate            ; EA48
    jsr  Far_ActorAnimTick          ; EA4B
    jsr  Far_ReadJoypad             ; EA4E
    lda  $83                        ; EA51
    bne  @skip                      ; EA53
    lda  $7B                        ; EA55
    bne  @skip                      ; EA57
    jsr  Far_Sub814A                ; EA59
@skip:
    lda  #$00                       ; EA5C
    sta  $7B                        ; EA5E
    inc  zp_frame_lo                ; EA60
    bne  @skip2                     ; EA62
    inc  $4C                        ; EA64
@skip2:
    lda  #$00                       ; EA66
    sta  zp_nmi_wait                ; EA68
    inc  zp_rng_lo                  ; EA6A
    pla                             ; EA6C
    tay                             ; EA6D
    pla                             ; EA6E
    tax                             ; EA6F
    pla                             ; EA70
    rti                             ; EA71

IRQ_b02:
    rti                             ; EA72

IRQ_b02_Tail:
    jsr  WaitNMI                    ; EA73
    ldx  #$00                       ; EA76
@loop:
    lda  IRQ_b02_Skip,x                    ; EA78
    sta  stub_0400,x                ; EA7B
    inx                             ; EA7E
    cpx  #$10                       ; EA7F
    bne  @loop                      ; EA81
    jmp  stub_0400                  ; EA83

IRQ_b02_Skip:
; copied to $0400 and run there
.scope
.org $0400
    lda  #$00                       ; EA86 (RAM 0400)
    sta  M163_PRGHI                 ; EA88 (RAM 0402)
    lda  #$00                       ; EA8B (RAM 0405)
    sta  M163_PRGLO                 ; EA8D (RAM 0407)
    sta  zp_cur_bank                ; EA90 (RAM 040A)
    jmp  $8000                      ; EA92 (RAM 040C)

.reloc
.endscope

StartBattle:
    lda  $02                        ; EA95
    pha                             ; EA97
    lda  $03                        ; EA98
    pha                             ; EA9A
    jsr  FadeOut                    ; EA9B
    lda  zp_scroll_x                ; EA9E
    sta  $1D                        ; EAA0
    lda  zp_scroll_y                ; EAA2
    sta  $1E                        ; EAA4
    lda  zp_ppuctrl                 ; EAA6
    sta  $1C                        ; EAA8
    lda  cur_song                   ; EAAA
    sta  song_before_battle         ; EAAD
    jsr  RunBattleStub                    ; EAB0
    lda  $0610                      ; EAB3
    bne  @skip                      ; EAB6
    jsr  WaitNMI                    ; EAB8
    jsr  StopSoundJmp                    ; EABB
    jsr  WaitNMI                    ; EABE
    ldx  #$FF                       ; EAC1
    txs                             ; EAC3
    jmp  IRQ_b02_Tail                      ; EAC4

@skip:
    jsr  WaitNMI                    ; EAC7
    jsr  StopSoundJmp                    ; EACA
    jsr  WaitNMI                    ; EACD
    lda  song_before_battle         ; EAD0
    jsr  PlaySongJmp                    ; EAD3
    jsr  WaitNMI                    ; EAD6
    jsr  $6800                      ; EAD9
    lda  battle_no_fadein           ; EADC
    bne  @skip2                     ; EADF
    jsr  RestoreFieldScreen                    ; EAE1
@skip2:
    lda  #$00                       ; EAE4
    sta  battle_no_fadein           ; EAE6
    pla                             ; EAE9
    sta  $03                        ; EAEA
    pla                             ; EAEC
    sta  $02                        ; EAED
    rts                             ; EAEF

RunBattleStub:
    pla                             ; EAF0
    sta  $40                        ; EAF1
    pla                             ; EAF3
    sta  $41                        ; EAF4
    ldx  #$30                       ; EAF6
@loop:
    lda  RunBattleStubCode,x                    ; EAF8
    sta  stub_0400,x                ; EAFB
    dex                             ; EAFE
    bpl  @loop                      ; EAFF
    jmp  stub_0400                  ; EB01

RunBattleStubCode:
; copied to $0400 and run there
.scope
.org $0400
    lda  #$04                       ; EB04 (RAM 0400)
    sta  M163_PRGLO                 ; EB06 (RAM 0402)
    sta  zp_cur_bank                ; EB09 (RAM 0405)
    lda  #$02                       ; EB0B (RAM 0407)
    sta  $3F                        ; EB0D (RAM 0409)
    jmp  BattleEntry                      ; EB0F (RAM 040B)

.reloc
.endscope

; unused: RunBattleStub copies 49 bytes (EB04-EB34) to 0400, so this byte and the start of Script_C5 go along but never run
    .byte $FF                                                       ; EB12
Script_C5:
    REQUIRE_CLEAR $AC                       ; EB13
    SET_FLAG $AC                            ; EB15
    OP_08 $00, $80, $04                     ; EB17
    OP_08 $00, $10, $01                     ; EB1B
    OP_08 $00, $80, $02                     ; EB1F
    OP_08 $00, $20, $00                     ; EB23
    PLACE_ACTOR $01, $08, $FFFF, $FFFF      ; EB27
    OP_08 $01, $20, $01                     ; EB2E
    OP_08 $06, $10, $00                     ; EB32
    PLACE_ACTOR $04, $02, $0110, $0170      ; EB36
    OP_08 $04, $20, $00                     ; EB3D
    PLACE_ACTOR $05, $02, $0110, $0150      ; EB41
    OP_08 $05, $20, $00                     ; EB48
    MSG_RANGE $08, $0E, $02                 ; EB4C
    OP_08 $01, $40, $02                     ; EB50
    OP_08 $01, $20, $04                     ; EB54
    OP_08 $01, $40, $02                     ; EB58
    OP_08 $01, $20, $04                     ; EB5C
    HIDE_ACTORS {$01}                       ; EB60
    WAIT $A0                                ; EB63
    PLACE_ACTOR $01, $02, $0080, $0100      ; EB65
    OP_08 $01, $10, $08                     ; EB6C
    OP_08 $01, $80, $01                     ; EB70
    HIDE_ACTORS {$01}                       ; EB74
    MSG_RANGE $08, $10, $08                 ; EB77
    PLACE_ACTOR $01, $03, $00C0, $00A0      ; EB7B
    HIDE_ACTORS {$04, $05}                  ; EB82
    OP_08 $00, $80, $00                     ; EB86
    END_SCRIPT                              ; EB8A
Script_C6:
    REQUIRE_CLEAR $AE                       ; EB8B
    PLACE_ACTOR $02, $05, $0020, $0080      ; EB8D
    END_SCRIPT                              ; EB94
Script_C7:
    REQUIRE_CLEAR $AE                       ; EB95
    SET_FLAG $AE                            ; EB97
    OP_08 $00, $80, $04                     ; EB99
    MSG_RANGE $08, $22, $01                 ; EB9D
    OP_08 $02, $20, $01                     ; EBA1
    OP_08 $02, $40, $01                     ; EBA5
    OP_08 $02, $80, $00                     ; EBA9
    MSG_RANGE $08, $23, $0C                 ; EBAD
    WAIT $50                                ; EBB1
    MSG_RANGE $08, $2F, $02                 ; EBB3
    WAIT $32                                ; EBB7
    OP_08 $00, $40, $00                     ; EBB9
    WAIT $32                                ; EBBD
    OP_08 $00, $10, $00                     ; EBBF
    WAIT $10                                ; EBC3
    OP_08 $00, $20, $00                     ; EBC5
    WAIT $10                                ; EBC9
    OP_08 $00, $10, $00                     ; EBCB
    WAIT $10                                ; EBCF
    OP_08 $00, $80, $00                     ; EBD1
    MSG_RANGE $08, $31, $04                 ; EBD5
    OP_08 $01, $10, $06                     ; EBD9
    OP_08 $01, $40, $03                     ; EBDD
    OP_08 $01, $10, $04                     ; EBE1
    OP_08 $01, $80, $04                     ; EBE5
    OP_08 $01, $10, $01                     ; EBE9
    OP_08 $01, $80, $02                     ; EBED
    OP_08 $01, $20, $01                     ; EBF1
    OP_08 $01, $40, $00                     ; EBF5
    OP_08 $02, $10, $01                     ; EBF9
    HIDE_ACTORS {$02}                       ; EBFD
    OP_08 $00, $80, $01                     ; EC00
    OP_08 $00, $10, $06                     ; EC04
    OP_08 $00, $40, $02                     ; EC08
    OP_08 $00, $10, $04                     ; EC0C
    OP_08 $00, $80, $04                     ; EC10
    PLACE_ACTOR $02, $08, $FFFF, $FFFF      ; EC14
    OP_08 $02, $10, $01                     ; EC1B
    OP_08 $02, $80, $00                     ; EC1F
    MSG_RANGE $08, $35, $0A                 ; EC23
    OP_08 $02, $20, $01                     ; EC27
    HIDE_ACTORS {$02}                       ; EC2B
    OP_08 $00, $40, $00                     ; EC2E
    END_SCRIPT                              ; EC32
    .byte $FF                                                       ; EC33
Script_CE:
    REQUIRE_CLEAR $B4                       ; EC34
    SET_FLAG $B4                            ; EC36
    OP_08 $00, $80, $01                     ; EC38
    PLACE_ACTOR $01, $02, $FFFF, $FFFF      ; EC3C
    OP_08 $01, $10, $01                     ; EC43
    OP_08 $01, $80, $00                     ; EC47
    PLACE_ACTOR $02, $0B, $FFFF, $FFFF      ; EC4B
    OP_08 $02, $20, $01                     ; EC52
    OP_08 $02, $80, $00                     ; EC56
    MSG_RANGE $08, $67, $0A                 ; EC5A
    OP_08 $02, $10, $00                     ; EC5E
    MSG_RANGE $08, $71, $01                 ; EC62
    OP_08 $00, $40, $01                     ; EC66
    HIDE_ACTORS {$00}                       ; EC6A
    OP_08 $02, $10, $01                     ; EC6D
    OP_08 $01, $20, $00                     ; EC71
    MSG_RANGE $08, $72, $0A                 ; EC75
    OP_08 $01, $80, $02                     ; EC79
    OP_08 $01, $20, $01                     ; EC7D
    OP_08 $01, $40, $00                     ; EC81
    OP_08 $02, $80, $00                     ; EC85
    MSG_RANGE $08, $7C, $03                 ; EC89
    WAIT $32                                ; EC8D
    PLACE_ACTOR $00, $02, $0050, $0050      ; EC8F
    OP_0F $00                               ; EC96
    OP_16 $00, $03, $44                     ; EC98
    OP_16 $00, $03, $44                     ; EC9C
    OP_16 $00, $03, $44                     ; ECA0
    HIDE_ACTORS {$00}                       ; ECA4
    PLACE_ACTOR $00, $02, $0050, $0050      ; ECA7
    OP_16 $00, $03, $44                     ; ECAE
    OP_16 $00, $03, $44                     ; ECB2
    OP_16 $00, $03, $44                     ; ECB6
    HIDE_ACTORS {$00}                       ; ECBA
    OP_08 $01, $80, $00                     ; ECBD
    WAIT $32                                ; ECC1
    MSG_RANGE $08, $7F, $01                 ; ECC3
    WAIT $32                                ; ECC7
    PLACE_ACTOR $00, $02, $0050, $0050      ; ECC9
    OP_16 $00, $03, $44                     ; ECD0
    OP_16 $00, $03, $44                     ; ECD4
    OP_16 $00, $03, $44                     ; ECD8
    HIDE_ACTORS {$00}                       ; ECDC
    MSG_RANGE $08, $80, $01                 ; ECDF
    PLACE_ACTOR $00, $02, $0050, $0050      ; ECE3
    OP_16 $00, $03, $44                     ; ECEA
    OP_16 $00, $03, $44                     ; ECEE
    OP_16 $00, $03, $44                     ; ECF2
    HIDE_ACTORS {$00}                       ; ECF6
    OP_08 $01, $80, $01                     ; ECF9
    OP_08 $01, $20, $01                     ; ECFD
    OP_08 $01, $80, $01                     ; ED01
    WAIT $64                                ; ED05
    OP_2A $00, $01                          ; ED07
    OP_08 $01, $20, $00                     ; ED0A
    WAIT $32                                ; ED0E
    OP_2A $01, $00                          ; ED10
    OP_08 $01, $10, $00                     ; ED13
    PLACE_ACTOR $00, $02, $0050, $0050      ; ED17
    OP_16 $00, $03, $44                     ; ED1E
    OP_16 $00, $03, $44                     ; ED22
    OP_16 $00, $03, $44                     ; ED26
    HIDE_ACTORS {$00}                       ; ED2A
    PLACE_ACTOR $00, $02, $0050, $0050      ; ED2D
    OP_16 $00, $03, $44                     ; ED34
    OP_16 $00, $03, $44                     ; ED38
    OP_16 $00, $03, $44                     ; ED3C
    HIDE_ACTORS {$00}                       ; ED40
    WAIT $32                                ; ED43
    PARTY_REMOVE $04                        ; ED45
    TAKE_DOOR $00                           ; ED47
    END_SCRIPT                              ; ED49
Event_0A:
    REQUIRE_SET $EF                         ; ED4A
    REQUIRE_CLEAR $F0                       ; ED4C
    OP_08 $00, $80, $01                     ; ED4E
    PLACE_ACTOR $01, $08, $FFFF, $FFFF      ; ED52
    OP_08 $01, $10, $01                     ; ED59
    OP_08 $01, $80, $00                     ; ED5D
    OP_0E $01                               ; ED61
    OP_16 $00, $01, $88                     ; ED63
    OP_16 $00, $01, $88                     ; ED67
    OP_16 $00, $01, $88                     ; ED6B
    OP_16 $00, $01, $88                     ; ED6F
    OP_16 $00, $01, $88                     ; ED73
    MSG_RANGE $0C, $C3, $02                 ; ED77
    OP_08 $01, $80, $01                     ; ED7B
    MSG_RANGE $0C, $C5, $01                 ; ED7F
    OP_08 $00, $10, $01                     ; ED83
    OP_08 $00, $80, $00                     ; ED87
    OP_08 $01, $40, $00                     ; ED8B
    MSG_RANGE $0C, $C6, $02                 ; ED8F
    OP_08 $00, $40, $00                     ; ED93
    PLACE_ACTOR $02, $08, $0080, $01E0      ; ED97
    OP_08 $02, $80, $05                     ; ED9E
    OP_08 $02, $40, $00                     ; EDA2
    MSG_RANGE $0A, $96, $04                 ; EDA6
    PLACE_ACTOR $06, $08, $0080, $01E0      ; EDAA
    OP_08 $06, $80, $02                     ; EDB1
    PLACE_ACTOR $05, $08, $0080, $01E0      ; EDB5
    OP_08 $05, $80, $02                     ; EDBC
    OP_08 $05, $20, $01                     ; EDC0
    OP_08 $05, $80, $00                     ; EDC4
    OP_0F $00                               ; EDC8
    OP_0F $01                               ; EDCA
    OP_0E $05                               ; EDCC
    OP_0E $06                               ; EDCE
    OP_16 $05, $06, $88                     ; EDD0
    OP_16 $05, $06, $88                     ; EDD4
    OP_08 $02, $80, $0A                     ; EDD8
    HIDE_ACTORS {$02}                       ; EDDC
    OP_16 $05, $06, $88                     ; EDDF
    OP_08 $05, $10, $00                     ; EDE3
    OP_08 $06, $20, $00                     ; EDE7
    MSG_RANGE $0A, $9A, $02                 ; EDEB
    OP_08 $05, $80, $00                     ; EDEF
    OP_08 $06, $80, $00                     ; EDF3
    OP_16 $05, $06, $88                     ; EDF7
    OP_16 $05, $06, $88                     ; EDFB
    OP_16 $05, $06, $88                     ; EDFF
    OP_08 $00, $20, $00                     ; EE03
    OP_08 $01, $20, $00                     ; EE07
    OP_16 $05, $06, $88                     ; EE0B
    OP_16 $05, $06, $88                     ; EE0F
    OP_16 $05, $06, $88                     ; EE13
    OP_08 $00, $80, $00                     ; EE17
    OP_08 $01, $80, $00                     ; EE1B
    OP_0F $05                               ; EE1F
    OP_0F $06                               ; EE21
    HIDE_ACTORS {$05, $06}                  ; EE23
    MSG_RANGE $0C, $C9, $02                 ; EE27
    OP_08 $01, $40, $00                     ; EE2B
    MSG_RANGE $0C, $CB, $01                 ; EE2F
    FADE_IN                                 ; EE33
    FADE_IN                                 ; EE34
    FADE_IN                                 ; EE35
    MSG_RANGE $0C, $CC, $02                 ; EE36
    TAKE_DOOR $00                           ; EE3A
    END_SCRIPT                              ; EE3C
Event_0B:
    REQUIRE_SET $EF                         ; EE3D
    REQUIRE_CLEAR $F0                       ; EE3F
    SET_FLAG $F0                            ; EE41
    PLACE_ACTOR $01, $02, $0040, $0080      ; EE43
    PLACE_ACTOR $03, $05, $0060, $00D0      ; EE4A
    FADE_IN                                 ; EE51
    WAIT $20                                ; EE52
    OP_08 $00, $80, $00                     ; EE54
    WAIT $20                                ; EE58
    OP_08 $01, $40, $00                     ; EE5A
    WAIT $12                                ; EE5E
    OP_08 $01, $80, $00                     ; EE60
    WAIT $16                                ; EE64
    OP_08 $00, $40, $00                     ; EE66
    MSG_RANGE $0C, $CE, $01                 ; EE6A
    OP_08 $00, $80, $00                     ; EE6E
    OP_08 $01, $80, $00                     ; EE72
    WAIT $20                                ; EE76
    PLACE_ACTOR $04, $05, $0070, $0030      ; EE78
    OP_08 $04, $40, $02                     ; EE7F
    OP_08 $00, $10, $00                     ; EE83
    OP_08 $01, $10, $00                     ; EE87
    MSG_RANGE $0C, $CF, $01                 ; EE8B
    WAIT $20                                ; EE8F
    OP_08 $04, $20, $00                     ; EE91
    WAIT $20                                ; EE95
    OP_08 $04, $10, $00                     ; EE97
    WAIT $20                                ; EE9B
    OP_08 $04, $40, $00                     ; EE9D
    OP_08 $03, $80, $00                     ; EEA1
    WAIT $20                                ; EEA5
    MSG_RANGE $0C, $D0, $02                 ; EEA7
    OP_08 $04, $80, $00                     ; EEAB
    WAIT $15                                ; EEAF
    OP_08 $04, $40, $00                     ; EEB1
    WAIT $40                                ; EEB5
    MSG_RANGE $0C, $D2, $01                 ; EEB7
    OP_08 $04, $40, $04                     ; EEBB
    OP_08 $00, $40, $00                     ; EEBF
    OP_08 $01, $40, $00                     ; EEC3
    OP_08 $04, $40, $04                     ; EEC7
    OP_08 $04, $20, $00                     ; EECB
    OP_08 $03, $10, $00                     ; EECF
    OP_08 $00, $10, $03                     ; EED3
    OP_08 $00, $40, $01                     ; EED7
    OP_08 $01, $10, $02                     ; EEDB
    MSG_RANGE $0C, $D3, $01                 ; EEDF
    WAIT $20                                ; EEE3
    MSG_RANGE $0C, $D4, $01                 ; EEE5
    OP_08 $03, $20, $05                     ; EEE9
    OP_08 $03, $80, $03                     ; EEED
    HIDE_ACTORS {$03}                       ; EEF1
    OP_08 $04, $10, $03                     ; EEF4
    OP_0F $00                               ; EEF8
    OP_16 $04, $06, $88                     ; EEFA
    HIDE_ACTORS {$04}                       ; EEFE
    WAIT $A0                                ; EF01
    OP_08 $04, $40, $01                     ; EF03
    OP_08 $04, $80, $00                     ; EF07
    WAIT $32                                ; EF0B
    MSG_RANGE $0C, $D5, $01                 ; EF0D
    FADE_OUT                                ; EF11
    HIDE_ACTORS {$04}                       ; EF12
    PLACE_ACTOR $02, $08, $0070, $00A0      ; EF15
    WAIT $32                                ; EF1C
    FADE_IN                                 ; EF1E
    WAIT $12                                ; EF1F
    OP_08 $01, $40, $00                     ; EF21
    MSG_RANGE $0C, $D6, $02                 ; EF25
    WAIT $32                                ; EF29
    MSG_RANGE $0C, $D8, $01                 ; EF2B
    OP_08 $00, $40, $01                     ; EF2F
    MSG_RANGE $0C, $D9, $04                 ; EF33
    OP_08 $01, $10, $01                     ; EF37
    OP_08 $01, $40, $00                     ; EF3B
    MSG_RANGE $0C, $DD, $01                 ; EF3F
    OP_08 $00, $80, $00                     ; EF43
    MSG_RANGE $0C, $DE, $01                 ; EF47
    FADE_OUT                                ; EF4B
    HIDE_ACTORS {$02}                       ; EF4C
    WAIT $20                                ; EF4F
    FADE_IN                                 ; EF51
    MSG_RANGE $0C, $DF, $01                 ; EF52
    WAIT $32                                ; EF56
    MSG_RANGE $0C, $E0, $01                 ; EF58
    WAIT $20                                ; EF5C
    MSG_RANGE $0C, $E1, $01                 ; EF5E
    OP_08 $01, $80, $01                     ; EF62
    WAIT $32                                ; EF66
    MSG_RANGE $0C, $E2, $01                 ; EF68
    OP_08 $00, $80, $01                     ; EF6C
    MSG_RANGE $0C, $E3, $01                 ; EF70
    WAIT $20                                ; EF74
    MSG_RANGE $0C, $E4, $01                 ; EF76
    FADE_OUT                                ; EF7A
    PLACE_ACTOR $02, $05, $0060, $0060      ; EF7B
    WAIT $20                                ; EF82
    FADE_IN                                 ; EF84
    WAIT $20                                ; EF85
    MSG_RANGE $0C, $E5, $01                 ; EF87
    FADE_OUT                                ; EF8B
    HIDE_ACTORS {$02}                       ; EF8C
    WAIT $20                                ; EF8F
    FADE_IN                                 ; EF91
    WAIT $20                                ; EF92
    OP_08 $01, $40, $00                     ; EF94
    MSG_RANGE $0C, $E6, $01                 ; EF98
    FADE_OUT                                ; EF9C
    PLACE_ACTOR $02, $08, $0070, $00A0      ; EF9D
    WAIT $20                                ; EFA4
    FADE_IN                                 ; EFA6
    MSG_RANGE $0C, $E7, $01                 ; EFA7
    OP_08 $00, $40, $00                     ; EFAB
    MSG_RANGE $0C, $E8, $01                 ; EFAF
    WAIT $32                                ; EFB3
    MSG_RANGE $0C, $E9, $01                 ; EFB5
    OP_08 $02, $40, $00                     ; EFB9
    MSG_RANGE $0C, $EA, $01                 ; EFBD
    WAIT $12                                ; EFC1
    OP_08 $02, $20, $01                     ; EFC3
    WAIT $15                                ; EFC7
    OP_08 $02, $40, $00                     ; EFC9
    WAIT $10                                ; EFCD
    OP_08 $02, $80, $00                     ; EFCF
    WAIT $12                                ; EFD3
    OP_08 $02, $10, $00                     ; EFD5
    WAIT $12                                ; EFD9
    OP_08 $02, $10, $02                     ; EFDB
    OP_08 $02, $80, $00                     ; EFDF
    MSG_RANGE $0C, $EB, $01                 ; EFE3
    WAIT $12                                ; EFE7
    OP_08 $02, $20, $01                     ; EFE9
    OP_08 $02, $80, $00                     ; EFED
    MSG_RANGE $0C, $EC, $01                 ; EFF1
    OP_08 $00, $40, $01                     ; EFF5
    MSG_RANGE $0C, $ED, $01                 ; EFF9
    OP_08 $00, $80, $00                     ; EFFD
    MSG_RANGE $0C, $EE, $01                 ; F001
    OP_08 $00, $40, $00                     ; F005
    WAIT $20                                ; F009
    MSG_RANGE $0D, $00, $01                 ; F00B
    OP_08 $00, $80, $00                     ; F00F
    MSG_RANGE $0C, $EF, $01                 ; F013
    WAIT $32                                ; F017
    MSG_RANGE $0C, $F0, $01                 ; F019
    FADE_OUT                                ; F01D
    HIDE_ACTORS {$02}                       ; F01E
    WAIT $20                                ; F021
    FADE_IN                                 ; F023
    WAIT $20                                ; F024
    MSG_RANGE $0C, $F1, $01                 ; F026
    OP_08 $00, $40, $00                     ; F02A
    MSG_RANGE $0C, $F2, $01                 ; F02E
    OP_08 $00, $40, $00                     ; F032
    MSG_RANGE $0C, $F3, $01                 ; F036
    OP_08 $00, $40, $01                     ; F03A
    OP_08 $00, $20, $00                     ; F03E
    MSG_RANGE $0C, $F4, $01                 ; F042
    WAIT $32                                ; F046
    OP_08 $01, $40, $01                     ; F048
    MSG_RANGE $0C, $F5, $01                 ; F04C
    WAIT $32                                ; F050
    MSG_RANGE $0C, $F6, $01                 ; F052
    FADE_IN                                 ; F056
    FADE_IN                                 ; F057
    FADE_IN                                 ; F058
    FADE_OUT                                ; F059
    WAIT $32                                ; F05A
    TAKE_DOOR $00                           ; F05C
    END_SCRIPT                              ; F05E
Script_D8:
    REQUIRE_SET $BC                         ; F05F
    REQUIRE_CLEAR $BD                       ; F061
    SET_FLAG $BD                            ; F063
    OP_08 $00, $40, $01                     ; F065
    OP_08 $00, $10, $00                     ; F069
    MSG_RANGE $08, $E6, $04                 ; F06D
    PLACE_ACTOR $04, $04, $0010, $01E0      ; F071
    OP_08 $04, $40, $01                     ; F078
    MSG_RANGE $08, $EA, $01                 ; F07C
    OP_08 $00, $80, $00                     ; F080
    MSG_RANGE $08, $EB, $01                 ; F084
    OP_08 $04, $80, $01                     ; F088
    HIDE_ACTORS {$04}                       ; F08C
    OP_08 $00, $80, $02                     ; F08F
    TAKE_DOOR $00                           ; F093
    END_SCRIPT                              ; F095
Script_DC:
    REQUIRE_SET $BD                         ; F096
    REQUIRE_CLEAR $BE                       ; F098
    SET_FLAG $BE                            ; F09A
    OP_08 $00, $80, $00                     ; F09C
    WAIT $1E                                ; F0A0
    MSG_RANGE $08, $EE, $01                 ; F0A2
    OP_08 $00, $80, $01                     ; F0A6
    OP_08 $00, $80, $00                     ; F0AA
    OP_08 $03, $40, $00                     ; F0AE
    MSG_RANGE $08, $EF, $02                 ; F0B2
    OP_08 $03, $10, $00                     ; F0B6
    WAIT $1E                                ; F0BA
    OP_08 $03, $40, $00                     ; F0BC
    MSG_RANGE $08, $F1, $01                 ; F0C0
    BATTLE $1A, $00, $FF                    ; F0C4
    HIDE_ACTORS {$03}                       ; F0C8
    FADE_IN                                 ; F0CB
    OP_08 $00, $80, $01                     ; F0CC
    OP_08 $00, $10, $01                     ; F0D0
    OP_2A $00, $08                          ; F0D4
    HIDE_ACTORS {$08}                       ; F0D7
    OP_08 $00, $10, $05                     ; F0DA
    OP_08 $00, $40, $02                     ; F0DE
    MOVE $40, $04                           ; F0E2
    OP_08 $01, $10, $00                     ; F0E5
    OP_08 $02, $10, $00                     ; F0E9
    MOVE $40, $03                           ; F0ED
    OP_0E $01                               ; F0F0
    OP_16 $00, $01, $41                     ; F0F2
    OP_08 $02, $40, $00                     ; F0F6
    OP_08 $01, $40, $00                     ; F0FA
    OP_16 $00, $01, $44                     ; F0FE
    OP_16 $00, $01, $44                     ; F102
    OP_08 $01, $40, $01                     ; F106
    HIDE_ACTORS {$01}                       ; F10A
    MOVE $40, $06                           ; F10D
    OP_08 $00, $40, $06                     ; F110
    MSG_RANGE $08, $F4, $03                 ; F114
    PARTY_ADD $06, $05                      ; F118
    TAKE_DOOR $01                           ; F11B
    END_SCRIPT                              ; F11D
Script_F3:
    REQUIRE_SET $CC                         ; F11E
    REQUIRE_CLEAR $CD                       ; F120
    FADE_IN                                 ; F122
    FADE_IN                                 ; F123
    FADE_IN                                 ; F124
    FADE_IN                                 ; F125
    FADE_IN                                 ; F126
    FADE_IN                                 ; F127
    OP_08 $00, $80, $02                     ; F128
    WAIT $15                                ; F12C
    OP_08 $00, $80, $01                     ; F12E
    HIDE_ACTORS {$00}                       ; F132
    WAIT $32                                ; F135
    PLACE_ACTOR $00, $08, $0070, $00B0      ; F137
    OP_08 $00, $80, $02                     ; F13E
    PLACE_ACTOR $01, $02, $FFFF, $FFFF      ; F142
    OP_08 $01, $10, $01                     ; F149
    OP_08 $01, $80, $00                     ; F14D
    MSG_RANGE $0B, $76, $03                 ; F151
    OP_08 $00, $10, $00                     ; F155
    OP_08 $01, $20, $00                     ; F159
    MSG_RANGE $0B, $79, $07                 ; F15D
    PLACE_ACTOR $03, $05, $0070, $0070      ; F161
    MSG_RANGE $0B, $80, $01                 ; F168
    OP_08 $00, $80, $00                     ; F16C
    OP_08 $01, $80, $00                     ; F170
    MSG_RANGE $0B, $81, $06                 ; F174
    OP_08 $00, $40, $00                     ; F178
    MSG_RANGE $0B, $87, $01                 ; F17C
    OP_08 $00, $80, $00                     ; F180
    OP_08 $01, $20, $00                     ; F184
    OP_2A $00, $04                          ; F188
    MSG_RANGE $0B, $88, $01                 ; F18B
    OP_2A $00, $04                          ; F18F
    OP_08 $00, $80, $01                     ; F192
    OP_08 $01, $20, $01                     ; F196
    OP_08 $01, $80, $00                     ; F19A
    MSG_RANGE $0B, $89, $01                 ; F19E
    HIDE_ACTORS {$03}                       ; F1A2
    OP_08 $00, $40, $00                     ; F1A5
    MSG_RANGE $0B, $8A, $04                 ; F1A9
    OP_08 $00, $80, $00                     ; F1AD
    MSG_RANGE $0B, $8E, $02                 ; F1B1
    PLACE_ACTOR $04, $05, $0070, $00E0      ; F1B5
    OP_0F $00                               ; F1BC
    OP_0F $01                               ; F1BE
    OP_0F $04                               ; F1C0
    OP_16 $04, $0F, $88                     ; F1C2
    OP_16 $04, $0F, $88                     ; F1C6
    OP_0E $04                               ; F1CA
    OP_08 $04, $20, $02                     ; F1CC
    MSG_RANGE $0B, $90, $01                 ; F1D0
    OP_08 $04, $40, $00                     ; F1D4
    MSG_RANGE $0B, $91, $01                 ; F1D8
    WAIT $20                                ; F1DC
    MSG_RANGE $0B, $92, $01                 ; F1DE
    PARTY_ADD $05, $05                      ; F1E2
    PARTY_REMOVE $03                        ; F1E5
    TAKE_DOOR $01                           ; F1E7
    END_SCRIPT                              ; F1E9
; field script nothing points to (no table entry, CALL or pointer): never runs
DeadScript_F1EA:
    PLACE_ACTOR $02, $08, $0170, $0240      ; F1EA
    PLACE_ACTOR $03, $05, $0180, $0220      ; F1F1
    FADE_IN                                 ; F1F8
    MSG_RANGE $0B, $5E, $03                 ; F1F9
    OP_08 $01, $80, $00                     ; F1FD
    MSG_RANGE $0B, $61, $01                 ; F201
    OP_08 $00, $40, $00                     ; F205
    MSG_RANGE $0B, $62, $02                 ; F209
    OP_08 $01, $20, $00                     ; F20D
    MSG_RANGE $0B, $64, $03                 ; F211
    OP_08 $02, $80, $00                     ; F215
    MSG_RANGE $0B, $67, $01                 ; F219
    OP_08 $01, $10, $00                     ; F21D
    MSG_RANGE $0B, $68, $01                 ; F221
    OP_08 $03, $80, $00                     ; F225
    WAIT $1E                                ; F229
    OP_08 $03, $20, $00                     ; F22B
    WAIT $1E                                ; F22F
    OP_08 $03, $40, $00                     ; F231
    WAIT $1E                                ; F235
    OP_08 $03, $10, $00                     ; F237
    WAIT $1E                                ; F23B
    OP_08 $01, $20, $00                     ; F23D
    OP_08 $00, $20, $00                     ; F241
    MSG_RANGE $0B, $69, $02                 ; F245
    OP_08 $02, $20, $00                     ; F249
    MSG_RANGE $0B, $6B, $03                 ; F24D
    OP_08 $03, $20, $01                     ; F251
    TAKE_DOOR $00                           ; F255
    .byte $00                           ; F257
    .byte $FF                                                   ; F258
; field script nothing points to (no table entry, CALL or pointer): never runs
DeadScript_F259:
    REQUIRE_SET $E2                         ; F259
    REQUIRE_CLEAR $E3                       ; F25B
    OP_08 $00, $80, $06                     ; F25D
    PLACE_ACTOR $01, $02, $FFFF, $FFFF      ; F261
    OP_08 $01, $10, $02                     ; F268
    OP_08 $01, $80, $01                     ; F26C
    OP_08 $01, $10, $00                     ; F270
    MSG_RANGE $0C, $38, $01                 ; F274
    PLACE_ACTOR $02, $02, $FFFF, $FFFF      ; F278
    OP_08 $02, $10, $01                     ; F27F
    OP_08 $02, $20, $00                     ; F283
    MSG_RANGE $0C, $39, $01                 ; F287
    YESNO_GOTO $0C, $3A, $FB, $01           ; F28B
    FADE_OUT                                ; F290
    WAIT $28                                ; F291
    OP_30                                   ; F293
    FADE_IN                                 ; F294
    SET_FLAG $E3                            ; F295
    MSG_RANGE $0C, $3D, $03                 ; F297
    OP_08 $01, $20, $02                     ; F29B
    OP_08 $01, $40, $00                     ; F29F
    MSG_RANGE $0C, $40, $05                 ; F2A3
    OP_08 $02, $20, $01                     ; F2A7
    HIDE_ACTORS {$02}                       ; F2AB
    OP_08 $01, $40, $01                     ; F2AE
    HIDE_ACTORS {$01}                       ; F2B2
    END_SCRIPT                              ; F2B5
    .byte $00,$00,$00,$00                                       ; F2B6
    .res 18, $00                                                    ; F2BA
Script_FA:
    REQUIRE_SET $E2                         ; F2CC
    REQUIRE_CLEAR $E3                       ; F2CE
    OP_08 $00, $80, $06                     ; F2D0
    PLACE_ACTOR $01, $02, $FFFF, $FFFF      ; F2D4
    OP_08 $01, $80, $02                     ; F2DB
    OP_08 $01, $40, $00                     ; F2DF
    MSG_RANGE $0C, $38, $01                 ; F2E3
    PLACE_ACTOR $04, $02, $FFFF, $FFFF      ; F2E7
    OP_08 $04, $20, $01                     ; F2EE
    OP_08 $04, $10, $00                     ; F2F2
    PLACE_ACTOR $05, $02, $FFFF, $FFFF      ; F2F6
    OP_08 $05, $10, $01                     ; F2FD
    OP_08 $05, $20, $00                     ; F301
    PLACE_ACTOR $03, $02, $FFFF, $FFFF      ; F305
    OP_08 $03, $40, $02                     ; F30C
    OP_08 $03, $10, $01                     ; F310
    OP_08 $03, $20, $00                     ; F314
    PLACE_ACTOR $02, $02, $FFFF, $FFFF      ; F318
    OP_08 $02, $40, $01                     ; F31F
    OP_08 $02, $80, $00                     ; F323
    OP_08 $00, $40, $00                     ; F327
    MSG_RANGE $0C, $39, $01                 ; F32B
    YESNO_GOTO $0C, $3A, $FB, $01           ; F32F
    FADE_OUT                                ; F334
    WAIT $28                                ; F335
    OP_30                                   ; F337
    FADE_IN                                 ; F338
    SET_FLAG $E3                            ; F339
    MSG_RANGE $0C, $3D, $08                 ; F33B
Script_FB:
    OP_08 $01, $40, $02                     ; F33F
    HIDE_ACTORS {$01}                       ; F343
    OP_08 $02, $80, $01                     ; F346
    HIDE_ACTORS {$02}                       ; F34A
    OP_08 $03, $20, $01                     ; F34D
    OP_08 $03, $80, $02                     ; F351
    HIDE_ACTORS {$03}                       ; F355
    OP_08 $05, $20, $01                     ; F358
    HIDE_ACTORS {$05}                       ; F35C
    OP_08 $04, $10, $01                     ; F35F
    HIDE_ACTORS {$04}                       ; F363
    END_SCRIPT                              ; F366
Event_1E:
    REQUIRE_SET $E3                         ; F367
    REQUIRE_CLEAR $E4                       ; F369
    OP_08 $00, $80, $06                     ; F36B
    PLACE_ACTOR $01, $02, $FFFF, $FFFF      ; F36F
    OP_08 $01, $80, $02                     ; F376
    OP_08 $01, $40, $00                     ; F37A
    MSG_RANGE $0C, $38, $01                 ; F37E
    PLACE_ACTOR $04, $02, $FFFF, $FFFF      ; F382
    OP_08 $04, $20, $01                     ; F389
    OP_08 $04, $10, $00                     ; F38D
    PLACE_ACTOR $05, $02, $FFFF, $FFFF      ; F391
    OP_08 $05, $10, $01                     ; F398
    OP_08 $05, $20, $00                     ; F39C
    PLACE_ACTOR $03, $02, $FFFF, $FFFF      ; F3A0
    OP_08 $03, $40, $02                     ; F3A7
    OP_08 $03, $10, $01                     ; F3AB
    OP_08 $03, $20, $00                     ; F3AF
    PLACE_ACTOR $02, $02, $FFFF, $FFFF      ; F3B3
    OP_08 $02, $40, $01                     ; F3BA
    OP_08 $02, $80, $00                     ; F3BE
    OP_08 $00, $40, $00                     ; F3C2
    MSG_RANGE $0C, $39, $01                 ; F3C6
    YESNO_GOTO $0C, $3A, $FB, $01           ; F3CA
    FADE_OUT                                ; F3CF
    WAIT $28                                ; F3D0
    OP_30                                   ; F3D2
    FADE_IN                                 ; F3D3
    SET_FLAG $E3                            ; F3D4
    MSG_RANGE $0C, $3D, $08                 ; F3D6
    OP_08 $01, $40, $02                     ; F3DA
    HIDE_ACTORS {$01}                       ; F3DE
    OP_08 $02, $80, $01                     ; F3E1
    HIDE_ACTORS {$02}                       ; F3E5
    OP_08 $03, $20, $01                     ; F3E8
    OP_08 $03, $80, $02                     ; F3EC
    HIDE_ACTORS {$03}                       ; F3F0
    OP_08 $05, $20, $01                     ; F3F3
    HIDE_ACTORS {$05}                       ; F3F7
    OP_08 $04, $10, $01                     ; F3FA
    HIDE_ACTORS {$04}                       ; F3FE
    END_SCRIPT                              ; F401
Event_08:
    REQUIRE_SET $EF                         ; F402
    REQUIRE_CLEAR $F2                       ; F404
    PLACE_ACTOR $06, $05, $0070, $0180      ; F406
    PLACE_ACTOR $02, $05, $0060, $0170      ; F40D
    PLACE_ACTOR $03, $05, $0080, $0170      ; F414
    PLACE_ACTOR $05, $05, $0050, $0170      ; F41B
    END_SCRIPT                              ; F422
Event_10:
    REQUIRE_SET $F1                         ; F423
    REQUIRE_CLEAR $F2                       ; F425
    FADE_IN                                 ; F427
    FADE_IN                                 ; F428
    FADE_IN                                 ; F429
    FADE_IN                                 ; F42A
    FADE_IN                                 ; F42B
    FADE_OUT                                ; F42C
    OP_0E $06                               ; F42D
    OP_0F $02                               ; F42F
    OP_0F $03                               ; F431
    OP_0F $05                               ; F433
    MOVE $80, $0F                           ; F435
    OP_08 $06, $40, $00                     ; F438
    FADE_IN                                 ; F43C
    OP_08 $06, $40, $01                     ; F43D
    WAIT $32                                ; F441
    OP_08 $06, $10, $00                     ; F443
    WAIT $32                                ; F447
    OP_08 $06, $20, $00                     ; F449
    WAIT $32                                ; F44D
    OP_08 $06, $80, $01                     ; F44F
    WAIT $32                                ; F453
    MSG_RANGE $0D, $0E, $01                 ; F455
    WAIT $32                                ; F459
    PLACE_ACTOR $01, $08, $0070, $00F0      ; F45B
    OP_08 $01, $80, $05                     ; F462
    MSG_RANGE $0D, $0F, $01                 ; F466
    OP_08 $06, $40, $00                     ; F46A
    FADE_OUT                                ; F46E
    HIDE_ACTORS {$02, $03, $05}             ; F46F
    OP_0E $06                               ; F474
    OP_0E $01                               ; F476
    MOVE $40, $0F                           ; F478
    OP_08 $06, $40, $00                     ; F47B
    FADE_IN                                 ; F47F
    MSG_RANGE $0D, $10, $06                 ; F480
    OP_08 $06, $80, $02                     ; F484
    HIDE_ACTORS {$06}                       ; F488
    WAIT $A0                                ; F48B
    OP_08 $01, $40, $00                     ; F48D
    MSG_RANGE $0D, $16, $01                 ; F491
    OP_2A $01, $04                          ; F495
    OP_08 $01, $10, $00                     ; F498
    WAIT $32                                ; F49C
    FADE_IN                                 ; F49E
    FADE_IN                                 ; F49F
    FADE_IN                                 ; F4A0
    FADE_IN                                 ; F4A1
    FADE_IN                                 ; F4A2
    OP_08 $01, $80, $00                     ; F4A3
    WAIT $60                                ; F4A7
    OP_08 $01, $40, $00                     ; F4A9
    MSG_RANGE $0D, $17, $01                 ; F4AD
    FADE_IN                                 ; F4B1
    FADE_IN                                 ; F4B2
    FADE_IN                                 ; F4B3
    FADE_OUT                                ; F4B4
    OP_08 $01, $40, $06                     ; F4B5
    HIDE_ACTORS {$01}                       ; F4B9
    FADE_IN                                 ; F4BC
    PLACE_ACTOR $02, $0B, $0060, $0170      ; F4BD
    PLACE_ACTOR $03, $0B, $0080, $0170      ; F4C4
    PLACE_ACTOR $05, $08, $0050, $0170      ; F4CB
    WAIT $32                                ; F4D2
    OP_08 $02, $10, $00                     ; F4D4
    WAIT $10                                ; F4D8
    OP_08 $05, $10, $00                     ; F4DA
    WAIT $10                                ; F4DE
    OP_08 $02, $40, $00                     ; F4E0
    WAIT $10                                ; F4E4
    OP_08 $03, $10, $00                     ; F4E6
    WAIT $10                                ; F4EA
    OP_08 $05, $40, $00                     ; F4EC
    WAIT $10                                ; F4F0
    OP_08 $03, $40, $00                     ; F4F2
    WAIT $10                                ; F4F6
    TAKE_DOOR $02                           ; F4F8
    END_SCRIPT                              ; F4FA
Event_0E:
    REQUIRE_SET $F0                         ; F4FB
    REQUIRE_CLEAR $F1                       ; F4FD
    SET_FLAG $F1                            ; F4FF
    OP_08 $01, $80, $06                     ; F501
    WAIT $1E                                ; F505
    OP_08 $01, $10, $03                     ; F507
    WAIT $1E                                ; F50B
    OP_08 $01, $20, $02                     ; F50D
    PLACE_ACTOR $02, $08, $0070, $02D0      ; F511
    PLACE_ACTOR $03, $08, $0080, $02D0      ; F518
    OP_08 $02, $80, $05                     ; F51F
    OP_08 $03, $80, $05                     ; F523
    OP_08 $01, $80, $01                     ; F527
    MSG_RANGE $0D, $02, $03                 ; F52B
    OP_08 $01, $80, $02                     ; F52F
    OP_08 $01, $40, $00                     ; F533
    MSG_RANGE $0D, $05, $01                 ; F537
    OP_18 $06, $06, $06, $06, $06, $06      ; F53B
    OP_08 $01, $80, $01                     ; F542
    OP_08 $03, $80, $02                     ; F546
    MSG_RANGE $0D, $06, $04                 ; F54A
    OP_08 $01, $40, $02                     ; F54E
    MSG_RANGE $0D, $0A, $03                 ; F552
    TAKE_DOOR $01                           ; F556
    END_SCRIPT                              ; F558
Event_12:
    REQUIRE_SET $F1                         ; F559
    REQUIRE_CLEAR $F2                       ; F55B
    SET_FLAG $F2                            ; F55D
    MSG_RANGE $0D, $18, $02                 ; F55F
    FADE_IN                                 ; F563
    FADE_IN                                 ; F564
    FADE_IN                                 ; F565
    FADE_IN                                 ; F566
    FADE_OUT                                ; F567
    PLACE_ACTOR $00, $05, $0070, $0230      ; F568
    OP_2A $00, $07                          ; F56F
    OP_08 $00, $10, $00                     ; F572
    FADE_IN                                 ; F576
    MSG_RANGE $0D, $1A, $01                 ; F577
    OP_08 $01, $80, $00                     ; F57B
    WAIT $32                                ; F57F
    MSG_RANGE $0D, $1B, $01                 ; F581
    OP_2A $00, $07                          ; F585
    OP_08 $00, $40, $01                     ; F588
    MSG_RANGE $0D, $1C, $02                 ; F58C
    WAIT $32                                ; F590
    OP_08 $00, $80, $00                     ; F592
    PLACE_ACTOR $04, $08, $0070, $02D0      ; F596
    OP_08 $04, $80, $04                     ; F59D
    OP_08 $04, $20, $01                     ; F5A1
    OP_08 $04, $80, $03                     ; F5A5
    MSG_RANGE $0D, $1F, $01                 ; F5A9
    PLACE_ACTOR $05, $08, $0070, $02D0      ; F5AD
    OP_08 $05, $80, $04                     ; F5B4
    OP_08 $05, $20, $01                     ; F5B8
    OP_08 $05, $80, $02                     ; F5BC
    OP_08 $05, $10, $01                     ; F5C0
    OP_08 $05, $80, $00                     ; F5C4
    MSG_RANGE $0D, $20, $01                 ; F5C8
    WAIT $A0                                ; F5CC
    OP_2A $00, $07                          ; F5CE
    OP_08 $00, $10, $00                     ; F5D1
    MSG_RANGE $0D, $21, $03                 ; F5D5
    WAIT $A0                                ; F5D9
    MSG_RANGE $0D, $24, $03                 ; F5DB
    OP_2A $00, $07                          ; F5DF
    OP_08 $00, $40, $00                     ; F5E2
    WAIT $72                                ; F5E6
    OP_2A $00, $07                          ; F5E8
    OP_08 $00, $10, $00                     ; F5EB
    WAIT $10                                ; F5EF
    OP_2A $00, $07                          ; F5F1
    OP_08 $00, $40, $00                     ; F5F4
    MSG_RANGE $0D, $27, $01                 ; F5F8
    OP_2A $00, $07                          ; F5FC
    OP_08 $00, $10, $00                     ; F5FF
    OP_0E $00                               ; F603
    OP_16 $00, $08, $44                     ; F605
    WAIT $64                                ; F609
    OP_16 $00, $08, $44                     ; F60B
    OP_08 $04, $10, $00                     ; F60F
    OP_08 $01, $20, $00                     ; F613
    MSG_RANGE $0D, $28, $01                 ; F617
    OP_2A $00, $07                          ; F61B
    OP_08 $00, $40, $00                     ; F61E
    MSG_RANGE $0D, $29, $01                 ; F622
    OP_08 $00, $80, $02                     ; F626
    MSG_RANGE $0D, $2A, $01                 ; F62A
    OP_08 $00, $40, $02                     ; F62E
    MSG_RANGE $0D, $2B, $01                 ; F632
    OP_08 $00, $20, $00                     ; F636
    MSG_RANGE $0D, $2C, $01                 ; F63A
    OP_08 $00, $80, $02                     ; F63E
    OP_08 $04, $80, $00                     ; F642
    WAIT $A0                                ; F646
    OP_08 $00, $40, $00                     ; F648
    OP_08 $03, $80, $02                     ; F64C
    OP_08 $01, $10, $01                     ; F650
    OP_08 $01, $80, $00                     ; F654
    MSG_RANGE $0D, $2D, $06                 ; F658
    OP_2A $00, $07                          ; F65C
    OP_08 $00, $10, $00                     ; F65F
    OP_08 $01, $20, $00                     ; F663
    MSG_RANGE $0D, $33, $01                 ; F667
    OP_08 $04, $10, $00                     ; F66B
    OP_08 $05, $10, $00                     ; F66F
    OP_08 $03, $10, $00                     ; F673
    MSG_RANGE $0D, $34, $02                 ; F677
    OP_08 $03, $40, $00                     ; F67B
    MSG_RANGE $0D, $37, $07                 ; F67F
    WAIT $A0                                ; F683
    MSG_RANGE $0D, $3E, $01                 ; F685
    OP_08 $03, $80, $00                     ; F689
    OP_08 $04, $80, $00                     ; F68D
    OP_08 $01, $80, $00                     ; F691
    OP_08 $05, $80, $00                     ; F695
    OP_2A $00, $07                          ; F699
    OP_08 $00, $80, $00                     ; F69C
    MSG_RANGE $0D, $3F, $01                 ; F6A0
    FADE_OUT                                ; F6A4
    OP_0F $00                               ; F6A5
    OP_0F $01                               ; F6A7
    OP_0F $02                               ; F6A9
    OP_0F $03                               ; F6AB
    OP_0F $04                               ; F6AD
    OP_0F $05                               ; F6AF
    MOVE $80, $1F                           ; F6B1
    FADE_IN                                 ; F6B4
    FADE_IN                                 ; F6B5
    FADE_IN                                 ; F6B6
    FADE_IN                                 ; F6B7
    PLACE_ACTOR $07, $05, $0078, $0070      ; F6B8
    WAIT $A0                                ; F6BF
    FADE_OUT                                ; F6C1
    MOVE $40, $1F                           ; F6C2
    OP_0E $00                               ; F6C5
    OP_0E $01                               ; F6C7
    OP_0E $02                               ; F6C9
    OP_0E $03                               ; F6CB
    OP_0E $04                               ; F6CD
    OP_0E $05                               ; F6CF
    FADE_IN                                 ; F6D1
    WAIT $A0                                ; F6D2
    OP_08 $00, $40, $00                     ; F6D4
    WAIT $32                                ; F6D8
    OP_2A $00, $07                          ; F6DA
    OP_08 $00, $10, $00                     ; F6DD
    PLACE_ACTOR $06, $08, $FFFF, $FFFF      ; F6E1
    OP_0F $00                               ; F6E8
    OP_0F $01                               ; F6EA
    OP_0F $02                               ; F6EC
    OP_0F $03                               ; F6EE
    OP_0F $04                               ; F6F0
    OP_0F $05                               ; F6F2
    OP_16 $00, $08, $88                     ; F6F4
    WAIT $60                                ; F6F8
    OP_0E $04                               ; F6FA
    OP_08 $04, $80, $01                     ; F6FC
    MSG_RANGE $0D, $22, $01                 ; F700
    OP_16 $00, $08, $88                     ; F704
    OP_16 $00, $08, $88                     ; F708
    OP_16 $00, $00, $88                     ; F70C
    OP_16 $00, $00, $88                     ; F710
    FADE_OUT                                ; F714
    HIDE_ACTORS {$00}                       ; F715
    HIDE_ACTORS {$06}                       ; F718
    MOVE $80, $1F                           ; F71B
    OP_2A $00, $07                          ; F71E
    FADE_IN                                 ; F721
    PLACE_ACTOR $00, $08, $0070, $00E0      ; F722
    OP_08 $00, $40, $00                     ; F729
    OP_16 $00, $00, $88                     ; F72D
    OP_16 $00, $08, $88                     ; F731
    WAIT $06                                ; F735
    OP_16 $00, $08, $88                     ; F737
    WAIT $06                                ; F73B
    OP_16 $00, $08, $88                     ; F73D
    WAIT $64                                ; F741
    OP_08 $00, $80, $00                     ; F743
    WAIT $34                                ; F747
    OP_0F $00                               ; F749
    OP_08 $00, $80, $00                     ; F74B
    OP_16 $00, $08, $88                     ; F74F
    MSG_RANGE $0D, $40, $01                 ; F753
    FADE_OUT                                ; F757
    MOVE $40, $1F                           ; F758
    FADE_IN                                 ; F75B
    OP_08 $03, $80, $01                     ; F75C
    MSG_RANGE $0D, $41, $02                 ; F760
    OP_08 $04, $10, $01                     ; F764
    MSG_RANGE $0D, $43, $02                 ; F768
    OP_08 $02, $40, $04                     ; F76C
    HIDE_ACTORS {$02}                       ; F770
    OP_08 $05, $40, $00                     ; F773
    OP_08 $01, $40, $03                     ; F777
    OP_08 $01, $20, $01                     ; F77B
    OP_08 $01, $40, $03                     ; F77F
    HIDE_ACTORS {$01}                       ; F783
    OP_08 $03, $40, $05                     ; F786
    OP_08 $04, $40, $00                     ; F78A
    WAIT $32                                ; F78E
    OP_08 $03, $80, $00                     ; F790
    WAIT $32                                ; F794
    OP_08 $03, $40, $02                     ; F796
    HIDE_ACTORS {$03}                       ; F79A
    OP_08 $05, $80, $01                     ; F79D
    OP_08 $04, $80, $00                     ; F7A1
    FADE_OUT                                ; F7A5
    MOVE $80, $1F                           ; F7A6
    FADE_IN                                 ; F7A9
    MSG_RANGE $0D, $45, $02                 ; F7AA
    OP_08 $00, $40, $00                     ; F7AE
    WAIT $64                                ; F7B2
    OP_08 $00, $80, $00                     ; F7B4
    WAIT $64                                ; F7B8
    FADE_OUT                                ; F7BA
    FADE_IN                                 ; F7BB
    FADE_OUT                                ; F7BC
    FADE_IN                                 ; F7BD
    FADE_OUT                                ; F7BE
    FADE_IN                                 ; F7BF
    FADE_OUT                                ; F7C0
    FADE_IN                                 ; F7C1
    FADE_OUT                                ; F7C2
    FADE_IN                                 ; F7C3
    FADE_IN                                 ; F7C4
    FADE_IN                                 ; F7C5
    FADE_IN                                 ; F7C6
    FADE_IN                                 ; F7C7
    FADE_IN                                 ; F7C8
    HIDE_ACTORS {$07}                       ; F7C9
    OP_18 $06, $06, $06, $06, $06, $06      ; F7CC
    OP_2A $00, $07                          ; F7D3
    OP_08 $00, $10, $00                     ; F7D6
    OP_16 $00, $08, $44                     ; F7DA
    OP_16 $00, $08, $44                     ; F7DE
    OP_16 $00, $00, $44                     ; F7E2
    FADE_OUT                                ; F7E6
    MOVE $40, $1F                           ; F7E7
    HIDE_ACTORS {$00}                       ; F7EA
    OP_2A $00, $07                          ; F7ED
    FADE_IN                                 ; F7F0
    OP_08 $05, $20, $01                     ; F7F1
    OP_08 $05, $80, $01                     ; F7F5
    PLACE_ACTOR $00, $05, $0070, $0200      ; F7F9
    OP_16 $00, $00, $44                     ; F800
    OP_16 $00, $08, $44                     ; F804
    OP_16 $00, $08, $44                     ; F808
    PLACE_ACTOR $06, $05, $0080, $02D0      ; F80C
    PLACE_ACTOR $02, $02, $0070, $02D0      ; F813
    OP_0E $06                               ; F81A
    OP_0E $02                               ; F81C
    OP_16 $06, $02, $88                     ; F81E
    OP_16 $06, $02, $88                     ; F822
    OP_16 $06, $02, $88                     ; F826
    OP_16 $06, $02, $88                     ; F82A
    OP_16 $06, $02, $88                     ; F82E
    OP_16 $06, $02, $88                     ; F832
    PLACE_ACTOR $07, $08, $0070, $00D0      ; F836
    OP_08 $07, $80, $05                     ; F83D
    OP_0F $00                               ; F841
    OP_0F $02                               ; F843
    OP_0F $04                               ; F845
    OP_0F $05                               ; F847
    OP_16 $06, $08, $88                     ; F849
    OP_16 $06, $08, $88                     ; F84D
    OP_16 $06, $08, $88                     ; F851
    OP_08 $06, $20, $00                     ; F855
    OP_0E $05                               ; F859
    OP_08 $05, $80, $01                     ; F85B
    OP_08 $05, $10, $00                     ; F85F
    OP_0F $06                               ; F863
    OP_16 $02, $07, $88                     ; F865
    OP_08 $02, $20, $00                     ; F869
    OP_16 $02, $08, $11                     ; F86D
    OP_08 $02, $10, $00                     ; F871
    OP_08 $07, $20, $01                     ; F875
    OP_08 $07, $80, $01                     ; F879
    WAIT $64                                ; F87D
    MSG_RANGE $0D, $47, $02                 ; F87F
    TAKE_DOOR $02                           ; F883
    END_SCRIPT                              ; F885
Event_17:
    REQUIRE_CLEAR $F4                       ; F886
    FADE_IN                                 ; F888
    OP_08 $00, $80, $01                     ; F889
    WAIT $32                                ; F88D
    OP_0F $00                               ; F88F
    OP_08 $00, $80, $02                     ; F891
    WAIT $32                                ; F895
    OP_08 $00, $80, $02                     ; F897
    WAIT $32                                ; F89B
    OP_08 $00, $80, $02                     ; F89D
    WAIT $16                                ; F8A1
    OP_08 $00, $80, $02                     ; F8A3
    WAIT $32                                ; F8A7
    FADE_IN                                 ; F8A9
    FADE_IN                                 ; F8AA
    FADE_IN                                 ; F8AB
    FADE_IN                                 ; F8AC
    FADE_IN                                 ; F8AD
    PLACE_ACTOR $01, $05, $0078, $0120      ; F8AE
    FADE_IN                                 ; F8B5
    FADE_IN                                 ; F8B6
    FADE_IN                                 ; F8B7
    FADE_IN                                 ; F8B8
    OP_18 $06, $06, $06, $06, $06, $06      ; F8B9
    MSG_RANGE $0D, $80, $01                 ; F8C0
    PLACE_ACTOR $02, $08, $0070, $0140      ; F8C4
    OP_08 $02, $20, $02                     ; F8CB
    OP_08 $02, $80, $01                     ; F8CF
    MSG_RANGE $0D, $81, $01                 ; F8D3
    PLACE_ACTOR $04, $08, $0070, $0140      ; F8D7
    OP_08 $04, $10, $02                     ; F8DE
    OP_08 $04, $80, $00                     ; F8E2
    MSG_RANGE $0D, $82, $01                 ; F8E6
    PLACE_ACTOR $05, $08, $0070, $0140      ; F8EA
    OP_08 $05, $10, $01                     ; F8F1
    OP_08 $05, $80, $00                     ; F8F5
    MSG_RANGE $0D, $83, $01                 ; F8F9
    PLACE_ACTOR $06, $08, $0070, $0140      ; F8FD
    OP_08 $06, $10, $03                     ; F904
    OP_08 $06, $80, $01                     ; F908
    MSG_RANGE $0D, $84, $01                 ; F90C
    PLACE_ACTOR $03, $08, $0070, $0140      ; F910
    OP_08 $03, $20, $01                     ; F917
    OP_08 $03, $80, $00                     ; F91B
    MSG_RANGE $0D, $85, $01                 ; F91F
    FADE_IN                                 ; F923
    FADE_IN                                 ; F924
    FADE_IN                                 ; F925
    OP_16 $00, $05, $44                     ; F926
    OP_16 $03, $04, $44                     ; F92A
    OP_16 $02, $06, $44                     ; F92E
    MSG_RANGE $0D, $86, $02                 ; F932
    FADE_IN                                 ; F936
    FADE_IN                                 ; F937
    FADE_IN                                 ; F938
    FADE_IN                                 ; F939
    FADE_IN                                 ; F93A
    MSG_RANGE $0D, $88, $02                 ; F93B
    OP_18 $06, $06, $06, $06, $06, $06      ; F93F
    FADE_IN                                 ; F946
    FADE_IN                                 ; F947
    FADE_IN                                 ; F948
    OP_16 $00, $05, $44                     ; F949
    OP_16 $03, $04, $44                     ; F94D
    OP_16 $02, $06, $44                     ; F951
    MSG_RANGE $0D, $8A, $02                 ; F955
    OP_19 $06                               ; F959
    SET_FLAG $06                            ; F95B
    SET_FLAG $06                            ; F95D
    SET_FLAG $12                            ; F95F
    FADE_IN                                 ; F961
    FADE_IN                                 ; F962
    OP_0E $00                               ; F963
    OP_0E $01                               ; F965
    OP_0E $02                               ; F967
    OP_0E $03                               ; F969
    OP_0E $04                               ; F96B
    OP_0E $05                               ; F96D
    OP_0E $06                               ; F96F
    OP_16 $02, $06, $88                     ; F971
    OP_16 $03, $04, $88                     ; F975
    OP_16 $00, $05, $88                     ; F979
    MSG_RANGE $0D, $8C, $03                 ; F97D
    BATTLE $26, $00, $00                    ; F981
    OP_19 $06                               ; F985
    SET_FLAG $06                            ; F987
    SET_FLAG $06                            ; F989
    SET_FLAG $12                            ; F98B
    FADE_IN                                 ; F98D
    FADE_IN                                 ; F98E
    MSG_RANGE $0D, $8F, $04                 ; F98F
    FADE_IN                                 ; F993
    FADE_IN                                 ; F994
    FADE_IN                                 ; F995
    FADE_OUT                                ; F996
    OP_0F $06                               ; F997
    PLACE_ACTOR $06, $08, $0080, $0160      ; F999
    OP_0F $00                               ; F9A0
    PLACE_ACTOR $00, $08, $0070, $0140      ; F9A2
    OP_0F $03                               ; F9A9
    PLACE_ACTOR $03, $08, $0080, $0140      ; F9AB
    OP_0F $02                               ; F9B2
    PLACE_ACTOR $02, $08, $0080, $0150      ; F9B4
    OP_0F $05                               ; F9BB
    PLACE_ACTOR $05, $08, $0070, $0150      ; F9BD
    OP_0F $04                               ; F9C4
    PLACE_ACTOR $04, $08, $0070, $0160      ; F9C6
    BATTLE $27, $00, $00                    ; F9CD
    MSG_RANGE $0D, $8B, $01                 ; F9D1
    OP_18 $06, $06, $06, $06, $06, $06      ; F9D5
    WAIT $22                                ; F9DC
    FADE_IN                                 ; F9DE
    FADE_IN                                 ; F9DF
    FADE_IN                                 ; F9E0
    FADE_IN                                 ; F9E1
    FADE_IN                                 ; F9E2
    FADE_IN                                 ; F9E3
    FADE_IN                                 ; F9E4
    FADE_IN                                 ; F9E5
    FADE_IN                                 ; F9E6
    FADE_IN                                 ; F9E7
    OP_0F $01                               ; F9E8
    HIDE_ACTORS {$01}                       ; F9EA
    WAIT $32                                ; F9ED
    OP_08 $00, $80, $02                     ; F9EF
    MSG_RANGE $0D, $93, $02                 ; F9F3
    OP_08 $00, $40, $00                     ; F9F7
    MSG_RANGE $0D, $95, $02                 ; F9FB
    WAIT $22                                ; F9FF
    OP_08 $00, $20, $00                     ; FA01
    WAIT $10                                ; FA05
    OP_08 $00, $40, $00                     ; FA07
    MSG_RANGE $0D, $97, $02                 ; FA0B
    OP_0E $04                               ; FA0F
    OP_0E $06                               ; FA11
    OP_08 $04, $40, $00                     ; FA13
    OP_08 $06, $40, $00                     ; FA17
    OP_16 $04, $06, $44                     ; FA1B
    OP_16 $04, $06, $44                     ; FA1F
    OP_08 $02, $40, $00                     ; FA23
    OP_08 $05, $10, $00                     ; FA27
    OP_16 $02, $05, $41                     ; FA2B
    OP_08 $05, $20, $00                     ; FA2F
    OP_16 $04, $06, $44                     ; FA33
    OP_16 $04, $06, $44                     ; FA37
    OP_0E $02                               ; FA3B
    OP_08 $02, $40, $02                     ; FA3D
    OP_08 $03, $20, $01                     ; FA41
    OP_08 $03, $40, $00                     ; FA45
    OP_0F $04                               ; FA49
    OP_0F $06                               ; FA4B
    OP_16 $00, $03, $44                     ; FA4D
    FADE_OUT                                ; FA51
    WAIT $10                                ; FA52
    FADE_IN                                 ; FA54
    OP_08 $03, $40, $01                     ; FA55
    MSG_RANGE $0D, $9A, $01                 ; FA59
    OP_08 $00, $20, $00                     ; FA5D
    OP_08 $03, $80, $00                     ; FA61
    OP_08 $05, $80, $00                     ; FA65
    OP_08 $04, $80, $00                     ; FA69
    OP_08 $06, $80, $00                     ; FA6D
    OP_08 $02, $80, $00                     ; FA71
    FADE_OUT                                ; FA75
    FADE_IN                                 ; FA76
    FADE_OUT                                ; FA77
    FADE_IN                                 ; FA78
    MSG_RANGE $0D, $9B, $07                 ; FA79
    FADE_OUT                                ; FA7D
    FADE_IN                                 ; FA7E
    FADE_OUT                                ; FA7F
    FADE_IN                                 ; FA80
    FADE_OUT                                ; FA81
    FADE_IN                                 ; FA82
    FADE_OUT                                ; FA83
    FADE_IN                                 ; FA84
    FADE_OUT                                ; FA85
    OP_0F $00                               ; FA86
    HIDE_ACTORS {$00}                       ; FA88
    MOVE $80, $0F                           ; FA8B
    PLACE_ACTOR $00, $02, $0070, $00D0      ; FA8E
    FADE_IN                                 ; FA95
    FADE_IN                                 ; FA96
    FADE_IN                                 ; FA97
    OP_0E $02                               ; FA98
    PLACE_ACTOR $02, $02, $0040, $0020      ; FA9A
    OP_16 $02, $02, $44                     ; FAA1
    OP_16 $02, $02, $44                     ; FAA5
    OP_16 $02, $02, $44                     ; FAA9
    OP_16 $02, $02, $44                     ; FAAD
    OP_16 $02, $02, $44                     ; FAB1
    OP_16 $02, $02, $44                     ; FAB5
    OP_0F $02                               ; FAB9
    HIDE_ACTORS {$02}                       ; FABB
    PLACE_ACTOR $04, $0B, $0080, $0020      ; FABE
    OP_0E $04                               ; FAC5
    OP_16 $04, $04, $44                     ; FAC7
    OP_16 $04, $04, $44                     ; FACB
    OP_16 $04, $04, $44                     ; FACF
    OP_16 $04, $04, $44                     ; FAD3
    OP_16 $04, $04, $44                     ; FAD7
    OP_16 $04, $04, $44                     ; FADB
    OP_0F $04                               ; FADF
    HIDE_ACTORS {$04}                       ; FAE1
    PLACE_ACTOR $06, $0B, $00A0, $0000      ; FAE4
    OP_0E $06                               ; FAEB
    OP_16 $06, $06, $44                     ; FAED
    OP_16 $06, $06, $44                     ; FAF1
    OP_16 $06, $06, $44                     ; FAF5
    OP_16 $06, $06, $44                     ; FAF9
    OP_16 $06, $06, $44                     ; FAFD
    OP_16 $06, $06, $44                     ; FB01
    OP_16 $06, $06, $44                     ; FB05
    OP_0F $06                               ; FB09
    HIDE_ACTORS {$06}                       ; FB0B
    PLACE_ACTOR $04, $0B, $0040, $0000      ; FB0E
    OP_0E $04                               ; FB15
    OP_16 $04, $04, $44                     ; FB17
    OP_16 $04, $04, $44                     ; FB1B
    OP_16 $04, $09, $44                     ; FB1F
    OP_16 $04, $09, $44                     ; FB23
    OP_16 $04, $09, $44                     ; FB27
    OP_16 $04, $09, $44                     ; FB2B
    OP_16 $04, $09, $44                     ; FB2F
    OP_16 $04, $09, $44                     ; FB33
    OP_16 $04, $09, $44                     ; FB37
    OP_16 $04, $09, $44                     ; FB3B
    OP_0F $04                               ; FB3F
    HIDE_ACTORS {$04}                       ; FB41
    PLACE_ACTOR $01, $08, $0070, $0000      ; FB44
    OP_16 $01, $09, $44                     ; FB4B
    OP_16 $01, $09, $44                     ; FB4F
    OP_16 $01, $09, $44                     ; FB53
    OP_16 $01, $00, $48                     ; FB57
    WAIT $03                                ; FB5B
    OP_16 $01, $00, $48                     ; FB5D
    WAIT $03                                ; FB61
    OP_16 $01, $00, $48                     ; FB63
    WAIT $16                                ; FB67
    OP_08 $00, $20, $00                     ; FB69
    WAIT $64                                ; FB6D
    OP_08 $00, $40, $00                     ; FB6F
    WAIT $A0                                ; FB73
    OP_08 $00, $80, $00                     ; FB75
    WAIT $50                                ; FB79
    OP_08 $00, $80, $02                     ; FB7B
    WAIT $32                                ; FB7F
    FADE_IN                                 ; FB81
    FADE_IN                                 ; FB82
    FADE_IN                                 ; FB83
    FADE_IN                                 ; FB84
    FADE_IN                                 ; FB85
    FADE_OUT                                ; FB86
    BATTLE $25, $00, $00                    ; FB87
    FADE_IN                                 ; FB8B
    OP_08 $01, $20, $00                     ; FB8C
    OP_16 $01, $09, $88                     ; FB90
    FADE_IN                                 ; FB94
    FADE_IN                                 ; FB95
    FADE_IN                                 ; FB96
    FADE_IN                                 ; FB97
    FADE_IN                                 ; FB98
    OP_08 $01, $10, $00                     ; FB99
    FADE_IN                                 ; FB9D
    FADE_IN                                 ; FB9E
    FADE_IN                                 ; FB9F
    FADE_IN                                 ; FBA0
    FADE_IN                                 ; FBA1
    FADE_OUT                                ; FBA2
    HIDE_ACTORS {$01}                       ; FBA3
    FADE_IN                                 ; FBA6
    WAIT $64                                ; FBA7
    OP_08 $00, $40, $00                     ; FBA9
    WAIT $32                                ; FBAD
    OP_08 $00, $20, $00                     ; FBAF
    WAIT $64                                ; FBB3
    MSG_RANGE $0D, $A2, $01                 ; FBB5
    OP_0E $00                               ; FBB9
    WAIT $32                                ; FBBB
    OP_08 $00, $10, $00                     ; FBBD
    WAIT $32                                ; FBC1
    FADE_IN                                 ; FBC3
    FADE_IN                                 ; FBC4
    FADE_IN                                 ; FBC5
    FADE_OUT                                ; FBC6
    MOVE $40, $0F                           ; FBC7
    OP_08 $00, $80, $05                     ; FBCA
    PLACE_ACTOR $04, $08, $0070, $01A0      ; FBCE
    PLACE_ACTOR $02, $08, $0080, $0180      ; FBD5
    PLACE_ACTOR $06, $08, $0080, $01A0      ; FBDC
    OP_08 $00, $20, $00                     ; FBE3
    FADE_IN                                 ; FBE7
    WAIT $43                                ; FBE8
    OP_08 $00, $40, $00                     ; FBEA
    OP_08 $00, $40, $03                     ; FBEE
    OP_08 $05, $20, $00                     ; FBF2
    MSG_RANGE $0D, $A3, $09                 ; FBF6
    WAIT $32                                ; FBFA
    TAKE_DOOR $00                           ; FBFC
    END_SCRIPT                              ; FBFE
    .byte $FF                                                       ; FBFF

; ---- fixed from $FC00 on (segment BANK02_FIXED, placed by src/ff7.cfg): the far-call page, reset code, boot stub, vectors
.segment "BANK02_FIXED"
; Far_* stubs: after `sta M163_PRGLO` the CPU goes on at the next address in the bank just selected (03 here, whose copy of
; this page continues with the real call and switches back), so the bytes that follow are never run in this bank and stay .byte;
; only the final rts (reached back in this bank) runs here.

Far_Sub8405:
    lda  #$03                       ; FC00
    sta  M163_PRGLO                 ; FC02
    lda  #$03                       ; FC05
    sta  $0129                      ; FC07
    jsr  Far_Sub8405                ; FC0A
    lda  #$02                       ; FC0D
    sta  $0129                      ; FC0F
    lda  #$02                       ; FC12
    sta  M163_PRGLO                 ; FC14
    rts                             ; FC17

Far_SoundUpdate:
    lda  #$03                       ; FC18
    sta  M163_PRGLO                 ; FC1A
    .byte $20,$18,$FC,$A9,$02,$8D,$00,$50                           ; FC1D
    rts                             ; FC25

Far_PlaySong:
    pha                             ; FC26
    lda  #$03                       ; FC27
    sta  M163_PRGLO                 ; FC29
    .byte $68,$20,$26,$FC,$A9,$02,$8D,$00,$50,$60                   ; FC2C
Far_StopSound:
    lda  #$03                       ; FC36
    sta  M163_PRGLO                 ; FC38
    .byte $20,$36,$FC,$A9,$02,$8D,$00,$50,$60                       ; FC3B
Far_Sub814A:
    lda  #$03                       ; FC44
    sta  M163_PRGLO                 ; FC46
    .byte $A9,$03,$8D,$29,$01,$20,$44,$FC,$A9,$02,$8D,$29,$01,$A9,$02,$8D; FC49
    .byte $00,$50                                                   ; FC59
    rts                             ; FC5B

Far_ReadJoypad:
    lda  #$03                       ; FC5C
    sta  M163_PRGLO                 ; FC5E
    .byte $20,$5C,$FC,$A9,$02,$8D,$00,$50                           ; FC61
    rts                             ; FC69

Far_ActorAnimTick:
    lda  #$03                       ; FC6A
    sta  M163_PRGLO                 ; FC6C
    .byte $20,$6A,$FC,$A9,$02,$8D,$00,$50                           ; FC6F
    rts                             ; FC77

Far_SubFC78:
    lda  #$03                       ; FC78
    sta  M163_PRGLO                 ; FC7A
    lda  #$03                       ; FC7D
    sta  $0119                      ; FC7F
    jsr  Far_SubFC78                ; FC82
    lda  #$02                       ; FC85
    sta  $0119                      ; FC87
    lda  #$02                       ; FC8A
    sta  M163_PRGLO                 ; FC8C
    rts                             ; FC8F

Far_SubCD97:
    lda  #$03                       ; FC90
    sta  M163_PRGLO                 ; FC92
    lda  #$03                       ; FC95
    sta  $0119                      ; FC97
    sta  $0109                      ; FC9A
    jsr  Far_SubCD97                ; FC9D
    lda  #$02                       ; FCA0
    sta  $0119                      ; FCA2
    sta  $0109                      ; FCA5
    lda  #$02                       ; FCA8
    sta  M163_PRGLO                 ; FCAA
    rts                             ; FCAD

Far_SubC689:
    lda  #$03                       ; FCAE
    sta  M163_PRGLO                 ; FCB0
    lda  #$03                       ; FCB3
    sta  $0119                      ; FCB5
    sta  $0109                      ; FCB8
    jsr  Far_SubC689                ; FCBB
    lda  #$02                       ; FCBE
    sta  $0119                      ; FCC0
    sta  $0109                      ; FCC3
    lda  #$02                       ; FCC6
    sta  M163_PRGLO                 ; FCC8
    rts                             ; FCCB

Far_SubC8E3:
    lda  #$03                       ; FCCC
    sta  M163_PRGLO                 ; FCCE
    lda  #$03                       ; FCD1
    sta  $0119                      ; FCD3
    sta  $0109                      ; FCD6
    jsr  Far_SubC8E3                ; FCD9
    lda  #$02                       ; FCDC
    sta  $0119                      ; FCDE
    sta  $0109                      ; FCE1
    lda  #$02                       ; FCE4
    sta  M163_PRGLO                 ; FCE6
    rts                             ; FCE9

Far_SubD13A:
    lda  #$03                       ; FCEA
    sta  M163_PRGLO                 ; FCEC
    lda  #$03                       ; FCEF
    sta  $0119                      ; FCF1
    sta  $0109                      ; FCF4
    jsr  Far_SubD13A                ; FCF7
    lda  #$02                       ; FCFA
    sta  $0119                      ; FCFC
    sta  $0109                      ; FCFF
    lda  #$02                       ; FD02
    sta  M163_PRGLO                 ; FD04
    rts                             ; FD07

FarDrawMessage:
    sta  $0D                        ; FD08
    jsr  WaitNMI                    ; FD0A
    lda  $0141                      ; FD0D
    pha                             ; FD10
    lda  $0149                      ; FD11
    pha                             ; FD14
    lda  #$03                       ; FD15
    sta  M163_PRGLO                 ; FD17
    .byte $A9,$03,$8D,$19,$01,$8D,$09,$01,$8D,$39,$01,$8D,$29,$01,$A5,$0D; FD1A
    .byte $20,$08,$FD,$20,$56,$E3,$68,$8D,$49,$01,$68,$8D,$41,$01,$A9,$02; FD2A
    .byte $8D,$19,$01,$8D,$09,$01,$8D,$39,$01,$8D,$29,$01,$A9,$02,$8D,$00; FD3A
    .byte $50                                                       ; FD4A
    rts                             ; FD4B

Far_OptionBox:
    sta  $0D                        ; FD4C
    jsr  WaitNMI                    ; FD4E
    lda  $0141                      ; FD51
    pha                             ; FD54
    lda  $0149                      ; FD55
    pha                             ; FD58
    lda  #$03                       ; FD59
    sta  M163_PRGLO                 ; FD5B
    lda  #$03                       ; FD5E
    sta  $0119                      ; FD60
    sta  $0109                      ; FD63
    sta  $0139                      ; FD66
    sta  $0129                      ; FD69
    lda  $0D                        ; FD6C
    jsr  Far_OptionBox                    ; FD6E
    sta  $0D                        ; FD71
    jsr  WaitNMI                    ; FD73
    pla                             ; FD76
    sta  $0149                      ; FD77
    pla                             ; FD7A
    sta  $0141                      ; FD7B
    lda  #$02                       ; FD7E
    sta  $0119                      ; FD80
    sta  $0109                      ; FD83
    sta  $0139                      ; FD86
    sta  $0129                      ; FD89
    lda  #$02                       ; FD8C
    sta  M163_PRGLO                 ; FD8E
    lda  $0D                        ; FD91
    rts                             ; FD93

FarOldTextBox:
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
    jsr  FarOldTextBox                    ; FDB6
    sta  $0D                        ; FDB9
    jsr  WaitNMI                    ; FDBB
    pla                             ; FDBE
    sta  $0149                      ; FDBF
    pla                             ; FDC2
    sta  $0141                      ; FDC3
    lda  #$02                       ; FDC6
    sta  $0119                      ; FDC8
    sta  $0109                      ; FDCB
    sta  $0139                      ; FDCE
    sta  $0129                      ; FDD1
    lda  #$02                       ; FDD4
    sta  M163_PRGLO                 ; FDD6
    lda  $0D                        ; FDD9
    rts                             ; FDDB

Far_LocationBanner:
    sta  $0D                        ; FDDC
    jsr  WaitNMI                    ; FDDE
    lda  $0141                      ; FDE1
    pha                             ; FDE4
    lda  $0149                      ; FDE5
    pha                             ; FDE8
    lda  #$03                       ; FDE9
    sta  M163_PRGLO                 ; FDEB
    lda  #$03                       ; FDEE
    sta  $0119                      ; FDF0
    sta  $0109                      ; FDF3
    sta  $0139                      ; FDF6
    sta  $0129                      ; FDF9
    lda  $0D                        ; FDFC
    jsr  Far_LocationBanner                    ; FDFE
    jsr  WaitNMI                    ; FE01
    pla                             ; FE04
    sta  $0149                      ; FE05
    pla                             ; FE08
    sta  $0141                      ; FE09
    lda  #$02                       ; FE0C
    sta  $0119                      ; FE0E
    sta  $0109                      ; FE11
    sta  $0139                      ; FE14
    sta  $0129                      ; FE17
    lda  #$02                       ; FE1A
    sta  M163_PRGLO                 ; FE1C
    rts                             ; FE1F

    .byte $20,$56,$E3,$A9,$02,$8D,$19,$01,$8D,$09,$01,$8D,$39,$01,$8D,$29; FE20
    .byte $01,$A9,$02,$85,$4F,$A9,$02,$8D,$00,$50                   ; FE30
    jsr  MapArrival                    ; FE3A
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
    .byte $60,$20,$56,$E3,$A9,$02,$8D,$19,$01,$8D,$09,$01,$8D,$39,$01,$8D; FE57
    .byte $29,$01,$A9,$02,$85,$4F,$A9,$02,$8D,$00,$50               ; FE67
    jsr  ShowMapBanner                    ; FE72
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
    .byte $60                                                       ; FE8F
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
    lda  #$02                       ; FEBC
    sta  $0119                      ; FEBE
    sta  $0109                      ; FEC1
    sta  $0139                      ; FEC4
    sta  $0129                      ; FEC7
    lda  #$02                       ; FECA
    sta  M163_PRGLO                 ; FECC
    rts                             ; FECF

Far_Sub9CFD:
    lda  #$03                       ; FED0
    sta  M163_PRGLO                 ; FED2
    jsr  Far_Sub9CFD                ; FED5
    lda  #$02                       ; FED8
    sta  M163_PRGLO                 ; FEDA
    rts                             ; FEDD

Far_PlaySfx:
    pha                             ; FEDE
    lda  #$03                       ; FEDF
    sta  M163_PRGLO                 ; FEE1
    pla                             ; FEE4
    jsr  Far_PlaySfx                ; FEE5
    lda  #$02                       ; FEE8
    sta  M163_PRGLO                 ; FEEA
    rts                             ; FEED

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
    .byte $68,$20                                                   ; FF06
    inc  helmets+30                 ; FF08
@loop:
    lda  #$00                       ; FF0B
    sta  $0119                      ; FF0D
    sta  $0109                      ; FF10
    sta  $0139                      ; FF13
    sta  $0129                      ; FF16
    lda  #$00                       ; FF19
    sta  zp_cur_bank                ; FF1B
    lda  #$00                       ; FF1D
    sta  M163_PRGLO                 ; FF1F
    jmp  @loop                      ; FF22

ScrOp29_MsgRange:
    lda  $A8                        ; FF25
    cmp  #$BD                       ; FF27
    bne  @skip                      ; FF29
    lda  zp_script_lo               ; FF2B
    cmp  #$18                       ; FF2D
    bne  @skip                      ; FF2F
    lda  #$1E                       ; FF31
    jsr  Far_PlaySong               ; FF33
@skip:
    lda  $A8                        ; FF36
    cmp  #$AF                       ; FF38
    bne  @skip2                     ; FF3A
    lda  zp_script_lo               ; FF3C
    cmp  #$7C                       ; FF3E
    bne  @skip2                     ; FF40
    lda  #$16                       ; FF42
    jsr  Far_PlaySong               ; FF44
@skip2:
    jmp  ScrOp28_MsgOnce_Tail                      ; FF47

    .byte $00,$00,$00,$00,$00,$00                                   ; FF4A
ScrOp12_FadeIn:
    lda  $A8                        ; FF50
    cmp  #$B0                       ; FF52
    bne  @skip                      ; FF54
    lda  zp_script_lo               ; FF56
    cmp  #$1F                       ; FF58
    bne  @skip                      ; FF5A
    lda  #$14                       ; FF5C
    jsr  Far_PlaySong               ; FF5E
@skip:
    jmp  ScrOp11_FadeOut_Tail                      ; FF61

    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00           ; FF64
; bugfix patch only (fix 23)
EdgeFixX_b02:
    .byte $00,$00,$00,$00,$00,$00,$00                               ; FF70
; bugfix patch only (fix 23)
EdgeFixY_b02:
    .res 73, $00                                                    ; FF77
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
    sta  M163_PROT                  ; FFF4 (RAM 040D)
    jmp  ($FFFC)                    ; FFF7 (RAM 0410)

.reloc
.endscope

Vectors:
    .word NMI_b02, BootStub, IRQ_b02                                ; FFFA
