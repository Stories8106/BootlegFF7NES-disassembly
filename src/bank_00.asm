; Bank 00  (file offset $000010)
; first written by tools/make_src.py (code/data split by tools/trace_code.py, data layouts by tools/src_data.py);
; edited by hand since. Address comments are where a line was in the original ROM
.include "ram.inc"
.include "macros.inc"
.export Vectors_B00
.import AnimTileData, Bank05Tables, Bank0EEntry0, BattleEntry, ShopEntry, TitleEntry, MapObjectListsPtr, MapRecordsPtr, UploadMap
.segment "BANK00"

    jmp  Reset                      ; 8000

TryStepLeft:
    jsr  FaceLeft                    ; 8003
    bcc  @done                      ; 8006
    lda  $BB                        ; 8008
    bne  @skip                      ; 800A
    jsr  CanStepLeft                    ; 800C
    bcc  @done                      ; 800F
    jsr  TilePassable               ; 8011
    bcc  @done                      ; 8014
@skip:
    lda  zp_world_map               ; 8016
    bne  @skip2                     ; 8018
    jsr  BlockedByActorLeft                    ; 801A
    bcc  @done                      ; 801D
@skip2:
    jsr  WalkLeftToCenter                    ; 801F
    bcc  @done                      ; 8022
    jsr  ScrollStepLeft                    ; 8024
    bcc  @done                      ; 8027
    jsr  StepLeftInScreen                    ; 8029
@done:
    rts                             ; 802C

StepLeftInScreen:
    jsr  StepVehicleCheck           ; 802D
    ldy  #$04                       ; 8030
    lda  $0300,y                    ; 8032
    cmp  #$10                       ; 8035
    bcc  @done                      ; 8037
    jsr  StopActorAnim              ; 8039
    lda  #$0B                       ; 803C
    sta  $0301                      ; 803E
    ldx  #$00                       ; 8041
@loop:
    lda  $0300,y                    ; 8043
    sec                             ; 8046
    sbc  $3F                        ; 8047
    sta  $0300,y                    ; 8049
    jsr  WalkPoseStep                    ; 804C
    jsr  WaitNMI                    ; 804F
    cpx  $40                        ; 8052
    bne  @loop                      ; 8054
@done:
    rts                             ; 8056

WalkLeftToCenter:
    ldy  #$04                       ; 8057
    lda  $0300,y                    ; 8059
    cmp  #$90                       ; 805C
    bcc  @skip                      ; 805E
    jsr  StepLeftInScreen                    ; 8060
    clc                             ; 8063
    rts                             ; 8064

@skip:
    sec                             ; 8065
    rts                             ; 8066

ScrollStepLeft:
    lda  $0775                      ; 8067
    cmp  #$02                       ; 806A
    bcs  @skip2                     ; 806C
    lda  zp_world_map               ; 806E
    bne  @skip                      ; 8070
    jsr  AtLeftEdge                    ; 8072
    bcs  @skip2                     ; 8075
@skip:
    jsr  Far_SubC8E3                ; 8077
    jsr  StartActorAnim             ; 807A
    jsr  ScrollLeft16                    ; 807D
    jsr  StepVehicleCheck           ; 8080
    clc                             ; 8083
    rts                             ; 8084

@skip2:
    sec                             ; 8085
    rts                             ; 8086

CanStepLeft:
    lda  $BE                        ; 8087
    cmp  #$02                       ; 8089
    bne  @skip                      ; 808B
    clc                             ; 808D
    rts                             ; 808E

@skip:
    lda  $0304                      ; 808F
    clc                             ; 8092
    adc  zp_cam_x_lo                ; 8093
    sta  $07                        ; 8095
    lda  zp_cam_x_hi                ; 8097
    adc  #$00                       ; 8099
    and  #$0F                       ; 809B
    sta  $08                        ; 809D
    lda  zp_world_map               ; 809F
    bne  @skip2                     ; 80A1
    lda  $07                        ; 80A3
    sec                             ; 80A5
    sbc  #$10                       ; 80A6
    lda  $08                        ; 80A8
    sbc  #$00                       ; 80AA
    bcs  @skip2                     ; 80AC
    jmp  @skip6                     ; 80AE

@skip2:
    lda  $07                        ; 80B1
    sec                             ; 80B3
    sbc  #$10                       ; 80B4
    sta  $07                        ; 80B6
    lda  $08                        ; 80B8
    sbc  #$00                       ; 80BA
    and  #$0F                       ; 80BC
    sta  $08                        ; 80BE
    lda  $0306                      ; 80C0
    clc                             ; 80C3
    adc  zp_cam_y_lo                ; 80C4
    sta  $09                        ; 80C6
    lda  zp_cam_y_hi                ; 80C8
    adc  #$00                       ; 80CA
    sta  $0A                        ; 80CC
    jsr  WrapMapY                   ; 80CE
    jsr  Shr4_09                    ; 80D1
    lda  $09                        ; 80D4
    beq  @skip3                     ; 80D6
    tax                             ; 80D8
@loop:
    lda  $02                        ; 80D9
    clc                             ; 80DB
    adc  $0B                        ; 80DC
    sta  $02                        ; 80DE
    lda  $03                        ; 80E0
    adc  #$00                       ; 80E2
    sta  $03                        ; 80E4
    dex                             ; 80E6
    bne  @loop                      ; 80E7
@skip3:
    jsr  Shr4_07                    ; 80E9
    bcc  @skip4                     ; 80EC
    ldy  $07                        ; 80EE
    jsr  ReadCollision              ; 80F0
    and  #$0F                       ; 80F3
    jmp  @skip5                     ; 80F5

@skip4:
    ldy  $07                        ; 80F8
    jsr  ReadCollision              ; 80FA
    lsr  a                          ; 80FD
    lsr  a                          ; 80FE
    lsr  a                          ; 80FF
    lsr  a                          ; 8100
@skip5:
    sta  $0D                        ; 8101
    cmp  #$00                       ; 8103
    bne  @skip7                     ; 8105
@skip6:
    lda  #$00                       ; 8107
    clc                             ; 8109
    rts                             ; 810A

@skip7:
    sec                             ; 810B
    rts                             ; 810C

FaceLeft:
    ldy  #$01                       ; 810D
    lda  $0300,y                    ; 810F
    cmp  #$09                       ; 8112
    bcs  @skip                      ; 8114
    jsr  StopActorAnim              ; 8116
    lda  #$0B                       ; 8119
    sta  $0300,y                    ; 811B
    clc                             ; 811E
    rts                             ; 811F

@skip:
    sec                             ; 8120
    rts                             ; 8121

TryStepDown:
    jsr  FaceDown                    ; 8122
    bcc  @done                      ; 8125
    lda  $BB                        ; 8127
    bne  @skip                      ; 8129
    jsr  CanStepDown                    ; 812B
    bcc  @done                      ; 812E
    jsr  TilePassable               ; 8130
    bcc  @done                      ; 8133
@skip:
    lda  zp_world_map               ; 8135
    bne  @skip2                     ; 8137
    jsr  BlockedByActorDown                    ; 8139
    bcc  @done                      ; 813C
@skip2:
    jsr  WalkDownToCenter                    ; 813E
    bcc  @done                      ; 8141
    jsr  ScrollStepDown                    ; 8143
    bcc  @done                      ; 8146
    jsr  StepDownInScreen                    ; 8148
@done:
    rts                             ; 814B

StepDownInScreen:
    jsr  StepVehicleCheck           ; 814C
    ldy  #$06                       ; 814F
    lda  $0300,y                    ; 8151
    cmp  #$D8                       ; 8154
    bcs  @done                      ; 8156
    jsr  StopActorAnim              ; 8158
    lda  #$05                       ; 815B
    sta  $0301                      ; 815D
    ldx  #$00                       ; 8160
@loop:
    lda  $0300,y                    ; 8162
    clc                             ; 8165
    adc  $3F                        ; 8166
    sta  $0300,y                    ; 8168
    jsr  WalkPoseStep                    ; 816B
    jsr  WaitNMI                    ; 816E
    cpx  $40                        ; 8171
    bne  @loop                      ; 8173
@done:
    rts                             ; 8175

WalkDownToCenter:
    ldy  #$06                       ; 8176
    lda  $0300,y                    ; 8178
    cmp  #$70                       ; 817B
    bcs  @skip                      ; 817D
    jsr  StepDownInScreen                    ; 817F
    clc                             ; 8182
    rts                             ; 8183

@skip:
    sec                             ; 8184
    rts                             ; 8185

ScrollStepDown:
    lda  $0775                      ; 8186
    cmp  #$02                       ; 8189
    bcs  @skip2                     ; 818B
    lda  zp_world_map               ; 818D
    bne  @skip                      ; 818F
    jsr  AtBottomEdge                    ; 8191
    bcs  @skip2                     ; 8194
@skip:
    jsr  Far_SubCD97                ; 8196
    jsr  StartActorAnim             ; 8199
    jsr  ScrollDown16                    ; 819C
    jsr  StepVehicleCheck           ; 819F
    clc                             ; 81A2
    rts                             ; 81A3

@skip2:
    sec                             ; 81A4
    rts                             ; 81A5

CanStepDown:
    lda  $BE                        ; 81A6
    cmp  #$04                       ; 81A8
    bne  @skip                      ; 81AA
    clc                             ; 81AC
    rts                             ; 81AD

@skip:
    lda  $0306                      ; 81AE
    clc                             ; 81B1
    adc  zp_cam_y_lo                ; 81B2
    sta  $09                        ; 81B4
    lda  zp_cam_y_hi                ; 81B6
    adc  #$00                       ; 81B8
    sta  $0A                        ; 81BA
    lda  $09                        ; 81BC
    clc                             ; 81BE
    adc  #$10                       ; 81BF
    sta  $09                        ; 81C1
    lda  $0A                        ; 81C3
    adc  #$00                       ; 81C5
    sta  $0A                        ; 81C7
    jsr  WrapMapY                   ; 81C9
    lda  zp_world_map               ; 81CC
    bne  @skip2                     ; 81CE
    ldx  $01                        ; 81D0
    lda  #$00                       ; 81D2
    sta  $07                        ; 81D4
    sta  $08                        ; 81D6
@loop:
    lda  $07                        ; 81D8
    clc                             ; 81DA
    adc  #$F0                       ; 81DB
    sta  $07                        ; 81DD
    lda  $08                        ; 81DF
    adc  #$00                       ; 81E1
    sta  $08                        ; 81E3
    dex                             ; 81E5
    bne  @loop                      ; 81E6
    lda  $07                        ; 81E8
    sec                             ; 81EA
    sbc  $09                        ; 81EB
    lda  $08                        ; 81ED
    sbc  $0A                        ; 81EF
    bcs  @skip2                     ; 81F1
    jmp  @skip6                     ; 81F3

@skip2:
    jsr  Shr4_09                    ; 81F6
    ldx  $09                        ; 81F9
    beq  @skip3                     ; 81FB
@loop2:
    lda  $02                        ; 81FD
    clc                             ; 81FF
    adc  $0B                        ; 8200
    sta  $02                        ; 8202
    lda  $03                        ; 8204
    adc  #$00                       ; 8206
    sta  $03                        ; 8208
    dex                             ; 820A
    bne  @loop2                     ; 820B
@skip3:
    lda  $0304                      ; 820D
    clc                             ; 8210
    adc  zp_cam_x_lo                ; 8211
    sta  $07                        ; 8213
    lda  zp_cam_x_hi                ; 8215
    adc  #$00                       ; 8217
    and  #$0F                       ; 8219
    sta  $08                        ; 821B
    jsr  Shr4_07                    ; 821D
    bcs  @skip4                     ; 8220
    ldy  $07                        ; 8222
    jsr  ReadCollision              ; 8224
    lsr  a                          ; 8227
    lsr  a                          ; 8228
    lsr  a                          ; 8229
    lsr  a                          ; 822A
    jmp  @skip5                     ; 822B

@skip4:
    ldy  $07                        ; 822E
    jsr  ReadCollision              ; 8230
    and  #$0F                       ; 8233
@skip5:
    sta  $0D                        ; 8235
    cmp  #$00                       ; 8237
    bne  @skip7                     ; 8239
@skip6:
    lda  #$00                       ; 823B
    clc                             ; 823D
    rts                             ; 823E

@skip7:
    sec                             ; 823F
    rts                             ; 8240

FaceDown:
    ldy  #$01                       ; 8241
    lda  $0300,y                    ; 8243
    cmp  #$03                       ; 8246
    bcc  @skip                      ; 8248
    cmp  #$06                       ; 824A
    bcc  @skip2                     ; 824C
@skip:
    jsr  StopActorAnim              ; 824E
    lda  #$05                       ; 8251
    sta  $0300,y                    ; 8253
    clc                             ; 8256
    rts                             ; 8257

@skip2:
    sec                             ; 8258
    rts                             ; 8259

TryStepRight:
    jsr  FaceRight                    ; 825A
    bcc  @done                      ; 825D
    lda  $BB                        ; 825F
    bne  @skip                      ; 8261
    jsr  CanStepRight                    ; 8263
    bcc  @done                      ; 8266
    jsr  TilePassable               ; 8268
    bcc  @done                      ; 826B
@skip:
    lda  zp_world_map               ; 826D
    bne  @skip2                     ; 826F
    jsr  BlockedByActorRight                    ; 8271
    bcc  @done                      ; 8274
@skip2:
    jsr  WalkRightToCenter                    ; 8276
    bcc  @done                      ; 8279
    jsr  ScrollStepRight                    ; 827B
    bcc  @done                      ; 827E
    jsr  StepRightInScreen                    ; 8280
@done:
    rts                             ; 8283

StepRightInScreen:
    jsr  StepVehicleCheck           ; 8284
    ldy  #$04                       ; 8287
    lda  $0300,y                    ; 8289
    cmp  #$F0                       ; 828C
    bcs  @done                      ; 828E
    jsr  StopActorAnim              ; 8290
    lda  #$02                       ; 8293
    sta  $0301                      ; 8295
    ldx  #$00                       ; 8298
@loop:
    lda  $0300,y                    ; 829A
    clc                             ; 829D
    adc  $3F                        ; 829E
    sta  $0300,y                    ; 82A0
    jsr  WalkPoseStep                    ; 82A3
    jsr  WaitNMI                    ; 82A6
    cpx  $40                        ; 82A9
    bne  @loop                      ; 82AB
@done:
    rts                             ; 82AD

WalkRightToCenter:
    ldy  #$04                       ; 82AE
    lda  $0300,y                    ; 82B0
    cmp  #$80                       ; 82B3
    bcs  @skip                      ; 82B5
    jsr  StepRightInScreen                    ; 82B7
    clc                             ; 82BA
    rts                             ; 82BB

@skip:
    sec                             ; 82BC
    rts                             ; 82BD

ScrollStepRight:
    lda  $0775                      ; 82BE
    cmp  #$02                       ; 82C1
    bcs  @skip2                     ; 82C3
    lda  zp_world_map               ; 82C5
    bne  @skip                      ; 82C7
    jsr  AtRightEdge                    ; 82C9
    bcs  @skip2                     ; 82CC
@skip:
    jsr  Far_SubC689                ; 82CE
    jsr  StartActorAnim             ; 82D1
    jsr  ScrollRight16                    ; 82D4
    jsr  StepVehicleCheck           ; 82D7
    clc                             ; 82DA
    rts                             ; 82DB

@skip2:
    sec                             ; 82DC
    rts                             ; 82DD

CanStepRight:
    lda  $BE                        ; 82DE
    cmp  #$01                       ; 82E0
    bne  @skip                      ; 82E2
    clc                             ; 82E4
    rts                             ; 82E5

@skip:
    lda  $0304                      ; 82E6
    clc                             ; 82E9
    adc  zp_cam_x_lo                ; 82EA
    sta  $07                        ; 82EC
    lda  zp_cam_x_hi                ; 82EE
    adc  #$00                       ; 82F0
    and  #$0F                       ; 82F2
    sta  $08                        ; 82F4
    lda  $07                        ; 82F6
    clc                             ; 82F8
    adc  #$10                       ; 82F9
    sta  $07                        ; 82FB
    lda  $08                        ; 82FD
    adc  #$00                       ; 82FF
    and  #$0F                       ; 8301
    sta  $08                        ; 8303
    lda  zp_world_map               ; 8305
    bne  @skip2                     ; 8307
    lda  #$00                       ; 8309
    sec                             ; 830B
    sbc  $07                        ; 830C
    lda  $00                        ; 830E
    sbc  $08                        ; 8310
    bcs  @skip2                     ; 8312
    jmp  @skip6                     ; 8314

@skip2:
    lda  $0306                      ; 8317
    clc                             ; 831A
    adc  zp_cam_y_lo                ; 831B
    sta  $09                        ; 831D
    lda  zp_cam_y_hi                ; 831F
    adc  #$00                       ; 8321
    sta  $0A                        ; 8323
    jsr  WrapMapY                   ; 8325
    jsr  Shr4_09                    ; 8328
    lda  $09                        ; 832B
    beq  @skip3                     ; 832D
    tax                             ; 832F
@loop:
    lda  $02                        ; 8330
    clc                             ; 8332
    adc  $0B                        ; 8333
    sta  $02                        ; 8335
    lda  $03                        ; 8337
    adc  #$00                       ; 8339
    sta  $03                        ; 833B
    dex                             ; 833D
    bne  @loop                      ; 833E
@skip3:
    jsr  Shr4_07                    ; 8340
    bcc  @skip4                     ; 8343
    ldy  $07                        ; 8345
    jsr  ReadCollision              ; 8347
    and  #$0F                       ; 834A
    jmp  @skip5                     ; 834C

@skip4:
    ldy  $07                        ; 834F
    jsr  ReadCollision              ; 8351
    lsr  a                          ; 8354
    lsr  a                          ; 8355
    lsr  a                          ; 8356
    lsr  a                          ; 8357
@skip5:
    sta  $0D                        ; 8358
    cmp  #$00                       ; 835A
    bne  @skip7                     ; 835C
@skip6:
    lda  #$00                       ; 835E
    clc                             ; 8360
    rts                             ; 8361

@skip7:
    sec                             ; 8362
    rts                             ; 8363

; clears $4A and $44
StopActorAnim:
    lda  #$00                       ; 8364
    sta  zp_anim_request            ; 8366
    sta  zp_anim_step               ; 8368
    rts                             ; 836A

FaceRight:
    ldy  #$01                       ; 836B
    lda  $0300,y                    ; 836D
    cmp  #$03                       ; 8370
    bcc  @skip                      ; 8372
    jsr  StopActorAnim              ; 8374
    lda  #$02                       ; 8377
    sta  $0300,y                    ; 8379
    clc                             ; 837C
    rts                             ; 837D

@skip:
    sec                             ; 837E
    rts                             ; 837F

TryStepUp:
    jsr  FaceUp                    ; 8380
    bcc  @done                      ; 8383
    lda  $BB                        ; 8385
    bne  @skip                      ; 8387
    jsr  CanStepUp                    ; 8389
    bcc  @done                      ; 838C
    jsr  TilePassable               ; 838E
    bcc  @done                      ; 8391
@skip:
    lda  zp_world_map               ; 8393
    bne  @skip2                     ; 8395
    jsr  BlockedByActorUp                    ; 8397
    bcc  @done                      ; 839A
@skip2:
    jsr  WalkUpToCenter                    ; 839C
    bcc  @done                      ; 839F
    jsr  ScrollStepUp                    ; 83A1
    bcc  @done                      ; 83A4
    jsr  StepUpInScreen                    ; 83A6
@done:
    rts                             ; 83A9

StepUpInScreen:
    jsr  StepVehicleCheck           ; 83AA
    ldy  #$06                       ; 83AD
    lda  $0300,y                    ; 83AF
    cmp  #$10                       ; 83B2
    bcc  @done                      ; 83B4
    jsr  StopActorAnim              ; 83B6
    lda  #$08                       ; 83B9
    sta  $0301                      ; 83BB
    ldx  #$00                       ; 83BE
@loop:
    lda  $0300,y                    ; 83C0
    sec                             ; 83C3
    sbc  $3F                        ; 83C4
    sta  $0300,y                    ; 83C6
    jsr  WalkPoseStep                    ; 83C9
    jsr  WaitNMI                    ; 83CC
    cpx  $40                        ; 83CF
    bne  @loop                      ; 83D1
@done:
    rts                             ; 83D3

WalkUpToCenter:
    ldy  #$06                       ; 83D4
    lda  $0300,y                    ; 83D6
    cmp  #$80                       ; 83D9
    bcc  @skip                      ; 83DB
    jsr  StepUpInScreen                    ; 83DD
    clc                             ; 83E0
    rts                             ; 83E1

@skip:
    sec                             ; 83E2
    rts                             ; 83E3

ScrollStepUp:
    lda  $0775                      ; 83E4
    cmp  #$02                       ; 83E7
    bcs  @skip2                     ; 83E9
    lda  zp_world_map               ; 83EB
    bne  @skip                      ; 83ED
    jsr  AtTopEdge                    ; 83EF
    bcs  @skip2                     ; 83F2
@skip:
    jsr  Far_SubD13A                ; 83F4
    jsr  StartActorAnim             ; 83F7
    jsr  ScrollUp16                    ; 83FA
    jsr  StepVehicleCheck           ; 83FD
    clc                             ; 8400
    rts                             ; 8401

@skip2:
    sec                             ; 8402
    rts                             ; 8403

CanStepUp:
    lda  $BE                        ; 8404
    cmp  #$08                       ; 8406
    bne  @skip                      ; 8408
    clc                             ; 840A
    rts                             ; 840B

@skip:
    lda  $0306                      ; 840C
    clc                             ; 840F
    adc  zp_cam_y_lo                ; 8410
    sta  $09                        ; 8412
    lda  zp_cam_y_hi                ; 8414
    adc  #$00                       ; 8416
    sta  $0A                        ; 8418
    jsr  WrapMapY                   ; 841A
    lda  zp_world_map               ; 841D
    bne  @skip2                     ; 841F
    lda  $09                        ; 8421
    sec                             ; 8423
    sbc  #$10                       ; 8424
    lda  $0A                        ; 8426
    sbc  #$00                       ; 8428
    bcs  @skip2                     ; 842A
    jmp  @skip7                     ; 842C

@skip2:
    lda  $09                        ; 842F
    sec                             ; 8431
    sbc  #$10                       ; 8432
    sta  $09                        ; 8434
    lda  $0A                        ; 8436
    sbc  #$00                       ; 8438
    sta  $0A                        ; 843A
    bpl  @skip3                     ; 843C
    lda  $09                        ; 843E
    clc                             ; 8440
    adc  #$00                       ; 8441
    sta  $09                        ; 8443
    lda  $0A                        ; 8445
    adc  #$0F                       ; 8447
    sta  $0A                        ; 8449
@skip3:
    jsr  Shr4_09                    ; 844B
    lda  $09                        ; 844E
    beq  @skip4                     ; 8450
    tax                             ; 8452
@loop:
    lda  $02                        ; 8453
    clc                             ; 8455
    adc  $0B                        ; 8456
    sta  $02                        ; 8458
    lda  $03                        ; 845A
    adc  #$00                       ; 845C
    sta  $03                        ; 845E
    dex                             ; 8460
    bne  @loop                      ; 8461
@skip4:
    lda  $0304                      ; 8463
    clc                             ; 8466
    adc  zp_cam_x_lo                ; 8467
    sta  $07                        ; 8469
    lda  zp_cam_x_hi                ; 846B
    adc  #$00                       ; 846D
    and  #$0F                       ; 846F
    sta  $08                        ; 8471
    jsr  Shr4_07                    ; 8473
    bcs  @skip5                     ; 8476
    ldy  $07                        ; 8478
    jsr  ReadCollision              ; 847A
    lsr  a                          ; 847D
    lsr  a                          ; 847E
    lsr  a                          ; 847F
    lsr  a                          ; 8480
    jmp  @skip6                     ; 8481

@skip5:
    ldy  $07                        ; 8484
    jsr  ReadCollision              ; 8486
    and  #$0F                       ; 8489
@skip6:
    sta  $0D                        ; 848B
    cmp  #$00                       ; 848D
    bne  @skip8                     ; 848F
@skip7:
    lda  #$00                       ; 8491
    clc                             ; 8493
    rts                             ; 8494

@skip8:
    sec                             ; 8495
    rts                             ; 8496

FaceUp:
    ldy  #$01                       ; 8497
    lda  $0300,y                    ; 8499
    cmp  #$06                       ; 849C
    bcc  @skip                      ; 849E
    cmp  #$09                       ; 84A0
    bcc  @skip2                     ; 84A2
@skip:
    jsr  StopActorAnim              ; 84A4
    lda  #$08                       ; 84A7
    sta  $0300,y                    ; 84A9
    clc                             ; 84AC
    rts                             ; 84AD

@skip2:
    sec                             ; 84AE
    rts                             ; 84AF

; screen $17 -> camera x/y
CameraFromScreen:
    ldx  #$00                       ; 84B0
    lda  zp_map_screen              ; 84B2
@loop:
    cmp  $00                        ; 84B4
    bcc  @skip                      ; 84B6
    sec                             ; 84B8
    sbc  $00                        ; 84B9
    inx                             ; 84BB
    jmp  @loop                      ; 84BC

@skip:
    sta  zp_cam_x_hi                ; 84BF
    lda  #$00                       ; 84C1
    sta  zp_cam_x_lo                ; 84C3
    lda  #$00                       ; 84C5
    sta  $06                        ; 84C7
    sta  $07                        ; 84C9
    txa                             ; 84CB
    beq  @skip2                     ; 84CC
@loop2:
    lda  $06                        ; 84CE
    clc                             ; 84D0
    adc  #$F0                       ; 84D1
    sta  $06                        ; 84D3
    lda  $07                        ; 84D5
    adc  #$00                       ; 84D7
    sta  $07                        ; 84D9
    dex                             ; 84DB
    bne  @loop2                     ; 84DC
@skip2:
    lda  $06                        ; 84DE
    sta  zp_cam_y_lo                ; 84E0
    lda  $07                        ; 84E2
    sta  zp_cam_y_hi                ; 84E4
    lda  zp_cam_x_lo                ; 84E6
    clc                             ; 84E8
    adc  $1D                        ; 84E9
    sta  zp_cam_x_lo                ; 84EB
    lda  zp_cam_x_hi                ; 84ED
    adc  #$00                       ; 84EF
    sta  zp_cam_x_hi                ; 84F1
    lda  zp_cam_y_lo                ; 84F3
    clc                             ; 84F5
    adc  $1E                        ; 84F6
    sta  zp_cam_y_lo                ; 84F8
    lda  zp_cam_y_hi                ; 84FA
    adc  #$00                       ; 84FC
    sta  zp_cam_y_hi                ; 84FE
    rts                             ; 8500

AtRightEdge:
    lda  $00                        ; 8501
    cmp  #$02                       ; 8503
    bcc  @skip                      ; 8505
    lda  zp_cam_x_lo                ; 8507
    bne  @skip2                     ; 8509
    lda  zp_cam_x_hi                ; 850B
    clc                             ; 850D
    adc  #$01                       ; 850E
    cmp  $00                        ; 8510
    bne  @skip2                     ; 8512
@skip:
    sec                             ; 8514
    rts                             ; 8515

@skip2:
    clc                             ; 8516
    rts                             ; 8517

AtLeftEdge:
    lda  zp_cam_x_lo                ; 8518
    bne  @skip                      ; 851A
    lda  zp_cam_x_hi                ; 851C
    bne  @skip                      ; 851E
    sec                             ; 8520
    rts                             ; 8521

@skip:
    clc                             ; 8522
    rts                             ; 8523

AtTopEdge:
    lda  zp_cam_y_lo                ; 8524
    bne  @skip                      ; 8526
    lda  zp_cam_y_hi                ; 8528
    bne  @skip                      ; 852A
    sec                             ; 852C
    rts                             ; 852D

@skip:
    clc                             ; 852E
    rts                             ; 852F

AtBottomEdge:
    lda  #$00                       ; 8530
    sta  $06                        ; 8532
    sta  $07                        ; 8534
    lda  $01                        ; 8536
    cmp  #$02                       ; 8538
    bcc  @skip                      ; 853A
    tax                             ; 853C
    dex                             ; 853D
@loop:
    lda  $06                        ; 853E
    clc                             ; 8540
    adc  #$F0                       ; 8541
    sta  $06                        ; 8543
    lda  $07                        ; 8545
    adc  #$00                       ; 8547
    sta  $07                        ; 8549
    dex                             ; 854B
    bne  @loop                      ; 854C
    lda  zp_cam_y_lo                ; 854E
    cmp  $06                        ; 8550
    bne  @skip2                     ; 8552
    lda  zp_cam_y_hi                ; 8554
    cmp  $07                        ; 8556
    bne  @skip2                     ; 8558
@skip:
    sec                             ; 855A
    rts                             ; 855B

@skip2:
    clc                             ; 855C
    rts                             ; 855D

; $4A = FF: 03:8364 starts a 16-frame actor animation step (checked in emu)
StartActorAnim:
    lda  #$FF                       ; 855E
    sta  zp_anim_request            ; 8560
    rts                             ; 8562

; camera x +2 (wraps at 4096), $7B = FF, redraw (03:814A)
ScrollRight2:
    lda  zp_cam_x_lo                ; 8563
    clc                             ; 8565
    adc  #$02                       ; 8566
    sta  zp_cam_x_lo                ; 8568
    lda  zp_cam_x_hi                ; 856A
    adc  #$00                       ; 856C
    and  #$0F                       ; 856E
    sta  zp_cam_x_hi                ; 8570
    lda  #$FF                       ; 8572
    sta  $7B                        ; 8574
    jsr  Far_Sub814A                ; 8576
    rts                             ; 8579

ScrollRight16:
    lda  #$FF                       ; 857A
    sta  $1F                        ; 857C
    lda  zp_scroll_x                ; 857E
    clc                             ; 8580
    adc  #$02                       ; 8581
    sta  zp_scroll_x                ; 8583
    jsr  ScrollRight2               ; 8585
    jsr  WaitNMI                    ; 8588
    lda  zp_scroll_x                ; 858B
    clc                             ; 858D
    adc  #$02                       ; 858E
    sta  zp_scroll_x                ; 8590
    jsr  ScrollRight2               ; 8592
    jsr  WaitNMI                    ; 8595
    lda  zp_scroll_x                ; 8598
    clc                             ; 859A
    adc  #$02                       ; 859B
    sta  zp_scroll_x                ; 859D
    jsr  ScrollRight2               ; 859F
    jsr  WaitNMI                    ; 85A2
    lda  zp_scroll_x                ; 85A5
    clc                             ; 85A7
    adc  #$02                       ; 85A8
    sta  zp_scroll_x                ; 85AA
    jsr  ScrollRight2               ; 85AC
    jsr  WaitNMI                    ; 85AF
    lda  zp_scroll_x                ; 85B2
    clc                             ; 85B4
    adc  #$02                       ; 85B5
    sta  zp_scroll_x                ; 85B7
    jsr  ScrollRight2               ; 85B9
    jsr  WaitNMI                    ; 85BC
    lda  zp_scroll_x                ; 85BF
    clc                             ; 85C1
    adc  #$02                       ; 85C2
    sta  zp_scroll_x                ; 85C4
    jsr  ScrollRight2               ; 85C6
    jsr  WaitNMI                    ; 85C9
    lda  zp_scroll_x                ; 85CC
    clc                             ; 85CE
    adc  #$02                       ; 85CF
    sta  zp_scroll_x                ; 85D1
    jsr  ScrollRight2               ; 85D3
    jsr  WaitNMI                    ; 85D6
    jsr  ScrollRight2               ; 85D9
    lda  zp_scroll_x                ; 85DC
    clc                             ; 85DE
    adc  #$02                       ; 85DF
    sta  zp_scroll_x                ; 85E1
    bne  @skip                      ; 85E3
    lda  zp_ppuctrl                 ; 85E5
    eor  #$01                       ; 85E7
    sta  zp_ppuctrl                 ; 85E9
    jsr  ScreenIndexRight                    ; 85EB
@skip:
    lda  #$00                       ; 85EE
    sta  $1F                        ; 85F0
    rts                             ; 85F2

; camera x -2
ScrollLeft2:
    lda  zp_cam_x_lo                ; 85F3
    sec                             ; 85F5
    sbc  #$02                       ; 85F6
    sta  zp_cam_x_lo                ; 85F8
    lda  zp_cam_x_hi                ; 85FA
    sbc  #$00                       ; 85FC
    and  #$0F                       ; 85FE
    sta  zp_cam_x_hi                ; 8600
    lda  #$FF                       ; 8602
    sta  $7B                        ; 8604
    jsr  Far_Sub814A                ; 8606
    rts                             ; 8609

ScrollLeft16:
    lda  #$FF                       ; 860A
    sta  $1F                        ; 860C
    lda  zp_scroll_x                ; 860E
    bne  @skip                      ; 8610
    jsr  ScreenIndexLeft                    ; 8612
    lda  zp_ppuctrl                 ; 8615
    eor  #$01                       ; 8617
    sta  zp_ppuctrl                 ; 8619
@skip:
    lda  zp_scroll_x                ; 861B
    sec                             ; 861D
    sbc  #$02                       ; 861E
    sta  zp_scroll_x                ; 8620
    jsr  ScrollLeft2                ; 8622
    jsr  WaitNMI                    ; 8625
    lda  zp_scroll_x                ; 8628
    sec                             ; 862A
    sbc  #$02                       ; 862B
    sta  zp_scroll_x                ; 862D
    jsr  ScrollLeft2                ; 862F
    jsr  WaitNMI                    ; 8632
    lda  zp_scroll_x                ; 8635
    sec                             ; 8637
    sbc  #$02                       ; 8638
    sta  zp_scroll_x                ; 863A
    jsr  ScrollLeft2                ; 863C
    jsr  WaitNMI                    ; 863F
    lda  zp_scroll_x                ; 8642
    sec                             ; 8644
    sbc  #$02                       ; 8645
    sta  zp_scroll_x                ; 8647
    jsr  ScrollLeft2                ; 8649
    jsr  WaitNMI                    ; 864C
    lda  zp_scroll_x                ; 864F
    sec                             ; 8651
    sbc  #$02                       ; 8652
    sta  zp_scroll_x                ; 8654
    jsr  ScrollLeft2                ; 8656
    jsr  WaitNMI                    ; 8659
    lda  zp_scroll_x                ; 865C
    sec                             ; 865E
    sbc  #$02                       ; 865F
    sta  zp_scroll_x                ; 8661
    jsr  ScrollLeft2                ; 8663
    jsr  WaitNMI                    ; 8666
    lda  zp_scroll_x                ; 8669
    sec                             ; 866B
    sbc  #$02                       ; 866C
    sta  zp_scroll_x                ; 866E
    jsr  ScrollLeft2                ; 8670
    jsr  WaitNMI                    ; 8673
    lda  zp_scroll_x                ; 8676
    sec                             ; 8678
    sbc  #$02                       ; 8679
    sta  zp_scroll_x                ; 867B
    jsr  ScrollLeft2                ; 867D
    lda  #$00                       ; 8680
    sta  $1F                        ; 8682
    rts                             ; 8684

; camera y +2 (wraps at 3840)
ScrollDown2:
    lda  zp_cam_y_lo                ; 8685
    clc                             ; 8687
    adc  #$02                       ; 8688
    sta  zp_cam_y_lo                ; 868A
    lda  zp_cam_y_hi                ; 868C
    adc  #$00                       ; 868E
    sta  zp_cam_y_hi                ; 8690
    lda  zp_cam_y_lo                ; 8692
    sec                             ; 8694
    sbc  #$00                       ; 8695
    lda  zp_cam_y_hi                ; 8697
    sbc  #$0F                       ; 8699
    bcc  @skip                      ; 869B
    lda  zp_cam_y_lo                ; 869D
    sec                             ; 869F
    sbc  #$00                       ; 86A0
    sta  zp_cam_y_lo                ; 86A2
    lda  zp_cam_y_hi                ; 86A4
    sbc  #$0F                       ; 86A6
    sta  zp_cam_y_hi                ; 86A8
@skip:
    lda  #$FF                       ; 86AA
    sta  $7B                        ; 86AC
    jsr  Far_Sub814A                ; 86AE
    rts                             ; 86B1

ScrollDown16:
    lda  #$FF                       ; 86B2
    sta  $1F                        ; 86B4
    lda  zp_scroll_y                ; 86B6
    clc                             ; 86B8
    adc  #$02                       ; 86B9
    sta  zp_scroll_y                ; 86BB
    jsr  ScrollDown2                ; 86BD
    jsr  WaitNMI                    ; 86C0
    lda  zp_scroll_y                ; 86C3
    clc                             ; 86C5
    adc  #$02                       ; 86C6
    sta  zp_scroll_y                ; 86C8
    jsr  ScrollDown2                ; 86CA
    jsr  WaitNMI                    ; 86CD
    lda  zp_scroll_y                ; 86D0
    clc                             ; 86D2
    adc  #$02                       ; 86D3
    sta  zp_scroll_y                ; 86D5
    jsr  ScrollDown2                ; 86D7
    jsr  WaitNMI                    ; 86DA
    lda  zp_scroll_y                ; 86DD
    clc                             ; 86DF
    adc  #$02                       ; 86E0
    sta  zp_scroll_y                ; 86E2
    jsr  ScrollDown2                ; 86E4
    jsr  WaitNMI                    ; 86E7
    lda  zp_scroll_y                ; 86EA
    clc                             ; 86EC
    adc  #$02                       ; 86ED
    sta  zp_scroll_y                ; 86EF
    jsr  ScrollDown2                ; 86F1
    jsr  WaitNMI                    ; 86F4
    lda  zp_scroll_y                ; 86F7
    clc                             ; 86F9
    adc  #$02                       ; 86FA
    sta  zp_scroll_y                ; 86FC
    jsr  ScrollDown2                ; 86FE
    jsr  WaitNMI                    ; 8701
    lda  zp_scroll_y                ; 8704
    clc                             ; 8706
    adc  #$02                       ; 8707
    sta  zp_scroll_y                ; 8709
    jsr  ScrollDown2                ; 870B
    jsr  WaitNMI                    ; 870E
    jsr  ScrollDown2                ; 8711
    lda  zp_scroll_y                ; 8714
    clc                             ; 8716
    adc  #$02                       ; 8717
    sta  zp_scroll_y                ; 8719
    cmp  #$F0                       ; 871B
    bne  @skip                      ; 871D
    jsr  ScreenIndexDown                    ; 871F
    lda  #$00                       ; 8722
    sta  zp_scroll_y                ; 8724
@skip:
    lda  #$FF                       ; 8726
    sta  zp_vram_queue_on           ; 8728
    lda  #$00                       ; 872A
    sta  $1F                        ; 872C
    rts                             ; 872E

; camera y -2
ScrollUp2:
    lda  zp_cam_y_lo                ; 872F
    sec                             ; 8731
    sbc  #$02                       ; 8732
    sta  zp_cam_y_lo                ; 8734
    lda  zp_cam_y_hi                ; 8736
    sbc  #$00                       ; 8738
    sta  zp_cam_y_hi                ; 873A
    bpl  @skip                      ; 873C
    lda  zp_cam_y_lo                ; 873E
    clc                             ; 8740
    adc  #$00                       ; 8741
    sta  zp_cam_y_lo                ; 8743
    lda  zp_cam_y_hi                ; 8745
    adc  #$0F                       ; 8747
    sta  zp_cam_y_hi                ; 8749
@skip:
    lda  #$FF                       ; 874B
    sta  $7B                        ; 874D
    jsr  Far_Sub814A                ; 874F
    rts                             ; 8752

ScrollUp16:
    lda  #$FF                       ; 8753
    sta  $1F                        ; 8755
    lda  zp_scroll_y                ; 8757
    bne  @skip                      ; 8759
    lda  #$F0                       ; 875B
@skip:
    sec                             ; 875D
    sbc  #$02                       ; 875E
    sta  zp_scroll_y                ; 8760
    jsr  ScrollUp2                  ; 8762
    jsr  WaitNMI                    ; 8765
    lda  zp_scroll_y                ; 8768
    sec                             ; 876A
    sbc  #$02                       ; 876B
    sta  zp_scroll_y                ; 876D
    jsr  ScrollUp2                  ; 876F
    jsr  WaitNMI                    ; 8772
    lda  zp_scroll_y                ; 8775
    sec                             ; 8777
    sbc  #$02                       ; 8778
    sta  zp_scroll_y                ; 877A
    jsr  ScrollUp2                  ; 877C
    jsr  WaitNMI                    ; 877F
    lda  zp_scroll_y                ; 8782
    sec                             ; 8784
    sbc  #$02                       ; 8785
    sta  zp_scroll_y                ; 8787
    jsr  ScrollUp2                  ; 8789
    jsr  WaitNMI                    ; 878C
    lda  zp_scroll_y                ; 878F
    sec                             ; 8791
    sbc  #$02                       ; 8792
    sta  zp_scroll_y                ; 8794
    jsr  ScrollUp2                  ; 8796
    jsr  WaitNMI                    ; 8799
    lda  zp_scroll_y                ; 879C
    sec                             ; 879E
    sbc  #$02                       ; 879F
    sta  zp_scroll_y                ; 87A1
    jsr  ScrollUp2                  ; 87A3
    jsr  WaitNMI                    ; 87A6
    lda  zp_scroll_y                ; 87A9
    sec                             ; 87AB
    sbc  #$02                       ; 87AC
    sta  zp_scroll_y                ; 87AE
    jsr  ScrollUp2                  ; 87B0
    jsr  WaitNMI                    ; 87B3
    lda  zp_scroll_y                ; 87B6
    sec                             ; 87B8
    sbc  #$02                       ; 87B9
    sta  zp_scroll_y                ; 87BB
    jsr  ScrollUp2                  ; 87BD
    lda  #$FF                       ; 87C0
    sta  zp_vram_queue_on           ; 87C2
    lda  #$00                       ; 87C4
    sta  $1F                        ; 87C6
    rts                             ; 87C8

; riding the chocobo (6022 = 1) skips the step countdown
StepVehicleCheck:
    lda  vehicle                    ; 87C9
    cmp  #$01                       ; 87CC
    beq  StepCountdown_Done                      ; 87CE
; DEC 602C after each step (also in towns)
StepCountdown:
    dec  encounter_steps            ; 87D0
StepCountdown_Done:
    rts                             ; 87D3

; table 87EF[5*kind+mode]
TilePassable:
    sta  $5C                        ; 87D4
    asl  a                          ; 87D6
    asl  a                          ; 87D7
    adc  $5C                        ; 87D8
    adc  vehicle                    ; 87DA
    tax                             ; 87DD
    lda  PassableTable,x            ; 87DE
    beq  @skip                      ; 87E1
    ldx  $5C                        ; 87E3
    lda  KindBehindBg,x                    ; 87E5
    sta  $0303                      ; 87E8
    sec                             ; 87EB
    rts                             ; 87EC

@skip:
    clc                             ; 87ED
    rts                             ; 87EE

; [5*kind + vehicle]: nonzero = the player may stand on that collision kind (0-6) with that travel mode (vehicle 0-4)
PassableTable:
    .byte $00,$00,$00,$00,$00                                   ; 87EF kind 0
    .byte $01,$01,$00,$01,$00                                   ; 87F4 kind 1
    .byte $01,$01,$00,$01,$00                                   ; 87F9 kind 2
    .byte $01,$01,$00,$00,$00                                   ; 87FE kind 3
    .byte $00,$00,$01,$00,$01                                   ; 8803 kind 4
    .byte $00,$00,$01,$01,$01                                   ; 8808 kind 5
    .byte $01,$01,$00,$01,$00                                   ; 880D kind 6
; by collision kind 0-6: actor byte 3 when standing there (ActorBgPriority: 1 = lower half behind the background, 2 = whole sprite behind)
KindBehindBg:
    .byte $00,$00,$01,$02,$00,$00,$00                               ; 8812
; $D5 set (world map): bank 3F via the 0130 stub, else FarRead_02; -> $5C
ReadCollision:
    lda  zp_world_map               ; 8819
    beq  @skip                      ; 881B
    lda  #$3F                       ; 881D
    sta  $0131                      ; 881F
    lda  #$00                       ; 8822
    sta  $0139                      ; 8824
    jsr  $0130                      ; 8827
    sta  $5C                        ; 882A
    rts                             ; 882C

@skip:
    jsr  FarRead_02                 ; 882D
    sta  $5C                        ; 8830
    rts                             ; 8832

; $09/$0A >= 0F00: subtract 0F00
WrapMapY:
    lda  $09                        ; 8833
    sec                             ; 8835
    sbc  #$00                       ; 8836
    lda  $0A                        ; 8838
    sbc  #$0F                       ; 883A
    bcc  @done                      ; 883C
    lda  $09                        ; 883E
    sec                             ; 8840
    sbc  #$00                       ; 8841
    sta  $09                        ; 8843
    lda  $0A                        ; 8845
    sbc  #$0F                       ; 8847
    sta  $0A                        ; 8849
@done:
    rts                             ; 884B

ScreenIndexLeft:
    lda  zp_world_map               ; 884C
    bne  @skip                      ; 884E
    dec  zp_map_screen              ; 8850
    rts                             ; 8852

@skip:
    lda  zp_map_screen              ; 8853
    sec                             ; 8855
    sbc  #$01                       ; 8856
    and  #$0F                       ; 8858
    sta  $06                        ; 885A
    lda  zp_map_screen              ; 885C
    and  #$F0                       ; 885E
    ora  $06                        ; 8860
    sta  zp_map_screen              ; 8862
    rts                             ; 8864

ScreenIndexDown:
    lda  zp_world_map               ; 8865
    bne  @skip                      ; 8867
    lda  zp_map_screen              ; 8869
    clc                             ; 886B
    adc  $00                        ; 886C
    sta  zp_map_screen              ; 886E
    rts                             ; 8870

@skip:
    lda  zp_map_screen              ; 8871
    clc                             ; 8873
    adc  $00                        ; 8874
    and  #$F0                       ; 8876
    sta  $06                        ; 8878
    lda  zp_map_screen              ; 887A
    and  #$0F                       ; 887C
    ora  $06                        ; 887E
    sta  zp_map_screen              ; 8880
    rts                             ; 8882

ScreenIndexRight:
    lda  zp_world_map               ; 8883
    bne  @skip                      ; 8885
    inc  zp_map_screen              ; 8887
    rts                             ; 8889

@skip:
    lda  zp_map_screen              ; 888A
    clc                             ; 888C
    adc  #$01                       ; 888D
    and  #$0F                       ; 888F
    sta  $06                        ; 8891
    lda  zp_map_screen              ; 8893
    and  #$F0                       ; 8895
    ora  $06                        ; 8897
    sta  zp_map_screen              ; 8899
    rts                             ; 889B

; A=id
RunScript:
    cmp  #$80                       ; 889C
    bcs  @skip                      ; 889E
    asl  a                          ; 88A0
    tay                             ; 88A1
    lda  ScriptTableA,y             ; 88A2
    sta  zp_script_lo               ; 88A5
    iny                             ; 88A7
    lda  ScriptTableA,y             ; 88A8
    sta  $A8                        ; 88AB
    lda  #$00                       ; 88AD
    jmp  ScriptAdvance              ; 88AF

@skip:
    sec                             ; 88B2
    sbc  #$80                       ; 88B3
    asl  a                          ; 88B5
    tay                             ; 88B6
    lda  ScriptTableB,y             ; 88B7
    sta  zp_script_lo               ; 88BA
    iny                             ; 88BC
    lda  ScriptTableB,y             ; 88BD
    sta  $A8                        ; 88C0
    lda  #$00                       ; 88C2
    jmp  ScriptAdvance              ; 88C4

; A=id
RunEvent:
    asl  a                          ; 88C7
    tay                             ; 88C8
    lda  EventTable,y               ; 88C9
    sta  zp_script_lo               ; 88CC
    iny                             ; 88CE
    lda  EventTable,y               ; 88CF
    sta  $A8                        ; 88D2
    lda  #$00                       ; 88D4
    jmp  ScriptAdvance              ; 88D6

; A=length
ScriptAdvance:
    clc                             ; 88D9
    adc  zp_script_lo               ; 88DA
    sta  zp_script_lo               ; 88DC
    lda  $A8                        ; 88DE
    adc  #$00                       ; 88E0
    sta  $A8                        ; 88E2
    ldy  #$00                       ; 88E4
    lda  (zp_script_lo),y           ; 88E6
    cmp  #$FF                       ; 88E8
    bne  ScrOp00_Tail                      ; 88EA
ScrOp00:
    rts                             ; 88EC

ScrOp00_Loop:
    lda  zp_script_lo               ; 88ED
    pha                             ; 88EF
    lda  $A8                        ; 88F0
    pha                             ; 88F2
    ldy  #$01                       ; 88F3
    lda  (zp_script_lo),y           ; 88F5
    jsr  RunScript                  ; 88F7
    pla                             ; 88FA
    sta  $A8                        ; 88FB
    pla                             ; 88FD
    sta  zp_script_lo               ; 88FE
    lda  #$02                       ; 8900
    jmp  ScriptAdvance              ; 8902

ScrOp00_Tail:
    cmp  #$FE                       ; 8905
    beq  ScrOp00_Loop                      ; 8907
    asl  a                          ; 8909
    tax                             ; 890A
    lda  ScriptOpTable,x            ; 890B
    sta  $02                        ; 890E
    inx                             ; 8910
    lda  ScriptOpTable,x            ; 8911
    sta  $03                        ; 8914
    jmp  ($02)                      ; 8916

; 64 handlers
ScriptOpTable:
    .word ScrOp00, ScrOp01_PosTrigger, ScrOp02_RequireSet, ScrOp03_RequireClear; 8919
    .word ScrOp04_MsgList, ScrOp05_TakeDoor, ScrOp06_SetFlag, ScrOp07_ClearFlag; 8921
    .word ScrOp08, ScrOp09_PlaceActor, ScrOp0A_HideActors, ScrOp0B_Wait; 8929
    .word ScrOp0C_Move, ScrOp0D_RequireAButton, ScrOp0E, ScrOp0F    ; 8931
    .word ScrOp10_RequireFacing, ScrOp11_FadeOut, ScrOp12_FadeIn, ScrOp13_Battle; 8939
    .word ScrOp14_WalkAsPlayer, ScrOp15, ScrOp16, ScrOp17                        ; 8941
    .word ScrOp18, ScrOp19, ScrOp1A_YesnoContinue, ScrOp1B_GiveKeyItem; 8949
    .word ScrOp1C_PartyAdd, ScrOp1D, ScrOp1E_UseKeyItemHere, ScrOp1F_PartyRemove; 8951
    .word ScrOp20, ScrOp21_GiveGil, ScrOp22, ScrOp23_YesnoGoto      ; 8959
    .word ScrOp24_TakeGil, ScrOp25_RequireItem, ScrOp26, ScrOp27_WalkToCell    ; 8961
    .word ScrOp28_MsgOnce, ScrOp29_MsgRange, ScrOp2A, ScrOp2B       ; 8969
    .word ScrOp2C_RequireCounter, ScrOp2D_IncCounter, ScrOp2E_DecCounter, ScrOp2F; 8971
    .word ScrOp30, ScrOp31, ScrOp32, ScrOp33_IfClearRun             ; 8979
    .word ScrOp34, ScrOp35, ScrOp35, ScrOp37_SetVehicle             ; 8981
    .word ScrOp38_RequireVehicle, ScrOp39_ParkVehicle, ScrOp3A, ScrOp3B_Reset; 8989
    .word ScrOp3C, ScrOp3D, ScrOp3E, ScrOp3F                        ; 8991
; script op 01: facing, x16, y16 (hi first, FF any), extra cells
ScrOp01_PosTrigger:
    ldy  #$01                       ; 8999
    lda  (zp_script_lo),y           ; 899B
    sta  zp_num_hi                  ; 899D
    and  #$0F                       ; 899F
    sta  $A2                        ; 89A1
    iny                             ; 89A3
    lda  (zp_script_lo),y           ; 89A4
    sta  $9F                        ; 89A6
    iny                             ; 89A8
    lda  (zp_script_lo),y           ; 89A9
    sta  $9E                        ; 89AB
    iny                             ; 89AD
    lda  (zp_script_lo),y           ; 89AE
    sta  $A1                        ; 89B0
    iny                             ; 89B2
    lda  (zp_script_lo),y           ; 89B3
    sta  $A0                        ; 89B5
    iny                             ; 89B7
    lda  (zp_script_lo),y           ; 89B8
    sta  zp_num_lo                  ; 89BA
    lda  $A2                        ; 89BC
    cmp  #$0F                       ; 89BE
    beq  @skip                      ; 89C0
    ldy  $0301                      ; 89C2
    lda  FacingFromPose,y           ; 89C5
    cmp  $A2                        ; 89C8
    bne  @skip4                     ; 89CA
@skip:
    lda  $9F                        ; 89CC
    cmp  #$FF                       ; 89CE
    beq  @skip2                     ; 89D0
    lda  zp_num_lo                  ; 89D2
    lsr  a                          ; 89D4
    lsr  a                          ; 89D5
    lsr  a                          ; 89D6
    lsr  a                          ; 89D7
    sta  $9C                        ; 89D8
@loop:
    jsr  PlayerXIs9E                ; 89DA
    bcs  @skip2                     ; 89DD
    lda  $9C                        ; 89DF
    beq  @skip4                     ; 89E1
    lda  $9E                        ; 89E3
    clc                             ; 89E5
    adc  #$10                       ; 89E6
    sta  $9E                        ; 89E8
    lda  $9F                        ; 89EA
    adc  #$00                       ; 89EC
    sta  $9F                        ; 89EE
    dec  $9C                        ; 89F0
    jmp  @loop                      ; 89F2

@skip2:
    lda  $A1                        ; 89F5
    cmp  #$FF                       ; 89F7
    beq  @skip3                     ; 89F9
    lda  zp_num_lo                  ; 89FB
    and  #$0F                       ; 89FD
    sta  $9C                        ; 89FF
@loop2:
    jsr  PlayerYIsA0                ; 8A01
    bcs  @skip3                     ; 8A04
    lda  $9C                        ; 8A06
    beq  @skip4                     ; 8A08
    lda  $A0                        ; 8A0A
    clc                             ; 8A0C
    adc  #$10                       ; 8A0D
    sta  $A0                        ; 8A0F
    lda  $A1                        ; 8A11
    adc  #$00                       ; 8A13
    sta  $A1                        ; 8A15
    dec  $9C                        ; 8A17
    jmp  @loop2                     ; 8A19

@skip3:
    jsr  StopActorAnim              ; 8A1C
    jsr  WaitNMI                    ; 8A1F
    jsr  PlayerFacing               ; 8A22
    lda  #$07                       ; 8A25
    jmp  ScriptAdvance              ; 8A27

@skip4:
    lda  zp_num_hi                  ; 8A2A
    and  #$F0                       ; 8A2C
    beq  @done                      ; 8A2E
    lda  #$00                       ; 8A30
    sta  $BE                        ; 8A32
@done:
    rts                             ; 8A34

ScrOp02_RequireSet:
    ldy  #$01                       ; 8A35
    lda  (zp_script_lo),y           ; 8A37
    jsr  TestFlag                   ; 8A39
    bcc  @done                      ; 8A3C
    lda  #$02                       ; 8A3E
    jmp  ScriptAdvance              ; 8A40

@done:
    rts                             ; 8A43

ScrOp03_RequireClear:
    ldy  #$01                       ; 8A44
    lda  (zp_script_lo),y           ; 8A46
    jsr  TestFlag                   ; 8A48
    bcs  @done                      ; 8A4B
    lda  #$02                       ; 8A4D
    jmp  ScriptAdvance              ; 8A4F

@done:
    rts                             ; 8A52

ScrOp03_RequireClear_Tail:
    ldy  #$01                       ; 8A53
    lda  (zp_script_lo),y           ; 8A55
    sta  zp_dialogue_set            ; 8A57
    iny                             ; 8A59
@loop:
    lda  (zp_script_lo),y           ; 8A5A
    cmp  #$FF                       ; 8A5C
    beq  @skip                      ; 8A5E
    sta  $8D                        ; 8A60
    tya                             ; 8A62
    pha                             ; 8A63
    jsr  StopActorAnim              ; 8A64
    jsr  WaitNMI                    ; 8A67
    jsr  PlayerFacing               ; 8A6A
    lda  $8D                        ; 8A6D
    jsr  FarDrawMessage             ; 8A6F
    pla                             ; 8A72
    tay                             ; 8A73
    iny                             ; 8A74
    jmp  @loop                      ; 8A75

@skip:
    iny                             ; 8A78
    tya                             ; 8A79
    jmp  ScriptAdvance              ; 8A7A

ScrOp05_TakeDoor:
    ldy  #$01                       ; 8A7D
    lda  (zp_script_lo),y           ; 8A7F
    jsr  TakeDoorRecord                    ; 8A81
    lda  #$01                       ; 8A84
    jmp  ScriptAdvance              ; 8A86

ScrOp06_SetFlag:
    ldy  #$01                       ; 8A89
    lda  (zp_script_lo),y           ; 8A8B
    jsr  SetFlag                    ; 8A8D
    lda  #$02                       ; 8A90
    jmp  ScriptAdvance              ; 8A92

ScrOp07_ClearFlag:
    ldy  #$01                       ; 8A95
    lda  (zp_script_lo),y           ; 8A97
    jsr  ClearFlag                  ; 8A99
    lda  #$02                       ; 8A9C
    jmp  ScriptAdvance              ; 8A9E

ScrOp08:
    jsr  StopActorAnim              ; 8AA1
    jsr  WaitNMI                    ; 8AA4
    ldy  #$01                       ; 8AA7
    lda  (zp_script_lo),y           ; 8AA9
    sta  $8D                        ; 8AAB
    iny                             ; 8AAD
    lda  (zp_script_lo),y           ; 8AAE
    sta  zp_num_lo                  ; 8AB0
    iny                             ; 8AB2
    lda  (zp_script_lo),y           ; 8AB3
    sta  zp_num_mid                 ; 8AB5
    lda  zp_num_lo                  ; 8AB7
    cmp  #$80                       ; 8AB9
    beq  @skip                      ; 8ABB
    cmp  #$40                       ; 8ABD
    beq  @skip2                     ; 8ABF
    cmp  #$20                       ; 8AC1
    beq  @skip3                     ; 8AC3
    cmp  #$10                       ; 8AC5
    beq  @skip4                     ; 8AC7
    rts                             ; 8AC9

@skip:
    lda  $8D                        ; 8ACA
    jsr  ActorFaceUp                    ; 8ACC
    jsr  WaitNMI                    ; 8ACF
    jmp  @skip5                     ; 8AD2

@skip2:
    lda  $8D                        ; 8AD5
    jsr  ActorFaceDown                    ; 8AD7
    jsr  WaitNMI                    ; 8ADA
    jmp  @skip5                     ; 8ADD

@skip3:
    lda  $8D                        ; 8AE0
    jsr  ActorFaceLeft                    ; 8AE2
    jsr  WaitNMI                    ; 8AE5
    jmp  @skip5                     ; 8AE8

@skip4:
    lda  $8D                        ; 8AEB
    jsr  ActorFaceRight                    ; 8AED
    jsr  WaitNMI                    ; 8AF0
    jmp  @skip5                     ; 8AF3

@skip5:
    lda  zp_num_mid                 ; 8AF6
    beq  @skip7                     ; 8AF8
    lda  $8D                        ; 8AFA
    cmp  #$00                       ; 8AFC
    beq  @skip6                     ; 8AFE
    jsr  ActorToScreen              ; 8B00
@skip6:
    jsr  ActorBehindAhead                    ; 8B03
    ldx  $8D                        ; 8B06
    lda  zp_num_lo                  ; 8B08
    jsr  MoveActorDir                    ; 8B0A
    dec  zp_num_mid                 ; 8B0D
    bne  @skip6                     ; 8B0F
    lda  $8D                        ; 8B11
    cmp  #$00                       ; 8B13
    beq  @skip7                     ; 8B15
    jsr  ActorToMap                 ; 8B17
@skip7:
    lda  #$04                       ; 8B1A
    jmp  ScriptAdvance              ; 8B1C

; script op 09: actor, byte1, x16, y16; x FF = player position
ScrOp09_PlaceActor:
    ldy  #$01                       ; 8B1F
    lda  (zp_script_lo),y           ; 8B21
    asl  a                          ; 8B23
    sta  $8D                        ; 8B24
    asl  a                          ; 8B26
    asl  a                          ; 8B27
    clc                             ; 8B28
    adc  $8D                        ; 8B29
    tax                             ; 8B2B
    inx                             ; 8B2C
    iny                             ; 8B2D
    lda  (zp_script_lo),y           ; 8B2E
    sta  $0300,x                    ; 8B30
    inx                             ; 8B33
    inx                             ; 8B34
    inx                             ; 8B35
    inx                             ; 8B36
    iny                             ; 8B37
    lda  (zp_script_lo),y           ; 8B38
    cmp  #$FF                       ; 8B3A
    beq  @skip                      ; 8B3C
    sta  $0300,x                    ; 8B3E
    dex                             ; 8B41
    iny                             ; 8B42
    lda  (zp_script_lo),y           ; 8B43
    sta  $0300,x                    ; 8B45
    inx                             ; 8B48
    inx                             ; 8B49
    inx                             ; 8B4A
    iny                             ; 8B4B
    lda  (zp_script_lo),y           ; 8B4C
    sta  $0300,x                    ; 8B4E
    dex                             ; 8B51
    iny                             ; 8B52
    lda  (zp_script_lo),y           ; 8B53
    sta  $0300,x                    ; 8B55
@loop:
    lda  #$07                       ; 8B58
    jmp  ScriptAdvance              ; 8B5A

@skip:
    dex                             ; 8B5D
    lda  $0304                      ; 8B5E
    clc                             ; 8B61
    adc  zp_cam_x_lo                ; 8B62
    sta  $0300,x                    ; 8B64
    inx                             ; 8B67
    lda  $0305                      ; 8B68
    adc  zp_cam_x_hi                ; 8B6B
    sta  $0300,x                    ; 8B6D
    inx                             ; 8B70
    lda  $0306                      ; 8B71
    clc                             ; 8B74
    adc  zp_cam_y_lo                ; 8B75
    sta  $0300,x                    ; 8B77
    inx                             ; 8B7A
    lda  $0307                      ; 8B7B
    adc  zp_cam_y_hi                ; 8B7E
    sta  $0300,x                    ; 8B80
    jmp  @loop                      ; 8B83

; script op 0A: actor list until FF, sets bit 7 of byte 5
ScrOp0A_HideActors:
    ldy  #$01                       ; 8B86
@loop:
    lda  (zp_script_lo),y           ; 8B88
    cmp  #$FF                       ; 8B8A
    beq  @skip2                     ; 8B8C
    cmp  #$00                       ; 8B8E
    bne  @skip                      ; 8B90
    tya                             ; 8B92
    pha                             ; 8B93
    lda  #$00                       ; 8B94
    jsr  ActorToMap                 ; 8B96
    pla                             ; 8B99
    tay                             ; 8B9A
    lda  #$00                       ; 8B9B
@skip:
    asl  a                          ; 8B9D
    sta  $8D                        ; 8B9E
    asl  a                          ; 8BA0
    asl  a                          ; 8BA1
    clc                             ; 8BA2
    adc  $8D                        ; 8BA3
    tax                             ; 8BA5
    inx                             ; 8BA6
    inx                             ; 8BA7
    inx                             ; 8BA8
    inx                             ; 8BA9
    inx                             ; 8BAA
    lda  $0300,x                    ; 8BAB
    ora  #$80                       ; 8BAE
    sta  $0300,x                    ; 8BB0
    iny                             ; 8BB3
    jmp  @loop                      ; 8BB4

@skip2:
    iny                             ; 8BB7
    tya                             ; 8BB8
    jmp  ScriptAdvance              ; 8BB9

; script op 0B: wait n frames
ScrOp0B_Wait:
    ldy  #$01                       ; 8BBC
    lda  (zp_script_lo),y           ; 8BBE
    tay                             ; 8BC0
@loop:
    jsr  WaitNMI                    ; 8BC1
    dey                             ; 8BC4
    bne  @loop                      ; 8BC5
    lda  #$02                       ; 8BC7
    jmp  ScriptAdvance              ; 8BC9

ScrOp0B_Wait_Tail:
    jmp  ScrOp0C_Move_Tail                      ; 8BCC

; script op 0C: direction 80/40/20/10, steps
ScrOp0C_Move:
    jsr  WaitNMI                    ; 8BCF
    ldy  #$02                       ; 8BD2
    lda  (zp_script_lo),y           ; 8BD4
    beq  ScrOp0C_Move_Loop                      ; 8BD6
    sta  $8D                        ; 8BD8
    ldy  #$01                       ; 8BDA
    lda  (zp_script_lo),y           ; 8BDC
    cmp  #$80                       ; 8BDE
    beq  ScrOp0C_Move_Loop2                      ; 8BE0
    cmp  #$40                       ; 8BE2
    beq  ScrOp0C_Move_Loop3                      ; 8BE4
    cmp  #$20                       ; 8BE6
    beq  ScrOp0C_Move_Loop4                      ; 8BE8
    cmp  #$10                       ; 8BEA
    beq  ScrOp0B_Wait_Tail                      ; 8BEC
ScrOp0C_Move_Loop:
    jsr  PlayerFacing               ; 8BEE
    lda  #$03                       ; 8BF1
    jmp  ScriptAdvance              ; 8BF3

ScrOp0C_Move_Loop2:
    jsr  AtTopEdge                    ; 8BF6
    bcs  @skip                      ; 8BF9
    jsr  Far_SubD13A                ; 8BFB
    jsr  ScrollUp16                    ; 8BFE
    jsr  WaitNMI                    ; 8C01
    dec  $8D                        ; 8C04
    bne  ScrOp0C_Move_Loop2                      ; 8C06
@skip:
    jmp  ScrOp0C_Move_Loop                      ; 8C08

ScrOp0C_Move_Loop3:
    jsr  AtBottomEdge                    ; 8C0B
    bcs  @skip                      ; 8C0E
    jsr  Far_SubCD97                ; 8C10
    jsr  ScrollDown16                    ; 8C13
    jsr  WaitNMI                    ; 8C16
    dec  $8D                        ; 8C19
    bne  ScrOp0C_Move_Loop3                      ; 8C1B
@skip:
    jmp  ScrOp0C_Move_Loop                      ; 8C1D

ScrOp0C_Move_Loop4:
    jsr  AtLeftEdge                    ; 8C20
    bcs  @skip                      ; 8C23
    jsr  Far_SubC8E3                ; 8C25
    jsr  ScrollLeft16                    ; 8C28
    jsr  WaitNMI                    ; 8C2B
    dec  $8D                        ; 8C2E
    bne  ScrOp0C_Move_Loop4                      ; 8C30
@skip:
    jmp  ScrOp0C_Move_Loop                      ; 8C32

ScrOp0C_Move_Tail:
    jsr  AtRightEdge                    ; 8C35
    bcs  @skip                      ; 8C38
    jsr  Far_SubC689                ; 8C3A
    jsr  ScrollRight16                    ; 8C3D
    jsr  WaitNMI                    ; 8C40
    dec  $8D                        ; 8C43
    bne  ScrOp0C_Move_Tail                      ; 8C45
@skip:
    jmp  ScrOp0C_Move_Loop                      ; 8C47

ScrOp0D_RequireAButton:
    lda  $55                        ; 8C4A
    beq  @done                      ; 8C4C
    lda  #$01                       ; 8C4E
    jmp  ScriptAdvance              ; 8C50

@done:
    rts                             ; 8C53

ScrOp10_RequireFacing:
    ldy  #$01                       ; 8C54
    lda  (zp_script_lo),y           ; 8C56
    jsr  FacingActorTest            ; 8C58
    bcc  @done                      ; 8C5B
    lda  #$02                       ; 8C5D
    jmp  ScriptAdvance              ; 8C5F

@done:
    rts                             ; 8C62

; A = actor n: C set if the player stands next to it facing it (copies 0300 x/y to 9E-A1, offset by facing; actors are whole-map pixels)
FacingActorTest:
    beq  @skip                      ; 8C63
    pha                             ; 8C65
    asl  a                          ; 8C66
    sta  $8D                        ; 8C67
    asl  a                          ; 8C69
    asl  a                          ; 8C6A
    clc                             ; 8C6B
    adc  $8D                        ; 8C6C
    tax                             ; 8C6E
    inx                             ; 8C6F
    inx                             ; 8C70
    inx                             ; 8C71
    inx                             ; 8C72
    lda  $0300,x                    ; 8C73
    sta  $9E                        ; 8C76
    inx                             ; 8C78
    lda  $0300,x                    ; 8C79
    sta  $9F                        ; 8C7C
    inx                             ; 8C7E
    lda  $0300,x                    ; 8C7F
    sta  $A0                        ; 8C82
    inx                             ; 8C84
    lda  $0300,x                    ; 8C85
    sta  $A1                        ; 8C88
    pla                             ; 8C8A
    jsr  FacingOffsetTest           ; 8C8B
    bcc  @skip                      ; 8C8E
    sec                             ; 8C90
    rts                             ; 8C91

@skip:
    clc                             ; 8C92
    rts                             ; 8C93

; move 9E-A1 16 px by F2BD[0301] facing (02 left 05 up 08 down 0B right), compare with player; turns actor 8E to face the player
FacingOffsetTest:
    sta  zp_num_lo                  ; 8C94
    ldy  $0301                      ; 8C96
    lda  FacingFromPose,y           ; 8C99
    cmp  #$02                       ; 8C9C
    beq  @skip3                     ; 8C9E
    cmp  #$05                       ; 8CA0
    beq  @skip                      ; 8CA2
    cmp  #$08                       ; 8CA4
    beq  @skip2                     ; 8CA6
    cmp  #$0B                       ; 8CA8
    beq  @skip4                     ; 8CAA
@loop:
    clc                             ; 8CAC
    rts                             ; 8CAD

@skip:
    lda  $A0                        ; 8CAE
    sec                             ; 8CB0
    sbc  #$10                       ; 8CB1
    sta  $A0                        ; 8CB3
    lda  $A1                        ; 8CB5
    sbc  #$00                       ; 8CB7
    sta  $A1                        ; 8CB9
    jsr  PlayerAt9E                 ; 8CBB
    bcc  @loop                      ; 8CBE
    lda  zp_num_lo                  ; 8CC0
    jsr  ActorFaceUp                    ; 8CC2
    sec                             ; 8CC5
    rts                             ; 8CC6

@skip2:
    lda  $A0                        ; 8CC7
    clc                             ; 8CC9
    adc  #$10                       ; 8CCA
    sta  $A0                        ; 8CCC
    lda  $A1                        ; 8CCE
    adc  #$00                       ; 8CD0
    sta  $A1                        ; 8CD2
    jsr  PlayerAt9E                 ; 8CD4
    bcc  @loop                      ; 8CD7
    lda  zp_num_lo                  ; 8CD9
    jsr  ActorFaceDown                    ; 8CDB
    sec                             ; 8CDE
    rts                             ; 8CDF

@skip3:
    lda  $9E                        ; 8CE0
    sec                             ; 8CE2
    sbc  #$10                       ; 8CE3
    sta  $9E                        ; 8CE5
    lda  $9F                        ; 8CE7
    sbc  #$00                       ; 8CE9
    sta  $9F                        ; 8CEB
    jsr  PlayerAt9E                 ; 8CED
    bcc  @loop                      ; 8CF0
    lda  zp_num_lo                  ; 8CF2
    jsr  ActorFaceLeft                    ; 8CF4
    sec                             ; 8CF7
    rts                             ; 8CF8

@skip4:
    lda  $9E                        ; 8CF9
    clc                             ; 8CFB
    adc  #$10                       ; 8CFC
    sta  $9E                        ; 8CFE
    lda  $9F                        ; 8D00
    adc  #$00                       ; 8D02
    sta  $9F                        ; 8D04
    jsr  PlayerAt9E                 ; 8D06
    bcc  @loop                      ; 8D09
    lda  zp_num_lo                  ; 8D0B
    jsr  ActorFaceRight                    ; 8D0D
    sec                             ; 8D10
    rts                             ; 8D11

; C set if the player stands at $9E-$A1
PlayerAt9E:
    jsr  PlayerXIs9E                ; 8D12
    bcc  @skip                      ; 8D15
    jsr  PlayerYIsA0                ; 8D17
    bcc  @skip                      ; 8D1A
    sec                             ; 8D1C
    rts                             ; 8D1D

@skip:
    clc                             ; 8D1E
    rts                             ; 8D1F

ScrOp11_FadeOut:
    lda  zp_scroll_x                ; 8D20
    sta  $1D                        ; 8D22
    lda  zp_scroll_y                ; 8D24
    sta  $1E                        ; 8D26
    lda  zp_ppuctrl                 ; 8D28
    sta  $1C                        ; 8D2A
    jsr  FadeOut                    ; 8D2C
    lda  #$01                       ; 8D2F
    jmp  ScriptAdvance              ; 8D31

ScrOp12_FadeIn:
    jsr  FadeIn                     ; 8D34
    lda  #$01                       ; 8D37
    jmp  ScriptAdvance              ; 8D39

ScrOp0E:
    ldy  #$01                       ; 8D3C
    lda  (zp_script_lo),y           ; 8D3E
    pha                             ; 8D40
    jsr  ActorToScreen              ; 8D41
    pla                             ; 8D44
    pha                             ; 8D45
    jsr  StopActorAnim              ; 8D46
    jsr  WaitNMI                    ; 8D49
    pla                             ; 8D4C
    jsr  PlayerFacing               ; 8D4D
    lda  #$02                       ; 8D50
    jmp  ScriptAdvance              ; 8D52

ScrOp0F:
    ldy  #$01                       ; 8D55
    lda  (zp_script_lo),y           ; 8D57
    jsr  ActorToMap                 ; 8D59
    lda  #$02                       ; 8D5C
    jmp  ScriptAdvance              ; 8D5E

ScrOp14_WalkAsPlayer:
    lda  #$00                       ; 8D61
    jsr  ActorToMap                 ; 8D63
    php                             ; 8D66
    ldy  #$01                       ; 8D67
    lda  (zp_script_lo),y           ; 8D69
    asl  a                          ; 8D6B
    sta  $8D                        ; 8D6C
    asl  a                          ; 8D6E
    asl  a                          ; 8D6F
    clc                             ; 8D70
    adc  $8D                        ; 8D71
    pha                             ; 8D73
    tay                             ; 8D74
    ldx  #$00                       ; 8D75
@loop:
    lda  $0300,x                    ; 8D77
    sta  $8D                        ; 8D7A
    lda  $0300,y                    ; 8D7C
    sta  $0300,x                    ; 8D7F
    lda  $8D                        ; 8D82
    sta  $0300,y                    ; 8D84
    iny                             ; 8D87
    inx                             ; 8D88
    cpx  #$0A                       ; 8D89
    bne  @loop                      ; 8D8B
    lda  #$00                       ; 8D8D
    jsr  ActorToScreen              ; 8D8F
    ldy  #$03                       ; 8D92
    lda  (zp_script_lo),y           ; 8D94
    tax                             ; 8D96
    ldy  #$02                       ; 8D97
    lda  (zp_script_lo),y           ; 8D99
    cmp  #$80                       ; 8D9B
    beq  @skip2                     ; 8D9D
    cmp  #$40                       ; 8D9F
    beq  @skip3                     ; 8DA1
    cmp  #$20                       ; 8DA3
    beq  @skip4                     ; 8DA5
    cmp  #$10                       ; 8DA7
    beq  @skip5                     ; 8DA9
@loop2:
    jsr  StopActorAnim              ; 8DAB
    jsr  WaitNMI                    ; 8DAE
    jsr  PlayerFacing               ; 8DB1
    lda  #$00                       ; 8DB4
    jsr  ActorToMap                 ; 8DB6
    pla                             ; 8DB9
    tay                             ; 8DBA
    ldx  #$00                       ; 8DBB
@loop3:
    lda  $0300,x                    ; 8DBD
    sta  $8D                        ; 8DC0
    lda  $0300,y                    ; 8DC2
    sta  $0300,x                    ; 8DC5
    lda  $8D                        ; 8DC8
    sta  $0300,y                    ; 8DCA
    iny                             ; 8DCD
    inx                             ; 8DCE
    cpx  #$0A                       ; 8DCF
    bne  @loop3                     ; 8DD1
    plp                             ; 8DD3
    bcs  @skip                      ; 8DD4
    lda  #$00                       ; 8DD6
    jsr  ActorToScreen              ; 8DD8
@skip:
    lda  #$00                       ; 8DDB
    sta  encounter_armed            ; 8DDD
    lda  #$04                       ; 8DE0
    jmp  ScriptAdvance              ; 8DE2

@skip2:
    txa                             ; 8DE5
    pha                             ; 8DE6
    jsr  TryStepUp                    ; 8DE7
    jsr  WaitNMI                    ; 8DEA
    pla                             ; 8DED
    tax                             ; 8DEE
    dex                             ; 8DEF
    bne  @skip2                     ; 8DF0
    jmp  @loop2                     ; 8DF2

@skip3:
    txa                             ; 8DF5
    pha                             ; 8DF6
    jsr  TryStepDown                    ; 8DF7
    jsr  WaitNMI                    ; 8DFA
    pla                             ; 8DFD
    tax                             ; 8DFE
    dex                             ; 8DFF
    bne  @skip3                     ; 8E00
    jmp  @loop2                     ; 8E02

@skip4:
    txa                             ; 8E05
    pha                             ; 8E06
    jsr  TryStepLeft                    ; 8E07
    jsr  WaitNMI                    ; 8E0A
    pla                             ; 8E0D
    tax                             ; 8E0E
    dex                             ; 8E0F
    bne  @skip4                     ; 8E10
    jmp  @loop2                     ; 8E12

@skip5:
    txa                             ; 8E15
    pha                             ; 8E16
    jsr  TryStepRight                    ; 8E17
    jsr  WaitNMI                    ; 8E1A
    pla                             ; 8E1D
    tax                             ; 8E1E
    dex                             ; 8E1F
    bne  @skip5                     ; 8E20
    jmp  @loop2                     ; 8E22

ScrOp15:
    ldy  #$01                       ; 8E25
    lda  (zp_script_lo),y           ; 8E27
    cmp  $5D                        ; 8E29
    bne  @done                      ; 8E2B
    lda  #$02                       ; 8E2D
    jmp  ScriptAdvance              ; 8E2F

@done:
    rts                             ; 8E32

ScrOp17:
    lda  #$00                       ; 8E33
    sta  $5D                        ; 8E35
    lda  #$01                       ; 8E37
    jmp  ScriptAdvance              ; 8E39

ScrOp16:
    ldy  #$01                       ; 8E3C
    lda  (zp_script_lo),y           ; 8E3E
    sta  $8D                        ; 8E40
    iny                             ; 8E42
    lda  (zp_script_lo),y           ; 8E43
    sta  zp_num_lo                  ; 8E45
    iny                             ; 8E47
    lda  (zp_script_lo),y           ; 8E48
    sta  zp_num_mid                 ; 8E4A
    jsr  TwoActorsBehindAhead                    ; 8E4C
    ldy  $8D                        ; 8E4F
    ldx  zp_num_lo                  ; 8E51
    lda  zp_num_mid                 ; 8E53
    jsr  MoveTwoActors                    ; 8E55
    lda  #$04                       ; 8E58
    jmp  ScriptAdvance              ; 8E5A

ScrOp19:
    ldy  #$01                       ; 8E5D
    lda  (zp_script_lo),y           ; 8E5F
    sta  $060B                      ; 8E61
    lda  #$02                       ; 8E64
    jmp  ScriptAdvance              ; 8E66

ScrOp18:
    ldy  #$01                       ; 8E69
    lda  (zp_script_lo),y           ; 8E6B
    sta  zp_num_lo                  ; 8E6D
    iny                             ; 8E6F
    lda  (zp_script_lo),y           ; 8E70
    sta  zp_num_mid                 ; 8E72
    iny                             ; 8E74
    lda  (zp_script_lo),y           ; 8E75
    sta  zp_num_hi                  ; 8E77
    iny                             ; 8E79
    lda  (zp_script_lo),y           ; 8E7A
    sta  $91                        ; 8E7C
    iny                             ; 8E7E
    lda  (zp_script_lo),y           ; 8E7F
    sta  $92                        ; 8E81
    iny                             ; 8E83
    lda  (zp_script_lo),y           ; 8E84
    sta  $93                        ; 8E86
    lda  zp_num_lo                  ; 8E88
    beq  @skip5                     ; 8E8A
@loop:
    lda  zp_scroll_x                ; 8E8C
    clc                             ; 8E8E
    adc  zp_num_hi                  ; 8E8F
    sta  zp_scroll_x                ; 8E91
    lda  zp_num_hi                  ; 8E93
    beq  @skip                      ; 8E95
    ldx  zp_num_mid                 ; 8E97
    jsr  WaitXFrames                ; 8E99
@skip:
    lda  zp_scroll_y                ; 8E9C
    clc                             ; 8E9E
    adc  $91                        ; 8E9F
    sta  zp_scroll_y                ; 8EA1
    lda  $91                        ; 8EA3
    beq  @skip2                     ; 8EA5
    ldx  zp_num_mid                 ; 8EA7
    jsr  WaitXFrames                ; 8EA9
@skip2:
    lda  zp_scroll_x                ; 8EAC
    sec                             ; 8EAE
    sbc  $92                        ; 8EAF
    sta  zp_scroll_x                ; 8EB1
    lda  $92                        ; 8EB3
    beq  @skip3                     ; 8EB5
    ldx  zp_num_mid                 ; 8EB7
    jsr  WaitXFrames                ; 8EB9
@skip3:
    lda  zp_scroll_y                ; 8EBC
    sec                             ; 8EBE
    sbc  $93                        ; 8EBF
    sta  zp_scroll_y                ; 8EC1
    lda  $93                        ; 8EC3
    beq  @skip4                     ; 8EC5
    ldx  zp_num_mid                 ; 8EC7
    jsr  WaitXFrames                ; 8EC9
@skip4:
    dec  zp_num_lo                  ; 8ECC
    bne  @loop                      ; 8ECE
@skip5:
    lda  #$07                       ; 8ED0
    jmp  ScriptAdvance              ; 8ED2

; op 13 F I N: $52 formation
ScrOp13_Battle:
    ldy  #$01                       ; 8ED5
    lda  (zp_script_lo),y           ; 8ED7
    sta  zp_formation               ; 8ED9
    iny                             ; 8EDB
    lda  (zp_script_lo),y           ; 8EDC
    sta  enemy_invincible           ; 8EDE
    iny                             ; 8EE1
    lda  (zp_script_lo),y           ; 8EE2
    sta  battle_no_fadein           ; 8EE4
    jsr  BattleFrom02                    ; 8EE7
    lda  #$04                       ; 8EEA
    jmp  ScriptAdvance              ; 8EEC

; C set if 0304 + scroll $18/$19 == $9E/$9F
PlayerXIs9E:
    lda  $0304                      ; 8EEF
    clc                             ; 8EF2
    adc  zp_cam_x_lo                ; 8EF3
    sta  $8D                        ; 8EF5
    lda  $0305                      ; 8EF7
    adc  zp_cam_x_hi                ; 8EFA
    cmp  $9F                        ; 8EFC
    bne  @skip                      ; 8EFE
    lda  $8D                        ; 8F00
    cmp  $9E                        ; 8F02
    bne  @skip                      ; 8F04
    sec                             ; 8F06
    rts                             ; 8F07

@skip:
    clc                             ; 8F08
    rts                             ; 8F09

; C set if 0306 + scroll $1A/$1B == $A0/$A1
PlayerYIsA0:
    lda  $0306                      ; 8F0A
    clc                             ; 8F0D
    adc  zp_cam_y_lo                ; 8F0E
    sta  $8D                        ; 8F10
    lda  $0307                      ; 8F12
    adc  zp_cam_y_hi                ; 8F15
    cmp  $A1                        ; 8F17
    bne  @skip                      ; 8F19
    lda  $8D                        ; 8F1B
    cmp  $A0                        ; 8F1D
    bne  @skip                      ; 8F1F
    sec                             ; 8F21
    rts                             ; 8F22

@skip:
    clc                             ; 8F23
    rts                             ; 8F24

ScrOp1A_YesnoContinue:
    ldy  #$01                       ; 8F25
    lda  (zp_script_lo),y           ; 8F27
    sta  zp_dialogue_set            ; 8F29
    iny                             ; 8F2B
    lda  (zp_script_lo),y           ; 8F2C
    pha                             ; 8F2E
    iny                             ; 8F2F
    lda  (zp_script_lo),y           ; 8F30
    sta  $D9                        ; 8F32
    pla                             ; 8F34
    jsr  FarOptionBox               ; 8F35
    beq  @skip                      ; 8F38
    rts                             ; 8F3A

@skip:
    lda  #$04                       ; 8F3B
    jmp  ScriptAdvance              ; 8F3D

ScrOp1B_GiveKeyItem:
    ldy  #$01                       ; 8F40
    lda  (zp_script_lo),y           ; 8F42
    sec                             ; 8F44
    sbc  #$11                       ; 8F45
    jsr  GiveKeyItem                    ; 8F47
    lda  #$02                       ; 8F4A
    jmp  ScriptAdvance              ; 8F4C

ScrOp20:
    ldy  #$01                       ; 8F4F
    lda  (zp_script_lo),y           ; 8F51
    sec                             ; 8F53
    sbc  #$11                       ; 8F54
    jsr  RemoveKeyItem                    ; 8F56
    lda  #$02                       ; 8F59
    jmp  ScriptAdvance              ; 8F5B

; script op 1C nn xx: AddPartyMember(nn)
ScrOp1C_PartyAdd:
    ldy  #$01                       ; 8F5E
    lda  (zp_script_lo),y           ; 8F60
    jsr  AddPartyMember             ; 8F62
    lda  #$03                       ; 8F65
    jmp  ScriptAdvance              ; 8F67

ScrOp1D:
    lda  #$00                       ; 8F6A
    sta  $6F1A                      ; 8F6C
    lda  #$01                       ; 8F6F
    jmp  ScriptAdvance              ; 8F71

ScrOp1E_UseKeyItemHere:
    ldy  #$01                       ; 8F74
    lda  (zp_script_lo),y           ; 8F76
    sta  $6F1A                      ; 8F78
    iny                             ; 8F7B
    lda  (zp_script_lo),y           ; 8F7C
    sta  $6F1B                      ; 8F7E
    iny                             ; 8F81
    lda  (zp_script_lo),y           ; 8F82
    sta  $6F1C                      ; 8F84
    lda  #$04                       ; 8F87
    jmp  ScriptAdvance              ; 8F89

; script op 1F nn: RemovePartyMember(nn)
ScrOp1F_PartyRemove:
    ldy  #$01                       ; 8F8C
    lda  (zp_script_lo),y           ; 8F8E
    jsr  RemovePartyMember          ; 8F90
    lda  #$02                       ; 8F93
    jmp  ScriptAdvance              ; 8F95

ScrOp21_GiveGil:
    ldy  #$01                       ; 8F98
    lda  (zp_script_lo),y           ; 8F9A
    clc                             ; 8F9C
    adc  gil                        ; 8F9D
    sta  gil                        ; 8FA0
    iny                             ; 8FA3
    lda  (zp_script_lo),y           ; 8FA4
    adc  gil+1                      ; 8FA6
    sta  gil+1                      ; 8FA9
    iny                             ; 8FAC
    lda  (zp_script_lo),y           ; 8FAD
    adc  gil+2                      ; 8FAF
    sta  gil+2                      ; 8FB2
    bcc  @skip                      ; 8FB5
    lda  #$FF                       ; 8FB7
    sta  gil                        ; 8FB9
    sta  gil+1                      ; 8FBC
    sta  gil+2                      ; 8FBF
@skip:
    lda  #$04                       ; 8FC2
    jmp  ScriptAdvance              ; 8FC4

ScrOp24_TakeGil:
    ldy  #$01                       ; 8FC7
    lda  (zp_script_lo),y           ; 8FC9
    sta  zp_num_lo                  ; 8FCB
    iny                             ; 8FCD
    lda  (zp_script_lo),y           ; 8FCE
    sta  zp_num_mid                 ; 8FD0
    iny                             ; 8FD2
    lda  (zp_script_lo),y           ; 8FD3
    sta  zp_num_hi                  ; 8FD5
    lda  gil                        ; 8FD7
    sec                             ; 8FDA
    sbc  zp_num_lo                  ; 8FDB
    sta  gil                        ; 8FDD
    lda  gil+1                      ; 8FE0
    sbc  zp_num_mid                 ; 8FE3
    sta  gil+1                      ; 8FE5
    lda  gil+2                      ; 8FE8
    sbc  zp_num_hi                  ; 8FEB
    sta  gil+2                      ; 8FED
    bcs  @skip                      ; 8FF0
    lda  #$00                       ; 8FF2
    sta  gil                        ; 8FF4
    sta  gil+1                      ; 8FF7
    sta  gil+2                      ; 8FFA
@skip:
    lda  #$06                       ; 8FFD
    jmp  ScriptAdvance              ; 8FFF

ScrOp22:
    lda  #$03                       ; 9002
    jmp  ScriptAdvance              ; 9004

ScrOp23_YesnoGoto:
    ldy  #$01                       ; 9007
    lda  (zp_script_lo),y           ; 9009
    sta  zp_dialogue_set            ; 900B
    iny                             ; 900D
    lda  (zp_script_lo),y           ; 900E
    pha                             ; 9010
    ldy  #$04                       ; 9011
    lda  (zp_script_lo),y           ; 9013
    sta  $D9                        ; 9015
    pla                             ; 9017
    jsr  FarOptionBox               ; 9018
    bne  @skip                      ; 901B
    lda  #$05                       ; 901D
    jmp  ScriptAdvance              ; 901F

@skip:
    ldy  #$03                       ; 9022
    lda  (zp_script_lo),y           ; 9024
    jsr  RunScript                  ; 9026
    rts                             ; 9029

ScrOp26:
    ldy  #$01                       ; 902A
    lda  (zp_script_lo),y           ; 902C
    sta  $07                        ; 902E
    iny                             ; 9030
    lda  (zp_script_lo),y           ; 9031
    sta  $08                        ; 9033
    iny                             ; 9035
    lda  (zp_script_lo),y           ; 9036
    sta  $09                        ; 9038
    lda  gil                        ; 903A
    sec                             ; 903D
    sbc  $07                        ; 903E
    lda  gil+1                      ; 9040
    sbc  $08                        ; 9043
    lda  gil+2                      ; 9045
    sbc  $09                        ; 9048
    bcc  @skip                      ; 904A
    lda  #$05                       ; 904C
    jmp  ScriptAdvance              ; 904E

@skip:
    ldy  #$04                       ; 9051
    lda  (zp_script_lo),y           ; 9053
    jsr  RunScript                  ; 9055
    rts                             ; 9058

ScrOp32:
    ldy  #$01                       ; 9059
    lda  (zp_script_lo),y           ; 905B
    jsr  TestKeyItem                    ; 905D
    bcc  @skip                      ; 9060
    rts                             ; 9062

@skip:
    lda  #$02                       ; 9063
    jmp  ScriptAdvance              ; 9065

ScrOp25_RequireItem:
    ldy  #$01                       ; 9068
    lda  (zp_script_lo),y           ; 906A
    sec                             ; 906C
    sbc  #$11                       ; 906D
    jsr  TestKeyItem                    ; 906F
    bcc  @skip                      ; 9072
    lda  #$03                       ; 9074
    jmp  ScriptAdvance              ; 9076

@skip:
    ldy  #$02                       ; 9079
    lda  (zp_script_lo),y           ; 907B
    jsr  RunScript                  ; 907D
    rts                             ; 9080

ScrOp27_WalkToCell:
    ldy  #$01                       ; 9081
    lda  (zp_script_lo),y           ; 9083
    sta  $DF                        ; 9085
    iny                             ; 9087
    lda  (zp_script_lo),y           ; 9088
    sta  $E0                        ; 908A
    jsr  WalkPlayerToCell                    ; 908C
    lda  #$03                       ; 908F
    jmp  ScriptAdvance              ; 9091

WalkPlayerToCell:
    lda  $0304                      ; 9094
    clc                             ; 9097
    adc  zp_cam_x_lo                ; 9098
    sta  $E1                        ; 909A
    lda  zp_cam_x_hi                ; 909C
    adc  #$00                       ; 909E
    lsr  a                          ; 90A0
    ror  $E1                        ; 90A1
    lsr  a                          ; 90A3
    ror  $E1                        ; 90A4
    lsr  a                          ; 90A6
    ror  $E1                        ; 90A7
    lsr  a                          ; 90A9
    ror  $E1                        ; 90AA
    lda  $0306                      ; 90AC
    clc                             ; 90AF
    adc  zp_cam_y_lo                ; 90B0
    sta  $E2                        ; 90B2
    lda  zp_cam_y_hi                ; 90B4
    adc  #$00                       ; 90B6
    lsr  a                          ; 90B8
    ror  $E2                        ; 90B9
    lsr  a                          ; 90BB
    ror  $E2                        ; 90BC
    lsr  a                          ; 90BE
    ror  $E2                        ; 90BF
    lsr  a                          ; 90C1
    ror  $E2                        ; 90C2
    lda  $DF                        ; 90C4
    cmp  $E1                        ; 90C6
    bcc  @skip                      ; 90C8
    sbc  $E1                        ; 90CA
    sta  $E3                        ; 90CC
    lda  #$01                       ; 90CE
    sta  $E5                        ; 90D0
    bne  @skip2                     ; 90D2
@skip:
    lda  $E1                        ; 90D4
    sec                             ; 90D6
    sbc  $DF                        ; 90D7
    sta  $E3                        ; 90D9
    lda  #$02                       ; 90DB
    sta  $E5                        ; 90DD
@skip2:
    lda  $E0                        ; 90DF
    cmp  $E2                        ; 90E1
    bcc  @skip3                     ; 90E3
    sbc  $E2                        ; 90E5
    sta  $E4                        ; 90E7
    lda  #$04                       ; 90E9
    sta  $E6                        ; 90EB
    bne  @skip4                     ; 90ED
@skip3:
    lda  $E2                        ; 90EF
    sec                             ; 90F1
    sbc  $E0                        ; 90F2
    sta  $E4                        ; 90F4
    lda  #$08                       ; 90F6
    sta  $E6                        ; 90F8
@skip4:
    lda  $E3                        ; 90FA
    beq  @skip6                     ; 90FC
    ldx  $0301                      ; 90FE
    lda  PoseToPadDir,x                    ; 9101
    cmp  $E5                        ; 9104
    beq  @skip5                     ; 9106
    inc  $E3                        ; 9108
@skip5:
    lda  $E3                        ; 910A
    beq  @skip6                     ; 910C
    lda  $E5                        ; 910E
    sta  zp_joy                     ; 9110
    jsr  WalkByJoypad                    ; 9112
    jsr  WaitNMI                    ; 9115
    dec  $E3                        ; 9118
    bne  @skip5                     ; 911A
@skip6:
    lda  $E4                        ; 911C
    beq  @done                      ; 911E
    ldx  $0301                      ; 9120
    lda  PoseToPadDir,x                    ; 9123
    cmp  $E6                        ; 9126
    beq  @skip7                     ; 9128
    inc  $E4                        ; 912A
@skip7:
    lda  $E4                        ; 912C
    beq  @done                      ; 912E
    lda  $E6                        ; 9130
    sta  zp_joy                     ; 9132
    jsr  WalkByJoypad                    ; 9134
    jsr  WaitNMI                    ; 9137
    dec  $E4                        ; 913A
    bne  @skip7                     ; 913C
@done:
    rts                             ; 913E

; player pose $0301 (0-11, 3 per facing) -> joypad direction bit: 01 right, 04 down, 08 up, 02 left (WalkPlayerToCell presses one more time when not already facing that way)
PoseToPadDir:
    .byte $01,$01,$01,$04,$04,$04,$08,$08,$08,$02,$02,$02           ; 913F
ScrOp28_MsgOnce:
    ldy  #$01                       ; 914B
    lda  (zp_script_lo),y           ; 914D
    jsr  TestFlag                   ; 914F
    bcs  @skip                      ; 9152
    ldy  #$01                       ; 9154
    lda  (zp_script_lo),y           ; 9156
    jsr  SetFlag                    ; 9158
    ldy  #$02                       ; 915B
    lda  (zp_script_lo),y           ; 915D
    sta  zp_dialogue_set            ; 915F
    iny                             ; 9161
    lda  (zp_script_lo),y           ; 9162
    sta  $DD                        ; 9164
    iny                             ; 9166
    lda  (zp_script_lo),y           ; 9167
    sta  $DE                        ; 9169
@loop:
    lda  $DE                        ; 916B
    jsr  FarDrawMessage             ; 916D
    inc  $DE                        ; 9170
    dec  $DD                        ; 9172
    bne  @loop                      ; 9174
    lda  #$06                       ; 9176
    jmp  ScriptAdvance              ; 9178

@skip:
    ldy  #$02                       ; 917B
    lda  (zp_script_lo),y           ; 917D
    sta  zp_dialogue_set            ; 917F
    ldy  #$05                       ; 9181
    lda  (zp_script_lo),y           ; 9183
    jsr  FarDrawMessage             ; 9185
    rts                             ; 9188

ScrOp28_MsgOnce_Tail:
    ldy  #$01                       ; 9189
    lda  (zp_script_lo),y           ; 918B
    sta  zp_dialogue_set            ; 918D
    iny                             ; 918F
    lda  (zp_script_lo),y           ; 9190
    sta  $DD                        ; 9192
    iny                             ; 9194
    lda  (zp_script_lo),y           ; 9195
    sta  $DE                        ; 9197
    jsr  StopActorAnim              ; 9199
    jsr  WaitNMI                    ; 919C
    jsr  PlayerFacing               ; 919F
@loop:
    lda  $DD                        ; 91A2
    jsr  MessageSongHook                    ; 91A4
    inc  $DD                        ; 91A7
    dec  $DE                        ; 91A9
    bne  @loop                      ; 91AB
    lda  #$04                       ; 91AD
    jmp  ScriptAdvance              ; 91AF

ScrOp2A:
    ldy  #$01                       ; 91B2
    lda  (zp_script_lo),y           ; 91B4
    sta  $06                        ; 91B6
    ldy  #$02                       ; 91B8
    lda  (zp_script_lo),y           ; 91BA
    sta  $07                        ; 91BC
    lda  $06                        ; 91BE
    asl  a                          ; 91C0
    asl  a                          ; 91C1
    asl  a                          ; 91C2
    adc  $06                        ; 91C3
    adc  $06                        ; 91C5
    sta  $06                        ; 91C7
    lda  $07                        ; 91C9
    asl  a                          ; 91CB
    asl  a                          ; 91CC
    asl  a                          ; 91CD
    adc  $07                        ; 91CE
    adc  $07                        ; 91D0
    sta  $07                        ; 91D2
    ldy  $06                        ; 91D4
    lda  $0308,y                    ; 91D6
    pha                             ; 91D9
    lda  $0309,y                    ; 91DA
    pha                             ; 91DD
    ldy  $07                        ; 91DE
    lda  $0308,y                    ; 91E0
    ldy  $06                        ; 91E3
    sta  $0308,y                    ; 91E5
    ldy  $07                        ; 91E8
    lda  $0309,y                    ; 91EA
    ldy  $06                        ; 91ED
    sta  $0309,y                    ; 91EF
    ldy  $07                        ; 91F2
    pla                             ; 91F4
    sta  $0309,y                    ; 91F5
    pla                             ; 91F8
    sta  $0308,y                    ; 91F9
    lda  #$03                       ; 91FC
    jmp  ScriptAdvance              ; 91FE

ScrOp2B:
    ldy  #$01                       ; 9201
    lda  (zp_script_lo),y           ; 9203
    sta  $8D                        ; 9205
    pha                             ; 9207
    ldy  #$02                       ; 9208
@loop:
    lda  (zp_script_lo),y           ; 920A
    sta  $06FE,y                    ; 920C
    iny                             ; 920F
    dec  $8D                        ; 9210
    bne  @loop                      ; 9212
    lda  #$FF                       ; 9214
    sta  zp_vram_queue_on           ; 9216
    jsr  WaitNMI                    ; 9218
    pla                             ; 921B
    clc                             ; 921C
    adc  #$02                       ; 921D
    jmp  ScriptAdvance              ; 921F

ScrOp2C_RequireCounter:
    ldy  #$01                       ; 9222
    lda  (zp_script_lo),y           ; 9224
    cmp  script_counter             ; 9226
    beq  @skip                      ; 9229
    rts                             ; 922B

@skip:
    lda  #$02                       ; 922C
    jmp  ScriptAdvance              ; 922E

ScrOp2D_IncCounter:
    inc  script_counter             ; 9231
    lda  #$01                       ; 9234
    jmp  ScriptAdvance              ; 9236

ScrOp2E_DecCounter:
    dec  script_counter             ; 9239
    lda  #$01                       ; 923C
    jmp  ScriptAdvance              ; 923E

ScrOp2F:
    ldy  #$01                       ; 9241
    lda  (zp_script_lo),y           ; 9243
    sta  $BE                        ; 9245
    lda  #$02                       ; 9247
    jmp  ScriptAdvance              ; 9249

ScrOp30:
    jsr  InnRestore                    ; 924C
    lda  #$01                       ; 924F
    jmp  ScriptAdvance              ; 9251

; A = char id; swap into active slot, INC $603B; no materia change
AddPartyMember:
    ldx  #$00                       ; 9254
@loop:
    cmp  party_ids,x                ; 9256
    beq  @skip                      ; 9259
    inx                             ; 925B
    cpx  #$07                       ; 925C
    bne  @loop                      ; 925E
    rts                             ; 9260

@skip:
    cpx  party_count                ; 9261
    beq  @skip2                     ; 9264
    bcc  @done                      ; 9266
    ldy  party_count                ; 9268
    lda  party_ids,x                ; 926B
    pha                             ; 926E
    lda  party_ids,y                ; 926F
    sta  party_ids,x                ; 9272
    pla                             ; 9275
    sta  party_ids,y                ; 9276
@skip2:
    inc  party_count                ; 9279
@done:
    rts                             ; 927C

; A = char id; refuses if only 1 member; 9434 HP, 9445 PP, 941A unequip, shift list
RemovePartyMember:
    sta  zp_num_lo                  ; 927D
    lda  party_count                ; 927F
    cmp  #$02                       ; 9282
    bcs  @skip                      ; 9284
    rts                             ; 9286

@skip:
    ldx  #$00                       ; 9287
@loop:
    lda  party_ids,x                ; 9289
    cmp  zp_num_lo                  ; 928C
    beq  @skip2                     ; 928E
    inx                             ; 9290
    cpx  party_count                ; 9291
    bcc  @loop                      ; 9294
    rts                             ; 9296

@skip2:
    stx  zp_num_lo                  ; 9297
    jsr  RefillMemberHP             ; 9299
    jsr  ResetMateriaPP             ; 929C
    jsr  UnequipMateria             ; 929F
    lda  party_count                ; 92A2
    clc                             ; 92A5
    sbc  zp_num_lo                  ; 92A6
    beq  @skip3                     ; 92A8
    bcc  @skip3                     ; 92AA
    sta  zp_num_lo                  ; 92AC
    txa                             ; 92AE
    tay                             ; 92AF
    iny                             ; 92B0
@loop2:
    lda  party_ids,x                ; 92B1
    pha                             ; 92B4
    lda  party_ids,y                ; 92B5
    sta  party_ids,x                ; 92B8
    pla                             ; 92BB
    sta  party_ids,y                ; 92BC
    inx                             ; 92BF
    iny                             ; 92C0
    dec  zp_num_lo                  ; 92C1
    bne  @loop2                     ; 92C3
@skip3:
    dec  party_count                ; 92C5
    rts                             ; 92C8

ScrOp31:
    ldy  #$01                       ; 92C9
    lda  (zp_script_lo),y           ; 92CB
    sta  $0303                      ; 92CD
    lda  #$02                       ; 92D0
    jmp  ScriptAdvance              ; 92D2

ScrOp33_IfClearRun:
    ldy  #$01                       ; 92D5
    lda  (zp_script_lo),y           ; 92D7
    jsr  TestFlag                   ; 92D9
    bcs  @skip                      ; 92DC
    ldy  #$02                       ; 92DE
    lda  (zp_script_lo),y           ; 92E0
    jsr  RunScript                  ; 92E2
    rts                             ; 92E5

@skip:
    lda  #$03                       ; 92E6
    jmp  ScriptAdvance              ; 92E8

ScrOp34:
    ldy  #$01                       ; 92EB
    lda  (zp_script_lo),y           ; 92ED
    sta  $06                        ; 92EF
    lda  #$00                       ; 92F1
    sta  $07                        ; 92F3
    sty  $08                        ; 92F5
@loop:
    inc  $08                        ; 92F7
    ldy  $08                        ; 92F9
    lda  (zp_script_lo),y           ; 92FB
    cmp  #$FF                       ; 92FD
    beq  @skip                      ; 92FF
    jsr  TestFlag                   ; 9301
    bcc  @loop                      ; 9304
    inc  $07                        ; 9306
    bne  @loop                      ; 9308
@skip:
    lda  $07                        ; 930A
    cmp  $06                        ; 930C
    bcs  @skip2                     ; 930E
    rts                             ; 9310

@skip2:
    iny                             ; 9311
    tya                             ; 9312
    jmp  ScriptAdvance              ; 9313

; op 37 X -> F590
ScrOp37_SetVehicle:
    ldy  #$01                       ; 9316
    lda  (zp_script_lo),y           ; 9318
    jsr  SetVehicle                    ; 931A
    lda  #$02                       ; 931D
    jmp  ScriptAdvance              ; 931F

; op 38 X: continue if $6022 == X
ScrOp38_RequireVehicle:
    ldy  #$01                       ; 9322
    lda  (zp_script_lo),y           ; 9324
    cmp  vehicle                    ; 9326
    beq  @skip                      ; 9329
    rts                             ; 932B

@skip:
    lda  #$02                       ; 932C
    jmp  ScriptAdvance              ; 932E

; op 39 X: $6023+3*(X-2) = pose
ScrOp39_ParkVehicle:
    ldy  #$01                       ; 9331
    lda  (zp_script_lo),y           ; 9333
    sec                             ; 9335
    sbc  #$02                       ; 9336
    sta  $06                        ; 9338
    asl  a                          ; 933A
    adc  $06                        ; 933B
    tay                             ; 933D
    lda  $0301                      ; 933E
    sta  vehicle_pos,y              ; 9341
    iny                             ; 9344
    lda  zp_cam_x_lo                ; 9345
    clc                             ; 9347
    adc  $0304                      ; 9348
    sta  $06                        ; 934B
    lda  zp_cam_x_hi                ; 934D
    adc  $0305                      ; 934F
    asl  $06                        ; 9352
    rol  a                          ; 9354
    asl  $06                        ; 9355
    rol  a                          ; 9357
    asl  $06                        ; 9358
    rol  a                          ; 935A
    asl  $06                        ; 935B
    rol  a                          ; 935D
    sta  vehicle_pos,y              ; 935E
    iny                             ; 9361
    lda  zp_cam_y_lo                ; 9362
    clc                             ; 9364
    adc  $0306                      ; 9365
    sta  $06                        ; 9368
    lda  zp_cam_y_hi                ; 936A
    adc  $0307                      ; 936C
    asl  $06                        ; 936F
    rol  a                          ; 9371
    asl  $06                        ; 9372
    rol  a                          ; 9374
    asl  $06                        ; 9375
    rol  a                          ; 9377
    asl  $06                        ; 9378
    rol  a                          ; 937A
    sta  vehicle_pos,y              ; 937B
    lda  #$02                       ; 937E
    jmp  ScriptAdvance              ; 9380

ScrOp35:
    rts                             ; 9383

ScrOp3A:
    ldy  #$01                       ; 9384
    lda  (zp_script_lo),y           ; 9386
    sta  $06                        ; 9388
    lda  #$00                       ; 938A
    sta  $07                        ; 938C
    sty  $08                        ; 938E
@loop:
    inc  $08                        ; 9390
    ldy  $08                        ; 9392
    lda  (zp_script_lo),y           ; 9394
    cmp  #$FF                       ; 9396
    beq  @skip                      ; 9398
    jsr  TestFlag                   ; 939A
    bcc  @loop                      ; 939D
    inc  $07                        ; 939F
    bne  @loop                      ; 93A1
@skip:
    lda  $07                        ; 93A3
    cmp  $06                        ; 93A5
    bcs  @skip2                     ; 93A7
    iny                             ; 93A9
    lda  (zp_script_lo),y           ; 93AA
    jsr  RunScript                  ; 93AC
    rts                             ; 93AF

@skip2:
    iny                             ; 93B0
    iny                             ; 93B1
    tya                             ; 93B2
    jmp  ScriptAdvance              ; 93B3

ScrOp3B_Reset:
    jmp  Reset                      ; 93B6

    .byte $4C,$D9,$88                                               ; 93B9
ScrOp3D:
    ldy  #$01                       ; 93BC
    lda  (zp_script_lo),y           ; 93BE
    sta  script_counter             ; 93C0
    lda  #$02                       ; 93C3
    jmp  ScriptAdvance              ; 93C5

ScrOp3C:
    ldy  #$01                       ; 93C8
    lda  (zp_script_lo),y           ; 93CA
    cmp  $5C                        ; 93CC
    bne  @done                      ; 93CE
    lda  #$02                       ; 93D0
    jmp  ScriptAdvance              ; 93D2

@done:
    rts                             ; 93D5

ScrOp3E:
    ldx  $0301                      ; 93D6
    lda  PoseToMoveDir,x                    ; 93D9
    ldx  #$00                       ; 93DC
    jsr  MoveActorDir                    ; 93DE
    jsr  WaitNMI                    ; 93E1
    lda  #$01                       ; 93E4
    jmp  ScriptAdvance              ; 93E6

; player pose $0301 (0-11) -> MoveActorDir direction: 10 right, 40 down, 80 up, 20 left (op 3E steps the player forward)
PoseToMoveDir:
    .byte $10,$10,$10,$40,$40,$40,$80,$80,$80,$20,$20,$20           ; 93E9
ScrOp3F:
    ldy  #$01                       ; 93F5
    lda  (zp_script_lo),y           ; 93F7
    sec                             ; 93F9
    sbc  #$02                       ; 93FA
    sta  $06                        ; 93FC
    asl  a                          ; 93FE
    adc  $06                        ; 93FF
    tax                             ; 9401
    lda  #$08                       ; 9402
    sta  vehicle_pos,x              ; 9404
    ldy  #$02                       ; 9407
    lda  (zp_script_lo),y           ; 9409
    sta  vehicle_pos+1,x            ; 940B
    ldy  #$03                       ; 940E
    lda  (zp_script_lo),y           ; 9410
    sta  vehicle_pos+2,x            ; 9412
    lda  #$04                       ; 9415
    jmp  ScriptAdvance              ; 9417

; party slot X: $607B+c = 0, $6367+m |= 80
UnequipMateria:
    lda  party_ids,x                ; 941A
    tay                             ; 941D
    lda  materia,y                  ; 941E
    beq  @done                      ; 9421
    pha                             ; 9423
    lda  #$00                       ; 9424
    sta  materia,y                  ; 9426
    pla                             ; 9429
    tay                             ; 942A
    lda  weapon_use_hi+99,y         ; 942B
    ora  #$80                       ; 942E
    sta  weapon_use_hi+99,y         ; 9430
@done:
    rts                             ; 9433

; party slot X
RefillMemberHP:
    lda  party_ids,x                ; 9434
    tay                             ; 9437
    lda  char_maxhp_lo,y            ; 9438
    sta  char_hp_lo,y               ; 943B
    lda  char_maxhp_hi,y            ; 943E
    sta  char_hp_hi,y               ; 9441
    rts                             ; 9444

; party slot X: PP of equipped materia's spells from table 946D
ResetMateriaPP:
    lda  party_ids,x                ; 9445
    tay                             ; 9448
    lda  materia,y                  ; 9449
    beq  @done                      ; 944C
    tay                             ; 944E
    lda  weapon_use_hi+99,y         ; 944F
    and  #$7F                       ; 9452
    sta  $9C                        ; 9454
    dey                             ; 9456
    tya                             ; 9457
    sta  $8D                        ; 9458
    asl  a                          ; 945A
    asl  a                          ; 945B
    asl  a                          ; 945C
    clc                             ; 945D
    adc  $8D                        ; 945E
    tay                             ; 9460
@loop:
    lda  MateriaSpellPP,y           ; 9461
    sta  spell_pp,y                 ; 9464
    iny                             ; 9467
    dec  $9C                        ; 9468
    bne  @loop                      ; 946A
@done:
    rts                             ; 946C

; starting PP of each spell
MateriaSpellPP:
    .byte $0A,$06,$08,$05,$07,$04,$05,$03,$02,$0A,$06,$08,$07,$07,$04,$05; 946D
    .byte $05,$02,$0A,$06,$08,$05,$07,$04,$05,$03,$02,$0A,$06,$08,$07,$07; 947D
    .byte $04,$05,$05,$02,$0A,$06,$08,$05,$07,$04,$05,$03,$02,$0F,$06,$0A; 948D
    .byte $07,$07,$04,$05,$05,$02,$0A,$06,$08,$05,$07,$04,$05,$03,$02; 949D
ActorBehindAhead:
    lda  zp_world_map               ; 94AC
    beq  @skip                      ; 94AE
    rts                             ; 94B0

@skip:
    lda  $8D                        ; 94B1
    jsr  ActorOffset                ; 94B3
    pha                             ; 94B6
    lda  $0304,y                    ; 94B7
    clc                             ; 94BA
    adc  zp_cam_x_lo                ; 94BB
    sta  $07                        ; 94BD
    lda  zp_cam_x_hi                ; 94BF
    adc  #$00                       ; 94C1
    lsr  a                          ; 94C3
    ror  $07                        ; 94C4
    lsr  a                          ; 94C6
    ror  $07                        ; 94C7
    lsr  a                          ; 94C9
    ror  $07                        ; 94CA
    lsr  a                          ; 94CC
    ror  $07                        ; 94CD
    lda  $0306,y                    ; 94CF
    clc                             ; 94D2
    adc  zp_cam_y_lo                ; 94D3
    sta  $09                        ; 94D5
    lda  zp_cam_y_hi                ; 94D7
    adc  #$00                       ; 94D9
    lsr  a                          ; 94DB
    ror  $09                        ; 94DC
    lsr  a                          ; 94DE
    ror  $09                        ; 94DF
    lsr  a                          ; 94E1
    ror  $09                        ; 94E2
    lsr  a                          ; 94E4
    ror  $09                        ; 94E5
    lda  zp_num_lo                  ; 94E7
    cmp  #$80                       ; 94E9
    beq  @skip2                     ; 94EB
    cmp  #$40                       ; 94ED
    beq  @skip3                     ; 94EF
    cmp  #$20                       ; 94F1
    beq  @skip4                     ; 94F3
    cmp  #$10                       ; 94F5
    beq  @skip5                     ; 94F7
@skip2:
    dec  $09                        ; 94F9
    jmp  @skip6                     ; 94FB

@skip3:
    inc  $09                        ; 94FE
    jmp  @skip6                     ; 9500

@skip4:
    dec  $07                        ; 9503
    jmp  @skip6                     ; 9505

@skip5:
    inc  $07                        ; 9508
@skip6:
    lda  $0778                      ; 950A
    sta  $02                        ; 950D
    lda  $0779                      ; 950F
    sta  $03                        ; 9512
    lda  $00                        ; 9514
    asl  a                          ; 9516
    asl  a                          ; 9517
    asl  a                          ; 9518
    sta  $0B                        ; 9519
    ldy  $09                        ; 951B
    beq  @skip7                     ; 951D
@loop:
    lda  $02                        ; 951F
    clc                             ; 9521
    adc  $0B                        ; 9522
    sta  $02                        ; 9524
    lda  $03                        ; 9526
    adc  #$00                       ; 9528
    sta  $03                        ; 952A
    dey                             ; 952C
    bne  @loop                      ; 952D
@skip7:
    lda  $07                        ; 952F
    lsr  a                          ; 9531
    bcc  @skip8                     ; 9532
    tay                             ; 9534
    jsr  FarRead_02                 ; 9535
    and  #$0F                       ; 9538
    jmp  @skip9                     ; 953A

@skip8:
    tay                             ; 953D
    jsr  FarRead_02                 ; 953E
    lsr  a                          ; 9541
    lsr  a                          ; 9542
    lsr  a                          ; 9543
    lsr  a                          ; 9544
@skip9:
    tay                             ; 9545
    pla                             ; 9546
    tax                             ; 9547
    lda  KindBehindBg,y                    ; 9548
    sta  $0303,x                    ; 954B
    rts                             ; 954E

TwoActorsBehindAhead:
    lda  $8D                        ; 954F
    pha                             ; 9551
    lda  zp_num_lo                  ; 9552
    pha                             ; 9554
    lda  zp_num_mid                 ; 9555
    pha                             ; 9557
    lda  zp_num_mid                 ; 9558
    and  #$F0                       ; 955A
    sta  zp_num_lo                  ; 955C
    jsr  ActorBehindAhead                    ; 955E
    pla                             ; 9561
    sta  zp_num_mid                 ; 9562
    pla                             ; 9564
    sta  zp_num_lo                  ; 9565
    pla                             ; 9567
    sta  $8D                        ; 9568
    lda  $8D                        ; 956A
    pha                             ; 956C
    lda  zp_num_lo                  ; 956D
    pha                             ; 956F
    lda  zp_num_mid                 ; 9570
    pha                             ; 9572
    lda  zp_num_lo                  ; 9573
    sta  $8D                        ; 9575
    lda  zp_num_mid                 ; 9577
    asl  a                          ; 9579
    asl  a                          ; 957A
    asl  a                          ; 957B
    asl  a                          ; 957C
    sta  zp_num_lo                  ; 957D
    jsr  ActorBehindAhead                    ; 957F
    pla                             ; 9582
    sta  zp_num_mid                 ; 9583
    pla                             ; 9585
    sta  zp_num_lo                  ; 9586
    pla                             ; 9588
    sta  $8D                        ; 9589
    rts                             ; 958B

MapField_00:
    lda  #$A0                       ; 958C
    jsr  CallScript                 ; 958E
    lda  #$A6                       ; 9591
    jsr  CallScript                 ; 9593
    lda  #$A7                       ; 9596
    jsr  CallScript                 ; 9598
    lda  #$0F                       ; 959B
    jsr  CallEvent                  ; 959D
    lda  #$00                       ; 95A0
    jsr  CallEvent                  ; 95A2
    lda  #$0D                       ; 95A5
    jsr  CallEvent                  ; 95A7
    lda  #$0C                       ; 95AA
    jsr  CallEvent                  ; 95AC
    lda  #$0E                       ; 95AF
    jsr  CallEvent                  ; 95B1
    rts                             ; 95B4

MapField_01:
    lda  #$00                       ; 95B5
    jsr  CallScript                 ; 95B7
    lda  #$01                       ; 95BA
    jsr  CallScript                 ; 95BC
    lda  #$02                       ; 95BF
    jsr  CallScript                 ; 95C1
    lda  #$03                       ; 95C4
    jsr  CallScript                 ; 95C6
    lda  #$0B                       ; 95C9
    jsr  CallScript                 ; 95CB
    lda  #$0C                       ; 95CE
    jsr  CallScript                 ; 95D0
    lda  #$0D                       ; 95D3
    jsr  CallScript                 ; 95D5
    lda  #$0D                       ; 95D8
    jsr  TestFlag                   ; 95DA
    bcc  @done                      ; 95DD
    jsr  MapField01Ladder                    ; 95DF
    lda  #$01                       ; 95E2
    sta  stage_counter              ; 95E4
    lda  #$0E                       ; 95E7
    jsr  CallScript                 ; 95E9
@done:
    rts                             ; 95EC

MapField_02:
    lda  #$04                       ; 95ED
    jsr  CallScript                 ; 95EF
    lda  #$11                       ; 95F2
    jsr  CallEvent                  ; 95F4
    rts                             ; 95F7

MapField_03:
    lda  #$05                       ; 95F8
    jsr  CallScript                 ; 95FA
    lda  #$06                       ; 95FD
    jsr  CallScript                 ; 95FF
    lda  #$07                       ; 9602
    jsr  CallScript                 ; 9604
    rts                             ; 9607

MapField_04:
    lda  #$09                       ; 9608
    jsr  CallScript                 ; 960A
    lda  #$0A                       ; 960D
    jsr  CallScript                 ; 960F
    rts                             ; 9612

MapField_05:
    lda  #$08                       ; 9613
    jsr  CallScript                 ; 9615
    lda  #$23                       ; 9618
    jsr  CallScript                 ; 961A
    lda  #$24                       ; 961D
    jsr  CallScript                 ; 961F
    lda  #$25                       ; 9622
    jsr  CallScript                 ; 9624
    rts                             ; 9627

MapField_06:
    rts                             ; 9628

; train: scripts 0F/11 at the car ends move $6020 (car 1-10) and redraw the car (doors 0/1)
Map07Handler:
    lda  #$0F                       ; 9629
    jsr  CallScript                 ; 962B
    lda  #$10                       ; 962E
    jsr  TestFlag                   ; 9630
    bcc  @skip2                     ; 9633
    dec  stage_counter              ; 9635
    bne  @skip                      ; 9638
    lda  #$10                       ; 963A
    jsr  ClearFlag                  ; 963C
    inc  stage_counter              ; 963F
    lda  #$0E                       ; 9642
    sta  zp_dialogue_set            ; 9644
    lda  #$05                       ; 9646
    jsr  FarDrawMessage             ; 9648
    jmp  @skip2                     ; 964B

@skip:
    lda  #$10                       ; 964E
    jsr  CallScript                 ; 9650
    rts                             ; 9653

@skip2:
    lda  #$11                       ; 9654
    jsr  CallScript                 ; 9656
    lda  #$10                       ; 9659
    jsr  TestFlag                   ; 965B
    bcc  @done                      ; 965E
    inc  stage_counter              ; 9660
    lda  stage_counter              ; 9663
    cmp  #$0B                       ; 9666
    bcc  @skip3                     ; 9668
    dec  stage_counter              ; 966A
    lda  #$10                       ; 966D
    jsr  ClearFlag                  ; 966F
    rts                             ; 9672

@skip3:
    lda  #$12                       ; 9673
    jsr  CallScript                 ; 9675
@done:
    rts                             ; 9678

MapField_08:
    lda  #$13                       ; 9679
    jsr  CallScript                 ; 967B
    lda  #$13                       ; 967E
    jsr  CallEvent                  ; 9680
    lda  #$14                       ; 9683
    jsr  CallEvent                  ; 9685
    rts                             ; 9688

MapField_09:
    lda  #$34                       ; 9689
    jsr  CallScript                 ; 968B
    rts                             ; 968E

MapField_0A:
    rts                             ; 968F

MapField_0B:
    lda  #$18                       ; 9690
    jsr  CallScript                 ; 9692
    lda  #$19                       ; 9695
    jsr  CallScript                 ; 9697
    lda  #$1A                       ; 969A
    jsr  CallScript                 ; 969C
    rts                             ; 969F

MapField_0C:
    lda  #$1B                       ; 96A0
    jsr  CallScript                 ; 96A2
    lda  #$12                       ; 96A5
    jsr  CallEvent                  ; 96A7
    rts                             ; 96AA

MapField_0D:
    lda  #$1C                       ; 96AB
    jsr  CallScript                 ; 96AD
    lda  #$1D                       ; 96B0
    jsr  CallScript                 ; 96B2
    lda  #$1E                       ; 96B5
    jsr  CallScript                 ; 96B7
    lda  #$1F                       ; 96BA
    jsr  CallScript                 ; 96BC
    lda  #$20                       ; 96BF
    jsr  CallScript                 ; 96C1
    lda  #$21                       ; 96C4
    jsr  CallScript                 ; 96C6
    lda  #$22                       ; 96C9
    jsr  CallScript                 ; 96CB
    lda  #$78                       ; 96CE
    jsr  CallScript                 ; 96D0
    rts                             ; 96D3

MapField_0E:
    rts                             ; 96D4

MapField_0F:
    rts                             ; 96D5

MapField_10:
    rts                             ; 96D6

MapField_11:
    lda  #$29                       ; 96D7
    jsr  CallScript                 ; 96D9
    lda  #$79                       ; 96DC
    jsr  CallScript                 ; 96DE
    rts                             ; 96E1

MapField_12:
    lda  #$2A                       ; 96E2
    jsr  CallScript                 ; 96E4
    rts                             ; 96E7

MapField_13:
    rts                             ; 96E8

MapField_14:
    lda  #$2B                       ; 96E9
    jsr  CallScript                 ; 96EB
    lda  #$2C                       ; 96EE
    jsr  CallScript                 ; 96F0
    lda  #$7D                       ; 96F3
    jsr  CallScript                 ; 96F5
    lda  #$09                       ; 96F8
    jsr  CallEvent                  ; 96FA
    lda  #$0A                       ; 96FD
    jsr  CallEvent                  ; 96FF
    rts                             ; 9702

MapField_15:
    lda  #$2D                       ; 9703
    jsr  CallScript                 ; 9705
    lda  #$2E                       ; 9708
    jsr  CallScript                 ; 970A
    lda  #$2F                       ; 970D
    jsr  CallScript                 ; 970F
    rts                             ; 9712

MapField_16:
    lda  #$7E                       ; 9713
    jsr  CallScript                 ; 9715
    lda  #$7F                       ; 9718
    jsr  CallScript                 ; 971A
    rts                             ; 971D

MapField_17:
    lda  #$80                       ; 971E
    jsr  CallScript                 ; 9720
    rts                             ; 9723

MapField_18:
    rts                             ; 9724

MapField_19:
    lda  #$35                       ; 9725
    jsr  CallScript                 ; 9727
    lda  #$36                       ; 972A
    jsr  CallScript                 ; 972C
    lda  #$37                       ; 972F
    jsr  CallScript                 ; 9731
    lda  #$38                       ; 9734
    jsr  CallScript                 ; 9736
    lda  #$39                       ; 9739
    jsr  CallScript                 ; 973B
    lda  #$3A                       ; 973E
    jsr  CallScript                 ; 9740
    lda  #$3B                       ; 9743
    jsr  CallScript                 ; 9745
    lda  #$12                       ; 9748
    jsr  CallEvent                  ; 974A
    rts                             ; 974D

MapField_1A:
    lda  #$00                       ; 974E
    sta  $6F1A                      ; 9750
    lda  #$3C                       ; 9753
    jsr  CallScript                 ; 9755
    lda  #$3D                       ; 9758
    jsr  CallScript                 ; 975A
    lda  #$7C                       ; 975D
    jsr  CallScript                 ; 975F
    rts                             ; 9762

MapField_1B:
    lda  #$77                       ; 9763
    jsr  CallScript                 ; 9765
    lda  #$8C                       ; 9768
    jsr  CallScript                 ; 976A
    lda  #$01                       ; 976D
    jsr  CallEvent                  ; 976F
    rts                             ; 9772

MapField_1C:
    lda  #$3F                       ; 9773
    jsr  CallScript                 ; 9775
    lda  #$02                       ; 9778
    jsr  CallEvent                  ; 977A
    lda  #$40                       ; 977D
    jsr  CallScript                 ; 977F
    lda  #$41                       ; 9782
    jsr  CallScript                 ; 9784
    lda  #$42                       ; 9787
    jsr  CallScript                 ; 9789
    rts                             ; 978C

MapField_1D:
    lda  #$43                       ; 978D
    jsr  CallScript                 ; 978F
    lda  #$44                       ; 9792
    jsr  CallScript                 ; 9794
    lda  #$03                       ; 9797
    jsr  CallEvent                  ; 9799
    rts                             ; 979C

MapField_1E:
    lda  #$45                       ; 979D
    jsr  CallScript                 ; 979F
    lda  #$47                       ; 97A2
    jsr  CallScript                 ; 97A4
    lda  #$85                       ; 97A7
    jsr  CallScript                 ; 97A9
    rts                             ; 97AC

MapField_1F:
    lda  #$49                       ; 97AD
    jsr  CallScript                 ; 97AF
    lda  #$4A                       ; 97B2
    jsr  CallScript                 ; 97B4
    lda  #$4B                       ; 97B7
    jsr  CallScript                 ; 97B9
    lda  #$4C                       ; 97BC
    jsr  CallScript                 ; 97BE
    lda  #$4D                       ; 97C1
    jsr  CallScript                 ; 97C3
    lda  #$4E                       ; 97C6
    jsr  CallScript                 ; 97C8
    lda  #$50                       ; 97CB
    jsr  CallScript                 ; 97CD
    lda  #$55                       ; 97D0
    jsr  CallScript                 ; 97D2
    lda  #$51                       ; 97D5
    jsr  CallScript                 ; 97D7
    lda  #$54                       ; 97DA
    jsr  CallScript                 ; 97DC
    lda  #$52                       ; 97DF
    jsr  CallScript                 ; 97E1
    rts                             ; 97E4

MapField_20:
    lda  #$56                       ; 97E5
    jsr  CallScript                 ; 97E7
    rts                             ; 97EA

MapField_21:
    lda  #$57                       ; 97EB
    jsr  CallScript                 ; 97ED
    lda  #$58                       ; 97F0
    jsr  CallScript                 ; 97F2
    lda  #$59                       ; 97F5
    jsr  CallScript                 ; 97F7
    rts                             ; 97FA

MapField_22:
    lda  #$5A                       ; 97FB
    jsr  CallScript                 ; 97FD
    lda  #$5B                       ; 9800
    jsr  CallScript                 ; 9802
    lda  #$5C                       ; 9805
    jsr  CallScript                 ; 9807
    lda  #$5E                       ; 980A
    jsr  CallScript                 ; 980C
    lda  #$60                       ; 980F
    jsr  CallScript                 ; 9811
    lda  #$62                       ; 9814
    jsr  CallScript                 ; 9816
    lda  #$64                       ; 9819
    jsr  CallScript                 ; 981B
    lda  #$66                       ; 981E
    jsr  CallScript                 ; 9820
    rts                             ; 9823

MapField_23:
    lda  #$68                       ; 9824
    jsr  CallScript                 ; 9826
    lda  #$8A                       ; 9829
    jsr  CallScript                 ; 982B
    lda  #$8B                       ; 982E
    jsr  CallScript                 ; 9830
    rts                             ; 9833

MapField_24:
    lda  #$69                       ; 9834
    jsr  CallScript                 ; 9836
    lda  #$6A                       ; 9839
    jsr  CallScript                 ; 983B
    lda  #$6B                       ; 983E
    jsr  CallScript                 ; 9840
    lda  #$16                       ; 9843
    jsr  CallEvent                  ; 9845
    rts                             ; 9848

MapField_25:
    lda  #$6C                       ; 9849
    jsr  CallScript                 ; 984B
    lda  #$6D                       ; 984E
    jsr  CallScript                 ; 9850
    lda  #$6E                       ; 9853
    jsr  CallScript                 ; 9855
    lda  #$6F                       ; 9858
    jsr  CallScript                 ; 985A
    lda  #$86                       ; 985D
    jsr  CallScript                 ; 985F
    lda  #$87                       ; 9862
    jsr  CallScript                 ; 9864
    lda  #$89                       ; 9867
    jsr  CallScript                 ; 9869
    rts                             ; 986C

MapField_26:
    rts                             ; 986D

MapField_27:
    lda  #$71                       ; 986E
    jsr  CallScript                 ; 9870
    lda  #$73                       ; 9873
    jsr  CallScript                 ; 9875
    lda  #$74                       ; 9878
    jsr  CallScript                 ; 987A
    lda  #$75                       ; 987D
    jsr  CallScript                 ; 987F
    lda  #$76                       ; 9882
    jsr  CallScript                 ; 9884
    rts                             ; 9887

MapField_28:
    lda  #$72                       ; 9888
    jsr  CallScript                 ; 988A
    rts                             ; 988D

MapField_29:
    lda  #$8D                       ; 988E
    jsr  CallScript                 ; 9890
    lda  #$8E                       ; 9893
    jsr  CallScript                 ; 9895
    lda  #$8F                       ; 9898
    jsr  CallScript                 ; 989A
    lda  #$90                       ; 989D
    jsr  CallScript                 ; 989F
    lda  #$91                       ; 98A2
    jsr  CallScript                 ; 98A4
    lda  #$92                       ; 98A7
    jsr  CallScript                 ; 98A9
    lda  #$93                       ; 98AC
    jsr  CallScript                 ; 98AE
    lda  #$94                       ; 98B1
    jsr  CallScript                 ; 98B3
    lda  #$95                       ; 98B6
    jsr  CallScript                 ; 98B8
    lda  #$96                       ; 98BB
    jsr  CallScript                 ; 98BD
    lda  #$97                       ; 98C0
    jsr  CallScript                 ; 98C2
    rts                             ; 98C5

MapField_2A:
    lda  #$98                       ; 98C6
    jsr  CallScript                 ; 98C8
    rts                             ; 98CB

MapField_2B:
    rts                             ; 98CC

MapField_2C:
    lda  #$9D                       ; 98CD
    jsr  CallScript                 ; 98CF
    lda  #$9F                       ; 98D2
    jsr  CallScript                 ; 98D4
    rts                             ; 98D7

MapField_2D:
    lda  #$A1                       ; 98D8
    jsr  CallScript                 ; 98DA
    rts                             ; 98DD

MapField_2E:
    rts                             ; 98DE

MapField_2F:
    lda  #$A2                       ; 98DF
    jsr  CallScript                 ; 98E1
    lda  #$A3                       ; 98E4
    jsr  CallScript                 ; 98E6
    rts                             ; 98E9

MapField_30:
    rts                             ; 98EA

MapField_31:
    lda  #$A4                       ; 98EB
    jsr  CallScript                 ; 98ED
    lda  #$A5                       ; 98F0
    jsr  CallScript                 ; 98F2
    rts                             ; 98F5

MapField_32:
    lda  #$A8                       ; 98F6
    jsr  CallScript                 ; 98F8
    lda  #$A9                       ; 98FB
    jsr  CallScript                 ; 98FD
    lda  #$AA                       ; 9900
    jsr  CallScript                 ; 9902
    lda  #$AB                       ; 9905
    jsr  CallScript                 ; 9907
    lda  #$B2                       ; 990A
    jsr  CallScript                 ; 990C
    rts                             ; 990F

MapField_33:
    lda  #$AC                       ; 9910
    jsr  CallScript                 ; 9912
    lda  #$AD                       ; 9915
    jsr  CallScript                 ; 9917
    lda  #$AE                       ; 991A
    jsr  CallScript                 ; 991C
    lda  #$AF                       ; 991F
    jsr  CallScript                 ; 9921
    lda  #$B0                       ; 9924
    jsr  CallScript                 ; 9926
    lda  #$B1                       ; 9929
    jsr  CallScript                 ; 992B
    rts                             ; 992E

MapField_34:
    lda  #$B3                       ; 992F
    jsr  CallScript                 ; 9931
    lda  #$B4                       ; 9934
    jsr  CallScript                 ; 9936
    lda  #$B5                       ; 9939
    jsr  CallScript                 ; 993B
    rts                             ; 993E

MapField_35:
    lda  #$B6                       ; 993F
    jsr  CallScript                 ; 9941
    lda  #$D6                       ; 9944
    jsr  CallScript                 ; 9946
    rts                             ; 9949

MapField_36:
    lda  #$B7                       ; 994A
    jsr  CallScript                 ; 994C
    lda  #$BB                       ; 994F
    jsr  CallScript                 ; 9951
    lda  #$D7                       ; 9954
    jsr  CallScript                 ; 9956
    lda  #$D8                       ; 9959
    jsr  CallScript                 ; 995B
    lda  #$D9                       ; 995E
    jsr  CallScript                 ; 9960
    lda  #$DA                       ; 9963
    jsr  CallScript                 ; 9965
    lda  #$DB                       ; 9968
    jsr  CallScript                 ; 996A
    rts                             ; 996D

MapField_37:
    lda  #$DC                       ; 996E
    jsr  CallScript                 ; 9970
    rts                             ; 9973

MapField_38:
    rts                             ; 9974

MapField_39:
    lda  #$C0                       ; 9975
    jsr  CallScript                 ; 9977
    rts                             ; 997A

MapField_3A:
    rts                             ; 997B

MapField_3B:
    lda  #$C1                       ; 997C
    jsr  CallScript                 ; 997E
    lda  #$C2                       ; 9981
    jsr  CallScript                 ; 9983
    lda  #$C3                       ; 9986
    jsr  CallScript                 ; 9988
    lda  #$C5                       ; 998B
    jsr  CallScript                 ; 998D
    lda  #$C6                       ; 9990
    jsr  CallScript                 ; 9992
    lda  #$C7                       ; 9995
    jsr  CallScript                 ; 9997
    lda  #$C8                       ; 999A
    jsr  CallScript                 ; 999C
    lda  #$CD                       ; 999F
    jsr  CallScript                 ; 99A1
    lda  #$CE                       ; 99A4
    jsr  CallScript                 ; 99A6
    lda  #$CF                       ; 99A9
    jsr  CallScript                 ; 99AB
    rts                             ; 99AE

MapField_3C:
    lda  #$C9                       ; 99AF
    jsr  CallScript                 ; 99B1
    lda  #$CA                       ; 99B4
    jsr  CallScript                 ; 99B6
    rts                             ; 99B9

MapField_3D:
    lda  #$CB                       ; 99BA
    jsr  CallScript                 ; 99BC
    lda  #$CC                       ; 99BF
    jsr  CallScript                 ; 99C1
    rts                             ; 99C4

MapField_3E:
    rts                             ; 99C5

MapField_3F:
    rts                             ; 99C6

MapField_40:
    lda  #$D1                       ; 99C7
    jsr  CallScript                 ; 99C9
    rts                             ; 99CC

    .byte $A9,$DD,$20,$7D,$9F,$60                                   ; 99CD
MapField_42:
    rts                             ; 99D3

MapField_43:
    lda  #$DF                       ; 99D4
    jsr  CallScript                 ; 99D6
    lda  #$E0                       ; 99D9
    jsr  CallScript                 ; 99DB
    lda  #$E1                       ; 99DE
    jsr  CallScript                 ; 99E0
    lda  #$E2                       ; 99E3
    jsr  CallScript                 ; 99E5
    lda  #$E5                       ; 99E8
    jsr  CallScript                 ; 99EA
    lda  #$E7                       ; 99ED
    jsr  CallScript                 ; 99EF
    lda  #$E8                       ; 99F2
    jsr  CallScript                 ; 99F4
    lda  #$E9                       ; 99F7
    jsr  CallScript                 ; 99F9
    lda  #$EA                       ; 99FC
    jsr  CallScript                 ; 99FE
    lda  #$EC                       ; 9A01
    jsr  CallScript                 ; 9A03
    jsr  BoneDigCheck                    ; 9A06
    rts                             ; 9A09

MapField_44:
    lda  #$EE                       ; 9A0A
    jsr  CallScript                 ; 9A0C
    rts                             ; 9A0F

MapField_45:
    rts                             ; 9A10

MapField_46:
    lda  #$F0                       ; 9A11
    jsr  CallScript                 ; 9A13
    rts                             ; 9A16

MapField_47:
    lda  #$F4                       ; 9A17
    jsr  CallScript                 ; 9A19
    lda  #$F7                       ; 9A1C
    jsr  CallScript                 ; 9A1E
    lda  #$F9                       ; 9A21
    jsr  CallScript                 ; 9A23
    rts                             ; 9A26

MapField_48:
    rts                             ; 9A27

MapField_49:
    lda  #$FA                       ; 9A28
    jsr  CallScript                 ; 9A2A
    lda  #$FB                       ; 9A2D
    jsr  CallScript                 ; 9A2F
    lda  #$FC                       ; 9A32
    jsr  CallScript                 ; 9A34
    rts                             ; 9A37

MapField_4A:
    lda  #$FD                       ; 9A38
    jsr  CallScript                 ; 9A3A
    rts                             ; 9A3D

MapField_4B:
    lda  #$FF                       ; 9A3E
    jsr  CallScript                 ; 9A40
    rts                             ; 9A43

MapField_4C:
    lda  #$0F                       ; 9A44
    jsr  CallScript                 ; 9A46
    lda  #$10                       ; 9A49
    jsr  TestFlag                   ; 9A4B
    bcc  @skip2                     ; 9A4E
    dec  stage_counter              ; 9A50
    bne  @skip                      ; 9A53
    lda  #$10                       ; 9A55
    jsr  ClearFlag                  ; 9A57
    inc  stage_counter              ; 9A5A
    bne  @skip2                     ; 9A5D
@skip:
    lda  #$10                       ; 9A5F
    jsr  CallScript                 ; 9A61
    rts                             ; 9A64

@skip2:
    lda  #$11                       ; 9A65
    jsr  CallScript                 ; 9A67
    lda  #$10                       ; 9A6A
    jsr  TestFlag                   ; 9A6C
    bcc  @done                      ; 9A6F
    inc  stage_counter              ; 9A71
    lda  stage_counter              ; 9A74
    cmp  #$08                       ; 9A77
    bcc  @skip3                     ; 9A79
    dec  stage_counter              ; 9A7B
    lda  #$10                       ; 9A7E
    jsr  ClearFlag                  ; 9A80
    rts                             ; 9A83

@skip3:
    lda  #$12                       ; 9A84
    jsr  CallScript                 ; 9A86
@done:
    rts                             ; 9A89

MapField_4D:
    rts                             ; 9A8A

MapField_4E:
    rts                             ; 9A8B

MapField_4F:
    lda  #$70                       ; 9A8C
    jsr  CallScript                 ; 9A8E
    rts                             ; 9A91

MapField_50:
    rts                             ; 9A92

MapField_51:
    rts                             ; 9A93

MapField_52:
    lda  #$7A                       ; 9A94
    jsr  CallScript                 ; 9A96
    rts                             ; 9A99

MapField_53:
    rts                             ; 9A9A

    .byte $60                                                       ; 9A9B
MapField_55:
    rts                             ; 9A9C

MapField_56:
    lda  #$D4                       ; 9A9D
    jsr  CallScript                 ; 9A9F
    lda  #$D5                       ; 9AA2
    jsr  CallScript                 ; 9AA4
    rts                             ; 9AA7

MapField_57:
    lda  #$DE                       ; 9AA8
    jsr  CallScript                 ; 9AAA
    rts                             ; 9AAD

MapField_58:
    lda  #$E3                       ; 9AAE
    jsr  CallScript                 ; 9AB0
    lda  #$E4                       ; 9AB3
    jsr  CallScript                 ; 9AB5
    rts                             ; 9AB8

MapField_59:
    rts                             ; 9AB9

MapField_5A:
    lda  #$15                       ; 9ABA
    jsr  CallEvent                  ; 9ABC
    rts                             ; 9ABF

MapField_5B:
    rts                             ; 9AC0

MapField_5C:
    lda  #$14                       ; 9AC1
    jsr  CallScript                 ; 9AC3
    lda  #$15                       ; 9AC6
    jsr  CallScript                 ; 9AC8
    lda  #$16                       ; 9ACB
    jsr  CallScript                 ; 9ACD
    lda  #$17                       ; 9AD0
    jsr  CallScript                 ; 9AD2
    rts                             ; 9AD5

MapField_5D:
    rts                             ; 9AD6

MapField_5E:
    rts                             ; 9AD7

MapField_5F:
    rts                             ; 9AD8

MapField_60:
    rts                             ; 9AD9

MapField_61:
    lda  #$26                       ; 9ADA
    jsr  CallScript                 ; 9ADC
    lda  #$82                       ; 9ADF
    jsr  CallScript                 ; 9AE1
    lda  #$17                       ; 9AE4
    jsr  CallEvent                  ; 9AE6
    rts                             ; 9AE9

MapField_62:
    rts                             ; 9AEA

MapField_63:
    rts                             ; 9AEB

MapField_64:
    rts                             ; 9AEC

MapField_65:
    rts                             ; 9AED

MapField_66:
    lda  #$27                       ; 9AEE
    jsr  CallScript                 ; 9AF0
    lda  #$28                       ; 9AF3
    jsr  CallScript                 ; 9AF5
    lda  #$81                       ; 9AF8
    jsr  CallScript                 ; 9AFA
    lda  #$83                       ; 9AFD
    jsr  CallScript                 ; 9AFF
    lda  #$0B                       ; 9B02
    jsr  CallEvent                  ; 9B04
    rts                             ; 9B07

MapField_67:
    lda  #$84                       ; 9B08
    jsr  CallScript                 ; 9B0A
    rts                             ; 9B0D

MapField_68:
    lda  #$04                       ; 9B0E
    jsr  CallEvent                  ; 9B10
    lda  #$05                       ; 9B13
    jsr  CallEvent                  ; 9B15
    lda  #$06                       ; 9B18
    jsr  CallEvent                  ; 9B1A
    rts                             ; 9B1D

MapField_69:
    rts                             ; 9B1E

MapField_6A:
    lda  #$07                       ; 9B1F
    jsr  CallEvent                  ; 9B21
    lda  #$08                       ; 9B24
    jsr  CallEvent                  ; 9B26
    rts                             ; 9B29

MapField_6B:
    rts                             ; 9B2A

MapField_6C:
    lda  #$30                       ; 9B2B
    jsr  CallScript                 ; 9B2D
    rts                             ; 9B30

MapField_6D:
    lda  #$31                       ; 9B31
    jsr  CallScript                 ; 9B33
    lda  #$32                       ; 9B36
    jsr  CallScript                 ; 9B38
    lda  #$33                       ; 9B3B
    jsr  CallScript                 ; 9B3D
    rts                             ; 9B40

MapField_6E:
    rts                             ; 9B41

MapField_6F:
    rts                             ; 9B42

MapField_70:
    rts                             ; 9B43

MapField_71:
    rts                             ; 9B44

MapField_72:
    rts                             ; 9B45

MapField_73:
    rts                             ; 9B46

MapField_74:
    rts                             ; 9B47

MapField_75:
    lda  #$9C                       ; 9B48
    jsr  CallScript                 ; 9B4A
    lda  #$99                       ; 9B4D
    jsr  CallScript                 ; 9B4F
    rts                             ; 9B52

MapField_76:
    rts                             ; 9B53

MapField_77:
    rts                             ; 9B54

MapField_78:
    rts                             ; 9B55

MapField_79:
    rts                             ; 9B56

MapField_7A:
    rts                             ; 9B57

MapField_7B:
    rts                             ; 9B58

MapField_7C:
    rts                             ; 9B59

MapField_7D:
    rts                             ; 9B5A

MapField_7E:
    rts                             ; 9B5B

MapField_7F:
    rts                             ; 9B5C

MapField_80:
    rts                             ; 9B5D

MapField_81:
    rts                             ; 9B5E

MapField_82:
    lda  #$BC                       ; 9B5F
    jsr  CallScript                 ; 9B61
    rts                             ; 9B64

MapField_54:
    lda  #$BD                       ; 9B65
    jsr  CallScript                 ; 9B67
MapField_83:
    rts                             ; 9B6A

MapField_84:
    rts                             ; 9B6B

MapField_85:
    lda  #$10                       ; 9B6C
    jsr  CallEvent                  ; 9B6E
    rts                             ; 9B71

MapField_86:
    lda  #$BF                       ; 9B72
    jsr  CallScript                 ; 9B74
    lda  #$BE                       ; 9B77
    jsr  CallScript                 ; 9B79
    rts                             ; 9B7C

MapField_87:
    rts                             ; 9B7D

MapField_88:
    rts                             ; 9B7E

MapField_89:
    rts                             ; 9B7F

MapField_8A:
    rts                             ; 9B80

MapField_8B:
    rts                             ; 9B81

MapField_8C:
    rts                             ; 9B82

MapField_8D:
    lda  #$C4                       ; 9B83
    jsr  CallScript                 ; 9B85
    rts                             ; 9B88

MapField_8E:
    rts                             ; 9B89

    .byte $60                                                       ; 9B8A
MapField_90:
    rts                             ; 9B8B

MapField_91:
    rts                             ; 9B8C

MapField_92:
    rts                             ; 9B8D

MapField_93:
    rts                             ; 9B8E

MapField_94:
    rts                             ; 9B8F

MapField_95:
    rts                             ; 9B90

MapField_96:
    rts                             ; 9B91

MapField_97:
    rts                             ; 9B92

MapField_98:
    rts                             ; 9B93

MapField_99:
    rts                             ; 9B94

MapField_9A:
    rts                             ; 9B95

MapField_9B:
    rts                             ; 9B96

MapField_9C:
    lda  #$D0                       ; 9B97
    jsr  CallScript                 ; 9B99
    lda  #$D3                       ; 9B9C
    jsr  CallScript                 ; 9B9E
    rts                             ; 9BA1

MapField_9D:
    lda  #$D2                       ; 9BA2
    jsr  CallScript                 ; 9BA4
    rts                             ; 9BA7

MapFieldRts_9BA8:
    .res 16, $60                                                    ; 9BA8
MapField_9F:
    rts                             ; 9BB8

MapField_A0:
    rts                             ; 9BB9

MapField_A1:
    rts                             ; 9BBA

MapField_A2:
    rts                             ; 9BBB

MapFieldRts_9BBC:
    .byte $60,$60,$60,$60,$60,$60                                   ; 9BBC
MapField_A4:
    rts                             ; 9BC2

MapField_A5:
    lda  #$63                       ; 9BC3
    jsr  CallEvent                  ; 9BC5
    rts                             ; 9BC8

MapField_A3:
    lda  #$F1                       ; 9BC9
    jsr  CallScript                 ; 9BCB
    lda  #$F2                       ; 9BCE
    jsr  CallScript                 ; 9BD0
    lda  #$F3                       ; 9BD3
    jsr  CallScript                 ; 9BD5
    lda  #$F6                       ; 9BD8
    jsr  CallScript                 ; 9BDA
    rts                             ; 9BDD

MapField_9E:
    rts                             ; 9BDE

MapFieldRts_9BDF:
    .byte $60,$60,$60,$60,$60,$60,$60,$60,$60,$60,$60,$60           ; 9BDF
; per-map code: table 9C11 by $89 (maps < 80)
MapHandler:
    lda  zp_map_id                  ; 9BEB
    cmp  #$80                       ; 9BED
    bcs  @skip                      ; 9BEF
    asl  a                          ; 9BF1
    tay                             ; 9BF2
    lda  MapHandlerTable,y          ; 9BF3
    sta  $02                        ; 9BF6
    lda  MapHandlerTable+1,y        ; 9BF8
    sta  $03                        ; 9BFB
    jmp  ($02)                      ; 9BFD

@skip:
    sbc  #$80                       ; 9C00
    asl  a                          ; 9C02
    tay                             ; 9C03
    lda  MapHandlerTableHi,y        ; 9C04
    sta  $02                        ; 9C07
    lda  MapHandlerTableHi+1,y      ; 9C09
    sta  $03                        ; 9C0C
    jmp  ($02)                      ; 9C0E

; per-map field code, maps 00-7F (MapHandlerTableHi: 80+)
MapHandlerTable:
    .word MapField_00, MapField_01, MapField_02, MapField_03        ; 9C11
    .word MapField_04, MapField_05, MapField_06, Map07Handler       ; 9C19
    .word MapField_08, MapField_09, MapField_0A, MapField_0B        ; 9C21
    .word MapField_0C, MapField_0D, MapField_0E, MapField_0F        ; 9C29
    .word MapField_10, MapField_11, MapField_12, MapField_13        ; 9C31
    .word MapField_14, MapField_15, MapField_16, MapField_17        ; 9C39
    .word MapField_18, MapField_19, MapField_1A, MapField_1B        ; 9C41
    .word MapField_1C, MapField_1D, MapField_1E, MapField_1F        ; 9C49
    .word MapField_20, MapField_21, MapField_22, MapField_23        ; 9C51
    .word MapField_24, MapField_25, MapField_26, MapField_27        ; 9C59
    .word MapField_28, MapField_29, MapField_2A, MapField_2B        ; 9C61
    .word MapField_2C, MapField_2D, MapField_2E, MapField_2F        ; 9C69
    .word MapField_30, MapField_31, MapField_32, MapField_33        ; 9C71
    .word MapField_34, MapField_35, MapField_36, MapField_37        ; 9C79
    .word MapField_38, MapField_39, MapField_3A, MapField_3B        ; 9C81
    .word MapField_3C, MapField_3D, MapField_3E, MapField_3F        ; 9C89
    .word MapField_40, MapField_41, MapField_42, MapField_43        ; 9C91
    .word MapField_44, MapField_45, MapField_46, MapField_47        ; 9C99
    .word MapField_48, MapField_49, MapField_4A, MapField_4B        ; 9CA1
    .word MapField_4C, MapField_4D, MapField_4E, MapField_4F        ; 9CA9
    .word MapField_50, MapField_51, MapField_52, MapField_53        ; 9CB1
    .word MapField_54, MapField_55, MapField_56, MapField_57        ; 9CB9
    .word MapField_58, MapField_59, MapField_5A, MapField_5B        ; 9CC1
    .word MapField_5C, MapField_5D, MapField_5E, MapField_5F        ; 9CC9
    .word MapField_60, MapField_61, MapField_62, MapField_63        ; 9CD1
    .word MapField_64, MapField_65, MapField_66, MapField_67        ; 9CD9
    .word MapField_68, MapField_69, MapField_6A, MapField_6B        ; 9CE1
    .word MapField_6C, MapField_6D, MapField_6E, MapField_6F        ; 9CE9
    .word MapField_70, MapField_71, MapField_72, MapField_73        ; 9CF1
    .word MapField_74, MapField_75, MapField_76, MapField_77        ; 9CF9
    .word MapField_78, MapField_79, MapField_7A, MapField_7B        ; 9D01
    .word MapField_7C, MapField_7D, MapField_7E, MapField_7F        ; 9D09
; per-map handler pointers for maps 80-FF (9C11 = maps 00-7F)
MapHandlerTableHi:
    .word MapField_80, MapField_81, MapField_82, MapField_83        ; 9D11
    .word MapField_84, MapField_85, MapField_86, MapField_87        ; 9D19
    .word MapField_88, MapField_89, MapField_8A, MapField_8B        ; 9D21
    .word MapField_8C, MapField_8D, MapField_8E, MapField_8F        ; 9D29
    .word MapField_90, MapField_91, MapField_92, MapField_93        ; 9D31
    .word MapField_94, MapField_95, MapField_96, MapField_97        ; 9D39
    .word MapField_98, MapField_99, MapField_9A, MapField_9B        ; 9D41
    .word MapField_9C, MapField_9D, MapField_9E, MapField_9F        ; 9D49
    .word MapField_A0, MapField_A1, MapField_A2, MapField_A3        ; 9D51
    .word MapField_A4, MapField_A5                                  ; 9D59
    .word MapFieldRts_9BA8, MapFieldRts_9BA8+1, MapFieldRts_9BA8+2, MapFieldRts_9BA8+3; 9D5D
    .word MapFieldRts_9BA8+4, MapFieldRts_9BA8+5, MapFieldRts_9BA8+6, MapFieldRts_9BA8+7; 9D65
    .word MapFieldRts_9BA8+8, MapFieldRts_9BA8+9, MapFieldRts_9BA8+10, MapFieldRts_9BA8+11; 9D6D
    .word MapFieldRts_9BA8+12, MapFieldRts_9BA8+13, MapFieldRts_9BA8+14, MapFieldRts_9BA8+15; 9D75
    .word MapField_9F, MapField_A0, MapField_A1, MapField_A2    ; 9D7D
    .word MapFieldRts_9BBC, MapField_9E, MapFieldRts_9BDF, MapFieldRts_9BDF+1; 9D85
    .word MapFieldRts_9BDF+2, MapFieldRts_9BDF+3, MapFieldRts_9BDF+4, MapFieldRts_9BDF+5; 9D8D
    .word MapFieldRts_9BDF+6, MapFieldRts_9BDF+7, MapFieldRts_9BDF+8, MapFieldRts_9BDF+9; 9D95
    .word MapFieldRts_9BDF+10, MapFieldRts_9BDF+11              ; 9D9D
MapField01Ladder:
    lda  #$00                       ; 9DA1
    sta  zp_dialogue_set            ; 9DA3
    lda  #$FC                       ; 9DA5
    jsr  FarDrawMessage             ; 9DA7
    lda  #$22                       ; 9DAA
    sta  $07                        ; 9DAC
    lda  #$18                       ; 9DAE
    sta  $08                        ; 9DB0
    lda  #$0E                       ; 9DB2
    sta  $09                        ; 9DB4
@loop:
    ldx  #$08                       ; 9DB6
    jsr  WaitXFrames                ; 9DB8
    lda  $09                        ; 9DBB
    jsr  QueueLadderRows                    ; 9DBD
    lda  $08                        ; 9DC0
    clc                             ; 9DC2
    adc  #$20                       ; 9DC3
    sta  $08                        ; 9DC5
    lda  $07                        ; 9DC7
    adc  #$00                       ; 9DC9
    sta  $07                        ; 9DCB
    dec  $09                        ; 9DCD
    bne  @loop                      ; 9DCF
    rts                             ; 9DD1

QueueLadderRows:
    sta  vram_queue                 ; 9DD2
    asl  a                          ; 9DD5
    sta  $06                        ; 9DD6
    lda  #$00                       ; 9DD8
    sta  $0A                        ; 9DDA
    sta  $0B                        ; 9DDC
    ldy  #$00                       ; 9DDE
    ldx  #$01                       ; 9DE0
@loop:
    lda  #$02                       ; 9DE2
    sta  vram_queue,x               ; 9DE4
    inx                             ; 9DE7
    lda  $08                        ; 9DE8
    clc                             ; 9DEA
    adc  $0B                        ; 9DEB
    sta  $0701,x                    ; 9DED
    lda  $07                        ; 9DF0
    adc  $0A                        ; 9DF2
    sta  vram_queue,x               ; 9DF4
    inx                             ; 9DF7
    inx                             ; 9DF8
    lda  LadderStripTiles,y                    ; 9DF9
    iny                             ; 9DFC
    sta  vram_queue,x               ; 9DFD
    inx                             ; 9E00
    lda  LadderStripTiles,y                    ; 9E01
    iny                             ; 9E04
    sta  vram_queue,x               ; 9E05
    inx                             ; 9E08
    lda  $0B                        ; 9E09
    clc                             ; 9E0B
    adc  #$20                       ; 9E0C
    sta  $0B                        ; 9E0E
    lda  $0A                        ; 9E10
    adc  #$00                       ; 9E12
    sta  $0A                        ; 9E14
    cpy  $06                        ; 9E16
    bcc  @loop                      ; 9E18
    lda  #$FF                       ; 9E1A
    sta  zp_vram_queue_on           ; 9E1C
    jsr  WaitNMI                    ; 9E1E
    rts                             ; 9E21

; ladder strip tiles, 2 per row from the bottom row up (QueueLadderRows queues A rows, 32 bytes apart in VRAM): an end piece then a repeating pair
LadderStripTiles:
    .byte $2B,$2C                                               ; 9E22 row 0
    .byte $2D,$2E                                               ; 9E24 row 1
    .byte $30,$31                                               ; 9E26 row 2
    .byte $32,$33                                               ; 9E28 row 3
    .byte $34,$35                                               ; 9E2A row 4
    .byte $32,$33                                               ; 9E2C row 5
    .byte $34,$35                                               ; 9E2E row 6
    .byte $32,$33                                               ; 9E30 row 7
    .byte $34,$35                                               ; 9E32 row 8
    .byte $32,$33                                               ; 9E34 row 9
    .byte $34,$35                                               ; 9E36 row 10
    .byte $32,$33                                               ; 9E38 row 11
    .byte $34,$35                                               ; 9E3A row 12
    .byte $32,$33                                               ; 9E3C row 13
    .byte $34,$35                                               ; 9E3E row 14
BoneDigCheck:
    lda  #$D1                       ; 9E40
    jsr  TestFlag                   ; 9E42
    bcs  BoneDigMark                ; 9E45
    rts                             ; 9E47

; Bone Village: A on a dig spot sets its flag (D3..E1) for 100 gil; at most 5
BoneDigMark:
    lda  $55                        ; 9E48
    bne  @skip                      ; 9E4A
    rts                             ; 9E4C

@skip:
    lda  #$00                       ; 9E4D
    sta  $0B                        ; 9E4F
    lda  #$D3                       ; 9E51
    sta  $07                        ; 9E53
@loop:
    lda  $07                        ; 9E55
    jsr  TestFlag                   ; 9E57
    bcc  @skip2                     ; 9E5A
    inc  $0B                        ; 9E5C
@skip2:
    inc  $07                        ; 9E5E
    lda  $07                        ; 9E60
    cmp  #$E2                       ; 9E62
    bcc  @loop                      ; 9E64
    lda  $0B                        ; 9E66
    cmp  #$05                       ; 9E68
    bcc  @skip3                     ; 9E6A
    rts                             ; 9E6C

@skip3:
    lda  $0304                      ; 9E6D
    clc                             ; 9E70
    adc  zp_cam_x_lo                ; 9E71
    sta  $08                        ; 9E73
    lda  $0305                      ; 9E75
    adc  zp_cam_x_hi                ; 9E78
    sta  $07                        ; 9E7A
    lda  $0306                      ; 9E7C
    clc                             ; 9E7F
    adc  zp_cam_y_lo                ; 9E80
    sta  $0A                        ; 9E82
    lda  $0307                      ; 9E84
    adc  zp_cam_y_hi                ; 9E87
    sta  $09                        ; 9E89
    lda  #$00                       ; 9E8B
    sta  $06                        ; 9E8D
@loop2:
    lda  $06                        ; 9E8F
    asl  a                          ; 9E91
    asl  a                          ; 9E92
    adc  $06                        ; 9E93
    tax                             ; 9E95
    lda  BoneDigSpots,x             ; 9E96
    jsr  TestFlag                   ; 9E99
    bcs  @skip4                     ; 9E9C
    lda  $06                        ; 9E9E
    asl  a                          ; 9EA0
    asl  a                          ; 9EA1
    adc  $06                        ; 9EA2
    tax                             ; 9EA4
    lda  BoneDigSpotXHi,x                    ; 9EA5
    cmp  $07                        ; 9EA8
    bne  @skip4                     ; 9EAA
    lda  BoneDigSpotXLo,x                    ; 9EAC
    cmp  $08                        ; 9EAF
    bne  @skip4                     ; 9EB1
    lda  BoneDigSpotYHi,x                    ; 9EB3
    cmp  $09                        ; 9EB6
    bne  @skip4                     ; 9EB8
    lda  BoneDigSpotYLo,x                    ; 9EBA
    cmp  $0A                        ; 9EBD
    bne  @skip4                     ; 9EBF
    lda  gil                        ; 9EC1
    sec                             ; 9EC4
    sbc  #$64                       ; 9EC5
    lda  gil+1                      ; 9EC7
    sbc  #$00                       ; 9ECA
    lda  gil+2                      ; 9ECC
    sbc  #$00                       ; 9ECF
    bcc  @skip5                     ; 9ED1
    lda  gil                        ; 9ED3
    sec                             ; 9ED6
    sbc  #$64                       ; 9ED7
    sta  gil                        ; 9ED9
    lda  gil+1                      ; 9EDC
    sbc  #$00                       ; 9EDF
    sta  gil+1                      ; 9EE1
    lda  gil+2                      ; 9EE4
    sbc  #$00                       ; 9EE7
    sta  gil+2                      ; 9EE9
    lda  BoneDigSpots,x             ; 9EEC
    jsr  SetFlag                    ; 9EEF
    jsr  BoneDigMarker                    ; 9EF2
    rts                             ; 9EF5

@skip4:
    inc  $06                        ; 9EF6
    lda  $06                        ; 9EF8
    cmp  #$0F                       ; 9EFA
    bcc  @loop2                     ; 9EFC
    rts                             ; 9EFE

@skip5:
    lda  #$0E                       ; 9EFF
    sta  zp_dialogue_set            ; 9F01
    lda  #$36                       ; 9F03
    jsr  FarDrawMessage             ; 9F05
    rts                             ; 9F08

; 15 dig spots {flag, x, y}: BoneDigMark compares the player's whole-map position with each; 9E43 charges 100 gil a dig, at most 5
; (flags D3-E1); spot DE (23,11) holds the Lunar Harp
BoneDigSpots:
    DIG_SPOT $D3, $01B0, $0030              ; 9F09
    DIG_SPOT $D4, $0140, $0040              ; 9F0E
    DIG_SPOT $D5, $0190, $0040              ; 9F13
    DIG_SPOT $D6, $01D0, $0040              ; 9F18
    DIG_SPOT $D7, $0150, $0060              ; 9F1D
    DIG_SPOT $D8, $01D0, $0070              ; 9F22
    DIG_SPOT $D9, $0160, $0080              ; 9F27
    DIG_SPOT $DA, $0130, $0090              ; 9F2C
    DIG_SPOT $DB, $01C0, $0090              ; 9F31
    DIG_SPOT $DC, $0190, $00A0              ; 9F36
    DIG_SPOT $DD, $0150, $00B0              ; 9F3B
    DIG_SPOT $DE, $0170, $00B0              ; 9F40
    DIG_SPOT $DF, $0190, $00C0              ; 9F45
    DIG_SPOT $E0, $01B0, $00B0              ; 9F4A
    DIG_SPOT $E1, $01C0, $00C0              ; 9F4F
BoneDigSpotXHi = BoneDigSpots+1
BoneDigSpotXLo = BoneDigSpots+2
BoneDigSpotYHi = BoneDigSpots+3
BoneDigSpotYLo = BoneDigSpots+4
BoneDigMarker:
    lda  $0B                        ; 9F54
    clc                             ; 9F56
    adc  #$03                       ; 9F57
    sta  $8D                        ; 9F59
    asl  a                          ; 9F5B
    asl  a                          ; 9F5C
    asl  a                          ; 9F5D
    adc  $8D                        ; 9F5E
    adc  $8D                        ; 9F60
    tay                             ; 9F62
    lda  #$05                       ; 9F63
    sta  $0301,y                    ; 9F65
    lda  $07                        ; 9F68
    sta  $0305,y                    ; 9F6A
    lda  $08                        ; 9F6D
    sta  $0304,y                    ; 9F6F
    lda  $09                        ; 9F72
    sta  $0307,y                    ; 9F74
    lda  $0A                        ; 9F77
    sta  $0306,y                    ; 9F79
    rts                             ; 9F7C

; JSR RunScript; map handlers use LDA #id / JSR CallScript (CallScript_plus1 = CallScript+1)
CallScript:
    jsr  RunScript                  ; 9F7D
    rts                             ; 9F80

; JSR RunEvent
CallEvent:
    jsr  RunEvent                   ; 9F81
    rts                             ; 9F84

Script_00:
    REQUIRE_CLEAR $01                       ; 9F85
    POS_TRIGGER $08, $0090, $0190, $00      ; 9F87
    PLACE_ACTOR $02, $02, $0180, $0060      ; 9F8E
    OP_08 $02, $10, $01                     ; 9F95
    PLACE_ACTOR $06, $02, $0180, $0060      ; 9F99
    OP_0F $00                               ; 9FA0
    OP_0E $02                               ; 9FA2
    OP_0E $06                               ; 9FA4
    OP_16 $02, $06, $11                     ; 9FA6
    OP_08 $02, $40, $00                     ; 9FAA
    OP_08 $06, $40, $00                     ; 9FAE
    OP_0E $02                               ; 9FB2
    OP_0E $06                               ; 9FB4
    OP_16 $02, $06, $44                     ; 9FB6
    MSG_LIST $00, {$01}                     ; 9FBA
    SET_FLAG $01                            ; 9FBE
    BATTLE $02, $00, $00                    ; 9FC0
    OP_0F $02                               ; 9FC4
    OP_0F $06                               ; 9FC6
    OP_0E $00                               ; 9FC8
    HIDE_ACTORS {$02, $06}                  ; 9FCA
    END_SCRIPT                              ; 9FCE
Script_01:
    REQUIRE_CLEAR $01                       ; 9FCF
    POS_TRIGGER $08, $00A0, $0190, $00      ; 9FD1
    PLACE_ACTOR $02, $02, $0180, $0050      ; 9FD8
    OP_08 $02, $10, $01                     ; 9FDF
    PLACE_ACTOR $06, $02, $0180, $0050      ; 9FE3
    OP_0F $00                               ; 9FEA
    OP_0E $02                               ; 9FEC
    OP_0E $06                               ; 9FEE
    OP_16 $02, $06, $11                     ; 9FF0
    OP_08 $02, $40, $00                     ; 9FF4
    OP_08 $06, $40, $00                     ; 9FF8
    OP_0E $02                               ; 9FFC
    OP_0E $06                               ; 9FFE
    OP_16 $02, $06, $44                     ; A000
    OP_16 $02, $06, $44                     ; A004
    MSG_LIST $00, {$01}                     ; A008
    SET_FLAG $01                            ; A00C
    BATTLE $02, $00, $00                    ; A00E
    OP_0F $02                               ; A012
    OP_0F $06                               ; A014
    OP_0E $00                               ; A016
    HIDE_ACTORS {$02, $06}                  ; A018
    END_SCRIPT                              ; A01C
Script_02:
    REQUIRE_CLEAR $02                       ; A01D
    POS_TRIGGER $08, $0090, $0170, $00      ; A01F
    SET_FLAG $02                            ; A026
    PLACE_ACTOR $02, $02, $0180, $0050      ; A028
    OP_08 $02, $10, $01                     ; A02F
    PLACE_ACTOR $06, $02, $0180, $0050      ; A033
    OP_0F $00                               ; A03A
    OP_0E $02                               ; A03C
    OP_0E $06                               ; A03E
    OP_16 $02, $06, $11                     ; A040
    OP_08 $02, $40, $00                     ; A044
    OP_08 $06, $40, $00                     ; A048
    OP_0E $06                               ; A04C
    OP_16 $02, $06, $44                     ; A04E
    OP_0F $06                               ; A052
    OP_0F $02                               ; A054
    MSG_LIST $00, {$01}                     ; A056
    BATTLE $02, $00, $00                    ; A05A
    OP_0E $00                               ; A05E
    HIDE_ACTORS {$02, $06}                  ; A060
    END_SCRIPT                              ; A064
    .byte $30,$FF                                                   ; A065
Script_03:
    REQUIRE_CLEAR $02                       ; A067
    POS_TRIGGER $08, $00A0, $0170, $00      ; A069
    PLACE_ACTOR $02, $02, $0180, $0050      ; A070
    OP_08 $02, $10, $01                     ; A077
    PLACE_ACTOR $06, $02, $0180, $0050      ; A07B
    OP_0F $00                               ; A082
    OP_0E $02                               ; A084
    OP_0E $06                               ; A086
    OP_16 $02, $06, $11                     ; A088
    OP_08 $02, $40, $00                     ; A08C
    OP_08 $06, $40, $00                     ; A090
    OP_0E $06                               ; A094
    OP_16 $02, $06, $44                     ; A096
    OP_0F $06                               ; A09A
    OP_0F $02                               ; A09C
    MSG_LIST $00, {$01}                     ; A09E
    SET_FLAG $02                            ; A0A2
    BATTLE $02, $00, $00                    ; A0A4
    OP_0E $00                               ; A0A8
    HIDE_ACTORS {$02, $06}                  ; A0AA
    END_SCRIPT                              ; A0AE
    .byte $30,$FF,$30,$30,$30,$FF                                   ; A0AF
Script_04:
    REQUIRE_CLEAR $03                       ; A0B5
    POS_TRIGGER $08, $0070, $0070, $20      ; A0B7
    WALK_TO_CELL $08, $06                          ; A0BE
    OP_08 $00, $80, $00                     ; A0C1
    MSG_LIST $00, {$03, $04, $05, $06, $07, $08}; A0C5
    PLACE_ACTOR $01, $08, $0080, $00E0      ; A0CE
    OP_08 $01, $80, $07                     ; A0D5
    MSG_LIST $00, {$09}                     ; A0D9
    OP_0F $00                               ; A0DD
    OP_08 $02, $80, $00                     ; A0DF
    OP_08 $03, $20, $00                     ; A0E3
    OP_0E $02                               ; A0E7
    OP_0E $03                               ; A0E9
    OP_16 $02, $03, $82                     ; A0EB
    OP_0F $02                               ; A0EF
    HIDE_ACTORS {$02}                       ; A0F1
    OP_08 $03, $80, $01                     ; A0F4
    HIDE_ACTORS {$03}                       ; A0F8
    OP_08 $01, $10, $01                     ; A0FB
    OP_08 $01, $80, $02                     ; A0FF
    OP_08 $01, $20, $01                     ; A103
    OP_08 $01, $40, $00                     ; A107
    MSG_LIST $00, {$0A}                     ; A10B
    OP_08 $01, $80, $01                     ; A10F
    HIDE_ACTORS {$01}                       ; A113
    OP_0E $00                               ; A116
    OP_08 $00, $80, $01                     ; A118
    OP_08 $04, $10, $00                     ; A11C
    MSG_LIST $00, {$0B}                     ; A120
    OP_08 $00, $80, $01                     ; A124
    HIDE_ACTORS {$00}                       ; A128
    OP_08 $00, $80, $01                     ; A12B
    HIDE_ACTORS {$00}                       ; A12F
    SET_FLAG $03                            ; A132
    TAKE_DOOR $03                           ; A134
    END_SCRIPT                              ; A136
Script_05:
    POS_TRIGGER $08, $0060, $00E0, $20      ; A137
    REQUIRE_CLEAR $06                       ; A13E
    MSG_RANGE $0E, $01, $01                 ; A140
    END_SCRIPT                              ; A144
Script_06:
    REQUIRE_CLEAR $06                       ; A145
    PLACE_ACTOR $02, $05, $0160, $00B0      ; A147
    PLACE_ACTOR $03, $05, $0180, $00B0      ; A14E
    POS_TRIGGER $08, $0160, $00E0, $20      ; A155
    WALK_TO_CELL $17, $0C                          ; A15C
    MSG_LIST $00, {$12, $14}                ; A15F
    OP_0E $02                               ; A164
    OP_0E $03                               ; A166
    OP_0F $00                               ; A168
    OP_08 $02, $80, $00                     ; A16A
    OP_08 $03, $80, $00                     ; A16E
    MSG_LIST $00, {$13, $15}                ; A172
    OP_08 $02, $20, $00                     ; A177
    OP_08 $03, $10, $00                     ; A17B
    OP_16 $02, $03, $21                     ; A17F
    OP_16 $02, $03, $21                     ; A183
    OP_08 $02, $80, $00                     ; A187
    OP_08 $03, $80, $00                     ; A18B
    OP_16 $02, $03, $88                     ; A18F
    OP_16 $02, $03, $88                     ; A193
    OP_16 $02, $03, $88                     ; A197
    OP_16 $02, $03, $88                     ; A19B
    OP_08 $02, $10, $00                     ; A19F
    OP_08 $03, $20, $00                     ; A1A3
    OP_16 $02, $03, $12                     ; A1A7
    OP_08 $02, $80, $00                     ; A1AB
    OP_08 $03, $80, $00                     ; A1AF
    MSG_LIST $00, {$13, $15}                ; A1B3
    OP_0E $02                               ; A1B8
    OP_0E $03                               ; A1BA
    OP_08 $02, $40, $02                     ; A1BC
    OP_08 $02, $20, $01                     ; A1C0
    OP_08 $02, $40, $02                     ; A1C4
    OP_08 $02, $10, $02                     ; A1C8
    OP_08 $02, $40, $08                     ; A1CC
    HIDE_ACTORS {$02}                       ; A1D0
    OP_08 $03, $40, $02                     ; A1D3
    OP_08 $03, $10, $01                     ; A1D7
    OP_08 $03, $40, $02                     ; A1DB
    OP_08 $03, $20, $04                     ; A1DF
    OP_08 $03, $40, $08                     ; A1E3
    HIDE_ACTORS {$03}                       ; A1E7
    OP_0F $02                               ; A1EA
    OP_0F $03                               ; A1EC
    HIDE_ACTORS {$02, $03, $05, $06, $07, $08, $09, $0A}; A1EE
    OP_0E $00                               ; A1F8
    PLACE_ACTOR $02, $02, $0060, $0040      ; A1FA
    SET_FLAG $06                            ; A201
    END_SCRIPT                              ; A203
    .byte $FF                                                       ; A204
Script_07:
    REQUIRE_CLEAR $07                       ; A205
    POS_TRIGGER $05, $0070, $0040, $00      ; A207
    SET_FLAG $07                            ; A20E
    PLACE_ACTOR $01, $02, $0070, $0040      ; A210
    OP_08 $01, $10, $01                     ; A217
    OP_08 $01, $20, $00                     ; A21B
    MSG_LIST $00, {$16, $17, $18, $19}      ; A21F
    OP_08 $01, $20, $01                     ; A226
    HIDE_ACTORS {$01}                       ; A22A
    END_SCRIPT                              ; A22D
Script_23:
    REQUIRE_SET $23                         ; A22E
    REQUIRE_CLEAR $24                       ; A230
    POS_TRIGGER $08, $0060, $0080, $20      ; A232
    SET_FLAG $24                            ; A239
    WALK_TO_CELL $07, $07                          ; A23B
    PLACE_ACTOR $01, $08, $FFFF, $FFFF      ; A23E
    OP_08 $01, $20, $01                     ; A245
    OP_08 $01, $80, $00                     ; A249
    PLACE_ACTOR $04, $08, $FFFF, $FFFF      ; A24D
    OP_08 $04, $10, $01                     ; A254
    OP_08 $04, $80, $00                     ; A258
    OP_08 $00, $80, $01                     ; A25C
    WAIT $A0                                ; A260
    FADE_OUT                                ; A262
    WAIT $32                                ; A263
    FADE_IN                                 ; A265
    FADE_IN                                 ; A266
    FADE_IN                                 ; A267
    FADE_IN                                 ; A268
    OP_08 $00, $40, $00                     ; A269
    OP_2A $00, $05                          ; A26D
    OP_08 $00, $20, $00                     ; A270
    MSG_RANGE $00, $8F, $02                 ; A274
    FADE_IN                                 ; A278
    FADE_IN                                 ; A279
    FADE_IN                                 ; A27A
    OP_2A $00, $05                          ; A27B
    OP_08 $00, $40, $00                     ; A27E
    MSG_RANGE $01, $13, $08                 ; A282
    OP_08 $00, $40, $01                     ; A286
    HIDE_ACTORS {$01, $04}                  ; A28A
    END_SCRIPT                              ; A28E
Script_09:
    REQUIRE_SET $08                         ; A28F
    POS_TRIGGER $08, $00F0, $0010, $20      ; A291
    MSG_RANGE $0E, $4F, $01                 ; A298
    OP_08 $00, $40, $00                     ; A29C
    END_SCRIPT                              ; A2A0
Script_0A:
    REQUIRE_SET $08                         ; A2A1
    REQUIRE_CLEAR $09                       ; A2A3
    POS_TRIGGER $FF, $0100, $0100, $00      ; A2A5
    OP_08 $00, $20, $00                     ; A2AC
    MSG_LIST $00, {$26, $27, $28}           ; A2B0
    OP_08 $00, $20, $01                     ; A2B6
    MSG_LIST $00, {$29, $FB, $2A}           ; A2BA
    OP_0E $02                               ; A2C0
    OP_0E $03                               ; A2C2
    OP_16 $02, $03, $41                     ; A2C4
    OP_0F $02                               ; A2C8
    OP_0F $03                               ; A2CA
    HIDE_ACTORS {$03}                       ; A2CC
    OP_08 $02, $10, $01                     ; A2CF
    HIDE_ACTORS {$02}                       ; A2D3
    OP_08 $00, $10, $00                     ; A2D6
    SET_FLAG $09                            ; A2DA
    END_SCRIPT                              ; A2DC
Script_0B:
    REQUIRE_SET $0A                         ; A2DD
    REQUIRE_CLEAR $0B                       ; A2DF
    POS_TRIGGER $05, $0060, $0050, $20      ; A2E1
    WALK_TO_CELL $06, $06                          ; A2E8
    OP_08 $03, $80, $03                     ; A2EB
    MSG_LIST $00, {$31, $32, $33, $34, $35} ; A2EF
    OP_08 $03, $40, $01                     ; A2F7
    SET_FLAG $0B                            ; A2FB
    END_SCRIPT                              ; A2FD
Script_0C:
    REQUIRE_SET $0B                         ; A2FE
    REQUIRE_CLEAR $0C                       ; A300
    POS_TRIGGER $02, $0070, $0110, $05      ; A302
    OP_08 $00, $80, $01                     ; A309
    MSG_LIST $00, {$37}                     ; A30D
    SET_FLAG $0C                            ; A311
    END_SCRIPT                              ; A313
Script_0D:
    REQUIRE_SET $0C                         ; A314
    REQUIRE_CLEAR $0D                       ; A316
    POS_TRIGGER $05, $0090, $0190, $10      ; A318
    OP_0F $00                               ; A31F
    PLACE_ACTOR $02, $02, $0080, $0150      ; A321
    OP_08 $02, $10, $01                     ; A328
    PLACE_ACTOR $06, $02, $0080, $0150      ; A32C
    OP_0E $02                               ; A333
    OP_0E $06                               ; A335
    OP_16 $02, $06, $11                     ; A337
    OP_08 $02, $40, $00                     ; A33B
    OP_08 $06, $40, $00                     ; A33F
    OP_16 $02, $06, $44                     ; A343
    OP_16 $02, $06, $44                     ; A347
    OP_16 $02, $06, $44                     ; A34B
    OP_0F $02                               ; A34F
    OP_0F $06                               ; A351
    OP_08 $00, $80, $00                     ; A353
    MSG_LIST $00, {$38, $39}                ; A357
    BATTLE $04, $00, $00                    ; A35C
    HIDE_ACTORS {$02, $06}                  ; A360
    WAIT $0A                                ; A364
    PLACE_ACTOR $02, $02, $0080, $0150      ; A366
    OP_08 $02, $10, $01                     ; A36D
    PLACE_ACTOR $06, $02, $0080, $0150      ; A371
    OP_0E $02                               ; A378
    OP_0E $06                               ; A37A
    OP_16 $02, $06, $11                     ; A37C
    OP_08 $02, $40, $00                     ; A380
    OP_08 $06, $40, $00                     ; A384
    OP_16 $02, $06, $44                     ; A388
    OP_16 $02, $06, $44                     ; A38C
    OP_16 $02, $06, $44                     ; A390
    OP_0F $02                               ; A394
    OP_0F $06                               ; A396
    BATTLE $05, $00, $00                    ; A398
    HIDE_ACTORS {$02, $06}                  ; A39C
    WAIT $0A                                ; A3A0
    PLACE_ACTOR $02, $02, $0080, $0150      ; A3A2
    OP_08 $02, $10, $01                     ; A3A9
    PLACE_ACTOR $06, $02, $0080, $0150      ; A3AD
    OP_0E $02                               ; A3B4
    OP_0E $06                               ; A3B6
    OP_16 $02, $06, $11                     ; A3B8
    OP_08 $02, $40, $00                     ; A3BC
    OP_08 $06, $40, $00                     ; A3C0
    OP_16 $02, $06, $44                     ; A3C4
    OP_16 $02, $06, $44                     ; A3C8
    OP_16 $02, $06, $44                     ; A3CC
    OP_0F $02                               ; A3D0
    OP_0F $06                               ; A3D2
    BATTLE $06, $00, $00                    ; A3D4
    MSG_LIST $00, {$3A, $3B, $3C}           ; A3D8
    OP_0E $00                               ; A3DE
    OP_0E $06                               ; A3E0
    OP_08 $00, $10, $00                     ; A3E2
    OP_16 $06, $00, $41                     ; A3E6
    OP_08 $06, $10, $00                     ; A3EA
    OP_16 $00, $06, $11                     ; A3EE
    OP_08 $02, $10, $00                     ; A3F2
    HIDE_ACTORS {$00}                       ; A3F6
    SET_FLAG $0D                            ; A3F9
    END_SCRIPT                              ; A3FB
    .byte $05,$00,$FF,$30,$30,$30                                   ; A3FC
Script_0E:
    TAKE_DOOR $00                           ; A402
    END_SCRIPT                              ; A404
Script_0F:
    POS_TRIGGER $08, $0080, $0000, $00      ; A405
    SET_FLAG $10                            ; A40C
    END_SCRIPT                              ; A40E
Script_10:
    CLEAR_FLAG $10                          ; A40F
    TAKE_DOOR $00                           ; A411
    END_SCRIPT                              ; A413
Script_11:
    POS_TRIGGER $05, $0080, $00E0, $00      ; A414
    SET_FLAG $10                            ; A41B
    END_SCRIPT                              ; A41D
Script_12:
    CLEAR_FLAG $10                          ; A41E
    TAKE_DOOR $01                           ; A420
    END_SCRIPT                              ; A422
Script_13:
    REQUIRE_CLEAR $3D                       ; A423
    POS_TRIGGER $02, $01F0, $00C0, $00      ; A425
    OP_08 $06, $40, $00                     ; A42C
    MSG_LIST $00, {$64}                     ; A430
    OP_08 $00, $20, $01                     ; A434
    END_SCRIPT                              ; A438
Script_14:
    REQUIRE_FACING $06                      ; A439
    REQUIRE_A_BUTTON                        ; A43B
    MSG_ONCE $12, $00, $03, $70, $72        ; A43C
    END_SCRIPT                              ; A442
Script_15:
    REQUIRE_FACING $04                      ; A443
    REQUIRE_A_BUTTON                        ; A445
    MSG_ONCE $13, $00, $03, $74, $FD        ; A446
    END_SCRIPT                              ; A44C
Script_16:
    REQUIRE_CLEAR $14                       ; A44D
    POS_TRIGGER $05, $00D0, $01C0, $00      ; A44F
    SET_FLAG $14                            ; A456
    OP_08 $00, $80, $04                     ; A458
    OP_08 $00, $20, $03                     ; A45C
    OP_08 $00, $80, $01                     ; A460
    OP_08 $00, $40, $00                     ; A464
    PLACE_ACTOR $01, $08, $00D0, $01C0      ; A468
    OP_08 $01, $80, $03                     ; A46F
    OP_08 $01, $20, $05                     ; A473
    OP_08 $02, $40, $00                     ; A477
    OP_08 $03, $40, $00                     ; A47B
    OP_08 $00, $20, $00                     ; A47F
    OP_08 $01, $80, $03                     ; A483
    OP_08 $02, $20, $00                     ; A487
    OP_08 $03, $20, $03                     ; A48B
    OP_08 $03, $40, $02                     ; A48F
    OP_08 $03, $10, $03                     ; A493
    OP_08 $03, $40, $00                     ; A497
    MSG_RANGE $00, $77, $02                 ; A49B
    OP_08 $01, $10, $00                     ; A49F
    MSG_LIST $00, {$79, $86}                ; A4A3
    OP_08 $01, $20, $03                     ; A4A8
    OP_08 $01, $80, $03                     ; A4AC
    OP_08 $01, $20, $03                     ; A4B0
    OP_08 $01, $80, $04                     ; A4B4
    HIDE_ACTORS {$01}                       ; A4B8
    OP_08 $03, $20, $03                     ; A4BB
    OP_08 $03, $80, $02                     ; A4BF
    OP_08 $03, $20, $03                     ; A4C3
    OP_08 $03, $80, $03                     ; A4C7
    HIDE_ACTORS {$03}                       ; A4CB
    OP_08 $06, $80, $00                     ; A4CE
    OP_0F $00                               ; A4D2
    OP_16 $04, $06, $88                     ; A4D4
    OP_16 $04, $06, $88                     ; A4D8
    OP_16 $04, $06, $88                     ; A4DC
    OP_16 $04, $06, $88                     ; A4E0
    HIDE_ACTORS {$06}                       ; A4E4
    OP_08 $04, $80, $02                     ; A4E7
    HIDE_ACTORS {$04}                       ; A4EB
    OP_08 $05, $80, $02                     ; A4EE
    OP_08 $05, $20, $02                     ; A4F2
    OP_08 $05, $80, $03                     ; A4F6
    HIDE_ACTORS {$05}                       ; A4FA
    OP_0E $00                               ; A4FD
    OP_08 $00, $20, $01                     ; A4FF
    OP_08 $00, $80, $00                     ; A503
    OP_08 $02, $40, $00                     ; A507
    MSG_RANGE $00, $87, $07                 ; A50B
    END_SCRIPT                              ; A50F
    .byte $FF                                                       ; A510
Script_C2:
    REQUIRE_SET $AC                         ; A511
    REQUIRE_CLEAR $B5                       ; A513
    POS_TRIGGER $0B, $0010, $01A0, $00      ; A515
    MSG_RANGE $0A, $B2, $01                 ; A51C
    OP_08 $00, $10, $00                     ; A520
    END_SCRIPT                              ; A524
    .res 22, $30                                                    ; A525
    .byte $FF,$FF,$8B,$8C,$8D,$FF,$0E,$00,$FF                       ; A53B
Script_17:
    REQUIRE_SET $14                         ; A544
    REQUIRE_CLEAR $15                       ; A546
    POS_TRIGGER $05, $00D0, $01C0, $00      ; A548
    MSG_LIST $00, {$FE}                     ; A54F
    OP_08 $00, $80, $01                     ; A553
    END_SCRIPT                              ; A557
Script_18:
    POS_TRIGGER $08, $00B0, $0030, $10      ; A558
    MSG_LIST $01, {$07}                     ; A55F
    END_SCRIPT                              ; A563
Script_19:
    REQUIRE_CLEAR $20                       ; A564
    POS_TRIGGER $0F, $00E0, $0060, $00      ; A566
    SET_FLAG $20                            ; A56D
    OP_08 $00, $20, $03                     ; A56F
    OP_08 $00, $10, $00                     ; A573
    PLACE_ACTOR $01, $02, $00B0, $0060      ; A577
    OP_08 $01, $10, $01                     ; A57E
    PLACE_ACTOR $02, $02, $00B0, $0060      ; A582
    OP_0F $00                               ; A589
    OP_0E $01                               ; A58B
    OP_0E $02                               ; A58D
    OP_16 $01, $02, $11                     ; A58F
    MSG_RANGE $01, $08, $05                 ; A593
    OP_08 $01, $20, $00                     ; A597
    OP_08 $02, $20, $00                     ; A59B
    OP_16 $02, $01, $22                     ; A59F
    OP_0F $02                               ; A5A3
    HIDE_ACTORS {$02}                       ; A5A5
    OP_0E $00                               ; A5A8
    OP_16 $01, $02, $22                     ; A5AA
    OP_0F $01                               ; A5AE
    HIDE_ACTORS {$01}                       ; A5B0
    OP_08 $00, $10, $02                     ; A5B3
    TAKE_DOOR $01                           ; A5B7
    END_SCRIPT                              ; A5B9
Script_1A:
    POS_TRIGGER $05, $0040, $0A40, $40      ; A5BA
    TAKE_DOOR $00                           ; A5C1
    END_SCRIPT                              ; A5C3
Script_1B:
    REQUIRE_CLEAR $21                       ; A5C4
    POS_TRIGGER $02, $0640, $0090, $00      ; A5C6
    SET_FLAG $21                            ; A5CD
    OP_0F $00                               ; A5CF
    MOVE $10, $05                           ; A5D1
    OP_0E $00                               ; A5D4
    OP_08 $00, $10, $03                     ; A5D6
    OP_08 $00, $80, $00                     ; A5DA
    MSG_RANGE $01, $0D, $04                 ; A5DE
    END_SCRIPT                              ; A5E2
    .byte $FF                                                       ; A5E3
Script_27:
    REQUIRE_CLEAR $2C                       ; A5E4
    POS_TRIGGER $08, $00C0, $0520, $00      ; A5E6
    SET_FLAG $2C                            ; A5ED
    OP_08 $01, $40, $00                     ; A5EF
    OP_0E $01                               ; A5F3
    OP_16 $00, $01, $84                     ; A5F5
    MSG_LIST $01, {$A1}                     ; A5F9
    FADE_OUT                                ; A5FD
    WAIT $32                                ; A5FE
    OP_0F $00                               ; A600
    OP_0F $01                               ; A602
    PLACE_ACTOR $00, $05, $00B0, $04E0      ; A604
    PLACE_ACTOR $01, $05, $0090, $04E0      ; A60B
    OP_0E $01                               ; A612
    OP_0E $00                               ; A614
    FADE_IN                                 ; A616
    MSG_LIST $01, {$FE, $A2}                ; A617
    OP_31 $00                               ; A61C
    OP_08 $00, $10, $01                     ; A61E
    OP_08 $00, $40, $00                     ; A622
    MSG_LIST $01, {$A3}                     ; A626
    END_SCRIPT                              ; A62A
    .byte $FF,$FF                                                   ; A62B
Script_1C:
    REQUIRE_CLEAR $23                       ; A62D
    REQUIRE_A_BUTTON                        ; A62F
    POS_TRIGGER $08, $0080, $0090, $00      ; A630
    MSG_RANGE $0E, $08, $01                 ; A637
    SET_FLAG $24                            ; A63B
    END_SCRIPT                              ; A63D
Script_1D:
    REQUIRE_CLEAR $23                       ; A63E
    REQUIRE_A_BUTTON                        ; A640
    POS_TRIGGER $08, $0080, $00F0, $00      ; A641
    MSG_RANGE $0E, $08, $01                 ; A648
    SET_FLAG $25                            ; A64C
    END_SCRIPT                              ; A64E
Script_1E:
    REQUIRE_CLEAR $23                       ; A64F
    REQUIRE_A_BUTTON                        ; A651
    POS_TRIGGER $08, $0180, $0090, $00      ; A652
    MSG_RANGE $0E, $08, $01                 ; A659
    SET_FLAG $26                            ; A65D
    END_SCRIPT                              ; A65F
Script_1F:
    REQUIRE_CLEAR $23                       ; A660
    REQUIRE_A_BUTTON                        ; A662
    POS_TRIGGER $08, $0180, $00F0, $00      ; A663
    MSG_RANGE $0E, $08, $01                 ; A66A
    SET_FLAG $27                            ; A66E
    END_SCRIPT                              ; A670
Script_20:
    REQUIRE_CLEAR $23                       ; A671
    REQUIRE_A_BUTTON                        ; A673
    POS_TRIGGER $08, $0080, $0150, $00      ; A674
    MSG_RANGE $0E, $08, $01                 ; A67B
    SET_FLAG $28                            ; A67F
    END_SCRIPT                              ; A681
Script_21:
    REQUIRE_CLEAR $23                       ; A682
    REQUIRE_A_BUTTON                        ; A684
    POS_TRIGGER $08, $0180, $0150, $00      ; A685
    MSG_RANGE $0E, $08, $01                 ; A68C
    SET_FLAG $29                            ; A690
    END_SCRIPT                              ; A692
Script_22:
    REQUIRE_CLEAR $23                       ; A693
    REQUIRE_SET $24                         ; A695
    REQUIRE_SET $25                         ; A697
    REQUIRE_SET $26                         ; A699
    REQUIRE_SET $27                         ; A69B
    REQUIRE_SET $28                         ; A69D
    REQUIRE_SET $29                         ; A69F
    SET_FLAG $23                            ; A6A1
    CLEAR_FLAG $24                          ; A6A3
    CLEAR_FLAG $25                          ; A6A5
    CLEAR_FLAG $26                          ; A6A7
    CLEAR_FLAG $27                          ; A6A9
    CLEAR_FLAG $28                          ; A6AB
    CLEAR_FLAG $29                          ; A6AD
    HIDE_ACTORS {$03, $04, $05, $06, $07, $08}; A6AF
    END_SCRIPT                              ; A6B7
Script_24:
    REQUIRE_SET $24                         ; A6B8
    REQUIRE_CLEAR $25                       ; A6BA
    POS_TRIGGER $05, $0060, $0160, $20      ; A6BC
    SET_FLAG $25                            ; A6C3
    PLACE_ACTOR $06, $08, $0060, $01D0      ; A6C5
    PLACE_ACTOR $08, $08, $0080, $01D0      ; A6CC
    WALK_TO_CELL $07, $16                          ; A6D3
    OP_08 $00, $40, $00                     ; A6D6
    OP_0E $00                               ; A6DA
    OP_08 $06, $80, $04                     ; A6DC
    OP_08 $08, $80, $04                     ; A6E0
    OP_0F $06                               ; A6E4
    OP_0F $08                               ; A6E6
    OP_0E $00                               ; A6E8
    PLACE_ACTOR $01, $05, $FFFF, $FFFF      ; A6EA
    OP_08 $01, $20, $01                     ; A6F1
    OP_08 $01, $40, $00                     ; A6F5
    PLACE_ACTOR $04, $05, $FFFF, $FFFF      ; A6F9
    OP_08 $04, $10, $01                     ; A700
    OP_08 $04, $40, $00                     ; A704
    MSG_LIST $01, {$1B, $1C}                ; A708
    PLACE_ACTOR $05, $08, $0070, $01D0      ; A70D
    OP_08 $05, $80, $04                     ; A714
    MSG_RANGE $01, $1D, $04                 ; A718
    OP_08 $00, $40, $01                     ; A71C
    MSG_RANGE $01, $21, $04                 ; A720
    OP_08 $00, $80, $01                     ; A724
    OP_08 $00, $40, $00                     ; A728
    MSG_RANGE $01, $25, $08                 ; A72C
    PLACE_ACTOR $03, $00, $0070, $0100      ; A730
    OP_0F $00                               ; A737
    OP_16 $03, $03, $44                     ; A739
    OP_16 $03, $03, $44                     ; A73D
    OP_08 $00, $80, $00                     ; A741
    OP_08 $04, $80, $00                     ; A745
    OP_08 $01, $80, $00                     ; A749
    WAIT $32                                ; A74D
    MSG_RANGE $01, $2D, $03                 ; A74F
    OP_0E $00                               ; A753
    PLACE_ACTOR $07, $05, $0090, $00F0      ; A755
    OP_08 $07, $40, $09                     ; A75C
    OP_08 $07, $20, $02                     ; A760
    OP_08 $00, $40, $00                     ; A764
    MSG_LIST $01, {$30}                     ; A768
    OP_08 $00, $40, $01                     ; A76C
    MSG_LIST $01, {$31}                     ; A770
    OP_08 $05, $80, $01                     ; A774
    HIDE_ACTORS {$05}                       ; A778
    OP_16 $06, $08, $88                     ; A77B
    OP_08 $06, $10, $01                     ; A77F
    HIDE_ACTORS {$06}                       ; A783
    OP_08 $08, $20, $01                     ; A786
    HIDE_ACTORS {$08}                       ; A78A
    OP_08 $07, $20, $07                     ; A78D
    HIDE_ACTORS {$07}                       ; A791
    OP_08 $00, $80, $00                     ; A794
    WAIT $A0                                ; A798
    MSG_RANGE $01, $32, $02                 ; A79A
    OP_08 $00, $80, $02                     ; A79E
    MSG_RANGE $01, $34, $02                 ; A7A2
    BATTLE $07, $00, $FF                    ; A7A6
    FADE_IN                                 ; A7AA
    OP_16 $03, $0A, $44                     ; A7AB
    OP_08 $00, $20, $01                     ; A7AF
    OP_08 $00, $10, $00                     ; A7B3
    OP_18 $04, $04, $04, $04, $04, $04      ; A7B7
    FADE_IN                                 ; A7BE
    TAKE_DOOR $01                           ; A7BF
    END_SCRIPT                              ; A7C1
Script_25:
    REQUIRE_SET $23                         ; A7C2
    REQUIRE_CLEAR $25                       ; A7C4
    POS_TRIGGER $05, $0060, $01D0, $20      ; A7C6
    TAKE_DOOR $02                           ; A7CD
    END_SCRIPT                              ; A7CF
Script_26:
    REQUIRE_CLEAR $2C                       ; A7D0
    REQUIRE_A_BUTTON                        ; A7D2
    REQUIRE_FACING $02                      ; A7D3
    MSG_LIST $01, {$A0}                     ; A7D5
    END_SCRIPT                              ; A7D9
    .byte $A9,$E4,$20,$7E,$9F,$A9,$E5,$20,$7E,$9F,$60               ; A7DA
MapField_41:
    lda  #$DD                       ; A7E5
    jsr  CallScript                 ; A7E7
    lda  #$E6                       ; A7EA
    jsr  CallScript+1               ; A7EC
    rts                             ; A7EF

MapField_8F:
    lda  #$E4                       ; A7F0
    jsr  CallScript+1               ; A7F2
    lda  #$E5                       ; A7F5
    jsr  CallScript+1               ; A7F7
    lda  #$E7                       ; A7FA
    jsr  CallScript+1               ; A7FC
    rts                             ; A7FF

    .res 31, $30                                                    ; A800
    .byte $FF                                                       ; A81F
Script_28:
    REQUIRE_SET $2C                         ; A820
    REQUIRE_CLEAR $2E                       ; A822
    POS_TRIGGER $FF, $0070, $0530, $01      ; A824
    OP_08 $01, $20, $02                     ; A82B
    OP_08 $01, $40, $04                     ; A82F
    MSG_LIST $01, {$A4}                     ; A833
    OP_08 $00, $80, $00                     ; A837
    MSG_LIST $01, {$A5, $A6}                ; A83B
    FADE_OUT                                ; A840
    WAIT $32                                ; A841
    OP_0F $00                               ; A843
    OP_31 $01                               ; A845
    PLACE_ACTOR $00, $05, $00B0, $04E0      ; A847
    PLACE_ACTOR $01, $05, $0090, $04E0      ; A84E
    OP_0E $00                               ; A855
    FADE_IN                                 ; A857
    END_SCRIPT                              ; A858
Script_29:
    REQUIRE_SET $2D                         ; A859
    REQUIRE_CLEAR $2E                       ; A85B
    POS_TRIGGER $0B, $0020, $0130, $01      ; A85D
    SET_FLAG $2E                            ; A864
    WALK_TO_CELL $02, $14                          ; A866
    OP_08 $00, $20, $00                     ; A869
    PLACE_ACTOR $01, $02, $0000, $0140      ; A86D
    OP_08 $01, $10, $01                     ; A874
    MSG_RANGE $01, $A8, $03                 ; A878
    OP_08 $01, $10, $01                     ; A87C
    HIDE_ACTORS {$01}                       ; A880
    MSG_RANGE $01, $AB, $01                 ; A883
    PARTY_ADD $03, $05                      ; A887
    END_SCRIPT                              ; A88A
Script_2A:
    REQUIRE_SET $2E                         ; A88B
    REQUIRE_CLEAR $2F                       ; A88D
    POS_TRIGGER $08, $0030, $0130, $00      ; A88F
    SET_FLAG $2F                            ; A896
    PLACE_ACTOR $01, $08, $0030, $0130      ; A898
    OP_08 $01, $80, $01                     ; A89F
    OP_08 $01, $40, $00                     ; A8A3
    MSG_RANGE $01, $AC, $07                 ; A8A7
    OP_08 $01, $80, $00                     ; A8AB
    OP_0E $01                               ; A8AF
    WALK_AS_PLAYER $00, $80, $03                     ; A8B1
    OP_08 $01, $10, $00                     ; A8B5
    OP_08 $00, $10, $00                     ; A8B9
    OP_16 $00, $01, $11                     ; A8BD
    OP_16 $00, $01, $11                     ; A8C1
    OP_16 $00, $01, $11                     ; A8C5
    OP_16 $00, $01, $11                     ; A8C9
    OP_16 $00, $01, $11                     ; A8CD
    WALK_AS_PLAYER $00, $10, $03                     ; A8D1
    OP_08 $00, $80, $00                     ; A8D5
    OP_08 $01, $80, $00                     ; A8D9
    WALK_AS_PLAYER $00, $80, $05                     ; A8DD
    OP_08 $01, $40, $00                     ; A8E1
    OP_08 $01, $40, $00                     ; A8E5
    OP_08 $01, $40, $00                     ; A8E9
    OP_08 $01, $40, $00                     ; A8ED
    OP_0F $01                               ; A8F1
    MSG_RANGE $01, $B5, $0B                 ; A8F3
    PLACE_ACTOR $02, $05, $00B0, $0030      ; A8F7
    OP_08 $02, $40, $01                     ; A8FE
    PLACE_ACTOR $03, $05, $00B0, $0030      ; A902
    OP_08 $00, $80, $00                     ; A909
    OP_08 $01, $80, $00                     ; A90D
    OP_0F $00                               ; A911
    OP_0E $02                               ; A913
    OP_0E $03                               ; A915
    OP_08 $02, $10, $00                     ; A917
    OP_16 $02, $03, $14                     ; A91B
    OP_08 $03, $10, $00                     ; A91F
    OP_16 $02, $03, $11                     ; A923
    OP_16 $02, $03, $11                     ; A927
    OP_16 $02, $03, $11                     ; A92B
    OP_16 $02, $03, $11                     ; A92F
    OP_16 $02, $03, $11                     ; A933
    OP_16 $02, $03, $11                     ; A937
    OP_0F $02                               ; A93B
    HIDE_ACTORS {$02}                       ; A93D
    OP_08 $03, $10, $01                     ; A940
    HIDE_ACTORS {$03}                       ; A944
    OP_08 $00, $80, $00                     ; A947
    OP_08 $01, $40, $00                     ; A94B
    MSG_RANGE $01, $C0, $05                 ; A94F
    OP_08 $01, $40, $01                     ; A953
    HIDE_ACTORS {$01}                       ; A957
    OP_08 $00, $40, $00                     ; A95A
    OP_0E $00                               ; A95E
    END_SCRIPT                              ; A960
Script_2B:
    REQUIRE_A_BUTTON                        ; A961
    REQUIRE_FACING $03                      ; A962
    REQUIRE_CLEAR $36                       ; A964
    MSG_ONCE $31, $01, $03, $D4, $FB        ; A966
    END_SCRIPT                              ; A96C
Script_2C:
    REQUIRE_A_BUTTON                        ; A96D
    REQUIRE_FACING $02                      ; A96E
    REQUIRE_CLEAR $36                       ; A970
    MSG_ONCE $32, $01, $05, $D7, $FC        ; A972
    END_SCRIPT                              ; A978
Script_2D:
    REQUIRE_SET $30                         ; A979
    REQUIRE_CLEAR $33                       ; A97B
    POS_TRIGGER $08, $0070, $0060, $00      ; A97D
    SET_FLAG $33                            ; A984
    OP_08 $02, $10, $01                     ; A986
    OP_08 $02, $40, $00                     ; A98A
    MSG_RANGE $01, $DC, $01                 ; A98E
    OP_08 $02, $20, $01                     ; A992
    OP_08 $02, $10, $00                     ; A996
    OP_08 $00, $40, $01                     ; A99A
    PLACE_ACTOR $01, $05, $0070, $0070      ; A99E
    OP_08 $01, $40, $01                     ; A9A5
    OP_0E $01                               ; A9A9
    OP_16 $01, $00, $44                     ; A9AB
    OP_16 $01, $00, $44                     ; A9AF
    OP_0F $01                               ; A9B3
    OP_08 $01, $80, $00                     ; A9B5
    MSG_RANGE $01, $DD, $0A                 ; A9B9
    OP_08 $00, $20, $01                     ; A9BD
    OP_08 $00, $10, $00                     ; A9C1
    OP_08 $01, $80, $05                     ; A9C5
    OP_08 $01, $20, $00                     ; A9C9
    MSG_RANGE $01, $E7, $01                 ; A9CD
    OP_08 $01, $40, $04                     ; A9D1
    OP_08 $01, $20, $00                     ; A9D5
    MSG_RANGE $01, $E8, $02                 ; A9D9
    OP_08 $00, $10, $01                     ; A9DD
    HIDE_ACTORS {$01}                       ; A9E1
    OP_08 $00, $40, $00                     ; A9E4
    END_SCRIPT                              ; A9E8
Script_2E:
    REQUIRE_SET $33                         ; A9E9
    REQUIRE_CLEAR $36                       ; A9EB
    POS_TRIGGER $08, $0070, $0060, $00      ; A9ED
    OP_08 $02, $10, $01                     ; A9F4
    OP_08 $02, $40, $00                     ; A9F8
    MSG_LIST $01, {$FD}                     ; A9FC
    OP_08 $00, $40, $01                     ; AA00
    OP_08 $02, $20, $01                     ; AA04
    OP_08 $02, $10, $00                     ; AA08
    END_SCRIPT                              ; AA0C
Script_2F:
    REQUIRE_SET $36                         ; AA0D
    REQUIRE_CLEAR $37                       ; AA0F
    POS_TRIGGER $08, $0070, $00C0, $00      ; AA11
    SET_FLAG $37                            ; AA18
    PLACE_ACTOR $01, $08, $FFFF, $FFFF      ; AA1A
    OP_2A $01, $02                          ; AA21
    OP_08 $01, $80, $01                     ; AA24
    OP_0E $01                               ; AA28
    WALK_AS_PLAYER $00, $80, $06                     ; AA2A
    MSG_RANGE $02, $1C, $01                 ; AA2E
    OP_16 $01, $00, $88                     ; AA32
    OP_0F $01                               ; AA36
    OP_08 $00, $80, $01                     ; AA38
    HIDE_ACTORS {$00}                       ; AA3C
    TAKE_DOOR $00                           ; AA3F
    END_SCRIPT                              ; AA41
Script_30:
    REQUIRE_CLEAR $39                   ; AA42
    POS_TRIGGER $0B, $0060, $0160, $00  ; AA44
    SET_FLAG $39                        ; AA4B
    PLACE_ACTOR $02, $0B, $0060, $0160  ; AA4D
    OP_08 $02, $20, $01                 ; AA54
    OP_0E $02                           ; AA58
    OP_16 $02, $00, $22                 ; AA5A
    OP_16 $02, $00, $22                 ; AA5E
    OP_0F $02                           ; AA62
    OP_08 $00, $80, $00                 ; AA64
    OP_08 $02, $80, $00                 ; AA68
    MSG_RANGE $02, $1F, $07             ; AA6C
    OP_08 $01, $10, $01                 ; AA70
    OP_08 $01, $40, $01                 ; AA74
    OP_08 $02, $10, $00                 ; AA78
    MSG_LIST $02, {$26, $27}            ; AA7C
    WAIT $32                            ; AA81
    OP_08 $01, $10, $01                 ; AA83
    OP_08 $01, $40, $01                 ; AA87
    OP_08 $01, $20, $00                 ; AA8B
    WAIT $1E                            ; AA8F
    OP_08 $01, $40, $01                 ; AA91
    OP_08 $01, $20, $01                 ; AA95
    OP_08 $01, $80, $00                 ; AA99
    WAIT $1E                            ; AA9D
    OP_08 $00, $40, $00                 ; AA9F
    MSG_RANGE $02, $28, $06             ; AAA3
    OP_08 $02, $20, $01                 ; AAA7
    OP_08 $02, $80, $02                 ; AAAB
    MSG_RANGE $02, $2E, $07             ; AAAF
    OP_08 $02, $40, $02                 ; AAB3
    OP_08 $02, $10, $01                 ; AAB7
    MSG_RANGE $02, $35, $06             ; AABB
    OP_08 $01, $20, $01                 ; AABF
    OP_08 $01, $80, $00                 ; AAC3
    OP_08 $02, $40, $00                 ; AAC7
    MSG_RANGE $02, $3B, $05             ; AACB
    PLACE_ACTOR $05, $0B, $00F0, $0160  ; AACF
    OP_08 $05, $20, $08                 ; AAD6
    MSG_RANGE $02, $40, $01             ; AADA
    OP_08 $05, $10, $08                 ; AADE
    HIDE_ACTORS {$05}                   ; AAE2
    MSG_RANGE $02, $41, $03             ; AAE5
    OP_08 $02, $10, $01                 ; AAE9
    HIDE_ACTORS {$02}                   ; AAED
    OP_08 $01, $10, $01                 ; AAF0
    OP_08 $01, $80, $01                 ; AAF4
    HIDE_ACTORS {$01}                   ; AAF8
    END_SCRIPT                          ; AAFB
Script_31:
    REQUIRE_A_BUTTON                        ; AAFC
    REQUIRE_FACING $06                      ; AAFD
    MSG_LIST $03, {$0B}                     ; AAFF
    END_SCRIPT                              ; AB03
Script_32:
    REQUIRE_A_BUTTON                        ; AB04
    REQUIRE_FACING $07                      ; AB05
    MSG_LIST $03, {$0C}                     ; AB07
    END_SCRIPT                              ; AB0B
Script_33:
    REQUIRE_A_BUTTON                        ; AB0C
    REQUIRE_FACING $05                      ; AB0D
    MSG_RANGE $03, $0E, $05                 ; AB0F
    OP_2A $00, $03                          ; AB13
    MSG_LIST $03, {$13}                     ; AB16
    BATTLE $09, $00, $00                    ; AB1A
    MSG_LIST $03, {$14}                     ; AB1E
    BATTLE $0A, $00, $FF                    ; AB22
    HIDE_ACTORS {$05, $06, $07}             ; AB26
    FADE_IN                                 ; AB2B
    MSG_LIST $03, {$15}                     ; AB2C
    END_SCRIPT                              ; AB30
Script_34:
    REQUIRE_SET $40                         ; AB31
    REQUIRE_CLEAR $41                       ; AB33
    POS_TRIGGER $0B, $0100, $0040, $00      ; AB35
    SET_FLAG $41                            ; AB3C
    OP_08 $00, $20, $04                     ; AB3E
    OP_08 $00, $80, $00                     ; AB42
    PLACE_ACTOR $05, $0B, $00C0, $0040      ; AB46
    PLACE_ACTOR $06, $02, $00C0, $0040      ; AB4D
    OP_0F $00                               ; AB54
    OP_0E $05                               ; AB56
    OP_0E $06                               ; AB58
    OP_16 $05, $06, $21                     ; AB5A
    OP_08 $05, $80, $00                     ; AB5E
    OP_08 $06, $80, $00                     ; AB62
    MSG_RANGE $03, $54, $03                 ; AB66
    OP_0F $05                               ; AB6A
    OP_0F $06                               ; AB6C
    OP_0E $00                               ; AB6E
    PLACE_ACTOR $07, $05, $00C0, $0000      ; AB70
    OP_08 $07, $40, $03                     ; AB77
    OP_0E $07                               ; AB7B
    OP_08 $00, $40, $00                     ; AB7D
    OP_16 $00, $07, $44                     ; AB81
    OP_08 $00, $80, $00                     ; AB85
    OP_08 $05, $10, $00                     ; AB89
    OP_08 $06, $20, $00                     ; AB8D
    OP_08 $07, $80, $00                     ; AB91
    MSG_RANGE $03, $57, $04                 ; AB95
    OP_08 $06, $40, $02                     ; AB99
    OP_08 $06, $20, $02                     ; AB9D
    OP_08 $06, $80, $01                     ; ABA1
    OP_08 $05, $40, $00                     ; ABA5
    MSG_RANGE $03, $5B, $03                 ; ABA9
    PARTY_REMOVE $03                        ; ABAD
    OP_08 $06, $10, $01                     ; ABAF
    HIDE_ACTORS {$06}                       ; ABB3
    TAKE_DOOR $00                           ; ABB6
    END_SCRIPT                              ; ABB8
Script_35:
    REQUIRE_SET $41                         ; ABB9
    REQUIRE_CLEAR $44                       ; ABBB
    REQUIRE_CLEAR $42                       ; ABBD
    POS_TRIGGER $FF, $0050, $0240, $00      ; ABBF
    SET_FLAG $42                            ; ABC6
    OP_08 $00, $80, $00                     ; ABC8
    MSG_RANGE $03, $65, $03                 ; ABCC
    END_SCRIPT                              ; ABD0
Script_36:
    REQUIRE_CLEAR $44                       ; ABD1
    REQUIRE_A_BUTTON                        ; ABD3
    REQUIRE_FACING $04                      ; ABD4
    MSG_LIST $03, {$67}                     ; ABD6
    END_SCRIPT                              ; ABDA
Script_37:
    REQUIRE_SET $41                         ; ABDB
    REQUIRE_CLEAR $44                       ; ABDD
    REQUIRE_CLEAR $43                       ; ABDF
    POS_TRIGGER $FF, $0060, $0420, $00      ; ABE1
    SET_FLAG $43                            ; ABE8
    OP_08 $00, $20, $00                     ; ABEA
    MSG_RANGE $03, $68, $05                 ; ABEE
    END_SCRIPT                              ; ABF2
Script_38:
    REQUIRE_CLEAR $44                       ; ABF3
    REQUIRE_A_BUTTON                        ; ABF5
    REQUIRE_FACING $03                      ; ABF6
    MSG_LIST $03, {$6C}                     ; ABF8
    END_SCRIPT                              ; ABFC
Script_39:
    REQUIRE_CLEAR $44                       ; ABFD
    POS_TRIGGER $05, $0080, $00C0, $00      ; ABFF
    MSG_LIST $03, {$FB}                     ; AC06
    OP_08 $00, $80, $01                     ; AC0A
    END_SCRIPT                              ; AC0E
Script_3A:
    REQUIRE_SET $41                         ; AC0F
    REQUIRE_CLEAR $45                       ; AC11
    POS_TRIGGER $08, $0080, $05C0, $00      ; AC13
    SET_FLAG $45                            ; AC1A
    END_SCRIPT                              ; AC1C
Script_3B:
    POS_TRIGGER $FF, $0090, $05E0, $10      ; AC1D
    TAKE_DOOR $01                           ; AC24
    END_SCRIPT                              ; AC26
Script_3C:
    REQUIRE_SET $4D                         ; AC27
    REQUIRE_CLEAR $4E                       ; AC29
    POS_TRIGGER $08, $0070, $0070, $00      ; AC2B
    MSG_RANGE $03, $EA, $03                 ; AC32
    SET_FLAG $4E                            ; AC36
    END_SCRIPT                              ; AC38
Script_3D:
    REQUIRE_CLEAR $4F                       ; AC39
    POS_TRIGGER $08, $0070, $0070, $00      ; AC3B
    USE_KEY_ITEM_HERE $12, $7B, $00         ; AC42
    END_SCRIPT                              ; AC46
Script_3E:
    MSG_RANGE $04, $01, $FF                 ; AC47
Script_3F:
    REQUIRE_CLEAR $51                       ; AC4B
    POS_TRIGGER $08, $0030, $0040, $00      ; AC4D
    REQUIRE_COUNTER $01                     ; AC54
    REQUIRE_CLEAR $79                       ; AC56
    OP_08 $00, $40, $01                     ; AC58
    PLACE_ACTOR $01, $05, $0030, $0050      ; AC5C
    OP_08 $01, $40, $01                     ; AC63
    OP_08 $01, $80, $00                     ; AC67
    PLACE_ACTOR $02, $02, $0030, $0050      ; AC6B
    OP_08 $02, $10, $01                     ; AC72
    OP_08 $02, $20, $00                     ; AC76
    MSG_RANGE $04, $08, $03                 ; AC7A
    OP_08 $01, $40, $01                     ; AC7E
    OP_08 $02, $40, $00                     ; AC82
    MSG_LIST $04, {$0B}                     ; AC86
    OP_08 $02, $20, $01                     ; AC8A
    HIDE_ACTORS {$02}                       ; AC8E
    OP_08 $00, $40, $02                     ; AC91
    HIDE_ACTORS {$01}                       ; AC95
    END_SCRIPT                              ; AC98
Script_40:
    POS_TRIGGER $08, $0030, $0030, $00      ; AC99
    DEC_COUNTER                             ; ACA0
    TAKE_DOOR $00                           ; ACA1
    END_SCRIPT                              ; ACA3
Script_41:
    POS_TRIGGER $08, $00B0, $0020, $00      ; ACA4
    REQUIRE_COUNTER $3B                     ; ACAB
    TAKE_DOOR $02                           ; ACAD
    END_SCRIPT                              ; ACAF
Script_42:
    POS_TRIGGER $08, $00B0, $0020, $00      ; ACB0
    INC_COUNTER                             ; ACB7
    TAKE_DOOR $01                           ; ACB8
    END_SCRIPT                              ; ACBA
Script_43:
    REQUIRE_CLEAR $56                       ; ACBB
    POS_TRIGGER $02, $00B0, $0260, $03      ; ACBD
    SET_FLAG $56                            ; ACC4
    MSG_RANGE $04, $31, $01                 ; ACC6
    BATTLE $0E, $00, $00                    ; ACCA
    HIDE_ACTORS {$05, $06}                  ; ACCE
    WALK_TO_CELL $0C, $26                          ; ACD2
    MSG_RANGE $04, $32, $02                 ; ACD5
    GIVE_KEY_ITEM $18                       ; ACD9
    END_SCRIPT                              ; ACDB
Script_44:
    REQUIRE_A_BUTTON                        ; ACDC
    REQUIRE_CLEAR $56                       ; ACDD
    REQUIRE_FACING $05                      ; ACDF
    SET_FLAG $56                            ; ACE1
    MSG_RANGE $04, $31, $01                 ; ACE3
    BATTLE $0E, $00, $00                    ; ACE7
    HIDE_ACTORS {$05, $06}                  ; ACEB
    WALK_TO_CELL $0C, $26                          ; ACEF
    MSG_RANGE $04, $32, $02                 ; ACF2
    GIVE_KEY_ITEM $18                       ; ACF6
    END_SCRIPT                              ; ACF8
Script_45:
    REQUIRE_CLEAR $58                       ; ACF9
    POS_TRIGGER $08, $01F0, $01F0, $00      ; ACFB
    IF_CLEAR_RUN $08, $0D                   ; AD02
    REQUIRE_ITEM $18, $46                   ; AD05
    MSG_RANGE $04, $EE, $01                 ; AD08
    SET_FLAG $58                            ; AD0C
    OP_2F $00                               ; AD0E
    END_SCRIPT                              ; AD10
Script_46:
    MSG_RANGE $04, $EF, $01                 ; AD11
    END_SCRIPT                              ; AD15
Script_47:
    REQUIRE_A_BUTTON                        ; AD16
    REQUIRE_FACING $06                      ; AD17
    MSG_RANGE $04, $3C, $01                 ; AD19
    YESNO_GOTO $04, $3D, $48, $FF           ; AD1D
    MSG_RANGE $04, $40, $02                 ; AD22
    MSG_RANGE $04, $45, $03                 ; AD26
    END_SCRIPT                              ; AD2A
Script_48:
    MSG_RANGE $04, $43, $01                 ; AD2B
    REQUIRE_CLEAR $59                       ; AD2F
    SET_FLAG $59                            ; AD31
    MSG_RANGE $04, $44, $01                 ; AD33
    GIVE_KEY_ITEM $19                       ; AD37
    END_SCRIPT                              ; AD39
Script_49:
    REQUIRE_A_BUTTON                        ; AD3A
    REQUIRE_CLEAR $5A                       ; AD3B
    REQUIRE_FACING $03                      ; AD3D
    SET_FLAG $5A                            ; AD3F
    MSG_RANGE $04, $49, $02                 ; AD41
    END_SCRIPT                              ; AD45
Script_4A:
    REQUIRE_A_BUTTON                        ; AD46
    REQUIRE_CLEAR $5D                       ; AD47
    REQUIRE_FACING $03                      ; AD49
    MSG_RANGE $04, $4B, $01                 ; AD4B
    END_SCRIPT                              ; AD4F
Script_4B:
    REQUIRE_SET $5A                         ; AD50
    REQUIRE_A_BUTTON                        ; AD52
    POS_TRIGGER $05, $00A0, $0090, $00      ; AD53
    SET_FLAG $5B                            ; AD5A
    MSG_RANGE $04, $F0, $01                 ; AD5C
    REQUIRE_SET $5C                         ; AD60
    SET_FLAG $5D                            ; AD62
    END_SCRIPT                              ; AD64
Script_4C:
    REQUIRE_SET $5A                         ; AD65
    REQUIRE_A_BUTTON                        ; AD67
    POS_TRIGGER $0B, $00C0, $00A0, $00      ; AD68
    SET_FLAG $5B                            ; AD6F
    MSG_RANGE $04, $F0, $01                 ; AD71
    REQUIRE_SET $5C                         ; AD75
    SET_FLAG $5D                            ; AD77
    END_SCRIPT                              ; AD79
Script_4D:
    REQUIRE_SET $5A                         ; AD7A
    REQUIRE_A_BUTTON                        ; AD7C
    POS_TRIGGER $0B, $00C0, $0140, $00      ; AD7D
    SET_FLAG $5C                            ; AD84
    MSG_RANGE $04, $F1, $01                 ; AD86
    REQUIRE_SET $5B                         ; AD8A
    SET_FLAG $5D                            ; AD8C
    END_SCRIPT                              ; AD8E
Script_4E:
    REQUIRE_A_BUTTON                        ; AD8F
    REQUIRE_CLEAR $5E                       ; AD90
    REQUIRE_SET $5D                         ; AD92
    REQUIRE_FACING $03                      ; AD94
    YESNO_GOTO $04, $F2, $4F, $FF           ; AD96
    MSG_RANGE $04, $F3, $01                 ; AD9B
    END_SCRIPT                              ; AD9F
Script_4F:
    MSG_RANGE $04, $4D, $04                 ; ADA0
    GIVE_KEY_ITEM $1A                       ; ADA4
    GIVE_KEY_ITEM $1B                       ; ADA6
    SET_FLAG $5E                            ; ADA8
    END_SCRIPT                              ; ADAA
Script_50:
    REQUIRE_SET $5E                         ; ADAB
    REQUIRE_A_BUTTON                        ; ADAD
    REQUIRE_FACING $03                      ; ADAE
    MSG_LIST $04, {$F4}                     ; ADB0
Script_51:
    REQUIRE_A_BUTTON                        ; ADB4
    REQUIRE_CLEAR $5E                       ; ADB5
    REQUIRE_FACING $04                      ; ADB7
    MSG_RANGE $04, $48, $01                 ; ADB9
    END_SCRIPT                              ; ADBD
    .res 23, $00                                                    ; ADBE
    .byte $FF,$29,$04,$EF,$01,$FF                                   ; ADD5
Script_54:
    REQUIRE_A_BUTTON                        ; ADDB
    REQUIRE_SET $5E                         ; ADDC
    REQUIRE_FACING $04                      ; ADDE
    MSG_RANGE $04, $4C, $01                 ; ADE0
    END_SCRIPT                              ; ADE4
Script_55:
    REQUIRE_CLEAR $5F                       ; ADE5
    POS_TRIGGER $02, $00C0, $00E0, $00      ; ADE7
    OP_2F $00                               ; ADEE
    END_SCRIPT                              ; ADF0
Script_56:
    POS_TRIGGER $08, $00C0, $00E0, $00      ; ADF1
    REQUIRE_A_BUTTON                        ; ADF8
    MSG_RANGE $04, $EF, $01                 ; ADF9
    END_SCRIPT                              ; ADFD
Script_57:
    REQUIRE_A_BUTTON                        ; ADFE
    REQUIRE_FACING $03                      ; ADFF
    MSG_RANGE $04, $55, $01                 ; AE01
    OP_30                                   ; AE05
    FADE_OUT                                ; AE06
    OP_31 $00                               ; AE07
    OP_0F $00                               ; AE09
    PLACE_ACTOR $00, $05, $0060, $0000      ; AE0B
    WAIT $32                                ; AE12
    FADE_IN                                 ; AE14
    OP_0E $00                               ; AE15
    END_SCRIPT                              ; AE17
Script_58:
    REQUIRE_CLEAR $60                       ; AE18
    POS_TRIGGER $08, $00C0, $0070, $00      ; AE1A
    IF_CLEAR_RUN $08, $0D                   ; AE21
    REQUIRE_ITEM $1A, $53                   ; AE24
    MSG_RANGE $04, $EE, $01                 ; AE27
    SET_FLAG $60                            ; AE2B
    OP_2F $00                               ; AE2D
    END_SCRIPT                              ; AE2F
Script_59:
    REQUIRE_CLEAR $60                       ; AE30
    POS_TRIGGER $02, $00D0, $00E0, $00      ; AE32
    OP_2F $00                               ; AE39
    END_SCRIPT                              ; AE3B
Script_5A:
    REQUIRE_CLEAR $62                       ; AE3C
    POS_TRIGGER $08, $0170, $00D0, $00      ; AE3E
    IF_CLEAR_RUN $08, $0D                   ; AE45
    REQUIRE_ITEM $1B, $53                   ; AE48
    MSG_RANGE $04, $EE, $01                 ; AE4B
    SET_FLAG $62                            ; AE4F
    OP_2F $00                               ; AE51
    END_SCRIPT                              ; AE53
Script_5B:
    REQUIRE_CLEAR $62                       ; AE54
    POS_TRIGGER $02, $00C0, $00E0, $00      ; AE56
    OP_2F $00                               ; AE5D
    END_SCRIPT                              ; AE5F
Script_5C:
    REQUIRE_A_BUTTON                        ; AE60
    REQUIRE_FACING $03                      ; AE61
    MSG_RANGE $04, $F5, $01                 ; AE63
    IF_CLEAR_RUN $66, $5D                   ; AE67
    CLEAR_FLAG $66                          ; AE6A
    PLACE_ACTOR $0E, $00, $01F0, $01F0      ; AE6C
    REQUIRE_CLEAR $69                       ; AE73
    SET_FLAG $69                            ; AE75
    MSG_LIST $04, {$56}                     ; AE77
    GIVE_KEY_ITEM $1C                       ; AE7B
    END_SCRIPT                              ; AE7D
Script_5D:
    SET_FLAG $66                            ; AE7E
    HIDE_ACTORS {$0E}                       ; AE80
    END_SCRIPT                              ; AE83
Script_5E:
    REQUIRE_A_BUTTON                        ; AE84
    REQUIRE_FACING $05                      ; AE85
    MSG_RANGE $04, $F5, $01                 ; AE87
    IF_CLEAR_RUN $65, $5F                   ; AE8B
    CLEAR_FLAG $65                          ; AE8E
    PLACE_ACTOR $0B, $00, $00F0, $01F0      ; AE90
    END_SCRIPT                              ; AE97
Script_5F:
    SET_FLAG $65                            ; AE98
    HIDE_ACTORS {$0B}                       ; AE9A
    END_SCRIPT                              ; AE9D
Script_60:
    REQUIRE_A_BUTTON                        ; AE9E
    REQUIRE_FACING $06                      ; AE9F
    MSG_RANGE $04, $F5, $01                 ; AEA1
    IF_CLEAR_RUN $64, $61                   ; AEA5
    CLEAR_FLAG $64                          ; AEA8
    PLACE_ACTOR $0A, $00, $01C0, $00C0      ; AEAA
    END_SCRIPT                              ; AEB1
Script_61:
    SET_FLAG $64                            ; AEB2
    HIDE_ACTORS {$0A}                       ; AEB4
    END_SCRIPT                              ; AEB7
Script_62:
    REQUIRE_A_BUTTON                        ; AEB8
    REQUIRE_FACING $07                      ; AEB9
    MSG_RANGE $04, $F5, $01                 ; AEBB
    IF_CLEAR_RUN $68, $63                   ; AEBF
    CLEAR_FLAG $68                          ; AEC2
    PLACE_ACTOR $0D, $00, $0130, $0150      ; AEC4
    END_SCRIPT                              ; AECB
Script_63:
    SET_FLAG $68                            ; AECC
    HIDE_ACTORS {$0D}                       ; AECE
    END_SCRIPT                              ; AED1
Script_64:
    REQUIRE_A_BUTTON                        ; AED2
    REQUIRE_FACING $08                      ; AED3
    MSG_RANGE $04, $F5, $01                 ; AED5
    IF_CLEAR_RUN $63, $65                   ; AED9
    CLEAR_FLAG $63                          ; AEDC
    PLACE_ACTOR $04, $00, $0000, $0000      ; AEDE
    END_SCRIPT                              ; AEE5
Script_65:
    SET_FLAG $63                            ; AEE6
    HIDE_ACTORS {$04}                       ; AEE8
    END_SCRIPT                              ; AEEB
Script_66:
    REQUIRE_A_BUTTON                        ; AEEC
    REQUIRE_FACING $09                      ; AEED
    MSG_RANGE $04, $F5, $01                 ; AEEF
    IF_CLEAR_RUN $67, $67                   ; AEF3
    CLEAR_FLAG $67                          ; AEF6
    PLACE_ACTOR $0C, $00, $00F0, $01F0      ; AEF8
    END_SCRIPT                              ; AEFF
Script_67:
    SET_FLAG $67                            ; AF00
    HIDE_ACTORS {$0C}                       ; AF02
    END_SCRIPT                              ; AF05
Script_68:
    REQUIRE_CLEAR $6A                       ; AF06
    POS_TRIGGER $0B, $00F0, $0160, $04      ; AF08
    SET_FLAG $6A                            ; AF0F
    WALK_TO_CELL $0D, $16                          ; AF11
    PLACE_ACTOR $01, $0B, $00D0, $0160      ; AF14
    OP_08 $01, $20, $01                     ; AF1B
    PLACE_ACTOR $02, $05, $00D0, $0160      ; AF1F
    OP_08 $02, $40, $01                     ; AF26
    OP_08 $02, $10, $00                     ; AF2A
    OP_08 $00, $10, $00                     ; AF2E
    OP_08 $01, $10, $00                     ; AF32
    MSG_RANGE $04, $57, $04                 ; AF36
    OP_08 $00, $10, $00                     ; AF3A
    OP_0F $00                               ; AF3E
    MOVE $80, $0F                           ; AF40
    MSG_RANGE $04, $5B, $14                 ; AF43
    OP_08 $04, $40, $08                     ; AF47
    HIDE_ACTORS {$04}                       ; AF4B
    OP_08 $06, $40, $08                     ; AF4E
    HIDE_ACTORS {$06}                       ; AF52
    OP_08 $07, $40, $07                     ; AF55
    HIDE_ACTORS {$07}                       ; AF59
    OP_08 $03, $10, $02                     ; AF5C
    OP_08 $03, $40, $0A                     ; AF60
    HIDE_ACTORS {$03}                       ; AF64
    OP_08 $05, $40, $07                     ; AF67
    MOVE $40, $0F                           ; AF6B
    OP_08 $05, $40, $05                     ; AF6E
    OP_08 $05, $10, $02                     ; AF72
    OP_08 $05, $40, $03                     ; AF76
    OP_08 $05, $10, $04                     ; AF7A
    OP_08 $05, $80, $08                     ; AF7E
    OP_0F $03                               ; AF82
    HIDE_ACTORS {$05, $05}                  ; AF84
    OP_0E $00                               ; AF88
    MSG_RANGE $04, $6F, $04                 ; AF8A
    OP_08 $01, $10, $01                     ; AF8E
    HIDE_ACTORS {$01}                       ; AF92
    OP_08 $02, $80, $01                     ; AF95
    HIDE_ACTORS {$02}                       ; AF99
    OP_08 $00, $10, $00                     ; AF9C
    END_SCRIPT                              ; AFA0
; unused: the same 26-byte pattern and $30 fill after both scripts 68 and C7 (left by the hack's editor); nothing reads it
    .byte $10,$15,$19,$08,$21,$01,$03,$15,$12,$05,$03,$12,$15,$21,$20,$09; AFA1
    .byte $14,$07,$03,$12,$15,$21,$20,$09,$14,$07,$30,$30,$30,$30,$30,$30; AFB1
    .res 39, $30                                                    ; AFC1
    .byte $FF                                                       ; AFE8
Script_69:
    REQUIRE_SET $6A                         ; AFE9
    REQUIRE_CLEAR $6B                       ; AFEB
    POS_TRIGGER $0B, $0070, $0180, $02      ; AFED
    SET_FLAG $6B                            ; AFF4
    WALK_TO_CELL $04, $18                          ; AFF6
    OP_08 $00, $80, $00                     ; AFF9
    PLACE_ACTOR $01, $08, $0140, $0080      ; AFFD
    OP_08 $01, $10, $01                     ; B004
    OP_08 $01, $80, $00                     ; B008
    MSG_RANGE $04, $73, $02                 ; B00C
    OP_0F $00                               ; B010
    MOVE $80, $05                           ; B012
    MSG_RANGE $04, $75, $02                 ; B015
    OP_08 $04, $80, $06                     ; B019
    HIDE_ACTORS {$04}                       ; B01D
    MSG_RANGE $04, $77, $01                 ; B020
    OP_08 $03, $80, $05                     ; B024
    HIDE_ACTORS {$03}                       ; B028
    OP_08 $01, $80, $0A                     ; B02B
    OP_08 $01, $20, $00                     ; B02F
    HIDE_ACTORS {$03}                       ; B033
    PLACE_ACTOR $02, $0B, $0050, $00E0      ; B036
    OP_08 $02, $40, $01                     ; B03D
    OP_08 $02, $20, $00                     ; B041
    OP_0E $00                               ; B045
    OP_08 $00, $80, $08                     ; B047
    OP_08 $00, $20, $00                     ; B04B
    MSG_RANGE $04, $78, $01                 ; B04F
    OP_08 $00, $10, $07                     ; B053
    OP_08 $00, $80, $02                     ; B057
    MSG_RANGE $04, $79, $01                 ; B05B
    OP_08 $00, $40, $01                     ; B05F
    OP_08 $02, $10, $05                     ; B063
    OP_08 $01, $10, $00                     ; B067
    MSG_RANGE $04, $7A, $04                 ; B06B
    OP_08 $01, $10, $06                     ; B06F
    OP_08 $01, $80, $00                     ; B073
    MSG_RANGE $04, $7E, $01                 ; B077
    OP_08 $01, $40, $01                     ; B07B
    HIDE_ACTORS {$01}                       ; B07F
    OP_08 $02, $10, $01                     ; B082
    HIDE_ACTORS {$02}                       ; B086
    OP_20 $00                               ; B089
    OP_08 $00, $20, $00                     ; B08B
    OP_08 $00, $20, $00                     ; B08F
    OP_08 $00, $20, $00                     ; B093
    OP_08 $00, $20, $00                     ; B097
    OP_08 $00, $20, $00                     ; B09B
    OP_0E $00                               ; B09F
    END_SCRIPT                              ; B0A1
    .res 16, $00                                                    ; B0A2
Script_6B:
    REQUIRE_CLEAR $6C                       ; B0B2
    POS_TRIGGER $02, $00C0, $00E0, $00      ; B0B4
    OP_2F $00                               ; B0BB
    END_SCRIPT                              ; B0BD
Script_6C:
    REQUIRE_SET $6C                         ; B0BE
    REQUIRE_CLEAR $6D                       ; B0C0
    POS_TRIGGER $05, $0040, $0050, $40      ; B0C2
    SET_FLAG $6D                            ; B0C9
    WALK_TO_CELL $07, $0F                          ; B0CB
    OP_08 $04, $20, $00                     ; B0CE
    PLACE_ACTOR $01, $08, $0070, $00F0      ; B0D2
    OP_08 $01, $40, $01                     ; B0D9
    PLACE_ACTOR $02, $05, $0070, $00F0      ; B0DD
    OP_08 $02, $40, $03                     ; B0E4
    OP_08 $00, $20, $00                     ; B0E8
    OP_08 $01, $20, $00                     ; B0EC
    OP_08 $02, $20, $00                     ; B0F0
    MSG_RANGE $04, $7F, $06                 ; B0F4
    OP_08 $01, $20, $01                     ; B0F8
    OP_08 $01, $40, $00                     ; B0FC
    OP_0E $00                               ; B100
    MSG_RANGE $04, $85, $03                 ; B102
    PLACE_ACTOR $05, $02, $0040, $0110      ; B106
    MSG_RANGE $04, $88, $01                 ; B10D
    OP_08 $00, $40, $01                     ; B111
    OP_08 $00, $20, $00                     ; B115
    MSG_RANGE $04, $89, $06                 ; B119
    OP_16 $00, $02, $11                     ; B11D
    OP_08 $01, $20, $00                     ; B121
    OP_08 $03, $80, $00                     ; B125
    MSG_RANGE $04, $8F, $01                 ; B129
    OP_08 $03, $20, $00                     ; B12D
    OP_08 $05, $10, $02                     ; B131
    OP_0E $03                               ; B135
    OP_0E $05                               ; B137
    OP_08 $05, $40, $00                     ; B139
    OP_08 $03, $40, $00                     ; B13D
    OP_16 $03, $05, $44                     ; B141
    OP_08 $03, $40, $01                     ; B145
    MSG_RANGE $04, $90, $01                 ; B149
    OP_08 $00, $40, $01                     ; B14D
    OP_08 $00, $20, $02                     ; B151
    OP_08 $06, $10, $02                     ; B155
    OP_08 $00, $10, $00                     ; B159
    OP_08 $01, $10, $01                     ; B15D
    OP_08 $01, $40, $00                     ; B161
    OP_08 $02, $80, $01                     ; B165
    OP_08 $02, $20, $00                     ; B169
    OP_08 $00, $20, $00                     ; B16D
    MSG_RANGE $04, $91, $04                 ; B171
    OP_08 $05, $80, $00                     ; B175
    MSG_RANGE $04, $95, $05                 ; B179
    OP_08 $06, $40, $05                     ; B17D
    OP_08 $01, $40, $05                     ; B181
    OP_08 $01, $80, $00                     ; B185
    OP_08 $06, $80, $00                     ; B189
    PARTY_ADD $04, $05                      ; B18D
    PARTY_REMOVE $01                        ; B190
    OP_08 $00, $40, $00                     ; B192
    MSG_RANGE $04, $9A, $02                 ; B196
    OP_08 $00, $20, $00                     ; B19A
    OP_08 $05, $20, $00                     ; B19E
    OP_08 $02, $20, $01                     ; B1A2
    OP_08 $02, $80, $01                     ; B1A6
    OP_08 $02, $20, $01                     ; B1AA
    MSG_RANGE $04, $9C, $01                 ; B1AE
    OP_08 $03, $10, $01                     ; B1B2
    OP_08 $03, $80, $0C                     ; B1B6
    HIDE_ACTORS {$03}                       ; B1BA
    OP_08 $00, $20, $00                     ; B1BD
    OP_08 $00, $20, $00                     ; B1C1
    OP_08 $00, $20, $00                     ; B1C5
    OP_08 $00, $20, $00                     ; B1C9
    OP_08 $00, $20, $00                     ; B1CD
    OP_08 $00, $20, $00                     ; B1D1
    BATTLE $0F, $00, $FE                    ; B1D5
    FADE_IN                                 ; B1D9
    OP_0F $00                               ; B1DA
    OP_0F $05                               ; B1DC
    OP_08 $00, $10, $01                     ; B1DE
    OP_08 $00, $40, $02                     ; B1E2
    OP_08 $00, $20, $01                     ; B1E6
    OP_08 $00, $40, $03                     ; B1EA
    OP_08 $00, $10, $00                     ; B1EE
    MOVE $40, $0F                           ; B1F2
    OP_08 $02, $10, $02                     ; B1F5
    OP_08 $02, $40, $06                     ; B1F9
    OP_08 $02, $20, $00                     ; B1FD
    OP_08 $05, $20, $01                     ; B201
    OP_08 $05, $40, $05                     ; B205
    OP_08 $05, $10, $02                     ; B209
    OP_08 $05, $80, $00                     ; B20D
    OP_08 $01, $40, $00                     ; B211
    MSG_RANGE $04, $9D, $03                 ; B215
    OP_08 $01, $20, $02                     ; B219
    OP_08 $01, $40, $02                     ; B21D
    OP_08 $01, $10, $00                     ; B221
    OP_08 $06, $40, $00                     ; B225
    OP_08 $02, $40, $00                     ; B229
    OP_08 $00, $40, $00                     ; B22D
    MSG_RANGE $04, $A0, $02                 ; B231
    MSG_RANGE $04, $A2, $06                 ; B235
    OP_08 $05, $20, $01                     ; B239
    OP_08 $05, $80, $01                     ; B23D
    HIDE_ACTORS {$05}                       ; B241
    OP_08 $06, $40, $01                     ; B244
    OP_08 $01, $10, $02                     ; B248
    HIDE_ACTORS {$01}                       ; B24C
    OP_08 $06, $10, $08                     ; B24F
    HIDE_ACTORS {$06}                       ; B253
    OP_08 $02, $20, $02                     ; B256
    HIDE_ACTORS {$02}                       ; B25A
    OP_0E $00                               ; B25D
    END_SCRIPT                              ; B25F
Script_6D:
    REQUIRE_A_BUTTON                        ; B260
    REQUIRE_FACING $04                      ; B261
    MSG_ONCE $6E, $04, $02, $A8, $F6        ; B263
    GIVE_KEY_ITEM $1D                       ; B269
    HIDE_ACTORS {$07}                       ; B26B
    END_SCRIPT                              ; B26E
Script_6E:
    REQUIRE_CLEAR $6F                       ; B26F
    POS_TRIGGER $05, $01A0, $00E0, $00      ; B271
    IF_CLEAR_RUN $04, $0D                   ; B278
    REQUIRE_ITEM $1D, $53                   ; B27B
    MSG_RANGE $04, $EE, $01                 ; B27E
    SET_FLAG $6F                            ; B282
    OP_2F $00                               ; B284
    END_SCRIPT                              ; B286
Script_6F:
    REQUIRE_CLEAR $6F                       ; B287
    POS_TRIGGER $08, $00C0, $00B0, $00      ; B289
    OP_2F $00                               ; B290
    END_SCRIPT                              ; B292
Script_70:
    REQUIRE_A_BUTTON                        ; B293
    REQUIRE_FACING $01                      ; B294
    MSG_RANGE $04, $EB, $01                 ; B296
    END_SCRIPT                              ; B29A
Script_71:
    REQUIRE_SET $72                         ; B29B
    REQUIRE_CLEAR $73                       ; B29D
    POS_TRIGGER $08, $0010, $00C0, $F0      ; B29F
    SET_FLAG $73                            ; B2A6
    WALK_TO_CELL $08, $0A                          ; B2A8
    PLACE_ACTOR $02, $02, $0070, $00B0      ; B2AB
    PLACE_ACTOR $0A, $08, $0080, $00B0      ; B2B2
    MSG_RANGE $05, $00, $06                 ; B2B9
    OP_08 $04, $40, $05                     ; B2BD
    OP_08 $00, $20, $00                     ; B2C1
    MSG_RANGE $05, $06, $0A                 ; B2C5
    OP_08 $04, $20, $04                     ; B2C9
    OP_08 $04, $80, $07                     ; B2CD
    HIDE_ACTORS {$04}                       ; B2D1
    MSG_RANGE $05, $10, $07                 ; B2D4
    OP_08 $00, $20, $00                     ; B2D8
    HIDE_ACTORS {$01, $02, $03, $0A}        ; B2DC
    PARTY_ADD $01, $05                      ; B2E2
    PARTY_ADD $02, $05                      ; B2E5
    PARTY_ADD $03, $05                      ; B2E8
    PARTY_ADD $04, $05                      ; B2EB
    END_SCRIPT                              ; B2EE
Script_72:
    REQUIRE_SET $73                         ; B2EF
    REQUIRE_CLEAR $74                       ; B2F1
    POS_TRIGGER $0B, $00C0, $0070, $0F      ; B2F3
    SET_FLAG $74                            ; B2FA
    WALK_TO_CELL $08, $08                          ; B2FC
    MSG_RANGE $05, $17, $01                 ; B2FF
    OP_08 $05, $10, $02                     ; B303
    OP_08 $05, $80, $01                     ; B307
    HIDE_ACTORS {$05}                       ; B30B
    OP_08 $07, $10, $05                     ; B30E
    HIDE_ACTORS {$07}                       ; B312
    OP_08 $06, $80, $00                     ; B315
    PLACE_ACTOR $01, $0B, $FFFF, $FFFF      ; B319
    PLACE_ACTOR $03, $02, $00A0, $0070      ; B320
    OP_0F $00                               ; B327
    OP_0E $01                               ; B329
    OP_0E $02                               ; B32B
    OP_08 $01, $20, $01                     ; B32D
    OP_08 $03, $40, $00                     ; B331
    OP_0F $01                               ; B335
    OP_0F $02                               ; B337
    OP_08 $01, $20, $01                     ; B339
    OP_08 $01, $40, $00                     ; B33D
    PLACE_ACTOR $04, $02, $0080, $0080      ; B341
    OP_08 $04, $80, $01                     ; B348
    OP_08 $04, $20, $01                     ; B34C
    OP_08 $04, $40, $00                     ; B350
    PLACE_ACTOR $02, $05, $0090, $0070      ; B354
    OP_0E $00                               ; B35B
    MSG_RANGE $05, $18, $09                 ; B35D
    OP_08 $06, $20, $01                     ; B361
    OP_08 $06, $80, $01                     ; B365
    MSG_RANGE $05, $21, $01                 ; B369
    OP_08 $06, $10, $02                     ; B36D
    OP_08 $06, $80, $00                     ; B371
    MSG_RANGE $05, $22, $01                 ; B375
    OP_08 $06, $20, $01                     ; B379
    OP_08 $06, $80, $01                     ; B37D
    MSG_RANGE $05, $23, $01                 ; B381
    OP_08 $06, $40, $01                     ; B385
    OP_08 $06, $10, $01                     ; B389
    OP_08 $06, $40, $01                     ; B38D
    MSG_RANGE $05, $24, $08                 ; B391
    WAIT $32                                ; B395
    OP_08 $01, $40, $01                     ; B397
    OP_08 $01, $10, $03                     ; B39B
    OP_08 $01, $80, $02                     ; B39F
    HIDE_ACTORS {$01}                       ; B3A3
    WAIT $32                                ; B3A6
    OP_08 $02, $10, $01                     ; B3A8
    HIDE_ACTORS {$03}                       ; B3AC
    OP_08 $02, $40, $00                     ; B3AF
    WAIT $32                                ; B3B3
    OP_08 $04, $10, $03                     ; B3B5
    HIDE_ACTORS {$04}                       ; B3B9
    WAIT $32                                ; B3BC
    OP_08 $02, $10, $05                     ; B3BE
    HIDE_ACTORS {$02}                       ; B3C2
    MOVE $05, $00                           ; B3C5
    MOVE $05, $00                           ; B3C8
    WAIT $32                                ; B3CB
    OP_08 $06, $80, $00                     ; B3CD
    WAIT $32                                ; B3D1
    WAIT $10                                ; B3D3
    OP_08 $06, $80, $00                     ; B3D5
    OP_08 $06, $80, $00                     ; B3D9
    OP_08 $06, $80, $00                     ; B3DD
    OP_08 $06, $80, $00                     ; B3E1
    OP_0F $01                               ; B3E5
    OP_0F $02                               ; B3E7
    HIDE_ACTORS {$01, $02}                  ; B3E9
    PARTY_REMOVE $00                        ; B3ED
    TAKE_DOOR $01                           ; B3EF
    END_SCRIPT                              ; B3F1
Script_73:
    REQUIRE_SET $74                         ; B3F2
    REQUIRE_CLEAR $75                       ; B3F4
    POS_TRIGGER $08, $0010, $0010, $00      ; B3F6
    MSG_RANGE $05, $FB, $01                 ; B3FD
    OP_08 $00, $40, $01                     ; B401
    END_SCRIPT                              ; B405
Script_74:
    REQUIRE_SET $74                         ; B406
    REQUIRE_CLEAR $75                       ; B408
    POS_TRIGGER $05, $0000, $0040, $F0      ; B40A
    SET_FLAG $75                            ; B411
    WALK_TO_CELL $01, $05                          ; B413
    MSG_RANGE $05, $2C, $01                 ; B416
    PLACE_ACTOR $02, $05, $0010, $0040      ; B41A
    OP_08 $00, $80, $00                     ; B421
    MSG_RANGE $05, $2D, $02                 ; B425
    OP_08 $00, $40, $01                     ; B429
    PARTY_REMOVE $02                        ; B42D
    END_SCRIPT                              ; B42F
Script_75:
    REQUIRE_SET $75                         ; B430
    REQUIRE_CLEAR $76                       ; B432
    POS_TRIGGER $08, $0050, $0180, $20      ; B434
    PLACE_ACTOR $02, $01, $0070, $0170      ; B43B
    MSG_RANGE $05, $FC, $01                 ; B442
    OP_08 $00, $40, $00                     ; B446
    END_SCRIPT                              ; B44A
Script_76:
    REQUIRE_SET $77                         ; B44B
    REQUIRE_CLEAR $78                       ; B44D
    POS_TRIGGER $05, $0000, $0100, $F0      ; B44F
    SET_FLAG $78                            ; B456
    WALK_TO_CELL $07, $13                          ; B458
    OP_08 $00, $10, $00                     ; B45B
    MSG_RANGE $05, $35, $02                 ; B45F
    OP_08 $00, $10, $01                     ; B463
    PARTY_ADD $02, $05                      ; B467
    HIDE_ACTORS {$02}                       ; B46A
    OP_08 $00, $40, $00                     ; B46D
    END_SCRIPT                              ; B471
Script_77:
    REQUIRE_SET $78                         ; B472
    REQUIRE_CLEAR $79                       ; B474
    POS_TRIGGER $05, $0040, $0080, $A0      ; B476
    SET_FLAG $79                            ; B47D
    WALK_TO_CELL $06, $09                          ; B47F
    OP_08 $00, $40, $00                     ; B482
    PLACE_ACTOR $01, $0B, $FFFF, $FFFF      ; B486
    OP_08 $01, $20, $01                     ; B48D
    OP_08 $01, $40, $00                     ; B491
    MSG_RANGE $05, $37, $03                 ; B495
    OP_08 $02, $40, $01                     ; B499
    OP_08 $03, $40, $00                     ; B49D
    OP_08 $04, $40, $00                     ; B4A1
    MSG_RANGE $05, $3A, $01                 ; B4A5
    MSG_RANGE $05, $3B, $01                 ; B4A9
    OP_08 $02, $80, $00                     ; B4AD
    MSG_RANGE $05, $3C, $02                 ; B4B1
    OP_08 $02, $80, $00                     ; B4B5
    MSG_RANGE $05, $3E, $01                 ; B4B9
    OP_08 $04, $20, $00                     ; B4BD
    MSG_RANGE $05, $3F, $03                 ; B4C1
    OP_08 $01, $10, $01                     ; B4C5
    HIDE_ACTORS {$01}                       ; B4C9
    OP_08 $02, $80, $02                     ; B4CC
    HIDE_ACTORS {$02}                       ; B4D0
    OP_0F $00                               ; B4D3
    OP_08 $03, $80, $00                     ; B4D5
    OP_08 $04, $80, $00                     ; B4D9
    OP_0E $03                               ; B4DD
    OP_0E $04                               ; B4DF
    OP_16 $03, $04, $88                     ; B4E1
    OP_08 $03, $10, $00                     ; B4E5
    OP_08 $04, $20, $00                     ; B4E9
    OP_16 $03, $04, $12                     ; B4ED
    OP_0F $03                               ; B4F1
    OP_0F $04                               ; B4F3
    OP_0E $00                               ; B4F5
    HIDE_ACTORS {$03, $04}                  ; B4F7
    PARTY_ADD $01, $1C                      ; B4FB
    REQUIRE_CLEAR $1C                       ; B4FE
    .byte $04,$FF                                               ; B500  (script 77 stops at REQUIRE_CLEAR $1C before this)
Script_78:
    REQUIRE_CLEAR $23                   ; B502
    REQUIRE_A_BUTTON                    ; B504
    POS_TRIGGER $08, $00F0, $0040, $20  ; B505
    MSG_RANGE $0E, $09, $01             ; B50C
    END_SCRIPT                          ; B510
Script_79:
    REQUIRE_CLEAR $2B                       ; B511
    POS_TRIGGER $0B, $0000, $0130, $01      ; B513
    PLACE_ACTOR $01, $02, $FFFF, $FFFF      ; B51A
    OP_08 $01, $10, $01                     ; B521
    OP_08 $00, $10, $00                     ; B525
    OP_08 $01, $20, $00                     ; B529
    MSG_RANGE $0E, $0A, $02                 ; B52D
    OP_08 $01, $20, $01                     ; B531
    HIDE_ACTORS {$01}                       ; B535
    END_SCRIPT                              ; B538
Script_7A:
    REQUIRE_CLEAR $2E                       ; B539
    POS_TRIGGER $02, $03F0, $0080, $00      ; B53B
    OP_08 $00, $20, $01                     ; B542
    MSG_RANGE $0E, $0C, $01                 ; B546
    END_SCRIPT                              ; B54A
Script_7B:
    SET_FLAG $4F                            ; B54B
    HIDE_ACTORS {$04}                       ; B54D
    END_SCRIPT                              ; B550
Script_7C:
    REQUIRE_CLEAR $4C                       ; B551
    POS_TRIGGER $08, $0070, $0070, $00      ; B553
    MSG_RANGE $0E, $0D, $01                 ; B55A
    END_SCRIPT                              ; B55E
Script_7D:
    REQUIRE_SET $36                         ; B55F
    REQUIRE_CLEAR $3F                       ; B561
    POS_TRIGGER $0B, $0000, $0140, $01      ; B563
    PLACE_ACTOR $01, $02, $FFFF, $FFFF      ; B56A
    OP_08 $01, $10, $01                     ; B571
    OP_08 $01, $20, $00                     ; B575
    OP_08 $00, $10, $00                     ; B579
    MSG_RANGE $0E, $0F, $02                 ; B57D
    OP_08 $01, $20, $01                     ; B581
    HIDE_ACTORS {$01}                       ; B585
    END_SCRIPT                              ; B588
Script_7E:
    REQUIRE_SET $3B                         ; B589
    REQUIRE_CLEAR $3C                       ; B58B
    POS_TRIGGER $08, $0080, $0010, $00      ; B58D
    MSG_RANGE $0E, $13, $01                 ; B594
    OP_08 $00, $40, $01                     ; B598
    END_SCRIPT                              ; B59C
Script_7F:
    REQUIRE_CLEAR $39                       ; B59D
    POS_TRIGGER $08, $0080, $0010, $00      ; B59F
    MSG_RANGE $0E, $14, $01                 ; B5A6
    OP_08 $00, $40, $01                     ; B5AA
    END_SCRIPT                              ; B5AE
Script_80:
    REQUIRE_CLEAR $7A                       ; B5AF
    POS_TRIGGER $FF, $0010, $0030, $00      ; B5B1
    SET_FLAG $7A                            ; B5B8
    BATTLE $12, $00, $00                    ; B5BA
    END_SCRIPT                              ; B5BE
Script_81:
    REQUIRE_SET $49                         ; B5BF
    REQUIRE_CLEAR $4A                       ; B5C1
    POS_TRIGGER $08, $0070, $0530, $00      ; B5C3
    MSG_RANGE $0E, $15, $01                 ; B5CA
    OP_08 $00, $40, $00                     ; B5CE
    END_SCRIPT                              ; B5D2
Script_82:
    REQUIRE_SET $49                         ; B5D3
    REQUIRE_A_BUTTON                        ; B5D5
    REQUIRE_FACING $02                      ; B5D6
    MSG_RANGE $0E, $16, $01                 ; B5D8
    END_SCRIPT                              ; B5DC
Script_83:
    REQUIRE_SET $49                         ; B5DD
    REQUIRE_A_BUTTON                        ; B5DF
    REQUIRE_FACING $02                      ; B5E0
    MSG_RANGE $0E, $17, $02                 ; B5E2
    END_SCRIPT                              ; B5E6
Script_84:
    REQUIRE_SET $4B                         ; B5E7
    REQUIRE_CLEAR $4C                       ; B5E9
    OP_32 $12                               ; B5EB
    REQUIRE_A_BUTTON                        ; B5ED
    POS_TRIGGER $08, $0070, $0060, $00      ; B5EE
    MSG_RANGE $0E, $1A, $01                 ; B5F5
    YESNO_CONTINUE $03, $DC, $FF            ; B5F9
    MSG_RANGE $03, $DF, $01                 ; B5FD
    TAKE_GIL $2C, $01, $00, $0E, $19        ; B601
    GIVE_KEY_ITEM $12                       ; B607
    SET_FLAG $4C                            ; B609
    END_SCRIPT                              ; B60B
Script_85:
    REQUIRE_CLEAR $58                       ; B60C
    POS_TRIGGER $02, $00C0, $00E0, $00      ; B60E
    OP_2F $00                               ; B615
    END_SCRIPT                              ; B617
Script_86:
    REQUIRE_A_BUTTON                        ; B618
    REQUIRE_FACING $07                      ; B619
    MSG_RANGE $0E, $09, $01                 ; B61B
    END_SCRIPT                              ; B61F
Script_87:
    REQUIRE_CLEAR $6F                       ; B620
    POS_TRIGGER $08, $01A0, $0100, $00      ; B622
    IF_CLEAR_RUN $08, $0D                   ; B629
    REQUIRE_ITEM $1D, $88                   ; B62C
    MSG_RANGE $04, $EE, $01                 ; B62F
    SET_FLAG $6F                            ; B633
    OP_2F $00                               ; B635
    END_SCRIPT                              ; B637
    .byte $29,$04,$EF,$01,$FF                                       ; B638
Script_89:
    REQUIRE_CLEAR $6F                       ; B63D
    POS_TRIGGER $02, $00D0, $00E0, $00      ; B63F
    OP_2F $00                               ; B646
    END_SCRIPT                              ; B648
Script_8A:
    REQUIRE_CLEAR $7B                       ; B649
    POS_TRIGGER $08, $0170, $00C0, $00      ; B64B
    IF_CLEAR_RUN $08, $0D                   ; B652
    REQUIRE_ITEM $1C, $88                   ; B655
    MSG_RANGE $04, $EE, $01                 ; B658
    SET_FLAG $7B                            ; B65C
    OP_2F $00                               ; B65E
    END_SCRIPT                              ; B660
Script_8B:
    POS_TRIGGER $02, $00D0, $00E0, $00      ; B661
    OP_2F $00                               ; B668
    END_SCRIPT                              ; B66A
Script_8C:
    REQUIRE_CLEAR $78                       ; B66B
    POS_TRIGGER $05, $0050, $00C0, $20      ; B66D
    MSG_RANGE $0E, $1B, $01                 ; B674
    OP_08 $00, $80, $01                     ; B678
    END_SCRIPT                              ; B67C
Script_8D:
    REQUIRE_A_BUTTON                        ; B67D
    REQUIRE_CLEAR $7D                       ; B67E
    REQUIRE_FACING $02                      ; B680
    YESNO_CONTINUE $0E, $1D, $02            ; B682
    HIDE_ACTORS {$02}                       ; B686
    SET_FLAG $7D                            ; B689
    PARTY_ADD $01, $05                      ; B68B
    END_SCRIPT                              ; B68E
Script_8E:
    REQUIRE_A_BUTTON                        ; B68F
    REQUIRE_CLEAR $7E                       ; B690
    REQUIRE_FACING $01                      ; B692
    YESNO_CONTINUE $0E, $1D, $03            ; B694
    HIDE_ACTORS {$01}                       ; B698
    SET_FLAG $7E                            ; B69B
    PARTY_ADD $02, $05                      ; B69D
    END_SCRIPT                              ; B6A0
Script_8F:
    REQUIRE_A_BUTTON                        ; B6A1
    REQUIRE_CLEAR $7F                       ; B6A2
    REQUIRE_FACING $03                      ; B6A4
    YESNO_CONTINUE $0E, $1D, $04            ; B6A6
    HIDE_ACTORS {$03}                       ; B6AA
    SET_FLAG $7F                            ; B6AD
    PARTY_ADD $03, $05                      ; B6AF
    END_SCRIPT                              ; B6B2
Script_90:
    REQUIRE_A_BUTTON                        ; B6B3
    REQUIRE_CLEAR $80                       ; B6B4
    REQUIRE_FACING $04                      ; B6B6
    YESNO_CONTINUE $0E, $1D, $05            ; B6B8
    HIDE_ACTORS {$04}                       ; B6BC
    SET_FLAG $80                            ; B6BF
    PARTY_ADD $04, $05                      ; B6C1
    END_SCRIPT                              ; B6C4
Script_91:
    REQUIRE_CLEAR $7C                       ; B6C5
    OP_34 $02, {$7D, $7E, $7F, $80}         ; B6C7
    SET_FLAG $7C                            ; B6CE
    HIDE_ACTORS {$01, $02, $03, $04}        ; B6D0
    PARTY_ADD $01, $05                      ; B6D6
    PARTY_ADD $02, $05                      ; B6D9
    PARTY_ADD $03, $05                      ; B6DC
    PARTY_ADD $04, $05                      ; B6DF
    END_SCRIPT                              ; B6E2
Script_92:
    REQUIRE_SET $7C                         ; B6E3
    POS_TRIGGER $08, $0050, $0010, $60      ; B6E5
    PLACE_ACTOR $02, $05, $FFFF, $FFFF      ; B6EC
    OP_08 $02, $40, $01                     ; B6F3
    OP_08 $02, $80, $00                     ; B6F7
    OP_08 $00, $40, $00                     ; B6FB
    MSG_RANGE $0E, $1E, $02                 ; B6FF
    OP_08 $00, $40, $01                     ; B703
    HIDE_ACTORS {$02}                       ; B707
    END_SCRIPT                              ; B70A
Script_93:
    REQUIRE_CLEAR $7C                       ; B70B
    POS_TRIGGER $08, $0050, $0010, $60      ; B70D
    REQUIRE_SET $7D                         ; B714
    PLACE_ACTOR $02, $05, $FFFF, $FFFF      ; B716
    OP_08 $02, $40, $01                     ; B71D
    OP_08 $02, $80, $00                     ; B721
    OP_08 $00, $40, $00                     ; B725
    MSG_RANGE $0E, $1E, $02                 ; B729
    OP_08 $00, $40, $01                     ; B72D
    HIDE_ACTORS {$02}                       ; B731
    END_SCRIPT                              ; B734
Script_94:
    REQUIRE_CLEAR $7C                       ; B735
    POS_TRIGGER $05, $0050, $00A0, $60      ; B737
    REQUIRE_SET $7D                         ; B73E
    PLACE_ACTOR $02, $08, $FFFF, $FFFF      ; B740
    OP_08 $02, $80, $01                     ; B747
    OP_08 $02, $40, $00                     ; B74B
    OP_08 $00, $80, $00                     ; B74F
    MSG_RANGE $0E, $20, $02                 ; B753
    OP_08 $00, $80, $01                     ; B757
    HIDE_ACTORS {$02}                       ; B75B
    END_SCRIPT                              ; B75E
Script_95:
    REQUIRE_CLEAR $7C                       ; B75F
    POS_TRIGGER $05, $0050, $00A0, $60      ; B761
    REQUIRE_CLEAR $7D                       ; B768
    OP_08 $02, $40, $02                     ; B76A
    MSG_RANGE $0E, $22, $01                 ; B76E
    OP_08 $00, $80, $01                     ; B772
    MSG_RANGE $0E, $23, $01                 ; B776
    END_SCRIPT                              ; B77A
Script_96:
    REQUIRE_CLEAR $7C                       ; B77B
    POS_TRIGGER $08, $0050, $0010, $60      ; B77D
    REQUIRE_CLEAR $7D                       ; B784
    OP_08 $02, $80, $01                     ; B786
    MSG_RANGE $0E, $1E, $01                 ; B78A
    OP_08 $00, $40, $01                     ; B78E
    MSG_RANGE $0E, $1F, $01                 ; B792
    END_SCRIPT                              ; B796
Script_97:
    REQUIRE_CLEAR $82                       ; B797
    POS_TRIGGER $05, $0000, $0260, $F0      ; B799
    SET_FLAG $82                            ; B7A0
    PLACE_ACTOR $05, $05, $0070, $01E0      ; B7A2
    OP_08 $05, $40, $04                     ; B7A9
    WALK_TO_CELL $07, $25                          ; B7AD
    BATTLE $13, $00, $FE                    ; B7B0
    HIDE_ACTORS {$05}                       ; B7B4
    PLACE_ACTOR $02, $05, $0070, $0230      ; B7B7
    PLACE_ACTOR $01, $02, $0050, $0250      ; B7BE
    PLACE_ACTOR $03, $0B, $0090, $0250      ; B7C5
    PLACE_ACTOR $04, $08, $0070, $0270      ; B7CC
    FADE_IN                                 ; B7D3
    MSG_RANGE $05, $45, $06                 ; B7D4
    OP_08 $00, $10, $00                     ; B7D8
    MSG_RANGE $05, $4B, $03                 ; B7DC
    OP_08 $00, $20, $00                     ; B7E0
    MSG_RANGE $05, $4E, $02                 ; B7E4
    OP_08 $00, $20, $00                     ; B7E8
    MSG_RANGE $05, $50, $03                 ; B7EC
    OP_08 $00, $10, $00                     ; B7F0
    MSG_RANGE $05, $53, $07                 ; B7F4
    OP_08 $00, $20, $00                     ; B7F8
    OP_08 $00, $80, $00                     ; B7FC
    MSG_RANGE $05, $5A, $03                 ; B800
    OP_0F $00                               ; B804
    OP_0E $01                               ; B806
    OP_0E $03                               ; B808
    OP_16 $01, $03, $12                     ; B80A
    OP_16 $01, $03, $12                     ; B80E
    OP_0F $01                               ; B812
    OP_0F $03                               ; B814
    HIDE_ACTORS {$01, $03}                  ; B816
    OP_0E $02                               ; B81A
    OP_0E $04                               ; B81C
    OP_16 $02, $04, $48                     ; B81E
    OP_16 $02, $04, $48                     ; B822
    OP_0F $02                               ; B826
    OP_0F $04                               ; B828
    HIDE_ACTORS {$02, $04}                  ; B82A
    OP_0E $00                               ; B82E
    OP_08 $00, $40, $00                     ; B830
    END_SCRIPT                              ; B834
Script_98:
    REQUIRE_CLEAR $83                       ; B835
    POS_TRIGGER $08, $0020, $0290, $10      ; B837
    SET_FLAG $83                            ; B83E
    WALK_TO_CELL $02, $28                          ; B840
    PLACE_ACTOR $01, $02, $FFFF, $FFFF      ; B843
    PLACE_ACTOR $02, $08, $FFFF, $FFFF      ; B84A
    OP_0F $00                               ; B851
    OP_0E $01                               ; B853
    OP_0E $02                               ; B855
    OP_16 $01, $02, $18                     ; B857
    OP_08 $00, $10, $00                     ; B85B
    OP_08 $01, $20, $00                     ; B85F
    OP_08 $02, $40, $00                     ; B863
    MSG_RANGE $05, $5D, $01                 ; B867
    OP_08 $00, $80, $00                     ; B86B
    MSG_RANGE $05, $5E, $01                 ; B86F
    OP_0F $02                               ; B873
    OP_0E $00                               ; B875
    OP_08 $02, $10, $01                     ; B877
    OP_08 $02, $80, $01                     ; B87B
    HIDE_ACTORS {$02}                       ; B87F
    OP_08 $00, $10, $00                     ; B882
    MSG_RANGE $05, $5F, $01                 ; B886
    OP_08 $01, $80, $00                     ; B88A
    OP_0E $01                               ; B88E
    OP_16 $01, $00, $81                     ; B890
    OP_08 $00, $80, $00                     ; B894
    OP_16 $01, $00, $88                     ; B898
    OP_0F $01                               ; B89C
    HIDE_ACTORS {$01}                       ; B89E
    OP_08 $00, $80, $01                     ; B8A1
    TAKE_DOOR $00                           ; B8A5
    END_SCRIPT                              ; B8A7
Script_99:
    REQUIRE_A_BUTTON                        ; B8A8
    POS_TRIGGER $08, $0070, $0140, $00      ; B8A9
    REQUIRE_CLEAR $86                       ; B8B0
    MSG_RANGE $0E, $28, $01                 ; B8B2
    YESNO_GOTO $05, $A5, $9A, $FF           ; B8B6
    OP_26 $D0, $07, $00, $9B                ; B8BB
    TAKE_GIL $D0, $07, $00, $0E, $25        ; B8C0
    GIVE_KEY_ITEM $13                       ; B8C6
    SET_FLAG $86                            ; B8C8
    MSG_RANGE $0E, $2A, $01                 ; B8CA
    OP_08 $00, $40, $01                     ; B8CE
    END_SCRIPT                              ; B8D2
Script_9A:
    MSG_RANGE $05, $A8, $01                 ; B8D3
    END_SCRIPT                              ; B8D7
Script_9B:
    MSG_RANGE $0E, $25, $03                 ; B8D8
    END_SCRIPT                              ; B8DC
Script_9C:
    REQUIRE_A_BUTTON                        ; B8DD
    POS_TRIGGER $08, $0070, $0140, $00      ; B8DE
    REQUIRE_SET $86                         ; B8E5
    MSG_RANGE $0E, $29, $01                 ; B8E7
    END_SCRIPT                              ; B8EB
Script_9D:
    REQUIRE_A_BUTTON                        ; B8EC
    POS_TRIGGER $08, $0070, $0080, $10      ; B8ED
    REQUIRE_ITEM $13, $9E                   ; B8F4
    PLACE_ACTOR $01, $05, $0070, $0020      ; B8F7
    OP_08 $01, $40, $02                     ; B8FE
    OP_08 $01, $20, $02                     ; B902
    OP_08 $01, $40, $05                     ; B906
    OP_08 $01, $10, $05                     ; B90A
    OP_08 $01, $80, $05                     ; B90E
    OP_08 $01, $20, $02                     ; B912
    OP_08 $01, $40, $00                     ; B916
    MSG_RANGE $0E, $2D, $01                 ; B91A
    OP_08 $00, $10, $01                     ; B91E
    END_SCRIPT                              ; B922
Script_9E:
    MSG_RANGE $0E, $2B, $01                 ; B923
    END_SCRIPT                              ; B927
Script_9F:
    REQUIRE_A_BUTTON                        ; B928
    REQUIRE_FACING $01                      ; B929
    SET_VEHICLE $01                         ; B92B
    MOVE $80, $00                           ; B92D
    TAKE_DOOR $00                           ; B930
    END_SCRIPT                              ; B932
Script_A0:
    REQUIRE_CLEAR $88                       ; B933
    POS_TRIGGER $0B, $0BE0, $0A60, $00      ; B935
    REQUIRE_VEHICLE $00                     ; B93C
    BATTLE $14, $FF, $00                    ; B93E
    END_SCRIPT                              ; B942
Script_A1:
    REQUIRE_CLEAR $89                       ; B943
    POS_TRIGGER $0B, $0070, $0390, $00      ; B945
    SET_FLAG $89                            ; B94C
    WALK_TO_CELL $03, $37                          ; B94E
    PLACE_ACTOR $02, $02, $FFFF, $FFFF      ; B951
    PLACE_ACTOR $01, $0B, $FFFF, $FFFF      ; B958
    OP_0F $00                               ; B95F
    OP_0E $01                               ; B961
    OP_0E $02                               ; B963
    OP_16 $01, $02, $21                     ; B965
    OP_08 $01, $80, $00                     ; B969
    OP_08 $02, $80, $00                     ; B96D
    MSG_RANGE $05, $AE, $07                 ; B971
    OP_08 $05, $20, $00                     ; B975
    OP_08 $04, $10, $00                     ; B979
    MSG_RANGE $05, $B5, $02                 ; B97D
    OP_08 $05, $40, $00                     ; B981
    MSG_RANGE $05, $B7, $03                 ; B985
    PLACE_ACTOR $03, $05, $0030, $0330      ; B989
    OP_08 $03, $40, $02                     ; B990
    OP_08 $05, $20, $00                     ; B994
    MSG_RANGE $05, $BA, $0C                 ; B998
    OP_0F $01                               ; B99C
    OP_0F $02                               ; B99E
    OP_08 $04, $10, $01                     ; B9A0
    OP_08 $04, $80, $00                     ; B9A4
    OP_0E $04                               ; B9A8
    OP_0E $05                               ; B9AA
    OP_16 $04, $05, $82                     ; B9AC
    OP_08 $05, $80, $00                     ; B9B0
    OP_16 $04, $05, $88                     ; B9B4
    OP_08 $00, $80, $00                     ; B9B8
    OP_0F $04                               ; B9BC
    HIDE_ACTORS {$04}                       ; B9BE
    OP_08 $05, $80, $01                     ; B9C1
    OP_0F $05                               ; B9C5
    HIDE_ACTORS {$05}                       ; B9C7
    OP_08 $03, $10, $01                     ; B9CA
    OP_08 $03, $40, $00                     ; B9CE
    MSG_RANGE $05, $C6, $05                 ; B9D2
    OP_08 $03, $20, $01                     ; B9D6
    OP_08 $03, $80, $02                     ; B9DA
    HIDE_ACTORS {$03}                       ; B9DE
    OP_0E $01                               ; B9E1
    OP_0E $02                               ; B9E3
    OP_08 $01, $10, $00                     ; B9E5
    OP_08 $02, $20, $00                     ; B9E9
    OP_16 $01, $02, $12                     ; B9ED
    OP_0F $01                               ; B9F1
    OP_0F $02                               ; B9F3
    HIDE_ACTORS {$01, $02}                  ; B9F5
    OP_0E $00                               ; B9F9
    END_SCRIPT                              ; B9FB
Script_A2:
    REQUIRE_CLEAR $8B                       ; B9FC
    POS_TRIGGER $FF, $0130, $00E0, $00      ; B9FE
    WALK_AS_PLAYER $00, $20, $0E                     ; BA05
    OP_08 $00, $80, $01                     ; BA09
    PLACE_ACTOR $01, $0B, $FFFF, $FFFF      ; BA0D
    OP_08 $01, $20, $01                     ; BA14
    OP_08 $01, $80, $00                     ; BA18
    SET_FLAG $8B                            ; BA1C
    MSG_RANGE $05, $D3, $01                 ; BA1E
    PLACE_ACTOR $04, $05, $0060, $0060      ; BA22
    OP_08 $04, $40, $04                     ; BA29
    OP_08 $04, $20, $02                     ; BA2D
    OP_08 $04, $40, $00                     ; BA31
    MSG_RANGE $05, $D4, $01                 ; BA35
    OP_08 $02, $40, $00                     ; BA39
    MSG_RANGE $05, $D5, $06                 ; BA3D
    OP_08 $02, $80, $00                     ; BA41
    PLACE_ACTOR $03, $05, $0040, $0080      ; BA45
    MSG_RANGE $05, $DB, $01                 ; BA4C
    OP_08 $02, $80, $01                     ; BA50
    MSG_RANGE $05, $E7, $01                 ; BA54
    HIDE_ACTORS {$02}                       ; BA58
    PLACE_ACTOR $05, $00, $0040, $00B0      ; BA5B
    OP_08 $04, $20, $04                     ; BA62
    HIDE_ACTORS {$04}                       ; BA66
    MSG_RANGE $05, $DC, $01                 ; BA69
    OP_08 $03, $40, $02                     ; BA6D
    OP_16 $01, $00, $88                     ; BA71
    BATTLE $15, $00, $FF                    ; BA75
    HIDE_ACTORS {$03}                       ; BA79
    PLACE_ACTOR $05, $00, $0090, $00D0      ; BA7C
    PLACE_ACTOR $00, $04, $0090, $00C0      ; BA83
    PLACE_ACTOR $01, $02, $0080, $00D0      ; BA8A
    FADE_IN                                 ; BA91
    MSG_RANGE $05, $DE, $01                 ; BA92
    OP_08 $00, $10, $00                     ; BA96
    PLACE_ACTOR $03, $0B, $00F0, $00D0      ; BA9A
    OP_08 $03, $20, $05                     ; BAA1
    WAIT $80                                ; BAA5
    MSG_RANGE $05, $DF, $07                 ; BAA7
    OP_08 $00, $10, $01                     ; BAAB
    OP_08 $00, $40, $00                     ; BAAF
    OP_08 $03, $80, $00                     ; BAB3
    MSG_RANGE $05, $E6, $01                 ; BAB7
    OP_08 $00, $20, $01                     ; BABB
    OP_08 $00, $40, $00                     ; BABF
    OP_08 $03, $20, $00                     ; BAC3
    WAIT $50                                ; BAC7
    MSG_RANGE $05, $E7, $02                 ; BAC9
    OP_08 $03, $20, $01                     ; BACD
    OP_08 $03, $10, $00                     ; BAD1
    HIDE_ACTORS {$05}                       ; BAD5
    MSG_RANGE $05, $E9, $01                 ; BAD8
    OP_08 $00, $10, $00                     ; BADC
    OP_08 $03, $10, $06                     ; BAE0
    HIDE_ACTORS {$03}                       ; BAE4
    WAIT $32                                ; BAE7
    OP_08 $01, $10, $01                     ; BAE9
    OP_08 $01, $80, $01                     ; BAED
    HIDE_ACTORS {$01}                       ; BAF1
    OP_08 $00, $40, $01                     ; BAF4
    OP_08 $00, $10, $00                     ; BAF8
    OP_08 $00, $10, $00                     ; BAFC
    OP_08 $00, $10, $00                     ; BB00
    OP_08 $00, $10, $00                     ; BB04
    OP_08 $00, $10, $00                     ; BB08
    OP_08 $00, $10, $00                     ; BB0C
    OP_08 $00, $10, $00                     ; BB10
    OP_08 $00, $10, $00                     ; BB14
    OP_08 $00, $10, $00                     ; BB18
    OP_08 $00, $10, $00                     ; BB1C
    OP_08 $00, $10, $00                     ; BB20
    OP_08 $00, $10, $00                     ; BB24
    OP_08 $00, $10, $00                     ; BB28
    OP_08 $00, $10, $00                     ; BB2C
    OP_08 $00, $10, $00                     ; BB30
    OP_08 $00, $10, $00                     ; BB34
    OP_08 $00, $10, $00                     ; BB38
    OP_08 $00, $10, $00                     ; BB3C
    OP_08 $00, $10, $00                     ; BB40
    OP_08 $00, $10, $00                     ; BB44
    OP_08 $00, $10, $00                     ; BB48
    OP_08 $00, $10, $00                     ; BB4C
    END_SCRIPT                              ; BB50
Script_A3:
    REQUIRE_SET $8D                         ; BB51
    REQUIRE_CLEAR $8E                       ; BB53
    POS_TRIGGER $0B, $0130, $00D0, $01      ; BB55
    SET_FLAG $8E                            ; BB5C
    WALK_TO_CELL $03, $08                          ; BB5E
    OP_08 $00, $20, $00                     ; BB61
    MSG_RANGE $06, $0C, $02                 ; BB65
    OP_08 $04, $80, $00                     ; BB69
    OP_08 $02, $80, $00                     ; BB6D
    OP_0F $00                               ; BB71
    OP_08 $00, $80, $01                     ; BB73
    OP_16 $00, $04, $88                     ; BB77
    OP_16 $00, $04, $88                     ; BB7B
    OP_0E $00                               ; BB7F
    OP_08 $00, $80, $0A                     ; BB81
    TAKE_DOOR $00                           ; BB85
    END_SCRIPT                              ; BB87
Script_A4:
    REQUIRE_CLEAR $90                       ; BB88
    POS_TRIGGER $08, $0010, $00F0, $A0      ; BB8A
    SET_FLAG $F5                            ; BB91
    WALK_TO_CELL $06, $0A                          ; BB93
    OP_08 $00, $20, $00                     ; BB96
    OP_0F $00                               ; BB9A
    OP_0E $02                               ; BB9C
    OP_0E $03                               ; BB9E
    OP_16 $02, $03, $44                     ; BBA0
    OP_16 $02, $03, $44                     ; BBA4
    OP_08 $03, $20, $00                     ; BBA8
    MSG_RANGE $06, $17, $02                 ; BBAC
    OP_08 $02, $10, $00                     ; BBB0
    MSG_RANGE $06, $19, $08                 ; BBB4
    OP_08 $02, $40, $00                     ; BBB8
    OP_08 $03, $40, $00                     ; BBBC
    OP_16 $02, $03, $44                     ; BBC0
    OP_16 $02, $03, $44                     ; BBC4
    OP_16 $02, $03, $44                     ; BBC8
    OP_16 $02, $03, $44                     ; BBCC
    OP_16 $02, $03, $44                     ; BBD0
    OP_16 $02, $03, $44                     ; BBD4
    OP_16 $02, $03, $44                     ; BBD8
    OP_16 $02, $03, $44                     ; BBDC
    OP_16 $02, $03, $44                     ; BBE0
    OP_16 $02, $03, $44                     ; BBE4
    OP_0F $02                               ; BBE8
    OP_0F $03                               ; BBEA
    HIDE_ACTORS {$02, $03}                  ; BBEC
    OP_0E $05                               ; BBF0
    OP_0E $06                               ; BBF2
    OP_16 $05, $06, $12                     ; BBF4
    OP_08 $05, $40, $00                     ; BBF8
    OP_08 $06, $40, $00                     ; BBFC
    OP_16 $05, $06, $44                     ; BC00
    OP_16 $05, $06, $44                     ; BC04
    OP_16 $05, $06, $44                     ; BC08
    OP_16 $05, $06, $44                     ; BC0C
    OP_16 $05, $06, $44                     ; BC10
    OP_16 $05, $06, $44                     ; BC14
    OP_16 $05, $06, $44                     ; BC18
    OP_16 $05, $06, $44                     ; BC1C
    OP_0F $05                               ; BC20
    OP_0F $06                               ; BC22
    HIDE_ACTORS {$05, $06}                  ; BC24
    OP_08 $04, $10, $02                     ; BC28
    MSG_RANGE $06, $21, $03                 ; BC2C
    TAKE_DOOR $00                           ; BC30
    END_SCRIPT                              ; BC32
Script_A5:
    REQUIRE_SET $90                         ; BC33
    REQUIRE_CLEAR $91                       ; BC35
    POS_TRIGGER $08, $0010, $00F0, $A0      ; BC37
    WALK_TO_CELL $06, $0A                          ; BC3E
    OP_08 $00, $20, $00                     ; BC41
    OP_0F $00                               ; BC45
    MSG_RANGE $06, $27, $03                 ; BC47
    PLACE_ACTOR $02, $08, $0040, $0110      ; BC4B
    PLACE_ACTOR $03, $08, $0050, $0110      ; BC52
    OP_0E $02                               ; BC59
    OP_0E $03                               ; BC5B
    OP_16 $02, $03, $88                     ; BC5D
    OP_16 $02, $03, $88                     ; BC61
    OP_16 $02, $03, $88                     ; BC65
    OP_16 $02, $03, $88                     ; BC69
    OP_16 $02, $03, $88                     ; BC6D
    OP_08 $02, $10, $00                     ; BC71
    OP_08 $03, $20, $00                     ; BC75
    MSG_RANGE $06, $2A, $07                 ; BC79
    OP_08 $02, $80, $09                     ; BC7D
    OP_0F $02                               ; BC81
    HIDE_ACTORS {$02}                       ; BC83
    MSG_RANGE $06, $31, $01                 ; BC86
    OP_08 $03, $80, $09                     ; BC8A
    OP_0F $03                               ; BC8E
    HIDE_ACTORS {$03}                       ; BC90
    MSG_RANGE $06, $32, $01                 ; BC93
    OP_0E $05                               ; BC97
    OP_0E $06                               ; BC99
    OP_16 $05, $06, $12                     ; BC9B
    MSG_RANGE $06, $33, $05                 ; BC9F
    OP_08 $05, $40, $00                     ; BCA3
    OP_08 $06, $40, $00                     ; BCA7
    OP_16 $05, $06, $44                     ; BCAB
    OP_16 $05, $06, $44                     ; BCAF
    OP_16 $05, $06, $44                     ; BCB3
    OP_16 $05, $06, $44                     ; BCB7
    OP_16 $05, $06, $44                     ; BCBB
    OP_16 $05, $06, $44                     ; BCBF
    OP_16 $05, $06, $44                     ; BCC3
    OP_0F $05                               ; BCC7
    OP_0F $06                               ; BCC9
    HIDE_ACTORS {$05, $06}                  ; BCCB
    OP_08 $04, $10, $02                     ; BCCF
    MSG_RANGE $06, $38, $01                 ; BCD3
    OP_08 $04, $40, $07                     ; BCD7
    HIDE_ACTORS {$04}                       ; BCDB
    OP_0F $00                               ; BCDE
    MOVE $80, $30                           ; BCE0
    OP_08 $00, $20, $01                     ; BCE3
    OP_08 $00, $80, $07                     ; BCE7
    TAKE_DOOR $01                           ; BCEB
    END_SCRIPT                              ; BCED
    .byte $FF                                                       ; BCEE
Script_A6:
    REQUIRE_A_BUTTON                        ; BCEF
    REQUIRE_VEHICLE $01                     ; BCF0
    OP_2A $00, $01                          ; BCF2
    SET_VEHICLE $00                         ; BCF5
    END_SCRIPT                              ; BCF7
Script_A7:
    REQUIRE_A_BUTTON                        ; BCF8
    REQUIRE_VEHICLE $03                     ; BCF9
    PLACE_ACTOR $03, $08, $FFFF, $FFFF      ; BCFB
    OP_2A $00, $03                          ; BD02
    SET_VEHICLE $00                         ; BD05
    PARK_VEHICLE $03                        ; BD07
    END_SCRIPT                              ; BD09
Script_A8:
    REQUIRE_A_BUTTON                        ; BD0A
    REQUIRE_CLEAR $92                       ; BD0B
    REQUIRE_FACING $02                      ; BD0D
    SET_FLAG $92                            ; BD0F
    MSG_RANGE $06, $42, $06                 ; BD11
    END_SCRIPT                              ; BD15
Script_A9:
    REQUIRE_A_BUTTON                        ; BD16
    REQUIRE_SET $92                         ; BD17
    REQUIRE_CLEAR $97                       ; BD19
    REQUIRE_FACING $02                      ; BD1B
    MSG_RANGE $06, $C6, $01                 ; BD1D
    END_SCRIPT                              ; BD21
Script_AA:
    REQUIRE_A_BUTTON                        ; BD22
    REQUIRE_SET $97                         ; BD23
    REQUIRE_CLEAR $95                       ; BD25
    REQUIRE_FACING $02                      ; BD27
    MSG_RANGE $06, $4E, $01                 ; BD29
    SET_FLAG $95                            ; BD2D
    END_SCRIPT                              ; BD2F
Script_AB:
    REQUIRE_SET $95                         ; BD30
    REQUIRE_A_BUTTON                        ; BD32
    REQUIRE_FACING $02                      ; BD33
    MSG_RANGE $06, $4E, $01                 ; BD35
    END_SCRIPT                              ; BD39
Script_AC:
    REQUIRE_CLEAR $94                       ; BD3A
    REQUIRE_A_BUTTON                        ; BD3C
    REQUIRE_FACING $02                      ; BD3D
    SET_FLAG $94                            ; BD3F
    MSG_RANGE $06, $4C, $02                 ; BD41
    END_SCRIPT                              ; BD45
Script_AD:
    REQUIRE_SET $94                         ; BD46
    REQUIRE_A_BUTTON                        ; BD48
    REQUIRE_FACING $02                      ; BD49
    MSG_RANGE $06, $4D, $01                 ; BD4B
    END_SCRIPT                              ; BD4F
Script_AE:
    REQUIRE_CLEAR $93                       ; BD50
    REQUIRE_A_BUTTON                        ; BD52
    REQUIRE_FACING $03                      ; BD53
    SET_FLAG $93                            ; BD55
    MSG_RANGE $06, $48, $04                 ; BD57
    END_SCRIPT                              ; BD5B
Script_AF:
    REQUIRE_SET $93                         ; BD5C
    REQUIRE_A_BUTTON                        ; BD5E
    REQUIRE_FACING $03                      ; BD5F
    MSG_RANGE $06, $4B, $01                 ; BD61
    END_SCRIPT                              ; BD65
Script_B0:
    REQUIRE_CLEAR $97                       ; BD66
    OP_34 $02, {$93, $94}                   ; BD68
    SET_FLAG $97                            ; BD6D
    END_SCRIPT                              ; BD6F
Script_B1:
    REQUIRE_SET $95                         ; BD70
    REQUIRE_CLEAR $96                       ; BD72
    REQUIRE_A_BUTTON                        ; BD74
    REQUIRE_FACING $04                      ; BD75
    SET_FLAG $96                            ; BD77
    MSG_RANGE $06, $4F, $04                 ; BD79
    FADE_OUT                                ; BD7D
    WAIT $1E                                ; BD7E
    OP_0F $00                               ; BD80
    PLACE_ACTOR $00, $05, $0170, $0050      ; BD82
    PLACE_ACTOR $02, $05, $0160, $0050      ; BD89
    PLACE_ACTOR $03, $02, $0150, $0060      ; BD90
    PLACE_ACTOR $04, $08, $0160, $0070      ; BD97
    PLACE_ACTOR $09, $08, $0170, $0070      ; BD9E
    FADE_IN                                 ; BDA5
    MOVE $10, $06                           ; BDA6
    OP_0E $00                               ; BDA9
    MSG_RANGE $06, $53, $0A                 ; BDAB
    OP_08 $09, $80, $02                     ; BDAF
    HIDE_ACTORS {$09}                       ; BDB3
    OP_08 $03, $10, $02                     ; BDB6
    OP_08 $03, $80, $01                     ; BDBA
    HIDE_ACTORS {$03}                       ; BDBE
    OP_08 $04, $10, $01                     ; BDC1
    OP_08 $04, $80, $02                     ; BDC5
    HIDE_ACTORS {$04}                       ; BDC9
    OP_08 $02, $10, $01                     ; BDCC
    HIDE_ACTORS {$02}                       ; BDD0
    PARTY_ADD $01, $05                      ; BDD3
    PARTY_ADD $02, $05                      ; BDD6
    PARTY_ADD $03, $05                      ; BDD9
    PARTY_ADD $04, $05                      ; BDDC
    OP_08 $00, $20, $00                     ; BDDF
    END_SCRIPT                              ; BDE3
Script_B2:
    REQUIRE_SET $96                         ; BDE4
    REQUIRE_CLEAR $98                       ; BDE6
    POS_TRIGGER $02, $0140, $0070, $00      ; BDE8
    SET_FLAG $98                            ; BDEF
    PLACE_ACTOR $02, $05, $FFFF, $FFFF      ; BDF1
    OP_08 $02, $40, $01                     ; BDF8
    OP_08 $02, $10, $00                     ; BDFC
    MSG_RANGE $06, $5D, $02                 ; BE00
    OP_08 $04, $40, $00                     ; BE04
    WAIT $1E                                ; BE08
    OP_08 $04, $10, $00                     ; BE0A
    WAIT $1E                                ; BE0E
    PLACE_ACTOR $08, $00, $0160, $0070      ; BE10
    HIDE_ACTORS {$04}                       ; BE17
    MSG_RANGE $06, $5F, $05                 ; BE1A
    PLACE_ACTOR $06, $0B, $0160, $0070      ; BE1E
    HIDE_ACTORS {$08}                       ; BE25
    MSG_RANGE $06, $64, $07                 ; BE28
    OP_08 $06, $80, $01                     ; BE2C
    PLACE_ACTOR $08, $00, $0160, $0070      ; BE30
    OP_08 $06, $80, $06                     ; BE37
    HIDE_ACTORS {$06}                       ; BE3B
    BATTLE $16, $00, $FF                    ; BE3E
    HIDE_ACTORS {$08}                       ; BE42
    PLACE_ACTOR $09, $0B, $0150, $0070      ; BE45
    FADE_IN                                 ; BE4C
    OP_08 $02, $80, $00                     ; BE4D
    MSG_RANGE $06, $6B, $0D                 ; BE51
    OP_08 $02, $80, $01                     ; BE55
    HIDE_ACTORS {$02}                       ; BE59
    OP_08 $09, $20, $01                     ; BE5C
    HIDE_ACTORS {$09}                       ; BE60
    SET_VEHICLE $02                         ; BE63
    TAKE_DOOR $00                           ; BE65
    END_SCRIPT                              ; BE67
Script_B3:
    REQUIRE_CLEAR $9A                       ; BE68
    REQUIRE_A_BUTTON                        ; BE6A
    REQUIRE_FACING $08                      ; BE6B
    SET_FLAG $9A                            ; BE6D
    MSG_RANGE $06, $94, $08                 ; BE6F
    END_SCRIPT                              ; BE73
Script_B4:
    REQUIRE_CLEAR $9A                       ; BE74
    POS_TRIGGER $08, $0020, $0070, $10      ; BE76
    SET_FLAG $9A                            ; BE7D
    MSG_RANGE $06, $94, $02                 ; BE7F
    OP_08 $00, $20, $00                     ; BE83
    MSG_RANGE $06, $96, $06                 ; BE87
    END_SCRIPT                              ; BE8B
Script_B5:
    REQUIRE_SET $9A                         ; BE8C
    REQUIRE_A_BUTTON                        ; BE8E
    REQUIRE_FACING $08                      ; BE8F
    MSG_RANGE $06, $98, $01                 ; BE91
    END_SCRIPT                              ; BE95
Script_B6:
    REQUIRE_CLEAR $9C                       ; BE96
    POS_TRIGGER $08, $0050, $0070, $40      ; BE98
    SET_FLAG $9C                            ; BE9F
    WALK_TO_CELL $05, $06                          ; BEA1
    OP_08 $00, $20, $00                     ; BEA4
    WALK_AS_PLAYER $00, $20, $01                     ; BEA8
    PLACE_ACTOR $01, $0B, $FFFF, $FFFF      ; BEAC
    OP_08 $01, $20, $01                     ; BEB3
    OP_08 $01, $10, $00                     ; BEB7
    MSG_RANGE $06, $AD, $08                 ; BEBB
    TAKE_DOOR $00                           ; BEBF
    END_SCRIPT                              ; BEC1
Script_B7:
    REQUIRE_CLEAR $9F                       ; BEC2
    POS_TRIGGER $08, $0030, $0040, $00      ; BEC4
    OP_08 $00, $20, $00                     ; BECB
    MSG_RANGE $07, $00, $01                 ; BECF
    YESNO_GOTO $07, $03, $B8, $FF           ; BED3
    YESNO_GOTO $07, $01, $B9, $FF           ; BED8
    OP_26 $2C, $01, $00, $BA                ; BEDD
    TAKE_GIL $2C, $01, $00, $00, $00        ; BEE2
    MSG_RANGE $07, $02, $01                 ; BEE8
    OP_08 $00, $80, $01                     ; BEEC
    TAKE_DOOR $00                           ; BEF0
    END_SCRIPT                              ; BEF2
Script_B8:
    OP_08 $00, $40, $01                     ; BEF3
    END_SCRIPT                              ; BEF7
Script_B9:
    OP_26 $B8, $0B, $00, $BA                ; BEF8
    TAKE_GIL $B8, $0B, $00, $00, $00        ; BEFD
    SET_FLAG $9F                            ; BF03
    MSG_LIST $07, {$FC}                     ; BF05
    OP_08 $00, $80, $01                     ; BF09
    TAKE_DOOR $00                           ; BF0D
    END_SCRIPT                              ; BF0F
Script_BA:
    MSG_RANGE $07, $FB, $01                 ; BF10
    OP_08 $00, $40, $01                     ; BF14
    END_SCRIPT                              ; BF18
Script_BB:
    REQUIRE_SET $9F                         ; BF19
    POS_TRIGGER $08, $0030, $0040, $00      ; BF1B
    OP_08 $00, $20, $00                     ; BF22
    MSG_LIST $07, {$00, $04}                ; BF26
    OP_08 $00, $80, $01                     ; BF2B
    TAKE_DOOR $00                           ; BF2F
    END_SCRIPT                              ; BF31
Script_BC:
    REQUIRE_A_BUTTON                        ; BF32
    REQUIRE_CLEAR $A1                       ; BF33
    REQUIRE_FACING $01                      ; BF35
    SET_FLAG $A1                            ; BF37
    MSG_RANGE $07, $17, $0F                 ; BF39
    END_SCRIPT                              ; BF3D
; field script nothing points to (no table entry, CALL or pointer): never runs
DeadScript_BF3E:
    REQUIRE_A_BUTTON                        ; BF3E
    REQUIRE_SET $A1                         ; BF3F
    REQUIRE_FACING $01                      ; BF41
    MSG_RANGE $07, $FD, $01                 ; BF43
    END_SCRIPT                              ; BF47
Script_BE:
    REQUIRE_A_BUTTON                        ; BF48
    REQUIRE_CLEAR $A6                       ; BF49
    REQUIRE_FACING $02                      ; BF4B
    SET_FLAG $A6                            ; BF4D
    MSG_RANGE $07, $6A, $03                 ; BF4F
    END_SCRIPT                              ; BF53
Script_BF:
    REQUIRE_A_BUTTON                        ; BF54
    REQUIRE_SET $A6                         ; BF55
    REQUIRE_CLEAR $A8                       ; BF57
    REQUIRE_FACING $02                      ; BF59
    MSG_RANGE $07, $6C, $01                 ; BF5B
    END_SCRIPT                              ; BF5F
; terminator overwritten at BF93
ScriptCDBroken:
    REQUIRE_SET $B4                         ; BF60
    REQUIRE_CLEAR $B5                       ; BF62
    POS_TRIGGER $05, $0040, $01A0, $00      ; BF64
    SET_FLAG $B5                            ; BF6B
    WALK_AS_PLAYER $00, $10, $0B                     ; BF6D
    OP_08 $00, $80, $02                     ; BF71
    WALK_AS_PLAYER $00, $10, $09                     ; BF75
    OP_08 $00, $40, $02                     ; BF79
    WALK_AS_PLAYER $00, $10, $04                     ; BF7D
    OP_08 $00, $80, $02                     ; BF81
    MSG_RANGE $08, $81, $03                 ; BF85
    HIDE_ACTORS {$03, $04, $05, $09}        ; BF89
    OP_08 $00, $40, $01                     ; BF8F
ScrOp04_MsgList:
    lda  $A8                        ; BF93
    cmp  #$A7                       ; BF95
    bne  @skip                      ; BF97
    lda  zp_script_lo               ; BF99
    cmp  #$08                       ; BF9B
    bne  @skip                      ; BF9D
    lda  #$16                       ; BF9F
    jsr  Far_PlaySong               ; BFA1
@skip:
    jmp  ScrOp03_RequireClear_Tail                      ; BFA4

    .byte $00                                                       ; BFA7
ScrOp29_MsgRange:
    lda  $A8                        ; BFA8
    cmp  #$B2                       ; BFAA
    bne  @skip                      ; BFAC
    lda  zp_script_lo               ; BFAE
    cmp  #$B9                       ; BFB0
    bne  @skip                      ; BFB2
    lda  #$1E                       ; BFB4
    jsr  Far_PlaySong               ; BFB6
@skip:
    jmp  ScrOp28_MsgOnce_Tail                      ; BFB9

MessageSongHook:
    cmp  #$60                       ; BFBC
    bne  @skip2                     ; BFBE
    pha                             ; BFC0
    lda  $A8                        ; BFC1
    cmp  #$BE                       ; BFC3
    bne  @skip                      ; BFC5
    lda  zp_script_lo               ; BFC7
    cmp  #$1A                       ; BFC9
    bne  @skip                      ; BFCB
    lda  #$1A                       ; BFCD
    jsr  Far_PlaySong               ; BFCF
@skip:
    pla                             ; BFD2
@skip2:
    jmp  FarDrawMessage             ; BFD3

    .byte $00,$02,$0A,$01,$FF,$FF                                   ; BFD6
Script_C1:
    REQUIRE_A_BUTTON                        ; BFDC
    REQUIRE_FACING $06                      ; BFDD
    MSG_RANGE $08, $15, $01                 ; BFDF
    END_SCRIPT                              ; BFE3
Script_C3:
    REQUIRE_CLEAR $AD                       ; BFE4
    POS_TRIGGER $08, $0060, $0100, $00      ; BFE6
    SET_FLAG $AD                            ; BFED
    PLACE_ACTOR $01, $03, $00C0, $00A0      ; BFEF
    OP_08 $01, $10, $01                     ; BFF6
    WALK_AS_PLAYER $00, $10, $0B                     ; BFFA
    WALK_AS_PLAYER $00, $80, $07                     ; BFFE
    OP_08 $00, $20, $01                     ; C002
    PLACE_ACTOR $04, $03, $00F0, $0090      ; C006
    MSG_RANGE $08, $1C, $04                 ; C00D
    PLACE_ACTOR $02, $05, $00C0, $0090      ; C011
    OP_08 $02, $40, $01                     ; C018
    OP_08 $02, $10, $00                     ; C01C
    OP_08 $01, $20, $00                     ; C020
    MSG_RANGE $08, $20, $02                 ; C024
    HIDE_ACTORS {$04}                       ; C028
    OP_08 $02, $80, $01                     ; C02B
    HIDE_ACTORS {$02}                       ; C02F
    OP_08 $01, $20, $01                     ; C032
    OP_08 $01, $80, $01                     ; C036
    HIDE_ACTORS {$01}                       ; C03A
    END_SCRIPT                              ; C03D
    .byte $30,$30,$30,$30,$30,$30,$30,$30,$30,$FF                   ; C03E
Script_C4:
    REQUIRE_A_BUTTON                        ; C048
    REQUIRE_FACING $01                      ; C049
    MSG_RANGE $08, $3E, $01                 ; C04B
    END_SCRIPT                              ; C04F
Script_EC:
    REQUIRE_CLEAR $E2                       ; C050
    REQUIRE_SET $D1                         ; C052
    REQUIRE_SET $D2                         ; C054
    REQUIRE_A_BUTTON                        ; C056
    REQUIRE_FACING $01                      ; C057
    OP_3A $01, {$D3, $D4, $D5, $D6, $D7, $D8, $D9, $DA, $DB, $DC, $DD, $DE, $DF, $E0, $E1}, $EB; C059
    MSG_RANGE $0C, $36, $01                 ; C06C
    WAIT $C8                                ; C070
    HIDE_ACTORS {$03, $04, $05, $06, $07}   ; C072
    IF_CLEAR_RUN $DE, $ED                   ; C079
    GIVE_KEY_ITEM $17                       ; C07C
    MSG_RANGE $0E, $34, $01                 ; C07E
    SET_FLAG $E2                            ; C082
    CLEAR_FLAG $D1                          ; C084
    CLEAR_FLAG $D2                          ; C086
    CLEAR_FLAG $D3                          ; C088
    CLEAR_FLAG $D4                          ; C08A
    CLEAR_FLAG $D5                          ; C08C
    CLEAR_FLAG $D6                          ; C08E
    CLEAR_FLAG $D7                          ; C090
    CLEAR_FLAG $D8                          ; C092
    CLEAR_FLAG $D9                          ; C094
    CLEAR_FLAG $DA                          ; C096
    CLEAR_FLAG $DB                          ; C098
    CLEAR_FLAG $DC                          ; C09A
    CLEAR_FLAG $DD                          ; C09C
    CLEAR_FLAG $DE                          ; C09E
    CLEAR_FLAG $DF                          ; C0A0
    CLEAR_FLAG $E0                          ; C0A2
    CLEAR_FLAG $E1                          ; C0A4
    END_SCRIPT                              ; C0A6
    .byte $4C,$75,$67,$69,$61,$32,$30,$30,$39,$30,$30,$30,$FF       ; C0A7
Script_C6:
    REQUIRE_CLEAR $AF                       ; C0B4
    POS_TRIGGER $08, $0040, $01A0, $00      ; C0B6
    MSG_RANGE $08, $1B, $01                 ; C0BD
    OP_08 $00, $40, $00                     ; C0C1
    END_SCRIPT                              ; C0C5
Script_C7:
    REQUIRE_SET $AF                         ; C0C6
    REQUIRE_CLEAR $B0                       ; C0C8
    POS_TRIGGER $08, $00B0, $00D0, $00      ; C0CA
    HIDE_ACTORS {$07}                       ; C0D1
    PLACE_ACTOR $02, $05, $00A0, $0020      ; C0D4
    END_SCRIPT                              ; C0DB
; unused: the same 26-byte pattern and $30 fill after both scripts 68 and C7 (left by the hack's editor); nothing reads it
    .res 20, $30                                                    ; C0DC
    .byte $10,$15,$19,$08,$21,$01,$03,$15,$12,$05,$03,$12,$15,$21,$20,$09; C0F0
    .byte $14,$07,$03,$12,$15,$21,$20,$09,$14,$07,$30,$30,$30,$30,$30,$30; C100
    .byte $30,$30,$30,$30,$30,$30,$30,$30,$FF                       ; C110
Script_C9:
    REQUIRE_CLEAR $B2                       ; C119
    POS_TRIGGER $08, $0160, $0280, $00      ; C11B
    SET_FLAG $B2                            ; C122
    OP_08 $00, $80, $01                     ; C124
    PLACE_ACTOR $02, $08, $FFFF, $FFFF      ; C128
    OP_08 $02, $80, $02                     ; C12F
    OP_08 $02, $40, $00                     ; C133
    OP_08 $00, $80, $00                     ; C137
    PLACE_ACTOR $01, $0B, $FFFF, $FFFF      ; C13B
    OP_08 $01, $80, $01                     ; C142
    OP_08 $01, $80, $00                     ; C146
    MSG_RANGE $08, $5B, $03                 ; C14A
    OP_08 $01, $40, $01                     ; C14E
    HIDE_ACTORS {$01}                       ; C152
    OP_08 $02, $40, $02                     ; C155
    HIDE_ACTORS {$02}                       ; C159
    END_SCRIPT                              ; C15C
Script_CB:
    REQUIRE_A_BUTTON                        ; C15D
    REQUIRE_FACING $01                      ; C15E
    MSG_RANGE $08, $80, $01                 ; C160
    END_SCRIPT                              ; C164
Script_CC:
    REQUIRE_A_BUTTON                        ; C165
    REQUIRE_FACING $02                      ; C166
    MSG_RANGE $08, $7F, $01                 ; C168
    END_SCRIPT                              ; C16C
Script_CE:
    REQUIRE_SET $B5                         ; C16D
    REQUIRE_CLEAR $B6                       ; C16F
    POS_TRIGGER $0B, $0120, $0140, $04      ; C171
    SET_FLAG $B6                            ; C178
    WALK_TO_CELL $12, $17                          ; C17A
    OP_08 $00, $20, $00                     ; C17D
    PLACE_ACTOR $01, $02, $00A0, $01B0      ; C181
    OP_08 $01, $10, $01                     ; C188
    MSG_RANGE $08, $84, $02                 ; C18C
    OP_08 $01, $10, $02                     ; C190
    OP_08 $01, $80, $03                     ; C194
    OP_08 $01, $10, $04                     ; C198
    OP_08 $01, $80, $01                     ; C19C
    OP_08 $01, $10, $00                     ; C1A0
    PLACE_ACTOR $02, $02, $00A0, $01B0      ; C1A4
    OP_08 $02, $10, $03                     ; C1AB
    OP_08 $02, $80, $03                     ; C1AF
    OP_08 $02, $10, $05                     ; C1B3
    OP_08 $02, $80, $00                     ; C1B7
    MSG_RANGE $08, $86, $03                 ; C1BB
    PARTY_ADD $04, $05                      ; C1BF
    OP_08 $01, $10, $01                     ; C1C2
    HIDE_ACTORS {$01}                       ; C1C6
Script_CF:
    REQUIRE_A_BUTTON                        ; C1C9
    REQUIRE_FACING $02                      ; C1CA
    REQUIRE_SET $B6                         ; C1CC
    MSG_RANGE $08, $86, $01                 ; C1CE
    END_SCRIPT                              ; C1D2
Script_D0:
    REQUIRE_A_BUTTON                        ; C1D3
    REQUIRE_FACING $02                      ; C1D4
    REQUIRE_CLEAR $BA                       ; C1D6
    MSG_RANGE $08, $FB, $01                 ; C1D8
    END_SCRIPT                              ; C1DC
; hack's event (E5 on map 8F): battles 1B 1C 1D vs the old characters, 01 vs Lugia2009, 20000 gil
Event65_Lugia:
    REQUIRE_CLEAR $FE                       ; C1DD
    POS_TRIGGER $08, $0060, $0260, $40      ; C1DF
    WALK_TO_CELL $08, $26                          ; C1E6
    OP_08 $00, $80, $00                     ; C1E9
    SET_FLAG $FE                            ; C1ED
    MSG_RANGE $0A, $9D, $01                 ; C1EF
    OP_08 $07, $40, $03                     ; C1F3
    MSG_RANGE $0A, $9E, $02                 ; C1F7
    OP_08 $07, $80, $00                     ; C1FB
    WAIT $A0                                ; C1FF
    OP_08 $07, $40, $00                     ; C201
    MSG_RANGE $0A, $A0, $01                 ; C205
    OP_08 $07, $80, $03                     ; C209
    MSG_RANGE $0A, $A1, $03                 ; C20D
    FADE_IN                                 ; C211
    FADE_IN                                 ; C212
    FADE_IN                                 ; C213
    OP_08 $07, $20, $02                     ; C214
    WAIT $70                                ; C218
    PLACE_ACTOR $08, $05, $0070, $0230      ; C21A
    PLACE_ACTOR $0A, $05, $0080, $0230      ; C221
    PLACE_ACTOR $0E, $05, $0090, $0230      ; C228
    MSG_RANGE $0A, $A4, $03                 ; C22F
    OP_08 $07, $40, $00                     ; C233
    WAIT $32                                ; C237
    OP_08 $07, $10, $00                     ; C239
    MSG_RANGE $0A, $A7, $01                 ; C23D
    BATTLE $1B, $00, $FE                    ; C241
    HIDE_ACTORS {$0A, $0E, $08}             ; C245
    FADE_IN                                 ; C24A
    PLACE_ACTOR $0B, $05, $0070, $0230      ; C24B
    PLACE_ACTOR $0D, $05, $0090, $0230      ; C252
    FADE_IN                                 ; C259
    FADE_IN                                 ; C25A
    FADE_IN                                 ; C25B
    MSG_RANGE $0A, $A8, $02                 ; C25C
    BATTLE $1C, $00, $FE                    ; C260
    HIDE_ACTORS {$0B, $0D}                  ; C264
    FADE_IN                                 ; C268
    PLACE_ACTOR $09, $05, $0070, $0230      ; C269
    PLACE_ACTOR $0C, $05, $0090, $0230      ; C270
    FADE_IN                                 ; C277
    FADE_IN                                 ; C278
    FADE_IN                                 ; C279
    MSG_RANGE $0A, $AA, $02                 ; C27A
    BATTLE $1D, $00, $FE                    ; C27E
    HIDE_ACTORS {$09, $0C}                  ; C282
    FADE_IN                                 ; C286
    WAIT $A0                                ; C287
    MSG_RANGE $0A, $AC, $01                 ; C289
    OP_08 $07, $10, $02                     ; C28D
    OP_08 $07, $40, $00                     ; C291
    MSG_RANGE $0A, $AD, $02                 ; C295
    OP_08 $07, $40, $03                     ; C299
    BATTLE $01, $00, $FE                    ; C29D
    FADE_IN                                 ; C2A1
    MSG_RANGE $0A, $AF, $01                 ; C2A2
    OP_08 $07, $80, $03                     ; C2A6
    GIVE_GIL $20, $4E, $00                  ; C2AA
    END_SCRIPT                              ; C2AE
Script_D2:
    REQUIRE_SET $BB                         ; C2AF
    REQUIRE_A_BUTTON                        ; C2B1
    REQUIRE_FACING $01                      ; C2B2
    MSG_RANGE $08, $CB, $01                 ; C2B4
    END_SCRIPT                              ; C2B8
Script_D3:
    REQUIRE_SET $BB                         ; C2B9
    REQUIRE_CLEAR $BC                       ; C2BB
    POS_TRIGGER $05, $0080, $0400, $00      ; C2BD
    SET_FLAG $BC                            ; C2C4
    OP_08 $00, $20, $01                     ; C2C6
    OP_08 $00, $40, $00                     ; C2CA
    OP_08 $02, $80, $00                     ; C2CE
    MSG_RANGE $08, $CC, $03                 ; C2D2
    PLACE_ACTOR $01, $05, $0080, $03F0      ; C2D6
    OP_08 $01, $40, $03                     ; C2DD
    OP_08 $01, $20, $00                     ; C2E1
    OP_08 $02, $10, $00                     ; C2E5
    MSG_RANGE $08, $CF, $02                 ; C2E9
    OP_08 $02, $80, $01                     ; C2ED
    OP_08 $02, $10, $02                     ; C2F1
    OP_08 $02, $80, $01                     ; C2F5
    OP_08 $02, $10, $02                     ; C2F9
    OP_08 $02, $80, $00                     ; C2FD
    OP_08 $00, $40, $02                     ; C301
    OP_08 $00, $10, $00                     ; C305
    MSG_RANGE $08, $D1, $02                 ; C309
    OP_08 $01, $40, $01                     ; C30D
    OP_08 $01, $20, $02                     ; C311
    OP_08 $01, $40, $07                     ; C315
    HIDE_ACTORS {$01}                       ; C319
    MSG_RANGE $08, $D4, $01                 ; C31C
    OP_08 $02, $20, $03                     ; C320
    OP_08 $02, $40, $02                     ; C324
    OP_08 $02, $20, $00                     ; C328
    MSG_RANGE $08, $D5, $04                 ; C32C
    MSG_RANGE $05, $A0, $01                 ; C330
    MSG_RANGE $08, $D9, $02                 ; C334
    PLACE_ACTOR $01, $08, $0060, $04A0      ; C338
    OP_08 $01, $80, $07                     ; C33F
    OP_08 $01, $10, $02                     ; C343
    OP_08 $01, $80, $00                     ; C347
    OP_08 $02, $40, $00                     ; C34B
    MSG_RANGE $08, $DB, $02                 ; C34F
    OP_08 $02, $80, $02                     ; C353
    OP_08 $02, $10, $03                     ; C357
    OP_08 $02, $80, $00                     ; C35B
    OP_08 $01, $80, $01                     ; C35F
    OP_08 $01, $20, $00                     ; C363
    MSG_RANGE $08, $DD, $01                 ; C367
    OP_08 $01, $40, $01                     ; C36B
    MSG_RANGE $08, $DE, $01                 ; C36F
    PLACE_ACTOR $03, $05, $0080, $03F0      ; C373
    OP_08 $03, $40, $01                     ; C37A
    MSG_RANGE $08, $DF, $01                 ; C37E
    OP_08 $01, $80, $00                     ; C382
    OP_08 $00, $80, $00                     ; C386
    MSG_RANGE $08, $E0, $04                 ; C38A
    OP_0F $00                               ; C38E
    OP_0F $02                               ; C390
    OP_08 $01, $80, $02                     ; C392
    OP_08 $03, $10, $00                     ; C396
    OP_0E $01                               ; C39A
    OP_0E $03                               ; C39C
    OP_16 $01, $03, $82                     ; C39E
    OP_08 $01, $80, $01                     ; C3A2
    HIDE_ACTORS {$01}                       ; C3A6
    MSG_RANGE $08, $E4, $01                 ; C3A9
    OP_08 $03, $10, $03                     ; C3AD
    OP_0E $00                               ; C3B1
    OP_0E $02                               ; C3B3
    OP_08 $02, $20, $00                     ; C3B5
    MSG_RANGE $08, $E5, $01                 ; C3B9
    OP_08 $02, $80, $00                     ; C3BD
    OP_08 $00, $80, $02                     ; C3C1
    OP_08 $00, $10, $01                     ; C3C5
    OP_08 $00, $80, $01                     ; C3C9
    HIDE_ACTORS {$00}                       ; C3CD
    TAKE_DOOR $00                           ; C3D0
    END_SCRIPT                              ; C3D2
    .byte $FF                                                   ; C3D3
; field script nothing points to (no table entry, CALL or pointer): never runs
DeadScript_C3D4:
    REQUIRE_CLEAR $E9                       ; C3D4
    REQUIRE_A_BUTTON                        ; C3D6
    REQUIRE_FACING $02                      ; C3D7
    SET_FLAG $E9                            ; C3D9
    MSG_RANGE $0C, $89, $02                 ; C3DB
    GIVE_KEY_ITEM $1E                       ; C3DF
    MSG_RANGE $0E, $3B, $01                 ; C3E1
    END_SCRIPT                              ; C3E5
    .byte $30,$05,$00,$FF                                       ; C3E6
Script_D4:
    REQUIRE_CLEAR $C0                       ; C3EA
    REQUIRE_A_BUTTON                        ; C3EC
    REQUIRE_FACING $01                      ; C3ED
    SET_FLAG $C0                            ; C3EF
    MSG_RANGE $0A, $00, $0F                 ; C3F1
    END_SCRIPT                              ; C3F5
Script_D5:
    REQUIRE_SET $C0                         ; C3F6
    REQUIRE_A_BUTTON                        ; C3F8
    REQUIRE_FACING $01                      ; C3F9
    MSG_RANGE $0A, $08, $01                 ; C3FB
    END_SCRIPT                              ; C3FF
Script_D6:
    REQUIRE_A_BUTTON                        ; C400
    POS_TRIGGER $08, $0050, $0060, $00      ; C401
    MSG_RANGE $0E, $2E, $01                 ; C408
    OP_08 $00, $20, $03                     ; C40C
    HIDE_ACTORS {$00}                       ; C410
    OP_0E $05                               ; C413
    OP_0E $06                               ; C415
    OP_16 $05, $06, $44                     ; C417
    OP_16 $05, $06, $44                     ; C41B
    OP_16 $05, $06, $44                     ; C41F
    OP_16 $05, $06, $44                     ; C423
    OP_16 $05, $06, $44                     ; C427
    OP_16 $05, $06, $44                     ; C42B
    OP_16 $05, $06, $44                     ; C42F
    OP_16 $05, $06, $44                     ; C433
    TAKE_DOOR $02                           ; C437
    END_SCRIPT                              ; C439
Script_D7:
    REQUIRE_A_BUTTON                        ; C43A
    POS_TRIGGER $05, $00A0, $00A0, $00      ; C43B
    REQUIRE_CLEAR $C1                       ; C442
    MSG_RANGE $0E, $2E, $01                 ; C444
    OP_08 $00, $10, $01                     ; C448
    HIDE_ACTORS {$00}                       ; C44C
    OP_0E $05                               ; C44F
    OP_0E $06                               ; C451
    OP_16 $05, $16, $06                     ; C453
    OP_16 $05, $06, $88                     ; C457
    OP_16 $05, $06, $88                     ; C45B
    OP_16 $05, $06, $88                     ; C45F
    OP_16 $05, $06, $88                     ; C463
    TAKE_DOOR $01                           ; C467
    END_SCRIPT                              ; C469
Script_D8:
    REQUIRE_A_BUTTON                        ; C46A
    POS_TRIGGER $05, $00A0, $00A0, $00      ; C46B
    REQUIRE_SET $C2                         ; C472
    REQUIRE_CLEAR $C7                       ; C474
    MSG_RANGE $0E, $2F, $01                 ; C476
    END_SCRIPT                              ; C47A
Script_D9:
    REQUIRE_A_BUTTON                        ; C47B
    POS_TRIGGER $05, $00A0, $00A0, $00      ; C47C
    REQUIRE_SET $C7                         ; C483
    MSG_RANGE $0E, $2E, $01                 ; C485
    OP_08 $00, $10, $01                     ; C489
    HIDE_ACTORS {$00}                       ; C48D
    OP_0E $05                               ; C490
    OP_0E $06                               ; C492
    OP_16 $05, $16, $06                     ; C494
    OP_16 $05, $06, $88                     ; C498
    OP_16 $05, $06, $88                     ; C49C
    OP_16 $05, $06, $88                     ; C4A0
    OP_16 $05, $06, $88                     ; C4A4
    TAKE_DOOR $01                           ; C4A8
    END_SCRIPT                              ; C4AA
Script_DA:
    REQUIRE_SET $C1                         ; C4AB
    REQUIRE_CLEAR $C2                       ; C4AD
    REQUIRE_A_BUTTON                        ; C4AF
    POS_TRIGGER $05, $00A0, $00A0, $00      ; C4B0
    SET_FLAG $C2                            ; C4B7
    MSG_RANGE $0A, $1A, $03                 ; C4B9
    PLACE_ACTOR $08, $0B, $FFFF, $FFFF      ; C4BD
    OP_08 $08, $20, $01                     ; C4C4
    OP_08 $08, $10, $00                     ; C4C8
    OP_08 $00, $20, $00                     ; C4CC
    MSG_RANGE $0A, $1D, $04                 ; C4D0
    TAKE_DOOR $02                           ; C4D4
    END_SCRIPT                              ; C4D6
Script_DB:
    REQUIRE_SET $C1                         ; C4D7
    REQUIRE_CLEAR $C7                       ; C4D9
    POS_TRIGGER $05, $0070, $00D0, $10      ; C4DB
    MSG_RANGE $0E, $30, $01                 ; C4E2
    OP_08 $00, $80, $01                     ; C4E6
    END_SCRIPT                              ; C4EA
Script_DC:
    REQUIRE_A_BUTTON                        ; C4EB
    REQUIRE_FACING $05                      ; C4EC
    MSG_RANGE $0A, $50, $01                 ; C4EE
    END_SCRIPT                              ; C4F2
Script_F0:
    REQUIRE_SET $E3                         ; C4F3
    REQUIRE_CLEAR $E4                       ; C4F5
    POS_TRIGGER $08, $0070, $00F0, $00      ; C4F7
    PLACE_ACTOR $03, $02, $FFFF, $FFFF      ; C4FE
    OP_08 $03, $10, $01                     ; C505
    OP_08 $03, $80, $00                     ; C509
    PLACE_ACTOR $01, $02, $FFFF, $FFFF      ; C50D
    OP_08 $01, $20, $01                     ; C514
    OP_08 $01, $80, $00                     ; C518
    MSG_RANGE $0C, $45, $01                 ; C51C
    SET_FLAG $E4                            ; C520
    WALK_TO_CELL $07, $0E                          ; C522
    MSG_RANGE $0C, $46, $01                 ; C525
    WALK_AS_PLAYER $00, $80, $03                     ; C529
    OP_0F $00                               ; C52D
    MOVE $80, $04                           ; C52F
    WAIT $60                                ; C532
    FADE_OUT                                ; C534
    WAIT $32                                ; C535
    FADE_IN                                 ; C537
    OP_08 $00, $40, $00                     ; C538
    WAIT $60                                ; C53C
    FADE_IN                                 ; C53E
    FADE_IN                                 ; C53F
    FADE_IN                                 ; C540
    OP_2A $00, $05                          ; C541
    OP_08 $00, $10, $00                     ; C544
    WAIT $60                                ; C548
    OP_08 $00, $20, $00                     ; C54A
    PLACE_ACTOR $04, $08, $0060, $00B0      ; C54E
    OP_08 $04, $80, $00                     ; C555
    WAIT $60                                ; C559
    OP_08 $00, $80, $00                     ; C55B
    WAIT $A0                                ; C55F
    OP_0E $00                               ; C561
    OP_16 $00, $04, $88                     ; C563
    WAIT $A0                                ; C567
    OP_16 $00, $04, $88                     ; C569
    MSG_RANGE $0C, $47, $02                 ; C56D
    OP_08 $00, $20, $00                     ; C571
    WAIT $32                                ; C575
    OP_08 $00, $20, $00                     ; C577
    OP_16 $00, $04, $44                     ; C57B
    HIDE_ACTORS {$04}                       ; C57F
    OP_08 $00, $10, $00                     ; C582
    MSG_RANGE $0C, $49, $01                 ; C586
    WAIT $32                                ; C58A
    OP_2A $00, $05                          ; C58C
    OP_08 $00, $40, $00                     ; C58F
    WAIT $32                                ; C593
    OP_08 $00, $80, $00                     ; C595
    WAIT $A0                                ; C599
    OP_08 $02, $80, $00                     ; C59B
    WAIT $20                                ; C59F
    FADE_IN                                 ; C5A1
    FADE_IN                                 ; C5A2
    FADE_IN                                 ; C5A3
    PLACE_ACTOR $04, $02, $0070, $0008      ; C5A4
    OP_08 $04, $40, $07                     ; C5AB
    OP_08 $02, $10, $00                     ; C5AF
    WAIT $10                                ; C5B3
    OP_08 $02, $20, $00                     ; C5B5
    WAIT $60                                ; C5B9
    OP_08 $04, $10, $00                     ; C5BB
    WAIT $60                                ; C5BF
    OP_08 $04, $40, $00                     ; C5C1
    WAIT $32                                ; C5C5
    PLACE_ACTOR $04, $02, $0070, $0080      ; C5C7
    OP_0E $00                               ; C5CE
    OP_16 $04, $00, $88                     ; C5D0
    OP_08 $04, $10, $00                     ; C5D4
    OP_08 $02, $40, $01                     ; C5D8
    OP_2A $00, $02                          ; C5DC
    OP_08 $00, $40, $00                     ; C5DF
    OP_08 $02, $40, $00                     ; C5E3
    PLACE_ACTOR $00, $05, $0070, $0093      ; C5E7
    WAIT $05                                ; C5EE
    OP_2A $02, $05                          ; C5F0
    OP_08 $02, $10, $00                     ; C5F3
    OP_08 $04, $20, $00                     ; C5F7
    MSG_RANGE $0C, $4A, $04                 ; C5FB
    OP_08 $04, $10, $00                     ; C5FF
    WAIT $16                                ; C603
    MSG_RANGE $0C, $4E, $04                 ; C605
    WAIT $32                                ; C609
    MSG_RANGE $0C, $52, $01                 ; C60B
    WAIT $32                                ; C60F
    MSG_RANGE $0C, $53, $01                 ; C611
    OP_2A $02, $05                          ; C615
    OP_2A $00, $02                          ; C618
    OP_08 $02, $40, $00                     ; C61B
    OP_08 $00, $80, $01                     ; C61F
    MSG_RANGE $0C, $54, $01                 ; C623
    WAIT $60                                ; C627
    MSG_RANGE $0C, $55, $01                 ; C629
    OP_0F $00                               ; C62D
    OP_16 $04, $09, $88                     ; C62F
    MSG_RANGE $0C, $56, $01                 ; C633
    OP_16 $04, $04, $88                     ; C637
    OP_16 $04, $04, $88                     ; C63B
    OP_16 $04, $04, $88                     ; C63F
    HIDE_ACTORS {$04}                       ; C643
    FADE_IN                                 ; C646
    FADE_IN                                 ; C647
    FADE_IN                                 ; C648
    FADE_IN                                 ; C649
    FADE_IN                                 ; C64A
    BATTLE $23, $00, $00                    ; C64B
    MSG_RANGE $0C, $57, $02                 ; C64F
    OP_08 $00, $40, $00                     ; C653
    WAIT $32                                ; C657
    OP_16 $01, $03, $88                     ; C659
    OP_0E $00                               ; C65D
    OP_08 $01, $10, $01                     ; C65F
    OP_08 $01, $80, $04                     ; C663
    WAIT $A0                                ; C667
    OP_08 $01, $20, $01                     ; C669
    OP_08 $01, $10, $00                     ; C66D
    OP_08 $03, $20, $01                     ; C671
    OP_08 $03, $80, $04                     ; C675
    WAIT $A0                                ; C679
    OP_08 $03, $10, $01                     ; C67B
    OP_08 $03, $20, $00                     ; C67F
    OP_08 $00, $40, $01                     ; C683
    PLACE_ACTOR $00, $05, $0070, $0093      ; C687
    OP_2A $00, $02                          ; C68E
    OP_16 $00, $02, $44                     ; C691
    OP_16 $00, $02, $44                     ; C695
    OP_16 $00, $02, $44                     ; C699
    OP_16 $00, $02, $44                     ; C69D
    OP_0F $00                               ; C6A1
    OP_0F $02                               ; C6A3
    MOVE $40, $07                           ; C6A5
    OP_16 $00, $02, $44                     ; C6A8
    OP_16 $00, $02, $44                     ; C6AC
    OP_08 $02, $20, $00                     ; C6B0
    OP_16 $00, $02, $22                     ; C6B4
    OP_08 $02, $40, $00                     ; C6B8
    WAIT $60                                ; C6BC
    OP_2A $02, $05                          ; C6BE
    OP_08 $02, $10, $00                     ; C6C1
    WAIT $60                                ; C6C5
    OP_2A $02, $05                          ; C6C7
    OP_08 $02, $40, $00                     ; C6CA
    OP_08 $00, $40, $01                     ; C6CE
    OP_2A $02, $05                          ; C6D2
    OP_08 $02, $10, $00                     ; C6D5
    TAKE_DOOR $00                           ; C6D9
    END_SCRIPT                              ; C6DB
    .byte $FF                                                       ; C6DC
Script_DF:
    REQUIRE_SET $CE                         ; C6DD
    REQUIRE_CLEAR $CF                       ; C6DF
    POS_TRIGGER $08, $0110, $0030, $30      ; C6E1
    SET_FLAG $CF                            ; C6E8
    MSG_RANGE $0C, $2B, $02                 ; C6EA
    END_SCRIPT                              ; C6EE
Script_E0:
    REQUIRE_SET $CE                         ; C6EF
    REQUIRE_CLEAR $CF                       ; C6F1
    REQUIRE_A_BUTTON                        ; C6F3
    REQUIRE_FACING $02                      ; C6F4
    SET_FLAG $CF                            ; C6F6
    MSG_RANGE $0C, $2B, $02                 ; C6F8
    END_SCRIPT                              ; C6FC
Script_E1:
    REQUIRE_SET $CF                         ; C6FD
    REQUIRE_A_BUTTON                        ; C6FF
    REQUIRE_FACING $02                      ; C700
    MSG_RANGE $0C, $FB, $01                 ; C702
    END_SCRIPT                              ; C706
Script_E2:
    REQUIRE_CLEAR $CE                       ; C707
    REQUIRE_A_BUTTON                        ; C709
    REQUIRE_FACING $02                      ; C70A
    MSG_RANGE $0C, $FC, $01                 ; C70C
    END_SCRIPT                              ; C710
Script_E3:
    REQUIRE_A_BUTTON                        ; C711
    REQUIRE_FACING $02                      ; C712
    REQUIRE_CLEAR $CE                       ; C714
    MSG_RANGE $0C, $2B, $01                 ; C716
    END_SCRIPT                              ; C71A
Script_E4:
    REQUIRE_A_BUTTON                        ; C71B
    REQUIRE_FACING $02                      ; C71C
    REQUIRE_SET $CE                         ; C71E
    MSG_RANGE $0C, $26, $02                 ; C720
    END_SCRIPT                              ; C724
Script_E5:
    REQUIRE_SET $CE                         ; C725
    REQUIRE_CLEAR $D0                       ; C727
    REQUIRE_A_BUTTON                        ; C729
    REQUIRE_FACING $01                      ; C72A
    SET_FLAG $D0                            ; C72C
    MSG_RANGE $0C, $28, $08                 ; C72E
    YESNO_GOTO $0C, $31, $E6, $FF           ; C732
    SET_FLAG $D2                            ; C737
    MSG_RANGE $0C, $33, $03                 ; C739
    SET_FLAG $D1                            ; C73D
    END_SCRIPT                              ; C73F
Script_E6:
    SET_FLAG $D2                            ; C740
    MSG_RANGE $0C, $33, $03                 ; C742
    SET_FLAG $D1                            ; C746
    END_SCRIPT                              ; C748
Script_E7:
    REQUIRE_CLEAR $CE                       ; C749
    REQUIRE_A_BUTTON                        ; C74B
    REQUIRE_FACING $01                      ; C74C
    MSG_RANGE $0C, $FD, $01                 ; C74E
    END_SCRIPT                              ; C752
Script_E8:
    REQUIRE_CLEAR $E2                       ; C753
    REQUIRE_SET $D0                         ; C755
    REQUIRE_CLEAR $D1                       ; C757
    REQUIRE_A_BUTTON                        ; C759
    REQUIRE_FACING $01                      ; C75A
    MSG_RANGE $0C, $2D, $03                 ; C75C
    YESNO_GOTO $0C, $31, $E6, $FF           ; C760
    MSG_RANGE $0C, $33, $03                 ; C765
    CLEAR_FLAG $D2                          ; C769
    SET_FLAG $D1                            ; C76B
    END_SCRIPT                              ; C76D
Script_E9:
    REQUIRE_SET $E2                         ; C76E
    REQUIRE_A_BUTTON                        ; C770
    REQUIRE_FACING $01                      ; C771
    MSG_RANGE $0C, $FE, $01                 ; C773
Script_EA:
    END_SCRIPT                              ; C777
    .byte $E2                                                   ; C778
; field script nothing points to (no table entry, CALL or pointer): never runs
DeadScript_C779:
    REQUIRE_SET $D1                         ; C779
    REQUIRE_CLEAR $D2                       ; C77B
    REQUIRE_A_BUTTON                        ; C77D
    REQUIRE_FACING $01                      ; C77E
    OP_3A $01, {$D3, $D4, $D5, $D6, $D7, $D8, $D9, $DA, $DB, $DC, $DD, $DE, $DF, $E0, $E1}, $EB; C780
    MSG_RANGE $0C, $36, $01                 ; C793
    WAIT $64                                ; C797
    HIDE_ACTORS {$03, $04, $05, $06, $07}   ; C799
    MSG_RANGE $0E, $33, $01                 ; C7A0
    CLEAR_FLAG $D1                          ; C7A4
    CLEAR_FLAG $D2                          ; C7A6
    CLEAR_FLAG $D3                          ; C7A8
    CLEAR_FLAG $D4                          ; C7AA
    CLEAR_FLAG $D5                          ; C7AC
    CLEAR_FLAG $D6                          ; C7AE
    CLEAR_FLAG $D7                          ; C7B0
    CLEAR_FLAG $D8                          ; C7B2
    CLEAR_FLAG $D9                          ; C7B4
    CLEAR_FLAG $DA                          ; C7B6
    CLEAR_FLAG $DB                          ; C7B8
    CLEAR_FLAG $DC                          ; C7BA
    CLEAR_FLAG $DD                          ; C7BC
    CLEAR_FLAG $DE                          ; C7BE
    CLEAR_FLAG $DF                          ; C7C0
    CLEAR_FLAG $E0                          ; C7C2
    CLEAR_FLAG $E1                          ; C7C4
    END_SCRIPT                              ; C7C6
Script_EB:
    MSG_RANGE $0E, $32, $01                 ; C7C7
    END_SCRIPT                              ; C7CB
    .byte $FF                                                       ; C7CC
Script_ED:
    MSG_RANGE $0E, $33, $01                 ; C7CD
    CLEAR_FLAG $D1                          ; C7D1
    CLEAR_FLAG $D2                          ; C7D3
    CLEAR_FLAG $D3                          ; C7D5
    CLEAR_FLAG $D4                          ; C7D7
    CLEAR_FLAG $D5                          ; C7D9
    CLEAR_FLAG $D6                          ; C7DB
    CLEAR_FLAG $D7                          ; C7DD
    CLEAR_FLAG $D8                          ; C7DF
    CLEAR_FLAG $D9                          ; C7E1
    CLEAR_FLAG $DA                          ; C7E3
    CLEAR_FLAG $DB                          ; C7E5
    CLEAR_FLAG $DC                          ; C7E7
    CLEAR_FLAG $DD                          ; C7E9
    CLEAR_FLAG $DE                          ; C7EB
    CLEAR_FLAG $DF                          ; C7ED
    CLEAR_FLAG $E0                          ; C7EF
    CLEAR_FLAG $E1                          ; C7F1
    END_SCRIPT                              ; C7F3
Script_EE:
    POS_TRIGGER $08, $0080, $0000, $00      ; C7F4
    IF_CLEAR_RUN $E2, $EF                   ; C7FB
    TAKE_DOOR $00                           ; C7FE
    END_SCRIPT                              ; C800
Script_EF:
    TAKE_DOOR $01                           ; C801
    END_SCRIPT                              ; C803
; field script nothing points to (no table entry, CALL or pointer): never runs
DeadScript_C804:
    REQUIRE_SET $E3                         ; C804
    REQUIRE_CLEAR $E4                       ; C806
    POS_TRIGGER $08, $0070, $00F0, $00      ; C808
    MSG_RANGE $0C, $45, $01                 ; C80F
    SET_FLAG $E4                            ; C813
    WALK_TO_CELL $07, $0E                   ; C815
    MSG_RANGE $0C, $46, $01                 ; C818
    PLACE_ACTOR $03, $02, $FFFF, $FFFF      ; C81C
    OP_08 $03, $10, $01                     ; C823
    OP_08 $03, $20, $00                     ; C827
    MSG_RANGE $0C, $47, $01                 ; C82B
    PLACE_ACTOR $01, $08, $FFFF, $FFFF      ; C82F
    OP_08 $01, $80, $01                     ; C836
    OP_08 $01, $40, $00                     ; C83A
    MSG_RANGE $0C, $48, $01                 ; C83E
    WALK_AS_PLAYER $00, $40, $02            ; C842
    OP_08 $00, $80, $00                     ; C846
    MSG_RANGE $0C, $49, $01                 ; C84A
    PLACE_ACTOR $04, $05, $0080, $0020      ; C84E
    OP_08 $04, $40, $04                     ; C855
    OP_08 $02, $80, $00                     ; C859
    OP_08 $03, $80, $00                     ; C85D
    MSG_RANGE $0C, $4A, $01                 ; C861
    WALK_AS_PLAYER $00, $80, $01            ; C865
    OP_08 $01, $20, $00                     ; C869
    OP_0E $01                               ; C86D
    OP_16 $01, $00, $28                     ; C86F
    OP_0F $01                               ; C873
    OP_08 $01, $80, $00                     ; C875
    OP_08 $02, $40, $00                     ; C879
    MSG_RANGE $0C, $4B, $0C                 ; C87D
    BATTLE $23, $00, $00                    ; C881
    OP_08 $04, $80, $05                     ; C885
    HIDE_ACTORS {$04}                       ; C889
    MSG_RANGE $0C, $57, $02                 ; C88C
    OP_08 $00, $80, $01                     ; C890
    OP_08 $00, $20, $01                     ; C894
    OP_08 $00, $80, $02                     ; C898
    OP_08 $00, $10, $01                     ; C89C
    OP_08 $00, $40, $01                     ; C8A0
    OP_0E $02                               ; C8A4
    OP_2A $00, $02                          ; C8A6
    OP_16 $00, $02, $44                     ; C8A9
    OP_16 $00, $02, $44                     ; C8AD
    OP_16 $00, $02, $44                     ; C8B1
    OP_08 $01, $40, $00                     ; C8B5
    OP_08 $03, $40, $00                     ; C8B9
    OP_16 $00, $02, $44                     ; C8BD
    OP_08 $00, $20, $00                     ; C8C1
    OP_08 $02, $20, $00                     ; C8C5
    OP_16 $00, $02, $22                     ; C8C9
    OP_16 $00, $02, $22                     ; C8CD
    OP_16 $00, $02, $22                     ; C8D1
    OP_2A $00, $02                          ; C8D5
    OP_08 $00, $40, $00                     ; C8D8
    OP_08 $02, $40, $01                     ; C8DC
    PLACE_ACTOR $05, $05, $0040, $00B0      ; C8E0
    HIDE_ACTORS {$02}                       ; C8E7
    OP_08 $05, $40, $04                     ; C8EA
    HIDE_ACTORS {$05}                       ; C8EE
    TAKE_DOOR $00                           ; C8F1
    END_SCRIPT                              ; C8F3
Script_F1:
    REQUIRE_CLEAR $E7                       ; C8F4
    REQUIRE_FACING $05                      ; C8F6
    REQUIRE_A_BUTTON                        ; C8F8
    MSG_RANGE $0C, $72, $01                 ; C8F9
    END_SCRIPT                              ; C8FD
Script_F2_C8FE:
    REQUIRE_SET $E7                         ; C8FE
    REQUIRE_FACING $05                      ; C900
    REQUIRE_A_BUTTON                        ; C902
    MSG_RANGE $0E, $37, $01                 ; C903
    END_SCRIPT                              ; C907
Script_F3:
    REQUIRE_CLEAR $E7                       ; C908
    REQUIRE_A_BUTTON                        ; C90A
    REQUIRE_FACING $0B                      ; C90B
    HIDE_ACTORS {$0B}                       ; C90D
    MSG_RANGE $0E, $38, $01                 ; C910
    SET_FLAG $E7                            ; C914
    GIVE_KEY_ITEM $1F                       ; C916
    END_SCRIPT                              ; C918
Script_F4:
    REQUIRE_SET $E6                         ; C919
    REQUIRE_CLEAR $E8                       ; C91B
    POS_TRIGGER $08, $0060, $0010, $00      ; C91D
    SET_FLAG $E8                            ; C924
    OP_08 $07, $10, $00                     ; C926
    MSG_RANGE $0C, $74, $01                 ; C92A
    OP_08 $00, $20, $00                     ; C92E
    MSG_RANGE $0C, $75, $02                 ; C932
    OP_08 $07, $40, $00                     ; C936
    OP_08 $00, $40, $00                     ; C93A
    PLACE_ACTOR $01, $08, $0060, $00E0      ; C93E
    PLACE_ACTOR $02, $08, $0050, $00E0      ; C945
    OP_0F $00                               ; C94C
    OP_0E $01                               ; C94E
    OP_0E $02                               ; C950
    OP_16 $01, $02, $88                     ; C952
    OP_16 $01, $02, $88                     ; C956
    OP_16 $01, $02, $88                     ; C95A
    OP_16 $01, $02, $88                     ; C95E
    OP_16 $01, $02, $88                     ; C962
    OP_16 $01, $02, $88                     ; C966
    OP_08 $01, $80, $00                     ; C96A
    MSG_RANGE $0C, $77, $02                 ; C96E
    OP_16 $01, $02, $88                     ; C972
    OP_16 $01, $02, $88                     ; C976
    OP_16 $01, $02, $88                     ; C97A
    OP_16 $01, $02, $88                     ; C97E
    OP_16 $01, $02, $88                     ; C982
    MSG_RANGE $0C, $79, $09                 ; C986
    OP_08 $02, $80, $01                     ; C98A
    OP_08 $02, $10, $00                     ; C98E
    OP_08 $01, $80, $01                     ; C992
    OP_08 $01, $20, $00                     ; C996
    MSG_RANGE $0C, $82, $02                 ; C99A
    OP_08 $01, $80, $00                     ; C99E
    MSG_RANGE $0C, $87, $01                 ; C9A2
    OP_08 $00, $20, $00                     ; C9A6
    OP_16 $00, $01, $18                     ; C9AA
    OP_08 $01, $80, $00                     ; C9AE
    OP_0F $00                               ; C9B2
    OP_16 $01, $0A, $88                     ; C9B4
    HIDE_ACTORS {$01}                       ; C9B8
    MSG_RANGE $0C, $88, $01                 ; C9BB
    OP_08 $02, $10, $01                     ; C9BF
    OP_08 $02, $80, $02                     ; C9C3
Script_F5:
    HIDE_ACTORS {$02}                       ; C9C7
    OP_0E $00                               ; C9CA
    END_SCRIPT                              ; C9CC
    .byte $FF                                                       ; C9CD
Script_F6:
    REQUIRE_CLEAR $E9                       ; C9CE
    REQUIRE_A_BUTTON                        ; C9D0
    REQUIRE_FACING $02                      ; C9D1
    SET_FLAG $E9                            ; C9D3
    MSG_RANGE $0C, $89, $02                 ; C9D5
    GIVE_KEY_ITEM $1E                       ; C9D9
    END_SCRIPT                              ; C9DB
Script_F7:
    POS_TRIGGER $08, $0060, $0010, $00      ; C9DC
    OP_3A $02, {$E7, $E9}, $F8              ; C9E3
    REQUIRE_CLEAR $F8                       ; C9E9
    SET_FLAG $F8                            ; C9EB
    OP_08 $07, $10, $00                     ; C9ED
    MSG_RANGE $0E, $71, $01                 ; C9F1
    OP_08 $00, $80, $01                     ; C9F5
    TAKE_DOOR $01                           ; C9F9
    END_SCRIPT                              ; C9FB
Script_F8:
    OP_08 $07, $10, $00                     ; C9FC
    MSG_RANGE $0C, $8B, $01                 ; CA00
    OP_08 $00, $40, $01                     ; CA04
    END_SCRIPT                              ; CA08
Script_F9:
    REQUIRE_A_BUTTON                        ; CA09
    REQUIRE_FACING $07                      ; CA0A
    MSG_RANGE $0E, $3C, $01                 ; CA0C
    END_SCRIPT                              ; CA10
Script_FA:
    REQUIRE_CLEAR $ED                       ; CA11
    POS_TRIGGER $08, $0080, $0800, $00      ; CA13
    SET_FLAG $ED                            ; CA1A
    MSG_RANGE $0C, $9E, $01                 ; CA1C
    OP_18 $06, $06, $06, $06, $06, $06      ; CA20
    WAIT $32                                ; CA27
    FADE_OUT                                ; CA29
    FADE_IN                                 ; CA2A
    BATTLE $24, $00, $FF                    ; CA2B
    HIDE_ACTORS {$05}                       ; CA2F
    FADE_IN                                 ; CA32
    END_SCRIPT                              ; CA33
Script_FB:
    REQUIRE_CLEAR $EE                       ; CA34
    POS_TRIGGER $08, $0000, $03B0, $E0      ; CA36
    MSG_RANGE $0C, $9F, $01                 ; CA3D
    PLACE_ACTOR $06, $02, $FFFF, $FFFF      ; CA41
    OP_08 $06, $10, $01                     ; CA48
    OP_08 $06, $20, $00                     ; CA4C
    MSG_RANGE $0C, $A0, $02                 ; CA50
    PLACE_ACTOR $01, $05, $FFFF, $FFFF      ; CA54
    OP_08 $01, $40, $01                     ; CA5B
    OP_08 $01, $80, $00                     ; CA5F
    MSG_RANGE $0C, $A2, $01                 ; CA63
    OP_08 $00, $40, $00                     ; CA67
    MSG_RANGE $0C, $A3, $03                 ; CA6B
    OP_0F $00                               ; CA6F
    OP_0E $01                               ; CA71
    OP_0E $06                               ; CA73
    OP_16 $01, $06, $82                     ; CA75
    OP_0F $01                               ; CA79
    OP_0F $06                               ; CA7B
    HIDE_ACTORS {$01, $06}                  ; CA7D
    OP_0E $00                               ; CA81
    TAKE_DOOR $00                           ; CA83
    END_SCRIPT                              ; CA85
Script_FC:
    REQUIRE_SET $EE                         ; CA86
    REQUIRE_CLEAR $EF                       ; CA88
    POS_TRIGGER $08, $0000, $0190, $E0      ; CA8A
    WALK_TO_CELL $07, $19                          ; CA91
    SET_FLAG $EF                            ; CA94
    OP_08 $00, $80, $00                     ; CA96
    PLACE_ACTOR $04, $05, $0070, $0170      ; CA9A
    MSG_RANGE $0C, $AF, $02                 ; CAA1
    HIDE_ACTORS {$04}                       ; CAA5
    OP_08 $00, $80, $01                     ; CAA8
    MSG_RANGE $0C, $B1, $01                 ; CAAC
    PLACE_ACTOR $01, $02, $FFFF, $FFFF      ; CAB0
    OP_08 $01, $10, $01                     ; CAB7
    OP_08 $01, $80, $00                     ; CABB
    PLACE_ACTOR $02, $08, $FFFF, $FFFF      ; CABF
    OP_08 $02, $20, $01                     ; CAC6
    OP_08 $02, $80, $00                     ; CACA
    MSG_RANGE $0C, $B2, $06                 ; CACE
    BATTLE $16, $00, $00                    ; CAD2
    MSG_RANGE $0C, $B8, $02                 ; CAD6
    OP_08 $00, $10, $00                     ; CADA
    OP_08 $01, $20, $00                     ; CADE
    MSG_RANGE $0C, $BA, $05                 ; CAE2
    PLACE_ACTOR $06, $05, $FFFF, $FFFF      ; CAE6
    OP_08 $06, $40, $01                     ; CAED
    OP_08 $06, $80, $00                     ; CAF1
    OP_08 $00, $40, $00                     ; CAF5
    MSG_RANGE $0C, $BF, $04                 ; CAF9
    PLACE_ACTOR $03, $05, $0080, $0170      ; CAFD
    PLACE_ACTOR $05, $05, $0050, $0170      ; CB04
    PARTY_REMOVE $04                        ; CB0B
    PARTY_REMOVE $01                        ; CB0D
    PARTY_REMOVE $05                        ; CB0F
    PARTY_REMOVE $06                        ; CB11
    OP_08 $02, $80, $01                     ; CB13
    OP_08 $02, $40, $00                     ; CB17
    OP_08 $01, $20, $01                     ; CB1B
    HIDE_ACTORS {$01}                       ; CB1F
    OP_08 $00, $80, $02                     ; CB22
    HIDE_ACTORS {$00}                       ; CB26
    OP_08 $06, $80, $02                     ; CB29
    OP_08 $06, $40, $00                     ; CB2D
    TAKE_DOOR $01                           ; CB31
    END_SCRIPT                              ; CB33
    .byte $30,$30,$30,$30,$30,$30,$FF                               ; CB34
Script_FD:
    REQUIRE_SET $F3                         ; CB3B
    REQUIRE_CLEAR $F4                       ; CB3D
    POS_TRIGGER $08, $0070, $0230, $10      ; CB3F
    PLACE_ACTOR $06, $05, $FFFF, $FFFF      ; CB46
    OP_08 $06, $10, $01                     ; CB4D
    OP_08 $00, $10, $00                     ; CB51
    OP_08 $06, $20, $00                     ; CB55
    MSG_RANGE $0E, $43, $01                 ; CB59
    YESNO_GOTO $0E, $44, $FE, $01           ; CB5D
    OP_08 $06, $20, $01                     ; CB62
    HIDE_ACTORS {$06}                       ; CB66
    END_SCRIPT                              ; CB69
Script_FE:
    MSG_RANGE $0E, $45, $01                 ; CB6A
    OP_08 $06, $20, $01                     ; CB6E
    HIDE_ACTORS {$06}                       ; CB72
    OP_08 $00, $80, $01                     ; CB75
    TAKE_DOOR $03                           ; CB79
    END_SCRIPT                              ; CB7B
Script_FF:
    REQUIRE_SET $F3                         ; CB7C
    REQUIRE_CLEAR $F4                       ; CB7E
    POS_TRIGGER $08, $0020, $00E0, $E0      ; CB80
    SET_FLAG $F4                            ; CB87
    WALK_TO_CELL $08, $08                          ; CB89
    MSG_RANGE $0D, $8F, $06                 ; CB8C
    BATTLE $26, $00, $00                    ; CB90
    MSG_RANGE $0D, $90, $01                 ; CB94
    PLACE_ACTOR $02, $02, $FFFF, $FFFF      ; CB98
    OP_08 $02, $10, $02                     ; CB9F
    OP_08 $02, $80, $00                     ; CBA3
    MSG_RANGE $0D, $91, $01                 ; CBA7
    PLACE_ACTOR $04, $02, $FFFF, $FFFF      ; CBAB
    OP_08 $04, $10, $01                     ; CBB2
    OP_08 $04, $80, $00                     ; CBB6
    MSG_RANGE $0D, $92, $01                 ; CBBA
    PLACE_ACTOR $05, $0B, $FFFF, $FFFF      ; CBBE
    OP_08 $05, $20, $02                     ; CBC5
    OP_08 $05, $80, $00                     ; CBC9
    MSG_RANGE $0D, $93, $01                 ; CBCD
    PLACE_ACTOR $03, $0B, $FFFF, $FFFF      ; CBD1
    OP_08 $03, $20, $01                     ; CBD8
    OP_08 $03, $80, $00                     ; CBDC
    OP_08 $00, $80, $01                     ; CBE0
    MSG_RANGE $0D, $94, $01                 ; CBE4
    BATTLE $27, $00, $FF                    ; CBE8
    HIDE_ACTORS {$01}                       ; CBEC
    FADE_IN                                 ; CBEF
    OP_08 $00, $40, $00                     ; CBF0
    MSG_RANGE $0D, $95, $0D                 ; CBF4
    PLACE_ACTOR $06, $05, $FFFF, $FFFF      ; CBF8
    OP_08 $06, $40, $02                     ; CBFF
    OP_08 $02, $40, $00                     ; CC03
    OP_08 $03, $40, $00                     ; CC07
    OP_08 $04, $40, $00                     ; CC0B
    OP_08 $05, $40, $00                     ; CC0F
    OP_08 $06, $40, $05                     ; CC13
    HIDE_ACTORS {$06}                       ; CC17
    OP_08 $03, $10, $01                     ; CC1A
    OP_08 $03, $80, $00                     ; CC1E
    MSG_RANGE $0D, $A2, $01                 ; CC22
    OP_08 $02, $80, $00                     ; CC26
    OP_08 $04, $80, $00                     ; CC2A
    OP_08 $05, $80, $00                     ; CC2E
    MSG_RANGE $0D, $A3, $01                 ; CC32
    BATTLE $28, $00, $FF                    ; CC36
    PLACE_ACTOR $01, $05, $0080, $0060      ; CC3A
    FADE_IN                                 ; CC41
    MSG_RANGE $0D, $A4, $01                 ; CC42
    OP_08 $00, $80, $00                     ; CC46
    MSG_RANGE $0D, $A5, $0C                 ; CC4A
    TAKE_DOOR $00                           ; CC4E
    END_SCRIPT                              ; CC50
ScriptTableA:
    .word Script_00, Script_01, Script_02, Script_03                ; CC51
    .word Script_04, Script_05, Script_06, Script_07                ; CC59
    .word Script_08, Script_09, Script_0A, Script_0B                ; CC61
    .word Script_0C, Script_0D, Script_0E, Script_0F                ; CC69
    .word Script_10, Script_11, Script_12, Script_13                ; CC71
    .word Script_14, Script_15, Script_16, Script_17                ; CC79
    .word Script_18, Script_19, Script_1A, Script_1B                ; CC81
    .word Script_1C, Script_1D, Script_1E, Script_1F                ; CC89
    .word Script_20, Script_21, Script_22, Script_23                ; CC91
    .word Script_24, Script_25, Script_26, Script_27                ; CC99
    .word Script_28, Script_29, Script_2A, Script_2B                ; CCA1
    .word Script_2C, Script_2D, Script_2E, Script_2F                ; CCA9
    .word Script_30, Script_31, Script_32, Script_33                ; CCB1
    .word Script_34, Script_35, Script_36, Script_37                ; CCB9
    .word Script_38, Script_39, Script_3A, Script_3B                ; CCC1
    .word Script_3C, Script_3D, Script_3E, Script_3F                ; CCC9
    .word Script_40, Script_41, Script_42, Script_43                ; CCD1
    .word Script_44, Script_45, Script_46, Script_47                ; CCD9
    .word Script_48, Script_49, Script_4A, Script_4B                ; CCE1
    .word Script_4C, Script_4D, Script_4E, Script_4F                ; CCE9
    .word Script_50, Script_51, Script_52, Script_53                ; CCF1
    .word Script_54, Script_55, Script_56, Script_57                ; CCF9
    .word Script_58, Script_59, Script_5A, Script_5B                ; CD01
    .word Script_5C, Script_5D, Script_5E, Script_5F                ; CD09
    .word Script_60, Script_61, Script_62, Script_63                ; CD11
    .word Script_64, Script_65, Script_66, Script_67                ; CD19
    .word Script_68, Script_69, Script_6A, Script_6B                ; CD21
    .word Script_6C, Script_6D, Script_6E, Script_6F                ; CD29
    .word Script_70, Script_71, Script_72, Script_73                ; CD31
    .word Script_74, Script_75, Script_76, Script_77                ; CD39
    .word Script_78, Script_79, Script_7A, Script_7B                  ; CD41
    .word Script_7C, Script_7D, Script_7E, Script_7F                ; CD49
ScriptTableB:
    .word Script_80, Script_81, Script_82, Script_83                ; CD51
    .word Script_84, Script_85, Script_86, Script_87                ; CD59
    .word Script_88, Script_89, Script_8A, Script_8B                ; CD61
    .word Script_8C, Script_8D, Script_8E, Script_8F                ; CD69
    .word Script_90, Script_91, Script_92, Script_93                ; CD71
    .word Script_94, Script_95, Script_96, Script_97                ; CD79
    .word Script_98, Script_99, Script_9A, Script_9B                ; CD81
    .word Script_9C, Script_9D, Script_9E, Script_9F                ; CD89
    .word Script_A0, Script_A1, Script_A2, Script_A3                ; CD91
    .word Script_A4, Script_A5, Script_A6, Script_A7                ; CD99
    .word Script_A8, Script_A9, Script_AA, Script_AB                ; CDA1
    .word Script_AC, Script_AD, Script_AE, Script_AF                ; CDA9
    .word Script_B0, Script_B1, Script_B2, Script_B3                ; CDB1
    .word Script_B4, Script_B5, Script_B6, Script_B7                ; CDB9
    .word Script_B8, Script_B9, Script_BA, Script_BB                ; CDC1
    .word Script_BC, Script_BD, Script_BE, Script_BF                ; CDC9
    .word Script_C0, Script_C1, Script_C2, Script_C3                ; CDD1
    .word Script_C4, Script_C5, Script_C6, Script_C7                ; CDD9
    .word Script_F2, Script_C9, Script_CA, Script_CB                ; CDE1
    .word Script_CC, ScriptCDBroken, Script_CE, Script_CF           ; CDE9
    .word Script_D0, Script_D1, Script_D2, Script_D3                ; CDF1
    .word Script_D4, Script_D5, Script_D6, Script_D7                ; CDF9
    .word Script_D8, Script_D9, Script_DA, Script_DB                ; CE01
    .word Script_DC, Script_DD, Script_DE, Script_DF                ; CE09
    .word Script_E0, Script_E1, Script_E2, Script_E3                ; CE11
    .word Script_E4, Script_E5, Script_E6, Script_E7                ; CE19
    .word Script_E8, Script_E9, Script_EA, Script_EB                ; CE21
    .word Script_EC, Script_ED, Script_EE, Script_EF                ; CE29
    .word Script_F0, Script_F1, Script_F2_C8FE, Script_F3           ; CE31
    .word Script_F4, Script_F5, Script_F6, Script_F7                ; CE39
    .word Script_F8, Script_F9, Script_FA, Script_FB                ; CE41
    .word Script_FC, Script_FD, Script_FE, Script_FF                ; CE49
EventTable:
    .word Event_00, Event_01, Event_02, Event_03                    ; CE51
    .word Event_04, Event_05, Event_06, Event_07                    ; CE59
    .word Event_08, Event_09, Event_0A, Event_0B                    ; CE61
    .word Event_0C, Event_0D, Event_0E, Event_0F                    ; CE69
    .word Event_10, Event_11, Event_12, Event_13                    ; CE71
    .word Event_14, Event_15, Event_16, Event17Broken               ; CE79
    .word HasRandomBattles+1, EventTable_19, EventTable_19+1, EventTable_1B                 ; CE81
    .word EventTable_1B+1, EventTable_1D, EventTable_1D+1, EventTable_1F                            ; CE89
    .word EventTable_1F+1, EventTable_21, EventTable_21+1, EventTable_23                            ; CE91
    .word EventTable_23+1, EventTable_25, EventTable_25+1, EventTable_27                            ; CE99
    .word EventTable_27+1, EventTable_29, EventTable_29+1, EventTable_2B                            ; CEA1
    .word EventTable_2B+1, EventTable_2D, EventTable_2D+1, EventTable_2D+2                          ; CEA9
    .word EventTable_30, EventTable_30+1, EventTable_32, EventTable_33                              ; CEB1
    .word EventTable_34, EventTable_35, FadeInMapCheck, FadeInMapCheck+1                          ; CEB9
    .word EventTable_38, EventTable_38+1, EventTable_3A, EventTable_3A+1                            ; CEC1
    .word EventTable_3C, EventTable_3C+1, EventTable_3C+2, EventTable_3F                            ; CEC9
    .word EventTable_3F+1, EventTable_41, EventTable_41+1, EventTable_43                            ; CED1
    .word EventTable_43+1, EventTable_45, EventTable_45+1, EventTable_47                            ; CED9
    .word EventTable_47+1, EventTable_49, EventTable_49+1, EventTable_4B                            ; CEE1
    .word EventTable_4B+1, EventTable_4D, EventTable_4D+1, EventTable_4F                            ; CEE9
    .word EventTable_4F+1, EventTable_51, EventTable_51+1, EventTable_53                            ; CEF1
    .word EventTable_53+1, EventTable_55, EventTable_55+1, EventTable_57                            ; CEF9
    .word EventTable_57+1, EventTable_59, EventTable_59+1, EventTable_5B                            ; CF01
    .word EventTable_5B+1, EventTable_5D, EventTable_5D+1, EventTable_5F                            ; CF09
    .word EventTable_60, EventTable_61, EventTable_62, EventTable_63                                ; CF11
    .word Event64_SaveWarning, Event65_Lugia, Event66_Keystone, Event67_RestorePoint; CF19
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$FF       ; CF21
Event_01:
    POS_TRIGGER $08, $00D0, $0020, $00      ; CF2E
    INC_COUNTER                             ; CF35
    TAKE_DOOR $01                           ; CF36
    END_SCRIPT                              ; CF38
Event_02:
    REQUIRE_SET $51                         ; CF39
    POS_TRIGGER $08, $0030, $0030, $00      ; CF3B
    REQUIRE_COUNTER $01                     ; CF42
    DEC_COUNTER                             ; CF44
    TAKE_DOOR $03                           ; CF45
    END_SCRIPT                              ; CF47
Event_03:
    POS_TRIGGER $08, $0030, $0200, $00      ; CF48
    OP_3D $3B                               ; CF4F
    TAKE_DOOR $00                           ; CF51
    END_SCRIPT                              ; CF53
Event_04:
    REQUIRE_A_BUTTON                        ; CF54
    POS_TRIGGER $0B, $0060, $0180, $00      ; CF55
    REQUIRE_CLEAR $33                       ; CF5C
    MSG_RANGE $0E, $63, $01                 ; CF5E
    END_SCRIPT                              ; CF62
Event_05:
    REQUIRE_A_BUTTON                        ; CF63
    POS_TRIGGER $0B, $0060, $0180, $00      ; CF64
    REQUIRE_SET $34                         ; CF6B
    REQUIRE_CLEAR $35                       ; CF6D
    MSG_RANGE $0E, $64, $01                 ; CF6F
    END_SCRIPT                              ; CF73
Event_06:
    REQUIRE_A_BUTTON                        ; CF74
    POS_TRIGGER $0B, $0060, $0180, $00      ; CF75
    REQUIRE_SET $36                         ; CF7C
    MSG_RANGE $0E, $62, $01                 ; CF7E
    END_SCRIPT                              ; CF82
Event_07:
    REQUIRE_A_BUTTON                        ; CF83
    POS_TRIGGER $08, $00A0, $0330, $00      ; CF84
    REQUIRE_CLEAR $35                       ; CF8B
    MSG_RANGE $0E, $50, $01                 ; CF8D
    END_SCRIPT                              ; CF91
Event_08:
    REQUIRE_A_BUTTON                        ; CF92
    POS_TRIGGER $08, $00A0, $0330, $00      ; CF93
    REQUIRE_SET $35                         ; CF9A
    MSG_RANGE $0E, $65, $01                 ; CF9C
    END_SCRIPT                              ; CFA0
Event_09:
    REQUIRE_A_BUTTON                        ; CFA1
    REQUIRE_FACING $03                      ; CFA2
    REQUIRE_SET $36                         ; CFA4
    MSG_RANGE $0E, $66, $01                 ; CFA6
    END_SCRIPT                              ; CFAA
Event_0A:
    REQUIRE_A_BUTTON                        ; CFAB
    REQUIRE_FACING $02                      ; CFAC
    REQUIRE_SET $36                         ; CFAE
    MSG_RANGE $0E, $67, $02                 ; CFB0
    END_SCRIPT                              ; CFB4
Event_0B:
    REQUIRE_A_BUTTON                        ; CFB5
    REQUIRE_FACING $0A                      ; CFB6
    MSG_RANGE $0E, $69, $01                 ; CFB8
    END_SCRIPT                              ; CFBC
Event_0C:
    REQUIRE_A_BUTTON                        ; CFBD
    REQUIRE_VEHICLE $04                     ; CFBE
    OP_3C $06                               ; CFC0
    PLACE_ACTOR $04, $08, $FFFF, $FFFF      ; CFC2
    OP_2A $00, $04                          ; CFC9
    SET_VEHICLE $00                         ; CFCC
    PARK_VEHICLE $04                        ; CFCE
    END_SCRIPT                              ; CFD0
Event_0D:
    REQUIRE_A_BUTTON                        ; CFD1
    REQUIRE_FACING $02                      ; CFD2
    OP_3E                                   ; CFD4
    OP_2A $00, $02                          ; CFD5
    SET_VEHICLE $02                         ; CFD8
    HIDE_ACTORS {$02}                       ; CFDA
    END_SCRIPT                              ; CFDD
Event_0E:
    REQUIRE_A_BUTTON                        ; CFDE
    REQUIRE_FACING $04                      ; CFDF
    OP_3E                                   ; CFE1
    OP_2A $00, $04                          ; CFE2
    SET_VEHICLE $04                         ; CFE5
    HIDE_ACTORS {$04}                       ; CFE7
    END_SCRIPT                              ; CFEA
Event_0F:
    REQUIRE_A_BUTTON                        ; CFEB
    REQUIRE_FACING $03                      ; CFEC
    OP_3E                                   ; CFEE
    OP_2A $00, $03                          ; CFEF
    SET_VEHICLE $03                         ; CFF2
    HIDE_ACTORS {$03}                       ; CFF4
    END_SCRIPT                              ; CFF7
Event_10:
    REQUIRE_A_BUTTON                        ; CFF8
    REQUIRE_FACING $0A                      ; CFF9
    MSG_RANGE $0E, $6A, $01                 ; CFFB
    FADE_OUT                                ; CFFF
    WAIT $32                                ; D000
    OP_30                                   ; D002
    FADE_IN                                 ; D003
    END_SCRIPT                              ; D004
Event_11:
    REQUIRE_A_BUTTON                        ; D005
    REQUIRE_FACING $04                      ; D006
    MSG_RANGE $0E, $00, $01                 ; D008
    FADE_OUT                                ; D00C
    WAIT $32                                ; D00D
    OP_30                                   ; D00F
    FADE_IN                                 ; D010
    END_SCRIPT                              ; D011
Event_12:
    REQUIRE_A_BUTTON                        ; D012
    REQUIRE_FACING $07                      ; D013
    MSG_RANGE $0E, $6B, $01                 ; D015
    OP_30                                   ; D019
    FADE_OUT                                ; D01A
    WAIT $32                                ; D01B
    FADE_IN                                 ; D01D
    END_SCRIPT                              ; D01E
Event_13:
    REQUIRE_SET $1B                         ; D01F
    REQUIRE_A_BUTTON                        ; D021
    REQUIRE_CLEAR $F6                       ; D022
    POS_TRIGGER $02, $0070, $0050, $00      ; D024
    OP_08 $04, $20, $00                     ; D02B
    MSG_RANGE $0E, $6E, $02                 ; D02F
    SET_FLAG $F6                            ; D033
    OP_08 $04, $80, $00                     ; D035
    WAIT $14                                ; D039
    HIDE_ACTORS {$04}                       ; D03B
    OP_08 $00, $10, $01                     ; D03E
    OP_08 $00, $80, $00                     ; D042
    WAIT $14                                ; D046
    TAKE_DOOR $00                           ; D048
    END_SCRIPT                              ; D04A
Event_14:
    REQUIRE_SET $1B                         ; D04B
    REQUIRE_A_BUTTON                        ; D04D
    REQUIRE_CLEAR $F6                       ; D04E
    POS_TRIGGER $08, $0080, $0060, $00      ; D050
    MSG_RANGE $0E, $6E, $02                 ; D057
    SET_FLAG $F6                            ; D05B
    OP_08 $04, $80, $00                     ; D05D
    WAIT $14                                ; D061
    HIDE_ACTORS {$04}                       ; D063
    OP_08 $00, $80, $01                     ; D066
    WAIT $14                                ; D06A
    TAKE_DOOR $00                           ; D06C
    END_SCRIPT                              ; D06E
Event_15:
    REQUIRE_A_BUTTON                        ; D06F
    REQUIRE_FACING $01                      ; D070
    MSG_RANGE $0E, $70, $01                 ; D072
    FADE_OUT                                ; D076
    WAIT $32                                ; D077
    OP_30                                   ; D079
    FADE_IN                                 ; D07A
    END_SCRIPT                              ; D07B
Event_16:
    REQUIRE_SET $6D                         ; D07C
    REQUIRE_CLEAR $70                       ; D07E
    POS_TRIGGER $02, $0130, $00C0, $00      ; D080
    SET_FLAG $70                            ; D087
    PLACE_ACTOR $06, $08, $0140, $00E0      ; D089
    OP_08 $06, $80, $02                     ; D090
    OP_08 $06, $20, $00                     ; D094
    MSG_RANGE $04, $AA, $04                 ; D098
    WAIT $1E                                ; D09C
    TAKE_DOOR $00                           ; D09E
    END_SCRIPT                              ; D0A0
; terminator overwritten at D0AC
Event17Broken:
    REQUIRE_SET $2C                         ; D0A1
    REQUIRE_CLEAR $49                       ; D0A3
    REQUIRE_A_BUTTON                        ; D0A5
    REQUIRE_FACING $02                      ; D0A6
    MSG_RANGE $0E, $72, $01                 ; D0A8
; carry = random battles on map $89 (E20F table
HasRandomBattles:
    ldy  zp_map_id                  ; D0AC
EventTable_19:
    cpy  #$22                       ; D0AE
EventTable_1B:
    bcc  EventTable_2D                      ; D0B0
EventTable_1D:
    cpy  #$26                       ; D0B2
EventTable_1F:
    bcc  EventTable_34                      ; D0B4
EventTable_21:
    cpy  #$29                       ; D0B6
EventTable_23:
    beq  EventTable_34                      ; D0B8
EventTable_25:
    cpy  #$2F                       ; D0BA
EventTable_27:
    beq  EventTable_34                      ; D0BC
EventTable_29:
    cpy  #$53                       ; D0BE
EventTable_2B:
    bcs  EventTable_34                      ; D0C0
EventTable_2D:
    lda  BattleMapTable,y           ; D0C2
EventTable_30:
    beq  EventTable_34                      ; D0C5
EventTable_32:
    sec                             ; D0C7
EventTable_33:
    rts                             ; D0C8

EventTable_34:
    clc                             ; D0C9
EventTable_35:
    rts                             ; D0CA

FadeInMapCheck:
    lda  zp_map_id                  ; D0CB
EventTable_38:
    cmp  #$26                       ; D0CD
EventTable_3A:
    bne  EventTable_5B                      ; D0CF
EventTable_3C:
    lda  story_flags+14             ; D0D1
EventTable_3F:
    and  #$30                       ; D0D4
EventTable_41:
    cmp  #$10                       ; D0D6
EventTable_43:
    bne  EventTable_5B                      ; D0D8
EventTable_45:
    lda  $57                        ; D0DA
EventTable_47:
    cmp  #$80                       ; D0DC
EventTable_49:
    bne  EventTable_5B                      ; D0DE
EventTable_4B:
    lda  $58                        ; D0E0
EventTable_4D:
    cmp  #$50                       ; D0E2
EventTable_4F:
    bne  EventTable_5B                      ; D0E4
EventTable_51:
    lda  $59                        ; D0E6
EventTable_53:
    cmp  #$0C                       ; D0E8
EventTable_55:
    bne  EventTable_5B                      ; D0EA
EventTable_57:
    lda  #$06                       ; D0EC
EventTable_59:
    bne  EventTable_5D                      ; D0EE
EventTable_5B:
    lda  #$1E                       ; D0F0
EventTable_5D:
    sta  zp_ppumask                 ; D0F2
EventTable_5F:
    rts                             ; D0F4

; placeholder event 60: just the FF end (no map runs events 18-63)
EventTable_60:
    .byte $FF                                                       ; D0F5
; placeholder event 61: just the FF end
EventTable_61:
    .byte $FF                                                       ; D0F6
; placeholder event 62: bytes 14 00 80 02, then the FF end; no map runs it
EventTable_62:
    .byte $14,$00,$80,$02,$FF                                       ; D0F7
; placeholder event 63: bytes 0D 05 00, then the FF end; no map runs it
EventTable_63:
    .byte $0D,$05,$00,$FF                                           ; D0FC
TestFlag:
    sec                             ; D100
    sbc  #$01                       ; D101
    pha                             ; D103
    and  #$07                       ; D104
    tax                             ; D106
    pla                             ; D107
    lsr  a                          ; D108
    lsr  a                          ; D109
    lsr  a                          ; D10A
    tay                             ; D10B
    lda  story_flags,y              ; D10C
    and  BitMasks,x                    ; D10F
    beq  @skip                      ; D112
    sec                             ; D114
    rts                             ; D115

@skip:
    clc                             ; D116
    rts                             ; D117

; bit masks 01-80 by bit number (flag & 7) for the story-flag, chest-flag and key-item bit routines
BitMasks:
    .byte $01,$02,$04,$08,$10,$20,$40,$80                           ; D118
SetFlag:
    sec                             ; D120
    sbc  #$01                       ; D121
    pha                             ; D123
    and  #$07                       ; D124
    tax                             ; D126
    pla                             ; D127
    lsr  a                          ; D128
    lsr  a                          ; D129
    lsr  a                          ; D12A
    tay                             ; D12B
    lda  story_flags,y              ; D12C
    ora  BitMasks,x                    ; D12F
    sta  story_flags,y              ; D132
    rts                             ; D135

ClearFlag:
    sec                             ; D136
    sbc  #$01                       ; D137
    pha                             ; D139
    and  #$07                       ; D13A
    tax                             ; D13C
    pla                             ; D13D
    lsr  a                          ; D13E
    lsr  a                          ; D13F
    lsr  a                          ; D140
    tay                             ; D141
    lda  BitMasks,x                    ; D142
    eor  #$FF                       ; D145
    and  story_flags,y              ; D147
    sta  story_flags,y              ; D14A
    rts                             ; D14D

TestChestFlag:
    bne  @skip                      ; D14E
    clc                             ; D150
    rts                             ; D151

@skip:
    sec                             ; D152
    sbc  #$01                       ; D153
    pha                             ; D155
    and  #$07                       ; D156
    tax                             ; D158
    pla                             ; D159
    lsr  a                          ; D15A
    lsr  a                          ; D15B
    lsr  a                          ; D15C
    tay                             ; D15D
    lda  chest_flags,y              ; D15E
    and  BitMasks,x                    ; D161
    bne  @skip2                     ; D164
    clc                             ; D166
    rts                             ; D167

@skip2:
    sec                             ; D168
    rts                             ; D169

SetChestFlag:
    sec                             ; D16A
    sbc  #$01                       ; D16B
    pha                             ; D16D
    and  #$07                       ; D16E
    tax                             ; D170
    pla                             ; D171
    lsr  a                          ; D172
    lsr  a                          ; D173
    lsr  a                          ; D174
    tay                             ; D175
    lda  chest_flags,y              ; D176
    ora  BitMasks,x                    ; D179
    sta  chest_flags,y              ; D17C
    rts                             ; D17F

TestKeyItem:
    sec                             ; D180
    sbc  #$01                       ; D181
    pha                             ; D183
    and  #$07                       ; D184
    tax                             ; D186
    pla                             ; D187
    lsr  a                          ; D188
    lsr  a                          ; D189
    lsr  a                          ; D18A
    tay                             ; D18B
    lda  key_items,y                ; D18C
    and  BitMasks,x                    ; D18F
    beq  @skip                      ; D192
    sec                             ; D194
    rts                             ; D195

@skip:
    clc                             ; D196
    rts                             ; D197

GiveKeyItem:
    sec                             ; D198
    sbc  #$01                       ; D199
    pha                             ; D19B
    and  #$07                       ; D19C
    tax                             ; D19E
    pla                             ; D19F
    lsr  a                          ; D1A0
    lsr  a                          ; D1A1
    lsr  a                          ; D1A2
    tay                             ; D1A3
    lda  key_items,y                ; D1A4
    ora  BitMasks,x                    ; D1A7
    sta  key_items,y                ; D1AA
    rts                             ; D1AD

RemoveKeyItem:
    sec                             ; D1AE
    sbc  #$01                       ; D1AF
    pha                             ; D1B1
    and  #$07                       ; D1B2
    tax                             ; D1B4
    pla                             ; D1B5
    lsr  a                          ; D1B6
    lsr  a                          ; D1B7
    lsr  a                          ; D1B8
    tay                             ; D1B9
    lda  BitMasks,x                    ; D1BA
    eor  #$FF                       ; D1BD
    and  key_items,y                ; D1BF
    sta  key_items,y                ; D1C2
    rts                             ; D1C5

; scans 3 save slots
ContinueGame:
    lda  #$00                       ; D1C6
    sta  $6F17                      ; D1C8
@loop:
    jsr  CheckSaveSlot              ; D1CB
    bcs  @skip                      ; D1CE
    inc  $6F17                      ; D1D0
    lda  $6F17                      ; D1D3
    cmp  #$03                       ; D1D6
    bne  @loop                      ; D1D8
    jsr  HideSprites                ; D1DA
    jmp  NewGame                    ; D1DD

@skip:
    jsr  LoadSaveCopy               ; D1E0
    jsr  LoadSaveInfo               ; D1E3
    lda  $6F17                      ; D1E6
    pha                             ; D1E9
    lda  #$00                       ; D1EA
    sta  $6F17                      ; D1EC
@loop2:
    jsr  WriteSaveCopy              ; D1EF
    inc  $6F17                      ; D1F2
    lda  $6F17                      ; D1F5
    cmp  #$03                       ; D1F8
    bne  @loop2                     ; D1FA
    pla                             ; D1FC
    sta  $6F17                      ; D1FD
    jmp  AnimTileMapTypes_Tail                      ; D200

LoadSaveCopy:
    lda  $6F17                      ; D203
    asl  a                          ; D206
    asl  a                          ; D207
    tay                             ; D208
    lda  SaveSlotAddrs,y                    ; D209
    sta  $03                        ; D20C
    iny                             ; D20E
    lda  SaveSlotAddrs,y                    ; D20F
    sta  $02                        ; D212
    iny                             ; D214
    lda  SaveSlotAddrs,y                    ; D215
    sta  $05                        ; D218
    iny                             ; D21A
    lda  SaveSlotAddrs,y                    ; D21B
    sta  $04                        ; D21E
    lda  #$60                       ; D220
    sta  $D7                        ; D222
    lda  #$00                       ; D224
    sta  $D6                        ; D226
    ldx  #$03                       ; D228
    ldy  #$00                       ; D22A
@loop:
    lda  ($02),y                    ; D22C
    sta  ($D6),y                    ; D22E
    iny                             ; D230
    bne  @loop                      ; D231
    inc  $03                        ; D233
    inc  $D7                        ; D235
    dex                             ; D237
    bne  @loop                      ; D238
    ldx  #$02                       ; D23A
    ldy  #$00                       ; D23C
@loop2:
    lda  ($04),y                    ; D23E
    sta  ($D6),y                    ; D240
    iny                             ; D242
    bne  @loop2                     ; D243
    inc  $05                        ; D245
    inc  $D7                        ; D247
    dex                             ; D249
    bne  @loop2                     ; D24A
    ldy  #$00                       ; D24C
@loop3:
    lda  ($04),y                    ; D24E
    sta  $0300,y                    ; D250
    iny                             ; D253
    bne  @loop3                     ; D254
    rts                             ; D256

LoadSaveInfo:
    lda  $6F17                      ; D257
    asl  a                          ; D25A
    tay                             ; D25B
    lda  SaveInfoAddrs,y                    ; D25C
    sta  $03                        ; D25F
    iny                             ; D261
    lda  SaveInfoAddrs,y                    ; D262
    sta  $02                        ; D265
    ldy  #$00                       ; D267
    lda  ($02),y                    ; D269
    sta  $07FB                      ; D26B
    iny                             ; D26E
    lda  ($02),y                    ; D26F
    sta  $07FC                      ; D271
    iny                             ; D274
    lda  ($02),y                    ; D275
    sta  $07FD                      ; D277
    iny                             ; D27A
    lda  ($02),y                    ; D27B
    sta  $07FE                      ; D27D
    iny                             ; D280
    lda  ($02),y                    ; D281
    sta  $07FF                      ; D283
    iny                             ; D286
    lda  ($02),y                    ; D287
    sta  zp_map_id                  ; D289
    iny                             ; D28B
    lda  ($02),y                    ; D28C
    sta  zp_map_screen              ; D28E
    iny                             ; D290
    lda  ($02),y                    ; D291
    sta  $1D                        ; D293
    sta  zp_scroll_x                ; D295
    iny                             ; D297
    lda  ($02),y                    ; D298
    sta  $1E                        ; D29A
    sta  zp_scroll_y                ; D29C
    iny                             ; D29E
    lda  ($02),y                    ; D29F
    sta  $1C                        ; D2A1
    sta  zp_ppuctrl                 ; D2A3
    iny                             ; D2A5
    lda  ($02),y                    ; D2A6
    sta  $86                        ; D2A8
    sta  $50                        ; D2AA
    iny                             ; D2AC
    lda  ($02),y                    ; D2AD
    sta  $87                        ; D2AF
    sta  $51                        ; D2B1
    iny                             ; D2B3
    lda  ($02),y                    ; D2B4
    sta  $8A                        ; D2B6
    rts                             ; D2B8

; checksum byte then AA 55 A5 5A
CheckSaveSlot:
    jsr  SaveChecksum               ; D2B9
    pha                             ; D2BC
    lda  $6F17                      ; D2BD
    asl  a                          ; D2C0
    tay                             ; D2C1
    lda  SaveCheckAddrs,y                    ; D2C2
    sta  $03                        ; D2C5
    iny                             ; D2C7
    lda  SaveCheckAddrs,y                    ; D2C8
    sta  $02                        ; D2CB
    ldy  #$00                       ; D2CD
    pla                             ; D2CF
    cmp  ($02),y                    ; D2D0
    bne  @skip                      ; D2D2
    iny                             ; D2D4
    lda  #$AA                       ; D2D5
    cmp  ($02),y                    ; D2D7
    bne  @skip                      ; D2D9
    iny                             ; D2DB
    lda  #$55                       ; D2DC
    cmp  ($02),y                    ; D2DE
    bne  @skip                      ; D2E0
    iny                             ; D2E2
    lda  #$A5                       ; D2E3
    cmp  ($02),y                    ; D2E5
    bne  @skip                      ; D2E7
    iny                             ; D2E9
    lda  #$5A                       ; D2EA
    cmp  ($02),y                    ; D2EC
    bne  @skip                      ; D2EE
    sec                             ; D2F0
    rts                             ; D2F1

@skip:
    clc                             ; D2F2
    rts                             ; D2F3

; by save slot $6F17 0-2: (hi, lo) of the slot's 16-byte info block in battery RAM: 7F00, 7F10, 7F20
SaveInfoAddrs:
    .byte $7F,$00                                               ; D2F4 slot 0
    .byte $7F,$10                                               ; D2F6 slot 1
    .byte $7F,$20                                               ; D2F8 slot 2
; by save slot $6F17 0-2, 4 bytes: (hi, lo) of the 3 pages kept for 6000-62FF, then (hi, lo) of the 3 pages for 6300-64FF and the 0300 page: slot 0 6500/7000, 1 7300/7600, 2 7900/7C00
SaveSlotAddrs:
    .byte $65,$00,$70,$00                                       ; D2FA slot 0
    .byte $73,$00,$76,$00                                       ; D2FE slot 1
    .byte $79,$00,$7C,$00                                       ; D302 slot 2
; by save slot $6F17 0-2: (hi, lo) of the checksum byte + AA 55 A5 5A signature: 7F30, 7F40, 7F50
SaveCheckAddrs:
    .byte $7F,$30                                               ; D306 slot 0
    .byte $7F,$40                                               ; D308 slot 1
    .byte $7F,$50                                               ; D30A slot 2
WriteSaveCopy:
    jsr  SaveCopyBlocks                    ; D30C
    jsr  SaveWriteInfo                    ; D30F
    rts                             ; D312

SaveCopyBlocks:
    lda  $6F17                      ; D313
    asl  a                          ; D316
    asl  a                          ; D317
    tay                             ; D318
    lda  SaveSlotAddrs,y                    ; D319
    sta  $03                        ; D31C
    iny                             ; D31E
    lda  SaveSlotAddrs,y                    ; D31F
    sta  $02                        ; D322
    iny                             ; D324
    lda  SaveSlotAddrs,y                    ; D325
    sta  $05                        ; D328
    iny                             ; D32A
    lda  SaveSlotAddrs,y                    ; D32B
    sta  $04                        ; D32E
    lda  #$60                       ; D330
    sta  $D7                        ; D332
    lda  #$00                       ; D334
    sta  $D6                        ; D336
    ldx  #$03                       ; D338
    ldy  #$00                       ; D33A
@loop:
    lda  ($D6),y                    ; D33C
    sta  ($02),y                    ; D33E
    iny                             ; D340
    bne  @loop                      ; D341
    inc  $D7                        ; D343
    inc  $03                        ; D345
    dex                             ; D347
    bne  @loop                      ; D348
    ldx  #$02                       ; D34A
    ldy  #$00                       ; D34C
@loop2:
    lda  ($D6),y                    ; D34E
    sta  ($04),y                    ; D350
    iny                             ; D352
    bne  @loop2                     ; D353
    inc  $D7                        ; D355
    inc  $05                        ; D357
    dex                             ; D359
    bne  @loop2                     ; D35A
    ldy  #$00                       ; D35C
@loop3:
    lda  $0300,y                    ; D35E
    sta  ($04),y                    ; D361
    iny                             ; D363
    bne  @loop3                     ; D364
    rts                             ; D366

SaveWriteInfo:
    lda  $6F17                      ; D367
    asl  a                          ; D36A
    tay                             ; D36B
    lda  SaveInfoAddrs,y                    ; D36C
    sta  $03                        ; D36F
    iny                             ; D371
    lda  SaveInfoAddrs,y                    ; D372
    sta  $02                        ; D375
    ldy  #$00                       ; D377
    lda  $07FB                      ; D379
    sta  ($02),y                    ; D37C
    iny                             ; D37E
    lda  $07FC                      ; D37F
    sta  ($02),y                    ; D382
    iny                             ; D384
    lda  $07FD                      ; D385
    sta  ($02),y                    ; D388
    iny                             ; D38A
    lda  $07FE                      ; D38B
    sta  ($02),y                    ; D38E
    iny                             ; D390
    lda  $07FF                      ; D391
    sta  ($02),y                    ; D394
    iny                             ; D396
    lda  zp_map_id                  ; D397
    sta  ($02),y                    ; D399
    iny                             ; D39B
    lda  zp_map_screen              ; D39C
    sta  ($02),y                    ; D39E
    iny                             ; D3A0
    lda  $1D                        ; D3A1
    sta  ($02),y                    ; D3A3
    iny                             ; D3A5
    lda  $1E                        ; D3A6
    sta  ($02),y                    ; D3A8
    iny                             ; D3AA
    lda  $1C                        ; D3AB
    sta  ($02),y                    ; D3AD
    iny                             ; D3AF
    lda  $86                        ; D3B0
    sta  ($02),y                    ; D3B2
    iny                             ; D3B4
    lda  $87                        ; D3B5
    sta  ($02),y                    ; D3B7
    iny                             ; D3B9
    lda  $8A                        ; D3BA
    sta  ($02),y                    ; D3BC
    jsr  SaveChecksum               ; D3BE
    pha                             ; D3C1
    lda  $6F17                      ; D3C2
    asl  a                          ; D3C5
    tay                             ; D3C6
    lda  SaveCheckAddrs,y                    ; D3C7
    sta  $03                        ; D3CA
    iny                             ; D3CC
    lda  SaveCheckAddrs,y                    ; D3CD
    sta  $02                        ; D3D0
    ldy  #$00                       ; D3D2
    pla                             ; D3D4
    sta  ($02),y                    ; D3D5
    iny                             ; D3D7
    lda  #$AA                       ; D3D8
    sta  ($02),y                    ; D3DA
    iny                             ; D3DC
    lda  #$55                       ; D3DD
    sta  ($02),y                    ; D3DF
    iny                             ; D3E1
    lda  #$A5                       ; D3E2
    sta  ($02),y                    ; D3E4
    iny                             ; D3E6
    lda  #$5A                       ; D3E7
    sta  ($02),y                    ; D3E9
    rts                             ; D3EB

SaveChecksum:
    lda  $6F17                      ; D3EC
    asl  a                          ; D3EF
    asl  a                          ; D3F0
    tay                             ; D3F1
    lda  SaveSlotAddrs,y                    ; D3F2
    sta  $03                        ; D3F5
    iny                             ; D3F7
    lda  SaveSlotAddrs,y                    ; D3F8
    sta  $02                        ; D3FB
    iny                             ; D3FD
    lda  SaveSlotAddrs,y                    ; D3FE
    sta  $05                        ; D401
    iny                             ; D403
    lda  SaveSlotAddrs,y                    ; D404
    sta  $04                        ; D407
    lda  #$00                       ; D409
    sta  $06                        ; D40B
    clc                             ; D40D
    ldx  #$03                       ; D40E
    ldy  #$00                       ; D410
@loop:
    lda  ($02),y                    ; D412
    adc  $06                        ; D414
    sta  $06                        ; D416
    iny                             ; D418
    bne  @loop                      ; D419
    inc  $03                        ; D41B
    dex                             ; D41D
    bne  @loop                      ; D41E
    ldx  #$03                       ; D420
    ldy  #$00                       ; D422
@loop2:
    lda  ($04),y                    ; D424
    adc  $06                        ; D426
    sta  $06                        ; D428
    iny                             ; D42A
    bne  @loop2                     ; D42B
    inc  $05                        ; D42D
    dex                             ; D42F
    bne  @loop2                     ; D430
    php                             ; D432
    lda  $6F17                      ; D433
    asl  a                          ; D436
    tay                             ; D437
    lda  SaveInfoAddrs,y                    ; D438
    sta  $03                        ; D43B
    iny                             ; D43D
    lda  SaveInfoAddrs,y                    ; D43E
    sta  $02                        ; D441
    plp                             ; D443
    ldy  #$00                       ; D444
@loop3:
    lda  ($02),y                    ; D446
    adc  $06                        ; D448
    sta  $06                        ; D44A
    iny                             ; D44C
    cpy  #$10                       ; D44D
    bne  @loop3                     ; D44F
    rts                             ; D451

NewGameParty:
    ldx  #$00                       ; D452
@loop:
    txa                             ; D454
    sta  party_ids,x                ; D455
    asl  a                          ; D458
    asl  a                          ; D459
    asl  a                          ; D45A
    tay                             ; D45B
    lda  NewGameStats,y             ; D45C
    sta  char_level,x               ; D45F
    iny                             ; D462
    lda  NewGameStats,y             ; D463
    sta  helmet,x                   ; D466
    iny                             ; D469
    lda  NewGameStats,y             ; D46A
    sta  armor,x                    ; D46D
    iny                             ; D470
    lda  NewGameStats,y             ; D471
    sta  arm,x                      ; D474
    iny                             ; D477
    lda  NewGameStats,y             ; D478
    sta  accessory,x                ; D47B
    iny                             ; D47E
    lda  NewGameStats,y             ; D47F
    sta  weapon,x                   ; D482
    iny                             ; D485
    lda  NewGameStats,y             ; D486
    sta  materia,x                  ; D489
    iny                             ; D48C
    lda  NewGameStats,y             ; D48D
    sta  $9C                        ; D490
    lda  weapon,x                   ; D492
    beq  @skip                      ; D495
    tay                             ; D497
    lda  #$01                       ; D498
    sta  key_items+1,y              ; D49A
@skip:
    lda  materia,x                  ; D49D
    beq  @skip2                     ; D4A0
    tay                             ; D4A2
    lda  $9C                        ; D4A3
    sta  weapon_use_hi+99,y         ; D4A5
    dey                             ; D4A8
    tya                             ; D4A9
    sta  $8D                        ; D4AA
    asl  a                          ; D4AC
    asl  a                          ; D4AD
    asl  a                          ; D4AE
    clc                             ; D4AF
    adc  $8D                        ; D4B0
    tay                             ; D4B2
@loop2:
    lda  #$01                       ; D4B3
    sta  spell_level,y              ; D4B5
    lda  MateriaSpellPP,y           ; D4B8
    sta  spell_pp,y                 ; D4BB
    iny                             ; D4BE
    dec  $9C                        ; D4BF
    bne  @loop2                     ; D4C1
@skip2:
    lda  #$00                       ; D4C3
    sta  exp_lo,x                   ; D4C5
    sta  exp_mid,x                  ; D4C8
    sta  exp_hi,x                   ; D4CB
    sta  bonus_hp,x                 ; D4CE
    sta  bonus_attack,x             ; D4D1
    sta  bonus_defense,x            ; D4D4
    sta  bonus_magic_attack,x       ; D4D7
    sta  bonus_magic_defense,x      ; D4DA
    sta  bonus_speed,x              ; D4DD
    jsr  FieldMaxHP                 ; D4E0
    lda  char_maxhp_lo,x            ; D4E3
    sta  char_hp_lo,x               ; D4E6
    lda  char_maxhp_hi,x            ; D4E9
    sta  char_hp_hi,x               ; D4EC
    inx                             ; D4EF
    cpx  #$07                       ; D4F0
    bcs  @done                      ; D4F2
    jmp  @loop                      ; D4F4

@done:
    rts                             ; D4F7

; 7 x 8
NewGameStats:
    .byte $08,$00,$00,$00,$00,$01,$03,$01,$08,$00,$00,$00,$00,$11,$05,$02; D4F8
    .byte $08,$00,$00,$00,$00,$21,$04,$02,$0D,$00,$00,$00,$00,$31,$06,$02; D508
    .byte $14,$20,$51,$41,$20,$3F,$01,$03,$1E,$00,$00,$00,$00,$4A,$07,$04; D518
    .byte $25,$00,$00,$00,$00,$57,$02,$07                           ; D528
; New Game only: stat + 15 + lv + 15 + equipment HP (battle level-up uses +5/+5)
FieldMaxHP:
    lda  #$05                       ; D530
    sta  $0141                      ; D532
    lda  zp_cur_bank                ; D535
    sta  $0149                      ; D537
    lda  #>(Bank05Tables+6)         ; D53A
    sta  $03                        ; D53C
    lda  #<(Bank05Tables+6)         ; D53E
    sta  $02                        ; D540
    ldy  #$00                       ; D542
    jsr  FarRead_Text               ; D544
    pha                             ; D547
    iny                             ; D548
    jsr  FarRead_Text               ; D549
    sta  $03                        ; D54C
    pla                             ; D54E
    sta  $02                        ; D54F
    txa                             ; D551
    sta  stub_0400                  ; D552
    lda  #$0E                       ; D555
    sta  $0402                      ; D557
    lda  #$00                       ; D55A
    sta  $0401                      ; D55C
    sta  $0403                      ; D55F
    jsr  Mul16                      ; D562
    lda  $02                        ; D565
    clc                             ; D567
    adc  stub_0400                  ; D568
    sta  $02                        ; D56B
    lda  $03                        ; D56D
    adc  $0401                      ; D56F
    sta  $03                        ; D572
    ldy  #$00                       ; D574
    jsr  FarRead_Text               ; D576
    sta  zp_num_lo                  ; D579
    iny                             ; D57B
    jsr  FarRead_Text               ; D57C
    sta  zp_num_mid                 ; D57F
    lda  char_level,x               ; D581
    sta  zp_num_hi                  ; D584
    jsr  FieldStat                  ; D586
    lda  zp_num_lo                  ; D589
    clc                             ; D58B
    adc  zp_num_hi                  ; D58C
    sta  zp_num_lo                  ; D58E
    lda  zp_num_mid                 ; D590
    adc  #$00                       ; D592
    sta  zp_num_mid                 ; D594
    lda  zp_num_lo                  ; D596
    clc                             ; D598
    adc  #$0F                       ; D599
    sta  zp_num_lo                  ; D59B
    lda  zp_num_mid                 ; D59D
    adc  #$00                       ; D59F
    sta  zp_num_mid                 ; D5A1
    lda  helmet,x                   ; D5A3
    beq  @skip                      ; D5A6
    sta  sel_id                     ; D5A8
    lda  #$00                       ; D5AB
    sta  sel_slot                   ; D5AD
    jsr  FieldEquipBonus            ; D5B0
    lda  zp_num_lo                  ; D5B3
    clc                             ; D5B5
    adc  $6F25                      ; D5B6
    sta  zp_num_lo                  ; D5B9
    lda  zp_num_mid                 ; D5BB
    adc  #$00                       ; D5BD
    sta  zp_num_mid                 ; D5BF
@skip:
    lda  armor,x                    ; D5C1
    beq  @skip2                     ; D5C4
    sta  sel_id                     ; D5C6
    lda  #$01                       ; D5C9
    sta  sel_slot                   ; D5CB
    jsr  FieldEquipBonus            ; D5CE
    lda  zp_num_lo                  ; D5D1
    clc                             ; D5D3
    adc  $6F25                      ; D5D4
    sta  zp_num_lo                  ; D5D7
    lda  zp_num_mid                 ; D5D9
    adc  #$00                       ; D5DB
    sta  zp_num_mid                 ; D5DD
@skip2:
    lda  arm,x                      ; D5DF
    beq  @skip3                     ; D5E2
    sta  sel_id                     ; D5E4
    lda  #$02                       ; D5E7
    sta  sel_slot                   ; D5E9
    jsr  FieldEquipBonus            ; D5EC
    lda  zp_num_lo                  ; D5EF
    clc                             ; D5F1
    adc  $6F25                      ; D5F2
    sta  zp_num_lo                  ; D5F5
    lda  zp_num_mid                 ; D5F7
    adc  #$00                       ; D5F9
    sta  zp_num_mid                 ; D5FB
@skip3:
    lda  accessory,x                ; D5FD
    beq  @skip4                     ; D600
    sta  sel_id                     ; D602
    lda  #$03                       ; D605
    sta  sel_slot                   ; D607
    jsr  FieldEquipBonus            ; D60A
    lda  zp_num_lo                  ; D60D
    clc                             ; D60F
    adc  $6F25                      ; D610
    sta  zp_num_lo                  ; D613
    lda  zp_num_mid                 ; D615
    adc  #$00                       ; D617
    sta  zp_num_mid                 ; D619
@skip4:
    lda  zp_num_lo                  ; D61B
    sta  char_maxhp_lo,x            ; D61D
    lda  zp_num_mid                 ; D620
    sta  char_maxhp_hi,x            ; D622
    rts                             ; D625

; base*lv/50 (+1 from 100) + 15
FieldStat:
    lda  zp_num_lo                  ; D626
    sta  stub_0400                  ; D628
    lda  zp_num_mid                 ; D62B
    sta  $0401                      ; D62D
    lda  zp_num_hi                  ; D630
    sta  $0402                      ; D632
    lda  #$00                       ; D635
    sta  $0403                      ; D637
    jsr  Mul16                      ; D63A
    lda  #$32                       ; D63D
    sta  $0404                      ; D63F
    lda  #$00                       ; D642
    sta  $0405                      ; D644
    jsr  Div32_16                   ; D647
    lda  stub_0400                  ; D64A
    sta  zp_num_lo                  ; D64D
    lda  $0401                      ; D64F
    sta  zp_num_mid                 ; D652
    lda  zp_num_hi                  ; D654
    cmp  #$64                       ; D656
    bcc  @skip                      ; D658
    lda  zp_num_lo                  ; D65A
    clc                             ; D65C
    adc  #$01                       ; D65D
    sta  zp_num_lo                  ; D65F
    lda  zp_num_mid                 ; D661
    adc  #$00                       ; D663
    sta  zp_num_mid                 ; D665
@skip:
    lda  zp_num_lo                  ; D667
    clc                             ; D669
    adc  #$0F                       ; D66A
    sta  zp_num_lo                  ; D66C
    lda  zp_num_mid                 ; D66E
    adc  #$00                       ; D670
    sta  zp_num_mid                 ; D672
    rts                             ; D674

; 6F23 slot
FieldEquipBonus:
    lda  #$05                       ; D675
    sta  $0141                      ; D677
    lda  zp_cur_bank                ; D67A
    sta  $0149                      ; D67C
    lda  #>(Bank05Tables+10)        ; D67F
    sta  $03                        ; D681
    lda  #<(Bank05Tables+10)        ; D683
    sta  $02                        ; D685
    ldy  #$00                       ; D687
    jsr  FarRead_Text               ; D689
    pha                             ; D68C
    iny                             ; D68D
    jsr  FarRead_Text               ; D68E
    sta  $03                        ; D691
    pla                             ; D693
    sta  $02                        ; D694
    lda  sel_slot                   ; D696
    asl  a                          ; D699
    tay                             ; D69A
    jsr  FarRead_Text               ; D69B
    pha                             ; D69E
    iny                             ; D69F
    jsr  FarRead_Text               ; D6A0
    sta  $03                        ; D6A3
    pla                             ; D6A5
    sta  $02                        ; D6A6
    lda  #$00                       ; D6A8
    sta  $6F25                      ; D6AA
    lda  sel_id                     ; D6AD
    sec                             ; D6B0
    sbc  #$01                       ; D6B1
    asl  a                          ; D6B3
    rol  $6F25                      ; D6B4
    asl  a                          ; D6B7
    rol  $6F25                      ; D6B8
    asl  a                          ; D6BB
    rol  $6F25                      ; D6BC
    clc                             ; D6BF
    adc  $02                        ; D6C0
    sta  $02                        ; D6C2
    lda  $03                        ; D6C4
    adc  $6F25                      ; D6C6
    sta  $03                        ; D6C9
    lda  $02                        ; D6CB
    sec                             ; D6CD
    sbc  sel_id                     ; D6CE
    sta  $02                        ; D6D1
    lda  $03                        ; D6D3
    sbc  #$00                       ; D6D5
    sta  $03                        ; D6D7
    lda  $02                        ; D6D9
    clc                             ; D6DB
    adc  #$01                       ; D6DC
    sta  $02                        ; D6DE
    lda  $03                        ; D6E0
    adc  #$00                       ; D6E2
    sta  $03                        ; D6E4
    ldy  #$00                       ; D6E6
@loop:
    jsr  FarRead_Text               ; D6E8
    sta  $6F25,y                    ; D6EB
    iny                             ; D6EE
    cpy  #$07                       ; D6EF
    bne  @loop                      ; D6F1
    rts                             ; D6F3

Div32_16:
    tya                             ; D6F4
    pha                             ; D6F5
    lda  #$00                       ; D6F6
    sta  $0406                      ; D6F8
    sta  $0407                      ; D6FB
    sta  $0408                      ; D6FE
    sta  $0409                      ; D701
    sta  $040A                      ; D704
    sta  $040B                      ; D707
    sta  $040C                      ; D70A
    lda  stub_0400                  ; D70D
    ora  $0401                      ; D710
    ora  $0402                      ; D713
    ora  $0403                      ; D716
    bne  @skip                      ; D719
    pla                             ; D71B
    tay                             ; D71C
    rts                             ; D71D

@skip:
    lda  $0404                      ; D71E
    ora  $0405                      ; D721
    bne  @skip2                     ; D724
    pla                             ; D726
    tay                             ; D727
    rts                             ; D728

@skip2:
    ldy  #$20                       ; D729
@loop:
    asl  stub_0400                  ; D72B
    rol  $0401                      ; D72E
    rol  $0402                      ; D731
    rol  $0403                      ; D734
    rol  $040A                      ; D737
    rol  $040B                      ; D73A
    rol  $040C                      ; D73D
    lda  $040A                      ; D740
    sec                             ; D743
    sbc  $0404                      ; D744
    lda  $040B                      ; D747
    sbc  $0405                      ; D74A
    lda  $040C                      ; D74D
    sbc  #$00                       ; D750
    bcc  @skip3                     ; D752
    lda  $040A                      ; D754
    sec                             ; D757
    sbc  $0404                      ; D758
    sta  $040A                      ; D75B
    lda  $040B                      ; D75E
    sbc  $0405                      ; D761
    sta  $040B                      ; D764
    lda  $040C                      ; D767
    sbc  #$00                       ; D76A
    sta  $040C                      ; D76C
@skip3:
    rol  $0406                      ; D76F
    rol  $0407                      ; D772
    rol  $0408                      ; D775
    rol  $0409                      ; D778
    dey                             ; D77B
    bne  @loop                      ; D77C
    lda  $0406                      ; D77E
    sta  stub_0400                  ; D781
    lda  $0407                      ; D784
    sta  $0401                      ; D787
    lda  $0408                      ; D78A
    sta  $0402                      ; D78D
    lda  $0409                      ; D790
    sta  $0403                      ; D793
    pla                             ; D796
    tay                             ; D797
    rts                             ; D798

Mul16:
    tya                             ; D799
    pha                             ; D79A
    lda  #$00                       ; D79B
    sta  $0404                      ; D79D
    sta  $0405                      ; D7A0
    sta  $0406                      ; D7A3
    sta  $0407                      ; D7A6
    sta  $0408                      ; D7A9
    sta  $0409                      ; D7AC
    lda  $0402                      ; D7AF
    ora  $0403                      ; D7B2
    bne  @skip                      ; D7B5
    lda  #$00                       ; D7B7
    sta  stub_0400                  ; D7B9
    sta  $0401                      ; D7BC
    pla                             ; D7BF
    tay                             ; D7C0
    rts                             ; D7C1

@skip:
    lda  stub_0400                  ; D7C2
    ora  $0401                      ; D7C5
    bne  @skip2                     ; D7C8
    lda  #$00                       ; D7CA
    sta  $0402                      ; D7CC
    sta  $0403                      ; D7CF
    pla                             ; D7D2
    tay                             ; D7D3
    rts                             ; D7D4

@skip2:
    ldy  #$10                       ; D7D5
@loop:
    lsr  $0403                      ; D7D7
    ror  $0402                      ; D7DA
    bcc  @skip3                     ; D7DD
    lda  $0404                      ; D7DF
    clc                             ; D7E2
    adc  stub_0400                  ; D7E3
    sta  $0404                      ; D7E6
    lda  $0405                      ; D7E9
    adc  $0401                      ; D7EC
    sta  $0405                      ; D7EF
    lda  $0406                      ; D7F2
    adc  $0408                      ; D7F5
    sta  $0406                      ; D7F8
    lda  $0407                      ; D7FB
    adc  $0409                      ; D7FE
    sta  $0407                      ; D801
@skip3:
    asl  stub_0400                  ; D804
    rol  $0401                      ; D807
    rol  $0408                      ; D80A
    rol  $0409                      ; D80D
    dey                             ; D810
    bne  @loop                      ; D811
    lda  $0404                      ; D813
    sta  stub_0400                  ; D816
    lda  $0405                      ; D819
    sta  $0401                      ; D81C
    lda  $0406                      ; D81F
    sta  $0402                      ; D822
    lda  $0407                      ; D825
    sta  $0403                      ; D828
    pla                             ; D82B
    tay                             ; D82C
    rts                             ; D82D

; dead code: nothing jumps or calls here (same bytes as 04:8458 0E:8467)
Dead_D82E:
    tya                             ; D82E
    pha                             ; D82F
    lda  #$00                       ; D830
    sta  $0407                      ; D832
    sta  $0408                      ; D835
    sta  $0409                      ; D838
    sta  $040A                      ; D83B
    sta  $040B                      ; D83E
    sta  $040C                      ; D841
    sta  $040D                      ; D844
    sta  $040E                      ; D847
    lda  stub_0400                  ; D84A
    ora  $0401                      ; D84D
    ora  $0402                      ; D850
    ora  $0403                      ; D853
    bne  @skip4                     ; D856
    pla                             ; D858
    tay                             ; D859
    rts                             ; D85A

@skip4:
    lda  $0404                      ; D85B
    ora  $0405                      ; D85E
    ora  $0406                      ; D861
    bne  @skip5                     ; D864
    pla                             ; D866
    tay                             ; D867
    rts                             ; D868

@skip5:
    ldy  #$20                       ; D869
@loop2:
    asl  stub_0400                  ; D86B
    rol  $0401                      ; D86E
    rol  $0402                      ; D871
    rol  $0403                      ; D874
    rol  $040A                      ; D877
    rol  $040B                      ; D87A
    rol  $040C                      ; D87D
    rol  $040D                      ; D880
    lda  $040A                      ; D883
    sec                             ; D886
    sbc  $0404                      ; D887
    lda  $040B                      ; D88A
    sbc  $0405                      ; D88D
    lda  $040C                      ; D890
    sbc  $0406                      ; D893
    lda  $040D                      ; D896
    sbc  #$00                       ; D899
    bcc  @skip6                     ; D89B
    lda  $040A                      ; D89D
    sec                             ; D8A0
    sbc  $0404                      ; D8A1
    sta  $040A                      ; D8A4
    lda  $040B                      ; D8A7
    sbc  $0405                      ; D8AA
    sta  $040B                      ; D8AD
    lda  $040C                      ; D8B0
    sbc  $0406                      ; D8B3
    sta  $040C                      ; D8B6
    lda  $040D                      ; D8B9
    sbc  #$00                       ; D8BC
    sta  $040D                      ; D8BE
@skip6:
    rol  $0407                      ; D8C1
    rol  $0408                      ; D8C4
    rol  $0409                      ; D8C7
    rol  $040E                      ; D8CA
    dey                             ; D8CD
    bne  @loop2                     ; D8CE
    lda  $0407                      ; D8D0
    sta  stub_0400                  ; D8D3
    lda  $0408                      ; D8D6
    sta  $0401                      ; D8D9
    lda  $0409                      ; D8DC
    sta  $0402                      ; D8DF
    lda  $040E                      ; D8E2
    sta  $0403                      ; D8E5
    pla                             ; D8E8
    tay                             ; D8E9
    rts                             ; D8EA

    .byte $98,$48,$A9,$00,$8D,$04,$04,$8D,$05,$04,$8D,$06,$04,$8D,$07,$04; D8EB
    .byte $8D,$08,$04,$AD,$03,$04,$D0                               ; D8FB
; dead code: nothing jumps or calls here (same bytes as 04:852C 0E:853B)
Dead_D902:
    asl  a:$A9                      ; D902
    sta  stub_0400                  ; D905
    sta  $0401                      ; D908
    sta  $0402                      ; D90B
    pla                             ; D90E
    tay                             ; D90F
    rts                             ; D910

    .byte $AD,$00,$04,$0D,$01,$04,$0D,$02,$04,$D0                   ; D911
; dead code: nothing jumps or calls here (same bytes as 04:8545 0E:8554)
Dead_D91B:
    php                             ; D91B
    lda  #$00                       ; D91C
    sta  $0403                      ; D91E
    pla                             ; D921
    tay                             ; D922
    rts                             ; D923

    ldy  #$08                       ; D924
@loop3:
    lsr  $0403                      ; D926
    bcc  @skip7                     ; D929
    lda  $0404                      ; D92B
    clc                             ; D92E
    adc  stub_0400                  ; D92F
    sta  $0404                      ; D932
    lda  $0405                      ; D935
    adc  $0401                      ; D938
    sta  $0405                      ; D93B
    lda  $0406                      ; D93E
    adc  $0402                      ; D941
    sta  $0406                      ; D944
    lda  $0407                      ; D947
    adc  $0408                      ; D94A
    sta  $0407                      ; D94D
@skip7:
    asl  stub_0400                  ; D950
    rol  $0401                      ; D953
    rol  $0402                      ; D956
    rol  $0408                      ; D959
    dey                             ; D95C
    bne  @loop3                     ; D95D
    lda  $0404                      ; D95F
    sta  stub_0400                  ; D962
    lda  $0405                      ; D965
    sta  $0401                      ; D968
    lda  $0406                      ; D96B
    sta  $0402                      ; D96E
    lda  $0407                      ; D971
    sta  $0403                      ; D974
    pla                             ; D977
    tay                             ; D978
    rts                             ; D979

MapObjects:
    lda  #>(MapObjectListsPtr)      ; D97A
    sta  $03                        ; D97C
    lda  #<(MapObjectListsPtr)      ; D97E
    sta  $02                        ; D980
    ldy  #$00                       ; D982
    lda  #$01                       ; D984
    sta  $0141                      ; D986
    lda  #$00                       ; D989
    sta  $0149                      ; D98B
    jsr  FarRead_Text               ; D98E
    pha                             ; D991
    iny                             ; D992
    jsr  FarRead_Text               ; D993
    sta  $03                        ; D996
    pla                             ; D998
    sta  $02                        ; D999
    lda  $02                        ; D99B
    clc                             ; D99D
    adc  zp_map_id                  ; D99E
    sta  $02                        ; D9A0
    lda  $03                        ; D9A2
    adc  #$00                       ; D9A4
    sta  $03                        ; D9A6
    lda  $02                        ; D9A8
    clc                             ; D9AA
    adc  zp_map_id                  ; D9AB
    sta  $02                        ; D9AD
    lda  $03                        ; D9AF
    adc  #$00                       ; D9B1
    sta  $03                        ; D9B3
    ldy  #$00                       ; D9B5
    jsr  FarRead_Text               ; D9B7
    pha                             ; D9BA
    iny                             ; D9BB
    jsr  FarRead_Text               ; D9BC
    sta  $03                        ; D9BF
    pla                             ; D9C1
    sta  $02                        ; D9C2
@loop:
    ldy  #$00                       ; D9C4
    jsr  FarRead_Text               ; D9C6
    cmp  #$FF                       ; D9C9
    beq  @done                      ; D9CB
    and  #$0F                       ; D9CD
    bne  @skip                      ; D9CF
    jsr  ObjDoor                    ; D9D1
    jmp  @skip5                     ; D9D4

@skip:
    cmp  #$01                       ; D9D7
    bne  @skip2                     ; D9D9
    jsr  ObjShop                    ; D9DB
    jmp  @skip5                     ; D9DE

@skip2:
    cmp  #$02                       ; D9E1
    bne  @skip3                     ; D9E3
    jsr  ObjInn                     ; D9E5
    jmp  @skip5                     ; D9E8

@skip3:
    cmp  #$03                       ; D9EB
    bne  @skip4                     ; D9ED
    jsr  TalkObjects                    ; D9EF
    jmp  @skip5                     ; D9F2

@skip4:
    cmp  #$0F                       ; D9F5
    bne  @skip5                     ; D9F7
    jsr  OpenChest                    ; D9F9
    jmp  @skip5                     ; D9FC

@skip5:
    lda  $02                        ; D9FF
    clc                             ; DA01
    adc  #$0A                       ; DA02
    sta  $02                        ; DA04
    lda  $03                        ; DA06
    adc  #$00                       ; DA08
    sta  $03                        ; DA0A
    jmp  @loop                      ; DA0C

@done:
    rts                             ; DA0F

ObjInFront:
    lda  $0301                      ; DA10
    cmp  #$03                       ; DA13
    bcs  @skip                      ; DA15
    lda  $07                        ; DA17
    sta  $09                        ; DA19
    lda  $0304                      ; DA1B
    sta  $0A                        ; DA1E
    lda  $08                        ; DA20
    sta  $0B                        ; DA22
    lda  $0306                      ; DA24
    sta  $0C                        ; DA27
    jmp  @skip4                     ; DA29

@skip:
    cmp  #$06                       ; DA2C
    bcs  @skip2                     ; DA2E
    lda  $07                        ; DA30
    sta  $0B                        ; DA32
    lda  $0304                      ; DA34
    sta  $0C                        ; DA37
    lda  $08                        ; DA39
    sta  $09                        ; DA3B
    lda  $0306                      ; DA3D
    sta  $0A                        ; DA40
    jmp  @skip4                     ; DA42

@skip2:
    cmp  #$09                       ; DA45
    bcs  @skip3                     ; DA47
    lda  $07                        ; DA49
    sta  $0B                        ; DA4B
    lda  $0304                      ; DA4D
    sta  $0C                        ; DA50
    lda  $08                        ; DA52
    sta  $0A                        ; DA54
    lda  $0306                      ; DA56
    sta  $09                        ; DA59
    jmp  @skip4                     ; DA5B

@skip3:
    lda  $07                        ; DA5E
    sta  $0A                        ; DA60
    lda  $0304                      ; DA62
    sta  $09                        ; DA65
    lda  $08                        ; DA67
    sta  $0B                        ; DA69
    lda  $0306                      ; DA6B
    sta  $0C                        ; DA6E
@skip4:
    lda  $0B                        ; DA70
    cmp  $0C                        ; DA72
    bne  @skip5                     ; DA74
    lda  $09                        ; DA76
    sec                             ; DA78
    sbc  $0A                        ; DA79
    cmp  #$10                       ; DA7B
    bne  @skip5                     ; DA7D
    sec                             ; DA7F
    rts                             ; DA80

@skip5:
    clc                             ; DA81
    rts                             ; DA82

ObjCellOnScreen:
    jsr  FarRead_Text               ; DA83
    jsr  ActorOffset                ; DA86
    iny                             ; DA89
    lda  $0300,y                    ; DA8A
    sta  $06                        ; DA8D
    iny                             ; DA8F
    iny                             ; DA90
    iny                             ; DA91
    lda  $0300,y                    ; DA92
    sec                             ; DA95
    sbc  zp_cam_x_lo                ; DA96
    sta  $07                        ; DA98
    iny                             ; DA9A
    lda  $0300,y                    ; DA9B
    sbc  zp_cam_x_hi                ; DA9E
    bne  @skip                      ; DAA0
    iny                             ; DAA2
    lda  $0300,y                    ; DAA3
    sec                             ; DAA6
    sbc  zp_cam_y_lo                ; DAA7
    sta  $08                        ; DAA9
    iny                             ; DAAB
    lda  $0300,y                    ; DAAC
    sbc  zp_cam_y_hi                ; DAAF
    bne  @skip                      ; DAB1
    sec                             ; DAB3
    rts                             ; DAB4

@skip:
    clc                             ; DAB5
    rts                             ; DAB6

TalkObjects:
    lda  $55                        ; DAB7
    beq  @done                      ; DAB9
    ldy  #$08                       ; DABB
    jsr  FarRead_Text               ; DABD
    sta  zp_dialogue_set            ; DAC0
    ldy  #$06                       ; DAC2
    jsr  ObjCellOnScreen                    ; DAC4
    bcc  @done                      ; DAC7
    jsr  ObjInFront                    ; DAC9
    bcc  @done                      ; DACC
    jsr  NpcTurnToTalk                    ; DACE
    bcc  @done                      ; DAD1
    lda  $02                        ; DAD3
    pha                             ; DAD5
    lda  $03                        ; DAD6
    pha                             ; DAD8
    ldy  #$07                       ; DAD9
    jsr  FarRead_Text               ; DADB
    beq  @skip2                     ; DADE
    cmp  #$02                       ; DAE0
    beq  @skip4                     ; DAE2
    ldy  #$02                       ; DAE4
    jsr  FarRead_Text               ; DAE6
    sta  $07                        ; DAE9
    iny                             ; DAEB
    jsr  FarRead_Text               ; DAEC
    sta  $08                        ; DAEF
    iny                             ; DAF1
    jsr  FarRead_Text               ; DAF2
    sta  $09                        ; DAF5
    iny                             ; DAF7
    jsr  FarRead_Text               ; DAF8
    sta  $0A                        ; DAFB
    lda  $07                        ; DAFD
    jsr  TestFlag                   ; DAFF
    bcc  @skip                      ; DB02
    lda  $08                        ; DB04
    jmp  @skip3                     ; DB06

@skip:
    lda  $09                        ; DB09
    jsr  TestFlag                   ; DB0B
    bcc  @skip2                     ; DB0E
    lda  $0A                        ; DB10
    jmp  @skip3                     ; DB12

@skip2:
    ldy  #$09                       ; DB15
    jsr  FarRead_Text               ; DB17
@skip3:
    jsr  FarDrawMessage             ; DB1A
    lda  #$01                       ; DB1D
    sta  $0141                      ; DB1F
    lda  #$00                       ; DB22
    sta  $0149                      ; DB24
    pla                             ; DB27
    sta  $03                        ; DB28
    pla                             ; DB2A
    sta  $02                        ; DB2B
@done:
    rts                             ; DB2D

@skip4:
    ldy  #$04                       ; DB2E
    jsr  FarRead_Text               ; DB30
    beq  @skip5                     ; DB33
    jsr  TestFlag                   ; DB35
    bcc  @skip7                     ; DB38
@skip5:
    ldy  #$09                       ; DB3A
    jsr  FarRead_Text               ; DB3C
    beq  @skip6                     ; DB3F
    jsr  SetFlag                    ; DB41
@skip6:
    ldy  #$03                       ; DB44
    jsr  FarRead_Text               ; DB46
    sta  $96                        ; DB49
    dey                             ; DB4B
    jsr  FarRead_Text               ; DB4C
@loop:
    pha                             ; DB4F
    jsr  FarDrawMessage             ; DB50
    pla                             ; DB53
    clc                             ; DB54
    adc  #$01                       ; DB55
    cmp  $96                        ; DB57
    bne  @loop                      ; DB59
@skip7:
    lda  #$01                       ; DB5B
    sta  $0141                      ; DB5D
    lda  #$00                       ; DB60
    sta  $0149                      ; DB62
    pla                             ; DB65
    sta  $03                        ; DB66
    pla                             ; DB68
    sta  $02                        ; DB69
    rts                             ; DB6B

NpcTurnToTalk:
    ldy  #$06                       ; DB6C
    jsr  FarRead_Text               ; DB6E
    jsr  ActorOffset                ; DB71
    lda  $0300,y                    ; DB74
    and  #$0F                       ; DB77
    sta  $07                        ; DB79
    iny                             ; DB7B
    sty  $08                        ; DB7C
    lda  $0301                      ; DB7E
    cmp  #$03                       ; DB81
    bcs  @skip                      ; DB83
    lda  #$00                       ; DB85
    jmp  @skip4                     ; DB87

@skip:
    cmp  #$06                       ; DB8A
    bcs  @skip2                     ; DB8C
    lda  #$01                       ; DB8E
    jmp  @skip4                     ; DB90

@skip2:
    cmp  #$09                       ; DB93
    bcs  @skip3                     ; DB95
    lda  #$02                       ; DB97
    jmp  @skip4                     ; DB99

@skip3:
    lda  #$03                       ; DB9C
    jmp  @skip4                     ; DB9E

@skip4:
    asl  a                          ; DBA1
    asl  a                          ; DBA2
    asl  a                          ; DBA3
    clc                             ; DBA4
    adc  $07                        ; DBA5
    tay                             ; DBA7
    lda  NpcTalkPose,y                    ; DBA8
    cmp  #$FF                       ; DBAB
    beq  @skip5                     ; DBAD
    ldy  $08                        ; DBAF
    sta  $0300,y                    ; DBB1
    jsr  WaitNMI                    ; DBB4
    sec                             ; DBB7
    rts                             ; DBB8

@skip5:
    clc                             ; DBB9
    rts                             ; DBBA

; talking turns the actor: row = player pose group (0301: 0-2, 3-5, 6-8, 9+), column = actor byte 0 low nibble (0-7): its new pose (byte 1), FF = it does not turn
NpcTalkPose:
    .byte $0B,$07,$07,$03,$FF,$07,$FF,$07                       ; DBBB facing 0
    .byte $08,$04,$06,$02,$FF,$04,$01,$06                       ; DBC3 facing 1
    .byte $05,$03,$03,$01,$00,$03,$FF,$05                       ; DBCB facing 2
    .byte $02,$02,$00,$00,$FF,$00,$00,$02                       ; DBD3 facing 3
; type 0
ObjDoor:
    ldy  #$00                       ; DBDB
    jsr  FarRead_Text               ; DBDD
    cmp  #$F0                       ; DBE0
    beq  @skip                      ; DBE2
    lsr  a                          ; DBE4
    lsr  a                          ; DBE5
    lsr  a                          ; DBE6
    lsr  a                          ; DBE7
    sec                             ; DBE8
    sbc  #$01                       ; DBE9
    cmp  $0301                      ; DBEB
    beq  @skip                      ; DBEE
    sec                             ; DBF0
    sbc  #$01                       ; DBF1
    cmp  $0301                      ; DBF3
    beq  @skip                      ; DBF6
    sec                             ; DBF8
    sbc  #$01                       ; DBF9
    cmp  $0301                      ; DBFB
    beq  @skip                      ; DBFE
    rts                             ; DC00

@skip:
    ldy  #$06                       ; DC01
    jsr  FarRead_Text               ; DC03
    and  #$F0                       ; DC06
    sta  $07                        ; DC08
    iny                             ; DC0A
    jsr  FarRead_Text               ; DC0B
    sta  $08                        ; DC0E
    iny                             ; DC10
    jsr  FarRead_Text               ; DC11
    and  #$F0                       ; DC14
    sta  $09                        ; DC16
    iny                             ; DC18
    jsr  FarRead_Text               ; DC19
    sta  $0A                        ; DC1C
    lda  $0304                      ; DC1E
    clc                             ; DC21
    adc  zp_cam_x_lo                ; DC22
    sta  $0B                        ; DC24
    lda  $0305                      ; DC26
    adc  zp_cam_x_hi                ; DC29
    cmp  $08                        ; DC2B
    bne  TakeDoor_Tail                      ; DC2D
    lda  $0B                        ; DC2F
    cmp  $07                        ; DC31
    bne  TakeDoor_Tail                      ; DC33
    lda  $0306                      ; DC35
    clc                             ; DC38
    adc  zp_cam_y_lo                ; DC39
    sta  $0B                        ; DC3B
    lda  $0307                      ; DC3D
    adc  zp_cam_y_hi                ; DC40
    cmp  $0A                        ; DC42
    bne  TakeDoor_Tail                      ; DC44
    lda  $0B                        ; DC46
    cmp  $09                        ; DC48
    bne  TakeDoor_Tail                      ; DC4A
; never returns unless E1EC refuses
TakeDoor:
    jsr  LeaveWorldVehicle                    ; DC4C
    bcc  TakeDoor_Tail                      ; DC4F
    jsr  WaitNMI                    ; DC51
    jsr  StopActorAnim              ; DC54
    lda  $0301                      ; DC57
    tay                             ; DC5A
    lda  FacingFromPose,y           ; DC5B
    sta  $0301                      ; DC5E
    ldy  #$02                       ; DC61
    jsr  FarRead_Text               ; DC63
    pha                             ; DC66
    and  #$0F                       ; DC67
    sta  $8A                        ; DC69
    pla                             ; DC6B
    and  #$F0                       ; DC6C
    sta  $57                        ; DC6E
    iny                             ; DC70
    jsr  FarRead_Text               ; DC71
    pha                             ; DC74
    and  #$F0                       ; DC75
    sta  $58                        ; DC77
    pla                             ; DC79
    and  #$0F                       ; DC7A
    sta  $59                        ; DC7C
    iny                             ; DC7E
    jsr  FarRead_Text               ; DC7F
    sta  $5A                        ; DC82
    jsr  SaveActorsForDoor                    ; DC84
    lda  #$00                       ; DC87
    sta  $07                        ; DC89
    ldy  #$05                       ; DC8B
    jsr  FarRead_Text               ; DC8D
    pha                             ; DC90
    and  #$F0                       ; DC91
    sta  $A3                        ; DC93
    pla                             ; DC95
    asl  a                          ; DC96
    asl  a                          ; DC97
    asl  a                          ; DC98
    asl  a                          ; DC99
    sta  $A4                        ; DC9A
    jmp  TakeDoor_Skip                      ; DC9C

TakeDoor_Tail:
    jmp  TakeDoor_Done                      ; DC9F

TakeDoor_Skip:
    ldy  #$01                       ; DCA2
    jsr  FarRead_Text               ; DCA4
    sta  zp_map_id                  ; DCA7
    asl  a                          ; DCA9
    rol  $07                        ; DCAA
    asl  a                          ; DCAC
    rol  $07                        ; DCAD
    asl  a                          ; DCAF
    sta  $08                        ; DCB0
    rol  $07                        ; DCB2
    lda  #>(MapRecordsPtr)          ; DCB4
    sta  $03                        ; DCB6
    lda  #<(MapRecordsPtr)          ; DCB8
    sta  $02                        ; DCBA
    ldy  #$00                       ; DCBC
    lda  #$01                       ; DCBE
    sta  $0141                      ; DCC0
    lda  #$00                       ; DCC3
    sta  $0149                      ; DCC5
    jsr  FarRead_Text               ; DCC8
    pha                             ; DCCB
    iny                             ; DCCC
    jsr  FarRead_Text               ; DCCD
    sta  $03                        ; DCD0
    pla                             ; DCD2
    sta  $02                        ; DCD3
    lda  $02                        ; DCD5
    clc                             ; DCD7
    adc  $08                        ; DCD8
    sta  $02                        ; DCDA
    lda  $03                        ; DCDC
    adc  $07                        ; DCDE
    sta  $03                        ; DCE0
    jmp  TakeDoor_Skip2                      ; DCE2

TakeDoor_Done:
    rts                             ; DCE5

TakeDoor_Skip2:
    lda  $02                        ; DCE6
    pha                             ; DCE8
    lda  $03                        ; DCE9
    pha                             ; DCEB
    jsr  FadeOut                    ; DCEC
    jsr  StopSongIfNew                    ; DCEF
    pla                             ; DCF2
    sta  $03                        ; DCF3
    pla                             ; DCF5
    sta  $02                        ; DCF6
    ldy  #$00                       ; DCF8
    jsr  FarRead_Text               ; DCFA
    sta  $50                        ; DCFD
    iny                             ; DCFF
    jsr  FarRead_Text               ; DD00
    sta  $51                        ; DD03
    tya                             ; DD05
    pha                             ; DD06
    lda  $02                        ; DD07
    pha                             ; DD09
    lda  $03                        ; DD0A
    pha                             ; DD0C
    jsr  MapChrNibbles                    ; DD0D
    jsr  LoadMapHeader              ; DD10
    jsr  SaveMapBanks               ; DD13
    lda  $50                        ; DD16
    and  #$3F                       ; DD18
    sta  $50                        ; DD1A
    lda  $51                        ; DD1C
    and  #$3F                       ; DD1E
    sta  $51                        ; DD20
    pla                             ; DD22
    sta  $03                        ; DD23
    pla                             ; DD25
    sta  $02                        ; DD26
    pla                             ; DD28
    tay                             ; DD29
    iny                             ; DD2A
    jsr  FarRead_Text               ; DD2B
    sta  $0772                      ; DD2E
    tya                             ; DD31
    pha                             ; DD32
    lda  $02                        ; DD33
    pha                             ; DD35
    lda  $03                        ; DD36
    pha                             ; DD38
    jsr  WaitNMI                    ; DD39
    jsr  LoadMapActors                    ; DD3C
    jsr  ActorKindScan                    ; DD3F
    lda  #$00                       ; DD42
    jsr  ActorToScreen              ; DD44
    jsr  ReadMapHeader              ; DD47
    lda  $A3                        ; DD4A
    sta  $1D                        ; DD4C
    lda  $A4                        ; DD4E
    sta  $1E                        ; DD50
    lda  $0775                      ; DD52
    cmp  #$02                       ; DD55
    bcs  @skip                      ; DD57
    lda  $5A                        ; DD59
    sta  zp_map_screen              ; DD5B
@skip:
    jsr  RestoreActorsAfterDoor                    ; DD5D
    jsr  CameraFromScreen           ; DD60
    jsr  WaitNMI                    ; DD63
    jsr  $6800                      ; DD66
    pla                             ; DD69
    sta  $03                        ; DD6A
    pla                             ; DD6C
    sta  $02                        ; DD6D
    pla                             ; DD6F
    tay                             ; DD70
    lda  $8A                        ; DD71
    cmp  #$02                       ; DD73
    beq  @skip2                     ; DD75
    lda  $57                        ; DD77
    sta  $0304                      ; DD79
    lda  $58                        ; DD7C
    sta  $0306                      ; DD7E
    lda  #$00                       ; DD81
    sta  $0305                      ; DD83
    sta  $0307                      ; DD86
@skip2:
    lda  $59                        ; DD89
    sec                             ; DD8B
    sbc  #$01                       ; DD8C
    sta  $0301                      ; DD8E
    lda  #$00                       ; DD91
    sta  $8A                        ; DD93
    jsr  Far_MapArrival                    ; DD95
    jsr  PlayMapSong                ; DD98
    jsr  FadeIn                     ; DD9B
    lda  #$00                       ; DD9E
    sta  encounter_armed            ; DDA0
    jsr  Far_ShowMapBanner                    ; DDA3
    ldx  #$FF                       ; DDA6
    txs                             ; DDA8
    jmp  FieldLoop                  ; DDA9

TakeDoorRecord:
    pha                             ; DDAC
    lda  #>(MapObjectListsPtr)      ; DDAD
    sta  $03                        ; DDAF
    lda  #<(MapObjectListsPtr)      ; DDB1
    sta  $02                        ; DDB3
    ldy  #$00                       ; DDB5
    lda  #$01                       ; DDB7
    sta  $0141                      ; DDB9
    lda  #$00                       ; DDBC
    sta  $0149                      ; DDBE
    jsr  FarRead_Text               ; DDC1
    pha                             ; DDC4
    iny                             ; DDC5
    jsr  FarRead_Text               ; DDC6
    sta  $03                        ; DDC9
    pla                             ; DDCB
    sta  $02                        ; DDCC
    lda  $02                        ; DDCE
    clc                             ; DDD0
    adc  zp_map_id                  ; DDD1
    sta  $02                        ; DDD3
    lda  $03                        ; DDD5
    adc  #$00                       ; DDD7
    sta  $03                        ; DDD9
    lda  $02                        ; DDDB
    clc                             ; DDDD
    adc  zp_map_id                  ; DDDE
    sta  $02                        ; DDE0
    lda  $03                        ; DDE2
    adc  #$00                       ; DDE4
    sta  $03                        ; DDE6
    ldy  #$00                       ; DDE8
    jsr  FarRead_Text               ; DDEA
    pha                             ; DDED
    iny                             ; DDEE
    jsr  FarRead_Text               ; DDEF
    sta  $03                        ; DDF2
    pla                             ; DDF4
    sta  $02                        ; DDF5
    pla                             ; DDF7
    tay                             ; DDF8
    cmp  #$00                       ; DDF9
    beq  @skip                      ; DDFB
@loop:
    lda  $02                        ; DDFD
    clc                             ; DDFF
    adc  #$0A                       ; DE00
    sta  $02                        ; DE02
    lda  $03                        ; DE04
    adc  #$00                       ; DE06
    sta  $03                        ; DE08
    dey                             ; DE0A
    bne  @loop                      ; DE0B
@skip:
    jmp  TakeDoor                   ; DE0D

    .byte $60                                                       ; DE10
; 602D clear: 602C = DE58[rand & 7]; countdown hits 0: $7E = FF
EncounterStep:
    jsr  CanBattleHere              ; DE11
    bcs  @skip                      ; DE14
    rts                             ; DE16

@skip:
    lda  encounter_armed            ; DE17
    bne  @skip2                     ; DE1A
    lda  #$F0                       ; DE1C
    sta  zp_math_a_lo               ; DE1E
    lda  #$00                       ; DE20
    sta  zp_math_a_hi               ; DE22
    jsr  Rand0                      ; DE24
    lda  zp_math_a_lo               ; DE27
    and  #$07                       ; DE29
    tax                             ; DE2B
    lda  EncounterSteps,x                    ; DE2C
    sta  encounter_steps            ; DE2F
    lda  #$FF                       ; DE32
    sta  encounter_armed            ; DE34
@skip2:
    lda  encounter_steps            ; DE37
    beq  @skip3                     ; DE3A
    bmi  @skip3                     ; DE3C
    jmp  @done                      ; DE3E

@skip3:
    lda  #$FF                       ; DE41
    sta  zp_random_battle           ; DE43
    jsr  BattleFrom02                    ; DE45
    lda  #$01                       ; DE48
    sta  $0141                      ; DE4A
    lda  #$00                       ; DE4D
    sta  $0149                      ; DE4F
    lda  #$00                       ; DE52
    sta  encounter_armed            ; DE54
@done:
    rts                             ; DE57

; steps to the next encounter roll, picked by Rand & 7: 32 76 32 76 54 66 52 68
EncounterSteps:
    .byte $20,$4C,$20,$4C,$36,$42,$34,$44                           ; DE58
; type 1
ObjShop:
    lda  $55                        ; DE60
    beq  @done                      ; DE62
    ldy  #$00                       ; DE64
    jsr  FarRead_Text               ; DE66
    lsr  a                          ; DE69
    lsr  a                          ; DE6A
    lsr  a                          ; DE6B
    lsr  a                          ; DE6C
    sec                             ; DE6D
    sbc  #$01                       ; DE6E
    cmp  $0301                      ; DE70
    beq  @skip                      ; DE73
    sec                             ; DE75
    sbc  #$01                       ; DE76
    cmp  $0301                      ; DE78
    beq  @skip                      ; DE7B
    sec                             ; DE7D
    sbc  #$01                       ; DE7E
    cmp  $0301                      ; DE80
    beq  @skip                      ; DE83
@done:
    rts                             ; DE85

@skip:
    ldy  #$06                       ; DE86
    jsr  FarRead_Text               ; DE88
    and  #$F0                       ; DE8B
    sta  $07                        ; DE8D
    iny                             ; DE8F
    jsr  FarRead_Text               ; DE90
    sta  $08                        ; DE93
    iny                             ; DE95
    jsr  FarRead_Text               ; DE96
    and  #$F0                       ; DE99
    sta  $09                        ; DE9B
    iny                             ; DE9D
    jsr  FarRead_Text               ; DE9E
    sta  $0A                        ; DEA1
    lda  $0304                      ; DEA3
    clc                             ; DEA6
    adc  zp_cam_x_lo                ; DEA7
    sta  $0B                        ; DEA9
    lda  $0305                      ; DEAB
    adc  zp_cam_x_hi                ; DEAE
    cmp  $08                        ; DEB0
    bne  @done2                     ; DEB2
    lda  $0B                        ; DEB4
    cmp  $07                        ; DEB6
    bne  @done2                     ; DEB8
    lda  $0306                      ; DEBA
    clc                             ; DEBD
    adc  zp_cam_y_lo                ; DEBE
    sta  $0B                        ; DEC0
    lda  $0307                      ; DEC2
    adc  zp_cam_y_hi                ; DEC5
    cmp  $0A                        ; DEC7
    bne  @done2                     ; DEC9
    lda  $0B                        ; DECB
    cmp  $09                        ; DECD
    bne  @done2                     ; DECF
    jmp  @skip2                     ; DED1

@done2:
    rts                             ; DED4

@skip2:
    jsr  WaitNMI                    ; DED5
    jsr  StopActorAnim              ; DED8
    ldy  $0301                      ; DEDB
    lda  FacingFromPose,y           ; DEDE
    sta  $0301                      ; DEE1
    ldy  #$01                       ; DEE4
    jsr  FarRead_Text               ; DEE6
    sta  $6F18                      ; DEE9
    iny                             ; DEEC
    jsr  FarRead_Text               ; DEED
    sta  zp_dialogue_set            ; DEF0
    iny                             ; DEF2
    jsr  FarRead_Text               ; DEF3
    sta  zp_num_lo                  ; DEF6
    iny                             ; DEF8
    jsr  FarRead_Text               ; DEF9
    sta  zp_num_mid                 ; DEFC
    lda  $03                        ; DEFE
    pha                             ; DF00
    lda  $02                        ; DF01
    pha                             ; DF03
    lda  zp_num_mid                 ; DF04
    pha                             ; DF06
    lda  zp_num_lo                  ; DF07
    jsr  FarDrawMessage             ; DF09
    jsr  ShopVisit                  ; DF0C
    pla                             ; DF0F
    jsr  FarDrawMessage             ; DF10
    pla                             ; DF13
    sta  $02                        ; DF14
    pla                             ; DF16
    sta  $03                        ; DF17
    lda  #$01                       ; DF19
    sta  $0141                      ; DF1B
    lda  #$00                       ; DF1E
    sta  $0149                      ; DF20
    rts                             ; DF23

; type 2; 100 gil
ObjInn:
    lda  $55                        ; DF24
    beq  @done                      ; DF26
    ldy  #$00                       ; DF28
    jsr  FarRead_Text               ; DF2A
    lsr  a                          ; DF2D
    lsr  a                          ; DF2E
    lsr  a                          ; DF2F
    lsr  a                          ; DF30
    sec                             ; DF31
    sbc  #$01                       ; DF32
    cmp  $0301                      ; DF34
    beq  @skip                      ; DF37
    sec                             ; DF39
    sbc  #$01                       ; DF3A
    cmp  $0301                      ; DF3C
    beq  @skip                      ; DF3F
    sec                             ; DF41
    sbc  #$01                       ; DF42
    cmp  $0301                      ; DF44
    beq  @skip                      ; DF47
@done:
    rts                             ; DF49

@skip:
    ldy  #$06                       ; DF4A
    jsr  FarRead_Text               ; DF4C
    and  #$F0                       ; DF4F
    sta  $07                        ; DF51
    iny                             ; DF53
    jsr  FarRead_Text               ; DF54
    sta  $08                        ; DF57
    iny                             ; DF59
    jsr  FarRead_Text               ; DF5A
    and  #$F0                       ; DF5D
    sta  $09                        ; DF5F
    iny                             ; DF61
    jsr  FarRead_Text               ; DF62
    sta  $0A                        ; DF65
    lda  $0304                      ; DF67
    clc                             ; DF6A
    adc  zp_cam_x_lo                ; DF6B
    sta  $0B                        ; DF6D
    lda  $0305                      ; DF6F
    adc  zp_cam_x_hi                ; DF72
    cmp  $08                        ; DF74
    bne  @done2                     ; DF76
    lda  $0B                        ; DF78
    cmp  $07                        ; DF7A
    bne  @done2                     ; DF7C
    lda  $0306                      ; DF7E
    clc                             ; DF81
    adc  zp_cam_y_lo                ; DF82
    sta  $0B                        ; DF84
    lda  $0307                      ; DF86
    adc  zp_cam_y_hi                ; DF89
    cmp  $0A                        ; DF8B
    bne  @done2                     ; DF8D
    lda  $0B                        ; DF8F
    cmp  $09                        ; DF91
    bne  @done2                     ; DF93
    jmp  @skip2                     ; DF95

@done2:
    rts                             ; DF98

@skip2:
    jsr  WaitNMI                    ; DF99
    jsr  StopActorAnim              ; DF9C
    ldy  $0301                      ; DF9F
    lda  FacingFromPose,y           ; DFA2
    sta  $0301                      ; DFA5
    lda  $03                        ; DFA8
    pha                             ; DFAA
    lda  $02                        ; DFAB
    pha                             ; DFAD
    lda  #$0E                       ; DFAE
    sta  zp_dialogue_set            ; DFB0
    lda  #$01                       ; DFB2
    sta  $D9                        ; DFB4
    lda  #$4C                       ; DFB6
    jsr  FarOptionBox               ; DFB8
    bne  @skip3                     ; DFBB
    sec                             ; DFBD
    lda  gil                        ; DFBE
    sbc  #$64                       ; DFC1
    lda  gil+1                      ; DFC3
    sbc  #$00                       ; DFC6
    lda  gil+2                      ; DFC8
    sbc  #$00                       ; DFCB
    bcc  @skip4                     ; DFCD
    lda  gil                        ; DFCF
    sbc  #$64                       ; DFD2
    sta  gil                        ; DFD4
    lda  gil+1                      ; DFD7
    sbc  #$00                       ; DFDA
    sta  gil+1                      ; DFDC
    lda  gil+2                      ; DFDF
    sbc  #$00                       ; DFE2
    sta  gil+2                      ; DFE4
    jsr  FadeOut                    ; DFE7
    lda  zp_scroll_x                ; DFEA
    sta  $1D                        ; DFEC
    lda  zp_scroll_y                ; DFEE
    sta  $1E                        ; DFF0
    lda  zp_ppuctrl                 ; DFF2
    sta  $1C                        ; DFF4
    ldx  #$14                       ; DFF6
    jsr  WaitXFrames                ; DFF8
    jsr  InnRestore                    ; DFFB
    jsr  FadeIn                     ; DFFE
    lda  #$0E                       ; E001
    sta  zp_dialogue_set            ; E003
    lda  #$4E                       ; E005
    jsr  FarDrawMessage             ; E007
    jmp  @skip5                     ; E00A

@skip3:
    lda  #$0E                       ; E00D
    sta  zp_dialogue_set            ; E00F
    lda  #$47                       ; E011
    jsr  FarDrawMessage             ; E013
    jmp  @skip5                     ; E016

@skip4:
    lda  #$0E                       ; E019
    sta  zp_dialogue_set            ; E01B
    lda  #$4D                       ; E01D
    jsr  FarDrawMessage             ; E01F
@skip5:
    pla                             ; E022
    sta  $02                        ; E023
    pla                             ; E025
    sta  $03                        ; E026
    lda  #$01                       ; E028
    sta  $0141                      ; E02A
    lda  #$00                       ; E02D
    sta  $0149                      ; E02F
    rts                             ; E032

InnRestore:
    ldx  #$00                       ; E033
@loop:
    jsr  RefillMemberHP             ; E035
    inx                             ; E038
    cpx  party_count                ; E039
    bcc  @loop                      ; E03C
    jsr  RefillAllPP                    ; E03E
    rts                             ; E041

RefillAllPP:
    ldx  #$00                       ; E042
@loop:
    lda  materia_level,x            ; E044
    and  #$7F                       ; E047
    beq  @skip                      ; E049
    sta  $9C                        ; E04B
    txa                             ; E04D
    sta  $8D                        ; E04E
    asl  a                          ; E050
    asl  a                          ; E051
    asl  a                          ; E052
    clc                             ; E053
    adc  $8D                        ; E054
    tay                             ; E056
@loop2:
    lda  MateriaSpellPP,y           ; E057
    sta  spell_pp,y                 ; E05A
    iny                             ; E05D
    dec  $9C                        ; E05E
    bne  @loop2                     ; E060
@skip:
    inx                             ; E062
    cpx  #$07                       ; E063
    bcc  @loop                      ; E065
    rts                             ; E067

OpenChest:
    lda  $55                        ; E068
    beq  @done                      ; E06A
    ldy  #$06                       ; E06C
    jsr  ObjCellOnScreen                    ; E06E
    bcc  @done                      ; E071
    jsr  ObjInFront                    ; E073
    bcc  @done                      ; E076
    ldy  #$06                       ; E078
    jsr  FarRead_Text               ; E07A
    sta  $07                        ; E07D
    ldy  #$07                       ; E07F
    jsr  FarRead_Text               ; E081
    sta  $08                        ; E084
    jsr  TestChestFlag                    ; E086
    bcs  @done                      ; E089
    lda  $07                        ; E08B
    jsr  ActorOffset                ; E08D
    lda  #$01                       ; E090
    sta  $0301,y                    ; E092
    lda  $08                        ; E095
    jsr  SetChestFlag                    ; E097
    lda  $02                        ; E09A
    pha                             ; E09C
    lda  $03                        ; E09D
    pha                             ; E09F
    ldy  #$08                       ; E0A0
    jsr  FarRead_Text               ; E0A2
    sta  zp_dialogue_set            ; E0A5
    ldy  #$07                       ; E0A7
    jsr  FarRead_Text               ; E0A9
    pha                             ; E0AC
    clc                             ; E0AD
    adc  #$50                       ; E0AE
    jsr  FarDrawMessage             ; E0B0
    pla                             ; E0B3
    tax                             ; E0B4
    lda  ChestItems,x               ; E0B5
    tax                             ; E0B8
    lda  char_maxhp_hi+6,x          ; E0B9
    cmp  #$63                       ; E0BC
    beq  @skip                      ; E0BE
    clc                             ; E0C0
    adc  #$01                       ; E0C1
    sta  char_maxhp_hi+6,x          ; E0C3
@skip:
    pla                             ; E0C6
    sta  $03                        ; E0C7
    pla                             ; E0C9
    sta  $02                        ; E0CA
    lda  #$01                       ; E0CC
    sta  $0141                      ; E0CE
    lda  #$00                       ; E0D1
    sta  $0149                      ; E0D3
@done:
    rts                             ; E0D6

; item id by chest number (object type F byte 7); message set 14 id 50h+chest
ChestItems:
    .byte $01,$01,$08,$0F,$02,$0D,$0A,$03,$02,$0A,$10,$11,$02,$0B,$0F,$0C; E0D7
ActorKindScan:
    ldy  #$00                       ; E0E7
@loop:
    lda  $0300,y                    ; E0E9
    cmp  #$FF                       ; E0EC
    beq  @done                      ; E0EE
    and  #$0F                       ; E0F0
    cmp  #$0F                       ; E0F2
    beq  @skip                      ; E0F4
@loop2:
    tya                             ; E0F6
    clc                             ; E0F7
    adc  #$0A                       ; E0F8
    tay                             ; E0FA
    jmp  @loop                      ; E0FB

@skip:
    tya                             ; E0FE
    pha                             ; E0FF
    lda  $0302,y                    ; E100
    jsr  TestChestFlag                    ; E103
    bcc  @skip2                     ; E106
    pla                             ; E108
    tay                             ; E109
    lda  #$01                       ; E10A
    sta  $0301,y                    ; E10C
    jmp  @loop2                     ; E10F

@skip2:
    pla                             ; E112
    tay                             ; E113
    jmp  @loop2                     ; E114

@done:
    rts                             ; E117

StopSongIfNew:
    ldy  zp_map_id                  ; E118
    jsr  MapSongFor                 ; E11A
    cmp  cur_song                   ; E11D
    beq  @done                      ; E120
    jsr  StopSoundWrapper           ; E122
    jsr  WaitNMI                    ; E125
@done:
    rts                             ; E128

; song from MapSong[map]; MapSongFor while riding
PlayMapSong:
    ldy  zp_map_id                  ; E129
    jsr  MapSongFor                 ; E12B
    cmp  cur_song                   ; E12E
    beq  @done                      ; E131
    jsr  PlaySongWrapper            ; E133
    jsr  WaitNMI                    ; E136
@done:
    rts                             ; E139

StartMapSong:
    ldy  zp_map_id                  ; E13A
    lda  MapSong,y                  ; E13C
    jsr  PlaySongWrapper            ; E13F
    jsr  WaitNMI                    ; E142
    rts                             ; E145

; song by map number (166)
MapSong:
    .byte $03,$00,$00,$00,$00,$00,$00,$0D,$02,$02,$0E,$12,$12,$00,$00,$14; E146
    .byte $02,$02,$0D,$0D,$0D,$0D,$10,$12,$12,$00,$00,$16,$11,$11,$11,$11; E156
    .byte $11,$11,$11,$11,$11,$11,$16,$16,$16,$00,$04,$0B,$0B,$12,$13,$13; E166
    .byte $13,$13,$1C,$1C,$17,$0A,$0F,$0F,$0A,$0A,$1A,$09,$12,$1B,$0C,$0C; E176
    .byte $13,$15,$15,$13,$15,$15,$14,$19,$19,$18,$01,$01,$0D,$15,$14,$16; E186
    .byte $0D,$01,$0D,$0A,$0F,$03,$04,$01,$13,$15,$19,$02,$0E,$02,$02,$02; E196
    .byte $0E,$14,$02,$02,$02,$02,$14,$0D,$0D,$0D,$0D,$10,$10,$10,$04,$04; E1A6
    .byte $04,$04,$04,$04,$0B,$0B,$13,$13,$13,$13,$13,$13,$13,$13,$17,$17; E1B6
    .byte $17,$17,$0F,$0F,$0F,$0C,$0A,$0A,$1A,$1A,$1A,$1A,$1A,$09,$09,$1C; E1C6
    .byte $09,$05,$0C,$0C,$0C,$0C,$0C,$0C,$13,$13,$13,$13,$13,$13,$19,$19; E1D6
    .byte $19,$19,$19,$19,$18,$03                                   ; E1E6
LeaveWorldVehicle:
    lda  zp_map_id                  ; E1EC
    bne  @skip                      ; E1EE
    lda  vehicle                    ; E1F0
    cmp  #$02                       ; E1F3
    bcs  @skip2                     ; E1F5
    lda  #$00                       ; E1F7
    sta  vehicle                    ; E1F9
@skip:
    sec                             ; E1FC
    rts                             ; E1FD

@skip2:
    clc                             ; E1FE
    rts                             ; E1FF

; JMP HasRandomBattles; blocks battles in towns
CanBattleHere:
    jmp  HasRandomBattles           ; E200

    .byte $53,$B0,$07,$B9,$0F,$E2,$F0,$02,$38,$60,$18,$60           ; E203
; non-zero = map has random battles
BattleMapTable:
    .byte $FF,$00,$01,$02,$04,$05,$00,$00,$08,$00,$00,$0A,$0C,$0C,$00,$0C; E20F
    .byte $0E,$00,$10,$10,$00,$00,$00,$14,$16,$19,$00,$00,$00,$00,$00,$00; E21F
    .byte $00,$00,$1C,$1C,$1E,$1E,$1E,$00,$00,$20,$00,$00,$00,$22,$00,$23; E22F
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$2D,$2C,$00,$00,$3C,$00,$00,$00; E23F
    .byte $00,$00,$44,$00,$00,$00,$00,$00,$50,$52,$00,$00,$00,$00,$00,$1E; E24F
    .byte $00,$00,$FF,$00,$00,$00,$00,$00,$00,$00                   ; E25F
; Continue path
LoadAnimTiles:
    ldx  zp_map_id                  ; E269
    lda  AnimTileMapTypes,x         ; E26B
    bne  @skip                      ; E26E
    rts                             ; E270

@skip:
    jsr  AnimTileBank               ; E271
    nop                             ; E274
    nop                             ; E275
    lda  zp_cur_bank                ; E276
    sta  $0149                      ; E278
    lda  #>(AnimTileData)           ; E27B  bank 01 (map 00); other maps read bank 0F here (fix 12): garbage that moves with bank 0F
    sta  $03                        ; E27D
    lda  #<(AnimTileData)           ; E27F
    sta  $02                        ; E281
    ldy  #$00                       ; E283
    jsr  FarRead_Text               ; E285
    pha                             ; E288
    iny                             ; E289
    jsr  FarRead_Text               ; E28A
    sta  $03                        ; E28D
    pla                             ; E28F
    sta  $02                        ; E290
    lda  AnimTileMapTypes,x         ; E292
    asl  a                          ; E295
    tay                             ; E296
    jsr  FarRead_Text               ; E297
    pha                             ; E29A
    iny                             ; E29B
    jsr  FarRead_Text               ; E29C
    sta  $03                        ; E29F
    pla                             ; E2A1
    sta  $02                        ; E2A2
    ldy  #$00                       ; E2A4
@loop:
    jsr  FarRead_Text               ; E2A6
    sta  $0500,y                    ; E2A9
    iny                             ; E2AC
    bne  @loop                      ; E2AD
    rts                             ; E2AF

BlockedByActorLeft:
    lda  #$01                       ; E2B0
    sta  $5D                        ; E2B2
    ldx  #$17                       ; E2B4
    ldy  #$0A                       ; E2B6
@loop:
    lda  $0300,y                    ; E2B8
    cmp  #$FF                       ; E2BB
    beq  @skip2                     ; E2BD
    lda  $0304,y                    ; E2BF
    clc                             ; E2C2
    adc  #$10                       ; E2C3
    and  #$F0                       ; E2C5
    sta  $57                        ; E2C7
    lda  $0305,y                    ; E2C9
    adc  #$00                       ; E2CC
    sta  $58                        ; E2CE
    jsr  PlayerXIs57                ; E2D0
    bcs  @skip                      ; E2D3
    lda  $0306,y                    ; E2D5
    and  #$F0                       ; E2D8
    sta  $57                        ; E2DA
    lda  $0307,y                    ; E2DC
    sta  $58                        ; E2DF
    jsr  PlayerYIs57                ; E2E1
    bcc  @skip3                     ; E2E4
@skip:
    inc  $5D                        ; E2E6
    tya                             ; E2E8
    clc                             ; E2E9
    adc  #$0A                       ; E2EA
    tay                             ; E2EC
    dex                             ; E2ED
    bne  @loop                      ; E2EE
@skip2:
    lda  #$00                       ; E2F0
    sta  $5D                        ; E2F2
    sec                             ; E2F4
    rts                             ; E2F5

@skip3:
    clc                             ; E2F6
    rts                             ; E2F7

BlockedByActorRight:
    lda  #$01                       ; E2F8
    sta  $5D                        ; E2FA
    ldx  #$17                       ; E2FC
    ldy  #$0A                       ; E2FE
@loop:
    lda  $0300,y                    ; E300
    cmp  #$FF                       ; E303
    beq  @skip2                     ; E305
    lda  $0304,y                    ; E307
    sec                             ; E30A
    sbc  #$10                       ; E30B
    and  #$F0                       ; E30D
    sta  $57                        ; E30F
    lda  $0305,y                    ; E311
    sbc  #$00                       ; E314
    sta  $58                        ; E316
    jsr  PlayerXIs57                ; E318
    bcs  @skip                      ; E31B
    lda  $0306,y                    ; E31D
    and  #$F0                       ; E320
    sta  $57                        ; E322
    lda  $0307,y                    ; E324
    sta  $58                        ; E327
    jsr  PlayerYIs57                ; E329
    bcc  @skip3                     ; E32C
@skip:
    inc  $5D                        ; E32E
    tya                             ; E330
    clc                             ; E331
    adc  #$0A                       ; E332
    tay                             ; E334
    dex                             ; E335
    bne  @loop                      ; E336
@skip2:
    lda  #$00                       ; E338
    sta  $5D                        ; E33A
    sec                             ; E33C
    rts                             ; E33D

@skip3:
    clc                             ; E33E
    rts                             ; E33F

BlockedByActorUp:
    lda  #$01                       ; E340
    sta  $5D                        ; E342
    ldx  #$17                       ; E344
    ldy  #$0A                       ; E346
@loop:
    lda  $0300,y                    ; E348
    cmp  #$FF                       ; E34B
    beq  @skip2                     ; E34D
    lda  $0304,y                    ; E34F
    and  #$F0                       ; E352
    sta  $57                        ; E354
    lda  $0305,y                    ; E356
    sta  $58                        ; E359
    jsr  PlayerXIs57                ; E35B
    bcs  @skip                      ; E35E
    lda  $0306,y                    ; E360
    clc                             ; E363
    adc  #$10                       ; E364
    and  #$F0                       ; E366
    sta  $57                        ; E368
    lda  $0307,y                    ; E36A
    adc  #$00                       ; E36D
    sta  $58                        ; E36F
    jsr  PlayerYIs57                ; E371
    bcc  @skip3                     ; E374
@skip:
    inc  $5D                        ; E376
    tya                             ; E378
    clc                             ; E379
    adc  #$0A                       ; E37A
    tay                             ; E37C
    dex                             ; E37D
    bne  @loop                      ; E37E
@skip2:
    lda  #$00                       ; E380
    sta  $5D                        ; E382
    sec                             ; E384
    rts                             ; E385

@skip3:
    clc                             ; E386
    rts                             ; E387

BlockedByActorDown:
    lda  #$01                       ; E388
    sta  $5D                        ; E38A
    ldx  #$17                       ; E38C
    ldy  #$0A                       ; E38E
@loop:
    lda  $0300,y                    ; E390
    cmp  #$FF                       ; E393
    beq  @skip2                     ; E395
    lda  $0304,y                    ; E397
    and  #$F0                       ; E39A
    sta  $57                        ; E39C
    lda  $0305,y                    ; E39E
    sta  $58                        ; E3A1
    jsr  PlayerXIs57                ; E3A3
    bcs  @skip                      ; E3A6
    lda  $0306,y                    ; E3A8
    sec                             ; E3AB
    sbc  #$10                       ; E3AC
    and  #$F0                       ; E3AE
    sta  $57                        ; E3B0
    lda  $0307,y                    ; E3B2
    sbc  #$00                       ; E3B5
    sta  $58                        ; E3B7
    jsr  PlayerYIs57                ; E3B9
    bcc  @skip3                     ; E3BC
@skip:
    inc  $5D                        ; E3BE
    tya                             ; E3C0
    clc                             ; E3C1
    adc  #$0A                       ; E3C2
    tay                             ; E3C4
    dex                             ; E3C5
    bne  @loop                      ; E3C6
@skip2:
    lda  #$00                       ; E3C8
    sta  $5D                        ; E3CA
    sec                             ; E3CC
    rts                             ; E3CD

@skip3:
    clc                             ; E3CE
    rts                             ; E3CF

; C set if the player's map y cell (0306 + camera) equals $57/$58
PlayerYIs57:
    lda  $0306                      ; E3D0
    clc                             ; E3D3
    adc  zp_cam_y_lo                ; E3D4
    php                             ; E3D6
    and  #$F0                       ; E3D7
    cmp  $57                        ; E3D9
    bne  @skip                      ; E3DB
    lda  zp_cam_y_hi                ; E3DD
    plp                             ; E3DF
    adc  #$00                       ; E3E0
    cmp  $58                        ; E3E2
    bne  @skip2                     ; E3E4
    clc                             ; E3E6
    rts                             ; E3E7

@skip:
    plp                             ; E3E8
@skip2:
    sec                             ; E3E9
    rts                             ; E3EA

; same for x (0304 + camera)
PlayerXIs57:
    lda  $0304                      ; E3EB
    clc                             ; E3EE
    adc  zp_cam_x_lo                ; E3EF
    php                             ; E3F1
    and  #$F0                       ; E3F2
    cmp  $57                        ; E3F4
    bne  @skip                      ; E3F6
    lda  zp_cam_x_hi                ; E3F8
    plp                             ; E3FA
    adc  #$00                       ; E3FB
    cmp  $58                        ; E3FD
    bne  @skip2                     ; E3FF
    clc                             ; E401
    rts                             ; E402

@skip:
    plp                             ; E403
@skip2:
    sec                             ; E404
    rts                             ; E405

MoveTwoActors:
    sta  $57                        ; E406
    tya                             ; E408
    jsr  ActorOffset                ; E409
    sta  $58                        ; E40C
    txa                             ; E40E
    jsr  ActorOffset                ; E40F
    sta  $59                        ; E412
    ldx  #$00                       ; E414
@loop:
    jsr  MoveActorsStep                    ; E416
    jsr  WaitNMI                    ; E419
    inx                             ; E41C
    cpx  #$10                       ; E41D
    bne  @loop                      ; E41F
    rts                             ; E421

MoveActorsStep:
    jsr  StartActorAnim             ; E422
    lda  $57                        ; E425
    and  #$01                       ; E427
    beq  @skip                      ; E429
    lda  $59                        ; E42B
    clc                             ; E42D
    adc  #$04                       ; E42E
    tay                             ; E430
    lda  $0300,y                    ; E431
    clc                             ; E434
    adc  #$01                       ; E435
    sta  $0300,y                    ; E437
@skip:
    jsr  StartActorAnim             ; E43A
    lda  $57                        ; E43D
    and  #$02                       ; E43F
    beq  @skip2                     ; E441
    lda  $59                        ; E443
    clc                             ; E445
    adc  #$04                       ; E446
    tay                             ; E448
    lda  $0300,y                    ; E449
    sec                             ; E44C
    sbc  #$01                       ; E44D
    sta  $0300,y                    ; E44F
@skip2:
    jsr  StartActorAnim             ; E452
    lda  $57                        ; E455
    and  #$04                       ; E457
    beq  @skip3                     ; E459
    lda  $59                        ; E45B
    clc                             ; E45D
    adc  #$06                       ; E45E
    tay                             ; E460
    lda  $0300,y                    ; E461
    clc                             ; E464
    adc  #$01                       ; E465
    sta  $0300,y                    ; E467
@skip3:
    jsr  StartActorAnim             ; E46A
    lda  $57                        ; E46D
    and  #$08                       ; E46F
    beq  @skip4                     ; E471
    lda  $59                        ; E473
    clc                             ; E475
    adc  #$06                       ; E476
    tay                             ; E478
    lda  $0300,y                    ; E479
    sec                             ; E47C
    sbc  #$01                       ; E47D
    sta  $0300,y                    ; E47F
@skip4:
    jsr  StartActorAnim             ; E482
    lda  $57                        ; E485
    and  #$10                       ; E487
    beq  @skip5                     ; E489
    lda  $58                        ; E48B
    clc                             ; E48D
    adc  #$04                       ; E48E
    tay                             ; E490
    lda  $0300,y                    ; E491
    clc                             ; E494
    adc  #$01                       ; E495
    sta  $0300,y                    ; E497
@skip5:
    jsr  StartActorAnim             ; E49A
    lda  $57                        ; E49D
    and  #$20                       ; E49F
    beq  @skip6                     ; E4A1
    lda  $58                        ; E4A3
    clc                             ; E4A5
    adc  #$04                       ; E4A6
    tay                             ; E4A8
    lda  $0300,y                    ; E4A9
    sec                             ; E4AC
    sbc  #$01                       ; E4AD
    sta  $0300,y                    ; E4AF
@skip6:
    jsr  StartActorAnim             ; E4B2
    lda  $57                        ; E4B5
    and  #$40                       ; E4B7
    beq  @skip7                     ; E4B9
    lda  $58                        ; E4BB
    clc                             ; E4BD
    adc  #$06                       ; E4BE
    tay                             ; E4C0
    lda  $0300,y                    ; E4C1
    clc                             ; E4C4
    adc  #$01                       ; E4C5
    sta  $0300,y                    ; E4C7
@skip7:
    jsr  StartActorAnim             ; E4CA
    lda  $57                        ; E4CD
    and  #$80                       ; E4CF
    beq  @done                      ; E4D1
    lda  $58                        ; E4D3
    clc                             ; E4D5
    adc  #$06                       ; E4D6
    tay                             ; E4D8
    lda  $0300,y                    ; E4D9
    sec                             ; E4DC
    sbc  #$01                       ; E4DD
    sta  $0300,y                    ; E4DF
@done:
    rts                             ; E4E2

; dead code: nothing jumps or calls here (same bytes as 02:8ACC)
Dead_E4E3:
    lda  $5B                        ; E4E3
    beq  @done2                     ; E4E5
    lda  $5B                        ; E4E7
    sta  zp_joy                     ; E4E9
    lda  #$00                       ; E4EB
    sta  $5B                        ; E4ED
@done2:
    rts                             ; E4EF

; dead code: nothing jumps or calls here (same bytes as 02:8AD9)
Dead_E4F0:
    lda  $060B                      ; E4F0
    beq  @skip11                    ; E4F3
    and  #$08                       ; E4F5
    beq  @skip8                     ; E4F7
    lda  zp_joy                     ; E4F9
    and  #$08                       ; E4FB
    beq  @skip8                     ; E4FD
    lda  #$04                       ; E4FF
    sta  zp_joy                     ; E501
    jmp  @skip11                    ; E503

@skip8:
    lda  $060B                      ; E506
    and  #$04                       ; E509
    beq  @skip9                     ; E50B
    lda  zp_joy                     ; E50D
    and  #$04                       ; E50F
    beq  @skip9                     ; E511
    lda  #$08                       ; E513
    sta  zp_joy                     ; E515
    jmp  @skip11                    ; E517

@skip9:
    lda  $060B                      ; E51A
    and  #$02                       ; E51D
    beq  @skip10                    ; E51F
    lda  zp_joy                     ; E521
    and  #$02                       ; E523
    beq  @skip10                    ; E525
    lda  #$01                       ; E527
    sta  zp_joy                     ; E529
    jmp  @skip11                    ; E52B

@skip10:
    lda  $060B                      ; E52E
    and  #$01                       ; E531
    beq  @skip11                    ; E533
    lda  zp_joy                     ; E535
    and  #$01                       ; E537
    beq  @skip11                    ; E539
    lda  #$02                       ; E53B
    sta  zp_joy                     ; E53D
@skip11:
    lda  #$00                       ; E53F
    sta  $060B                      ; E541
    rts                             ; E544

; bank 0 RNG (seed $B5:$BA); random encounter countdown 602C
Rand0:
    txa                             ; E545
    pha                             ; E546
    lda  zp_math_a_lo               ; E547
    pha                             ; E549
    lda  zp_math_a_hi               ; E54A
    pha                             ; E54C
    lda  zp_rng_lo                  ; E54D
    sta  zp_math_a_lo               ; E54F
    lda  zp_rng_hi                  ; E551
    sta  zp_math_a_hi               ; E553
    lda  #$83                       ; E555
    sta  zp_math_b_lo               ; E557
    lda  #$03                       ; E559
    sta  zp_math_b_hi               ; E55B
    jsr  Mul16Signed                    ; E55D
    lda  #$7F                       ; E560
    and  zp_math_a_hi               ; E562
    sta  zp_math_a_hi               ; E564
    sta  zp_rng_hi                  ; E566
    lda  zp_math_a_lo               ; E568
    sta  zp_rng_lo                  ; E56A
    pla                             ; E56C
    sta  zp_math_b_hi               ; E56D
    pla                             ; E56F
    sta  zp_math_b_lo               ; E570
    jsr  Mul16Signed                    ; E572
    asl  zp_math_a_hi               ; E575
    rol  zp_prod_2                  ; E577
    rol  zp_prod_3                  ; E579
    lda  zp_prod_2                  ; E57B
    sta  zp_math_a_lo               ; E57D
    lda  zp_prod_3                  ; E57F
    sta  zp_math_a_hi               ; E581
    pla                             ; E583
    tax                             ; E584
    rts                             ; E585

MulClearProduct:
    lda  #$00                       ; E586
    ldx  #$04                       ; E588
@loop:
    sta  zp_rng_hi,x                ; E58A
    dex                             ; E58C
    bne  @loop                      ; E58D
    rts                             ; E58F

Mul16Signed:
    jsr  MulClearProduct                    ; E590
    jsr  MulSigns                    ; E593
    pha                             ; E596
    ldx  #$10                       ; E597
    clc                             ; E599
@loop:
    ror  zp_math_a_hi               ; E59A
    ror  zp_math_a_lo               ; E59C
    bcc  @skip                      ; E59E
    clc                             ; E5A0
    lda  zp_prod_2                  ; E5A1
    adc  zp_math_b_lo               ; E5A3
    sta  zp_prod_2                  ; E5A5
    lda  zp_prod_3                  ; E5A7
    adc  zp_math_b_hi               ; E5A9
    sta  zp_prod_3                  ; E5AB
@skip:
    ror  zp_prod_3                  ; E5AD
    ror  zp_prod_2                  ; E5AF
    ror  zp_prod_1                  ; E5B1
    ror  zp_prod_0                  ; E5B3
    dex                             ; E5B5
    bne  @loop                      ; E5B6
    lda  zp_prod_0                  ; E5B8
    sta  zp_math_a_lo               ; E5BA
    lda  zp_prod_1                  ; E5BC
    sta  zp_math_a_hi               ; E5BE
    pla                             ; E5C0
    beq  @done                      ; E5C1
    jmp  NegB0                    ; E5C3

@done:
    rts                             ; E5C6

MulSigns:
    lda  #$00                       ; E5C7
    sta  zp_prod_0                  ; E5C9
    lda  zp_math_a_hi               ; E5CB
    bpl  @skip                      ; E5CD
    jsr  NegB0                    ; E5CF
    lda  #$FF                       ; E5D2
    sta  zp_prod_0                  ; E5D4
@skip:
    lda  zp_math_b_hi               ; E5D6
    bpl  @skip2                     ; E5D8
    jsr  NegB2                    ; E5DA
    lda  #$FF                       ; E5DD
    sec                             ; E5DF
    sbc  zp_prod_0                  ; E5E0
    sta  zp_prod_0                  ; E5E2
@skip2:
    lda  zp_prod_0                  ; E5E4
    rts                             ; E5E6

NegB0:
    sec                             ; E5E7
    lda  #$00                       ; E5E8
    sbc  zp_math_a_lo               ; E5EA
    sta  zp_math_a_lo               ; E5EC
    lda  #$00                       ; E5EE
    sbc  zp_math_a_hi               ; E5F0
    sta  zp_math_a_hi               ; E5F2
    rts                             ; E5F4

NegB2:
    sec                             ; E5F5
    lda  #$00                       ; E5F6
    sbc  zp_math_b_lo               ; E5F8
    sta  zp_math_b_lo               ; E5FA
    lda  #$00                       ; E5FC
    sbc  zp_math_b_hi               ; E5FE
    sta  zp_math_b_hi               ; E600
    rts                             ; E602

; tiles 0-3
AnimateTiles:
    lda  $D4                        ; E603
    bne  @skip                      ; E605
    rts                             ; E607

@skip:
    ldx  zp_map_id                  ; E608
    lda  AnimTileMapTypes,x         ; E60A
    bne  @skip2                     ; E60D
    rts                             ; E60F

@skip2:
    inc  $BC                        ; E610
    lda  $BC                        ; E612
    cmp  #$1E                       ; E614
    bcs  @skip3                     ; E616
    rts                             ; E618

@skip3:
    lda  #$00                       ; E619
    sta  $BC                        ; E61B
    inc  $BD                        ; E61D
    lda  $BD                        ; E61F
    cmp  #$08                       ; E621
    bcc  @skip4                     ; E623
    lda  #$00                       ; E625
    sta  $BD                        ; E627
@skip4:
    lda  AnimTileMapTypes,x         ; E629
    asl  a                          ; E62C
    tay                             ; E62D
    lda  AnimateTilesTable,y                    ; E62E
    sta  $0E                        ; E631
    lda  AnimateTilesTable+1,y                    ; E633
    sta  $0F                        ; E636
    lda  #$00                       ; E638
    sta  PPUADDR                    ; E63A
    sta  PPUADDR                    ; E63D
    lda  $BD                        ; E640
    asl  a                          ; E642
    asl  a                          ; E643
    adc  #$03                       ; E644
    tay                             ; E646
    lda  ($0E),y                    ; E647
    pha                             ; E649
    dey                             ; E64A
    lda  ($0E),y                    ; E64B
    pha                             ; E64D
    dey                             ; E64E
    lda  ($0E),y                    ; E64F
    pha                             ; E651
    dey                             ; E652
    lda  ($0E),y                    ; E653
    jsr  UploadAnimTile             ; E655
    pla                             ; E658
    jsr  UploadAnimTile             ; E659
    pla                             ; E65C
    jsr  UploadAnimTile             ; E65D
    pla                             ; E660
    jsr  UploadAnimTile             ; E661
    rts                             ; E664

; A = tile 1-4: 16 bytes from 0500 + 16*(A-1) to PPUDATA
UploadAnimTile:
    sec                             ; E665
    sbc  #$01                       ; E666
    asl  a                          ; E668
    asl  a                          ; E669
    asl  a                          ; E66A
    asl  a                          ; E66B
    tay                             ; E66C
    ldx  #$10                       ; E66D
@loop:
    lda  $0500,y                    ; E66F
    sta  PPUDATA                    ; E672
    iny                             ; E675
    dex                             ; E676
    bne  @loop                      ; E677
    rts                             ; E679

; by animated-tile type (AnimTileMapTypes; entry 0 unused = type 1): 8 steps of 4 tile slots
AnimateTilesTable:
    .word AnimateTilesSteps_1, AnimateTilesSteps_1, AnimateTilesSteps_2, AnimateTilesSteps_3                            ; E67A
    .word AnimateTilesSteps_4, AnimateTilesSteps_5, AnimateTilesSteps_6                                   ; E682
; animated-tile type 1: 8 steps (30 frames each) x 4 bytes = which 16-byte tile of the 0500 buffer goes to tiles 3,2,1,0 (read from byte 3 down)
AnimateTilesSteps_1:
    .byte $01,$02,$03,$04                                       ; E688 step 0
    .byte $05,$06,$07,$08                                       ; E68C step 1
    .byte $09,$0A,$0B,$0C                                       ; E690 step 2
    .byte $0D,$0E,$0F,$10                                       ; E694 step 3
    .byte $04,$03,$02,$01                                       ; E698 step 4
    .byte $08,$07,$06,$05                                       ; E69C step 5
    .byte $0C,$0B,$0A,$09                                       ; E6A0 step 6
    .byte $10,$0F,$0E,$0D                                       ; E6A4 step 7
; animated-tile type 2: 8 steps (30 frames each) x 4 bytes = which 16-byte tile of the 0500 buffer goes to tiles 3,2,1,0 (read from byte 3 down)
AnimateTilesSteps_2:
    .byte $01,$02,$03,$04                                       ; E6A8 step 0
    .byte $05,$06,$07,$08                                       ; E6AC step 1
    .byte $09,$0A,$0B,$0C                                       ; E6B0 step 2
    .byte $0D,$0E,$0F,$10                                       ; E6B4 step 3
    .byte $04,$03,$02,$01                                       ; E6B8 step 4
    .byte $08,$07,$06,$05                                       ; E6BC step 5
    .byte $0C,$0B,$0A,$09                                       ; E6C0 step 6
    .byte $10,$0F,$0E,$0D                                       ; E6C4 step 7
; animated-tile type 3: 8 steps (30 frames each) x 4 bytes = which 16-byte tile of the 0500 buffer goes to tiles 3,2,1,0 (read from byte 3 down)
AnimateTilesSteps_3:
    .byte $01,$02,$03,$04                                       ; E6C8 step 0
    .byte $05,$06,$07,$08                                       ; E6CC step 1
    .byte $09,$0A,$0B,$0C                                       ; E6D0 step 2
    .byte $0D,$0E,$0F,$10                                       ; E6D4 step 3
    .byte $02,$01,$04,$03                                       ; E6D8 step 4
    .byte $06,$05,$08,$07                                       ; E6DC step 5
    .byte $0A,$09,$0C,$0B                                       ; E6E0 step 6
    .byte $0E,$0D,$10,$0F                                       ; E6E4 step 7
; animated-tile type 4: 8 steps (30 frames each) x 4 bytes = which 16-byte tile of the 0500 buffer goes to tiles 3,2,1,0 (read from byte 3 down)
AnimateTilesSteps_4:
    .byte $01,$02,$03,$04                                       ; E6E8 step 0
    .byte $05,$06,$07,$08                                       ; E6EC step 1
    .byte $09,$0A,$0B,$0C                                       ; E6F0 step 2
    .byte $0D,$0E,$0F,$10                                       ; E6F4 step 3
    .byte $04,$03,$02,$01                                       ; E6F8 step 4
    .byte $08,$07,$06,$05                                       ; E6FC step 5
    .byte $0C,$0B,$0A,$09                                       ; E700 step 6
    .byte $10,$0F,$0E,$0D                                       ; E704 step 7
; animated-tile type 5: 8 steps (30 frames each) x 4 bytes = which 16-byte tile of the 0500 buffer goes to tiles 3,2,1,0 (read from byte 3 down)
AnimateTilesSteps_5:
    .byte $01,$02,$03,$04                                       ; E708 step 0
    .byte $05,$06,$07,$08                                       ; E70C step 1
    .byte $09,$0A,$0B,$0C                                       ; E710 step 2
    .byte $0D,$0E,$0F,$10                                       ; E714 step 3
    .byte $03,$04,$01,$02                                       ; E718 step 4
    .byte $07,$08,$05,$06                                       ; E71C step 5
    .byte $0B,$0C,$09,$0A                                       ; E720 step 6
    .byte $0F,$10,$0D,$0E                                       ; E724 step 7
; animated-tile type 6: 8 steps (30 frames each) x 4 bytes = which 16-byte tile of the 0500 buffer goes to tiles 3,2,1,0 (read from byte 3 down)
AnimateTilesSteps_6:
    .byte $01,$02,$03,$04                                       ; E728 step 0
    .byte $05,$06,$07,$08                                       ; E72C step 1
    .byte $09,$0A,$0B,$0C                                       ; E730 step 2
    .byte $0D,$0E,$0F,$10                                       ; E734 step 3
    .byte $0D,$0E,$0F,$10                                       ; E738 step 4
    .byte $09,$0A,$0B,$0C                                       ; E73C step 5
    .byte $05,$06,$07,$08                                       ; E740 step 6
    .byte $01,$02,$03,$04                                       ; E744 step 7
; animated-tile type by map
AnimTileMapTypes:
    .byte $06,$00,$01,$00,$00,$00,$00,$00,$00,$00,$00,$02,$02,$00,$00,$00; E748
    .byte $00,$00,$00,$00,$00,$00,$00,$02,$00,$00,$00,$00,$00,$00,$00,$00; E758
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$02; E768
    .byte $00,$00,$00,$03,$04,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00; E778
    .byte $00,$00,$00,$00,$00,$00,$05,$00,$00,$00,$00,$00,$00,$00,$00,$00; E788
    .byte $00,$00,$00,$00,$00,$06,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00; E798
    .res 74, $00                                                    ; E7A8
; dead code: nothing jumps or calls here (same bytes as 02:E2C1)
Dead_E7F2:
    lda  $0304                      ; E7F2
    clc                             ; E7F5
    adc  zp_cam_x_lo                ; E7F6
    sta  $06                        ; E7F8
    lda  $0305                      ; E7FA
    adc  zp_cam_x_hi                ; E7FD
    asl  $06                        ; E7FF
    rol  a                          ; E801
    asl  $06                        ; E802
    rol  a                          ; E804
    asl  $06                        ; E805
    rol  a                          ; E807
    asl  $06                        ; E808
    rol  a                          ; E80A
    sta  $F0                        ; E80B
    lda  $0306                      ; E80D
    clc                             ; E810
    adc  zp_cam_y_lo                ; E811
    sta  $06                        ; E813
    lda  $0307                      ; E815
    adc  zp_cam_y_hi                ; E818
    asl  $06                        ; E81A
    rol  a                          ; E81C
    asl  $06                        ; E81D
    rol  a                          ; E81F
    asl  $06                        ; E820
    rol  a                          ; E822
    asl  $06                        ; E823
    rol  a                          ; E825
    sta  $F1                        ; E826
    lda  #$00                       ; E828
    sta  $06                        ; E82A
    lda  zp_map_id                  ; E82C
@loop:
    cmp  #$0A                       ; E82E
    bcc  @skip                      ; E830
    sbc  #$0A                       ; E832
    inc  $06                        ; E834
    bne  @loop                      ; E836
@skip:
    asl  $06                        ; E838
    asl  $06                        ; E83A
    asl  $06                        ; E83C
    asl  $06                        ; E83E
    adc  $06                        ; E840
    sta  $F2                        ; E842
    lda  $5D                        ; E844
    sta  $F3                        ; E846
    rts                             ; E848

; dead code: nothing jumps or calls here (same bytes as 02:E318)
Dead_E849:
    ldx  #$00                       ; E849
    sta  $06                        ; E84B
    lsr  a                          ; E84D
    lsr  a                          ; E84E
    lsr  a                          ; E84F
    beq  @skip2                     ; E850
    tay                             ; E852
    lda  #$FF                       ; E853
@loop2:
    sta  story_flags,x              ; E855
    inx                             ; E858
    dey                             ; E859
    bne  @loop2                     ; E85A
@skip2:
    lda  $06                        ; E85C
    and  #$07                       ; E85E
    tay                             ; E860
    lda  LowBitMasks,y                    ; E861
    sta  story_flags,x              ; E864
    rts                             ; E867

; (1 << n) - 1 for n = 0-7: the low-bits mask for the last partial byte of a run of story flags; read only by Dead_E849
LowBitMasks:
    .byte $00,$01,$03,$07,$0F,$1F,$3F,$7F                           ; E868
AnimTileMapTypes_Tail:
    jsr  WaitNMI                    ; E870
    jsr  InstallBankReaders         ; E873
    jsr  InstallBankSwitch          ; E876
    lda  #$00                       ; E879
    sta  zp_cur_bank                ; E87B
    lda  #$FF                       ; E87D
    sta  $83                        ; E87F
    jsr  MapChrNibbles                    ; E881
    jsr  WaitVblankPoll             ; E884
    jsr  LoadMapHeader              ; E887
    jsr  SaveMapBanks               ; E88A
    lda  $50                        ; E88D
    and  #$3F                       ; E88F
    sta  $50                        ; E891
    lda  $51                        ; E893
    and  #$3F                       ; E895
    sta  $51                        ; E897
    jsr  ReadMapHeader              ; E899
    lda  $50                        ; E89C
    pha                             ; E89E
    lda  $86                        ; E89F
    pha                             ; E8A1
    lda  $51                        ; E8A2
    pha                             ; E8A4
    lda  $87                        ; E8A5
    pha                             ; E8A7
    jsr  LoadSaveInfo               ; E8A8
    pla                             ; E8AB
    sta  $87                        ; E8AC
    pla                             ; E8AE
    sta  $51                        ; E8AF
    pla                             ; E8B1
    sta  $86                        ; E8B2
    pla                             ; E8B4
    sta  $50                        ; E8B5
    jsr  CameraFromScreen           ; E8B7
    jsr  WaitNMI                    ; E8BA
    jsr  $6800                      ; E8BD
    jsr  WaitNMI                    ; E8C0
    jsr  LoadAnimTiles              ; E8C3
    jsr  StartMapSong                    ; E8C6
    jsr  FadeIn                     ; E8C9
    ldx  #$FF                       ; E8CC
    txs                             ; E8CE
    jmp  FieldLoop                  ; E8CF

; real entry point
Reset:
    sei                             ; E8D2
    cld                             ; E8D3
    lda  #$00                       ; E8D4
    sta  PPUCTRL                    ; E8D6
    sta  PPUMASK                    ; E8D9
    sta  APUSTATUS                  ; E8DC
    sta  $4010                      ; E8DF
    ldx  #$FF                       ; E8E2
    txs                             ; E8E4
    jsr  ClearRAM                   ; E8E5
    jsr  InstallBankReaders         ; E8E8
    jsr  InstallBankSwitch          ; E8EB
    jsr  InitSysVars                ; E8EE
    jsr  WaitVblankPoll             ; E8F1
    jsr  WaitVblankPoll             ; E8F4
    jsr  WaitVblankPoll             ; E8F7
    jsr  WaitVblankPoll             ; E8FA
    jsr  ClearVRAM                  ; E8FD
    jsr  HideSprites                ; E900
    jsr  BlackPalette               ; E903
    jsr  ClearActorList                    ; E906
    lda  #$FF                       ; E909
    sta  $83                        ; E90B
    jsr  Far_Sub9CFD                ; E90D
    jsr  WaitVblankPoll             ; E910
    lda  #$88                       ; E913
    sta  zp_ppuctrl                 ; E915
    sta  $1C                        ; E917
    sta  PPUCTRL                    ; E919
    lda  #$06                       ; E91C
    sta  PPUMASK                    ; E91E
    sta  zp_ppumask                 ; E921
    lda  #$00                       ; E923
    sta  zp_scroll_x                ; E925
    sta  $1D                        ; E927
    sta  PPUSCROLL                  ; E929
    lda  #$00                       ; E92C
    sta  zp_scroll_y                ; E92E
    sta  $1E                        ; E930
    sta  PPUSCROLL                  ; E932
    ldx  #$14                       ; E935
    jsr  WaitXFrames                ; E937
    jsr  CallTitle                  ; E93A
    lda  $EA                        ; E93D
    beq  NewGame                    ; E93F
    jmp  ContinueGame               ; E941

NewGame:
    jsr  WaitNMI                    ; E944
    jsr  InstallBankReaders         ; E947
    jsr  InstallBankSwitch          ; E94A
    jsr  NewGameParty               ; E94D
    lda  #$01                       ; E950
    sta  party_count                ; E952
    lda  #$0A                       ; E955
    sta  items                      ; E957
    lda  #$05                       ; E95A
    sta  items+9                    ; E95C
    lda  #$05                       ; E95F
    sta  items+7                    ; E961
    lda  #$00                       ; E964
    sta  gil                        ; E966
    lda  #$00                       ; E969
    sta  gil+1                      ; E96B
    lda  #$00                       ; E96E
    sta  gil+2                      ; E970
    lda  #$10                       ; E973
    sta  $50                        ; E975
    sta  $51                        ; E977
    lda  #$01                       ; E979
    sta  zp_map_id                  ; E97B
    jsr  MapChrNibbles                    ; E97D
    jsr  LoadMapHeader              ; E980
    jsr  SaveMapBanks               ; E983
    lda  $50                        ; E986
    and  #$3F                       ; E988
    sta  $50                        ; E98A
    lda  $51                        ; E98C
    and  #$3F                       ; E98E
    sta  $51                        ; E990
    jsr  ReadMapHeader              ; E992
    jsr  CameraFromScreen           ; E995
    jsr  $6800                      ; E998
    jsr  WaitNMI                    ; E99B
    jsr  LoadMapActors                    ; E99E
    lda  #$00                       ; E9A1
    jsr  ActorToScreen              ; E9A3
    jsr  WaitNMI                    ; E9A6
    jsr  Far_MapArrival                    ; E9A9
    jsr  StartMapSong                    ; E9AC
    jsr  FadeIn                     ; E9AF
    jsr  Far_ShowMapBanner                    ; E9B2
FieldLoop:
    jsr  WaitNMI                    ; E9B5
    jsr  FieldWalk                  ; E9B8
    bcs  @skip                      ; E9BB
    jsr  FieldButtons               ; E9BD
    bcs  @skip                      ; E9C0
    jmp  @skip2                     ; E9C2

@skip:
    jsr  MapHandler                 ; E9C5
    jsr  MapObjects                 ; E9C8
    jsr  EncounterStep              ; E9CB
@skip2:
    jmp  FieldLoop                  ; E9CE

; after FieldWalk: Start -> FieldMenu; A -> $55 = FF; carry = A or Start
FieldButtons:
    lda  zp_joy                     ; E9D1
    lsr  a                          ; E9D3
    bcc  @skip                      ; E9D4
    jsr  FieldMenuButton                    ; E9D6
    jmp  @skip5                     ; E9D9

@skip:
    lsr  a                          ; E9DC
    bcc  @skip2                     ; E9DD
    jsr  NoOpEA33                    ; E9DF
    jmp  @skip5                     ; E9E2

@skip2:
    lsr  a                          ; E9E5
    bcc  @skip3                     ; E9E6
    jsr  NoOpEA35                    ; E9E8
    jmp  @skip5                     ; E9EB

@skip3:
    lsr  a                          ; E9EE
    bcc  @skip4                     ; E9EF
    jsr  NoOpEA34                    ; E9F1
    lda  #$FF                       ; E9F4
    sta  $55                        ; E9F6
    jmp  @skip5                     ; E9F8

@skip4:
    lda  #$00                       ; E9FB
    sta  $55                        ; E9FD
    clc                             ; E9FF
    rts                             ; EA00

@skip5:
    sec                             ; EA01
    rts                             ; EA02

WalkByJoypad:
    lda  zp_joy                     ; EA03
    lsr  a                          ; EA05
    bcc  @skip                      ; EA06
    jsr  TryStepRight                    ; EA08
    jmp  @skip5                     ; EA0B

@skip:
    lsr  a                          ; EA0E
    bcc  @skip2                     ; EA0F
    jsr  TryStepLeft                    ; EA11
    jmp  @skip5                     ; EA14

@skip2:
    lsr  a                          ; EA17
    bcc  @skip3                     ; EA18
    jsr  TryStepDown                    ; EA1A
    jmp  @skip5                     ; EA1D

@skip3:
    lsr  a                          ; EA20
    bcc  @skip4                     ; EA21
    jsr  TryStepUp                    ; EA23
    jmp  @skip5                     ; EA26

@skip4:
    sta  zp_joy                     ; EA29
    clc                             ; EA2B
    rts                             ; EA2C

@skip5:
    sec                             ; EA2D
    rts                             ; EA2E

FieldMenuButton:
    jsr  FieldMenu                  ; EA2F
    rts                             ; EA32

NoOpEA33:
    rts                             ; EA33

NoOpEA34:
    rts                             ; EA34

NoOpEA35:
    rts                             ; EA35

; 2E=FF until NMI clears it
WaitNMI:
    lda  #$FF                       ; EA36
    sta  zp_nmi_wait                ; EA38
@loop:
    lda  zp_nmi_wait                ; EA3A
    bne  @loop                      ; EA3C
    rts                             ; EA3E

FadeIn:
    lda  #$FF                       ; EA3F
    sta  $D4                        ; EA41
    jsr  WaitNMI                    ; EA43
    lda  $1D                        ; EA46
    sta  zp_scroll_x                ; EA48
    lda  $1E                        ; EA4A
    sta  zp_scroll_y                ; EA4C
    lda  $1C                        ; EA4E
    sta  zp_ppuctrl                 ; EA50
    jsr  FadeInMapCheck                    ; EA52
    nop                             ; EA55
    lda  #$00                       ; EA56
    sta  $83                        ; EA58
    jsr  WaitNMI                    ; EA5A
    jsr  FadeInSteps                ; EA5D
    jsr  WaitNMI                    ; EA60
    rts                             ; EA63

FadeInSteps:
    lda  #$00                       ; EA64
    jsr  QueuePaletteLevel          ; EA66
    ldx  #$05                       ; EA69
    jsr  WaitXFrames                ; EA6B
    lda  #$01                       ; EA6E
    jsr  QueuePaletteLevel          ; EA70
    ldx  #$03                       ; EA73
    jsr  WaitXFrames                ; EA75
    lda  #$02                       ; EA78
    jsr  QueuePaletteLevel          ; EA7A
    ldx  #$02                       ; EA7D
    jsr  WaitXFrames                ; EA7F
    lda  #$03                       ; EA82
    jsr  QueuePaletteLevel          ; EA84
    jsr  FadeInFixColors                    ; EA87
    rts                             ; EA8A

FadeInFixColors:
    ldx  #$10                       ; EA8B
    lda  vram_queue,x               ; EA8D
    inx                             ; EA90
    cmp  vram_queue,x               ; EA91
    bne  @skip                      ; EA94
    pha                             ; EA96
    lda  #$30                       ; EA97
    sta  vram_queue,x               ; EA99
    pla                             ; EA9C
@skip:
    inx                             ; EA9D
    cmp  vram_queue,x               ; EA9E
    bne  @skip2                     ; EAA1
    pha                             ; EAA3
    lda  #$27                       ; EAA4
    sta  vram_queue,x               ; EAA6
    pla                             ; EAA9
@skip2:
    inx                             ; EAAA
    cmp  vram_queue,x               ; EAAB
    bne  @done                      ; EAAE
    lda  #$11                       ; EAB0
    sta  vram_queue,x               ; EAB2
@done:
    rts                             ; EAB5

MapChrNibbles:
    lda  $50                        ; EAB6
    lsr  a                          ; EAB8
    lsr  a                          ; EAB9
    lsr  a                          ; EABA
    lsr  a                          ; EABB
    sta  $80                        ; EABC
    lda  $51                        ; EABE
    lsr  a                          ; EAC0
    lsr  a                          ; EAC1
    lsr  a                          ; EAC2
    lsr  a                          ; EAC3
    sta  $81                        ; EAC4
    rts                             ; EAC6

; $86/$87 = $50/$51 (saved in the info bytes)
SaveMapBanks:
    lda  $50                        ; EAC7
    sta  $86                        ; EAC9
    lda  $51                        ; EACB
    sta  $87                        ; EACD
    rts                             ; EACF

FadeOutSteps:
    lda  #$04                       ; EAD0
    jsr  QueuePaletteLevel          ; EAD2
    ldx  #$05                       ; EAD5
    jsr  WaitXFrames                ; EAD7
    lda  #$05                       ; EADA
    jsr  QueuePaletteLevel          ; EADC
    ldx  #$03                       ; EADF
    jsr  WaitXFrames                ; EAE1
    lda  #$06                       ; EAE4
    jsr  QueuePaletteLevel          ; EAE6
    ldx  #$01                       ; EAE9
    jsr  WaitXFrames                ; EAEB
    jsr  WaitNMI                    ; EAEE
    jsr  QueuePaletteFill                    ; EAF1
    jsr  WaitNMI                    ; EAF4
    rts                             ; EAF7

QueuePaletteLevel:
    sta  $06                        ; EAF8
    ldx  #$01                       ; EAFA
    lda  #$20                       ; EAFC
    sta  vram_queue,x               ; EAFE
    lda  #$3F                       ; EB01
    inx                             ; EB03
    sta  vram_queue,x               ; EB04
    lda  #$00                       ; EB07
    inx                             ; EB09
    sta  vram_queue,x               ; EB0A
    jsr  QueueMapPalette                    ; EB0D
    lda  #$01                       ; EB10
    sta  vram_queue                 ; EB12
    lda  #$FF                       ; EB15
    sta  zp_vram_queue_on           ; EB17
    rts                             ; EB19

QueueMapPalette:
    ldy  #$00                       ; EB1A
    lda  $0775                      ; EB1C
    cmp  #$02                       ; EB1F
    bcc  @skip                      ; EB21
    lda  zp_map_screen              ; EB23
    asl  a                          ; EB25
    tay                             ; EB26
@skip:
    lda  $07D2,y                    ; EB27
    sta  $02                        ; EB2A
    iny                             ; EB2C
    lda  $07D2,y                    ; EB2D
    sta  $03                        ; EB30
    ldy  #$00                       ; EB32
@loop:
    jsr  FarRead_02                 ; EB34
    sta  $08                        ; EB37
    tya                             ; EB39
    pha                             ; EB3A
    jsr  FadeColor                  ; EB3B
    inx                             ; EB3E
    sta  vram_queue,x               ; EB3F
    pla                             ; EB42
    tay                             ; EB43
    iny                             ; EB44
    cpy  #$10                       ; EB45
    bne  @loop                      ; EB47
    ldy  #$00                       ; EB49
    lda  $07D0,y                    ; EB4B
    sta  $02                        ; EB4E
    iny                             ; EB50
    lda  $07D0,y                    ; EB51
    sta  $03                        ; EB54
    ldy  #$00                       ; EB56
@loop2:
    jsr  FarRead_02                 ; EB58
    sta  $08                        ; EB5B
    tya                             ; EB5D
    pha                             ; EB5E
    jsr  FadeColor                  ; EB5F
    inx                             ; EB62
    sta  vram_queue,x               ; EB63
    pla                             ; EB66
    tay                             ; EB67
    iny                             ; EB68
    cpy  #$10                       ; EB69
    bne  @loop2                     ; EB6B
    rts                             ; EB6D

FadeColor:
    lda  $08                        ; EB6E
    and  #$0F                       ; EB70
    sta  $07                        ; EB72
    lda  $08                        ; EB74
    lsr  a                          ; EB76
    lsr  a                          ; EB77
    lsr  a                          ; EB78
    lsr  a                          ; EB79
    cmp  #$00                       ; EB7A
    beq  @skip                      ; EB7C
    sec                             ; EB7E
    sbc  #$01                       ; EB7F
    asl  a                          ; EB81
    asl  a                          ; EB82
    asl  a                          ; EB83
    clc                             ; EB84
    adc  $06                        ; EB85
    tay                             ; EB87
    lda  FadeColorData,y                    ; EB88
@skip:
    asl  a                          ; EB8B
    asl  a                          ; EB8C
    asl  a                          ; EB8D
    asl  a                          ; EB8E
    ora  $07                        ; EB8F
    rts                             ; EB91

; fade: row = level-1 (levels 1-3), column = $06 (0-7): brightness steps (x 16) taken off the color (FadeColor)
FadeColorData:
    .byte $00,$01,$01,$01,$00,$00,$00,$00                       ; EB92 level 0
    .byte $00,$01,$02,$02,$01,$00,$00,$00                       ; EB9A level 1
    .byte $00,$01,$02,$03,$02,$01,$00,$00                       ; EBA2 level 2
LoadMapActors:
    ldx  #$00                       ; EBAA
    lda  $077A,x                    ; EBAC
    sta  $02                        ; EBAF
    inx                             ; EBB1
    lda  $077A,x                    ; EBB2
    sta  $03                        ; EBB5
    ldx  #$00                       ; EBB7
@loop:
    ldy  #$00                       ; EBB9
    jsr  FarRead_02                 ; EBBB
    cmp  #$FF                       ; EBBE
    beq  @skip4                     ; EBC0
@loop2:
    jsr  FarRead_02                 ; EBC2
    cpy  #$04                       ; EBC5
    bne  @skip                      ; EBC7
    and  #$F0                       ; EBC9
    jmp  @skip3                     ; EBCB

@skip:
    cpy  #$06                       ; EBCE
    bne  @skip2                     ; EBD0
    and  #$F0                       ; EBD2
    jmp  @skip3                     ; EBD4

@skip2:
    cpy  #$01                       ; EBD7
    bne  @skip3                     ; EBD9
    sec                             ; EBDB
    sbc  #$01                       ; EBDC
@skip3:
    sta  $0300,x                    ; EBDE
    inx                             ; EBE1
    iny                             ; EBE2
    cpy  #$0A                       ; EBE3
    bne  @loop2                     ; EBE5
    lda  $02                        ; EBE7
    clc                             ; EBE9
    adc  #$0A                       ; EBEA
    sta  $02                        ; EBEC
    lda  $03                        ; EBEE
    adc  #$00                       ; EBF0
    sta  $03                        ; EBF2
    jmp  @loop                      ; EBF4

@skip4:
    sta  $0300,x                    ; EBF7
    rts                             ; EBFA

; actor A: set bit 6 of byte 0, position minus camera; C set if it already was
ActorToScreen:
    jsr  ActorOffset                ; EBFB
    lda  $0300,y                    ; EBFE
    and  #$40                       ; EC01
    beq  @skip                      ; EC03
    sec                             ; EC05
    rts                             ; EC06

@skip:
    lda  $0300,y                    ; EC07
    ora  #$40                       ; EC0A
    sta  $0300,y                    ; EC0C
    iny                             ; EC0F
    iny                             ; EC10
    iny                             ; EC11
    iny                             ; EC12
    lda  $0300,y                    ; EC13
    sec                             ; EC16
    sbc  zp_cam_x_lo                ; EC17
    sta  $0300,y                    ; EC19
    iny                             ; EC1C
    lda  #$00                       ; EC1D
    sta  $0300,y                    ; EC1F
    iny                             ; EC22
    lda  $0300,y                    ; EC23
    sec                             ; EC26
    sbc  zp_cam_y_lo                ; EC27
    sta  $0300,y                    ; EC29
    iny                             ; EC2C
    lda  #$00                       ; EC2D
    sta  $0300,y                    ; EC2F
    clc                             ; EC32
    rts                             ; EC33

; reverse of ActorToScreen
ActorToMap:
    jsr  ActorOffset                ; EC34
    lda  $0300,y                    ; EC37
    and  #$40                       ; EC3A
    bne  @skip                      ; EC3C
    sec                             ; EC3E
    rts                             ; EC3F

@skip:
    lda  $0300,y                    ; EC40
    and  #$BF                       ; EC43
    sta  $0300,y                    ; EC45
    iny                             ; EC48
    iny                             ; EC49
    iny                             ; EC4A
    iny                             ; EC4B
    lda  $0300,y                    ; EC4C
    clc                             ; EC4F
    adc  zp_cam_x_lo                ; EC50
    sta  $0300,y                    ; EC52
    iny                             ; EC55
    lda  $0300,y                    ; EC56
    adc  zp_cam_x_hi                ; EC59
    sta  $0300,y                    ; EC5B
    iny                             ; EC5E
    lda  $0300,y                    ; EC5F
    clc                             ; EC62
    adc  zp_cam_y_lo                ; EC63
    sta  $0300,y                    ; EC65
    iny                             ; EC68
    lda  $0300,y                    ; EC69
    adc  zp_cam_y_hi                ; EC6C
    sta  $0300,y                    ; EC6E
    clc                             ; EC71
    rts                             ; EC72

Shr4_09:
    clc                             ; EC73
    ror  $0A                        ; EC74
    ror  $09                        ; EC76
    clc                             ; EC78
    ror  $0A                        ; EC79
    ror  $09                        ; EC7B
    clc                             ; EC7D
    ror  $0A                        ; EC7E
    ror  $09                        ; EC80
    clc                             ; EC82
    ror  $0A                        ; EC83
    ror  $09                        ; EC85
    ldx  #$00                       ; EC87
    lda  $0778,x                    ; EC89
    sta  $02                        ; EC8C
    inx                             ; EC8E
    lda  $0778,x                    ; EC8F
    sta  $03                        ; EC92
    lda  $00                        ; EC94
    asl  a                          ; EC96
    asl  a                          ; EC97
    asl  a                          ; EC98
    sta  $0B                        ; EC99
    rts                             ; EC9B

Shr4_07:
    clc                             ; EC9C
    ror  $08                        ; EC9D
    ror  $07                        ; EC9F
    clc                             ; ECA1
    ror  $08                        ; ECA2
    ror  $07                        ; ECA4
    clc                             ; ECA6
    ror  $08                        ; ECA7
    ror  $07                        ; ECA9
    clc                             ; ECAB
    ror  $08                        ; ECAC
    ror  $07                        ; ECAE
    clc                             ; ECB0
    ror  $08                        ; ECB1
    ror  $07                        ; ECB3
    rts                             ; ECB5

WalkPoseStep:
    inx                             ; ECB6
    cpx  #$01                       ; ECB7
    bne  @skip                      ; ECB9
    lda  $0301                      ; ECBB
    sec                             ; ECBE
    sbc  #$01                       ; ECBF
    sta  $0301                      ; ECC1
    jmp  @done                      ; ECC4

@skip:
    cpx  #$05                       ; ECC7
    bne  @skip2                     ; ECC9
    lda  $0301                      ; ECCB
    clc                             ; ECCE
    adc  #$01                       ; ECCF
    sta  $0301                      ; ECD1
    jmp  @done                      ; ECD4

@skip2:
    cpx  #$09                       ; ECD7
    bne  @skip3                     ; ECD9
    lda  $0301                      ; ECDB
    sec                             ; ECDE
    sbc  #$02                       ; ECDF
    sta  $0301                      ; ECE1
    jmp  @done                      ; ECE4

@skip3:
    cpx  #$0D                       ; ECE7
    bne  @done                      ; ECE9
    lda  $0301                      ; ECEB
    clc                             ; ECEE
    adc  #$02                       ; ECEF
    sta  $0301                      ; ECF1
    jmp  @done                      ; ECF4

@done:
    rts                             ; ECF7

ActorWalkPoseStep:
    inx                             ; ECF8
    cpx  #$01                       ; ECF9
    bne  @skip                      ; ECFB
    jsr  PoseDecMidCell                    ; ECFD
    iny                             ; ED00
    lda  $0300,y                    ; ED01
    sec                             ; ED04
    sbc  #$01                       ; ED05
    sta  $0300,y                    ; ED07
    dey                             ; ED0A
    jmp  @done                      ; ED0B

@skip:
    cpx  #$05                       ; ED0E
    bne  @skip2                     ; ED10
    jsr  PoseDecMidCell                    ; ED12
    iny                             ; ED15
    lda  $0300,y                    ; ED16
    sec                             ; ED19
    sbc  #$01                       ; ED1A
    sta  $0300,y                    ; ED1C
    dey                             ; ED1F
    jmp  @done                      ; ED20

@skip2:
    cpx  #$09                       ; ED23
    bne  @skip3                     ; ED25
    jsr  PoseIncMidCell                    ; ED27
    iny                             ; ED2A
    lda  $0300,y                    ; ED2B
    clc                             ; ED2E
    adc  #$01                       ; ED2F
    sta  $0300,y                    ; ED31
    dey                             ; ED34
    jmp  @done                      ; ED35

@skip3:
    cpx  #$0D                       ; ED38
    bne  @done                      ; ED3A
    jsr  PoseDecMidCell                    ; ED3C
    iny                             ; ED3F
    lda  $0300,y                    ; ED40
    sec                             ; ED43
    sbc  #$01                       ; ED44
    sta  $0300,y                    ; ED46
    dey                             ; ED49
@done:
    rts                             ; ED4A

PoseDecMidCell:
    lda  $06                        ; ED4B
    and  #$0F                       ; ED4D
    beq  @done                      ; ED4F
    lda  $0301                      ; ED51
    sec                             ; ED54
    sbc  #$01                       ; ED55
    sta  $0301                      ; ED57
@done:
    rts                             ; ED5A

PoseIncMidCell:
    lda  $06                        ; ED5B
    and  #$0F                       ; ED5D
    beq  @done                      ; ED5F
    lda  $0301                      ; ED61
    clc                             ; ED64
    adc  #$01                       ; ED65
    sta  $0301                      ; ED67
@done:
    rts                             ; ED6A

ActorFaceRight:
    jsr  ActorOffset                ; ED6B
    lda  $0300,y                    ; ED6E
    and  #$1F                       ; ED71
    bne  @skip                      ; ED73
    lda  #$02                       ; ED75
    iny                             ; ED77
    sta  $0300,y                    ; ED78
    jmp  @done                      ; ED7B

@skip:
    cmp  #$01                       ; ED7E
    bne  @skip2                     ; ED80
    lda  #$02                       ; ED82
    iny                             ; ED84
    sta  $0300,y                    ; ED85
    jmp  @done                      ; ED88

@skip2:
    cmp  #$02                       ; ED8B
    bne  @skip3                     ; ED8D
    lda  #$00                       ; ED8F
    iny                             ; ED91
    sta  $0300,y                    ; ED92
    jmp  @done                      ; ED95

@skip3:
    cmp  #$03                       ; ED98
    bne  @done                      ; ED9A
    lda  #$00                       ; ED9C
    iny                             ; ED9E
    sta  $0300,y                    ; ED9F
@done:
    rts                             ; EDA2

ActorFaceLeft:
    jsr  ActorOffset                ; EDA3
    lda  $0300,y                    ; EDA6
    and  #$1F                       ; EDA9
    bne  @skip                      ; EDAB
    lda  #$0B                       ; EDAD
    iny                             ; EDAF
    sta  $0300,y                    ; EDB0
    jmp  @done                      ; EDB3

@skip:
    cmp  #$01                       ; EDB6
    bne  @skip2                     ; EDB8
    lda  #$07                       ; EDBA
    iny                             ; EDBC
    sta  $0300,y                    ; EDBD
    jmp  @done                      ; EDC0

@skip2:
    cmp  #$02                       ; EDC3
    bne  @skip3                     ; EDC5
    lda  #$07                       ; EDC7
    iny                             ; EDC9
    sta  $0300,y                    ; EDCA
    jmp  @done                      ; EDCD

@skip3:
    cmp  #$03                       ; EDD0
    bne  @done                      ; EDD2
    lda  #$03                       ; EDD4
    iny                             ; EDD6
    sta  $0300,y                    ; EDD7
@done:
    rts                             ; EDDA

ActorFaceDown:
    jsr  ActorOffset                ; EDDB
    lda  $0300,y                    ; EDDE
    and  #$1F                       ; EDE1
    bne  @skip                      ; EDE3
    lda  #$05                       ; EDE5
    iny                             ; EDE7
    sta  $0300,y                    ; EDE8
    jmp  @done                      ; EDEB

@skip:
    cmp  #$01                       ; EDEE
    bne  @skip2                     ; EDF0
    lda  #$03                       ; EDF2
    iny                             ; EDF4
    sta  $0300,y                    ; EDF5
    jmp  @done                      ; EDF8

@skip2:
    cmp  #$02                       ; EDFB
    bne  @skip3                     ; EDFD
    lda  #$03                       ; EDFF
    iny                             ; EE01
    sta  $0300,y                    ; EE02
    jmp  @done                      ; EE05

@skip3:
    cmp  #$03                       ; EE08
    bne  @done                      ; EE0A
    lda  #$01                       ; EE0C
    iny                             ; EE0E
    sta  $0300,y                    ; EE0F
@done:
    rts                             ; EE12

ActorFaceUp:
    jsr  ActorOffset                ; EE13
    lda  $0300,y                    ; EE16
    and  #$1F                       ; EE19
    bne  @skip                      ; EE1B
    lda  #$08                       ; EE1D
    iny                             ; EE1F
    sta  $0300,y                    ; EE20
    jmp  @done                      ; EE23

@skip:
    cmp  #$01                       ; EE26
    bne  @skip2                     ; EE28
    lda  #$04                       ; EE2A
    iny                             ; EE2C
    sta  $0300,y                    ; EE2D
    jmp  @done                      ; EE30

@skip2:
    cmp  #$02                       ; EE33
    bne  @skip3                     ; EE35
    lda  #$06                       ; EE37
    iny                             ; EE39
    sta  $0300,y                    ; EE3A
    jmp  @done                      ; EE3D

@skip3:
    cmp  #$03                       ; EE40
    bne  @done                      ; EE42
    lda  #$02                       ; EE44
    iny                             ; EE46
    sta  $0300,y                    ; EE47
@done:
    rts                             ; EE4A

MoveActorDir:
    sta  $06                        ; EE4B
    tya                             ; EE4D
    pha                             ; EE4E
    txa                             ; EE4F
    jsr  ActorOffset                ; EE50
    txa                             ; EE53
    pha                             ; EE54
    ldx  #$00                       ; EE55
@loop:
    jsr  MoveActorPixel                    ; EE57
    jsr  ActorWalkPoseStep                    ; EE5A
    jsr  WaitNMI                    ; EE5D
    cpx  #$10                       ; EE60
    bne  @loop                      ; EE62
    lda  $06                        ; EE64
    and  #$0F                       ; EE66
    beq  @skip                      ; EE68
    lda  $0301                      ; EE6A
    clc                             ; EE6D
    adc  #$02                       ; EE6E
    sta  $0301                      ; EE70
@skip:
    iny                             ; EE73
    lda  $0300,y                    ; EE74
    clc                             ; EE77
    adc  #$02                       ; EE78
    sta  $0300,y                    ; EE7A
    dey                             ; EE7D
    pla                             ; EE7E
    tax                             ; EE7F
    pla                             ; EE80
    tay                             ; EE81
    rts                             ; EE82

MoveActorPixel:
    lda  $06                        ; EE83
    and  #$01                       ; EE85
    beq  @skip                      ; EE87
    lda  $0304                      ; EE89
    clc                             ; EE8C
    adc  #$01                       ; EE8D
    sta  $0304                      ; EE8F
@skip:
    lda  $06                        ; EE92
    and  #$02                       ; EE94
    beq  @skip2                     ; EE96
    lda  $0304                      ; EE98
    sec                             ; EE9B
    sbc  #$01                       ; EE9C
    sta  $0304                      ; EE9E
@skip2:
    lda  $06                        ; EEA1
    and  #$04                       ; EEA3
    beq  @skip3                     ; EEA5
    lda  $0306                      ; EEA7
    clc                             ; EEAA
    adc  #$01                       ; EEAB
    sta  $0306                      ; EEAD
@skip3:
    lda  $06                        ; EEB0
    and  #$08                       ; EEB2
    beq  @skip4                     ; EEB4
    lda  $0306                      ; EEB6
    sec                             ; EEB9
    sbc  #$01                       ; EEBA
    sta  $0306                      ; EEBC
@skip4:
    lda  $06                        ; EEBF
    and  #$10                       ; EEC1
    beq  @skip5                     ; EEC3
    tya                             ; EEC5
    clc                             ; EEC6
    adc  #$04                       ; EEC7
    tay                             ; EEC9
    lda  $0300,y                    ; EECA
    clc                             ; EECD
    adc  #$01                       ; EECE
    sta  $0300,y                    ; EED0
    tya                             ; EED3
    sec                             ; EED4
    sbc  #$04                       ; EED5
    tay                             ; EED7
@skip5:
    lda  $06                        ; EED8
    and  #$20                       ; EEDA
    beq  @skip6                     ; EEDC
    tya                             ; EEDE
    clc                             ; EEDF
    adc  #$04                       ; EEE0
    tay                             ; EEE2
    lda  $0300,y                    ; EEE3
    sec                             ; EEE6
    sbc  #$01                       ; EEE7
    sta  $0300,y                    ; EEE9
    tya                             ; EEEC
    sec                             ; EEED
    sbc  #$04                       ; EEEE
    tay                             ; EEF0
@skip6:
    lda  $06                        ; EEF1
    and  #$40                       ; EEF3
    beq  @skip7                     ; EEF5
    tya                             ; EEF7
    clc                             ; EEF8
    adc  #$06                       ; EEF9
    tay                             ; EEFB
    lda  $0300,y                    ; EEFC
    clc                             ; EEFF
    adc  #$01                       ; EF00
    sta  $0300,y                    ; EF02
    tya                             ; EF05
    sec                             ; EF06
    sbc  #$06                       ; EF07
    tay                             ; EF09
@skip7:
    lda  $06                        ; EF0A
    and  #$80                       ; EF0C
    beq  @done                      ; EF0E
    tya                             ; EF10
    clc                             ; EF11
    adc  #$06                       ; EF12
    tay                             ; EF14
    lda  $0300,y                    ; EF15
    sec                             ; EF18
    sbc  #$01                       ; EF19
    sta  $0300,y                    ; EF1B
    tya                             ; EF1E
    sec                             ; EF1F
    sbc  #$06                       ; EF20
    tay                             ; EF22
@done:
    rts                             ; EF23

; A*10
ActorOffset:
    asl  a                          ; EF24
    sta  $07                        ; EF25
    asl  a                          ; EF27
    asl  a                          ; EF28
    clc                             ; EF29
    adc  $07                        ; EF2A
    tay                             ; EF2C
    rts                             ; EF2D

; dead code: nothing jumps or calls here
Dead_EF2E:
    jsr  ActorOffset                ; EF2E
    lda  $0300,y                    ; EF31
    and  #$BF                       ; EF34
    sta  $0300,y                    ; EF36
    iny                             ; EF39
    lda  $0B                        ; EF3A
    sta  $0300,y                    ; EF3C
    iny                             ; EF3F
    iny                             ; EF40
    iny                             ; EF41
    lda  $07                        ; EF42
    sta  $0300,y                    ; EF44
    iny                             ; EF47
    lda  $08                        ; EF48
    sta  $0300,y                    ; EF4A
    iny                             ; EF4D
    lda  $09                        ; EF4E
    sta  $0300,y                    ; EF50
    iny                             ; EF53
    lda  $0A                        ; EF54
    sta  $0300,y                    ; EF56
    rts                             ; EF59

ClearActorList:
    lda  #$FF                       ; EF5A
    sta  $0300                      ; EF5C
    rts                             ; EF5F

; bank from 50/80; pointer table at 8000
LoadMapHeader:
    ldy  #$00                       ; EF60
@loop:
    lda  LoadHeader,y               ; EF62
    sta  stub_0400,y                ; EF65
    iny                             ; EF68
    bne  @loop                      ; EF69
    jsr  stub_0400                  ; EF6B
    rts                             ; EF6E

; 14 bytes + pointer arrays
LoadHeader:
; copied to $0400 and run there
.scope
.org $0400
    lda  $80                        ; EF6F (RAM 0400)
    sta  M163_PRGHI                 ; EF71 (RAM 0402)
    lda  $50                        ; EF74 (RAM 0405)
    sta  M163_PRGLO                 ; EF76 (RAM 0407)
    lda  $50                        ; EF79 (RAM 040A)
    lsr  a                          ; EF7B (RAM 040C)
    lsr  a                          ; EF7C (RAM 040D)
    lsr  a                          ; EF7D (RAM 040E)
    lsr  a                          ; EF7E (RAM 040F)
    lsr  a                          ; EF7F (RAM 0410)
    lsr  a                          ; EF80 (RAM 0411)
    asl  a                          ; EF81 (RAM 0412)
    tax                             ; EF82 (RAM 0413)
    lda  $8000,x                    ; EF83 (RAM 0414)
    sta  $02                        ; EF86 (RAM 0417)
    inx                             ; EF88 (RAM 0419)
    lda  $8000,x                    ; EF89 (RAM 041A)
    sta  $03                        ; EF8C (RAM 041D)
    ldy  #$00                       ; EF8E (RAM 041F)
R0421:
    lda  ($02),y                    ; EF90 (RAM 0421)
    sta  $0770,y                    ; EF92 (RAM 0423)
    iny                             ; EF95 (RAM 0426)
    cpy  #$0E                       ; EF96 (RAM 0427)
    bne  R0421                      ; EF98 (RAM 0429)
    lda  $0770                      ; EF9A (RAM 042B)
    sta  $06                        ; EF9D (RAM 042E)
    lda  #$00                       ; EF9F (RAM 0430)
    sta  $07                        ; EFA1 (RAM 0432)
    lda  $0771                      ; EFA3 (RAM 0434)
    tax                             ; EFA6 (RAM 0437)
R0438:
    lda  $07                        ; EFA7 (RAM 0438)
    clc                             ; EFA9 (RAM 043A)
    adc  $06                        ; EFAA (RAM 043B)
    sta  $07                        ; EFAC (RAM 043D)
    dex                             ; EFAE (RAM 043F)
    bne  R0438                      ; EFAF (RAM 0440)
    asl  a                          ; EFB1 (RAM 0442)
    sta  $06                        ; EFB2 (RAM 0443)
    sta  $07                        ; EFB4 (RAM 0445)
    ldx  #$00                       ; EFB6 (RAM 0447)
R0449:
    lda  ($02),y                    ; EFB8 (RAM 0449)
    sta  $0780,x                    ; EFBA (RAM 044B)
    iny                             ; EFBD (RAM 044E)
    inx                             ; EFBE (RAM 044F)
    dec  $06                        ; EFBF (RAM 0450)
    bne  R0449                      ; EFC1 (RAM 0452)
    ldx  #$00                       ; EFC3 (RAM 0454)
R0456:
    lda  ($02),y                    ; EFC5 (RAM 0456)
    sta  $07A8,x                    ; EFC7 (RAM 0458)
    iny                             ; EFCA (RAM 045B)
    inx                             ; EFCB (RAM 045C)
    dec  $07                        ; EFCC (RAM 045D)
    bne  R0456                      ; EFCE (RAM 045F)
    lda  ($02),y                    ; EFD0 (RAM 0461)
    sta  $07D0                      ; EFD2 (RAM 0463)
    iny                             ; EFD5 (RAM 0466)
    lda  ($02),y                    ; EFD6 (RAM 0467)
    sta  $07D1                      ; EFD8 (RAM 0469)
    iny                             ; EFDB (RAM 046C)
    lda  $0775                      ; EFDC (RAM 046D)
    asl  a                          ; EFDF (RAM 0470)
    sta  $06                        ; EFE0 (RAM 0471)
    sta  $07                        ; EFE2 (RAM 0473)
    ldx  #$00                       ; EFE4 (RAM 0475)
R0477:
    lda  ($02),y                    ; EFE6 (RAM 0477)
    sta  $07D2,x                    ; EFE8 (RAM 0479)
    iny                             ; EFEB (RAM 047C)
    inx                             ; EFEC (RAM 047D)
    dec  $06                        ; EFED (RAM 047E)
    bne  R0477                      ; EFEF (RAM 0480)
    ldx  #$00                       ; EFF1 (RAM 0482)
R0484:
    lda  ($02),y                    ; EFF3 (RAM 0484)
    sta  $07E6,x                    ; EFF5 (RAM 0486)
    iny                             ; EFF8 (RAM 0489)
    inx                             ; EFF9 (RAM 048A)
    dec  $07                        ; EFFA (RAM 048B)
    bne  R0484                      ; EFFC (RAM 048D)
    lda  $0775                      ; EFFE (RAM 048F)
    cmp  #$02                       ; F001 (RAM 0492)
    bcc  R04C1                      ; F003 (RAM 0494)
    lda  $81                        ; F005 (RAM 0496)
    sta  M163_PRGHI                 ; F007 (RAM 0498)
    lda  $51                        ; F00A (RAM 049B)
    sta  M163_PRGLO                 ; F00C (RAM 049D)
    lda  $51                        ; F00F (RAM 04A0)
    lsr  a                          ; F011 (RAM 04A2)
    lsr  a                          ; F012 (RAM 04A3)
    lsr  a                          ; F013 (RAM 04A4)
    lsr  a                          ; F014 (RAM 04A5)
    lsr  a                          ; F015 (RAM 04A6)
    lsr  a                          ; F016 (RAM 04A7)
    asl  a                          ; F017 (RAM 04A8)
    tax                             ; F018 (RAM 04A9)
    lda  $8000,x                    ; F019 (RAM 04AA)
    sta  $02                        ; F01C (RAM 04AD)
    inx                             ; F01E (RAM 04AF)
    lda  $8000,x                    ; F01F (RAM 04B0)
    sta  $03                        ; F022 (RAM 04B3)
    ldy  #$00                       ; F024 (RAM 04B5)
R04B7:
    lda  ($02),y                    ; F026 (RAM 04B7)
    sta  $07E6,y                    ; F028 (RAM 04B9)
    iny                             ; F02B (RAM 04BC)
    cpy  #$14                       ; F02C (RAM 04BD)
    bne  R04B7                      ; F02E (RAM 04BF)
R04C1:
    lda  #$00                       ; F030 (RAM 04C1)
    sta  zp_world_map               ; F032 (RAM 04C3)
    lda  $0777                      ; F034 (RAM 04C5)
    beq  R04D6                      ; F037 (RAM 04C8)
    lda  #$FF                       ; F039 (RAM 04CA)
    sta  zp_world_map               ; F03B (RAM 04CC)
    lda  #$10                       ; F03D (RAM 04CE)
    sta  $0770                      ; F03F (RAM 04D0)
    sta  $0771                      ; F042 (RAM 04D3)
R04D6:
    lda  #$00                       ; F045 (RAM 04D6)
    sta  M163_PRGLO                 ; F047 (RAM 04D8)
    lda  #$00                       ; F04A (RAM 04DB)
    sta  M163_PRGHI                 ; F04C (RAM 04DD)
    rts                             ; F04F (RAM 04E0)

.reloc
.endscope

; loaded header 0770: size $00/$01, screen, scroll, ...
ReadMapHeader:
    ldx  #$00                       ; F050
    lda  $0770,x                    ; F052
    sta  $00                        ; F055
    inx                             ; F057
    lda  $0770,x                    ; F058
    sta  $01                        ; F05B
    inx                             ; F05D
    lda  $0770,x                    ; F05E
    sta  zp_map_screen              ; F061
    inx                             ; F063
    lda  $0770,x                    ; F064
    and  #$F0                       ; F067
    sta  $1D                        ; F069
    inx                             ; F06B
    lda  $0770,x                    ; F06C
    and  #$F0                       ; F06F
    sta  $1E                        ; F071
    rts                             ; F073

QueuePaletteFill:
    ldx  #$00                       ; F074
    lda  #$20                       ; F076
    inx                             ; F078
    sta  vram_queue,x               ; F079
    inx                             ; F07C
    lda  #$3F                       ; F07D
    sta  vram_queue,x               ; F07F
    inx                             ; F082
    lda  #$00                       ; F083
    sta  vram_queue,x               ; F085
    ldy  #$20                       ; F088
@loop:
    lda  #$0E                       ; F08A
    inx                             ; F08C
    sta  vram_queue,x               ; F08D
    dey                             ; F090
    bne  @loop                      ; F091
    lda  #$01                       ; F093
    sta  vram_queue                 ; F095
    lda  #$FF                       ; F098
    sta  zp_vram_queue_on           ; F09A
    rts                             ; F09C

; copy F0AB stubs to 0100 (stack page)
InstallBankReaders:
    ldx  #$00                       ; F09D
@loop:
    lda  InstallBankReaders_Skip,x                    ; F09F
    sta  FarRead_02,x               ; F0A2
    inx                             ; F0A5
    cpx  #$60                       ; F0A6
    bne  @loop                      ; F0A8
    rts                             ; F0AA

InstallBankReaders_Skip:
; copied to $0100 and run there
.scope
.org $0100
    lda  $80                        ; F0AB (RAM 0100)
    jsr  $06E0                      ; F0AD (RAM 0102)
    lda  ($02),y                    ; F0B0 (RAM 0105)
    pha                             ; F0B2 (RAM 0107)
    lda  #$00                       ; F0B3 (RAM 0108)
    jsr  SetBank0                   ; F0B5 (RAM 010A)
    pla                             ; F0B8 (RAM 010D)
    nop                             ; F0B9 (RAM 010E)
    rts                             ; F0BA (RAM 010F)

    lda  $80                        ; F0BB (RAM 0110)
    jsr  $06E0                      ; F0BD (RAM 0112)
    lda  ($04),y                    ; F0C0 (RAM 0115)
    pha                             ; F0C2 (RAM 0117)
    lda  #$00                       ; F0C3 (RAM 0118)
    jsr  SetBank0                   ; F0C5 (RAM 011A)
    pla                             ; F0C8 (RAM 011D)
    nop                             ; F0C9 (RAM 011E)
    rts                             ; F0CA (RAM 011F)

    lda  $80                        ; F0CB (RAM 0120)
    jsr  $06E0                      ; F0CD (RAM 0122)
    lda  ($25),y                    ; F0D0 (RAM 0125)
    pha                             ; F0D2 (RAM 0127)
    lda  #$00                       ; F0D3 (RAM 0128)
    jsr  SetBank0                   ; F0D5 (RAM 012A)
    pla                             ; F0D8 (RAM 012D)
    nop                             ; F0D9 (RAM 012E)
    rts                             ; F0DA (RAM 012F)

    lda  #$00                       ; F0DB (RAM 0130)
    jsr  SetBankA                   ; F0DD (RAM 0132)
    lda  ($02),y                    ; F0E0 (RAM 0135)
    pha                             ; F0E2 (RAM 0137)
    lda  #$00                       ; F0E3 (RAM 0138)
    jsr  SetBank0                   ; F0E5 (RAM 013A)
    pla                             ; F0E8 (RAM 013D)
    nop                             ; F0E9 (RAM 013E)
    rts                             ; F0EA (RAM 013F)

    lda  #$07                       ; F0EB (RAM 0140)
    sta  M163_PRGLO                 ; F0ED (RAM 0142)
    lda  ($02),y                    ; F0F0 (RAM 0145)
    pha                             ; F0F2 (RAM 0147)
    lda  #$00                       ; F0F3 (RAM 0148)
    sta  M163_PRGLO                 ; F0F5 (RAM 014A)
    pla                             ; F0F8 (RAM 014D)
    nop                             ; F0F9 (RAM 014E)
    rts                             ; F0FA (RAM 014F)

    lda  #$00                       ; F0FB (RAM 0150)
    jsr  SetBankA                   ; F0FD (RAM 0152)
    lda  (zp_script_lo),y           ; F100 (RAM 0155)
    pha                             ; F102 (RAM 0157)
    lda  #$00                       ; F103 (RAM 0158)
    jsr  SetBank0                   ; F105 (RAM 015A)
    pla                             ; F108 (RAM 015D)
    nop                             ; F109 (RAM 015E)
    rts                             ; F10A (RAM 015F)

.reloc
.endscope

; copies 06D0/06E0/06F0 stubs and bank01:F800-FDFF to 6800
InstallBankSwitch:
    ldx  #$00                       ; F10B
@loop:
    lda  R0407_Tail,x                    ; F10D
    sta  SetBankA,x                 ; F110
    inx                             ; F113
    cpx  #$10                       ; F114
    bne  @loop                      ; F116
    ldx  #$00                       ; F118
@loop2:
    lda  R0407_Tail2,x                    ; F11A
    sta  $06E0,x                    ; F11D
    inx                             ; F120
    cpx  #$10                       ; F121
    bne  @loop2                     ; F123
    ldx  #$00                       ; F125
@loop3:
    lda  R0407_Tail3,x                    ; F127
    sta  SetBank0,x                 ; F12A
    inx                             ; F12D
    cpx  #$10                       ; F12E
    bne  @loop3                     ; F130
    ldx  #$00                       ; F132
@loop4:
    lda  InstallBankSwitch_Skip,x                    ; F134
    sta  stub_0400,x                ; F137
    inx                             ; F13A
    bne  @loop4                     ; F13B
    jmp  stub_0400                  ; F13D

InstallBankSwitch_Skip:
; copied to $0400 and run there
.scope
.org $0400
    lda  #$01                       ; F140 (RAM 0400)
    sta  M163_PRGLO                 ; F142 (RAM 0402)
    ldx  #$00                       ; F145 (RAM 0405)
R0407:
    lda  UploadMap,x                ; F147 (RAM 0407)
    sta  $6800,x                    ; F14A (RAM 040A)
    lda  UploadMap+256,x            ; F14D (RAM 040D)
    sta  $6900,x                    ; F150 (RAM 0410)
    lda  UploadMap+512,x            ; F153 (RAM 0413)
    sta  $6A00,x                    ; F156 (RAM 0416)
    lda  UploadMap+768,x            ; F159 (RAM 0419)
    sta  $6B00,x                    ; F15C (RAM 041C)
    lda  UploadMap+1024,x           ; F15F (RAM 041F)
    sta  $6C00,x                    ; F162 (RAM 0422)
    lda  UploadMap+1280,x           ; F165 (RAM 0425)
    sta  $6D00,x                    ; F168 (RAM 0428)
    inx                             ; F16B (RAM 042B)
    bne  R0407                      ; F16C (RAM 042C)
    lda  #$00                       ; F16E (RAM 042E)
    sta  M163_PRGLO                 ; F170 (RAM 0430)
    rts                             ; F173 (RAM 0433)

.reloc
.endscope

R0407_Tail:
; copied to $06D0 and run there
.scope
.org $06D0
    pha                             ; F174 (RAM 06D0)
    lsr  a                          ; F175 (RAM 06D1)
    lsr  a                          ; F176 (RAM 06D2)
    lsr  a                          ; F177 (RAM 06D3)
    lsr  a                          ; F178 (RAM 06D4)
    sta  M163_PRGHI                 ; F179 (RAM 06D5)
    pla                             ; F17C (RAM 06D8)
    sta  M163_PRGLO                 ; F17D (RAM 06D9)
    rts                             ; F180 (RAM 06DC)

.reloc
.endscope

R0407_Tail2:
; copied to $06E0 and run there
.scope
.org $06E0
    sta  M163_PRGHI                 ; F181 (RAM 06E0)
    lda  $50                        ; F184 (RAM 06E3)
    sta  M163_PRGLO                 ; F186 (RAM 06E5)
    rts                             ; F189 (RAM 06E8)

.reloc
.endscope

R0407_Tail3:
; copied to $06F0 and run there
.scope
.org $06F0
    sta  M163_PRGLO                 ; F18A (RAM 06F0)
    lda  #$00                       ; F18D (RAM 06F3)
    sta  M163_PRGHI                 ; F18F (RAM 06F5)
    rts                             ; F192 (RAM 06F8)

.reloc
.endscope

SaveActorsForDoor:
    lda  $8A                        ; F193
    cmp  #$01                       ; F195
    bne  @done                      ; F197
    ldx  #$00                       ; F199
@loop:
    lda  $0300,x                    ; F19B
    sta  $0500,x                    ; F19E
    inx                             ; F1A1
    bne  @loop                      ; F1A2
    lda  zp_map_id                  ; F1A4
    sta  $07FB                      ; F1A6
    lda  zp_map_screen              ; F1A9
    sta  $07FC                      ; F1AB
    lda  zp_scroll_x                ; F1AE
    sta  $07FD                      ; F1B0
    lda  zp_scroll_y                ; F1B3
    sta  $07FE                      ; F1B5
    lda  zp_ppuctrl                 ; F1B8
    sta  $07FF                      ; F1BA
@done:
    rts                             ; F1BD

RestoreActorsAfterDoor:
    lda  $8A                        ; F1BE
    cmp  #$02                       ; F1C0
    bne  @done                      ; F1C2
    lda  zp_map_id                  ; F1C4
    cmp  $07FB                      ; F1C6
    bne  @done                      ; F1C9
    jsr  WaitNMI                    ; F1CB
    ldx  #$00                       ; F1CE
@loop:
    lda  $0500,x                    ; F1D0
    sta  $0300,x                    ; F1D3
    inx                             ; F1D6
    bne  @loop                      ; F1D7
    jsr  Far_Sub814A                ; F1D9
    lda  $07FC                      ; F1DC
    sta  zp_map_screen              ; F1DF
    lda  $07FD                      ; F1E1
    sta  $1D                        ; F1E4
    lda  $07FE                      ; F1E6
    sta  $1E                        ; F1E9
    lda  $07FF                      ; F1EB
    sta  $1C                        ; F1EE
@done:
    rts                             ; F1F0

FadeOut:
    lda  #$00                       ; F1F1
    sta  $D4                        ; F1F3
    jsr  WaitNMI                    ; F1F5
    jsr  FadeOutSteps               ; F1F8
    jsr  WaitNMI                    ; F1FB
    lda  #$06                       ; F1FE
    sta  zp_ppumask                 ; F200
    jsr  WaitNMI                    ; F202
    lda  #$FF                       ; F205
    sta  $83                        ; F207
    rts                             ; F209

; 0700 count; records at 0701
FlushVramQueue:
    lda  zp_vram_queue_on           ; F20A
    beq  @skip3                     ; F20C
    lda  vram_queue                 ; F20E
    beq  @skip3                     ; F211
    ldx  #$01                       ; F213
@loop:
    lda  vram_queue,x               ; F215
    and  #$C0                       ; F218
    cmp  #$C0                       ; F21A
    beq  @skip4                     ; F21C
    lda  vram_queue,x               ; F21E
    bpl  @skip                      ; F221
    lda  zp_ppuctrl                 ; F223
    ora  #$04                       ; F225
    sta  PPUCTRL                    ; F227
    bne  @skip2                     ; F22A
@skip:
    lda  zp_ppuctrl                 ; F22C
    and  #$FB                       ; F22E
    sta  PPUCTRL                    ; F230
@skip2:
    lda  vram_queue,x               ; F233
    and  #$7F                       ; F236
    tay                             ; F238
    inx                             ; F239
    lda  vram_queue,x               ; F23A
    sta  PPUADDR                    ; F23D
    inx                             ; F240
    lda  vram_queue,x               ; F241
    sta  PPUADDR                    ; F244
    inx                             ; F247
@loop2:
    lda  vram_queue,x               ; F248
    sta  PPUDATA                    ; F24B
    inx                             ; F24E
    dey                             ; F24F
    bne  @loop2                     ; F250
    dec  vram_queue                 ; F252
    bne  @loop                      ; F255
    lda  #$00                       ; F257
    sta  PPUADDR                    ; F259
    sta  PPUADDR                    ; F25C
    sta  zp_vram_queue_on           ; F25F
    rts                             ; F261

@skip3:
    jsr  AnimateTiles               ; F262
    rts                             ; F265

@skip4:
    ldy  #$08                       ; F266
@loop3:
    inx                             ; F268
    lda  vram_queue,x               ; F269
    sta  PPUADDR                    ; F26C
    inx                             ; F26F
    lda  vram_queue,x               ; F270
    sta  PPUADDR                    ; F273
    inx                             ; F276
    lda  vram_queue,x               ; F277
    sta  PPUDATA                    ; F27A
    dey                             ; F27D
    bne  @loop3                     ; F27E
    lda  #$00                       ; F280
    sta  vram_queue                 ; F282
    sta  zp_vram_queue_on           ; F285
    sta  PPUADDR                    ; F287
    sta  PPUADDR                    ; F28A
    rts                             ; F28D

; fills 3F00 with 0E
BlackPalette:
    lda  #$3F                       ; F28E
    sta  PPUADDR                    ; F290
    lda  #$00                       ; F293
    sta  PPUADDR                    ; F295
    ldx  #$20                       ; F298
@loop:
    lda  #$0E                       ; F29A
    sta  PPUDATA                    ; F29C
    dex                             ; F29F
    bne  @loop                      ; F2A0
    lda  #$00                       ; F2A2
    sta  PPUADDR                    ; F2A4
    sta  PPUADDR                    ; F2A7
    rts                             ; F2AA

; jmp FC26
PlaySongWrapper:
    jmp  Far_PlaySong               ; F2AB

    .byte $60                                                       ; F2AE
; jmp Far_StopSound
StopSoundWrapper:
    jmp  Far_StopSound              ; F2AF

    .byte $60                                                       ; F2B2
; $0301 = FacingFromPose[$0301]
PlayerFacing:
    ldx  $0301                      ; F2B3
    lda  FacingFromPose,x           ; F2B6
    sta  $0301                      ; F2B9
    rts                             ; F2BC

; actor pose byte 1 (0301; 3 walk frames per direction) -> facing code: 02 right, 05 down, 08 up, 0B left (Nestopia, map 1E); op 01 compares its facing nibble with this
FacingFromPose:
    .byte $02,$02,$02,$05,$05,$05,$08,$08,$08,$0B,$0B,$0B           ; F2BD
WaitVblankPoll:
    lda  PPUSTATUS                  ; F2C9
    bmi  WaitVblankPoll             ; F2CC
@loop:
    lda  PPUSTATUS                  ; F2CE
    bpl  @loop                      ; F2D1
    rts                             ; F2D3

; zeros ZP, 0200-07FF, 6000-64FF, 6800-6FFF
ClearRAM:
    ldx  #$00                       ; F2D4
    txa                             ; F2D6
@loop:
    sta  $00,x                      ; F2D7
    sta  $0200,x                    ; F2D9
    sta  $0300,x                    ; F2DC
    sta  stub_0400,x                ; F2DF
    sta  $0500,x                    ; F2E2
    sta  $0600,x                    ; F2E5
    sta  vram_queue,x               ; F2E8
    sta  story_flags,x              ; F2EB
    sta  helmets+32,x               ; F2EE
    sta  accessories,x              ; F2F1
    sta  weapon_use_lo+96,x         ; F2F4
    sta  spell_use_hi+5,x           ; F2F7
    sta  $6800,x                    ; F2FA
    sta  $6900,x                    ; F2FD
    sta  $6A00,x                    ; F300
    sta  $6B00,x                    ; F303
    sta  $6C00,x                    ; F306
    sta  $6D00,x                    ; F309
    sta  $6E00,x                    ; F30C
    sta  $6F00,x                    ; F30F
    inx                             ; F312
    bne  @loop                      ; F313
    rts                             ; F315

InitSysVars:
    lda  #$40                       ; F316
    sta  $7A                        ; F318
    lda  #$0F                       ; F31A
    sta  $54                        ; F31C
    lda  #$00                       ; F31E
    sta  zp_cur_bank                ; F320
    rts                             ; F322

ClearVRAM:
    lda  #$00                       ; F323
    sta  PPUADDR                    ; F325
    sta  PPUADDR                    ; F328
    tay                             ; F32B
    ldx  #$28                       ; F32C
@loop:
    sta  PPUDATA                    ; F32E
    iny                             ; F331
    bne  @loop                      ; F332
    dex                             ; F334
    bne  @loop                      ; F335
    jsr  BlackPalette               ; F337
    rts                             ; F33A

HideSprites:
    ldx  #$00                       ; F33B
    lda  #$F0                       ; F33D
@loop:
    sta  $0200,x                    ; F33F
    inx                             ; F342
    inx                             ; F343
    inx                             ; F344
    inx                             ; F345
    bne  @loop                      ; F346
    rts                             ; F348

WaitXFrames:
    jsr  WaitNMI                    ; F349
    dex                             ; F34C
    bne  WaitXFrames                ; F34D
    rts                             ; F34F

    .byte $20,$C9,$F2,$CA,$D0,$FA,$60                               ; F350
; dead code: nothing jumps or calls here (same bytes as 00:E97D)
Dead_F357:
    jsr  MapChrNibbles                    ; F357
    jsr  LoadMapHeader              ; F35A
    jsr  SaveMapBanks               ; F35D
    lda  $50                        ; F360
    and  #$3F                       ; F362
    sta  $50                        ; F364
    lda  $51                        ; F366
    and  #$3F                       ; F368
    sta  $51                        ; F36A
    jsr  ReadMapHeader              ; F36C
    lda  $A5                        ; F36F
    sta  zp_map_screen              ; F371
    lda  $A3                        ; F373
    sta  zp_scroll_x                ; F375
    sta  $1D                        ; F377
    lda  $A4                        ; F379
    sta  zp_scroll_y                ; F37B
    sta  $1E                        ; F37D
    lda  $A6                        ; F37F
    sta  $1C                        ; F381
    jsr  CameraFromScreen           ; F383
    jsr  $6800                      ; F386
    jsr  LoadMapActors                    ; F389
    lda  #$00                       ; F38C
    jsr  ActorToScreen              ; F38E
    rts                             ; F391

NMI_b00:
    pha                             ; F392
    txa                             ; F393
    pha                             ; F394
    tya                             ; F395
    pha                             ; F396
    lda  #$00                       ; F397
    sta  OAMADDR                    ; F399
    lda  #$02                       ; F39C
    sta  OAMDMA                     ; F39E
    jsr  FlushVramQueue             ; F3A1
    lda  zp_ppuctrl                 ; F3A4
    sta  PPUCTRL                    ; F3A6
    lda  zp_ppumask                 ; F3A9
    sta  PPUMASK                    ; F3AB
    lda  zp_scroll_x                ; F3AE
    sta  PPUSCROLL                  ; F3B0
    lda  zp_scroll_y                ; F3B3
    sta  PPUSCROLL                  ; F3B5
    jsr  Far_SoundUpdate            ; F3B8
    jsr  Far_ActorAnimTick          ; F3BB
    jsr  Far_ReadJoypad             ; F3BE
    lda  $83                        ; F3C1
    bne  @skip2                     ; F3C3
    lda  $7B                        ; F3C5
    bne  @skip                      ; F3C7
    jsr  Far_Sub814A                ; F3C9
@skip:
    jsr  Far_Sub8405                ; F3CC
@skip2:
    lda  #$00                       ; F3CF
    sta  $7B                        ; F3D1
    inc  zp_frame_lo                ; F3D3
    bne  @skip3                     ; F3D5
    inc  $4C                        ; F3D7
@skip3:
    lda  #$00                       ; F3D9
    sta  zp_nmi_wait                ; F3DB
    inc  zp_rng_lo                  ; F3DD
    pla                             ; F3DF
    tay                             ; F3E0
    pla                             ; F3E1
    tax                             ; F3E2
    pla                             ; F3E3
    rti                             ; F3E4

IRQ_b00:
    rti                             ; F3E5

BattleFrom02:
    lda  $02                        ; F3E6
; fade
BattleWrapper:
    pha                             ; F3E8
    lda  $03                        ; F3E9
    pha                             ; F3EB
    jsr  FadeOut                    ; F3EC
    lda  zp_scroll_x                ; F3EF
    sta  $1D                        ; F3F1
    lda  zp_scroll_y                ; F3F3
    sta  $1E                        ; F3F5
    lda  zp_ppuctrl                 ; F3F7
    sta  $1C                        ; F3F9
    lda  cur_song                   ; F3FB
    sta  song_before_battle         ; F3FE
    jsr  CallBattle                 ; F401
    lda  $0610                      ; F404
    bne  @skip                      ; F407
    jsr  WaitNMI                    ; F409
    jsr  StopSoundWrapper           ; F40C
    jsr  WaitNMI                    ; F40F
    ldx  #$FF                       ; F412
    txs                             ; F414
    jmp  Reset                      ; F415

@skip:
    jsr  WaitNMI                    ; F418
    jsr  StopSoundWrapper           ; F41B
    jsr  WaitNMI                    ; F41E
    lda  song_before_battle         ; F421
    jsr  PlaySongWrapper            ; F424
    jsr  WaitNMI                    ; F427
    jsr  $6800                      ; F42A
    lda  battle_no_fadein           ; F42D
    bne  @skip2                     ; F430
    jsr  FadeIn                     ; F432
@skip2:
    lda  #$00                       ; F435
    sta  battle_no_fadein           ; F437
    pla                             ; F43A
    sta  $03                        ; F43B
    pla                             ; F43D
    sta  $02                        ; F43E
    rts                             ; F440

; copies stub; bank 04 entry 8003
CallBattle:
    pla                             ; F441
    sta  $40                        ; F442
    pla                             ; F444
    sta  $41                        ; F445
    ldx  #$30                       ; F447
@loop:
    lda  CallBattle_Skip,x                    ; F449
    sta  stub_0400,x                ; F44C
    dex                             ; F44F
    bpl  @loop                      ; F450
    jmp  stub_0400                  ; F452

CallBattle_Skip:
; copied to $0400 and run there
.scope
.org $0400
    lda  #$04                       ; F455 (RAM 0400)
    sta  M163_PRGLO                 ; F457 (RAM 0402)
    sta  zp_cur_bank                ; F45A (RAM 0405)
    lda  #$00                       ; F45C (RAM 0407)
    sta  $3F                        ; F45E (RAM 0409)
    jmp  BattleEntry                      ; F460 (RAM 040B)

.reloc
.endscope

; copies stub; bank 0E entry 8009
CallTitle:
    pla                             ; F463
    sta  $40                        ; F464
    pla                             ; F466
    sta  $41                        ; F467
    ldx  #$30                       ; F469
@loop:
    lda  CallTitle_Skip,x                    ; F46B
    sta  stub_0400,x                ; F46E
    dex                             ; F471
    bpl  @loop                      ; F472
    jmp  stub_0400                  ; F474

CallTitle_Skip:
; copied to $0400 and run there
.scope
.org $0400
    lda  #$0E                       ; F477 (RAM 0400)
    sta  M163_PRGLO                 ; F479 (RAM 0402)
    sta  zp_cur_bank                ; F47C (RAM 0405)
    lda  #$00                       ; F47E (RAM 0407)
    sta  $3F                        ; F480 (RAM 0409)
    jmp  TitleEntry                      ; F482 (RAM 040B)

.reloc
.endscope

; fade out
ShopVisit:
    jsr  StopActorAnim              ; F485
    lda  $0301                      ; F488
    tay                             ; F48B
    lda  FacingFromPose,y           ; F48C
    sta  $0301                      ; F48F
    jsr  FadeOut                    ; F492
    lda  zp_scroll_x                ; F495
    sta  $1D                        ; F497
    lda  zp_scroll_y                ; F499
    sta  $1E                        ; F49B
    lda  zp_ppuctrl                 ; F49D
    sta  $1C                        ; F49F
    jsr  CallShop                   ; F4A1
    jsr  WaitNMI                    ; F4A4
    jsr  $6800                      ; F4A7
    jsr  FadeIn                     ; F4AA
    rts                             ; F4AD

; 0400 stub -> 0E:8006
CallShop:
    pla                             ; F4AE
    sta  $40                        ; F4AF
    pla                             ; F4B1
    sta  $41                        ; F4B2
    ldx  #$30                       ; F4B4
@loop:
    lda  CallShop_Skip,x                    ; F4B6
    sta  stub_0400,x                ; F4B9
    dex                             ; F4BC
    bpl  @loop                      ; F4BD
    jmp  stub_0400                  ; F4BF

CallShop_Skip:
; copied to $0400 and run there
.scope
.org $0400
    lda  #$0E                       ; F4C2 (RAM 0400)
    sta  M163_PRGLO                 ; F4C4 (RAM 0402)
    sta  zp_cur_bank                ; F4C7 (RAM 0405)
    lda  #$00                       ; F4C9 (RAM 0407)
    sta  $3F                        ; F4CB (RAM 0409)
    jmp  ShopEntry                      ; F4CD (RAM 040B)

.reloc
.endscope

; fade out
FieldMenu:
    lda  #$00                       ; F4D0
    sta  $6F1D                      ; F4D2
    jsr  StopActorAnim              ; F4D5
    lda  $0301                      ; F4D8
    tay                             ; F4DB
    lda  FacingFromPose,y           ; F4DC
    sta  $0301                      ; F4DF
    jsr  FadeOut                    ; F4E2
    lda  zp_scroll_x                ; F4E5
    sta  $1D                        ; F4E7
    lda  zp_scroll_y                ; F4E9
    sta  $1E                        ; F4EB
    lda  zp_ppuctrl                 ; F4ED
    sta  $1C                        ; F4EF
    jsr  CallMenu                   ; F4F1
    jsr  WaitNMI                    ; F4F4
    jsr  $6800                      ; F4F7
    jsr  FadeIn                     ; F4FA
    lda  $6F1A                      ; F4FD
    cmp  #$FF                       ; F500
    bne  @done                      ; F502
    lda  #$00                       ; F504
    sta  $6F1A                      ; F506
    lda  $6F1C                      ; F509
    beq  @skip                      ; F50C
    lda  sel_id                     ; F50E
    sec                             ; F511
    sbc  #$11                       ; F512
    jsr  RemoveKeyItem                    ; F514
@skip:
    lda  $6F1B                      ; F517
    jsr  RunScript                  ; F51A
@done:
    rts                             ; F51D

; 0400 stub -> 0E:8000
CallMenu:
    pla                             ; F51E
    sta  $40                        ; F51F
    pla                             ; F521
    sta  $41                        ; F522
    ldx  #$30                       ; F524
@loop:
    lda  CallMenuStub,x                    ; F526
    sta  stub_0400,x                ; F529
    dex                             ; F52C
    bpl  @loop                      ; F52D
    jmp  stub_0400                  ; F52F

CallMenuStub:
; copied to $0400 and run there
.scope
.org $0400
    lda  #$0E                       ; F532 (RAM 0400)
    sta  M163_PRGLO                 ; F534 (RAM 0402)
    sta  zp_cur_bank                ; F537 (RAM 0405)
    lda  #$00                       ; F539 (RAM 0407)
    sta  $3F                        ; F53B (RAM 0409)
    jmp  Bank0EEntry0                      ; F53D (RAM 040B)

.reloc
.endscope

; unused: CallMenu copies 49 bytes (F532-F562) to 0400, so these and the start of FieldWalk land in 040E-0430 but never run
    .byte $FF,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00; F540
; d-pad walk (B held = double speed); carry = moved; else $20 = buttons >> 4
FieldWalk:
    lda  #$01                       ; F550
    sta  $3F                        ; F552
    lda  #$10                       ; F554
    sta  $40                        ; F556
    lda  zp_joy_prev                ; F558
    and  #$40                       ; F55A
    cmp  #$40                       ; F55C
    bne  @skip                      ; F55E
    asl  $3F                        ; F560
    lsr  $40                        ; F562
@skip:
    lda  zp_joy                     ; F564
    lsr  a                          ; F566
    jsr  WalkByJoypad                    ; F567
    rts                             ; F56A

; 0F for maps other than 00 (fix 12 makes it 01)
AnimTileBank:
    cpx  #$00                       ; F56B
    bne  @skip                      ; F56D
    lda  #$01                       ; F56F
    bne  @skip2                     ; F571
@skip:
    lda  #$0F                       ; F573
@skip2:
    sta  $0141                      ; F575
    rts                             ; F578

    .res 23, $00                                                    ; F579
SetVehicle:
    lda  vehicle                    ; F590
    cmp  #$01                       ; F593
    bne  @skip                      ; F595
    lda  (zp_script_lo),y           ; F597
    sta  vehicle                    ; F599
    lda  #$03                       ; F59C
    jsr  Far_PlaySong               ; F59E
    rts                             ; F5A1

@skip:
    lda  (zp_script_lo),y           ; F5A2
    sta  vehicle                    ; F5A4
    rts                             ; F5A7

    .byte $00,$00,$00,$00,$00,$00,$00,$00                           ; F5A8
; 0B while riding (6022 = 1)
MapSongFor:
    lda  vehicle                    ; F5B0
    cmp  #$01                       ; F5B3
    bne  @skip                      ; F5B5
    lda  #$0B                       ; F5B7
    rts                             ; F5B9

@skip:
    lda  MapSong,y                  ; F5BA
    rts                             ; F5BD

    .byte $00,$00                                                   ; F5BE
Script_BD:
    REQUIRE_A_BUTTON                        ; F5C0
    REQUIRE_FACING $03                      ; F5C1
    MSG_RANGE $0A, $7D, $06                 ; F5C3
    YESNO_CONTINUE $0A, $83, $01            ; F5C7
    MSG_RANGE $0A, $84, $01                 ; F5CB
    FADE_OUT                                ; F5CF
    PLACE_ACTOR $00, $08, $0040, $0040      ; F5D0
    WAIT $32                                ; F5D7
    FADE_IN                                 ; F5D9
    PLACE_ACTOR $0A, $05, $0040, $0010      ; F5DA
    OP_08 $0A, $40, $02                     ; F5E1
    FADE_IN                                 ; F5E5
    FADE_IN                                 ; F5E6
    FADE_IN                                 ; F5E7
    FADE_IN                                 ; F5E8
    BATTLE $20, $00, $11                    ; F5E9
    HIDE_ACTORS {$0A}                       ; F5ED
    FADE_IN                                 ; F5F0
    PLACE_ACTOR $0A, $05, $0040, $0010      ; F5F1
    OP_08 $0A, $40, $02                     ; F5F8
    FADE_IN                                 ; F5FC
    FADE_IN                                 ; F5FD
    FADE_IN                                 ; F5FE
    FADE_IN                                 ; F5FF
    BATTLE $17, $00, $11                    ; F600
    HIDE_ACTORS {$0A}                       ; F604
    FADE_IN                                 ; F607
    PLACE_ACTOR $0A, $05, $0040, $0010      ; F608
    OP_08 $0A, $40, $02                     ; F60F
    FADE_IN                                 ; F613
    FADE_IN                                 ; F614
    FADE_IN                                 ; F615
    FADE_IN                                 ; F616
    BATTLE $19, $00, $11                    ; F617
    HIDE_ACTORS {$0A}                       ; F61B
    FADE_IN                                 ; F61E
    PLACE_ACTOR $0A, $05, $0040, $0010      ; F61F
    OP_08 $0A, $40, $02                     ; F626
    FADE_IN                                 ; F62A
    FADE_IN                                 ; F62B
    FADE_IN                                 ; F62C
    FADE_IN                                 ; F62D
    BATTLE $18, $00, $11                    ; F62E
    HIDE_ACTORS {$0A}                       ; F632
    FADE_IN                                 ; F635
    PLACE_ACTOR $0A, $05, $0040, $0010      ; F636
    OP_08 $0A, $40, $02                     ; F63D
    FADE_IN                                 ; F641
    FADE_IN                                 ; F642
    FADE_IN                                 ; F643
    FADE_IN                                 ; F644
    BATTLE $13, $00, $11                    ; F645
    HIDE_ACTORS {$0A}                       ; F649
    FADE_IN                                 ; F64C
    PLACE_ACTOR $0A, $05, $0040, $0010      ; F64D
    OP_08 $0A, $40, $02                     ; F654
    FADE_IN                                 ; F658
    FADE_IN                                 ; F659
    FADE_IN                                 ; F65A
    FADE_IN                                 ; F65B
    BATTLE $15, $00, $11                    ; F65C
    HIDE_ACTORS {$0A}                       ; F660
    FADE_IN                                 ; F663
    PLACE_ACTOR $0A, $05, $0040, $0010      ; F664
    OP_08 $0A, $40, $02                     ; F66B
    FADE_IN                                 ; F66F
    FADE_IN                                 ; F670
    FADE_IN                                 ; F671
    FADE_IN                                 ; F672
    BATTLE $12, $00, $11                    ; F673
    HIDE_ACTORS {$0A}                       ; F677
    FADE_IN                                 ; F67A
    PLACE_ACTOR $0A, $05, $0040, $0010      ; F67B
    OP_08 $0A, $40, $02                     ; F682
    FADE_IN                                 ; F686
    FADE_IN                                 ; F687
    FADE_IN                                 ; F688
    FADE_IN                                 ; F689
    BATTLE $16, $00, $11                    ; F68A
    HIDE_ACTORS {$0A}                       ; F68E
    FADE_IN                                 ; F691
    PLACE_ACTOR $0A, $05, $0040, $0010      ; F692
    OP_08 $0A, $40, $02                     ; F699
    FADE_IN                                 ; F69D
    FADE_IN                                 ; F69E
    FADE_IN                                 ; F69F
    FADE_IN                                 ; F6A0
    BATTLE $10, $00, $11                    ; F6A1
    HIDE_ACTORS {$0A}                       ; F6A5
    FADE_IN                                 ; F6A8
    PLACE_ACTOR $0A, $05, $0040, $0010      ; F6A9
    OP_08 $0A, $40, $02                     ; F6B0
    FADE_IN                                 ; F6B4
    FADE_IN                                 ; F6B5
    FADE_IN                                 ; F6B6
    FADE_IN                                 ; F6B7
    BATTLE $14, $00, $12                    ; F6B8
    HIDE_ACTORS {$0A}                       ; F6BC
    PLACE_ACTOR $00, $08, $0090, $00B0      ; F6BF
    FADE_IN                                 ; F6C6
    FADE_IN                                 ; F6C7
    MSG_RANGE $0A, $86, $02                 ; F6C8
    GIVE_GIL $10, $27, $00                  ; F6CC
    MSG_RANGE $0A, $85, $01                 ; F6D0
    END_SCRIPT                              ; F6D4
Script_C0:
    REQUIRE_CLEAR $A7                       ; F6D5
    POS_TRIGGER $08, $0070, $0170, $30      ; F6D7
    SET_FLAG $A7                            ; F6DE
    WALK_TO_CELL $07, $0B                          ; F6E0
    OP_0F $00                               ; F6E3
    MOVE $80, $04                           ; F6E5
    PLACE_ACTOR $01, $02, $FFFF, $FFFF      ; F6E8
    OP_08 $01, $80, $01                     ; F6EF
    MSG_RANGE $07, $81, $01                 ; F6F3
    WAIT $32                                ; F6F7
    MSG_RANGE $07, $82, $01                 ; F6F9
    OP_08 $02, $40, $00                     ; F6FD
    MSG_RANGE $07, $83, $03                 ; F701
    OP_08 $02, $20, $00                     ; F705
    MSG_RANGE $07, $86, $02                 ; F709
    OP_08 $02, $40, $00                     ; F70D
    MSG_RANGE $07, $88, $03                 ; F711
    OP_08 $02, $20, $00                     ; F715
    MSG_RANGE $07, $8B, $02                 ; F719
    OP_08 $02, $40, $00                     ; F71D
    MSG_RANGE $07, $8D, $04                 ; F721
    OP_08 $02, $20, $00                     ; F725
    WAIT $32                                ; F729
    MSG_RANGE $07, $91, $02                 ; F72B
    OP_08 $02, $40, $00                     ; F72F
    MSG_RANGE $07, $93, $08                 ; F733
    BATTLE $17, $00, $00                    ; F737
    OP_08 $01, $80, $01                     ; F73B
    MSG_RANGE $07, $9B, $01                 ; F73F
    OP_08 $02, $80, $01                     ; F743
    MSG_RANGE $07, $9C, $03                 ; F747
    OP_08 $02, $10, $00                     ; F74B
    MSG_RANGE $07, $9F, $04                 ; F74F
    OP_08 $02, $20, $00                     ; F753
    MSG_RANGE $07, $A3, $02                 ; F757
    OP_08 $02, $40, $01                     ; F75B
    MSG_RANGE $07, $A5, $01                 ; F75F
    OP_08 $02, $80, $00                     ; F763
    WAIT $32                                ; F767
    MSG_RANGE $07, $A6, $01                 ; F769
    OP_08 $02, $80, $01                     ; F76D
    MSG_RANGE $07, $A7, $02                 ; F771
    OP_08 $02, $20, $00                     ; F775
    MSG_RANGE $07, $A9, $01                 ; F779
    OP_2A $02, $03                          ; F77D
    OP_16 $01, $02, $88                     ; F780
    HIDE_ACTORS {$02}                       ; F784
    OP_08 $01, $80, $01                     ; F787
    MSG_RANGE $07, $AA, $02                 ; F78B
    WAIT $32                                ; F78F
    OP_08 $00, $80, $03                     ; F791
    OP_08 $01, $40, $01                     ; F795
    HIDE_ACTORS {$01}                       ; F799
    GIVE_KEY_ITEM $14                       ; F79C
    OP_0E $00                               ; F79E
    END_SCRIPT                              ; F7A0
Script_52:
    REQUIRE_CLEAR $5F                       ; F7A1
    POS_TRIGGER $08, $0160, $00D0, $00      ; F7A3
    IF_CLEAR_RUN $08, $0D                   ; F7AA
    REQUIRE_ITEM $19, $53                   ; F7AD
    MSG_RANGE $04, $EE, $01                 ; F7B0
    END_SCRIPT                              ; F7B4
Script_53:
    MSG_RANGE $04, $EF, $01                 ; F7B5
    OP_08 $00, $10, $00                     ; F7B9
    END_SCRIPT                              ; F7BD
Script_88:
    MSG_RANGE $04, $EF, $01                 ; F7BE
    OP_08 $00, $40, $00                     ; F7C2
    END_SCRIPT                              ; F7C6
Script_6A:
    REQUIRE_CLEAR $6C                       ; F7C7
    POS_TRIGGER $05, $0180, $0130, $00      ; F7C9
    IF_CLEAR_RUN $08, $0D                   ; F7D0
    MSG_RANGE $04, $EF, $01                 ; F7D3
    OP_08 $00, $80, $01                     ; F7D7
    END_SCRIPT                              ; F7DB
Script_C5:
    REQUIRE_SET $AE                         ; F7DC
    REQUIRE_CLEAR $AF                       ; F7DE
    POS_TRIGGER $02, $0120, $0140, $04      ; F7E0
    WALK_TO_CELL $16, $1A                          ; F7E7
    SET_FLAG $AF                            ; F7EA
    OP_08 $00, $10, $03                     ; F7EC
    OP_08 $00, $80, $02                     ; F7F0
    WAIT $50                                ; F7F4
    MSG_RANGE $08, $3F, $04                 ; F7F6
    WAIT $50                                ; F7FA
    MSG_RANGE $08, $43, $01                 ; F7FC
    WAIT $AE                                ; F800
    WAIT $50                                ; F802
    MSG_RANGE $08, $44, $02                 ; F804
    WAIT $50                                ; F808
    MSG_RANGE $08, $46, $01                 ; F80A
    WAIT $AE                                ; F80E
    MSG_RANGE $08, $47, $01                 ; F810
    WAIT $50                                ; F814
    MSG_RANGE $08, $48, $01                 ; F816
    OP_08 $00, $10, $00                     ; F81A
    MSG_RANGE $08, $49, $03                 ; F81E
    WAIT $32                                ; F822
    OP_08 $00, $80, $00                     ; F824
    WAIT $50                                ; F828
    MSG_RANGE $08, $4C, $01                 ; F82A
    OP_08 $00, $20, $00                     ; F82E
    MSG_RANGE $08, $4D, $02                 ; F832
    WAIT $32                                ; F836
    MSG_RANGE $08, $4F, $01                 ; F838
    OP_08 $01, $20, $00                     ; F83C
    PLACE_ACTOR $02, $02, $00E0, $0180      ; F840
    OP_08 $02, $10, $06                     ; F847
    MSG_RANGE $08, $50, $04                 ; F84B
    PARTY_ADD $04, $05                      ; F84F
    HIDE_ACTORS {$01, $03, $04, $05, $09}   ; F852
    OP_08 $02, $20, $06                     ; F859
    HIDE_ACTORS {$02}                       ; F85D
    OP_08 $00, $40, $02                     ; F860
    OP_08 $00, $20, $00                     ; F864
    PLACE_ACTOR $02, $05, $0050, $01A0      ; F868
    END_SCRIPT                              ; F86F
Script_CA:
    REQUIRE_CLEAR $B3                       ; F870
    POS_TRIGGER $08, $0060, $0050, $10      ; F872
    SET_FLAG $B3                            ; F879
    PLACE_ACTOR $02, $0B, $FFFF, $FFFF      ; F87B
    OP_08 $02, $20, $01                     ; F882
    OP_08 $02, $10, $00                     ; F886
    PLACE_ACTOR $01, $05, $FFFF, $FFFF      ; F88A
    OP_08 $01, $40, $01                     ; F891
    OP_08 $01, $80, $00                     ; F895
    MSG_RANGE $08, $5E, $06                 ; F899
    BATTLE $19, $00, $00                    ; F89D
    OP_08 $00, $40, $00                     ; F8A1
    MSG_RANGE $08, $64, $03                 ; F8A5
    OP_08 $02, $10, $01                     ; F8A9
    HIDE_ACTORS {$02}                       ; F8AD
    OP_08 $01, $80, $01                     ; F8B0
    HIDE_ACTORS {$01}                       ; F8B4
    OP_08 $00, $80, $02                     ; F8B7
    TAKE_DOOR $01                           ; F8BB
    END_SCRIPT                              ; F8BD
Script_D1:
    REQUIRE_SET $B9                         ; F8BE
    REQUIRE_CLEAR $BA                       ; F8C0
    POS_TRIGGER $08, $0010, $0180, $10      ; F8C2
    SET_FLAG $BA                            ; F8C9
    WALK_TO_CELL $02, $00                          ; F8CB
    PLACE_ACTOR $05, $02, $FFFF, $FFFF      ; F8CE
    OP_08 $05, $20, $01                     ; F8D5
    OP_08 $05, $80, $01                     ; F8D9
    OP_08 $05, $10, $00                     ; F8DD
    PLACE_ACTOR $03, $08, $0010, $0180      ; F8E1
    MSG_RANGE $08, $B3, $02                 ; F8E8
    PLACE_ACTOR $04, $02, $0010, $0290      ; F8EC
    OP_08 $04, $10, $01                     ; F8F3
    OP_08 $00, $40, $00                     ; F8F7
    OP_08 $04, $80, $00                     ; F8FB
    OP_08 $05, $40, $00                     ; F8FF
    OP_08 $03, $20, $00                     ; F903
    MSG_RANGE $08, $B5, $09                 ; F907
    OP_08 $04, $20, $01                     ; F90B
    OP_08 $04, $40, $00                     ; F90F
    HIDE_ACTORS {$04}                       ; F913
    OP_08 $00, $40, $00                     ; F916
    WAIT $32                                ; F91A
    MSG_RANGE $08, $BE, $01                 ; F91C
    HIDE_ACTORS {$03}                       ; F920
    HIDE_ACTORS {$05}                       ; F923
    END_SCRIPT                              ; F926
Script_DD:
    REQUIRE_SET $C8                         ; F927
    REQUIRE_CLEAR $C9                       ; F929
    POS_TRIGGER $08, $0060, $0230, $30      ; F92B
    SET_FLAG $C9                            ; F932
    WALK_TO_CELL $07, $1B                          ; F934
    PLACE_ACTOR $01, $02, $FFFF, $FFFF      ; F937
    OP_08 $01, $10, $01                     ; F93E
    OP_08 $01, $80, $00                     ; F942
    OP_0E $01                               ; F946
    WALK_AS_PLAYER $00, $80, $03                     ; F948
    OP_0F $01                               ; F94C
    MSG_RANGE $0B, $08, $02                 ; F94E
    WAIT $32                                ; F952
    OP_08 $02, $40, $00                     ; F954
    MSG_RANGE $0B, $0A, $04                 ; F958
    WAIT $32                                ; F95C
    OP_08 $02, $20, $00                     ; F95E
    MSG_RANGE $0B, $0E, $02                 ; F962
    GIVE_KEY_ITEM $15                       ; F966
    OP_08 $02, $40, $00                     ; F968
    MSG_RANGE $0B, $10, $04                 ; F96C
    WAIT $32                                ; F970
    OP_08 $02, $80, $00                     ; F972
    WAIT $32                                ; F976
    OP_08 $02, $10, $01                     ; F978
    WAIT $32                                ; F97C
    OP_08 $02, $10, $01                     ; F97E
    WAIT $32                                ; F982
    OP_08 $02, $80, $00                     ; F984
    WAIT $20                                ; F988
    OP_08 $02, $40, $00                     ; F98A
    WAIT $20                                ; F98E
    OP_08 $02, $20, $00                     ; F990
    WAIT $32                                ; F994
    OP_08 $01, $40, $00                     ; F996
    OP_08 $00, $10, $00                     ; F99A
    MSG_RANGE $0B, $14, $03                 ; F99E
    OP_08 $00, $80, $03                     ; F9A2
    WAIT $32                                ; F9A6
    TAKE_DOOR $00                           ; F9A8
    END_SCRIPT                              ; F9AA
Script_DE:
    REQUIRE_SET $CA                         ; F9AB
    REQUIRE_CLEAR $CB                       ; F9AD
    POS_TRIGGER $08, $0010, $0080, $00      ; F9AF
    WALK_TO_CELL $08, $08                          ; F9B6
    SET_FLAG $CB                            ; F9B9
    OP_08 $00, $80, $00                     ; F9BB
    PLACE_ACTOR $01, $02, $FFFF, $FFFF      ; F9BF
    OP_08 $01, $10, $01                     ; F9C6
    OP_08 $01, $80, $00                     ; F9CA
    PLACE_ACTOR $02, $0B, $FFFF, $FFFF      ; F9CE
    OP_08 $02, $20, $01                     ; F9D5
    OP_08 $02, $80, $00                     ; F9D9
    MSG_RANGE $0B, $1A, $03                 ; F9DD
    OP_08 $03, $40, $00                     ; F9E1
    MSG_RANGE $0B, $1D, $03                 ; F9E5
    OP_08 $03, $80, $00                     ; F9E9
    MSG_RANGE $0B, $20, $03                 ; F9ED
    WAIT $30                                ; F9F1
    OP_08 $03, $40, $00                     ; F9F3
    MSG_RANGE $0B, $23, $05                 ; F9F7
    OP_08 $03, $80, $00                     ; F9FB
    MSG_RANGE $0B, $28, $02                 ; F9FF
    OP_08 $00, $80, $01                     ; FA03
    MSG_RANGE $0B, $2A, $01                 ; FA07
    FADE_IN                                 ; FA0B
    FADE_IN                                 ; FA0C
    FADE_IN                                 ; FA0D
    FADE_OUT                                ; FA0E
    HIDE_ACTORS {$03}                       ; FA0F
    WAIT $20                                ; FA12
    FADE_IN                                 ; FA14
    OP_08 $00, $10, $00                     ; FA15
    WAIT $0F                                ; FA19
    OP_08 $00, $20, $00                     ; FA1B
    WAIT $0F                                ; FA1F
    OP_08 $00, $80, $00                     ; FA21
    MSG_RANGE $0B, $2B, $02                 ; FA25
    WAIT $0F                                ; FA29
    FADE_IN                                 ; FA2B
    FADE_IN                                 ; FA2C
    FADE_IN                                 ; FA2D
    FADE_OUT                                ; FA2E
    WAIT $10                                ; FA2F
    FADE_IN                                 ; FA31
    WAIT $30                                ; FA32
    OP_08 $00, $80, $01                     ; FA34
    MSG_RANGE $0B, $2D, $02                 ; FA38
    WAIT $60                                ; FA3C
    MSG_RANGE $0B, $2F, $01                 ; FA3E
    OP_08 $02, $80, $02                     ; FA42
    OP_08 $02, $10, $00                     ; FA46
    OP_08 $01, $80, $02                     ; FA4A
    OP_08 $01, $20, $00                     ; FA4E
    MSG_RANGE $0B, $30, $01                 ; FA52
    WAIT $30                                ; FA56
    OP_08 $00, $40, $00                     ; FA58
    OP_08 $00, $10, $00                     ; FA5C
    OP_2A $00, $03                          ; FA60
    WAIT $40                                ; FA63
    MSG_RANGE $0B, $31, $02                 ; FA65
    WAIT $50                                ; FA69
    FADE_IN                                 ; FA6B
    FADE_IN                                 ; FA6C
    FADE_IN                                 ; FA6D
    OP_2A $00, $03                          ; FA6E
    OP_08 $00, $40, $01                     ; FA71
    OP_08 $01, $40, $00                     ; FA75
    OP_08 $02, $40, $00                     ; FA79
    MSG_RANGE $0B, $33, $02                 ; FA7D
    OP_08 $00, $80, $00                     ; FA81
    MSG_RANGE $0B, $35, $05                 ; FA85
    OP_08 $00, $10, $02                     ; FA89
    OP_08 $00, $80, $00                     ; FA8D
    MSG_RANGE $0B, $3A, $01                 ; FA91
    OP_08 $01, $10, $02                     ; FA95
    OP_08 $01, $80, $00                     ; FA99
    OP_08 $02, $10, $02                     ; FA9D
    OP_08 $02, $80, $00                     ; FAA1
    MSG_RANGE $0B, $3B, $02                 ; FAA5
    OP_08 $02, $10, $00                     ; FAA9
    OP_08 $01, $20, $00                     ; FAAD
    MSG_RANGE $0B, $3D, $02                 ; FAB1
    OP_18 $04, $04, $04, $04, $04, $04      ; FAB5
    OP_08 $00, $40, $00                     ; FABC
    MSG_RANGE $0B, $3F, $01                 ; FAC0
    OP_08 $02, $40, $00                     ; FAC4
    OP_08 $01, $40, $00                     ; FAC8
    MSG_RANGE $0B, $40, $01                 ; FACC
    BATTLE $21, $00, $FE                    ; FAD0
    HIDE_ACTORS {$03}                       ; FAD4
    FADE_IN                                 ; FAD7
    OP_08 $00, $10, $03                     ; FAD8
    OP_08 $01, $10, $02                     ; FADC
    OP_08 $02, $40, $02                     ; FAE0
    OP_08 $02, $10, $04                     ; FAE4
    MSG_RANGE $0B, $41, $06                 ; FAE8
    OP_18 $04, $04, $04, $04, $04, $04      ; FAEC
    MSG_RANGE $0B, $47, $01                 ; FAF3
    OP_08 $02, $20, $03                     ; FAF7
    MSG_RANGE $0B, $48, $02                 ; FAFB
    OP_08 $02, $10, $03                     ; FAFF
    OP_08 $02, $80, $00                     ; FB03
    OP_08 $00, $40, $00                     ; FB07
    OP_08 $01, $40, $00                     ; FB0B
    MSG_RANGE $0B, $4A, $0C                 ; FB0F
    PLACE_ACTOR $04, $02, $FFFF, $FFFF      ; FB13
    OP_08 $04, $20, $02                     ; FB1A
    OP_08 $04, $10, $00                     ; FB1E
    OP_08 $00, $20, $00                     ; FB22
    OP_08 $01, $20, $00                     ; FB26
    OP_08 $02, $20, $00                     ; FB2A
    MSG_RANGE $0B, $56, $05                 ; FB2E
    OP_08 $01, $40, $01                     ; FB32
    HIDE_ACTORS {$01}                       ; FB36
    OP_08 $02, $80, $01                     ; FB39
    HIDE_ACTORS {$02}                       ; FB3D
    OP_08 $00, $40, $01                     ; FB40
    OP_08 $00, $20, $0C                     ; FB44
    PARTY_REMOVE $05                        ; FB48
    OP_08 $00, $40, $02                     ; FB4A
    TAKE_DOOR $00                           ; FB4E
    END_SCRIPT                              ; FB50
Script_08:
    REQUIRE_CLEAR $08                       ; FB51
    POS_TRIGGER $08, $0060, $0080, $20      ; FB53
    WALK_TO_CELL $07, $06                          ; FB5A
    PLACE_ACTOR $01, $0B, $0070, $0060      ; FB5D
    OP_08 $01, $20, $01                     ; FB64
    OP_08 $01, $80, $00                     ; FB68
    MSG_RANGE $00, $1A, $03                 ; FB6C
    FADE_OUT                                ; FB70
    WAIT $32                                ; FB71
    FADE_IN                                 ; FB73
    MSG_RANGE $00, $1D, $01                 ; FB74
    FADE_IN                                 ; FB78
    FADE_IN                                 ; FB79
    FADE_IN                                 ; FB7A
    FADE_IN                                 ; FB7B
    OP_08 $00, $40, $01                     ; FB7C
    OP_08 $00, $20, $00                     ; FB80
    WAIT $12                                ; FB84
    OP_08 $00, $10, $00                     ; FB86
    WAIT $12                                ; FB8A
    OP_08 $00, $20, $00                     ; FB8C
    WAIT $12                                ; FB90
    OP_08 $00, $10, $00                     ; FB92
    WAIT $12                                ; FB96
    OP_08 $00, $40, $00                     ; FB98
    OP_08 $01, $40, $00                     ; FB9C
    MSG_RANGE $00, $1E, $01                 ; FBA0
    OP_08 $00, $80, $00                     ; FBA4
    MSG_RANGE $00, $1F, $02                 ; FBA8
    OP_08 $00, $80, $01                     ; FBAC
    OP_08 $01, $80, $00                     ; FBB0
    MSG_RANGE $00, $21, $01                 ; FBB4
    FADE_IN                                 ; FBB8
    FADE_IN                                 ; FBB9
    FADE_IN                                 ; FBBA
    FADE_IN                                 ; FBBB
    MSG_RANGE $00, $22, $01                 ; FBBC
    PLACE_ACTOR $02, $00, $0070, $0050      ; FBC0
    WAIT $32                                ; FBC7
    BATTLE $03, $00, $00                    ; FBC9
    HIDE_ACTORS {$02}                       ; FBCD
    MSG_RANGE $00, $23, $01                 ; FBD0
    OP_18 $03, $05, $04, $04, $04, $04      ; FBD4
    FADE_OUT                                ; FBDB
    WAIT $14                                ; FBDC
    TAKE_DOOR $00                           ; FBDE
    END_SCRIPT                              ; FBE0
; hack's event (E7 on map 8F)
Event67_RestorePoint:
    POS_TRIGGER $08, $0090, $0220, $00      ; FBE1
    OP_08 $07, $10, $00                     ; FBE8
    MSG_RANGE $0A, $C3, $02                 ; FBEC
    OP_30                                   ; FBF0
    FADE_OUT                                ; FBF1
    OP_31 $00                               ; FBF2
    WAIT $32                                ; FBF4
    FADE_IN                                 ; FBF6
    MSG_RANGE $0A, $C5, $01                 ; FBF7
    END_SCRIPT                              ; FBFB
    .byte $FF,$30,$30,$FF                                           ; FBFC

; ---- fixed from $FC00 on (segment BANK00_FIXED, placed by src/ff7.cfg): the far-call page, reset code, boot stub, vectors
.segment "BANK00_FIXED"
; Far_* stubs: after `sta M163_PRGLO` the CPU goes on at the next address in the bank just selected (03 here, whose copy of
; this page continues with the real call and switches back), so the bytes that follow are never run in this bank and stay .byte;
; only the final rts (reached back in this bank) runs here.

Far_Sub8405:
    lda  #$03                       ; FC00
    sta  M163_PRGLO                 ; FC02
    .byte $A9,$03,$8D,$29,$01,$20,$00,$FC,$A9,$00,$8D,$29,$01,$A9,$00,$8D; FC05
    .byte $00,$50                                                   ; FC15
    rts                             ; FC17

Far_SoundUpdate:
    lda  #$03                       ; FC18
    sta  M163_PRGLO                 ; FC1A
    .byte $20,$18,$FC,$A9,$00,$8D,$00,$50                           ; FC1D
    rts                             ; FC25

Far_PlaySong:
    pha                             ; FC26
    lda  #$03                       ; FC27
    sta  M163_PRGLO                 ; FC29
    .byte $68,$20,$26,$FC,$A9,$00,$8D,$00,$50                       ; FC2C
    rts                             ; FC35

Far_StopSound:
    lda  #$03                       ; FC36
    sta  M163_PRGLO                 ; FC38
    .byte $20,$36,$FC,$A9,$00,$8D,$00,$50                           ; FC3B
    rts                             ; FC43

Far_Sub814A:
    lda  #$03                       ; FC44
    sta  M163_PRGLO                 ; FC46
    .byte $A9,$03,$8D,$29,$01,$20,$44,$FC,$A9,$00,$8D,$29,$01,$A9,$00,$8D; FC49
    .byte $00,$50                                                   ; FC59
    rts                             ; FC5B

Far_ReadJoypad:
    lda  #$03                       ; FC5C
    sta  M163_PRGLO                 ; FC5E
    .byte $20,$5C,$FC,$A9,$00,$8D,$00,$50                           ; FC61
    rts                             ; FC69

Far_ActorAnimTick:
    lda  #$03                       ; FC6A
    sta  M163_PRGLO                 ; FC6C
    .byte $20,$6A,$FC,$A9,$00,$8D,$00,$50                           ; FC6F
    rts                             ; FC77

Far_SubFC78:
    lda  #$03                       ; FC78
    sta  M163_PRGLO                 ; FC7A
    lda  #$03                       ; FC7D
    sta  $0119                      ; FC7F
    jsr  Far_SubFC78                ; FC82
    lda  #$00                       ; FC85
    sta  $0119                      ; FC87
    lda  #$00                       ; FC8A
    sta  M163_PRGLO                 ; FC8C
    rts                             ; FC8F

Far_SubCD97:
    lda  #$03                       ; FC90
    sta  M163_PRGLO                 ; FC92
    .byte $A9,$03,$8D,$19,$01,$8D,$09,$01,$20,$90,$FC,$A9,$00,$8D,$19,$01; FC95
    .byte $8D,$09,$01,$A9,$00,$8D,$00,$50                           ; FCA5
    rts                             ; FCAD

Far_SubC689:
    lda  #$03                       ; FCAE
    sta  M163_PRGLO                 ; FCB0
    .byte $A9,$03,$8D,$19,$01,$8D,$09,$01,$20,$AE,$FC,$A9,$00,$8D,$19,$01; FCB3
    .byte $8D,$09,$01,$A9,$00,$8D,$00,$50                           ; FCC3
    rts                             ; FCCB

Far_SubC8E3:
    lda  #$03                       ; FCCC
    sta  M163_PRGLO                 ; FCCE
    .byte $A9,$03,$8D,$19,$01,$8D,$09,$01,$20,$CC,$FC,$A9,$00,$8D,$19,$01; FCD1
    .byte $8D,$09,$01,$A9,$00,$8D,$00,$50                           ; FCE1
    rts                             ; FCE9

Far_SubD13A:
    lda  #$03                       ; FCEA
    sta  M163_PRGLO                 ; FCEC
    .byte $A9,$03,$8D,$19,$01,$8D,$09,$01,$20,$EA,$FC,$A9,$00,$8D,$19,$01; FCEF
    .byte $8D,$09,$01,$A9,$00,$8D,$00,$50                           ; FCFF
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
    .byte $20,$08,$FD,$20,$36,$EA,$68,$8D,$49,$01,$68,$8D,$41,$01,$A9,$00; FD2A
    .byte $8D,$19,$01,$8D,$09,$01,$8D,$39,$01,$8D,$29,$01,$A9,$00,$8D,$00; FD3A
    .byte $50                                                       ; FD4A
    rts                             ; FD4B

FarOptionBox:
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
    jsr  FarOptionBox               ; FD6E
    sta  $0D                        ; FD71
    jsr  WaitNMI                    ; FD73
    pla                             ; FD76
    sta  $0149                      ; FD77
    pla                             ; FD7A
    sta  $0141                      ; FD7B
    lda  #$00                       ; FD7E
    sta  $0119                      ; FD80
    sta  $0109                      ; FD83
    sta  $0139                      ; FD86
    sta  $0129                      ; FD89
    lda  #$00                       ; FD8C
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
    lda  #$00                       ; FDC6
    sta  $0119                      ; FDC8
    sta  $0109                      ; FDCB
    sta  $0139                      ; FDCE
    sta  $0129                      ; FDD1
    lda  #$00                       ; FDD4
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
    lda  #$00                       ; FE0C
    sta  $0119                      ; FE0E
    sta  $0109                      ; FE11
    sta  $0139                      ; FE14
    sta  $0129                      ; FE17
    lda  #$00                       ; FE1A
    sta  M163_PRGLO                 ; FE1C
    rts                             ; FE1F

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
    .byte $20,$20,$FE,$20,$36,$EA,$A9,$00,$8D,$19,$01,$8D,$09,$01,$8D,$39; FE3A
    .byte $01,$8D,$29,$01,$A9,$00,$85,$4F,$A9,$00,$8D,$00,$50       ; FE4A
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
    .byte $20,$58,$FE,$20,$36,$EA,$A9,$00,$8D,$19,$01,$8D,$09,$01,$8D,$39; FE72
    .byte $01,$8D,$29,$01,$A9,$00,$85,$4F,$A9,$00,$8D,$00,$50       ; FE82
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
    lda  #$00                       ; FECA
    sta  M163_PRGLO                 ; FECC
    rts                             ; FECF

Far_Sub9CFD:
    lda  #$03                       ; FED0
    sta  M163_PRGLO                 ; FED2
    .byte $20,$D0,$FE,$A9,$00,$8D,$00,$50                           ; FED5
    rts                             ; FEDD

Far_PlaySfx:
    pha                             ; FEDE
    lda  #$03                       ; FEDF
    sta  M163_PRGLO                 ; FEE1
    pla                             ; FEE4
    jsr  Far_PlaySfx                ; FEE5
    lda  #$00                       ; FEE8
    sta  M163_PRGLO                 ; FEEA
    rts                             ; FEED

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
    jsr  TakeDoorRecord                    ; FF07
    rts                             ; FF0A

    lda  #$00                       ; FF0B
    sta  $0119                      ; FF0D
    sta  $0109                      ; FF10
    sta  $0139                      ; FF13
    sta  $0129                      ; FF16
    lda  #$00                       ; FF19
    sta  zp_cur_bank                ; FF1B
    lda  #$00                       ; FF1D
    sta  M163_PRGLO                 ; FF1F
    jmp  ContinueGame               ; FF22

    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$FF,$FF               ; FF25
; hack's event (run as E4 on map 8F): sets flag FD
Event64_SaveWarning:
    REQUIRE_CLEAR $FD                       ; FF30
    POS_TRIGGER $08, $0080, $0270, $00      ; FF32
    SET_FLAG $FD                            ; FF39
    MSG_RANGE $0A, $9C, $01                 ; FF3B
    END_SCRIPT                              ; FF3F
    .byte $FF                                                       ; FF40
; in padding after event 64
Script_F2:
    REQUIRE_SET $AF                         ; FF41
    REQUIRE_CLEAR $B0                       ; FF43
    POS_TRIGGER $08, $0130, $0190, $30      ; FF45
    SET_FLAG $B0                            ; FF4C
    WALK_TO_CELL $11, $18                          ; FF4E
    WALK_AS_PLAYER $00, $20, $0A                     ; FF51
    WALK_AS_PLAYER $00, $40, $04                     ; FF55
    WALK_AS_PLAYER $00, $20, $09                     ; FF59
    SET_FLAG $B0                            ; FF5D
    PLACE_ACTOR $01, $0B, $FFFF, $FFFF      ; FF5F
    OP_08 $01, $10, $01                     ; FF66
    OP_08 $01, $80, $00                     ; FF6A
    OP_08 $00, $80, $00                     ; FF6E
    MSG_RANGE $08, $54, $04                 ; FF72
    OP_08 $01, $20, $00                     ; FF76
    OP_0E $01                               ; FF7A
    OP_16 $00, $01, $82                     ; FF7C
    OP_08 $01, $80, $00                     ; FF80
    OP_16 $00, $01, $88                     ; FF84
    TAKE_DOOR $00                           ; FF88
    END_SCRIPT                              ; FF8A
; hack's event (E6 on map 41)
Event66_Keystone:
    POS_TRIGGER $08, $0060, $0150, $30      ; FF8B
    MSG_RANGE $0A, $BB, $08                 ; FF92
    END_SCRIPT                              ; FF96
; bugfix patch only (fix 23): ADC $19 / AND #$0F / CMP $9F
EdgeFixX:
    .byte $30,$30,$30,$30,$30,$30,$30                               ; FF97
; bugfix patch only (fix 23): ADC $1B / wrap >= $0F / CMP $A1
EdgeFixY:
    .byte $30,$30,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00       ; FF9E
Event_00:
    REQUIRE_A_BUTTON                        ; FFAB
    REQUIRE_VEHICLE $02                     ; FFAC
    OP_3C $06                               ; FFAE
    PLACE_ACTOR $02, $08, $FFFF, $FFFF      ; FFB0
    OP_2A $00, $02                          ; FFB7
    SET_VEHICLE $00                         ; FFBA
    PARK_VEHICLE $02                        ; FFBC
    OP_3E                                   ; FFBE
    END_SCRIPT                              ; FFBF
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

Vectors_B00:
    .word NMI_b00, Reset, IRQ_b00                                   ; FFFA
