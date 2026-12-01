; Bank 04  (file offset $020010)
; first written by tools/make_src.py (code/data split by tools/trace_code.py, data layouts by tools/src_data.py);
; edited by hand since. Address comments are where a line was in the original ROM
.include "ram.inc"
.include "macros.inc"
.export BattleEntry, NmiFlushVramQueue
.import AnimGfxTable, Bank05Tables, D8004_B01, FontChr, EncReplace_AE00, EncReplace_B600, EncPageByMap, MenuGroups
.segment "BANK04"

    jmp  AnimAttrBits_Tail                      ; 8000

BattleEntry:
    jmp  BattleMain                 ; 8003

; result = rand(n) n in B0/B1
Rand:
    txa                             ; 8006
    pha                             ; 8007
    lda  zp_math_a_lo               ; 8008
    pha                             ; 800A
    lda  zp_math_a_hi               ; 800B
    pha                             ; 800D
    lda  zp_rng_lo                  ; 800E
    sta  zp_math_a_lo               ; 8010
    lda  zp_rng_hi                  ; 8012
    sta  zp_math_a_hi               ; 8014
    lda  #$83                       ; 8016
    sta  zp_math_b_lo               ; 8018
    lda  #$03                       ; 801A
    sta  zp_math_b_hi               ; 801C
    jsr  Mul16Signed                    ; 801E
    lda  #$7F                       ; 8021
    and  zp_math_a_hi               ; 8023
    sta  zp_math_a_hi               ; 8025
    sta  zp_rng_hi                  ; 8027
    lda  zp_math_a_lo               ; 8029
    sta  zp_rng_lo                  ; 802B
    pla                             ; 802D
    sta  zp_math_b_hi               ; 802E
    pla                             ; 8030
    sta  zp_math_b_lo               ; 8031
    jsr  Mul16Signed                    ; 8033
    asl  zp_math_a_hi               ; 8036
    rol  zp_prod_2                  ; 8038
    rol  zp_prod_3                  ; 803A
    lda  zp_prod_2                  ; 803C
    sta  zp_math_a_lo               ; 803E
    lda  zp_prod_3                  ; 8040
    sta  zp_math_a_hi               ; 8042
    pla                             ; 8044
    tax                             ; 8045
    rts                             ; 8046

MulClearProduct:
    lda  #$00                       ; 8047
    ldx  #$04                       ; 8049
@loop:
    sta  zp_rng_hi,x                ; 804B
    dex                             ; 804D
    bne  @loop                      ; 804E
    rts                             ; 8050

Mul16Signed:
    jsr  MulClearProduct                    ; 8051
    jsr  MulSigns                    ; 8054
    pha                             ; 8057
    ldx  #$10                       ; 8058
    clc                             ; 805A
@loop:
    ror  zp_math_a_hi               ; 805B
    ror  zp_math_a_lo               ; 805D
    bcc  @skip                      ; 805F
    clc                             ; 8061
    lda  zp_prod_2                  ; 8062
    adc  zp_math_b_lo               ; 8064
    sta  zp_prod_2                  ; 8066
    lda  zp_prod_3                  ; 8068
    adc  zp_math_b_hi               ; 806A
    sta  zp_prod_3                  ; 806C
@skip:
    ror  zp_prod_3                  ; 806E
    ror  zp_prod_2                  ; 8070
    ror  zp_prod_1                  ; 8072
    ror  zp_prod_0                  ; 8074
    dex                             ; 8076
    bne  @loop                      ; 8077
    lda  zp_prod_0                  ; 8079
    sta  zp_math_a_lo               ; 807B
    lda  zp_prod_1                  ; 807D
    sta  zp_math_a_hi               ; 807F
    pla                             ; 8081
    beq  @done                      ; 8082
    jmp  NegB0                    ; 8084

@done:
    rts                             ; 8087

MulSigns:
    lda  #$00                       ; 8088
    sta  zp_prod_0                  ; 808A
    lda  zp_math_a_hi               ; 808C
    bpl  @skip                      ; 808E
    jsr  NegB0                    ; 8090
    lda  #$FF                       ; 8093
    sta  zp_prod_0                  ; 8095
@skip:
    lda  zp_math_b_hi               ; 8097
    bpl  @skip2                     ; 8099
    jsr  NegB2                    ; 809B
    lda  #$FF                       ; 809E
    sec                             ; 80A0
    sbc  zp_prod_0                  ; 80A1
    sta  zp_prod_0                  ; 80A3
@skip2:
    lda  zp_prod_0                  ; 80A5
    rts                             ; 80A7

NegB0:
    sec                             ; 80A8
    lda  #$00                       ; 80A9
    sbc  zp_math_a_lo               ; 80AB
    sta  zp_math_a_lo               ; 80AD
    lda  #$00                       ; 80AF
    sbc  zp_math_a_hi               ; 80B1
    sta  zp_math_a_hi               ; 80B3
    rts                             ; 80B5

NegB2:
    sec                             ; 80B6
    lda  #$00                       ; 80B7
    sbc  zp_math_b_lo               ; 80B9
    sta  zp_math_b_lo               ; 80BB
    lda  #$00                       ; 80BD
    sbc  zp_math_b_hi               ; 80BF
    sta  zp_math_b_hi               ; 80C1
    rts                             ; 80C3

LoadFontTiles:
    jsr  WaitNMI                    ; 80C4
    lda  #<(FontChr+752)              ; 80C7
    sta  $02                        ; 80C9
    lda  #>(FontChr+752)              ; 80CB
    sta  $03                        ; 80CD
    lda  #$0F                       ; 80CF
    sta  $0141                      ; 80D1
    lda  zp_cur_bank                ; 80D4
    sta  $0149                      ; 80D6
    ldy  #$00                       ; 80D9
    ldx  #$01                       ; 80DB
    lda  #$50                       ; 80DD
    sta  vram_queue,x               ; 80DF
    lda  #$0F                       ; 80E2
    inx                             ; 80E4
    sta  vram_queue,x               ; 80E5
    lda  #$60                       ; 80E8
    inx                             ; 80EA
    sta  vram_queue,x               ; 80EB
    jsr  CopyFontTiles                    ; 80EE
    lda  #$01                       ; 80F1
    sta  vram_queue                 ; 80F3
    lda  #$FF                       ; 80F6
    sta  zp_vram_queue_on           ; 80F8
    jsr  WaitNMI                    ; 80FA
    lda  #<(FontChr+832)              ; 80FD
    sta  $02                        ; 80FF
    lda  #>(FontChr+832)              ; 8101
    sta  $03                        ; 8103
    ldy  #$00                       ; 8105
    ldx  #$01                       ; 8107
    lda  #$50                       ; 8109
    sta  vram_queue,x               ; 810B
    lda  #$0F                       ; 810E
    inx                             ; 8110
    sta  vram_queue,x               ; 8111
    lda  #$B0                       ; 8114
    inx                             ; 8116
    sta  vram_queue,x               ; 8117
    jsr  CopyFontTiles                    ; 811A
    lda  #$01                       ; 811D
    sta  vram_queue                 ; 811F
    lda  #$FF                       ; 8122
    sta  zp_vram_queue_on           ; 8124
    jsr  WaitNMI                    ; 8126
    rts                             ; 8129

CopyFontTiles:
    lda  #$05                       ; 812A
    sta  $6A                        ; 812C
@loop:
    tya                             ; 812E
    pha                             ; 812F
    lda  #$08                       ; 8130
    sta  $69                        ; 8132
@loop2:
    jsr  FarRead_Text               ; 8134
    sta  $8D                        ; 8137
    lda  $0618                      ; 8139
    jsr  FontPlane                    ; 813C
    inx                             ; 813F
    sta  vram_queue,x               ; 8140
    iny                             ; 8143
    dec  $69                        ; 8144
    bne  @loop2                     ; 8146
    pla                             ; 8148
    tay                             ; 8149
    lda  #$08                       ; 814A
    sta  $69                        ; 814C
@loop3:
    jsr  FarRead_Text               ; 814E
    sta  $8D                        ; 8151
    lda  $0619                      ; 8153
    jsr  FontPlane                    ; 8156
    inx                             ; 8159
    sta  vram_queue,x               ; 815A
    iny                             ; 815D
    dec  $69                        ; 815E
    bne  @loop3                     ; 8160
    tya                             ; 8162
    clc                             ; 8163
    adc  #$08                       ; 8164
    tay                             ; 8166
    dec  $6A                        ; 8167
    bne  @loop                      ; 8169
    rts                             ; 816B

FontPlane:
    beq  @skip                      ; 816C
    cmp  #$01                       ; 816E
    beq  @skip2                     ; 8170
    cmp  #$02                       ; 8172
    beq  @skip3                     ; 8174
    cmp  #$03                       ; 8176
    beq  @skip4                     ; 8178
@skip:
    lda  #$00                       ; 817A
    rts                             ; 817C

@skip2:
    lda  $8D                        ; 817D
    rts                             ; 817F

@skip3:
    lda  $8D                        ; 8180
    eor  #$FF                       ; 8182
    rts                             ; 8184

@skip4:
    lda  #$FF                       ; 8185
    rts                             ; 8187

DrawBigNumber:
    jsr  NumberDigits                    ; 8188
    lda  $09                        ; 818B
    pha                             ; 818D
    lda  $0A                        ; 818E
    pha                             ; 8190
    ldx  #$01                       ; 8191
    lda  $0600                      ; 8193
    pha                             ; 8196
@loop:
    txa                             ; 8197
    pha                             ; 8198
    lda  $0600,x                    ; 8199
    sta  $0D                        ; 819C
    jsr  UploadDigitTiles                    ; 819E
    pla                             ; 81A1
    tax                             ; 81A2
    inx                             ; 81A3
    dec  $0600                      ; 81A4
    bne  @loop                      ; 81A7
    pla                             ; 81A9
    sta  $0600                      ; 81AA
    jsr  WaitNMI                    ; 81AD
    pla                             ; 81B0
    sta  $0C                        ; 81B1
    pla                             ; 81B3
    lsr  $0C                        ; 81B4
    ror  a                          ; 81B6
    lsr  $0C                        ; 81B7
    ror  a                          ; 81B9
    lsr  $0C                        ; 81BA
    ror  a                          ; 81BC
    lsr  $0C                        ; 81BD
    ror  a                          ; 81BF
    sta  $0C                        ; 81C0
    jsr  QueueBigNumberRow                    ; 81C2
    rts                             ; 81C5

QueueNumber:
    jsr  NumberDigits                    ; 81C6
    ldx  #$00                       ; 81C9
    lda  #$01                       ; 81CB
    sta  vram_queue,x               ; 81CD
    inx                             ; 81D0
    lda  zp_num_width               ; 81D1
    sta  vram_queue,x               ; 81D3
    inx                             ; 81D6
    lda  $0F                        ; 81D7
    sta  vram_queue,x               ; 81D9
    inx                             ; 81DC
    lda  $0E                        ; 81DD
    sta  vram_queue,x               ; 81DF
    inx                             ; 81E2
    lda  $0617                      ; 81E3
    cmp  #$00                       ; 81E6
    beq  @skip2                     ; 81E8
    cmp  #$01                       ; 81EA
    beq  @skip                      ; 81EC
    lda  zp_num_width               ; 81EE
    sec                             ; 81F0
    sbc  $0600                      ; 81F1
    bcc  @skip2                     ; 81F4
    lsr  a                          ; 81F6
    beq  @skip2                     ; 81F7
    tay                             ; 81F9
    lda  zp_fill_tile               ; 81FA
@loop:
    sta  vram_queue,x               ; 81FC
    inx                             ; 81FF
    dey                             ; 8200
    bne  @loop                      ; 8201
    beq  @skip2                     ; 8203
@skip:
    lda  zp_num_width               ; 8205
    sec                             ; 8207
    sbc  $0600                      ; 8208
    bcc  @skip2                     ; 820B
    beq  @skip2                     ; 820D
    tay                             ; 820F
    lda  zp_fill_tile               ; 8210
@loop2:
    sta  vram_queue,x               ; 8212
    inx                             ; 8215
    dey                             ; 8216
    bne  @loop2                     ; 8217
@skip2:
    ldy  #$00                       ; 8219
@loop3:
    lda  $0601,y                    ; 821B
    clc                             ; 821E
    adc  #$F6                       ; 821F
    sta  vram_queue,x               ; 8221
    inx                             ; 8224
    iny                             ; 8225
    cpy  $0600                      ; 8226
    bne  @loop3                     ; 8229
    lda  $0617                      ; 822B
    cmp  #$01                       ; 822E
    beq  @skip5                     ; 8230
    cmp  #$00                       ; 8232
    beq  @skip4                     ; 8234
    lda  zp_num_width               ; 8236
    sec                             ; 8238
    sbc  $0600                      ; 8239
    bcc  @skip5                     ; 823C
    lsr  a                          ; 823E
    bne  @skip3                     ; 823F
    bcc  @skip5                     ; 8241
    lda  #$01                       ; 8243
@skip3:
    tay                             ; 8245
    lda  zp_fill_tile               ; 8246
@loop4:
    sta  vram_queue,x               ; 8248
    inx                             ; 824B
    dey                             ; 824C
    bne  @loop4                     ; 824D
    beq  @skip5                     ; 824F
@skip4:
    lda  zp_num_width               ; 8251
    sec                             ; 8253
    sbc  $0600                      ; 8254
    bcc  @skip5                     ; 8257
    beq  @skip5                     ; 8259
    tay                             ; 825B
    lda  zp_fill_tile               ; 825C
@loop5:
    sta  vram_queue,x               ; 825E
    inx                             ; 8261
    dey                             ; 8262
    bne  @loop5                     ; 8263
@skip5:
    lda  #$FF                       ; 8265
    sta  zp_vram_queue_on           ; 8267
    jsr  WaitNMI                    ; 8269
    rts                             ; 826C

QueueNumberTile:
    jsr  NumberDigits                    ; 826D
    ldx  #$00                       ; 8270
    lda  #$01                       ; 8272
    sta  vram_queue,x               ; 8274
    inx                             ; 8277
    lda  zp_num_width               ; 8278
    clc                             ; 827A
    adc  #$01                       ; 827B
    sta  vram_queue,x               ; 827D
    inx                             ; 8280
    lda  $0F                        ; 8281
    sta  vram_queue,x               ; 8283
    inx                             ; 8286
    lda  $0E                        ; 8287
    sta  vram_queue,x               ; 8289
    inx                             ; 828C
    lda  $0611                      ; 828D
    sta  vram_queue,x               ; 8290
    inx                             ; 8293
    lda  $0617                      ; 8294
    cmp  #$00                       ; 8297
    beq  @skip2                     ; 8299
    cmp  #$01                       ; 829B
    beq  @skip                      ; 829D
    lda  zp_num_width               ; 829F
    sec                             ; 82A1
    sbc  $0600                      ; 82A2
    bcc  @skip2                     ; 82A5
    lsr  a                          ; 82A7
    beq  @skip2                     ; 82A8
    tay                             ; 82AA
    lda  zp_fill_tile               ; 82AB
@loop:
    sta  vram_queue,x               ; 82AD
    inx                             ; 82B0
    dey                             ; 82B1
    bne  @loop                      ; 82B2
    beq  @skip2                     ; 82B4
@skip:
    lda  zp_num_width               ; 82B6
    sec                             ; 82B8
    sbc  $0600                      ; 82B9
    bcc  @skip2                     ; 82BC
    beq  @skip2                     ; 82BE
    tay                             ; 82C0
    lda  zp_fill_tile               ; 82C1
@loop2:
    sta  vram_queue,x               ; 82C3
    inx                             ; 82C6
    dey                             ; 82C7
    bne  @loop2                     ; 82C8
@skip2:
    ldy  #$00                       ; 82CA
@loop3:
    lda  $0601,y                    ; 82CC
    clc                             ; 82CF
    adc  #$F6                       ; 82D0
    sta  vram_queue,x               ; 82D2
    inx                             ; 82D5
    iny                             ; 82D6
    cpy  $0600                      ; 82D7
    bne  @loop3                     ; 82DA
    lda  $0617                      ; 82DC
    cmp  #$01                       ; 82DF
    beq  @skip5                     ; 82E1
    cmp  #$00                       ; 82E3
    beq  @skip4                     ; 82E5
    lda  zp_num_width               ; 82E7
    sec                             ; 82E9
    sbc  $0600                      ; 82EA
    bcc  @skip5                     ; 82ED
    lsr  a                          ; 82EF
    bne  @skip3                     ; 82F0
    bcc  @skip5                     ; 82F2
    lda  #$01                       ; 82F4
@skip3:
    tay                             ; 82F6
    lda  zp_fill_tile               ; 82F7
@loop4:
    sta  vram_queue,x               ; 82F9
    inx                             ; 82FC
    dey                             ; 82FD
    bne  @loop4                     ; 82FE
    beq  @skip5                     ; 8300
@skip4:
    lda  zp_num_width               ; 8302
    sec                             ; 8304
    sbc  $0600                      ; 8305
    bcc  @skip5                     ; 8308
    beq  @skip5                     ; 830A
    tay                             ; 830C
    lda  zp_fill_tile               ; 830D
@loop5:
    sta  vram_queue,x               ; 830F
    inx                             ; 8312
    dey                             ; 8313
    bne  @loop5                     ; 8314
@skip5:
    lda  #$FF                       ; 8316
    sta  zp_vram_queue_on           ; 8318
    jsr  WaitNMI                    ; 831A
    rts                             ; 831D

; 0400-0403 / 0404-0405
Div32_16:
    tya                             ; 831E
    pha                             ; 831F
    lda  #$00                       ; 8320
    sta  $0406                      ; 8322
    sta  $0407                      ; 8325
    sta  $0408                      ; 8328
    sta  $0409                      ; 832B
    sta  $040A                      ; 832E
    sta  $040B                      ; 8331
    sta  $040C                      ; 8334
    lda  stub_0400                  ; 8337
    ora  $0401                      ; 833A
    ora  $0402                      ; 833D
    ora  $0403                      ; 8340
    bne  @skip                      ; 8343
    pla                             ; 8345
    tay                             ; 8346
    rts                             ; 8347

@skip:
    lda  $0404                      ; 8348
    ora  $0405                      ; 834B
    bne  @skip2                     ; 834E
    pla                             ; 8350
    tay                             ; 8351
    rts                             ; 8352

@skip2:
    ldy  #$20                       ; 8353
@loop:
    asl  stub_0400                  ; 8355
    rol  $0401                      ; 8358
    rol  $0402                      ; 835B
    rol  $0403                      ; 835E
    rol  $040A                      ; 8361
    rol  $040B                      ; 8364
    rol  $040C                      ; 8367
    lda  $040A                      ; 836A
    sec                             ; 836D
    sbc  $0404                      ; 836E
    lda  $040B                      ; 8371
    sbc  $0405                      ; 8374
    lda  $040C                      ; 8377
    sbc  #$00                       ; 837A
    bcc  @skip3                     ; 837C
    lda  $040A                      ; 837E
    sec                             ; 8381
    sbc  $0404                      ; 8382
    sta  $040A                      ; 8385
    lda  $040B                      ; 8388
    sbc  $0405                      ; 838B
    sta  $040B                      ; 838E
    lda  $040C                      ; 8391
    sbc  #$00                       ; 8394
    sta  $040C                      ; 8396
@skip3:
    rol  $0406                      ; 8399
    rol  $0407                      ; 839C
    rol  $0408                      ; 839F
    rol  $0409                      ; 83A2
    dey                             ; 83A5
    bne  @loop                      ; 83A6
    lda  $0406                      ; 83A8
    sta  stub_0400                  ; 83AB
    lda  $0407                      ; 83AE
    sta  $0401                      ; 83B1
    lda  $0408                      ; 83B4
    sta  $0402                      ; 83B7
    lda  $0409                      ; 83BA
    sta  $0403                      ; 83BD
    pla                             ; 83C0
    tay                             ; 83C1
    rts                             ; 83C2

; 0400 x 0402
Mul16:
    tya                             ; 83C3
    pha                             ; 83C4
    lda  #$00                       ; 83C5
    sta  $0404                      ; 83C7
    sta  $0405                      ; 83CA
    sta  $0406                      ; 83CD
    sta  $0407                      ; 83D0
    sta  $0408                      ; 83D3
    sta  $0409                      ; 83D6
    lda  $0402                      ; 83D9
    ora  $0403                      ; 83DC
    bne  @skip                      ; 83DF
    lda  #$00                       ; 83E1
    sta  stub_0400                  ; 83E3
    sta  $0401                      ; 83E6
    pla                             ; 83E9
    tay                             ; 83EA
    rts                             ; 83EB

@skip:
    lda  stub_0400                  ; 83EC
    ora  $0401                      ; 83EF
    bne  @skip2                     ; 83F2
    lda  #$00                       ; 83F4
    sta  $0402                      ; 83F6
    sta  $0403                      ; 83F9
    pla                             ; 83FC
    tay                             ; 83FD
    rts                             ; 83FE

@skip2:
    ldy  #$10                       ; 83FF
@loop:
    lsr  $0403                      ; 8401
    ror  $0402                      ; 8404
    bcc  @skip3                     ; 8407
    lda  $0404                      ; 8409
    clc                             ; 840C
    adc  stub_0400                  ; 840D
    sta  $0404                      ; 8410
    lda  $0405                      ; 8413
    adc  $0401                      ; 8416
    sta  $0405                      ; 8419
    lda  $0406                      ; 841C
    adc  $0408                      ; 841F
    sta  $0406                      ; 8422
    lda  $0407                      ; 8425
    adc  $0409                      ; 8428
    sta  $0407                      ; 842B
@skip3:
    asl  stub_0400                  ; 842E
    rol  $0401                      ; 8431
    rol  $0408                      ; 8434
    rol  $0409                      ; 8437
    dey                             ; 843A
    bne  @loop                      ; 843B
    lda  $0404                      ; 843D
    sta  stub_0400                  ; 8440
    lda  $0405                      ; 8443
    sta  $0401                      ; 8446
    lda  $0406                      ; 8449
    sta  $0402                      ; 844C
    lda  $0407                      ; 844F
    sta  $0403                      ; 8452
    pla                             ; 8455
    tay                             ; 8456
    rts                             ; 8457

Div32_24:
    tya                             ; 8458
    pha                             ; 8459
    lda  #$00                       ; 845A
    sta  $0407                      ; 845C
    sta  $0408                      ; 845F
    sta  $0409                      ; 8462
    sta  $040A                      ; 8465
    sta  $040B                      ; 8468
    sta  $040C                      ; 846B
    sta  $040D                      ; 846E
    sta  $040E                      ; 8471
    lda  stub_0400                  ; 8474
    ora  $0401                      ; 8477
    ora  $0402                      ; 847A
    ora  $0403                      ; 847D
    bne  @skip                      ; 8480
    pla                             ; 8482
    tay                             ; 8483
    rts                             ; 8484

@skip:
    lda  $0404                      ; 8485
    ora  $0405                      ; 8488
    ora  $0406                      ; 848B
    bne  @skip2                     ; 848E
    pla                             ; 8490
    tay                             ; 8491
    rts                             ; 8492

@skip2:
    ldy  #$20                       ; 8493
@loop:
    asl  stub_0400                  ; 8495
    rol  $0401                      ; 8498
    rol  $0402                      ; 849B
    rol  $0403                      ; 849E
    rol  $040A                      ; 84A1
    rol  $040B                      ; 84A4
    rol  $040C                      ; 84A7
    rol  $040D                      ; 84AA
    lda  $040A                      ; 84AD
    sec                             ; 84B0
    sbc  $0404                      ; 84B1
    lda  $040B                      ; 84B4
    sbc  $0405                      ; 84B7
    lda  $040C                      ; 84BA
    sbc  $0406                      ; 84BD
    lda  $040D                      ; 84C0
    sbc  #$00                       ; 84C3
    bcc  @skip3                     ; 84C5
    lda  $040A                      ; 84C7
    sec                             ; 84CA
    sbc  $0404                      ; 84CB
    sta  $040A                      ; 84CE
    lda  $040B                      ; 84D1
    sbc  $0405                      ; 84D4
    sta  $040B                      ; 84D7
    lda  $040C                      ; 84DA
    sbc  $0406                      ; 84DD
    sta  $040C                      ; 84E0
    lda  $040D                      ; 84E3
    sbc  #$00                       ; 84E6
    sta  $040D                      ; 84E8
@skip3:
    rol  $0407                      ; 84EB
    rol  $0408                      ; 84EE
    rol  $0409                      ; 84F1
    rol  $040E                      ; 84F4
    dey                             ; 84F7
    bne  @loop                      ; 84F8
    lda  $0407                      ; 84FA
    sta  stub_0400                  ; 84FD
    lda  $0408                      ; 8500
    sta  $0401                      ; 8503
    lda  $0409                      ; 8506
    sta  $0402                      ; 8509
    lda  $040E                      ; 850C
    sta  $0403                      ; 850F
    pla                             ; 8512
    tay                             ; 8513
    rts                             ; 8514

Mul24_8:
    tya                             ; 8515
    pha                             ; 8516
    lda  #$00                       ; 8517
    sta  $0404                      ; 8519
    sta  $0405                      ; 851C
    sta  $0406                      ; 851F
    sta  $0407                      ; 8522
    sta  $0408                      ; 8525
    lda  $0403                      ; 8528
    bne  @skip                      ; 852B
    lda  #$00                       ; 852D
    sta  stub_0400                  ; 852F
    sta  $0401                      ; 8532
    sta  $0402                      ; 8535
    pla                             ; 8538
    tay                             ; 8539
    rts                             ; 853A

@skip:
    lda  stub_0400                  ; 853B
    ora  $0401                      ; 853E
    ora  $0402                      ; 8541
    bne  @skip2                     ; 8544
    lda  #$00                       ; 8546
    sta  $0403                      ; 8548
    pla                             ; 854B
    tay                             ; 854C
    rts                             ; 854D

@skip2:
    ldy  #$08                       ; 854E
@loop:
    lsr  $0403                      ; 8550
    bcc  @skip3                     ; 8553
    lda  $0404                      ; 8555
    clc                             ; 8558
    adc  stub_0400                  ; 8559
    sta  $0404                      ; 855C
    lda  $0405                      ; 855F
    adc  $0401                      ; 8562
    sta  $0405                      ; 8565
    lda  $0406                      ; 8568
    adc  $0402                      ; 856B
    sta  $0406                      ; 856E
    lda  $0407                      ; 8571
    adc  $0408                      ; 8574
    sta  $0407                      ; 8577
@skip3:
    asl  stub_0400                  ; 857A
    rol  $0401                      ; 857D
    rol  $0402                      ; 8580
    rol  $0408                      ; 8583
    dey                             ; 8586
    bne  @loop                      ; 8587
    lda  $0404                      ; 8589
    sta  stub_0400                  ; 858C
    lda  $0405                      ; 858F
    sta  $0401                      ; 8592
    lda  $0406                      ; 8595
    sta  $0402                      ; 8598
    lda  $0407                      ; 859B
    sta  $0403                      ; 859E
    pla                             ; 85A1
    tay                             ; 85A2
    rts                             ; 85A3

BinToDec24:
    ldx  #$00                       ; 85A4
    stx  stub_0400                  ; 85A6
    stx  $0401                      ; 85A9
    stx  $0402                      ; 85AC
    stx  $0403                      ; 85AF
    stx  $0404                      ; 85B2
    stx  $0405                      ; 85B5
    stx  $0406                      ; 85B8
    stx  $0407                      ; 85BB
@loop:
    lda  zp_num_lo                  ; 85BE
    sec                             ; 85C0
    sbc  #$80                       ; 85C1
    sta  zp_num_lo                  ; 85C3
    lda  zp_num_mid                 ; 85C5
    sbc  #$96                       ; 85C7
    sta  zp_num_mid                 ; 85C9
    lda  zp_num_hi                  ; 85CB
    sbc  #$98                       ; 85CD
    sta  zp_num_hi                  ; 85CF
    bcc  @skip                      ; 85D1
    inc  stub_0400                  ; 85D3
    jmp  @loop                      ; 85D6

@skip:
    lda  zp_num_lo                  ; 85D9
    clc                             ; 85DB
    adc  #$80                       ; 85DC
    sta  zp_num_lo                  ; 85DE
    lda  zp_num_mid                 ; 85E0
    adc  #$96                       ; 85E2
    sta  zp_num_mid                 ; 85E4
    lda  zp_num_hi                  ; 85E6
    adc  #$98                       ; 85E8
    sta  zp_num_hi                  ; 85EA
@loop2:
    lda  zp_num_lo                  ; 85EC
    sec                             ; 85EE
    sbc  #$40                       ; 85EF
    sta  zp_num_lo                  ; 85F1
    lda  zp_num_mid                 ; 85F3
    sbc  #$42                       ; 85F5
    sta  zp_num_mid                 ; 85F7
    lda  zp_num_hi                  ; 85F9
    sbc  #$0F                       ; 85FB
    sta  zp_num_hi                  ; 85FD
    bcc  @skip2                     ; 85FF
    inc  $0401                      ; 8601
    jmp  @loop2                     ; 8604

@skip2:
    lda  zp_num_lo                  ; 8607
    clc                             ; 8609
    adc  #$40                       ; 860A
    sta  zp_num_lo                  ; 860C
    lda  zp_num_mid                 ; 860E
    adc  #$42                       ; 8610
    sta  zp_num_mid                 ; 8612
    lda  zp_num_hi                  ; 8614
    adc  #$0F                       ; 8616
    sta  zp_num_hi                  ; 8618
@loop3:
    lda  zp_num_lo                  ; 861A
    sec                             ; 861C
    sbc  #$A0                       ; 861D
    sta  zp_num_lo                  ; 861F
    lda  zp_num_mid                 ; 8621
    sbc  #$86                       ; 8623
    sta  zp_num_mid                 ; 8625
    lda  zp_num_hi                  ; 8627
    sbc  #$01                       ; 8629
    sta  zp_num_hi                  ; 862B
    bcc  @skip3                     ; 862D
    inc  $0402                      ; 862F
    jmp  @loop3                     ; 8632

@skip3:
    lda  zp_num_lo                  ; 8635
    clc                             ; 8637
    adc  #$A0                       ; 8638
    sta  zp_num_lo                  ; 863A
    lda  zp_num_mid                 ; 863C
    adc  #$86                       ; 863E
    sta  zp_num_mid                 ; 8640
    lda  zp_num_hi                  ; 8642
    adc  #$01                       ; 8644
    sta  zp_num_hi                  ; 8646
@loop4:
    lda  zp_num_lo                  ; 8648
    sec                             ; 864A
    sbc  #$10                       ; 864B
    sta  zp_num_lo                  ; 864D
    lda  zp_num_mid                 ; 864F
    sbc  #$27                       ; 8651
    sta  zp_num_mid                 ; 8653
    lda  zp_num_hi                  ; 8655
    sbc  #$00                       ; 8657
    sta  zp_num_hi                  ; 8659
    bcc  @skip4                     ; 865B
    inc  $0403                      ; 865D
    jmp  @loop4                     ; 8660

@skip4:
    lda  zp_num_lo                  ; 8663
    clc                             ; 8665
    adc  #$10                       ; 8666
    sta  zp_num_lo                  ; 8668
    lda  zp_num_mid                 ; 866A
    adc  #$27                       ; 866C
    sta  zp_num_mid                 ; 866E
@loop5:
    lda  zp_num_lo                  ; 8670
    sec                             ; 8672
    sbc  #$E8                       ; 8673
    sta  zp_num_lo                  ; 8675
    lda  zp_num_mid                 ; 8677
    sbc  #$03                       ; 8679
    sta  zp_num_mid                 ; 867B
    bcc  @skip5                     ; 867D
    inc  $0404                      ; 867F
    jmp  @loop5                     ; 8682

@skip5:
    lda  zp_num_lo                  ; 8685
    clc                             ; 8687
    adc  #$E8                       ; 8688
    sta  zp_num_lo                  ; 868A
    lda  zp_num_mid                 ; 868C
    adc  #$03                       ; 868E
    sta  zp_num_mid                 ; 8690
@loop6:
    lda  zp_num_lo                  ; 8692
    sec                             ; 8694
    sbc  #$64                       ; 8695
    sta  zp_num_lo                  ; 8697
    lda  zp_num_mid                 ; 8699
    sbc  #$00                       ; 869B
    sta  zp_num_mid                 ; 869D
    bcc  @skip6                     ; 869F
    inc  $0405                      ; 86A1
    jmp  @loop6                     ; 86A4

@skip6:
    lda  zp_num_lo                  ; 86A7
    clc                             ; 86A9
    adc  #$64                       ; 86AA
    sta  zp_num_lo                  ; 86AC
@loop7:
    lda  zp_num_lo                  ; 86AE
    sec                             ; 86B0
    sbc  #$0A                       ; 86B1
    sta  zp_num_lo                  ; 86B3
    bcc  @skip7                     ; 86B5
    inc  $0406                      ; 86B7
    jmp  @loop7                     ; 86BA

@skip7:
    lda  zp_num_lo                  ; 86BD
    clc                             ; 86BF
    adc  #$0A                       ; 86C0
    sta  zp_num_lo                  ; 86C2
    lda  zp_num_lo                  ; 86C4
    sta  $0407                      ; 86C6
    rts                             ; 86C9

NumberDigits:
    jsr  BinToDec24                    ; 86CA
    lda  #$FF                       ; 86CD
    sta  $040F                      ; 86CF
    ldx  #$01                       ; 86D2
    lda  stub_0400                  ; 86D4
    bne  @skip                      ; 86D7
    lda  $040F                      ; 86D9
    bne  @skip2                     ; 86DC
@skip:
    lda  stub_0400                  ; 86DE
    sta  $0600,x                    ; 86E1
    inx                             ; 86E4
    lda  #$00                       ; 86E5
    sta  $040F                      ; 86E7
@skip2:
    lda  $0401                      ; 86EA
    bne  @skip3                     ; 86ED
    lda  $040F                      ; 86EF
    bne  @skip4                     ; 86F2
@skip3:
    lda  $0401                      ; 86F4
    sta  $0600,x                    ; 86F7
    inx                             ; 86FA
    lda  #$00                       ; 86FB
    sta  $040F                      ; 86FD
@skip4:
    lda  $0402                      ; 8700
    bne  @skip5                     ; 8703
    lda  $040F                      ; 8705
    bne  @skip6                     ; 8708
@skip5:
    lda  $0402                      ; 870A
    sta  $0600,x                    ; 870D
    inx                             ; 8710
    lda  #$00                       ; 8711
    sta  $040F                      ; 8713
@skip6:
    lda  $0403                      ; 8716
    bne  @skip7                     ; 8719
    lda  $040F                      ; 871B
    bne  @skip8                     ; 871E
@skip7:
    lda  $0403                      ; 8720
    sta  $0600,x                    ; 8723
    inx                             ; 8726
    lda  #$00                       ; 8727
    sta  $040F                      ; 8729
@skip8:
    lda  $0404                      ; 872C
    bne  @skip9                     ; 872F
    lda  $040F                      ; 8731
    bne  @skip10                    ; 8734
@skip9:
    lda  $0404                      ; 8736
    sta  $0600,x                    ; 8739
    inx                             ; 873C
    lda  #$00                       ; 873D
    sta  $040F                      ; 873F
@skip10:
    lda  $0405                      ; 8742
    bne  @skip11                    ; 8745
    lda  $040F                      ; 8747
    bne  @skip12                    ; 874A
@skip11:
    lda  $0405                      ; 874C
    sta  $0600,x                    ; 874F
    inx                             ; 8752
    lda  #$00                       ; 8753
    sta  $040F                      ; 8755
@skip12:
    lda  $0406                      ; 8758
    bne  @skip13                    ; 875B
    lda  $040F                      ; 875D
    bne  @skip14                    ; 8760
@skip13:
    lda  $0406                      ; 8762
    sta  $0600,x                    ; 8765
    inx                             ; 8768
    lda  #$00                       ; 8769
    sta  $040F                      ; 876B
@skip14:
    lda  $0407                      ; 876E
    sta  $0600,x                    ; 8771
    stx  $0600                      ; 8774
    rts                             ; 8777

QueueNumberTiles2:
    jsr  NumberDigits                    ; 8778
    ldx  #$00                       ; 877B
    lda  #$01                       ; 877D
    sta  vram_queue,x               ; 877F
    inx                             ; 8782
    lda  zp_num_width               ; 8783
    clc                             ; 8785
    adc  #$02                       ; 8786
    sta  vram_queue,x               ; 8788
    inx                             ; 878B
    lda  $0F                        ; 878C
    sta  vram_queue,x               ; 878E
    inx                             ; 8791
    lda  $0E                        ; 8792
    sta  vram_queue,x               ; 8794
    inx                             ; 8797
    lda  $0611                      ; 8798
    sta  vram_queue,x               ; 879B
    inx                             ; 879E
    lda  $0612                      ; 879F
    sta  vram_queue,x               ; 87A2
    inx                             ; 87A5
    lda  $0617                      ; 87A6
    cmp  #$00                       ; 87A9
    beq  @skip2                     ; 87AB
    cmp  #$01                       ; 87AD
    beq  @skip                      ; 87AF
    lda  zp_num_width               ; 87B1
    sec                             ; 87B3
    sbc  $0600                      ; 87B4
    bcc  @skip2                     ; 87B7
    lsr  a                          ; 87B9
    beq  @skip2                     ; 87BA
    tay                             ; 87BC
    lda  zp_fill_tile               ; 87BD
@loop:
    sta  vram_queue,x               ; 87BF
    inx                             ; 87C2
    dey                             ; 87C3
    bne  @loop                      ; 87C4
    beq  @skip2                     ; 87C6
@skip:
    lda  zp_num_width               ; 87C8
    sec                             ; 87CA
    sbc  $0600                      ; 87CB
    bcc  @skip2                     ; 87CE
    beq  @skip2                     ; 87D0
    tay                             ; 87D2
    lda  zp_fill_tile               ; 87D3
@loop2:
    sta  vram_queue,x               ; 87D5
    inx                             ; 87D8
    dey                             ; 87D9
    bne  @loop2                     ; 87DA
@skip2:
    ldy  #$00                       ; 87DC
@loop3:
    lda  $0601,y                    ; 87DE
    clc                             ; 87E1
    adc  #$F6                       ; 87E2
    sta  vram_queue,x               ; 87E4
    inx                             ; 87E7
    iny                             ; 87E8
    cpy  $0600                      ; 87E9
    bne  @loop3                     ; 87EC
    lda  $0617                      ; 87EE
    cmp  #$01                       ; 87F1
    beq  @skip5                     ; 87F3
    cmp  #$00                       ; 87F5
    beq  @skip4                     ; 87F7
    lda  zp_num_width               ; 87F9
    sec                             ; 87FB
    sbc  $0600                      ; 87FC
    bcc  @skip5                     ; 87FF
    lsr  a                          ; 8801
    bne  @skip3                     ; 8802
    bcc  @skip5                     ; 8804
    lda  #$01                       ; 8806
@skip3:
    tay                             ; 8808
    lda  zp_fill_tile               ; 8809
@loop4:
    sta  vram_queue,x               ; 880B
    inx                             ; 880E
    dey                             ; 880F
    bne  @loop4                     ; 8810
    beq  @skip5                     ; 8812
@skip4:
    lda  zp_num_width               ; 8814
    sec                             ; 8816
    sbc  $0600                      ; 8817
    bcc  @skip5                     ; 881A
    beq  @skip5                     ; 881C
    tay                             ; 881E
    lda  zp_fill_tile               ; 881F
@loop5:
    sta  vram_queue,x               ; 8821
    inx                             ; 8824
    dey                             ; 8825
    bne  @loop5                     ; 8826
@skip5:
    lda  #$FF                       ; 8828
    sta  zp_vram_queue_on           ; 882A
    jsr  WaitNMI                    ; 882C
    rts                             ; 882F

DrawNumber:
    jsr  NumberDigits                    ; 8830
    lda  $0F                        ; 8833
    sta  PPUADDR                    ; 8835
    lda  $0E                        ; 8838
    sta  PPUADDR                    ; 883A
    lda  $0617                      ; 883D
    cmp  #$00                       ; 8840
    beq  @skip2                     ; 8842
    cmp  #$01                       ; 8844
    beq  @skip                      ; 8846
    lda  zp_num_width               ; 8848
    sec                             ; 884A
    sbc  $0600                      ; 884B
    bcc  @skip2                     ; 884E
    lsr  a                          ; 8850
    beq  @skip2                     ; 8851
    tay                             ; 8853
    lda  zp_fill_tile               ; 8854
@loop:
    sta  PPUDATA                    ; 8856
    dey                             ; 8859
    bne  @loop                      ; 885A
    beq  @skip2                     ; 885C
@skip:
    lda  zp_num_width               ; 885E
    sec                             ; 8860
    sbc  $0600                      ; 8861
    bcc  @skip2                     ; 8864
    beq  @skip2                     ; 8866
    tay                             ; 8868
    lda  zp_fill_tile               ; 8869
@loop2:
    sta  PPUDATA                    ; 886B
    dey                             ; 886E
    bne  @loop2                     ; 886F
@skip2:
    ldy  #$00                       ; 8871
@loop3:
    lda  $0601,y                    ; 8873
    clc                             ; 8876
    adc  #$F6                       ; 8877
    sta  PPUDATA                    ; 8879
    iny                             ; 887C
    cpy  $0600                      ; 887D
    bne  @loop3                     ; 8880
    lda  $0617                      ; 8882
    cmp  #$01                       ; 8885
    beq  @done                      ; 8887
    cmp  #$00                       ; 8889
    beq  @skip4                     ; 888B
    lda  zp_num_width               ; 888D
    sec                             ; 888F
    sbc  $0600                      ; 8890
    bcc  @done                      ; 8893
    lsr  a                          ; 8895
    bne  @skip3                     ; 8896
    bcc  @done                      ; 8898
    lda  #$01                       ; 889A
@skip3:
    tay                             ; 889C
    lda  zp_fill_tile               ; 889D
@loop4:
    sta  PPUDATA                    ; 889F
    dey                             ; 88A2
    bne  @loop4                     ; 88A3
    beq  @done                      ; 88A5
@skip4:
    lda  zp_num_width               ; 88A7
    sec                             ; 88A9
    sbc  $0600                      ; 88AA
    bcc  @done                      ; 88AD
    beq  @done                      ; 88AF
    tay                             ; 88B1
    lda  zp_fill_tile               ; 88B2
@loop5:
    sta  PPUDATA                    ; 88B4
    dey                             ; 88B7
    bne  @loop5                     ; 88B8
@done:
    rts                             ; 88BA

DrawNumberTile:
    jsr  NumberDigits                    ; 88BB
    lda  $0F                        ; 88BE
    sta  PPUADDR                    ; 88C0
    lda  $0E                        ; 88C3
    sta  PPUADDR                    ; 88C5
    lda  $0611                      ; 88C8
    sta  PPUDATA                    ; 88CB
    lda  $0617                      ; 88CE
    cmp  #$00                       ; 88D1
    beq  @skip2                     ; 88D3
    cmp  #$01                       ; 88D5
    beq  @skip                      ; 88D7
    lda  zp_num_width               ; 88D9
    sec                             ; 88DB
    sbc  $0600                      ; 88DC
    bcc  @skip2                     ; 88DF
    lsr  a                          ; 88E1
    beq  @skip2                     ; 88E2
    tay                             ; 88E4
    lda  zp_fill_tile               ; 88E5
@loop:
    sta  PPUDATA                    ; 88E7
    dey                             ; 88EA
    bne  @loop                      ; 88EB
    beq  @skip2                     ; 88ED
@skip:
    lda  zp_num_width               ; 88EF
    sec                             ; 88F1
    sbc  $0600                      ; 88F2
    bcc  @skip2                     ; 88F5
    beq  @skip2                     ; 88F7
    tay                             ; 88F9
    lda  zp_fill_tile               ; 88FA
@loop2:
    sta  PPUDATA                    ; 88FC
    dey                             ; 88FF
    bne  @loop2                     ; 8900
@skip2:
    ldy  #$00                       ; 8902
@loop3:
    lda  $0601,y                    ; 8904
    clc                             ; 8907
    adc  #$F6                       ; 8908
    sta  PPUDATA                    ; 890A
    iny                             ; 890D
    cpy  $0600                      ; 890E
    bne  @loop3                     ; 8911
    lda  $0617                      ; 8913
    cmp  #$01                       ; 8916
    beq  @done                      ; 8918
    cmp  #$00                       ; 891A
    beq  @skip4                     ; 891C
    lda  zp_num_width               ; 891E
    sec                             ; 8920
    sbc  $0600                      ; 8921
    bcc  @done                      ; 8924
    lsr  a                          ; 8926
    bne  @skip3                     ; 8927
    bcc  @done                      ; 8929
    lda  #$01                       ; 892B
@skip3:
    tay                             ; 892D
    lda  zp_fill_tile               ; 892E
@loop4:
    sta  PPUDATA                    ; 8930
    dey                             ; 8933
    bne  @loop4                     ; 8934
    beq  @done                      ; 8936
@skip4:
    lda  zp_num_width               ; 8938
    sec                             ; 893A
    sbc  $0600                      ; 893B
    bcc  @done                      ; 893E
    beq  @done                      ; 8940
    tay                             ; 8942
    lda  zp_fill_tile               ; 8943
@loop5:
    sta  PPUDATA                    ; 8945
    dey                             ; 8948
    bne  @loop5                     ; 8949
@done:
    rts                             ; 894B

; dead code: nothing jumps or calls here
Dead_894C:
    jsr  NumberDigits                    ; 894C
    lda  $0F                        ; 894F
    sta  PPUADDR                    ; 8951
    lda  $0E                        ; 8954
    sta  PPUADDR                    ; 8956
    lda  $0611                      ; 8959
    sta  PPUDATA                    ; 895C
    lda  $0612                      ; 895F
    sta  PPUDATA                    ; 8962
    lda  $0617                      ; 8965
    cmp  #$00                       ; 8968
    beq  @skip6                     ; 896A
    cmp  #$01                       ; 896C
    beq  @skip5                     ; 896E
    lda  zp_num_width               ; 8970
    sec                             ; 8972
    sbc  $0600                      ; 8973
    bcc  @skip6                     ; 8976
    lsr  a                          ; 8978
    beq  @skip6                     ; 8979
    tay                             ; 897B
    lda  zp_fill_tile               ; 897C
@loop6:
    sta  PPUDATA                    ; 897E
    dey                             ; 8981
    bne  @loop6                     ; 8982
    beq  @skip6                     ; 8984
@skip5:
    lda  zp_num_width               ; 8986
    sec                             ; 8988
    sbc  $0600                      ; 8989
    bcc  @skip6                     ; 898C
    beq  @skip6                     ; 898E
    tay                             ; 8990
    lda  zp_fill_tile               ; 8991
@loop7:
    sta  PPUDATA                    ; 8993
    dey                             ; 8996
    bne  @loop7                     ; 8997
@skip6:
    ldy  #$00                       ; 8999
@loop8:
    lda  $0601,y                    ; 899B
    clc                             ; 899E
    adc  #$F6                       ; 899F
    sta  PPUDATA                    ; 89A1
    iny                             ; 89A4
    cpy  $0600                      ; 89A5
    bne  @loop8                     ; 89A8
    lda  $0617                      ; 89AA
    cmp  #$01                       ; 89AD
    beq  @done2                     ; 89AF
    cmp  #$00                       ; 89B1
    beq  @skip8                     ; 89B3
    lda  zp_num_width               ; 89B5
    sec                             ; 89B7
    sbc  $0600                      ; 89B8
    bcc  @done2                     ; 89BB
    lsr  a                          ; 89BD
    bne  @skip7                     ; 89BE
    bcc  @done2                     ; 89C0
    lda  #$01                       ; 89C2
@skip7:
    tay                             ; 89C4
    lda  zp_fill_tile               ; 89C5
@loop9:
    sta  PPUDATA                    ; 89C7
    dey                             ; 89CA
    bne  @loop9                     ; 89CB
    beq  @done2                     ; 89CD
@skip8:
    lda  zp_num_width               ; 89CF
    sec                             ; 89D1
    sbc  $0600                      ; 89D2
    bcc  @done2                     ; 89D5
    beq  @done2                     ; 89D7
    tay                             ; 89D9
    lda  zp_fill_tile               ; 89DA
@loop10:
    sta  PPUDATA                    ; 89DC
    dey                             ; 89DF
    bne  @loop10                    ; 89E0
@done2:
    rts                             ; 89E2

UploadDigitTiles:
    jsr  WaitNMI                    ; 89E3
    lda  $0D                        ; 89E6
    asl  a                          ; 89E8
    asl  a                          ; 89E9
    asl  a                          ; 89EA
    asl  a                          ; 89EB
    sta  $02                        ; 89EC
    lda  #>(FontChr+752)              ; 89EE
    sta  $03                        ; 89F0
    lda  #$0F                       ; 89F2
    sta  $0141                      ; 89F4
    lda  zp_cur_bank                ; 89F7
    sta  $0149                      ; 89F9
    ldx  #$01                       ; 89FC
    lda  #$10                       ; 89FE
    sta  vram_queue,x               ; 8A00
    inx                             ; 8A03
    lda  $0A                        ; 8A04
    sta  vram_queue,x               ; 8A06
    inx                             ; 8A09
    lda  $09                        ; 8A0A
    sta  vram_queue,x               ; 8A0C
    inx                             ; 8A0F
    ldy  #$00                       ; 8A10
@loop:
    jsr  FarRead_Text               ; 8A12
    sta  $8D                        ; 8A15
    lda  $0618                      ; 8A17
    jsr  FontPlane                    ; 8A1A
    sta  vram_queue,x               ; 8A1D
    inx                             ; 8A20
    iny                             ; 8A21
    cpy  #$08                       ; 8A22
    bne  @loop                      ; 8A24
    ldy  #$00                       ; 8A26
@loop2:
    jsr  FarRead_Text               ; 8A28
    sta  $8D                        ; 8A2B
    lda  $0619                      ; 8A2D
    jsr  FontPlane                    ; 8A30
    sta  vram_queue,x               ; 8A33
    inx                             ; 8A36
    iny                             ; 8A37
    cpy  #$08                       ; 8A38
    bne  @loop2                     ; 8A3A
    lda  #$01                       ; 8A3C
    sta  vram_queue                 ; 8A3E
    lda  #$FF                       ; 8A41
    sta  zp_vram_queue_on           ; 8A43
    lda  $09                        ; 8A45
    clc                             ; 8A47
    adc  #$10                       ; 8A48
    sta  $09                        ; 8A4A
    lda  $0A                        ; 8A4C
    adc  #$00                       ; 8A4E
    sta  $0A                        ; 8A50
    rts                             ; 8A52

QueueBigNumberRow:
    ldx  #$00                       ; 8A53
    lda  #$01                       ; 8A55
    sta  vram_queue,x               ; 8A57
    inx                             ; 8A5A
    lda  zp_num_width               ; 8A5B
    sta  vram_queue,x               ; 8A5D
    inx                             ; 8A60
    lda  $0E                        ; 8A61
    clc                             ; 8A63
    adc  #$20                       ; 8A64
    pha                             ; 8A66
    lda  $0F                        ; 8A67
    adc  #$00                       ; 8A69
    sta  vram_queue,x               ; 8A6B
    inx                             ; 8A6E
    pla                             ; 8A6F
    sta  vram_queue,x               ; 8A70
    inx                             ; 8A73
    lda  $0617                      ; 8A74
    cmp  #$00                       ; 8A77
    beq  @skip2                     ; 8A79
    cmp  #$01                       ; 8A7B
    beq  @skip                      ; 8A7D
    lda  zp_num_width               ; 8A7F
    sec                             ; 8A81
    sbc  $0600                      ; 8A82
    bcc  @skip2                     ; 8A85
    lsr  a                          ; 8A87
    beq  @skip2                     ; 8A88
    tay                             ; 8A8A
    lda  zp_fill_tile               ; 8A8B
@loop:
    sta  vram_queue,x               ; 8A8D
    inx                             ; 8A90
    dey                             ; 8A91
    bne  @loop                      ; 8A92
    beq  @skip2                     ; 8A94
@skip:
    lda  zp_num_width               ; 8A96
    sec                             ; 8A98
    sbc  $0600                      ; 8A99
    bcc  @skip2                     ; 8A9C
    beq  @skip2                     ; 8A9E
    tay                             ; 8AA0
    lda  zp_fill_tile               ; 8AA1
@loop2:
    sta  vram_queue,x               ; 8AA3
    inx                             ; 8AA6
    dey                             ; 8AA7
    bne  @loop2                     ; 8AA8
@skip2:
    ldy  #$00                       ; 8AAA
@loop3:
    tya                             ; 8AAC
    clc                             ; 8AAD
    adc  $0C                        ; 8AAE
    sta  vram_queue,x               ; 8AB0
    inx                             ; 8AB3
    iny                             ; 8AB4
    cpy  $0600                      ; 8AB5
    bne  @loop3                     ; 8AB8
    lda  $0617                      ; 8ABA
    cmp  #$01                       ; 8ABD
    beq  @skip5                     ; 8ABF
    cmp  #$00                       ; 8AC1
    beq  @skip4                     ; 8AC3
    lda  zp_num_width               ; 8AC5
    sec                             ; 8AC7
    sbc  $0600                      ; 8AC8
    bcc  @skip5                     ; 8ACB
    lsr  a                          ; 8ACD
    bne  @skip3                     ; 8ACE
    bcc  @skip5                     ; 8AD0
    lda  #$01                       ; 8AD2
@skip3:
    tay                             ; 8AD4
    lda  zp_fill_tile               ; 8AD5
@loop4:
    sta  vram_queue,x               ; 8AD7
    inx                             ; 8ADA
    dey                             ; 8ADB
    bne  @loop4                     ; 8ADC
    beq  @skip5                     ; 8ADE
@skip4:
    lda  zp_num_width               ; 8AE0
    sec                             ; 8AE2
    sbc  $0600                      ; 8AE3
    bcc  @skip5                     ; 8AE6
    beq  @skip5                     ; 8AE8
    tay                             ; 8AEA
    lda  zp_fill_tile               ; 8AEB
@loop5:
    sta  vram_queue,x               ; 8AED
    inx                             ; 8AF0
    dey                             ; 8AF1
    bne  @loop5                     ; 8AF2
@skip5:
    lda  #$FF                       ; 8AF4
    sta  zp_vram_queue_on           ; 8AF6
    jsr  WaitNMI                    ; 8AF8
    lda  $0E                        ; 8AFB
    clc                             ; 8AFD
    adc  zp_num_width               ; 8AFE
    sta  $0E                        ; 8B00
    lda  $0F                        ; 8B02
    adc  #$00                       ; 8B04
    sta  $0F                        ; 8B06
    rts                             ; 8B08

; bank 06
MenuString:
    lda  #>(MenuGroups)             ; 8B09
    sta  $03                        ; 8B0B
    lda  $6A                        ; 8B0D
    asl  a                          ; 8B0F
    sta  $02                        ; 8B10
    lda  #$06                       ; 8B12
    sta  $0141                      ; 8B14
    lda  zp_cur_bank                ; 8B17
    sta  $0149                      ; 8B19
    ldy  #$00                       ; 8B1C
    jsr  FarRead_Text               ; 8B1E
    pha                             ; 8B21
    iny                             ; 8B22
    jsr  FarRead_Text               ; 8B23
    sta  $03                        ; 8B26
    pla                             ; 8B28
    sta  $02                        ; 8B29
    lda  $02                        ; 8B2B
    clc                             ; 8B2D
    adc  $69                        ; 8B2E
    sta  $02                        ; 8B30
    lda  $03                        ; 8B32
    adc  #$00                       ; 8B34
    sta  $03                        ; 8B36
    lda  $02                        ; 8B38
    clc                             ; 8B3A
    adc  $69                        ; 8B3B
    sta  $02                        ; 8B3D
    lda  $03                        ; 8B3F
    adc  #$00                       ; 8B41
    sta  $03                        ; 8B43
    ldy  #$00                       ; 8B45
    jsr  FarRead_Text               ; 8B47
    pha                             ; 8B4A
    iny                             ; 8B4B
    jsr  FarRead_Text               ; 8B4C
    sta  $03                        ; 8B4F
    pla                             ; 8B51
    sta  $02                        ; 8B52
    ldy  #$00                       ; 8B54
@loop:
    lda  #$06                       ; 8B56
    sta  $0141                      ; 8B58
    lda  zp_cur_bank                ; 8B5B
    sta  $0149                      ; 8B5D
    jsr  FarRead_Text               ; 8B60
    cmp  #$0D                       ; 8B63
    beq  @done                      ; 8B65
    sta  $0D                        ; 8B67
    cmp  #$B0                       ; 8B69
    bcc  @skip                      ; 8B6B
    iny                             ; 8B6D
    jsr  FarRead_Text               ; 8B6E
    sta  $0C                        ; 8B71
    lda  #$00                       ; 8B73
    sta  $53                        ; 8B75
    beq  @skip2                     ; 8B77
@skip:
    lda  #$01                       ; 8B79
    sta  $53                        ; 8B7B
@skip2:
    iny                             ; 8B7D
    tya                             ; 8B7E
    pha                             ; 8B7F
    lda  $03                        ; 8B80
    pha                             ; 8B82
    lda  $02                        ; 8B83
    pha                             ; 8B85
    jsr  DrawWideGlyph                    ; 8B86
    lda  $88                        ; 8B89
    beq  @skip3                     ; 8B8B
    lda  $0E                        ; 8B8D
    cmp  $77                        ; 8B8F
    bcc  @skip3                     ; 8B91
    lda  $78                        ; 8B93
    clc                             ; 8B95
    adc  #$40                       ; 8B96
    sta  $78                        ; 8B98
    sta  $0E                        ; 8B9A
    lda  $79                        ; 8B9C
    adc  #$00                       ; 8B9E
    sta  $79                        ; 8BA0
    sta  $0F                        ; 8BA2
    lda  $77                        ; 8BA4
    clc                             ; 8BA6
    adc  #$40                       ; 8BA7
    sta  $77                        ; 8BA9
@skip3:
    pla                             ; 8BAB
    sta  $02                        ; 8BAC
    pla                             ; 8BAE
    sta  $03                        ; 8BAF
    pla                             ; 8BB1
    tay                             ; 8BB2
    jmp  @loop                      ; 8BB3

@done:
    rts                             ; 8BB6

FontAddr:
    lda  #$07                       ; 8BB7
    sta  $43                        ; 8BB9
    lda  #$00                       ; 8BBB
    sta  $0C                        ; 8BBD
    lda  $0D                        ; 8BBF
    asl  a                          ; 8BC1
    rol  $0C                        ; 8BC2
    asl  a                          ; 8BC4
    rol  $0C                        ; 8BC5
    asl  a                          ; 8BC7
    rol  $0C                        ; 8BC8
    asl  a                          ; 8BCA
    rol  $0C                        ; 8BCB
    clc                             ; 8BCD
    adc  #$00                       ; 8BCE
    sta  $04                        ; 8BD0
    lda  $0C                        ; 8BD2
    adc  #$80                       ; 8BD4
    sta  $05                        ; 8BD6
    rts                             ; 8BD8

; two-byte glyph -> bank/address
WideGlyphAddr:
    lda  $53                        ; 8BD9
    beq  @skip                      ; 8BDB
    jmp  FontAddr                   ; 8BDD

@skip:
    lda  #$00                       ; 8BE0
    sta  $43                        ; 8BE2
    lda  $0C                        ; 8BE4
    sec                             ; 8BE6
    sbc  #$A1                       ; 8BE7
    sta  $0C                        ; 8BE9
    lda  $0D                        ; 8BEB
    sec                             ; 8BED
    sbc  #$B0                       ; 8BEE
    sta  $0D                        ; 8BF0
    beq  @skip2                     ; 8BF2
    tay                             ; 8BF4
    lda  #$00                       ; 8BF5
    sta  $07                        ; 8BF7
    sta  $0D                        ; 8BF9
@loop:
    lda  $0D                        ; 8BFB
    clc                             ; 8BFD
    adc  #$5E                       ; 8BFE
    sta  $0D                        ; 8C00
    lda  $07                        ; 8C02
    adc  #$00                       ; 8C04
    sta  $07                        ; 8C06
    dey                             ; 8C08
    bne  @loop                      ; 8C09
    lda  $0C                        ; 8C0B
    clc                             ; 8C0D
    adc  $0D                        ; 8C0E
    sta  $0C                        ; 8C10
    lda  $07                        ; 8C12
    adc  #$00                       ; 8C14
    sta  $0D                        ; 8C16
    ldy  #$00                       ; 8C18
@loop2:
    lda  $0D                        ; 8C1A
    cmp  #$04                       ; 8C1C
    bcc  @skip2                     ; 8C1E
    sec                             ; 8C20
    sbc  #$04                       ; 8C21
    sta  $0D                        ; 8C23
    inc  $43                        ; 8C25
    bne  @loop2                     ; 8C27
@skip2:
    lda  $0C                        ; 8C29
    pha                             ; 8C2B
    lsr  $0C                        ; 8C2C
    asl  $0C                        ; 8C2E
    asl  $0C                        ; 8C30
    rol  $0D                        ; 8C32
    asl  $0C                        ; 8C34
    rol  $0D                        ; 8C36
    asl  $0C                        ; 8C38
    rol  $0D                        ; 8C3A
    asl  $0C                        ; 8C3C
    rol  $0D                        ; 8C3E
    asl  $0C                        ; 8C40
    rol  $0D                        ; 8C42
    lda  $0D                        ; 8C44
    clc                             ; 8C46
    adc  #$80                       ; 8C47
    sta  $0D                        ; 8C49
    sta  $05                        ; 8C4B
    lda  $0C                        ; 8C4D
    sta  $04                        ; 8C4F
    lda  $04                        ; 8C51
    sec                             ; 8C53
    sbc  #$C0                       ; 8C54
    lda  $05                        ; 8C56
    sbc  #$FF                       ; 8C58
    bcc  @skip3                     ; 8C5A
    txa                             ; 8C5C
    pha                             ; 8C5D
    lda  $43                        ; 8C5E
    asl  a                          ; 8C60
    asl  a                          ; 8C61
    tax                             ; 8C62
    lda  WideGlyphSlots,x                    ; 8C63
    sta  $05                        ; 8C66
    inx                             ; 8C68
    lda  WideGlyphSlots,x                    ; 8C69
    sta  $04                        ; 8C6C
    inx                             ; 8C6E
    lda  WideGlyphSlots,x                    ; 8C6F
    sta  $43                        ; 8C72
    pla                             ; 8C74
    tax                             ; 8C75
@skip3:
    pla                             ; 8C76
    and  #$01                       ; 8C77
    beq  @done                      ; 8C79
    lda  $04                        ; 8C7B
    clc                             ; 8C7D
    adc  #$08                       ; 8C7E
    sta  $04                        ; 8C80
@done:
    rts                             ; 8C82

; 8 x 4 bytes, by $43: a glyph source pointer (hi, lo: FE00-FFC0 in steps of 40) used instead when the computed one reaches FFC0 or more, then the new $43 (always 5); the fourth byte is unused
WideGlyphSlots:
    .byte $FE,$00,$05,$00,$FE,$40,$05,$00,$FE,$80,$05,$00,$FE,$C0,$05,$00; 8C83
    .byte $FF,$00,$05,$00,$FF,$40,$05,$00,$FF,$80,$05,$00,$FF,$C0,$05,$00; 8C93
QueueWideGlyph:
    lda  $04                        ; 8CA3
    sta  $02                        ; 8CA5
    lda  $05                        ; 8CA7
    sta  $03                        ; 8CA9
    lda  $43                        ; 8CAB
    clc                             ; 8CAD
    adc  #$08                       ; 8CAE
    sta  $0141                      ; 8CB0
    lda  zp_cur_bank                ; 8CB3
    sta  $0149                      ; 8CB5
    lda  $53                        ; 8CB8
    beq  @skip                      ; 8CBA
    ldy  #$08                       ; 8CBC
    lda  #$00                       ; 8CBE
    sta  $8D                        ; 8CC0
    lda  $0618                      ; 8CC2
    jsr  FontPlane                    ; 8CC5
@loop:
    inx                             ; 8CC8
    sta  vram_queue,x               ; 8CC9
    dey                             ; 8CCC
    bne  @loop                      ; 8CCD
    ldy  #$08                       ; 8CCF
    lda  #$00                       ; 8CD1
    sta  $8D                        ; 8CD3
    lda  $0619                      ; 8CD5
    jsr  FontPlane                    ; 8CD8
@loop2:
    inx                             ; 8CDB
    sta  vram_queue,x               ; 8CDC
    dey                             ; 8CDF
    bne  @loop2                     ; 8CE0
    lda  #$01                       ; 8CE2
    bne  @skip2                     ; 8CE4
@skip:
    lda  #$04                       ; 8CE6
@skip2:
    sta  $06                        ; 8CE8
@loop3:
    ldy  #$00                       ; 8CEA
@loop4:
    lda  $75                        ; 8CEC
    bne  @skip3                     ; 8CEE
    jsr  FarRead_Text               ; 8CF0
    sta  $8D                        ; 8CF3
    lda  $0618                      ; 8CF5
    jsr  FontPlane                    ; 8CF8
    jmp  @skip4                     ; 8CFB

@skip3:
    lda  #$00                       ; 8CFE
    sta  $8D                        ; 8D00
    lda  $0618                      ; 8D02
    jsr  FontPlane                    ; 8D05
@skip4:
    inx                             ; 8D08
    sta  vram_queue,x               ; 8D09
    iny                             ; 8D0C
    cpy  #$08                       ; 8D0D
    bne  @loop4                     ; 8D0F
    ldy  #$00                       ; 8D11
@loop5:
    lda  $75                        ; 8D13
    bne  @skip5                     ; 8D15
    jsr  FarRead_Text               ; 8D17
    sta  $8D                        ; 8D1A
    lda  $0619                      ; 8D1C
    jsr  FontPlane                    ; 8D1F
    jmp  @skip6                     ; 8D22

@skip5:
    lda  #$00                       ; 8D25
    sta  $8D                        ; 8D27
    lda  $0619                      ; 8D29
    jsr  FontPlane                    ; 8D2C
@skip6:
    inx                             ; 8D2F
    sta  vram_queue,x               ; 8D30
    iny                             ; 8D33
    cpy  #$08                       ; 8D34
    bne  @loop5                     ; 8D36
    lda  $02                        ; 8D38
    clc                             ; 8D3A
    adc  #$10                       ; 8D3B
    sta  $02                        ; 8D3D
    lda  $03                        ; 8D3F
    adc  #$00                       ; 8D41
    sta  $03                        ; 8D43
    dec  $06                        ; 8D45
    bne  @loop3                     ; 8D47
    rts                             ; 8D49

QueueGlyphTile:
    lda  $82                        ; 8D4A
    inx                             ; 8D4C
    sta  vram_queue,x               ; 8D4D
    lda  $53                        ; 8D50
    bne  @done                      ; 8D52
    lda  $82                        ; 8D54
    inx                             ; 8D56
    sta  vram_queue,x               ; 8D57
@done:
    rts                             ; 8D5A

DrawWideGlyph:
    jsr  WaitNMI                    ; 8D5B
    ldx  #$00                       ; 8D5E
    lda  $53                        ; 8D60
    beq  @skip                      ; 8D62
    lda  #$01                       ; 8D64
    bne  @skip2                     ; 8D66
@skip:
    lda  #$02                       ; 8D68
@skip2:
    inx                             ; 8D6A
    sta  vram_queue,x               ; 8D6B
    lda  $0F                        ; 8D6E
    inx                             ; 8D70
    sta  vram_queue,x               ; 8D71
    lda  $0E                        ; 8D74
    inx                             ; 8D76
    sta  vram_queue,x               ; 8D77
    lda  $0A                        ; 8D7A
    sta  $08                        ; 8D7C
    lda  $09                        ; 8D7E
    sta  $07                        ; 8D80
    ror  $08                        ; 8D82
    ror  $07                        ; 8D84
    ror  $08                        ; 8D86
    ror  $07                        ; 8D88
    ror  $08                        ; 8D8A
    ror  $07                        ; 8D8C
    ror  $08                        ; 8D8E
    ror  $07                        ; 8D90
    lda  $75                        ; 8D92
    beq  @skip3                     ; 8D94
    jsr  QueueGlyphTile                    ; 8D96
    jmp  @skip4                     ; 8D99

@skip3:
    lda  $07                        ; 8D9C
    inx                             ; 8D9E
    sta  vram_queue,x               ; 8D9F
    lda  $53                        ; 8DA2
    bne  @skip4                     ; 8DA4
    lda  $07                        ; 8DA6
    clc                             ; 8DA8
    adc  #$01                       ; 8DA9
    sta  $07                        ; 8DAB
    inx                             ; 8DAD
    sta  vram_queue,x               ; 8DAE
@skip4:
    lda  $53                        ; 8DB1
    beq  @skip5                     ; 8DB3
    lda  #$01                       ; 8DB5
    bne  @skip6                     ; 8DB7
@skip5:
    lda  #$02                       ; 8DB9
@skip6:
    inx                             ; 8DBB
    sta  vram_queue,x               ; 8DBC
    lda  $0E                        ; 8DBF
    clc                             ; 8DC1
    adc  #$20                       ; 8DC2
    pha                             ; 8DC4
    lda  $0F                        ; 8DC5
    adc  #$00                       ; 8DC7
    inx                             ; 8DC9
    sta  vram_queue,x               ; 8DCA
    pla                             ; 8DCD
    inx                             ; 8DCE
    sta  vram_queue,x               ; 8DCF
    lda  $75                        ; 8DD2
    beq  @skip7                     ; 8DD4
    jsr  QueueGlyphTile                    ; 8DD6
    jmp  @skip8                     ; 8DD9

@skip7:
    lda  $07                        ; 8DDC
    clc                             ; 8DDE
    adc  #$01                       ; 8DDF
    sta  $07                        ; 8DE1
    inx                             ; 8DE3
    sta  vram_queue,x               ; 8DE4
    lda  $53                        ; 8DE7
    bne  @skip8                     ; 8DE9
    lda  $07                        ; 8DEB
    clc                             ; 8DED
    adc  #$01                       ; 8DEE
    inx                             ; 8DF0
    sta  vram_queue,x               ; 8DF1
@skip8:
    lda  $53                        ; 8DF4
    beq  @skip9                     ; 8DF6
    lda  #$20                       ; 8DF8
    bne  @skip10                    ; 8DFA
@skip9:
    lda  #$40                       ; 8DFC
@skip10:
    inx                             ; 8DFE
    sta  vram_queue,x               ; 8DFF
    lda  $0A                        ; 8E02
    inx                             ; 8E04
    sta  vram_queue,x               ; 8E05
    lda  $09                        ; 8E08
    inx                             ; 8E0A
    sta  vram_queue,x               ; 8E0B
    jsr  WideGlyphAddr              ; 8E0E
    jsr  QueueWideGlyph                    ; 8E11
    lda  #$03                       ; 8E14
    sta  vram_queue                 ; 8E16
    lda  #$FF                       ; 8E19
    sta  zp_vram_queue_on           ; 8E1B
    lda  $53                        ; 8E1D
    bne  @skip11                    ; 8E1F
    lda  $09                        ; 8E21
    clc                             ; 8E23
    adc  #$40                       ; 8E24
    sta  $09                        ; 8E26
    lda  $0A                        ; 8E28
    adc  #$00                       ; 8E2A
    sta  $0A                        ; 8E2C
    lda  $0E                        ; 8E2E
    clc                             ; 8E30
    adc  #$02                       ; 8E31
    sta  $0E                        ; 8E33
    lda  $0F                        ; 8E35
    adc  #$00                       ; 8E37
    sta  $0F                        ; 8E39
    rts                             ; 8E3B

@skip11:
    lda  $09                        ; 8E3C
    clc                             ; 8E3E
    adc  #$20                       ; 8E3F
    sta  $09                        ; 8E41
    lda  $0A                        ; 8E43
    adc  #$00                       ; 8E45
    sta  $0A                        ; 8E47
    lda  $0E                        ; 8E49
    clc                             ; 8E4B
    adc  #$01                       ; 8E4C
    sta  $0E                        ; 8E4E
    lda  $0F                        ; 8E50
    adc  #$00                       ; 8E52
    sta  $0F                        ; 8E54
    lda  #$00                       ; 8E56
    sta  $53                        ; 8E58
    rts                             ; 8E5A

DrawWideGlyphPPU:
    lda  $0F                        ; 8E5B
    sta  PPUADDR                    ; 8E5D
    lda  $0E                        ; 8E60
    sta  PPUADDR                    ; 8E62
    lda  $0A                        ; 8E65
    sta  $08                        ; 8E67
    lda  $09                        ; 8E69
    sta  $07                        ; 8E6B
    lsr  $08                        ; 8E6D
    ror  $07                        ; 8E6F
    lsr  $08                        ; 8E71
    ror  $07                        ; 8E73
    lsr  $08                        ; 8E75
    ror  $07                        ; 8E77
    lsr  $08                        ; 8E79
    ror  $07                        ; 8E7B
    lda  $07                        ; 8E7D
    sta  PPUDATA                    ; 8E7F
    lda  $53                        ; 8E82
    bne  @skip                      ; 8E84
    lda  $07                        ; 8E86
    clc                             ; 8E88
    adc  #$01                       ; 8E89
    sta  $07                        ; 8E8B
    sta  PPUDATA                    ; 8E8D
@skip:
    lda  $0E                        ; 8E90
    clc                             ; 8E92
    adc  #$20                       ; 8E93
    pha                             ; 8E95
    lda  $0F                        ; 8E96
    adc  #$00                       ; 8E98
    sta  PPUADDR                    ; 8E9A
    pla                             ; 8E9D
    sta  PPUADDR                    ; 8E9E
    lda  $07                        ; 8EA1
    clc                             ; 8EA3
    adc  #$01                       ; 8EA4
    sta  $07                        ; 8EA6
    sta  PPUDATA                    ; 8EA8
    lda  $53                        ; 8EAB
    bne  @skip2                     ; 8EAD
    lda  $07                        ; 8EAF
    clc                             ; 8EB1
    adc  #$01                       ; 8EB2
    sta  PPUDATA                    ; 8EB4
@skip2:
    jsr  WideGlyphAddr              ; 8EB7
    jsr  WriteWideGlyphTiles                    ; 8EBA
    lda  $53                        ; 8EBD
    bne  @skip3                     ; 8EBF
    lda  $09                        ; 8EC1
    clc                             ; 8EC3
    adc  #$40                       ; 8EC4
    sta  $09                        ; 8EC6
    lda  $0A                        ; 8EC8
    adc  #$00                       ; 8ECA
    sta  $0A                        ; 8ECC
    lda  $0E                        ; 8ECE
    clc                             ; 8ED0
    adc  #$02                       ; 8ED1
    sta  $0E                        ; 8ED3
    lda  $0F                        ; 8ED5
    adc  #$00                       ; 8ED7
    sta  $0F                        ; 8ED9
    rts                             ; 8EDB

@skip3:
    lda  $09                        ; 8EDC
    clc                             ; 8EDE
    adc  #$20                       ; 8EDF
    sta  $09                        ; 8EE1
    lda  $0A                        ; 8EE3
    adc  #$00                       ; 8EE5
    sta  $0A                        ; 8EE7
    lda  $0E                        ; 8EE9
    clc                             ; 8EEB
    adc  #$01                       ; 8EEC
    sta  $0E                        ; 8EEE
    lda  $0F                        ; 8EF0
    adc  #$00                       ; 8EF2
    sta  $0F                        ; 8EF4
    lda  #$00                       ; 8EF6
    sta  $53                        ; 8EF8
    rts                             ; 8EFA

; second menu-text reader (bank 06)
MenuStringB:
    lda  #>(MenuGroups)             ; 8EFB
    sta  $03                        ; 8EFD
    lda  $6A                        ; 8EFF
    asl  a                          ; 8F01
    sta  $02                        ; 8F02
    lda  #$06                       ; 8F04
    sta  $0141                      ; 8F06
    lda  zp_cur_bank                ; 8F09
    sta  $0149                      ; 8F0B
    ldy  #$00                       ; 8F0E
    jsr  FarRead_Text               ; 8F10
    pha                             ; 8F13
    iny                             ; 8F14
    jsr  FarRead_Text               ; 8F15
    sta  $03                        ; 8F18
    pla                             ; 8F1A
    sta  $02                        ; 8F1B
    lda  $02                        ; 8F1D
    clc                             ; 8F1F
    adc  $69                        ; 8F20
    sta  $02                        ; 8F22
    lda  $03                        ; 8F24
    adc  #$00                       ; 8F26
    sta  $03                        ; 8F28
    lda  $02                        ; 8F2A
    clc                             ; 8F2C
    adc  $69                        ; 8F2D
    sta  $02                        ; 8F2F
    lda  $03                        ; 8F31
    adc  #$00                       ; 8F33
    sta  $03                        ; 8F35
    ldy  #$00                       ; 8F37
    jsr  FarRead_Text               ; 8F39
    pha                             ; 8F3C
    iny                             ; 8F3D
    jsr  FarRead_Text               ; 8F3E
    sta  $03                        ; 8F41
    pla                             ; 8F43
    sta  $02                        ; 8F44
    ldy  #$00                       ; 8F46
@loop:
    lda  #$06                       ; 8F48
    sta  $0141                      ; 8F4A
    lda  zp_cur_bank                ; 8F4D
    sta  $0149                      ; 8F4F
    jsr  FarRead_Text               ; 8F52
    cmp  #$0D                       ; 8F55
    beq  @done                      ; 8F57
    sta  $0D                        ; 8F59
    cmp  #$B0                       ; 8F5B
    bcc  @skip                      ; 8F5D
    iny                             ; 8F5F
    jsr  FarRead_Text               ; 8F60
    sta  $0C                        ; 8F63
    lda  #$00                       ; 8F65
    sta  $53                        ; 8F67
    beq  @skip2                     ; 8F69
@skip:
    lda  #$01                       ; 8F6B
    sta  $53                        ; 8F6D
@skip2:
    iny                             ; 8F6F
    tya                             ; 8F70
    pha                             ; 8F71
    lda  $03                        ; 8F72
    pha                             ; 8F74
    lda  $02                        ; 8F75
    pha                             ; 8F77
    jsr  DrawWideGlyphPPU                    ; 8F78
    lda  $88                        ; 8F7B
    beq  @skip3                     ; 8F7D
    lda  $0E                        ; 8F7F
    cmp  $77                        ; 8F81
    bcc  @skip3                     ; 8F83
    lda  $78                        ; 8F85
    clc                             ; 8F87
    adc  #$40                       ; 8F88
    sta  $78                        ; 8F8A
    sta  $0E                        ; 8F8C
    lda  $79                        ; 8F8E
    adc  #$00                       ; 8F90
    sta  $79                        ; 8F92
    sta  $0F                        ; 8F94
    lda  $77                        ; 8F96
    clc                             ; 8F98
    adc  #$40                       ; 8F99
    sta  $77                        ; 8F9B
@skip3:
    pla                             ; 8F9D
    sta  $02                        ; 8F9E
    pla                             ; 8FA0
    sta  $03                        ; 8FA1
    pla                             ; 8FA3
    tay                             ; 8FA4
    jmp  @loop                      ; 8FA5

@done:
    rts                             ; 8FA8

WriteWideGlyphTiles:
    lda  $0A                        ; 8FA9
    sta  PPUADDR                    ; 8FAB
    lda  $09                        ; 8FAE
    sta  PPUADDR                    ; 8FB0
    lda  $04                        ; 8FB3
    sta  $02                        ; 8FB5
    lda  $05                        ; 8FB7
    sta  $03                        ; 8FB9
    lda  $43                        ; 8FBB
    clc                             ; 8FBD
    adc  #$08                       ; 8FBE
    sta  $0141                      ; 8FC0
    lda  zp_cur_bank                ; 8FC3
    sta  $0149                      ; 8FC5
    lda  $53                        ; 8FC8
    beq  @skip                      ; 8FCA
    ldy  #$08                       ; 8FCC
    lda  #$00                       ; 8FCE
    sta  $8D                        ; 8FD0
    lda  $0618                      ; 8FD2
    jsr  FontPlane                    ; 8FD5
@loop:
    sta  PPUDATA                    ; 8FD8
    dey                             ; 8FDB
    bne  @loop                      ; 8FDC
    ldy  #$08                       ; 8FDE
    lda  #$00                       ; 8FE0
    sta  $8D                        ; 8FE2
    lda  $0619                      ; 8FE4
    jsr  FontPlane                    ; 8FE7
@loop2:
    sta  PPUDATA                    ; 8FEA
    dey                             ; 8FED
    bne  @loop2                     ; 8FEE
    lda  #$01                       ; 8FF0
    bne  @skip2                     ; 8FF2
@skip:
    lda  #$04                       ; 8FF4
@skip2:
    sta  $06                        ; 8FF6
@loop3:
    ldy  #$00                       ; 8FF8
@loop4:
    jsr  FarRead_Text               ; 8FFA
    sta  $8D                        ; 8FFD
    lda  $0618                      ; 8FFF
    jsr  FontPlane                    ; 9002
    sta  PPUDATA                    ; 9005
    iny                             ; 9008
    cpy  #$08                       ; 9009
    bne  @loop4                     ; 900B
    ldy  #$00                       ; 900D
@loop5:
    jsr  FarRead_Text               ; 900F
    sta  $8D                        ; 9012
    lda  $0619                      ; 9014
    jsr  FontPlane                    ; 9017
    sta  PPUDATA                    ; 901A
    iny                             ; 901D
    cpy  #$08                       ; 901E
    bne  @loop5                     ; 9020
    lda  $02                        ; 9022
    clc                             ; 9024
    adc  #$10                       ; 9025
    sta  $02                        ; 9027
    lda  $03                        ; 9029
    adc  #$00                       ; 902B
    sta  $03                        ; 902D
    dec  $06                        ; 902F
    bne  @loop3                     ; 9031
    rts                             ; 9033

; by enemy layout $6F46 0-2: the slot list EnemySlotPos reads (063F, 063E per slot); layouts 0 and 2 share _00
EnemySlotPosTable:
    .word EnemySlotPosTable_00, EnemySlotPosTable_01, EnemySlotPosTable_00     ; 9034
; by enemy layout $6F46 0-2: the pixel positions EnemySlotGfx reads (063A, 063B per slot, then EnemyRectAddr)
EnemySlotGfxTable:
    .word EnemySlotGfxTable_00, EnemySlotGfxTable_02, EnemySlotGfxTable_02; 903A
; layouts 0 and 2: (063F, 063E) for slots 0-2: 06 50, 08 90, 0A D0
EnemySlotPosTable_00:
    .byte $06,$50                                               ; 9040 slot 0
    .byte $08,$90                                               ; 9042 slot 1
    .byte $0A,$D0                                               ; 9044 slot 2
; layout 1: (063F, 063E) for slots 0-2: 06 50, 0A D0, 0D 10 (was .byte $46,$90 in the table before 2026-11-29)
EnemySlotPosTable_01:
    .byte $06,$50                                               ; 9046 slot 0
    .byte $0A,$D0                                               ; 9048 slot 1
    .byte $0D,$10                                               ; 904A slot 2
; layout 0: (063A, 063B) pixel position of slots 0-5: 10 30, 10 60, 40 30, 40 60, 70 30, 70 60
EnemySlotGfxTable_00:
    .byte $10,$30                                               ; 904C slot 0
    .byte $10,$60                                               ; 904E slot 1
    .byte $40,$30                                               ; 9050 slot 2
    .byte $40,$60                                               ; 9052 slot 3
    .byte $70,$30                                               ; 9054 slot 4
    .byte $70,$60                                               ; 9056 slot 5
; layouts 1 and 2: (063A, 063B) of slots 0-4: 10 30, 40 30, 40 60, 70 30, 70 60
EnemySlotGfxTable_02:
    .byte $10,$30                                               ; 9058 slot 0
    .byte $40,$30                                               ; 905A slot 1
    .byte $40,$60                                               ; 905C slot 2
    .byte $70,$30                                               ; 905E slot 3
    .byte $70,$60                                               ; 9060 slot 4
SetEnemySlotPos:
    tya                             ; 9062
    pha                             ; 9063
    tya                             ; 9064
    jsr  EnemySlotPos                    ; 9065
    txa                             ; 9068
    tay                             ; 9069
    lda  $063F                      ; 906A
    sta  $6F90,y                    ; 906D
    lda  $063E                      ; 9070
    sta  $6F8A,y                    ; 9073
    pla                             ; 9076
    tay                             ; 9077
    rts                             ; 9078

EnemySlotPos:
    pha                             ; 9079
    lda  $6F46                      ; 907A
    asl  a                          ; 907D
    tay                             ; 907E
    lda  EnemySlotPosTable,y                    ; 907F
    sta  $02                        ; 9082
    iny                             ; 9084
    lda  EnemySlotPosTable,y                    ; 9085
    sta  $03                        ; 9088
    pla                             ; 908A
    asl  a                          ; 908B
    tay                             ; 908C
    lda  ($02),y                    ; 908D
    sta  $063F                      ; 908F
    iny                             ; 9092
    lda  ($02),y                    ; 9093
    sta  $063E                      ; 9095
    rts                             ; 9098

EnemySlotGfx:
    pha                             ; 9099
    tay                             ; 909A
    lda  $6F90,y                    ; 909B
    sta  $063F                      ; 909E
    lda  $6F8A,y                    ; 90A1
    sta  $063E                      ; 90A4
    lda  $6F46                      ; 90A7
    asl  a                          ; 90AA
    tay                             ; 90AB
    lda  EnemySlotGfxTable,y                    ; 90AC
    sta  $02                        ; 90AF
    iny                             ; 90B1
    lda  EnemySlotGfxTable,y                    ; 90B2
    sta  $03                        ; 90B5
    pla                             ; 90B7
    asl  a                          ; 90B8
    tay                             ; 90B9
    lda  ($02),y                    ; 90BA
    sta  $063A                      ; 90BC
    iny                             ; 90BF
    lda  ($02),y                    ; 90C0
    sta  $063B                      ; 90C2
    lda  #$00                       ; 90C5
    sta  $0640                      ; 90C7
    rts                             ; 90CA

PlaceEnemies:
    lda  #$00                       ; 90CB
    sta  zp_num_mid                 ; 90CD
    sta  zp_num_hi                  ; 90CF
    lda  enemy_ids                  ; 90D1
    sta  zp_num_lo                  ; 90D4
    lda  #$01                       ; 90D6
    sta  $91                        ; 90D8
    ldy  #$00                       ; 90DA
    ldx  #$00                       ; 90DC
    jsr  SetEnemySlotPos                    ; 90DE
    inx                             ; 90E1
    cpx  enemy_count                ; 90E2
    bcs  @skip2                     ; 90E5
@loop:
    ldy  #$00                       ; 90E7
    lda  enemy_ids,x                ; 90E9
@loop2:
    cmp  a:$8E,y                    ; 90EC
    beq  @skip                      ; 90EF
    iny                             ; 90F1
    cpy  $91                        ; 90F2
    bcc  @loop2                     ; 90F4
    sta  a:$8E,y                    ; 90F6
    inc  $91                        ; 90F9
@skip:
    jsr  SetEnemySlotPos                    ; 90FB
    inx                             ; 90FE
    cpx  enemy_count                ; 90FF
    bcc  @loop                      ; 9102
@skip2:
    lda  #$00                       ; 9104
    jsr  EnemySlotPos                    ; 9106
    lda  #$00                       ; 9109
    sta  $0640                      ; 910B
    lda  zp_num_lo                  ; 910E
    jsr  EnemyGfxPtr                ; 9110
    jsr  LoadEnemyPalette                    ; 9113
    jsr  RunRamStub96D3                    ; 9116
    lda  zp_num_mid                 ; 9119
    beq  @skip3                     ; 911B
    pha                             ; 911D
    lda  #$01                       ; 911E
    jsr  EnemySlotPos                    ; 9120
    pla                             ; 9123
    jsr  EnemyGfxPtr                ; 9124
    jsr  RunRamStub96D3                    ; 9127
@skip3:
    lda  zp_num_hi                  ; 912A
    beq  @done                      ; 912C
    pha                             ; 912E
    lda  #$02                       ; 912F
    jsr  EnemySlotPos                    ; 9131
    pla                             ; 9134
    jsr  EnemyGfxPtr                ; 9135
    jsr  RunRamStub96D3                    ; 9138
@done:
    rts                             ; 913B

DrawEnemies:
    jsr  PlaceEnemies                    ; 913C
    lda  #$00                       ; 913F
@loop:
    pha                             ; 9141
    jsr  EnemySlotGfx                    ; 9142
    jsr  EnemyRectAddr                    ; 9145
    pla                             ; 9148
    pha                             ; 9149
    tax                             ; 914A
    lda  enemy_hp_lo,x              ; 914B
    ora  enemy_hp_hi,x              ; 914E
    beq  @skip                      ; 9151
    lda  enemy_ids,x                ; 9153
    jsr  EnemyGfxPtr                ; 9156
    lda  #$00                       ; 9159
    sta  $063C                      ; 915B
    jsr  EnemyAttributes                    ; 915E
    ldy  #$00                       ; 9161
    jsr  DrawEnemyTiles                    ; 9163
@skip:
    pla                             ; 9166
    clc                             ; 9167
    adc  #$01                       ; 9168
    cmp  enemy_count                ; 916A
    bcc  @loop                      ; 916D
    jsr  QueueBattleAttrs                    ; 916F
    rts                             ; 9172

; bank 34/33
EnemyGfxPtr:
    cmp  #$35                       ; 9173
    bcs  @skip                      ; 9175
    pha                             ; 9177
    lda  #$34                       ; 9178
    pha                             ; 917A
    bne  @skip2                     ; 917B
@skip:
    sec                             ; 917D
    sbc  #$35                       ; 917E
    pha                             ; 9180
    lda  #$33                       ; 9181
    pha                             ; 9183
@skip2:
    lda  #$80                       ; 9184
    sta  $03                        ; 9186
    lda  #$00                       ; 9188
    sta  $02                        ; 918A
    pla                             ; 918C
    sta  $0131                      ; 918D
    lda  zp_cur_bank                ; 9190
    sta  $0139                      ; 9192
    pla                             ; 9195
    asl  a                          ; 9196
    tay                             ; 9197
    jsr  $0130                      ; 9198
    pha                             ; 919B
    iny                             ; 919C
    jsr  $0130                      ; 919D
    sta  $03                        ; 91A0
    pla                             ; 91A2
    sta  $02                        ; 91A3
    rts                             ; 91A5

QueueBattleAttrs:
    ldx  #$01                       ; 91A6
    lda  #$40                       ; 91A8
    sta  vram_queue,x               ; 91AA
    inx                             ; 91AD
    lda  #$23                       ; 91AE
    sta  vram_queue,x               ; 91B0
    inx                             ; 91B3
    lda  #$C0                       ; 91B4
    sta  vram_queue,x               ; 91B6
    inx                             ; 91B9
    ldy  #$00                       ; 91BA
@loop:
    lda  menu_scratch,y             ; 91BC
    sta  vram_queue,x               ; 91BF
    inx                             ; 91C2
    iny                             ; 91C3
    cpy  #$40                       ; 91C4
    bne  @loop                      ; 91C6
    lda  #$01                       ; 91C8
    sta  vram_queue                 ; 91CA
    lda  #$FF                       ; 91CD
    sta  zp_vram_queue_on           ; 91CF
    jsr  WaitNMI                    ; 91D1
    rts                             ; 91D4

DrawPartySprites:
    lda  #$00                       ; 91D5
@loop:
    pha                             ; 91D7
    tax                             ; 91D8
    lda  party_ids,x                ; 91D9
    asl  a                          ; 91DC
    tax                             ; 91DD
    lda  PartyBattleSprites,x       ; 91DE
    sta  $02                        ; 91E1
    inx                             ; 91E3
    lda  PartyBattleSprites,x       ; 91E4
    sta  $03                        ; 91E7
    pla                             ; 91E9
    pha                             ; 91EA
    asl  a                          ; 91EB
    tax                             ; 91EC
    lda  PartySpritePos,x                    ; 91ED
    sta  zp_sprite_x                ; 91F0
    inx                             ; 91F2
    lda  PartySpritePos,x                    ; 91F3
    sta  zp_battle_cursor_y         ; 91F6
    pla                             ; 91F8
    pha                             ; 91F9
    tax                             ; 91FA
    lda  party_ids,x                ; 91FB
    tax                             ; 91FE
    lda  char_hp_lo,x               ; 91FF
    ora  char_hp_hi,x               ; 9202
    beq  @skip                      ; 9205
    ldy  #$00                       ; 9207
    beq  @skip2                     ; 9209
@skip:
    lda  zp_sprite_x                ; 920B
    clc                             ; 920D
    adc  #$08                       ; 920E
    sta  zp_sprite_x                ; 9210
    ldy  #$02                       ; 9212
@skip2:
    pla                             ; 9214
    pha                             ; 9215
    tax                             ; 9216
    lda  PartySpriteOam,x                    ; 9217
    tax                             ; 921A
    jsr  DrawPartySprite            ; 921B
    pla                             ; 921E
    clc                             ; 921F
    adc  #$01                       ; 9220
    cmp  party_count                ; 9222
    bcc  @loop                      ; 9225
    jsr  WaitNMI                    ; 9227
    rts                             ; 922A

; by party member 0-2: OAM offset of the member's 12 battle sprites (D0, A0, 70)
PartySpriteOam:
    .byte $D0,$A0,$70                                               ; 922B
; by party member 0-2: (x, y) of the member's battle sprite block: B0 37, C0 57, D0 77
PartySpritePos:
    .byte $B0,$37                                               ; 922E member 0
    .byte $C0,$57                                               ; 9230 member 1
    .byte $D0,$77                                               ; 9232 member 2
; by character: 12 sprites (4x3) per pose
PartyBattleSprites:
    .word BattleSprites_Cloud, BattleSprites_Barret, BattleSprites_Tifa, BattleSprites_Aeris; 9234
    .word BattleSprites_RedXIII, BattleSprites_CaitSith, BattleSprites_Cid   ; 923C
PartyBattleSprites_Tail:
    lda  EncOverridePairs,y         ; 9242
    sta  enemy_ids,x                ; 9245
    tya                             ; 9248
    eor  #$01                       ; 9249
    tay                             ; 924B
    dex                             ; 924C
    bpl  PartyBattleSprites_Tail                      ; 924D
    rts                             ; 924F

; Cait Sith's battle sprites (PartyBattleSprites): 8 poses x 12 sprites (4 x 3) x (tile, attribute); PoseOffsets gives each pose's start
BattleSprites_CaitSith:
    .byte $00,$00,$7A,$00,$7B,$00,$7C,$00,$00,$01,$7F,$01,$80,$01,$81,$01,$00,$01,$85,$01,$86,$01,$87,$01; 9250 pose 0
    .byte $7D,$00,$7E,$00,$7B,$00,$7C,$00,$00,$01,$7F,$01,$80,$01,$81,$01,$00,$01,$85,$01,$86,$01,$87,$01; 9268 pose 1
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$82,$00,$83,$00,$84,$00,$00,$00,$88,$01,$89,$01,$8A,$01,$00,$00; 9280 pose 2
    .byte $00,$00,$B0,$00,$B1,$00,$B2,$00,$00,$00,$B3,$01,$B4,$01,$B5,$01,$00,$00,$B6,$01,$B7,$01,$B8,$01; 9298 pose 3
    .byte $00,$00,$00,$00,$F4,$00,$F5,$00,$00,$00,$F6,$01,$F7,$01,$F8,$01,$00,$00,$F9,$01,$FA,$01,$FB,$01; 92B0 pose 4
    .byte $B9,$00,$BA,$00,$BB,$00,$BC,$00,$BD,$01,$BE,$01,$BF,$01,$C0,$01,$00,$00,$C1,$02,$C2,$02,$C3,$02; 92C8 pose 5
    .byte $00,$00,$B0,$00,$B1,$00,$B2,$00,$00,$00,$7F,$01,$80,$01,$C4,$01,$00,$00,$85,$01,$C5,$01,$C6,$01; 92E0 pose 6
    .byte $00,$00,$C7,$00,$C8,$00,$C9,$00,$00,$00,$CA,$01,$CB,$01,$C4,$01,$00,$00,$B6,$01,$C5,$01,$C6,$01; 92F8 pose 7
; Cid's battle sprites (PartyBattleSprites): 8 poses x 12 sprites (4 x 3) x (tile, attribute); PoseOffsets gives each pose's start
BattleSprites_Cid:
    .byte $00,$00,$00,$00,$8B,$01,$8C,$01,$00,$00,$8E,$00,$8F,$00,$90,$00,$97,$00,$98,$00,$99,$02,$9A,$00; 9310 pose 0
    .byte $00,$00,$00,$00,$8B,$01,$8D,$01,$91,$00,$92,$00,$8F,$00,$93,$00,$9B,$00,$9C,$02,$9D,$02,$9E,$02; 9328 pose 1
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$94,$01,$95,$00,$96,$02,$00,$01,$9F,$00,$A0,$00,$A1,$02,$00,$01; 9340 pose 2
    .byte $00,$00,$00,$00,$8B,$01,$8C,$01,$B0,$00,$B1,$00,$8F,$00,$93,$00,$00,$00,$B3,$02,$B4,$02,$B5,$02; 9358 pose 3
    .byte $00,$00,$F4,$00,$F5,$01,$F6,$01,$00,$00,$F7,$00,$F8,$00,$F9,$00,$00,$00,$00,$00,$FA,$02,$FB,$02; 9370 pose 4
    .byte $00,$00,$B6,$00,$8B,$01,$8C,$01,$00,$00,$B7,$00,$B8,$00,$B9,$00,$00,$00,$CD,$02,$CE,$02,$CF,$02; 9388 pose 5
    .byte $00,$00,$00,$00,$8B,$01,$8C,$01,$00,$00,$BA,$00,$BB,$00,$BC,$00,$BD,$00,$BE,$00,$BF,$02,$00,$00; 93A0 pose 6
    .byte $00,$00,$00,$00,$8B,$01,$8C,$01,$00,$00,$C0,$00,$C1,$00,$C2,$00,$00,$00,$C3,$00,$C4,$02,$00,$00; 93B8 pose 7
PartyBattleSprites_Tail2:
    lda  zp_map_id                  ; 93D0
    bne  PartyBattleSprites_Skip                      ; 93D2
    lda  zp_map_screen              ; 93D4
    cmp  #$A5                       ; 93D6
    bne  PartyBattleSprites_Skip                      ; 93D8
PartyBattleSprites_Tail3:
    txa                             ; 93DA
    pha                             ; 93DB
    tya                             ; 93DC
    pha                             ; 93DD
    lda  enemy_ids                  ; 93DE
    and  #$0F                       ; 93E1
    tax                             ; 93E3
    lda  EncRepickIndex,x                    ; 93E4
    asl  a                          ; 93E7
    tay                             ; 93E8
    ldx  enemy_count                ; 93E9
@loop:
    lda  WorldEnemyPairsA,y                    ; 93EC
    sta  enemy_count,x              ; 93EF
    tya                             ; 93F2
    eor  #$01                       ; 93F3
    tay                             ; 93F5
    dex                             ; 93F6
    bne  @loop                      ; 93F7
    pla                             ; 93F9
    tay                             ; 93FA
    pla                             ; 93FB
    tax                             ; 93FC
PartyBattleSprites_Tail4:
    lda  party_count                ; 93FD
    cmp  #$04                       ; 9400
    bcc  @done                      ; 9402
    lda  #$03                       ; 9404
    sta  party_count                ; 9406
@done:
    rts                             ; 9409

PartyBattleSprites_Skip:
    jmp  MapGroups_Tail                      ; 940A

; world map screens 84, A5 and 94-B6 in columns 4-6 (MapGroups_Tail2, 93D0): enemy id pairs written over the enemy list, alternating within the pair, pair = EncRepickIndex[first enemy & 0F]: 41, 39, 63, 47, 55 (each id twice)
WorldEnemyPairsA:
    .byte $41,$41                                               ; 940D pair 0
    .byte $39,$39                                               ; 940F pair 1
    .byte $63,$63                                               ; 9411 pair 2
    .byte $47,$47                                               ; 9413 pair 3
    .byte $55,$55                                               ; 9415 pair 4
PartyBattleSprites_Tail5:
    jmp  MapGroups_Tail2                      ; 9417

PartyBattleSprites_Tail6:
    txa                             ; 941A
    pha                             ; 941B
    tya                             ; 941C
    pha                             ; 941D
    lda  $02                        ; 941E
    pha                             ; 9420
    lda  $03                        ; 9421
    pha                             ; 9423
    lda  $0141                      ; 9424
    pha                             ; 9427
    lda  $0149                      ; 9428
    pha                             ; 942B
    lda  #$06                       ; 942C
    sta  $0141                      ; 942E
    lda  #$04                       ; 9431
    sta  $0149                      ; 9433
    jmp  EncounterReplace6          ; 9436

; unused byte (nothing reaches it after the jmp)
    .byte $94                                                       ; 9439
; 4 x 3 sprites from ($02) at y $AC, x $AD
DrawPartySprite:
    lda  zp_sprite_x                ; 943A
    sta  $9A                        ; 943C
    lda  zp_battle_cursor_y         ; 943E
    sta  $9B                        ; 9440
    lda  PoseOffsets,y             ; 9442
    tay                             ; 9445
    lda  #$03                       ; 9446
    sta  $9D                        ; 9448
@loop:
    lda  #$04                       ; 944A
    sta  $9C                        ; 944C
@loop2:
    lda  $9B                        ; 944E
    sta  $0200,x                    ; 9450
    inx                             ; 9453
    lda  ($02),y                    ; 9454
    sta  $0200,x                    ; 9456
    inx                             ; 9459
    iny                             ; 945A
    lda  ($02),y                    ; 945B
    sta  $0200,x                    ; 945D
    inx                             ; 9460
    iny                             ; 9461
    lda  $9A                        ; 9462
    sta  $0200,x                    ; 9464
    inx                             ; 9467
    lda  $9A                        ; 9468
    clc                             ; 946A
    adc  #$08                       ; 946B
    sta  $9A                        ; 946D
    dec  $9C                        ; 946F
    bne  @loop2                     ; 9471
    lda  zp_sprite_x                ; 9473
    sta  $9A                        ; 9475
    lda  $9B                        ; 9477
    clc                             ; 9479
    adc  #$08                       ; 947A
    sta  $9B                        ; 947C
    dec  $9D                        ; 947E
    bne  @loop                      ; 9480
    rts                             ; 9482

    .byte $EA,$EA,$EA                                               ; 9483
ActorStepLeft:
    jsr  ActorSpritePos                    ; 9486
    lda  #$10                       ; 9489
MoveActorLeft:
    pha                             ; 948B
    lda  zp_sprite_x                ; 948C
    sec                             ; 948E
    sbc  #$02                       ; 948F
    sta  zp_sprite_x                ; 9491
    txa                             ; 9493
    pha                             ; 9494
    tya                             ; 9495
    pha                             ; 9496
    jsr  DrawPartySprite            ; 9497
    pla                             ; 949A
    tay                             ; 949B
    pla                             ; 949C
    tax                             ; 949D
    jsr  WaitNMI                    ; 949E
    pla                             ; 94A1
    sec                             ; 94A2
    sbc  #$02                       ; 94A3
    bne  MoveActorLeft                    ; 94A5
    rts                             ; 94A7

ActorStepBack:
    jsr  ActorSpritePos                    ; 94A8
    lda  zp_sprite_x                ; 94AB
    sec                             ; 94AD
    sbc  #$10                       ; 94AE
    sta  zp_sprite_x                ; 94B0
    lda  #$10                       ; 94B2
MoveActorRight:
    pha                             ; 94B4
    lda  zp_sprite_x                ; 94B5
    clc                             ; 94B7
    adc  #$02                       ; 94B8
    sta  zp_sprite_x                ; 94BA
    txa                             ; 94BC
    pha                             ; 94BD
    tya                             ; 94BE
    pha                             ; 94BF
    jsr  DrawPartySprite            ; 94C0
    pla                             ; 94C3
    tay                             ; 94C4
    pla                             ; 94C5
    tax                             ; 94C6
    jsr  WaitNMI                    ; 94C7
    pla                             ; 94CA
    sec                             ; 94CB
    sbc  #$02                       ; 94CC
    bne  MoveActorRight                    ; 94CE
    rts                             ; 94D0

DrawActorForward:
    jsr  ActorSpritePos                    ; 94D1
    lda  zp_sprite_x                ; 94D4
    sec                             ; 94D6
    sbc  #$10                       ; 94D7
    sta  zp_sprite_x                ; 94D9
    jsr  DrawPartySprite            ; 94DB
    jsr  WaitNMI                    ; 94DE
    rts                             ; 94E1

ActorSpritePos:
    ldx  battle_actor               ; 94E2
    lda  party_ids,x                ; 94E5
    asl  a                          ; 94E8
    tax                             ; 94E9
    lda  PartyBattleSprites,x       ; 94EA
    sta  $02                        ; 94ED
    inx                             ; 94EF
    lda  PartyBattleSprites,x       ; 94F0
    sta  $03                        ; 94F3
    lda  battle_actor               ; 94F5
    asl  a                          ; 94F8
    tax                             ; 94F9
    lda  PartySpritePos,x                    ; 94FA
    sta  zp_sprite_x                ; 94FD
    inx                             ; 94FF
    lda  PartySpritePos,x                    ; 9500
    sta  zp_battle_cursor_y         ; 9503
    ldy  #$00                       ; 9505
    ldx  battle_actor               ; 9507
    lda  PartySpriteOam,x                    ; 950A
    tax                             ; 950D
    rts                             ; 950E

FlashEnemy:
    pha                             ; 950F
    lda  $6FC0                      ; 9510
    jsr  EnemySlotGfx                    ; 9513
    ldx  $6FC0                      ; 9516
    lda  enemy_ids,x                ; 9519
    jsr  EnemyGfxPtr                ; 951C
    pla                             ; 951F
@loop:
    pha                             ; 9520
    lda  #$01                       ; 9521
    sta  $063C                      ; 9523
    jsr  EnemyAttributes                    ; 9526
    jsr  QueueBattleAttrs2                    ; 9529
    ldx  #$04                       ; 952C
    jsr  WaitXFrames                ; 952E
    lda  #$00                       ; 9531
    sta  $063C                      ; 9533
    jsr  EnemyAttributes                    ; 9536
    jsr  QueueBattleAttrs2                    ; 9539
    ldx  #$04                       ; 953C
    jsr  WaitXFrames                ; 953E
    pla                             ; 9541
    sec                             ; 9542
    sbc  #$01                       ; 9543
    bne  @loop                      ; 9545
    rts                             ; 9547

QueueBattleAttrs2:
    ldx  #$01                       ; 9548
    lda  #$40                       ; 954A
    sta  vram_queue,x               ; 954C
    inx                             ; 954F
    lda  #$23                       ; 9550
    sta  vram_queue,x               ; 9552
    inx                             ; 9555
    lda  #$C0                       ; 9556
    sta  vram_queue,x               ; 9558
    inx                             ; 955B
    ldy  #$00                       ; 955C
@loop:
    lda  menu_scratch,y             ; 955E
    sta  vram_queue,x               ; 9561
    inx                             ; 9564
    iny                             ; 9565
    cpy  #$40                       ; 9566
    bne  @loop                      ; 9568
    lda  #$01                       ; 956A
    sta  vram_queue                 ; 956C
    lda  #$FF                       ; 956F
    sta  zp_vram_queue_on           ; 9571
    jsr  WaitNMI                    ; 9573
    rts                             ; 9576

    .byte $48,$20,$E2,$94,$68                                       ; 9577
ActorHitShake:
    pha                             ; 957C
    lda  zp_sprite_x                ; 957D
    clc                             ; 957F
    adc  #$08                       ; 9580
    sta  zp_sprite_x                ; 9582
    txa                             ; 9584
    pha                             ; 9585
    tya                             ; 9586
    pha                             ; 9587
    jsr  DrawPartySprite            ; 9588
    ldx  #$03                       ; 958B
    jsr  WaitXFrames                ; 958D
    pla                             ; 9590
    tay                             ; 9591
    pla                             ; 9592
    tax                             ; 9593
    lda  zp_sprite_x                ; 9594
    sec                             ; 9596
    sbc  #$08                       ; 9597
    sta  zp_sprite_x                ; 9599
    txa                             ; 959B
    pha                             ; 959C
    tya                             ; 959D
    pha                             ; 959E
    jsr  DrawPartySprite            ; 959F
    ldx  #$03                       ; 95A2
    jsr  WaitXFrames                ; 95A4
    pla                             ; 95A7
    tay                             ; 95A8
    pla                             ; 95A9
    tax                             ; 95AA
    pla                             ; 95AB
    sec                             ; 95AC
    sbc  #$01                       ; 95AD
    bne  ActorHitShake                    ; 95AF
    rts                             ; 95B1

DrawActorHit:
    jsr  ActorSpritePos                    ; 95B2
    lda  zp_sprite_x                ; 95B5
    clc                             ; 95B7
    adc  #$08                       ; 95B8
    sta  zp_sprite_x                ; 95BA
    ldy  #$02                       ; 95BC
    jsr  DrawPartySprite            ; 95BE
    rts                             ; 95C1

ClearEnemyTiles:
    lda  #$01                       ; 95C2
    sta  rect_h                     ; 95C4
    lsr  a                          ; 95C7
    sta  zp_fill_tile               ; 95C8
    lda  $6F46                      ; 95CA
    beq  @skip                      ; 95CD
    lsr  a                          ; 95CF
    beq  ClearEnemyTiles_Skip2                      ; 95D0
    lda  #$12                       ; 95D2
    sta  rect_w                     ; 95D4
    lda  #$22                       ; 95D7
    sta  rect_ppu_hi                ; 95D9
    sta  rect_ppu_lo                ; 95DC
    lda  #$0C                       ; 95DF
    bne  ClearEnemyTiles_Loop2                      ; 95E1
@skip:
    lda  $6FC0                      ; 95E3
ClearEnemyTiles_Loop:
    asl  a                          ; 95E6
    jsr  RectAddrFromTable                    ; 95E7
    lda  zp_formation               ; 95EA
    eor  #$15                       ; 95EC
    ora  zp_random_battle           ; 95EE
    bne  ClearEnemyTiles_Skip+1                    ; 95F0
    lda  #$0A                       ; 95F2
ClearEnemyTiles_Skip:
    bit  $06A9                      ; 95F4
    sta  rect_w                     ; 95F7
    lda  #$06                       ; 95FA
    bne  ClearEnemyTiles_Loop2                      ; 95FC
ClearEnemyTiles_Skip2:
    lda  $6FC0                      ; 95FE
    beq  @skip                      ; 9601
    clc                             ; 9603
    adc  #$01                       ; 9604
    bne  ClearEnemyTiles_Loop                      ; 9606
@skip:
    clc                             ; 9608
    adc  #$01                       ; 9609
    asl  a                          ; 960B
    jsr  RectAddrFromTable                    ; 960C
    lda  #$06                       ; 960F
    sta  rect_w                     ; 9611
    lda  #$0C                       ; 9614
ClearEnemyTiles_Loop2:
    pha                             ; 9616
    jsr  FillTileRect               ; 9617
    jsr  WaitNMI                    ; 961A
    lda  rect_ppu_lo                ; 961D
    sec                             ; 9620
    sbc  #$20                       ; 9621
    sta  rect_ppu_lo                ; 9623
    lda  rect_ppu_hi                ; 9626
    sbc  #$00                       ; 9629
    sta  rect_ppu_hi                ; 962B
    pla                             ; 962E
    sec                             ; 962F
    sbc  #$01                       ; 9630
    bne  ClearEnemyTiles_Loop2                      ; 9632
    rts                             ; 9634

RectAddrFromTable:
    tax                             ; 9635
    lda  EnemyRectAddrs,x                    ; 9636
    sta  rect_ppu_hi                ; 9639
    inx                             ; 963C
    lda  EnemyRectAddrs,x                    ; 963D
    sta  rect_ppu_lo                ; 9640
    rts                             ; 9643

; nametable addresses (hi, lo) for RectAddrFromTable, X = even offset: 2162, 2222, 2168, 2228, 216E, 222E
EnemyRectAddrs:
    .byte $21,$62                                               ; 9644 entry 0
    .byte $22,$22                                               ; 9646 entry 1
    .byte $21,$68                                               ; 9648 entry 2
    .byte $22,$28                                               ; 964A entry 3
    .byte $21,$6E                                               ; 964C entry 4
    .byte $22,$2E                                               ; 964E entry 5
ActorStepCast:
    jsr  ActorSpritePos                    ; 9650
    lda  #$10                       ; 9653
    jsr  MoveActorLeft                    ; 9655
    lda  zp_sprite_x                ; 9658
    sec                             ; 965A
    sbc  #$01                       ; 965B
    sta  zp_sprite_x                ; 965D
    ldy  #$01                       ; 965F
    jsr  CallBank09                 ; 9661
    jsr  WaitNMI                    ; 9664
    rts                             ; 9667

ActorStepRight:
    jsr  ActorSpritePos                    ; 9668
    lda  #$10                       ; 966B
    jsr  MoveActorRight                    ; 966D
    rts                             ; 9670

ActorReturnLeft:
    jsr  ActorSpritePos                    ; 9671
    lda  zp_sprite_x                ; 9674
    clc                             ; 9676
    adc  #$10                       ; 9677
    sta  zp_sprite_x                ; 9679
    lda  #$10                       ; 967B
    jsr  MoveActorLeft                    ; 967D
    rts                             ; 9680

DrawPartyMember:
    tax                             ; 9681
    lda  battle_actor               ; 9682
    pha                             ; 9685
    stx  battle_actor               ; 9686
    jsr  ActorSpritePos                    ; 9689
    jsr  DrawPartySprite            ; 968C
    jsr  WaitNMI                    ; 968F
    pla                             ; 9692
    sta  battle_actor               ; 9693
    rts                             ; 9696

LoadEnemyPalette:
    lda  $03                        ; 9697
    pha                             ; 9699
    lda  $02                        ; 969A
    pha                             ; 969C
    ldy  #$05                       ; 969D
    jsr  $0130                      ; 969F
    clc                             ; 96A2
    adc  $02                        ; 96A3
    sta  $02                        ; 96A5
    lda  $03                        ; 96A7
    adc  #$00                       ; 96A9
    sta  $03                        ; 96AB
    ldx  $0640                      ; 96AD
    ldy  #$00                       ; 96B0
@loop:
    jsr  $0130                      ; 96B2
    sta  palette_buf,x              ; 96B5
    inx                             ; 96B8
    iny                             ; 96B9
    cpy  #$08                       ; 96BA
    bne  @loop                      ; 96BC
    pla                             ; 96BE
    sta  $02                        ; 96BF
    pla                             ; 96C1
    sta  $03                        ; 96C2
    rts                             ; 96C4

RunRamStub96D3:
    ldx  #$00                       ; 96C5
@loop:
    lda  RunRamStub96D3_Skip,x                    ; 96C7
    sta  stub_0400,x                ; 96CA
    inx                             ; 96CD
    bne  @loop                      ; 96CE
    jmp  stub_0400                  ; 96D0

RunRamStub96D3_Skip:
; copied to $0400 and run there
.scope
.org $0400
    lda  $0131                      ; 96D3 (RAM 0400)
    pha                             ; 96D6 (RAM 0403)
    lsr  a                          ; 96D7 (RAM 0404)
    lsr  a                          ; 96D8 (RAM 0405)
    lsr  a                          ; 96D9 (RAM 0406)
    lsr  a                          ; 96DA (RAM 0407)
    sta  M163_PRGHI                 ; 96DB (RAM 0408)
    pla                             ; 96DE (RAM 040B)
    sta  M163_PRGLO                 ; 96DF (RAM 040C)
    lda  $03                        ; 96E2 (RAM 040F)
    pha                             ; 96E4 (RAM 0411)
    lda  $02                        ; 96E5 (RAM 0412)
    pha                             ; 96E7 (RAM 0414)
    lda  $063D                      ; 96E8 (RAM 0415)
    bne  R0421                      ; 96EB (RAM 0418)
    ldy  #$02                       ; 96ED (RAM 041A)
    lda  ($02),y                    ; 96EF (RAM 041C)
    sta  $063D                      ; 96F1 (RAM 041E)
R0421:
    ldy  #$03                       ; 96F4 (RAM 0421)
    lda  ($02),y                    ; 96F6 (RAM 0423)
    clc                             ; 96F8 (RAM 0425)
    adc  $02                        ; 96F9 (RAM 0426)
    sta  $02                        ; 96FB (RAM 0428)
    lda  $03                        ; 96FD (RAM 042A)
    adc  #$00                       ; 96FF (RAM 042C)
    sta  $03                        ; 9701 (RAM 042E)
    lda  $063F                      ; 9703 (RAM 0430)
    sta  PPUADDR                    ; 9706 (RAM 0433)
    lda  $063E                      ; 9709 (RAM 0436)
    sta  PPUADDR                    ; 970C (RAM 0439)
    lda  $063D                      ; 970F (RAM 043C)
    pha                             ; 9712 (RAM 043F)
    lsr  a                          ; 9713 (RAM 0440)
    lsr  a                          ; 9714 (RAM 0441)
    lsr  a                          ; 9715 (RAM 0442)
    lsr  a                          ; 9716 (RAM 0443)
    beq  R0456                      ; 9717 (RAM 0444)
    tax                             ; 9719 (RAM 0446)
    ldy  #$00                       ; 971A (RAM 0447)
R0449:
    lda  ($02),y                    ; 971C (RAM 0449)
    sta  PPUDATA                    ; 971E (RAM 044B)
    iny                             ; 9721 (RAM 044E)
    bne  R0449                      ; 9722 (RAM 044F)
    inc  $03                        ; 9724 (RAM 0451)
    dex                             ; 9726 (RAM 0453)
    bne  R0449                      ; 9727 (RAM 0454)
R0456:
    pla                             ; 9729 (RAM 0456)
    and  #$0F                       ; 972A (RAM 0457)
    beq  R046B                      ; 972C (RAM 0459)
    asl  a                          ; 972E (RAM 045B)
    asl  a                          ; 972F (RAM 045C)
    asl  a                          ; 9730 (RAM 045D)
    asl  a                          ; 9731 (RAM 045E)
    tax                             ; 9732 (RAM 045F)
    ldy  #$00                       ; 9733 (RAM 0460)
R0462:
    lda  ($02),y                    ; 9735 (RAM 0462)
    sta  PPUDATA                    ; 9737 (RAM 0464)
    iny                             ; 973A (RAM 0467)
    dex                             ; 973B (RAM 0468)
    bne  R0462                      ; 973C (RAM 0469)
R046B:
    lda  #$00                       ; 973E (RAM 046B)
    sta  $063D                      ; 9740 (RAM 046D)
    pla                             ; 9743 (RAM 0470)
    sta  $02                        ; 9744 (RAM 0471)
    pla                             ; 9746 (RAM 0473)
    sta  $03                        ; 9747 (RAM 0474)
    lda  $0139                      ; 9749 (RAM 0476)
    sta  M163_PRGLO                 ; 974C (RAM 0479)
    lsr  a                          ; 974F (RAM 047C)
    lsr  a                          ; 9750 (RAM 047D)
    lsr  a                          ; 9751 (RAM 047E)
    lsr  a                          ; 9752 (RAM 047F)
    sta  M163_PRGHI                 ; 9753 (RAM 0480)
    rts                             ; 9756 (RAM 0483)

.reloc
.endscope

FillTileRect:
    lda  rect_ppu_lo                ; 9757
    pha                             ; 975A
    lda  rect_ppu_hi                ; 975B
    pha                             ; 975E
    ldx  #$00                       ; 975F
    lda  rect_h                     ; 9761
    sta  vram_queue,x               ; 9764
    sta  $9D                        ; 9767
    inx                             ; 9769
@loop:
    lda  rect_w                     ; 976A
    sta  vram_queue,x               ; 976D
    sta  $9C                        ; 9770
    inx                             ; 9772
    lda  rect_ppu_hi                ; 9773
    sta  vram_queue,x               ; 9776
    inx                             ; 9779
    lda  rect_ppu_lo                ; 977A
    sta  vram_queue,x               ; 977D
    inx                             ; 9780
    lda  zp_fill_tile               ; 9781
@loop2:
    sta  vram_queue,x               ; 9783
    inx                             ; 9786
    dec  $9C                        ; 9787
    bne  @loop2                     ; 9789
    lda  rect_ppu_lo                ; 978B
    clc                             ; 978E
    adc  #$20                       ; 978F
    sta  rect_ppu_lo                ; 9791
    lda  rect_ppu_hi                ; 9794
    adc  #$00                       ; 9797
    sta  rect_ppu_hi                ; 9799
    dec  $9D                        ; 979C
    beq  @skip                      ; 979E
    jmp  @loop                      ; 97A0

@skip:
    lda  #$FF                       ; 97A3
    sta  zp_vram_queue_on           ; 97A5
    jsr  WaitNMI                    ; 97A7
    pla                             ; 97AA
    sta  rect_ppu_hi                ; 97AB
    pla                             ; 97AE
    sta  rect_ppu_lo                ; 97AF
    rts                             ; 97B2

EnemyRectAddr:
    lda  #$00                       ; 97B3
    sta  rect_ppu_hi                ; 97B5
    lda  $063B                      ; 97B8
    lsr  a                          ; 97BB
    lsr  a                          ; 97BC
    lsr  a                          ; 97BD
    sta  rect_ppu_lo                ; 97BE
    asl  rect_ppu_lo                ; 97C1
    rol  rect_ppu_hi                ; 97C4
    asl  rect_ppu_lo                ; 97C7
    rol  rect_ppu_hi                ; 97CA
    asl  rect_ppu_lo                ; 97CD
    rol  rect_ppu_hi                ; 97D0
    asl  rect_ppu_lo                ; 97D3
    rol  rect_ppu_hi                ; 97D6
    asl  rect_ppu_lo                ; 97D9
    rol  rect_ppu_hi                ; 97DC
    lda  $063A                      ; 97DF
    lsr  a                          ; 97E2
    lsr  a                          ; 97E3
    lsr  a                          ; 97E4
    clc                             ; 97E5
    adc  rect_ppu_lo                ; 97E6
    sta  rect_ppu_lo                ; 97E9
    lda  rect_ppu_hi                ; 97EC
    adc  #$20                       ; 97EF
    sta  rect_ppu_hi                ; 97F1
    rts                             ; 97F4

DrawEnemyTiles:
    lda  $02                        ; 97F5
    pha                             ; 97F7
    lda  $03                        ; 97F8
    pha                             ; 97FA
    lda  rect_ppu_lo                ; 97FB
    pha                             ; 97FE
    lda  rect_ppu_hi                ; 97FF
    pha                             ; 9802
    lda  $063E                      ; 9803
    pha                             ; 9806
    lda  $063F                      ; 9807
    pha                             ; 980A
    and  #$7F                       ; 980B
    lsr  a                          ; 980D
    ror  $063E                      ; 980E
    lsr  a                          ; 9811
    ror  $063E                      ; 9812
    lsr  a                          ; 9815
    ror  $063E                      ; 9816
    lsr  a                          ; 9819
    ror  $063E                      ; 981A
    tya                             ; 981D
    clc                             ; 981E
    adc  #$06                       ; 981F
    pha                             ; 9821
    ldy  #$00                       ; 9822
    jsr  $0130                      ; 9824
    sta  rect_h                     ; 9827
    iny                             ; 982A
    jsr  $0130                      ; 982B
    sta  rect_w                     ; 982E
    pla                             ; 9831
    tay                             ; 9832
    jsr  $0130                      ; 9833
    clc                             ; 9836
    adc  $02                        ; 9837
    sta  $02                        ; 9839
    lda  $03                        ; 983B
    adc  #$00                       ; 983D
    sta  $03                        ; 983F
    ldy  #$00                       ; 9841
@loop:
    ldx  #$00                       ; 9843
    lda  #$03                       ; 9845
    sta  $9D                        ; 9847
    sta  vram_queue,x               ; 9849
    inx                             ; 984C
@loop2:
    lda  rect_w                     ; 984D
    sta  $9C                        ; 9850
    sta  vram_queue,x               ; 9852
    inx                             ; 9855
    lda  rect_ppu_hi                ; 9856
    sta  vram_queue,x               ; 9859
    inx                             ; 985C
    lda  rect_ppu_lo                ; 985D
    sta  vram_queue,x               ; 9860
    inx                             ; 9863
@loop3:
    jsr  $0130                      ; 9864
    clc                             ; 9867
    adc  $063E                      ; 9868
    sta  vram_queue,x               ; 986B
    inx                             ; 986E
    iny                             ; 986F
    dec  $9C                        ; 9870
    bne  @loop3                     ; 9872
    lda  rect_ppu_lo                ; 9874
    clc                             ; 9877
    adc  #$20                       ; 9878
    sta  rect_ppu_lo                ; 987A
    lda  rect_ppu_hi                ; 987D
    adc  #$00                       ; 9880
    sta  rect_ppu_hi                ; 9882
    dec  $9D                        ; 9885
    bne  @loop2                     ; 9887
    lda  #$FF                       ; 9889
    sta  zp_vram_queue_on           ; 988B
    jsr  WaitNMI                    ; 988D
    dec  rect_h                     ; 9890
    dec  rect_h                     ; 9893
    dec  rect_h                     ; 9896
    bne  @loop                      ; 9899
    pla                             ; 989B
    sta  $063F                      ; 989C
    pla                             ; 989F
    sta  $063E                      ; 98A0
    pla                             ; 98A3
    sta  rect_ppu_hi                ; 98A4
    pla                             ; 98A7
    sta  rect_ppu_lo                ; 98A8
    pla                             ; 98AB
    sta  $03                        ; 98AC
    pla                             ; 98AE
    sta  $02                        ; 98AF
    rts                             ; 98B1

EnemyAttributes:
    lda  $03                        ; 98B2
    pha                             ; 98B4
    lda  $02                        ; 98B5
    pha                             ; 98B7
    ldy  #$00                       ; 98B8
    jsr  $0130                      ; 98BA
    sta  rect_h                     ; 98BD
    iny                             ; 98C0
    jsr  $0130                      ; 98C1
    sta  rect_w                     ; 98C4
    ldy  #$04                       ; 98C7
    jsr  $0130                      ; 98C9
    clc                             ; 98CC
    adc  $02                        ; 98CD
    sta  $02                        ; 98CF
    lda  $03                        ; 98D1
    adc  #$00                       ; 98D3
    sta  $03                        ; 98D5
    lda  rect_h                     ; 98D7
    lsr  a                          ; 98DA
    sta  $9D                        ; 98DB
    lda  $063B                      ; 98DD
    lsr  a                          ; 98E0
    lsr  a                          ; 98E1
    lsr  a                          ; 98E2
    lsr  a                          ; 98E3
    sta  $9B                        ; 98E4
    lda  #$00                       ; 98E6
    sta  zp_num_mid                 ; 98E8
@loop:
    lda  rect_w                     ; 98EA
    lsr  a                          ; 98ED
    sta  $9C                        ; 98EE
    lda  $063A                      ; 98F0
    lsr  a                          ; 98F3
    lsr  a                          ; 98F4
    lsr  a                          ; 98F5
    lsr  a                          ; 98F6
    sta  $9A                        ; 98F7
    lda  #$00                       ; 98F9
    sta  zp_num_lo                  ; 98FB
@loop2:
    jsr  SetAttrBits                    ; 98FD
    inc  $9A                        ; 9900
    inc  zp_num_lo                  ; 9902
    dec  $9C                        ; 9904
    bne  @loop2                     ; 9906
    inc  $9B                        ; 9908
    inc  zp_num_mid                 ; 990A
    dec  $9D                        ; 990C
    bne  @loop                      ; 990E
    pla                             ; 9910
    sta  $02                        ; 9911
    pla                             ; 9913
    sta  $03                        ; 9914
    rts                             ; 9916

SetAttrBits:
    lda  zp_num_lo                  ; 9917
    sta  $07                        ; 9919
    lda  zp_num_mid                 ; 991B
    sta  $08                        ; 991D
    lda  rect_w                     ; 991F
    clc                             ; 9922
    adc  #$03                       ; 9923
    lsr  a                          ; 9925
    lsr  a                          ; 9926
    sta  $09                        ; 9927
    jsr  AttrBitPos                    ; 9929
    ldy  $0A                        ; 992C
    jsr  $0130                      ; 992E
    ldx  $0B                        ; 9931
    beq  @skip                      ; 9933
@loop:
    lsr  a                          ; 9935
    lsr  a                          ; 9936
    dex                             ; 9937
    bne  @loop                      ; 9938
@skip:
    and  #$01                       ; 993A
    eor  $063C                      ; 993C
    sta  $0B                        ; 993F
    asl  a                          ; 9941
    asl  a                          ; 9942
    pha                             ; 9943
    asl  a                          ; 9944
    asl  a                          ; 9945
    pha                             ; 9946
    asl  a                          ; 9947
    asl  a                          ; 9948
    ora  $0B                        ; 9949
    sta  $0B                        ; 994B
    pla                             ; 994D
    ora  $0B                        ; 994E
    sta  $0B                        ; 9950
    pla                             ; 9952
    ora  $0B                        ; 9953
    sta  $0B                        ; 9955
    pha                             ; 9957
    lda  $9A                        ; 9958
    sta  $07                        ; 995A
    lda  $9B                        ; 995C
    sta  $08                        ; 995E
    lda  #$08                       ; 9960
    sta  $09                        ; 9962
    jsr  AttrBitPos                    ; 9964
    ldx  $0B                        ; 9967
    lda  AttrQuadMasks,x                    ; 9969
    sta  $0B                        ; 996C
    pla                             ; 996E
    and  $0B                        ; 996F
    pha                             ; 9971
    lda  $0B                        ; 9972
    eor  #$FF                       ; 9974
    sta  $0B                        ; 9976
    ldy  $0A                        ; 9978
    lda  menu_scratch,y             ; 997A
    and  $0B                        ; 997D
    sta  $0B                        ; 997F
    pla                             ; 9981
    ora  $0B                        ; 9982
    sta  menu_scratch,y             ; 9984
    rts                             ; 9987

; attribute-byte masks of the four 16x16 quarters (03 top left, 0C top right, 30 bottom left, C0 bottom right), by AttrBitPos's quarter
AttrQuadMasks:
    .byte $03,$0C,$30,$C0                                           ; 9988
AttrBitPos:
    lda  #$00                       ; 998C
    sta  $11                        ; 998E
    lda  $08                        ; 9990
    lsr  a                          ; 9992
    pha                             ; 9993
    bcc  @skip                      ; 9994
    lda  #$01                       ; 9996
    sta  $11                        ; 9998
@skip:
    pla                             ; 999A
    beq  @skip2                     ; 999B
    tax                             ; 999D
    lda  #$00                       ; 999E
    clc                             ; 99A0
@loop:
    adc  $09                        ; 99A1
    dex                             ; 99A3
    bne  @loop                      ; 99A4
@skip2:
    sta  $0A                        ; 99A6
    lda  #$00                       ; 99A8
    sta  $12                        ; 99AA
    lda  $07                        ; 99AC
    lsr  a                          ; 99AE
    pha                             ; 99AF
    bcc  @skip3                     ; 99B0
    lda  #$01                       ; 99B2
    sta  $12                        ; 99B4
@skip3:
    pla                             ; 99B6
    clc                             ; 99B7
    adc  $0A                        ; 99B8
    sta  $0A                        ; 99BA
    lda  $11                        ; 99BC
    asl  a                          ; 99BE
    clc                             ; 99BF
    adc  $12                        ; 99C0
    sta  $0B                        ; 99C2
    rts                             ; 99C4

ShowDamageNumber:
    lda  #$00                       ; 99C5
    sta  $0618                      ; 99C7
    lda  #$01                       ; 99CA
    sta  $0619                      ; 99CC
    jsr  LoadDigitTiles                    ; 99CF
    lda  battle_damage              ; 99D2
    sta  zp_num_lo                  ; 99D5
    lda  $060D                      ; 99D7
    sta  zp_num_mid                 ; 99DA
    lda  #$00                       ; 99DC
    sta  zp_num_hi                  ; 99DE
    jsr  NumberDigits                    ; 99E0
    lda  $0600                      ; 99E3
    cmp  #$01                       ; 99E6
    beq  @skip                      ; 99E8
    cmp  #$02                       ; 99EA
    beq  @skip2                     ; 99EC
    bne  @skip3                     ; 99EE
@skip:
    lda  zp_sprite_x                ; 99F0
    clc                             ; 99F2
    adc  #$10                       ; 99F3
    sta  zp_sprite_x                ; 99F5
    bne  @skip3                     ; 99F7
@skip2:
    lda  zp_sprite_x                ; 99F9
    clc                             ; 99FB
    adc  #$08                       ; 99FC
    sta  zp_sprite_x                ; 99FE
@skip3:
    jsr  BounceDigits                    ; 9A00
    jsr  HideDigitSprites                    ; 9A03
    rts                             ; 9A06

BounceDigits:
    lda  #$08                       ; 9A07
    sta  zp_num_lo                  ; 9A09
@loop:
    jsr  DigitSprites                    ; 9A0B
    jsr  WaitNMI                    ; 9A0E
    lda  zp_battle_cursor_y         ; 9A11
    sec                             ; 9A13
    sbc  #$04                       ; 9A14
    sta  zp_battle_cursor_y         ; 9A16
    dec  zp_num_lo                  ; 9A18
    bne  @loop                      ; 9A1A
    ldx  #$03                       ; 9A1C
    jsr  WaitXFrames                ; 9A1E
    lda  #$08                       ; 9A21
    sta  zp_num_lo                  ; 9A23
@loop2:
    jsr  DigitSprites                    ; 9A25
    jsr  WaitNMI                    ; 9A28
    lda  zp_battle_cursor_y         ; 9A2B
    clc                             ; 9A2D
    adc  #$04                       ; 9A2E
    sta  zp_battle_cursor_y         ; 9A30
    dec  zp_num_lo                  ; 9A32
    bne  @loop2                     ; 9A34
    ldx  #$03                       ; 9A36
    jsr  WaitXFrames                ; 9A38
    lda  #$04                       ; 9A3B
    sta  zp_num_lo                  ; 9A3D
@loop3:
    jsr  DigitSprites                    ; 9A3F
    jsr  WaitNMI                    ; 9A42
    lda  zp_battle_cursor_y         ; 9A45
    sec                             ; 9A47
    sbc  #$02                       ; 9A48
    sta  zp_battle_cursor_y         ; 9A4A
    dec  zp_num_lo                  ; 9A4C
    bne  @loop3                     ; 9A4E
    ldx  #$03                       ; 9A50
    jsr  WaitXFrames                ; 9A52
    lda  #$04                       ; 9A55
    sta  zp_num_lo                  ; 9A57
@loop4:
    jsr  DigitSprites                    ; 9A59
    jsr  WaitNMI                    ; 9A5C
    lda  zp_battle_cursor_y         ; 9A5F
    clc                             ; 9A61
    adc  #$02                       ; 9A62
    sta  zp_battle_cursor_y         ; 9A64
    dec  zp_num_lo                  ; 9A66
    bne  @loop4                     ; 9A68
    ldx  #$03                       ; 9A6A
    jsr  WaitXFrames                ; 9A6C
    jsr  WaitNMI                    ; 9A6F
    jsr  WaitNMI                    ; 9A72
    jsr  WaitNMI                    ; 9A75
    jsr  WaitNMI                    ; 9A78
    rts                             ; 9A7B

DigitSprites:
    lda  $0600                      ; 9A7C
    sta  $9C                        ; 9A7F
    lda  zp_battle_cursor_y         ; 9A81
    sta  $9B                        ; 9A83
    lda  zp_sprite_x                ; 9A85
    sta  $9A                        ; 9A87
    ldy  #$00                       ; 9A89
    ldx  #$00                       ; 9A8B
@loop:
    lda  $9B                        ; 9A8D
    sta  $0200,x                    ; 9A8F
    inx                             ; 9A92
    lda  $0601,y                    ; 9A93
    clc                             ; 9A96
    adc  #$A6                       ; 9A97
    sta  $0200,x                    ; 9A99
    inx                             ; 9A9C
    iny                             ; 9A9D
    lda  $0617                      ; 9A9E
    sta  $0200,x                    ; 9AA1
    inx                             ; 9AA4
    lda  $9A                        ; 9AA5
    sta  $0200,x                    ; 9AA7
    inx                             ; 9AAA
    lda  $9A                        ; 9AAB
    clc                             ; 9AAD
    adc  #$08                       ; 9AAE
    sta  $9A                        ; 9AB0
    dec  $9C                        ; 9AB2
    bne  @loop                      ; 9AB4
    rts                             ; 9AB6

HideDigitSprites:
    lda  $0600                      ; 9AB7
    sta  $9C                        ; 9ABA
    ldx  #$00                       ; 9ABC
    lda  #$F0                       ; 9ABE
@loop:
    sta  $0200,x                    ; 9AC0
    inx                             ; 9AC3
    inx                             ; 9AC4
    inx                             ; 9AC5
    inx                             ; 9AC6
    dec  $9C                        ; 9AC7
    bne  @loop                      ; 9AC9
    rts                             ; 9ACB

LoadDigitTiles:
    jsr  WaitNMI                    ; 9ACC
    lda  #<(FontChr+752)              ; 9ACF
    sta  $02                        ; 9AD1
    lda  #>(FontChr+752)              ; 9AD3
    sta  $03                        ; 9AD5
    lda  #$0F                       ; 9AD7
    sta  $0141                      ; 9AD9
    lda  zp_cur_bank                ; 9ADC
    sta  $0149                      ; 9ADE
    ldy  #$00                       ; 9AE1
    ldx  #$01                       ; 9AE3
    lda  #$50                       ; 9AE5
    sta  vram_queue,x               ; 9AE7
    lda  #$1A                       ; 9AEA
    inx                             ; 9AEC
    sta  vram_queue,x               ; 9AED
    lda  #$60                       ; 9AF0
    inx                             ; 9AF2
    sta  vram_queue,x               ; 9AF3
    jsr  CopyFontTiles                    ; 9AF6
    lda  #$01                       ; 9AF9
    sta  vram_queue                 ; 9AFB
    lda  #$FF                       ; 9AFE
    sta  zp_vram_queue_on           ; 9B00
    jsr  WaitNMI                    ; 9B02
    lda  #<(FontChr+832)              ; 9B05
    sta  $02                        ; 9B07
    lda  #>(FontChr+832)              ; 9B09
    sta  $03                        ; 9B0B
    ldy  #$00                       ; 9B0D
    ldx  #$01                       ; 9B0F
    lda  #$50                       ; 9B11
    sta  vram_queue,x               ; 9B13
    lda  #$1A                       ; 9B16
    inx                             ; 9B18
    sta  vram_queue,x               ; 9B19
    lda  #$B0                       ; 9B1C
    inx                             ; 9B1E
    sta  vram_queue,x               ; 9B1F
    jsr  CopyFontTiles                    ; 9B22
    lda  #$01                       ; 9B25
    sta  vram_queue                 ; 9B27
    lda  #$FF                       ; 9B2A
    sta  zp_vram_queue_on           ; 9B2C
    jsr  WaitNMI                    ; 9B2E
    rts                             ; 9B31

ShowMissSprites:
    lda  #$00                       ; 9B32
    sta  $0618                      ; 9B34
    lda  #$01                       ; 9B37
    sta  $0619                      ; 9B39
    jsr  LoadMissTiles                    ; 9B3C
    lda  #$04                       ; 9B3F
    sta  $0600                      ; 9B41
    lda  #$00                       ; 9B44
    sta  $0601                      ; 9B46
    lda  #$01                       ; 9B49
    sta  $0602                      ; 9B4B
    lda  #$02                       ; 9B4E
    sta  $0603                      ; 9B50
    lda  #$03                       ; 9B53
    sta  $0604                      ; 9B55
    jsr  BounceDigits                    ; 9B58
    jsr  HideDigitSprites                    ; 9B5B
    rts                             ; 9B5E

LoadMissTiles:
    jsr  WaitNMI                    ; 9B5F
    ldx  #$01                       ; 9B62
    lda  #$40                       ; 9B64
    sta  vram_queue,x               ; 9B66
    lda  #$1A                       ; 9B69
    inx                             ; 9B6B
    sta  vram_queue,x               ; 9B6C
    lda  #$60                       ; 9B6F
    inx                             ; 9B71
    sta  vram_queue,x               ; 9B72
    ldy  #$00                       ; 9B75
    jsr  CopyMissTiles                    ; 9B77
    lda  #$01                       ; 9B7A
    sta  vram_queue                 ; 9B7C
    lda  #$FF                       ; 9B7F
    sta  zp_vram_queue_on           ; 9B81
    jsr  WaitNMI                    ; 9B83
    rts                             ; 9B86

CopyMissTiles:
    lda  #$04                       ; 9B87
    sta  $6A                        ; 9B89
@loop:
    tya                             ; 9B8B
    pha                             ; 9B8C
    lda  #$08                       ; 9B8D
    sta  $69                        ; 9B8F
@loop2:
    lda  MissGlyphs,y                    ; 9B91
    sta  $8D                        ; 9B94
    lda  $0618                      ; 9B96
    jsr  FontPlane                    ; 9B99
    inx                             ; 9B9C
    sta  vram_queue,x               ; 9B9D
    iny                             ; 9BA0
    dec  $69                        ; 9BA1
    bne  @loop2                     ; 9BA3
    pla                             ; 9BA5
    tay                             ; 9BA6
    lda  #$08                       ; 9BA7
    sta  $69                        ; 9BA9
@loop3:
    lda  MissGlyphs,y                    ; 9BAB
    sta  $8D                        ; 9BAE
    lda  $0619                      ; 9BB0
    jsr  FontPlane                    ; 9BB3
    inx                             ; 9BB6
    sta  vram_queue,x               ; 9BB7
    iny                             ; 9BBA
    dec  $69                        ; 9BBB
    bne  @loop3                     ; 9BBD
    dec  $6A                        ; 9BBF
    bne  @loop                      ; 9BC1
    rts                             ; 9BC3

; 1-bit glyphs M, i, s, s (8 bytes each) of the battle 'Miss' text; CopyMissTiles expands each through FontPlane into two planes
MissGlyphs:
    .byte $82,$C6,$EE,$BA,$92,$82,$82,$00                       ; 9BC4 M
    .byte $00,$30,$00,$70,$30,$30,$30,$78                       ; 9BCC i
    .byte $00,$00,$00,$7C,$C0,$78,$0C,$F8                       ; 9BD4 s
    .byte $00,$00,$00,$7C,$C0,$78,$0C,$F8                       ; 9BDC s
UploadHandCursorTiles:
    lda  $0A                        ; 9BE4
    sta  PPUADDR                    ; 9BE6
    lda  $09                        ; 9BE9
    sta  PPUADDR                    ; 9BEB
    ldx  #$40                       ; 9BEE
    ldy  #$00                       ; 9BF0
@loop:
    lda  HandCursorTiles,y                    ; 9BF2
    sta  PPUDATA                    ; 9BF5
    iny                             ; 9BF8
    dex                             ; 9BF9
    bne  @loop                      ; 9BFA
    lda  PPUSTATUS                  ; 9BFC
    lda  #$00                       ; 9BFF
    sta  PPUADDR                    ; 9C01
    sta  PPUADDR                    ; 9C04
    rts                             ; 9C07

; 4 CHR tiles (2 x 2, 16 x 16): the menu's pointing-hand cursor; UploadHandCursorTiles writes them to CHR 1000/1100 for the item, magic, equip, shop and order screens
HandCursorTiles:
    .byte $03,$0E,$3C,$60,$C0,$C0,$80,$80,$00,$03,$0F,$3F,$7F,$7F,$7F,$7F; 9C08 top left
    .byte $80,$FF,$01,$01,$43,$7C,$30,$B8,$00,$80,$FE,$FE,$FC,$E0,$E0,$E0; 9C18 top right
    .byte $92,$DF,$7F,$3F,$1F,$3F,$3F,$1F,$7F,$7F,$3E,$06,$19,$3F,$3F,$1F; 9C28 bottom left
    .byte $3C,$FC,$FC,$C0,$F0,$FE,$FF,$C0,$E8,$D8,$40,$00,$F0,$FE,$FF,$C0; 9C38 bottom right
DrawSprite2x2Y1:
    ldy  #$01                       ; 9C48
    bne  DrawSprite2x2_Tail                      ; 9C4A
DrawSprite2x2:
    ldy  #$03                       ; 9C4C
DrawSprite2x2_Tail:
    pha                             ; 9C4E
    lda  zp_sprite_x                ; 9C4F
    sta  $9A                        ; 9C51
    lda  zp_battle_cursor_y         ; 9C53
    sta  $9B                        ; 9C55
    lda  #$02                       ; 9C57
    sta  $9D                        ; 9C59
@loop:
    lda  #$02                       ; 9C5B
    sta  $9C                        ; 9C5D
@loop2:
    lda  $9B                        ; 9C5F
    sta  $0200,x                    ; 9C61
    inx                             ; 9C64
    pla                             ; 9C65
    sta  $0200,x                    ; 9C66
    inx                             ; 9C69
    clc                             ; 9C6A
    adc  #$01                       ; 9C6B
    pha                             ; 9C6D
    tya                             ; 9C6E
    sta  $0200,x                    ; 9C6F
    inx                             ; 9C72
    lda  $9A                        ; 9C73
    sta  $0200,x                    ; 9C75
    inx                             ; 9C78
    lda  $9A                        ; 9C79
    clc                             ; 9C7B
    adc  #$08                       ; 9C7C
    sta  $9A                        ; 9C7E
    dec  $9C                        ; 9C80
    bne  @loop2                     ; 9C82
    lda  zp_sprite_x                ; 9C84
    sta  $9A                        ; 9C86
    lda  $9B                        ; 9C88
    clc                             ; 9C8A
    adc  #$08                       ; 9C8B
    sta  $9B                        ; 9C8D
    dec  $9D                        ; 9C8F
    bne  @loop                      ; 9C91
    pla                             ; 9C93
    jsr  WaitNMI                    ; 9C94
    rts                             ; 9C97

BlinkSpritesF0:
    ldx  #$F0                       ; 9C98
    jsr  BlinkSprites               ; 9C9A
    rts                             ; 9C9D

BlinkSprites:
    lda  $DB                        ; 9C9E
    cmp  #$0F                       ; 9CA0
    bcc  @skip2                     ; 9CA2
    lda  #$00                       ; 9CA4
    sta  $DB                        ; 9CA6
    lda  $DC                        ; 9CA8
    beq  @skip                      ; 9CAA
    lda  #$00                       ; 9CAC
    sta  $DC                        ; 9CAE
    ldy  #$04                       ; 9CB0
@loop:
    dec  $0200,x                    ; 9CB2
    inx                             ; 9CB5
    inx                             ; 9CB6
    inx                             ; 9CB7
    inx                             ; 9CB8
    dey                             ; 9CB9
    bne  @loop                      ; 9CBA
    rts                             ; 9CBC

@skip:
    lda  #$01                       ; 9CBD
    sta  $DC                        ; 9CBF
    ldy  #$04                       ; 9CC1
@loop2:
    inc  $0200,x                    ; 9CC3
    inx                             ; 9CC6
    inx                             ; 9CC7
    inx                             ; 9CC8
    inx                             ; 9CC9
    dey                             ; 9CCA
    bne  @loop2                     ; 9CCB
    rts                             ; 9CCD

@skip2:
    inc  $DB                        ; 9CCE
    rts                             ; 9CD0

HideSpriteGroup:
    lda  #$04                       ; 9CD1
    sta  $9C                        ; 9CD3
    lda  #$F0                       ; 9CD5
@loop:
    sta  $0200,x                    ; 9CD7
    inx                             ; 9CDA
    inx                             ; 9CDB
    inx                             ; 9CDC
    inx                             ; 9CDD
    dec  $9C                        ; 9CDE
    bne  @loop                      ; 9CE0
    jsr  WaitNMI                    ; 9CE2
    rts                             ; 9CE5

BlinkSprites00:
    ldx  #$00                       ; 9CE6
    jsr  BlinkSprites               ; 9CE8
    rts                             ; 9CEB

LoadEquip:
    lda  #$05                       ; 9CEC
    sta  $0141                      ; 9CEE
    lda  zp_cur_bank                ; 9CF1
    sta  $0149                      ; 9CF3
    lda  #>(Bank05Tables+10)        ; 9CF6
    sta  $03                        ; 9CF8
    lda  #<(Bank05Tables+10)        ; 9CFA
    sta  $02                        ; 9CFC
    ldy  #$00                       ; 9CFE
    jsr  FarRead_Text               ; 9D00
    pha                             ; 9D03
    iny                             ; 9D04
    jsr  FarRead_Text               ; 9D05
    sta  $03                        ; 9D08
    pla                             ; 9D0A
    sta  $02                        ; 9D0B
    lda  sel_slot                   ; 9D0D
    asl  a                          ; 9D10
    tay                             ; 9D11
    jsr  FarRead_Text               ; 9D12
    pha                             ; 9D15
    iny                             ; 9D16
    jsr  FarRead_Text               ; 9D17
    sta  $03                        ; 9D1A
    pla                             ; 9D1C
    sta  $02                        ; 9D1D
    lda  #$00                       ; 9D1F
    sta  $6F25                      ; 9D21
    lda  sel_id                     ; 9D24
    sec                             ; 9D27
    sbc  #$01                       ; 9D28
    asl  a                          ; 9D2A
    rol  $6F25                      ; 9D2B
    asl  a                          ; 9D2E
    rol  $6F25                      ; 9D2F
    asl  a                          ; 9D32
    rol  $6F25                      ; 9D33
    clc                             ; 9D36
    adc  $02                        ; 9D37
    sta  $02                        ; 9D39
    lda  $03                        ; 9D3B
    adc  $6F25                      ; 9D3D
    sta  $03                        ; 9D40
    lda  $02                        ; 9D42
    sec                             ; 9D44
    sbc  sel_id                     ; 9D45
    sta  $02                        ; 9D48
    lda  $03                        ; 9D4A
    sbc  #$00                       ; 9D4C
    sta  $03                        ; 9D4E
    lda  $02                        ; 9D50
    clc                             ; 9D52
    adc  #$01                       ; 9D53
    sta  $02                        ; 9D55
    lda  $03                        ; 9D57
    adc  #$00                       ; 9D59
    sta  $03                        ; 9D5B
    ldy  #$00                       ; 9D5D
@loop:
    jsr  FarRead_Text               ; 9D5F
    sta  $6F25,y                    ; 9D62
    iny                             ; 9D65
    cpy  #$07                       ; 9D66
    bne  @loop                      ; 9D68
    rts                             ; 9D6A

LoadWeapon:
    lda  #$05                       ; 9D6B
    sta  $0141                      ; 9D6D
    lda  zp_cur_bank                ; 9D70
    sta  $0149                      ; 9D72
    lda  #>(Bank05Tables+12)        ; 9D75
    sta  $03                        ; 9D77
    lda  #<(Bank05Tables+12)        ; 9D79
    sta  $02                        ; 9D7B
    ldy  #$00                       ; 9D7D
    jsr  FarRead_Text               ; 9D7F
    pha                             ; 9D82
    iny                             ; 9D83
    jsr  FarRead_Text               ; 9D84
    sta  $03                        ; 9D87
    pla                             ; 9D89
    sta  $02                        ; 9D8A
    lda  #$00                       ; 9D8C
    sta  $6F25                      ; 9D8E
    lda  sel_id                     ; 9D91
    sec                             ; 9D94
    sbc  #$01                       ; 9D95
    asl  a                          ; 9D97
    rol  $6F25                      ; 9D98
    asl  a                          ; 9D9B
    rol  $6F25                      ; 9D9C
    clc                             ; 9D9F
    adc  $02                        ; 9DA0
    sta  $02                        ; 9DA2
    lda  $03                        ; 9DA4
    adc  $6F25                      ; 9DA6
    sta  $03                        ; 9DA9
    ldy  #$00                       ; 9DAB
@loop:
    jsr  FarRead_Text               ; 9DAD
    sta  $6F25,y                    ; 9DB0
    iny                             ; 9DB3
    cpy  #$04                       ; 9DB4
    bne  @loop                      ; 9DB6
    ldy  sel_id                     ; 9DB8
    lda  key_items+1,y              ; 9DBB
    and  #$7F                       ; 9DBE
    sta  $6F29                      ; 9DC0
    tay                             ; 9DC3
    dey                             ; 9DC4
    beq  WeaponPowerSum_Tail                      ; 9DC5
; 8-bit wrap bug
WeaponPowerSum:
    lda  $6F25                      ; 9DC7
    clc                             ; 9DCA
    adc  $6F27                      ; 9DCB
    sta  $6F25                      ; 9DCE
    dey                             ; 9DD1
    bne  WeaponPowerSum             ; 9DD2
WeaponPowerSum_Tail:
    ldy  sel_id                     ; 9DD4
    lda  weapons+99,y               ; 9DD7
    sta  $6F2A                      ; 9DDA
    lda  weapon_use_lo+99,y         ; 9DDD
    sta  $6F2B                      ; 9DE0
    lda  #>(Bank05Tables+14)        ; 9DE3
    sta  $03                        ; 9DE5
    lda  #<(Bank05Tables+14)        ; 9DE7
    sta  $02                        ; 9DE9
    ldy  #$00                       ; 9DEB
    jsr  FarRead_Text               ; 9DED
    pha                             ; 9DF0
    iny                             ; 9DF1
    jsr  FarRead_Text               ; 9DF2
    sta  $03                        ; 9DF5
    pla                             ; 9DF7
    sta  $02                        ; 9DF8
    lda  #$00                       ; 9DFA
    sta  $6F2C                      ; 9DFC
    lda  sel_id                     ; 9DFF
    sec                             ; 9E02
    sbc  #$01                       ; 9E03
    asl  a                          ; 9E05
    rol  $6F2C                      ; 9E06
    asl  a                          ; 9E09
    rol  $6F2C                      ; 9E0A
    asl  a                          ; 9E0D
    rol  $6F2C                      ; 9E0E
    pha                             ; 9E11
    clc                             ; 9E12
    adc  $02                        ; 9E13
    sta  $02                        ; 9E15
    lda  $03                        ; 9E17
    adc  $6F2C                      ; 9E19
    sta  $03                        ; 9E1C
    pla                             ; 9E1E
    asl  a                          ; 9E1F
    rol  $6F2C                      ; 9E20
    asl  a                          ; 9E23
    rol  $6F2C                      ; 9E24
    clc                             ; 9E27
    adc  $02                        ; 9E28
    sta  $02                        ; 9E2A
    lda  $03                        ; 9E2C
    adc  $6F2C                      ; 9E2E
    sta  $03                        ; 9E31
    lda  $6F29                      ; 9E33
    sec                             ; 9E36
    sbc  #$01                       ; 9E37
    asl  a                          ; 9E39
    tay                             ; 9E3A
    jsr  FarRead_Text               ; 9E3B
    sta  $6F2C                      ; 9E3E
    iny                             ; 9E41
    jsr  FarRead_Text               ; 9E42
    sta  $6F2D                      ; 9E45
    rts                             ; 9E48

QueueTiles3:
    pha                             ; 9E49
    ldx  #$01                       ; 9E4A
    lda  #$03                       ; 9E4C
    sta  vram_queue,x               ; 9E4E
    inx                             ; 9E51
    lda  $0F                        ; 9E52
    sta  vram_queue,x               ; 9E54
    inx                             ; 9E57
    lda  $0E                        ; 9E58
    sta  vram_queue,x               ; 9E5A
    inx                             ; 9E5D
    pla                             ; 9E5E
    sta  vram_queue,x               ; 9E5F
    inx                             ; 9E62
    clc                             ; 9E63
    adc  #$01                       ; 9E64
    sta  vram_queue,x               ; 9E66
    inx                             ; 9E69
    clc                             ; 9E6A
    adc  #$01                       ; 9E6B
    sta  vram_queue,x               ; 9E6D
    lda  #$01                       ; 9E70
    sta  vram_queue                 ; 9E72
    lda  #$FF                       ; 9E75
    sta  zp_vram_queue_on           ; 9E77
    jsr  WaitNMI                    ; 9E79
    rts                             ; 9E7C

LoadMateria:
    lda  #$05                       ; 9E7D
    sta  $0141                      ; 9E7F
    lda  zp_cur_bank                ; 9E82
    sta  $0149                      ; 9E84
    lda  #>(Bank05Tables+20)        ; 9E87
    sta  $03                        ; 9E89
    lda  #<(Bank05Tables+20)        ; 9E8B
    sta  $02                        ; 9E8D
    ldy  #$00                       ; 9E8F
    jsr  FarRead_Text               ; 9E91
    pha                             ; 9E94
    iny                             ; 9E95
    jsr  FarRead_Text               ; 9E96
    sta  $03                        ; 9E99
    pla                             ; 9E9B
    sta  $02                        ; 9E9C
    lda  #$00                       ; 9E9E
    sta  $6F25                      ; 9EA0
    lda  sel_id                     ; 9EA3
    sec                             ; 9EA6
    sbc  #$01                       ; 9EA7
    asl  a                          ; 9EA9
    rol  $6F25                      ; 9EAA
    asl  a                          ; 9EAD
    rol  $6F25                      ; 9EAE
    asl  a                          ; 9EB1
    rol  $6F25                      ; 9EB2
    asl  a                          ; 9EB5
    rol  $6F25                      ; 9EB6
    clc                             ; 9EB9
    adc  $02                        ; 9EBA
    sta  $02                        ; 9EBC
    lda  $03                        ; 9EBE
    adc  $6F25                      ; 9EC0
    sta  $03                        ; 9EC3
    ldy  sel_id                     ; 9EC5
    lda  weapon_use_hi+99,y         ; 9EC8
    and  #$7F                       ; 9ECB
    sta  $6F25                      ; 9ECD
    lda  materia_level+6,y          ; 9ED0
    sta  $6F26                      ; 9ED3
    lda  materia_exp_lo+6,y         ; 9ED6
    sta  $6F27                      ; 9ED9
    lda  $6F25                      ; 9EDC
    sec                             ; 9EDF
    sbc  #$01                       ; 9EE0
    asl  a                          ; 9EE2
    tay                             ; 9EE3
    jsr  FarRead_Text               ; 9EE4
    sta  $6F28                      ; 9EE7
    iny                             ; 9EEA
    jsr  FarRead_Text               ; 9EEB
    sta  $6F29                      ; 9EEE
    lda  #>(Bank05Tables+22)        ; 9EF1
    sta  $03                        ; 9EF3
    lda  #<(Bank05Tables+22)        ; 9EF5
    sta  $02                        ; 9EF7
    ldy  #$00                       ; 9EF9
    jsr  FarRead_Text               ; 9EFB
    pha                             ; 9EFE
    iny                             ; 9EFF
    jsr  FarRead_Text               ; 9F00
    sta  $03                        ; 9F03
    pla                             ; 9F05
    sta  $02                        ; 9F06
    lda  #$00                       ; 9F08
    sta  $6F2A                      ; 9F0A
    lda  sel_id                     ; 9F0D
    sec                             ; 9F10
    sbc  #$01                       ; 9F11
    asl  a                          ; 9F13
    rol  $6F2A                      ; 9F14
    asl  a                          ; 9F17
    rol  $6F2A                      ; 9F18
    asl  a                          ; 9F1B
    rol  $6F2A                      ; 9F1C
    clc                             ; 9F1F
    adc  $02                        ; 9F20
    sta  $02                        ; 9F22
    lda  $03                        ; 9F24
    adc  $6F2A                      ; 9F26
    sta  $03                        ; 9F29
    lda  $6F25                      ; 9F2B
    sec                             ; 9F2E
    sbc  #$01                       ; 9F2F
    tay                             ; 9F31
    jsr  FarRead_Text               ; 9F32
    sta  $6F2A                      ; 9F35
    rts                             ; 9F38

; until any new press
WaitButtonPress:
    jsr  WaitNMI                    ; 9F39
    lda  zp_joy_new                 ; 9F3C
    beq  WaitButtonPress            ; 9F3E
    rts                             ; 9F40

; dead code: nothing jumps or calls here (same bytes as 04:9E49 0E:95D6 0E:96CE)
Dead_9F41:
    pha                             ; 9F41
    ldx  #$01                       ; 9F42
    lda  #$03                       ; 9F44
    sta  vram_queue,x               ; 9F46
    inx                             ; 9F49
    lda  $0F                        ; 9F4A
    sta  vram_queue,x               ; 9F4C
    inx                             ; 9F4F
    lda  $0E                        ; 9F50
    sta  vram_queue,x               ; 9F52
    inx                             ; 9F55
    pla                             ; 9F56
    sta  vram_queue,x               ; 9F57
    inx                             ; 9F5A
    sta  vram_queue,x               ; 9F5B
    inx                             ; 9F5E
    sta  vram_queue,x               ; 9F5F
    lda  #$01                       ; 9F62
    sta  vram_queue                 ; 9F64
    lda  #$FF                       ; 9F67
    sta  zp_vram_queue_on           ; 9F69
    jsr  WaitNMI                    ; 9F6B
    rts                             ; 9F6E

; 6FCB = 40: no sound
ItemAnim:
    lda  #$40                       ; 9F6F
    sta  $6FCB                      ; 9F71
    lda  $6FC0                      ; 9F74
    jmp  PartySpellAnimSel_Tail                      ; 9F77

PartySpellAnim:
    lda  battle_actor               ; 9F7A
    pha                             ; 9F7D
    lda  $6FC0                      ; 9F7E
    sta  battle_actor               ; 9F81
    jsr  PartySpellAnimSel                    ; 9F84
    pla                             ; 9F87
    sta  battle_actor               ; 9F88
    rts                             ; 9F8B

PartySpellAnimSel:
    lda  sel_id                     ; 9F8C
    sta  $6FCB                      ; 9F8F
    lda  battle_actor               ; 9F92
PartySpellAnimSel_Tail:
    asl  a                          ; 9F95
    tax                             ; 9F96
    lda  PartyAnimPos,x                    ; 9F97
    sta  $6FD9                      ; 9F9A
    inx                             ; 9F9D
    lda  PartyAnimPos,x                    ; 9F9E
    sta  $6FDA                      ; 9FA1
    jsr  AnimResetPos                    ; 9FA4
    jsr  AnimGfxSelect                    ; 9FA7
    jsr  AnimLoadGfx                    ; 9FAA
    jsr  BattleAnim                 ; 9FAD
    rts                             ; 9FB0

; by party member 0-2: (x, y) where its spell animation starts ($6FD9/$6FDA): B0 38, C0 58, D0 78
PartyAnimPos:
    .byte $B0,$38                                               ; 9FB1 member 0
    .byte $C0,$58                                               ; 9FB3 member 1
    .byte $D0,$78                                               ; 9FB5 member 2
EnemySpellAnim:
    lda  $6FC0                      ; 9FB7
    pha                             ; 9FBA
    lda  battle_actor               ; 9FBB
    sta  $6FC0                      ; 9FBE
    jsr  SpellAnimOnTarget                    ; 9FC1
    pla                             ; 9FC4
    sta  $6FC0                      ; 9FC5
    rts                             ; 9FC8

SpellAnimOnTarget:
    lda  sel_id                     ; 9FC9
    sta  $6FCB                      ; 9FCC
    lda  $6F46                      ; 9FCF
    asl  a                          ; 9FD2
    tax                             ; 9FD3
    lda  AnimTargetLists,x                    ; 9FD4
    sta  $02                        ; 9FD7
    inx                             ; 9FD9
    lda  AnimTargetLists,x                    ; 9FDA
    sta  $03                        ; 9FDD
    lda  $6FC0                      ; 9FDF
    asl  a                          ; 9FE2
    tay                             ; 9FE3
    lda  ($02),y                    ; 9FE4
    sta  $6FD9                      ; 9FE6
    iny                             ; 9FE9
    lda  ($02),y                    ; 9FEA
    sta  $6FDA                      ; 9FEC
    jsr  AnimResetPos                    ; 9FEF
    jsr  AnimGfxSelect                    ; 9FF2
    jsr  AnimLoadGfx                    ; 9FF5
    jsr  BattleAnim                 ; 9FF8
    rts                             ; 9FFB

; spell animation target positions: per formation ($6F46), a list of (x, y) per target ($6FC0)
AnimTargetLists:
    .word AnimTargetPos0, AnimTargetPos1, AnimTargetPos2        ; 9FFC
AnimTargetPos0:
    .byte $18,$40,$18,$70,$48,$40,$48,$70,$78,$40,$78,$70       ; A002
AnimTargetPos1:
    .byte $18,$50,$48,$38,$48,$68,$78,$38,$78,$68               ; A00E
AnimTargetPos2:
    .byte $48,$60                                               ; A018


AnimResetPos:
    lda  #$1A                       ; A01A
    sta  $6FD1                      ; A01C
    lda  #$60                       ; A01F
    sta  $6FD0                      ; A021
    lda  #$00                       ; A024
    sta  $6FD8                      ; A026
    rts                             ; A029

AnimGfxSelect:
    lda  $6FCB                      ; A02A
    cmp  #$32                       ; A02D
    bcs  @skip                      ; A02F
    pha                             ; A031
    lda  #$32                       ; A032
    pha                             ; A034
    bne  @skip2                     ; A035
@skip:
    sec                             ; A037
    sbc  #$05                       ; A038
    pha                             ; A03A
    lda  #$35                       ; A03B
    pha                             ; A03D
@skip2:
    lda  #>(AnimGfxTable)           ; A03E
    sta  $03                        ; A040
    lda  #<(AnimGfxTable)           ; A042
    sta  $02                        ; A044
    pla                             ; A046
    sta  $0131                      ; A047
    lda  zp_cur_bank                ; A04A
    sta  $0139                      ; A04C
    pla                             ; A04F
    asl  a                          ; A050
    tay                             ; A051
    jsr  $0130                      ; A052
    pha                             ; A055
    iny                             ; A056
    jsr  $0130                      ; A057
    sta  $03                        ; A05A
    pla                             ; A05C
    sta  $02                        ; A05D
    rts                             ; A05F

; run animation script 01:[8006] + 2*6FCB via RAM reader 0150 (bank 1)
BattleAnim:
    lda  $A8                        ; A060
    pha                             ; A062
    lda  zp_script_lo               ; A063
    pha                             ; A065
    lda  $0151                      ; A066
    pha                             ; A069
    lda  $0159                      ; A06A
    pha                             ; A06D
    lda  #$01                       ; A06E
    sta  $0151                      ; A070
    lda  zp_cur_bank                ; A073
    sta  $0159                      ; A075
    lda  #<(D8004_B01+2)            ; A078
    sta  zp_script_lo               ; A07A
    lda  #>(D8004_B01+2)            ; A07C
    sta  $A8                        ; A07E
    ldy  #$00                       ; A080
    jsr  $0150                      ; A082
    pha                             ; A085
    iny                             ; A086
    jsr  $0150                      ; A087
    sta  $A8                        ; A08A
    pla                             ; A08C
    sta  zp_script_lo               ; A08D
    lda  zp_script_lo               ; A08F
    clc                             ; A091
    adc  $6FCB                      ; A092
    sta  zp_script_lo               ; A095
    lda  $A8                        ; A097
    adc  #$00                       ; A099
    sta  $A8                        ; A09B
    lda  zp_script_lo               ; A09D
    clc                             ; A09F
    adc  $6FCB                      ; A0A0
    sta  zp_script_lo               ; A0A3
    lda  $A8                        ; A0A5
    adc  #$00                       ; A0A7
    sta  $A8                        ; A0A9
    ldy  #$00                       ; A0AB
    jsr  $0150                      ; A0AD
    pha                             ; A0B0
    iny                             ; A0B1
    jsr  $0150                      ; A0B2
    sta  $A8                        ; A0B5
    pla                             ; A0B7
    sta  zp_script_lo               ; A0B8
    lda  #$00                       ; A0BA
; advance script by A and dispatch op (table A0EF)
AnimStep:
    clc                             ; A0BC
    adc  zp_script_lo               ; A0BD
    sta  zp_script_lo               ; A0BF
    lda  $A8                        ; A0C1
    adc  #$00                       ; A0C3
    sta  $A8                        ; A0C5
    ldy  #$00                       ; A0C7
    jsr  $0150                      ; A0C9
    cmp  #$FF                       ; A0CC
    bne  AnimOp0_Tail                      ; A0CE
AnimOp0:
    pla                             ; A0D0
    sta  $0159                      ; A0D1
    pla                             ; A0D4
    sta  $0151                      ; A0D5
    pla                             ; A0D8
    sta  zp_script_lo               ; A0D9
    pla                             ; A0DB
    sta  $A8                        ; A0DC
    rts                             ; A0DE

AnimOp0_Tail:
    asl  a                          ; A0DF
    tax                             ; A0E0
    lda  AnimOps,x                  ; A0E1
    sta  zp_num_lo                  ; A0E4
    inx                             ; A0E6
    lda  AnimOps,x                  ; A0E7
    sta  zp_num_mid                 ; A0EA
    jmp  (zp_num_lo)                ; A0EC

; 0/FF end 1:4 2:2 3:1 4:4 5:5 6:5 7:2 (7 = sound)
AnimOps:
    .word AnimOp0, AnimOp1, AnimOp2, AnimOp3                        ; A0EF
    .word AnimOp4, AnimOp5, AnimOp6, SpellSfx                       ; A0F7
AnimOp1:
    ldy  #$01                       ; A0FF
    jsr  $0150                      ; A101
    pha                             ; A104
    iny                             ; A105
    jsr  $0150                      ; A106
    cmp  #$FF                       ; A109
    beq  @skip                      ; A10B
    clc                             ; A10D
    adc  $6FD9                      ; A10E
    sta  $6FCC                      ; A111
    iny                             ; A114
    jsr  $0150                      ; A115
    clc                             ; A118
    adc  $6FDA                      ; A119
    sta  $6FCD                      ; A11C
@skip:
    pla                             ; A11F
    sta  $6FCE                      ; A120
    jsr  AnimDrawFrame                    ; A123
    lda  #$04                       ; A126
    jmp  AnimStep                   ; A128

AnimOp2:
    ldy  #$01                       ; A12B
    jsr  $0150                      ; A12D
    tax                             ; A130
    jsr  WaitXFrames                ; A131
    lda  #$02                       ; A134
    jmp  AnimStep                   ; A136

AnimOp3:
    jsr  AnimHideSprites                    ; A139
    lda  #$01                       ; A13C
    jmp  AnimStep                   ; A13E

AnimOp4:
    ldy  #$01                       ; A141
    jsr  $0150                      ; A143
    clc                             ; A146
    adc  $6FD9                      ; A147
    sta  zp_num_lo                  ; A14A
    iny                             ; A14C
    jsr  $0150                      ; A14D
    clc                             ; A150
    adc  $6FDA                      ; A151
    sta  zp_num_mid                 ; A154
    iny                             ; A156
    jsr  $0150                      ; A157
    sta  zp_num_hi                  ; A15A
    lda  #$00                       ; A15C
    sta  $93                        ; A15E
    sta  $94                        ; A160
    lda  zp_num_lo                  ; A162
    sec                             ; A164
    sbc  $6FCC                      ; A165
    bcc  @skip                      ; A168
    sta  $91                        ; A16A
    bcs  @skip2                     ; A16C
@skip:
    eor  #$FF                       ; A16E
    clc                             ; A170
    adc  #$01                       ; A171
    sta  $91                        ; A173
    lda  #$FF                       ; A175
    sta  $93                        ; A177
@skip2:
    lda  zp_num_mid                 ; A179
    sec                             ; A17B
    sbc  $6FCD                      ; A17C
    bcc  @skip3                     ; A17F
    sta  $92                        ; A181
    bcs  @skip4                     ; A183
@skip3:
    eor  #$FF                       ; A185
    clc                             ; A187
    adc  #$01                       ; A188
    sta  $92                        ; A18A
    lda  #$FF                       ; A18C
    sta  $94                        ; A18E
@skip4:
    ldx  #$00                       ; A190
    lda  $91                        ; A192
    sec                             ; A194
@loop:
    sbc  zp_num_hi                  ; A195
    bcc  @skip5                     ; A197
    inx                             ; A199
    bcs  @loop                      ; A19A
@skip5:
    stx  $91                        ; A19C
    ldx  #$00                       ; A19E
    lda  $92                        ; A1A0
    sec                             ; A1A2
@loop2:
    sbc  zp_num_hi                  ; A1A3
    bcc  @skip6                     ; A1A5
    inx                             ; A1A7
    bcs  @loop2                     ; A1A8
@skip6:
    stx  $92                        ; A1AA
    dec  zp_num_hi                  ; A1AC
    beq  @skip11                    ; A1AE
@loop3:
    lda  $93                        ; A1B0
    beq  @skip7                     ; A1B2
    lda  $6FCC                      ; A1B4
    sec                             ; A1B7
    sbc  $91                        ; A1B8
    sta  $6FCC                      ; A1BA
    jmp  @skip8                     ; A1BD

@skip7:
    lda  $6FCC                      ; A1C0
    clc                             ; A1C3
    adc  $91                        ; A1C4
    sta  $6FCC                      ; A1C6
@skip8:
    lda  $94                        ; A1C9
    beq  @skip9                     ; A1CB
    lda  $6FCD                      ; A1CD
    sec                             ; A1D0
    sbc  $92                        ; A1D1
    sta  $6FCD                      ; A1D3
    jmp  @skip10                    ; A1D6

@skip9:
    lda  $6FCD                      ; A1D9
    clc                             ; A1DC
    adc  $92                        ; A1DD
    sta  $6FCD                      ; A1DF
@skip10:
    jsr  AnimDrawFrame                    ; A1E2
    dec  zp_num_hi                  ; A1E5
    bne  @loop3                     ; A1E7
@skip11:
    lda  zp_num_lo                  ; A1E9
    sta  $6FCC                      ; A1EB
    lda  zp_num_mid                 ; A1EE
    sta  $6FCD                      ; A1F0
    jsr  AnimDrawFrame                    ; A1F3
    lda  #$04                       ; A1F6
    jmp  AnimStep                   ; A1F8

AnimOp5:
    ldy  #$01                       ; A1FB
    jsr  $0150                      ; A1FD
    sta  zp_num_lo                  ; A200
    iny                             ; A202
    jsr  $0150                      ; A203
    sta  zp_num_mid                 ; A206
    iny                             ; A208
    jsr  $0150                      ; A209
    sta  zp_num_hi                  ; A20C
    iny                             ; A20E
    jsr  $0150                      ; A20F
    sta  $91                        ; A212
@loop:
    lda  $6FCC                      ; A214
    clc                             ; A217
    adc  zp_num_lo                  ; A218
    sta  $6FCC                      ; A21A
    jsr  AnimDrawFrame                    ; A21D
    ldx  $91                        ; A220
    jsr  WaitXFrames                ; A222
    lda  $6FCD                      ; A225
    clc                             ; A228
    adc  zp_num_mid                 ; A229
    sta  $6FCD                      ; A22B
    jsr  AnimDrawFrame                    ; A22E
    ldx  $91                        ; A231
    jsr  WaitXFrames                ; A233
    lda  $6FCC                      ; A236
    sec                             ; A239
    sbc  zp_num_lo                  ; A23A
    sta  $6FCC                      ; A23C
    jsr  AnimDrawFrame                    ; A23F
    ldx  $91                        ; A242
    jsr  WaitXFrames                ; A244
    lda  $6FCD                      ; A247
    sec                             ; A24A
    sbc  zp_num_mid                 ; A24B
    sta  $6FCD                      ; A24D
    jsr  AnimDrawFrame                    ; A250
    ldx  $91                        ; A253
    jsr  WaitXFrames                ; A255
    dec  zp_num_hi                  ; A258
    bne  @loop                      ; A25A
    lda  #$05                       ; A25C
    jmp  AnimStep                   ; A25E

AnimOp6:
    ldy  #$01                       ; A261
    jsr  $0150                      ; A263
    sta  zp_num_lo                  ; A266
    iny                             ; A268
    jsr  $0150                      ; A269
    sta  zp_num_mid                 ; A26C
    iny                             ; A26E
    jsr  $0150                      ; A26F
    sta  zp_num_hi                  ; A272
    iny                             ; A274
    jsr  $0150                      ; A275
    sta  $91                        ; A278
    lda  #$00                       ; A27A
    sta  $92                        ; A27C
@loop:
    lda  $92                        ; A27E
    beq  @skip                      ; A280
    lda  zp_num_lo                  ; A282
    sta  $6FCE                      ; A284
    jsr  AnimDrawFrame                    ; A287
    ldx  $91                        ; A28A
    jsr  WaitXFrames                ; A28C
    lda  $92                        ; A28F
    eor  #$FF                       ; A291
    sta  $92                        ; A293
    dec  zp_num_hi                  ; A295
    beq  @skip2                     ; A297
    bne  @loop                      ; A299
@skip:
    lda  zp_num_mid                 ; A29B
    sta  $6FCE                      ; A29D
    jsr  AnimDrawFrame                    ; A2A0
    ldx  $91                        ; A2A3
    jsr  WaitXFrames                ; A2A5
    lda  $92                        ; A2A8
    eor  #$FF                       ; A2AA
    sta  $92                        ; A2AC
    dec  zp_num_hi                  ; A2AE
    beq  @skip2                     ; A2B0
    bne  @loop                      ; A2B2
@skip2:
    lda  #$05                       ; A2B4
    jmp  AnimStep                   ; A2B6

; action record byte 1 via 0150
SpellSfx:
    ldy  #$01                       ; A2B9
    jsr  $0150                      ; A2BB
    cmp  #$FF                       ; A2BE
    beq  @skip                      ; A2C0
    jsr  Far_PlaySfx                ; A2C2
    jsr  WaitNMI                    ; A2C5
    lda  #$02                       ; A2C8
    jmp  AnimStep                   ; A2CA

@skip:
    lda  $6FCB                      ; A2CD
    cmp  #$40                       ; A2D0
    beq  @skip3                     ; A2D2
    sec                             ; A2D4
    sbc  #$01                       ; A2D5
    sta  zp_num_lo                  ; A2D7
    ldx  #$00                       ; A2D9
@loop:
    lda  zp_num_lo                  ; A2DB
    sec                             ; A2DD
    sbc  #$09                       ; A2DE
    sta  zp_num_lo                  ; A2E0
    bcc  @skip2                     ; A2E2
    inx                             ; A2E4
    bne  @loop                      ; A2E5
@skip2:
    lda  ElementSfx,x               ; A2E7
    jsr  Far_PlaySfx                ; A2EA
    jsr  WaitNMI                    ; A2ED
@skip3:
    lda  #$02                       ; A2F0
    jmp  AnimStep                   ; A2F2

; 7 effects by spell element
ElementSfx:
    .byte $0E,$12,$10,$29,$06,$13,$07,$07,$07,$07,$07,$07,$07       ; A2F5
AnimLoadGfx:
    lda  $03                        ; A302
    pha                             ; A304
    lda  $02                        ; A305
    pha                             ; A307
    lda  $6FD1                      ; A308
    pha                             ; A30B
    lda  $6FD0                      ; A30C
    pha                             ; A30F
    ldy  #$02                       ; A310
    jsr  $0130                      ; A312
    sta  $6FCF                      ; A315
    iny                             ; A318
    jsr  $0130                      ; A319
    clc                             ; A31C
    adc  $02                        ; A31D
    sta  $02                        ; A31F
    lda  $03                        ; A321
    adc  #$00                       ; A323
    sta  $03                        ; A325
    lda  $6FCF                      ; A327
    lsr  a                          ; A32A
    lsr  a                          ; A32B
    beq  @skip                      ; A32C
    sta  $9C                        ; A32E
@loop:
    ldx  #$01                       ; A330
    lda  #$40                       ; A332
    sta  vram_queue,x               ; A334
    inx                             ; A337
    lda  $6FD1                      ; A338
    sta  vram_queue,x               ; A33B
    inx                             ; A33E
    lda  $6FD0                      ; A33F
    sta  vram_queue,x               ; A342
    inx                             ; A345
    ldy  #$00                       ; A346
@loop2:
    jsr  $0130                      ; A348
    sta  vram_queue,x               ; A34B
    inx                             ; A34E
    iny                             ; A34F
    cpy  #$40                       ; A350
    bne  @loop2                     ; A352
    lda  #$01                       ; A354
    sta  vram_queue                 ; A356
    lda  #$FF                       ; A359
    sta  zp_vram_queue_on           ; A35B
    jsr  WaitNMI                    ; A35D
    lda  $02                        ; A360
    clc                             ; A362
    adc  #$40                       ; A363
    sta  $02                        ; A365
    lda  $03                        ; A367
    adc  #$00                       ; A369
    sta  $03                        ; A36B
    lda  $6FD0                      ; A36D
    clc                             ; A370
    adc  #$40                       ; A371
    sta  $6FD0                      ; A373
    lda  $6FD1                      ; A376
    adc  #$00                       ; A379
    sta  $6FD1                      ; A37B
    dec  $9C                        ; A37E
    bne  @loop                      ; A380
@skip:
    lda  $6FCF                      ; A382
    and  #$03                       ; A385
    beq  @skip2                     ; A387
    asl  a                          ; A389
    asl  a                          ; A38A
    asl  a                          ; A38B
    asl  a                          ; A38C
    sta  $9C                        ; A38D
    ldx  #$01                       ; A38F
    lda  $9C                        ; A391
    sta  vram_queue,x               ; A393
    inx                             ; A396
    lda  $6FD1                      ; A397
    sta  vram_queue,x               ; A39A
    inx                             ; A39D
    lda  $6FD0                      ; A39E
    sta  vram_queue,x               ; A3A1
    inx                             ; A3A4
    ldy  #$00                       ; A3A5
@loop3:
    jsr  $0130                      ; A3A7
    sta  vram_queue,x               ; A3AA
    inx                             ; A3AD
    iny                             ; A3AE
    dec  $9C                        ; A3AF
    bne  @loop3                     ; A3B1
    lda  #$01                       ; A3B3
    sta  vram_queue                 ; A3B5
    lda  #$FF                       ; A3B8
    sta  zp_vram_queue_on           ; A3BA
    jsr  WaitNMI                    ; A3BC
@skip2:
    pla                             ; A3BF
    sta  $6FD0                      ; A3C0
    pla                             ; A3C3
    sta  $6FD1                      ; A3C4
    pla                             ; A3C7
    sta  $02                        ; A3C8
    pla                             ; A3CA
    sta  $03                        ; A3CB
    rts                             ; A3CD

AnimDrawFrame:
    lda  $6FD0                      ; A3CE
    pha                             ; A3D1
    lda  $6FD1                      ; A3D2
    and  #$7F                       ; A3D5
    lsr  a                          ; A3D7
    ror  $6FD0                      ; A3D8
    lsr  a                          ; A3DB
    ror  $6FD0                      ; A3DC
    lsr  a                          ; A3DF
    ror  $6FD0                      ; A3E0
    lsr  a                          ; A3E3
    ror  $6FD0                      ; A3E4
    lda  $6FCC                      ; A3E7
    sta  $9A                        ; A3EA
    lda  $6FCD                      ; A3EC
    sta  $9B                        ; A3EF
    ldy  #$00                       ; A3F1
    jsr  $0130                      ; A3F3
    sta  $6FD7                      ; A3F6
    iny                             ; A3F9
    jsr  $0130                      ; A3FA
    sta  $6FD6                      ; A3FD
    ldy  #$04                       ; A400
    jsr  $0130                      ; A402
    clc                             ; A405
    adc  $6FCE                      ; A406
    tay                             ; A409
    jsr  $0130                      ; A40A
    sta  $06                        ; A40D
    lda  $6FCE                      ; A40F
    clc                             ; A412
    adc  #$06                       ; A413
    tay                             ; A415
    jsr  $0130                      ; A416
    tay                             ; A419
    lda  #$00                       ; A41A
    sta  $07                        ; A41C
    ldx  $6FD8                      ; A41E
    lda  $6FD7                      ; A421
    sta  $9D                        ; A424
@loop:
    lda  $6FD6                      ; A426
    sta  $9C                        ; A429
@loop2:
    lda  $9B                        ; A42B
    sta  $0200,x                    ; A42D
    inx                             ; A430
    jsr  $0130                      ; A431
    clc                             ; A434
    adc  $6FD0                      ; A435
    sta  $0200,x                    ; A438
    inx                             ; A43B
    iny                             ; A43C
    jsr  AnimAttrBits                    ; A43D
    sta  $0200,x                    ; A440
    inx                             ; A443
    lda  $9A                        ; A444
    sta  $0200,x                    ; A446
    inx                             ; A449
    lda  $9A                        ; A44A
    clc                             ; A44C
    adc  #$08                       ; A44D
    sta  $9A                        ; A44F
    inc  $07                        ; A451
    dec  $9C                        ; A453
    bne  @loop2                     ; A455
    lda  $6FCC                      ; A457
    sta  $9A                        ; A45A
    lda  $9B                        ; A45C
    clc                             ; A45E
    adc  #$08                       ; A45F
    sta  $9B                        ; A461
    dec  $9D                        ; A463
    bne  @loop                      ; A465
    pla                             ; A467
    sta  $6FD0                      ; A468
    jsr  WaitNMI                    ; A46B
    rts                             ; A46E

AnimHideSprites:
    ldx  $6FD8                      ; A46F
    lda  $6FD7                      ; A472
    sta  $9D                        ; A475
@loop:
    lda  $6FD6                      ; A477
    sta  $9C                        ; A47A
    lda  #$F0                       ; A47C
@loop2:
    sta  $0200,x                    ; A47E
    inx                             ; A481
    inx                             ; A482
    inx                             ; A483
    inx                             ; A484
    dec  $9C                        ; A485
    bne  @loop2                     ; A487
    dec  $9D                        ; A489
    bne  @loop                      ; A48B
    jsr  WaitNMI                    ; A48D
    rts                             ; A490

AnimAttrBits:
    tya                             ; A491
    pha                             ; A492
    ldy  $07                        ; A493
    lda  $06                        ; A495
    and  AttrCellMask,y                    ; A497
    sta  $08                        ; A49A
    lda  AttrCellShift,y                    ; A49C
    beq  @skip                      ; A49F
    tay                             ; A4A1
@loop:
    lsr  $08                        ; A4A2
    lsr  $08                        ; A4A4
    dey                             ; A4A6
    bne  @loop                      ; A4A7
@skip:
    pla                             ; A4A9
    tay                             ; A4AA
    lda  $08                        ; A4AB
    rts                             ; A4AD

; by $07 = 8x8 cell of a 32x32 attribute area (4 x 4, row by row): the mask of its 2-bit palette field in the attribute byte
AttrCellMask:
    .byte $03,$03,$0C,$0C                                       ; A4AE cells 0-3
    .byte $03,$03,$0C,$0C                                       ; A4B2 cells 4-7
    .byte $30,$30,$C0,$C0                                       ; A4B6 cells 8-11
    .byte $30,$30,$C0,$C0                                       ; A4BA cells 12-15
; by $07, as AttrCellMask: how many 2-bit steps to shift the masked field down (0-3 = top left, top right, bottom left, bottom right)
AttrCellShift:
    .byte $00,$00,$01,$01                                       ; A4BE cells 0-3
    .byte $00,$00,$01,$01                                       ; A4C2 cells 4-7
    .byte $02,$02,$03,$03                                       ; A4C6 cells 8-11
    .byte $02,$02,$03,$03                                       ; A4CA cells 12-15
AnimAttrBits_Tail:
    jsr  HideSprites                ; A4CE
    jsr  WaitNMI                    ; A4D1
    lda  #$00                       ; A4D4
    sta  $A9                        ; A4D6
    jsr  LoadFullScreen             ; A4D8
    jsr  UploadHandCursorAt1000                    ; A4DB
    jsr  DrawMenuCursor                    ; A4DE
    jsr  ScreenOn                   ; A4E1
AnimAttrBits_Loop:
    lda  #$00                       ; A4E4
    sta  $DB                        ; A4E6
    sta  $DC                        ; A4E8
AnimAttrBits_Loop2:
    jsr  BlinkSpritesF0                    ; A4EA
    jsr  WaitNMI                    ; A4ED
    ldx  #$08                       ; A4F0
    lda  zp_joy_new                 ; A4F2
@loop:
    lsr  a                          ; A4F4
    bcs  @skip                      ; A4F5
    dex                             ; A4F7
    bne  @loop                      ; A4F8
    beq  AnimAttrBits_Loop2                      ; A4FA
@skip:
    dex                             ; A4FC
    txa                             ; A4FD
    asl  a                          ; A4FE
    tax                             ; A4FF
    lda  AnimAttrBitsTable,x                    ; A500
    sta  $02                        ; A503
    inx                             ; A505
    lda  AnimAttrBitsTable,x                    ; A506
    sta  $03                        ; A509
    jmp  ($02)                      ; A50B

AnimAttrBitsTable:
    .word AnimAttrBitsTable_00, AnimAttrBitsTable_01, AnimAttrBitsTable_02, AnimAttrBitsTable_02                                ; A50E
    .word AnimAttrBitsTable_04, AnimAttrBitsTable_05, AnimAttrBitsTable_02, AnimAttrBitsTable_02                                ; A516
AnimAttrBitsTable_01:
    jsr  ScreenOff                  ; A51E
    jmp  StopSoundJmp_Tail                      ; A521

AnimAttrBitsTable_02:
    jmp  AnimAttrBits_Loop2                      ; A524

AnimAttrBitsTable_04:
    ldx  $6F1D                      ; A527
    dex                             ; A52A
    bpl  AnimAttrBits_Loop3                      ; A52B
    ldx  #$04                       ; A52D
AnimAttrBits_Loop3:
    stx  $6F1D                      ; A52F
    jsr  DrawMenuCursor                    ; A532
    jmp  AnimAttrBits_Loop                      ; A535

AnimAttrBitsTable_05:
    ldx  $6F1D                      ; A538
    inx                             ; A53B
    cpx  #$05                       ; A53C
    bcc  AnimAttrBits_Loop3                      ; A53E
    ldx  #$00                       ; A540
    beq  AnimAttrBits_Loop3                      ; A542
AnimAttrBitsTable_00:
    lda  $6F1D                      ; A544
    asl  a                          ; A547
    tax                             ; A548
    lda  AnimAttrBitsTable2,x                    ; A549
    sta  $02                        ; A54C
    inx                             ; A54E
    lda  AnimAttrBitsTable2,x                    ; A54F
    sta  $03                        ; A552
    jmp  ($02)                      ; A554

AnimAttrBitsTable2:
    .word AnimAttrBitsTable2_00, AnimAttrBitsTable2_01, AnimAttrBitsTable2_02, AnimAttrBitsTable2_03                                ; A557
    .word AnimAttrBitsTable2_04                                                     ; A55F
UploadHandCursorAt1000:
    lda  #$10                       ; A561
    sta  $0A                        ; A563
    lda  #$00                       ; A565
    sta  $09                        ; A567
    jsr  UploadHandCursorTiles                    ; A569
    rts                             ; A56C

DrawMenuCursor:
    lda  $6F1D                      ; A56D
    asl  a                          ; A570
    tax                             ; A571
    lda  MenuCursorPos,x                    ; A572
    sta  zp_sprite_x                ; A575
    inx                             ; A577
    lda  MenuCursorPos,x                    ; A578
    sta  zp_battle_cursor_y         ; A57B
    ldx  #$F0                       ; A57D
    lda  #$00                       ; A57F
    jsr  DrawSprite2x2              ; A581
    rts                             ; A584

; 5 x (x, y) of the hand cursor by $6F1D: x A0, y 28-68
MenuCursorPos:
    .byte $A0,$28                                               ; A585 entry 0
    .byte $A0,$38                                               ; A587 entry 1
    .byte $A0,$48                                               ; A589 entry 2
    .byte $A0,$58                                               ; A58B entry 3
    .byte $A0,$68                                               ; A58D entry 4
AnimAttrBitsTable2_00:
    jsr  ScreenOff                  ; A58F
    lda  #$00                       ; A592
    sta  battle_actor               ; A594
    sta  $6F20                      ; A597
    jsr  StatusOfActor                    ; A59A
    jsr  ScreenOff                  ; A59D
    jmp  AnimAttrBits_Tail                      ; A5A0

AnimAttrBitsTable2_03:
    jsr  ScreenOff                  ; A5A3
    lda  #$00                       ; A5A6
    sta  battle_actor               ; A5A8
    jsr  NoOpB1D0                    ; A5AB
    jsr  ScreenOff                  ; A5AE
    jmp  AnimAttrBits_Tail                      ; A5B1

AnimAttrBitsTable2_01:
    jsr  ScreenOff                  ; A5B4
    jsr  ItemMenu                    ; A5B7
    jsr  ScreenOff                  ; A5BA
    jmp  AnimAttrBits_Tail                      ; A5BD

AnimAttrBitsTable2_02:
    jsr  ScreenOff                  ; A5C0
    lda  #$00                       ; A5C3
    sta  battle_actor               ; A5C5
    sta  $6F20                      ; A5C8
    jsr  MagicMenu                    ; A5CB
    jsr  ScreenOff                  ; A5CE
    jmp  AnimAttrBits_Tail                      ; A5D1

AnimAttrBitsTable2_04:
    jsr  ScreenOff                  ; A5D4
    jmp  AnimAttrBits_Tail                      ; A5D7

StatusOfActor:
    lda  battle_actor               ; A5DA
    sta  $6F1F                      ; A5DD
    jsr  ShowStatusScreen                    ; A5E0
StatusOfActor_Tail:
    jsr  WaitNMI                    ; A5E3
    ldx  #$08                       ; A5E6
    lda  zp_joy_new                 ; A5E8
@loop:
    lsr  a                          ; A5EA
    bcs  @skip                      ; A5EB
    dex                             ; A5ED
    bne  @loop                      ; A5EE
    beq  StatusOfActor_Tail                      ; A5F0
@skip:
    dex                             ; A5F2
    txa                             ; A5F3
    asl  a                          ; A5F4
    tax                             ; A5F5
    lda  StatusOfActorTable,x                    ; A5F6
    sta  $02                        ; A5F9
    inx                             ; A5FB
    lda  StatusOfActorTable,x                    ; A5FC
    sta  $03                        ; A5FF
    jmp  ($02)                      ; A601

StatusOfActorTable:
    .word StatusOfActorTable_00, StatusOfActorTable_01, StatusOfActorTable_02, StatusOfActorTable_02                                ; A604
    .word StatusOfActorTable_04, StatusOfActorTable_05, StatusOfActorTable_04, StatusOfActorTable_05                                ; A60C
StatusOfActorTable_01:
    clc                             ; A614
    rts                             ; A615

StatusOfActorTable_02:
    jmp  StatusOfActor_Tail                      ; A616

StatusOfActorTable_04:
    lda  party_count                ; A619
    cmp  #$02                       ; A61C
    bcc  StatusOfActor_Tail                      ; A61E
    ldx  $6F1F                      ; A620
    dex                             ; A623
    bpl  StatusOfActor_Loop                      ; A624
    ldx  party_count                ; A626
    dex                             ; A629
StatusOfActor_Loop:
    stx  $6F1F                      ; A62A
    jsr  ScreenOff                  ; A62D
    jsr  ShowStatusScreen                    ; A630
    jmp  StatusOfActor_Tail                      ; A633

StatusOfActorTable_05:
    lda  party_count                ; A636
    cmp  #$02                       ; A639
    bcc  StatusOfActor_Tail                      ; A63B
    ldx  $6F1F                      ; A63D
    inx                             ; A640
    cpx  party_count                ; A641
    bcc  StatusOfActor_Loop                      ; A644
    ldx  #$00                       ; A646
    beq  StatusOfActor_Loop                      ; A648
StatusOfActorTable_00:
    lda  $6F20                      ; A64A
    cmp  #$01                       ; A64D
    beq  @skip                      ; A64F
    jmp  StatusOfActor_Tail                      ; A651

@skip:
    ldx  sel_id                     ; A654
    lda  char_maxhp_hi+6,x          ; A657
    bne  @skip2                     ; A65A
    jmp  StatusOfActor_Tail                      ; A65C

@skip2:
    jsr  LoadItem                   ; A65F
    lda  $6F26                      ; A662
    asl  a                          ; A665
    tax                             ; A666
    lda  FieldItemHandlersOld,x     ; A667
    sta  $02                        ; A66A
    inx                             ; A66C
    lda  FieldItemHandlersOld,x     ; A66D
    sta  $03                        ; A670
    jmp  ($02)                      ; A672

; leftover copy of 0E:A7E5, not used
FieldItemHandlersOld:
    .word FieldItemHandlersOld_00, FieldItemHandlersOld_01, FieldItemHandlersOld_02, FieldItemHandlersOld_03                                ; A675
    .word FieldItemHandlersOld_04, FieldItemHandlersOld_05, FieldItemHandlersOld_06, FieldItemHandlersOld_07                                ; A67D
    .word FieldItemHandlersOld_08, FieldItemHandlersOld_09, FieldItemHandlersOld_09                                       ; A685
FieldItemHandlersOld_00:
    lda  $6F27                      ; A68B
    asl  a                          ; A68E
    tax                             ; A68F
    lda  ItemHealAmounts,x                    ; A690
    sta  battle_damage              ; A693
    inx                             ; A696
    lda  ItemHealAmounts,x                    ; A697
    sta  $060D                      ; A69A
    lda  $6F25                      ; A69D
    bne  @skip2                     ; A6A0
    lda  $6F1F                      ; A6A2
    jsr  MemberHp                    ; A6A5
    beq  @skip                      ; A6A8
    lda  $6F1F                      ; A6AA
    jsr  MemberHpFull                    ; A6AD
    bcs  @skip                      ; A6B0
    lda  $6F1F                      ; A6B2
    jsr  HealParty                  ; A6B5
    jsr  ConsumeItem                ; A6B8
    jsr  DrawMemberHp                    ; A6BB
@skip:
    jmp  StatusOfActor_Tail                      ; A6BE

@skip2:
    lda  #$00                       ; A6C1
@loop:
    pha                             ; A6C3
    jsr  MemberHpFull                    ; A6C4
    bcc  @skip3                     ; A6C7
    pla                             ; A6C9
    clc                             ; A6CA
    adc  #$01                       ; A6CB
    cmp  party_count                ; A6CD
    bne  @loop                      ; A6D0
    beq  @skip                      ; A6D2
@skip3:
    pla                             ; A6D4
    lda  #$00                       ; A6D5
@loop2:
    pha                             ; A6D7
    jsr  MemberHp                    ; A6D8
    beq  @skip4                     ; A6DB
    pla                             ; A6DD
    pha                             ; A6DE
    jsr  HealParty                  ; A6DF
@skip4:
    pla                             ; A6E2
    clc                             ; A6E3
    adc  #$01                       ; A6E4
    cmp  party_count                ; A6E6
    bne  @loop2                     ; A6E9
    jsr  ConsumeItem                ; A6EB
    jsr  DrawMemberHp                    ; A6EE
    jmp  StatusOfActor_Tail                      ; A6F1

; HP restored by heal amount index $6F27 0-5: 200, 500, 1000, 9999, 400, 9999 (ItemInfo low bits); read by ItemHealAmount and the unused FieldItemHandlersOld
ItemHealAmounts:
    .word 200                                                   ; A6F4 amount 0
    .word 500                                                   ; A6F6 amount 1
    .word 1000                                                  ; A6F8 amount 2
    .word 9999                                                  ; A6FA amount 3
    .word 400                                                   ; A6FC amount 4
    .word 9999                                                  ; A6FE amount 5
FieldItemHandlersOld_01:
    jmp  StatusOfActor_Tail                      ; A700

FieldItemHandlersOld_02:
    lda  $6F1F                      ; A703
    jsr  MemberHp                    ; A706
    bne  @skip                      ; A709
    ldx  $6F1F                      ; A70B
    lda  party_ids,x                ; A70E
    tax                             ; A711
    lda  char_maxhp_lo,x            ; A712
    sta  char_hp_lo,x               ; A715
    lda  char_maxhp_hi,x            ; A718
    sta  char_hp_hi,x               ; A71B
    jsr  ConsumeItem                ; A71E
    jsr  MemberPortraitPalette                    ; A721
    jsr  DrawMemberHp                    ; A724
@skip:
    jmp  StatusOfActor_Tail                      ; A727

FieldItemHandlersOld_03:
    jmp  StatusOfActor_Tail                      ; A72A

FieldItemHandlersOld_04:
    ldx  $6F1F                      ; A72D
    lda  party_ids,x                ; A730
    tax                             ; A733
    lda  bonus_hp,x                 ; A734
    cmp  #$C8                       ; A737
    bcs  @skip                      ; A739
    inc  bonus_hp,x                 ; A73B
    lda  char_maxhp_lo,x            ; A73E
    clc                             ; A741
    adc  #$05                       ; A742
    sta  char_maxhp_lo,x            ; A744
    lda  char_maxhp_hi,x            ; A747
    adc  #$00                       ; A74A
    sta  char_maxhp_hi,x            ; A74C
    jsr  ConsumeItem                ; A74F
    jsr  DrawMemberHp                    ; A752
@skip:
    jmp  StatusOfActor_Tail                      ; A755

FieldItemHandlersOld_05:
    ldx  $6F1F                      ; A758
    lda  party_ids,x                ; A75B
    tax                             ; A75E
    lda  bonus_attack,x             ; A75F
    cmp  #$C8                       ; A762
    bcs  @skip                      ; A764
    inc  bonus_attack,x             ; A766
    lda  $6F2F                      ; A769
    clc                             ; A76C
    adc  #$01                       ; A76D
    sta  $6F2F                      ; A76F
    lda  $6F30                      ; A772
    adc  #$00                       ; A775
    sta  $6F30                      ; A777
    jsr  ConsumeItem                ; A77A
    jsr  DrawMemberHp                    ; A77D
@skip:
    jmp  StatusOfActor_Tail                      ; A780

FieldItemHandlersOld_06:
    ldx  $6F1F                      ; A783
    lda  party_ids,x                ; A786
    tax                             ; A789
    lda  bonus_defense,x            ; A78A
    cmp  #$C8                       ; A78D
    bcs  @skip                      ; A78F
    inc  bonus_defense,x            ; A791
    lda  $6F31                      ; A794
    clc                             ; A797
    adc  #$01                       ; A798
    sta  $6F31                      ; A79A
    lda  $6F32                      ; A79D
    adc  #$00                       ; A7A0
    sta  $6F32                      ; A7A2
    jsr  ConsumeItem                ; A7A5
    jsr  DrawMemberHp                    ; A7A8
@skip:
    jmp  StatusOfActor_Tail                      ; A7AB

FieldItemHandlersOld_07:
    ldx  $6F1F                      ; A7AE
    lda  party_ids,x                ; A7B1
    tax                             ; A7B4
    lda  bonus_magic_attack,x       ; A7B5
    cmp  #$C8                       ; A7B8
    bcs  @skip                      ; A7BA
    inc  bonus_magic_attack,x       ; A7BC
    lda  $6F33                      ; A7BF
    clc                             ; A7C2
    adc  #$01                       ; A7C3
    sta  $6F33                      ; A7C5
    lda  $6F34                      ; A7C8
    adc  #$00                       ; A7CB
    sta  $6F34                      ; A7CD
    jsr  ConsumeItem                ; A7D0
    jsr  DrawMemberHp                    ; A7D3
@skip:
    jmp  StatusOfActor_Tail                      ; A7D6

FieldItemHandlersOld_08:
    ldx  $6F1F                      ; A7D9
    lda  party_ids,x                ; A7DC
    tax                             ; A7DF
    lda  bonus_magic_defense,x      ; A7E0
    cmp  #$C8                       ; A7E3
    bcs  @skip                      ; A7E5
    inc  bonus_magic_defense,x      ; A7E7
    lda  $6F35                      ; A7EA
    clc                             ; A7ED
    adc  #$01                       ; A7EE
    sta  $6F35                      ; A7F0
    lda  $6F36                      ; A7F3
    adc  #$00                       ; A7F6
    sta  $6F36                      ; A7F8
    jsr  ConsumeItem                ; A7FB
    jsr  DrawMemberHp                    ; A7FE
@skip:
    jmp  StatusOfActor_Tail                      ; A801

FieldItemHandlersOld_09:
    ldx  $6F1F                      ; A804
    lda  party_ids,x                ; A807
    tax                             ; A80A
    lda  bonus_speed,x              ; A80B
    cmp  #$C8                       ; A80E
    bcs  @skip                      ; A810
    inc  bonus_speed,x              ; A812
    lda  $6F37                      ; A815
    clc                             ; A818
    adc  #$01                       ; A819
    sta  $6F37                      ; A81B
    lda  $6F3A                      ; A81E
    adc  #$00                       ; A821
    sta  $6F3A                      ; A823
    jsr  ConsumeItem                ; A826
    jsr  DrawMemberHp                    ; A829
@skip:
    jmp  StatusOfActor_Tail                      ; A82C

ShowStatusScreen:
    jsr  HideSprites                ; A82F
    jsr  WaitNMI                    ; A832
    lda  #$01                       ; A835
    sta  $A9                        ; A837
    jsr  LoadFullScreen             ; A839
    lda  #$03                       ; A83C
    sta  $0618                      ; A83E
    lda  #$02                       ; A841
    sta  $0619                      ; A843
    jsr  LoadFontTiles                    ; A846
    lda  sel_id                     ; A849
    pha                             ; A84C
    lda  sel_slot                   ; A84D
    pha                             ; A850
    ldx  $6F1F                      ; A851
    lda  party_ids,x                ; A854
    jsr  StatusStats                    ; A857
    jsr  DrawStatusScreen                    ; A85A
    pla                             ; A85D
    sta  sel_slot                   ; A85E
    pla                             ; A861
    sta  sel_id                     ; A862
    jsr  ScreenOn                   ; A865
    rts                             ; A868

DrawStatusScreen:
    lda  #$05                       ; A869
    sta  $0A                        ; A86B
    lda  #$00                       ; A86D
    sta  $09                        ; A86F
    jsr  StatusName                    ; A871
    jsr  WaitNMI                    ; A874
    jsr  StatusPortrait                    ; A877
    jsr  StatusLabels                    ; A87A
    jsr  WaitNMI                    ; A87D
    jsr  StatusNumbers                    ; A880
    jsr  StatusExp                    ; A883
    jsr  StatusWeapon                    ; A886
    jsr  StatusMateria                    ; A889
    rts                             ; A88C

StatusName:
    lda  #$20                       ; A88D
    sta  $0F                        ; A88F
    lda  #$2C                       ; A891
    sta  $0E                        ; A893
    lda  #$00                       ; A895
    sta  $6A                        ; A897
    ldx  $6F1F                      ; A899
    lda  party_ids,x                ; A89C
    clc                             ; A89F
    adc  #$02                       ; A8A0
    sta  $69                        ; A8A2
    jsr  WaitNMI                    ; A8A4
    jsr  MenuStringB                ; A8A7
    rts                             ; A8AA

StatusPortrait:
    ldx  $6F1F                      ; A8AB
    lda  party_ids,x                ; A8AE
    clc                             ; A8B1
    adc  #$01                       ; A8B2
    jsr  PortraitPtr                    ; A8B4
    jsr  PortraitPalette                    ; A8B7
    jsr  PortraitSprites                    ; A8BA
    rts                             ; A8BD

PortraitPalette:
    lda  $03                        ; A8BE
    pha                             ; A8C0
    lda  $02                        ; A8C1
    pha                             ; A8C3
    ldx  $6F1F                      ; A8C4
    lda  party_ids,x                ; A8C7
    tax                             ; A8CA
    lda  char_hp_lo,x               ; A8CB
    ora  char_hp_hi,x               ; A8CE
    bne  @skip                      ; A8D1
    ldx  #$10                       ; A8D3
    ldy  #$00                       ; A8D5
@loop:
    lda  KoPortraitPal,y                    ; A8D7
    sta  palette_buf,x              ; A8DA
    inx                             ; A8DD
    iny                             ; A8DE
    cpy  #$0C                       ; A8DF
    bcc  @loop                      ; A8E1
    bcs  @skip2                     ; A8E3
@skip:
    ldx  #$10                       ; A8E5
    ldy  #$00                       ; A8E7
@loop2:
    jsr  $0130                      ; A8E9
    sta  palette_buf,x              ; A8EC
    inx                             ; A8EF
    iny                             ; A8F0
    cpy  #$0C                       ; A8F1
    bcc  @loop2                     ; A8F3
@skip2:
    lda  $02                        ; A8F5
    clc                             ; A8F7
    adc  #$10                       ; A8F8
    sta  $02                        ; A8FA
    lda  $03                        ; A8FC
    adc  #$00                       ; A8FE
    sta  $03                        ; A900
    lda  #$10                       ; A902
    sta  PPUADDR                    ; A904
    lda  #$00                       ; A907
    sta  PPUADDR                    ; A909
    ldy  #$00                       ; A90C
@loop3:
    jsr  $0130                      ; A90E
    sta  PPUDATA                    ; A911
    iny                             ; A914
    bne  @loop3                     ; A915
    pla                             ; A917
    sta  $02                        ; A918
    pla                             ; A91A
    sta  $03                        ; A91B
    rts                             ; A91D

; sprite palettes 0-2 (palette_buf+10) for the portrait of a member at 0 HP: grey 0F 10 00 0F three times
KoPortraitPal:
    .byte $0F,$10,$00,$0F                                       ; A91E sprite palette 0
    .byte $0F,$10,$00,$0F                                       ; A922 sprite palette 1
    .byte $0F,$10,$00,$0F                                       ; A926 sprite palette 2
PortraitPtr:
    clc                             ; A92A
    adc  #$25                       ; A92B
    pha                             ; A92D
    lda  #$35                       ; A92E
    pha                             ; A930
    lda  #$80                       ; A931
    sta  $03                        ; A933
    lda  #$00                       ; A935
    sta  $02                        ; A937
    pla                             ; A939
    sta  $0131                      ; A93A
    lda  zp_cur_bank                ; A93D
    sta  $0139                      ; A93F
    pla                             ; A942
    asl  a                          ; A943
    tay                             ; A944
    jsr  $0130                      ; A945
    pha                             ; A948
    iny                             ; A949
    jsr  $0130                      ; A94A
    sta  $03                        ; A94D
    pla                             ; A94F
    sta  $02                        ; A950
    rts                             ; A952

PortraitSprites:
    lda  $02                        ; A953
    clc                             ; A955
    adc  #$0C                       ; A956
    sta  $02                        ; A958
    lda  $03                        ; A95A
    adc  #$00                       ; A95C
    sta  $03                        ; A95E
    lda  #$30                       ; A960
    sta  zp_sprite_x                ; A962
    lda  #$2F                       ; A964
    sta  zp_battle_cursor_y         ; A966
    lda  zp_sprite_x                ; A968
    sta  $9A                        ; A96A
    lda  zp_battle_cursor_y         ; A96C
    sta  $9B                        ; A96E
    ldy  #$00                       ; A970
    sty  $6D                        ; A972
    ldx  #$00                       ; A974
    lda  #$04                       ; A976
    sta  $9D                        ; A978
@loop:
    lda  #$04                       ; A97A
    sta  $9C                        ; A97C
@loop2:
    lda  $9B                        ; A97E
    sta  $0200,x                    ; A980
    inx                             ; A983
    tya                             ; A984
    clc                             ; A985
    adc  #$00                       ; A986
    sta  $0200,x                    ; A988
    inx                             ; A98B
    iny                             ; A98C
    tya                             ; A98D
    pha                             ; A98E
    ldy  $6D                        ; A98F
    lda  PortraitSpriteAttrIdx,y                    ; A991
    tay                             ; A994
    jsr  $0130                      ; A995
    sta  $0200,x                    ; A998
    inx                             ; A99B
    inc  $6D                        ; A99C
    pla                             ; A99E
    tay                             ; A99F
    lda  $9A                        ; A9A0
    sta  $0200,x                    ; A9A2
    inx                             ; A9A5
    lda  $9A                        ; A9A6
    clc                             ; A9A8
    adc  #$08                       ; A9A9
    sta  $9A                        ; A9AB
    dec  $9C                        ; A9AD
    bne  @loop2                     ; A9AF
    lda  zp_sprite_x                ; A9B1
    sta  $9A                        ; A9B3
    lda  $9B                        ; A9B5
    clc                             ; A9B7
    adc  #$08                       ; A9B8
    sta  $9B                        ; A9BA
    dec  $9D                        ; A9BC
    bne  @loop                      ; A9BE
    jsr  WaitNMI                    ; A9C0
    rts                             ; A9C3

; 16 portrait sprites (4 x 4, row by row, counted by $6D): Y for the far read at 0130, so each 2 x 2 quarter takes its attribute from byte 0-3 of the portrait's data (bank 03's copy goes by row instead)
PortraitSpriteAttrIdx:
    .byte $00,$00,$01,$01,$00,$00,$01,$01,$02,$02,$03,$03,$02,$02,$03,$03; A9C4
StatusLabels:
    lda  $6F3E                      ; A9D4
    sta  zp_num_lo                  ; A9D7
    lda  #$06                       ; A9D9
    sta  $0A                        ; A9DB
    lda  #$00                       ; A9DD
    sta  $09                        ; A9DF
    lda  #$00                       ; A9E1
@loop:
    pha                             ; A9E3
    asl  a                          ; A9E4
    tax                             ; A9E5
    lda  StatusLabelPos,x                    ; A9E6
    sta  $0F                        ; A9E9
    inx                             ; A9EB
    lda  StatusLabelPos,x                    ; A9EC
    sta  $0E                        ; A9EF
    lda  #$00                       ; A9F1
    sta  $6A                        ; A9F3
    pla                             ; A9F5
    pha                             ; A9F6
    clc                             ; A9F7
    adc  #$09                       ; A9F8
    sta  $69                        ; A9FA
    rol  zp_num_lo                  ; A9FC
    bcc  @skip                      ; A9FE
    lda  #$03                       ; AA00
    sta  $0618                      ; AA02
    lda  #$02                       ; AA05
    sta  $0619                      ; AA07
    bne  @skip2                     ; AA0A
@skip:
    lda  #$02                       ; AA0C
    sta  $0618                      ; AA0E
    lda  #$03                       ; AA11
    sta  $0619                      ; AA13
@skip2:
    jsr  WaitNMI                    ; AA16
    jsr  MenuStringB                ; AA19
    pla                             ; AA1C
    clc                             ; AA1D
    adc  #$01                       ; AA1E
    cmp  #$04                       ; AA20
    bcc  @loop                      ; AA22
    rts                             ; AA24

; nametable address (hi, lo) of status labels 0-3: 2203, 2207, 220B, 220F
StatusLabelPos:
    .byte $22,$03                                               ; AA25 label 0
    .byte $22,$07                                               ; AA27 label 1
    .byte $22,$0B                                               ; AA29 label 2
    .byte $22,$0F                                               ; AA2B label 3
StatusNumbers:
    ldx  $6F1F                      ; AA2D
    lda  party_ids,x                ; AA30
    pha                             ; AA33
    lda  #$01                       ; AA34
    sta  $0617                      ; AA36
    lda  #$F6                       ; AA39
    sta  zp_fill_tile               ; AA3B
    lda  #$3D                       ; AA3D
    sta  $0611                      ; AA3F
    lda  #$03                       ; AA42
    sta  zp_num_width               ; AA44
    lda  #$21                       ; AA46
    sta  $0F                        ; AA48
    lda  #$87                       ; AA4A
    sta  $0E                        ; AA4C
    pla                             ; AA4E
    pha                             ; AA4F
    tax                             ; AA50
    lda  char_level,x               ; AA51
    sta  zp_num_lo                  ; AA54
    lda  #$00                       ; AA56
    sta  zp_num_mid                 ; AA58
    sta  zp_num_hi                  ; AA5A
    jsr  DrawNumber                    ; AA5C
    lda  #$04                       ; AA5F
    sta  zp_num_width               ; AA61
    lda  #$21                       ; AA63
    sta  $0F                        ; AA65
    lda  #$A7                       ; AA67
    sta  $0E                        ; AA69
    pla                             ; AA6B
    pha                             ; AA6C
    tax                             ; AA6D
    lda  char_hp_lo,x               ; AA6E
    sta  zp_num_lo                  ; AA71
    lda  char_hp_hi,x               ; AA73
    sta  zp_num_mid                 ; AA76
    lda  #$00                       ; AA78
    sta  zp_num_hi                  ; AA7A
    jsr  DrawNumber                    ; AA7C
    lda  #$21                       ; AA7F
    sta  $0F                        ; AA81
    lda  #$AB                       ; AA83
    sta  $0E                        ; AA85
    pla                             ; AA87
    pha                             ; AA88
    tax                             ; AA89
    lda  char_maxhp_lo,x            ; AA8A
    sta  zp_num_lo                  ; AA8D
    lda  char_maxhp_hi,x            ; AA8F
    sta  zp_num_mid                 ; AA92
    lda  #$00                       ; AA94
    sta  zp_num_hi                  ; AA96
    jsr  DrawNumberTile                    ; AA98
    lda  #$20                       ; AA9B
    sta  $0F                        ; AA9D
    lda  #$D9                       ; AA9F
    sta  $0E                        ; AAA1
    lda  $6F2F                      ; AAA3
    sta  zp_num_lo                  ; AAA6
    lda  $6F30                      ; AAA8
    sta  zp_num_mid                 ; AAAB
    lda  #$00                       ; AAAD
    sta  zp_num_hi                  ; AAAF
    jsr  DrawNumber                    ; AAB1
    lda  #$21                       ; AAB4
    sta  $0F                        ; AAB6
    lda  #$39                       ; AAB8
    sta  $0E                        ; AABA
    lda  $6F31                      ; AABC
    sta  zp_num_lo                  ; AABF
    lda  $6F32                      ; AAC1
    sta  zp_num_mid                 ; AAC4
    lda  #$00                       ; AAC6
    sta  zp_num_hi                  ; AAC8
    jsr  DrawNumber                    ; AACA
    lda  #$21                       ; AACD
    sta  $0F                        ; AACF
    lda  #$99                       ; AAD1
    sta  $0E                        ; AAD3
    lda  $6F33                      ; AAD5
    sta  zp_num_lo                  ; AAD8
    lda  $6F34                      ; AADA
    sta  zp_num_mid                 ; AADD
    lda  #$00                       ; AADF
    sta  zp_num_hi                  ; AAE1
    jsr  DrawNumber                    ; AAE3
    lda  #$21                       ; AAE6
    sta  $0F                        ; AAE8
    lda  #$F9                       ; AAEA
    sta  $0E                        ; AAEC
    lda  $6F35                      ; AAEE
    sta  zp_num_lo                  ; AAF1
    lda  $6F36                      ; AAF3
    sta  zp_num_mid                 ; AAF6
    lda  #$00                       ; AAF8
    sta  zp_num_hi                  ; AAFA
    jsr  DrawNumber                    ; AAFC
    lda  #$22                       ; AAFF
    sta  $0F                        ; AB01
    lda  #$59                       ; AB03
    sta  $0E                        ; AB05
    lda  $6F37                      ; AB07
    sta  zp_num_lo                  ; AB0A
    lda  $6F3A                      ; AB0C
    sta  zp_num_mid                 ; AB0F
    lda  #$00                       ; AB11
    sta  zp_num_hi                  ; AB13
    jsr  DrawNumber                    ; AB15
    lda  #$06                       ; AB18
    sta  zp_num_width               ; AB1A
    lda  #$22                       ; AB1C
    sta  $0F                        ; AB1E
    lda  #$88                       ; AB20
    sta  $0E                        ; AB22
    pla                             ; AB24
    pha                             ; AB25
    tax                             ; AB26
    lda  exp_lo,x                   ; AB27
    sta  zp_num_lo                  ; AB2A
    lda  exp_mid,x                  ; AB2C
    sta  zp_num_mid                 ; AB2F
    lda  exp_hi,x                   ; AB31
    sta  zp_num_hi                  ; AB34
    jsr  DrawNumber                    ; AB36
    lda  #$22                       ; AB39
    sta  $0F                        ; AB3B
    lda  #$8E                       ; AB3D
    sta  $0E                        ; AB3F
    lda  $6F3F                      ; AB41
    sta  zp_num_lo                  ; AB44
    lda  $6F40                      ; AB46
    sta  zp_num_mid                 ; AB49
    lda  $6F41                      ; AB4B
    sta  zp_num_hi                  ; AB4E
    jsr  DrawNumberTile                    ; AB50
    pla                             ; AB53
    rts                             ; AB54

StatusExp:
    ldx  $6F1F                      ; AB55
    lda  party_ids,x                ; AB58
    tax                             ; AB5B
    lda  exp_lo,x                   ; AB5C
    sta  $6C                        ; AB5F
    lda  exp_mid,x                  ; AB61
    sta  $6D                        ; AB64
    lda  exp_hi,x                   ; AB66
    sta  $6E                        ; AB69
    lda  $6F3F                      ; AB6B
    sta  $6F                        ; AB6E
    lda  $6F40                      ; AB70
    sta  $70                        ; AB73
    lda  $6F41                      ; AB75
    sta  $71                        ; AB78
    lda  #$22                       ; AB7A
    sta  $6A                        ; AB7C
    lda  #$A2                       ; AB7E
    sta  $6B                        ; AB80
    lda  #$00                       ; AB82
    jsr  DrawGauge                    ; AB84
    rts                             ; AB87

DrawGauge:
    asl  a                          ; AB88
    asl  a                          ; AB89
    tay                             ; AB8A
    lda  $07                        ; AB8B
    pha                             ; AB8D
    lda  $08                        ; AB8E
    pha                             ; AB90
    lda  $09                        ; AB91
    pha                             ; AB93
    lda  $0A                        ; AB94
    pha                             ; AB96
    lda  GaugeStyles,y                    ; AB97
    sta  $07                        ; AB9A
    iny                             ; AB9C
    lda  GaugeStyles,y                    ; AB9D
    sta  $08                        ; ABA0
    iny                             ; ABA2
    lda  GaugeStyles,y                    ; ABA3
    sta  $09                        ; ABA6
    iny                             ; ABA8
    lda  GaugeStyles,y                    ; ABA9
    sta  $0A                        ; ABAC
    ldx  #$01                       ; ABAE
    lda  $0A                        ; ABB0
    lsr  a                          ; ABB2
    lsr  a                          ; ABB3
    lsr  a                          ; ABB4
    clc                             ; ABB5
    adc  #$02                       ; ABB6
    sta  vram_queue,x               ; ABB8
    inx                             ; ABBB
    lda  $6A                        ; ABBC
    sta  vram_queue,x               ; ABBE
    inx                             ; ABC1
    lda  $6B                        ; ABC2
    sta  vram_queue,x               ; ABC4
    inx                             ; ABC7
    lda  $07                        ; ABC8
    sta  vram_queue,x               ; ABCA
    inx                             ; ABCD
    lda  $0A                        ; ABCE
    lsr  a                          ; ABD0
    lsr  a                          ; ABD1
    lsr  a                          ; ABD2
    tay                             ; ABD3
    lda  $08                        ; ABD4
@loop:
    sta  vram_queue,x               ; ABD6
    inx                             ; ABD9
    dey                             ; ABDA
    bne  @loop                      ; ABDB
    lda  $09                        ; ABDD
    sta  vram_queue,x               ; ABDF
    lda  $6C                        ; ABE2
    sta  stub_0400                  ; ABE4
    lda  $6D                        ; ABE7
    sta  $0401                      ; ABE9
    lda  $6E                        ; ABEC
    sta  $0402                      ; ABEE
    lda  $0A                        ; ABF1
    sta  $0403                      ; ABF3
    jsr  Mul24_8                    ; ABF6
    lda  $6F                        ; ABF9
    sta  $0404                      ; ABFB
    lda  $70                        ; ABFE
    sta  $0405                      ; AC00
    lda  $71                        ; AC03
    sta  $0406                      ; AC05
    jsr  Div32_24                    ; AC08
    ldx  #$05                       ; AC0B
    lda  stub_0400                  ; AC0D
    cmp  $0A                        ; AC10
    bcc  @skip                      ; AC12
    lda  $0A                        ; AC14
@skip:
    cmp  #$08                       ; AC16
    bcc  @skip2                     ; AC18
    beq  @skip2                     ; AC1A
    sbc  #$08                       ; AC1C
    pha                             ; AC1E
    lda  $08                        ; AC1F
    clc                             ; AC21
    adc  #$08                       ; AC22
    sta  vram_queue,x               ; AC24
    inx                             ; AC27
    pla                             ; AC28
    bne  @skip                      ; AC29
@skip2:
    clc                             ; AC2B
    adc  $08                        ; AC2C
    sta  vram_queue,x               ; AC2E
    lda  #$01                       ; AC31
    sta  vram_queue                 ; AC33
    lda  #$FF                       ; AC36
    sta  zp_vram_queue_on           ; AC38
    jsr  WaitNMI                    ; AC3A
    pla                             ; AC3D
    sta  $0A                        ; AC3E
    pla                             ; AC40
    sta  $09                        ; AC41
    pla                             ; AC43
    sta  $08                        ; AC44
    pla                             ; AC46
    sta  $07                        ; AC47
    rts                             ; AC49

; 6 gauge bars x 4, by DrawGauge's A: left end tile, fill base tile (base + n = n of 8 pixels filled), right end tile, length in pixels (/8 = cells); value/max come from $6C-6E / $6F-71
GaugeStyles:
    .byte $3E,$43,$3F,$D0                                       ; AC4A gauge 0
    .byte $3A,$2B,$3B,$40                                       ; AC4E gauge 1
    .byte $3E,$43,$3F,$40                                       ; AC52 gauge 2
    .byte $22,$13,$23,$40                                       ; AC56 gauge 3
    .byte $28,$1A,$29,$40                                       ; AC5A gauge 4
    .byte $18,$0A,$19,$40                                       ; AC5E gauge 5
StatusStats:
    tax                             ; AC62
    lda  #$05                       ; AC63
    sta  $0141                      ; AC65
    lda  zp_cur_bank                ; AC68
    sta  $0149                      ; AC6A
    lda  #$80                       ; AC6D
    sta  $03                        ; AC6F
    lda  #$06                       ; AC71
    sta  $02                        ; AC73
    ldy  #$00                       ; AC75
    jsr  FarRead_Text               ; AC77
    pha                             ; AC7A
    iny                             ; AC7B
    jsr  FarRead_Text               ; AC7C
    sta  $03                        ; AC7F
    pla                             ; AC81
    sta  $02                        ; AC82
    txa                             ; AC84
    sta  stub_0400                  ; AC85
    lda  #$0E                       ; AC88
    sta  $0402                      ; AC8A
    lda  #$00                       ; AC8D
    sta  $0401                      ; AC8F
    sta  $0403                      ; AC92
    jsr  Mul16                      ; AC95
    lda  $02                        ; AC98
    clc                             ; AC9A
    adc  stub_0400                  ; AC9B
    sta  $02                        ; AC9E
    lda  $03                        ; ACA0
    adc  $0401                      ; ACA2
    sta  $03                        ; ACA5
    lda  char_level,x               ; ACA7
    sta  zp_num_hi                  ; ACAA
    ldy  #$02                       ; ACAC
    jsr  FarRead_Text               ; ACAE
    sta  zp_num_lo                  ; ACB1
    iny                             ; ACB3
    jsr  FarRead_Text               ; ACB4
    sta  zp_num_mid                 ; ACB7
    jsr  CalcStat                   ; ACB9
    lda  zp_num_lo                  ; ACBC
    sta  $6F2F                      ; ACBE
    lda  zp_num_mid                 ; ACC1
    sta  $6F30                      ; ACC3
    iny                             ; ACC6
    jsr  FarRead_Text               ; ACC7
    sta  zp_num_lo                  ; ACCA
    iny                             ; ACCC
    jsr  FarRead_Text               ; ACCD
    sta  zp_num_mid                 ; ACD0
    jsr  CalcStat                   ; ACD2
    lda  zp_num_lo                  ; ACD5
    sta  $6F31                      ; ACD7
    lda  zp_num_mid                 ; ACDA
    sta  $6F32                      ; ACDC
    iny                             ; ACDF
    jsr  FarRead_Text               ; ACE0
    sta  zp_num_lo                  ; ACE3
    iny                             ; ACE5
    jsr  FarRead_Text               ; ACE6
    sta  zp_num_mid                 ; ACE9
    jsr  CalcStat                   ; ACEB
    lda  zp_num_lo                  ; ACEE
    sta  $6F33                      ; ACF0
    lda  zp_num_mid                 ; ACF3
    sta  $6F34                      ; ACF5
    iny                             ; ACF8
    jsr  FarRead_Text               ; ACF9
    sta  zp_num_lo                  ; ACFC
    iny                             ; ACFE
    jsr  FarRead_Text               ; ACFF
    sta  zp_num_mid                 ; AD02
    jsr  CalcStat                   ; AD04
    lda  zp_num_lo                  ; AD07
    sta  $6F35                      ; AD09
    lda  zp_num_mid                 ; AD0C
    sta  $6F36                      ; AD0E
    iny                             ; AD11
    jsr  FarRead_Text               ; AD12
    sta  zp_num_lo                  ; AD15
    iny                             ; AD17
    jsr  FarRead_Text               ; AD18
    sta  zp_num_mid                 ; AD1B
    jsr  CalcStat                   ; AD1D
    lda  zp_num_lo                  ; AD20
    sta  $6F37                      ; AD22
    lda  zp_num_mid                 ; AD25
    sta  $6F3A                      ; AD27
    iny                             ; AD2A
    jsr  FarRead_Text               ; AD2B
    sta  $6F3D                      ; AD2E
    iny                             ; AD31
    jsr  FarRead_Text               ; AD32
    sta  $6F3E                      ; AD35
    lda  helmet,x                   ; AD38
    beq  @skip                      ; AD3B
    sta  sel_id                     ; AD3D
    lda  #$00                       ; AD40
    sta  sel_slot                   ; AD42
    jsr  LoadEquip                  ; AD45
    jsr  AddEquipStats                    ; AD48
@skip:
    lda  armor,x                    ; AD4B
    beq  @skip2                     ; AD4E
    sta  sel_id                     ; AD50
    lda  #$01                       ; AD53
    sta  sel_slot                   ; AD55
    jsr  LoadEquip                  ; AD58
    jsr  AddEquipStats                    ; AD5B
@skip2:
    lda  arm,x                      ; AD5E
    beq  @skip3                     ; AD61
    sta  sel_id                     ; AD63
    lda  #$02                       ; AD66
    sta  sel_slot                   ; AD68
    jsr  LoadEquip                  ; AD6B
    jsr  AddEquipStats                    ; AD6E
@skip3:
    lda  accessory,x                ; AD71
    beq  @skip4                     ; AD74
    sta  sel_id                     ; AD76
    lda  #$03                       ; AD79
    sta  sel_slot                   ; AD7B
    jsr  LoadEquip                  ; AD7E
    jsr  AddEquipStats                    ; AD81
@skip4:
    txa                             ; AD84
    jsr  LoadExpNeed                ; AD85
    txa                             ; AD88
    jsr  AddBonusStats                    ; AD89
    rts                             ; AD8C

LoadExpNeed:
    tax                             ; AD8D
    lda  #$05                       ; AD8E
    sta  $0141                      ; AD90
    lda  zp_cur_bank                ; AD93
    sta  $0149                      ; AD95
    lda  #>(Bank05Tables+8)         ; AD98
    sta  $03                        ; AD9A
    lda  #<(Bank05Tables+8)         ; AD9C
    sta  $02                        ; AD9E
    ldy  #$00                       ; ADA0
    jsr  FarRead_Text               ; ADA2
    pha                             ; ADA5
    iny                             ; ADA6
    jsr  FarRead_Text               ; ADA7
    sta  $03                        ; ADAA
    pla                             ; ADAC
    sta  $02                        ; ADAD
    lda  #$00                       ; ADAF
    sta  $8D                        ; ADB1
    lda  char_level,x               ; ADB3
    asl  a                          ; ADB6
    rol  $8D                        ; ADB7
    asl  a                          ; ADB9
    rol  $8D                        ; ADBA
    clc                             ; ADBC
    adc  $02                        ; ADBD
    sta  $02                        ; ADBF
    lda  $03                        ; ADC1
    adc  $8D                        ; ADC3
    sta  $03                        ; ADC5
    ldy  #$00                       ; ADC7
    jsr  FarRead_Text               ; ADC9
    sta  $6F41                      ; ADCC
    iny                             ; ADCF
    iny                             ; ADD0
    jsr  FarRead_Text               ; ADD1
    sta  $6F3F                      ; ADD4
    iny                             ; ADD7
    jsr  FarRead_Text               ; ADD8
    sta  $6F40                      ; ADDB
    rts                             ; ADDE

AddEquipStats:
    lda  $6F2F                      ; ADDF
    clc                             ; ADE2
    adc  $6F26                      ; ADE3
    sta  $6F2F                      ; ADE6
    lda  $6F30                      ; ADE9
    adc  #$00                       ; ADEC
    sta  $6F30                      ; ADEE
    lda  $6F31                      ; ADF1
    clc                             ; ADF4
    adc  $6F27                      ; ADF5
    sta  $6F31                      ; ADF8
    lda  $6F32                      ; ADFB
    adc  #$00                       ; ADFE
    sta  $6F32                      ; AE00
    lda  $6F33                      ; AE03
    clc                             ; AE06
    adc  $6F28                      ; AE07
    sta  $6F33                      ; AE0A
    lda  $6F34                      ; AE0D
    adc  #$00                       ; AE10
    sta  $6F34                      ; AE12
    lda  $6F35                      ; AE15
    clc                             ; AE18
    adc  $6F29                      ; AE19
    sta  $6F35                      ; AE1C
    lda  $6F36                      ; AE1F
    adc  #$00                       ; AE22
    sta  $6F36                      ; AE24
    lda  $6F37                      ; AE27
    clc                             ; AE2A
    adc  $6F2A                      ; AE2B
    sta  $6F37                      ; AE2E
    lda  $6F3A                      ; AE31
    adc  #$00                       ; AE34
    sta  $6F3A                      ; AE36
    rts                             ; AE39

; base*level/50+5
CalcStat:
    lda  zp_num_lo                  ; AE3A
    sta  stub_0400                  ; AE3C
    lda  zp_num_mid                 ; AE3F
    sta  $0401                      ; AE41
    lda  zp_num_hi                  ; AE44
    sta  $0402                      ; AE46
    lda  #$00                       ; AE49
    sta  $0403                      ; AE4B
    jsr  Mul16                      ; AE4E
    lda  #$32                       ; AE51
    sta  $0404                      ; AE53
    lda  #$00                       ; AE56
    sta  $0405                      ; AE58
    jsr  Div32_16                   ; AE5B
    lda  stub_0400                  ; AE5E
    sta  zp_num_lo                  ; AE61
    lda  $0401                      ; AE63
    sta  zp_num_mid                 ; AE66
    lda  zp_num_hi                  ; AE68
    cmp  #$64                       ; AE6A
    bcc  @skip                      ; AE6C
    lda  zp_num_lo                  ; AE6E
    clc                             ; AE70
    adc  #$01                       ; AE71
    sta  zp_num_lo                  ; AE73
    lda  zp_num_mid                 ; AE75
    adc  #$00                       ; AE77
    sta  zp_num_mid                 ; AE79
@skip:
    lda  zp_num_lo                  ; AE7B
    clc                             ; AE7D
    adc  #$05                       ; AE7E
    sta  zp_num_lo                  ; AE80
    lda  zp_num_mid                 ; AE82
    adc  #$00                       ; AE84
    sta  zp_num_mid                 ; AE86
    rts                             ; AE88

AddBonusStats:
    tax                             ; AE89
    lda  bonus_attack,x             ; AE8A
    beq  @skip                      ; AE8D
    clc                             ; AE8F
    adc  $6F2F                      ; AE90
    sta  $6F2F                      ; AE93
    lda  $6F30                      ; AE96
    adc  #$00                       ; AE99
    sta  $6F30                      ; AE9B
@skip:
    lda  bonus_defense,x            ; AE9E
    beq  @skip2                     ; AEA1
    clc                             ; AEA3
    adc  $6F31                      ; AEA4
    sta  $6F31                      ; AEA7
    lda  $6F32                      ; AEAA
    adc  #$00                       ; AEAD
    sta  $6F32                      ; AEAF
@skip2:
    lda  bonus_magic_attack,x       ; AEB2
    beq  @skip3                     ; AEB5
    clc                             ; AEB7
    adc  $6F33                      ; AEB8
    sta  $6F33                      ; AEBB
    lda  $6F34                      ; AEBE
    adc  #$00                       ; AEC1
    sta  $6F34                      ; AEC3
@skip3:
    lda  bonus_magic_defense,x      ; AEC6
    beq  @skip4                     ; AEC9
    clc                             ; AECB
    adc  $6F35                      ; AECC
    sta  $6F35                      ; AECF
    lda  $6F36                      ; AED2
    adc  #$00                       ; AED5
    sta  $6F36                      ; AED7
@skip4:
    lda  bonus_speed,x              ; AEDA
    beq  @done                      ; AEDD
    clc                             ; AEDF
    adc  $6F37                      ; AEE0
    sta  $6F37                      ; AEE3
    lda  $6F3A                      ; AEE6
    adc  #$00                       ; AEE9
    sta  $6F3A                      ; AEEB
@done:
    rts                             ; AEEE

StatusWeapon:
    ldx  $6F1F                      ; AEEF
    lda  party_ids,x                ; AEF2
    tax                             ; AEF5
    lda  weapon,x                   ; AEF6
    bne  @skip                      ; AEF9
    rts                             ; AEFB

@skip:
    sta  sel_id                     ; AEFC
    jsr  LoadWeapon                 ; AEFF
    lda  #$07                       ; AF02
    sta  $0A                        ; AF04
    lda  #$00                       ; AF06
    sta  $09                        ; AF08
    lda  #$23                       ; AF0A
    sta  $0F                        ; AF0C
    lda  #$03                       ; AF0E
    sta  $0E                        ; AF10
    lda  #$05                       ; AF12
    sta  $6A                        ; AF14
    lda  sel_id                     ; AF16
    sta  $69                        ; AF19
    jsr  WaitNMI                    ; AF1B
    jsr  MenuStringB                ; AF1E
    jsr  WaitNMI                    ; AF21
    lda  #$01                       ; AF24
    sta  $0617                      ; AF26
    lda  #$F6                       ; AF29
    sta  zp_fill_tile               ; AF2B
    lda  #$25                       ; AF2D
    sta  $0611                      ; AF2F
    lda  #$26                       ; AF32
    sta  $0612                      ; AF34
    lda  #$02                       ; AF37
    sta  zp_num_width               ; AF39
    lda  #$23                       ; AF3B
    sta  $0F                        ; AF3D
    lda  #$2B                       ; AF3F
    sta  $0E                        ; AF41
    lda  $6F29                      ; AF43
    sta  zp_num_lo                  ; AF46
    lda  #$00                       ; AF48
    sta  zp_num_mid                 ; AF4A
    sta  zp_num_hi                  ; AF4C
    jsr  QueueNumberTiles2                    ; AF4E
    lda  $6F2A                      ; AF51
    sta  $6C                        ; AF54
    lda  $6F2B                      ; AF56
    sta  $6D                        ; AF59
    lda  #$00                       ; AF5B
    sta  $6E                        ; AF5D
    lda  $6F2C                      ; AF5F
    sta  $6F                        ; AF62
    lda  $6F2D                      ; AF64
    sta  $70                        ; AF67
    lda  #$00                       ; AF69
    sta  $71                        ; AF6B
    lda  #$23                       ; AF6D
    sta  $6A                        ; AF6F
    lda  #$2F                       ; AF71
    sta  $6B                        ; AF73
    lda  #$02                       ; AF75
    jsr  DrawGauge                    ; AF77
    lda  #$03                       ; AF7A
    sta  zp_num_width               ; AF7C
    lda  #$23                       ; AF7E
    sta  $0F                        ; AF80
    lda  #$39                       ; AF82
    sta  $0E                        ; AF84
    lda  $6F25                      ; AF86
    sta  zp_num_lo                  ; AF89
    lda  #$00                       ; AF8B
    sta  zp_num_mid                 ; AF8D
    sta  zp_num_hi                  ; AF8F
    jsr  QueueNumber                    ; AF91
    lda  $6F2A                      ; AF94
    sec                             ; AF97
    sbc  $6F2C                      ; AF98
    lda  $6F2B                      ; AF9B
    sbc  $6F2D                      ; AF9E
    bcc  @done                      ; AFA1
    lda  #$23                       ; AFA3
    sta  $0F                        ; AFA5
    lda  #$12                       ; AFA7
    sta  $0E                        ; AFA9
    lda  #$40                       ; AFAB
    jsr  QueueTiles3                ; AFAD
@done:
    rts                             ; AFB0

StatusMateria:
    ldx  $6F1F                      ; AFB1
    lda  party_ids,x                ; AFB4
    tax                             ; AFB7
    lda  materia,x                  ; AFB8
    bne  @skip                      ; AFBB
    rts                             ; AFBD

@skip:
    sta  sel_id                     ; AFBE
    jsr  LoadMateria                ; AFC1
    lda  #$08                       ; AFC4
    sta  $0A                        ; AFC6
    lda  #$00                       ; AFC8
    sta  $09                        ; AFCA
    lda  #$23                       ; AFCC
    sta  $0F                        ; AFCE
    lda  #$43                       ; AFD0
    sta  $0E                        ; AFD2
    lda  #$06                       ; AFD4
    sta  $6A                        ; AFD6
    lda  sel_id                     ; AFD8
    sta  $69                        ; AFDB
    jsr  WaitNMI                    ; AFDD
    jsr  MenuStringB                ; AFE0
    jsr  WaitNMI                    ; AFE3
    lda  #$01                       ; AFE6
    sta  $0617                      ; AFE8
    lda  #$F6                       ; AFEB
    sta  zp_fill_tile               ; AFED
    lda  #$25                       ; AFEF
    sta  $0611                      ; AFF1
    lda  #$26                       ; AFF4
    sta  $0612                      ; AFF6
    lda  #$02                       ; AFF9
    sta  zp_num_width               ; AFFB
    lda  #$23                       ; AFFD
    sta  $0F                        ; AFFF
    lda  #$6B                       ; B001
    sta  $0E                        ; B003
    lda  $6F25                      ; B005
    sta  zp_num_lo                  ; B008
    lda  #$00                       ; B00A
    sta  zp_num_mid                 ; B00C
    sta  zp_num_hi                  ; B00E
    jsr  QueueNumberTiles2                    ; B010
    lda  $6F26                      ; B013
    sta  $6C                        ; B016
    lda  $6F27                      ; B018
    sta  $6D                        ; B01B
    lda  #$00                       ; B01D
    sta  $6E                        ; B01F
    lda  $6F28                      ; B021
    sta  $6F                        ; B024
    lda  $6F29                      ; B026
    sta  $70                        ; B029
    lda  #$00                       ; B02B
    sta  $71                        ; B02D
    lda  #$23                       ; B02F
    sta  $6A                        ; B031
    lda  #$6F                       ; B033
    sta  $6B                        ; B035
    lda  #$02                       ; B037
    jsr  DrawGauge                    ; B039
    lda  $6F26                      ; B03C
    sec                             ; B03F
    sbc  $6F28                      ; B040
    lda  $6F27                      ; B043
    sbc  $6F29                      ; B046
    bcc  @done                      ; B049
    lda  #$23                       ; B04B
    sta  $0F                        ; B04D
    lda  #$52                       ; B04F
    sta  $0E                        ; B051
    lda  #$40                       ; B053
    jsr  QueueTiles3                ; B055
@done:
    rts                             ; B058

MemberHpFull:
    tax                             ; B059
    lda  party_ids,x                ; B05A
    tax                             ; B05D
    lda  char_hp_lo,x               ; B05E
    sec                             ; B061
    sbc  char_maxhp_lo,x            ; B062
    lda  char_hp_hi,x               ; B065
    sbc  char_maxhp_hi,x            ; B068
    rts                             ; B06B

MemberHp:
    tax                             ; B06C
    lda  party_ids,x                ; B06D
    tax                             ; B070
    lda  char_hp_lo,x               ; B071
    ora  char_hp_hi,x               ; B074
    rts                             ; B077

; DEC the count of item sel_id (items-1 + id)
ConsumeItem:
    ldx  sel_id                     ; B078
    dec  char_maxhp_hi+6,x          ; B07B
    rts                             ; B07E

HealParty:
    tax                             ; B07F
    lda  party_ids,x                ; B080
    tax                             ; B083
    lda  char_hp_lo,x               ; B084
    clc                             ; B087
    adc  battle_damage              ; B088
    sta  char_hp_lo,x               ; B08B
    lda  char_hp_hi,x               ; B08E
    adc  $060D                      ; B091
    sta  char_hp_hi,x               ; B094
    bcs  @skip                      ; B097
    lda  char_maxhp_lo,x            ; B099
    sec                             ; B09C
    sbc  char_hp_lo,x               ; B09D
    lda  char_maxhp_hi,x            ; B0A0
    sbc  char_hp_hi,x               ; B0A3
    bcs  @done                      ; B0A6
@skip:
    lda  char_maxhp_lo,x            ; B0A8
    sta  char_hp_lo,x               ; B0AB
    lda  char_maxhp_hi,x            ; B0AE
    sta  char_hp_hi,x               ; B0B1
@done:
    rts                             ; B0B4

DrawMemberHp:
    lda  #$01                       ; B0B5
    sta  $0617                      ; B0B7
    lda  #$F6                       ; B0BA
    sta  zp_fill_tile               ; B0BC
    lda  #$3D                       ; B0BE
    sta  $0611                      ; B0C0
    lda  #$04                       ; B0C3
    sta  zp_num_width               ; B0C5
    lda  #$21                       ; B0C7
    sta  $0F                        ; B0C9
    lda  #$A7                       ; B0CB
    sta  $0E                        ; B0CD
    ldx  $6F1F                      ; B0CF
    lda  party_ids,x                ; B0D2
    tax                             ; B0D5
    lda  char_hp_lo,x               ; B0D6
    sta  zp_num_lo                  ; B0D9
    lda  char_hp_hi,x               ; B0DB
    sta  zp_num_mid                 ; B0DE
    lda  #$00                       ; B0E0
    sta  zp_num_hi                  ; B0E2
    jsr  QueueNumber                    ; B0E4
    lda  #$21                       ; B0E7
    sta  $0F                        ; B0E9
    lda  #$AB                       ; B0EB
    sta  $0E                        ; B0ED
    ldx  $6F1F                      ; B0EF
    lda  party_ids,x                ; B0F2
    tax                             ; B0F5
    lda  char_maxhp_lo,x            ; B0F6
    sta  zp_num_lo                  ; B0F9
    lda  char_maxhp_hi,x            ; B0FB
    sta  zp_num_mid                 ; B0FE
    lda  #$00                       ; B100
    sta  zp_num_hi                  ; B102
    jsr  QueueNumberTile                    ; B104
    lda  #$20                       ; B107
    sta  $0F                        ; B109
    lda  #$D9                       ; B10B
    sta  $0E                        ; B10D
    lda  $6F2F                      ; B10F
    sta  zp_num_lo                  ; B112
    lda  $6F30                      ; B114
    sta  zp_num_mid                 ; B117
    lda  #$00                       ; B119
    sta  zp_num_hi                  ; B11B
    jsr  QueueNumber                    ; B11D
    lda  #$21                       ; B120
    sta  $0F                        ; B122
    lda  #$39                       ; B124
    sta  $0E                        ; B126
    lda  $6F31                      ; B128
    sta  zp_num_lo                  ; B12B
    lda  $6F32                      ; B12D
    sta  zp_num_mid                 ; B130
    lda  #$00                       ; B132
    sta  zp_num_hi                  ; B134
    jsr  QueueNumber                    ; B136
    lda  #$21                       ; B139
    sta  $0F                        ; B13B
    lda  #$99                       ; B13D
    sta  $0E                        ; B13F
    lda  $6F33                      ; B141
    sta  zp_num_lo                  ; B144
    lda  $6F34                      ; B146
    sta  zp_num_mid                 ; B149
    lda  #$00                       ; B14B
    sta  zp_num_hi                  ; B14D
    jsr  QueueNumber                    ; B14F
    lda  #$21                       ; B152
    sta  $0F                        ; B154
    lda  #$F9                       ; B156
    sta  $0E                        ; B158
    lda  $6F35                      ; B15A
    sta  zp_num_lo                  ; B15D
    lda  $6F36                      ; B15F
    sta  zp_num_mid                 ; B162
    lda  #$00                       ; B164
    sta  zp_num_hi                  ; B166
    jsr  QueueNumber                    ; B168
    lda  #$22                       ; B16B
    sta  $0F                        ; B16D
    lda  #$59                       ; B16F
    sta  $0E                        ; B171
    lda  $6F37                      ; B173
    sta  zp_num_lo                  ; B176
    lda  $6F3A                      ; B178
    sta  zp_num_mid                 ; B17B
    lda  #$00                       ; B17D
    sta  zp_num_hi                  ; B17F
    jsr  QueueNumber                    ; B181
    rts                             ; B184

MemberPortraitPalette:
    ldx  $6F1F                      ; B185
    lda  party_ids,x                ; B188
    clc                             ; B18B
    adc  #$01                       ; B18C
    jsr  PortraitPtr                    ; B18E
    ldx  #$10                       ; B191
    ldy  #$00                       ; B193
@loop:
    jsr  $0130                      ; B195
    sta  palette_buf,x              ; B198
    inx                             ; B19B
    iny                             ; B19C
    cpy  #$0C                       ; B19D
    bcc  @loop                      ; B19F
    ldx  #$01                       ; B1A1
    lda  #$0C                       ; B1A3
    sta  vram_queue,x               ; B1A5
    inx                             ; B1A8
    lda  #$3F                       ; B1A9
    sta  vram_queue,x               ; B1AB
    inx                             ; B1AE
    lda  #$10                       ; B1AF
    sta  vram_queue,x               ; B1B1
    inx                             ; B1B4
    ldy  #$00                       ; B1B5
@loop2:
    jsr  $0130                      ; B1B7
    sta  vram_queue,x               ; B1BA
    inx                             ; B1BD
    iny                             ; B1BE
    cpy  #$0C                       ; B1BF
    bne  @loop2                     ; B1C1
    lda  #$01                       ; B1C3
    sta  vram_queue                 ; B1C5
    lda  #$FF                       ; B1C8
    sta  zp_vram_queue_on           ; B1CA
    jsr  WaitNMI                    ; B1CC
    rts                             ; B1CF

NoOpB1D0:
    rts                             ; B1D0

ItemMenu:
    jsr  DrawItemScreen                    ; B1D1
    lda  #$00                       ; B1D4
    sta  $6F42                      ; B1D6
    lda  $060E                      ; B1D9
    beq  @skip                      ; B1DC
    jsr  ScreenOn                   ; B1DE
    jsr  WaitNMI                    ; B1E1
    jmp  ItemMenuTable_00                      ; B1E4

@skip:
    jsr  ItemModeCursor                    ; B1E7
    jsr  ScreenOn                   ; B1EA
    jsr  WaitNMI                    ; B1ED
ItemMenu_Loop:
    lda  #$00                       ; B1F0
    sta  $DB                        ; B1F2
    sta  $DC                        ; B1F4
ItemMenu_Loop2:
    jsr  BlinkSpritesF0                    ; B1F6
    jsr  WaitNMI                    ; B1F9
    ldx  #$08                       ; B1FC
    lda  zp_joy_new                 ; B1FE
@loop:
    lsr  a                          ; B200
    bcs  @skip                      ; B201
    dex                             ; B203
    bne  @loop                      ; B204
    beq  ItemMenu_Loop2                      ; B206
@skip:
    dex                             ; B208
    txa                             ; B209
    asl  a                          ; B20A
    tax                             ; B20B
    lda  ItemMenuTable,x                    ; B20C
    sta  $02                        ; B20F
    inx                             ; B211
    lda  ItemMenuTable,x                    ; B212
    sta  $03                        ; B215
    jmp  ($02)                      ; B217

ItemMenuTable:
    .word ItemMenuTable_00, ItemMenuTable_01, ItemMenuTable_02, ItemMenuTable_02                                ; B21A
    .word ItemMenuTable_02, ItemMenuTable_02, ItemMenuTable_06, ItemMenuTable_06                                ; B222
ItemMenuTable_01:
    clc                             ; B22A
    rts                             ; B22B

ItemMenuTable_02:
    jmp  ItemMenu_Loop2                      ; B22C

ItemMenuTable_06:
    lda  $6F42                      ; B22F
    eor  #$01                       ; B232
    sta  $6F42                      ; B234
    jsr  ItemModeCursor                    ; B237
    jmp  ItemMenu_Loop                      ; B23A

ItemMenuTable_00:
    jsr  BuildItemList                    ; B23D
    lda  #$00                       ; B240
    sta  $0613                      ; B242
    jsr  DrawItemList                    ; B245
    lda  #$00                       ; B248
    sta  $6F43                      ; B24A
    jsr  ItemCursor                    ; B24D
    jsr  DrawItemInfo                    ; B250
ItemMenu_Tail:
    lda  #$00                       ; B253
    sta  $DB                        ; B255
    sta  $DC                        ; B257
ItemMenu_Tail2:
    jsr  BlinkSpritesF0                    ; B259
    jsr  WaitNMI                    ; B25C
    ldx  #$08                       ; B25F
    lda  zp_joy_new                 ; B261
@loop:
    lsr  a                          ; B263
    bcs  @skip                      ; B264
    dex                             ; B266
    bne  @loop                      ; B267
    beq  ItemMenu_Tail2                      ; B269
@skip:
    dex                             ; B26B
    txa                             ; B26C
    asl  a                          ; B26D
    tax                             ; B26E
    lda  ItemMenuTable2,x                    ; B26F
    sta  $02                        ; B272
    inx                             ; B274
    lda  ItemMenuTable2,x                    ; B275
    sta  $03                        ; B278
    jmp  ($02)                      ; B27A

ItemMenuTable2:
    .word ItemMenuTable2_00, ItemMenuTable2_01, ItemMenuTable2_02, ItemMenuTable2_02                                ; B27D
    .word ItemMenuTable2_04, ItemMenuTable2_05, ItemMenuTable2_06, ItemMenuTable2_07                                ; B285
ItemMenuTable2_01:
    lda  $060E                      ; B28D
    bne  @skip                      ; B290
    jsr  HideCursorSprites                    ; B292
    jsr  ClearItemArea                    ; B295
    jsr  QueueItemDivider                    ; B298
    jsr  ClearItemInfo                    ; B29B
    jsr  ItemModeCursor                    ; B29E
    jmp  ItemMenu_Loop                      ; B2A1

@skip:
    clc                             ; B2A4
    rts                             ; B2A5

ItemMenuTable2_02:
    jmp  ItemMenu_Tail2                      ; B2A6

ItemMenuTable2_04:
    lda  $0615                      ; B2A9
    cmp  #$02                       ; B2AC
    bcc  ItemMenu_Tail2                      ; B2AE
    ldx  $6F43                      ; B2B0
    dex                             ; B2B3
    bpl  ItemMenu_Loop3                      ; B2B4
    ldx  $0615                      ; B2B6
    dex                             ; B2B9
ItemMenu_Loop3:
    stx  $6F43                      ; B2BA
    jsr  ItemCursor                    ; B2BD
    jsr  ClearItemInfo                    ; B2C0
    jsr  DrawItemInfo                    ; B2C3
    jmp  ItemMenu_Tail                      ; B2C6

ItemMenuTable2_05:
    lda  $0615                      ; B2C9
    cmp  #$02                       ; B2CC
    bcc  ItemMenu_Tail2                      ; B2CE
    ldx  $6F43                      ; B2D0
    inx                             ; B2D3
    cpx  $0615                      ; B2D4
    bcc  ItemMenu_Loop3                      ; B2D7
    ldx  #$00                       ; B2D9
    beq  ItemMenu_Loop3                      ; B2DB
ItemMenuTable2_06:
    lda  $0614                      ; B2DD
    cmp  #$02                       ; B2E0
    bcc  ItemMenu_Skip                      ; B2E2
    ldx  $0613                      ; B2E4
    dex                             ; B2E7
    bpl  ItemMenu_Loop4                      ; B2E8
    ldx  $0614                      ; B2EA
    dex                             ; B2ED
ItemMenu_Loop4:
    stx  $0613                      ; B2EE
    jsr  HideCursorSprites                    ; B2F1
    jsr  ClearItemArea                    ; B2F4
    jsr  QueueItemDivider                    ; B2F7
    jsr  ClearItemInfo                    ; B2FA
    jsr  DrawItemList                    ; B2FD
    lda  #$00                       ; B300
    sta  $6F43                      ; B302
    jsr  ItemCursor                    ; B305
    jsr  DrawItemInfo                    ; B308
    jmp  ItemMenu_Tail                      ; B30B

ItemMenuTable2_07:
    lda  $0614                      ; B30E
    cmp  #$02                       ; B311
    bcc  ItemMenu_Skip                      ; B313
    ldx  $0613                      ; B315
    inx                             ; B318
    cpx  $0614                      ; B319
    bcc  ItemMenu_Loop4                      ; B31C
    ldx  #$00                       ; B31E
    beq  ItemMenu_Loop4                      ; B320
ItemMenu_Skip:
    jmp  ItemMenu_Tail2                      ; B322

ItemMenuTable2_00:
    jsr  ItemPageBase                    ; B325
    clc                             ; B328
    adc  $6F43                      ; B329
    tax                             ; B32C
    lda  $0645,x                    ; B32D
    beq  @skip2                     ; B330
    sta  sel_id                     ; B332
    sta  $6F45                      ; B335
    bmi  @skip                      ; B338
    lda  $6F42                      ; B33A
    bne  @skip3                     ; B33D
    jmp  @skip4                     ; B33F

@skip:
    sec                             ; B342
    rts                             ; B343

@skip2:
    jmp  ItemMenu_Tail2                      ; B344

@skip3:
    lda  sel_id                     ; B347
    cmp  $6F1A                      ; B34A
    bne  @skip2                     ; B34D
    lda  #$FF                       ; B34F
    sta  $6F1A                      ; B351
    jsr  ScreenOff                  ; B354
    pla                             ; B357
    pla                             ; B358
    jmp  StopSoundJmp_Tail                      ; B359

@skip4:
    jsr  LoadItem                   ; B35C
    lda  $060E                      ; B35F
    beq  @skip5                     ; B362
    jmp  ItemMenuPage_Tail                      ; B364

@skip5:
    lda  $6F26                      ; B367
    cmp  #$03                       ; B36A
    bne  @skip6                     ; B36C
    jmp  ItemMenu_Tail2                      ; B36E

@skip6:
    cmp  #$01                       ; B371
    beq  @skip7                     ; B373
    jsr  ScreenOff                  ; B375
    lda  #$00                       ; B378
    sta  battle_actor               ; B37A
    lda  #$01                       ; B37D
    sta  $6F20                      ; B37F
    jsr  StatusOfActor                    ; B382
    jsr  ScreenOff                  ; B385
    jmp  ItemMenuPage                    ; B388

@skip7:
    jsr  ScreenOff                  ; B38B
    lda  #$00                       ; B38E
    sta  battle_actor               ; B390
    lda  #$01                       ; B393
    sta  $6F20                      ; B395
    jsr  MagicMenu                    ; B398
    jsr  ScreenOff                  ; B39B
ItemMenuPage:
    jsr  DrawItemScreen                    ; B39E
    jsr  ScreenOn                   ; B3A1
    jsr  WaitNMI                    ; B3A4
    jsr  BuildItemList                    ; B3A7
    lda  $0613                      ; B3AA
    beq  @skip                      ; B3AD
    cmp  $0614                      ; B3AF
    bcc  @skip                      ; B3B2
    dec  $0613                      ; B3B4
    jsr  DrawItemList                    ; B3B7
    lda  $0615                      ; B3BA
    sec                             ; B3BD
    sbc  #$01                       ; B3BE
    sta  $6F43                      ; B3C0
    jsr  ItemCursor                    ; B3C3
    jsr  DrawItemInfo                    ; B3C6
    jmp  ItemMenu_Tail                      ; B3C9

@skip:
    jsr  DrawItemList                    ; B3CC
    lda  $6F43                      ; B3CF
    beq  @skip2                     ; B3D2
    cmp  $0615                      ; B3D4
    bcc  @skip2                     ; B3D7
    dec  $6F43                      ; B3D9
@skip2:
    jsr  ItemCursor                    ; B3DC
    jsr  DrawItemInfo                    ; B3DF
    jmp  ItemMenu_Tail                      ; B3E2

ItemMenuPage_Tail:
    lda  $6F26                      ; B3E5
    cmp  #$04                       ; B3E8
    bcs  @skip                      ; B3EA
    sec                             ; B3EC
    rts                             ; B3ED

@skip:
    jmp  ItemMenu_Tail2                      ; B3EE

DrawItemScreen:
    jsr  HideSprites                ; B3F1
    jsr  WaitNMI                    ; B3F4
    lda  #$03                       ; B3F7
    sta  $A9                        ; B3F9
    jsr  LoadFullScreen             ; B3FB
    lda  #$03                       ; B3FE
    sta  $0618                      ; B400
    lda  #$02                       ; B403
    sta  $0619                      ; B405
    jsr  LoadFontTiles                    ; B408
    jsr  UploadHandCursorAt1000b                    ; B40B
    jsr  DrawGil                    ; B40E
    rts                             ; B411

UploadHandCursorAt1000b:
    lda  #$10                       ; B412
    sta  $0A                        ; B414
    lda  #$00                       ; B416
    sta  $09                        ; B418
    jsr  UploadHandCursorTiles                    ; B41A
    rts                             ; B41D

ItemModeCursor:
    lda  $6F42                      ; B41E
    asl  a                          ; B421
    tax                             ; B422
    lda  ItemModeCursorPos,x                    ; B423
    sta  zp_sprite_x                ; B426
    inx                             ; B428
    lda  ItemModeCursorPos,x                    ; B429
    sta  zp_battle_cursor_y         ; B42C
    ldx  #$F0                       ; B42E
    lda  #$00                       ; B430
    jsr  DrawSprite2x2              ; B432
    rts                             ; B435

; by item-screen mode $6F42 0-1: (x, y) of the hand cursor: 08 10, 58 10
ItemModeCursorPos:
    .byte $08,$10                                               ; B436 mode 0
    .byte $58,$10                                               ; B438 mode 1
BuildItemList:
    lda  $6F42                      ; B43A
    beq  @skip2                     ; B43D
    lda  key_items                  ; B43F
    sta  $07                        ; B442
    lda  key_items+1                ; B444
    sta  $08                        ; B447
    ldx  #$12                       ; B449
    ldy  #$00                       ; B44B
@loop:
    lsr  $08                        ; B44D
    ror  $07                        ; B44F
    bcc  @skip                      ; B451
    txa                             ; B453
    sta  $0645,y                    ; B454
    iny                             ; B457
@skip:
    inx                             ; B458
    cpx  #$20                       ; B459
    bne  @loop                      ; B45B
    beq  @skip4                     ; B45D
@skip2:
    ldx  #$01                       ; B45F
    ldy  #$00                       ; B461
@loop2:
    lda  char_maxhp_hi+6,x          ; B463
    beq  @skip3                     ; B466
    txa                             ; B468
    sta  $0645,y                    ; B469
    iny                             ; B46C
@skip3:
    inx                             ; B46D
    cpx  #$12                       ; B46E
    bne  @loop2                     ; B470
@skip4:
    jsr  ListFreeMateria                    ; B472
    tya                             ; B475
    bne  @skip5                     ; B476
    lda  #$00                       ; B478
    sta  $0645                      ; B47A
    lda  #$01                       ; B47D
    sta  $0616                      ; B47F
    sta  $0614                      ; B482
    rts                             ; B485

@skip5:
    sta  $0616                      ; B486
    ldx  #$01                       ; B489
    sec                             ; B48B
@loop3:
    sbc  #$06                       ; B48C
    bcc  @skip6                     ; B48E
    beq  @skip6                     ; B490
    inx                             ; B492
    bne  @loop3                     ; B493
@skip6:
    stx  $0614                      ; B495
    rts                             ; B498

DrawItemList:
    lda  #$F6                       ; B499
    sta  zp_fill_tile               ; B49B
    lda  #$02                       ; B49D
    sta  zp_num_width               ; B49F
    lda  #$01                       ; B4A1
    sta  $0617                      ; B4A3
    lda  #$03                       ; B4A6
    sta  $0A                        ; B4A8
    lda  #$00                       ; B4AA
    sta  $09                        ; B4AC
    lda  #$00                       ; B4AE
    sta  $97                        ; B4B0
@loop:
    jsr  DrawItemRow                    ; B4B2
    inc  $97                        ; B4B5
    jsr  ItemPageBase                    ; B4B7
    clc                             ; B4BA
    adc  $97                        ; B4BB
    cmp  $0616                      ; B4BD
    bcs  @skip                      ; B4C0
    lda  $97                        ; B4C2
    cmp  #$06                       ; B4C4
    bcc  @loop                      ; B4C6
@skip:
    lda  $97                        ; B4C8
    sta  $0615                      ; B4CA
    jsr  DrawItemPageNo                    ; B4CD
    rts                             ; B4D0

DrawItemRow:
    lda  $97                        ; B4D1
    asl  a                          ; B4D3
    tax                             ; B4D4
    lda  ItemRowAddrs,x                    ; B4D5
    sta  $0F                        ; B4D8
    inx                             ; B4DA
    lda  ItemRowAddrs,x                    ; B4DB
    sta  $0E                        ; B4DE
    lda  #$08                       ; B4E0
    sta  $6A                        ; B4E2
    jsr  ItemPageBase                    ; B4E4
    clc                             ; B4E7
    adc  $97                        ; B4E8
    tax                             ; B4EA
    lda  $0645,x                    ; B4EB
    bmi  @skip                      ; B4EE
    pha                             ; B4F0
    sta  $69                        ; B4F1
    jsr  MenuString                 ; B4F3
    jsr  WaitNMI                    ; B4F6
    pla                             ; B4F9
    beq  @done                      ; B4FA
    lda  $6F42                      ; B4FC
    bne  @done                      ; B4FF
    lda  $97                        ; B501
    asl  a                          ; B503
    tax                             ; B504
    lda  ItemCountAddrs,x                    ; B505
    sta  $0F                        ; B508
    inx                             ; B50A
    lda  ItemCountAddrs,x                    ; B50B
    sta  $0E                        ; B50E
    jsr  ItemPageBase                    ; B510
    clc                             ; B513
    adc  $97                        ; B514
    tax                             ; B516
    lda  $0645,x                    ; B517
    tax                             ; B51A
    lda  char_maxhp_hi+6,x          ; B51B
    sta  zp_num_lo                  ; B51E
    lda  #$00                       ; B520
    sta  zp_num_mid                 ; B522
    sta  zp_num_hi                  ; B524
    jsr  QueueNumber                    ; B526
@done:
    rts                             ; B529

@skip:
    and  #$7F                       ; B52A
    sta  $69                        ; B52C
    lda  #$06                       ; B52E
    sta  $6A                        ; B530
    jsr  MenuString                 ; B532
    jsr  WaitNMI                    ; B535
    rts                             ; B538

ItemPageBase:
    lda  $0613                      ; B539
    asl  a                          ; B53C
    clc                             ; B53D
    adc  $0613                      ; B53E
    asl  a                          ; B541
    rts                             ; B542

; by item row $97 0-5: nametable address (hi, lo) of the item name: 20E6, 2126 ... 2226 (two rows apart)
ItemRowAddrs:
    .byte $20,$E6                                               ; B543 row 0
    .byte $21,$26                                               ; B545 row 1
    .byte $21,$66                                               ; B547 row 2
    .byte $21,$A6                                               ; B549 row 3
    .byte $21,$E6                                               ; B54B row 4
    .byte $22,$26                                               ; B54D row 5
; by item row $97 0-5: nametable address (hi, lo) of the count, in mode 0: 2116, 2156 ... 2256
ItemCountAddrs:
    .byte $21,$16                                               ; B54F row 0
    .byte $21,$56                                               ; B551 row 1
    .byte $21,$96                                               ; B553 row 2
    .byte $21,$D6                                               ; B555 row 3
    .byte $22,$16                                               ; B557 row 4
    .byte $22,$56                                               ; B559 row 5
DrawItemPageNo:
    lda  #$F6                       ; B55B
    sta  zp_fill_tile               ; B55D
    lda  #$02                       ; B55F
    sta  zp_num_width               ; B561
    lda  #$01                       ; B563
    sta  $0617                      ; B565
    lda  #$22                       ; B568
    sta  $0F                        ; B56A
    lda  #$9B                       ; B56C
    sta  $0E                        ; B56E
    lda  $0613                      ; B570
    clc                             ; B573
    adc  #$01                       ; B574
    sta  zp_num_lo                  ; B576
    lda  #$00                       ; B578
    sta  zp_num_mid                 ; B57A
    sta  zp_num_hi                  ; B57C
    jsr  QueueNumber                    ; B57E
    rts                             ; B581

ItemCursor:
    lda  $6F43                      ; B582
    asl  a                          ; B585
    tax                             ; B586
    lda  ItemCursorPos,x                    ; B587
    sta  zp_sprite_x                ; B58A
    inx                             ; B58C
    lda  ItemCursorPos,x                    ; B58D
    sta  zp_battle_cursor_y         ; B590
    ldx  #$F0                       ; B592
    lda  #$00                       ; B594
    jsr  DrawSprite2x2              ; B596
    rts                             ; B599

; by item row $6F43 0-5: (x, y) of the hand cursor: x 20, y 38-88
ItemCursorPos:
    .byte $20,$38                                               ; B59A row 0
    .byte $20,$48                                               ; B59C row 1
    .byte $20,$58                                               ; B59E row 2
    .byte $20,$68                                               ; B5A0 row 3
    .byte $20,$78                                               ; B5A2 row 4
    .byte $20,$88                                               ; B5A4 row 5
DrawItemInfo:
    lda  #$09                       ; B5A6
    sta  $6A                        ; B5A8
    jsr  ItemPageBase                    ; B5AA
    clc                             ; B5AD
    adc  $6F43                      ; B5AE
    tax                             ; B5B1
    lda  $0645,x                    ; B5B2
    bmi  @skip                      ; B5B5
    sta  $69                        ; B5B7
    jsr  ItemDescription                    ; B5B9
    rts                             ; B5BC

@skip:
    and  #$7F                       ; B5BD
    sta  sel_id                     ; B5BF
    jsr  LoadMateria                ; B5C2
    lda  #$01                       ; B5C5
    sta  $0617                      ; B5C7
    lda  #$F6                       ; B5CA
    sta  zp_fill_tile               ; B5CC
    lda  #$23                       ; B5CE
    sta  $0611                      ; B5D0
    lda  #$24                       ; B5D3
    sta  $0612                      ; B5D5
    lda  #$02                       ; B5D8
    sta  zp_num_width               ; B5DA
    lda  #$23                       ; B5DC
    sta  $0F                        ; B5DE
    lda  #$06                       ; B5E0
    sta  $0E                        ; B5E2
    lda  $6F25                      ; B5E4
    sta  zp_num_lo                  ; B5E7
    lda  #$00                       ; B5E9
    sta  zp_num_mid                 ; B5EB
    sta  zp_num_hi                  ; B5ED
    jsr  QueueNumberTiles2                    ; B5EF
    lda  $6F26                      ; B5F2
    sta  $6C                        ; B5F5
    lda  $6F27                      ; B5F7
    sta  $6D                        ; B5FA
    lda  #$00                       ; B5FC
    sta  $6E                        ; B5FE
    lda  $6F28                      ; B600
    sta  $6F                        ; B603
    lda  $6F29                      ; B605
    sta  $70                        ; B608
    lda  #$00                       ; B60A
    sta  $71                        ; B60C
    lda  #$23                       ; B60E
    sta  $6A                        ; B610
    lda  #$0A                       ; B612
    sta  $6B                        ; B614
    lda  #$04                       ; B616
    jsr  DrawGauge                    ; B618
    lda  $6F26                      ; B61B
    sec                             ; B61E
    sbc  $6F28                      ; B61F
    lda  $6F27                      ; B622
    sbc  $6F29                      ; B625
    bcc  @done                      ; B628
    lda  #$22                       ; B62A
    sta  $0F                        ; B62C
    lda  #$ED                       ; B62E
    sta  $0E                        ; B630
    lda  #$25                       ; B632
    jsr  QueueTiles3                ; B634
@done:
    rts                             ; B637

ClearItemArea:
    lda  #$20                       ; B638
    sta  rect_ppu_hi                ; B63A
    lda  #$E6                       ; B63D
    sta  rect_ppu_lo                ; B63F
    lda  #$16                       ; B642
    sta  rect_w                     ; B644
    lda  #$03                       ; B647
    sta  rect_h                     ; B649
    lda  #$05                       ; B64C
    sta  zp_fill_tile               ; B64E
    lda  #$00                       ; B650
@loop:
    pha                             ; B652
    jsr  FillTileRect               ; B653
    lda  rect_ppu_lo                ; B656
    clc                             ; B659
    adc  #$60                       ; B65A
    sta  rect_ppu_lo                ; B65C
    lda  rect_ppu_hi                ; B65F
    adc  #$00                       ; B662
    sta  rect_ppu_hi                ; B664
    pla                             ; B667
    clc                             ; B668
    adc  #$01                       ; B669
    cmp  #$04                       ; B66B
    bcc  @loop                      ; B66D
    rts                             ; B66F

QueueItemDivider:
    ldx  #$01                       ; B670
    lda  #$02                       ; B672
    sta  vram_queue,x               ; B674
    inx                             ; B677
    lda  #$22                       ; B678
    sta  vram_queue,x               ; B67A
    inx                             ; B67D
    lda  #$9B                       ; B67E
    sta  vram_queue,x               ; B680
    inx                             ; B683
    lda  #$18                       ; B684
    sta  vram_queue,x               ; B686
    inx                             ; B689
    lda  #$18                       ; B68A
    sta  vram_queue,x               ; B68C
    lda  #$01                       ; B68F
    sta  vram_queue                 ; B691
    lda  #$FF                       ; B694
    sta  zp_vram_queue_on           ; B696
    jsr  WaitNMI                    ; B698
    rts                             ; B69B

ItemDescription:
    lda  #$09                       ; B69C
    sta  $0A                        ; B69E
    lda  #$00                       ; B6A0
    sta  $09                        ; B6A2
    lda  #$22                       ; B6A4
    sta  $0F                        ; B6A6
    sta  $79                        ; B6A8
    lda  #$E6                       ; B6AA
    sta  $0E                        ; B6AC
    sta  $78                        ; B6AE
    lda  #$F9                       ; B6B0
    sta  $77                        ; B6B2
    lda  #$FF                       ; B6B4
    sta  $88                        ; B6B6
    jsr  MenuString                 ; B6B8
    jsr  WaitNMI                    ; B6BB
    lda  #$00                       ; B6BE
    sta  $88                        ; B6C0
    rts                             ; B6C2

ClearItemInfo:
    lda  #$22                       ; B6C3
    sta  rect_ppu_hi                ; B6C5
    lda  #$E6                       ; B6C8
    sta  rect_ppu_lo                ; B6CA
    lda  #$14                       ; B6CD
    sta  rect_w                     ; B6CF
    lda  #$02                       ; B6D2
    sta  rect_h                     ; B6D4
    lda  #$05                       ; B6D7
    sta  zp_fill_tile               ; B6D9
    lda  #$00                       ; B6DB
@loop:
    pha                             ; B6DD
    jsr  FillTileRect               ; B6DE
    lda  rect_ppu_lo                ; B6E1
    clc                             ; B6E4
    adc  #$40                       ; B6E5
    sta  rect_ppu_lo                ; B6E7
    lda  rect_ppu_hi                ; B6EA
    adc  #$00                       ; B6ED
    sta  rect_ppu_hi                ; B6EF
    pla                             ; B6F2
    clc                             ; B6F3
    adc  #$01                       ; B6F4
    cmp  #$02                       ; B6F6
    bcc  @loop                      ; B6F8
    rts                             ; B6FA

HideCursorSprites:
    ldx  #$F0                       ; B6FB
    jsr  HideSpriteGroup            ; B6FD
    rts                             ; B700

LoadItem:
    ldy  sel_id                     ; B701
    lda  ItemInfo-1,y               ; B704
    pha                             ; B707
    and  #$08                       ; B708
    sta  $6F25                      ; B70A
    pla                             ; B70D
    pha                             ; B70E
    and  #$07                       ; B70F
    sta  $6F27                      ; B711
    pla                             ; B714
    lsr  a                          ; B715
    lsr  a                          ; B716
    lsr  a                          ; B717
    lsr  a                          ; B718
    sta  $6F26                      ; B719
LoadItem_Done:
    rts                             ; B71C

; by item id 1-17 (LoadItem): high nibble = kind -> $6F26 (FieldItemHandlers order: 0 heal, 1 Ether, 2 revive, 3, 4 Hero Drink,
; 5-9 attack/defense/magic/magic defense/speed up), bit 3 = whole party -> $6F25, bits 0-2 = amount index -> $6F27
ItemInfo:
    .byte $01                                                   ; B71D item 1: heal, amount 1
    .byte $02                                                   ; B71E item 2: heal, amount 2
    .byte $08                                                   ; B71F item 3: heal (party), amount 0
    .byte $03                                                   ; B720 item 4: heal, amount 3
    .byte $09                                                   ; B721 item 5: heal (party), amount 1
    .byte $0A                                                   ; B722 item 6: heal (party), amount 2
    .byte $0B                                                   ; B723 item 7: heal (party), amount 3
    .byte $10                                                   ; B724 item 8: Ether, amount 0
    .byte $11                                                   ; B725 item 9: Ether, amount 1
    .byte $20                                                   ; B726 item 10: revive, amount 0
    .byte $38                                                   ; B727 item 11: kind 3 (party), amount 0
    .byte $40                                                   ; B728 item 12: Hero Drink, amount 0
    .byte $50                                                   ; B729 item 13: attack up, amount 0
    .byte $60                                                   ; B72A item 14: defense up, amount 0
    .byte $70                                                   ; B72B item 15: magic up, amount 0
    .byte $80                                                   ; B72C item 16: magic defense up, amount 0
    .byte $90                                                   ; B72D item 17: speed up, amount 0
ListFreeMateria:
    lda  $060E                      ; B72E
    bne  @skip                      ; B731
    rts                             ; B733

@skip:
    ldx  #$01                       ; B734
@loop:
    lda  weapon_use_hi+99,x         ; B736
    and  #$80                       ; B739
    beq  @skip2                     ; B73B
    txa                             ; B73D
    ora  #$80                       ; B73E
    sta  $0645,y                    ; B740
    iny                             ; B743
@skip2:
    inx                             ; B744
    cpx  #$08                       ; B745
    bne  @loop                      ; B747
    rts                             ; B749

DrawGil:
    lda  #$05                       ; B74A
    sta  zp_fill_tile               ; B74C
    lda  #$07                       ; B74E
    sta  zp_num_width               ; B750
    lda  #$00                       ; B752
    sta  $0617                      ; B754
    lda  #$20                       ; B757
    sta  $0F                        ; B759
    lda  #$77                       ; B75B
    sta  $0E                        ; B75D
    lda  gil                        ; B75F
    sta  zp_num_lo                  ; B762
    lda  gil+1                      ; B764
    sta  zp_num_mid                 ; B767
    lda  gil+2                      ; B769
    sta  zp_num_hi                  ; B76C
    jsr  QueueNumber                    ; B76E
    rts                             ; B771

MagicMenu:
    lda  battle_actor               ; B772
    sta  $6F1F                      ; B775
    jsr  DrawMagicScreen                    ; B778
    lda  $060E                      ; B77B
    bne  MagicMenuTable_00                      ; B77E
MagicMenu_Loop:
    jsr  WaitNMI                    ; B780
    ldx  #$08                       ; B783
    lda  zp_joy_new                 ; B785
@loop:
    lsr  a                          ; B787
    bcs  @skip                      ; B788
    dex                             ; B78A
    bne  @loop                      ; B78B
    beq  MagicMenu_Loop                      ; B78D
@skip:
    dex                             ; B78F
    txa                             ; B790
    asl  a                          ; B791
    tax                             ; B792
    lda  MagicMenuTable,x                    ; B793
    sta  $02                        ; B796
    inx                             ; B798
    lda  MagicMenuTable,x                    ; B799
    sta  $03                        ; B79C
    jmp  ($02)                      ; B79E

MagicMenuTable:
    .word MagicMenuTable_00, MagicMenuTable_01, MagicMenuTable_02, MagicMenuTable_02                                ; B7A1
    .word MagicMenuTable_04, MagicMenuTable_05, MagicMenuTable_04, MagicMenuTable_05                                ; B7A9
MagicMenuTable_01:
    clc                             ; B7B1
    rts                             ; B7B2

MagicMenuTable_02:
    jmp  MagicMenu_Loop                      ; B7B3

MagicMenuTable_04:
    lda  party_count                ; B7B6
    cmp  #$02                       ; B7B9
    bcc  MagicMenu_Loop                      ; B7BB
    ldx  $6F1F                      ; B7BD
    dex                             ; B7C0
    bpl  MagicMenu_Loop2                      ; B7C1
    ldx  party_count                ; B7C3
    dex                             ; B7C6
MagicMenu_Loop2:
    stx  $6F1F                      ; B7C7
    jsr  ScreenOff                  ; B7CA
    jsr  DrawMagicScreen                    ; B7CD
    jmp  MagicMenu_Loop                      ; B7D0

MagicMenuTable_05:
    lda  party_count                ; B7D3
    cmp  #$02                       ; B7D6
    bcc  MagicMenu_Loop                      ; B7D8
    ldx  $6F1F                      ; B7DA
    inx                             ; B7DD
    cpx  party_count                ; B7DE
    bcc  MagicMenu_Loop2                      ; B7E1
    ldx  #$00                       ; B7E3
    beq  MagicMenu_Loop2                      ; B7E5
MagicMenuTable_00:
    lda  #$00                       ; B7E7
    sta  $6F44                      ; B7E9
    jsr  DrawMagicCursor                    ; B7EC
    jsr  DrawMagicBox                    ; B7EF
    jsr  DrawSpellInfo                    ; B7F2
MagicMenu_Loop3:
    lda  #$00                       ; B7F5
    sta  $DB                        ; B7F7
    sta  $DC                        ; B7F9
MagicMenu_Loop4:
    jsr  BlinkSpritesF0                    ; B7FB
    jsr  WaitNMI                    ; B7FE
    ldx  #$08                       ; B801
    lda  zp_joy_new                 ; B803
@loop:
    lsr  a                          ; B805
    bcs  @skip                      ; B806
    dex                             ; B808
    bne  @loop                      ; B809
    beq  MagicMenu_Loop4                      ; B80B
@skip:
    dex                             ; B80D
    txa                             ; B80E
    asl  a                          ; B80F
    tax                             ; B810
    lda  MagicMenuTable2,x                    ; B811
    sta  $02                        ; B814
    inx                             ; B816
    lda  MagicMenuTable2,x                    ; B817
    sta  $03                        ; B81A
    jmp  ($02)                      ; B81C

MagicMenuTable2:
    .word MagicMenuTable2_00, MagicMenuTable2_01, MagicMenuTable2_02, MagicMenuTable2_02                                ; B81F
    .word MagicMenuTable2_04, MagicMenuTable2_05, MagicMenuTable2_06, MagicMenuTable2_06                                ; B827
MagicMenuTable2_01:
    lda  $060E                      ; B82F
    bne  @skip                      ; B832
    jsr  HideCursorSprites2                    ; B834
    jsr  ClearMagicRows                    ; B837
    jmp  MagicMenu_Loop                      ; B83A

@skip:
    clc                             ; B83D
    rts                             ; B83E

MagicMenuTable2_02:
    jmp  MagicMenu_Loop4                      ; B83F

MagicMenuTable2_06:
    lda  $0616                      ; B842
    cmp  #$02                       ; B845
    bcc  MagicMenu_Loop4                      ; B847
    lda  $6F44                      ; B849
    eor  #$01                       ; B84C
    cmp  $0616                      ; B84E
    bcs  MagicMenu_Loop4                      ; B851
MagicMenu_Loop5:
    cmp  $6F44                      ; B853
    beq  MagicMenu_Loop4                      ; B856
    sta  $6F44                      ; B858
    jsr  DrawMagicCursor                    ; B85B
    jsr  ClearSpellInfo                    ; B85E
    jsr  DrawSpellInfo                    ; B861
    jmp  MagicMenu_Loop3                      ; B864

MagicMenuTable2_05:
    lda  $0616                      ; B867
    cmp  #$03                       ; B86A
    bcc  MagicMenu_Loop4                      ; B86C
    lda  $6F44                      ; B86E
    clc                             ; B871
    adc  #$02                       ; B872
    cmp  $0616                      ; B874
    bcc  MagicMenu_Loop5                      ; B877
    and  #$01                       ; B879
    jmp  MagicMenu_Loop5                      ; B87B

MagicMenu_Loop6:
    jmp  MagicMenu_Loop4                      ; B87E

MagicMenuTable2_04:
    lda  $0616                      ; B881
    cmp  #$03                       ; B884
    bcc  MagicMenu_Loop6                      ; B886
    lda  $6F44                      ; B888
    sec                             ; B88B
    sbc  #$02                       ; B88C
    bpl  MagicMenu_Loop5                      ; B88E
    and  #$01                       ; B890
    sta  $8D                        ; B892
    lda  $0616                      ; B894
    and  #$01                       ; B897
    cmp  $8D                        ; B899
    beq  @skip                      ; B89B
    lda  $0616                      ; B89D
    sec                             ; B8A0
    sbc  #$01                       ; B8A1
    bne  MagicMenu_Loop5                      ; B8A3
@skip:
    lda  $0616                      ; B8A5
    sec                             ; B8A8
    sbc  #$02                       ; B8A9
    bne  MagicMenu_Loop5                      ; B8AB
MagicMenuTable2_00:
    ldx  $6F44                      ; B8AD
    lda  $0645,x                    ; B8B0
    bne  @skip                      ; B8B3
@loop:
    jmp  MagicMenu_Loop4                      ; B8B5

@skip:
    lda  $6F20                      ; B8B8
    cmp  #$01                       ; B8BB
    beq  @skip2                     ; B8BD
    cmp  #$02                       ; B8BF
    beq  MagicMenu_Skip                      ; B8C1
    lda  $060E                      ; B8C3
    beq  @loop                      ; B8C6
    lda  $6F26                      ; B8C8
    beq  @loop                      ; B8CB
    sec                             ; B8CD
    rts                             ; B8CE

@loop2:
    lda  sel_id                     ; B8CF
    sta  $6F45                      ; B8D2
    sec                             ; B8D5
    rts                             ; B8D6

@skip2:
    lda  $060E                      ; B8D7
    bne  @loop2                     ; B8DA
    ldx  $6F45                      ; B8DC
    stx  sel_id                     ; B8DF
    lda  char_maxhp_hi+6,x          ; B8E2
    bne  @skip3                     ; B8E5
    jmp  MagicMenu_Loop4                      ; B8E7

@skip3:
    jsr  LoadItem                   ; B8EA
    ldx  $6F27                      ; B8ED
    lda  EtherAmounts,x                    ; B8F0
    sta  battle_damage              ; B8F3
    ldx  $6F44                      ; B8F6
    lda  $0645,x                    ; B8F9
    sta  sel_id                     ; B8FC
    jsr  LoadPartySpell             ; B8FF
    lda  $6F26                      ; B902
    sec                             ; B905
    sbc  $6F2B                      ; B906
    bcs  @skip6                     ; B909
    lda  $6F26                      ; B90B
    clc                             ; B90E
    adc  battle_damage              ; B90F
    sta  $6F26                      ; B912
    bcs  @skip4                     ; B915
    lda  $6F2B                      ; B917
    sec                             ; B91A
    sbc  $6F26                      ; B91B
    bcs  @skip5                     ; B91E
@skip4:
    lda  $6F2B                      ; B920
    sta  $6F26                      ; B923
@skip5:
    ldx  sel_id                     ; B926
    lda  $6F26                      ; B929
    sta  spell_use_hi+62,x          ; B92C
    jsr  DrawSpellUses                    ; B92F
    ldx  $6F45                      ; B932
    dec  char_maxhp_hi+6,x          ; B935
@skip6:
    jmp  MagicMenu_Loop4                      ; B938

; spell uses restored by amount index $6F27 (ItemInfo low bits): 5, 99, 99 (items 8 and 9 use entries 0 and 1)
EtherAmounts:
    .byte $05,$63,$63                                               ; B93B
MagicMenu_Skip:
    ldx  $6F44                      ; B93E
    lda  $0645,x                    ; B941
    sta  sel_id                     ; B944
    jsr  LoadPartySpell             ; B947
    lda  $6F25                      ; B94A
    cmp  #$14                       ; B94D
    bcs  @skip                      ; B94F
    lda  $6F27                      ; B951
    sec                             ; B954
    sbc  $6F2D                      ; B955
    lda  $6F28                      ; B958
    sbc  $6F2E                      ; B95B
    bcc  @skip2                     ; B95E
    lda  #$20                       ; B960
    jsr  Far_PlaySfx                ; B962
    ldx  #$14                       ; B965
    jsr  WaitXFrames                ; B967
    lda  #$20                       ; B96A
    jsr  Far_PlaySfx                ; B96C
    ldx  #$14                       ; B96F
    jsr  WaitXFrames                ; B971
    lda  #$20                       ; B974
    jsr  Far_PlaySfx                ; B976
    ldx  #$14                       ; B979
    jsr  WaitXFrames                ; B97B
    ldx  sel_id                     ; B97E
    lda  materia_exp_hi+6,x         ; B981
    clc                             ; B984
    adc  #$01                       ; B985
    sta  materia_exp_hi+6,x         ; B987
    lda  #$00                       ; B98A
    sta  spell_level+62,x           ; B98C
    sta  spell_use_lo+62,x          ; B98F
    lda  $6F2B                      ; B992
    sta  spell_use_hi+62,x          ; B995
    lda  #$00                       ; B998
    sta  $6A                        ; B99A
    lda  #$46                       ; B99C
    sta  $69                        ; B99E
@loop:
    jsr  ClearSpellInfo                    ; B9A0
    jsr  SpellDescription                    ; B9A3
    jsr  WaitButtonPress            ; B9A6
    jsr  ClearSpellInfo                    ; B9A9
    jsr  DrawSpellInfo                    ; B9AC
    jmp  MagicMenu_Loop4                      ; B9AF

@skip:
    lda  #$00                       ; B9B2
    sta  $6A                        ; B9B4
    lda  #$44                       ; B9B6
    sta  $69                        ; B9B8
    bne  @loop                      ; B9BA
@skip2:
    lda  #$00                       ; B9BC
    sta  $6A                        ; B9BE
    lda  #$45                       ; B9C0
    sta  $69                        ; B9C2
    bne  @loop                      ; B9C4
DrawMagicScreen:
    jsr  HideSprites                ; B9C6
    jsr  WaitNMI                    ; B9C9
    lda  #$04                       ; B9CC
    sta  $A9                        ; B9CE
    jsr  LoadFullScreen             ; B9D0
    lda  #$03                       ; B9D3
    sta  $0618                      ; B9D5
    lda  #$02                       ; B9D8
    sta  $0619                      ; B9DA
    jsr  LoadFontTiles                    ; B9DD
    jsr  UploadHandCursorAt1100                    ; B9E0
    lda  #$02                       ; B9E3
    sta  $0A                        ; B9E5
    lda  #$40                       ; B9E7
    sta  $09                        ; B9E9
    jsr  StatusName                    ; B9EB
    jsr  WaitNMI                    ; B9EE
    jsr  StatusPortrait                    ; B9F1
    jsr  BuildSpellList                    ; B9F4
    jsr  DrawSpellList                    ; B9F7
    jsr  ScreenOn                   ; B9FA
    rts                             ; B9FD

DrawSpellList:
    lda  #$00                       ; B9FE
@loop:
    pha                             ; BA00
    jsr  DrawSpellSlot                    ; BA01
    pla                             ; BA04
    clc                             ; BA05
    adc  #$01                       ; BA06
    cmp  $0616                      ; BA08
    bcc  @loop                      ; BA0B
    jsr  WaitNMI                    ; BA0D
    rts                             ; BA10

UploadHandCursorAt1100:
    lda  #$11                       ; BA11
    sta  $0A                        ; BA13
    lda  #$00                       ; BA15
    sta  $09                        ; BA17
    jsr  UploadHandCursorTiles                    ; BA19
    rts                             ; BA1C

DrawMagicCursor:
    lda  $6F44                      ; BA1D
    asl  a                          ; BA20
    tax                             ; BA21
    lda  MagicCursorPos,x                    ; BA22
    sta  zp_sprite_x                ; BA25
    inx                             ; BA27
    lda  MagicCursorPos,x                    ; BA28
    sta  zp_battle_cursor_y         ; BA2B
    ldx  #$F0                       ; BA2D
    lda  #$10                       ; BA2F
    jsr  DrawSprite2x2              ; BA31
    rts                             ; BA34

; 10 x (x, y) of the hand cursor by $6F44: two columns (x 50, A0) by five rows (y 30-70)
MagicCursorPos:
    .byte $50,$30                                               ; BA35 slot 0
    .byte $A0,$30                                               ; BA37 slot 1
    .byte $50,$40                                               ; BA39 slot 2
    .byte $A0,$40                                               ; BA3B slot 3
    .byte $50,$50                                               ; BA3D slot 4
    .byte $A0,$50                                               ; BA3F slot 5
    .byte $50,$60                                               ; BA41 slot 6
    .byte $A0,$60                                               ; BA43 slot 7
    .byte $50,$70                                               ; BA45 slot 8
    .byte $A0,$70                                               ; BA47 slot 9
HideCursorSprites2:
    ldx  #$F0                       ; BA49
    jsr  HideSpriteGroup            ; BA4B
    rts                             ; BA4E

DrawSpellSlot:
    pha                             ; BA4F
    asl  a                          ; BA50
    asl  a                          ; BA51
    tax                             ; BA52
    lda  SpellSlotAddrs,x                    ; BA53
    sta  $0A                        ; BA56
    inx                             ; BA58
    lda  SpellSlotAddrs,x                    ; BA59
    sta  $09                        ; BA5C
    inx                             ; BA5E
    lda  SpellSlotAddrs,x                    ; BA5F
    sta  $0F                        ; BA62
    inx                             ; BA64
    lda  SpellSlotAddrs,x                    ; BA65
    sta  $0E                        ; BA68
    lda  #$07                       ; BA6A
    sta  $6A                        ; BA6C
    pla                             ; BA6E
    pha                             ; BA6F
    tax                             ; BA70
    lda  $0645,x                    ; BA71
    sta  $69                        ; BA74
    jsr  WaitNMI                    ; BA76
    jsr  MenuStringB                ; BA79
    pla                             ; BA7C
    rts                             ; BA7D

; 9 spell slots x 4, by A: CHR address hi, lo for the name's glyph tiles ($0A/$09: 0340 + slot x 100) and nametable address hi, lo ($0F/$0E: two columns, 20CC/20D6, +40 a row)
SpellSlotAddrs:
    .byte $03,$40,$20,$CC                                       ; BA7E slot 0
    .byte $04,$40,$20,$D6                                       ; BA82 slot 1
    .byte $05,$40,$21,$0C                                       ; BA86 slot 2
    .byte $06,$40,$21,$16                                       ; BA8A slot 3
    .byte $07,$40,$21,$4C                                       ; BA8E slot 4
    .byte $08,$40,$21,$56                                       ; BA92 slot 5
    .byte $09,$40,$21,$8C                                       ; BA96 slot 6
    .byte $0A,$40,$21,$96                                       ; BA9A slot 7
    .byte $0B,$40,$21,$CC                                       ; BA9E slot 8
DrawSpellInfo:
    ldx  $6F44                      ; BAA2
    lda  $0645,x                    ; BAA5
    beq  @done                      ; BAA8
    sta  sel_id                     ; BAAA
    bne  @skip                      ; BAAD
@done:
    rts                             ; BAAF

@skip:
    jsr  LoadPartySpell             ; BAB0
    lda  #$01                       ; BAB3
    sta  $0617                      ; BAB5
    lda  #$F6                       ; BAB8
    sta  zp_fill_tile               ; BABA
    lda  #$1C                       ; BABC
    sta  $0611                      ; BABE
    lda  #$1D                       ; BAC1
    sta  $0612                      ; BAC3
    lda  #$02                       ; BAC6
    sta  zp_num_width               ; BAC8
    lda  #$22                       ; BACA
    sta  $0F                        ; BACC
    lda  #$A4                       ; BACE
    sta  $0E                        ; BAD0
    lda  $6F25                      ; BAD2
    sta  zp_num_lo                  ; BAD5
    lda  #$00                       ; BAD7
    sta  zp_num_mid                 ; BAD9
    sta  zp_num_hi                  ; BADB
    jsr  QueueNumberTiles2                    ; BADD
    lda  $6F27                      ; BAE0
    sta  $6C                        ; BAE3
    lda  $6F28                      ; BAE5
    sta  $6D                        ; BAE8
    lda  #$00                       ; BAEA
    sta  $6E                        ; BAEC
    lda  $6F2D                      ; BAEE
    sta  $6F                        ; BAF1
    lda  $6F2E                      ; BAF3
    sta  $70                        ; BAF6
    lda  #$00                       ; BAF8
    sta  $71                        ; BAFA
    lda  #$22                       ; BAFC
    sta  $6A                        ; BAFE
    lda  #$A9                       ; BB00
    sta  $6B                        ; BB02
    lda  #$03                       ; BB04
    jsr  DrawGauge                    ; BB06
    lda  $6F27                      ; BB09
    sec                             ; BB0C
    sbc  $6F2D                      ; BB0D
    lda  $6F28                      ; BB10
    sbc  $6F2E                      ; BB13
    bcc  @skip2                     ; BB16
    lda  #$22                       ; BB18
    sta  $0F                        ; BB1A
    lda  #$8C                       ; BB1C
    sta  $0E                        ; BB1E
    lda  #$1E                       ; BB20
    jsr  QueueTiles3                ; BB22
@skip2:
    lda  #$03                       ; BB25
    sta  zp_num_width               ; BB27
    lda  #$22                       ; BB29
    sta  $0F                        ; BB2B
    lda  #$B5                       ; BB2D
    sta  $0E                        ; BB2F
    lda  $6F29                      ; BB31
    sta  zp_num_lo                  ; BB34
    lda  $6F2A                      ; BB36
    sta  zp_num_mid                 ; BB39
    lda  #$00                       ; BB3B
    sta  zp_num_hi                  ; BB3D
    jsr  QueueNumber                    ; BB3F
    lda  #$0C                       ; BB42
    sta  $0A                        ; BB44
    lda  #$40                       ; BB46
    sta  $09                        ; BB48
    lda  #$23                       ; BB4A
    sta  $0F                        ; BB4C
    lda  #$04                       ; BB4E
    sta  $0E                        ; BB50
    lda  #$00                       ; BB52
    sta  $6A                        ; BB54
    lda  $6F2C                      ; BB56
    clc                             ; BB59
    adc  #$15                       ; BB5A
    sta  $69                        ; BB5C
    jsr  MenuString                 ; BB5E
    jsr  WaitNMI                    ; BB61
    lda  #$02                       ; BB64
    sta  zp_num_width               ; BB66
    lda  #$23                       ; BB68
    sta  $0F                        ; BB6A
    lda  #$2E                       ; BB6C
    sta  $0E                        ; BB6E
    lda  $6F26                      ; BB70
    sta  zp_num_lo                  ; BB73
    lda  #$00                       ; BB75
    sta  zp_num_mid                 ; BB77
    sta  zp_num_hi                  ; BB79
    jsr  QueueNumber                    ; BB7B
    lda  #$21                       ; BB7E
    sta  $0611                      ; BB80
    lda  #$23                       ; BB83
    sta  $0F                        ; BB85
    lda  #$30                       ; BB87
    sta  $0E                        ; BB89
    lda  $6F2B                      ; BB8B
    sta  zp_num_lo                  ; BB8E
    lda  #$00                       ; BB90
    sta  zp_num_mid                 ; BB92
    sta  zp_num_hi                  ; BB94
    jsr  QueueNumberTile                    ; BB96
    rts                             ; BB99

DrawMagicBox:
    lda  DrawMagicBoxData                      ; BB9A
    sta  $02                        ; BB9D
    lda  DrawMagicBoxData2                      ; BB9F
    sta  $03                        ; BBA2
    lda  #$22                       ; BBA4
    sta  $0F                        ; BBA6
    lda  #$40                       ; BBA8
    sta  $0E                        ; BBAA
    lda  #$06                       ; BBAC
    sta  $9C                        ; BBAE
@loop:
    ldx  #$01                       ; BBB0
    lda  #$40                       ; BBB2
    sta  vram_queue,x               ; BBB4
    sta  $9D                        ; BBB7
    inx                             ; BBB9
    lda  $0F                        ; BBBA
    sta  vram_queue,x               ; BBBC
    inx                             ; BBBF
    lda  $0E                        ; BBC0
    sta  vram_queue,x               ; BBC2
    inx                             ; BBC5
    ldy  #$00                       ; BBC6
@loop2:
    lda  ($02),y                    ; BBC8
    sta  vram_queue,x               ; BBCA
    inx                             ; BBCD
    iny                             ; BBCE
    dec  $9D                        ; BBCF
    bne  @loop2                     ; BBD1
    lda  #$01                       ; BBD3
    sta  vram_queue                 ; BBD5
    lda  #$FF                       ; BBD8
    sta  zp_vram_queue_on           ; BBDA
    jsr  WaitNMI                    ; BBDC
    lda  $02                        ; BBDF
    clc                             ; BBE1
    adc  #$40                       ; BBE2
    sta  $02                        ; BBE4
    lda  $03                        ; BBE6
    adc  #$00                       ; BBE8
    sta  $03                        ; BBEA
    lda  $0E                        ; BBEC
    clc                             ; BBEE
    adc  #$40                       ; BBEF
    sta  $0E                        ; BBF1
    lda  $0F                        ; BBF3
    adc  #$00                       ; BBF5
    sta  $0F                        ; BBF7
    dec  $9C                        ; BBF9
    bne  @loop                      ; BBFB
    rts                             ; BBFD

DrawMagicBoxData:
    .byte <MagicBoxTiles                                                ; BBFE
DrawMagicBoxData2:
    .byte >MagicBoxTiles                                                ; BBFF
MagicBoxTiles:
    .byte $00,$01,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02; BC00
    .byte $02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$03; BC0F
    .byte $00,$00,$04,$05,$05,$05,$05,$05,$05,$05,$05,$05,$05,$05,$05,$05; BC1F
    .byte $05,$05,$05,$05,$05,$05,$05,$05,$05,$05,$05,$05,$05,$05,$05,$06; BC2F
    .byte $00,$00,$04,$05,$05,$05,$05,$05,$05,$05,$05,$05,$05,$05,$05,$05; BC3F
    .byte $05,$05,$05,$05,$05,$05,$05,$05,$05,$05,$05,$05,$05,$05,$05,$06; BC4F
    .byte $00,$00,$04,$05,$05,$05,$05,$05,$05,$05,$05,$05,$05,$05,$05,$05; BC5F
    .byte $05,$05,$05,$05,$05,$05,$05,$05,$05,$05,$05,$05,$05,$05,$05,$06; BC6F
    .byte $00,$00,$04,$05,$05,$05,$05,$05,$05,$05,$05,$05,$05,$05,$05,$05; BC7F
    .byte $05,$05,$05,$05,$05,$05,$05,$05,$05,$05,$05,$05,$05,$05,$05,$06; BC8F
    .byte $00,$00,$04,$05,$05,$05,$05,$05,$05,$05,$05,$05,$05,$05,$05,$05; BC9F
    .byte $05,$05,$05,$05,$05,$05,$05,$05,$05,$05,$05,$05,$05,$05,$05,$06; BCAF
    .byte $00,$00,$04,$05,$05,$05,$05,$05,$05,$05,$05,$05,$05,$05,$05,$05; BCBF
    .byte $05,$05,$05,$05,$05,$05,$05,$05,$05,$05,$05,$05,$05,$05,$05,$06; BCCF
    .byte $00,$00,$04,$05,$05,$05,$05,$05,$05,$05,$05,$05,$05,$05,$05,$05; BCDF
    .byte $05,$05,$05,$05,$05,$05,$05,$05,$05,$05,$05,$05,$05,$05,$05,$06; BCEF
    .byte $00,$00,$04,$05,$05,$05,$05,$05,$05,$05,$05,$05,$05,$05,$05,$05; BCFF
    .byte $05,$05,$05,$05,$05,$05,$05,$05,$05,$05,$05,$05,$05,$05,$05,$06; BD0F
    .byte $00,$00,$04,$05,$05,$05,$05,$05,$05,$05,$05,$05,$05,$05,$05,$05; BD1F
    .byte $05,$05,$05,$05,$05,$05,$05,$05,$05,$05,$05,$05,$05,$05,$05,$06; BD2F
    .byte $00,$00,$07,$08,$08,$08,$08,$08,$08,$08,$08,$08,$08,$08,$08,$08; BD3F
    .byte $08,$08,$08,$08,$08,$08,$08,$08,$08,$08,$08,$08,$08,$08,$08,$09; BD4F
    .res 33, $00                                                    ; BD5F
ClearMagicRows:
    lda  #$23                       ; BD80
    sta  $0F                        ; BD82
    lda  #$80                       ; BD84
    sta  $0E                        ; BD86
    lda  #$0B                       ; BD88
    sta  $9C                        ; BD8A
@loop:
    ldx  #$01                       ; BD8C
    lda  #$20                       ; BD8E
    sta  vram_queue,x               ; BD90
    sta  $9D                        ; BD93
    inx                             ; BD95
    lda  $0F                        ; BD96
    sta  vram_queue,x               ; BD98
    inx                             ; BD9B
    lda  $0E                        ; BD9C
    sta  vram_queue,x               ; BD9E
    inx                             ; BDA1
    lda  #$00                       ; BDA2
@loop2:
    sta  vram_queue,x               ; BDA4
    inx                             ; BDA7
    dec  $9D                        ; BDA8
    bne  @loop2                     ; BDAA
    lda  #$01                       ; BDAC
    sta  vram_queue                 ; BDAE
    lda  #$FF                       ; BDB1
    sta  zp_vram_queue_on           ; BDB3
    jsr  WaitNMI                    ; BDB5
    lda  $0E                        ; BDB8
    sec                             ; BDBA
    sbc  #$20                       ; BDBB
    sta  $0E                        ; BDBD
    lda  $0F                        ; BDBF
    sbc  #$00                       ; BDC1
    sta  $0F                        ; BDC3
    dec  $9C                        ; BDC5
    bne  @loop                      ; BDC7
    rts                             ; BDC9

ClearSpellInfo:
    lda  #$22                       ; BDCA
    sta  rect_ppu_hi                ; BDCC
    lda  #$84                       ; BDCF
    sta  rect_ppu_lo                ; BDD1
    lda  #$18                       ; BDD4
    sta  rect_w                     ; BDD6
    lda  #$02                       ; BDD9
    sta  rect_h                     ; BDDB
    lda  #$05                       ; BDDE
    sta  zp_fill_tile               ; BDE0
    lda  #$03                       ; BDE2
@loop:
    pha                             ; BDE4
    jsr  FillTileRect               ; BDE5
    lda  rect_ppu_lo                ; BDE8
    clc                             ; BDEB
    adc  #$40                       ; BDEC
    sta  rect_ppu_lo                ; BDEE
    lda  rect_ppu_hi                ; BDF1
    adc  #$00                       ; BDF4
    sta  rect_ppu_hi                ; BDF6
    pla                             ; BDF9
    sec                             ; BDFA
    sbc  #$01                       ; BDFB
    bne  @loop                      ; BDFD
    rts                             ; BDFF

BuildSpellList:
    ldx  $6F1F                      ; BE00
    lda  party_ids,x                ; BE03
    tax                             ; BE06
    lda  materia,x                  ; BE07
    sta  sel_slot                   ; BE0A
    beq  @skip                      ; BE0D
    tax                             ; BE0F
    sec                             ; BE10
    sbc  #$01                       ; BE11
    sta  $8D                        ; BE13
    asl  a                          ; BE15
    asl  a                          ; BE16
    asl  a                          ; BE17
    clc                             ; BE18
    adc  $8D                        ; BE19
    sta  $8D                        ; BE1B
    lda  weapon_use_hi+99,x         ; BE1D
    and  #$7F                       ; BE20
    sta  $0616                      ; BE22
    lda  $8D                        ; BE25
    ldx  #$00                       ; BE27
@loop:
    clc                             ; BE29
    adc  #$01                       ; BE2A
    sta  $0645,x                    ; BE2C
    inx                             ; BE2F
    cpx  $0616                      ; BE30
    bcc  @loop                      ; BE33
    rts                             ; BE35

@skip:
    lda  #$00                       ; BE36
    sta  $0645                      ; BE38
    lda  #$01                       ; BE3B
    sta  $0616                      ; BE3D
    rts                             ; BE40

LoadPartySpell:
    ldx  sel_id                     ; BE41
    lda  materia_exp_hi+6,x         ; BE44
    sta  $6F25                      ; BE47
    lda  spell_use_hi+62,x          ; BE4A
    sta  $6F26                      ; BE4D
    lda  spell_level+62,x           ; BE50
    sta  $6F27                      ; BE53
    lda  spell_use_lo+62,x          ; BE56
    sta  $6F28                      ; BE59
    lda  #$05                       ; BE5C
    sta  $0141                      ; BE5E
    lda  zp_cur_bank                ; BE61
    sta  $0149                      ; BE63
    lda  #$80                       ; BE66
    sta  $03                        ; BE68
    lda  #$10                       ; BE6A
    sta  $02                        ; BE6C
    ldy  #$00                       ; BE6E
    jsr  FarRead_Text               ; BE70
    pha                             ; BE73
    iny                             ; BE74
    jsr  FarRead_Text               ; BE75
    sta  $03                        ; BE78
    pla                             ; BE7A
    sta  $02                        ; BE7B
    lda  #$00                       ; BE7D
    sta  $6F2A                      ; BE7F
    lda  sel_id                     ; BE82
    sec                             ; BE85
    sbc  #$01                       ; BE86
    sta  $6F29                      ; BE88
    asl  a                          ; BE8B
    rol  $6F2A                      ; BE8C
    asl  a                          ; BE8F
    rol  $6F2A                      ; BE90
    clc                             ; BE93
    adc  $02                        ; BE94
    sta  $02                        ; BE96
    lda  $03                        ; BE98
    adc  $6F2A                      ; BE9A
    sta  $03                        ; BE9D
    lda  $02                        ; BE9F
    clc                             ; BEA1
    adc  $6F29                      ; BEA2
    sta  $02                        ; BEA5
    lda  $03                        ; BEA7
    adc  #$00                       ; BEA9
    sta  $03                        ; BEAB
    ldy  #$00                       ; BEAD
    jsr  FarRead_Text               ; BEAF
    sta  $6F29                      ; BEB2
    iny                             ; BEB5
    jsr  FarRead_Text               ; BEB6
    sta  $6F2A                      ; BEB9
    iny                             ; BEBC
    jsr  FarRead_Text               ; BEBD
    sta  $6F2B                      ; BEC0
    iny                             ; BEC3
    jsr  FarRead_Text               ; BEC4
    sta  $6F2C                      ; BEC7
    iny                             ; BECA
    jsr  FarRead_Text               ; BECB
    sta  $8D                        ; BECE
    lda  #$00                       ; BED0
    ldy  $6F25                      ; BED2
    dey                             ; BED5
    beq  @skip                      ; BED6
    clc                             ; BED8
@loop:
    adc  $8D                        ; BED9
    dey                             ; BEDB
    bne  @loop                      ; BEDC
@skip:
    clc                             ; BEDE
    adc  $6F29                      ; BEDF
    sta  $6F29                      ; BEE2
    lda  $6F2A                      ; BEE5
    adc  #$00                       ; BEE8
    sta  $6F2A                      ; BEEA
    lda  #$80                       ; BEED
    sta  $03                        ; BEEF
    lda  #$12                       ; BEF1
    sta  $02                        ; BEF3
    ldy  #$00                       ; BEF5
    jsr  FarRead_Text               ; BEF7
    pha                             ; BEFA
    iny                             ; BEFB
    jsr  FarRead_Text               ; BEFC
    sta  $03                        ; BEFF
    pla                             ; BF01
    sta  $02                        ; BF02
    lda  #$00                       ; BF04
    sta  $6F2E                      ; BF06
    lda  sel_id                     ; BF09
    sec                             ; BF0C
    sbc  #$01                       ; BF0D
    sta  $6F2D                      ; BF0F
    asl  $6F2D                      ; BF12
    rol  $6F2E                      ; BF15
    asl  $6F2D                      ; BF18
    rol  $6F2E                      ; BF1B
    asl  $6F2D                      ; BF1E
    rol  $6F2E                      ; BF21
    lda  $02                        ; BF24
    clc                             ; BF26
    adc  $6F2D                      ; BF27
    sta  $02                        ; BF2A
    lda  $03                        ; BF2C
    adc  $6F2E                      ; BF2E
    sta  $03                        ; BF31
    asl  $6F2D                      ; BF33
    rol  $6F2E                      ; BF36
    asl  $6F2D                      ; BF39
    rol  $6F2E                      ; BF3C
    lda  $02                        ; BF3F
    clc                             ; BF41
    adc  $6F2D                      ; BF42
    sta  $02                        ; BF45
    lda  $03                        ; BF47
    adc  $6F2E                      ; BF49
    sta  $03                        ; BF4C
    lda  $6F25                      ; BF4E
    sec                             ; BF51
    sbc  #$01                       ; BF52
    asl  a                          ; BF54
    tay                             ; BF55
    jsr  FarRead_Text               ; BF56
    sta  $6F2D                      ; BF59
    iny                             ; BF5C
    jsr  FarRead_Text               ; BF5D
    sta  $6F2E                      ; BF60
    rts                             ; BF63

DrawSpellUses:
    lda  #$01                       ; BF64
    sta  $0617                      ; BF66
    lda  #$F6                       ; BF69
    sta  zp_fill_tile               ; BF6B
    lda  #$02                       ; BF6D
    sta  zp_num_width               ; BF6F
    lda  #$23                       ; BF71
    sta  $0F                        ; BF73
    lda  #$2E                       ; BF75
    sta  $0E                        ; BF77
    lda  $6F26                      ; BF79
    sta  zp_num_lo                  ; BF7C
    lda  #$00                       ; BF7E
    sta  zp_num_mid                 ; BF80
    sta  zp_num_hi                  ; BF82
    jsr  QueueNumber                    ; BF84
    rts                             ; BF87

SpellDescription:
    lda  #$0C                       ; BF88
    sta  $0A                        ; BF8A
    lda  #$40                       ; BF8C
    sta  $09                        ; BF8E
    lda  #$22                       ; BF90
    sta  $0F                        ; BF92
    sta  $79                        ; BF94
    lda  #$C6                       ; BF96
    sta  $0E                        ; BF98
    sta  $78                        ; BF9A
    lda  #$D9                       ; BF9C
    sta  $77                        ; BF9E
    lda  #$FF                       ; BFA0
    sta  $88                        ; BFA2
    jsr  MenuString                 ; BFA4
    jsr  WaitNMI                    ; BFA7
    lda  #$00                       ; BFAA
    sta  $88                        ; BFAC
    rts                             ; BFAE

BattleMain:
    lda  #$FF                       ; BFAF
    sta  $060E                      ; BFB1
    jsr  HideSprites                ; BFB4
    jsr  WaitNMI                    ; BFB7
    jsr  StopSoundJmp                    ; BFBA
    jsr  WaitNMI                    ; BFBD
    lda  zp_random_battle           ; BFC0
    beq  @skip                      ; BFC2
    lda  #$06                       ; BFC4
    jsr  PlaySongJmp                    ; BFC6
    jsr  WaitNMI                    ; BFC9
    jmp  @skip2                     ; BFCC

@skip:
    lda  #$07                       ; BFCF
    jsr  PlaySongJmp                    ; BFD1
    jsr  WaitNMI                    ; BFD4
@skip2:
    jsr  SaveParty                    ; BFD7
    jsr  LoadFormation              ; BFDA
    jsr  InitEnemies                ; BFDD
    jsr  InitPartySpeed             ; BFE0
    jsr  DrawBattleScreen                    ; BFE3
    jsr  WaitButtonPress            ; BFE6
    jsr  AllPartyDead               ; BFE9
    bcs  @skip3                     ; BFEC
    jsr  ClearBox10                    ; BFEE
    jsr  MessageBox10                    ; BFF1
    jsr  DrawEnemyNames                    ; BFF4
    jmp  BattleRound                ; BFF7

@skip3:
    jsr  ClearBox30                    ; BFFA
    jsr  MessageBox30                    ; BFFD
    jmp  BattleMain_Tail2                      ; C000

BattleMain_Tail:
    jsr  MateriaLevelUpAll                    ; C003
    jsr  RestoreParty                    ; C006
    jsr  ScreenOff                  ; C009
    lda  #$00                       ; C00C
    sta  $060E                      ; C00E
    sta  zp_random_battle           ; C011
    sta  enemy_invincible           ; C013
    jmp  StopSoundJmp_Tail                      ; C016

BattleMain_Tail2:
    jsr  ShowDefeatedMsg                    ; C019
    jsr  WaitButtonPress            ; C01C
    lda  #$00                       ; C01F
    sta  $0610                      ; C021
    jmp  BattleMain_Tail                      ; C024

BattleMain_Tail3:
    jsr  WaitNMI                    ; C027
    jsr  StopSoundJmp                    ; C02A
    jsr  WaitNMI                    ; C02D
    lda  #$08                       ; C030
    jsr  PlaySongJmp                    ; C032
    jsr  WaitNMI                    ; C035
    jsr  ShowVictoryMsg                    ; C038
    jsr  WaitButtonPress            ; C03B
    jsr  VictoryExpGil              ; C03E
    jsr  LevelUpAll                    ; C041
    jsr  DropRoll                   ; C044
    lda  #$FF                       ; C047
    sta  $0610                      ; C049
    jmp  BattleMain_Tail                      ; C04C

ShowDefeatedMsg:
    jsr  ClearMessageBox                    ; C04F
    lda  #$02                       ; C052
    sta  $0618                      ; C054
    lda  #$03                       ; C057
    sta  $0619                      ; C059
    lda  #$01                       ; C05C
    sta  $0A                        ; C05E
    lda  #$D0                       ; C060
    sta  $09                        ; C062
    lda  #$22                       ; C064
    sta  $0F                        ; C066
    lda  #$A4                       ; C068
    sta  $0E                        ; C06A
    lda  #$2B                       ; C06C
    sta  $69                        ; C06E
    lda  #$00                       ; C070
    sta  $6A                        ; C072
    jsr  MenuString                 ; C074
    jsr  WaitNMI                    ; C077
    lda  #$22                       ; C07A
    sta  $0F                        ; C07C
    lda  #$E4                       ; C07E
    sta  $0E                        ; C080
    lda  #$2C                       ; C082
    sta  $69                        ; C084
    lda  #$00                       ; C086
    sta  $6A                        ; C088
    jsr  MenuString                 ; C08A
    jsr  WaitNMI                    ; C08D
    rts                             ; C090

ShowVictoryMsg:
    jsr  ClearMessageBox                    ; C091
    lda  #$02                       ; C094
    sta  $0618                      ; C096
    lda  #$03                       ; C099
    sta  $0619                      ; C09B
    lda  #$01                       ; C09E
    sta  $0A                        ; C0A0
    lda  #$D0                       ; C0A2
    sta  $09                        ; C0A4
    lda  #$22                       ; C0A6
    sta  $0F                        ; C0A8
    lda  #$A4                       ; C0AA
    sta  $0E                        ; C0AC
    lda  #$32                       ; C0AE
    sta  $69                        ; C0B0
    lda  #<(MenuGroups)             ; C0B2
    sta  $6A                        ; C0B4
    jsr  MenuString                 ; C0B6
    jsr  WaitNMI                    ; C0B9
    rts                             ; C0BC

BattleRound:
    jsr  ClearActions                    ; C0BD
    jsr  PartyCommands              ; C0C0
    jsr  EnemyActions               ; C0C3
    jsr  SortTurns                  ; C0C6
    jsr  ExecuteTurns               ; C0C9
    jsr  RedrawBattleBoxes                    ; C0CC
    jmp  BattleRound                ; C0CF

; $6F1E = party slot choosing a command
PartyCommands:
    lda  #$00                       ; C0D2
@loop:
    sta  battle_actor               ; C0D4
    ldx  battle_actor               ; C0D7
    lda  party_ids,x                ; C0DA
    tax                             ; C0DD
    lda  char_hp_lo,x               ; C0DE
    ora  char_hp_hi,x               ; C0E1
    beq  @skip                      ; C0E4
@loop2:
    jsr  ActorStepLeft                    ; C0E6
    jsr  ResetCommandCursor                    ; C0E9
    php                             ; C0EC
    jsr  HideBattleCursor                    ; C0ED
    jsr  ActorStepBack                    ; C0F0
    plp                             ; C0F3
    bcc  @skip2                     ; C0F4
    jsr  DrawCommandIcon                    ; C0F6
@skip:
    lda  battle_actor               ; C0F9
    clc                             ; C0FC
    adc  #$01                       ; C0FD
    cmp  party_count                ; C0FF
    bcc  @loop                      ; C102
    ldx  #$05                       ; C104
    jsr  WaitXFrames                ; C106
    jsr  ClearBox30                    ; C109
    jsr  MessageBox30                    ; C10C
    rts                             ; C10F

@skip2:
    lda  battle_actor               ; C110
    beq  @loop                      ; C113
    sec                             ; C115
    sbc  #$01                       ; C116
    sta  battle_actor               ; C118
    ldx  battle_actor               ; C11B
    lda  party_ids,x                ; C11E
    tax                             ; C121
    lda  char_hp_lo,x               ; C122
    ora  char_hp_hi,x               ; C125
    beq  @skip2                     ; C128
    lda  battle_actor               ; C12A
    asl  a                          ; C12D
    asl  a                          ; C12E
    tax                             ; C12F
    inx                             ; C130
    lda  action_slots,x             ; C131
    cmp  #$02                       ; C134
    bne  @skip4                     ; C136
    inx                             ; C138
    lda  action_slots,x             ; C139
    bmi  @skip3                     ; C13C
    tax                             ; C13E
    inc  char_maxhp_hi+6,x          ; C13F
    bne  @skip4                     ; C142
@skip3:
    and  #$7F                       ; C144
    tax                             ; C146
    lda  weapon_use_hi+99,x         ; C147
    ora  #$80                       ; C14A
    sta  weapon_use_hi+99,x         ; C14C
@skip4:
    lda  battle_actor               ; C14F
    asl  a                          ; C152
    asl  a                          ; C153
    tax                             ; C154
    lda  #$FF                       ; C155
    sta  action_slots,x             ; C157
    sta  $6F98,x                    ; C15A
    sta  $6F99,x                    ; C15D
    sta  $6F9A,x                    ; C160
    jsr  ClearCommandIcon                    ; C163
    jmp  @loop2                     ; C166

DrawEnemyNames:
    lda  #$02                       ; C169
    sta  $0618                      ; C16B
    lda  #$03                       ; C16E
    sta  $0619                      ; C170
    lda  #$04                       ; C173
    sta  $0A                        ; C175
    lda  #$50                       ; C177
    sta  $09                        ; C179
    lda  #$22                       ; C17B
    sta  $0F                        ; C17D
    lda  #$84                       ; C17F
    sta  $0E                        ; C181
    ldx  #$00                       ; C183
@loop:
    lda  $0F                        ; C185
    pha                             ; C187
    lda  $0E                        ; C188
    pha                             ; C18A
    lda  #<(MenuGroups)             ; C18B
    sta  $6A                        ; C18D
    txa                             ; C18F
    clc                             ; C190
    adc  #$21                       ; C191
    sta  $69                        ; C193
    txa                             ; C195
    pha                             ; C196
    jsr  MenuString                 ; C197
    pla                             ; C19A
    tax                             ; C19B
    pla                             ; C19C
    clc                             ; C19D
    adc  #$40                       ; C19E
    sta  $0E                        ; C1A0
    pla                             ; C1A2
    adc  #$00                       ; C1A3
    sta  $0F                        ; C1A5
    inx                             ; C1A7
    cpx  #$04                       ; C1A8
    bcc  @loop                      ; C1AA
    jsr  WaitNMI                    ; C1AC
    rts                             ; C1AF

DrawBattleScreen:
    jsr  HideSprites                ; C1B0
    lda  #$05                       ; C1B3
    sta  $A9                        ; C1B5
    jsr  LoadFullScreen             ; C1B7
    lda  #$02                       ; C1BA
    sta  $0618                      ; C1BC
    lda  #$03                       ; C1BF
    sta  $0619                      ; C1C1
    jsr  LoadFontTiles                    ; C1C4
    jsr  DrawEnemies                    ; C1C7
    jsr  ListEnemyKinds                    ; C1CA
    jsr  DrawPartySprites                    ; C1CD
    jsr  DrawPartyNames                    ; C1D0
    jsr  DrawPartyHp                    ; C1D3
    jsr  ScreenOn                   ; C1D6
    rts                             ; C1D9

LoadFormation:
    lda  zp_random_battle           ; C1DA
    beq  @skip                      ; C1DC
    jmp  RandomEncounter            ; C1DE

@skip:
    lda  #$05                       ; C1E1
    sta  $0141                      ; C1E3
    lda  zp_cur_bank                ; C1E6
    sta  $0149                      ; C1E8
    lda  #>(Bank05Tables+2)         ; C1EB
    sta  $03                        ; C1ED
    lda  #<(Bank05Tables+2)         ; C1EF
    sta  $02                        ; C1F1
    ldy  #$00                       ; C1F3
    jsr  FarRead_Text               ; C1F5
    pha                             ; C1F8
    iny                             ; C1F9
    jsr  FarRead_Text               ; C1FA
    sta  $03                        ; C1FD
    pla                             ; C1FF
    sta  $02                        ; C200
    lda  #$00                       ; C202
    sta  $8D                        ; C204
    lda  zp_formation               ; C206
    asl  a                          ; C208
    rol  $8D                        ; C209
    asl  a                          ; C20B
    rol  $8D                        ; C20C
    pha                             ; C20E
    clc                             ; C20F
    adc  $02                        ; C210
    sta  $02                        ; C212
    lda  $03                        ; C214
    adc  $8D                        ; C216
    sta  $03                        ; C218
    pla                             ; C21A
    asl  a                          ; C21B
    rol  $8D                        ; C21C
    clc                             ; C21E
    adc  $02                        ; C21F
    sta  $02                        ; C221
    lda  $03                        ; C223
    adc  $8D                        ; C225
    sta  $03                        ; C227
    ldy  #$00                       ; C229
    jsr  FarRead_Text               ; C22B
    sta  $6F46                      ; C22E
    iny                             ; C231
    ldx  #$00                       ; C232
    jsr  FarRead_Text               ; C234
    beq  @skip3                     ; C237
    jsr  PartySlotOf                    ; C239
    inx                             ; C23C
    iny                             ; C23D
@loop:
    jsr  FarRead_Text               ; C23E
    beq  @skip2                     ; C241
    jsr  PartySlotOf                    ; C243
    inx                             ; C246
    iny                             ; C247
    cpy  #$04                       ; C248
    bne  @loop                      ; C24A
@skip2:
    stx  party_count                ; C24C
@skip3:
    lda  party_count                ; C24F
    cmp  #$04                       ; C252
    bcc  @skip4                     ; C254
    lda  #$03                       ; C256
    sta  party_count                ; C258
@skip4:
    ldy  #$04                       ; C25B
    ldx  #$00                       ; C25D
@loop2:
    jsr  FarRead_Text               ; C25F
    beq  @skip5                     ; C262
    sta  enemy_ids,x                ; C264
    inx                             ; C267
    iny                             ; C268
    cpy  #$08                       ; C269
    bne  @loop2                     ; C26B
@skip5:
    stx  enemy_count                ; C26D
    ldy  #$08                       ; C270
    ldx  #$00                       ; C272
@loop3:
    jsr  FarRead_Text               ; C274
    beq  @done                      ; C277
    sta  enemy_levels,x             ; C279
    inx                             ; C27C
    iny                             ; C27D
    cpy  #$0C                       ; C27E
    bne  @loop3                     ; C280
@done:
    rts                             ; C282

SaveParty:
    ldy  #$00                       ; C283
@loop:
    lda  party_ids,y                ; C285
    sta  $6F48,y                    ; C288
    iny                             ; C28B
    cpy  #$07                       ; C28C
    bne  @loop                      ; C28E
    lda  party_count                ; C290
    sta  $6F47                      ; C293
    rts                             ; C296

RestoreParty:
    ldy  #$00                       ; C297
@loop:
    lda  $6F48,y                    ; C299
    sta  party_ids,y                ; C29C
    iny                             ; C29F
    cpy  #$07                       ; C2A0
    bne  @loop                      ; C2A2
    lda  $6F47                      ; C2A4
    sta  party_count                ; C2A7
    rts                             ; C2AA

PartySlotOf:
    sec                             ; C2AB
    sbc  #$01                       ; C2AC
    sta  $8D                        ; C2AE
    tya                             ; C2B0
    pha                             ; C2B1
    ldy  #$00                       ; C2B2
@loop:
    lda  party_ids,y                ; C2B4
    cmp  $8D                        ; C2B7
    beq  @skip                      ; C2B9
    iny                             ; C2BB
    bne  @loop                      ; C2BC
@skip:
    stx  $8D                        ; C2BE
    cpy  $8D                        ; C2C0
    beq  @skip2                     ; C2C2
    lda  party_ids,x                ; C2C4
    pha                             ; C2C7
    lda  party_ids,y                ; C2C8
    sta  party_ids,x                ; C2CB
    pla                             ; C2CE
    sta  party_ids,y                ; C2CF
@skip2:
    pla                             ; C2D2
    tay                             ; C2D3
    rts                             ; C2D4

DrawPartyNames0:
    ldy  #$00                       ; C2D5
    beq  DrawPartyNames_Tail                      ; C2D7
DrawPartyNames:
    ldy  #$01                       ; C2D9
DrawPartyNames_Tail:
    lda  #$02                       ; C2DB
    sta  $0618                      ; C2DD
    lda  #$03                       ; C2E0
    sta  $0619                      ; C2E2
    lda  #$01                       ; C2E5
    sta  $0A                        ; C2E7
    lda  #$D0                       ; C2E9
    sta  $09                        ; C2EB
    lda  #$22                       ; C2ED
    sta  $0F                        ; C2EF
    lda  #$AC                       ; C2F1
    sta  $0E                        ; C2F3
    ldx  #$00                       ; C2F5
@loop:
    lda  $0F                        ; C2F7
    pha                             ; C2F9
    lda  $0E                        ; C2FA
    pha                             ; C2FC
    lda  party_ids,x                ; C2FD
    clc                             ; C300
    adc  #$1A                       ; C301
    sta  $69                        ; C303
    lda  #<(MenuGroups)             ; C305
    sta  $6A                        ; C307
    txa                             ; C309
    pha                             ; C30A
    tya                             ; C30B
    pha                             ; C30C
    beq  @skip                      ; C30D
    jsr  WaitNMI                    ; C30F
    jsr  MenuStringB                ; C312
    jmp  @skip2                     ; C315

@skip:
    jsr  MenuString                 ; C318
    jsr  WaitNMI                    ; C31B
@skip2:
    pla                             ; C31E
    tay                             ; C31F
    pla                             ; C320
    tax                             ; C321
    pla                             ; C322
    clc                             ; C323
    adc  #$40                       ; C324
    sta  $0E                        ; C326
    pla                             ; C328
    adc  #$00                       ; C329
    sta  $0F                        ; C32B
    inx                             ; C32D
    cpx  party_count                ; C32E
    bcc  @loop                      ; C331
    jsr  WaitNMI                    ; C333
    rts                             ; C336

ListEnemyKinds:
    lda  #$00                       ; C337
    sta  zp_num_lo                  ; C339
    sta  zp_num_mid                 ; C33B
    sta  zp_num_hi                  ; C33D
    ldy  #$00                       ; C33F
    ldx  #$00                       ; C341
@loop:
    lda  enemy_ids,x                ; C343
    cmp  zp_num_lo                  ; C346
    beq  @skip                      ; C348
    cmp  zp_num_mid                 ; C34A
    beq  @skip                      ; C34C
    cmp  zp_num_hi                  ; C34E
    beq  @skip                      ; C350
    sta  a:$8E,y                    ; C352
    iny                             ; C355
@skip:
    inx                             ; C356
    cpx  enemy_count                ; C357
    bcc  @loop                      ; C35A
    sty  $91                        ; C35C
    lda  #$04                       ; C35E
    sta  $0A                        ; C360
    lda  #$50                       ; C362
    sta  $09                        ; C364
    lda  #$22                       ; C366
    sta  $0F                        ; C368
    lda  #$A2                       ; C36A
    sta  $0E                        ; C36C
    ldx  #$00                       ; C36E
@loop2:
    lda  $0F                        ; C370
    pha                             ; C372
    lda  $0E                        ; C373
    pha                             ; C375
    lda  zp_num_lo,x                ; C376
    sta  $69                        ; C378
    lda  #$0A                       ; C37A
    sta  $6A                        ; C37C
    txa                             ; C37E
    pha                             ; C37F
    jsr  WaitNMI                    ; C380
    jsr  MenuStringB                ; C383
    pla                             ; C386
    tax                             ; C387
    pla                             ; C388
    clc                             ; C389
    adc  #$40                       ; C38A
    sta  $0E                        ; C38C
    pla                             ; C38E
    adc  #$00                       ; C38F
    sta  $0F                        ; C391
    inx                             ; C393
    cpx  $91                        ; C394
    bcc  @loop2                     ; C396
    jsr  WaitNMI                    ; C398
    rts                             ; C39B

DrawPartyHp:
    lda  #$01                       ; C39C
    sta  $0617                      ; C39E
    lda  #$F6                       ; C3A1
    sta  zp_fill_tile               ; C3A3
    lda  #$19                       ; C3A5
    sta  $0611                      ; C3A7
    lda  #$04                       ; C3AA
    sta  zp_num_width               ; C3AC
    lda  #$22                       ; C3AE
    sta  $0F                        ; C3B0
    lda  #$D5                       ; C3B2
    sta  $0E                        ; C3B4
    ldx  #$00                       ; C3B6
@loop:
    lda  $0F                        ; C3B8
    pha                             ; C3BA
    lda  $0E                        ; C3BB
    pha                             ; C3BD
    lda  party_ids,x                ; C3BE
    tay                             ; C3C1
    lda  char_hp_lo,y               ; C3C2
    sta  zp_num_lo                  ; C3C5
    lda  char_hp_hi,y               ; C3C7
    sta  zp_num_mid                 ; C3CA
    lda  #$00                       ; C3CC
    sta  zp_num_hi                  ; C3CE
    txa                             ; C3D0
    pha                             ; C3D1
    jsr  QueueNumber                    ; C3D2
    pla                             ; C3D5
    tax                             ; C3D6
    lda  $0E                        ; C3D7
    clc                             ; C3D9
    adc  #$04                       ; C3DA
    sta  $0E                        ; C3DC
    lda  $0F                        ; C3DE
    adc  #$00                       ; C3E0
    sta  $0F                        ; C3E2
    lda  party_ids,x                ; C3E4
    tay                             ; C3E7
    lda  char_maxhp_lo,y            ; C3E8
    sta  zp_num_lo                  ; C3EB
    lda  char_maxhp_hi,y            ; C3ED
    sta  zp_num_mid                 ; C3F0
    lda  #$00                       ; C3F2
    sta  zp_num_hi                  ; C3F4
    txa                             ; C3F6
    pha                             ; C3F7
    jsr  QueueNumberTile                    ; C3F8
    pla                             ; C3FB
    tax                             ; C3FC
    pla                             ; C3FD
    clc                             ; C3FE
    adc  #$40                       ; C3FF
    sta  $0E                        ; C401
    pla                             ; C403
    adc  #$00                       ; C404
    sta  $0F                        ; C406
    inx                             ; C408
    cpx  party_count                ; C409
    bcc  @loop                      ; C40C
    rts                             ; C40E

CommandCursor:
    lda  $6F96                      ; C40F
    asl  a                          ; C412
    tax                             ; C413
    lda  CommandCursorPos,x                    ; C414
    sta  zp_sprite_x                ; C417
    inx                             ; C419
    lda  CommandCursorPos,x                    ; C41A
    sta  zp_battle_cursor_y         ; C41D
    ldx  #$00                       ; C41F
    lda  #$A2                       ; C421
    jsr  DrawSprite2x2Y1                    ; C423
    rts                             ; C426

; by battle command $6F96 0-3: (x, y) of the cursor (tile A2): x 10, y A0-D0
CommandCursorPos:
    .byte $10,$A0                                               ; C427 command 0
    .byte $10,$B0                                               ; C429 command 1
    .byte $10,$C0                                               ; C42B command 2
    .byte $10,$D0                                               ; C42D command 3
ClearActions:
    ldx  #$00                       ; C42F
    lda  #$FF                       ; C431
@loop:
    sta  action_slots,x             ; C433
    inx                             ; C436
    cpx  #$24                       ; C437
    bcc  @loop                      ; C439
    rts                             ; C43B

TargetCursor:
    lda  $6FBC                      ; C43C
    asl  a                          ; C43F
    tax                             ; C440
    lda  TargetCursorPos,x                    ; C441
    sta  zp_sprite_x                ; C444
    inx                             ; C446
    lda  TargetCursorPos,x                    ; C447
    sta  zp_battle_cursor_y         ; C44A
    ldx  #$00                       ; C44C
    lda  #$A2                       ; C44E
    jsr  DrawSprite2x2Y1                    ; C450
    rts                             ; C453

; by enemy slot $6FBC 0-5: (x, y) of the target cursor: 10 40, 10 70, 40 40, 40 70, 70 40, 70 70 (layout 0's slot positions)
TargetCursorPos:
    .byte $10,$40                                               ; C454 slot 0
    .byte $10,$70                                               ; C456 slot 1
    .byte $40,$40                                               ; C458 slot 2
    .byte $40,$70                                               ; C45A slot 3
    .byte $70,$40                                               ; C45C slot 4
    .byte $70,$70                                               ; C45E slot 5
HideBattleCursor:
    ldx  #$00                       ; C460
    jsr  HideSpriteGroup            ; C462
    rts                             ; C465

PartyTargetCursor:
    lda  $6FBB                      ; C466
    asl  a                          ; C469
    tax                             ; C46A
    lda  PartyCursorPos,x                    ; C46B
    sta  zp_sprite_x                ; C46E
    inx                             ; C470
    lda  PartyCursorPos,x                    ; C471
    sta  zp_battle_cursor_y         ; C474
    ldx  #$00                       ; C476
    lda  #$A2                       ; C478
    jsr  DrawSprite2x2Y1                    ; C47A
    rts                             ; C47D

; by party member $6FBB 0-2: (x, y) of the cursor when picking a party target: A0 40, B0 60, C0 80
PartyCursorPos:
    .byte $A0,$40                                               ; C47E member 0
    .byte $B0,$60                                               ; C480 member 1
    .byte $C0,$80                                               ; C482 member 2
ResetCommandCursor:
    lda  #$00                       ; C484
    sta  $6F96                      ; C486
ResetCommandCursor_Loop:
    jsr  CommandCursor                    ; C489
    lda  #$00                       ; C48C
    sta  $DB                        ; C48E
    sta  $DC                        ; C490
ResetCommandCursor_Loop2:
    jsr  BlinkSprites00                    ; C492
    jsr  WaitNMI                    ; C495
    ldx  #$08                       ; C498
    lda  zp_joy_new                 ; C49A
@loop:
    lsr  a                          ; C49C
    bcs  @skip                      ; C49D
    dex                             ; C49F
    bne  @loop                      ; C4A0
    beq  ResetCommandCursor_Loop2                      ; C4A2
@skip:
    dex                             ; C4A4
    txa                             ; C4A5
    asl  a                          ; C4A6
    tax                             ; C4A7
    lda  ResetCommandCursorTable,x                    ; C4A8
    sta  $02                        ; C4AB
    inx                             ; C4AD
    lda  ResetCommandCursorTable,x                    ; C4AE
    sta  $03                        ; C4B1
    jmp  ($02)                      ; C4B3

ResetCommandCursorTable:
    .word ResetCommandCursorTable_00, ResetCommandCursorTable_01, ResetCommandCursorTable_02, ResetCommandCursorTable_02                                ; C4B6
    .word ResetCommandCursorTable_04, ResetCommandCursorTable_05, ResetCommandCursorTable_02, ResetCommandCursorTable_02                                ; C4BE
ResetCommandCursorTable_01:
    clc                             ; C4C6
    rts                             ; C4C7

ResetCommandCursorTable_02:
    jmp  ResetCommandCursor_Loop2                      ; C4C8

ResetCommandCursorTable_04:
    lda  $6F96                      ; C4CB
    sec                             ; C4CE
    sbc  #$01                       ; C4CF
    and  #$03                       ; C4D1
    sta  $6F96                      ; C4D3
    jmp  ResetCommandCursor_Loop                      ; C4D6

ResetCommandCursorTable_05:
    lda  $6F96                      ; C4D9
    clc                             ; C4DC
    adc  #$01                       ; C4DD
    and  #$03                       ; C4DF
    sta  $6F96                      ; C4E1
    jmp  ResetCommandCursor_Loop                      ; C4E4

ResetCommandCursorTable_00:
    lda  $6F96                      ; C4E7
    asl  a                          ; C4EA
    tax                             ; C4EB
    lda  ResetCommandCursorTable2,x                    ; C4EC
    sta  $02                        ; C4EF
    inx                             ; C4F1
    lda  ResetCommandCursorTable2,x                    ; C4F2
    sta  $03                        ; C4F5
    jmp  ($02)                      ; C4F7

ResetCommandCursorTable2:
    .word ResetCommandCursorTable2_00, ResetCommandCursorTable2_01, ResetCommandCursorTable2_02, ResetCommandCursorTable2_03                                ; C4FA
ResetCommandCursorTable2_00:
    jsr  FirstLivingEnemy                    ; C502
    bcc  ResetCommandCursor_Loop3                      ; C505
    lda  battle_actor               ; C507
    asl  a                          ; C50A
    asl  a                          ; C50B
    tax                             ; C50C
    lda  battle_actor               ; C50D
    sta  action_slots,x             ; C510
    inx                             ; C513
    lda  $6F96                      ; C514
    sta  action_slots,x             ; C517
    inx                             ; C51A
    inx                             ; C51B
    lda  $6FBB                      ; C51C
    sta  action_slots,x             ; C51F
    sec                             ; C522
    rts                             ; C523

ResetCommandCursor_Loop3:
    jmp  ResetCommandCursor_Loop                      ; C524

ResetCommandCursorTable2_01:
    jsr  ScreenOff                  ; C527
    lda  #$00                       ; C52A
    sta  $6F20                      ; C52C
    jsr  MagicMenu                    ; C52F
    php                             ; C532
    jsr  ScreenOff                  ; C533
    jsr  RedrawBattleScreen                    ; C536
    plp                             ; C539
    bcc  ResetCommandCursor_Loop3                      ; C53A
    lda  #$FF                       ; C53C
    sta  $6FBB                      ; C53E
    lda  $6F2C                      ; C541
    lsr  a                          ; C544
    bcs  @skip2                     ; C545
    lda  $6F2C                      ; C547
    lsr  a                          ; C54A
    lsr  a                          ; C54B
    bcc  @skip                      ; C54C
    jsr  ResetEnemyCursor                    ; C54E
    bcc  ResetCommandCursorTable2_01                      ; C551
    bcs  @skip2                     ; C553
@skip:
    jsr  FirstLivingEnemy                    ; C555
    bcc  ResetCommandCursorTable2_01                      ; C558
@skip2:
    lda  battle_actor               ; C55A
    asl  a                          ; C55D
    asl  a                          ; C55E
    tax                             ; C55F
    lda  battle_actor               ; C560
    sta  action_slots,x             ; C563
    inx                             ; C566
    lda  $6F96                      ; C567
    sta  action_slots,x             ; C56A
    inx                             ; C56D
    lda  sel_id                     ; C56E
    sta  action_slots,x             ; C571
    inx                             ; C574
    lda  $6FBB                      ; C575
    sta  action_slots,x             ; C578
    sec                             ; C57B
    rts                             ; C57C

ResetCommandCursorTable2_02:
    lda  #$00                       ; C57D
    sta  $6F42                      ; C57F
    sta  $6F43                      ; C582
    sta  $0613                      ; C585
@loop:
    jsr  ScreenOff                  ; C588
    jsr  ItemMenuPage                    ; C58B
    php                             ; C58E
    jsr  ScreenOff                  ; C58F
    jsr  RedrawBattleScreen                    ; C592
    plp                             ; C595
    bcc  ResetCommandCursor_Loop3                      ; C596
    lda  sel_id                     ; C598
    bmi  @skip                      ; C59B
    lda  #$FF                       ; C59D
    sta  $6FBB                      ; C59F
    lda  $6F25                      ; C5A2
    bne  @skip2                     ; C5A5
    lda  $6F26                      ; C5A7
    cmp  #$03                       ; C5AA
    beq  @skip2                     ; C5AC
@skip:
    lda  #$00                       ; C5AE
    sta  $6FBB                      ; C5B0
@loop2:
    jsr  ShowPartyTargetCursor                    ; C5B3
    bcc  @loop                      ; C5B6
    lda  sel_id                     ; C5B8
    bmi  @skip2                     ; C5BB
    lda  $6F26                      ; C5BD
    cmp  #$01                       ; C5C0
    bne  @skip2                     ; C5C2
    jsr  ScreenOff                  ; C5C4
    jsr  EtherPickSpell                    ; C5C7
    jsr  ScreenOff                  ; C5CA
    jsr  RedrawBattleScreen                    ; C5CD
    lda  $6F45                      ; C5D0
    beq  @loop2                     ; C5D3
@skip2:
    lda  battle_actor               ; C5D5
    asl  a                          ; C5D8
    asl  a                          ; C5D9
    tax                             ; C5DA
    lda  battle_actor               ; C5DB
    sta  action_slots,x             ; C5DE
    inx                             ; C5E1
    lda  $6F96                      ; C5E2
    sta  action_slots,x             ; C5E5
    inx                             ; C5E8
    lda  sel_id                     ; C5E9
    sta  action_slots,x             ; C5EC
    inx                             ; C5EF
    lda  $6FBB                      ; C5F0
    sta  action_slots,x             ; C5F3
    ldx  battle_actor               ; C5F6
    lda  $6F45                      ; C5F9
    sta  $6FBD,x                    ; C5FC
    lda  sel_id                     ; C5FF
    bmi  @skip3                     ; C602
    tax                             ; C604
    dec  char_maxhp_hi+6,x          ; C605
    sec                             ; C608
    rts                             ; C609

@skip3:
    and  #$7F                       ; C60A
    tax                             ; C60C
    lda  weapon_use_hi+99,x         ; C60D
    and  #$7F                       ; C610
    sta  weapon_use_hi+99,x         ; C612
    sec                             ; C615
    rts                             ; C616

ResetCommandCursorTable2_03:
    lda  battle_actor               ; C617
    asl  a                          ; C61A
    asl  a                          ; C61B
    tax                             ; C61C
    lda  battle_actor               ; C61D
    sta  action_slots,x             ; C620
    inx                             ; C623
    lda  $6F96                      ; C624
    sta  action_slots,x             ; C627
    sec                             ; C62A
    rts                             ; C62B

FirstLivingEnemy:
    lda  #$00                       ; C62C
    sta  $6FBB                      ; C62E
    sta  $6FBC                      ; C631
    ldx  enemy_count                ; C634
    dex                             ; C637
@loop:
    lda  enemy_hp_lo,x              ; C638
    ora  enemy_hp_hi,x              ; C63B
    bne  @skip                      ; C63E
    dex                             ; C640
    bpl  @loop                      ; C641
@skip:
    stx  $6FBB                      ; C643
FirstLivingEnemy_Loop:
    jsr  TargetFromEnemy                    ; C646
    jsr  TargetCursor                    ; C649
    lda  #$00                       ; C64C
    sta  $DB                        ; C64E
    sta  $DC                        ; C650
FirstLivingEnemy_Loop2:
    jsr  BlinkSprites00                    ; C652
    jsr  WaitNMI                    ; C655
    ldx  #$08                       ; C658
    lda  zp_joy_new                 ; C65A
@loop:
    lsr  a                          ; C65C
    bcs  @skip                      ; C65D
    dex                             ; C65F
    bne  @loop                      ; C660
    beq  FirstLivingEnemy_Loop2                      ; C662
@skip:
    dex                             ; C664
    txa                             ; C665
    asl  a                          ; C666
    tax                             ; C667
    lda  FirstLivingEnemyTable,x                    ; C668
    sta  $02                        ; C66B
    inx                             ; C66D
    lda  FirstLivingEnemyTable,x                    ; C66E
    sta  $03                        ; C671
    jmp  ($02)                      ; C673

FirstLivingEnemyTable:
    .word FirstLivingEnemyTable_00, FirstLivingEnemyTable_01, FirstLivingEnemyTable_02, FirstLivingEnemyTable_02                                ; C676
    .word FirstLivingEnemyTable_04, FirstLivingEnemyTable_05, FirstLivingEnemyTable_04, FirstLivingEnemyTable_05                                ; C67E
FirstLivingEnemyTable_00:
    jsr  HideBattleCursor                    ; C686
    sec                             ; C689
    rts                             ; C68A

FirstLivingEnemyTable_01:
    jsr  HideBattleCursor                    ; C68B
    clc                             ; C68E
    rts                             ; C68F

FirstLivingEnemyTable_02:
    jmp  FirstLivingEnemy_Loop2                      ; C690

FirstLivingEnemyTable_04:
    ldx  $6FBB                      ; C693
@loop:
    dex                             ; C696
    bpl  @skip                      ; C697
    ldx  enemy_count                ; C699
    dex                             ; C69C
@skip:
    lda  enemy_hp_lo,x              ; C69D
    ora  enemy_hp_hi,x              ; C6A0
    beq  @loop                      ; C6A3
    stx  $6FBB                      ; C6A5
    jmp  FirstLivingEnemy_Loop                      ; C6A8

FirstLivingEnemyTable_05:
    ldx  $6FBB                      ; C6AB
@loop:
    inx                             ; C6AE
    cpx  enemy_count                ; C6AF
    bcc  @skip                      ; C6B2
    ldx  #$00                       ; C6B4
@skip:
    lda  enemy_hp_lo,x              ; C6B6
    ora  enemy_hp_hi,x              ; C6B9
    beq  @loop                      ; C6BC
    stx  $6FBB                      ; C6BE
    jmp  FirstLivingEnemy_Loop                      ; C6C1

TargetFromEnemy:
    lda  $6F46                      ; C6C4
    cmp  #$01                       ; C6C7
    beq  @skip                      ; C6C9
    lda  $6FBB                      ; C6CB
    sta  $6FBC                      ; C6CE
    rts                             ; C6D1

@skip:
    lda  $6FBB                      ; C6D2
    beq  @skip2                     ; C6D5
    clc                             ; C6D7
    adc  #$01                       ; C6D8
@skip2:
    sta  $6FBC                      ; C6DA
    rts                             ; C6DD

RedrawBattleScreen:
    jsr  HideSprites                ; C6DE
    lda  #$05                       ; C6E1
    sta  $A9                        ; C6E3
    jsr  LoadFullScreen             ; C6E5
    lda  #$02                       ; C6E8
    sta  $0618                      ; C6EA
    lda  #$03                       ; C6ED
    sta  $0619                      ; C6EF
    jsr  LoadFontTiles                    ; C6F2
    jsr  DrawEnemies                    ; C6F5
    jsr  DrawPartySprites                    ; C6F8
    jsr  DrawActorForward                    ; C6FB
    jsr  DrawPartyNames                    ; C6FE
    jsr  DrawPartyHp                    ; C701
    jsr  DrawEnemyNames                    ; C704
    jsr  RedrawChosenCommands                    ; C707
    jsr  ScreenOn                   ; C70A
    rts                             ; C70D

ResetEnemyCursor:
    lda  #$00                       ; C70E
    sta  $6FBB                      ; C710
ShowPartyTargetCursor:
    jsr  PartyTargetCursor                    ; C713
    lda  #$00                       ; C716
    sta  $DB                        ; C718
    sta  $DC                        ; C71A
ShowEnemyCursor_Loop:
    jsr  BlinkSprites00                    ; C71C
    jsr  WaitNMI                    ; C71F
    ldx  #$08                       ; C722
    lda  zp_joy_new                 ; C724
@loop:
    lsr  a                          ; C726
    bcs  @skip                      ; C727
    dex                             ; C729
    bne  @loop                      ; C72A
    beq  ShowEnemyCursor_Loop                      ; C72C
@skip:
    dex                             ; C72E
    txa                             ; C72F
    asl  a                          ; C730
    tax                             ; C731
    lda  ShowEnemyCursorTable,x                    ; C732
    sta  $02                        ; C735
    inx                             ; C737
    lda  ShowEnemyCursorTable,x                    ; C738
    sta  $03                        ; C73B
    jmp  ($02)                      ; C73D

ShowEnemyCursorTable:
    .word ShowEnemyCursorTable_00, ShowEnemyCursorTable_01, ShowEnemyCursorTable_02, ShowEnemyCursorTable_02                                ; C740
    .word ShowEnemyCursorTable_04, ShowEnemyCursorTable_05, ShowEnemyCursorTable_02, ShowEnemyCursorTable_02                                ; C748
ShowEnemyCursorTable_00:
    jsr  HideBattleCursor                    ; C750
    sec                             ; C753
    rts                             ; C754

ShowEnemyCursorTable_01:
    jsr  HideBattleCursor                    ; C755
    clc                             ; C758
    rts                             ; C759

ShowEnemyCursorTable_02:
    jmp  ShowEnemyCursor_Loop                      ; C75A

ShowEnemyCursorTable_04:
    lda  party_count                ; C75D
    cmp  #$02                       ; C760
    bcc  ShowEnemyCursor_Loop                      ; C762
    lda  $6FBB                      ; C764
    sec                             ; C767
    sbc  #$01                       ; C768
    bpl  ShowEnemyCursor_Skip                      ; C76A
    lda  party_count                ; C76C
    sec                             ; C76F
    sbc  #$01                       ; C770
    jmp  ShowEnemyCursor_Skip                      ; C772

ShowEnemyCursorTable_05:
    lda  party_count                ; C775
    cmp  #$02                       ; C778
    bcc  ShowEnemyCursor_Loop                      ; C77A
    lda  $6FBB                      ; C77C
    clc                             ; C77F
    adc  #$01                       ; C780
    cmp  party_count                ; C782
    bcc  ShowEnemyCursor_Skip                      ; C785
    lda  #$00                       ; C787
ShowEnemyCursor_Skip:
    sta  $6FBB                      ; C789
    jmp  ShowPartyTargetCursor                    ; C78C

DrawCommandIcon:
    lda  battle_actor               ; C78F
    asl  a                          ; C792
    tax                             ; C793
    lda  CommandIconPos,x                    ; C794
    sta  $0F                        ; C797
    inx                             ; C799
    lda  CommandIconPos,x                    ; C79A
    sta  $0E                        ; C79D
    lda  $6F96                      ; C79F
    asl  a                          ; C7A2
    asl  a                          ; C7A3
    asl  a                          ; C7A4
    tay                             ; C7A5
    ldx  #$00                       ; C7A6
    lda  #$02                       ; C7A8
    sta  vram_queue,x               ; C7AA
    sta  $9D                        ; C7AD
    inx                             ; C7AF
@loop:
    lda  #$04                       ; C7B0
    sta  vram_queue,x               ; C7B2
    sta  $9C                        ; C7B5
    inx                             ; C7B7
    lda  $0F                        ; C7B8
    sta  vram_queue,x               ; C7BA
    inx                             ; C7BD
    lda  $0E                        ; C7BE
    sta  vram_queue,x               ; C7C0
    inx                             ; C7C3
@loop2:
    lda  CommandIconTiles,y                    ; C7C4
    sta  vram_queue,x               ; C7C7
    inx                             ; C7CA
    iny                             ; C7CB
    dec  $9C                        ; C7CC
    bne  @loop2                     ; C7CE
    lda  $0E                        ; C7D0
    clc                             ; C7D2
    adc  #$20                       ; C7D3
    sta  $0E                        ; C7D5
    lda  $0F                        ; C7D7
    adc  #$00                       ; C7D9
    sta  $0F                        ; C7DB
    dec  $9D                        ; C7DD
    bne  @loop                      ; C7DF
    lda  #$FF                       ; C7E1
    sta  zp_vram_queue_on           ; C7E3
    jsr  WaitNMI                    ; C7E5
    rts                             ; C7E8

; nametable address (hi, lo) of the command icon beside party member 0-2: 22BA, 22FA, 233A
CommandIconPos:
    .byte $22,$BA                                               ; C7E9 member 0
    .byte $22,$FA                                               ; C7EB member 1
    .byte $23,$3A                                               ; C7ED member 2
; 4 command icons ($6F96) x 8 tiles: 4 for the top row, then 4 for the bottom row
CommandIconTiles:
    .byte $45,$46,$49,$4A                                       ; C7EF command 0 top
    .byte $47,$48,$4B,$4C                                       ; C7F3 command 0 bottom
    .byte $4D,$4E,$51,$52                                       ; C7F7 command 1 top
    .byte $4F,$50,$53,$54                                       ; C7FB command 1 bottom
    .byte $55,$56,$59,$5A                                       ; C7FF command 2 top
    .byte $57,$58,$5B,$5C                                       ; C803 command 2 bottom
    .byte $5D,$5E,$61,$62                                       ; C807 command 3 top
    .byte $5F,$60,$63,$64                                       ; C80B command 3 bottom
ClearCommandIcon:
    lda  battle_actor               ; C80F
    asl  a                          ; C812
    tax                             ; C813
    lda  CommandIconPos,x                    ; C814
    sta  $0F                        ; C817
    inx                             ; C819
    lda  CommandIconPos,x                    ; C81A
    sta  $0E                        ; C81D
    ldx  #$01                       ; C81F
    lda  #$04                       ; C821
    sta  vram_queue,x               ; C823
    sta  $9C                        ; C826
    inx                             ; C828
    lda  $0F                        ; C829
    sta  vram_queue,x               ; C82B
    inx                             ; C82E
    lda  $0E                        ; C82F
    sta  vram_queue,x               ; C831
    inx                             ; C834
    lda  #$15                       ; C835
@loop:
    sta  vram_queue,x               ; C837
    inx                             ; C83A
    iny                             ; C83B
    dec  $9C                        ; C83C
    bne  @loop                      ; C83E
    lda  #$01                       ; C840
    sta  vram_queue                 ; C842
    lda  #$FF                       ; C845
    sta  zp_vram_queue_on           ; C847
    jsr  WaitNMI                    ; C849
    lda  $0E                        ; C84C
    clc                             ; C84E
    adc  #$20                       ; C84F
    sta  $0E                        ; C851
    lda  $0F                        ; C853
    adc  #$00                       ; C855
    sta  $0F                        ; C857
    lda  #$01                       ; C859
    sta  $0617                      ; C85B
    lda  #$F6                       ; C85E
    sta  zp_fill_tile               ; C860
    lda  #$04                       ; C862
    sta  zp_num_width               ; C864
    ldx  battle_actor               ; C866
    lda  party_ids,x                ; C869
    tay                             ; C86C
    lda  char_maxhp_lo,y            ; C86D
    sta  zp_num_lo                  ; C870
    lda  char_maxhp_hi,y            ; C872
    sta  zp_num_mid                 ; C875
    lda  #$00                       ; C877
    sta  zp_num_hi                  ; C879
    jsr  QueueNumber                    ; C87B
    rts                             ; C87E

RedrawChosenCommands:
    lda  $6F96                      ; C87F
    pha                             ; C882
    lda  battle_actor               ; C883
    pha                             ; C886
@loop:
    sec                             ; C887
    sbc  #$01                       ; C888
    bmi  @skip2                     ; C88A
    sta  battle_actor               ; C88C
    pha                             ; C88F
    asl  a                          ; C890
    asl  a                          ; C891
    tax                             ; C892
    lda  $6F98,x                    ; C893
    cmp  #$FF                       ; C896
    beq  @skip                      ; C898
    sta  $6F96                      ; C89A
    jsr  DrawCommandIcon                    ; C89D
@skip:
    pla                             ; C8A0
    jmp  @loop                      ; C8A1

@skip2:
    pla                             ; C8A4
    sta  battle_actor               ; C8A5
    pla                             ; C8A8
    sta  $6F96                      ; C8A9
    rts                             ; C8AC

EtherPickSpell:
    lda  battle_actor               ; C8AD
    pha                             ; C8B0
    lda  sel_id                     ; C8B1
    pha                             ; C8B4
    lda  $6F25                      ; C8B5
    pha                             ; C8B8
    lda  $6F26                      ; C8B9
    pha                             ; C8BC
    lda  $6F27                      ; C8BD
    pha                             ; C8C0
    lda  $0613                      ; C8C1
    pha                             ; C8C4
    lda  $6FBB                      ; C8C5
    sta  battle_actor               ; C8C8
    lda  #$01                       ; C8CB
    sta  $6F20                      ; C8CD
    jsr  MagicMenu                    ; C8D0
    bcs  @skip                      ; C8D3
    lda  #$00                       ; C8D5
    sta  $6F45                      ; C8D7
@skip:
    pla                             ; C8DA
    sta  $0613                      ; C8DB
    pla                             ; C8DE
    sta  $6F27                      ; C8DF
    pla                             ; C8E2
    sta  $6F26                      ; C8E3
    pla                             ; C8E6
    sta  $6F25                      ; C8E7
    pla                             ; C8EA
    sta  sel_id                     ; C8EB
    pla                             ; C8EE
    sta  battle_actor               ; C8EF
    rts                             ; C8F2

InitEnemies:
    lda  #$05                       ; C8F3
    sta  $0141                      ; C8F5
    lda  zp_cur_bank                ; C8F8
    sta  $0149                      ; C8FA
    lda  #>(Bank05Tables+6)         ; C8FD
    sta  $03                        ; C8FF
    lda  #<(Bank05Tables+6)         ; C901
    sta  $02                        ; C903
    ldy  #$00                       ; C905
    jsr  FarRead_Text               ; C907
    pha                             ; C90A
    iny                             ; C90B
    jsr  FarRead_Text               ; C90C
    sta  $03                        ; C90F
    pla                             ; C911
    sta  $02                        ; C912
    ldx  #$00                       ; C914
@loop:
    lda  $03                        ; C916
    pha                             ; C918
    lda  $02                        ; C919
    pha                             ; C91B
    lda  enemy_ids,x                ; C91C
    sec                             ; C91F
    sbc  #$01                       ; C920
    sta  stub_0400                  ; C922
    lda  #$0E                       ; C925
    sta  $0402                      ; C927
    lda  #$00                       ; C92A
    sta  $0401                      ; C92C
    sta  $0403                      ; C92F
    jsr  Mul16                      ; C932
    lda  $02                        ; C935
    clc                             ; C937
    adc  stub_0400                  ; C938
    sta  $02                        ; C93B
    lda  $03                        ; C93D
    adc  $0401                      ; C93F
    sta  $03                        ; C942
    ldy  #$00                       ; C944
    jsr  FarRead_Text               ; C946
    sta  zp_num_lo                  ; C949
    iny                             ; C94B
    jsr  FarRead_Text               ; C94C
    sta  zp_num_mid                 ; C94F
    lda  enemy_levels,x             ; C951
    sta  zp_num_hi                  ; C954
    jsr  CalcStat                   ; C956
    lda  zp_num_lo                  ; C959
    clc                             ; C95B
    adc  zp_num_hi                  ; C95C
    sta  zp_num_lo                  ; C95E
    lda  zp_num_mid                 ; C960
    adc  #$00                       ; C962
    sta  zp_num_mid                 ; C964
    lda  zp_num_lo                  ; C966
    clc                             ; C968
    adc  #$05                       ; C969
    sta  zp_num_lo                  ; C96B
    lda  zp_num_mid                 ; C96D
    adc  #$00                       ; C96F
    sta  zp_num_mid                 ; C971
    lda  zp_num_lo                  ; C973
    sta  enemy_hp_lo,x              ; C975
    sta  $6F68,x                    ; C978
    lda  zp_num_mid                 ; C97B
    sta  enemy_hp_hi,x              ; C97D
    sta  $6F6E,x                    ; C980
    ldy  #$0A                       ; C983
    jsr  FarRead_Text               ; C985
    sta  zp_num_lo                  ; C988
    iny                             ; C98A
    jsr  FarRead_Text               ; C98B
    sta  zp_num_mid                 ; C98E
    jsr  CalcStat                   ; C990
    lda  zp_num_lo                  ; C993
    sta  $6F7C,x                    ; C995
    lda  zp_num_mid                 ; C998
    sta  $6F82,x                    ; C99A
    pla                             ; C99D
    sta  $02                        ; C99E
    pla                             ; C9A0
    sta  $03                        ; C9A1
    inx                             ; C9A3
    cpx  enemy_count                ; C9A4
    bcs  @done                      ; C9A7
    jmp  @loop                      ; C9A9

@done:
    rts                             ; C9AC

EnemyActions:
    lda  #$00                       ; C9AD
@loop:
    sta  $6FC0                      ; C9AF
    ldx  $6FC0                      ; C9B2
    lda  enemy_hp_lo,x              ; C9B5
    ora  enemy_hp_hi,x              ; C9B8
    beq  @skip                      ; C9BB
    jsr  EnemyPickAction                    ; C9BD
@skip:
    lda  $6FC0                      ; C9C0
    clc                             ; C9C3
    adc  #$01                       ; C9C4
    cmp  enemy_count                ; C9C6
    bcc  @loop                      ; C9C9
    rts                             ; C9CB

EnemyPickAction:
    lda  #$64                       ; C9CC
    sta  zp_math_a_lo               ; C9CE
    lda  #$00                       ; C9D0
    sta  zp_math_a_hi               ; C9D2
    jsr  Rand                       ; C9D4
    lda  zp_math_a_lo               ; C9D7
    cmp  #$2D                       ; C9D9
    bcc  @skip                      ; C9DB
    lda  #$00                       ; C9DD
    beq  @skip4                     ; C9DF
@skip:
    cmp  #$1E                       ; C9E1
    bcc  @skip2                     ; C9E3
    lda  #$01                       ; C9E5
    bne  @skip4                     ; C9E7
@skip2:
    cmp  #$0F                       ; C9E9
    bcc  @skip3                     ; C9EB
    lda  #$02                       ; C9ED
    bne  @skip4                     ; C9EF
@skip3:
    lda  #$03                       ; C9F1
@skip4:
    pha                             ; C9F3
    lda  $6FC0                      ; C9F4
    clc                             ; C9F7
    adc  #$03                       ; C9F8
    asl  a                          ; C9FA
    asl  a                          ; C9FB
    tax                             ; C9FC
    lda  $6FC0                      ; C9FD
    clc                             ; CA00
    adc  #$03                       ; CA01
    sta  action_slots,x             ; CA03
    inx                             ; CA06
    pla                             ; CA07
    pha                             ; CA08
    beq  @skip5                     ; CA09
    lda  #$01                       ; CA0B
@skip5:
    sta  action_slots,x             ; CA0D
    inx                             ; CA10
    pla                             ; CA11
    sta  action_slots,x             ; CA12
    inx                             ; CA15
    jsr  RandLivingParty            ; CA16
    sta  action_slots,x             ; CA19
    rts                             ; CA1C

RandLivingParty:
    lda  party_count                ; CA1D
    cmp  #$02                       ; CA20
    bcs  @skip                      ; CA22
    lda  #$00                       ; CA24
    rts                             ; CA26

@skip:
    lda  party_count                ; CA27
    sta  zp_math_a_lo               ; CA2A
    lda  #$00                       ; CA2C
    sta  zp_math_a_hi               ; CA2E
    jsr  Rand                       ; CA30
    txa                             ; CA33
    pha                             ; CA34
    ldy  zp_math_a_lo               ; CA35
@loop:
    lda  party_ids,y                ; CA37
    tax                             ; CA3A
    lda  char_hp_lo,x               ; CA3B
    ora  char_hp_hi,x               ; CA3E
    bne  @skip2                     ; CA41
    iny                             ; CA43
    cpy  party_count                ; CA44
    bcc  @loop                      ; CA47
    ldy  #$00                       ; CA49
    beq  @loop                      ; CA4B
@skip2:
    pla                             ; CA4D
    tax                             ; CA4E
    tya                             ; CA4F
    rts                             ; CA50

SortTurns:
    lda  #$00                       ; CA51
    sta  $9C                        ; CA53
@loop:
    lda  $9C                        ; CA55
    sta  $92                        ; CA57
    jsr  ActionSpeed                    ; CA59
    lda  zp_num_lo                  ; CA5C
    sta  zp_num_hi                  ; CA5E
    lda  zp_num_mid                 ; CA60
    sta  $91                        ; CA62
    lda  $9C                        ; CA64
    clc                             ; CA66
    adc  #$01                       ; CA67
    sta  $9D                        ; CA69
@loop2:
    lda  $9D                        ; CA6B
    jsr  ActionSpeed                    ; CA6D
    lda  zp_num_hi                  ; CA70
    sec                             ; CA72
    sbc  zp_num_lo                  ; CA73
    lda  $91                        ; CA75
    sbc  zp_num_mid                 ; CA77
    bcs  @skip                      ; CA79
    lda  zp_num_lo                  ; CA7B
    sta  zp_num_hi                  ; CA7D
    lda  zp_num_mid                 ; CA7F
    sta  $91                        ; CA81
    lda  $9D                        ; CA83
    sta  $92                        ; CA85
@skip:
    inc  $9D                        ; CA87
    lda  $9D                        ; CA89
    cmp  #$09                       ; CA8B
    bcc  @loop2                     ; CA8D
    lda  $9C                        ; CA8F
    cmp  $92                        ; CA91
    beq  @skip2                     ; CA93
    jsr  SwapActions                    ; CA95
@skip2:
    inc  $9C                        ; CA98
    lda  $9C                        ; CA9A
    cmp  #$08                       ; CA9C
    bcc  @loop                      ; CA9E
    rts                             ; CAA0

SwapActions:
    lda  $9C                        ; CAA1
    asl  a                          ; CAA3
    asl  a                          ; CAA4
    tax                             ; CAA5
    lda  $92                        ; CAA6
    asl  a                          ; CAA8
    asl  a                          ; CAA9
    tay                             ; CAAA
    lda  action_slots,x             ; CAAB
    pha                             ; CAAE
    lda  action_slots,y             ; CAAF
    sta  action_slots,x             ; CAB2
    pla                             ; CAB5
    sta  action_slots,y             ; CAB6
    inx                             ; CAB9
    iny                             ; CABA
    lda  action_slots,x             ; CABB
    pha                             ; CABE
    lda  action_slots,y             ; CABF
    sta  action_slots,x             ; CAC2
    pla                             ; CAC5
    sta  action_slots,y             ; CAC6
    inx                             ; CAC9
    iny                             ; CACA
    lda  action_slots,x             ; CACB
    pha                             ; CACE
    lda  action_slots,y             ; CACF
    sta  action_slots,x             ; CAD2
    pla                             ; CAD5
    sta  action_slots,y             ; CAD6
    inx                             ; CAD9
    iny                             ; CADA
    lda  action_slots,x             ; CADB
    pha                             ; CADE
    lda  action_slots,y             ; CADF
    sta  action_slots,x             ; CAE2
    pla                             ; CAE5
    sta  action_slots,y             ; CAE6
    rts                             ; CAE9

ActionSpeed:
    asl  a                          ; CAEA
    asl  a                          ; CAEB
    tax                             ; CAEC
    lda  action_slots,x             ; CAED
    cmp  #$FF                       ; CAF0
    beq  @skip2                     ; CAF2
    cmp  #$03                       ; CAF4
    bcs  @skip                      ; CAF6
    tax                             ; CAF8
    lda  $6F37,x                    ; CAF9
    sta  zp_num_lo                  ; CAFC
    lda  $6F3A,x                    ; CAFE
    sta  zp_num_mid                 ; CB01
    rts                             ; CB03

@skip:
    sbc  #$03                       ; CB04
    tax                             ; CB06
    lda  $6F7C,x                    ; CB07
    sta  zp_num_lo                  ; CB0A
    lda  $6F82,x                    ; CB0C
    sta  zp_num_mid                 ; CB0F
    rts                             ; CB11

@skip2:
    lda  #$00                       ; CB12
    sta  zp_num_lo                  ; CB14
    sta  zp_num_mid                 ; CB16
    rts                             ; CB18

MessageBox10:
    lda  #$0A                       ; CB19
    sta  zp_num_lo                  ; CB1B
    lda  MsgBox10PtrLo                      ; CB1D
    sta  $02                        ; CB20
    lda  MsgBox10PtrHi                      ; CB22
    sta  $03                        ; CB25
    bne  MessageBox20_Tail                      ; CB27
MessageBox30:
    lda  #$1E                       ; CB29
    sta  zp_num_lo                  ; CB2B
    lda  MsgBox30PtrLo                      ; CB2D
    sta  $02                        ; CB30
    lda  MsgBox30PtrHi                      ; CB32
    sta  $03                        ; CB35
    bne  MessageBox20_Tail                      ; CB37
MessageBox20:
    lda  #$14                       ; CB39
    sta  zp_num_lo                  ; CB3B
    lda  MsgBox20PtrLo                      ; CB3D
    sta  $02                        ; CB40
    lda  MsgBox20PtrHi                      ; CB42
    sta  $03                        ; CB45
    lda  #$22                       ; CB47
    sta  $0F                        ; CB49
    lda  #$6B                       ; CB4B
    sta  $0E                        ; CB4D
    bne  MessageBox20_Skip                      ; CB4F
MessageBox20_Tail:
    lda  #$22                       ; CB51
    sta  $0F                        ; CB53
    lda  #$61                       ; CB55
    sta  $0E                        ; CB57
MessageBox20_Skip:
    lda  #$05                       ; CB59
    sta  $9C                        ; CB5B
@loop:
    ldx  #$01                       ; CB5D
    lda  zp_num_lo                  ; CB5F
    sta  $9D                        ; CB61
    sta  vram_queue,x               ; CB63
    inx                             ; CB66
    lda  $0F                        ; CB67
    sta  vram_queue,x               ; CB69
    inx                             ; CB6C
    lda  $0E                        ; CB6D
    sta  vram_queue,x               ; CB6F
    inx                             ; CB72
    ldy  #$00                       ; CB73
@loop2:
    lda  ($02),y                    ; CB75
    sta  vram_queue,x               ; CB77
    inx                             ; CB7A
    iny                             ; CB7B
    dec  $9D                        ; CB7C
    bne  @loop2                     ; CB7E
    lda  $0E                        ; CB80
    clc                             ; CB82
    adc  #$20                       ; CB83
    sta  $0E                        ; CB85
    lda  $0F                        ; CB87
    adc  #$00                       ; CB89
    sta  $0F                        ; CB8B
    lda  $02                        ; CB8D
    clc                             ; CB8F
    adc  zp_num_lo                  ; CB90
    sta  $02                        ; CB92
    lda  $03                        ; CB94
    adc  #$00                       ; CB96
    sta  $03                        ; CB98
    lda  zp_num_lo                  ; CB9A
    sta  $9D                        ; CB9C
    sta  vram_queue,x               ; CB9E
    inx                             ; CBA1
    lda  $0F                        ; CBA2
    sta  vram_queue,x               ; CBA4
    inx                             ; CBA7
    lda  $0E                        ; CBA8
    sta  vram_queue,x               ; CBAA
    inx                             ; CBAD
    ldy  #$00                       ; CBAE
@loop3:
    lda  ($02),y                    ; CBB0
    sta  vram_queue,x               ; CBB2
    inx                             ; CBB5
    iny                             ; CBB6
    dec  $9D                        ; CBB7
    bne  @loop3                     ; CBB9
    lda  #$02                       ; CBBB
    sta  vram_queue                 ; CBBD
    lda  #$FF                       ; CBC0
    sta  zp_vram_queue_on           ; CBC2
    jsr  WaitNMI                    ; CBC4
    lda  $0E                        ; CBC7
    clc                             ; CBC9
    adc  #$20                       ; CBCA
    sta  $0E                        ; CBCC
    lda  $0F                        ; CBCE
    adc  #$00                       ; CBD0
    sta  $0F                        ; CBD2
    lda  $02                        ; CBD4
    clc                             ; CBD6
    adc  zp_num_lo                  ; CBD7
    sta  $02                        ; CBD9
    lda  $03                        ; CBDB
    adc  #$00                       ; CBDD
    sta  $03                        ; CBDF
    dec  $9C                        ; CBE1
    beq  @done                      ; CBE3
    jmp  @loop                      ; CBE5

@done:
    rts                             ; CBE8

MsgBox10PtrLo:
    .byte <(MsgBox10Tiles)                                                  ; CBE9
MsgBox10PtrHi:
    .byte >(MsgBox10Tiles)                                                  ; CBEA
MsgBox30PtrLo:
    .byte <(MsgBox30Tiles)                                                  ; CBEB
MsgBox30PtrHi:
    .byte >(MsgBox30Tiles)                                                  ; CBEC
MsgBox20PtrLo:
    .byte <(MsgBox20Tiles)                                                  ; CBED
MsgBox20PtrHi:
    .byte >(MsgBox20Tiles)                                                  ; CBEE
MsgBox10Tiles:
    .byte $11,$12,$12,$12,$12,$12,$12,$12,$12,$13,$14,$15,$15,$15,$15,$15; CBEF
    .byte $15,$15,$15,$16,$14,$15,$15,$15,$15,$15,$15,$15,$15,$16,$14,$15; CBFF
    .byte $15,$15,$15,$15,$15,$15,$15,$16,$14,$15,$15,$15,$15,$15,$15,$15; CC0F
    .byte $15,$16,$14,$15,$15,$15,$15,$15,$15,$15,$15,$16,$14,$15,$15,$15; CC1F
    .byte $15,$15,$15,$15,$15,$16,$14,$15,$15,$15,$15,$15,$15,$15,$15,$16; CC2F
    .byte $14,$15,$15,$15,$15,$15,$15,$15,$15,$16,$1A,$1B,$1B,$1B,$1B,$1B; CC3F
    .byte $1B,$1B,$1B,$1C                                           ; CC4F
MsgBox30Tiles:
    .byte $11,$12,$12,$12,$12,$12,$12,$12,$12,$12,$12,$12,$12,$12,$12,$12; CC53
    .byte $12,$12,$12,$12,$12,$12,$12,$12,$12,$12,$12,$12,$12,$13,$14,$15; CC63
    .res 27, $15                                                    ; CC73
    .byte $16,$14,$15,$15,$15,$15,$15,$15,$15,$15,$15,$15,$15,$15,$15,$15; CC8E
    .byte $15,$15,$15,$15,$15,$15,$15,$15,$15,$15,$15,$15,$15,$15,$16,$14; CC9E
    .res 28, $15                                                    ; CCAE
    .byte $16,$14,$15,$15,$15,$15,$15,$15,$15,$15,$15,$15,$15,$15,$15,$15; CCCA
    .byte $15,$15,$15,$15,$15,$15,$15,$15,$15,$15,$15,$15,$15,$15,$16,$14; CCDA
    .res 28, $15                                                    ; CCEA
    .byte $16,$14,$15,$15,$15,$15,$15,$15,$15,$15,$15,$15,$15,$15,$15,$15; CD06
    .byte $15,$15,$15,$15,$15,$15,$15,$15,$15,$15,$15,$15,$15,$15,$16,$14; CD16
    .res 28, $15                                                    ; CD26
    .byte $16,$14,$15,$15,$15,$15,$15,$15,$15,$15,$15,$15,$15,$15,$15,$15; CD42
    .byte $15,$15,$15,$15,$15,$15,$15,$15,$15,$15,$15,$15,$15,$15,$16,$1A; CD52
    .res 28, $1B                                                    ; CD62
    .byte $1C                                                       ; CD7E
MsgBox20Tiles:
    .byte $11,$0E,$0F,$10,$09,$12,$12,$12,$12,$12,$17,$18,$12,$12,$12,$12; CD7F
    .byte $12,$12,$12,$13,$14,$15,$15,$15,$15,$15,$15,$15,$15,$15,$15,$15; CD8F
    .byte $15,$15,$15,$15,$15,$15,$15,$16,$14,$15,$15,$15,$15,$15,$15,$15; CD9F
    .byte $15,$15,$15,$15,$15,$15,$15,$15,$15,$15,$15,$16,$14,$15,$15,$15; CDAF
    .byte $15,$15,$15,$15,$15,$15,$15,$15,$15,$15,$15,$15,$15,$15,$15,$16; CDBF
    .byte $14,$15,$15,$15,$15,$15,$15,$15,$15,$15,$15,$15,$15,$15,$15,$15; CDCF
    .byte $15,$15,$15,$16,$14,$15,$15,$15,$15,$15,$15,$15,$15,$15,$15,$15; CDDF
    .byte $15,$15,$15,$15,$15,$15,$15,$16,$14,$15,$15,$15,$15,$15,$15,$15; CDEF
    .byte $15,$15,$15,$15,$15,$15,$15,$15,$15,$15,$15,$16,$14,$15,$15,$15; CDFF
    .byte $15,$15,$15,$15,$15,$15,$15,$15,$15,$15,$15,$15,$15,$15,$15,$16; CE0F
    .byte $14,$15,$15,$15,$15,$15,$15,$15,$15,$15,$15,$15,$15,$15,$15,$15; CE1F
    .byte $15,$15,$15,$16,$1A,$1B,$1B,$1B,$1B,$1B,$1B,$1B,$1B,$1B,$1B,$1B; CE2F
    .byte $1B,$1B,$1B,$1B,$1B,$1B,$1B,$1C                           ; CE3F
ClearBox10:
    lda  #$0A                       ; CE47
    sta  rect_w                     ; CE49
    bne  ClearBox30_Tail                      ; CE4C
ClearBox30:
    lda  #$1E                       ; CE4E
    sta  rect_w                     ; CE50
ClearBox30_Tail:
    lda  #$23                       ; CE53
    sta  rect_ppu_hi                ; CE55
    lda  #$61                       ; CE58
    sta  rect_ppu_lo                ; CE5A
    lda  #$02                       ; CE5D
    sta  rect_h                     ; CE5F
    lda  #$00                       ; CE62
    sta  zp_fill_tile               ; CE64
    lda  #$05                       ; CE66
@loop:
    pha                             ; CE68
    jsr  FillTileRect               ; CE69
    lda  rect_ppu_lo                ; CE6C
    sec                             ; CE6F
    sbc  #$40                       ; CE70
    sta  rect_ppu_lo                ; CE72
    lda  rect_ppu_hi                ; CE75
    sbc  #$00                       ; CE78
    sta  rect_ppu_hi                ; CE7A
    pla                             ; CE7D
    sec                             ; CE7E
    sbc  #$01                       ; CE7F
    bne  @loop                      ; CE81
    rts                             ; CE83

InitPartySpeed:
    lda  #$05                       ; CE84
    sta  $0141                      ; CE86
    lda  zp_cur_bank                ; CE89
    sta  $0149                      ; CE8B
    lda  #>(Bank05Tables+6)         ; CE8E
    sta  $03                        ; CE90
    lda  #<(Bank05Tables+6)         ; CE92
    sta  $02                        ; CE94
    ldy  #$00                       ; CE96
    jsr  FarRead_Text               ; CE98
    pha                             ; CE9B
    iny                             ; CE9C
    jsr  FarRead_Text               ; CE9D
    sta  $03                        ; CEA0
    pla                             ; CEA2
    sta  $02                        ; CEA3
    ldx  #$00                       ; CEA5
@loop:
    lda  $03                        ; CEA7
    pha                             ; CEA9
    lda  $02                        ; CEAA
    pha                             ; CEAC
    lda  party_ids,x                ; CEAD
    sta  stub_0400                  ; CEB0
    lda  #$0E                       ; CEB3
    sta  $0402                      ; CEB5
    lda  #$00                       ; CEB8
    sta  $0401                      ; CEBA
    sta  $0403                      ; CEBD
    jsr  Mul16                      ; CEC0
    lda  $02                        ; CEC3
    clc                             ; CEC5
    adc  stub_0400                  ; CEC6
    sta  $02                        ; CEC9
    lda  $03                        ; CECB
    adc  $0401                      ; CECD
    sta  $03                        ; CED0
    lda  party_ids,x                ; CED2
    tay                             ; CED5
    lda  char_level,y               ; CED6
    sta  zp_num_hi                  ; CED9
    ldy  #$0A                       ; CEDB
    jsr  FarRead_Text               ; CEDD
    sta  zp_num_lo                  ; CEE0
    iny                             ; CEE2
    jsr  FarRead_Text               ; CEE3
    sta  zp_num_mid                 ; CEE6
    jsr  CalcStat                   ; CEE8
    lda  zp_num_lo                  ; CEEB
    sta  $6F37,x                    ; CEED
    lda  zp_num_mid                 ; CEF0
    sta  $6F3A,x                    ; CEF2
    txa                             ; CEF5
    pha                             ; CEF6
    lda  party_ids,x                ; CEF7
    tax                             ; CEFA
    jsr  SumEquipBonus              ; CEFB
    pla                             ; CEFE
    tax                             ; CEFF
    lda  $6F37,x                    ; CF00
    clc                             ; CF03
    adc  $040A                      ; CF04
    sta  $6F37,x                    ; CF07
    lda  $6F3A,x                    ; CF0A
    adc  $040B                      ; CF0D
    sta  $6F3A,x                    ; CF10
    pla                             ; CF13
    sta  $02                        ; CF14
    pla                             ; CF16
    sta  $03                        ; CF17
    inx                             ; CF19
    cpx  party_count                ; CF1A
    bcc  @loop                      ; CF1D
    rts                             ; CF1F

SumEquipBonus:
    lda  #$00                       ; CF20
    sta  stub_0400                  ; CF22
    sta  $0401                      ; CF25
    sta  $0402                      ; CF28
    sta  $0403                      ; CF2B
    sta  $0404                      ; CF2E
    sta  $0405                      ; CF31
    sta  $0406                      ; CF34
    sta  $0407                      ; CF37
    sta  $0408                      ; CF3A
    sta  $0409                      ; CF3D
    sta  $040A                      ; CF40
    sta  $040B                      ; CF43
    lda  helmet,x                   ; CF46
    beq  @skip                      ; CF49
    sta  sel_id                     ; CF4B
    lda  #$00                       ; CF4E
    sta  sel_slot                   ; CF50
    jsr  LoadEquip                  ; CF53
    jsr  AddEquipToStats                    ; CF56
@skip:
    lda  armor,x                    ; CF59
    beq  @skip2                     ; CF5C
    sta  sel_id                     ; CF5E
    lda  #$01                       ; CF61
    sta  sel_slot                   ; CF63
    jsr  LoadEquip                  ; CF66
    jsr  AddEquipToStats                    ; CF69
@skip2:
    lda  arm,x                      ; CF6C
    beq  @skip3                     ; CF6F
    sta  sel_id                     ; CF71
    lda  #$02                       ; CF74
    sta  sel_slot                   ; CF76
    jsr  LoadEquip                  ; CF79
    jsr  AddEquipToStats                    ; CF7C
@skip3:
    lda  accessory,x                ; CF7F
    beq  @skip4                     ; CF82
    sta  sel_id                     ; CF84
    lda  #$03                       ; CF87
    sta  sel_slot                   ; CF89
    jsr  LoadEquip                  ; CF8C
    jsr  AddEquipToStats                    ; CF8F
@skip4:
    lda  bonus_hp,x                 ; CF92
    beq  @skip5                     ; CF95
    sta  $6F25                      ; CF97
    pha                             ; CF9A
    lda  #$00                       ; CF9B
    sta  $6F26                      ; CF9D
    asl  $6F25                      ; CFA0
    rol  $6F26                      ; CFA3
    asl  $6F25                      ; CFA6
    rol  $6F26                      ; CFA9
    pla                             ; CFAC
    clc                             ; CFAD
    adc  $6F25                      ; CFAE
    sta  $6F25                      ; CFB1
    lda  $6F26                      ; CFB4
    adc  #$00                       ; CFB7
    sta  $6F26                      ; CFB9
    lda  stub_0400                  ; CFBC
    clc                             ; CFBF
    adc  $6F25                      ; CFC0
    sta  stub_0400                  ; CFC3
    lda  $0401                      ; CFC6
    adc  $6F26                      ; CFC9
    sta  $0401                      ; CFCC
@skip5:
    lda  bonus_attack,x             ; CFCF
    beq  @skip6                     ; CFD2
    clc                             ; CFD4
    adc  $0402                      ; CFD5
    sta  $0402                      ; CFD8
    lda  $0403                      ; CFDB
    adc  #$00                       ; CFDE
    sta  $0403                      ; CFE0
@skip6:
    lda  bonus_defense,x            ; CFE3
    beq  @skip7                     ; CFE6
    clc                             ; CFE8
    adc  $0404                      ; CFE9
    sta  $0404                      ; CFEC
    lda  $0405                      ; CFEF
    adc  #$00                       ; CFF2
    sta  $0405                      ; CFF4
@skip7:
    lda  bonus_magic_attack,x       ; CFF7
    beq  @skip8                     ; CFFA
    clc                             ; CFFC
    adc  $0406                      ; CFFD
    sta  $0406                      ; D000
    lda  $0407                      ; D003
    adc  #$00                       ; D006
    sta  $0407                      ; D008
@skip8:
    lda  bonus_magic_defense,x      ; D00B
    beq  @skip9                     ; D00E
    clc                             ; D010
    adc  $0408                      ; D011
    sta  $0408                      ; D014
    lda  $0409                      ; D017
    adc  #$00                       ; D01A
    sta  $0409                      ; D01C
@skip9:
    lda  bonus_speed,x              ; D01F
    beq  @done                      ; D022
    clc                             ; D024
    adc  $040A                      ; D025
    sta  $040A                      ; D028
    lda  $040B                      ; D02B
    adc  #$00                       ; D02E
    sta  $040B                      ; D030
@done:
    rts                             ; D033

AddEquipToStats:
    lda  stub_0400                  ; D034
    clc                             ; D037
    adc  $6F25                      ; D038
    sta  stub_0400                  ; D03B
    lda  $0401                      ; D03E
    adc  #$00                       ; D041
    sta  $0401                      ; D043
    lda  $0402                      ; D046
    clc                             ; D049
    adc  $6F26                      ; D04A
    sta  $0402                      ; D04D
    lda  $0403                      ; D050
    adc  #$00                       ; D053
    sta  $0403                      ; D055
    lda  $0404                      ; D058
    clc                             ; D05B
    adc  $6F27                      ; D05C
    sta  $0404                      ; D05F
    lda  $0405                      ; D062
    adc  #$00                       ; D065
    sta  $0405                      ; D067
    lda  $0406                      ; D06A
    clc                             ; D06D
    adc  $6F28                      ; D06E
    sta  $0406                      ; D071
    lda  $0407                      ; D074
    adc  #$00                       ; D077
    sta  $0407                      ; D079
    lda  $0408                      ; D07C
    clc                             ; D07F
    adc  $6F29                      ; D080
    sta  $0408                      ; D083
    lda  $0409                      ; D086
    adc  #$00                       ; D089
    sta  $0409                      ; D08B
    lda  $040A                      ; D08E
    clc                             ; D091
    adc  $6F2A                      ; D092
    sta  $040A                      ; D095
    lda  $040B                      ; D098
    adc  #$00                       ; D09B
    sta  $040B                      ; D09D
    rts                             ; D0A0

ExecuteTurns:
    lda  #$00                       ; D0A1
    sta  $97                        ; D0A3
@loop:
    lda  $97                        ; D0A5
    asl  a                          ; D0A7
    asl  a                          ; D0A8
    tax                             ; D0A9
    lda  action_slots,x             ; D0AA
    cmp  #$FF                       ; D0AD
    beq  @done                      ; D0AF
    cmp  #$03                       ; D0B1
    bcs  @skip                      ; D0B3
    sta  battle_actor               ; D0B5
    inx                             ; D0B8
    lda  action_slots,x             ; D0B9
    sta  $6FC1                      ; D0BC
    inx                             ; D0BF
    lda  action_slots,x             ; D0C0
    sta  $6FC2                      ; D0C3
    inx                             ; D0C6
    lda  action_slots,x             ; D0C7
    sta  $6FC0                      ; D0CA
    lda  $97                        ; D0CD
    pha                             ; D0CF
    jsr  PartyTurn                  ; D0D0
    pla                             ; D0D3
    clc                             ; D0D4
    adc  #$01                       ; D0D5
    sta  $97                        ; D0D7
    cmp  #$09                       ; D0D9
    bcc  @loop                      ; D0DB
    rts                             ; D0DD

@skip:
    sbc  #$03                       ; D0DE
    sta  $6FC0                      ; D0E0
    inx                             ; D0E3
    lda  action_slots,x             ; D0E4
    sta  $6FC1                      ; D0E7
    inx                             ; D0EA
    lda  action_slots,x             ; D0EB
    sta  $6FC2                      ; D0EE
    inx                             ; D0F1
    lda  action_slots,x             ; D0F2
    sta  battle_actor               ; D0F5
    lda  $97                        ; D0F8
    pha                             ; D0FA
    jsr  EnemyTurn                  ; D0FB
    pla                             ; D0FE
    clc                             ; D0FF
    adc  #$01                       ; D100
    sta  $97                        ; D102
    cmp  #$09                       ; D104
    bcc  @loop                      ; D106
@done:
    rts                             ; D108

EnemyTurn:
    ldx  $6FC0                      ; D109
    lda  enemy_hp_lo,x              ; D10C
    ora  enemy_hp_hi,x              ; D10F
    bne  @skip                      ; D112
    rts                             ; D114

@skip:
    lda  $6FC1                      ; D115
    beq  @skip2                     ; D118
    jmp  ClearMessageBox_Tail                      ; D11A

@skip2:
    jsr  NextLivingParty            ; D11D
    jsr  EnemyAttackMsg                    ; D120
    jsr  CalcEnemyAttack            ; D123
    lda  battle_damage              ; D126
    ora  $060D                      ; D129
    beq  @skip3                     ; D12C
    jsr  ShowDamageOnParty                    ; D12E
    jsr  DamageParty                ; D131
    bcs  @done                      ; D134
    jsr  DrawActorHit                    ; D136
    jsr  AllPartyDead               ; D139
    bcc  @done                      ; D13C
    pla                             ; D13E
    pla                             ; D13F
    pla                             ; D140
    jsr  NextPartyAction                    ; D141
    pla                             ; D144
    pla                             ; D145
    jmp  BattleMain_Tail2                      ; D146

@done:
    rts                             ; D149

@skip3:
    jsr  ShowMissOnParty                    ; D14A
    rts                             ; D14D

CalcEnemyAttack:
    lda  #$10                       ; D14E
    sta  zp_math_a_lo               ; D150
    lda  #$00                       ; D152
    sta  zp_math_a_hi               ; D154
    jsr  Rand                       ; D156
    lda  zp_math_a_lo               ; D159
    beq  @skip                      ; D15B
    jsr  LoadPartyDefense           ; D15D
    lda  $6F3D                      ; D160
    and  #$0F                       ; D163
    cmp  #$01                       ; D165
    bne  @skip2                     ; D167
@skip:
    lda  #$00                       ; D169
    sta  battle_damage              ; D16B
    sta  $060D                      ; D16E
    rts                             ; D171

@skip2:
    lda  $6F3D                      ; D172
    lsr  a                          ; D175
    lsr  a                          ; D176
    lsr  a                          ; D177
    lsr  a                          ; D178
    cmp  #$01                       ; D179
    beq  @skip                      ; D17B
    jsr  LoadEnemyOffense           ; D17D
    ldx  $6FC0                      ; D180
    lda  enemy_levels,x             ; D183
    asl  a                          ; D186
    sta  stub_0400                  ; D187
    lda  #$00                       ; D18A
    sta  $0401                      ; D18C
    sta  $0402                      ; D18F
    sta  $0403                      ; D192
    sta  $0405                      ; D195
    lda  #$05                       ; D198
    sta  $0404                      ; D19A
    jsr  Div32_16                   ; D19D
    lda  stub_0400                  ; D1A0
    clc                             ; D1A3
    adc  #$02                       ; D1A4
    sta  stub_0400                  ; D1A6
    lda  $0401                      ; D1A9
    adc  #$00                       ; D1AC
    sta  $0401                      ; D1AE
    lda  $6FC3                      ; D1B1
    sta  $0402                      ; D1B4
    lda  #$00                       ; D1B7
    sta  $0403                      ; D1B9
    jsr  Mul16                      ; D1BC
    lda  $6F74                      ; D1BF
    sta  $0402                      ; D1C2
    lda  $6F75                      ; D1C5
    sta  $0403                      ; D1C8
    jsr  Mul16                      ; D1CB
    lda  $6F31                      ; D1CE
    sta  $0404                      ; D1D1
    lda  $6F32                      ; D1D4
    sta  $0405                      ; D1D7
    jsr  Div32_16                   ; D1DA
    lda  #$32                       ; D1DD
    sta  $0404                      ; D1DF
    lda  #$00                       ; D1E2
    sta  $0405                      ; D1E4
    jsr  Div32_16                   ; D1E7
    lda  stub_0400                  ; D1EA
    clc                             ; D1ED
    adc  #$02                       ; D1EE
    sta  stub_0400                  ; D1F0
    lda  $0401                      ; D1F3
    adc  #$00                       ; D1F6
    sta  $0401                      ; D1F8
    lda  $6F3E                      ; D1FB
    and  #$0F                       ; D1FE
    cmp  #$01                       ; D200
    bne  @skip3                     ; D202
    asl  stub_0400                  ; D204
    rol  $0401                      ; D207
@skip3:
    jsr  DamageVariance             ; D20A
    lda  #$10                       ; D20D
    sta  zp_math_a_lo               ; D20F
    lda  #$00                       ; D211
    sta  zp_math_a_hi               ; D213
    jsr  Rand                       ; D215
    lda  zp_math_a_lo               ; D218
    bne  @skip4                     ; D21A
    asl  stub_0400                  ; D21C
    rol  $0401                      ; D21F
@skip4:
    lda  stub_0400                  ; D222
    sta  battle_damage              ; D225
    lda  $0401                      ; D228
    sta  $060D                      ; D22B
    rts                             ; D22E

LoadEnemyOffense:
    lda  #$05                       ; D22F
    sta  $0141                      ; D231
    lda  zp_cur_bank                ; D234
    sta  $0149                      ; D236
    lda  #>(Bank05Tables+6)         ; D239
    sta  $03                        ; D23B
    lda  #<(Bank05Tables+6)         ; D23D
    sta  $02                        ; D23F
    ldy  #$00                       ; D241
    jsr  FarRead_Text               ; D243
    pha                             ; D246
    iny                             ; D247
    jsr  FarRead_Text               ; D248
    sta  $03                        ; D24B
    pla                             ; D24D
    sta  $02                        ; D24E
    ldx  $6FC0                      ; D250
    lda  enemy_ids,x                ; D253
    sec                             ; D256
    sbc  #$01                       ; D257
    sta  stub_0400                  ; D259
    lda  #$0E                       ; D25C
    sta  $0402                      ; D25E
    lda  #$00                       ; D261
    sta  $0401                      ; D263
    sta  $0403                      ; D266
    jsr  Mul16                      ; D269
    lda  $02                        ; D26C
    clc                             ; D26E
    adc  stub_0400                  ; D26F
    sta  $02                        ; D272
    lda  $03                        ; D274
    adc  $0401                      ; D276
    sta  $03                        ; D279
    ldx  $6FC0                      ; D27B
    lda  enemy_levels,x             ; D27E
    sta  zp_num_hi                  ; D281
    ldy  #$02                       ; D283
    jsr  FarRead_Text               ; D285
    sta  zp_num_lo                  ; D288
    iny                             ; D28A
    jsr  FarRead_Text               ; D28B
    sta  zp_num_mid                 ; D28E
    jsr  CalcStat                   ; D290
    lda  zp_num_lo                  ; D293
    sta  $6F74                      ; D295
    lda  zp_num_mid                 ; D298
    sta  $6F75                      ; D29A
    ldy  #$06                       ; D29D
    jsr  FarRead_Text               ; D29F
    sta  zp_num_lo                  ; D2A2
    iny                             ; D2A4
    jsr  FarRead_Text               ; D2A5
    sta  zp_num_mid                 ; D2A8
    jsr  CalcStat                   ; D2AA
    lda  zp_num_lo                  ; D2AD
    sta  $6F78                      ; D2AF
    lda  zp_num_mid                 ; D2B2
    sta  $6F79                      ; D2B4
    lda  #>(Bank05Tables+24)        ; D2B7
    sta  $03                        ; D2B9
    lda  #<(Bank05Tables+24)        ; D2BB
    sta  $02                        ; D2BD
    ldy  #$00                       ; D2BF
    jsr  FarRead_Text               ; D2C1
    pha                             ; D2C4
    iny                             ; D2C5
    jsr  FarRead_Text               ; D2C6
    sta  $03                        ; D2C9
    pla                             ; D2CB
    sta  $02                        ; D2CC
    ldx  $6FC0                      ; D2CE
    lda  enemy_ids,x                ; D2D1
    sec                             ; D2D4
    sbc  #$08                       ; D2D5
    sta  stub_0400                  ; D2D7
    lda  #$00                       ; D2DA
    sta  $0401                      ; D2DC
    asl  stub_0400                  ; D2DF
    rol  $0401                      ; D2E2
    asl  stub_0400                  ; D2E5
    rol  $0401                      ; D2E8
    lda  $02                        ; D2EB
    clc                             ; D2ED
    adc  stub_0400                  ; D2EE
    sta  $02                        ; D2F1
    lda  $03                        ; D2F3
    adc  $0401                      ; D2F5
    sta  $03                        ; D2F8
    ldy  #$00                       ; D2FA
    jsr  FarRead_Text               ; D2FC
    sta  $6FC3                      ; D2FF
    rts                             ; D302

LoadPartyDefense:
    lda  #$05                       ; D303
    sta  $0141                      ; D305
    lda  zp_cur_bank                ; D308
    sta  $0149                      ; D30A
    lda  #>(Bank05Tables+6)         ; D30D
    sta  $03                        ; D30F
    lda  #<(Bank05Tables+6)         ; D311
    sta  $02                        ; D313
    ldy  #$00                       ; D315
    jsr  FarRead_Text               ; D317
    pha                             ; D31A
    iny                             ; D31B
    jsr  FarRead_Text               ; D31C
    sta  $03                        ; D31F
    pla                             ; D321
    sta  $02                        ; D322
    ldx  battle_actor               ; D324
    lda  party_ids,x                ; D327
    sta  stub_0400                  ; D32A
    lda  #$0E                       ; D32D
    sta  $0402                      ; D32F
    lda  #$00                       ; D332
    sta  $0401                      ; D334
    sta  $0403                      ; D337
    jsr  Mul16                      ; D33A
    lda  $02                        ; D33D
    clc                             ; D33F
    adc  stub_0400                  ; D340
    sta  $02                        ; D343
    lda  $03                        ; D345
    adc  $0401                      ; D347
    sta  $03                        ; D34A
    ldx  battle_actor               ; D34C
    lda  party_ids,x                ; D34F
    tax                             ; D352
    lda  char_level,x               ; D353
    sta  zp_num_hi                  ; D356
    ldy  #$04                       ; D358
    jsr  FarRead_Text               ; D35A
    sta  zp_num_lo                  ; D35D
    iny                             ; D35F
    jsr  FarRead_Text               ; D360
    sta  zp_num_mid                 ; D363
    jsr  CalcStat                   ; D365
    lda  zp_num_lo                  ; D368
    sta  $6F31                      ; D36A
    lda  zp_num_mid                 ; D36D
    sta  $6F32                      ; D36F
    ldy  #$08                       ; D372
    jsr  FarRead_Text               ; D374
    sta  zp_num_lo                  ; D377
    iny                             ; D379
    jsr  FarRead_Text               ; D37A
    sta  zp_num_mid                 ; D37D
    jsr  CalcStat                   ; D37F
    lda  zp_num_lo                  ; D382
    sta  $6F35                      ; D384
    lda  zp_num_mid                 ; D387
    sta  $6F36                      ; D389
    ldy  #$0C                       ; D38C
    jsr  FarRead_Text               ; D38E
    sta  $6F3D                      ; D391
    iny                             ; D394
    jsr  FarRead_Text               ; D395
    sta  $6F3E                      ; D398
    jsr  SumEquipBonus              ; D39B
    lda  $6F31                      ; D39E
    clc                             ; D3A1
    adc  $0404                      ; D3A2
    sta  $6F31                      ; D3A5
    lda  $6F32                      ; D3A8
    adc  $0405                      ; D3AB
    sta  $6F32                      ; D3AE
    lda  $6F35                      ; D3B1
    clc                             ; D3B4
    adc  $0408                      ; D3B5
    sta  $6F35                      ; D3B8
    lda  $6F36                      ; D3BB
    adc  $0409                      ; D3BE
    sta  $6F36                      ; D3C1
    rts                             ; D3C4

; x(217+rand39)/255
DamageVariance:
    lda  #$27                       ; D3C5
    sta  zp_math_a_lo               ; D3C7
    lda  #$00                       ; D3C9
    sta  zp_math_a_hi               ; D3CB
    jsr  Rand                       ; D3CD
    lda  zp_math_a_lo               ; D3D0
    clc                             ; D3D2
    adc  #$D9                       ; D3D3
    sta  $0402                      ; D3D5
    lda  #$00                       ; D3D8
    sta  $0403                      ; D3DA
    jsr  Mul16                      ; D3DD
    lda  #$FF                       ; D3E0
    sta  $0404                      ; D3E2
    lda  #$00                       ; D3E5
    sta  $0405                      ; D3E7
    jsr  Div32_16                   ; D3EA
    rts                             ; D3ED

DamageParty:
    ldx  battle_actor               ; D3EE
    lda  party_ids,x                ; D3F1
    tax                             ; D3F4
    lda  char_hp_lo,x               ; D3F5
    sec                             ; D3F8
    sbc  battle_damage              ; D3F9
    sta  char_hp_lo,x               ; D3FC
    lda  char_hp_hi,x               ; D3FF
    sbc  $060D                      ; D402
    sta  char_hp_hi,x               ; D405
    bcc  @skip                      ; D408
    lda  char_hp_lo,x               ; D40A
    ora  char_hp_hi,x               ; D40D
    beq  @skip2                     ; D410
    sec                             ; D412
    rts                             ; D413

@skip:
    lda  #$00                       ; D414
    sta  char_hp_lo,x               ; D416
    sta  char_hp_hi,x               ; D419
@skip2:
    clc                             ; D41C
    rts                             ; D41D

ShowHealOnParty:
    lda  $6FC0                      ; D41E
    asl  a                          ; D421
    tax                             ; D422
    lda  PartyNumberPos,x                    ; D423
    sta  zp_sprite_x                ; D426
    inx                             ; D428
    lda  PartyNumberPos,x                    ; D429
    sta  zp_battle_cursor_y         ; D42C
    lda  #$02                       ; D42E
    sta  $0617                      ; D430
    jsr  ShowDamageNumber                    ; D433
    rts                             ; D436

ShowDamageOnParty:
    lda  battle_actor               ; D437
    asl  a                          ; D43A
    tax                             ; D43B
    lda  PartyNumberPos,x                    ; D43C
    sta  zp_sprite_x                ; D43F
    inx                             ; D441
    lda  PartyNumberPos,x                    ; D442
    sta  zp_battle_cursor_y         ; D445
    lda  #$01                       ; D447
    sta  $0617                      ; D449
    jsr  ShowDamageNumber                    ; D44C
    rts                             ; D44F

ShowMissOnParty:
    lda  battle_actor               ; D450
    asl  a                          ; D453
    tax                             ; D454
    lda  PartyNumberPos,x                    ; D455
    sta  zp_sprite_x                ; D458
    inx                             ; D45A
    lda  PartyNumberPos,x                    ; D45B
    sta  zp_battle_cursor_y         ; D45E
    lda  #$00                       ; D460
    sta  $0617                      ; D462
    jsr  ShowMissSprites                    ; D465
    rts                             ; D468

; by party member (heal: $6FC0, damage/miss: battle_actor): (x, y) of the number shown over it: 9A 48, AA 68, BA 88
PartyNumberPos:
    .byte $9A,$48                                               ; D469 member 0
    .byte $AA,$68                                               ; D46B member 1
    .byte $BA,$88                                               ; D46D member 2
; carry set
AllPartyDead:
    ldx  #$00                       ; D46F
@loop:
    lda  party_ids,x                ; D471
    tay                             ; D474
    lda  char_hp_lo,y               ; D475
    ora  char_hp_hi,y               ; D478
    bne  @skip                      ; D47B
    inx                             ; D47D
    cpx  party_count                ; D47E
    bcc  @loop                      ; D481
    sec                             ; D483
    rts                             ; D484

@skip:
    clc                             ; D485
    rts                             ; D486

NextPartyAction:
    clc                             ; D487
    adc  #$01                       ; D488
    cmp  #$09                       ; D48A
    bcs  @done                      ; D48C
@loop:
    sta  $97                        ; D48E
    asl  a                          ; D490
    asl  a                          ; D491
    tax                             ; D492
    lda  action_slots,x             ; D493
    cmp  #$03                       ; D496
    bcs  @skip2                     ; D498
    inx                             ; D49A
    lda  action_slots,x             ; D49B
    cmp  #$02                       ; D49E
    bne  @skip2                     ; D4A0
    inx                             ; D4A2
    lda  action_slots,x             ; D4A3
    bmi  @skip                      ; D4A6
    tax                             ; D4A8
    inc  char_maxhp_hi+6,x          ; D4A9
    bne  @skip2                     ; D4AC
@skip:
    and  #$7F                       ; D4AE
    tax                             ; D4B0
    lda  weapon_use_hi+99,x         ; D4B1
    ora  #$80                       ; D4B4
    sta  weapon_use_hi+99,x         ; D4B6
@skip2:
    lda  $97                        ; D4B9
    clc                             ; D4BB
    adc  #$01                       ; D4BC
    cmp  #$09                       ; D4BE
    bcc  @loop                      ; D4C0
@done:
    rts                             ; D4C2

EnemyAttackMsg:
    jsr  ClearMessageBox                    ; D4C3
    lda  #$02                       ; D4C6
    sta  $0618                      ; D4C8
    lda  #$03                       ; D4CB
    sta  $0619                      ; D4CD
    lda  #$01                       ; D4D0
    sta  $0A                        ; D4D2
    lda  #$D0                       ; D4D4
    sta  $09                        ; D4D6
    lda  #$22                       ; D4D8
    sta  $0F                        ; D4DA
    lda  #$A4                       ; D4DC
    sta  $0E                        ; D4DE
    jsr  ShowEnemyName                    ; D4E0
    lda  #$22                       ; D4E3
    sta  $0F                        ; D4E5
    lda  #$E4                       ; D4E7
    sta  $0E                        ; D4E9
    jsr  MsgGlyph21                    ; D4EB
    lda  #$23                       ; D4EE
    sta  $0F                        ; D4F0
    lda  #$24                       ; D4F2
    sta  $0E                        ; D4F4
    jsr  ShowActorName              ; D4F6
    lda  #$00                       ; D4F9
    jsr  Far_PlaySfx                ; D4FB
    jsr  WaitNMI                    ; D4FE
    lda  #$02                       ; D501
    jsr  FlashEnemy                    ; D503
    lda  #$04                       ; D506
    jsr  EnemyAttackAnim                    ; D508
    rts                             ; D50B

ShowEnemyName:
    ldx  $6FC0                      ; D50C
    lda  enemy_ids,x                ; D50F
    sta  $69                        ; D512
    lda  #$0A                       ; D514
    sta  $6A                        ; D516
    jsr  MenuString                 ; D518
    jsr  WaitNMI                    ; D51B
    rts                             ; D51E

; menu name (group 0A) of party slot battle_actor
ShowActorName:
    ldx  battle_actor               ; D51F
    lda  party_ids,x                ; D522
    clc                             ; D525
    adc  #$01                       ; D526
    sta  $69                        ; D528
    lda  #$0A                       ; D52A
    sta  $6A                        ; D52C
    jsr  MenuString                 ; D52E
    jsr  WaitNMI                    ; D531
    rts                             ; D534

MsgItemTo:
    lda  #$47                       ; D535
    sta  $69                        ; D537
    lda  #$00                       ; D539
    sta  $6A                        ; D53B
    jsr  MenuString                 ; D53D
    jsr  WaitNMI                    ; D540
    lda  $6FC0                      ; D543
    cmp  battle_actor               ; D546
    bne  @skip                      ; D549
    lda  #$2D                       ; D54B
    sta  $69                        ; D54D
    lda  #$00                       ; D54F
    sta  $6A                        ; D551
    jsr  MenuString                 ; D553
    jsr  WaitNMI                    ; D556
    rts                             ; D559

@skip:
    ldx  $6FC0                      ; D55A
    lda  party_ids,x                ; D55D
    clc                             ; D560
    adc  #$01                       ; D561
    sta  $69                        ; D563
    lda  #$0A                       ; D565
    sta  $6A                        ; D567
    jsr  MenuString                 ; D569
    jsr  WaitNMI                    ; D56C
    rts                             ; D56F

MsgEquipped:
    lda  #$48                       ; D570
    sta  $69                        ; D572
    lda  #$00                       ; D574
    sta  $6A                        ; D576
    jsr  MenuString                 ; D578
    jsr  WaitNMI                    ; D57B
    lda  sel_id                     ; D57E
    sta  $69                        ; D581
    lda  #$06                       ; D583
    sta  $6A                        ; D585
    jsr  MenuString                 ; D587
    jsr  WaitNMI                    ; D58A
    rts                             ; D58D

MsgEnemyHealed:
    lda  $6FC0                      ; D58E
    cmp  battle_actor               ; D591
    beq  MsgPartyHealed_Tail                      ; D594
    lda  #$2A                       ; D596
    sta  $69                        ; D598
    lda  #$00                       ; D59A
    sta  $6A                        ; D59C
    jsr  MenuString                 ; D59E
    jsr  WaitNMI                    ; D5A1
    ldx  battle_actor               ; D5A4
    lda  enemy_ids,x                ; D5A7
    sta  $69                        ; D5AA
    lda  #$0A                       ; D5AC
    sta  $6A                        ; D5AE
    jsr  MenuString                 ; D5B0
    jsr  WaitNMI                    ; D5B3
    rts                             ; D5B6

MsgPartyHealed:
    lda  $6FC0                      ; D5B7
    cmp  battle_actor               ; D5BA
    beq  MsgPartyHealed_Tail                      ; D5BD
    lda  #$2A                       ; D5BF
    sta  $69                        ; D5C1
    lda  #$00                       ; D5C3
    sta  $6A                        ; D5C5
    jsr  MenuString                 ; D5C7
    jsr  WaitNMI                    ; D5CA
    ldx  $6FC0                      ; D5CD
    lda  party_ids,x                ; D5D0
    clc                             ; D5D3
    adc  #$01                       ; D5D4
    sta  $69                        ; D5D6
    lda  #$0A                       ; D5D8
    sta  $6A                        ; D5DA
    jsr  MenuString                 ; D5DC
    jsr  WaitNMI                    ; D5DF
    rts                             ; D5E2

MsgPartyHealed_Tail:
    lda  #$29                       ; D5E3
    sta  $69                        ; D5E5
    lda  #$00                       ; D5E7
    sta  $6A                        ; D5E9
    jsr  MenuString                 ; D5EB
    jsr  WaitNMI                    ; D5EE
    rts                             ; D5F1

MsgNoEffect:
    lda  #$28                       ; D5F2
    bne  MsgGlyph21_Tail                      ; D5F4
MsgToAll:
    lda  #$18                       ; D5F6
    bne  MsgGlyph21_Tail                      ; D5F8
MsgNoEscape:
    lda  #$27                       ; D5FA
    bne  MsgGlyph21_Tail                      ; D5FC
MsgEscaped:
    lda  #$26                       ; D5FE
    bne  MsgGlyph21_Tail                      ; D600
MsgGlyph24:
    lda  #$24                       ; D602
    bne  MsgGlyph21_Tail                      ; D604
MsgFightAll:
    lda  #$16                       ; D606
    bne  MsgGlyph21_Tail                      ; D608
MsgGlyph21:
    lda  #$21                       ; D60A
MsgGlyph21_Tail:
    sta  $69                        ; D60C
    lda  #<(MenuGroups)             ; D60E
    sta  $6A                        ; D610
    jsr  MenuString                 ; D612
    jsr  WaitNMI                    ; D615
    rts                             ; D618

MsgUsedSpell:
    lda  #$07                       ; D619
MsgUsedSpell_Tail:
    pha                             ; D61B
    lda  #$25                       ; D61C
    sta  $69                        ; D61E
    lda  #<(MenuGroups)             ; D620
    sta  $6A                        ; D622
    jsr  MenuString                 ; D624
    jsr  WaitNMI                    ; D627
    lda  sel_id                     ; D62A
    sta  $69                        ; D62D
    pla                             ; D62F
    sta  $6A                        ; D630
    jsr  MenuString                 ; D632
    jsr  WaitNMI                    ; D635
    rts                             ; D638

MsgUsedItem:
    lda  #$08                       ; D639
    bne  MsgUsedSpell_Tail                      ; D63B
MsgMpRestored:
    lda  #$2F                       ; D63D
    bne  MsgHpRestored_Tail                      ; D63F
MsgHpRestored:
    lda  #$2E                       ; D641
MsgHpRestored_Tail:
    pha                             ; D643
    lda  $6FC0                      ; D644
    cmp  battle_actor               ; D647
    beq  @skip                      ; D64A
    ldx  $6FC0                      ; D64C
    lda  party_ids,x                ; D64F
    clc                             ; D652
    adc  #$01                       ; D653
    sta  $69                        ; D655
    lda  #$0A                       ; D657
    sta  $6A                        ; D659
    jsr  MenuString                 ; D65B
    jsr  WaitNMI                    ; D65E
    jmp  @skip2                     ; D661

@skip:
    lda  #$2D                       ; D664
    sta  $69                        ; D666
    lda  #$00                       ; D668
    sta  $6A                        ; D66A
    jsr  MenuString                 ; D66C
    jsr  WaitNMI                    ; D66F
@skip2:
    pla                             ; D672
    sta  $69                        ; D673
    lda  #$00                       ; D675
    sta  $6A                        ; D677
    jsr  MenuString                 ; D679
    jsr  WaitNMI                    ; D67C
    rts                             ; D67F

MsgAllHpRestored:
    lda  #$30                       ; D680
    sta  $69                        ; D682
    lda  #$00                       ; D684
    sta  $6A                        ; D686
    jsr  MenuString                 ; D688
    jsr  WaitNMI                    ; D68B
    lda  #$2E                       ; D68E
    sta  $69                        ; D690
    lda  #$00                       ; D692
    sta  $6A                        ; D694
    jsr  MenuString                 ; D696
    jsr  WaitNMI                    ; D699
    rts                             ; D69C

MsgRevived:
    ldx  $6FC0                      ; D69D
    lda  party_ids,x                ; D6A0
    clc                             ; D6A3
    adc  #$01                       ; D6A4
    sta  $69                        ; D6A6
    lda  #$0A                       ; D6A8
    sta  $6A                        ; D6AA
    jsr  MenuString                 ; D6AC
    jsr  WaitNMI                    ; D6AF
    lda  #$31                       ; D6B2
    sta  $69                        ; D6B4
    lda  #$00                       ; D6B6
    sta  $6A                        ; D6B8
    jsr  MenuString                 ; D6BA
    jsr  WaitNMI                    ; D6BD
    rts                             ; D6C0

ClearMessageBox:
    lda  #$23                       ; D6C1
    sta  rect_ppu_hi                ; D6C3
    lda  #$24                       ; D6C6
    sta  rect_ppu_lo                ; D6C8
    lda  #$14                       ; D6CB
    sta  rect_w                     ; D6CD
    lda  #$02                       ; D6D0
    sta  rect_h                     ; D6D2
    lda  #$15                       ; D6D5
    sta  zp_fill_tile               ; D6D7
    lda  #$03                       ; D6D9
@loop:
    pha                             ; D6DB
    jsr  FillTileRect               ; D6DC
    lda  rect_ppu_lo                ; D6DF
    sec                             ; D6E2
    sbc  #$40                       ; D6E3
    sta  rect_ppu_lo                ; D6E5
    lda  rect_ppu_hi                ; D6E8
    sbc  #$00                       ; D6EB
    sta  rect_ppu_hi                ; D6ED
    pla                             ; D6F0
    sec                             ; D6F1
    sbc  #$01                       ; D6F2
    bne  @loop                      ; D6F4
    rts                             ; D6F6

ClearMessageBox_Tail:
    jsr  PickEnemySpell             ; D6F7
    jsr  LoadEnemySpell             ; D6FA
    lda  $6F2C                      ; D6FD
    lsr  a                          ; D700
    lsr  a                          ; D701
    bcc  @skip                      ; D702
    jmp  @skip7                     ; D704

@skip:
    lda  $6F2C                      ; D707
    lsr  a                          ; D70A
    bcc  @skip2                     ; D70B
    jmp  @skip4                     ; D70D

@skip2:
    jsr  NextLivingParty            ; D710
    jsr  ClearMessageBox                    ; D713
    lda  #$02                       ; D716
    sta  $0618                      ; D718
    lda  #$03                       ; D71B
    sta  $0619                      ; D71D
    lda  #$01                       ; D720
    sta  $0A                        ; D722
    lda  #$D0                       ; D724
    sta  $09                        ; D726
    lda  #$22                       ; D728
    sta  $0F                        ; D72A
    lda  #$A4                       ; D72C
    sta  $0E                        ; D72E
    jsr  ShowEnemyName                    ; D730
    lda  #$22                       ; D733
    sta  $0F                        ; D735
    lda  #$E4                       ; D737
    sta  $0E                        ; D739
    jsr  MsgUsedSpell                    ; D73B
    lda  #$23                       ; D73E
    sta  $0F                        ; D740
    lda  #$24                       ; D742
    sta  $0E                        ; D744
    jsr  MsgGlyph21                    ; D746
    jsr  ShowActorName              ; D749
    lda  #$02                       ; D74C
    jsr  FlashEnemy                    ; D74E
    jsr  EnemySpellAnimHit                    ; D751
    jsr  CalcEnemySpell             ; D754
    lda  battle_damage              ; D757
    ora  $060D                      ; D75A
    beq  @skip3                     ; D75D
    jsr  ShowDamageOnParty                    ; D75F
    jsr  DamageParty                ; D762
    bcs  @done                      ; D765
    jsr  DrawActorHit                    ; D767
    jsr  AllPartyDead               ; D76A
    bcc  @done                      ; D76D
    pla                             ; D76F
    pla                             ; D770
    pla                             ; D771
    jsr  NextPartyAction                    ; D772
    pla                             ; D775
    pla                             ; D776
    jmp  BattleMain_Tail2                      ; D777

@done:
    rts                             ; D77A

@skip3:
    jsr  ShowMissOnParty                    ; D77B
    rts                             ; D77E

@skip4:
    jsr  ClearMessageBox                    ; D77F
    lda  #$02                       ; D782
    sta  $0618                      ; D784
    lda  #$03                       ; D787
    sta  $0619                      ; D789
    lda  #$01                       ; D78C
    sta  $0A                        ; D78E
    lda  #$D0                       ; D790
    sta  $09                        ; D792
    lda  #$22                       ; D794
    sta  $0F                        ; D796
    lda  #$A4                       ; D798
    sta  $0E                        ; D79A
    jsr  ShowEnemyName                    ; D79C
    lda  #$22                       ; D79F
    sta  $0F                        ; D7A1
    lda  #$E4                       ; D7A3
    sta  $0E                        ; D7A5
    jsr  MsgUsedSpell                    ; D7A7
    lda  #$23                       ; D7AA
    sta  $0F                        ; D7AC
    lda  #$24                       ; D7AE
    sta  $0E                        ; D7B0
    jsr  MsgFightAll                    ; D7B2
    lda  #$02                       ; D7B5
    jsr  FlashEnemy                    ; D7B7
    lda  #$00                       ; D7BA
@loop:
    sta  battle_actor               ; D7BC
    tax                             ; D7BF
    lda  party_ids,x                ; D7C0
    tax                             ; D7C3
    lda  char_hp_lo,x               ; D7C4
    ora  char_hp_hi,x               ; D7C7
    beq  @skip6                     ; D7CA
    jsr  EnemySpellAnimHit                    ; D7CC
    jsr  CalcEnemySpell             ; D7CF
    lda  battle_damage              ; D7D2
    ora  $060D                      ; D7D5
    beq  @skip5                     ; D7D8
    jsr  ShowDamageOnParty                    ; D7DA
    jsr  DamageParty                ; D7DD
    bcs  @skip6                     ; D7E0
    jsr  DrawActorHit                    ; D7E2
    jsr  AllPartyDead               ; D7E5
    bcc  @skip6                     ; D7E8
    pla                             ; D7EA
    pla                             ; D7EB
    pla                             ; D7EC
    jsr  NextPartyAction                    ; D7ED
    pla                             ; D7F0
    pla                             ; D7F1
    jmp  BattleMain_Tail2                      ; D7F2

@skip5:
    jsr  ShowMissOnParty                    ; D7F5
@skip6:
    lda  battle_actor               ; D7F8
    clc                             ; D7FB
    adc  #$01                       ; D7FC
    cmp  party_count                ; D7FE
    bcc  @loop                      ; D801
    rts                             ; D803

@skip7:
    jsr  RandLivingEnemy            ; D804
    jsr  ClearMessageBox                    ; D807
    lda  #$02                       ; D80A
    sta  $0618                      ; D80C
    lda  #$03                       ; D80F
    sta  $0619                      ; D811
    lda  #$01                       ; D814
    sta  $0A                        ; D816
    lda  #$D0                       ; D818
    sta  $09                        ; D81A
    lda  #$22                       ; D81C
    sta  $0F                        ; D81E
    lda  #$A4                       ; D820
    sta  $0E                        ; D822
    jsr  ShowEnemyName                    ; D824
    lda  #$22                       ; D827
    sta  $0F                        ; D829
    lda  #$E4                       ; D82B
    sta  $0E                        ; D82D
    jsr  MsgUsedSpell                    ; D82F
    lda  #$23                       ; D832
    sta  $0F                        ; D834
    lda  #$24                       ; D836
    sta  $0E                        ; D838
    jsr  MsgEnemyHealed                    ; D83A
    lda  #$02                       ; D83D
    jsr  FlashEnemy                    ; D83F
    jsr  EnemySpellAnim             ; D842
    jsr  SetDamage6F29                    ; D845
    jsr  ShowHealOnEnemySelf                    ; D848
    lda  battle_actor               ; D84B
    jsr  HealEnemy                  ; D84E
    rts                             ; D851

PickEnemySpell:
    lda  #$05                       ; D852
    sta  $0141                      ; D854
    lda  zp_cur_bank                ; D857
    sta  $0149                      ; D859
    lda  #>(Bank05Tables+24)        ; D85C
    sta  $03                        ; D85E
    lda  #<(Bank05Tables+24)        ; D860
    sta  $02                        ; D862
    ldy  #$00                       ; D864
    jsr  FarRead_Text               ; D866
    pha                             ; D869
    iny                             ; D86A
    jsr  FarRead_Text               ; D86B
    sta  $03                        ; D86E
    pla                             ; D870
    sta  $02                        ; D871
    ldx  $6FC0                      ; D873
    lda  enemy_ids,x                ; D876
    sec                             ; D879
    sbc  #$08                       ; D87A
    sta  stub_0400                  ; D87C
    lda  #$00                       ; D87F
    sta  $0401                      ; D881
    asl  stub_0400                  ; D884
    rol  $0401                      ; D887
    asl  stub_0400                  ; D88A
    rol  $0401                      ; D88D
    lda  $02                        ; D890
    clc                             ; D892
    adc  stub_0400                  ; D893
    sta  $02                        ; D896
    lda  $03                        ; D898
    adc  $0401                      ; D89A
    sta  $03                        ; D89D
    ldy  #$01                       ; D89F
    jsr  FarRead_Text               ; D8A1
    sta  stub_0400                  ; D8A4
    iny                             ; D8A7
    jsr  FarRead_Text               ; D8A8
    sta  $0401                      ; D8AB
    iny                             ; D8AE
    jsr  FarRead_Text               ; D8AF
    sta  $0402                      ; D8B2
    ldx  #$00                       ; D8B5
@loop:
    lda  stub_0400,x                ; D8B7
    beq  @skip                      ; D8BA
    inx                             ; D8BC
    cpx  #$03                       ; D8BD
    bcc  @loop                      ; D8BF
@skip:
    cpx  #$02                       ; D8C1
    bcc  @skip2                     ; D8C3
    stx  zp_math_a_lo               ; D8C5
    lda  #$00                       ; D8C7
    sta  zp_math_a_hi               ; D8C9
    jsr  Rand                       ; D8CB
    ldx  zp_math_a_lo               ; D8CE
    lda  stub_0400,x                ; D8D0
    sta  sel_id                     ; D8D3
    rts                             ; D8D6

@skip2:
    lda  stub_0400                  ; D8D7
    sta  sel_id                     ; D8DA
    rts                             ; D8DD

NextLivingParty:
    ldx  battle_actor               ; D8DE
@loop:
    lda  party_ids,x                ; D8E1
    tay                             ; D8E4
    lda  char_hp_lo,y               ; D8E5
    ora  char_hp_hi,y               ; D8E8
    bne  @skip                      ; D8EB
    inx                             ; D8ED
    cpx  party_count                ; D8EE
    bcc  @loop                      ; D8F1
    ldx  #$00                       ; D8F3
    beq  @loop                      ; D8F5
@skip:
    stx  battle_actor               ; D8F7
    rts                             ; D8FA

LoadEnemySpell:
    lda  #$05                       ; D8FB
    sta  $0141                      ; D8FD
    lda  zp_cur_bank                ; D900
    sta  $0149                      ; D902
    lda  #>(Bank05Tables+16)        ; D905
    sta  $03                        ; D907
    lda  #<(Bank05Tables+16)        ; D909
    sta  $02                        ; D90B
    ldy  #$00                       ; D90D
    jsr  FarRead_Text               ; D90F
    pha                             ; D912
    iny                             ; D913
    jsr  FarRead_Text               ; D914
    sta  $03                        ; D917
    pla                             ; D919
    sta  $02                        ; D91A
    lda  #$00                       ; D91C
    sta  $6F2A                      ; D91E
    lda  sel_id                     ; D921
    sec                             ; D924
    sbc  #$01                       ; D925
    sta  $6F29                      ; D927
    asl  a                          ; D92A
    rol  $6F2A                      ; D92B
    asl  a                          ; D92E
    rol  $6F2A                      ; D92F
    clc                             ; D932
    adc  $02                        ; D933
    sta  $02                        ; D935
    lda  $03                        ; D937
    adc  $6F2A                      ; D939
    sta  $03                        ; D93C
    lda  $02                        ; D93E
    clc                             ; D940
    adc  $6F29                      ; D941
    sta  $02                        ; D944
    lda  $03                        ; D946
    adc  #$00                       ; D948
    sta  $03                        ; D94A
    ldy  #$00                       ; D94C
    jsr  FarRead_Text               ; D94E
    sta  $6F29                      ; D951
    iny                             ; D954
    jsr  FarRead_Text               ; D955
    sta  $6F2A                      ; D958
    iny                             ; D95B
    jsr  FarRead_Text               ; D95C
    sta  $6F2B                      ; D95F
    iny                             ; D962
    jsr  FarRead_Text               ; D963
    sta  $6F2C                      ; D966
    rts                             ; D969

SetDamage6F29:
    lda  $6F29                      ; D96A
    sta  battle_damage              ; D96D
    lda  $6F2A                      ; D970
    sta  $060D                      ; D973
    rts                             ; D976

CalcEnemySpell:
    lda  #$10                       ; D977
    sta  zp_math_a_lo               ; D979
    lda  #$00                       ; D97B
    sta  zp_math_a_hi               ; D97D
    jsr  Rand                       ; D97F
    lda  zp_math_a_lo               ; D982
    beq  @skip                      ; D984
    lda  $6F29                      ; D986
    pha                             ; D989
    lda  $6F2A                      ; D98A
    pha                             ; D98D
    lda  sel_id                     ; D98E
    pha                             ; D991
    jsr  LoadPartyDefense           ; D992
    pla                             ; D995
    sta  sel_id                     ; D996
    pla                             ; D999
    sta  $6F2A                      ; D99A
    pla                             ; D99D
    sta  $6F29                      ; D99E
    lda  sel_id                     ; D9A1
    sta  stub_0400                  ; D9A4
    lda  #$00                       ; D9A7
    sta  $0401                      ; D9A9
    sta  $0402                      ; D9AC
    sta  $0403                      ; D9AF
    sta  $0405                      ; D9B2
    lda  #$09                       ; D9B5
    sta  $0404                      ; D9B7
    jsr  Div32_16                   ; D9BA
    lda  stub_0400                  ; D9BD
    clc                             ; D9C0
    adc  #$02                       ; D9C1
    sta  $6F2B                      ; D9C3
    lda  $6F3D                      ; D9C6
    and  #$0F                       ; D9C9
    cmp  $6F2B                      ; D9CB
    bne  @skip2                     ; D9CE
@skip:
    lda  #$00                       ; D9D0
    sta  battle_damage              ; D9D2
    sta  $060D                      ; D9D5
    rts                             ; D9D8

@skip2:
    lda  $6F3D                      ; D9D9
    lsr  a                          ; D9DC
    lsr  a                          ; D9DD
    lsr  a                          ; D9DE
    lsr  a                          ; D9DF
    cmp  $6F2B                      ; D9E0
    beq  @skip                      ; D9E3
    jsr  LoadEnemyOffense           ; D9E5
    ldx  $6FC0                      ; D9E8
    lda  enemy_levels,x             ; D9EB
    asl  a                          ; D9EE
    sta  stub_0400                  ; D9EF
    lda  #$00                       ; D9F2
    sta  $0401                      ; D9F4
    sta  $0402                      ; D9F7
    sta  $0403                      ; D9FA
    sta  $0405                      ; D9FD
    lda  #$05                       ; DA00
    sta  $0404                      ; DA02
    jsr  Div32_16                   ; DA05
    lda  stub_0400                  ; DA08
    clc                             ; DA0B
    adc  #$02                       ; DA0C
    sta  stub_0400                  ; DA0E
    lda  $0401                      ; DA11
    adc  #$00                       ; DA14
    sta  $0401                      ; DA16
    lda  $6F29                      ; DA19
    sta  $0402                      ; DA1C
    lda  $6F2A                      ; DA1F
    sta  $0403                      ; DA22
    jsr  Mul16                      ; DA25
    lda  $6F78                      ; DA28
    sta  $0402                      ; DA2B
    lda  $6F79                      ; DA2E
    sta  $0403                      ; DA31
    jsr  Mul16                      ; DA34
    lda  $6F35                      ; DA37
    sta  $0404                      ; DA3A
    lda  $6F36                      ; DA3D
    sta  $0405                      ; DA40
    jsr  Div32_16                   ; DA43
    lda  #$32                       ; DA46
    sta  $0404                      ; DA48
    lda  #$00                       ; DA4B
    sta  $0405                      ; DA4D
    jsr  Div32_16                   ; DA50
    lda  stub_0400                  ; DA53
    clc                             ; DA56
    adc  #$02                       ; DA57
    sta  stub_0400                  ; DA59
    lda  $0401                      ; DA5C
    adc  #$00                       ; DA5F
    sta  $0401                      ; DA61
    lda  $6F3E                      ; DA64
    and  #$0F                       ; DA67
    cmp  $6F2B                      ; DA69
    bne  @skip3                     ; DA6C
    asl  stub_0400                  ; DA6E
    rol  $0401                      ; DA71
@skip3:
    jsr  DamageVariance             ; DA74
    lda  #$10                       ; DA77
    sta  zp_math_a_lo               ; DA79
    lda  #$00                       ; DA7B
    sta  zp_math_a_hi               ; DA7D
    jsr  Rand                       ; DA7F
    lda  zp_math_a_lo               ; DA82
    bne  @skip4                     ; DA84
    asl  stub_0400                  ; DA86
    rol  $0401                      ; DA89
@skip4:
    lda  stub_0400                  ; DA8C
    sta  battle_damage              ; DA8F
    lda  $0401                      ; DA92
    sta  $060D                      ; DA95
    rts                             ; DA98

PartyTurn:
    ldx  battle_actor               ; DA99
    lda  party_ids,x                ; DA9C
    tax                             ; DA9F
    lda  char_hp_lo,x               ; DAA0
    ora  char_hp_hi,x               ; DAA3
    bne  @skip2                     ; DAA6
    lda  $6FC1                      ; DAA8
    cmp  #$02                       ; DAAB
    bne  @done                      ; DAAD
    lda  $6FC2                      ; DAAF
    bmi  @skip                      ; DAB2
    tax                             ; DAB4
    inc  char_maxhp_hi+6,x          ; DAB5
    rts                             ; DAB8

@skip:
    and  #$7F                       ; DAB9
    tax                             ; DABB
    lda  weapon_use_hi+99,x         ; DABC
    ora  #$80                       ; DABF
    sta  weapon_use_hi+99,x         ; DAC1
@done:
    rts                             ; DAC4

@skip2:
    lda  $6FC1                      ; DAC5
    asl  a                          ; DAC8
    tax                             ; DAC9
    lda  PartyTurnTable,x                    ; DACA
    sta  $02                        ; DACD
    inx                             ; DACF
    lda  PartyTurnTable,x                    ; DAD0
    sta  $03                        ; DAD3
    jmp  ($02)                      ; DAD5

PartyTurnTable:
    .word PartyTurnTable_00, PartyMagic, PartyItem, PartyTurnTable_03                       ; DAD8
PartyTurnTable_00:
    jsr  WeaponUse                  ; DAE0
    jsr  NextLivingEnemy            ; DAE3
    jsr  ShowPartyAttackMsg                    ; DAE6
    jsr  CalcPartyAttack            ; DAE9
    lda  battle_damage              ; DAEC
    ora  $060D                      ; DAEF
    beq  @skip                      ; DAF2
    jsr  ShowDamageOnEnemy                    ; DAF4
    jsr  DamageEnemy                ; DAF7
    bcs  @done                      ; DAFA
    jsr  ClearEnemyTiles                    ; DAFC
    ldx  $6FC0                      ; DAFF
    lda  battle_actor               ; DB02
    sta  $6FC4,x                    ; DB05
    jsr  AllEnemiesDead             ; DB08
    bcc  @done                      ; DB0B
    pla                             ; DB0D
    pla                             ; DB0E
    pla                             ; DB0F
    jsr  NextPartyAction                    ; DB10
    pla                             ; DB13
    pla                             ; DB14
    jmp  BattleMain_Tail3                      ; DB15

@done:
    rts                             ; DB18

@skip:
    jsr  ShowMissOnEnemy                    ; DB19
    rts                             ; DB1C

EnemyNumberPos:
    lda  $6F46                      ; DB1D
    asl  a                          ; DB20
    tax                             ; DB21
    lda  EnemyNumberPosTable,x                    ; DB22
    sta  $02                        ; DB25
    inx                             ; DB27
    lda  EnemyNumberPosTable,x                    ; DB28
    sta  $03                        ; DB2B
    lda  $6FC0                      ; DB2D
    asl  a                          ; DB30
    tay                             ; DB31
    lda  ($02),y                    ; DB32
    sta  zp_sprite_x                ; DB34
    iny                             ; DB36
    lda  ($02),y                    ; DB37
    sta  zp_battle_cursor_y         ; DB39
    rts                             ; DB3B

; by enemy layout $6F46 0-2: the damage-number position list EnemyNumberPos reads
EnemyNumberPosTable:
    .word EnemyNumberPosTable_00, EnemyNumberPosTable_01, EnemyNumberPosTable_02 ; DB3C
; layout 0: (x, y) of the damage number over enemy slot 0-5 ($6FC0): 30 60, 30 90, 60 60, 60 90, 90 60, 90 90
EnemyNumberPosTable_00:
    .byte $30,$60                                               ; DB42 slot 0
    .byte $30,$90                                               ; DB44 slot 1
    .byte $60,$60                                               ; DB46 slot 2
    .byte $60,$90                                               ; DB48 slot 3
    .byte $90,$60                                               ; DB4A slot 4
    .byte $90,$90                                               ; DB4C slot 5
; layout 1: (x, y) of the damage number over slot 0-4: 30 90, 60 60, 60 90, 90 60, 90 90 (was .byte $4E,$DB in the table before 2026-11-29)
EnemyNumberPosTable_01:
    .byte $30,$90                                               ; DB4E slot 0
    .byte $60,$60                                               ; DB50 slot 1
    .byte $60,$90                                               ; DB52 slot 2
    .byte $90,$60                                               ; DB54 slot 3
    .byte $90,$90                                               ; DB56 slot 4
; layout 2: one entry only, (x, y) 60 80 for slot 0 (a higher slot would read the code that follows)
EnemyNumberPosTable_02:
    .byte $60,$80                                               ; DB58 slot 0
ShowMissOnEnemy:
    jsr  EnemyNumberPos                    ; DB5A
    lda  #$00                       ; DB5D
    sta  $0617                      ; DB5F
    jsr  ShowMissSprites                    ; DB62
    rts                             ; DB65

ShowHealOnEnemySelf:
    lda  $6FC0                      ; DB66
    pha                             ; DB69
    lda  battle_actor               ; DB6A
    sta  $6FC0                      ; DB6D
    jsr  EnemyNumberPos                    ; DB70
    lda  #$02                       ; DB73
    sta  $0617                      ; DB75
    jsr  ShowDamageNumber                    ; DB78
    pla                             ; DB7B
    sta  $6FC0                      ; DB7C
    rts                             ; DB7F

ShowDamageOnEnemy:
    jsr  EnemyNumberPos                    ; DB80
    lda  #$01                       ; DB83
    sta  $0617                      ; DB85
    jsr  ShowDamageNumber                    ; DB88
    rts                             ; DB8B

; carry set
AllEnemiesDead:
    ldx  #$00                       ; DB8C
@loop:
    lda  enemy_hp_lo,x              ; DB8E
    ora  enemy_hp_hi,x              ; DB91
    bne  @skip                      ; DB94
    inx                             ; DB96
    cpx  enemy_count                ; DB97
    bcc  @loop                      ; DB9A
    sec                             ; DB9C
    rts                             ; DB9D

@skip:
    clc                             ; DB9E
    rts                             ; DB9F

; 060F set = immune
DamageEnemy:
    lda  enemy_invincible           ; DBA0
    beq  @skip                      ; DBA3
    sec                             ; DBA5
    rts                             ; DBA6

@skip:
    ldx  $6FC0                      ; DBA7
    lda  enemy_hp_lo,x              ; DBAA
    sec                             ; DBAD
    sbc  battle_damage              ; DBAE
    sta  enemy_hp_lo,x              ; DBB1
    lda  enemy_hp_hi,x              ; DBB4
    sbc  $060D                      ; DBB7
    sta  enemy_hp_hi,x              ; DBBA
    bcc  @skip2                     ; DBBD
    lda  enemy_hp_lo,x              ; DBBF
    ora  enemy_hp_hi,x              ; DBC2
    beq  @skip3                     ; DBC5
    sec                             ; DBC7
    rts                             ; DBC8

@skip2:
    lda  #$00                       ; DBC9
    sta  enemy_hp_lo,x              ; DBCB
    sta  enemy_hp_hi,x              ; DBCE
@skip3:
    clc                             ; DBD1
    rts                             ; DBD2

CalcPartyAttack:
    lda  #$10                       ; DBD3
    sta  zp_math_a_lo               ; DBD5
    lda  #$00                       ; DBD7
    sta  zp_math_a_hi               ; DBD9
    jsr  Rand                       ; DBDB
    lda  zp_math_a_lo               ; DBDE
    beq  @skip                      ; DBE0
    jsr  LoadEnemyDefense           ; DBE2
    lda  $6F88                      ; DBE5
    and  #$0F                       ; DBE8
    cmp  #$01                       ; DBEA
    bne  @skip2                     ; DBEC
@skip:
    lda  #$00                       ; DBEE
    sta  battle_damage              ; DBF0
    sta  $060D                      ; DBF3
    rts                             ; DBF6

@skip2:
    lda  $6F88                      ; DBF7
    lsr  a                          ; DBFA
    lsr  a                          ; DBFB
    lsr  a                          ; DBFC
    lsr  a                          ; DBFD
    cmp  #$01                       ; DBFE
    beq  @skip                      ; DC00
    jsr  LoadPartyOffense           ; DC02
    ldx  battle_actor               ; DC05
    lda  party_ids,x                ; DC08
    tax                             ; DC0B
    lda  char_level,x               ; DC0C
    asl  a                          ; DC0F
    sta  stub_0400                  ; DC10
    lda  #$00                       ; DC13
    sta  $0401                      ; DC15
    sta  $0402                      ; DC18
    sta  $0403                      ; DC1B
    sta  $0405                      ; DC1E
    lda  #$05                       ; DC21
    sta  $0404                      ; DC23
    jsr  Div32_16                   ; DC26
    lda  stub_0400                  ; DC29
    clc                             ; DC2C
    adc  #$02                       ; DC2D
    sta  stub_0400                  ; DC2F
    lda  $0401                      ; DC32
    adc  #$00                       ; DC35
    sta  $0401                      ; DC37
    lda  $6F25                      ; DC3A
    sta  $0402                      ; DC3D
    lda  #$00                       ; DC40
    sta  $0403                      ; DC42
    jsr  Mul16                      ; DC45
    lda  $6F2F                      ; DC48
    sta  $0402                      ; DC4B
    lda  $6F30                      ; DC4E
    sta  $0403                      ; DC51
    jsr  Mul16                      ; DC54
    lda  $6F76                      ; DC57
    sta  $0404                      ; DC5A
    lda  $6F77                      ; DC5D
    sta  $0405                      ; DC60
    jsr  Div32_16                   ; DC63
    lda  #$32                       ; DC66
    sta  $0404                      ; DC68
    lda  #$00                       ; DC6B
    sta  $0405                      ; DC6D
    jsr  Div32_16                   ; DC70
    lda  stub_0400                  ; DC73
    clc                             ; DC76
    adc  #$02                       ; DC77
    sta  stub_0400                  ; DC79
    lda  $0401                      ; DC7C
    adc  #$00                       ; DC7F
    sta  $0401                      ; DC81
    lda  $6F89                      ; DC84
    and  #$0F                       ; DC87
    cmp  #$01                       ; DC89
    bne  @skip3                     ; DC8B
    asl  stub_0400                  ; DC8D
    rol  $0401                      ; DC90
@skip3:
    jsr  DamageVariance             ; DC93
    lda  #$10                       ; DC96
    sta  zp_math_a_lo               ; DC98
    lda  #$00                       ; DC9A
    sta  zp_math_a_hi               ; DC9C
    jsr  Rand                       ; DC9E
    lda  zp_math_a_lo               ; DCA1
    bne  @skip4                     ; DCA3
    asl  stub_0400                  ; DCA5
    rol  $0401                      ; DCA8
@skip4:
    lda  stub_0400                  ; DCAB
    sta  battle_damage              ; DCAE
    lda  $0401                      ; DCB1
    sta  $060D                      ; DCB4
    rts                             ; DCB7

LoadPartyOffense:
    lda  #$05                       ; DCB8
    sta  $0141                      ; DCBA
    lda  zp_cur_bank                ; DCBD
    sta  $0149                      ; DCBF
    lda  #>(Bank05Tables+6)         ; DCC2
    sta  $03                        ; DCC4
    lda  #<(Bank05Tables+6)         ; DCC6
    sta  $02                        ; DCC8
    ldy  #$00                       ; DCCA
    jsr  FarRead_Text               ; DCCC
    pha                             ; DCCF
    iny                             ; DCD0
    jsr  FarRead_Text               ; DCD1
    sta  $03                        ; DCD4
    pla                             ; DCD6
    sta  $02                        ; DCD7
    ldx  battle_actor               ; DCD9
    lda  party_ids,x                ; DCDC
    sta  stub_0400                  ; DCDF
    lda  #$0E                       ; DCE2
    sta  $0402                      ; DCE4
    lda  #$00                       ; DCE7
    sta  $0401                      ; DCE9
    sta  $0403                      ; DCEC
    jsr  Mul16                      ; DCEF
    lda  $02                        ; DCF2
    clc                             ; DCF4
    adc  stub_0400                  ; DCF5
    sta  $02                        ; DCF8
    lda  $03                        ; DCFA
    adc  $0401                      ; DCFC
    sta  $03                        ; DCFF
    ldx  battle_actor               ; DD01
    lda  party_ids,x                ; DD04
    tax                             ; DD07
    lda  char_level,x               ; DD08
    sta  zp_num_hi                  ; DD0B
    ldy  #$02                       ; DD0D
    jsr  FarRead_Text               ; DD0F
    sta  zp_num_lo                  ; DD12
    iny                             ; DD14
    jsr  FarRead_Text               ; DD15
    sta  zp_num_mid                 ; DD18
    jsr  CalcStat                   ; DD1A
    lda  zp_num_lo                  ; DD1D
    sta  $6F2F                      ; DD1F
    lda  zp_num_mid                 ; DD22
    sta  $6F30                      ; DD24
    ldy  #$06                       ; DD27
    jsr  FarRead_Text               ; DD29
    sta  zp_num_lo                  ; DD2C
    iny                             ; DD2E
    jsr  FarRead_Text               ; DD2F
    sta  zp_num_mid                 ; DD32
    jsr  CalcStat                   ; DD34
    lda  zp_num_lo                  ; DD37
    sta  $6F33                      ; DD39
    lda  zp_num_mid                 ; DD3C
    sta  $6F34                      ; DD3E
    jsr  SumEquipBonus              ; DD41
    lda  $6F2F                      ; DD44
    clc                             ; DD47
    adc  $0402                      ; DD48
    sta  $6F2F                      ; DD4B
    lda  $6F30                      ; DD4E
    adc  $0403                      ; DD51
    sta  $6F30                      ; DD54
    lda  $6F33                      ; DD57
    clc                             ; DD5A
    adc  $0406                      ; DD5B
    sta  $6F33                      ; DD5E
    lda  $6F34                      ; DD61
    adc  $0407                      ; DD64
    sta  $6F34                      ; DD67
    lda  weapon,x                   ; DD6A
    beq  @skip                      ; DD6D
    sta  sel_id                     ; DD6F
    jsr  LoadWeapon                 ; DD72
    rts                             ; DD75

@skip:
    lda  #$0F                       ; DD76
    sta  $6F25                      ; DD78
    rts                             ; DD7B

LoadEnemyDefense:
    lda  #$05                       ; DD7C
    sta  $0141                      ; DD7E
    lda  zp_cur_bank                ; DD81
    sta  $0149                      ; DD83
    lda  #>(Bank05Tables+6)         ; DD86
    sta  $03                        ; DD88
    lda  #<(Bank05Tables+6)         ; DD8A
    sta  $02                        ; DD8C
    ldy  #$00                       ; DD8E
    jsr  FarRead_Text               ; DD90
    pha                             ; DD93
    iny                             ; DD94
    jsr  FarRead_Text               ; DD95
    sta  $03                        ; DD98
    pla                             ; DD9A
    sta  $02                        ; DD9B
    ldx  $6FC0                      ; DD9D
    lda  enemy_ids,x                ; DDA0
    sec                             ; DDA3
    sbc  #$01                       ; DDA4
    sta  stub_0400                  ; DDA6
    lda  #$0E                       ; DDA9
    sta  $0402                      ; DDAB
    lda  #$00                       ; DDAE
    sta  $0401                      ; DDB0
    sta  $0403                      ; DDB3
    jsr  Mul16                      ; DDB6
    lda  $02                        ; DDB9
    clc                             ; DDBB
    adc  stub_0400                  ; DDBC
    sta  $02                        ; DDBF
    lda  $03                        ; DDC1
    adc  $0401                      ; DDC3
    sta  $03                        ; DDC6
    ldx  $6FC0                      ; DDC8
    lda  enemy_levels,x             ; DDCB
    sta  zp_num_hi                  ; DDCE
    ldy  #$04                       ; DDD0
    jsr  FarRead_Text               ; DDD2
    sta  zp_num_lo                  ; DDD5
    iny                             ; DDD7
    jsr  FarRead_Text               ; DDD8
    sta  zp_num_mid                 ; DDDB
    jsr  CalcStat                   ; DDDD
    lda  zp_num_lo                  ; DDE0
    sta  $6F76                      ; DDE2
    lda  zp_num_mid                 ; DDE5
    sta  $6F77                      ; DDE7
    ldy  #$08                       ; DDEA
    jsr  FarRead_Text               ; DDEC
    sta  zp_num_lo                  ; DDEF
    iny                             ; DDF1
    jsr  FarRead_Text               ; DDF2
    sta  zp_num_mid                 ; DDF5
    jsr  CalcStat                   ; DDF7
    lda  zp_num_lo                  ; DDFA
    sta  $6F7A                      ; DDFC
    lda  zp_num_mid                 ; DDFF
    sta  $6F7B                      ; DE01
    ldy  #$0C                       ; DE04
    jsr  FarRead_Text               ; DE06
    sta  $6F88                      ; DE09
    iny                             ; DE0C
    jsr  FarRead_Text               ; DE0D
    sta  $6F89                      ; DE10
    rts                             ; DE13

NextLivingEnemy:
    ldx  $6FC0                      ; DE14
@loop:
    lda  enemy_hp_lo,x              ; DE17
    ora  enemy_hp_hi,x              ; DE1A
    bne  @skip                      ; DE1D
    inx                             ; DE1F
    cpx  enemy_count                ; DE20
    bcc  @loop                      ; DE23
    ldx  #$00                       ; DE25
    beq  @loop                      ; DE27
@skip:
    stx  $6FC0                      ; DE29
    rts                             ; DE2C

ShowPartyAttackMsg:
    jsr  ClearMessageBox                    ; DE2D
    lda  #$02                       ; DE30
    sta  $0618                      ; DE32
    lda  #$03                       ; DE35
    sta  $0619                      ; DE37
    lda  #$01                       ; DE3A
    sta  $0A                        ; DE3C
    lda  #$D0                       ; DE3E
    sta  $09                        ; DE40
    lda  #$22                       ; DE42
    sta  $0F                        ; DE44
    lda  #$A4                       ; DE46
    sta  $0E                        ; DE48
    jsr  ShowActorName              ; DE4A
    lda  #$22                       ; DE4D
    sta  $0F                        ; DE4F
    lda  #$E4                       ; DE51
    sta  $0E                        ; DE53
    jsr  MsgGlyph21                    ; DE55
    lda  #$23                       ; DE58
    sta  $0F                        ; DE5A
    lda  #$24                       ; DE5C
    sta  $0E                        ; DE5E
    jsr  ShowEnemyName                    ; DE60
    jsr  ActorStepCast                    ; DE63
    lda  #$00                       ; DE66
    jsr  Far_PlaySfx                ; DE68
    jsr  WaitNMI                    ; DE6B
    lda  #$04                       ; DE6E
    jsr  FlashEnemy                    ; DE70
    jsr  ActorStepBack                    ; DE73
    rts                             ; DE76

RedrawBattleBoxes:
    jsr  ClearBox30                    ; DE77
    jsr  MessageBox10                    ; DE7A
    jsr  DrawEnemyNames                    ; DE7D
    jsr  MessageBox20                    ; DE80
    jsr  DrawPartyNames0                    ; DE83
    jsr  DrawPartyHp                    ; DE86
    rts                             ; DE89

PartyTurnTable_03:
    jsr  ClearMessageBox                    ; DE8A
    lda  #$02                       ; DE8D
    sta  $0618                      ; DE8F
    lda  #$03                       ; DE92
    sta  $0619                      ; DE94
    lda  #$01                       ; DE97
    sta  $0A                        ; DE99
    lda  #$D0                       ; DE9B
    sta  $09                        ; DE9D
    lda  #$22                       ; DE9F
    sta  $0F                        ; DEA1
    lda  #$A4                       ; DEA3
    sta  $0E                        ; DEA5
    jsr  ShowActorName              ; DEA7
    lda  #$22                       ; DEAA
    sta  $0F                        ; DEAC
    lda  #$E4                       ; DEAE
    sta  $0E                        ; DEB0
    jsr  MsgGlyph24                    ; DEB2
    lda  $0A                        ; DEB5
    pha                             ; DEB7
    lda  $09                        ; DEB8
    pha                             ; DEBA
    jsr  ActorStepRight                    ; DEBB
    jsr  FleeRoll                   ; DEBE
    bcs  @skip                      ; DEC1
    pla                             ; DEC3
    sta  $09                        ; DEC4
    pla                             ; DEC6
    sta  $0A                        ; DEC7
    lda  #$23                       ; DEC9
    sta  $0F                        ; DECB
    lda  #$24                       ; DECD
    sta  $0E                        ; DECF
    jsr  MsgNoEscape                    ; DED1
    ldx  #$0A                       ; DED4
    jsr  WaitXFrames                ; DED6
    jsr  ActorReturnLeft                    ; DED9
    rts                             ; DEDC

@skip:
    pla                             ; DEDD
    sta  $09                        ; DEDE
    pla                             ; DEE0
    sta  $0A                        ; DEE1
    lda  #$23                       ; DEE3
    sta  $0F                        ; DEE5
    lda  #$24                       ; DEE7
    sta  $0E                        ; DEE9
    jsr  MsgEscaped                    ; DEEB
    lda  #$11                       ; DEEE
    jsr  Far_PlaySfx                ; DEF0
    ldx  #$0A                       ; DEF3
    jsr  WaitXFrames                ; DEF5
    pla                             ; DEF8
    pla                             ; DEF9
    pla                             ; DEFA
    jsr  NextPartyAction                    ; DEFB
    pla                             ; DEFE
    pla                             ; DEFF
    jsr  WaitButtonPress            ; DF00
    lda  #$FF                       ; DF03
    sta  $0610                      ; DF05
    jmp  BattleMain_Tail                      ; DF08

; carry set = escaped
FleeRoll:
    lda  zp_random_battle           ; DF0B
    bne  @skip                      ; DF0D
    clc                             ; DF0F
    rts                             ; DF10

@skip:
    ldx  #$00                       ; DF11
    stx  stub_0400                  ; DF13
    stx  $0401                      ; DF16
    stx  $0402                      ; DF19
    stx  $0403                      ; DF1C
    stx  $0405                      ; DF1F
@loop:
    lda  stub_0400                  ; DF22
    clc                             ; DF25
    adc  enemy_levels,x             ; DF26
    sta  stub_0400                  ; DF29
    lda  $0401                      ; DF2C
    adc  #$00                       ; DF2F
    sta  $0401                      ; DF31
    inx                             ; DF34
    cpx  enemy_count                ; DF35
    bcc  @loop                      ; DF38
    lda  enemy_count                ; DF3A
    sta  $0404                      ; DF3D
    jsr  Div32_16                   ; DF40
    ldx  battle_actor               ; DF43
    lda  party_ids,x                ; DF46
    tax                             ; DF49
    lda  char_level,x               ; DF4A
    sec                             ; DF4D
    sbc  stub_0400                  ; DF4E
    bcs  @skip3                     ; DF51
    eor  #$FF                       ; DF53
    clc                             ; DF55
    adc  #$01                       ; DF56
    cmp  #$0A                       ; DF58
    bcc  @skip2                     ; DF5A
    lda  #$0A                       ; DF5C
@skip2:
    tax                             ; DF5E
    lda  FleeChanceBehind,x                    ; DF5F
    pha                             ; DF62
    lda  #$64                       ; DF63
    sta  zp_math_a_lo               ; DF65
    lda  #$00                       ; DF67
    sta  zp_math_a_hi               ; DF69
    jsr  Rand                       ; DF6B
    pla                             ; DF6E
    cmp  zp_math_a_lo               ; DF6F
    rts                             ; DF71

@skip3:
    cmp  #$0A                       ; DF72
    bcc  @skip4                     ; DF74
    lda  #$0A                       ; DF76
@skip4:
    tax                             ; DF78
    lda  FleeChanceAhead,x                    ; DF79
    cmp  #$64                       ; DF7C
    bcs  @skip5                     ; DF7E
    pha                             ; DF80
    lda  #$64                       ; DF81
    sta  zp_math_a_lo               ; DF83
    lda  #$00                       ; DF85
    sta  zp_math_a_hi               ; DF87
    jsr  Rand                       ; DF89
    pla                             ; DF8C
    cmp  zp_math_a_lo               ; DF8D
    rts                             ; DF8F

@skip5:
    sec                             ; DF90
    rts                             ; DF91

; escape chance in % when the acting member is d = 0-10 levels above the enemies' average (capped at 10): 50 55 ... 100 (100: always)
FleeChanceAhead:
    .byte $32,$37,$3C,$41,$46,$4B,$50,$55,$5A,$5F,$64               ; DF92
; escape chance in % when the member is d = 0-10 levels below the average: 50 50 50 45 40 35 30 30 30 30 30
FleeChanceBehind:
    .byte $32,$32,$32,$2D,$28,$23,$1E,$1E,$1E,$1E,$1E               ; DF9D
WeaponUse:
    ldx  battle_actor               ; DFA8
    lda  party_ids,x                ; DFAB
    tax                             ; DFAE
    lda  weapon,x                   ; DFAF
    beq  @done                      ; DFB2
    sta  sel_id                     ; DFB4
    jsr  LoadWeapon                 ; DFB7
    ldx  sel_id                     ; DFBA
    lda  weapons+99,x               ; DFBD
    clc                             ; DFC0
    adc  #$01                       ; DFC1
    sta  weapons+99,x               ; DFC3
    lda  weapon_use_lo+99,x         ; DFC6
    adc  #$00                       ; DFC9
    sta  weapon_use_lo+99,x         ; DFCB
    bcs  @skip                      ; DFCE
    lda  $6F2C                      ; DFD0
    sec                             ; DFD3
    sbc  weapons+99,x               ; DFD4
    lda  $6F2D                      ; DFD7
    sbc  weapon_use_lo+99,x         ; DFDA
    bcs  @done                      ; DFDD
@skip:
    lda  $6F2C                      ; DFDF
    sta  weapons+99,x               ; DFE2
    lda  $6F2D                      ; DFE5
    sta  weapon_use_lo+99,x         ; DFE8
@done:
    rts                             ; DFEB

HealEnemy:
    tax                             ; DFEC
    lda  enemy_hp_lo,x              ; DFED
    clc                             ; DFF0
    adc  battle_damage              ; DFF1
    sta  enemy_hp_lo,x              ; DFF4
    lda  enemy_hp_hi,x              ; DFF7
    adc  $060D                      ; DFFA
    sta  enemy_hp_hi,x              ; DFFD
    bcs  @skip                      ; E000
    lda  $6F68,x                    ; E002
    sec                             ; E005
    sbc  enemy_hp_lo,x              ; E006
    lda  $6F6E,x                    ; E009
    sbc  enemy_hp_hi,x              ; E00C
    bcs  @done                      ; E00F
@skip:
    lda  $6F68,x                    ; E011
    sta  enemy_hp_lo,x              ; E014
    lda  $6F6E,x                    ; E017
    sta  enemy_hp_hi,x              ; E01A
@done:
    rts                             ; E01D

RandLivingEnemy:
    lda  enemy_count                ; E01E
    cmp  #$02                       ; E021
    bcs  @skip                      ; E023
    lda  #$00                       ; E025
    sta  battle_actor               ; E027
    rts                             ; E02A

@skip:
    lda  enemy_count                ; E02B
    sta  zp_math_a_lo               ; E02E
    lda  #$00                       ; E030
    sta  zp_math_a_hi               ; E032
    jsr  Rand                       ; E034
    ldy  zp_math_a_lo               ; E037
@loop:
    lda  enemy_hp_lo,y              ; E039
    ora  enemy_hp_hi,y              ; E03C
    bne  @skip2                     ; E03F
    iny                             ; E041
    cpy  enemy_count                ; E042
    bcc  @loop                      ; E045
    ldy  #$00                       ; E047
    beq  @loop                      ; E049
@skip2:
    sty  battle_actor               ; E04B
    rts                             ; E04E

PartyMagic:
    lda  $6FC2                      ; E04F
    sta  sel_id                     ; E052
    jsr  SpendSpellPP                    ; E055
    jsr  LoadPartySpell             ; E058
    jsr  SpellUse                   ; E05B
    jsr  MateriaUse                 ; E05E
    lda  $6F2C                      ; E061
    lsr  a                          ; E064
    lsr  a                          ; E065
    bcc  @skip                      ; E066
    jmp  @skip7                     ; E068

@skip:
    lda  $6F2C                      ; E06B
    lsr  a                          ; E06E
    bcc  @skip2                     ; E06F
    jmp  @skip4                     ; E071

@skip2:
    jsr  NextLivingEnemy            ; E074
    jsr  ClearMessageBox                    ; E077
    lda  #$02                       ; E07A
    sta  $0618                      ; E07C
    lda  #$03                       ; E07F
    sta  $0619                      ; E081
    lda  #$01                       ; E084
    sta  $0A                        ; E086
    lda  #$D0                       ; E088
    sta  $09                        ; E08A
    lda  #$22                       ; E08C
    sta  $0F                        ; E08E
    lda  #$A4                       ; E090
    sta  $0E                        ; E092
    jsr  ShowActorName              ; E094
    lda  #$22                       ; E097
    sta  $0F                        ; E099
    lda  #$E4                       ; E09B
    sta  $0E                        ; E09D
    jsr  MsgUsedSpell                    ; E09F
    lda  #$23                       ; E0A2
    sta  $0F                        ; E0A4
    lda  #$24                       ; E0A6
    sta  $0E                        ; E0A8
    jsr  MsgGlyph21                    ; E0AA
    jsr  ShowEnemyName                    ; E0AD
    jsr  ActorStepCast                    ; E0B0
    ldx  #$1F                       ; E0B3
    jsr  WaitXFrames                ; E0B5
    jsr  ActorStepBack                    ; E0B8
    jsr  SpellAnimOnTarget                    ; E0BB
    jsr  CalcPartySpell             ; E0BE
    lda  battle_damage              ; E0C1
    ora  $060D                      ; E0C4
    beq  @skip3                     ; E0C7
    jsr  ShowDamageOnEnemy                    ; E0C9
    jsr  DamageEnemy                ; E0CC
    bcs  @done                      ; E0CF
    jsr  ClearEnemyTiles                    ; E0D1
    ldx  $6FC0                      ; E0D4
    lda  battle_actor               ; E0D7
    sta  $6FC4,x                    ; E0DA
    jsr  AllEnemiesDead             ; E0DD
    bcc  @done                      ; E0E0
    pla                             ; E0E2
    pla                             ; E0E3
    pla                             ; E0E4
    jsr  NextPartyAction                    ; E0E5
    pla                             ; E0E8
    pla                             ; E0E9
    jmp  BattleMain_Tail3                      ; E0EA

@done:
    rts                             ; E0ED

@skip3:
    jsr  ShowMissOnEnemy                    ; E0EE
    rts                             ; E0F1

@skip4:
    jsr  ClearMessageBox                    ; E0F2
    lda  #$02                       ; E0F5
    sta  $0618                      ; E0F7
    lda  #$03                       ; E0FA
    sta  $0619                      ; E0FC
    lda  #$01                       ; E0FF
    sta  $0A                        ; E101
    lda  #$D0                       ; E103
    sta  $09                        ; E105
    lda  #$22                       ; E107
    sta  $0F                        ; E109
    lda  #$A4                       ; E10B
    sta  $0E                        ; E10D
    jsr  ShowActorName              ; E10F
    lda  #$22                       ; E112
    sta  $0F                        ; E114
    lda  #$E4                       ; E116
    sta  $0E                        ; E118
    jsr  MsgUsedSpell                    ; E11A
    lda  #$23                       ; E11D
    sta  $0F                        ; E11F
    lda  #$24                       ; E121
    sta  $0E                        ; E123
    jsr  MsgFightAll                    ; E125
    jsr  ActorStepCast                    ; E128
    ldx  #$1F                       ; E12B
    jsr  WaitXFrames                ; E12D
    jsr  ActorStepBack                    ; E130
    lda  #$00                       ; E133
@loop:
    sta  $6FC0                      ; E135
    tax                             ; E138
    lda  enemy_hp_lo,x              ; E139
    ora  enemy_hp_hi,x              ; E13C
    beq  @skip6                     ; E13F
    jsr  SpellAnimOnTarget                    ; E141
    jsr  CalcPartySpell             ; E144
    lda  battle_damage              ; E147
    ora  $060D                      ; E14A
    beq  @skip5                     ; E14D
    jsr  ShowDamageOnEnemy                    ; E14F
    jsr  DamageEnemy                ; E152
    bcs  @skip6                     ; E155
    jsr  ClearEnemyTiles                    ; E157
    ldx  $6FC0                      ; E15A
    lda  battle_actor               ; E15D
    sta  $6FC4,x                    ; E160
    jsr  AllEnemiesDead             ; E163
    bcc  @skip6                     ; E166
    pla                             ; E168
    pla                             ; E169
    pla                             ; E16A
    jsr  NextPartyAction                    ; E16B
    pla                             ; E16E
    pla                             ; E16F
    jmp  BattleMain_Tail3                      ; E170

@skip5:
    jsr  ShowMissOnEnemy                    ; E173
@skip6:
    lda  $6FC0                      ; E176
    clc                             ; E179
    adc  #$01                       ; E17A
    cmp  enemy_count                ; E17C
    bcc  @loop                      ; E17F
    rts                             ; E181

@skip7:
    lda  $6F2C                      ; E182
    lsr  a                          ; E185
    bcc  @skip8                     ; E186
    jmp  @skip10                    ; E188

@skip8:
    jsr  ClearMessageBox                    ; E18B
    lda  #$02                       ; E18E
    sta  $0618                      ; E190
    lda  #$03                       ; E193
    sta  $0619                      ; E195
    lda  #$01                       ; E198
    sta  $0A                        ; E19A
    lda  #$D0                       ; E19C
    sta  $09                        ; E19E
    lda  #$22                       ; E1A0
    sta  $0F                        ; E1A2
    lda  #$A4                       ; E1A4
    sta  $0E                        ; E1A6
    jsr  ShowActorName              ; E1A8
    lda  #$22                       ; E1AB
    sta  $0F                        ; E1AD
    lda  #$E4                       ; E1AF
    sta  $0E                        ; E1B1
    jsr  MsgUsedSpell                    ; E1B3
    lda  #$23                       ; E1B6
    sta  $0F                        ; E1B8
    lda  #$24                       ; E1BA
    sta  $0E                        ; E1BC
    jsr  MsgPartyHealed                    ; E1BE
    jsr  ActorStepCast                    ; E1C1
    ldx  #$1F                       ; E1C4
    jsr  WaitXFrames                ; E1C6
    jsr  ActorStepBack                    ; E1C9
    ldx  $6FC0                      ; E1CC
    lda  party_ids,x                ; E1CF
    tax                             ; E1D2
    lda  char_hp_lo,x               ; E1D3
    ora  char_hp_hi,x               ; E1D6
    beq  @skip9                     ; E1D9
    jsr  PartySpellAnim             ; E1DB
    jsr  SetDamage6F29b                    ; E1DE
    jsr  ShowHealOnParty                    ; E1E1
    lda  $6FC0                      ; E1E4
    jsr  HealParty                  ; E1E7
    rts                             ; E1EA

@skip9:
    jsr  ClearMessageBox                    ; E1EB
    lda  #$02                       ; E1EE
    sta  $0618                      ; E1F0
    lda  #$03                       ; E1F3
    sta  $0619                      ; E1F5
    lda  #$01                       ; E1F8
    sta  $0A                        ; E1FA
    lda  #$D0                       ; E1FC
    sta  $09                        ; E1FE
    lda  #$22                       ; E200
    sta  $0F                        ; E202
    lda  #$A4                       ; E204
    sta  $0E                        ; E206
    jsr  MsgNoEffect                    ; E208
    ldx  #$0A                       ; E20B
    jsr  WaitXFrames                ; E20D
    rts                             ; E210

@skip10:
    jsr  ClearMessageBox                    ; E211
    lda  #$02                       ; E214
    sta  $0618                      ; E216
    lda  #$03                       ; E219
    sta  $0619                      ; E21B
    lda  #$01                       ; E21E
    sta  $0A                        ; E220
    lda  #$D0                       ; E222
    sta  $09                        ; E224
    lda  #$22                       ; E226
    sta  $0F                        ; E228
    lda  #$A4                       ; E22A
    sta  $0E                        ; E22C
    jsr  ShowActorName              ; E22E
    lda  #$22                       ; E231
    sta  $0F                        ; E233
    lda  #$E4                       ; E235
    sta  $0E                        ; E237
    jsr  MsgUsedSpell                    ; E239
    lda  #$23                       ; E23C
    sta  $0F                        ; E23E
    lda  #$24                       ; E240
    sta  $0E                        ; E242
    jsr  MsgToAll                    ; E244
    jsr  ActorStepCast                    ; E247
    ldx  #$1F                       ; E24A
    jsr  WaitXFrames                ; E24C
    jsr  ActorStepBack                    ; E24F
    jsr  SetDamage6F29b                    ; E252
    lda  #$00                       ; E255
@loop2:
    sta  $6FC0                      ; E257
    tax                             ; E25A
    lda  party_ids,x                ; E25B
    tax                             ; E25E
    lda  char_hp_lo,x               ; E25F
    ora  char_hp_hi,x               ; E262
    beq  @skip11                    ; E265
    jsr  PartySpellAnim             ; E267
    jsr  ShowHealOnParty                    ; E26A
    lda  $6FC0                      ; E26D
    jsr  HealParty                  ; E270
@skip11:
    lda  $6FC0                      ; E273
    clc                             ; E276
    adc  #$01                       ; E277
    cmp  party_count                ; E279
    bcc  @loop2                     ; E27C
    rts                             ; E27E

SpendSpellPP:
    ldx  sel_id                     ; E27F
    dec  spell_use_hi+62,x          ; E282
    rts                             ; E285

SpellUse:
    ldx  sel_id                     ; E286
    lda  spell_level+62,x           ; E289
    clc                             ; E28C
    adc  #$01                       ; E28D
    sta  spell_level+62,x           ; E28F
    lda  spell_use_lo+62,x          ; E292
    adc  #$00                       ; E295
    sta  spell_use_lo+62,x          ; E297
    bcs  @skip                      ; E29A
    lda  $6F2D                      ; E29C
    sec                             ; E29F
    sbc  spell_level+62,x           ; E2A0
    lda  $6F2E                      ; E2A3
    sbc  spell_use_lo+62,x          ; E2A6
    bcs  @done                      ; E2A9
@skip:
    lda  $6F2D                      ; E2AB
    sta  spell_level+62,x           ; E2AE
    lda  $6F2E                      ; E2B1
    sta  spell_use_lo+62,x          ; E2B4
@done:
    rts                             ; E2B7

MateriaUse:
    ldx  battle_actor               ; E2B8
    lda  party_ids,x                ; E2BB
    tax                             ; E2BE
    lda  materia,x                  ; E2BF
    tax                             ; E2C2
    lda  weapon_use_hi+99,x         ; E2C3
    and  #$7F                       ; E2C6
    cmp  #$09                       ; E2C8
    bcs  @done                      ; E2CA
    lda  materia_level+6,x          ; E2CC
    clc                             ; E2CF
    adc  #$01                       ; E2D0
    sta  materia_level+6,x          ; E2D2
    lda  materia_exp_lo+6,x         ; E2D5
    adc  #$00                       ; E2D8
    sta  materia_exp_lo+6,x         ; E2DA
    bcc  @done                      ; E2DD
    lda  #$FF                       ; E2DF
    sta  materia_level+6,x          ; E2E1
    sta  materia_exp_lo+6,x         ; E2E4
@done:
    rts                             ; E2E7

SetDamage6F29b:
    lda  $6F29                      ; E2E8
    sta  battle_damage              ; E2EB
    lda  $6F2A                      ; E2EE
    sta  $060D                      ; E2F1
    rts                             ; E2F4

CalcPartySpell:
    lda  #$10                       ; E2F5
    sta  zp_math_a_lo               ; E2F7
    lda  #$00                       ; E2F9
    sta  zp_math_a_hi               ; E2FB
    jsr  Rand                       ; E2FD
    lda  zp_math_a_lo               ; E300
    beq  @skip                      ; E302
    ldx  battle_actor               ; E304
    lda  party_ids,x                ; E307
    tax                             ; E30A
    lda  materia,x                  ; E30B
    sta  $6F2B                      ; E30E
    jsr  LoadEnemyDefense           ; E311
    lda  $6F88                      ; E314
    and  #$0F                       ; E317
    cmp  $6F2B                      ; E319
    bne  @skip2                     ; E31C
@skip:
    lda  #$00                       ; E31E
    sta  battle_damage              ; E320
    sta  $060D                      ; E323
    rts                             ; E326

@skip2:
    lda  $6F88                      ; E327
    lsr  a                          ; E32A
    lsr  a                          ; E32B
    lsr  a                          ; E32C
    lsr  a                          ; E32D
    cmp  $6F2B                      ; E32E
    beq  @skip                      ; E331
    lda  $6F29                      ; E333
    pha                             ; E336
    lda  $6F2A                      ; E337
    pha                             ; E33A
    lda  $6F2B                      ; E33B
    pha                             ; E33E
    lda  sel_id                     ; E33F
    pha                             ; E342
    jsr  LoadPartyOffense           ; E343
    pla                             ; E346
    sta  sel_id                     ; E347
    pla                             ; E34A
    sta  $6F2B                      ; E34B
    pla                             ; E34E
    sta  $6F2A                      ; E34F
    pla                             ; E352
    sta  $6F29                      ; E353
    ldx  battle_actor               ; E356
    lda  party_ids,x                ; E359
    tax                             ; E35C
    lda  char_level,x               ; E35D
    asl  a                          ; E360
    sta  stub_0400                  ; E361
    lda  #$00                       ; E364
    sta  $0401                      ; E366
    sta  $0402                      ; E369
    sta  $0403                      ; E36C
    sta  $0405                      ; E36F
    lda  #$05                       ; E372
    sta  $0404                      ; E374
    jsr  Div32_16                   ; E377
    lda  stub_0400                  ; E37A
    clc                             ; E37D
    adc  #$02                       ; E37E
    sta  stub_0400                  ; E380
    lda  $0401                      ; E383
    adc  #$00                       ; E386
    sta  $0401                      ; E388
    lda  $6F29                      ; E38B
    sta  $0402                      ; E38E
    lda  $6F2A                      ; E391
    sta  $0403                      ; E394
    jsr  Mul16                      ; E397
    lda  $6F33                      ; E39A
    sta  $0402                      ; E39D
    lda  $6F34                      ; E3A0
    sta  $0403                      ; E3A3
    jsr  Mul16                      ; E3A6
    lda  $6F7A                      ; E3A9
    sta  $0404                      ; E3AC
    lda  $6F7B                      ; E3AF
    sta  $0405                      ; E3B2
    jsr  Div32_16                   ; E3B5
    lda  #$32                       ; E3B8
    sta  $0404                      ; E3BA
    lda  #$00                       ; E3BD
    sta  $0405                      ; E3BF
    jsr  Div32_16                   ; E3C2
    lda  stub_0400                  ; E3C5
    clc                             ; E3C8
    adc  #$02                       ; E3C9
    sta  stub_0400                  ; E3CB
    lda  $0401                      ; E3CE
    adc  #$00                       ; E3D1
    sta  $0401                      ; E3D3
    lda  $6F89                      ; E3D6
    and  #$0F                       ; E3D9
    cmp  $6F2B                      ; E3DB
    bne  @skip3                     ; E3DE
    asl  stub_0400                  ; E3E0
    rol  $0401                      ; E3E3
@skip3:
    jsr  DamageVariance             ; E3E6
    lda  #$10                       ; E3E9
    sta  zp_math_a_lo               ; E3EB
    lda  #$00                       ; E3ED
    sta  zp_math_a_hi               ; E3EF
    jsr  Rand                       ; E3F1
    lda  zp_math_a_lo               ; E3F4
    bne  @skip4                     ; E3F6
    asl  stub_0400                  ; E3F8
    rol  $0401                      ; E3FB
@skip4:
    lda  stub_0400                  ; E3FE
    sta  battle_damage              ; E401
    lda  $0401                      ; E404
    sta  $060D                      ; E407
    rts                             ; E40A

PartyItem:
    lda  $6FC2                      ; E40B
    bpl  @skip                      ; E40E
    jmp  PartyItem_Skip2                      ; E410

@skip:
    sta  sel_id                     ; E413
    jsr  LoadItem                   ; E416
    jsr  ClearMessageBox                    ; E419
    lda  #$02                       ; E41C
    sta  $0618                      ; E41E
    lda  #$03                       ; E421
    sta  $0619                      ; E423
    lda  #$01                       ; E426
    sta  $0A                        ; E428
    lda  #$D0                       ; E42A
    sta  $09                        ; E42C
    lda  #$22                       ; E42E
    sta  $0F                        ; E430
    lda  #$A4                       ; E432
    sta  $0E                        ; E434
    jsr  ShowActorName              ; E436
    lda  #$22                       ; E439
    sta  $0F                        ; E43B
    lda  #$E4                       ; E43D
    sta  $0E                        ; E43F
    jsr  MsgUsedItem                    ; E441
    lda  $6F26                      ; E444
    cmp  #$03                       ; E447
    beq  @skip2                     ; E449
    lda  $0A                        ; E44B
    pha                             ; E44D
    lda  $09                        ; E44E
    pha                             ; E450
    jsr  ActorStepCast                    ; E451
    ldx  #$1F                       ; E454
    jsr  WaitXFrames                ; E456
    jsr  ActorStepBack                    ; E459
    pla                             ; E45C
    sta  $09                        ; E45D
    pla                             ; E45F
    sta  $0A                        ; E460
    lda  #$23                       ; E462
    sta  $0F                        ; E464
    lda  #$24                       ; E466
    sta  $0E                        ; E468
@skip2:
    lda  $6F26                      ; E46A
    asl  a                          ; E46D
    tax                             ; E46E
    lda  PartyItemTable,x                    ; E46F
    sta  $02                        ; E472
    inx                             ; E474
    lda  PartyItemTable,x                    ; E475
    sta  $03                        ; E478
    jmp  ($02)                      ; E47A

PartyItemTable:
    .word PartyItemTable_00, PartyItemTable_01, PartyItemTable_02, PartyItemTable_03                                ; E47D
PartyItemTable_00:
    lda  $6F25                      ; E485
    bne  PartyItem_Skip                      ; E488
    ldx  $6FC0                      ; E48A
    lda  party_ids,x                ; E48D
    tax                             ; E490
    lda  char_hp_lo,x               ; E491
    ora  char_hp_hi,x               ; E494
    beq  PartyItem_Loop                      ; E497
    jsr  MsgHpRestored                    ; E499
    jsr  ItemAnim                   ; E49C
    jsr  ItemHealAmount             ; E49F
    jsr  ShowHealOnParty                    ; E4A2
    lda  $6FC0                      ; E4A5
    jsr  HealParty                  ; E4A8
    rts                             ; E4AB

PartyItem_Loop:
    jsr  MsgNoEffect                    ; E4AC
    ldx  #$0A                       ; E4AF
    jsr  WaitXFrames                ; E4B1
    rts                             ; E4B4

PartyItem_Skip:
    jsr  MsgAllHpRestored                    ; E4B5
    jsr  ItemHealAmount             ; E4B8
    ldx  #$00                       ; E4BB
@loop:
    stx  $6FC0                      ; E4BD
    lda  party_ids,x                ; E4C0
    tax                             ; E4C3
    lda  char_hp_lo,x               ; E4C4
    ora  char_hp_hi,x               ; E4C7
    beq  @skip                      ; E4CA
    jsr  ItemAnim                   ; E4CC
    jsr  ShowHealOnParty                    ; E4CF
    lda  $6FC0                      ; E4D2
    jsr  HealParty                  ; E4D5
@skip:
    ldx  $6FC0                      ; E4D8
    inx                             ; E4DB
    cpx  party_count                ; E4DC
    bcc  @loop                      ; E4DF
    rts                             ; E4E1

PartyItemTable_01:
    jsr  MsgMpRestored                    ; E4E2
    jsr  ItemAnim                   ; E4E5
    jsr  ItemEtherAmount            ; E4E8
    jsr  ShowHealOnParty                    ; E4EB
    ldx  battle_actor               ; E4EE
    lda  $6FBD,x                    ; E4F1
    sta  sel_id                     ; E4F4
    jsr  LoadPartySpell             ; E4F7
    ldx  sel_id                     ; E4FA
    lda  spell_use_hi+62,x          ; E4FD
    clc                             ; E500
    adc  battle_damage              ; E501
    sta  spell_use_hi+62,x          ; E504
    bcs  @skip                      ; E507
    lda  $6F2B                      ; E509
    sec                             ; E50C
    sbc  spell_use_hi+62,x          ; E50D
    bcc  @skip                      ; E510
    rts                             ; E512

@skip:
    lda  $6F2B                      ; E513
    sta  spell_use_hi+62,x          ; E516
    rts                             ; E519

PartyItemTable_02:
    ldx  $6FC0                      ; E51A
    lda  party_ids,x                ; E51D
    tax                             ; E520
    lda  char_hp_lo,x               ; E521
    ora  char_hp_hi,x               ; E524
    bne  PartyItem_Loop                      ; E527
    jsr  MsgRevived                    ; E529
    jsr  ItemAnim                   ; E52C
    nop                             ; E52F
    nop                             ; E530
    nop                             ; E531
    nop                             ; E532
    nop                             ; E533
    jsr  ReviveAmount               ; E534
    nop                             ; E537
    nop                             ; E538
    jsr  ShowHealOnParty                    ; E539
    lda  $6FC0                      ; E53C
    jsr  HealParty                  ; E53F
    lda  $6FC0                      ; E542
    jsr  DrawPartyMember                    ; E545
    rts                             ; E548

PartyItemTable_03:
    lda  $0A                        ; E549
    pha                             ; E54B
    lda  $09                        ; E54C
    pha                             ; E54E
    jsr  ActorStepRight                    ; E54F
    jsr  SmokeEscape                ; E552
    bcs  @skip                      ; E555
    pla                             ; E557
    sta  $09                        ; E558
    pla                             ; E55A
    sta  $0A                        ; E55B
    lda  #$23                       ; E55D
    sta  $0F                        ; E55F
    lda  #$24                       ; E561
    sta  $0E                        ; E563
    jsr  MsgNoEscape                    ; E565
    ldx  #$0A                       ; E568
    jsr  WaitXFrames                ; E56A
    jsr  ActorReturnLeft                    ; E56D
    rts                             ; E570

@skip:
    pla                             ; E571
    sta  $09                        ; E572
    pla                             ; E574
    sta  $0A                        ; E575
    lda  #$23                       ; E577
    sta  $0F                        ; E579
    lda  #$24                       ; E57B
    sta  $0E                        ; E57D
    jsr  MsgEscaped                    ; E57F
    lda  #$11                       ; E582
    jsr  Far_PlaySfx                ; E584
    ldx  #$0A                       ; E587
    jsr  WaitXFrames                ; E589
    pla                             ; E58C
    pla                             ; E58D
    pla                             ; E58E
    jsr  NextPartyAction                    ; E58F
    pla                             ; E592
    pla                             ; E593
    jsr  WaitButtonPress            ; E594
    lda  #$FF                       ; E597
    sta  $0610                      ; E599
    jmp  BattleMain_Tail                      ; E59C

PartyItem_Skip2:
    and  #$7F                       ; E59F
    sta  sel_id                     ; E5A1
    jsr  ClearMessageBox                    ; E5A4
    lda  #$02                       ; E5A7
    sta  $0618                      ; E5A9
    lda  #$03                       ; E5AC
    sta  $0619                      ; E5AE
    lda  #$01                       ; E5B1
    sta  $0A                        ; E5B3
    lda  #$D0                       ; E5B5
    sta  $09                        ; E5B7
    lda  #$22                       ; E5B9
    sta  $0F                        ; E5BB
    lda  #$A4                       ; E5BD
    sta  $0E                        ; E5BF
    jsr  ShowActorName              ; E5C1
    lda  #$22                       ; E5C4
    sta  $0F                        ; E5C6
    lda  #$E4                       ; E5C8
    sta  $0E                        ; E5CA
    jsr  MsgItemTo                    ; E5CC
    lda  #$23                       ; E5CF
    sta  $0F                        ; E5D1
    lda  #$24                       ; E5D3
    sta  $0E                        ; E5D5
    jsr  MsgEquipped                    ; E5D7
    jsr  ActorStepCast                    ; E5DA
    ldx  #$1F                       ; E5DD
    jsr  WaitXFrames                ; E5DF
    jsr  ActorStepBack                    ; E5E2
    ldx  $6FC0                      ; E5E5
    lda  party_ids,x                ; E5E8
    tax                             ; E5EB
    lda  materia,x                  ; E5EC
    beq  @skip                      ; E5EF
    tay                             ; E5F1
    lda  weapon_use_hi+99,y         ; E5F2
    ora  #$80                       ; E5F5
    sta  weapon_use_hi+99,y         ; E5F7
@skip:
    lda  sel_id                     ; E5FA
    sta  materia,x                  ; E5FD
    rts                             ; E600

ItemHealAmount:
    lda  $6F27                      ; E601
    asl  a                          ; E604
    tax                             ; E605
    lda  ItemHealAmounts,x                    ; E606
    sta  battle_damage              ; E609
    inx                             ; E60C
    lda  ItemHealAmounts,x                    ; E60D
    sta  $060D                      ; E610
    rts                             ; E613

ItemEtherAmount:
    ldx  $6F27                      ; E614
    lda  EtherAmounts,x                    ; E617
    sta  battle_damage              ; E61A
    lda  #$00                       ; E61D
    sta  $060D                      ; E61F
    rts                             ; E622

; carry set in random battles
SmokeEscape:
    lda  zp_random_battle           ; E623
    bne  @skip                      ; E625
    clc                             ; E627
    rts                             ; E628

@skip:
    sec                             ; E629
    rts                             ; E62A

AvgPartyLevel:
    lda  #$00                       ; E62B
    sta  stub_0400                  ; E62D
    sta  $0401                      ; E630
    ldx  #$00                       ; E633
@loop:
    lda  party_ids,x                ; E635
    tay                             ; E638
    lda  char_level,y               ; E639
    clc                             ; E63C
    adc  stub_0400                  ; E63D
    sta  stub_0400                  ; E640
    lda  $0401                      ; E643
    adc  #$00                       ; E646
    sta  $0401                      ; E648
    inx                             ; E64B
    cpx  party_count                ; E64C
    bcc  @loop                      ; E64F
    lda  party_count                ; E651
    sta  $0404                      ; E654
    lda  #$00                       ; E657
    sta  $0405                      ; E659
    sta  $0402                      ; E65C
    sta  $0403                      ; E65F
    jsr  Div32_16                   ; E662
    lda  stub_0400                  ; E665
    sta  $6F25                      ; E668
    rts                             ; E66B

AvgEnemyLevel:
    lda  #$00                       ; E66C
    sta  stub_0400                  ; E66E
    sta  $0401                      ; E671
    ldx  #$00                       ; E674
@loop:
    lda  enemy_levels,x             ; E676
    clc                             ; E679
    adc  stub_0400                  ; E67A
    sta  stub_0400                  ; E67D
    lda  $0401                      ; E680
    adc  #$00                       ; E683
    sta  $0401                      ; E685
    inx                             ; E688
    cpx  enemy_count                ; E689
    bcc  @loop                      ; E68C
    lda  enemy_count                ; E68E
    sta  $0404                      ; E691
    lda  #$00                       ; E694
    sta  $0405                      ; E696
    sta  $0402                      ; E699
    sta  $0403                      ; E69C
    jsr  Div32_16                   ; E69F
    lda  stub_0400                  ; E6A2
    sta  $6F26                      ; E6A5
    rts                             ; E6A8

VictoryExpGil:
    jsr  AvgPartyLevel                    ; E6A9
    sta  $6F25                      ; E6AC
    jsr  AvgEnemyLevel                    ; E6AF
    sta  $6F26                      ; E6B2
    jsr  ExpForLevelGap                    ; E6B5
    lda  stub_0400                  ; E6B8
    ora  $0401                      ; E6BB
    bne  @skip                      ; E6BE
    rts                             ; E6C0

@skip:
    lda  enemy_count                ; E6C1
    sta  $0402                      ; E6C4
    lda  #$00                       ; E6C7
    sta  $0403                      ; E6C9
    jsr  Mul16                      ; E6CC
    lda  stub_0400                  ; E6CF
    sta  $6F25                      ; E6D2
    lda  $0401                      ; E6D5
    sta  $6F26                      ; E6D8
    lda  $0402                      ; E6DB
    sta  $6F27                      ; E6DE
    lda  $0403                      ; E6E1
    sta  $6F28                      ; E6E4
    jsr  ShowExpGained                    ; E6E7
    lda  $6F25                      ; E6EA
    sta  stub_0400                  ; E6ED
    lda  $6F26                      ; E6F0
    sta  $0401                      ; E6F3
    lda  $6F27                      ; E6F6
    sta  $0402                      ; E6F9
    lda  $6F28                      ; E6FC
    sta  $0403                      ; E6FF
    lda  party_count                ; E702
    sta  $0404                      ; E705
    lda  #$00                       ; E708
    sta  $0405                      ; E70A
    jsr  Div32_16                   ; E70D
    ldx  #$00                       ; E710
@loop:
    lda  party_ids,x                ; E712
    tay                             ; E715
    lda  char_level,y               ; E716
    cmp  #$64                       ; E719
    bcs  @skip2                     ; E71B
    lda  exp_lo,y                   ; E71D
    clc                             ; E720
    adc  stub_0400                  ; E721
    sta  exp_lo,y                   ; E724
    lda  exp_mid,y                  ; E727
    adc  $0401                      ; E72A
    sta  exp_mid,y                  ; E72D
    lda  exp_hi,y                   ; E730
    adc  #$00                       ; E733
    sta  exp_hi,y                   ; E735
@skip2:
    inx                             ; E738
    cpx  party_count                ; E739
    bcc  @loop                      ; E73C
    lda  $6F25                      ; E73E
    sta  stub_0400                  ; E741
    lda  $6F26                      ; E744
    sta  $0401                      ; E747
    lda  $6F27                      ; E74A
    sta  $0402                      ; E74D
    lda  $6F28                      ; E750
    sta  $0403                      ; E753
    lda  #$00                       ; E756
    sta  $0405                      ; E758
    lda  #$05                       ; E75B
    sta  $0404                      ; E75D
    jsr  Div32_16                   ; E760
    lda  stub_0400                  ; E763
    ora  $0401                      ; E766
    beq  @done                      ; E769
    lda  gil                        ; E76B
    clc                             ; E76E
    adc  stub_0400                  ; E76F
    sta  gil                        ; E772
    lda  gil+1                      ; E775
    adc  $0401                      ; E778
    sta  gil+1                      ; E77B
    lda  gil+2                      ; E77E
    adc  #$00                       ; E781
    sta  gil+2                      ; E783
    lda  stub_0400                  ; E786
    sta  $6F25                      ; E789
    lda  $0401                      ; E78C
    sta  $6F26                      ; E78F
    jsr  ShowGilGained                    ; E792
@done:
    rts                             ; E795

ExpForLevelGap:
    lda  $6F25                      ; E796
    sec                             ; E799
    sbc  $6F26                      ; E79A
    bcs  @skip2                     ; E79D
    eor  #$FF                       ; E79F
    clc                             ; E7A1
    adc  #$01                       ; E7A2
    cmp  #$0B                       ; E7A4
    bcc  @skip                      ; E7A6
    lda  #$0A                       ; E7A8
@skip:
    asl  a                          ; E7AA
    tax                             ; E7AB
    lda  ExpWhenBehind,x                    ; E7AC
    sta  stub_0400                  ; E7AF
    inx                             ; E7B2
    lda  ExpWhenBehind,x                    ; E7B3
    sta  $0401                      ; E7B6
    jsr  DamageVariance             ; E7B9
    rts                             ; E7BC

@loop:
    lda  #$00                       ; E7BD
    sta  stub_0400                  ; E7BF
    sta  $0401                      ; E7C2
    rts                             ; E7C5

@skip2:
    cmp  #$0A                       ; E7C6
    bcs  @loop                      ; E7C8
    asl  a                          ; E7CA
    tax                             ; E7CB
    lda  ExpWhenAhead,x                    ; E7CC
    sta  stub_0400                  ; E7CF
    inx                             ; E7D2
    lda  ExpWhenAhead,x                    ; E7D3
    sta  $0401                      ; E7D6
    jsr  DamageVariance             ; E7D9
    rts                             ; E7DC

; exp per enemy (before DamageVariance) when the party's average level is d = 0-9 above the enemies' (10+: none, so
; entry 10 is never read)
ExpWhenAhead:
    .word 200                                                   ; E7DD d = 0
    .word 180                                                   ; E7DF d = 1
    .word 150                                                   ; E7E1 d = 2
    .word 120                                                   ; E7E3 d = 3
    .word 90                                                    ; E7E5 d = 4
    .word 70                                                    ; E7E7 d = 5
    .word 55                                                    ; E7E9 d = 6
    .word 40                                                    ; E7EB d = 7
    .word 20                                                    ; E7ED d = 8
    .word 10                                                    ; E7EF d = 9
    .word 0                                                     ; E7F1 d = 10
; exp per enemy when the party is d = 1-10 levels below the enemies (capped at 10; entry 0 is never read: d = 0 goes to ExpWhenAhead)
ExpWhenBehind:
    .word 200                                                   ; E7F3 d = 0
    .word 220                                                   ; E7F5 d = 1
    .word 260                                                   ; E7F7 d = 2
    .word 300                                                   ; E7F9 d = 3
    .word 300                                                   ; E7FB d = 4
    .word 300                                                   ; E7FD d = 5
    .word 340                                                   ; E7FF d = 6
    .word 376                                                   ; E801 d = 7
    .word 376                                                   ; E803 d = 8
    .word 424                                                   ; E805 d = 9
    .word 776                                                   ; E807 d = 10
ShowExpGained:
    jsr  ClearMessageBox                    ; E809
    lda  #$02                       ; E80C
    sta  $0618                      ; E80E
    lda  #$03                       ; E811
    sta  $0619                      ; E813
    lda  #$01                       ; E816
    sta  $0A                        ; E818
    lda  #$D0                       ; E81A
    sta  $09                        ; E81C
    lda  #$22                       ; E81E
    sta  $0F                        ; E820
    lda  #$A4                       ; E822
    sta  $0E                        ; E824
    lda  #$33                       ; E826
    sta  $69                        ; E828
    lda  #<(MenuGroups)             ; E82A
    sta  $6A                        ; E82C
    jsr  MenuString                 ; E82E
    jsr  WaitNMI                    ; E831
    lda  #$00                       ; E834
    sta  $0617                      ; E836
    lda  #$15                       ; E839
    sta  zp_fill_tile               ; E83B
    lda  #$06                       ; E83D
    sta  zp_num_width               ; E83F
    lda  $6F25                      ; E841
    sta  zp_num_lo                  ; E844
    lda  $6F26                      ; E846
    sta  zp_num_mid                 ; E849
    lda  $6F27                      ; E84B
    sta  zp_num_hi                  ; E84E
    jsr  DrawBigNumber                    ; E850
    jsr  WaitButtonPress            ; E853
    rts                             ; E856

ShowGilGained:
    jsr  ClearMessageBox                    ; E857
    lda  #$02                       ; E85A
    sta  $0618                      ; E85C
    lda  #$03                       ; E85F
    sta  $0619                      ; E861
    lda  #$01                       ; E864
    sta  $0A                        ; E866
    lda  #$D0                       ; E868
    sta  $09                        ; E86A
    lda  #$22                       ; E86C
    sta  $0F                        ; E86E
    lda  #$A4                       ; E870
    sta  $0E                        ; E872
    lda  #$34                       ; E874
    sta  $69                        ; E876
    lda  #<(MenuGroups)             ; E878
    sta  $6A                        ; E87A
    jsr  MenuString                 ; E87C
    jsr  WaitNMI                    ; E87F
    lda  #$00                       ; E882
    sta  $0617                      ; E884
    lda  #$15                       ; E887
    sta  zp_fill_tile               ; E889
    lda  #$04                       ; E88B
    sta  zp_num_width               ; E88D
    lda  $6F25                      ; E88F
    sta  zp_num_lo                  ; E892
    lda  $6F26                      ; E894
    sta  zp_num_mid                 ; E897
    lda  #$00                       ; E899
    sta  zp_num_hi                  ; E89B
    jsr  DrawBigNumber                    ; E89D
    jsr  WaitButtonPress            ; E8A0
    rts                             ; E8A3

LevelUpAll:
    lda  #$00                       ; E8A4
@loop:
    sta  battle_actor               ; E8A6
    jsr  LevelUp                    ; E8A9
    lda  battle_actor               ; E8AC
    clc                             ; E8AF
    adc  #$01                       ; E8B0
    cmp  party_count                ; E8B2
    bcc  @loop                      ; E8B5
    rts                             ; E8B7

LevelUp:
    lda  #$00                       ; E8B8
    sta  $6F25                      ; E8BA
    ldx  battle_actor               ; E8BD
    lda  party_ids,x                ; E8C0
    tax                             ; E8C3
@loop:
    lda  char_level,x               ; E8C4
    cmp  #$64                       ; E8C7
    bcs  @skip                      ; E8C9
    txa                             ; E8CB
    jsr  LoadExpNeed                ; E8CC
    lda  exp_lo,x                   ; E8CF
    sec                             ; E8D2
    sbc  $6F3F                      ; E8D3
    lda  exp_mid,x                  ; E8D6
    sbc  $6F40                      ; E8D9
    lda  exp_hi,x                   ; E8DC
    sbc  $6F41                      ; E8DF
    bcc  @skip                      ; E8E2
    lda  exp_lo,x                   ; E8E4
    sec                             ; E8E7
    sbc  $6F3F                      ; E8E8
    sta  exp_lo,x                   ; E8EB
    lda  exp_mid,x                  ; E8EE
    sbc  $6F40                      ; E8F1
    sta  exp_mid,x                  ; E8F4
    lda  exp_hi,x                   ; E8F7
    sbc  $6F41                      ; E8FA
    sta  exp_hi,x                   ; E8FD
    lda  #$01                       ; E900
    sta  $6F25                      ; E902
    inc  char_level,x               ; E905
    bne  @loop                      ; E908
@skip:
    lda  $6F25                      ; E90A
    beq  @done                      ; E90D
    jsr  ShowLevelUpMsg                    ; E90F
    jsr  LevelUpMaxHp                    ; E912
    jsr  MateriaStatBonusNop                    ; E915
@done:
    rts                             ; E918

LevelUpMaxHp:
    lda  #$05                       ; E919
    sta  $0141                      ; E91B
    lda  zp_cur_bank                ; E91E
    sta  $0149                      ; E920
    lda  #$80                       ; E923
    sta  $03                        ; E925
    lda  #$06                       ; E927
    sta  $02                        ; E929
    ldy  #$00                       ; E92B
    jsr  FarRead_Text               ; E92D
    pha                             ; E930
    iny                             ; E931
    jsr  FarRead_Text               ; E932
    sta  $03                        ; E935
    pla                             ; E937
    sta  $02                        ; E938
    ldx  battle_actor               ; E93A
    lda  party_ids,x                ; E93D
    sta  stub_0400                  ; E940
    lda  #$0E                       ; E943
    sta  $0402                      ; E945
    lda  #$00                       ; E948
    sta  $0401                      ; E94A
    sta  $0403                      ; E94D
    jsr  Mul16                      ; E950
    lda  $02                        ; E953
    clc                             ; E955
    adc  stub_0400                  ; E956
    sta  $02                        ; E959
    lda  $03                        ; E95B
    adc  $0401                      ; E95D
    sta  $03                        ; E960
    ldy  #$00                       ; E962
    jsr  FarRead_Text               ; E964
    sta  zp_num_lo                  ; E967
    iny                             ; E969
    jsr  FarRead_Text               ; E96A
    sta  zp_num_mid                 ; E96D
    ldx  battle_actor               ; E96F
    lda  party_ids,x                ; E972
    tax                             ; E975
    lda  char_level,x               ; E976
    sta  zp_num_hi                  ; E979
    jsr  CalcStat                   ; E97B
    lda  zp_num_lo                  ; E97E
    clc                             ; E980
    adc  zp_num_hi                  ; E981
    sta  zp_num_lo                  ; E983
    lda  zp_num_mid                 ; E985
    adc  #$00                       ; E987
    sta  zp_num_mid                 ; E989
    lda  zp_num_lo                  ; E98B
    clc                             ; E98D
    adc  #$05                       ; E98E
    sta  zp_num_lo                  ; E990
    lda  zp_num_mid                 ; E992
    adc  #$00                       ; E994
    sta  zp_num_mid                 ; E996
    jsr  SumEquipBonus              ; E998
    lda  zp_num_lo                  ; E99B
    clc                             ; E99D
    adc  stub_0400                  ; E99E
    sta  zp_num_lo                  ; E9A1
    lda  zp_num_mid                 ; E9A3
    adc  $0401                      ; E9A5
    sta  zp_num_mid                 ; E9A8
    lda  zp_num_lo                  ; E9AA
    nop                             ; E9AC
    nop                             ; E9AD
    nop                             ; E9AE
    sta  char_maxhp_lo,x            ; E9AF
    lda  zp_num_mid                 ; E9B2
    nop                             ; E9B4
    nop                             ; E9B5
    nop                             ; E9B6
    sta  char_maxhp_hi,x            ; E9B7
    rts                             ; E9BA

MateriaStatBonusNop:
    ldx  battle_actor               ; E9BB
    lda  party_ids,x                ; E9BE
    tax                             ; E9C1
    lda  materia,x                  ; E9C2
    beq  MateriaStatBonusNop_Done                      ; E9C5
    tay                             ; E9C7
    lda  weapon_use_hi+99,y         ; E9C8
    and  #$7F                       ; E9CB
    sta  $9C                        ; E9CD
    dey                             ; E9CF
    tya                             ; E9D0
    sta  $8D                        ; E9D1
    asl  a                          ; E9D3
    asl  a                          ; E9D4
    asl  a                          ; E9D5
    clc                             ; E9D6
    adc  $8D                        ; E9D7
    tay                             ; E9D9
@loop:
    lda  MateriaStatBonuses,y                    ; E9DA
    nop                             ; E9DD
    nop                             ; E9DE
    .byte $64,$C8  ; nop $00C8      ; E9DF
    dec  $9C                        ; E9E1
    bne  @loop                      ; E9E3
MateriaStatBonusNop_Done:
    rts                             ; E9E5

; 7 materia x 9 bytes (row = materia id - 1): the stat bonuses MateriaStatBonusNop reads once per materia level; its stores are NOPed out, so the values have no effect
MateriaStatBonuses:
    .byte $0A,$06,$08,$05,$07,$04,$05,$03,$02                   ; E9E6 materia 1
    .byte $0A,$06,$08,$07,$07,$04,$05,$05,$02                   ; E9EF materia 2
    .byte $0A,$06,$08,$05,$07,$04,$05,$03,$02                   ; E9F8 materia 3
    .byte $0A,$06,$08,$07,$07,$04,$05,$05,$02                   ; EA01 materia 4
    .byte $0A,$06,$08,$05,$07,$04,$05,$03,$02                   ; EA0A materia 5
    .byte $0F,$06,$0A,$07,$0A,$04,$07,$05,$02                   ; EA13 materia 6
    .byte $0A,$06,$08,$05,$07,$04,$05,$03,$02                   ; EA1C materia 7
ShowLevelUpMsg:
    jsr  ClearMessageBox                    ; EA25
    lda  #$02                       ; EA28
    sta  $0618                      ; EA2A
    lda  #$03                       ; EA2D
    sta  $0619                      ; EA2F
    lda  #$01                       ; EA32
    sta  $0A                        ; EA34
    lda  #$D0                       ; EA36
    sta  $09                        ; EA38
    lda  #$22                       ; EA3A
    sta  $0F                        ; EA3C
    lda  #$A4                       ; EA3E
    sta  $0E                        ; EA40
    ldx  battle_actor               ; EA42
    lda  party_ids,x                ; EA45
    clc                             ; EA48
    adc  #$01                       ; EA49
    sta  $69                        ; EA4B
    lda  #$0A                       ; EA4D
    sta  $6A                        ; EA4F
    jsr  MenuString                 ; EA51
    jsr  WaitNMI                    ; EA54
    lda  #$22                       ; EA57
    sta  $0F                        ; EA59
    lda  #$E4                       ; EA5B
    sta  $0E                        ; EA5D
    lda  #$35                       ; EA5F
    sta  $69                        ; EA61
    lda  #$00                       ; EA63
    sta  $6A                        ; EA65
    jsr  MenuString                 ; EA67
    jsr  WaitNMI                    ; EA6A
    jsr  WaitButtonPress            ; EA6D
    rts                             ; EA70

MateriaLevelUpAll:
    lda  #$00                       ; EA71
@loop:
    sta  battle_actor               ; EA73
    jsr  MateriaLevelUp             ; EA76
    lda  battle_actor               ; EA79
    clc                             ; EA7C
    adc  #$01                       ; EA7D
    cmp  party_count                ; EA7F
    bcc  @loop                      ; EA82
    rts                             ; EA84

MateriaLevelUp:
    ldx  battle_actor               ; EA85
    lda  party_ids,x                ; EA88
    tax                             ; EA8B
    lda  materia,x                  ; EA8C
    beq  @done                      ; EA8F
    sta  sel_id                     ; EA91
    tax                             ; EA94
    lda  weapon_use_hi+99,x         ; EA95
    and  #$7F                       ; EA98
    cmp  #$09                       ; EA9A
    bcs  @done                      ; EA9C
    jsr  LoadMateria                ; EA9E
    lda  $6F26                      ; EAA1
    sec                             ; EAA4
    sbc  $6F28                      ; EAA5
    lda  $6F27                      ; EAA8
    sbc  $6F29                      ; EAAB
    bcc  @done                      ; EAAE
    ldx  sel_id                     ; EAB0
    lda  $6F28                      ; EAB3
    sta  materia_level+6,x          ; EAB6
    lda  $6F29                      ; EAB9
    sta  materia_exp_lo+6,x         ; EABC
    ldx  battle_actor               ; EABF
    lda  party_ids,x                ; EAC2
    tax                             ; EAC5
    lda  char_level,x               ; EAC6
    cmp  $6F2A                      ; EAC9
    nop                             ; EACC
    nop                             ; EACD
    ldx  sel_id                     ; EACE
    lda  weapon_use_hi+99,x         ; EAD1
    clc                             ; EAD4
    adc  #$01                       ; EAD5
    sta  weapon_use_hi+99,x         ; EAD7
    sta  $6F25                      ; EADA
    lda  #$00                       ; EADD
    sta  materia_level+6,x          ; EADF
    sta  materia_exp_lo+6,x         ; EAE2
    lda  sel_id                     ; EAE5
    sec                             ; EAE8
    sbc  #$01                       ; EAE9
    sta  $8D                        ; EAEB
    asl  a                          ; EAED
    asl  a                          ; EAEE
    asl  a                          ; EAEF
    clc                             ; EAF0
    adc  $8D                        ; EAF1
    clc                             ; EAF3
    adc  $6F25                      ; EAF4
    tay                             ; EAF7
    lda  #$01                       ; EAF8
    sta  materia_exp_hi+6,y         ; EAFA
    lda  MateriaStatBonusNop_Done,y                    ; EAFD
    sta  spell_use_hi+62,y          ; EB00
@done:
    rts                             ; EB03

DropRoll:
    lda  #$64                       ; EB04
    sta  zp_math_a_lo               ; EB06
    lda  #$00                       ; EB08
    sta  zp_math_a_hi               ; EB0A
    jsr  Rand                       ; EB0C
    lda  zp_math_a_lo               ; EB0F
    cmp  #$0F                       ; EB11
    bcc  @skip                      ; EB13
    rts                             ; EB15

@skip:
    and  #$07                       ; EB16
    asl  a                          ; EB18
    tax                             ; EB19
    lda  DropRollTable,x                    ; EB1A
    sta  $02                        ; EB1D
    inx                             ; EB1F
    lda  DropRollTable,x                    ; EB20
    sta  $03                        ; EB23
    jmp  ($02)                      ; EB25

DropRollTable:
    .word ItemDrop, ItemDrop, ItemDrop, ItemDrop                    ; EB28
    .word WeaponDrop, WeaponDrop, EquipDrop, EquipDrop              ; EB30
EquipDrop:
    ldx  #$00                       ; EB38
    stx  stub_0400                  ; EB3A
    stx  $0401                      ; EB3D
    stx  $0402                      ; EB40
    stx  $0403                      ; EB43
    stx  $0405                      ; EB46
@loop:
    lda  party_ids,x                ; EB49
    tay                             ; EB4C
    lda  char_level,y               ; EB4D
    clc                             ; EB50
    adc  stub_0400                  ; EB51
    sta  stub_0400                  ; EB54
    lda  $0401                      ; EB57
    adc  #$00                       ; EB5A
    sta  $0401                      ; EB5C
    inx                             ; EB5F
    cpx  enemy_count                ; EB60
    bcc  @loop                      ; EB63
    lda  enemy_count                ; EB65
    sta  $0404                      ; EB68
    jsr  Div32_16                   ; EB6B
    lda  stub_0400                  ; EB6E
    sta  $6F25                      ; EB71
    lda  #$05                       ; EB74
    sta  $0141                      ; EB76
    lda  zp_cur_bank                ; EB79
    sta  $0149                      ; EB7B
    lda  #$80                       ; EB7E
    sta  $03                        ; EB80
    lda  #$1A                       ; EB82
    sta  $02                        ; EB84
    ldy  #$00                       ; EB86
    jsr  FarRead_Text               ; EB88
    pha                             ; EB8B
    iny                             ; EB8C
    jsr  FarRead_Text               ; EB8D
    sta  $03                        ; EB90
    pla                             ; EB92
    sta  $02                        ; EB93
    lda  #$04                       ; EB95
    sta  zp_math_a_lo               ; EB97
    lda  #$00                       ; EB99
    sta  zp_math_a_hi               ; EB9B
    jsr  Rand                       ; EB9D
    lda  zp_math_a_lo               ; EBA0
    sta  $6F26                      ; EBA2
    asl  a                          ; EBA5
    asl  a                          ; EBA6
    tay                             ; EBA7
    jsr  FarRead_Text               ; EBA8
    sta  $04                        ; EBAB
    iny                             ; EBAD
    jsr  FarRead_Text               ; EBAE
    sta  $05                        ; EBB1
    iny                             ; EBB3
    jsr  FarRead_Text               ; EBB4
    pha                             ; EBB7
    iny                             ; EBB8
    jsr  FarRead_Text               ; EBB9
    sta  $03                        ; EBBC
    pla                             ; EBBE
    sta  $02                        ; EBBF
    ldy  #$00                       ; EBC1
@loop2:
    iny                             ; EBC3
    jsr  FarRead_Text               ; EBC4
    sta  $6F27                      ; EBC7
    iny                             ; EBCA
    jsr  FarRead_Text               ; EBCB
    beq  @skip                      ; EBCE
    cmp  $6F25                      ; EBD0
    beq  @loop2                     ; EBD3
    bcc  @loop2                     ; EBD5
@skip:
    lda  $04                        ; EBD7
    sta  $02                        ; EBD9
    lda  $05                        ; EBDB
    sta  $03                        ; EBDD
    lda  $6F27                      ; EBDF
    sta  zp_math_a_lo               ; EBE2
    lda  #$00                       ; EBE4
    sta  zp_math_a_hi               ; EBE6
    jsr  Rand                       ; EBE8
    ldy  zp_math_a_lo               ; EBEB
    jsr  FarRead_Text               ; EBED
    sta  $6F25                      ; EBF0
    lda  $6F26                      ; EBF3
    asl  a                          ; EBF6
    tay                             ; EBF7
    lda  EquipDropCounts,y                    ; EBF8
    sta  $02                        ; EBFB
    iny                             ; EBFD
    lda  EquipDropCounts,y                    ; EBFE
    sta  $03                        ; EC01
    ldy  $6F25                      ; EC03
    lda  ($02),y                    ; EC06
    cmp  #$63                       ; EC08
    bcc  @skip2                     ; EC0A
    rts                             ; EC0C

@skip2:
    clc                             ; EC0D
    adc  #$01                       ; EC0E
    sta  ($02),y                    ; EC10
    jsr  ShowGotEquip                    ; EC12
    rts                             ; EC15

; by equipment type $6F26 0-3: the count array less one (counts are by id from 1) for the dropped piece
EquipDropCounts:
    .word helmets-1, armors-1, arms-1, accessories-1                ; EC16
ShowGotEquip:
    jsr  ClearMessageBox                    ; EC1E
    lda  #$02                       ; EC21
    sta  $0618                      ; EC23
    lda  #$03                       ; EC26
    sta  $0619                      ; EC28
    lda  #$01                       ; EC2B
    sta  $0A                        ; EC2D
    lda  #$D0                       ; EC2F
    sta  $09                        ; EC31
    lda  #$22                       ; EC33
    sta  $0F                        ; EC35
    lda  #$A4                       ; EC37
    sta  $0E                        ; EC39
    lda  #$36                       ; EC3B
    sta  $69                        ; EC3D
    lda  #$00                       ; EC3F
    sta  $6A                        ; EC41
    jsr  MenuString                 ; EC43
    jsr  WaitNMI                    ; EC46
    lda  $6F26                      ; EC49
    clc                             ; EC4C
    adc  #$01                       ; EC4D
    sta  $6A                        ; EC4F
    lda  $6F25                      ; EC51
    sta  $69                        ; EC54
    jsr  MenuString                 ; EC56
    jsr  WaitNMI                    ; EC59
    jsr  WaitButtonPress            ; EC5C
    rts                             ; EC5F

ItemDrop:
    lda  #$11                       ; EC60
    sta  zp_math_a_lo               ; EC62
    lda  #$00                       ; EC64
    sta  zp_math_a_hi               ; EC66
    jsr  Rand                       ; EC68
    ldy  zp_math_a_lo               ; EC6B
    lda  items,y                    ; EC6D
    cmp  #$63                       ; EC70
    bcc  @skip                      ; EC72
    rts                             ; EC74

@skip:
    clc                             ; EC75
    adc  #$01                       ; EC76
    sta  items,y                    ; EC78
    sty  $6F25                      ; EC7B
    jsr  ClearMessageBox                    ; EC7E
    lda  #$02                       ; EC81
    sta  $0618                      ; EC83
    lda  #$03                       ; EC86
    sta  $0619                      ; EC88
    lda  #$01                       ; EC8B
    sta  $0A                        ; EC8D
    lda  #$D0                       ; EC8F
    sta  $09                        ; EC91
    lda  #$22                       ; EC93
    sta  $0F                        ; EC95
    lda  #$A4                       ; EC97
    sta  $0E                        ; EC99
    lda  #$36                       ; EC9B
    sta  $69                        ; EC9D
    lda  #<(MenuGroups)             ; EC9F
    sta  $6A                        ; ECA1
    jsr  MenuString                 ; ECA3
    jsr  WaitNMI                    ; ECA6
    lda  $6F25                      ; ECA9
    clc                             ; ECAC
    adc  #$01                       ; ECAD
    sta  $69                        ; ECAF
    lda  #$08                       ; ECB1
    sta  $6A                        ; ECB3
    jsr  MenuString                 ; ECB5
    jsr  WaitNMI                    ; ECB8
    jsr  WaitButtonPress            ; ECBB
    rts                             ; ECBE

WeaponDrop:
    lda  party_count                ; ECBF
    cmp  #$02                       ; ECC2
    bcc  @skip                      ; ECC4
    sta  zp_math_a_lo               ; ECC6
    lda  #$00                       ; ECC8
    sta  zp_math_a_hi               ; ECCA
    jsr  Rand                       ; ECCC
    ldy  zp_math_a_lo               ; ECCF
    jmp  @skip2                     ; ECD1

@skip:
    ldy  #$00                       ; ECD4
@skip2:
    lda  party_ids,y                ; ECD6
    tay                             ; ECD9
    lda  char_level,y               ; ECDA
    sta  $6F25                      ; ECDD
    tya                             ; ECE0
    asl  a                          ; ECE1
    tay                             ; ECE2
    lda  WeaponRanges,y                    ; ECE3
    sta  $07                        ; ECE6
    iny                             ; ECE8
    lda  WeaponRanges,y                    ; ECE9
    sta  $08                        ; ECEC
    ldy  $07                        ; ECEE
@loop:
    lda  key_items+1,y              ; ECF0
    beq  @skip3                     ; ECF3
    iny                             ; ECF5
    cpy  $08                        ; ECF6
    bne  @loop                      ; ECF8
    rts                             ; ECFA

@skip3:
    lda  WeaponLevels,y                    ; ECFB
    cmp  $6F25                      ; ECFE
    beq  @skip4                     ; ED01
    bcc  @skip4                     ; ED03
    rts                             ; ED05

@skip4:
    lda  #$81                       ; ED06
    sta  key_items+1,y              ; ED08
    sty  $6F25                      ; ED0B
    jsr  ShowGotWeapon                    ; ED0E
    rts                             ; ED11

; by character (party id x 2): first weapon id and the id after the last one (Cid's end, 65, is WeaponLevels' byte 0)
WeaponRanges:
    .byte $01,$11                                               ; ED12 Cloud
    .byte $11,$21                                               ; ED14 Barret
    .byte $21,$31                                               ; ED16 Tifa
    .byte $31,$3C                                               ; ED18 Aeris
    .byte $3C,$4A                                               ; ED1A Red XIII
    .byte $4A,$57                                               ; ED1C Cait Sith
    .byte $57                                                 ; ED1E Cid (first; the end is the next byte)
; level ($01 = 1 up to $50 = 80) a character needs for weapon id $01-$64 (WeaponDrop gives the first one not owned once char_level reaches it)
WeaponLevels:
    .byte $65                                                 ; ED1F (weapon 0: Cid's range end)
    .byte $01,$0A,$0F,$14,$19,$1E,$23,$28,$2D,$32,$37,$3C,$41,$46,$4B,$50; ED20 Cloud: weapons 01-10
    .byte $01,$0A,$0F,$14,$19,$1E,$23,$28,$2D,$32,$37,$3C,$41,$46,$4B,$50; ED30 Barret: weapons 11-20
    .byte $01,$0A,$0F,$14,$19,$1E,$23,$28,$2D,$32,$37,$3C,$41,$46,$4B,$50; ED40 Tifa: weapons 21-30
    .byte $01,$0F,$14,$19,$1E,$23,$28,$2D,$32,$37,$3C           ; ED50 Aeris: weapons 31-3B
    .byte $01,$0F,$14,$19,$1E,$23,$28,$2D,$32,$37,$3C,$41,$46,$4B; ED5B Red XIII: weapons 3C-49
    .byte $01,$0F,$14,$19,$1E,$23,$28,$2D,$32,$37,$3C,$41,$46   ; ED69 Cait Sith: weapons 4A-56
    .byte $01,$14,$19,$1E,$23,$28,$2D,$32,$37,$3C,$41,$46,$4B,$50; ED76 Cid: weapons 57-64
ShowGotWeapon:
    jsr  ClearMessageBox                    ; ED84
    lda  #$02                       ; ED87
    sta  $0618                      ; ED89
    lda  #$03                       ; ED8C
    sta  $0619                      ; ED8E
    lda  #$01                       ; ED91
    sta  $0A                        ; ED93
    lda  #$D0                       ; ED95
    sta  $09                        ; ED97
    lda  #$22                       ; ED99
    sta  $0F                        ; ED9B
    lda  #$A4                       ; ED9D
    sta  $0E                        ; ED9F
    lda  #$36                       ; EDA1
    sta  $69                        ; EDA3
    lda  #$00                       ; EDA5
    sta  $6A                        ; EDA7
    jsr  MenuString                 ; EDA9
    jsr  WaitNMI                    ; EDAC
    lda  $6F25                      ; EDAF
    sta  $69                        ; EDB2
    lda  #$05                       ; EDB4
    sta  $6A                        ; EDB6
    jsr  MenuString                 ; EDB8
    jsr  WaitNMI                    ; EDBB
    jsr  WaitButtonPress            ; EDBE
    rts                             ; EDC1

RandomEncounter:
    lda  #$00                       ; EDC2
    sta  $6F46                      ; EDC4
    lda  #$64                       ; EDC7
    sta  zp_math_a_lo               ; EDC9
    lda  #$00                       ; EDCB
    sta  zp_math_a_hi               ; EDCD
    jsr  Rand                       ; EDCF
    lda  zp_math_a_lo               ; EDD2
    cmp  #$18                       ; EDD4
    bcs  @skip                      ; EDD6
    lda  #$02                       ; EDD8
    bne  @skip6                     ; EDDA
@skip:
    cmp  #$30                       ; EDDC
    bcs  @skip2                     ; EDDE
    lda  #$03                       ; EDE0
    bne  @skip6                     ; EDE2
@skip2:
    cmp  #$48                       ; EDE4
    bcs  @skip3                     ; EDE6
    lda  #$01                       ; EDE8
    bne  @skip6                     ; EDEA
@skip3:
    cmp  #$60                       ; EDEC
    bcs  @skip4                     ; EDEE
    lda  #$04                       ; EDF0
    bne  @skip6                     ; EDF2
@skip4:
    cmp  #$63                       ; EDF4
    bcs  @skip5                     ; EDF6
    lda  #$05                       ; EDF8
    bne  @skip6                     ; EDFA
@skip5:
    lda  #$06                       ; EDFC
@skip6:
    sta  enemy_count                ; EDFE
    lda  zp_map_id                  ; EE01
    bne  OverrideEnemy_Tail2                      ; EE03
    jsr  AreaLevelRange                    ; EE05
    sta  $08                        ; EE08
    jmp  OverrideEnemy_Tail                      ; EE0A

OverrideEnemy:
    and  #$07                       ; EE0D
    tay                             ; EE0F
    lda  EncPairByEnemy,y                    ; EE10
    rts                             ; EE13

OverrideEnemy_Tail:
    bne  OverrideEnemy_Skip                      ; EE14
OverrideEnemy_Tail2:
    asl  a                          ; EE16
    tax                             ; EE17
    lda  MapLevelRanges,x           ; EE18
    sta  $07                        ; EE1B
    inx                             ; EE1D
    lda  MapLevelRanges,x           ; EE1E
    sta  $08                        ; EE21
OverrideEnemy_Skip:
    ldx  #$00                       ; EE23
@loop:
    lda  $08                        ; EE25
    sec                             ; EE27
    sbc  $07                        ; EE28
    clc                             ; EE2A
    adc  #$01                       ; EE2B
    sta  zp_math_a_lo               ; EE2D
    lda  #$00                       ; EE2F
    sta  zp_math_a_hi               ; EE31
    jsr  Rand                       ; EE33
    lda  zp_math_a_lo               ; EE36
    clc                             ; EE38
    adc  $07                        ; EE39
    sta  enemy_levels,x             ; EE3B
    inx                             ; EE3E
    cpx  enemy_count                ; EE3F
    bcc  @loop                      ; EE42
    jsr  Map08Encounter                    ; EE44
    jmp  FillEnemyPairs_Tail                      ; EE47

FillEnemyPairs:
    tay                             ; EE4A
    lsr  enemy_ids                  ; EE4B
    tya                             ; EE4E
    rol  a                          ; EE4F
    tay                             ; EE50
    ldx  enemy_count                ; EE51
    dex                             ; EE54
    jmp  PartyBattleSprites_Tail                      ; EE55

FillEnemyPairs_Tail:
    ldx  #$00                       ; EE58
@loop:
    lda  GroupTriplets,y            ; EE5A
    beq  @skip                      ; EE5D
    iny                             ; EE5F
    inx                             ; EE60
    cpx  #$03                       ; EE61
    bcc  @loop                      ; EE63
@skip:
    stx  $08                        ; EE65
    ldx  #$00                       ; EE67
@loop2:
    lda  $08                        ; EE69
    sta  zp_math_a_lo               ; EE6B
    lda  #$00                       ; EE6D
    sta  zp_math_a_hi               ; EE6F
    jsr  Rand                       ; EE71
    lda  zp_math_a_lo               ; EE74
    clc                             ; EE76
    adc  $07                        ; EE77
    tay                             ; EE79
    lda  GroupTriplets,y            ; EE7A
    sta  enemy_ids,x                ; EE7D
    inx                             ; EE80
    cpx  enemy_count                ; EE81
    bcc  @loop2                     ; EE84
    jsr  EncounterOverride          ; EE86
    jmp  PartyBattleSprites_Tail6                      ; EE89

; unused: seven NOPs after the jmp, nothing reaches them
    .byte $EA,$EA,$EA,$EA,$EA,$EA,$EA                               ; EE8C
MapLevelRanges:
    LEVEL_RANGE 99, 100                     ; EE93 MapLevelRange 0
    LEVEL_RANGE 99, 100                     ; EE95 MapLevelRange 1
    LEVEL_RANGE 7, 7                        ; EE97 MapLevelRange 2
    LEVEL_RANGE 7, 7                        ; EE99 MapLevelRange 3
    LEVEL_RANGE 8, 8                        ; EE9B MapLevelRange 4
    LEVEL_RANGE 10, 10                      ; EE9D MapLevelRange 5
    LEVEL_RANGE 99, 100                     ; EE9F MapLevelRange 6
    LEVEL_RANGE 99, 100                     ; EEA1 MapLevelRange 7
    LEVEL_RANGE 10, 10                      ; EEA3 MapLevelRange 8
    LEVEL_RANGE 99, 100                     ; EEA5 MapLevelRange 9
    LEVEL_RANGE 99, 100                     ; EEA7 MapLevelRange 10
    LEVEL_RANGE 14, 14                      ; EEA9 MapLevelRange 11
    LEVEL_RANGE 16, 16                      ; EEAB MapLevelRange 12
    LEVEL_RANGE 16, 16                      ; EEAD MapLevelRange 13
    LEVEL_RANGE 99, 100                     ; EEAF MapLevelRange 14
    LEVEL_RANGE 18, 18                      ; EEB1 MapLevelRange 15
    LEVEL_RANGE 20, 20                      ; EEB3 MapLevelRange 16
    LEVEL_RANGE 99, 100                     ; EEB5 MapLevelRange 17
    LEVEL_RANGE 22, 22                      ; EEB7 MapLevelRange 18
    LEVEL_RANGE 44, 44                      ; EEB9 MapLevelRange 19
    LEVEL_RANGE 99, 100                     ; EEBB MapLevelRange 20
    LEVEL_RANGE 22, 22                      ; EEBD MapLevelRange 21
    LEVEL_RANGE 99, 100                     ; EEBF MapLevelRange 22
    LEVEL_RANGE 23, 23                      ; EEC1 MapLevelRange 23
    LEVEL_RANGE 26, 26                      ; EEC3 MapLevelRange 24
    LEVEL_RANGE 28, 28                      ; EEC5 MapLevelRange 25
    LEVEL_RANGE 31, 31                      ; EEC7 MapLevelRange 26
    LEVEL_RANGE 99, 100                     ; EEC9 MapLevelRange 27
    LEVEL_RANGE 99, 100                     ; EECB MapLevelRange 28
    LEVEL_RANGE 31, 31                      ; EECD MapLevelRange 29
    LEVEL_RANGE 99, 100                     ; EECF MapLevelRange 30
    LEVEL_RANGE 99, 100                     ; EED1 MapLevelRange 31
    LEVEL_RANGE 99, 100                     ; EED3 MapLevelRange 32
    LEVEL_RANGE 99, 100                     ; EED5 MapLevelRange 33
    LEVEL_RANGE 34, 34                      ; EED7 MapLevelRange 34
    LEVEL_RANGE 36, 36                      ; EED9 MapLevelRange 35
    LEVEL_RANGE 37, 37                      ; EEDB MapLevelRange 36
    LEVEL_RANGE 37, 37                      ; EEDD MapLevelRange 37
    LEVEL_RANGE 37, 37                      ; EEDF MapLevelRange 38
    LEVEL_RANGE 99, 100                     ; EEE1 MapLevelRange 39
    LEVEL_RANGE 99, 100                     ; EEE3 MapLevelRange 40
    LEVEL_RANGE 40, 40                      ; EEE5 MapLevelRange 41
    LEVEL_RANGE 99, 100                     ; EEE7 MapLevelRange 42
    LEVEL_RANGE 99, 100                     ; EEE9 MapLevelRange 43
    LEVEL_RANGE 99, 100                     ; EEEB MapLevelRange 44
    LEVEL_RANGE 44, 44                      ; EEED MapLevelRange 45
    LEVEL_RANGE 99, 100                     ; EEEF MapLevelRange 46
    LEVEL_RANGE 46, 46                      ; EEF1 MapLevelRange 47
    LEVEL_RANGE 35, 35                      ; EEF3 MapLevelRange 48
    LEVEL_RANGE 35, 35                      ; EEF5 MapLevelRange 49
    LEVEL_RANGE 99, 100                     ; EEF7 MapLevelRange 50
    LEVEL_RANGE 99, 100                     ; EEF9 MapLevelRange 51
    LEVEL_RANGE 99, 100                     ; EEFB MapLevelRange 52
    LEVEL_RANGE 99, 100                     ; EEFD MapLevelRange 53
    LEVEL_RANGE 99, 100                     ; EEFF MapLevelRange 54
    LEVEL_RANGE 99, 100                     ; EF01 MapLevelRange 55
    LEVEL_RANGE 58, 58                      ; EF03 MapLevelRange 56
    LEVEL_RANGE 58, 58                      ; EF05 MapLevelRange 57
    LEVEL_RANGE 99, 100                     ; EF07 MapLevelRange 58
    LEVEL_RANGE 99, 100                     ; EF09 MapLevelRange 59
    LEVEL_RANGE 74, 74                      ; EF0B MapLevelRange 60
    LEVEL_RANGE 99, 100                     ; EF0D MapLevelRange 61
    LEVEL_RANGE 99, 100                     ; EF0F MapLevelRange 62
    LEVEL_RANGE 99, 100                     ; EF11 MapLevelRange 63
    LEVEL_RANGE 99, 100                     ; EF13 MapLevelRange 64
    LEVEL_RANGE 101, 101                    ; EF15 MapLevelRange 65
    LEVEL_RANGE 101, 101                    ; EF17 MapLevelRange 66
    LEVEL_RANGE 99, 100                     ; EF19 MapLevelRange 67
    LEVEL_RANGE 122, 122                    ; EF1B MapLevelRange 68
    LEVEL_RANGE 122, 122                    ; EF1D MapLevelRange 69
    LEVEL_RANGE 99, 100                     ; EF1F MapLevelRange 70
    LEVEL_RANGE 99, 100                     ; EF21 MapLevelRange 71
    LEVEL_RANGE 187, 187                    ; EF23 MapLevelRange 72
    LEVEL_RANGE 221, 221                    ; EF25 MapLevelRange 73
    LEVEL_RANGE 99, 100                     ; EF27 MapLevelRange 74
    LEVEL_RANGE 99, 100                     ; EF29 MapLevelRange 75
    LEVEL_RANGE 99, 100                     ; EF2B MapLevelRange 76
    LEVEL_RANGE 99, 100                     ; EF2D MapLevelRange 77
    LEVEL_RANGE 99, 100                     ; EF2F MapLevelRange 78
    LEVEL_RANGE 37, 37                      ; EF31 MapLevelRange 79
    LEVEL_RANGE 37, 37                      ; EF33 MapLevelRange 80
    LEVEL_RANGE 37, 37                      ; EF35 MapLevelRange 81
    LEVEL_RANGE 37, 37                      ; EF37 MapLevelRange 82
    LEVEL_RANGE 99, 100                     ; EF39 MapLevelRange 83
    LEVEL_RANGE 99, 100                     ; EF3B MapLevelRange 84
    LEVEL_RANGE 99, 100                     ; EF3D MapLevelRange 85
WorldAreaLevelRanges:
    LEVEL_RANGE 96, 96                      ; EF3F WorldAreaLevelRange 0
    LEVEL_RANGE 96, 96                      ; EF41 WorldAreaLevelRange 1
    LEVEL_RANGE 96, 96                      ; EF43 WorldAreaLevelRange 2
    LEVEL_RANGE 96, 96                      ; EF45 WorldAreaLevelRange 3
    LEVEL_RANGE 96, 96                      ; EF47 WorldAreaLevelRange 4
    LEVEL_RANGE 96, 96                      ; EF49 WorldAreaLevelRange 5
    LEVEL_RANGE 96, 96                      ; EF4B WorldAreaLevelRange 6
    LEVEL_RANGE 96, 96                      ; EF4D WorldAreaLevelRange 7
    LEVEL_RANGE 96, 96                      ; EF4F WorldAreaLevelRange 8
    LEVEL_RANGE 96, 96                      ; EF51 WorldAreaLevelRange 9
    LEVEL_RANGE 96, 96                      ; EF53 WorldAreaLevelRange 10
    LEVEL_RANGE 96, 96                      ; EF55 WorldAreaLevelRange 11
    LEVEL_RANGE 96, 96                      ; EF57 WorldAreaLevelRange 12
    LEVEL_RANGE 96, 96                      ; EF59 WorldAreaLevelRange 13
    LEVEL_RANGE 96, 96                      ; EF5B WorldAreaLevelRange 14
    LEVEL_RANGE 96, 96                      ; EF5D WorldAreaLevelRange 15
    LEVEL_RANGE 96, 96                      ; EF5F WorldAreaLevelRange 16
    LEVEL_RANGE 96, 96                      ; EF61 WorldAreaLevelRange 17
    LEVEL_RANGE 96, 96                      ; EF63 WorldAreaLevelRange 18
    LEVEL_RANGE 96, 96                      ; EF65 WorldAreaLevelRange 19
    LEVEL_RANGE 122, 170                    ; EF67 WorldAreaLevelRange 20
    LEVEL_RANGE 204, 204                    ; EF69 WorldAreaLevelRange 21
    LEVEL_RANGE 204, 204                    ; EF6B WorldAreaLevelRange 22
    LEVEL_RANGE 170, 122                    ; EF6D WorldAreaLevelRange 23
    LEVEL_RANGE 96, 96                      ; EF6F WorldAreaLevelRange 24
    LEVEL_RANGE 96, 96                      ; EF71 WorldAreaLevelRange 25
    LEVEL_RANGE 96, 96                      ; EF73 WorldAreaLevelRange 26
    LEVEL_RANGE 96, 96                      ; EF75 WorldAreaLevelRange 27
    LEVEL_RANGE 96, 96                      ; EF77 WorldAreaLevelRange 28
    LEVEL_RANGE 96, 96                      ; EF79 WorldAreaLevelRange 29
    LEVEL_RANGE 96, 96                      ; EF7B WorldAreaLevelRange 30
    LEVEL_RANGE 96, 96                      ; EF7D WorldAreaLevelRange 31
    LEVEL_RANGE 96, 96                      ; EF7F WorldAreaLevelRange 32
    LEVEL_RANGE 96, 96                      ; EF81 WorldAreaLevelRange 33
    LEVEL_RANGE 96, 96                      ; EF83 WorldAreaLevelRange 34
    LEVEL_RANGE 96, 96                      ; EF85 WorldAreaLevelRange 35
    LEVEL_RANGE 122, 170                    ; EF87 WorldAreaLevelRange 36
    LEVEL_RANGE 204, 204                    ; EF89 WorldAreaLevelRange 37
    LEVEL_RANGE 204, 204                    ; EF8B WorldAreaLevelRange 38
    LEVEL_RANGE 170, 122                    ; EF8D WorldAreaLevelRange 39
    LEVEL_RANGE 96, 96                      ; EF8F WorldAreaLevelRange 40
    LEVEL_RANGE 96, 96                      ; EF91 WorldAreaLevelRange 41
    LEVEL_RANGE 96, 96                      ; EF93 WorldAreaLevelRange 42
    LEVEL_RANGE 96, 96                      ; EF95 WorldAreaLevelRange 43
    LEVEL_RANGE 96, 96                      ; EF97 WorldAreaLevelRange 44
    LEVEL_RANGE 96, 96                      ; EF99 WorldAreaLevelRange 45
    LEVEL_RANGE 96, 96                      ; EF9B WorldAreaLevelRange 46
    LEVEL_RANGE 96, 96                      ; EF9D WorldAreaLevelRange 47
    LEVEL_RANGE 96, 96                      ; EF9F WorldAreaLevelRange 48
    LEVEL_RANGE 96, 96                      ; EFA1 WorldAreaLevelRange 49
    LEVEL_RANGE 96, 96                      ; EFA3 WorldAreaLevelRange 50
    LEVEL_RANGE 96, 96                      ; EFA5 WorldAreaLevelRange 51
    LEVEL_RANGE 187, 187                    ; EFA7 WorldAreaLevelRange 52
    LEVEL_RANGE 170, 170                    ; EFA9 WorldAreaLevelRange 53
    LEVEL_RANGE 170, 170                    ; EFAB WorldAreaLevelRange 54
    LEVEL_RANGE 170, 122                    ; EFAD WorldAreaLevelRange 55
    LEVEL_RANGE 96, 96                      ; EFAF WorldAreaLevelRange 56
    LEVEL_RANGE 96, 96                      ; EFB1 WorldAreaLevelRange 57
    LEVEL_RANGE 96, 96                      ; EFB3 WorldAreaLevelRange 58
    LEVEL_RANGE 96, 96                      ; EFB5 WorldAreaLevelRange 59
    LEVEL_RANGE 96, 96                      ; EFB7 WorldAreaLevelRange 60
    LEVEL_RANGE 96, 96                      ; EFB9 WorldAreaLevelRange 61
    LEVEL_RANGE 96, 96                      ; EFBB WorldAreaLevelRange 62
    LEVEL_RANGE 96, 96                      ; EFBD WorldAreaLevelRange 63
    LEVEL_RANGE 101, 101                    ; EFBF WorldAreaLevelRange 64
    LEVEL_RANGE 96, 96                      ; EFC1 WorldAreaLevelRange 65
    LEVEL_RANGE 96, 96                      ; EFC3 WorldAreaLevelRange 66
    LEVEL_RANGE 170, 170                    ; EFC5 WorldAreaLevelRange 67
    LEVEL_RANGE 170, 170                    ; EFC7 WorldAreaLevelRange 68
    LEVEL_RANGE 170, 170                    ; EFC9 WorldAreaLevelRange 69
    LEVEL_RANGE 170, 170                    ; EFCB WorldAreaLevelRange 70
    LEVEL_RANGE 122, 122                    ; EFCD WorldAreaLevelRange 71
    LEVEL_RANGE 112, 112                    ; EFCF WorldAreaLevelRange 72
    LEVEL_RANGE 122, 122                    ; EFD1 WorldAreaLevelRange 73
    LEVEL_RANGE 96, 96                      ; EFD3 WorldAreaLevelRange 74
    LEVEL_RANGE 96, 96                      ; EFD5 WorldAreaLevelRange 75
    LEVEL_RANGE 96, 96                      ; EFD7 WorldAreaLevelRange 76
    LEVEL_RANGE 96, 96                      ; EFD9 WorldAreaLevelRange 77
    LEVEL_RANGE 96, 96                      ; EFDB WorldAreaLevelRange 78
    LEVEL_RANGE 85, 85                      ; EFDD WorldAreaLevelRange 79
    LEVEL_RANGE 85, 85                      ; EFDF WorldAreaLevelRange 80
    LEVEL_RANGE 96, 96                      ; EFE1 WorldAreaLevelRange 81
    LEVEL_RANGE 96, 96                      ; EFE3 WorldAreaLevelRange 82
    LEVEL_RANGE 96, 96                      ; EFE5 WorldAreaLevelRange 83
    LEVEL_RANGE 170, 170                    ; EFE7 WorldAreaLevelRange 84
    LEVEL_RANGE 122, 122                    ; EFE9 WorldAreaLevelRange 85
    LEVEL_RANGE 122, 122                    ; EFEB WorldAreaLevelRange 86
    LEVEL_RANGE 122, 122                    ; EFED WorldAreaLevelRange 87
    LEVEL_RANGE 122, 122                    ; EFEF WorldAreaLevelRange 88
    LEVEL_RANGE 96, 96                      ; EFF1 WorldAreaLevelRange 89
    LEVEL_RANGE 96, 96                      ; EFF3 WorldAreaLevelRange 90
    LEVEL_RANGE 96, 96                      ; EFF5 WorldAreaLevelRange 91
    LEVEL_RANGE 96, 96                      ; EFF7 WorldAreaLevelRange 92
    LEVEL_RANGE 96, 96                      ; EFF9 WorldAreaLevelRange 93
    LEVEL_RANGE 96, 96                      ; EFFB WorldAreaLevelRange 94
    LEVEL_RANGE 96, 96                      ; EFFD WorldAreaLevelRange 95
    LEVEL_RANGE 85, 85                      ; EFFF WorldAreaLevelRange 96
    LEVEL_RANGE 85, 85                      ; F001 WorldAreaLevelRange 97
    LEVEL_RANGE 85, 85                      ; F003 WorldAreaLevelRange 98
    LEVEL_RANGE 96, 96                      ; F005 WorldAreaLevelRange 99
    LEVEL_RANGE 96, 96                      ; F007 WorldAreaLevelRange 100
    LEVEL_RANGE 122, 122                    ; F009 WorldAreaLevelRange 101
    LEVEL_RANGE 122, 122                    ; F00B WorldAreaLevelRange 102
    LEVEL_RANGE 112, 7                      ; F00D WorldAreaLevelRange 103
    LEVEL_RANGE 112, 112                    ; F00F WorldAreaLevelRange 104
    LEVEL_RANGE 96, 96                      ; F011 WorldAreaLevelRange 105
    LEVEL_RANGE 41, 41                      ; F013 WorldAreaLevelRange 106
    LEVEL_RANGE 96, 96                      ; F015 WorldAreaLevelRange 107
    LEVEL_RANGE 96, 96                      ; F017 WorldAreaLevelRange 108
    LEVEL_RANGE 96, 96                      ; F019 WorldAreaLevelRange 109
    LEVEL_RANGE 96, 96                      ; F01B WorldAreaLevelRange 110
    LEVEL_RANGE 96, 96                      ; F01D WorldAreaLevelRange 111
    LEVEL_RANGE 85, 85                      ; F01F WorldAreaLevelRange 112
    LEVEL_RANGE 96, 96                      ; F021 WorldAreaLevelRange 113
    LEVEL_RANGE 85, 85                      ; F023 WorldAreaLevelRange 114
    LEVEL_RANGE 85, 85                      ; F025 WorldAreaLevelRange 115
    LEVEL_RANGE 96, 96                      ; F027 WorldAreaLevelRange 116
    LEVEL_RANGE 53, 53                      ; F029 WorldAreaLevelRange 117
    LEVEL_RANGE 53, 53                      ; F02B WorldAreaLevelRange 118
    LEVEL_RANGE 106, 106                    ; F02D WorldAreaLevelRange 119
    LEVEL_RANGE 96, 96                      ; F02F WorldAreaLevelRange 120
    LEVEL_RANGE 41, 41                      ; F031 WorldAreaLevelRange 121
    LEVEL_RANGE 41, 41                      ; F033 WorldAreaLevelRange 122
    LEVEL_RANGE 41, 41                      ; F035 WorldAreaLevelRange 123
    LEVEL_RANGE 41, 41                      ; F037 WorldAreaLevelRange 124
    LEVEL_RANGE 96, 96                      ; F039 WorldAreaLevelRange 125
    LEVEL_RANGE 96, 96                      ; F03B WorldAreaLevelRange 126
    LEVEL_RANGE 96, 96                      ; F03D WorldAreaLevelRange 127
AreaLevelRangeData:
; world screens 80-FF (AreaLevelRange: screen*2 wraps); was decoded as code here before 2026-11-29
    LEVEL_RANGE 85, 85                      ; F03F WorldAreaLevelRange 128
    LEVEL_RANGE 96, 96                      ; F041 WorldAreaLevelRange 129
    LEVEL_RANGE 85, 85                      ; F043 WorldAreaLevelRange 130
    LEVEL_RANGE 85, 85                      ; F045 WorldAreaLevelRange 131
    LEVEL_RANGE 53, 53                      ; F047 WorldAreaLevelRange 132
    LEVEL_RANGE 53, 53                      ; F049 WorldAreaLevelRange 133
    LEVEL_RANGE 53, 53                      ; F04B WorldAreaLevelRange 134
    LEVEL_RANGE 96, 96                      ; F04D WorldAreaLevelRange 135
    LEVEL_RANGE 41, 41                      ; F04F WorldAreaLevelRange 136
    LEVEL_RANGE 41, 41                      ; F051 WorldAreaLevelRange 137
    LEVEL_RANGE 41, 41                      ; F053 WorldAreaLevelRange 138
    LEVEL_RANGE 42, 42                      ; F055 WorldAreaLevelRange 139
    LEVEL_RANGE 42, 42                      ; F057 WorldAreaLevelRange 140
    LEVEL_RANGE 42, 42                      ; F059 WorldAreaLevelRange 141
    LEVEL_RANGE 44, 44                      ; F05B WorldAreaLevelRange 142
    LEVEL_RANGE 96, 96                      ; F05D WorldAreaLevelRange 143
    LEVEL_RANGE 85, 85                      ; F05F WorldAreaLevelRange 144
    LEVEL_RANGE 96, 96                      ; F061 WorldAreaLevelRange 145
    LEVEL_RANGE 85, 85                      ; F063 WorldAreaLevelRange 146
    LEVEL_RANGE 80, 80                      ; F065 WorldAreaLevelRange 147
    LEVEL_RANGE 53, 53                      ; F067 WorldAreaLevelRange 148
    LEVEL_RANGE 53, 53                      ; F069 WorldAreaLevelRange 149
    LEVEL_RANGE 53, 53                      ; F06B WorldAreaLevelRange 150
    LEVEL_RANGE 96, 96                      ; F06D WorldAreaLevelRange 151
    LEVEL_RANGE 96, 96                      ; F06F WorldAreaLevelRange 152
    LEVEL_RANGE 44, 44                      ; F071 WorldAreaLevelRange 153
    LEVEL_RANGE 44, 44                      ; F073 WorldAreaLevelRange 154
    LEVEL_RANGE 44, 44                      ; F075 WorldAreaLevelRange 155
    LEVEL_RANGE 44, 44                      ; F077 WorldAreaLevelRange 156
    LEVEL_RANGE 44, 44                      ; F079 WorldAreaLevelRange 157
    LEVEL_RANGE 44, 44                      ; F07B WorldAreaLevelRange 158
    LEVEL_RANGE 85, 85                      ; F07D WorldAreaLevelRange 159
    LEVEL_RANGE 85, 85                      ; F07F WorldAreaLevelRange 160
    LEVEL_RANGE 96, 96                      ; F081 WorldAreaLevelRange 161
    LEVEL_RANGE 85, 85                      ; F083 WorldAreaLevelRange 162
    LEVEL_RANGE 80, 80                      ; F085 WorldAreaLevelRange 163
    LEVEL_RANGE 53, 53                      ; F087 WorldAreaLevelRange 164
    LEVEL_RANGE 53, 53                      ; F089 WorldAreaLevelRange 165
    LEVEL_RANGE 53, 53                      ; F08B WorldAreaLevelRange 166
    LEVEL_RANGE 96, 96                      ; F08D WorldAreaLevelRange 167
    LEVEL_RANGE 44, 44                      ; F08F WorldAreaLevelRange 168
    LEVEL_RANGE 44, 44                      ; F091 WorldAreaLevelRange 169
    LEVEL_RANGE 44, 44                      ; F093 WorldAreaLevelRange 170
    LEVEL_RANGE 44, 44                      ; F095 WorldAreaLevelRange 171
    LEVEL_RANGE 44, 44                      ; F097 WorldAreaLevelRange 172
    LEVEL_RANGE 44, 44                      ; F099 WorldAreaLevelRange 173
    LEVEL_RANGE 96, 96                      ; F09B WorldAreaLevelRange 174
    LEVEL_RANGE 85, 85                      ; F09D WorldAreaLevelRange 175
    LEVEL_RANGE 85, 85                      ; F09F WorldAreaLevelRange 176
    LEVEL_RANGE 85, 85                      ; F0A1 WorldAreaLevelRange 177
    LEVEL_RANGE 74, 74                      ; F0A3 WorldAreaLevelRange 178
    LEVEL_RANGE 74, 74                      ; F0A5 WorldAreaLevelRange 179
    LEVEL_RANGE 53, 53                      ; F0A7 WorldAreaLevelRange 180
    LEVEL_RANGE 53, 53                      ; F0A9 WorldAreaLevelRange 181
    LEVEL_RANGE 53, 53                      ; F0AB WorldAreaLevelRange 182
    LEVEL_RANGE 96, 96                      ; F0AD WorldAreaLevelRange 183
    LEVEL_RANGE 44, 44                      ; F0AF WorldAreaLevelRange 184
    LEVEL_RANGE 44, 44                      ; F0B1 WorldAreaLevelRange 185
    LEVEL_RANGE 44, 44                      ; F0B3 WorldAreaLevelRange 186
    LEVEL_RANGE 44, 44                      ; F0B5 WorldAreaLevelRange 187
    LEVEL_RANGE 96, 96                      ; F0B7 WorldAreaLevelRange 188
    LEVEL_RANGE 96, 96                      ; F0B9 WorldAreaLevelRange 189
    LEVEL_RANGE 96, 96                      ; F0BB WorldAreaLevelRange 190
    LEVEL_RANGE 85, 85                      ; F0BD WorldAreaLevelRange 191
    LEVEL_RANGE 85, 85                      ; F0BF WorldAreaLevelRange 192
    LEVEL_RANGE 85, 85                      ; F0C1 WorldAreaLevelRange 193
    LEVEL_RANGE 74, 74                      ; F0C3 WorldAreaLevelRange 194
    LEVEL_RANGE 74, 74                      ; F0C5 WorldAreaLevelRange 195
    LEVEL_RANGE 74, 74                      ; F0C7 WorldAreaLevelRange 196
    LEVEL_RANGE 74, 74                      ; F0C9 WorldAreaLevelRange 197
    LEVEL_RANGE 74, 74                      ; F0CB WorldAreaLevelRange 198
    LEVEL_RANGE 74, 74                      ; F0CD WorldAreaLevelRange 199
    LEVEL_RANGE 96, 96                      ; F0CF WorldAreaLevelRange 200
    LEVEL_RANGE 44, 44                      ; F0D1 WorldAreaLevelRange 201
    LEVEL_RANGE 42, 42                      ; F0D3 WorldAreaLevelRange 202
    LEVEL_RANGE 42, 42                      ; F0D5 WorldAreaLevelRange 203
    LEVEL_RANGE 42, 42                      ; F0D7 WorldAreaLevelRange 204
    LEVEL_RANGE 96, 96                      ; F0D9 WorldAreaLevelRange 205
    LEVEL_RANGE 96, 96                      ; F0DB WorldAreaLevelRange 206
    LEVEL_RANGE 96, 96                      ; F0DD WorldAreaLevelRange 207
    LEVEL_RANGE 96, 96                      ; F0DF WorldAreaLevelRange 208
    LEVEL_RANGE 96, 96                      ; F0E1 WorldAreaLevelRange 209
    LEVEL_RANGE 96, 96                      ; F0E3 WorldAreaLevelRange 210
    LEVEL_RANGE 74, 74                      ; F0E5 WorldAreaLevelRange 211
    LEVEL_RANGE 74, 74                      ; F0E7 WorldAreaLevelRange 212
    LEVEL_RANGE 74, 74                      ; F0E9 WorldAreaLevelRange 213
    LEVEL_RANGE 96, 96                      ; F0EB WorldAreaLevelRange 214
    LEVEL_RANGE 106, 106                    ; F0ED WorldAreaLevelRange 215
    LEVEL_RANGE 106, 106                    ; F0EF WorldAreaLevelRange 216
    LEVEL_RANGE 96, 96                      ; F0F1 WorldAreaLevelRange 217
    LEVEL_RANGE 96, 96                      ; F0F3 WorldAreaLevelRange 218
    LEVEL_RANGE 96, 96                      ; F0F5 WorldAreaLevelRange 219
    LEVEL_RANGE 106, 106                    ; F0F7 WorldAreaLevelRange 220
    LEVEL_RANGE 106, 106                    ; F0F9 WorldAreaLevelRange 221
    LEVEL_RANGE 106, 106                    ; F0FB WorldAreaLevelRange 222
    LEVEL_RANGE 96, 96                      ; F0FD WorldAreaLevelRange 223
    LEVEL_RANGE 96, 96                      ; F0FF WorldAreaLevelRange 224
    LEVEL_RANGE 96, 96                      ; F101 WorldAreaLevelRange 225
    LEVEL_RANGE 96, 96                      ; F103 WorldAreaLevelRange 226
    LEVEL_RANGE 96, 96                      ; F105 WorldAreaLevelRange 227
    LEVEL_RANGE 96, 96                      ; F107 WorldAreaLevelRange 228
    LEVEL_RANGE 96, 96                      ; F109 WorldAreaLevelRange 229
    LEVEL_RANGE 96, 96                      ; F10B WorldAreaLevelRange 230
    LEVEL_RANGE 106, 106                    ; F10D WorldAreaLevelRange 231
    LEVEL_RANGE 106, 106                    ; F10F WorldAreaLevelRange 232
    LEVEL_RANGE 96, 96                      ; F111 WorldAreaLevelRange 233
    LEVEL_RANGE 106, 106                    ; F113 WorldAreaLevelRange 234
    LEVEL_RANGE 106, 106                    ; F115 WorldAreaLevelRange 235
    LEVEL_RANGE 106, 106                    ; F117 WorldAreaLevelRange 236
    LEVEL_RANGE 106, 106                    ; F119 WorldAreaLevelRange 237
    LEVEL_RANGE 106, 106                    ; F11B WorldAreaLevelRange 238
    LEVEL_RANGE 96, 96                      ; F11D WorldAreaLevelRange 239
    LEVEL_RANGE 96, 96                      ; F11F WorldAreaLevelRange 240
    LEVEL_RANGE 96, 96                      ; F121 WorldAreaLevelRange 241
    LEVEL_RANGE 96, 96                      ; F123 WorldAreaLevelRange 242
    LEVEL_RANGE 96, 96                      ; F125 WorldAreaLevelRange 243
    LEVEL_RANGE 96, 96                      ; F127 WorldAreaLevelRange 244
    LEVEL_RANGE 96, 96                      ; F129 WorldAreaLevelRange 245
    LEVEL_RANGE 96, 96                      ; F12B WorldAreaLevelRange 246
    LEVEL_RANGE 96, 96                      ; F12D WorldAreaLevelRange 247
    LEVEL_RANGE 96, 96                      ; F12F WorldAreaLevelRange 248
    LEVEL_RANGE 96, 96                      ; F131 WorldAreaLevelRange 249
    LEVEL_RANGE 96, 96                      ; F133 WorldAreaLevelRange 250
    LEVEL_RANGE 96, 96                      ; F135 WorldAreaLevelRange 251
    LEVEL_RANGE 96, 96                      ; F137 WorldAreaLevelRange 252
    LEVEL_RANGE 96, 96                      ; F139 WorldAreaLevelRange 253
    LEVEL_RANGE 96, 96                      ; F13B WorldAreaLevelRange 254
    LEVEL_RANGE 96, 96                      ; F13D WorldAreaLevelRange 255
GroupTriplets:
    ENEMY_GROUP 35, 46, 0                   ; F13F GroupTriplet 0
    ENEMY_GROUP 36, 39, 0                   ; F142 GroupTriplet 1
    ENEMY_GROUP 37, 60, 0                   ; F145 GroupTriplet 2
    ENEMY_GROUP 38, 48, 0                   ; F148 GroupTriplet 3
    ENEMY_GROUP 39, 36, 0                   ; F14B GroupTriplet 4
    ENEMY_GROUP 40, 94, 0                   ; F14E GroupTriplet 5
    ENEMY_GROUP 41, 74, 0                   ; F151 GroupTriplet 6
    ENEMY_GROUP 42, 52, 0                   ; F154 GroupTriplet 7
    ENEMY_GROUP 43, 0, 0                    ; F157 GroupTriplet 8
    ENEMY_GROUP 61, 95, 0                   ; F15A GroupTriplet 9
    ENEMY_GROUP 86, 0, 0                    ; F15D GroupTriplet 10
    ENEMY_GROUP 8, 0, 0                     ; F160 GroupTriplet 11
    ENEMY_GROUP 49, 58, 0                   ; F163 GroupTriplet 12
    ENEMY_GROUP 80, 41, 0                   ; F166 GroupTriplet 13
    ENEMY_GROUP 44, 49, 0                   ; F169 GroupTriplet 14
    ENEMY_GROUP 74, 0, 0                    ; F16C GroupTriplet 15
    ENEMY_GROUP 41, 58, 0                   ; F16F GroupTriplet 16
    ENEMY_GROUP 35, 42, 0                   ; F172 GroupTriplet 17
    ENEMY_GROUP 35, 52, 0                   ; F175 GroupTriplet 18
    ENEMY_GROUP 52, 35, 0                   ; F178 GroupTriplet 19
    ENEMY_GROUP 69, 44, 0                   ; F17B GroupTriplet 20
    ENEMY_GROUP 69, 97, 0                   ; F17E GroupTriplet 21
    ENEMY_GROUP 44, 97, 0                   ; F181 GroupTriplet 22
    ENEMY_GROUP 80, 49, 0                   ; F184 GroupTriplet 23
    ENEMY_GROUP 74, 0, 0                    ; F187 GroupTriplet 24
    ENEMY_GROUP 49, 41, 0                   ; F18A GroupTriplet 25
    ENEMY_GROUP 58, 53, 0                   ; F18D GroupTriplet 26
    ENEMY_GROUP 80, 58, 0                   ; F190 GroupTriplet 27
    ENEMY_GROUP 53, 41, 0                   ; F193 GroupTriplet 28
    ENEMY_GROUP 64, 58, 0                   ; F196 GroupTriplet 29
    ENEMY_GROUP 65, 89, 0                   ; F199 GroupTriplet 30
    ENEMY_GROUP 66, 85, 0                   ; F19C GroupTriplet 31
    ENEMY_GROUP 67, 53, 0                   ; F19F GroupTriplet 32
    ENEMY_GROUP 68, 93, 0                   ; F1A2 GroupTriplet 33
    ENEMY_GROUP 69, 44, 0                   ; F1A5 GroupTriplet 34
    ENEMY_GROUP 70, 71, 0                   ; F1A8 GroupTriplet 35
    ENEMY_GROUP 71, 70, 0                   ; F1AB GroupTriplet 36
    ENEMY_GROUP 72, 76, 0                   ; F1AE GroupTriplet 37
    ENEMY_GROUP 73, 43, 0                   ; F1B1 GroupTriplet 38
    ENEMY_GROUP 74, 41, 0                   ; F1B4 GroupTriplet 39
    ENEMY_GROUP 58, 0, 0                    ; F1B7 GroupTriplet 40
    ENEMY_GROUP 56, 0, 0                    ; F1BA GroupTriplet 41
    ENEMY_GROUP 76, 0, 0                    ; F1BD GroupTriplet 42
    ENEMY_GROUP 84, 0, 0                    ; F1C0 GroupTriplet 43
    ENEMY_GROUP 91, 0, 0                    ; F1C3 GroupTriplet 44
    ENEMY_GROUP 80, 78, 0                   ; F1C6 GroupTriplet 45
    ENEMY_GROUP 81, 87, 0                   ; F1C9 GroupTriplet 46
    ENEMY_GROUP 82, 45, 0                   ; F1CC GroupTriplet 47
    ENEMY_GROUP 83, 57, 0                   ; F1CF GroupTriplet 48
    ENEMY_GROUP 84, 77, 0                   ; F1D2 GroupTriplet 49
    ENEMY_GROUP 85, 66, 0                   ; F1D5 GroupTriplet 50
    ENEMY_GROUP 86, 96, 0                   ; F1D8 GroupTriplet 51
    ENEMY_GROUP 87, 81, 0                   ; F1DB GroupTriplet 52
    ENEMY_GROUP 88, 75, 0                   ; F1DE GroupTriplet 53
    ENEMY_GROUP 89, 65, 0                   ; F1E1 GroupTriplet 54
    ENEMY_GROUP 90, 0, 0                    ; F1E4 GroupTriplet 55
    ENEMY_GROUP 46, 0, 0                    ; F1E7 GroupTriplet 56
    ENEMY_GROUP 35, 0, 0                    ; F1EA GroupTriplet 57
    ENEMY_GROUP 79, 0, 0                    ; F1ED GroupTriplet 58
    ENEMY_GROUP 92, 0, 0                    ; F1F0 GroupTriplet 59
    ENEMY_GROUP 95, 0, 0                    ; F1F3 GroupTriplet 60
    ENEMY_GROUP 56, 45, 0                   ; F1F6 GroupTriplet 61
    ENEMY_GROUP 93, 0, 0                    ; F1F9 GroupTriplet 62
    ENEMY_GROUP 60, 0, 0                    ; F1FC GroupTriplet 63
    ENEMY_GROUP 38, 0, 0                    ; F1FF GroupTriplet 64
NMI_b04:
    pha                             ; F202
    tya                             ; F203
    pha                             ; F204
    txa                             ; F205
    pha                             ; F206
    lda  #$00                       ; F207
    sta  OAMADDR                    ; F209
    lda  #$02                       ; F20C
    sta  OAMDMA                     ; F20E
    jsr  NmiFlushVramQueue                    ; F211
    lda  zp_ppuctrl                 ; F214
    sta  PPUCTRL                    ; F216
    lda  zp_ppumask                 ; F219
    sta  PPUMASK                    ; F21B
    lda  zp_scroll_x                ; F21E
    sta  PPUSCROLL                  ; F220
    lda  zp_scroll_y                ; F223
    sta  PPUSCROLL                  ; F225
    jsr  Far_ReadJoypad             ; F228
    jsr  Far_SoundUpdate            ; F22B
    inc  zp_frame_lo                ; F22E
    bne  @skip                      ; F230
    inc  $4C                        ; F232
@skip:
    lda  #$00                       ; F234
    sta  zp_nmi_wait                ; F236
    inc  zp_rng_lo                  ; F238
    pla                             ; F23A
    tax                             ; F23B
    pla                             ; F23C
    tay                             ; F23D
    pla                             ; F23E
    rti                             ; F23F

IRQ_b04:
    rti                             ; F240

PlaySongJmp:
    jmp  Far_PlaySong               ; F241

    .byte $60                                                       ; F244
StopSoundJmp:
    jmp  Far_StopSound              ; F245

    .byte $60                                                       ; F248
StopSoundJmp_Tail:
    jsr  WaitNMI                    ; F249
    ldx  #$00                       ; F24C
@loop:
    lda  StopSoundJmp_Skip,x                    ; F24E
    sta  stub_0400,x                ; F251
    inx                             ; F254
    bne  @loop                      ; F255
    jmp  stub_0400                  ; F257

StopSoundJmp_Skip:
; copied to $0400 and run there
.scope
.org $0400
    lda  $3F                        ; F25A (RAM 0400)
    sta  M163_PRGLO                 ; F25C (RAM 0402)
    sta  zp_cur_bank                ; F25F (RAM 0405)
    lda  $41                        ; F261 (RAM 0407)
    pha                             ; F263 (RAM 0409)
    lda  $40                        ; F264 (RAM 040A)
    pha                             ; F266 (RAM 040C)
    rts                             ; F267 (RAM 040D)

.reloc
.endscope

; bank 05 screens
LoadFullScreen:
    lda  $A9                        ; F268
    pha                             ; F26A
    lda  #$05                       ; F26B
    pha                             ; F26D
    ldx  #$00                       ; F26E
@loop:
    lda  LoadFullScreen_Skip,x                    ; F270
    sta  stub_0400,x                ; F273
    inx                             ; F276
    bne  @loop                      ; F277
    jmp  stub_0400                  ; F279

LoadFullScreen_Skip:
; copied to $0400 and run there
.scope
.org $0400
    pla                             ; F27C (RAM 0400)
    sta  M163_PRGLO                 ; F27D (RAM 0401)
    lda  #>(Bank05Tables)           ; F280 (RAM 0404)
    sta  $03                        ; F282 (RAM 0406)
    lda  #<(Bank05Tables)           ; F284 (RAM 0408)
    sta  $02                        ; F286 (RAM 040A)
    ldy  #$00                       ; F288 (RAM 040C)
    lda  ($02),y                    ; F28A (RAM 040E)
    pha                             ; F28C (RAM 0410)
    iny                             ; F28D (RAM 0411)
    lda  ($02),y                    ; F28E (RAM 0412)
    sta  $03                        ; F290 (RAM 0414)
    pla                             ; F292 (RAM 0416)
    sta  $02                        ; F293 (RAM 0417)
    pla                             ; F295 (RAM 0419)
    asl  a                          ; F296 (RAM 041A)
    asl  a                          ; F297 (RAM 041B)
    asl  a                          ; F298 (RAM 041C)
    pha                             ; F299 (RAM 041D)
    tay                             ; F29A (RAM 041E)
    lda  $03                        ; F29B (RAM 041F)
    pha                             ; F29D (RAM 0421)
    lda  $02                        ; F29E (RAM 0422)
    pha                             ; F2A0 (RAM 0424)
    lda  ($02),y                    ; F2A1 (RAM 0425)
    sta  $04                        ; F2A3 (RAM 0427)
    iny                             ; F2A5 (RAM 0429)
    lda  ($02),y                    ; F2A6 (RAM 042A)
    sta  $05                        ; F2A8 (RAM 042C)
    iny                             ; F2AA (RAM 042E)
    lda  ($02),y                    ; F2AB (RAM 042F)
    pha                             ; F2AD (RAM 0431)
    iny                             ; F2AE (RAM 0432)
    lda  ($02),y                    ; F2AF (RAM 0433)
    sta  $03                        ; F2B1 (RAM 0435)
    pla                             ; F2B3 (RAM 0437)
    sta  $02                        ; F2B4 (RAM 0438)
    lda  $04                        ; F2B6 (RAM 043A)
    cmp  $02                        ; F2B8 (RAM 043C)
    bne  R0448                      ; F2BA (RAM 043E)
    lda  $05                        ; F2BC (RAM 0440)
    cmp  $03                        ; F2BE (RAM 0442)
    bne  R0448                      ; F2C0 (RAM 0444)
    beq  R0463                      ; F2C2 (RAM 0446)
R0448:
    lda  #$10                       ; F2C4 (RAM 0448)
    sta  PPUADDR                    ; F2C6 (RAM 044A)
    lda  #$00                       ; F2C9 (RAM 044D)
    sta  PPUADDR                    ; F2CB (RAM 044F)
    ldy  #$00                       ; F2CE (RAM 0452)
    ldx  #$10                       ; F2D0 (RAM 0454)
R0456:
    lda  ($04),y                    ; F2D2 (RAM 0456)
    sta  PPUDATA                    ; F2D4 (RAM 0458)
    iny                             ; F2D7 (RAM 045B)
    bne  R0456                      ; F2D8 (RAM 045C)
    inc  $05                        ; F2DA (RAM 045E)
    dex                             ; F2DC (RAM 0460)
    bne  R0456                      ; F2DD (RAM 0461)
R0463:
    lda  #$00                       ; F2DF (RAM 0463)
    sta  PPUADDR                    ; F2E1 (RAM 0465)
    lda  #$00                       ; F2E4 (RAM 0468)
    sta  PPUADDR                    ; F2E6 (RAM 046A)
    ldy  #$00                       ; F2E9 (RAM 046D)
    ldx  #$10                       ; F2EB (RAM 046F)
R0471:
    lda  ($02),y                    ; F2ED (RAM 0471)
    sta  PPUDATA                    ; F2EF (RAM 0473)
    iny                             ; F2F2 (RAM 0476)
    bne  R0471                      ; F2F3 (RAM 0477)
    inc  $03                        ; F2F5 (RAM 0479)
    dex                             ; F2F7 (RAM 047B)
    bne  R0471                      ; F2F8 (RAM 047C)
    pla                             ; F2FA (RAM 047E)
    sta  $02                        ; F2FB (RAM 047F)
    pla                             ; F2FD (RAM 0481)
    sta  $03                        ; F2FE (RAM 0482)
    pla                             ; F300 (RAM 0484)
    clc                             ; F301 (RAM 0485)
    adc  #$04                       ; F302 (RAM 0486)
    tay                             ; F304 (RAM 0488)
    lda  $03                        ; F305 (RAM 0489)
    pha                             ; F307 (RAM 048B)
    lda  $02                        ; F308 (RAM 048C)
    pha                             ; F30A (RAM 048E)
    tya                             ; F30B (RAM 048F)
    pha                             ; F30C (RAM 0490)
    lda  ($02),y                    ; F30D (RAM 0491)
    pha                             ; F30F (RAM 0493)
    iny                             ; F310 (RAM 0494)
    lda  ($02),y                    ; F311 (RAM 0495)
    sta  $03                        ; F313 (RAM 0497)
    pla                             ; F315 (RAM 0499)
    sta  $02                        ; F316 (RAM 049A)
    lda  #$20                       ; F318 (RAM 049C)
    sta  PPUADDR                    ; F31A (RAM 049E)
    lda  #$00                       ; F31D (RAM 04A1)
    sta  PPUADDR                    ; F31F (RAM 04A3)
    ldx  #$04                       ; F322 (RAM 04A6)
    ldy  #$00                       ; F324 (RAM 04A8)
R04AA:
    lda  ($02),y                    ; F326 (RAM 04AA)
    sta  PPUDATA                    ; F328 (RAM 04AC)
    iny                             ; F32B (RAM 04AF)
    bne  R04AA                      ; F32C (RAM 04B0)
    inc  $03                        ; F32E (RAM 04B2)
    dex                             ; F330 (RAM 04B4)
    bne  R04AA                      ; F331 (RAM 04B5)
    lda  $02                        ; F333 (RAM 04B7)
    sec                             ; F335 (RAM 04B9)
    sbc  #$40                       ; F336 (RAM 04BA)
    sta  $02                        ; F338 (RAM 04BC)
    lda  $03                        ; F33A (RAM 04BE)
    sbc  #$00                       ; F33C (RAM 04C0)
    sta  $03                        ; F33E (RAM 04C2)
    ldy  #$00                       ; F340 (RAM 04C4)
R04C6:
    lda  ($02),y                    ; F342 (RAM 04C6)
    sta  menu_scratch,y             ; F344 (RAM 04C8)
    iny                             ; F347 (RAM 04CB)
    cpy  #$40                       ; F348 (RAM 04CC)
    bne  R04C6                      ; F34A (RAM 04CE)
    pla                             ; F34C (RAM 04D0)
    clc                             ; F34D (RAM 04D1)
    adc  #$02                       ; F34E (RAM 04D2)
    tay                             ; F350 (RAM 04D4)
    pla                             ; F351 (RAM 04D5)
    sta  $02                        ; F352 (RAM 04D6)
    pla                             ; F354 (RAM 04D8)
    sta  $03                        ; F355 (RAM 04D9)
    lda  ($02),y                    ; F357 (RAM 04DB)
    pha                             ; F359 (RAM 04DD)
    iny                             ; F35A (RAM 04DE)
    lda  ($02),y                    ; F35B (RAM 04DF)
    sta  $03                        ; F35D (RAM 04E1)
    pla                             ; F35F (RAM 04E3)
    sta  $02                        ; F360 (RAM 04E4)
    ldy  #$00                       ; F362 (RAM 04E6)
R04E8:
    lda  ($02),y                    ; F364 (RAM 04E8)
    sta  palette_buf,y              ; F366 (RAM 04EA)
    iny                             ; F369 (RAM 04ED)
    cpy  #$20                       ; F36A (RAM 04EE)
    bne  R04E8                      ; F36C (RAM 04F0)
    lda  zp_cur_bank                ; F36E (RAM 04F2)
    sta  M163_PRGLO                 ; F370 (RAM 04F4)
    rts                             ; F373 (RAM 04F7)

.reloc
.endscope

QueueBlackPalette:
    ldx  #$01                       ; F374
    lda  #$20                       ; F376
    sta  vram_queue,x               ; F378
    inx                             ; F37B
    lda  #$3F                       ; F37C
    sta  vram_queue,x               ; F37E
    inx                             ; F381
    lda  #$00                       ; F382
    sta  vram_queue,x               ; F384
    inx                             ; F387
    ldy  #$20                       ; F388
    lda  #$0E                       ; F38A
@loop:
    sta  vram_queue,x               ; F38C
    inx                             ; F38F
    dey                             ; F390
    bne  @loop                      ; F391
    lda  #$01                       ; F393
    sta  vram_queue                 ; F395
    lda  #$FF                       ; F398
    sta  zp_vram_queue_on           ; F39A
    jsr  WaitNMI                    ; F39C
    rts                             ; F39F

WaitNMI:
    lda  #$FF                       ; F3A0
    sta  zp_nmi_wait                ; F3A2
@loop:
    lda  zp_nmi_wait                ; F3A4
    bne  @loop                      ; F3A6
    rts                             ; F3A8

WaitXFrames:
    jsr  WaitNMI                    ; F3A9
    dex                             ; F3AC
    bne  WaitXFrames                ; F3AD
    rts                             ; F3AF

    .byte $AD,$02                                                   ; F3B0
    .byte $20,$A9,$00,$8D,$06,$20,$8D,$06,$20                   ; F3B2
    .byte $60                                                       ; F3BB
HideSprites:
    ldx  #$00                       ; F3BC
    lda  #$F0                       ; F3BE
@loop:
    sta  $0200,x                    ; F3C0
    inx                             ; F3C3
    inx                             ; F3C4
    inx                             ; F3C5
    inx                             ; F3C6
    bne  @loop                      ; F3C7
    rts                             ; F3C9

    .byte $20,$A0,$F3,$A5,$22,$10                               ; F3CA
    .byte $F9,$60                                                   ; F3D0
NmiFlushVramQueue:
    lda  zp_vram_queue_on           ; F3D2
    beq  @done                      ; F3D4
    lda  vram_queue                 ; F3D6
    beq  @done                      ; F3D9
    ldx  #$01                       ; F3DB
@loop:
    lda  vram_queue,x               ; F3DD
    tay                             ; F3E0
    inx                             ; F3E1
    lda  vram_queue,x               ; F3E2
    sta  PPUADDR                    ; F3E5
    inx                             ; F3E8
    lda  vram_queue,x               ; F3E9
    sta  PPUADDR                    ; F3EC
    inx                             ; F3EF
@loop2:
    lda  vram_queue,x               ; F3F0
    sta  PPUDATA                    ; F3F3
    inx                             ; F3F6
    dey                             ; F3F7
    bne  @loop2                     ; F3F8
    dec  vram_queue                 ; F3FA
    bne  @loop                      ; F3FD
    lda  #$00                       ; F3FF
    sta  PPUADDR                    ; F401
    sta  PPUADDR                    ; F404
    sta  zp_vram_queue_on           ; F407
    rts                             ; F409

@done:
    rts                             ; F40A

ScreenOn:
    lda  #$00                       ; F40B
    sta  PPUSCROLL                  ; F40D
    sta  PPUSCROLL                  ; F410
    sta  PPUADDR                    ; F413
    sta  PPUADDR                    ; F416
    sta  zp_scroll_x                ; F419
    sta  zp_scroll_y                ; F41B
    lda  #$88                       ; F41D
    sta  PPUCTRL                    ; F41F
    sta  zp_ppuctrl                 ; F422
    lda  #$1E                       ; F424
    sta  PPUMASK                    ; F426
    sta  zp_ppumask                 ; F429
    jsr  WaitNMI                    ; F42B
    jsr  FadeInSteps                ; F42E
    jsr  WaitNMI                    ; F431
    rts                             ; F434

ScreenOff:
    jsr  WaitNMI                    ; F435
    jsr  FadeOutSteps               ; F438
    jsr  HideSprites                ; F43B
    jsr  WaitNMI                    ; F43E
    lda  #$06                       ; F441
    sta  zp_ppumask                 ; F443
    jsr  WaitNMI                    ; F445
    rts                             ; F448

FadeInSteps:
    lda  #$00                       ; F449
    jsr  QueuePaletteLevel          ; F44B
    ldx  #$05                       ; F44E
    jsr  WaitXFrames                ; F450
    lda  #$01                       ; F453
    jsr  QueuePaletteLevel          ; F455
    ldx  #$03                       ; F458
    jsr  WaitXFrames                ; F45A
    lda  #$02                       ; F45D
    jsr  QueuePaletteLevel          ; F45F
    ldx  #$02                       ; F462
    jsr  WaitXFrames                ; F464
    lda  #$03                       ; F467
    jsr  QueuePaletteLevel          ; F469
    rts                             ; F46C

FadeOutSteps:
    lda  #$04                       ; F46D
    jsr  QueuePaletteLevel          ; F46F
    ldx  #$05                       ; F472
    jsr  WaitXFrames                ; F474
    lda  #$05                       ; F477
    jsr  QueuePaletteLevel          ; F479
    ldx  #$03                       ; F47C
    jsr  WaitXFrames                ; F47E
    lda  #$06                       ; F481
    jsr  QueuePaletteLevel          ; F483
    ldx  #$02                       ; F486
    jsr  WaitXFrames                ; F488
    jsr  QueueBlackPalette          ; F48B
    rts                             ; F48E

QueuePaletteLevel:
    sta  $06                        ; F48F
    ldx  #$01                       ; F491
    lda  #$20                       ; F493
    sta  vram_queue,x               ; F495
    lda  #$3F                       ; F498
    inx                             ; F49A
    sta  vram_queue,x               ; F49B
    lda  #$00                       ; F49E
    inx                             ; F4A0
    sta  vram_queue,x               ; F4A1
    jsr  BuildFadedPalette          ; F4A4
    lda  #$01                       ; F4A7
    sta  vram_queue                 ; F4A9
    lda  #$FF                       ; F4AC
    sta  zp_vram_queue_on           ; F4AE
    rts                             ; F4B0

BuildFadedPalette:
    ldy  #$00                       ; F4B1
@loop:
    lda  palette_buf,y              ; F4B3
    sta  $08                        ; F4B6
    tya                             ; F4B8
    pha                             ; F4B9
    jsr  FadeColor                  ; F4BA
    inx                             ; F4BD
    sta  vram_queue,x               ; F4BE
    pla                             ; F4C1
    tay                             ; F4C2
    iny                             ; F4C3
    cpy  #$20                       ; F4C4
    bne  @loop                      ; F4C6
    rts                             ; F4C8

FadeColor:
    lda  $08                        ; F4C9
    and  #$0F                       ; F4CB
    sta  $07                        ; F4CD
    lda  $08                        ; F4CF
    lsr  a                          ; F4D1
    lsr  a                          ; F4D2
    lsr  a                          ; F4D3
    lsr  a                          ; F4D4
    cmp  #$00                       ; F4D5
    beq  @skip                      ; F4D7
    sec                             ; F4D9
    sbc  #$01                       ; F4DA
    asl  a                          ; F4DC
    asl  a                          ; F4DD
    asl  a                          ; F4DE
    clc                             ; F4DF
    adc  $06                        ; F4E0
    tay                             ; F4E2
    lda  FadeColorData,y                    ; F4E3
@skip:
    asl  a                          ; F4E6
    asl  a                          ; F4E7
    asl  a                          ; F4E8
    asl  a                          ; F4E9
    ora  $07                        ; F4EA
    rts                             ; F4EC

; fade: row = level-1 (levels 1-3), column = $06 (0-7): brightness steps (x 16) taken off the color (copy of 00:FadeColorData)
FadeColorData:
    .byte $00,$01,$01,$01,$00,$00,$00,$00                       ; F4ED level 1
    .byte $00,$01,$02,$02,$01,$00,$00,$00                       ; F4F5 level 2
    .byte $00,$01,$02,$03,$02,$01,$00,$00                       ; F4FD level 3
    .byte $FF,$00,$00,$00,$00,$00,$00,$00                       ; F505 unused (FadeColor reads rows 0-2 only)
    .byte $00                                                   ; F50D unused
    .byte $00,$00                                               ; F50E unused
; by pose 0-7 (Y): offset of the pose in a 192-byte BattleSprites_ block = pose x 18 (4 x 3 sprites x (tile, attribute))
PoseOffsets:
    .byte $00,$18,$30,$48,$60,$78,$90,$A8                       ; F510
    .byte $00,$00,$00,$00,$00,$00,$00,$00                       ; F518 unused
; Cloud's battle sprites (PartyBattleSprites): 8 poses x 12 sprites (4 x 3) x (tile, attribute); PoseOffsets gives each pose's start
BattleSprites_Cloud:
    .byte $01,$01,$00,$01,$02,$00,$03,$00,$04,$01,$05,$01,$06,$00,$07,$00,$00,$01,$00,$01,$0E,$00,$0F,$00; F520 pose 0
    .byte $00,$00,$00,$00,$02,$00,$03,$00,$08,$01,$09,$01,$06,$00,$07,$00,$10,$01,$11,$01,$12,$00,$13,$00; F538 pose 1
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$0A,$00,$0B,$00,$0C,$00,$0D,$00,$14,$00,$15,$00,$16,$00,$17,$00; F550 pose 2
    .byte $01,$01,$00,$01,$B0,$00,$03,$00,$04,$01,$05,$01,$06,$00,$07,$00,$00,$01,$00,$01,$12,$00,$13,$00; F568 pose 3
    .byte $01,$01,$00,$00,$F4,$00,$F5,$00,$04,$01,$05,$01,$F6,$00,$F7,$00,$00,$00,$00,$00,$F8,$00,$F9,$00; F580 pose 4
    .byte $B1,$01,$00,$00,$02,$00,$03,$00,$B2,$01,$B3,$01,$B6,$00,$B7,$00,$B4,$01,$B5,$01,$B8,$02,$B9,$02; F598 pose 5
    .byte $00,$00,$00,$00,$02,$00,$03,$00,$00,$00,$00,$00,$06,$00,$BA,$00,$10,$01,$11,$01,$0E,$00,$BB,$00; F5B0 pose 6
    .byte $01,$01,$00,$00,$02,$00,$03,$00,$04,$01,$05,$01,$06,$00,$BA,$00,$00,$00,$00,$00,$0E,$00,$BB,$00; F5C8 pose 7
; Barret's battle sprites (PartyBattleSprites): 8 poses x 12 sprites (4 x 3) x (tile, attribute); PoseOffsets gives each pose's start
BattleSprites_Barret:
    .byte $00,$00,$00,$00,$18,$02,$19,$02,$1C,$02,$1D,$02,$1E,$02,$1F,$02,$27,$02,$28,$02,$29,$02,$2A,$02; F5E0 pose 0
    .byte $00,$00,$00,$00,$1A,$02,$1B,$02,$20,$02,$21,$02,$22,$02,$23,$02,$2B,$02,$2C,$02,$2D,$02,$2E,$02; F5F8 pose 1
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$24,$02,$25,$02,$26,$02,$00,$02,$2F,$02,$30,$02,$31,$02,$00,$02; F610 pose 2
    .byte $00,$00,$00,$00,$1A,$02,$1B,$02,$1C,$02,$1D,$02,$1E,$02,$1F,$02,$00,$00,$B0,$02,$B1,$02,$B2,$02; F628 pose 3
    .byte $00,$00,$00,$00,$F4,$02,$F5,$02,$00,$00,$F6,$02,$F7,$02,$F8,$02,$00,$00,$F9,$02,$FA,$02,$FB,$02; F640 pose 4
    .byte $00,$00,$B3,$02,$1A,$02,$1B,$02,$00,$00,$B4,$02,$22,$02,$23,$02,$00,$00,$B5,$02,$B6,$02,$B7,$02; F658 pose 5
    .byte $00,$00,$00,$00,$B8,$02,$B9,$02,$1C,$02,$1D,$02,$BA,$02,$BB,$02,$00,$00,$28,$02,$29,$02,$2A,$02; F670 pose 6
    .byte $00,$00,$B3,$02,$1A,$02,$1B,$02,$00,$00,$B4,$02,$22,$02,$23,$02,$00,$00,$00,$00,$29,$02,$2A,$02; F688 pose 7
; Tifa's battle sprites (PartyBattleSprites): 8 poses x 12 sprites (4 x 3) x (tile, attribute); PoseOffsets gives each pose's start
BattleSprites_Tifa:
    .byte $00,$00,$00,$00,$32,$03,$33,$03,$00,$00,$35,$00,$36,$01,$37,$03,$00,$00,$00,$00,$3F,$03,$40,$03; F6A0 pose 0
    .byte $00,$00,$34,$01,$32,$03,$33,$03,$38,$01,$39,$01,$3A,$01,$3B,$03,$41,$01,$42,$01,$43,$03,$44,$03; F6B8 pose 1
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$3C,$03,$3D,$03,$3E,$03,$00,$00,$45,$03,$46,$01,$47,$03,$00,$00; F6D0 pose 2
    .byte $00,$00,$00,$00,$32,$03,$33,$03,$00,$00,$00,$00,$36,$01,$37,$03,$00,$00,$00,$00,$B0,$03,$B1,$03; F6E8 pose 3
    .byte $00,$00,$00,$00,$F4,$03,$F5,$03,$00,$00,$00,$00,$F6,$03,$F7,$01,$00,$00,$00,$00,$F8,$03,$F9,$03; F700 pose 4
    .byte $00,$00,$00,$00,$32,$03,$33,$03,$00,$00,$B2,$01,$B3,$01,$B4,$03,$00,$00,$00,$00,$BF,$02,$C0,$02; F718 pose 5
    .byte $00,$00,$00,$00,$32,$03,$B5,$03,$00,$00,$00,$00,$36,$01,$B6,$03,$00,$00,$00,$00,$3F,$03,$C1,$03; F730 pose 6
    .byte $00,$00,$B7,$03,$B8,$03,$B9,$03,$00,$00,$BA,$03,$BB,$01,$BC,$03,$00,$00,$00,$00,$BD,$03,$BE,$03; F748 pose 7
; Aeris's battle sprites (PartyBattleSprites): 8 poses x 12 sprites (4 x 3) x (tile, attribute); PoseOffsets gives each pose's start
BattleSprites_Aeris:
    .byte $00,$00,$00,$00,$48,$03,$49,$03,$00,$00,$4B,$01,$4C,$01,$4D,$03,$00,$00,$55,$01,$56,$01,$57,$01; F760 pose 0
    .byte $00,$01,$4A,$01,$48,$03,$49,$03,$4E,$00,$4F,$01,$50,$01,$51,$03,$00,$00,$58,$01,$59,$01,$5A,$01; F778 pose 1
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$52,$03,$53,$03,$54,$01,$00,$01,$5B,$03,$5C,$03,$5D,$01,$00,$01; F790 pose 2
    .byte $00,$00,$00,$00,$48,$03,$49,$03,$00,$00,$00,$00,$4C,$01,$4D,$03,$00,$00,$B0,$03,$B1,$03,$B2,$03; F7A8 pose 3
    .byte $F4,$03,$00,$00,$F5,$03,$F6,$03,$F7,$03,$F8,$03,$F9,$03,$FA,$03,$00,$00,$FB,$03,$FC,$03,$FD,$03; F7C0 pose 4
    .byte $00,$00,$B3,$03,$B4,$03,$B5,$03,$00,$00,$B6,$03,$B7,$03,$B8,$03,$00,$00,$B9,$03,$C3,$02,$C4,$02; F7D8 pose 5
    .byte $00,$00,$B3,$03,$B4,$03,$B5,$03,$00,$00,$B6,$03,$BC,$03,$B8,$03,$00,$00,$B9,$03,$BF,$03,$C0,$03; F7F0 pose 6
    .byte $00,$00,$00,$00,$B4,$03,$B5,$03,$00,$00,$C1,$03,$BD,$03,$B8,$03,$00,$00,$00,$00,$C2,$03,$C0,$03; F808 pose 7
; Red XIII's battle sprites (PartyBattleSprites): 8 poses x 12 sprites (4 x 3) x (tile, attribute); PoseOffsets gives each pose's start
BattleSprites_RedXIII:
    .byte $00,$03,$5E,$03,$5F,$03,$00,$03,$62,$03,$63,$03,$64,$03,$65,$03,$6E,$03,$6F,$03,$70,$03,$71,$03; F820 pose 0
    .byte $60,$03,$61,$03,$00,$00,$00,$00,$66,$03,$67,$03,$68,$03,$69,$03,$72,$03,$73,$03,$74,$03,$75,$03; F838 pose 1
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$6A,$03,$6B,$03,$6C,$03,$6D,$03,$76,$03,$77,$03,$78,$03,$79,$03; F850 pose 2
    .byte $00,$03,$5E,$03,$5F,$03,$00,$03,$62,$03,$63,$03,$64,$03,$65,$03,$6E,$03,$B0,$03,$B1,$03,$B2,$03; F868 pose 3
    .byte $00,$00,$F4,$03,$F5,$03,$F6,$03,$00,$00,$F7,$03,$F8,$03,$F9,$03,$00,$00,$FA,$03,$FB,$03,$FC,$03; F880 pose 4
    .byte $00,$03,$5E,$03,$5F,$03,$00,$03,$62,$03,$63,$03,$64,$03,$65,$03,$B3,$03,$B4,$02,$B5,$02,$B6,$02; F898 pose 5
    .byte $B7,$03,$B8,$03,$B9,$03,$BA,$03,$BB,$03,$BC,$03,$BD,$03,$BE,$03,$BF,$03,$C0,$03,$C1,$03,$C2,$03; F8B0 pose 6
    .byte $00,$00,$C3,$03,$C4,$03,$C5,$03,$00,$00,$C6,$03,$C7,$03,$C8,$03,$00,$00,$00,$00,$C9,$03,$CA,$03; F8C8 pose 7
Map08Encounter:
    ldx  zp_map_id                  ; F8E0
    cpx  #$08                       ; F8E2
    bne  Map08Encounter_Skip                      ; F8E4
    lda  #$0C                       ; F8E6
    sta  $08                        ; F8E8
    lda  #$05                       ; F8EA
    sta  zp_math_a_lo               ; F8EC
    jmp  Map08Encounter_Skip2                      ; F8EE

EncRepickIndex:
    .byte $00,$01,$00,$02,$00,$03,$02,$01,$01,$04,$04,$04,$03,$02,$00,$03; F8F1
    .byte $EA,$EA                                                   ; F901
Map08Encounter_Skip:
    txa                             ; F903
    asl  a                          ; F904
    tax                             ; F905
    lda  MapGroupTable,x               ; F906
    sta  $08                        ; F909
    inx                             ; F90B
    lda  MapGroupTable,x               ; F90C
    sta  zp_math_a_lo               ; F90F
Map08Encounter_Skip2:
    lda  #$00                       ; F911
    sta  zp_math_a_hi               ; F913
    jsr  Rand                       ; F915
    lda  zp_math_a_lo               ; F918
    clc                             ; F91A
    adc  $08                        ; F91B
    sta  $07                        ; F91D
    asl  a                          ; F91F
    clc                             ; F920
    adc  $07                        ; F921
    sta  $07                        ; F923
    tay                             ; F925
    rts                             ; F926

; map 2D enemy re-pick pairs
EncOverridePairs:
    .byte $4E,$50,$43,$35,$4B,$58,$60,$56,$55,$42,$5E,$28,$24,$27,$41,$59; F927
    .byte $3B,$25,$27,$2C,$27,$39,$2C,$39,$00                       ; F937
MapGroupTable:
    MAP_GROUPS 0, 65                        ; F940 MapGroups 0
    MAP_GROUPS 0, 65                        ; F942 MapGroups 1
    MAP_GROUPS 7, 5                         ; F944 MapGroups 2
    MAP_GROUPS 7, 5                         ; F946 MapGroups 3
    MAP_GROUPS 7, 5                         ; F948 MapGroups 4
    MAP_GROUPS 7, 5                         ; F94A MapGroups 5
    MAP_GROUPS 0, 65                        ; F94C MapGroups 6
    MAP_GROUPS 0, 65                        ; F94E MapGroups 7
    MAP_GROUPS 7, 5                         ; F950 MapGroups 8
    MAP_GROUPS 0, 65                        ; F952 MapGroups 9
    MAP_GROUPS 0, 65                        ; F954 MapGroups 10
    MAP_GROUPS 17, 6                        ; F956 MapGroups 11
    MAP_GROUPS 17, 6                        ; F958 MapGroups 12
    MAP_GROUPS 7, 5                         ; F95A MapGroups 13
    MAP_GROUPS 23, 6                        ; F95C MapGroups 14
    MAP_GROUPS 23, 6                        ; F95E MapGroups 15
    MAP_GROUPS 23, 6                        ; F960 MapGroups 16
    MAP_GROUPS 23, 6                        ; F962 MapGroups 17
    MAP_GROUPS 23, 6                        ; F964 MapGroups 18
    MAP_GROUPS 23, 6                        ; F966 MapGroups 19
    MAP_GROUPS 23, 6                        ; F968 MapGroups 20
    MAP_GROUPS 23, 6                        ; F96A MapGroups 21
    MAP_GROUPS 23, 6                        ; F96C MapGroups 22
    MAP_GROUPS 55, 5                        ; F96E MapGroups 23
    MAP_GROUPS 61, 4                        ; F970 MapGroups 24
    MAP_GROUPS 60, 1                        ; F972 MapGroups 25
    MAP_GROUPS 0, 65                        ; F974 MapGroups 26
    MAP_GROUPS 0, 65                        ; F976 MapGroups 27
    MAP_GROUPS 0, 65                        ; F978 MapGroups 28
    MAP_GROUPS 0, 65                        ; F97A MapGroups 29
    MAP_GROUPS 0, 65                        ; F97C MapGroups 30
    MAP_GROUPS 0, 65                        ; F97E MapGroups 31
    MAP_GROUPS 0, 65                        ; F980 MapGroups 32
    MAP_GROUPS 0, 65                        ; F982 MapGroups 33
    MAP_GROUPS 0, 65                        ; F984 MapGroups 34
    MAP_GROUPS 0, 65                        ; F986 MapGroups 35
    MAP_GROUPS 0, 65                        ; F988 MapGroups 36
    MAP_GROUPS 0, 65                        ; F98A MapGroups 37
    MAP_GROUPS 40, 5                        ; F98C MapGroups 38
    MAP_GROUPS 0, 65                        ; F98E MapGroups 39
    MAP_GROUPS 0, 65                        ; F990 MapGroups 40
    MAP_GROUPS 0, 65                        ; F992 MapGroups 41
    MAP_GROUPS 0, 65                        ; F994 MapGroups 42
    MAP_GROUPS 0, 65                        ; F996 MapGroups 43
    MAP_GROUPS 0, 65                        ; F998 MapGroups 44
    MAP_GROUPS 0, 65                        ; F99A MapGroups 45
    MAP_GROUPS 0, 65                        ; F99C MapGroups 46
    MAP_GROUPS 0, 65                        ; F99E MapGroups 47
    MAP_GROUPS 0, 65                        ; F9A0 MapGroups 48
    MAP_GROUPS 0, 65                        ; F9A2 MapGroups 49
    MAP_GROUPS 0, 65                        ; F9A4 MapGroups 50
    MAP_GROUPS 0, 65                        ; F9A6 MapGroups 51
    MAP_GROUPS 0, 65                        ; F9A8 MapGroups 52
    MAP_GROUPS 0, 65                        ; F9AA MapGroups 53
    MAP_GROUPS 0, 65                        ; F9AC MapGroups 54
    MAP_GROUPS 0, 65                        ; F9AE MapGroups 55
    MAP_GROUPS 0, 65                        ; F9B0 MapGroups 56
    MAP_GROUPS 0, 65                        ; F9B2 MapGroups 57
    MAP_GROUPS 0, 65                        ; F9B4 MapGroups 58
    MAP_GROUPS 0, 65                        ; F9B6 MapGroups 59
    MAP_GROUPS 0, 65                        ; F9B8 MapGroups 60
    MAP_GROUPS 0, 65                        ; F9BA MapGroups 61
    MAP_GROUPS 0, 65                        ; F9BC MapGroups 62
    MAP_GROUPS 0, 65                        ; F9BE MapGroups 63
    MAP_GROUPS 0, 65                        ; F9C0 MapGroups 64
    MAP_GROUPS 0, 65                        ; F9C2 MapGroups 65
    MAP_GROUPS 0, 65                        ; F9C4 MapGroups 66
    MAP_GROUPS 0, 65                        ; F9C6 MapGroups 67
    MAP_GROUPS 0, 65                        ; F9C8 MapGroups 68
    MAP_GROUPS 0, 65                        ; F9CA MapGroups 69
    MAP_GROUPS 0, 65                        ; F9CC MapGroups 70
    MAP_GROUPS 0, 65                        ; F9CE MapGroups 71
    MAP_GROUPS 0, 65                        ; F9D0 MapGroups 72
    MAP_GROUPS 0, 65                        ; F9D2 MapGroups 73
    MAP_GROUPS 0, 65                        ; F9D4 MapGroups 74
    MAP_GROUPS 0, 65                        ; F9D6 MapGroups 75
    MAP_GROUPS 0, 65                        ; F9D8 MapGroups 76
    MAP_GROUPS 0, 65                        ; F9DA MapGroups 77
    MAP_GROUPS 0, 65                        ; F9DC MapGroups 78
    MAP_GROUPS 40, 5                        ; F9DE MapGroups 79
    MAP_GROUPS 0, 65                        ; F9E0 MapGroups 80
    MAP_GROUPS 0, 65                        ; F9E2 MapGroups 81
    MAP_GROUPS 23, 6                        ; F9E4 MapGroups 82
    MAP_GROUPS 0, 65                        ; F9E6 MapGroups 83
    MAP_GROUPS 0, 65                        ; F9E8 MapGroups 84
    MAP_GROUPS 0, 65                        ; F9EA MapGroups 85
    MAP_GROUPS 0, 65                        ; F9EC MapGroups 86
    MAP_GROUPS 0, 65                        ; F9EE MapGroups 87
    MAP_GROUPS 0, 65                        ; F9F0 MapGroups 88
    MAP_GROUPS 0, 65                        ; F9F2 MapGroups 89
    MAP_GROUPS 0, 65                        ; F9F4 MapGroups 90
    MAP_GROUPS 0, 65                        ; F9F6 MapGroups 91
    MAP_GROUPS 0, 65                        ; F9F8 MapGroups 92
    MAP_GROUPS 0, 65                        ; F9FA MapGroups 93
    MAP_GROUPS 0, 65                        ; F9FC MapGroups 94
    MAP_GROUPS 0, 65                        ; F9FE MapGroups 95
EncRepickPairs:
    .byte $57,$57,$26,$26,$32,$32,$2E,$2E,$3B,$3B,$3E,$3E,$28,$28,$48,$48; FA00
    .byte $37,$37,$52,$52,$29,$29,$27,$24,$53,$53,$24,$27,$3A,$3A,$00,$41; FA10
MapGroups_Tail:
    txa                             ; FA20
    pha                             ; FA21
    tya                             ; FA22
    pha                             ; FA23
    lda  $07                        ; FA24
    pha                             ; FA26
    lda  zp_map_id                  ; FA27
    beq  @skip2                     ; FA29
    cmp  #$13                       ; FA2B
    beq  @skip                      ; FA2D
    and  #$FE                       ; FA2F
    cmp  #$38                       ; FA31
    bne  @skip5                     ; FA33
    lda  #$14                       ; FA35
    bne  @skip4                     ; FA37
@skip:
    lda  #$0A                       ; FA39
    bne  @skip4                     ; FA3B
@skip2:
    lda  zp_map_screen              ; FA3D
    and  #$0F                       ; FA3F
    cmp  #$05                       ; FA41
    beq  @skip3                     ; FA43
    cmp  #$06                       ; FA45
    bne  @skip5                     ; FA47
@skip3:
    lda  zp_map_screen              ; FA49
    and  #$F0                       ; FA4B
    cmp  #$70                       ; FA4D
    bcc  @skip5                     ; FA4F
    cmp  #$A0                       ; FA51
    bcs  @skip5                     ; FA53
    lda  #$00                       ; FA55
@skip4:
    sta  $07                        ; FA57
    lda  enemy_ids                  ; FA59
    and  #$0F                       ; FA5C
    tax                             ; FA5E
    lda  EncRepickIndex,x                    ; FA5F
    asl  a                          ; FA62
    adc  $07                        ; FA63
    tay                             ; FA65
    ldx  enemy_count                ; FA66
@loop:
    lda  EncRepickPairs,y                    ; FA69
    sta  enemy_count,x              ; FA6C
    tya                             ; FA6F
    eor  #$01                       ; FA70
    tay                             ; FA72
    dex                             ; FA73
    bne  @loop                      ; FA74
@skip5:
    pla                             ; FA76
    sta  $07                        ; FA77
    pla                             ; FA79
    tay                             ; FA7A
    pla                             ; FA7B
    tax                             ; FA7C
    lda  party_count                ; FA7D
    cmp  #$04                       ; FA80
    bcc  @done                      ; FA82
    lda  #$03                       ; FA84
    sta  party_count                ; FA86
@done:
    rts                             ; FA89

; world map screen B4 (MapGroups_Tail2): enemy id pairs, used as WorldEnemyPairsA: 33, 62, 59, 24, 4C (each id twice)
WorldEnemyPairsB:
    .byte $33,$33                                               ; FA8A pair 0
    .byte $62,$62                                               ; FA8C pair 1
    .byte $59,$59                                               ; FA8E pair 2
    .byte $24,$24                                               ; FA90 pair 3
    .byte $4C,$4C                                               ; FA92 pair 4
MapGroups_Tail2:
    lda  zp_map_id                  ; FA94
    bne  @skip                      ; FA96
    lda  zp_map_screen              ; FA98
    cmp  #$B4                       ; FA9A
    beq  @skip3                     ; FA9C
    cmp  #$84                       ; FA9E
    beq  @skip2                     ; FAA0
    cmp  #$94                       ; FAA2
    bcc  @skip                      ; FAA4
    cmp  #$B7                       ; FAA6
    bcs  @skip                      ; FAA8
    and  #$0F                       ; FAAA
    cmp  #$04                       ; FAAC
    bcc  @skip                      ; FAAE
    cmp  #$07                       ; FAB0
    bcc  @skip2                     ; FAB2
@skip:
    jmp  PartyBattleSprites_Tail2                      ; FAB4

@skip2:
    jmp  PartyBattleSprites_Tail3                      ; FAB7

@skip3:
    txa                             ; FABA
    pha                             ; FABB
    tya                             ; FABC
    pha                             ; FABD
    lda  enemy_ids                  ; FABE
    and  #$0F                       ; FAC1
    tax                             ; FAC3
    lda  EncRepickIndex,x                    ; FAC4
    asl  a                          ; FAC7
    tay                             ; FAC8
    ldx  enemy_count                ; FAC9
@loop:
    lda  WorldEnemyPairsB,y                    ; FACC
    sta  enemy_count,x              ; FACF
    tya                             ; FAD2
    eor  #$01                       ; FAD3
    tay                             ; FAD5
    dex                             ; FAD6
    bne  @loop                      ; FAD7
    pla                             ; FAD9
    tay                             ; FADA
    pla                             ; FADB
    tax                             ; FADC
    lda  party_count                ; FADD
    cmp  #$04                       ; FAE0
    bcc  @done                      ; FAE2
    lda  #$03                       ; FAE4
    sta  party_count                ; FAE6
@done:
    rts                             ; FAE9

; page 06:A600[map] / A700[area]: replace enemies from 06:page00
EncounterReplace6:
    lda  #<(EncPageByMap)           ; FAEA
    sta  $02                        ; FAEC
    lda  #>(EncPageByMap)           ; FAEE
    sta  $03                        ; FAF0
    ldy  zp_map_id                  ; FAF2
    bne  @skip                      ; FAF4
    inc  $03                        ; FAF6
    ldy  zp_map_screen              ; FAF8
@skip:
    jsr  FarRead_Text               ; FAFA
    beq  @skip3                     ; FAFD
    sta  $03                        ; FAFF
    ldx  enemy_count                ; FB01
    beq  @skip2                     ; FB04
    cpx  #$07                       ; FB06
    bcs  @skip2                     ; FB08
    lda  enemy_ids                  ; FB0A
    and  #$0F                       ; FB0D
    asl  a                          ; FB0F
    tay                             ; FB10
@loop:
    jsr  FarRead_Text               ; FB11
    sta  enemy_count,x              ; FB14
    tya                             ; FB17
    eor  #$01                       ; FB18
    tay                             ; FB1A
    dex                             ; FB1B
    bne  @loop                      ; FB1C
@skip2:
    sec                             ; FB1E
    bcs  @skip4                     ; FB1F
@skip3:
    clc                             ; FB21
@skip4:
    pla                             ; FB22
    sta  $0149                      ; FB23
    pla                             ; FB26
    sta  $0141                      ; FB27
    pla                             ; FB2A
    sta  $03                        ; FB2B
    pla                             ; FB2D
    sta  $02                        ; FB2E
    pla                             ; FB30
    tay                             ; FB31
    pla                             ; FB32
    tax                             ; FB33
    bcs  @skip5                     ; FB34
    jmp  PartyBattleSprites_Tail5                      ; FB36

@skip5:
    jmp  PartyBattleSprites_Tail4                      ; FB39

    .byte $00,$41,$00,$41                                           ; FB3C
; map 2D / special world areas re-pick enemies (F927)
EncounterOverride:
    txa                             ; FB40
    pha                             ; FB41
    tya                             ; FB42
    pha                             ; FB43
    lda  $07                        ; FB44
    pha                             ; FB46
    lda  zp_map_id                  ; FB47
    beq  @skip2                     ; FB49
    cmp  #$2D                       ; FB4B
    bne  @skip                      ; FB4D
    lda  enemy_ids                  ; FB4F
    and  #$03                       ; FB52
    asl  a                          ; FB54
    ora  #$10                       ; FB55
    sta  $07                        ; FB57
@loop:
    dex                             ; FB59
    lda  enemy_ids,x                ; FB5A
    and  #$01                       ; FB5D
    ora  $07                        ; FB5F
    tay                             ; FB61
    lda  EncOverridePairs,y         ; FB62
    sta  enemy_ids,x                ; FB65
    txa                             ; FB68
    bne  @loop                      ; FB69
@skip:
    jmp  Far_LoadMapObjects_Tail                      ; FB6B

@skip2:
    lda  zp_map_screen              ; FB6E
    ldy  #$03                       ; FB70
@loop2:
    cmp  EncOverrideScreens,y                    ; FB72
    beq  @skip5                     ; FB75
    dey                             ; FB77
    bpl  @loop2                     ; FB78
    sec                             ; FB7A
    sbc  #$8B                       ; FB7B
    cmp  #$04                       ; FB7D
    bcc  @skip3                     ; FB7F
    jsr  AreaLevelRange                    ; FB81
    cmp  #$29                       ; FB84
    beq  @skip4                     ; FB86
    cmp  #$2C                       ; FB88
    bne  @skip                      ; FB8A
@skip3:
    lda  enemy_ids                  ; FB8C
    jsr  OverrideEnemy                    ; FB8F
@loop3:
    jsr  FillEnemyPairs                    ; FB92
    bmi  @skip                      ; FB95
@skip4:
    lda  #$FF                       ; FB97
    bne  @skip6                     ; FB99
@skip5:
    lda  #$04                       ; FB9B
@skip6:
    sta  $07                        ; FB9D
    lda  enemy_ids                  ; FB9F
    and  #$0F                       ; FBA2
    tay                             ; FBA4
    lda  EncRepickIndex,y                    ; FBA5
    adc  $07                        ; FBA8
    tay                             ; FBAA
    lda  EncPairByRepick,y                    ; FBAB
    bpl  @loop3                     ; FBAE
ActorSpritePos2:
    ldx  battle_actor               ; FBB0
    lda  party_ids,x                ; FBB3
    asl  a                          ; FBB6
    tax                             ; FBB7
    lda  PartyBattleSprites,x       ; FBB8
    sta  $02                        ; FBBB
    inx                             ; FBBD
    lda  PartyBattleSprites,x       ; FBBE
    sta  $03                        ; FBC1
    lda  battle_actor               ; FBC3
    asl  a                          ; FBC6
    tax                             ; FBC7
    lda  PartySpritePos,x                    ; FBC8
    sta  zp_sprite_x                ; FBCB
    inx                             ; FBCD
    lda  PartySpritePos,x                    ; FBCE
    sta  zp_battle_cursor_y         ; FBD1
    ldy  #$04                       ; FBD3
    ldx  battle_actor               ; FBD5
    lda  PartySpriteOam,x                    ; FBD8
    tax                             ; FBDB
    rts                             ; FBDC

    .byte $00,$00,$00                                               ; FBDD
AreaLevelRange:
    lda  zp_map_screen              ; FBE0
    cmp  #$80                       ; FBE2
    bcs  @skip                      ; FBE4
    asl  a                          ; FBE6
    tax                             ; FBE7
    lda  WorldAreaLevelRanges,x     ; FBE8
    sta  $07                        ; FBEB
    inx                             ; FBED
    lda  WorldAreaLevelRanges,x     ; FBEE
    rts                             ; FBF1

@skip:
    asl  a                          ; FBF2
    tax                             ; FBF3
    lda  AreaLevelRangeData,x                    ; FBF4
    sta  $07                        ; FBF7
    inx                             ; FBF9
    lda  AreaLevelRangeData,x                    ; FBFA
    rts                             ; FBFD

    .byte $00,$00                                                   ; FBFE

; ---- fixed from $FC00 on (segment BANK04_FIXED, placed by src/ff7.cfg): the far-call page, reset code, boot stub, vectors
.segment "BANK04_FIXED"
; Far_* stubs: after `sta M163_PRGLO` the CPU goes on at the next address in the bank just selected (03 here, whose copy of
; this page continues with the real call and switches back), so the bytes that follow are never run in this bank and stay .byte;
; only the final rts (reached back in this bank) runs here.

Far_Sub8405:
    lda  #$03                       ; FC00
    sta  M163_PRGLO                 ; FC02
    lda  #$03                       ; FC05
    sta  $0129                      ; FC07
    jsr  Far_Sub8405                ; FC0A
    lda  #$04                       ; FC0D
    sta  $0129                      ; FC0F
    lda  #$04                       ; FC12
    sta  M163_PRGLO                 ; FC14
    rts                             ; FC17

Far_SoundUpdate:
    lda  #$03                       ; FC18
    sta  M163_PRGLO                 ; FC1A
    .byte $20,$18,$FC,$A9,$04,$8D,$00,$50                           ; FC1D
    rts                             ; FC25

Far_PlaySong:
    pha                             ; FC26
    lda  #$03                       ; FC27
    sta  M163_PRGLO                 ; FC29
    .byte $68,$20,$26,$FC,$A9,$04,$8D,$00,$50                       ; FC2C
    rts                             ; FC35

Far_StopSound:
    lda  #$03                       ; FC36
    sta  M163_PRGLO                 ; FC38
    .byte $20,$36,$FC,$A9,$04,$8D,$00,$50                           ; FC3B
    rts                             ; FC43

Far_Sub814A:
    lda  #$03                       ; FC44
    sta  M163_PRGLO                 ; FC46
    lda  #$03                       ; FC49
    sta  $0129                      ; FC4B
    jsr  Far_Sub814A                ; FC4E
    lda  #$04                       ; FC51
    sta  $0129                      ; FC53
    lda  #$04                       ; FC56
    sta  M163_PRGLO                 ; FC58
    rts                             ; FC5B

Far_ReadJoypad:
    lda  #$03                       ; FC5C
    sta  M163_PRGLO                 ; FC5E
    .byte $20,$5C,$FC,$A5,$4F,$8D,$00,$50                           ; FC61
    rts                             ; FC69

Far_ActorAnimTick:
    lda  #$03                       ; FC6A
    sta  M163_PRGLO                 ; FC6C
    jsr  Far_ActorAnimTick          ; FC6F
    lda  #$04                       ; FC72
    sta  M163_PRGLO                 ; FC74
    rts                             ; FC77

Far_SubFC78:
    lda  #$03                       ; FC78
    sta  M163_PRGLO                 ; FC7A
    lda  #$03                       ; FC7D
    sta  $0119                      ; FC7F
    jsr  Far_SubFC78                ; FC82
    lda  #$04                       ; FC85
    sta  $0119                      ; FC87
    lda  #$04                       ; FC8A
    sta  M163_PRGLO                 ; FC8C
    rts                             ; FC8F

Far_SubCD97:
    lda  #$03                       ; FC90
    sta  M163_PRGLO                 ; FC92
    lda  #$03                       ; FC95
    sta  $0119                      ; FC97
    sta  $0109                      ; FC9A
    jsr  Far_SubCD97                ; FC9D
    lda  #$04                       ; FCA0
    sta  $0119                      ; FCA2
    sta  $0109                      ; FCA5
    lda  #$04                       ; FCA8
    sta  M163_PRGLO                 ; FCAA
    rts                             ; FCAD

Far_SubC689:
    lda  #$03                       ; FCAE
    sta  M163_PRGLO                 ; FCB0
    lda  #$03                       ; FCB3
    sta  $0119                      ; FCB5
    sta  $0109                      ; FCB8
    jsr  Far_SubC689                ; FCBB
    lda  #$04                       ; FCBE
    sta  $0119                      ; FCC0
    sta  $0109                      ; FCC3
    lda  #$04                       ; FCC6
    sta  M163_PRGLO                 ; FCC8
    rts                             ; FCCB

Far_SubC8E3:
    lda  #$03                       ; FCCC
    sta  M163_PRGLO                 ; FCCE
    lda  #$03                       ; FCD1
    sta  $0119                      ; FCD3
    sta  $0109                      ; FCD6
    jsr  Far_SubC8E3                ; FCD9
    lda  #$04                       ; FCDC
    sta  $0119                      ; FCDE
    sta  $0109                      ; FCE1
    lda  #$04                       ; FCE4
    sta  M163_PRGLO                 ; FCE6
    rts                             ; FCE9

Far_SubD13A:
    lda  #$03                       ; FCEA
    sta  M163_PRGLO                 ; FCEC
    lda  #$03                       ; FCEF
    sta  $0119                      ; FCF1
    sta  $0109                      ; FCF4
    jsr  Far_SubD13A                ; FCF7
    lda  #$04                       ; FCFA
    sta  $0119                      ; FCFC
    sta  $0109                      ; FCFF
    lda  #$04                       ; FD02
    sta  M163_PRGLO                 ; FD04
    rts                             ; FD07

Far_SfxMessageBox:
    sta  $0D                        ; FD08
    jsr  WaitNMI                    ; FD0A
    lda  $0141                      ; FD0D
    pha                             ; FD10
    lda  $0149                      ; FD11
    pha                             ; FD14
    lda  #$03                       ; FD15
    sta  M163_PRGLO                 ; FD17
    lda  #$03                       ; FD1A
    sta  $0119                      ; FD1C
    sta  $0109                      ; FD1F
    sta  $0139                      ; FD22
    sta  $0129                      ; FD25
    lda  $0D                        ; FD28
    jsr  Far_SfxMessageBox                    ; FD2A
    jsr  WaitNMI                    ; FD2D
    pla                             ; FD30
    sta  $0149                      ; FD31
    pla                             ; FD34
    sta  $0141                      ; FD35
    lda  #$00                       ; FD38
    sta  $0119                      ; FD3A
    sta  $0109                      ; FD3D
    sta  $0139                      ; FD40
    sta  $0129                      ; FD43
    lda  #$00                       ; FD46
    sta  M163_PRGLO                 ; FD48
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
    lda  #$00                       ; FECA
    sta  M163_PRGLO                 ; FECC
    rts                             ; FECF

Far_Sub9CFD:
    lda  #$03                       ; FED0
    sta  M163_PRGLO                 ; FED2
    jsr  Far_Sub9CFD                ; FED5
    lda  #$04                       ; FED8
    sta  M163_PRGLO                 ; FEDA
    rts                             ; FEDD

Far_PlaySfx:
    pha                             ; FEDE
    lda  #$03                       ; FEDF
    sta  M163_PRGLO                 ; FEE1
    .byte $68,$20,$DE,$FE,$A9,$04,$8D,$00,$50                       ; FEE4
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
    pla                             ; FF06
    jsr  Far_LoadMapObjects                    ; FF07
    rts                             ; FF0A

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

Far_LoadMapObjects_Tail:
    pla                             ; FF25
    sta  $07                        ; FF26
    pla                             ; FF28
    tay                             ; FF29
    pla                             ; FF2A
    tax                             ; FF2B
    lda  party_count                ; FF2C
    rts                             ; FF2F

; switch to 09
CallBank09:
    pha                             ; FF30
    lda  #$09                       ; FF31
    sta  M163_PRGLO                 ; FF33
    .byte $20,$00,$F0,$A9,$04,$8D,$00,$50                           ; FF36
    pla                             ; FF3E
    jsr  DrawPartySprite            ; FF3F
    rts                             ; FF42

EnemyAttackAnim:
    lda  #$09                       ; FF43
    sta  M163_PRGLO                 ; FF45
    .byte $EA,$EA,$EA,$EA,$EA,$EA,$EA,$EA                           ; FF48
    jsr  ActorSpritePos2                    ; FF50
    lda  #$04                       ; FF53
    jsr  ActorHitShake                    ; FF55
    ldy  #$00                       ; FF58
    jsr  DrawPartySprite            ; FF5A
    rts                             ; FF5D

EnemySpellAnimHit:
    lda  #$09                       ; FF5E
    sta  M163_PRGLO                 ; FF60
    .byte $EA,$EA,$EA,$EA,$EA,$EA,$EA,$EA                           ; FF63
    jsr  ActorSpritePos2                    ; FF6B
    nop                             ; FF6E
    nop                             ; FF6F
    nop                             ; FF70
    nop                             ; FF71
    nop                             ; FF72
    ldy  #$04                       ; FF73
    jsr  DrawPartySprite            ; FF75
    jsr  PartySpellAnimSel                    ; FF78
    jsr  ActorSpritePos2                    ; FF7B
    ldy  #$00                       ; FF7E
    jsr  DrawPartySprite            ; FF80
    rts                             ; FF83

; world screens 8B-8E and areas with level range 2C: EncOverridePairs pair index (for FillEnemyPairs) by first enemy id & 7
EncPairByEnemy:
    .byte $04,$01,$01,$05,$06,$05,$06,$04                           ; FF84
; world screens AB, BA, BB, C9: their enemies are re-picked through EncPairByRepick entries 5-9
EncOverrideScreens:
    .byte $AB,$BA,$BB,$C9                                           ; FF8C
; slot used as char id bug
ReviveAmount:
    ldx  $6FC0                      ; FF90
    lda  char_maxhp_lo,x            ; FF93
    lsr  a                          ; FF96
    lsr  a                          ; FF97
    sta  $7000                      ; FF98
    lda  char_maxhp_hi,x            ; FF9B
    and  #$03                       ; FF9E
    asl  a                          ; FFA0
    asl  a                          ; FFA1
    asl  a                          ; FFA2
    asl  a                          ; FFA3
    asl  a                          ; FFA4
    asl  a                          ; FFA5
    clc                             ; FFA6
    adc  $7000                      ; FFA7
    sta  battle_damage              ; FFAA
    lda  char_maxhp_hi,x            ; FFAD
    lsr  a                          ; FFB0
    lsr  a                          ; FFB1
    sta  $060D                      ; FFB2
    rts                             ; FFB5

; EncOverridePairs pair index by EncRepickIndex[first enemy & 0F] (0-4): entries 0-4 for areas with level range 29, 5-9 for the EncOverrideScreens (the adc runs with carry set, adding 1)
EncPairByRepick:
    .byte $00,$01,$02,$03,$04,$07,$00,$05,$02,$04                   ; FFB6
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
    .word NMI_b04, BootStub, IRQ_b04                                ; FFFA

; one byte used by two pointers: they must keep sharing it
.assert <(FontChr+752) = 0, error, "04:89EF computes the low byte: the table must start on a page"
.assert <(EncPageByMap) = <(EncReplace_AE00), error, "04:FAEB is shared by two pointers"
.assert <(EncPageByMap) = <(EncReplace_B600), error, "04:FAEB is shared by two pointers"
