; Bank 0E  (file offset $070010)
; first written by tools/make_src.py (code/data split by tools/trace_code.py, data layouts by tools/src_data.py);
; edited by hand since. Address comments are where a line was in the original ROM
.include "ram.inc"
.export Bank0EEntry0, ShopEntry, TitleEntry
.import Bank05Tables, D8004_B01, FontChr, GfxRecordTable, MenuGroups
.segment "BANK0E"

Bank0EEntry0:
    jmp  EquipPrice_Tail                      ; 8000

    jmp  MenuDrawGil_Tail                      ; 8003

ShopEntry:
    jmp  ShopDispatch               ; 8006

TitleEntry:
    jmp  TitleScreen                ; 8009

; dead code: nothing calls or jumps here: three more entry jumps no bank uses, then a copy of bank 04's Rand
; dead code: nothing jumps or calls here (same bytes as 0E:97F2)
Dead_800C:
    jmp  ItemSellPrice_Tail                      ; 800C

    jmp  MenuDrawGil_Tail2                      ; 800F

    jmp  DrawWeaponPower_Tail                      ; 8012

RandCopy:
    txa                             ; 8015
    pha                             ; 8016
    lda  zp_math_a_lo               ; 8017
    pha                             ; 8019
    lda  zp_math_a_hi               ; 801A
    pha                             ; 801C
    lda  zp_rng_lo                  ; 801D
    sta  zp_math_a_lo               ; 801F
    lda  zp_rng_hi                  ; 8021
    sta  zp_math_a_hi               ; 8023
    lda  #$83                       ; 8025
    sta  zp_math_b_lo               ; 8027
    lda  #$03                       ; 8029
    sta  zp_math_b_hi               ; 802B
    jsr  Mul16SignedCopy                      ; 802D
    lda  #$7F                       ; 8030
    and  zp_math_a_hi               ; 8032
    sta  zp_math_a_hi               ; 8034
    sta  zp_rng_hi                  ; 8036
    lda  zp_math_a_lo               ; 8038
    sta  zp_rng_lo                  ; 803A
    pla                             ; 803C
    sta  zp_math_b_hi               ; 803D
    pla                             ; 803F
    sta  zp_math_b_lo               ; 8040
    jsr  Mul16SignedCopy                      ; 8042
    asl  zp_math_a_hi               ; 8045
    rol  zp_prod_2                  ; 8047
    rol  zp_prod_3                  ; 8049
    lda  zp_prod_2                  ; 804B
    sta  zp_math_a_lo               ; 804D
    lda  zp_prod_3                  ; 804F
    sta  zp_math_a_hi               ; 8051
    pla                             ; 8053
    tax                             ; 8054
    rts                             ; 8055

Bank0E_Sub:
    lda  #$00                       ; 8056
    ldx  #$04                       ; 8058
@loop:
    sta  zp_rng_hi,x                ; 805A
    dex                             ; 805C
    bne  @loop                      ; 805D
    rts                             ; 805F

; dead code: nothing calls or jumps here (a copy of bank 04's Mul16Signed)
Mul16SignedCopy:
    jsr  Bank0E_Sub                      ; 8060
    jsr  Bank0E_Sub3                      ; 8063
    pha                             ; 8066
    ldx  #$10                       ; 8067
    clc                             ; 8069
Bank0E_Loop:
    ror  zp_math_a_hi               ; 806A
    ror  zp_math_a_lo               ; 806C
    bcc  Bank0E_Skip                      ; 806E
    clc                             ; 8070
    lda  zp_prod_2                  ; 8071
    adc  zp_math_b_lo               ; 8073
    sta  zp_prod_2                  ; 8075
    lda  zp_prod_3                  ; 8077
    adc  zp_math_b_hi               ; 8079
    sta  zp_prod_3                  ; 807B
Bank0E_Skip:
    ror  zp_prod_3                  ; 807D
    ror  zp_prod_2                  ; 807F
    ror  zp_prod_1                  ; 8081
    ror  zp_prod_0                  ; 8083
    dex                             ; 8085
    bne  Bank0E_Loop                      ; 8086
    lda  zp_prod_0                  ; 8088
    sta  zp_math_a_lo               ; 808A
    lda  zp_prod_1                  ; 808C
    sta  zp_math_a_hi               ; 808E
    pla                             ; 8090
    beq  Bank0E_Done                      ; 8091
    jmp  Bank0E_Sub4                      ; 8093

Bank0E_Done:
    rts                             ; 8096

Bank0E_Sub3:
    lda  #$00                       ; 8097
    sta  zp_prod_0                  ; 8099
    lda  zp_math_a_hi               ; 809B
    bpl  Bank0E_Skip2                      ; 809D
    jsr  Bank0E_Sub4                      ; 809F
    lda  #$FF                       ; 80A2
    sta  zp_prod_0                  ; 80A4
Bank0E_Skip2:
    lda  zp_math_b_hi               ; 80A6
    bpl  Bank0E_Skip3                      ; 80A8
    jsr  Bank0E_Sub5                      ; 80AA
    lda  #$FF                       ; 80AD
    sec                             ; 80AF
    sbc  zp_prod_0                  ; 80B0
    sta  zp_prod_0                  ; 80B2
Bank0E_Skip3:
    lda  zp_prod_0                  ; 80B4
    rts                             ; 80B6

Bank0E_Sub4:
    sec                             ; 80B7
    lda  #$00                       ; 80B8
    sbc  zp_math_a_lo               ; 80BA
    sta  zp_math_a_lo               ; 80BC
    lda  #$00                       ; 80BE
    sbc  zp_math_a_hi               ; 80C0
    sta  zp_math_a_hi               ; 80C2
    rts                             ; 80C4

Bank0E_Sub5:
    sec                             ; 80C5
    lda  #$00                       ; 80C6
    sbc  zp_math_b_lo               ; 80C8
    sta  zp_math_b_lo               ; 80CA
    lda  #$00                       ; 80CC
    sbc  zp_math_b_hi               ; 80CE
    sta  zp_math_b_hi               ; 80D0
    rts                             ; 80D2

LoadFontTiles:
    jsr  WaitNMI                    ; 80D3
    lda  #<(FontChr+752)              ; 80D6
    sta  $02                        ; 80D8
    lda  #>(FontChr+752)              ; 80DA
    sta  $03                        ; 80DC
    lda  #$0F                       ; 80DE
    sta  $0141                      ; 80E0
    lda  zp_cur_bank                ; 80E3
    sta  $0149                      ; 80E5
    ldy  #$00                       ; 80E8
    ldx  #$01                       ; 80EA
    lda  #$50                       ; 80EC
    sta  vram_queue,x               ; 80EE
    lda  #$0F                       ; 80F1
    inx                             ; 80F3
    sta  vram_queue,x               ; 80F4
    lda  #$60                       ; 80F7
    inx                             ; 80F9
    sta  vram_queue,x               ; 80FA
    jsr  CopyFontTiles                    ; 80FD
    lda  #$01                       ; 8100
    sta  vram_queue                 ; 8102
    lda  #$FF                       ; 8105
    sta  zp_vram_queue_on           ; 8107
    jsr  WaitNMI                    ; 8109
    lda  #<(FontChr+832)              ; 810C
    sta  $02                        ; 810E
    lda  #>(FontChr+832)              ; 8110
    sta  $03                        ; 8112
    ldy  #$00                       ; 8114
    ldx  #$01                       ; 8116
    lda  #$50                       ; 8118
    sta  vram_queue,x               ; 811A
    lda  #$0F                       ; 811D
    inx                             ; 811F
    sta  vram_queue,x               ; 8120
    lda  #$B0                       ; 8123
    inx                             ; 8125
    sta  vram_queue,x               ; 8126
    jsr  CopyFontTiles                    ; 8129
    lda  #$01                       ; 812C
    sta  vram_queue                 ; 812E
    lda  #$FF                       ; 8131
    sta  zp_vram_queue_on           ; 8133
    jsr  WaitNMI                    ; 8135
    rts                             ; 8138

CopyFontTiles:
    lda  #$05                       ; 8139
    sta  $6A                        ; 813B
@loop:
    tya                             ; 813D
    pha                             ; 813E
    lda  #$08                       ; 813F
    sta  $69                        ; 8141
@loop2:
    jsr  FarRead_Text               ; 8143
    sta  $8D                        ; 8146
    lda  $0618                      ; 8148
    jsr  FontPlane                    ; 814B
    inx                             ; 814E
    sta  vram_queue,x               ; 814F
    iny                             ; 8152
    dec  $69                        ; 8153
    bne  @loop2                     ; 8155
    pla                             ; 8157
    tay                             ; 8158
    lda  #$08                       ; 8159
    sta  $69                        ; 815B
@loop3:
    jsr  FarRead_Text               ; 815D
    sta  $8D                        ; 8160
    lda  $0619                      ; 8162
    jsr  FontPlane                    ; 8165
    inx                             ; 8168
    sta  vram_queue,x               ; 8169
    iny                             ; 816C
    dec  $69                        ; 816D
    bne  @loop3                     ; 816F
    tya                             ; 8171
    clc                             ; 8172
    adc  #$08                       ; 8173
    tay                             ; 8175
    dec  $6A                        ; 8176
    bne  @loop                      ; 8178
    rts                             ; 817A

FontPlane:
    beq  @skip                      ; 817B
    cmp  #$01                       ; 817D
    beq  @skip2                     ; 817F
    cmp  #$02                       ; 8181
    beq  @skip3                     ; 8183
    cmp  #$03                       ; 8185
    beq  @skip4                     ; 8187
@skip:
    lda  #$00                       ; 8189
    rts                             ; 818B

@skip2:
    lda  $8D                        ; 818C
    rts                             ; 818E

@skip3:
    lda  $8D                        ; 818F
    eor  #$FF                       ; 8191
    rts                             ; 8193

@skip4:
    lda  #$FF                       ; 8194
    rts                             ; 8196

; dead code: nothing jumps or calls here
Dead_8197:
    jsr  NumberDigits                    ; 8197
    lda  $09                        ; 819A
    pha                             ; 819C
    lda  $0A                        ; 819D
    pha                             ; 819F
    ldx  #$01                       ; 81A0
    lda  $0600                      ; 81A2
    pha                             ; 81A5
@loop:
    txa                             ; 81A6
    pha                             ; 81A7
    lda  $0600,x                    ; 81A8
    sta  $0D                        ; 81AB
    jsr  UploadDigitTiles                    ; 81AD
    pla                             ; 81B0
    tax                             ; 81B1
    inx                             ; 81B2
    dec  $0600                      ; 81B3
    bne  @loop                      ; 81B6
    pla                             ; 81B8
    sta  $0600                      ; 81B9
    jsr  WaitNMI                    ; 81BC
    pla                             ; 81BF
    sta  $0C                        ; 81C0
    pla                             ; 81C2
    lsr  $0C                        ; 81C3
    ror  a                          ; 81C5
    lsr  $0C                        ; 81C6
    ror  a                          ; 81C8
    lsr  $0C                        ; 81C9
    ror  a                          ; 81CB
    lsr  $0C                        ; 81CC
    ror  a                          ; 81CE
    sta  $0C                        ; 81CF
    jsr  QueueBigNumberRow                    ; 81D1
    rts                             ; 81D4

QueueNumber:
    jsr  NumberDigits                    ; 81D5
    ldx  #$00                       ; 81D8
    lda  #$01                       ; 81DA
    sta  vram_queue,x               ; 81DC
    inx                             ; 81DF
    lda  zp_num_width               ; 81E0
    sta  vram_queue,x               ; 81E2
    inx                             ; 81E5
    lda  $0F                        ; 81E6
    sta  vram_queue,x               ; 81E8
    inx                             ; 81EB
    lda  $0E                        ; 81EC
    sta  vram_queue,x               ; 81EE
    inx                             ; 81F1
    lda  $0617                      ; 81F2
    cmp  #$00                       ; 81F5
    beq  @skip2                     ; 81F7
    cmp  #$01                       ; 81F9
    beq  @skip                      ; 81FB
    lda  zp_num_width               ; 81FD
    sec                             ; 81FF
    sbc  $0600                      ; 8200
    bcc  @skip2                     ; 8203
    lsr  a                          ; 8205
    beq  @skip2                     ; 8206
    tay                             ; 8208
    lda  zp_fill_tile               ; 8209
@loop:
    sta  vram_queue,x               ; 820B
    inx                             ; 820E
    dey                             ; 820F
    bne  @loop                      ; 8210
    beq  @skip2                     ; 8212
@skip:
    lda  zp_num_width               ; 8214
    sec                             ; 8216
    sbc  $0600                      ; 8217
    bcc  @skip2                     ; 821A
    beq  @skip2                     ; 821C
    tay                             ; 821E
    lda  zp_fill_tile               ; 821F
@loop2:
    sta  vram_queue,x               ; 8221
    inx                             ; 8224
    dey                             ; 8225
    bne  @loop2                     ; 8226
@skip2:
    ldy  #$00                       ; 8228
@loop3:
    lda  $0601,y                    ; 822A
    clc                             ; 822D
    adc  #$F6                       ; 822E
    sta  vram_queue,x               ; 8230
    inx                             ; 8233
    iny                             ; 8234
    cpy  $0600                      ; 8235
    bne  @loop3                     ; 8238
    lda  $0617                      ; 823A
    cmp  #$01                       ; 823D
    beq  @skip5                     ; 823F
    cmp  #$00                       ; 8241
    beq  @skip4                     ; 8243
    lda  zp_num_width               ; 8245
    sec                             ; 8247
    sbc  $0600                      ; 8248
    bcc  @skip5                     ; 824B
    lsr  a                          ; 824D
    bne  @skip3                     ; 824E
    bcc  @skip5                     ; 8250
    lda  #$01                       ; 8252
@skip3:
    tay                             ; 8254
    lda  zp_fill_tile               ; 8255
@loop4:
    sta  vram_queue,x               ; 8257
    inx                             ; 825A
    dey                             ; 825B
    bne  @loop4                     ; 825C
    beq  @skip5                     ; 825E
@skip4:
    lda  zp_num_width               ; 8260
    sec                             ; 8262
    sbc  $0600                      ; 8263
    bcc  @skip5                     ; 8266
    beq  @skip5                     ; 8268
    tay                             ; 826A
    lda  zp_fill_tile               ; 826B
@loop5:
    sta  vram_queue,x               ; 826D
    inx                             ; 8270
    dey                             ; 8271
    bne  @loop5                     ; 8272
@skip5:
    lda  #$FF                       ; 8274
    sta  zp_vram_queue_on           ; 8276
    jsr  WaitNMI                    ; 8278
    rts                             ; 827B

QueueNumberTile:
    jsr  NumberDigits                    ; 827C
    ldx  #$00                       ; 827F
    lda  #$01                       ; 8281
    sta  vram_queue,x               ; 8283
    inx                             ; 8286
    lda  zp_num_width               ; 8287
    clc                             ; 8289
    adc  #$01                       ; 828A
    sta  vram_queue,x               ; 828C
    inx                             ; 828F
    lda  $0F                        ; 8290
    sta  vram_queue,x               ; 8292
    inx                             ; 8295
    lda  $0E                        ; 8296
    sta  vram_queue,x               ; 8298
    inx                             ; 829B
    lda  $0611                      ; 829C
    sta  vram_queue,x               ; 829F
    inx                             ; 82A2
    lda  $0617                      ; 82A3
    cmp  #$00                       ; 82A6
    beq  @skip2                     ; 82A8
    cmp  #$01                       ; 82AA
    beq  @skip                      ; 82AC
    lda  zp_num_width               ; 82AE
    sec                             ; 82B0
    sbc  $0600                      ; 82B1
    bcc  @skip2                     ; 82B4
    lsr  a                          ; 82B6
    beq  @skip2                     ; 82B7
    tay                             ; 82B9
    lda  zp_fill_tile               ; 82BA
@loop:
    sta  vram_queue,x               ; 82BC
    inx                             ; 82BF
    dey                             ; 82C0
    bne  @loop                      ; 82C1
    beq  @skip2                     ; 82C3
@skip:
    lda  zp_num_width               ; 82C5
    sec                             ; 82C7
    sbc  $0600                      ; 82C8
    bcc  @skip2                     ; 82CB
    beq  @skip2                     ; 82CD
    tay                             ; 82CF
    lda  zp_fill_tile               ; 82D0
@loop2:
    sta  vram_queue,x               ; 82D2
    inx                             ; 82D5
    dey                             ; 82D6
    bne  @loop2                     ; 82D7
@skip2:
    ldy  #$00                       ; 82D9
@loop3:
    lda  $0601,y                    ; 82DB
    clc                             ; 82DE
    adc  #$F6                       ; 82DF
    sta  vram_queue,x               ; 82E1
    inx                             ; 82E4
    iny                             ; 82E5
    cpy  $0600                      ; 82E6
    bne  @loop3                     ; 82E9
    lda  $0617                      ; 82EB
    cmp  #$01                       ; 82EE
    beq  @skip5                     ; 82F0
    cmp  #$00                       ; 82F2
    beq  @skip4                     ; 82F4
    lda  zp_num_width               ; 82F6
    sec                             ; 82F8
    sbc  $0600                      ; 82F9
    bcc  @skip5                     ; 82FC
    lsr  a                          ; 82FE
    bne  @skip3                     ; 82FF
    bcc  @skip5                     ; 8301
    lda  #$01                       ; 8303
@skip3:
    tay                             ; 8305
    lda  zp_fill_tile               ; 8306
@loop4:
    sta  vram_queue,x               ; 8308
    inx                             ; 830B
    dey                             ; 830C
    bne  @loop4                     ; 830D
    beq  @skip5                     ; 830F
@skip4:
    lda  zp_num_width               ; 8311
    sec                             ; 8313
    sbc  $0600                      ; 8314
    bcc  @skip5                     ; 8317
    beq  @skip5                     ; 8319
    tay                             ; 831B
    lda  zp_fill_tile               ; 831C
@loop5:
    sta  vram_queue,x               ; 831E
    inx                             ; 8321
    dey                             ; 8322
    bne  @loop5                     ; 8323
@skip5:
    lda  #$FF                       ; 8325
    sta  zp_vram_queue_on           ; 8327
    jsr  WaitNMI                    ; 8329
    rts                             ; 832C

Div32_16:
    tya                             ; 832D
    pha                             ; 832E
    lda  #$00                       ; 832F
    sta  $0406                      ; 8331
    sta  $0407                      ; 8334
    sta  $0408                      ; 8337
    sta  $0409                      ; 833A
    sta  $040A                      ; 833D
    sta  $040B                      ; 8340
    sta  $040C                      ; 8343
    lda  stub_0400                  ; 8346
    ora  $0401                      ; 8349
    ora  $0402                      ; 834C
    ora  $0403                      ; 834F
    bne  @skip                      ; 8352
    pla                             ; 8354
    tay                             ; 8355
    rts                             ; 8356

@skip:
    lda  $0404                      ; 8357
    ora  $0405                      ; 835A
    bne  @skip2                     ; 835D
    pla                             ; 835F
    tay                             ; 8360
    rts                             ; 8361

@skip2:
    ldy  #$20                       ; 8362
@loop:
    asl  stub_0400                  ; 8364
    rol  $0401                      ; 8367
    rol  $0402                      ; 836A
    rol  $0403                      ; 836D
    rol  $040A                      ; 8370
    rol  $040B                      ; 8373
    rol  $040C                      ; 8376
    lda  $040A                      ; 8379
    sec                             ; 837C
    sbc  $0404                      ; 837D
    lda  $040B                      ; 8380
    sbc  $0405                      ; 8383
    lda  $040C                      ; 8386
    sbc  #$00                       ; 8389
    bcc  @skip3                     ; 838B
    lda  $040A                      ; 838D
    sec                             ; 8390
    sbc  $0404                      ; 8391
    sta  $040A                      ; 8394
    lda  $040B                      ; 8397
    sbc  $0405                      ; 839A
    sta  $040B                      ; 839D
    lda  $040C                      ; 83A0
    sbc  #$00                       ; 83A3
    sta  $040C                      ; 83A5
@skip3:
    rol  $0406                      ; 83A8
    rol  $0407                      ; 83AB
    rol  $0408                      ; 83AE
    rol  $0409                      ; 83B1
    dey                             ; 83B4
    bne  @loop                      ; 83B5
    lda  $0406                      ; 83B7
    sta  stub_0400                  ; 83BA
    lda  $0407                      ; 83BD
    sta  $0401                      ; 83C0
    lda  $0408                      ; 83C3
    sta  $0402                      ; 83C6
    lda  $0409                      ; 83C9
    sta  $0403                      ; 83CC
    pla                             ; 83CF
    tay                             ; 83D0
    rts                             ; 83D1

Mul16:
    tya                             ; 83D2
    pha                             ; 83D3
    lda  #$00                       ; 83D4
    sta  $0404                      ; 83D6
    sta  $0405                      ; 83D9
    sta  $0406                      ; 83DC
    sta  $0407                      ; 83DF
    sta  $0408                      ; 83E2
    sta  $0409                      ; 83E5
    lda  $0402                      ; 83E8
    ora  $0403                      ; 83EB
    bne  @skip                      ; 83EE
    lda  #$00                       ; 83F0
    sta  stub_0400                  ; 83F2
    sta  $0401                      ; 83F5
    pla                             ; 83F8
    tay                             ; 83F9
    rts                             ; 83FA

@skip:
    lda  stub_0400                  ; 83FB
    ora  $0401                      ; 83FE
    bne  @skip2                     ; 8401
    lda  #$00                       ; 8403
    sta  $0402                      ; 8405
    sta  $0403                      ; 8408
    pla                             ; 840B
    tay                             ; 840C
    rts                             ; 840D

@skip2:
    ldy  #$10                       ; 840E
@loop:
    lsr  $0403                      ; 8410
    ror  $0402                      ; 8413
    bcc  @skip3                     ; 8416
    lda  $0404                      ; 8418
    clc                             ; 841B
    adc  stub_0400                  ; 841C
    sta  $0404                      ; 841F
    lda  $0405                      ; 8422
    adc  $0401                      ; 8425
    sta  $0405                      ; 8428
    lda  $0406                      ; 842B
    adc  $0408                      ; 842E
    sta  $0406                      ; 8431
    lda  $0407                      ; 8434
    adc  $0409                      ; 8437
    sta  $0407                      ; 843A
@skip3:
    asl  stub_0400                  ; 843D
    rol  $0401                      ; 8440
    rol  $0408                      ; 8443
    rol  $0409                      ; 8446
    dey                             ; 8449
    bne  @loop                      ; 844A
    lda  $0404                      ; 844C
    sta  stub_0400                  ; 844F
    lda  $0405                      ; 8452
    sta  $0401                      ; 8455
    lda  $0406                      ; 8458
    sta  $0402                      ; 845B
    lda  $0407                      ; 845E
    sta  $0403                      ; 8461
    pla                             ; 8464
    tay                             ; 8465
    rts                             ; 8466

Div32_24:
    tya                             ; 8467
    pha                             ; 8468
    lda  #$00                       ; 8469
    sta  $0407                      ; 846B
    sta  $0408                      ; 846E
    sta  $0409                      ; 8471
    sta  $040A                      ; 8474
    sta  $040B                      ; 8477
    sta  $040C                      ; 847A
    sta  $040D                      ; 847D
    sta  $040E                      ; 8480
    lda  stub_0400                  ; 8483
    ora  $0401                      ; 8486
    ora  $0402                      ; 8489
    ora  $0403                      ; 848C
    bne  @skip                      ; 848F
    pla                             ; 8491
    tay                             ; 8492
    rts                             ; 8493

@skip:
    lda  $0404                      ; 8494
    ora  $0405                      ; 8497
    ora  $0406                      ; 849A
    bne  @skip2                     ; 849D
    pla                             ; 849F
    tay                             ; 84A0
    rts                             ; 84A1

@skip2:
    ldy  #$20                       ; 84A2
@loop:
    asl  stub_0400                  ; 84A4
    rol  $0401                      ; 84A7
    rol  $0402                      ; 84AA
    rol  $0403                      ; 84AD
    rol  $040A                      ; 84B0
    rol  $040B                      ; 84B3
    rol  $040C                      ; 84B6
    rol  $040D                      ; 84B9
    lda  $040A                      ; 84BC
    sec                             ; 84BF
    sbc  $0404                      ; 84C0
    lda  $040B                      ; 84C3
    sbc  $0405                      ; 84C6
    lda  $040C                      ; 84C9
    sbc  $0406                      ; 84CC
    lda  $040D                      ; 84CF
    sbc  #$00                       ; 84D2
    bcc  @skip3                     ; 84D4
    lda  $040A                      ; 84D6
    sec                             ; 84D9
    sbc  $0404                      ; 84DA
    sta  $040A                      ; 84DD
    lda  $040B                      ; 84E0
    sbc  $0405                      ; 84E3
    sta  $040B                      ; 84E6
    lda  $040C                      ; 84E9
    sbc  $0406                      ; 84EC
    sta  $040C                      ; 84EF
    lda  $040D                      ; 84F2
    sbc  #$00                       ; 84F5
    sta  $040D                      ; 84F7
@skip3:
    rol  $0407                      ; 84FA
    rol  $0408                      ; 84FD
    rol  $0409                      ; 8500
    rol  $040E                      ; 8503
    dey                             ; 8506
    bne  @loop                      ; 8507
    lda  $0407                      ; 8509
    sta  stub_0400                  ; 850C
    lda  $0408                      ; 850F
    sta  $0401                      ; 8512
    lda  $0409                      ; 8515
    sta  $0402                      ; 8518
    lda  $040E                      ; 851B
    sta  $0403                      ; 851E
    pla                             ; 8521
    tay                             ; 8522
    rts                             ; 8523

Mul24_8:
    tya                             ; 8524
    pha                             ; 8525
    lda  #$00                       ; 8526
    sta  $0404                      ; 8528
    sta  $0405                      ; 852B
    sta  $0406                      ; 852E
    sta  $0407                      ; 8531
    sta  $0408                      ; 8534
    lda  $0403                      ; 8537
    bne  @skip                      ; 853A
    lda  #$00                       ; 853C
    sta  stub_0400                  ; 853E
    sta  $0401                      ; 8541
    sta  $0402                      ; 8544
    pla                             ; 8547
    tay                             ; 8548
    rts                             ; 8549

@skip:
    lda  stub_0400                  ; 854A
    ora  $0401                      ; 854D
    ora  $0402                      ; 8550
    bne  @skip2                     ; 8553
    lda  #$00                       ; 8555
    sta  $0403                      ; 8557
    pla                             ; 855A
    tay                             ; 855B
    rts                             ; 855C

@skip2:
    ldy  #$08                       ; 855D
@loop:
    lsr  $0403                      ; 855F
    bcc  @skip3                     ; 8562
    lda  $0404                      ; 8564
    clc                             ; 8567
    adc  stub_0400                  ; 8568
    sta  $0404                      ; 856B
    lda  $0405                      ; 856E
    adc  $0401                      ; 8571
    sta  $0405                      ; 8574
    lda  $0406                      ; 8577
    adc  $0402                      ; 857A
    sta  $0406                      ; 857D
    lda  $0407                      ; 8580
    adc  $0408                      ; 8583
    sta  $0407                      ; 8586
@skip3:
    asl  stub_0400                  ; 8589
    rol  $0401                      ; 858C
    rol  $0402                      ; 858F
    rol  $0408                      ; 8592
    dey                             ; 8595
    bne  @loop                      ; 8596
    lda  $0404                      ; 8598
    sta  stub_0400                  ; 859B
    lda  $0405                      ; 859E
    sta  $0401                      ; 85A1
    lda  $0406                      ; 85A4
    sta  $0402                      ; 85A7
    lda  $0407                      ; 85AA
    sta  $0403                      ; 85AD
    pla                             ; 85B0
    tay                             ; 85B1
    rts                             ; 85B2

BinToDec24:
    ldx  #$00                       ; 85B3
    stx  stub_0400                  ; 85B5
    stx  $0401                      ; 85B8
    stx  $0402                      ; 85BB
    stx  $0403                      ; 85BE
    stx  $0404                      ; 85C1
    stx  $0405                      ; 85C4
    stx  $0406                      ; 85C7
    stx  $0407                      ; 85CA
@loop:
    lda  zp_num_lo                  ; 85CD
    sec                             ; 85CF
    sbc  #$80                       ; 85D0
    sta  zp_num_lo                  ; 85D2
    lda  zp_num_mid                 ; 85D4
    sbc  #$96                       ; 85D6
    sta  zp_num_mid                 ; 85D8
    lda  zp_num_hi                  ; 85DA
    sbc  #$98                       ; 85DC
    sta  zp_num_hi                  ; 85DE
    bcc  @skip                      ; 85E0
    inc  stub_0400                  ; 85E2
    jmp  @loop                      ; 85E5

@skip:
    lda  zp_num_lo                  ; 85E8
    clc                             ; 85EA
    adc  #$80                       ; 85EB
    sta  zp_num_lo                  ; 85ED
    lda  zp_num_mid                 ; 85EF
    adc  #$96                       ; 85F1
    sta  zp_num_mid                 ; 85F3
    lda  zp_num_hi                  ; 85F5
    adc  #$98                       ; 85F7
    sta  zp_num_hi                  ; 85F9
@loop2:
    lda  zp_num_lo                  ; 85FB
    sec                             ; 85FD
    sbc  #$40                       ; 85FE
    sta  zp_num_lo                  ; 8600
    lda  zp_num_mid                 ; 8602
    sbc  #$42                       ; 8604
    sta  zp_num_mid                 ; 8606
    lda  zp_num_hi                  ; 8608
    sbc  #$0F                       ; 860A
    sta  zp_num_hi                  ; 860C
    bcc  @skip2                     ; 860E
    inc  $0401                      ; 8610
    jmp  @loop2                     ; 8613

@skip2:
    lda  zp_num_lo                  ; 8616
    clc                             ; 8618
    adc  #$40                       ; 8619
    sta  zp_num_lo                  ; 861B
    lda  zp_num_mid                 ; 861D
    adc  #$42                       ; 861F
    sta  zp_num_mid                 ; 8621
    lda  zp_num_hi                  ; 8623
    adc  #$0F                       ; 8625
    sta  zp_num_hi                  ; 8627
@loop3:
    lda  zp_num_lo                  ; 8629
    sec                             ; 862B
    sbc  #$A0                       ; 862C
    sta  zp_num_lo                  ; 862E
    lda  zp_num_mid                 ; 8630
    sbc  #$86                       ; 8632
    sta  zp_num_mid                 ; 8634
    lda  zp_num_hi                  ; 8636
    sbc  #$01                       ; 8638
    sta  zp_num_hi                  ; 863A
    bcc  @skip3                     ; 863C
    inc  $0402                      ; 863E
    jmp  @loop3                     ; 8641

@skip3:
    lda  zp_num_lo                  ; 8644
    clc                             ; 8646
    adc  #$A0                       ; 8647
    sta  zp_num_lo                  ; 8649
    lda  zp_num_mid                 ; 864B
    adc  #$86                       ; 864D
    sta  zp_num_mid                 ; 864F
    lda  zp_num_hi                  ; 8651
    adc  #$01                       ; 8653
    sta  zp_num_hi                  ; 8655
@loop4:
    lda  zp_num_lo                  ; 8657
    sec                             ; 8659
    sbc  #$10                       ; 865A
    sta  zp_num_lo                  ; 865C
    lda  zp_num_mid                 ; 865E
    sbc  #$27                       ; 8660
    sta  zp_num_mid                 ; 8662
    lda  zp_num_hi                  ; 8664
    sbc  #$00                       ; 8666
    sta  zp_num_hi                  ; 8668
    bcc  @skip4                     ; 866A
    inc  $0403                      ; 866C
    jmp  @loop4                     ; 866F

@skip4:
    lda  zp_num_lo                  ; 8672
    clc                             ; 8674
    adc  #$10                       ; 8675
    sta  zp_num_lo                  ; 8677
    lda  zp_num_mid                 ; 8679
    adc  #$27                       ; 867B
    sta  zp_num_mid                 ; 867D
@loop5:
    lda  zp_num_lo                  ; 867F
    sec                             ; 8681
    sbc  #$E8                       ; 8682
    sta  zp_num_lo                  ; 8684
    lda  zp_num_mid                 ; 8686
    sbc  #$03                       ; 8688
    sta  zp_num_mid                 ; 868A
    bcc  @skip5                     ; 868C
    inc  $0404                      ; 868E
    jmp  @loop5                     ; 8691

@skip5:
    lda  zp_num_lo                  ; 8694
    clc                             ; 8696
    adc  #$E8                       ; 8697
    sta  zp_num_lo                  ; 8699
    lda  zp_num_mid                 ; 869B
    adc  #$03                       ; 869D
    sta  zp_num_mid                 ; 869F
@loop6:
    lda  zp_num_lo                  ; 86A1
    sec                             ; 86A3
    sbc  #$64                       ; 86A4
    sta  zp_num_lo                  ; 86A6
    lda  zp_num_mid                 ; 86A8
    sbc  #$00                       ; 86AA
    sta  zp_num_mid                 ; 86AC
    bcc  @skip6                     ; 86AE
    inc  $0405                      ; 86B0
    jmp  @loop6                     ; 86B3

@skip6:
    lda  zp_num_lo                  ; 86B6
    clc                             ; 86B8
    adc  #$64                       ; 86B9
    sta  zp_num_lo                  ; 86BB
@loop7:
    lda  zp_num_lo                  ; 86BD
    sec                             ; 86BF
    sbc  #$0A                       ; 86C0
    sta  zp_num_lo                  ; 86C2
    bcc  @skip7                     ; 86C4
    inc  $0406                      ; 86C6
    jmp  @loop7                     ; 86C9

@skip7:
    lda  zp_num_lo                  ; 86CC
    clc                             ; 86CE
    adc  #$0A                       ; 86CF
    sta  zp_num_lo                  ; 86D1
    lda  zp_num_lo                  ; 86D3
    sta  $0407                      ; 86D5
    rts                             ; 86D8

NumberDigits:
    jsr  BinToDec24                    ; 86D9
    lda  #$FF                       ; 86DC
    sta  $040F                      ; 86DE
    ldx  #$01                       ; 86E1
    lda  stub_0400                  ; 86E3
    bne  @skip                      ; 86E6
    lda  $040F                      ; 86E8
    bne  @skip2                     ; 86EB
@skip:
    lda  stub_0400                  ; 86ED
    sta  $0600,x                    ; 86F0
    inx                             ; 86F3
    lda  #$00                       ; 86F4
    sta  $040F                      ; 86F6
@skip2:
    lda  $0401                      ; 86F9
    bne  @skip3                     ; 86FC
    lda  $040F                      ; 86FE
    bne  @skip4                     ; 8701
@skip3:
    lda  $0401                      ; 8703
    sta  $0600,x                    ; 8706
    inx                             ; 8709
    lda  #$00                       ; 870A
    sta  $040F                      ; 870C
@skip4:
    lda  $0402                      ; 870F
    bne  @skip5                     ; 8712
    lda  $040F                      ; 8714
    bne  @skip6                     ; 8717
@skip5:
    lda  $0402                      ; 8719
    sta  $0600,x                    ; 871C
    inx                             ; 871F
    lda  #$00                       ; 8720
    sta  $040F                      ; 8722
@skip6:
    lda  $0403                      ; 8725
    bne  @skip7                     ; 8728
    lda  $040F                      ; 872A
    bne  @skip8                     ; 872D
@skip7:
    lda  $0403                      ; 872F
    sta  $0600,x                    ; 8732
    inx                             ; 8735
    lda  #$00                       ; 8736
    sta  $040F                      ; 8738
@skip8:
    lda  $0404                      ; 873B
    bne  @skip9                     ; 873E
    lda  $040F                      ; 8740
    bne  @skip10                    ; 8743
@skip9:
    lda  $0404                      ; 8745
    sta  $0600,x                    ; 8748
    inx                             ; 874B
    lda  #$00                       ; 874C
    sta  $040F                      ; 874E
@skip10:
    lda  $0405                      ; 8751
    bne  @skip11                    ; 8754
    lda  $040F                      ; 8756
    bne  @skip12                    ; 8759
@skip11:
    lda  $0405                      ; 875B
    sta  $0600,x                    ; 875E
    inx                             ; 8761
    lda  #$00                       ; 8762
    sta  $040F                      ; 8764
@skip12:
    lda  $0406                      ; 8767
    bne  @skip13                    ; 876A
    lda  $040F                      ; 876C
    bne  @skip14                    ; 876F
@skip13:
    lda  $0406                      ; 8771
    sta  $0600,x                    ; 8774
    inx                             ; 8777
    lda  #$00                       ; 8778
    sta  $040F                      ; 877A
@skip14:
    lda  $0407                      ; 877D
    sta  $0600,x                    ; 8780
    stx  $0600                      ; 8783
    rts                             ; 8786

QueueNumberTiles2:
    jsr  NumberDigits                    ; 8787
    ldx  #$00                       ; 878A
    lda  #$01                       ; 878C
    sta  vram_queue,x               ; 878E
    inx                             ; 8791
    lda  zp_num_width               ; 8792
    clc                             ; 8794
    adc  #$02                       ; 8795
    sta  vram_queue,x               ; 8797
    inx                             ; 879A
    lda  $0F                        ; 879B
    sta  vram_queue,x               ; 879D
    inx                             ; 87A0
    lda  $0E                        ; 87A1
    sta  vram_queue,x               ; 87A3
    inx                             ; 87A6
    lda  $0611                      ; 87A7
    sta  vram_queue,x               ; 87AA
    inx                             ; 87AD
    lda  $0612                      ; 87AE
    sta  vram_queue,x               ; 87B1
    inx                             ; 87B4
    lda  $0617                      ; 87B5
    cmp  #$00                       ; 87B8
    beq  @skip2                     ; 87BA
    cmp  #$01                       ; 87BC
    beq  @skip                      ; 87BE
    lda  zp_num_width               ; 87C0
    sec                             ; 87C2
    sbc  $0600                      ; 87C3
    bcc  @skip2                     ; 87C6
    lsr  a                          ; 87C8
    beq  @skip2                     ; 87C9
    tay                             ; 87CB
    lda  zp_fill_tile               ; 87CC
@loop:
    sta  vram_queue,x               ; 87CE
    inx                             ; 87D1
    dey                             ; 87D2
    bne  @loop                      ; 87D3
    beq  @skip2                     ; 87D5
@skip:
    lda  zp_num_width               ; 87D7
    sec                             ; 87D9
    sbc  $0600                      ; 87DA
    bcc  @skip2                     ; 87DD
    beq  @skip2                     ; 87DF
    tay                             ; 87E1
    lda  zp_fill_tile               ; 87E2
@loop2:
    sta  vram_queue,x               ; 87E4
    inx                             ; 87E7
    dey                             ; 87E8
    bne  @loop2                     ; 87E9
@skip2:
    ldy  #$00                       ; 87EB
@loop3:
    lda  $0601,y                    ; 87ED
    clc                             ; 87F0
    adc  #$F6                       ; 87F1
    sta  vram_queue,x               ; 87F3
    inx                             ; 87F6
    iny                             ; 87F7
    cpy  $0600                      ; 87F8
    bne  @loop3                     ; 87FB
    lda  $0617                      ; 87FD
    cmp  #$01                       ; 8800
    beq  @skip5                     ; 8802
    cmp  #$00                       ; 8804
    beq  @skip4                     ; 8806
    lda  zp_num_width               ; 8808
    sec                             ; 880A
    sbc  $0600                      ; 880B
    bcc  @skip5                     ; 880E
    lsr  a                          ; 8810
    bne  @skip3                     ; 8811
    bcc  @skip5                     ; 8813
    lda  #$01                       ; 8815
@skip3:
    tay                             ; 8817
    lda  zp_fill_tile               ; 8818
@loop4:
    sta  vram_queue,x               ; 881A
    inx                             ; 881D
    dey                             ; 881E
    bne  @loop4                     ; 881F
    beq  @skip5                     ; 8821
@skip4:
    lda  zp_num_width               ; 8823
    sec                             ; 8825
    sbc  $0600                      ; 8826
    bcc  @skip5                     ; 8829
    beq  @skip5                     ; 882B
    tay                             ; 882D
    lda  zp_fill_tile               ; 882E
@loop5:
    sta  vram_queue,x               ; 8830
    inx                             ; 8833
    dey                             ; 8834
    bne  @loop5                     ; 8835
@skip5:
    lda  #$FF                       ; 8837
    sta  zp_vram_queue_on           ; 8839
    jsr  WaitNMI                    ; 883B
    rts                             ; 883E

DrawNumber:
    jsr  NumberDigits                    ; 883F
    lda  $0F                        ; 8842
    sta  PPUADDR                    ; 8844
    lda  $0E                        ; 8847
    sta  PPUADDR                    ; 8849
    lda  $0617                      ; 884C
    cmp  #$00                       ; 884F
    beq  @skip2                     ; 8851
    cmp  #$01                       ; 8853
    beq  @skip                      ; 8855
    lda  zp_num_width               ; 8857
    sec                             ; 8859
    sbc  $0600                      ; 885A
    bcc  @skip2                     ; 885D
    lsr  a                          ; 885F
    beq  @skip2                     ; 8860
    tay                             ; 8862
    lda  zp_fill_tile               ; 8863
@loop:
    sta  PPUDATA                    ; 8865
    dey                             ; 8868
    bne  @loop                      ; 8869
    beq  @skip2                     ; 886B
@skip:
    lda  zp_num_width               ; 886D
    sec                             ; 886F
    sbc  $0600                      ; 8870
    bcc  @skip2                     ; 8873
    beq  @skip2                     ; 8875
    tay                             ; 8877
    lda  zp_fill_tile               ; 8878
@loop2:
    sta  PPUDATA                    ; 887A
    dey                             ; 887D
    bne  @loop2                     ; 887E
@skip2:
    ldy  #$00                       ; 8880
@loop3:
    lda  $0601,y                    ; 8882
    clc                             ; 8885
    adc  #$F6                       ; 8886
    sta  PPUDATA                    ; 8888
    iny                             ; 888B
    cpy  $0600                      ; 888C
    bne  @loop3                     ; 888F
    lda  $0617                      ; 8891
    cmp  #$01                       ; 8894
    beq  @done                      ; 8896
    cmp  #$00                       ; 8898
    beq  @skip4                     ; 889A
    lda  zp_num_width               ; 889C
    sec                             ; 889E
    sbc  $0600                      ; 889F
    bcc  @done                      ; 88A2
    lsr  a                          ; 88A4
    bne  @skip3                     ; 88A5
    bcc  @done                      ; 88A7
    lda  #$01                       ; 88A9
@skip3:
    tay                             ; 88AB
    lda  zp_fill_tile               ; 88AC
@loop4:
    sta  PPUDATA                    ; 88AE
    dey                             ; 88B1
    bne  @loop4                     ; 88B2
    beq  @done                      ; 88B4
@skip4:
    lda  zp_num_width               ; 88B6
    sec                             ; 88B8
    sbc  $0600                      ; 88B9
    bcc  @done                      ; 88BC
    beq  @done                      ; 88BE
    tay                             ; 88C0
    lda  zp_fill_tile               ; 88C1
@loop5:
    sta  PPUDATA                    ; 88C3
    dey                             ; 88C6
    bne  @loop5                     ; 88C7
@done:
    rts                             ; 88C9

DrawNumberTile:
    jsr  NumberDigits                    ; 88CA
    lda  $0F                        ; 88CD
    sta  PPUADDR                    ; 88CF
    lda  $0E                        ; 88D2
    sta  PPUADDR                    ; 88D4
    lda  $0611                      ; 88D7
    sta  PPUDATA                    ; 88DA
    lda  $0617                      ; 88DD
    cmp  #$00                       ; 88E0
    beq  @skip2                     ; 88E2
    cmp  #$01                       ; 88E4
    beq  @skip                      ; 88E6
    lda  zp_num_width               ; 88E8
    sec                             ; 88EA
    sbc  $0600                      ; 88EB
    bcc  @skip2                     ; 88EE
    lsr  a                          ; 88F0
    beq  @skip2                     ; 88F1
    tay                             ; 88F3
    lda  zp_fill_tile               ; 88F4
@loop:
    sta  PPUDATA                    ; 88F6
    dey                             ; 88F9
    bne  @loop                      ; 88FA
    beq  @skip2                     ; 88FC
@skip:
    lda  zp_num_width               ; 88FE
    sec                             ; 8900
    sbc  $0600                      ; 8901
    bcc  @skip2                     ; 8904
    beq  @skip2                     ; 8906
    tay                             ; 8908
    lda  zp_fill_tile               ; 8909
@loop2:
    sta  PPUDATA                    ; 890B
    dey                             ; 890E
    bne  @loop2                     ; 890F
@skip2:
    ldy  #$00                       ; 8911
@loop3:
    lda  $0601,y                    ; 8913
    clc                             ; 8916
    adc  #$F6                       ; 8917
    sta  PPUDATA                    ; 8919
    iny                             ; 891C
    cpy  $0600                      ; 891D
    bne  @loop3                     ; 8920
    lda  $0617                      ; 8922
    cmp  #$01                       ; 8925
    beq  @done                      ; 8927
    cmp  #$00                       ; 8929
    beq  @skip4                     ; 892B
    lda  zp_num_width               ; 892D
    sec                             ; 892F
    sbc  $0600                      ; 8930
    bcc  @done                      ; 8933
    lsr  a                          ; 8935
    bne  @skip3                     ; 8936
    bcc  @done                      ; 8938
    lda  #$01                       ; 893A
@skip3:
    tay                             ; 893C
    lda  zp_fill_tile               ; 893D
@loop4:
    sta  PPUDATA                    ; 893F
    dey                             ; 8942
    bne  @loop4                     ; 8943
    beq  @done                      ; 8945
@skip4:
    lda  zp_num_width               ; 8947
    sec                             ; 8949
    sbc  $0600                      ; 894A
    bcc  @done                      ; 894D
    beq  @done                      ; 894F
    tay                             ; 8951
    lda  zp_fill_tile               ; 8952
@loop5:
    sta  PPUDATA                    ; 8954
    dey                             ; 8957
    bne  @loop5                     ; 8958
@done:
    rts                             ; 895A

DrawNumberTiles2:
    jsr  NumberDigits                    ; 895B
    lda  $0F                        ; 895E
    sta  PPUADDR                    ; 8960
    lda  $0E                        ; 8963
    sta  PPUADDR                    ; 8965
    lda  $0611                      ; 8968
    sta  PPUDATA                    ; 896B
    lda  $0612                      ; 896E
    sta  PPUDATA                    ; 8971
    lda  $0617                      ; 8974
    cmp  #$00                       ; 8977
    beq  @skip2                     ; 8979
    cmp  #$01                       ; 897B
    beq  @skip                      ; 897D
    lda  zp_num_width               ; 897F
    sec                             ; 8981
    sbc  $0600                      ; 8982
    bcc  @skip2                     ; 8985
    lsr  a                          ; 8987
    beq  @skip2                     ; 8988
    tay                             ; 898A
    lda  zp_fill_tile               ; 898B
@loop:
    sta  PPUDATA                    ; 898D
    dey                             ; 8990
    bne  @loop                      ; 8991
    beq  @skip2                     ; 8993
@skip:
    lda  zp_num_width               ; 8995
    sec                             ; 8997
    sbc  $0600                      ; 8998
    bcc  @skip2                     ; 899B
    beq  @skip2                     ; 899D
    tay                             ; 899F
    lda  zp_fill_tile               ; 89A0
@loop2:
    sta  PPUDATA                    ; 89A2
    dey                             ; 89A5
    bne  @loop2                     ; 89A6
@skip2:
    ldy  #$00                       ; 89A8
@loop3:
    lda  $0601,y                    ; 89AA
    clc                             ; 89AD
    adc  #$F6                       ; 89AE
    sta  PPUDATA                    ; 89B0
    iny                             ; 89B3
    cpy  $0600                      ; 89B4
    bne  @loop3                     ; 89B7
    lda  $0617                      ; 89B9
    cmp  #$01                       ; 89BC
    beq  @done                      ; 89BE
    cmp  #$00                       ; 89C0
    beq  @skip4                     ; 89C2
    lda  zp_num_width               ; 89C4
    sec                             ; 89C6
    sbc  $0600                      ; 89C7
    bcc  @done                      ; 89CA
    lsr  a                          ; 89CC
    bne  @skip3                     ; 89CD
    bcc  @done                      ; 89CF
    lda  #$01                       ; 89D1
@skip3:
    tay                             ; 89D3
    lda  zp_fill_tile               ; 89D4
@loop4:
    sta  PPUDATA                    ; 89D6
    dey                             ; 89D9
    bne  @loop4                     ; 89DA
    beq  @done                      ; 89DC
@skip4:
    lda  zp_num_width               ; 89DE
    sec                             ; 89E0
    sbc  $0600                      ; 89E1
    bcc  @done                      ; 89E4
    beq  @done                      ; 89E6
    tay                             ; 89E8
    lda  zp_fill_tile               ; 89E9
@loop5:
    sta  PPUDATA                    ; 89EB
    dey                             ; 89EE
    bne  @loop5                     ; 89EF
@done:
    rts                             ; 89F1

UploadDigitTiles:
    jsr  WaitNMI                    ; 89F2
    lda  $0D                        ; 89F5
    asl  a                          ; 89F7
    asl  a                          ; 89F8
    asl  a                          ; 89F9
    asl  a                          ; 89FA
    sta  $02                        ; 89FB
    lda  #$83                       ; 89FD
    sta  $03                        ; 89FF
    lda  #$0F                       ; 8A01
    sta  $0141                      ; 8A03
    lda  zp_cur_bank                ; 8A06
    sta  $0149                      ; 8A08
    ldx  #$01                       ; 8A0B
    lda  #$10                       ; 8A0D
    sta  vram_queue,x               ; 8A0F
    inx                             ; 8A12
    lda  $0A                        ; 8A13
    sta  vram_queue,x               ; 8A15
    inx                             ; 8A18
    lda  $09                        ; 8A19
    sta  vram_queue,x               ; 8A1B
    inx                             ; 8A1E
    ldy  #$00                       ; 8A1F
@loop:
    jsr  FarRead_Text               ; 8A21
    sta  $8D                        ; 8A24
    lda  $0618                      ; 8A26
    jsr  FontPlane                    ; 8A29
    sta  vram_queue,x               ; 8A2C
    inx                             ; 8A2F
    iny                             ; 8A30
    cpy  #$08                       ; 8A31
    bne  @loop                      ; 8A33
    ldy  #$00                       ; 8A35
@loop2:
    jsr  FarRead_Text               ; 8A37
    sta  $8D                        ; 8A3A
    lda  $0619                      ; 8A3C
    jsr  FontPlane                    ; 8A3F
    sta  vram_queue,x               ; 8A42
    inx                             ; 8A45
    iny                             ; 8A46
    cpy  #$08                       ; 8A47
    bne  @loop2                     ; 8A49
    lda  #$01                       ; 8A4B
    sta  vram_queue                 ; 8A4D
    lda  #$FF                       ; 8A50
    sta  zp_vram_queue_on           ; 8A52
    lda  $09                        ; 8A54
    clc                             ; 8A56
    adc  #$10                       ; 8A57
    sta  $09                        ; 8A59
    lda  $0A                        ; 8A5B
    adc  #$00                       ; 8A5D
    sta  $0A                        ; 8A5F
    rts                             ; 8A61

QueueBigNumberRow:
    ldx  #$00                       ; 8A62
    lda  #$01                       ; 8A64
    sta  vram_queue,x               ; 8A66
    inx                             ; 8A69
    lda  zp_num_width               ; 8A6A
    sta  vram_queue,x               ; 8A6C
    inx                             ; 8A6F
    lda  $0E                        ; 8A70
    clc                             ; 8A72
    adc  #$20                       ; 8A73
    pha                             ; 8A75
    lda  $0F                        ; 8A76
    adc  #$00                       ; 8A78
    sta  vram_queue,x               ; 8A7A
    inx                             ; 8A7D
    pla                             ; 8A7E
    sta  vram_queue,x               ; 8A7F
    inx                             ; 8A82
    lda  $0617                      ; 8A83
    cmp  #$00                       ; 8A86
    beq  @skip2                     ; 8A88
    cmp  #$01                       ; 8A8A
    beq  @skip                      ; 8A8C
    lda  zp_num_width               ; 8A8E
    sec                             ; 8A90
    sbc  $0600                      ; 8A91
    bcc  @skip2                     ; 8A94
    lsr  a                          ; 8A96
    beq  @skip2                     ; 8A97
    tay                             ; 8A99
    lda  zp_fill_tile               ; 8A9A
@loop:
    sta  vram_queue,x               ; 8A9C
    inx                             ; 8A9F
    dey                             ; 8AA0
    bne  @loop                      ; 8AA1
    beq  @skip2                     ; 8AA3
@skip:
    lda  zp_num_width               ; 8AA5
    sec                             ; 8AA7
    sbc  $0600                      ; 8AA8
    bcc  @skip2                     ; 8AAB
    beq  @skip2                     ; 8AAD
    tay                             ; 8AAF
    lda  zp_fill_tile               ; 8AB0
@loop2:
    sta  vram_queue,x               ; 8AB2
    inx                             ; 8AB5
    dey                             ; 8AB6
    bne  @loop2                     ; 8AB7
@skip2:
    ldy  #$00                       ; 8AB9
@loop3:
    tya                             ; 8ABB
    clc                             ; 8ABC
    adc  $0C                        ; 8ABD
    sta  vram_queue,x               ; 8ABF
    inx                             ; 8AC2
    iny                             ; 8AC3
    cpy  $0600                      ; 8AC4
    bne  @loop3                     ; 8AC7
    lda  $0617                      ; 8AC9
    cmp  #$01                       ; 8ACC
    beq  @skip5                     ; 8ACE
    cmp  #$00                       ; 8AD0
    beq  @skip4                     ; 8AD2
    lda  zp_num_width               ; 8AD4
    sec                             ; 8AD6
    sbc  $0600                      ; 8AD7
    bcc  @skip5                     ; 8ADA
    lsr  a                          ; 8ADC
    bne  @skip3                     ; 8ADD
    bcc  @skip5                     ; 8ADF
    lda  #$01                       ; 8AE1
@skip3:
    tay                             ; 8AE3
    lda  zp_fill_tile               ; 8AE4
@loop4:
    sta  vram_queue,x               ; 8AE6
    inx                             ; 8AE9
    dey                             ; 8AEA
    bne  @loop4                     ; 8AEB
    beq  @skip5                     ; 8AED
@skip4:
    lda  zp_num_width               ; 8AEF
    sec                             ; 8AF1
    sbc  $0600                      ; 8AF2
    bcc  @skip5                     ; 8AF5
    beq  @skip5                     ; 8AF7
    tay                             ; 8AF9
    lda  zp_fill_tile               ; 8AFA
@loop5:
    sta  vram_queue,x               ; 8AFC
    inx                             ; 8AFF
    dey                             ; 8B00
    bne  @loop5                     ; 8B01
@skip5:
    lda  #$FF                       ; 8B03
    sta  zp_vram_queue_on           ; 8B05
    jsr  WaitNMI                    ; 8B07
    lda  $0E                        ; 8B0A
    clc                             ; 8B0C
    adc  zp_num_width               ; 8B0D
    sta  $0E                        ; 8B0F
    lda  $0F                        ; 8B11
    adc  #$00                       ; 8B13
    sta  $0F                        ; 8B15
    rts                             ; 8B17

; menu-text reader (bank 06)
MenuString:
    lda  #>(MenuGroups)             ; 8B18
    sta  $03                        ; 8B1A
    lda  $6A                        ; 8B1C
    asl  a                          ; 8B1E
    sta  $02                        ; 8B1F
    lda  #$06                       ; 8B21
    sta  $0141                      ; 8B23
    lda  zp_cur_bank                ; 8B26
    sta  $0149                      ; 8B28
    ldy  #$00                       ; 8B2B
    jsr  FarRead_Text               ; 8B2D
    pha                             ; 8B30
    iny                             ; 8B31
    jsr  FarRead_Text               ; 8B32
    sta  $03                        ; 8B35
    pla                             ; 8B37
    sta  $02                        ; 8B38
    lda  $02                        ; 8B3A
    clc                             ; 8B3C
    adc  $69                        ; 8B3D
    sta  $02                        ; 8B3F
    lda  $03                        ; 8B41
    adc  #$00                       ; 8B43
    sta  $03                        ; 8B45
    lda  $02                        ; 8B47
    clc                             ; 8B49
    adc  $69                        ; 8B4A
    sta  $02                        ; 8B4C
    lda  $03                        ; 8B4E
    adc  #$00                       ; 8B50
    sta  $03                        ; 8B52
    ldy  #$00                       ; 8B54
    jsr  FarRead_Text               ; 8B56
    pha                             ; 8B59
    iny                             ; 8B5A
    jsr  FarRead_Text               ; 8B5B
    sta  $03                        ; 8B5E
    pla                             ; 8B60
    sta  $02                        ; 8B61
    ldy  #$00                       ; 8B63
@loop:
    lda  #$06                       ; 8B65
    sta  $0141                      ; 8B67
    lda  zp_cur_bank                ; 8B6A
    sta  $0149                      ; 8B6C
    jsr  FarRead_Text               ; 8B6F
    cmp  #$0D                       ; 8B72
    beq  @done                      ; 8B74
    sta  $0D                        ; 8B76
    cmp  #$B0                       ; 8B78
    bcc  @skip                      ; 8B7A
    iny                             ; 8B7C
    jsr  FarRead_Text               ; 8B7D
    sta  $0C                        ; 8B80
    lda  #$00                       ; 8B82
    sta  $53                        ; 8B84
    beq  @skip2                     ; 8B86
@skip:
    lda  #$01                       ; 8B88
    sta  $53                        ; 8B8A
@skip2:
    iny                             ; 8B8C
    tya                             ; 8B8D
    pha                             ; 8B8E
    lda  $03                        ; 8B8F
    pha                             ; 8B91
    lda  $02                        ; 8B92
    pha                             ; 8B94
    jsr  DrawWideGlyph                    ; 8B95
    lda  $88                        ; 8B98
    beq  @skip3                     ; 8B9A
    lda  $0E                        ; 8B9C
    cmp  $77                        ; 8B9E
    bcc  @skip3                     ; 8BA0
    lda  $78                        ; 8BA2
    clc                             ; 8BA4
    adc  #$40                       ; 8BA5
    sta  $78                        ; 8BA7
    sta  $0E                        ; 8BA9
    lda  $79                        ; 8BAB
    adc  #$00                       ; 8BAD
    sta  $79                        ; 8BAF
    sta  $0F                        ; 8BB1
    lda  $77                        ; 8BB3
    clc                             ; 8BB5
    adc  #$40                       ; 8BB6
    sta  $77                        ; 8BB8
@skip3:
    pla                             ; 8BBA
    sta  $02                        ; 8BBB
    pla                             ; 8BBD
    sta  $03                        ; 8BBE
    pla                             ; 8BC0
    tay                             ; 8BC1
    jmp  @loop                      ; 8BC2

@done:
    rts                             ; 8BC5

FontAddr:
    lda  #$07                       ; 8BC6
    sta  $43                        ; 8BC8
    lda  #$00                       ; 8BCA
    sta  $0C                        ; 8BCC
    lda  $0D                        ; 8BCE
    asl  a                          ; 8BD0
    rol  $0C                        ; 8BD1
    asl  a                          ; 8BD3
    rol  $0C                        ; 8BD4
    asl  a                          ; 8BD6
    rol  $0C                        ; 8BD7
    asl  a                          ; 8BD9
    rol  $0C                        ; 8BDA
    clc                             ; 8BDC
    adc  #$00                       ; 8BDD
    sta  $04                        ; 8BDF
    lda  $0C                        ; 8BE1
    adc  #$80                       ; 8BE3
    sta  $05                        ; 8BE5
    rts                             ; 8BE7

WideGlyphAddr:
    lda  $53                        ; 8BE8
    beq  @skip                      ; 8BEA
    jmp  FontAddr                   ; 8BEC

@skip:
    lda  #$00                       ; 8BEF
    sta  $43                        ; 8BF1
    lda  $0C                        ; 8BF3
    sec                             ; 8BF5
    sbc  #$A1                       ; 8BF6
    sta  $0C                        ; 8BF8
    lda  $0D                        ; 8BFA
    sec                             ; 8BFC
    sbc  #$B0                       ; 8BFD
    sta  $0D                        ; 8BFF
    beq  @skip2                     ; 8C01
    tay                             ; 8C03
    lda  #$00                       ; 8C04
    sta  $07                        ; 8C06
    sta  $0D                        ; 8C08
@loop:
    lda  $0D                        ; 8C0A
    clc                             ; 8C0C
    adc  #$5E                       ; 8C0D
    sta  $0D                        ; 8C0F
    lda  $07                        ; 8C11
    adc  #$00                       ; 8C13
    sta  $07                        ; 8C15
    dey                             ; 8C17
    bne  @loop                      ; 8C18
    lda  $0C                        ; 8C1A
    clc                             ; 8C1C
    adc  $0D                        ; 8C1D
    sta  $0C                        ; 8C1F
    lda  $07                        ; 8C21
    adc  #$00                       ; 8C23
    sta  $0D                        ; 8C25
    ldy  #$00                       ; 8C27
@loop2:
    lda  $0D                        ; 8C29
    cmp  #$04                       ; 8C2B
    bcc  @skip2                     ; 8C2D
    sec                             ; 8C2F
    sbc  #$04                       ; 8C30
    sta  $0D                        ; 8C32
    inc  $43                        ; 8C34
    bne  @loop2                     ; 8C36
@skip2:
    lda  $0C                        ; 8C38
    pha                             ; 8C3A
    lsr  $0C                        ; 8C3B
    asl  $0C                        ; 8C3D
    asl  $0C                        ; 8C3F
    rol  $0D                        ; 8C41
    asl  $0C                        ; 8C43
    rol  $0D                        ; 8C45
    asl  $0C                        ; 8C47
    rol  $0D                        ; 8C49
    asl  $0C                        ; 8C4B
    rol  $0D                        ; 8C4D
    asl  $0C                        ; 8C4F
    rol  $0D                        ; 8C51
    lda  $0D                        ; 8C53
    clc                             ; 8C55
    adc  #$80                       ; 8C56
    sta  $0D                        ; 8C58
    sta  $05                        ; 8C5A
    lda  $0C                        ; 8C5C
    sta  $04                        ; 8C5E
    lda  $04                        ; 8C60
    sec                             ; 8C62
    sbc  #$C0                       ; 8C63
    lda  $05                        ; 8C65
    sbc  #$FF                       ; 8C67
    bcc  @skip3                     ; 8C69
    txa                             ; 8C6B
    pha                             ; 8C6C
    lda  $43                        ; 8C6D
    asl  a                          ; 8C6F
    asl  a                          ; 8C70
    tax                             ; 8C71
    lda  WideGlyphSlots,x                    ; 8C72
    sta  $05                        ; 8C75
    inx                             ; 8C77
    lda  WideGlyphSlots,x                    ; 8C78
    sta  $04                        ; 8C7B
    inx                             ; 8C7D
    lda  WideGlyphSlots,x                    ; 8C7E
    sta  $43                        ; 8C81
    pla                             ; 8C83
    tax                             ; 8C84
@skip3:
    pla                             ; 8C85
    and  #$01                       ; 8C86
    beq  @done                      ; 8C88
    lda  $04                        ; 8C8A
    clc                             ; 8C8C
    adc  #$08                       ; 8C8D
    sta  $04                        ; 8C8F
@done:
    rts                             ; 8C91

; 8 x 4 bytes, by $43: a glyph source pointer (hi, lo: FE00-FFC0 in steps of 40) used instead when the computed one reaches FFC0 or more, then the new $43 (always 5); the fourth byte is unused
WideGlyphSlots:
    .byte $FE,$00,$05,$00,$FE,$40,$05,$00,$FE,$80,$05,$00,$FE,$C0,$05,$00; 8C92
    .byte $FF,$00,$05,$00,$FF,$40,$05,$00,$FF,$80,$05,$00,$FF,$C0,$05,$00; 8CA2
QueueWideGlyph:
    lda  $04                        ; 8CB2
    sta  $02                        ; 8CB4
    lda  $05                        ; 8CB6
    sta  $03                        ; 8CB8
    lda  $43                        ; 8CBA
    clc                             ; 8CBC
    adc  #$08                       ; 8CBD
    sta  $0141                      ; 8CBF
    lda  zp_cur_bank                ; 8CC2
    sta  $0149                      ; 8CC4
    lda  $53                        ; 8CC7
    beq  @skip                      ; 8CC9
    ldy  #$08                       ; 8CCB
    lda  #$00                       ; 8CCD
    sta  $8D                        ; 8CCF
    lda  $0618                      ; 8CD1
    jsr  FontPlane                    ; 8CD4
@loop:
    inx                             ; 8CD7
    sta  vram_queue,x               ; 8CD8
    dey                             ; 8CDB
    bne  @loop                      ; 8CDC
    ldy  #$08                       ; 8CDE
    lda  #$00                       ; 8CE0
    sta  $8D                        ; 8CE2
    lda  $0619                      ; 8CE4
    jsr  FontPlane                    ; 8CE7
@loop2:
    inx                             ; 8CEA
    sta  vram_queue,x               ; 8CEB
    dey                             ; 8CEE
    bne  @loop2                     ; 8CEF
    lda  #$01                       ; 8CF1
    bne  @skip2                     ; 8CF3
@skip:
    lda  #$04                       ; 8CF5
@skip2:
    sta  $06                        ; 8CF7
@loop3:
    ldy  #$00                       ; 8CF9
@loop4:
    lda  $75                        ; 8CFB
    bne  @skip3                     ; 8CFD
    jsr  FarRead_Text               ; 8CFF
    sta  $8D                        ; 8D02
    lda  $0618                      ; 8D04
    jsr  FontPlane                    ; 8D07
    jmp  @skip4                     ; 8D0A

@skip3:
    lda  #$00                       ; 8D0D
    sta  $8D                        ; 8D0F
    lda  $0618                      ; 8D11
    jsr  FontPlane                    ; 8D14
@skip4:
    inx                             ; 8D17
    sta  vram_queue,x               ; 8D18
    iny                             ; 8D1B
    cpy  #$08                       ; 8D1C
    bne  @loop4                     ; 8D1E
    ldy  #$00                       ; 8D20
@loop5:
    lda  $75                        ; 8D22
    bne  @skip5                     ; 8D24
    jsr  FarRead_Text               ; 8D26
    sta  $8D                        ; 8D29
    lda  $0619                      ; 8D2B
    jsr  FontPlane                    ; 8D2E
    jmp  @skip6                     ; 8D31

@skip5:
    lda  #$00                       ; 8D34
    sta  $8D                        ; 8D36
    lda  $0619                      ; 8D38
    jsr  FontPlane                    ; 8D3B
@skip6:
    inx                             ; 8D3E
    sta  vram_queue,x               ; 8D3F
    iny                             ; 8D42
    cpy  #$08                       ; 8D43
    bne  @loop5                     ; 8D45
    lda  $02                        ; 8D47
    clc                             ; 8D49
    adc  #$10                       ; 8D4A
    sta  $02                        ; 8D4C
    lda  $03                        ; 8D4E
    adc  #$00                       ; 8D50
    sta  $03                        ; 8D52
    dec  $06                        ; 8D54
    bne  @loop3                     ; 8D56
    rts                             ; 8D58

QueueGlyphTile:
    lda  $82                        ; 8D59
    inx                             ; 8D5B
    sta  vram_queue,x               ; 8D5C
    lda  $53                        ; 8D5F
    bne  @done                      ; 8D61
    lda  $82                        ; 8D63
    inx                             ; 8D65
    sta  vram_queue,x               ; 8D66
@done:
    rts                             ; 8D69

DrawWideGlyph:
    jsr  WaitNMI                    ; 8D6A
    ldx  #$00                       ; 8D6D
    lda  $53                        ; 8D6F
    beq  @skip                      ; 8D71
    lda  #$01                       ; 8D73
    bne  @skip2                     ; 8D75
@skip:
    lda  #$02                       ; 8D77
@skip2:
    inx                             ; 8D79
    sta  vram_queue,x               ; 8D7A
    lda  $0F                        ; 8D7D
    inx                             ; 8D7F
    sta  vram_queue,x               ; 8D80
    lda  $0E                        ; 8D83
    inx                             ; 8D85
    sta  vram_queue,x               ; 8D86
    lda  $0A                        ; 8D89
    sta  $08                        ; 8D8B
    lda  $09                        ; 8D8D
    sta  $07                        ; 8D8F
    ror  $08                        ; 8D91
    ror  $07                        ; 8D93
    ror  $08                        ; 8D95
    ror  $07                        ; 8D97
    ror  $08                        ; 8D99
    ror  $07                        ; 8D9B
    ror  $08                        ; 8D9D
    ror  $07                        ; 8D9F
    lda  $75                        ; 8DA1
    beq  @skip3                     ; 8DA3
    jsr  QueueGlyphTile                    ; 8DA5
    jmp  @skip4                     ; 8DA8

@skip3:
    lda  $07                        ; 8DAB
    inx                             ; 8DAD
    sta  vram_queue,x               ; 8DAE
    lda  $53                        ; 8DB1
    bne  @skip4                     ; 8DB3
    lda  $07                        ; 8DB5
    clc                             ; 8DB7
    adc  #$01                       ; 8DB8
    sta  $07                        ; 8DBA
    inx                             ; 8DBC
    sta  vram_queue,x               ; 8DBD
@skip4:
    lda  $53                        ; 8DC0
    beq  @skip5                     ; 8DC2
    lda  #$01                       ; 8DC4
    bne  @skip6                     ; 8DC6
@skip5:
    lda  #$02                       ; 8DC8
@skip6:
    inx                             ; 8DCA
    sta  vram_queue,x               ; 8DCB
    lda  $0E                        ; 8DCE
    clc                             ; 8DD0
    adc  #$20                       ; 8DD1
    pha                             ; 8DD3
    lda  $0F                        ; 8DD4
    adc  #$00                       ; 8DD6
    inx                             ; 8DD8
    sta  vram_queue,x               ; 8DD9
    pla                             ; 8DDC
    inx                             ; 8DDD
    sta  vram_queue,x               ; 8DDE
    lda  $75                        ; 8DE1
    beq  @skip7                     ; 8DE3
    jsr  QueueGlyphTile                    ; 8DE5
    jmp  @skip8                     ; 8DE8

@skip7:
    lda  $07                        ; 8DEB
    clc                             ; 8DED
    adc  #$01                       ; 8DEE
    sta  $07                        ; 8DF0
    inx                             ; 8DF2
    sta  vram_queue,x               ; 8DF3
    lda  $53                        ; 8DF6
    bne  @skip8                     ; 8DF8
    lda  $07                        ; 8DFA
    clc                             ; 8DFC
    adc  #$01                       ; 8DFD
    inx                             ; 8DFF
    sta  vram_queue,x               ; 8E00
@skip8:
    lda  $53                        ; 8E03
    beq  @skip9                     ; 8E05
    lda  #$20                       ; 8E07
    bne  @skip10                    ; 8E09
@skip9:
    lda  #$40                       ; 8E0B
@skip10:
    inx                             ; 8E0D
    sta  vram_queue,x               ; 8E0E
    lda  $0A                        ; 8E11
    inx                             ; 8E13
    sta  vram_queue,x               ; 8E14
    lda  $09                        ; 8E17
    inx                             ; 8E19
    sta  vram_queue,x               ; 8E1A
    jsr  WideGlyphAddr                    ; 8E1D
    jsr  QueueWideGlyph                    ; 8E20
    lda  #$03                       ; 8E23
    sta  vram_queue                 ; 8E25
    lda  #$FF                       ; 8E28
    sta  zp_vram_queue_on           ; 8E2A
    lda  $53                        ; 8E2C
    bne  @skip11                    ; 8E2E
    lda  $09                        ; 8E30
    clc                             ; 8E32
    adc  #$40                       ; 8E33
    sta  $09                        ; 8E35
    lda  $0A                        ; 8E37
    adc  #$00                       ; 8E39
    sta  $0A                        ; 8E3B
    lda  $0E                        ; 8E3D
    clc                             ; 8E3F
    adc  #$02                       ; 8E40
    sta  $0E                        ; 8E42
    lda  $0F                        ; 8E44
    adc  #$00                       ; 8E46
    sta  $0F                        ; 8E48
    rts                             ; 8E4A

@skip11:
    lda  $09                        ; 8E4B
    clc                             ; 8E4D
    adc  #$20                       ; 8E4E
    sta  $09                        ; 8E50
    lda  $0A                        ; 8E52
    adc  #$00                       ; 8E54
    sta  $0A                        ; 8E56
    lda  $0E                        ; 8E58
    clc                             ; 8E5A
    adc  #$01                       ; 8E5B
    sta  $0E                        ; 8E5D
    lda  $0F                        ; 8E5F
    adc  #$00                       ; 8E61
    sta  $0F                        ; 8E63
    lda  #$00                       ; 8E65
    sta  $53                        ; 8E67
    rts                             ; 8E69

DrawWideGlyphPPU:
    lda  $0F                        ; 8E6A
    sta  PPUADDR                    ; 8E6C
    lda  $0E                        ; 8E6F
    sta  PPUADDR                    ; 8E71
    lda  $0A                        ; 8E74
    sta  $08                        ; 8E76
    lda  $09                        ; 8E78
    sta  $07                        ; 8E7A
    lsr  $08                        ; 8E7C
    ror  $07                        ; 8E7E
    lsr  $08                        ; 8E80
    ror  $07                        ; 8E82
    lsr  $08                        ; 8E84
    ror  $07                        ; 8E86
    lsr  $08                        ; 8E88
    ror  $07                        ; 8E8A
    lda  $07                        ; 8E8C
    sta  PPUDATA                    ; 8E8E
    lda  $53                        ; 8E91
    bne  @skip                      ; 8E93
    lda  $07                        ; 8E95
    clc                             ; 8E97
    adc  #$01                       ; 8E98
    sta  $07                        ; 8E9A
    sta  PPUDATA                    ; 8E9C
@skip:
    lda  $0E                        ; 8E9F
    clc                             ; 8EA1
    adc  #$20                       ; 8EA2
    pha                             ; 8EA4
    lda  $0F                        ; 8EA5
    adc  #$00                       ; 8EA7
    sta  PPUADDR                    ; 8EA9
    pla                             ; 8EAC
    sta  PPUADDR                    ; 8EAD
    lda  $07                        ; 8EB0
    clc                             ; 8EB2
    adc  #$01                       ; 8EB3
    sta  $07                        ; 8EB5
    sta  PPUDATA                    ; 8EB7
    lda  $53                        ; 8EBA
    bne  @skip2                     ; 8EBC
    lda  $07                        ; 8EBE
    clc                             ; 8EC0
    adc  #$01                       ; 8EC1
    sta  PPUDATA                    ; 8EC3
@skip2:
    jsr  WideGlyphAddr                    ; 8EC6
    jsr  WriteWideGlyphTiles                    ; 8EC9
    lda  $53                        ; 8ECC
    bne  @skip3                     ; 8ECE
    lda  $09                        ; 8ED0
    clc                             ; 8ED2
    adc  #$40                       ; 8ED3
    sta  $09                        ; 8ED5
    lda  $0A                        ; 8ED7
    adc  #$00                       ; 8ED9
    sta  $0A                        ; 8EDB
    lda  $0E                        ; 8EDD
    clc                             ; 8EDF
    adc  #$02                       ; 8EE0
    sta  $0E                        ; 8EE2
    lda  $0F                        ; 8EE4
    adc  #$00                       ; 8EE6
    sta  $0F                        ; 8EE8
    rts                             ; 8EEA

@skip3:
    lda  $09                        ; 8EEB
    clc                             ; 8EED
    adc  #$20                       ; 8EEE
    sta  $09                        ; 8EF0
    lda  $0A                        ; 8EF2
    adc  #$00                       ; 8EF4
    sta  $0A                        ; 8EF6
    lda  $0E                        ; 8EF8
    clc                             ; 8EFA
    adc  #$01                       ; 8EFB
    sta  $0E                        ; 8EFD
    lda  $0F                        ; 8EFF
    adc  #$00                       ; 8F01
    sta  $0F                        ; 8F03
    lda  #$00                       ; 8F05
    sta  $53                        ; 8F07
    rts                             ; 8F09

; second menu-text reader (bank 06)
MenuStringB:
    lda  #>(MenuGroups)             ; 8F0A
    sta  $03                        ; 8F0C
    lda  $6A                        ; 8F0E
    asl  a                          ; 8F10
    sta  $02                        ; 8F11
    lda  #$06                       ; 8F13
    sta  $0141                      ; 8F15
    lda  zp_cur_bank                ; 8F18
    sta  $0149                      ; 8F1A
    ldy  #$00                       ; 8F1D
    jsr  FarRead_Text               ; 8F1F
    pha                             ; 8F22
    iny                             ; 8F23
    jsr  FarRead_Text               ; 8F24
    sta  $03                        ; 8F27
    pla                             ; 8F29
    sta  $02                        ; 8F2A
    lda  $02                        ; 8F2C
    clc                             ; 8F2E
    adc  $69                        ; 8F2F
    sta  $02                        ; 8F31
    lda  $03                        ; 8F33
    adc  #$00                       ; 8F35
    sta  $03                        ; 8F37
    lda  $02                        ; 8F39
    clc                             ; 8F3B
    adc  $69                        ; 8F3C
    sta  $02                        ; 8F3E
    lda  $03                        ; 8F40
    adc  #$00                       ; 8F42
    sta  $03                        ; 8F44
    ldy  #$00                       ; 8F46
    jsr  FarRead_Text               ; 8F48
    pha                             ; 8F4B
    iny                             ; 8F4C
    jsr  FarRead_Text               ; 8F4D
    sta  $03                        ; 8F50
    pla                             ; 8F52
    sta  $02                        ; 8F53
    ldy  #$00                       ; 8F55
@loop:
    lda  #$06                       ; 8F57
    sta  $0141                      ; 8F59
    lda  zp_cur_bank                ; 8F5C
    sta  $0149                      ; 8F5E
    jsr  FarRead_Text               ; 8F61
    cmp  #$0D                       ; 8F64
    beq  @done                      ; 8F66
    sta  $0D                        ; 8F68
    cmp  #$B0                       ; 8F6A
    bcc  @skip                      ; 8F6C
    iny                             ; 8F6E
    jsr  FarRead_Text               ; 8F6F
    sta  $0C                        ; 8F72
    lda  #$00                       ; 8F74
    sta  $53                        ; 8F76
    beq  @skip2                     ; 8F78
@skip:
    lda  #$01                       ; 8F7A
    sta  $53                        ; 8F7C
@skip2:
    iny                             ; 8F7E
    tya                             ; 8F7F
    pha                             ; 8F80
    lda  $03                        ; 8F81
    pha                             ; 8F83
    lda  $02                        ; 8F84
    pha                             ; 8F86
    jsr  DrawWideGlyphPPU                    ; 8F87
    lda  $88                        ; 8F8A
    beq  @skip3                     ; 8F8C
    lda  $0E                        ; 8F8E
    cmp  $77                        ; 8F90
    bcc  @skip3                     ; 8F92
    lda  $78                        ; 8F94
    clc                             ; 8F96
    adc  #$40                       ; 8F97
    sta  $78                        ; 8F99
    sta  $0E                        ; 8F9B
    lda  $79                        ; 8F9D
    adc  #$00                       ; 8F9F
    sta  $79                        ; 8FA1
    sta  $0F                        ; 8FA3
    lda  $77                        ; 8FA5
    clc                             ; 8FA7
    adc  #$40                       ; 8FA8
    sta  $77                        ; 8FAA
@skip3:
    pla                             ; 8FAC
    sta  $02                        ; 8FAD
    pla                             ; 8FAF
    sta  $03                        ; 8FB0
    pla                             ; 8FB2
    tay                             ; 8FB3
    jmp  @loop                      ; 8FB4

@done:
    rts                             ; 8FB7

WriteWideGlyphTiles:
    lda  $0A                        ; 8FB8
    sta  PPUADDR                    ; 8FBA
    lda  $09                        ; 8FBD
    sta  PPUADDR                    ; 8FBF
    lda  $04                        ; 8FC2
    sta  $02                        ; 8FC4
    lda  $05                        ; 8FC6
    sta  $03                        ; 8FC8
    lda  $43                        ; 8FCA
    clc                             ; 8FCC
    adc  #$08                       ; 8FCD
    sta  $0141                      ; 8FCF
    lda  zp_cur_bank                ; 8FD2
    sta  $0149                      ; 8FD4
    lda  $53                        ; 8FD7
    beq  @skip                      ; 8FD9
    ldy  #$08                       ; 8FDB
    lda  #$00                       ; 8FDD
    sta  $8D                        ; 8FDF
    lda  $0618                      ; 8FE1
    jsr  FontPlane                    ; 8FE4
@loop:
    sta  PPUDATA                    ; 8FE7
    dey                             ; 8FEA
    bne  @loop                      ; 8FEB
    ldy  #$08                       ; 8FED
    lda  #$00                       ; 8FEF
    sta  $8D                        ; 8FF1
    lda  $0619                      ; 8FF3
    jsr  FontPlane                    ; 8FF6
@loop2:
    sta  PPUDATA                    ; 8FF9
    dey                             ; 8FFC
    bne  @loop2                     ; 8FFD
    lda  #$01                       ; 8FFF
    bne  @skip2                     ; 9001
@skip:
    lda  #$04                       ; 9003
@skip2:
    sta  $06                        ; 9005
@loop3:
    ldy  #$00                       ; 9007
@loop4:
    jsr  FarRead_Text               ; 9009
    sta  $8D                        ; 900C
    lda  $0618                      ; 900E
    jsr  FontPlane                    ; 9011
    sta  PPUDATA                    ; 9014
    iny                             ; 9017
    cpy  #$08                       ; 9018
    bne  @loop4                     ; 901A
    ldy  #$00                       ; 901C
@loop5:
    jsr  FarRead_Text               ; 901E
    sta  $8D                        ; 9021
    lda  $0619                      ; 9023
    jsr  FontPlane                    ; 9026
    sta  PPUDATA                    ; 9029
    iny                             ; 902C
    cpy  #$08                       ; 902D
    bne  @loop5                     ; 902F
    lda  $02                        ; 9031
    clc                             ; 9033
    adc  #$10                       ; 9034
    sta  $02                        ; 9036
    lda  $03                        ; 9038
    adc  #$00                       ; 903A
    sta  $03                        ; 903C
    dec  $06                        ; 903E
    bne  @loop3                     ; 9040
    rts                             ; 9042

; dead code: nothing jumps or calls here (same bytes as 04:9697)
Dead_9043:
    lda  $03                        ; 9043
    pha                             ; 9045
    lda  $02                        ; 9046
    pha                             ; 9048
    ldy  #$05                       ; 9049
    jsr  $0130                      ; 904B
    clc                             ; 904E
    adc  $02                        ; 904F
    sta  $02                        ; 9051
    lda  $03                        ; 9053
    adc  #$00                       ; 9055
    sta  $03                        ; 9057
    ldx  $0640                      ; 9059
    ldy  #$00                       ; 905C
@loop6:
    jsr  $0130                      ; 905E
    sta  palette_buf,x              ; 9061
    inx                             ; 9064
    iny                             ; 9065
    cpy  #$08                       ; 9066
    bne  @loop6                     ; 9068
    pla                             ; 906A
    sta  $02                        ; 906B
    pla                             ; 906D
    sta  $03                        ; 906E
    rts                             ; 9070

    ldx  #$00                       ; 9071
@loop7:
    lda  WriteWideGlyphTiles_Skip,x                    ; 9073
    sta  stub_0400,x                ; 9076
    inx                             ; 9079
    bne  @loop7                     ; 907A
    jmp  stub_0400                  ; 907C

WriteWideGlyphTiles_Skip:
; copied to $0400 and run there
.scope
.org $0400
    lda  $0131                      ; 907F (RAM 0400)
    pha                             ; 9082 (RAM 0403)
    lsr  a                          ; 9083 (RAM 0404)
    lsr  a                          ; 9084 (RAM 0405)
    lsr  a                          ; 9085 (RAM 0406)
    lsr  a                          ; 9086 (RAM 0407)
    sta  M163_PRGHI                 ; 9087 (RAM 0408)
    pla                             ; 908A (RAM 040B)
    sta  M163_PRGLO                 ; 908B (RAM 040C)
    lda  $03                        ; 908E (RAM 040F)
    pha                             ; 9090 (RAM 0411)
    lda  $02                        ; 9091 (RAM 0412)
    pha                             ; 9093 (RAM 0414)
    lda  $063D                      ; 9094 (RAM 0415)
    bne  R0421                      ; 9097 (RAM 0418)
    ldy  #$02                       ; 9099 (RAM 041A)
    lda  ($02),y                    ; 909B (RAM 041C)
    sta  $063D                      ; 909D (RAM 041E)
R0421:
    ldy  #$03                       ; 90A0 (RAM 0421)
    lda  ($02),y                    ; 90A2 (RAM 0423)
    clc                             ; 90A4 (RAM 0425)
    adc  $02                        ; 90A5 (RAM 0426)
    sta  $02                        ; 90A7 (RAM 0428)
    lda  $03                        ; 90A9 (RAM 042A)
    adc  #$00                       ; 90AB (RAM 042C)
    sta  $03                        ; 90AD (RAM 042E)
    lda  $063F                      ; 90AF (RAM 0430)
    sta  PPUADDR                    ; 90B2 (RAM 0433)
    lda  $063E                      ; 90B5 (RAM 0436)
    sta  PPUADDR                    ; 90B8 (RAM 0439)
    lda  $063D                      ; 90BB (RAM 043C)
    pha                             ; 90BE (RAM 043F)
    lsr  a                          ; 90BF (RAM 0440)
    lsr  a                          ; 90C0 (RAM 0441)
    lsr  a                          ; 90C1 (RAM 0442)
    lsr  a                          ; 90C2 (RAM 0443)
    beq  R0456                      ; 90C3 (RAM 0444)
    tax                             ; 90C5 (RAM 0446)
    ldy  #$00                       ; 90C6 (RAM 0447)
R0449:
    lda  ($02),y                    ; 90C8 (RAM 0449)
    sta  PPUDATA                    ; 90CA (RAM 044B)
    iny                             ; 90CD (RAM 044E)
    bne  R0449                      ; 90CE (RAM 044F)
    inc  $03                        ; 90D0 (RAM 0451)
    dex                             ; 90D2 (RAM 0453)
    bne  R0449                      ; 90D3 (RAM 0454)
R0456:
    pla                             ; 90D5 (RAM 0456)
    and  #$0F                       ; 90D6 (RAM 0457)
    beq  R046B                      ; 90D8 (RAM 0459)
    asl  a                          ; 90DA (RAM 045B)
    asl  a                          ; 90DB (RAM 045C)
    asl  a                          ; 90DC (RAM 045D)
    asl  a                          ; 90DD (RAM 045E)
    tax                             ; 90DE (RAM 045F)
    ldy  #$00                       ; 90DF (RAM 0460)
R0462:
    lda  ($02),y                    ; 90E1 (RAM 0462)
    sta  PPUDATA                    ; 90E3 (RAM 0464)
    iny                             ; 90E6 (RAM 0467)
    dex                             ; 90E7 (RAM 0468)
    bne  R0462                      ; 90E8 (RAM 0469)
R046B:
    lda  #$00                       ; 90EA (RAM 046B)
    sta  $063D                      ; 90EC (RAM 046D)
    pla                             ; 90EF (RAM 0470)
    sta  $02                        ; 90F0 (RAM 0471)
    pla                             ; 90F2 (RAM 0473)
    sta  $03                        ; 90F3 (RAM 0474)
    lda  $0139                      ; 90F5 (RAM 0476)
    sta  M163_PRGLO                 ; 90F8 (RAM 0479)
    lsr  a                          ; 90FB (RAM 047C)
    lsr  a                          ; 90FC (RAM 047D)
    lsr  a                          ; 90FD (RAM 047E)
    lsr  a                          ; 90FE (RAM 047F)
    sta  M163_PRGHI                 ; 90FF (RAM 0480)
    rts                             ; 9102 (RAM 0483)

.reloc
.endscope

; rect_h rows of rect_w tiles of fill_tile at PPU rect_ppu, then waits for the NMI
FillTileRect:
    lda  rect_ppu_lo                ; 9103
    pha                             ; 9106
    lda  rect_ppu_hi                ; 9107
    pha                             ; 910A
    ldx  #$00                       ; 910B
    lda  rect_h                     ; 910D
    sta  vram_queue,x               ; 9110
    sta  $9D                        ; 9113
    inx                             ; 9115
@loop:
    lda  rect_w                     ; 9116
    sta  vram_queue,x               ; 9119
    sta  $9C                        ; 911C
    inx                             ; 911E
    lda  rect_ppu_hi                ; 911F
    sta  vram_queue,x               ; 9122
    inx                             ; 9125
    lda  rect_ppu_lo                ; 9126
    sta  vram_queue,x               ; 9129
    inx                             ; 912C
    lda  zp_fill_tile               ; 912D
@loop2:
    sta  vram_queue,x               ; 912F
    inx                             ; 9132
    dec  $9C                        ; 9133
    bne  @loop2                     ; 9135
    lda  rect_ppu_lo                ; 9137
    clc                             ; 913A
    adc  #$20                       ; 913B
    sta  rect_ppu_lo                ; 913D
    lda  rect_ppu_hi                ; 9140
    adc  #$00                       ; 9143
    sta  rect_ppu_hi                ; 9145
    dec  $9D                        ; 9148
    beq  @skip                      ; 914A
    jmp  @loop                      ; 914C

@skip:
    lda  #$FF                       ; 914F
    sta  zp_vram_queue_on           ; 9151
    jsr  WaitNMI                    ; 9153
    pla                             ; 9156
    sta  rect_ppu_hi                ; 9157
    pla                             ; 915A
    sta  rect_ppu_lo                ; 915B
    rts                             ; 915E

; dead code: nothing jumps or calls here (same bytes as 04:97B3)
Dead_915F:
    lda  #$00                       ; 915F
    sta  rect_ppu_hi                ; 9161
    lda  $063B                      ; 9164
    lsr  a                          ; 9167
    lsr  a                          ; 9168
    lsr  a                          ; 9169
    sta  rect_ppu_lo                ; 916A
    asl  rect_ppu_lo                ; 916D
    rol  rect_ppu_hi                ; 9170
    asl  rect_ppu_lo                ; 9173
    rol  rect_ppu_hi                ; 9176
    asl  rect_ppu_lo                ; 9179
    rol  rect_ppu_hi                ; 917C
    asl  rect_ppu_lo                ; 917F
    rol  rect_ppu_hi                ; 9182
    asl  rect_ppu_lo                ; 9185
    rol  rect_ppu_hi                ; 9188
    lda  $063A                      ; 918B
    lsr  a                          ; 918E
    lsr  a                          ; 918F
    lsr  a                          ; 9190
    clc                             ; 9191
    adc  rect_ppu_lo                ; 9192
    sta  rect_ppu_lo                ; 9195
    lda  rect_ppu_hi                ; 9198
    adc  #$20                       ; 919B
    sta  rect_ppu_hi                ; 919D
    rts                             ; 91A0

; dead code: nothing jumps or calls here (same bytes as 04:97F5)
Dead_91A1:
    lda  $02                        ; 91A1
    pha                             ; 91A3
    lda  $03                        ; 91A4
    pha                             ; 91A6
    lda  rect_ppu_lo                ; 91A7
    pha                             ; 91AA
    lda  rect_ppu_hi                ; 91AB
    pha                             ; 91AE
    lda  $063E                      ; 91AF
    pha                             ; 91B2
    lda  $063F                      ; 91B3
    pha                             ; 91B6
    and  #$7F                       ; 91B7
    lsr  a                          ; 91B9
    ror  $063E                      ; 91BA
    lsr  a                          ; 91BD
    ror  $063E                      ; 91BE
    lsr  a                          ; 91C1
    ror  $063E                      ; 91C2
    lsr  a                          ; 91C5
    ror  $063E                      ; 91C6
    tya                             ; 91C9
    clc                             ; 91CA
    adc  #$06                       ; 91CB
    pha                             ; 91CD
    ldy  #$00                       ; 91CE
    jsr  $0130                      ; 91D0
    sta  rect_h                     ; 91D3
    iny                             ; 91D6
    jsr  $0130                      ; 91D7
    sta  rect_w                     ; 91DA
    pla                             ; 91DD
    tay                             ; 91DE
    jsr  $0130                      ; 91DF
    clc                             ; 91E2
    adc  $02                        ; 91E3
    sta  $02                        ; 91E5
    lda  $03                        ; 91E7
    adc  #$00                       ; 91E9
    sta  $03                        ; 91EB
    ldy  #$00                       ; 91ED
@loop3:
    ldx  #$00                       ; 91EF
    lda  #$03                       ; 91F1
    sta  $9D                        ; 91F3
    sta  vram_queue,x               ; 91F5
    inx                             ; 91F8
@loop4:
    lda  rect_w                     ; 91F9
    sta  $9C                        ; 91FC
    sta  vram_queue,x               ; 91FE
    inx                             ; 9201
    lda  rect_ppu_hi                ; 9202
    sta  vram_queue,x               ; 9205
    inx                             ; 9208
    lda  rect_ppu_lo                ; 9209
    sta  vram_queue,x               ; 920C
    inx                             ; 920F
@loop5:
    jsr  $0130                      ; 9210
    clc                             ; 9213
    adc  $063E                      ; 9214
    sta  vram_queue,x               ; 9217
    inx                             ; 921A
    iny                             ; 921B
    dec  $9C                        ; 921C
    bne  @loop5                     ; 921E
    lda  rect_ppu_lo                ; 9220
    clc                             ; 9223
    adc  #$20                       ; 9224
    sta  rect_ppu_lo                ; 9226
    lda  rect_ppu_hi                ; 9229
    adc  #$00                       ; 922C
    sta  rect_ppu_hi                ; 922E
    dec  $9D                        ; 9231
    bne  @loop4                     ; 9233
    lda  #$FF                       ; 9235
    sta  zp_vram_queue_on           ; 9237
    jsr  WaitNMI                    ; 9239
    dec  rect_h                     ; 923C
    dec  rect_h                     ; 923F
    dec  rect_h                     ; 9242
    bne  @loop3                     ; 9245
    pla                             ; 9247
    sta  $063F                      ; 9248
    pla                             ; 924B
    sta  $063E                      ; 924C
    pla                             ; 924F
    sta  rect_ppu_hi                ; 9250
    pla                             ; 9253
    sta  rect_ppu_lo                ; 9254
    pla                             ; 9257
    sta  $03                        ; 9258
    pla                             ; 925A
    sta  $02                        ; 925B
    rts                             ; 925D

; dead code: nothing calls or jumps here
EnemyAttributesCopy:
    lda  $03                        ; 925E
    pha                             ; 9260
    lda  $02                        ; 9261
    pha                             ; 9263
    ldy  #$00                       ; 9264
    jsr  $0130                      ; 9266
    sta  rect_h                     ; 9269
    iny                             ; 926C
    jsr  $0130                      ; 926D
    sta  rect_w                     ; 9270
    ldy  #$04                       ; 9273
    jsr  $0130                      ; 9275
    clc                             ; 9278
    adc  $02                        ; 9279
    sta  $02                        ; 927B
    lda  $03                        ; 927D
    adc  #$00                       ; 927F
    sta  $03                        ; 9281
    lda  rect_h                     ; 9283
    lsr  a                          ; 9286
    sta  $9D                        ; 9287
    lda  $063B                      ; 9289
    lsr  a                          ; 928C
    lsr  a                          ; 928D
    lsr  a                          ; 928E
    lsr  a                          ; 928F
    sta  $9B                        ; 9290
    lda  #$00                       ; 9292
    sta  zp_num_mid                 ; 9294
FillTileRect_Loop:
    lda  rect_w                     ; 9296
    lsr  a                          ; 9299
    sta  $9C                        ; 929A
    lda  $063A                      ; 929C
    lsr  a                          ; 929F
    lsr  a                          ; 92A0
    lsr  a                          ; 92A1
    lsr  a                          ; 92A2
    sta  $9A                        ; 92A3
    lda  #$00                       ; 92A5
    sta  zp_num_lo                  ; 92A7
FillTileRect_Loop2:
    jsr  SetAttrBitsCopy                      ; 92A9
    inc  $9A                        ; 92AC
    inc  zp_num_lo                  ; 92AE
    dec  $9C                        ; 92B0
    bne  FillTileRect_Loop2                      ; 92B2
    inc  $9B                        ; 92B4
    inc  zp_num_mid                 ; 92B6
    dec  $9D                        ; 92B8
    bne  FillTileRect_Loop                      ; 92BA
    pla                             ; 92BC
    sta  $02                        ; 92BD
    pla                             ; 92BF
    sta  $03                        ; 92C0
    rts                             ; 92C2

; dead code: nothing calls or jumps here
SetAttrBitsCopy:
    lda  zp_num_lo                  ; 92C3
    sta  $07                        ; 92C5
    lda  zp_num_mid                 ; 92C7
    sta  $08                        ; 92C9
    lda  rect_w                     ; 92CB
    clc                             ; 92CE
    adc  #$03                       ; 92CF
    lsr  a                          ; 92D1
    lsr  a                          ; 92D2
    sta  $09                        ; 92D3
    jsr  FillTileRect_Sub2                      ; 92D5
    ldy  $0A                        ; 92D8
    jsr  $0130                      ; 92DA
    ldx  $0B                        ; 92DD
    beq  FillTileRect_Skip                      ; 92DF
FillTileRect_Loop3:
    lsr  a                          ; 92E1
    lsr  a                          ; 92E2
    dex                             ; 92E3
    bne  FillTileRect_Loop3                      ; 92E4
FillTileRect_Skip:
    and  #$01                       ; 92E6
    eor  $063C                      ; 92E8
    sta  $0B                        ; 92EB
    asl  a                          ; 92ED
    asl  a                          ; 92EE
    pha                             ; 92EF
    asl  a                          ; 92F0
    asl  a                          ; 92F1
    pha                             ; 92F2
    asl  a                          ; 92F3
    asl  a                          ; 92F4
    ora  $0B                        ; 92F5
    sta  $0B                        ; 92F7
    pla                             ; 92F9
    ora  $0B                        ; 92FA
    sta  $0B                        ; 92FC
    pla                             ; 92FE
    ora  $0B                        ; 92FF
    sta  $0B                        ; 9301
    pha                             ; 9303
    lda  $9A                        ; 9304
    sta  $07                        ; 9306
    lda  $9B                        ; 9308
    sta  $08                        ; 930A
    lda  #$08                       ; 930C
    sta  $09                        ; 930E
    jsr  FillTileRect_Sub2                      ; 9310
    ldx  $0B                        ; 9313
    lda  AttrQuadMasks,x                    ; 9315
    sta  $0B                        ; 9318
    pla                             ; 931A
    and  $0B                        ; 931B
    pha                             ; 931D
    lda  $0B                        ; 931E
    eor  #$FF                       ; 9320
    sta  $0B                        ; 9322
    ldy  $0A                        ; 9324
    lda  menu_scratch,y             ; 9326
    and  $0B                        ; 9329
    sta  $0B                        ; 932B
    pla                             ; 932D
    ora  $0B                        ; 932E
    sta  menu_scratch,y             ; 9330
    rts                             ; 9333

; attribute-byte masks of the four 16x16 quarters (03 top left, 0C top right, 30 bottom left, C0 bottom right); copy of 04:AttrQuadMasks
AttrQuadMasks:
    .byte $03,$0C,$30,$C0                                           ; 9334
FillTileRect_Sub2:
    lda  #$00                       ; 9338
    sta  $11                        ; 933A
    lda  $08                        ; 933C
    lsr  a                          ; 933E
    pha                             ; 933F
    bcc  @skip                      ; 9340
    lda  #$01                       ; 9342
    sta  $11                        ; 9344
@skip:
    pla                             ; 9346
    beq  @skip2                     ; 9347
    tax                             ; 9349
    lda  #$00                       ; 934A
    clc                             ; 934C
@loop:
    adc  $09                        ; 934D
    dex                             ; 934F
    bne  @loop                      ; 9350
@skip2:
    sta  $0A                        ; 9352
    lda  #$00                       ; 9354
    sta  $12                        ; 9356
    lda  $07                        ; 9358
    lsr  a                          ; 935A
    pha                             ; 935B
    bcc  @skip3                     ; 935C
    lda  #$01                       ; 935E
    sta  $12                        ; 9360
@skip3:
    pla                             ; 9362
    clc                             ; 9363
    adc  $0A                        ; 9364
    sta  $0A                        ; 9366
    lda  $11                        ; 9368
    asl  a                          ; 936A
    clc                             ; 936B
    adc  $12                        ; 936C
    sta  $0B                        ; 936E
    rts                             ; 9370

UploadHandCursorTiles:
    lda  $0A                        ; 9371
    sta  PPUADDR                    ; 9373
    lda  $09                        ; 9376
    sta  PPUADDR                    ; 9378
    ldx  #$40                       ; 937B
    ldy  #$00                       ; 937D
@loop:
    lda  HandCursorTiles,y                    ; 937F
    sta  PPUDATA                    ; 9382
    iny                             ; 9385
    dex                             ; 9386
    bne  @loop                      ; 9387
    lda  PPUSTATUS                  ; 9389
    lda  #$00                       ; 938C
    sta  PPUADDR                    ; 938E
    sta  PPUADDR                    ; 9391
    rts                             ; 9394

; 4 CHR tiles (2 x 2, 16 x 16): the menu's pointing-hand cursor; UploadHandCursorTiles writes them to CHR 1000/1100 for the item, magic, equip, shop and order screens
HandCursorTiles:
    .byte $03,$0E,$3C,$60,$C0,$C0,$80,$80,$00,$03,$0F,$3F,$7F,$7F,$7F,$7F; 9395 top left
    .byte $80,$FF,$01,$01,$43,$7C,$30,$B8,$00,$80,$FE,$FE,$FC,$E0,$E0,$E0; 93A5 top right
    .byte $92,$DF,$7F,$3F,$1F,$3F,$3F,$1F,$7F,$7F,$3E,$06,$19,$3F,$3F,$1F; 93B5 bottom left
    .byte $3C,$FC,$FC,$C0,$F0,$FE,$FF,$C0,$E8,$D8,$40,$00,$F0,$FE,$FF,$C0; 93C5 bottom right
; dead code: bank 04's DrawSprite2x2Y1 (ldy #1, skip the ldy #3), but nothing here jumps or calls it
Dead_93D5:
    ldy  #$01                       ; 93D5
    bne  DrawSprite2x2+2            ; 93D7
; OAM at X: tiles A.., y $AC, x $AD
DrawSprite2x2:
    ldy  #$03                       ; 93D9
    pha                             ; 93DB
    lda  zp_sprite_x                ; 93DC
    sta  $9A                        ; 93DE
    lda  zp_battle_cursor_y         ; 93E0
    sta  $9B                        ; 93E2
    lda  #$02                       ; 93E4
    sta  $9D                        ; 93E6
@loop:
    lda  #$02                       ; 93E8
    sta  $9C                        ; 93EA
@loop2:
    lda  $9B                        ; 93EC
    sta  $0200,x                    ; 93EE
    inx                             ; 93F1
    pla                             ; 93F2
    sta  $0200,x                    ; 93F3
    inx                             ; 93F6
    clc                             ; 93F7
    adc  #$01                       ; 93F8
    pha                             ; 93FA
    tya                             ; 93FB
    sta  $0200,x                    ; 93FC
    inx                             ; 93FF
    lda  $9A                        ; 9400
    sta  $0200,x                    ; 9402
    inx                             ; 9405
    lda  $9A                        ; 9406
    clc                             ; 9408
    adc  #$08                       ; 9409
    sta  $9A                        ; 940B
    dec  $9C                        ; 940D
    bne  @loop2                     ; 940F
    lda  zp_sprite_x                ; 9411
    sta  $9A                        ; 9413
    lda  $9B                        ; 9415
    clc                             ; 9417
    adc  #$08                       ; 9418
    sta  $9B                        ; 941A
    dec  $9D                        ; 941C
    bne  @loop                      ; 941E
    pla                             ; 9420
    jsr  WaitNMI                    ; 9421
    rts                             ; 9424

; BlinkSprites on OAM F0
BlinkCursor:
    ldx  #$F0                       ; 9425
    jsr  BlinkSprites               ; 9427
    rts                             ; 942A

; timer $DB: every 16 frames moves the 4 sprites at X up/down by one (toggle $DC)
BlinkSprites:
    lda  $DB                        ; 942B
    cmp  #$0F                       ; 942D
    bcc  @skip2                     ; 942F
    lda  #$00                       ; 9431
    sta  $DB                        ; 9433
    lda  $DC                        ; 9435
    beq  @skip                      ; 9437
    lda  #$00                       ; 9439
    sta  $DC                        ; 943B
    ldy  #$04                       ; 943D
@loop:
    dec  $0200,x                    ; 943F
    inx                             ; 9442
    inx                             ; 9443
    inx                             ; 9444
    inx                             ; 9445
    dey                             ; 9446
    bne  @loop                      ; 9447
    rts                             ; 9449

@skip:
    lda  #$01                       ; 944A
    sta  $DC                        ; 944C
    ldy  #$04                       ; 944E
@loop2:
    inc  $0200,x                    ; 9450
    inx                             ; 9453
    inx                             ; 9454
    inx                             ; 9455
    inx                             ; 9456
    dey                             ; 9457
    bne  @loop2                     ; 9458
    rts                             ; 945A

@skip2:
    inc  $DB                        ; 945B
    rts                             ; 945D

; 4 OAM entries from X, then waits for the NMI
HideSpriteGroup:
    lda  #$04                       ; 945E
    sta  $9C                        ; 9460
    lda  #$F0                       ; 9462
@loop:
    sta  $0200,x                    ; 9464
    inx                             ; 9467
    inx                             ; 9468
    inx                             ; 9469
    inx                             ; 946A
    dec  $9C                        ; 946B
    bne  @loop                      ; 946D
    jsr  WaitNMI                    ; 946F
    rts                             ; 9472

    .byte $A2,$00,$20,$2B,$94,$60                                   ; 9473
LoadEquip:
    lda  #$05                       ; 9479
    sta  $0141                      ; 947B
    lda  zp_cur_bank                ; 947E
    sta  $0149                      ; 9480
    lda  #$80                       ; 9483
    sta  $03                        ; 9485
    lda  #$0A                       ; 9487
    sta  $02                        ; 9489
    ldy  #$00                       ; 948B
    jsr  FarRead_Text               ; 948D
    pha                             ; 9490
    iny                             ; 9491
    jsr  FarRead_Text               ; 9492
    sta  $03                        ; 9495
    pla                             ; 9497
    sta  $02                        ; 9498
    lda  sel_slot                   ; 949A
    asl  a                          ; 949D
    tay                             ; 949E
    jsr  FarRead_Text               ; 949F
    pha                             ; 94A2
    iny                             ; 94A3
    jsr  FarRead_Text               ; 94A4
    sta  $03                        ; 94A7
    pla                             ; 94A9
    sta  $02                        ; 94AA
    lda  #$00                       ; 94AC
    sta  $6F25                      ; 94AE
    lda  sel_id                     ; 94B1
    sec                             ; 94B4
    sbc  #$01                       ; 94B5
    asl  a                          ; 94B7
    rol  $6F25                      ; 94B8
    asl  a                          ; 94BB
    rol  $6F25                      ; 94BC
    asl  a                          ; 94BF
    rol  $6F25                      ; 94C0
    clc                             ; 94C3
    adc  $02                        ; 94C4
    sta  $02                        ; 94C6
    lda  $03                        ; 94C8
    adc  $6F25                      ; 94CA
    sta  $03                        ; 94CD
    lda  $02                        ; 94CF
    sec                             ; 94D1
    sbc  sel_id                     ; 94D2
    sta  $02                        ; 94D5
    lda  $03                        ; 94D7
    sbc  #$00                       ; 94D9
    sta  $03                        ; 94DB
    lda  $02                        ; 94DD
    clc                             ; 94DF
    adc  #$01                       ; 94E0
    sta  $02                        ; 94E2
    lda  $03                        ; 94E4
    adc  #$00                       ; 94E6
    sta  $03                        ; 94E8
    ldy  #$00                       ; 94EA
@loop:
    jsr  EquipRecordAddr                    ; 94EC
    sta  $6F25,y                    ; 94EF
    iny                             ; 94F2
    cpy  #$07                       ; 94F3
    bne  @loop                      ; 94F5
    rts                             ; 94F7

; copy of 04:9D6B
LoadWeapon:
    lda  #$05                       ; 94F8
    sta  $0141                      ; 94FA
    lda  zp_cur_bank                ; 94FD
    sta  $0149                      ; 94FF
    lda  #$80                       ; 9502
    sta  $03                        ; 9504
    lda  #$0C                       ; 9506
    sta  $02                        ; 9508
    ldy  #$00                       ; 950A
    jsr  FarRead_Text               ; 950C
    pha                             ; 950F
    iny                             ; 9510
    jsr  FarRead_Text               ; 9511
    sta  $03                        ; 9514
    pla                             ; 9516
    sta  $02                        ; 9517
    lda  #$00                       ; 9519
    sta  $6F25                      ; 951B
    lda  sel_id                     ; 951E
    sec                             ; 9521
    sbc  #$01                       ; 9522
    asl  a                          ; 9524
    rol  $6F25                      ; 9525
    asl  a                          ; 9528
    rol  $6F25                      ; 9529
    clc                             ; 952C
    adc  $02                        ; 952D
    sta  $02                        ; 952F
    lda  $03                        ; 9531
    adc  $6F25                      ; 9533
    sta  $03                        ; 9536
    ldy  #$00                       ; 9538
@loop:
    jsr  FarRead_Text               ; 953A
    sta  $6F25,y                    ; 953D
    iny                             ; 9540
    cpy  #$04                       ; 9541
    bne  @loop                      ; 9543
    ldy  sel_id                     ; 9545
    lda  key_items+1,y              ; 9548
    and  #$7F                       ; 954B
    sta  $6F29                      ; 954D
    tay                             ; 9550
    dey                             ; 9551
    beq  WeaponPowerSum_Tail                      ; 9552
WeaponPowerSum:
    lda  $6F25                      ; 9554
    clc                             ; 9557
    adc  $6F27                      ; 9558
    sta  $6F25                      ; 955B
    dey                             ; 955E
    bne  WeaponPowerSum             ; 955F
WeaponPowerSum_Tail:
    ldy  sel_id                     ; 9561
    lda  weapons+99,y               ; 9564
    sta  $6F2A                      ; 9567
    lda  weapon_use_lo+99,y         ; 956A
    sta  $6F2B                      ; 956D
    lda  #$80                       ; 9570
    sta  $03                        ; 9572
    lda  #$0E                       ; 9574
    sta  $02                        ; 9576
    ldy  #$00                       ; 9578
    jsr  FarRead_Text               ; 957A
    pha                             ; 957D
    iny                             ; 957E
    jsr  FarRead_Text               ; 957F
    sta  $03                        ; 9582
    pla                             ; 9584
    sta  $02                        ; 9585
    lda  #$00                       ; 9587
    sta  $6F2C                      ; 9589
    lda  sel_id                     ; 958C
    sec                             ; 958F
    sbc  #$01                       ; 9590
    asl  a                          ; 9592
    rol  $6F2C                      ; 9593
    asl  a                          ; 9596
    rol  $6F2C                      ; 9597
    asl  a                          ; 959A
    rol  $6F2C                      ; 959B
    pha                             ; 959E
    clc                             ; 959F
    adc  $02                        ; 95A0
    sta  $02                        ; 95A2
    lda  $03                        ; 95A4
    adc  $6F2C                      ; 95A6
    sta  $03                        ; 95A9
    pla                             ; 95AB
    asl  a                          ; 95AC
    rol  $6F2C                      ; 95AD
    asl  a                          ; 95B0
    rol  $6F2C                      ; 95B1
    clc                             ; 95B4
    adc  $02                        ; 95B5
    sta  $02                        ; 95B7
    lda  $03                        ; 95B9
    adc  $6F2C                      ; 95BB
    sta  $03                        ; 95BE
    lda  $6F29                      ; 95C0
    sec                             ; 95C3
    sbc  #$01                       ; 95C4
    asl  a                          ; 95C6
    tay                             ; 95C7
    jsr  FarRead_Text               ; 95C8
    sta  $6F2C                      ; 95CB
    iny                             ; 95CE
    jsr  FarRead_Text               ; 95CF
    sta  $6F2D                      ; 95D2
    rts                             ; 95D5

; tiles A, A+1, A+2 at PPU $0F:$0E
QueueTiles3:
    pha                             ; 95D6
    ldx  #$01                       ; 95D7
    lda  #$03                       ; 95D9
    sta  vram_queue,x               ; 95DB
    inx                             ; 95DE
    lda  $0F                        ; 95DF
    sta  vram_queue,x               ; 95E1
    inx                             ; 95E4
    lda  $0E                        ; 95E5
    sta  vram_queue,x               ; 95E7
    inx                             ; 95EA
    pla                             ; 95EB
    sta  vram_queue,x               ; 95EC
    inx                             ; 95EF
    clc                             ; 95F0
    adc  #$01                       ; 95F1
    sta  vram_queue,x               ; 95F3
    inx                             ; 95F6
    clc                             ; 95F7
    adc  #$01                       ; 95F8
    sta  vram_queue,x               ; 95FA
    lda  #$01                       ; 95FD
    sta  vram_queue                 ; 95FF
    lda  #$FF                       ; 9602
    sta  zp_vram_queue_on           ; 9604
    jsr  WaitNMI                    ; 9606
    rts                             ; 9609

LoadMateria:
    lda  #$05                       ; 960A
    sta  $0141                      ; 960C
    lda  zp_cur_bank                ; 960F
    sta  $0149                      ; 9611
    lda  #$80                       ; 9614
    sta  $03                        ; 9616
    lda  #$14                       ; 9618
    sta  $02                        ; 961A
    ldy  #$00                       ; 961C
    jsr  FarRead_Text               ; 961E
    pha                             ; 9621
    iny                             ; 9622
    jsr  FarRead_Text               ; 9623
    sta  $03                        ; 9626
    pla                             ; 9628
    sta  $02                        ; 9629
    lda  #$00                       ; 962B
    sta  $6F25                      ; 962D
    lda  sel_id                     ; 9630
    sec                             ; 9633
    sbc  #$01                       ; 9634
    asl  a                          ; 9636
    rol  $6F25                      ; 9637
    asl  a                          ; 963A
    rol  $6F25                      ; 963B
    asl  a                          ; 963E
    rol  $6F25                      ; 963F
    asl  a                          ; 9642
    rol  $6F25                      ; 9643
    clc                             ; 9646
    adc  $02                        ; 9647
    sta  $02                        ; 9649
    lda  $03                        ; 964B
    adc  $6F25                      ; 964D
    sta  $03                        ; 9650
    ldy  sel_id                     ; 9652
    lda  weapon_use_hi+99,y         ; 9655
    and  #$7F                       ; 9658
    sta  $6F25                      ; 965A
    lda  materia_level+6,y          ; 965D
    sta  $6F26                      ; 9660
    lda  materia_exp_lo+6,y         ; 9663
    sta  $6F27                      ; 9666
    lda  $6F25                      ; 9669
    sec                             ; 966C
    sbc  #$01                       ; 966D
    asl  a                          ; 966F
    tay                             ; 9670
    jsr  FarRead_Text               ; 9671
    sta  $6F28                      ; 9674
    iny                             ; 9677
    jsr  FarRead_Text               ; 9678
    sta  $6F29                      ; 967B
    lda  #$80                       ; 967E
    sta  $03                        ; 9680
    lda  #$16                       ; 9682
    sta  $02                        ; 9684
    ldy  #$00                       ; 9686
    jsr  FarRead_Text               ; 9688
    pha                             ; 968B
    iny                             ; 968C
    jsr  FarRead_Text               ; 968D
    sta  $03                        ; 9690
    pla                             ; 9692
    sta  $02                        ; 9693
    lda  #$00                       ; 9695
    sta  $6F2A                      ; 9697
    lda  sel_id                     ; 969A
    sec                             ; 969D
    sbc  #$01                       ; 969E
    asl  a                          ; 96A0
    rol  $6F2A                      ; 96A1
    asl  a                          ; 96A4
    rol  $6F2A                      ; 96A5
    asl  a                          ; 96A8
    rol  $6F2A                      ; 96A9
    clc                             ; 96AC
    adc  $02                        ; 96AD
    sta  $02                        ; 96AF
    lda  $03                        ; 96B1
    adc  $6F2A                      ; 96B3
    sta  $03                        ; 96B6
    lda  $6F25                      ; 96B8
    sec                             ; 96BB
    sbc  #$01                       ; 96BC
    tay                             ; 96BE
    jsr  FarRead_Text               ; 96BF
    sta  $6F2A                      ; 96C2
    rts                             ; 96C5

WaitButtonPress:
    jsr  WaitNMI                    ; 96C6
    lda  zp_joy_new                 ; 96C9
    beq  WaitButtonPress            ; 96CB
    rts                             ; 96CD

QueueTile3Times:
    pha                             ; 96CE
    ldx  #$01                       ; 96CF
    lda  #$03                       ; 96D1
    sta  vram_queue,x               ; 96D3
    inx                             ; 96D6
    lda  $0F                        ; 96D7
    sta  vram_queue,x               ; 96D9
    inx                             ; 96DC
    lda  $0E                        ; 96DD
    sta  vram_queue,x               ; 96DF
    inx                             ; 96E2
    pla                             ; 96E3
    sta  vram_queue,x               ; 96E4
    inx                             ; 96E7
    sta  vram_queue,x               ; 96E8
    inx                             ; 96EB
    sta  vram_queue,x               ; 96EC
    lda  #$01                       ; 96EF
    sta  vram_queue                 ; 96F1
    lda  #$FF                       ; 96F4
    sta  zp_vram_queue_on           ; 96F6
    jsr  WaitNMI                    ; 96F8
    rts                             ; 96FB

; bank 0E entry 8009 (00:F463 CallTitle)
TitleScreen:
    jsr  HideSprites                ; 96FC
    jsr  WaitNMI                    ; 96FF
    lda  #$07                       ; 9702
    sta  $A9                        ; 9704
    jsr  LoadFullScreen                    ; 9706
; LDA #1 JSR DE05: title music (song 1); patched copies play any song/effect (check_audio_nestopia.py)
TitleSong:
    lda  #$01                       ; 9709
    jsr  PlaySongJmp                    ; 970B
    jsr  WaitNMI                    ; 970E
    jsr  ScreenOnReset                    ; 9711
    lda  #$00                       ; 9714
    sta  $EA                        ; 9716
TitleSong_Loop:
    jsr  TitleCursor                    ; 9718
    lda  #$00                       ; 971B
    sta  $DB                        ; 971D
    sta  $DC                        ; 971F
TitleSong_Loop2:
    jsr  BlinkCursor                ; 9721
    jsr  WaitNMI                    ; 9724
    ldx  #$08                       ; 9727
    lda  zp_joy_new                 ; 9729
@loop:
    lsr  a                          ; 972B
    bcs  @skip                      ; 972C
    dex                             ; 972E
    bne  @loop                      ; 972F
    beq  TitleSong_Loop2                      ; 9731
@skip:
    dex                             ; 9733
    txa                             ; 9734
    asl  a                          ; 9735
    tax                             ; 9736
    lda  TitleSongTable,x                    ; 9737
    sta  $02                        ; 973A
    inx                             ; 973C
    lda  TitleSongTable,x                    ; 973D
    sta  $03                        ; 9740
    jmp  ($02)                      ; 9742

TitleSongTable:
    .word TitleSongTable_00, TitleSongTable_01, TitleSongTable_01, TitleSongTable_00                                ; 9745
    .word TitleSongTable_04, TitleSongTable_04, TitleSongTable_01, TitleSongTable_01                                ; 974D
TitleSongTable_01:
    jmp  TitleSong_Loop2                      ; 9755

TitleSongTable_04:
    lda  $EA                        ; 9758
    eor  #$01                       ; 975A
    sta  $EA                        ; 975C
    jmp  TitleSong_Loop                      ; 975E

TitleSongTable_00:
    jsr  StopSoundJmp                    ; 9761
    jsr  WaitNMI                    ; 9764
    jsr  TitleFadeOut                    ; 9767
    jmp  StopSoundJmp_Tail                      ; 976A

ScreenOnReset:
    lda  #$00                       ; 976D
    sta  PPUSCROLL                  ; 976F
    sta  PPUSCROLL                  ; 9772
    sta  PPUADDR                    ; 9775
    sta  PPUADDR                    ; 9778
    sta  zp_scroll_x                ; 977B
    sta  zp_scroll_y                ; 977D
    lda  #$88                       ; 977F
    sta  PPUCTRL                    ; 9781
    sta  zp_ppuctrl                 ; 9784
    lda  #$1E                       ; 9786
    sta  PPUMASK                    ; 9788
    sta  zp_ppumask                 ; 978B
    lda  zp_cur_bank                ; 978D
    ora  #$80                       ; 978F
    sta  zp_cur_bank                ; 9791
    sta  M163_PRGLO                 ; 9793
    jsr  WaitNMI                    ; 9796
    jsr  FadeInSteps                ; 9799
    jsr  WaitNMI                    ; 979C
    rts                             ; 979F

TitleFadeOut:
    jsr  WaitNMI                    ; 97A0
    jsr  FadeOutSteps               ; 97A3
    jsr  HideSprites                ; 97A6
    jsr  WaitNMI                    ; 97A9
    lda  #$06                       ; 97AC
    sta  zp_ppumask                 ; 97AE
    lda  zp_cur_bank                ; 97B0
    and  #$7F                       ; 97B2
    sta  zp_cur_bank                ; 97B4
    sta  M163_PRGLO                 ; 97B6
    jsr  WaitNMI                    ; 97B9
    rts                             ; 97BC

TitleCursor:
    lda  $EA                        ; 97BD
    asl  a                          ; 97BF
    tax                             ; 97C0
    lda  TitleCursorPos,x                    ; 97C1
    sta  zp_sprite_x                ; 97C4
    inx                             ; 97C6
    lda  TitleCursorPos,x                    ; 97C7
    sta  zp_battle_cursor_y         ; 97CA
    ldx  #$F0                       ; 97CC
    lda  #$BF                       ; 97CE
    jsr  DrawSprite2x2              ; 97D0
    rts                             ; 97D3

; by title choice $EA 0-1: (x, y) of the hand cursor: A0 A8, A0 C0
TitleCursorPos:
    .byte $A0,$A8                                               ; 97D4 choice 0
    .byte $A0,$C0                                               ; 97D6 choice 1
; 0-ended
ShopItemStock:
    .byte $01,$02,$03,$05,$06,$08,$0A,$0B,$00                       ; 97D8
; by 6F18
ShopDispatch:
    lda  $6F18                      ; 97E1
    beq  @skip4                     ; 97E4
    cmp  #$01                       ; 97E6
    beq  @skip                      ; 97E8
    cmp  #$02                       ; 97EA
    beq  @skip2                     ; 97EC
    cmp  #$03                       ; 97EE
    beq  @skip3                     ; 97F0
@skip:
    jmp  ItemSellPrice_Tail                      ; 97F2

@skip2:
    jmp  MenuDrawGil_Tail2                      ; 97F5

@skip3:
    jmp  DrawWeaponPower_Tail                      ; 97F8

@skip4:
    jsr  HideSprites                ; 97FB
    jsr  WaitNMI                    ; 97FE
    lda  #$06                       ; 9801
    sta  $A9                        ; 9803
    jsr  LoadFullScreen                    ; 9805
    lda  #$03                       ; 9808
    sta  $0618                      ; 980A
    lda  #$02                       ; 980D
    sta  $0619                      ; 980F
    jsr  LoadFontTiles                    ; 9812
    jsr  UploadHandCursorAt1000c                    ; 9815
    jsr  ShopDrawGil                    ; 9818
    lda  #$00                       ; 981B
    sta  $6F42                      ; 981D
    jsr  ShopModeCursor                    ; 9820
    jsr  ScreenOn                   ; 9823
    jsr  ClearDBDC                    ; 9826
    jsr  ScreenOff                  ; 9829
    jmp  StopSoundJmp_Tail                      ; 982C

ClearDBDC:
    lda  #$00                       ; 982F
    sta  $DB                        ; 9831
    sta  $DC                        ; 9833
ClearDBDC_Loop:
    jsr  BlinkCursor                ; 9835
    jsr  WaitNMI                    ; 9838
    ldx  #$08                       ; 983B
    lda  zp_joy_new                 ; 983D
@loop:
    lsr  a                          ; 983F
    bcs  @skip                      ; 9840
    dex                             ; 9842
    bne  @loop                      ; 9843
    beq  ClearDBDC_Loop                      ; 9845
@skip:
    dex                             ; 9847
    txa                             ; 9848
    asl  a                          ; 9849
    tax                             ; 984A
    lda  ClearDBDCTable,x                    ; 984B
    sta  $02                        ; 984E
    inx                             ; 9850
    lda  ClearDBDCTable,x                    ; 9851
    sta  $03                        ; 9854
    jmp  ($02)                      ; 9856

ClearDBDCTable:
    .word ClearDBDCTable_00, ClearDBDCTable_01, ClearDBDCTable_02, ClearDBDCTable_02                                ; 9859
    .word ClearDBDCTable_02, ClearDBDCTable_02, ClearDBDCTable_06, ClearDBDCTable_06                                ; 9861
ClearDBDCTable_01:
    clc                             ; 9869
    rts                             ; 986A

ClearDBDCTable_02:
    jmp  ClearDBDC_Loop                      ; 986B

ClearDBDCTable_06:
    lda  $6F42                      ; 986E
    eor  #$01                       ; 9871
    sta  $6F42                      ; 9873
    jsr  ShopModeCursor                    ; 9876
    jmp  ClearDBDC                    ; 9879

ClearDBDCTable_00:
    jsr  ShopBuildList                    ; 987C
    lda  #$00                       ; 987F
    sta  $0613                      ; 9881
    jsr  ShopDrawList                    ; 9884
    lda  #$00                       ; 9887
    sta  $6F43                      ; 9889
    jsr  ItemCursor                    ; 988C
    jsr  DrawItemInfo                    ; 988F
ClearDBDC_Loop2:
    lda  #$00                       ; 9892
    sta  $DB                        ; 9894
    sta  $DC                        ; 9896
ClearDBDC_Loop3:
    jsr  BlinkCursor                ; 9898
    jsr  WaitNMI                    ; 989B
    ldx  #$08                       ; 989E
    lda  zp_joy_new                 ; 98A0
@loop:
    lsr  a                          ; 98A2
    bcs  @skip                      ; 98A3
    dex                             ; 98A5
    bne  @loop                      ; 98A6
    beq  ClearDBDC_Loop3                      ; 98A8
@skip:
    dex                             ; 98AA
    txa                             ; 98AB
    asl  a                          ; 98AC
    tax                             ; 98AD
    lda  ClearDBDCTable2,x                    ; 98AE
    sta  $02                        ; 98B1
    inx                             ; 98B3
    lda  ClearDBDCTable2,x                    ; 98B4
    sta  $03                        ; 98B7
    jmp  ($02)                      ; 98B9

ClearDBDCTable2:
    .word ClearDBDCTable2_00, ClearDBDCTable2_01, ClearDBDCTable2_02, ClearDBDCTable2_02                                ; 98BC
    .word ClearDBDCTable2_04, ClearDBDCTable2_05, ClearDBDCTable2_06, ClearDBDCTable2_07                                ; 98C4
ClearDBDCTable2_01:
    jsr  HideCursorSprites                    ; 98CC
    jsr  ClearItemArea                    ; 98CF
    jsr  QueueItemDivider                    ; 98D2
    jsr  ClearItemInfo                    ; 98D5
    jsr  ShopModeCursor                    ; 98D8
    jmp  ClearDBDC                    ; 98DB

ClearDBDCTable2_02:
    jmp  ClearDBDC_Loop3                      ; 98DE

ClearDBDCTable2_04:
    lda  $0615                      ; 98E1
    cmp  #$02                       ; 98E4
    bcc  ClearDBDC_Loop3                      ; 98E6
    ldx  $6F43                      ; 98E8
    dex                             ; 98EB
    bpl  ClearDBDC_Loop4                      ; 98EC
    ldx  $0615                      ; 98EE
    dex                             ; 98F1
ClearDBDC_Loop4:
    stx  $6F43                      ; 98F2
    jsr  ItemCursor                    ; 98F5
    jsr  ClearItemInfo                    ; 98F8
    jsr  DrawItemInfo                    ; 98FB
    jmp  ClearDBDC_Loop2                      ; 98FE

ClearDBDCTable2_05:
    lda  $0615                      ; 9901
    cmp  #$02                       ; 9904
    bcc  ClearDBDC_Loop3                      ; 9906
    ldx  $6F43                      ; 9908
    inx                             ; 990B
    cpx  $0615                      ; 990C
    bcc  ClearDBDC_Loop4                      ; 990F
    ldx  #$00                       ; 9911
    beq  ClearDBDC_Loop4                      ; 9913
ClearDBDCTable2_06:
    lda  $0614                      ; 9915
    cmp  #$02                       ; 9918
    bcc  ClearDBDC_Skip                      ; 991A
    ldx  $0613                      ; 991C
    dex                             ; 991F
    bpl  ClearDBDC_Loop5                      ; 9920
    ldx  $0614                      ; 9922
    dex                             ; 9925
ClearDBDC_Loop5:
    stx  $0613                      ; 9926
    jsr  HideCursorSprites                    ; 9929
    jsr  ClearItemArea                    ; 992C
    jsr  QueueItemDivider                    ; 992F
    jsr  ClearItemInfo                    ; 9932
    jsr  ShopDrawList                    ; 9935
    lda  #$00                       ; 9938
    sta  $6F43                      ; 993A
    jsr  ItemCursor                    ; 993D
    jsr  DrawItemInfo                    ; 9940
    jmp  ClearDBDC_Loop2                      ; 9943

ClearDBDCTable2_07:
    lda  $0614                      ; 9946
    cmp  #$02                       ; 9949
    bcc  ClearDBDC_Skip                      ; 994B
    ldx  $0613                      ; 994D
    inx                             ; 9950
    cpx  $0614                      ; 9951
    bcc  ClearDBDC_Loop5                      ; 9954
    ldx  #$00                       ; 9956
    beq  ClearDBDC_Loop5                      ; 9958
ClearDBDC_Skip:
    jmp  ClearDBDC_Loop3                      ; 995A

ClearDBDCTable2_00:
    jsr  ItemPageBase                    ; 995D
    clc                             ; 9960
    adc  $6F43                      ; 9961
    tax                             ; 9964
    lda  $0645,x                    ; 9965
    beq  @skip                      ; 9968
    sta  sel_id                     ; 996A
    jsr  ShopItemAction                    ; 996D
@skip:
    jmp  ClearDBDC_Loop3                      ; 9970

ShopItemAction:
    lda  $6F42                      ; 9973
    beq  @skip                      ; 9976
    jsr  ShopSellOffer                    ; 9978
    bcs  @skip2                     ; 997B
@loop:
    jsr  ClearItemInfo                    ; 997D
    jsr  DrawItemInfo                    ; 9980
    rts                             ; 9983

@skip:
    jsr  ShopBuyOffer                    ; 9984
    bcc  @loop                      ; 9987
@skip2:
    jsr  ShopBuildList                    ; 9989
    jsr  HideCursorSprites                    ; 998C
    jsr  ClearItemArea                    ; 998F
    jsr  QueueItemDivider                    ; 9992
    jsr  ClearItemInfo                    ; 9995
    lda  $0613                      ; 9998
    beq  @skip3                     ; 999B
    cmp  $0614                      ; 999D
    bcc  @skip3                     ; 99A0
    dec  $0613                      ; 99A2
    jsr  ShopDrawList                    ; 99A5
    lda  $0615                      ; 99A8
    sec                             ; 99AB
    sbc  #$01                       ; 99AC
    sta  $6F43                      ; 99AE
    jsr  ItemCursor                    ; 99B1
    jsr  DrawItemInfo                    ; 99B4
    rts                             ; 99B7

@skip3:
    jsr  ShopDrawList                    ; 99B8
    lda  $6F43                      ; 99BB
    beq  @skip4                     ; 99BE
    cmp  $0615                      ; 99C0
    bcc  @skip4                     ; 99C3
    dec  $6F43                      ; 99C5
@skip4:
    jsr  ItemCursor                    ; 99C8
    jsr  DrawItemInfo                    ; 99CB
    rts                             ; 99CE

ShopSellOffer:
    lda  #$00                       ; 99CF
    sta  $6A                        ; 99D1
    lda  #$38                       ; 99D3
    sta  $69                        ; 99D5
    jsr  ClearItemInfo                    ; 99D7
    jsr  ItemDescription                    ; 99DA
    lda  sel_id                     ; 99DD
    jsr  ItemPrice                  ; 99E0
    lda  zp_num_lo                  ; 99E3
    sta  $6F25                      ; 99E5
    sta  $6F27                      ; 99E8
    lda  zp_num_mid                 ; 99EB
    sta  $6F26                      ; 99ED
    sta  $6F28                      ; 99F0
    lda  #$00                       ; 99F3
    sta  $6F29                      ; 99F5
    lda  #$01                       ; 99F8
    sta  $6F19                      ; 99FA
    jsr  ShopDrawCount                    ; 99FD
ShopSellOffer_Loop:
    jsr  WaitNMI                    ; 9A00
    ldx  #$08                       ; 9A03
    lda  zp_joy_new                 ; 9A05
@loop:
    lsr  a                          ; 9A07
    bcs  @skip                      ; 9A08
    dex                             ; 9A0A
    bne  @loop                      ; 9A0B
    beq  ShopSellOffer_Loop                      ; 9A0D
@skip:
    dex                             ; 9A0F
    txa                             ; 9A10
    asl  a                          ; 9A11
    tax                             ; 9A12
    lda  ShopSellOfferTable,x                    ; 9A13
    sta  $02                        ; 9A16
    inx                             ; 9A18
    lda  ShopSellOfferTable,x                    ; 9A19
    sta  $03                        ; 9A1C
    jmp  ($02)                      ; 9A1E

ShopSellOfferTable:
    .word ShopSellOfferTable_00, ShopSellOfferTable_01, ShopSellOfferTable_02, ShopSellOfferTable_02                                ; 9A21
    .word ShopSellOfferTable_04, ShopSellOfferTable_05, ShopSellOfferTable_05, ShopSellOfferTable_04                                ; 9A29
ShopSellOfferTable_00:
    jsr  SellAddGil                 ; 9A31
    sec                             ; 9A34
    rts                             ; 9A35

ShopSellOfferTable_01:
    clc                             ; 9A36
    rts                             ; 9A37

ShopSellOfferTable_02:
    jmp  ShopSellOffer_Loop                      ; 9A38

ShopSellOfferTable_05:
    ldx  $6F19                      ; 9A3B
    dex                             ; 9A3E
    beq  ShopSellOffer_Loop                      ; 9A3F
    stx  $6F19                      ; 9A41
    jsr  ShopSubPrice                    ; 9A44
    jsr  ShopDrawCount                    ; 9A47
    jmp  ShopSellOffer_Loop                      ; 9A4A

ShopSellOfferTable_04:
    ldx  sel_id                     ; 9A4D
    lda  char_maxhp_hi+6,x          ; 9A50
    cmp  $6F19                      ; 9A53
    bcc  ShopSellOffer_Loop                      ; 9A56
    beq  ShopSellOffer_Loop                      ; 9A58
    inc  $6F19                      ; 9A5A
    jsr  ShopAddPrice                    ; 9A5D
    jsr  ShopDrawCount                    ; 9A60
    jmp  ShopSellOffer_Loop                      ; 9A63

; adds the sale to gil without a clamp
SellAddGil:
    lda  gil                        ; 9A66
    clc                             ; 9A69
    adc  $6F27                      ; 9A6A
    sta  gil                        ; 9A6D
    lda  gil+1                      ; 9A70
    adc  $6F28                      ; 9A73
    sta  gil+1                      ; 9A76
    lda  gil+2                      ; 9A79
    adc  $6F29                      ; 9A7C
    sta  gil+2                      ; 9A7F
    lda  #$18                       ; 9A82
    jsr  Far_PlaySfx                ; 9A84
    jsr  WaitNMI                    ; 9A87
    jsr  ShopDrawGil                    ; 9A8A
    ldx  sel_id                     ; 9A8D
    lda  char_maxhp_hi+6,x          ; 9A90
    sec                             ; 9A93
    sbc  $6F19                      ; 9A94
    sta  char_maxhp_hi+6,x          ; 9A97
    lda  #$00                       ; 9A9A
    sta  $6A                        ; 9A9C
    lda  #$39                       ; 9A9E
    sta  $69                        ; 9AA0
    jsr  ClearItemInfo                    ; 9AA2
    jsr  ItemDescription                    ; 9AA5
    rts                             ; 9AA8

ShopAddPrice:
    lda  $6F27                      ; 9AA9
    clc                             ; 9AAC
    adc  $6F25                      ; 9AAD
    sta  $6F27                      ; 9AB0
    lda  $6F28                      ; 9AB3
    adc  $6F26                      ; 9AB6
    sta  $6F28                      ; 9AB9
    lda  $6F29                      ; 9ABC
    adc  #$00                       ; 9ABF
    sta  $6F29                      ; 9AC1
    rts                             ; 9AC4

ShopSubPrice:
    lda  $6F27                      ; 9AC5
    sec                             ; 9AC8
    sbc  $6F25                      ; 9AC9
    sta  $6F27                      ; 9ACC
    lda  $6F28                      ; 9ACF
    sbc  $6F26                      ; 9AD2
    sta  $6F28                      ; 9AD5
    lda  $6F29                      ; 9AD8
    sbc  #$00                       ; 9ADB
    sta  $6F29                      ; 9ADD
    rts                             ; 9AE0

ShopDrawCount:
    lda  #$23                       ; 9AE1
    sta  $0F                        ; 9AE3
    lda  #$56                       ; 9AE5
    sta  $0E                        ; 9AE7
    lda  #$F6                       ; 9AE9
    sta  zp_fill_tile               ; 9AEB
    lda  #$02                       ; 9AED
    sta  zp_num_width               ; 9AEF
    lda  #$01                       ; 9AF1
    sta  $0617                      ; 9AF3
    lda  $6F19                      ; 9AF6
    sta  zp_num_lo                  ; 9AF9
    lda  #$00                       ; 9AFB
    sta  zp_num_mid                 ; 9AFD
    sta  zp_num_hi                  ; 9AFF
    jsr  QueueNumber                    ; 9B01
    rts                             ; 9B04

ShopBuyOffer:
    ldx  sel_id                     ; 9B05
    lda  char_maxhp_hi+6,x          ; 9B08
    cmp  #$63                       ; 9B0B
    bcc  @skip                      ; 9B0D
    lda  #$00                       ; 9B0F
    sta  $6A                        ; 9B11
    lda  #$3A                       ; 9B13
    sta  $69                        ; 9B15
    jsr  ClearItemInfo                    ; 9B17
    jsr  ItemDescription                    ; 9B1A
    ldx  #$14                       ; 9B1D
    jsr  WaitXFrames                ; 9B1F
    clc                             ; 9B22
    rts                             ; 9B23

@skip:
    lda  sel_id                     ; 9B24
    jsr  ItemPrice                  ; 9B27
    lda  zp_num_lo                  ; 9B2A
    sta  $6F25                      ; 9B2C
    sta  $6F27                      ; 9B2F
    lda  zp_num_mid                 ; 9B32
    sta  $6F26                      ; 9B34
    sta  $6F28                      ; 9B37
    lda  #$00                       ; 9B3A
    sta  $6F29                      ; 9B3C
    jsr  GilCompare                    ; 9B3F
    bcs  @skip2                     ; 9B42
    lda  #$00                       ; 9B44
    sta  $6A                        ; 9B46
    lda  #$3B                       ; 9B48
    sta  $69                        ; 9B4A
    jsr  ClearItemInfo                    ; 9B4C
    jsr  ItemDescription                    ; 9B4F
    ldx  #$14                       ; 9B52
    jsr  WaitXFrames                ; 9B54
    clc                             ; 9B57
    rts                             ; 9B58

@skip2:
    lda  #$00                       ; 9B59
    sta  $6A                        ; 9B5B
    lda  #$37                       ; 9B5D
    sta  $69                        ; 9B5F
    jsr  ClearItemInfo                    ; 9B61
    jsr  ItemDescription                    ; 9B64
    lda  #$01                       ; 9B67
    sta  $6F19                      ; 9B69
    jsr  ShopDrawCount                    ; 9B6C
ShopBuyOffer_Loop:
    jsr  WaitNMI                    ; 9B6F
    ldx  #$08                       ; 9B72
    lda  zp_joy_new                 ; 9B74
@loop:
    lsr  a                          ; 9B76
    bcs  @skip                      ; 9B77
    dex                             ; 9B79
    bne  @loop                      ; 9B7A
    beq  ShopBuyOffer_Loop                      ; 9B7C
@skip:
    dex                             ; 9B7E
    txa                             ; 9B7F
    asl  a                          ; 9B80
    tax                             ; 9B81
    lda  ShopBuyOfferTable,x                    ; 9B82
    sta  $02                        ; 9B85
    inx                             ; 9B87
    lda  ShopBuyOfferTable,x                    ; 9B88
    sta  $03                        ; 9B8B
    jmp  ($02)                      ; 9B8D

ShopBuyOfferTable:
    .word ShopBuyOfferTable_00, ShopBuyOfferTable_01, ShopBuyOfferTable_02, ShopBuyOfferTable_02                                ; 9B90
    .word ShopBuyOfferTable_04, ShopBuyOfferTable_05, ShopBuyOfferTable_05, ShopBuyOfferTable_04                                ; 9B98
ShopBuyOfferTable_00:
    jsr  ShopPayItems                    ; 9BA0
    sec                             ; 9BA3
    rts                             ; 9BA4

ShopBuyOfferTable_01:
    clc                             ; 9BA5
    rts                             ; 9BA6

ShopBuyOfferTable_02:
    jmp  ShopBuyOffer_Loop                      ; 9BA7

ShopBuyOfferTable_05:
    ldx  $6F19                      ; 9BAA
    dex                             ; 9BAD
    beq  ShopBuyOffer_Loop                      ; 9BAE
    stx  $6F19                      ; 9BB0
    jsr  ShopSubPrice                    ; 9BB3
    jsr  ShopDrawCount                    ; 9BB6
    jmp  ShopBuyOffer_Loop                      ; 9BB9

ShopBuyOfferTable_04:
    ldx  sel_id                     ; 9BBC
    lda  char_maxhp_hi+6,x          ; 9BBF
    clc                             ; 9BC2
    adc  $6F19                      ; 9BC3
    cmp  #$63                       ; 9BC6
    bcs  ShopBuyOffer_Loop                      ; 9BC8
    jsr  ShopAddPrice                    ; 9BCA
    jsr  GilCompare                    ; 9BCD
    bcs  @skip                      ; 9BD0
    jsr  ShopSubPrice                    ; 9BD2
    jmp  ShopBuyOffer_Loop                      ; 9BD5

@skip:
    inc  $6F19                      ; 9BD8
    jsr  ShopDrawCount                    ; 9BDB
    jmp  ShopBuyOffer_Loop                      ; 9BDE

ShopPayItems:
    lda  gil                        ; 9BE1
    sec                             ; 9BE4
    sbc  $6F27                      ; 9BE5
    sta  gil                        ; 9BE8
    lda  gil+1                      ; 9BEB
    sbc  $6F28                      ; 9BEE
    sta  gil+1                      ; 9BF1
    lda  gil+2                      ; 9BF4
    sbc  $6F29                      ; 9BF7
    sta  gil+2                      ; 9BFA
    lda  #$18                       ; 9BFD
    jsr  Far_PlaySfx                ; 9BFF
    jsr  WaitNMI                    ; 9C02
    jsr  ShopDrawGil                    ; 9C05
    ldx  sel_id                     ; 9C08
    lda  char_maxhp_hi+6,x          ; 9C0B
    clc                             ; 9C0E
    adc  $6F19                      ; 9C0F
    sta  char_maxhp_hi+6,x          ; 9C12
    lda  #$00                       ; 9C15
    sta  $6A                        ; 9C17
    lda  #$39                       ; 9C19
    sta  $69                        ; 9C1B
    jsr  ClearItemInfo                    ; 9C1D
    jsr  ItemDescription                    ; 9C20
    rts                             ; 9C23

GilCompare:
    lda  gil                        ; 9C24
    sec                             ; 9C27
    sbc  $6F27                      ; 9C28
    lda  gil+1                      ; 9C2B
    sbc  $6F28                      ; 9C2E
    lda  gil+2                      ; 9C31
    sbc  $6F29                      ; 9C34
    rts                             ; 9C37

ShopDrawGil:
    lda  #$20                       ; 9C38
    sta  $0F                        ; 9C3A
    lda  #$78                       ; 9C3C
    sta  $0E                        ; 9C3E
    lda  #$06                       ; 9C40
    sta  zp_num_width               ; 9C42
    lda  #$00                       ; 9C44
    sta  $0617                      ; 9C46
    lda  #$05                       ; 9C49
    sta  zp_fill_tile               ; 9C4B
    lda  gil                        ; 9C4D
    sta  zp_num_lo                  ; 9C50
    lda  gil+1                      ; 9C52
    sta  zp_num_mid                 ; 9C55
    lda  gil+2                      ; 9C57
    sta  zp_num_hi                  ; 9C5A
    jsr  QueueNumber                    ; 9C5C
    rts                             ; 9C5F

ShopModeCursor:
    lda  $6F42                      ; 9C60
    asl  a                          ; 9C63
    tax                             ; 9C64
    lda  ShopModeCursorPos,x                    ; 9C65
    sta  zp_sprite_x                ; 9C68
    inx                             ; 9C6A
    lda  ShopModeCursorPos,x                    ; 9C6B
    sta  zp_battle_cursor_y         ; 9C6E
    ldx  #$F0                       ; 9C70
    lda  #$00                       ; 9C72
    jsr  DrawSprite2x2              ; 9C74
    rts                             ; 9C77

; by shop mode $6F42 0-1: (x, y) of the hand cursor: 18 10, 40 10
ShopModeCursorPos:
    .byte $18,$10                                               ; 9C78 mode 0
    .byte $40,$10                                               ; 9C7A mode 1
ShopBuildList:
    lda  $6F42                      ; 9C7C
    bne  @skip2                     ; 9C7F
    ldy  #$00                       ; 9C81
@loop:
    lda  ShopItemStock,y            ; 9C83
    beq  @skip                      ; 9C86
    sta  $0645,y                    ; 9C88
    iny                             ; 9C8B
    bne  @loop                      ; 9C8C
@skip:
    jmp  @skip4                     ; 9C8E

@skip2:
    ldx  #$01                       ; 9C91
    ldy  #$00                       ; 9C93
@loop2:
    lda  char_maxhp_hi+6,x          ; 9C95
    beq  @skip3                     ; 9C98
    txa                             ; 9C9A
    sta  $0645,y                    ; 9C9B
    iny                             ; 9C9E
@skip3:
    inx                             ; 9C9F
    cpx  #$12                       ; 9CA0
    bne  @loop2                     ; 9CA2
@skip4:
    tya                             ; 9CA4
    bne  @skip5                     ; 9CA5
    lda  #$00                       ; 9CA7
    sta  $0645                      ; 9CA9
    lda  #$01                       ; 9CAC
    sta  $0616                      ; 9CAE
    sta  $0614                      ; 9CB1
    rts                             ; 9CB4

@skip5:
    sta  $0616                      ; 9CB5
    ldx  #$01                       ; 9CB8
    sec                             ; 9CBA
@loop3:
    sbc  #$06                       ; 9CBB
    bcc  @skip6                     ; 9CBD
    beq  @skip6                     ; 9CBF
    inx                             ; 9CC1
    bne  @loop3                     ; 9CC2
@skip6:
    stx  $0614                      ; 9CC4
    rts                             ; 9CC7

ShopDrawList:
    lda  #$03                       ; 9CC8
    sta  $0A                        ; 9CCA
    lda  #$00                       ; 9CCC
    sta  $09                        ; 9CCE
    lda  #$00                       ; 9CD0
    sta  $97                        ; 9CD2
@loop:
    jsr  ShopDrawRow                    ; 9CD4
    inc  $97                        ; 9CD7
    jsr  ItemPageBase                    ; 9CD9
    clc                             ; 9CDC
    adc  $97                        ; 9CDD
    cmp  $0616                      ; 9CDF
    bcs  @skip                      ; 9CE2
    lda  $97                        ; 9CE4
    cmp  #$06                       ; 9CE6
    bcc  @loop                      ; 9CE8
@skip:
    lda  $97                        ; 9CEA
    sta  $0615                      ; 9CEC
    jsr  DrawItemPageNo                    ; 9CEF
    rts                             ; 9CF2

ShopDrawRow:
    lda  $97                        ; 9CF3
    asl  a                          ; 9CF5
    tax                             ; 9CF6
    lda  ItemRowAddrs,x                    ; 9CF7
    sta  $0F                        ; 9CFA
    inx                             ; 9CFC
    lda  ItemRowAddrs,x                    ; 9CFD
    sta  $0E                        ; 9D00
    lda  #$08                       ; 9D02
    sta  $6A                        ; 9D04
    jsr  ItemPageBase                    ; 9D06
    clc                             ; 9D09
    adc  $97                        ; 9D0A
    tax                             ; 9D0C
    lda  $0645,x                    ; 9D0D
    pha                             ; 9D10
    sta  $69                        ; 9D11
    jsr  MenuString                 ; 9D13
    jsr  WaitNMI                    ; 9D16
    pla                             ; 9D19
    beq  @done                      ; 9D1A
    pha                             ; 9D1C
    pha                             ; 9D1D
    lda  $97                        ; 9D1E
    asl  a                          ; 9D20
    tax                             ; 9D21
    lda  ShopRowAddrs,x                    ; 9D22
    sta  $0F                        ; 9D25
    inx                             ; 9D27
    lda  ShopRowAddrs,x                    ; 9D28
    sta  $0E                        ; 9D2B
    lda  #$F6                       ; 9D2D
    sta  zp_fill_tile               ; 9D2F
    lda  #$02                       ; 9D31
    sta  zp_num_width               ; 9D33
    lda  #$01                       ; 9D35
    sta  $0617                      ; 9D37
    pla                             ; 9D3A
    tax                             ; 9D3B
    lda  char_maxhp_hi+6,x          ; 9D3C
    sta  zp_num_lo                  ; 9D3F
    lda  #$00                       ; 9D41
    sta  zp_num_mid                 ; 9D43
    sta  zp_num_hi                  ; 9D45
    jsr  QueueNumber                    ; 9D47
    lda  $0E                        ; 9D4A
    clc                             ; 9D4C
    adc  #$05                       ; 9D4D
    sta  $0E                        ; 9D4F
    lda  $0F                        ; 9D51
    adc  #$00                       ; 9D53
    sta  $0F                        ; 9D55
    lda  #$05                       ; 9D57
    sta  zp_fill_tile               ; 9D59
    lda  #$04                       ; 9D5B
    sta  zp_num_width               ; 9D5D
    lda  #$00                       ; 9D5F
    sta  $0617                      ; 9D61
    pla                             ; 9D64
    jsr  ItemPrice                  ; 9D65
    lda  #$00                       ; 9D68
    sta  zp_num_hi                  ; 9D6A
    jsr  QueueNumber                    ; 9D6C
    rts                             ; 9D6F

@done:
    rts                             ; 9D70

; A=id -> 8E/8F; sell byte or x10
ItemPrice:
    tax                             ; 9D71
    lda  ItemPrices,x               ; 9D72
    sta  zp_num_lo                  ; 9D75
    lda  #$00                       ; 9D77
    sta  zp_num_mid                 ; 9D79
    lda  $6F42                      ; 9D7B
    bne  @done                      ; 9D7E
    asl  zp_num_lo                  ; 9D80
    rol  zp_num_mid                 ; 9D82
    lda  zp_num_mid                 ; 9D84
    pha                             ; 9D86
    lda  zp_num_lo                  ; 9D87
    pha                             ; 9D89
    asl  zp_num_lo                  ; 9D8A
    rol  zp_num_mid                 ; 9D8C
    asl  zp_num_lo                  ; 9D8E
    rol  zp_num_mid                 ; 9D90
    pla                             ; 9D92
    clc                             ; 9D93
    adc  zp_num_lo                  ; 9D94
    sta  zp_num_lo                  ; 9D96
    pla                             ; 9D98
    adc  zp_num_mid                 ; 9D99
    sta  zp_num_mid                 ; 9D9B
@done:
    rts                             ; 9D9D

; by shop row $97 0-5: nametable address (hi, lo) of the price; row 5's low byte is ItemPrices' first byte (53: 2253)
ShopRowAddrs:
    .byte $21,$13                                               ; 9D9E row 0
    .byte $21,$53                                               ; 9DA0 row 1
    .byte $21,$93                                               ; 9DA2 row 2
    .byte $21,$D3                                               ; 9DA4 row 3
    .byte $22,$13                                               ; 9DA6 row 4
    .byte $22                                                   ; 9DA8 row 5 (hi; lo = ItemPrices+0)
; indexed by item id
ItemPrices:
    .byte $53                                                       ; 9DA9
; sell price by item id 1-17 (buy = 10x); read at 9D72
ItemSellPrice:
    .byte $0A,$19,$0F,$14,$28,$4B,$32,$19,$32,$4B,$1E,$32,$32,$32,$32,$32; 9DAA
    .byte $32,$C3,$9D,$C6,$9D,$CA,$9D,$CD,$9D,$36,$37,$00,$71,$72,$73,$00; 9DBA
    .byte $62,$63,$00,$36,$37,$38,$39,$00                           ; 9DCA
; by equipment type $6FCA 0-3: the count array less one (counts are by id from 1), for the buy offer's EquipCountCheck
EquipCountsBuy:
    .word helmets-1, armors-1, arms-1, accessories-1                ; 9DD2
    .byte $01,$38,$01,$81,$01,$6A,$01,$3B                           ; 9DDA unused: EquipTypeIdRanges' first four pairs
ItemSellPrice_Tail:
    jsr  HideSprites                ; 9DE2
    jsr  WaitNMI                    ; 9DE5
    lda  #$08                       ; 9DE8
    sta  $A9                        ; 9DEA
    jsr  LoadFullScreen                    ; 9DEC
    lda  #$03                       ; 9DEF
    sta  $0618                      ; 9DF1
    lda  #$02                       ; 9DF4
    sta  $0619                      ; 9DF6
    jsr  LoadFontTiles                    ; 9DF9
    jsr  UploadHandCursorAt1000c                    ; 9DFC
    jsr  ShopDrawGil                    ; 9DFF
    lda  #$00                       ; 9E02
    sta  $6F42                      ; 9E04
    jsr  ShopModeCursor                    ; 9E07
    jsr  ScreenOn                   ; 9E0A
    jsr  ClearDBDC2                    ; 9E0D
    jsr  ScreenOff                  ; 9E10
    jmp  StopSoundJmp_Tail                      ; 9E13

ClearDBDC2:
    lda  #$00                       ; 9E16
    sta  $DB                        ; 9E18
    sta  $DC                        ; 9E1A
ClearDBDC2_Loop:
    jsr  BlinkCursor                ; 9E1C
    jsr  WaitNMI                    ; 9E1F
    ldx  #$08                       ; 9E22
    lda  zp_joy_new                 ; 9E24
@loop:
    lsr  a                          ; 9E26
    bcs  @skip                      ; 9E27
    dex                             ; 9E29
    bne  @loop                      ; 9E2A
    beq  ClearDBDC2_Loop                      ; 9E2C
@skip:
    dex                             ; 9E2E
    txa                             ; 9E2F
    asl  a                          ; 9E30
    tax                             ; 9E31
    lda  ClearDBDC2Table,x                    ; 9E32
    sta  $02                        ; 9E35
    inx                             ; 9E37
    lda  ClearDBDC2Table,x                    ; 9E38
    sta  $03                        ; 9E3B
    jmp  ($02)                      ; 9E3D

ClearDBDC2Table:
    .word ClearDBDC2Table_00, ClearDBDC2Table_01, ClearDBDC2Table_02, ClearDBDC2Table_02                                ; 9E40
    .word ClearDBDC2Table_02, ClearDBDC2Table_02, ClearDBDC2Table_06, ClearDBDC2Table_06                                ; 9E48
ClearDBDC2Table_01:
    clc                             ; 9E50
    rts                             ; 9E51

ClearDBDC2Table_02:
    jmp  ClearDBDC2_Loop                      ; 9E52

ClearDBDC2Table_06:
    lda  $6F42                      ; 9E55
    eor  #$01                       ; 9E58
    sta  $6F42                      ; 9E5A
    jsr  ShopModeCursor                    ; 9E5D
    jmp  ClearDBDC2                    ; 9E60

ClearDBDC2Table_00:
    lda  #$00                       ; 9E63
    sta  $6FCA                      ; 9E65
    jsr  EquipTypeCursor                    ; 9E68
ClearDBDC2_Loop2:
    lda  #$00                       ; 9E6B
    sta  $DB                        ; 9E6D
    sta  $DC                        ; 9E6F
ClearDBDC2_Loop3:
    jsr  BlinkCursor                ; 9E71
    jsr  WaitNMI                    ; 9E74
    ldx  #$08                       ; 9E77
    lda  zp_joy_new                 ; 9E79
@loop:
    lsr  a                          ; 9E7B
    bcs  @skip                      ; 9E7C
    dex                             ; 9E7E
    bne  @loop                      ; 9E7F
    beq  ClearDBDC2_Loop3                      ; 9E81
@skip:
    dex                             ; 9E83
    txa                             ; 9E84
    asl  a                          ; 9E85
    tax                             ; 9E86
    lda  ClearDBDC2Table2,x                    ; 9E87
    sta  $02                        ; 9E8A
    inx                             ; 9E8C
    lda  ClearDBDC2Table2,x                    ; 9E8D
    sta  $03                        ; 9E90
    jmp  ($02)                      ; 9E92

ClearDBDC2Table2:
    .word ClearDBDC2Table2_00, ClearDBDC2Table2_01, ClearDBDC2Table2_02, ClearDBDC2Table2_02                                ; 9E95
    .word ClearDBDC2Table2_02, ClearDBDC2Table2_02, ClearDBDC2Table2_06, ClearDBDC2Table2_07                                ; 9E9D
ClearDBDC2Table2_01:
    jsr  ShopModeCursor                    ; 9EA5
    jmp  ClearDBDC2                    ; 9EA8

ClearDBDC2Table2_02:
    jmp  ClearDBDC2_Loop3                      ; 9EAB

ClearDBDC2Table2_06:
    lda  $6FCA                      ; 9EAE
    jsr  PrevEquipType                    ; 9EB1
    nop                             ; 9EB4
    nop                             ; 9EB5
    sta  $6FCA                      ; 9EB6
    jsr  EquipTypeCursor                    ; 9EB9
    jmp  ClearDBDC2_Loop2                      ; 9EBC

ClearDBDC2Table2_07:
    lda  $6FCA                      ; 9EBF
    jsr  NextEquipType                    ; 9EC2
    nop                             ; 9EC5
    nop                             ; 9EC6
    sta  $6FCA                      ; 9EC7
    jsr  EquipTypeCursor                    ; 9ECA
    jmp  ClearDBDC2_Loop2                      ; 9ECD

ClearDBDC2Table2_00:
    jsr  EquipBuildList                    ; 9ED0
    lda  #$00                       ; 9ED3
    sta  $0613                      ; 9ED5
    jsr  EquipDrawList                    ; 9ED8
    lda  #$00                       ; 9EDB
    sta  $6F43                      ; 9EDD
    jsr  EquipListCursor                    ; 9EE0
    jsr  EquipDrawInfo                    ; 9EE3
ClearDBDC2_Loop4:
    lda  #$00                       ; 9EE6
    sta  $DB                        ; 9EE8
    sta  $DC                        ; 9EEA
ClearDBDC2_Loop5:
    jsr  BlinkCursor                ; 9EEC
    jsr  WaitNMI                    ; 9EEF
    ldx  #$08                       ; 9EF2
    lda  zp_joy_new                 ; 9EF4
@loop:
    lsr  a                          ; 9EF6
    bcs  @skip                      ; 9EF7
    dex                             ; 9EF9
    bne  @loop                      ; 9EFA
    beq  ClearDBDC2_Loop5                      ; 9EFC
@skip:
    dex                             ; 9EFE
    txa                             ; 9EFF
    asl  a                          ; 9F00
    tax                             ; 9F01
    lda  ClearDBDC2Table3,x                    ; 9F02
    sta  $02                        ; 9F05
    inx                             ; 9F07
    lda  ClearDBDC2Table3,x                    ; 9F08
    sta  $03                        ; 9F0B
    jmp  ($02)                      ; 9F0D

ClearDBDC2Table3:
    .word ClearDBDC2Table3_00, ClearDBDC2Table3_01, ClearDBDC2Table3_02, ClearDBDC2Table3_02                                ; 9F10
    .word ClearDBDC2Table3_04, ClearDBDC2Table3_05, ClearDBDC2Table3_06, ClearDBDC2Table3_07                                ; 9F18
ClearDBDC2Table3_01:
    jsr  HideCursorSprites                    ; 9F20
    jsr  EquipClearArea                    ; 9F23
    jsr  EquipQueueDivider                    ; 9F26
    jsr  ShopClearMsg                    ; 9F29
    jsr  EquipTypeCursor                    ; 9F2C
    jmp  ClearDBDC2_Loop2                      ; 9F2F

ClearDBDC2Table3_02:
    jmp  ClearDBDC2_Loop5                      ; 9F32

ClearDBDC2Table3_04:
    lda  $0615                      ; 9F35
    cmp  #$02                       ; 9F38
    bcc  ClearDBDC2_Loop5                      ; 9F3A
    ldx  $6F43                      ; 9F3C
    dex                             ; 9F3F
    bpl  ClearDBDC2_Loop6                      ; 9F40
    ldx  $0615                      ; 9F42
    dex                             ; 9F45
ClearDBDC2_Loop6:
    stx  $6F43                      ; 9F46
    jsr  EquipListCursor                    ; 9F49
    jsr  ShopClearMsg                    ; 9F4C
    jsr  EquipDrawInfo                    ; 9F4F
    jmp  ClearDBDC2_Loop4                      ; 9F52

ClearDBDC2Table3_05:
    lda  $0615                      ; 9F55
    cmp  #$02                       ; 9F58
    bcc  ClearDBDC2_Loop5                      ; 9F5A
    ldx  $6F43                      ; 9F5C
    inx                             ; 9F5F
    cpx  $0615                      ; 9F60
    bcc  ClearDBDC2_Loop6                      ; 9F63
    ldx  #$00                       ; 9F65
    beq  ClearDBDC2_Loop6                      ; 9F67
ClearDBDC2Table3_06:
    lda  $0614                      ; 9F69
    cmp  #$02                       ; 9F6C
    bcc  ClearDBDC2_Skip                      ; 9F6E
    ldx  $0613                      ; 9F70
    dex                             ; 9F73
    bpl  ClearDBDC2_Loop7                      ; 9F74
    ldx  $0614                      ; 9F76
    dex                             ; 9F79
ClearDBDC2_Loop7:
    stx  $0613                      ; 9F7A
    jsr  HideCursorSprites                    ; 9F7D
    jsr  EquipClearArea                    ; 9F80
    jsr  EquipQueueDivider                    ; 9F83
    jsr  ShopClearMsg                    ; 9F86
    jsr  EquipDrawList                    ; 9F89
    lda  #$00                       ; 9F8C
    sta  $6F43                      ; 9F8E
    jsr  EquipListCursor                    ; 9F91
    jsr  EquipDrawInfo                    ; 9F94
    jmp  ClearDBDC2_Loop4                      ; 9F97

ClearDBDC2Table3_07:
    lda  $0614                      ; 9F9A
    cmp  #$02                       ; 9F9D
    bcc  ClearDBDC2_Skip                      ; 9F9F
    ldx  $0613                      ; 9FA1
    inx                             ; 9FA4
    cpx  $0614                      ; 9FA5
    bcc  ClearDBDC2_Loop7                      ; 9FA8
    ldx  #$00                       ; 9FAA
    beq  ClearDBDC2_Loop7                      ; 9FAC
ClearDBDC2_Skip:
    jmp  ClearDBDC2_Loop5                      ; 9FAE

ClearDBDC2Table3_00:
    jsr  ItemPageBase                    ; 9FB1
    clc                             ; 9FB4
    adc  $6F43                      ; 9FB5
    tax                             ; 9FB8
    lda  $0645,x                    ; 9FB9
    beq  @skip                      ; 9FBC
    sta  sel_id                     ; 9FBE
    jsr  EquipShopAction                    ; 9FC1
@skip:
    jmp  ClearDBDC2_Loop5                      ; 9FC4

EquipShopAction:
    lda  $6F42                      ; 9FC7
    beq  @skip                      ; 9FCA
    jsr  EquipSellOffer                    ; 9FCC
    bcs  @skip2                     ; 9FCF
@loop:
    jsr  ShopClearMsg                    ; 9FD1
    jsr  EquipDrawInfo                    ; 9FD4
    rts                             ; 9FD7

@skip:
    jsr  EquipBuyOffer                    ; 9FD8
    bcc  @loop                      ; 9FDB
@skip2:
    jsr  EquipBuildList                    ; 9FDD
    jsr  HideCursorSprites                    ; 9FE0
    jsr  EquipClearArea                    ; 9FE3
    jsr  EquipQueueDivider                    ; 9FE6
    jsr  ShopClearMsg                    ; 9FE9
    lda  $0613                      ; 9FEC
    beq  @skip3                     ; 9FEF
    cmp  $0614                      ; 9FF1
    bcc  @skip3                     ; 9FF4
    dec  $0613                      ; 9FF6
    jsr  EquipDrawList                    ; 9FF9
    lda  $0615                      ; 9FFC
    sec                             ; 9FFF
    sbc  #$01                       ; A000
    sta  $6F43                      ; A002
    jsr  EquipListCursor                    ; A005
    jsr  EquipDrawInfo                    ; A008
    rts                             ; A00B

@skip3:
    jsr  EquipDrawList                    ; A00C
    lda  $6F43                      ; A00F
    beq  @skip4                     ; A012
    cmp  $0615                      ; A014
    bcc  @skip4                     ; A017
    dec  $6F43                      ; A019
@skip4:
    jsr  EquipListCursor                    ; A01C
    jsr  EquipDrawInfo                    ; A01F
    rts                             ; A022

EquipSellOffer:
    lda  #$00                       ; A023
    sta  $6A                        ; A025
    lda  #$38                       ; A027
    sta  $69                        ; A029
    jsr  ShopClearMsg                    ; A02B
    jsr  ShopDescription                    ; A02E
    lda  sel_id                     ; A031
    jsr  EquipPrice                 ; A034
    lda  zp_num_lo                  ; A037
    sta  $6F25                      ; A039
    sta  $6F27                      ; A03C
    lda  zp_num_mid                 ; A03F
    sta  $6F26                      ; A041
    sta  $6F28                      ; A044
    lda  #$00                       ; A047
    sta  $6F29                      ; A049
    lda  #$01                       ; A04C
    sta  $6F19                      ; A04E
    jsr  EquipDrawCount                    ; A051
EquipSellOffer_Loop:
    jsr  WaitNMI                    ; A054
    ldx  #$08                       ; A057
    lda  zp_joy_new                 ; A059
@loop:
    lsr  a                          ; A05B
    bcs  @skip                      ; A05C
    dex                             ; A05E
    bne  @loop                      ; A05F
    beq  EquipSellOffer_Loop                      ; A061
@skip:
    dex                             ; A063
    txa                             ; A064
    asl  a                          ; A065
    tax                             ; A066
    lda  EquipSellOfferTable,x                    ; A067
    sta  $02                        ; A06A
    inx                             ; A06C
    lda  EquipSellOfferTable,x                    ; A06D
    sta  $03                        ; A070
    jmp  ($02)                      ; A072

EquipSellOfferTable:
    .word EquipSellOfferTable_00, EquipSellOfferTable_01, EquipSellOfferTable_02, EquipSellOfferTable_02                                ; A075
    .word EquipSellOfferTable_04, EquipSellOfferTable_05, EquipSellOfferTable_05, EquipSellOfferTable_04                                ; A07D
EquipSellOfferTable_00:
    jsr  EquipSellGil                    ; A085
    sec                             ; A088
    rts                             ; A089

EquipSellOfferTable_01:
    clc                             ; A08A
    rts                             ; A08B

EquipSellOfferTable_02:
    jmp  EquipSellOffer_Loop                      ; A08C

EquipSellOfferTable_05:
    ldx  $6F19                      ; A08F
    dex                             ; A092
    beq  EquipSellOffer_Loop                      ; A093
    stx  $6F19                      ; A095
    jsr  ShopSubPrice                    ; A098
    jsr  EquipDrawCount                    ; A09B
    jmp  EquipSellOffer_Loop                      ; A09E

EquipSellOfferTable_04:
    lda  $6FCA                      ; A0A1
    asl  a                          ; A0A4
    tay                             ; A0A5
    lda  EquipCounts,y                    ; A0A6
    sta  $02                        ; A0A9
    iny                             ; A0AB
    lda  EquipCounts,y                    ; A0AC
    sta  $03                        ; A0AF
    ldy  sel_id                     ; A0B1
    lda  ($02),y                    ; A0B4
    cmp  $6F19                      ; A0B6
    bcc  EquipSellOffer_Loop                      ; A0B9
    beq  EquipSellOffer_Loop                      ; A0BB
    inc  $6F19                      ; A0BD
    jsr  ShopAddPrice                    ; A0C0
    jsr  EquipDrawCount                    ; A0C3
    jmp  EquipSellOffer_Loop                      ; A0C6

EquipSellGil:
    lda  gil                        ; A0C9
    clc                             ; A0CC
    adc  $6F27                      ; A0CD
    sta  gil                        ; A0D0
    lda  gil+1                      ; A0D3
    adc  $6F28                      ; A0D6
    sta  gil+1                      ; A0D9
    lda  gil+2                      ; A0DC
    adc  $6F29                      ; A0DF
    sta  gil+2                      ; A0E2
    lda  #$18                       ; A0E5
    jsr  Far_PlaySfx                ; A0E7
    jsr  WaitNMI                    ; A0EA
    jsr  ShopDrawGil                    ; A0ED
    lda  $6FCA                      ; A0F0
    asl  a                          ; A0F3
    tay                             ; A0F4
    lda  EquipCounts,y                    ; A0F5
    sta  $02                        ; A0F8
    iny                             ; A0FA
    lda  EquipCounts,y                    ; A0FB
    sta  $03                        ; A0FE
    ldy  sel_id                     ; A100
    lda  ($02),y                    ; A103
    jsr  SellUnequipWeapon                    ; A105
    nop                             ; A108
    sta  ($02),y                    ; A109
    lda  #$00                       ; A10B
    sta  $6A                        ; A10D
    lda  #$39                       ; A10F
    sta  $69                        ; A111
    jsr  ShopClearMsg                    ; A113
    jsr  ShopDescription                    ; A116
    rts                             ; A119

EquipDrawCount:
    lda  #$23                       ; A11A
    sta  $0F                        ; A11C
    lda  #$74                       ; A11E
    sta  $0E                        ; A120
    lda  #$F6                       ; A122
    sta  zp_fill_tile               ; A124
    lda  #$02                       ; A126
    sta  zp_num_width               ; A128
    lda  #$01                       ; A12A
    sta  $0617                      ; A12C
    lda  $6F19                      ; A12F
    sta  zp_num_lo                  ; A132
    lda  #$00                       ; A134
    sta  zp_num_mid                 ; A136
    sta  zp_num_hi                  ; A138
    jsr  QueueNumber                    ; A13A
    rts                             ; A13D

EquipBuyOffer:
    lda  $6FCA                      ; A13E
    asl  a                          ; A141
    tay                             ; A142
    lda  EquipCounts,y                    ; A143
    sta  $02                        ; A146
    iny                             ; A148
    lda  EquipCounts,y                    ; A149
    sta  $03                        ; A14C
    ldy  sel_id                     ; A14E
    jsr  EquipAtCap                    ; A151
    nop                             ; A154
    bcc  @skip                      ; A155
    lda  #$00                       ; A157
    sta  $6A                        ; A159
    lda  #$3A                       ; A15B
    sta  $69                        ; A15D
    jsr  ShopClearMsg                    ; A15F
    jsr  ShopDescription                    ; A162
    ldx  #$14                       ; A165
    jsr  WaitXFrames                ; A167
    clc                             ; A16A
    rts                             ; A16B

@skip:
    lda  sel_id                     ; A16C
    jsr  EquipPrice                 ; A16F
    lda  zp_num_lo                  ; A172
    sta  $6F25                      ; A174
    sta  $6F27                      ; A177
    lda  zp_num_mid                 ; A17A
    sta  $6F26                      ; A17C
    sta  $6F28                      ; A17F
    lda  #$00                       ; A182
    sta  $6F29                      ; A184
    jsr  GilCompare                    ; A187
    bcs  @skip2                     ; A18A
    lda  #$00                       ; A18C
    sta  $6A                        ; A18E
    lda  #$3B                       ; A190
    sta  $69                        ; A192
    jsr  ShopClearMsg                    ; A194
    jsr  ShopDescription                    ; A197
    ldx  #$14                       ; A19A
    jsr  WaitXFrames                ; A19C
    clc                             ; A19F
    rts                             ; A1A0

@skip2:
    lda  #$00                       ; A1A1
    sta  $6A                        ; A1A3
    lda  #$37                       ; A1A5
    sta  $69                        ; A1A7
    jsr  ShopClearMsg                    ; A1A9
    jsr  ShopDescription                    ; A1AC
    lda  #$01                       ; A1AF
    sta  $6F19                      ; A1B1
    jsr  EquipDrawCount                    ; A1B4
EquipBuyOffer_Loop:
    jsr  WaitNMI                    ; A1B7
    ldx  #$08                       ; A1BA
    lda  zp_joy_new                 ; A1BC
@loop:
    lsr  a                          ; A1BE
    bcs  @skip                      ; A1BF
    dex                             ; A1C1
    bne  @loop                      ; A1C2
    beq  EquipBuyOffer_Loop                      ; A1C4
@skip:
    dex                             ; A1C6
    txa                             ; A1C7
    asl  a                          ; A1C8
    tax                             ; A1C9
    lda  EquipBuyOfferTable,x                    ; A1CA
    sta  $02                        ; A1CD
    inx                             ; A1CF
    lda  EquipBuyOfferTable,x                    ; A1D0
    sta  $03                        ; A1D3
    jmp  ($02)                      ; A1D5

EquipBuyOfferTable:
    .word EquipBuyOfferTable_00, EquipBuyOfferTable_01, EquipBuyOfferTable_02, EquipBuyOfferTable_02                                ; A1D8
    .word EquipBuyOfferTable_04, EquipBuyOfferTable_05, EquipBuyOfferTable_05, EquipBuyOfferTable_04                                ; A1E0
EquipBuyOfferTable_00:
    jsr  EquipPayItems                    ; A1E8
    sec                             ; A1EB
    rts                             ; A1EC

EquipBuyOfferTable_01:
    clc                             ; A1ED
    rts                             ; A1EE

EquipBuyOfferTable_02:
    jmp  EquipBuyOffer_Loop                      ; A1EF

EquipBuyOfferTable_05:
    ldx  $6F19                      ; A1F2
    dex                             ; A1F5
    beq  EquipBuyOffer_Loop                      ; A1F6
    stx  $6F19                      ; A1F8
    jsr  ShopSubPrice                    ; A1FB
    jsr  EquipDrawCount                    ; A1FE
    jmp  EquipBuyOffer_Loop                      ; A201

EquipBuyOfferTable_04:
    lda  $6FCA                      ; A204
    asl  a                          ; A207
    tay                             ; A208
    lda  EquipCountsBuy,y                    ; A209
    sta  $02                        ; A20C
    iny                             ; A20E
    lda  EquipCountsBuy,y                    ; A20F
    sta  $03                        ; A212
    ldy  sel_id                     ; A214
    jsr  EquipCountCheck                    ; A217
    nop                             ; A21A
    nop                             ; A21B
    nop                             ; A21C
    nop                             ; A21D
    nop                             ; A21E
    bcs  EquipBuyOffer_Loop                      ; A21F
    jsr  ShopAddPrice                    ; A221
    jsr  GilCompare                    ; A224
    bcs  @skip                      ; A227
    jsr  ShopSubPrice                    ; A229
    jmp  EquipBuyOffer_Loop                      ; A22C

@skip:
    inc  $6F19                      ; A22F
    jsr  EquipDrawCount                    ; A232
    jmp  EquipBuyOffer_Loop                      ; A235

EquipPayItems:
    lda  gil                        ; A238
    sec                             ; A23B
    sbc  $6F27                      ; A23C
    sta  gil                        ; A23F
    lda  gil+1                      ; A242
    sbc  $6F28                      ; A245
    sta  gil+1                      ; A248
    lda  gil+2                      ; A24B
    sbc  $6F29                      ; A24E
    sta  gil+2                      ; A251
    lda  #$18                       ; A254
    jsr  Far_PlaySfx                ; A256
    jsr  WaitNMI                    ; A259
    jsr  ShopDrawGil                    ; A25C
    lda  $6FCA                      ; A25F
    asl  a                          ; A262
    tay                             ; A263
    lda  EquipCounts,y                    ; A264
    sta  $02                        ; A267
    iny                             ; A269
    lda  EquipCounts,y                    ; A26A
    sta  $03                        ; A26D
    ldy  sel_id                     ; A26F
    jsr  EquipNewCount                    ; A272
    nop                             ; A275
    nop                             ; A276
    nop                             ; A277
    sta  ($02),y                    ; A278
    lda  #$00                       ; A27A
    sta  $6A                        ; A27C
    lda  #$39                       ; A27E
    sta  $69                        ; A280
    jsr  ShopClearMsg                    ; A282
    jsr  ShopDescription                    ; A285
    rts                             ; A288

EquipTypeCursor:
    lda  $6FCA                      ; A289
    asl  a                          ; A28C
    tax                             ; A28D
    lda  EquipTypeCursorPos,x                    ; A28E
    sta  zp_sprite_x                ; A291
    inx                             ; A293
    lda  EquipTypeCursorPos,x                    ; A294
    sta  zp_battle_cursor_y         ; A297
    ldx  #$F0                       ; A299
    lda  #$00                       ; A29B
    jsr  DrawSprite2x2              ; A29D
    rts                             ; A2A0

; unused: the first four EquipTypeCursorPos entries again
    .byte $18,$30,$40,$30,$68,$30,$90,$30                           ; A2A1
EquipListCursor:
    lda  $6F43                      ; A2A9
    asl  a                          ; A2AC
    tax                             ; A2AD
    lda  EquipListCursorPos,x                    ; A2AE
    sta  zp_sprite_x                ; A2B1
    inx                             ; A2B3
    lda  EquipListCursorPos,x                    ; A2B4
    sta  zp_battle_cursor_y         ; A2B7
    ldx  #$F0                       ; A2B9
    lda  #$00                       ; A2BB
    jsr  DrawSprite2x2              ; A2BD
    rts                             ; A2C0

; by list row $6F43 0-5: (x, y) of the hand cursor: x 20, y 50-A0
EquipListCursorPos:
    .byte $20,$50                                               ; A2C1 row 0
    .byte $20,$60                                               ; A2C3 row 1
    .byte $20,$70                                               ; A2C5 row 2
    .byte $20,$80                                               ; A2C7 row 3
    .byte $20,$90                                               ; A2C9 row 4
    .byte $20,$A0                                               ; A2CB row 5
EquipBuildList:
    lda  $6F42                      ; A2CD
    bne  @skip2                     ; A2D0
    lda  $6FCA                      ; A2D2
    asl  a                          ; A2D5
    tay                             ; A2D6
    lda  EquipStockPtrs,y           ; A2D7
    sta  $02                        ; A2DA
    iny                             ; A2DC
    lda  EquipStockPtrs,y           ; A2DD
    sta  $03                        ; A2E0
    ldy  #$00                       ; A2E2
@loop:
    lda  ($02),y                    ; A2E4
    beq  @skip                      ; A2E6
    sta  $0645,y                    ; A2E8
    iny                             ; A2EB
    bne  @loop                      ; A2EC
@skip:
    jmp  @skip4                     ; A2EE

@skip2:
    lda  $6FCA                      ; A2F1
    asl  a                          ; A2F4
    tay                             ; A2F5
    lda  EquipCounts,y                    ; A2F6
    sta  $02                        ; A2F9
    iny                             ; A2FB
    lda  EquipCounts,y                    ; A2FC
    sta  $03                        ; A2FF
    lda  $6FCA                      ; A301
    asl  a                          ; A304
    tay                             ; A305
    lda  EquipTypeIdRanges,y                    ; A306
    sta  $07                        ; A309
    iny                             ; A30B
    lda  EquipTypeIdRanges,y                    ; A30C
    sta  $08                        ; A30F
    ldy  $07                        ; A311
    ldx  #$00                       ; A313
@loop2:
    lda  ($02),y                    ; A315
    beq  @skip3                     ; A317
    tya                             ; A319
    sta  $0645,x                    ; A31A
    inx                             ; A31D
@skip3:
    iny                             ; A31E
    cpy  $08                        ; A31F
    bne  @loop2                     ; A321
    txa                             ; A323
    tay                             ; A324
@skip4:
    tya                             ; A325
    bne  @skip5                     ; A326
    lda  #$00                       ; A328
    sta  $0645                      ; A32A
    lda  #$01                       ; A32D
    sta  $0616                      ; A32F
    sta  $0614                      ; A332
    rts                             ; A335

@skip5:
    sta  $0616                      ; A336
    ldx  #$01                       ; A339
    sec                             ; A33B
@loop3:
    sbc  #$06                       ; A33C
    bcc  @skip6                     ; A33E
    beq  @skip6                     ; A340
    inx                             ; A342
    bne  @loop3                     ; A343
@skip6:
    stx  $0614                      ; A345
    rts                             ; A348

EquipDrawList:
    lda  #$03                       ; A349
    sta  $0A                        ; A34B
    lda  #$00                       ; A34D
    sta  $09                        ; A34F
    lda  #$00                       ; A351
    sta  $97                        ; A353
@loop:
    jsr  EquipDrawRow                    ; A355
    inc  $97                        ; A358
    jsr  ItemPageBase                    ; A35A
    clc                             ; A35D
    adc  $97                        ; A35E
    cmp  $0616                      ; A360
    bcs  @skip                      ; A363
    lda  $97                        ; A365
    cmp  #$06                       ; A367
    bcc  @loop                      ; A369
@skip:
    lda  $97                        ; A36B
    sta  $0615                      ; A36D
    jsr  EquipDrawPageNo                    ; A370
    rts                             ; A373

EquipDrawRow:
    lda  $97                        ; A374
    asl  a                          ; A376
    tax                             ; A377
    lda  EquipRowAddrs,x                    ; A378
    sta  $0F                        ; A37B
    inx                             ; A37D
    lda  EquipRowAddrs,x                    ; A37E
    sta  $0E                        ; A381
    lda  $6FCA                      ; A383
    clc                             ; A386
    adc  #$01                       ; A387
    sta  $6A                        ; A389
    jsr  ItemPageBase                    ; A38B
    clc                             ; A38E
    adc  $97                        ; A38F
    tax                             ; A391
    lda  $0645,x                    ; A392
    pha                             ; A395
    sta  $69                        ; A396
    jsr  MenuString                 ; A398
    jsr  WaitNMI                    ; A39B
    pla                             ; A39E
    beq  @done                      ; A39F
    pha                             ; A3A1
    pha                             ; A3A2
    lda  $97                        ; A3A3
    asl  a                          ; A3A5
    tax                             ; A3A6
    lda  EquipCountRowAddrs,x                    ; A3A7
    sta  $0F                        ; A3AA
    inx                             ; A3AC
    lda  EquipCountRowAddrs,x                    ; A3AD
    sta  $0E                        ; A3B0
    lda  #$F6                       ; A3B2
    sta  zp_fill_tile               ; A3B4
    lda  #$02                       ; A3B6
    sta  zp_num_width               ; A3B8
    lda  #$01                       ; A3BA
    sta  $0617                      ; A3BC
    lda  $6FCA                      ; A3BF
    asl  a                          ; A3C2
    tay                             ; A3C3
    lda  EquipCounts,y                    ; A3C4
    sta  $02                        ; A3C7
    iny                             ; A3C9
    lda  EquipCounts,y                    ; A3CA
    sta  $03                        ; A3CD
    pla                             ; A3CF
    jsr  EquipOwnedCount                    ; A3D0
    sta  zp_num_lo                  ; A3D3
    lda  #$00                       ; A3D5
    sta  zp_num_mid                 ; A3D7
    sta  zp_num_hi                  ; A3D9
    jsr  QueueNumber                    ; A3DB
    lda  $0E                        ; A3DE
    clc                             ; A3E0
    adc  #$05                       ; A3E1
    sta  $0E                        ; A3E3
    lda  $0F                        ; A3E5
    adc  #$00                       ; A3E7
    sta  $0F                        ; A3E9
    lda  #$05                       ; A3EB
    sta  zp_fill_tile               ; A3ED
    lda  #$04                       ; A3EF
    sta  zp_num_width               ; A3F1
    lda  #$00                       ; A3F3
    sta  $0617                      ; A3F5
    pla                             ; A3F8
    jsr  EquipPrice                 ; A3F9
    lda  #$00                       ; A3FC
    sta  zp_num_hi                  ; A3FE
    jsr  QueueNumber                    ; A400
    rts                             ; A403

@done:
    rts                             ; A404

; by list row $97 0-5: nametable address (hi, lo) of the piece's name: 2146 ... 2286
EquipRowAddrs:
    .byte $21,$46                                               ; A405 row 0
    .byte $21,$86                                               ; A407 row 1
    .byte $21,$C6                                               ; A409 row 2
    .byte $22,$06                                               ; A40B row 3
    .byte $22,$46                                               ; A40D row 4
    .byte $22,$86                                               ; A40F row 5
; by list row $97 0-5: nametable address (hi, lo) of the count/price: 2173 ... 22B3
EquipCountRowAddrs:
    .byte $21,$73                                               ; A411 row 0
    .byte $21,$B3                                               ; A413 row 1
    .byte $21,$F3                                               ; A415 row 2
    .byte $22,$33                                               ; A417 row 3
    .byte $22,$73                                               ; A419 row 4
    .byte $22,$B3                                               ; A41B row 5
EquipDrawPageNo:
    lda  #$F6                       ; A41D
    sta  zp_fill_tile               ; A41F
    lda  #$02                       ; A421
    sta  zp_num_width               ; A423
    lda  #$01                       ; A425
    sta  $0617                      ; A427
    lda  #$22                       ; A42A
    sta  $0F                        ; A42C
    lda  #$DB                       ; A42E
    sta  $0E                        ; A430
    lda  $0613                      ; A432
    clc                             ; A435
    adc  #$01                       ; A436
    sta  zp_num_lo                  ; A438
    lda  #$00                       ; A43A
    sta  zp_num_mid                 ; A43C
    sta  zp_num_hi                  ; A43E
    jsr  QueueNumber                    ; A440
    rts                             ; A443

EquipQueueDivider:
    ldx  #$01                       ; A444
    lda  #$02                       ; A446
    sta  vram_queue,x               ; A448
    inx                             ; A44B
    lda  #$22                       ; A44C
    sta  vram_queue,x               ; A44E
    inx                             ; A451
    lda  #$DB                       ; A452
    sta  vram_queue,x               ; A454
    inx                             ; A457
    lda  #$18                       ; A458
    sta  vram_queue,x               ; A45A
    inx                             ; A45D
    lda  #$18                       ; A45E
    sta  vram_queue,x               ; A460
    lda  #$01                       ; A463
    sta  vram_queue                 ; A465
    lda  #$FF                       ; A468
    sta  zp_vram_queue_on           ; A46A
    jsr  WaitNMI                    ; A46C
    rts                             ; A46F

EquipDrawInfo:
    jsr  ItemPageBase                    ; A470
    clc                             ; A473
    adc  $6F43                      ; A474
    tax                             ; A477
    lda  $0645,x                    ; A478
    bne  @skip                      ; A47B
    rts                             ; A47D

@skip:
    sta  sel_id                     ; A47E
    lda  $6FCA                      ; A481
    sta  sel_slot                   ; A484
    jsr  LoadEquip                    ; A487
    lda  #$00                       ; A48A
    sta  $0617                      ; A48C
    lda  #$05                       ; A48F
    sta  zp_fill_tile               ; A491
    lda  #$2A                       ; A493
    sta  $0611                      ; A495
    lda  #$03                       ; A498
    sta  zp_num_width               ; A49A
    lda  #$09                       ; A49C
    sta  $0A                        ; A49E
    lda  #$00                       ; A4A0
    sta  $09                        ; A4A2
    lda  #$06                       ; A4A4
    asl  a                          ; A4A6
    tax                             ; A4A7
    lda  EquipInfoAddrs,x                    ; A4A8
    sta  $0F                        ; A4AB
    inx                             ; A4AD
    lda  EquipInfoAddrs,x                    ; A4AE
    sta  $0E                        ; A4B1
    lda  #$00                       ; A4B3
    sta  $6A                        ; A4B5
    jsr  EquipNameId                    ; A4B7
    nop                             ; A4BA
    nop                             ; A4BB
    nop                             ; A4BC
    sta  $69                        ; A4BD
    jsr  MenuString                 ; A4BF
    jsr  WaitNMI                    ; A4C2
    lda  #$00                       ; A4C5
@loop:
    pha                             ; A4C7
    asl  a                          ; A4C8
    tax                             ; A4C9
    lda  EquipInfoAddrs,x                    ; A4CA
    sta  $0F                        ; A4CD
    inx                             ; A4CF
    lda  EquipInfoAddrs,x                    ; A4D0
    sta  $0E                        ; A4D3
    lda  #$00                       ; A4D5
    sta  $6A                        ; A4D7
    pla                             ; A4D9
    pha                             ; A4DA
    clc                             ; A4DB
    adc  #$3C                       ; A4DC
    sta  $69                        ; A4DE
    jsr  MenuString                 ; A4E0
    jsr  WaitNMI                    ; A4E3
    lda  $0E                        ; A4E6
    clc                             ; A4E8
    adc  #$20                       ; A4E9
    sta  $0E                        ; A4EB
    lda  $0F                        ; A4ED
    adc  #$00                       ; A4EF
    sta  $0F                        ; A4F1
    pla                             ; A4F3
    pha                             ; A4F4
    tax                             ; A4F5
    lda  $6F25,x                    ; A4F6
    sta  zp_num_lo                  ; A4F9
    lda  #$00                       ; A4FB
    sta  zp_num_mid                 ; A4FD
    sta  zp_num_hi                  ; A4FF
    jsr  QueueNumberTile                    ; A501
    pla                             ; A504
    clc                             ; A505
    adc  #$01                       ; A506
    cmp  #$06                       ; A508
    bcc  @loop                      ; A50A
    rts                             ; A50C

; nametable addresses (hi, lo): 0-5 the six stat labels (text 3C+n, the value one row below, from $6F25+n), 6 the piece's name
EquipInfoAddrs:
    .byte $23,$08                                               ; A50D stat label 0
    .byte $23,$0F                                               ; A50F stat label 1
    .byte $23,$16                                               ; A511 stat label 2
    .byte $23,$48                                               ; A513 stat label 3
    .byte $23,$4F                                               ; A515 stat label 4
    .byte $23,$56                                               ; A517 stat label 5
    .byte $23,$24                                               ; A519 name
EquipClearArea:
    lda  #$21                       ; A51B
    sta  rect_ppu_hi                ; A51D
    lda  #$46                       ; A520
    sta  rect_ppu_lo                ; A522
    lda  #$16                       ; A525
    sta  rect_w                     ; A527
    lda  #$03                       ; A52A
    sta  rect_h                     ; A52C
    lda  #$05                       ; A52F
    sta  zp_fill_tile               ; A531
    lda  #$00                       ; A533
@loop:
    pha                             ; A535
    jsr  FillTileRect               ; A536
    lda  rect_ppu_lo                ; A539
    clc                             ; A53C
    adc  #$60                       ; A53D
    sta  rect_ppu_lo                ; A53F
    lda  rect_ppu_hi                ; A542
    adc  #$00                       ; A545
    sta  rect_ppu_hi                ; A547
    pla                             ; A54A
    clc                             ; A54B
    adc  #$01                       ; A54C
    cmp  #$04                       ; A54E
    bcc  @loop                      ; A550
    rts                             ; A552

ShopClearMsg:
    lda  #$23                       ; A553
    sta  rect_ppu_hi                ; A555
    lda  #$04                       ; A558
    sta  rect_ppu_lo                ; A55A
    lda  #$18                       ; A55D
    sta  rect_w                     ; A55F
    lda  #$02                       ; A562
    sta  rect_h                     ; A564
    lda  #$05                       ; A567
    sta  zp_fill_tile               ; A569
    lda  #$00                       ; A56B
@loop:
    pha                             ; A56D
    jsr  FillTileRect               ; A56E
    lda  rect_ppu_lo                ; A571
    clc                             ; A574
    adc  #$40                       ; A575
    sta  rect_ppu_lo                ; A577
    lda  rect_ppu_hi                ; A57A
    adc  #$00                       ; A57D
    sta  rect_ppu_hi                ; A57F
    pla                             ; A582
    clc                             ; A583
    adc  #$01                       ; A584
    cmp  #$02                       ; A586
    bcc  @loop                      ; A588
    rts                             ; A58A

ShopDescription:
    lda  #$09                       ; A58B
    sta  $0A                        ; A58D
    lda  #$00                       ; A58F
    sta  $09                        ; A591
    lda  #$23                       ; A593
    sta  $0F                        ; A595
    sta  $79                        ; A597
    lda  #$06                       ; A599
    sta  $0E                        ; A59B
    sta  $78                        ; A59D
    lda  #$19                       ; A59F
    sta  $77                        ; A5A1
    lda  #$FF                       ; A5A3
    sta  $88                        ; A5A5
    jsr  MenuString                 ; A5A7
    jsr  WaitNMI                    ; A5AA
    lda  #$00                       ; A5AD
    sta  $88                        ; A5AF
    rts                             ; A5B1

; A=id category 6FCA -> 8E/8F
EquipPrice:
    pha                             ; A5B2
    lda  #$05                       ; A5B3
    sta  $0141                      ; A5B5
    lda  zp_cur_bank                ; A5B8
    sta  $0149                      ; A5BA
    lda  #$80                       ; A5BD
    sta  $03                        ; A5BF
    lda  #$1C                       ; A5C1
    sta  $02                        ; A5C3
    ldy  #$00                       ; A5C5
    jsr  FarRead_Text               ; A5C7
    pha                             ; A5CA
    iny                             ; A5CB
    jsr  FarRead_Text               ; A5CC
    sta  $03                        ; A5CF
    pla                             ; A5D1
    sta  $02                        ; A5D2
    lda  $6FCA                      ; A5D4
    asl  a                          ; A5D7
    tay                             ; A5D8
    jsr  FarRead_Text               ; A5D9
    pha                             ; A5DC
    iny                             ; A5DD
    jsr  FarRead_Text               ; A5DE
    sta  $03                        ; A5E1
    pla                             ; A5E3
    sta  $02                        ; A5E4
    pla                             ; A5E6
    tay                             ; A5E7
    dey                             ; A5E8
    jsr  FarRead_Text               ; A5E9
    sta  zp_num_lo                  ; A5EC
    lda  #$00                       ; A5EE
    sta  zp_num_mid                 ; A5F0
    lda  $6F42                      ; A5F2
    bne  @done                      ; A5F5
    asl  zp_num_lo                  ; A5F7
    rol  zp_num_mid                 ; A5F9
    lda  zp_num_mid                 ; A5FB
    pha                             ; A5FD
    lda  zp_num_lo                  ; A5FE
    pha                             ; A600
    asl  zp_num_lo                  ; A601
    rol  zp_num_mid                 ; A603
    asl  zp_num_lo                  ; A605
    rol  zp_num_mid                 ; A607
    pla                             ; A609
    clc                             ; A60A
    adc  zp_num_lo                  ; A60B
    sta  zp_num_lo                  ; A60D
    pla                             ; A60F
    adc  zp_num_mid                 ; A610
    sta  zp_num_mid                 ; A612
@done:
    rts                             ; A614

EquipPrice_Tail:
    jsr  HideSprites                ; A615
    jsr  WaitNMI                    ; A618
    lda  #$00                       ; A61B
    sta  $A9                        ; A61D
    jsr  LoadFullScreen                    ; A61F
    lda  #$03                       ; A622
    sta  $0618                      ; A624
    lda  #$02                       ; A627
    sta  $0619                      ; A629
    jsr  LoadFontTiles                    ; A62C
    jsr  UploadHandCursorAt1000                    ; A62F
    jsr  DrawMenuParty                    ; A632
    jsr  MenuDrawGil                    ; A635
    jsr  DrawMenuCursor                    ; A638
    jsr  ScreenOn                   ; A63B
EquipPrice_Loop:
    lda  #$00                       ; A63E
    sta  $DB                        ; A640
    sta  $DC                        ; A642
EquipPrice_Loop2:
    jsr  BlinkCursor                ; A644
    jsr  WaitNMI                    ; A647
    ldx  #$08                       ; A64A
    lda  zp_joy_new                 ; A64C
@loop:
    lsr  a                          ; A64E
    bcs  @skip                      ; A64F
    dex                             ; A651
    bne  @loop                      ; A652
    beq  EquipPrice_Loop2                      ; A654
@skip:
    dex                             ; A656
    txa                             ; A657
    asl  a                          ; A658
    tax                             ; A659
    lda  EquipPriceTable,x                    ; A65A
    sta  $02                        ; A65D
    inx                             ; A65F
    lda  EquipPriceTable,x                    ; A660
    sta  $03                        ; A663
    jmp  ($02)                      ; A665

EquipPriceTable:
    .word EquipPriceTable_00, EquipPriceTable_01, EquipPriceTable_02, EquipPriceTable_02                                ; A668
    .word EquipPriceTable_04, EquipPriceTable_05, EquipPriceTable_02, EquipPriceTable_02                                ; A670
EquipPriceTable_01:
    jsr  ScreenOff                  ; A678
    jmp  StopSoundJmp_Tail                      ; A67B

EquipPriceTable_02:
    jmp  EquipPrice_Loop2                      ; A67E

EquipPriceTable_04:
    ldx  $6F1D                      ; A681
    dex                             ; A684
    bpl  EquipPrice_Loop3                      ; A685
    ldx  #$05                       ; A687
EquipPrice_Loop3:
    stx  $6F1D                      ; A689
    jsr  DrawMenuCursor                    ; A68C
    jmp  EquipPrice_Loop                      ; A68F

EquipPriceTable_05:
    ldx  $6F1D                      ; A692
    inx                             ; A695
    cpx  #$06                       ; A696
    bcc  EquipPrice_Loop3                      ; A698
    ldx  #$00                       ; A69A
    beq  EquipPrice_Loop3                      ; A69C
EquipPriceTable_00:
    lda  $6F1D                      ; A69E
    asl  a                          ; A6A1
    tax                             ; A6A2
    lda  EquipPriceTable2,x                    ; A6A3
    sta  $02                        ; A6A6
    inx                             ; A6A8
    lda  EquipPriceTable2,x                    ; A6A9
    sta  $03                        ; A6AC
    jmp  ($02)                      ; A6AE

EquipPriceTable2:
    .word EquipPriceTable2_00, EquipPriceTable2_01, EquipPriceTable2_02, EquipPriceTable2_03                                ; A6B1
    .word EquipPriceTable2_04, EquipPriceTable2_05                                              ; A6B9
UploadHandCursorAt1000:
    lda  #$10                       ; A6BD
    sta  $0A                        ; A6BF
    lda  #$00                       ; A6C1
    sta  $09                        ; A6C3
    jsr  UploadHandCursorTiles                    ; A6C5
    rts                             ; A6C8

DrawMenuCursor:
    lda  $6F1D                      ; A6C9
    asl  a                          ; A6CC
    tax                             ; A6CD
    lda  MenuCursorPos,x                    ; A6CE
    sta  zp_sprite_x                ; A6D1
    inx                             ; A6D3
    lda  MenuCursorPos,x                    ; A6D4
    sta  zp_battle_cursor_y         ; A6D7
    ldx  #$F0                       ; A6D9
    lda  #$00                       ; A6DB
    jsr  DrawSprite2x2              ; A6DD
    rts                             ; A6E0

; by field menu entry $6F1D 0-5: (x, y) of the hand cursor: x B8, y 10-B0
MenuCursorPos:
    .byte $B8,$10                                               ; A6E1 entry 0
    .byte $B8,$30                                               ; A6E3 entry 1
    .byte $B8,$50                                               ; A6E5 entry 2
    .byte $B8,$70                                               ; A6E7 entry 3
    .byte $B8,$90                                               ; A6E9 entry 4
    .byte $B8,$B0                                               ; A6EB entry 5
EquipPriceTable2_00:
    jsr  ScreenOff                  ; A6ED
    lda  #$00                       ; A6F0
    sta  battle_actor               ; A6F2
    sta  $6F20                      ; A6F5
    jsr  StatusOfActor                    ; A6F8
    jsr  ScreenOff                  ; A6FB
    jmp  EquipPrice_Tail                      ; A6FE

EquipPriceTable2_03:
    jsr  ScreenOff                  ; A701
    lda  #$00                       ; A704
    sta  battle_actor               ; A706
    jsr  EquipOfActor                    ; A709
    jsr  ScreenOff                  ; A70C
    jmp  EquipPrice_Tail                      ; A70F

EquipPriceTable2_01:
    jsr  ScreenOff                  ; A712
    jsr  ItemMenu                    ; A715
    jsr  ScreenOff                  ; A718
    jmp  EquipPrice_Tail                      ; A71B

EquipPriceTable2_02:
    jsr  ScreenOff                  ; A71E
    lda  #$00                       ; A721
    sta  battle_actor               ; A723
    sta  $6F20                      ; A726
    jsr  MagicMenu                    ; A729
    jsr  ScreenOff                  ; A72C
    jmp  EquipPrice_Tail                      ; A72F

EquipPriceTable2_04:
    jsr  ScreenOff                  ; A732
    jsr  PartyOrderScreen                    ; A735
    jsr  ScreenOff                  ; A738
    jmp  EquipPrice_Tail                      ; A73B

EquipPriceTable2_05:
    jsr  ScreenOff                  ; A73E
    jsr  MenuSave                   ; A741
    jsr  ScreenOff                  ; A744
    jmp  EquipPrice_Tail                      ; A747

StatusOfActor:
    lda  battle_actor               ; A74A
    sta  $6F1F                      ; A74D
    jsr  ShowStatusScreen                    ; A750
StatusOfActor_Tail:
    jsr  WaitNMI                    ; A753
    ldx  #$08                       ; A756
    lda  zp_joy_new                 ; A758
@loop:
    lsr  a                          ; A75A
    bcs  @skip                      ; A75B
    dex                             ; A75D
    bne  @loop                      ; A75E
    beq  StatusOfActor_Tail                      ; A760
@skip:
    dex                             ; A762
    txa                             ; A763
    asl  a                          ; A764
    tax                             ; A765
    lda  StatusOfActorTable,x                    ; A766
    sta  $02                        ; A769
    inx                             ; A76B
    lda  StatusOfActorTable,x                    ; A76C
    sta  $03                        ; A76F
    jmp  ($02)                      ; A771

StatusOfActorTable:
    .word StatusOfActorTable_00, StatusOfActorTable_01, StatusOfActorTable_02, StatusOfActorTable_02                                ; A774
    .word StatusOfActorTable_04, StatusOfActorTable_05, StatusOfActorTable_04, StatusOfActorTable_05                                ; A77C
StatusOfActorTable_01:
    clc                             ; A784
    rts                             ; A785

StatusOfActorTable_02:
    jmp  StatusOfActor_Tail                      ; A786

StatusOfActorTable_04:
    lda  party_count                ; A789
    cmp  #$02                       ; A78C
    bcc  StatusOfActor_Tail                      ; A78E
    ldx  $6F1F                      ; A790
    dex                             ; A793
    bpl  StatusOfActor_Loop                      ; A794
    ldx  party_count                ; A796
    dex                             ; A799
StatusOfActor_Loop:
    stx  $6F1F                      ; A79A
    jsr  ScreenOff                  ; A79D
    jsr  ShowStatusScreen                    ; A7A0
    jmp  StatusOfActor_Tail                      ; A7A3

StatusOfActorTable_05:
    lda  party_count                ; A7A6
    cmp  #$02                       ; A7A9
    bcc  StatusOfActor_Tail                      ; A7AB
    ldx  $6F1F                      ; A7AD
    inx                             ; A7B0
    cpx  party_count                ; A7B1
    bcc  StatusOfActor_Loop                      ; A7B4
    ldx  #$00                       ; A7B6
    beq  StatusOfActor_Loop                      ; A7B8
StatusOfActorTable_00:
    lda  $6F20                      ; A7BA
    cmp  #$01                       ; A7BD
    beq  @skip                      ; A7BF
    jmp  StatusOfActor_Tail                      ; A7C1

@skip:
    ldx  sel_id                     ; A7C4
    lda  char_maxhp_hi+6,x          ; A7C7
    bne  @skip2                     ; A7CA
    jmp  StatusOfActor_Tail                      ; A7CC

@skip2:
    jsr  LoadItem                   ; A7CF
    lda  $6F26                      ; A7D2
    asl  a                          ; A7D5
    tax                             ; A7D6
    lda  FieldItemHandlers,x        ; A7D7
    sta  $02                        ; A7DA
    inx                             ; A7DC
    lda  FieldItemHandlers,x        ; A7DD
    sta  $03                        ; A7E0
    jmp  ($02)                      ; A7E2

; item use from the field menu (types 4+)
FieldItemHandlers:
    .word FieldItemHeal, FieldItemNone, FieldItemRevive, FieldItemNone2; A7E5
    .word FieldItemHeroDrink, FieldItemAttackUp, FieldItemDefenseUp, FieldItemMagicUp                            ; A7ED
    .word FieldItemMagicDefUp, FieldItemSpeedUp, FieldItemSpeedUp                                   ; A7F5
FieldItemHeal:
    lda  $6F27                      ; A7FB
    asl  a                          ; A7FE
    tax                             ; A7FF
    lda  FieldItemHealAmounts,x                    ; A800
    sta  battle_damage              ; A803
    inx                             ; A806
    lda  FieldItemHealAmounts,x                    ; A807
    sta  $060D                      ; A80A
    lda  $6F25                      ; A80D
    bne  @skip2                     ; A810
    lda  $6F1F                      ; A812
    jsr  MemberHp                    ; A815
    beq  @skip                      ; A818
    lda  $6F1F                      ; A81A
    jsr  MemberHpFull                    ; A81D
    bcs  @skip                      ; A820
    lda  $6F1F                      ; A822
    jsr  HealParty                  ; A825
    jsr  ConsumeItem                ; A828
    jsr  DrawMemberHp                    ; A82B
@skip:
    jmp  StatusOfActor_Tail                      ; A82E

@skip2:
    lda  #$00                       ; A831
@loop:
    pha                             ; A833
    jsr  MemberHpFull                    ; A834
    bcc  @skip3                     ; A837
    pla                             ; A839
    clc                             ; A83A
    adc  #$01                       ; A83B
    cmp  party_count                ; A83D
    bne  @loop                      ; A840
    beq  @skip                      ; A842
@skip3:
    pla                             ; A844
    lda  #$00                       ; A845
@loop2:
    pha                             ; A847
    jsr  MemberHp                    ; A848
    beq  @skip4                     ; A84B
    pla                             ; A84D
    pha                             ; A84E
    jsr  HealParty                  ; A84F
@skip4:
    pla                             ; A852
    clc                             ; A853
    adc  #$01                       ; A854
    cmp  party_count                ; A856
    bne  @loop2                     ; A859
    jsr  ConsumeItem                ; A85B
    jsr  DrawMemberHp                    ; A85E
    jmp  StatusOfActor_Tail                      ; A861

; HP restored by heal amount index $6F27 0-5: 200, 500, 1000, 9999, 400, 9999 (ItemInfo low bits)
FieldItemHealAmounts:
    .word 200                                                   ; A864 amount 0
    .word 500                                                   ; A866 amount 1
    .word 1000                                                  ; A868 amount 2
    .word 9999                                                  ; A86A amount 3
    .word 400                                                   ; A86C amount 4
    .word 9999                                                  ; A86E amount 5
FieldItemNone:
    jmp  StatusOfActor_Tail                      ; A870

FieldItemRevive:
    lda  $6F1F                      ; A873
    jsr  MemberHp                   ; A876
    bne  LA897                      ; A879
    ldx  $6F1F                      ; A87B
    lda  party_ids,x                ; A87E
    tax                             ; A881
    nop                             ; A882
    nop                             ; A883
    jsr  QuarterMaxHp                      ; A884
    nop                             ; A887
    nop                             ; A888
    nop                             ; A889
    nop                             ; A88A
    nop                             ; A88B
    nop                             ; A88C
    nop                             ; A88D
    jsr  ConsumeItem                ; A88E
    jsr  MemberPortraitPalette                    ; A891
    jsr  DrawMemberHp                    ; A894
LA897:
    jmp  StatusOfActor_Tail                      ; A897

FieldItemNone2:
    jmp  StatusOfActor_Tail         ; A89A

FieldItemHeroDrink:
    ldx  $6F1F                      ; A89D
    lda  party_ids,x                ; A8A0
    tax                             ; A8A3
    lda  bonus_hp,x                 ; A8A4
    cmp  #$C8                       ; A8A7
    bcs  @skip                      ; A8A9
    inc  bonus_hp,x                 ; A8AB
    lda  char_maxhp_lo,x            ; A8AE
    clc                             ; A8B1
    adc  #$FA                       ; A8B2
    sta  char_maxhp_lo,x            ; A8B4
    lda  char_maxhp_hi,x            ; A8B7
    adc  #$00                       ; A8BA
    sta  char_maxhp_hi,x            ; A8BC
    jsr  ConsumeItem                ; A8BF
    jsr  DrawMemberHp                    ; A8C2
@skip:
    jmp  StatusOfActor_Tail                      ; A8C5

FieldItemAttackUp:
    ldx  $6F1F                      ; A8C8
    lda  party_ids,x                ; A8CB
    tax                             ; A8CE
    lda  bonus_attack,x             ; A8CF
    cmp  #$C8                       ; A8D2
    bcs  @skip2                     ; A8D4
    inc  bonus_attack,x             ; A8D6
    lda  $6F2F                      ; A8D9
    clc                             ; A8DC
    adc  #$01                       ; A8DD
    sta  $6F2F                      ; A8DF
    lda  $6F30                      ; A8E2
    adc  #$00                       ; A8E5
    sta  $6F30                      ; A8E7
    jsr  ConsumeItem                ; A8EA
    jsr  DrawMemberHp                    ; A8ED
@skip2:
    jmp  StatusOfActor_Tail                      ; A8F0

FieldItemDefenseUp:
    ldx  $6F1F                      ; A8F3
    lda  party_ids,x                ; A8F6
    tax                             ; A8F9
    lda  bonus_defense,x            ; A8FA
    cmp  #$C8                       ; A8FD
    bcs  @skip3                     ; A8FF
    inc  bonus_defense,x            ; A901
    lda  $6F31                      ; A904
    clc                             ; A907
    adc  #$01                       ; A908
    sta  $6F31                      ; A90A
    lda  $6F32                      ; A90D
    adc  #$00                       ; A910
    sta  $6F32                      ; A912
    jsr  ConsumeItem                ; A915
    jsr  DrawMemberHp                    ; A918
@skip3:
    jmp  StatusOfActor_Tail                      ; A91B

FieldItemMagicUp:
    ldx  $6F1F                      ; A91E
    lda  party_ids,x                ; A921
    tax                             ; A924
    lda  bonus_magic_attack,x       ; A925
    cmp  #$C8                       ; A928
    bcs  @skip4                     ; A92A
    inc  bonus_magic_attack,x       ; A92C
    lda  $6F33                      ; A92F
    clc                             ; A932
    adc  #$01                       ; A933
    sta  $6F33                      ; A935
    lda  $6F34                      ; A938
    adc  #$00                       ; A93B
    sta  $6F34                      ; A93D
    jsr  ConsumeItem                ; A940
    jsr  DrawMemberHp                    ; A943
@skip4:
    jmp  StatusOfActor_Tail                      ; A946

FieldItemMagicDefUp:
    ldx  $6F1F                      ; A949
    lda  party_ids,x                ; A94C
    tax                             ; A94F
    lda  bonus_magic_defense,x      ; A950
    cmp  #$C8                       ; A953
    bcs  @skip5                     ; A955
    inc  bonus_magic_defense,x      ; A957
    lda  $6F35                      ; A95A
    clc                             ; A95D
    adc  #$01                       ; A95E
    sta  $6F35                      ; A960
    lda  $6F36                      ; A963
    adc  #$00                       ; A966
    sta  $6F36                      ; A968
    jsr  ConsumeItem                ; A96B
    jsr  DrawMemberHp                    ; A96E
@skip5:
    jmp  StatusOfActor_Tail                      ; A971

FieldItemSpeedUp:
    ldx  $6F1F                      ; A974
    lda  party_ids,x                ; A977
    tax                             ; A97A
    lda  bonus_speed,x              ; A97B
    cmp  #$C8                       ; A97E
    bcs  @skip6                     ; A980
    inc  bonus_speed,x              ; A982
    lda  $6F37                      ; A985
    clc                             ; A988
    adc  #$01                       ; A989
    sta  $6F37                      ; A98B
    lda  $6F3A                      ; A98E
    adc  #$00                       ; A991
    sta  $6F3A                      ; A993
    jsr  ConsumeItem                ; A996
    jsr  DrawMemberHp                    ; A999
@skip6:
    jmp  StatusOfActor_Tail                      ; A99C

ShowStatusScreen:
    jsr  HideSprites                ; A99F
    jsr  WaitNMI                    ; A9A2
    lda  #$01                       ; A9A5
    sta  $A9                        ; A9A7
    jsr  LoadFullScreen                    ; A9A9
    lda  #$03                       ; A9AC
    sta  $0618                      ; A9AE
    lda  #$02                       ; A9B1
    sta  $0619                      ; A9B3
    jsr  LoadFontTiles                    ; A9B6
    lda  sel_id                     ; A9B9
    pha                             ; A9BC
    lda  sel_slot                   ; A9BD
    pha                             ; A9C0
    ldx  $6F1F                      ; A9C1
    lda  party_ids,x                ; A9C4
    jsr  StatusStats                    ; A9C7
    jsr  DrawStatusScreen                    ; A9CA
    pla                             ; A9CD
    sta  sel_slot                   ; A9CE
    pla                             ; A9D1
    sta  sel_id                     ; A9D2
    jsr  ScreenOn                   ; A9D5
    rts                             ; A9D8

DrawStatusScreen:
    lda  #$05                       ; A9D9
    sta  $0A                        ; A9DB
    lda  #$00                       ; A9DD
    sta  $09                        ; A9DF
    jsr  StatusName                    ; A9E1
    jsr  WaitNMI                    ; A9E4
    jsr  StatusPortrait                    ; A9E7
    jsr  StatusLabels                    ; A9EA
    jsr  WaitNMI                    ; A9ED
    jsr  StatusNumbers                    ; A9F0
    jsr  StatusExp                    ; A9F3
    jsr  StatusWeapon                    ; A9F6
    jsr  StatusMateria                    ; A9F9
    rts                             ; A9FC

StatusName:
    lda  #$20                       ; A9FD
    sta  $0F                        ; A9FF
    lda  #$2C                       ; AA01
    sta  $0E                        ; AA03
    lda  #<(MenuGroups)             ; AA05
    sta  $6A                        ; AA07
    ldx  $6F1F                      ; AA09
    lda  party_ids,x                ; AA0C
    clc                             ; AA0F
    adc  #$02                       ; AA10
    sta  $69                        ; AA12
    jsr  WaitNMI                    ; AA14
    jsr  MenuStringB                ; AA17
    rts                             ; AA1A

StatusPortrait:
    ldx  $6F1F                      ; AA1B
    lda  party_ids,x                ; AA1E
    clc                             ; AA21
    adc  #$01                       ; AA22
    jsr  PortraitPtr                    ; AA24
    jsr  PortraitPalette                    ; AA27
    jsr  PortraitSprites                    ; AA2A
    rts                             ; AA2D

PortraitPalette:
    lda  $03                        ; AA2E
    pha                             ; AA30
    lda  $02                        ; AA31
    pha                             ; AA33
    ldx  $6F1F                      ; AA34
    lda  party_ids,x                ; AA37
    tax                             ; AA3A
    lda  char_hp_lo,x               ; AA3B
    ora  char_hp_hi,x               ; AA3E
    bne  @skip                      ; AA41
    ldx  #$10                       ; AA43
    ldy  #$00                       ; AA45
@loop:
    lda  KoPortraitPal,y                    ; AA47
    sta  palette_buf,x              ; AA4A
    inx                             ; AA4D
    iny                             ; AA4E
    cpy  #$0C                       ; AA4F
    bcc  @loop                      ; AA51
    bcs  @skip2                     ; AA53
@skip:
    ldx  #$10                       ; AA55
    ldy  #$00                       ; AA57
@loop2:
    jsr  $0130                      ; AA59
    sta  palette_buf,x              ; AA5C
    inx                             ; AA5F
    iny                             ; AA60
    cpy  #$0C                       ; AA61
    bcc  @loop2                     ; AA63
@skip2:
    lda  $02                        ; AA65
    clc                             ; AA67
    adc  #$10                       ; AA68
    sta  $02                        ; AA6A
    lda  $03                        ; AA6C
    adc  #$00                       ; AA6E
    sta  $03                        ; AA70
    lda  #$10                       ; AA72
    sta  PPUADDR                    ; AA74
    lda  #$00                       ; AA77
    sta  PPUADDR                    ; AA79
    ldy  #$00                       ; AA7C
@loop3:
    jsr  $0130                      ; AA7E
    sta  PPUDATA                    ; AA81
    iny                             ; AA84
    bne  @loop3                     ; AA85
    pla                             ; AA87
    sta  $02                        ; AA88
    pla                             ; AA8A
    sta  $03                        ; AA8B
    rts                             ; AA8D

; sprite palettes 0-2 (palette_buf+10) for the portrait of a member at 0 HP: grey 0F 10 00 0F three times
KoPortraitPal:
    .byte $0F,$10,$00,$0F                                       ; AA8E sprite palette 0
    .byte $0F,$10,$00,$0F                                       ; AA92 sprite palette 1
    .byte $0F,$10,$00,$0F                                       ; AA96 sprite palette 2
PortraitPtr:
    clc                             ; AA9A
    adc  #$25                       ; AA9B
    pha                             ; AA9D
    lda  #$35                       ; AA9E
    pha                             ; AAA0
    lda  #>(GfxRecordTable)         ; AAA1
    sta  $03                        ; AAA3
    lda  #<(GfxRecordTable)         ; AAA5
    sta  $02                        ; AAA7
    pla                             ; AAA9
    sta  $0131                      ; AAAA
    lda  zp_cur_bank                ; AAAD
    sta  $0139                      ; AAAF
    pla                             ; AAB2
    asl  a                          ; AAB3
    tay                             ; AAB4
    jsr  $0130                      ; AAB5
    pha                             ; AAB8
    iny                             ; AAB9
    jsr  $0130                      ; AABA
    sta  $03                        ; AABD
    pla                             ; AABF
    sta  $02                        ; AAC0
    rts                             ; AAC2

PortraitSprites:
    lda  $02                        ; AAC3
    clc                             ; AAC5
    adc  #$0C                       ; AAC6
    sta  $02                        ; AAC8
    lda  $03                        ; AACA
    adc  #$00                       ; AACC
    sta  $03                        ; AACE
    lda  #$30                       ; AAD0
    sta  zp_sprite_x                ; AAD2
    lda  #$2F                       ; AAD4
    sta  zp_battle_cursor_y         ; AAD6
    lda  zp_sprite_x                ; AAD8
    sta  $9A                        ; AADA
    lda  zp_battle_cursor_y         ; AADC
    sta  $9B                        ; AADE
    ldy  #$00                       ; AAE0
    sty  $6D                        ; AAE2
    ldx  #$00                       ; AAE4
    lda  #$04                       ; AAE6
    sta  $9D                        ; AAE8
@loop:
    lda  #$04                       ; AAEA
    sta  $9C                        ; AAEC
@loop2:
    lda  $9B                        ; AAEE
    sta  $0200,x                    ; AAF0
    inx                             ; AAF3
    tya                             ; AAF4
    clc                             ; AAF5
    adc  #$00                       ; AAF6
    sta  $0200,x                    ; AAF8
    inx                             ; AAFB
    iny                             ; AAFC
    tya                             ; AAFD
    pha                             ; AAFE
    ldy  $6D                        ; AAFF
    lda  PortraitSpriteAttrIdx,y                    ; AB01
    tay                             ; AB04
    jsr  $0130                      ; AB05
    sta  $0200,x                    ; AB08
    inx                             ; AB0B
    inc  $6D                        ; AB0C
    pla                             ; AB0E
    tay                             ; AB0F
    lda  $9A                        ; AB10
    sta  $0200,x                    ; AB12
    inx                             ; AB15
    lda  $9A                        ; AB16
    clc                             ; AB18
    adc  #$08                       ; AB19
    sta  $9A                        ; AB1B
    dec  $9C                        ; AB1D
    bne  @loop2                     ; AB1F
    lda  zp_sprite_x                ; AB21
    sta  $9A                        ; AB23
    lda  $9B                        ; AB25
    clc                             ; AB27
    adc  #$08                       ; AB28
    sta  $9B                        ; AB2A
    dec  $9D                        ; AB2C
    bne  @loop                      ; AB2E
    jsr  WaitNMI                    ; AB30
    rts                             ; AB33

; 16 portrait sprites (4 x 4, row by row, counted by $6D): Y for the far read at 0130, so each 2 x 2 quarter takes its attribute from byte 0-3 of the portrait's data (bank 03's copy goes by row instead)
PortraitSpriteAttrIdx:
    .byte $00,$00,$01,$01,$00,$00,$01,$01,$02,$02,$03,$03,$02,$02,$03,$03; AB34
StatusLabels:
    lda  $6F3E                      ; AB44
    sta  zp_num_lo                  ; AB47
    lda  #$06                       ; AB49
    sta  $0A                        ; AB4B
    lda  #$00                       ; AB4D
    sta  $09                        ; AB4F
    lda  #$00                       ; AB51
@loop:
    pha                             ; AB53
    asl  a                          ; AB54
    tax                             ; AB55
    lda  StatusLabelPos,x                    ; AB56
    sta  $0F                        ; AB59
    inx                             ; AB5B
    lda  StatusLabelPos,x                    ; AB5C
    sta  $0E                        ; AB5F
    lda  #$00                       ; AB61
    sta  $6A                        ; AB63
    pla                             ; AB65
    pha                             ; AB66
    clc                             ; AB67
    adc  #$09                       ; AB68
    sta  $69                        ; AB6A
    rol  zp_num_lo                  ; AB6C
    bcc  @skip                      ; AB6E
    lda  #$03                       ; AB70
    sta  $0618                      ; AB72
    lda  #$02                       ; AB75
    sta  $0619                      ; AB77
    bne  @skip2                     ; AB7A
@skip:
    lda  #$02                       ; AB7C
    sta  $0618                      ; AB7E
    lda  #$03                       ; AB81
    sta  $0619                      ; AB83
@skip2:
    jsr  WaitNMI                    ; AB86
    jsr  MenuStringB                ; AB89
    pla                             ; AB8C
    clc                             ; AB8D
    adc  #$01                       ; AB8E
    cmp  #$04                       ; AB90
    bcc  @loop                      ; AB92
    rts                             ; AB94

; nametable address (hi, lo) of status labels 0-3: 220F, 220B, 2207, 2203 (bank 04's copy runs the other way)
StatusLabelPos:
    .byte $22,$0F                                               ; AB95 label 0
    .byte $22,$0B                                               ; AB97 label 1
    .byte $22,$07                                               ; AB99 label 2
    .byte $22,$03                                               ; AB9B label 3
StatusNumbers:
    ldx  $6F1F                      ; AB9D
    lda  party_ids,x                ; ABA0
    pha                             ; ABA3
    lda  #$01                       ; ABA4
    sta  $0617                      ; ABA6
    lda  #$F6                       ; ABA9
    sta  zp_fill_tile               ; ABAB
    lda  #$3D                       ; ABAD
    sta  $0611                      ; ABAF
    lda  #$03                       ; ABB2
    sta  zp_num_width               ; ABB4
    lda  #$21                       ; ABB6
    sta  $0F                        ; ABB8
    lda  #$87                       ; ABBA
    sta  $0E                        ; ABBC
    pla                             ; ABBE
    pha                             ; ABBF
    tax                             ; ABC0
    lda  char_level,x               ; ABC1
    sta  zp_num_lo                  ; ABC4
    lda  #$00                       ; ABC6
    sta  zp_num_mid                 ; ABC8
    sta  zp_num_hi                  ; ABCA
    jsr  DrawNumber                    ; ABCC
    lda  #$04                       ; ABCF
    sta  zp_num_width               ; ABD1
    lda  #$21                       ; ABD3
    sta  $0F                        ; ABD5
    lda  #$A7                       ; ABD7
    sta  $0E                        ; ABD9
    pla                             ; ABDB
    pha                             ; ABDC
    tax                             ; ABDD
    lda  char_hp_lo,x               ; ABDE
    sta  zp_num_lo                  ; ABE1
    lda  char_hp_hi,x               ; ABE3
    sta  zp_num_mid                 ; ABE6
    lda  #$00                       ; ABE8
    sta  zp_num_hi                  ; ABEA
    jsr  DrawNumber                    ; ABEC
    lda  #$21                       ; ABEF
    sta  $0F                        ; ABF1
    lda  #$AB                       ; ABF3
    sta  $0E                        ; ABF5
    pla                             ; ABF7
    pha                             ; ABF8
    tax                             ; ABF9
    lda  char_maxhp_lo,x            ; ABFA
    sta  zp_num_lo                  ; ABFD
    lda  char_maxhp_hi,x            ; ABFF
    sta  zp_num_mid                 ; AC02
    lda  #$00                       ; AC04
    sta  zp_num_hi                  ; AC06
    jsr  DrawNumberTile                    ; AC08
    lda  #$20                       ; AC0B
    sta  $0F                        ; AC0D
    lda  #$D9                       ; AC0F
    sta  $0E                        ; AC11
    lda  $6F2F                      ; AC13
    sta  zp_num_lo                  ; AC16
    lda  $6F30                      ; AC18
    sta  zp_num_mid                 ; AC1B
    lda  #$00                       ; AC1D
    sta  zp_num_hi                  ; AC1F
    jsr  DrawNumber                    ; AC21
    lda  #$21                       ; AC24
    sta  $0F                        ; AC26
    lda  #$39                       ; AC28
    sta  $0E                        ; AC2A
    lda  $6F31                      ; AC2C
    sta  zp_num_lo                  ; AC2F
    lda  $6F32                      ; AC31
    sta  zp_num_mid                 ; AC34
    lda  #$00                       ; AC36
    sta  zp_num_hi                  ; AC38
    jsr  DrawNumber                    ; AC3A
    lda  #$21                       ; AC3D
    sta  $0F                        ; AC3F
    lda  #$99                       ; AC41
    sta  $0E                        ; AC43
    lda  $6F33                      ; AC45
    sta  zp_num_lo                  ; AC48
    lda  $6F34                      ; AC4A
    sta  zp_num_mid                 ; AC4D
    lda  #$00                       ; AC4F
    sta  zp_num_hi                  ; AC51
    jsr  DrawNumber                    ; AC53
    lda  #$21                       ; AC56
    sta  $0F                        ; AC58
    lda  #$F9                       ; AC5A
    sta  $0E                        ; AC5C
    lda  $6F35                      ; AC5E
    sta  zp_num_lo                  ; AC61
    lda  $6F36                      ; AC63
    sta  zp_num_mid                 ; AC66
    lda  #$00                       ; AC68
    sta  zp_num_hi                  ; AC6A
    jsr  DrawNumber                    ; AC6C
    lda  #$22                       ; AC6F
    sta  $0F                        ; AC71
    lda  #$59                       ; AC73
    sta  $0E                        ; AC75
    lda  $6F37                      ; AC77
    sta  zp_num_lo                  ; AC7A
    lda  $6F3A                      ; AC7C
    sta  zp_num_mid                 ; AC7F
    lda  #$00                       ; AC81
    sta  zp_num_hi                  ; AC83
    jsr  DrawNumber                    ; AC85
    lda  #$06                       ; AC88
    sta  zp_num_width               ; AC8A
    lda  #$22                       ; AC8C
    sta  $0F                        ; AC8E
    lda  #$88                       ; AC90
    sta  $0E                        ; AC92
    pla                             ; AC94
    pha                             ; AC95
    tax                             ; AC96
    lda  exp_lo,x                   ; AC97
    sta  zp_num_lo                  ; AC9A
    lda  exp_mid,x                  ; AC9C
    sta  zp_num_mid                 ; AC9F
    lda  exp_hi,x                   ; ACA1
    sta  zp_num_hi                  ; ACA4
    jsr  DrawNumber                    ; ACA6
    lda  #$22                       ; ACA9
    sta  $0F                        ; ACAB
    lda  #$8E                       ; ACAD
    sta  $0E                        ; ACAF
    lda  $6F3F                      ; ACB1
    sta  zp_num_lo                  ; ACB4
    lda  $6F40                      ; ACB6
    sta  zp_num_mid                 ; ACB9
    lda  $6F41                      ; ACBB
    sta  zp_num_hi                  ; ACBE
    jsr  DrawNumberTile                    ; ACC0
    pla                             ; ACC3
    rts                             ; ACC4

StatusExp:
    ldx  $6F1F                      ; ACC5
    lda  party_ids,x                ; ACC8
    tax                             ; ACCB
    lda  exp_lo,x                   ; ACCC
    sta  $6C                        ; ACCF
    lda  exp_mid,x                  ; ACD1
    sta  $6D                        ; ACD4
    lda  exp_hi,x                   ; ACD6
    sta  $6E                        ; ACD9
    lda  $6F3F                      ; ACDB
    sta  $6F                        ; ACDE
    lda  $6F40                      ; ACE0
    sta  $70                        ; ACE3
    lda  $6F41                      ; ACE5
    sta  $71                        ; ACE8
    lda  #$22                       ; ACEA
    sta  $6A                        ; ACEC
    lda  #$A2                       ; ACEE
    sta  $6B                        ; ACF0
    lda  #$00                       ; ACF2
    jsr  DrawGauge                    ; ACF4
    rts                             ; ACF7

DrawGauge:
    asl  a                          ; ACF8
    asl  a                          ; ACF9
    tay                             ; ACFA
    lda  $07                        ; ACFB
    pha                             ; ACFD
    lda  $08                        ; ACFE
    pha                             ; AD00
    lda  $09                        ; AD01
    pha                             ; AD03
    lda  $0A                        ; AD04
    pha                             ; AD06
    lda  GaugeStyles,y                    ; AD07
    sta  $07                        ; AD0A
    iny                             ; AD0C
    lda  GaugeStyles,y                    ; AD0D
    sta  $08                        ; AD10
    iny                             ; AD12
    lda  GaugeStyles,y                    ; AD13
    sta  $09                        ; AD16
    iny                             ; AD18
    lda  GaugeStyles,y                    ; AD19
    sta  $0A                        ; AD1C
    ldx  #$01                       ; AD1E
    lda  $0A                        ; AD20
    lsr  a                          ; AD22
    lsr  a                          ; AD23
    lsr  a                          ; AD24
    clc                             ; AD25
    adc  #$02                       ; AD26
    sta  vram_queue,x               ; AD28
    inx                             ; AD2B
    lda  $6A                        ; AD2C
    sta  vram_queue,x               ; AD2E
    inx                             ; AD31
    lda  $6B                        ; AD32
    sta  vram_queue,x               ; AD34
    inx                             ; AD37
    lda  $07                        ; AD38
    sta  vram_queue,x               ; AD3A
    inx                             ; AD3D
    lda  $0A                        ; AD3E
    lsr  a                          ; AD40
    lsr  a                          ; AD41
    lsr  a                          ; AD42
    tay                             ; AD43
    lda  $08                        ; AD44
@loop:
    sta  vram_queue,x               ; AD46
    inx                             ; AD49
    dey                             ; AD4A
    bne  @loop                      ; AD4B
    lda  $09                        ; AD4D
    sta  vram_queue,x               ; AD4F
    lda  $6C                        ; AD52
    sta  stub_0400                  ; AD54
    lda  $6D                        ; AD57
    sta  $0401                      ; AD59
    lda  $6E                        ; AD5C
    sta  $0402                      ; AD5E
    lda  $0A                        ; AD61
    sta  $0403                      ; AD63
    jsr  Mul24_8                    ; AD66
    lda  $6F                        ; AD69
    sta  $0404                      ; AD6B
    lda  $70                        ; AD6E
    sta  $0405                      ; AD70
    lda  $71                        ; AD73
    sta  $0406                      ; AD75
    jsr  Div32_24                    ; AD78
    ldx  #$05                       ; AD7B
    lda  stub_0400                  ; AD7D
    cmp  $0A                        ; AD80
    bcc  @skip                      ; AD82
    lda  $0A                        ; AD84
@skip:
    cmp  #$08                       ; AD86
    bcc  @skip2                     ; AD88
    beq  @skip2                     ; AD8A
    sbc  #$08                       ; AD8C
    pha                             ; AD8E
    lda  $08                        ; AD8F
    clc                             ; AD91
    adc  #$08                       ; AD92
    sta  vram_queue,x               ; AD94
    inx                             ; AD97
    pla                             ; AD98
    bne  @skip                      ; AD99
@skip2:
    clc                             ; AD9B
    adc  $08                        ; AD9C
    sta  vram_queue,x               ; AD9E
    lda  #$01                       ; ADA1
    sta  vram_queue                 ; ADA3
    lda  #$FF                       ; ADA6
    sta  zp_vram_queue_on           ; ADA8
    jsr  WaitNMI                    ; ADAA
    pla                             ; ADAD
    sta  $0A                        ; ADAE
    pla                             ; ADB0
    sta  $09                        ; ADB1
    pla                             ; ADB3
    sta  $08                        ; ADB4
    pla                             ; ADB6
    sta  $07                        ; ADB7
    rts                             ; ADB9

; 6 gauge bars x 4, by DrawGauge's A: left end tile, fill base tile (base + n = n of 8 pixels filled), right end tile, length in pixels (/8 = cells); value/max come from $6C-6E / $6F-71
GaugeStyles:
    .byte $3E,$43,$3F,$D0                                       ; ADBA gauge 0
    .byte $3A,$2B,$3B,$40                                       ; ADBE gauge 1
    .byte $3E,$43,$3F,$40                                       ; ADC2 gauge 2
    .byte $22,$13,$23,$40                                       ; ADC6 gauge 3
    .byte $28,$1A,$29,$40                                       ; ADCA gauge 4
    .byte $18,$0A,$19,$40                                       ; ADCE gauge 5
StatusStats:
    tax                             ; ADD2
    lda  #$05                       ; ADD3
    sta  $0141                      ; ADD5
    lda  zp_cur_bank                ; ADD8
    sta  $0149                      ; ADDA
    lda  #$80                       ; ADDD
    sta  $03                        ; ADDF
    lda  #$06                       ; ADE1
    sta  $02                        ; ADE3
    ldy  #$00                       ; ADE5
    jsr  FarRead_Text               ; ADE7
    pha                             ; ADEA
    iny                             ; ADEB
    jsr  FarRead_Text               ; ADEC
    sta  $03                        ; ADEF
    pla                             ; ADF1
    sta  $02                        ; ADF2
    txa                             ; ADF4
    sta  stub_0400                  ; ADF5
    lda  #$0E                       ; ADF8
    sta  $0402                      ; ADFA
    lda  #$00                       ; ADFD
    sta  $0401                      ; ADFF
    sta  $0403                      ; AE02
    jsr  Mul16                      ; AE05
    lda  $02                        ; AE08
    clc                             ; AE0A
    adc  stub_0400                  ; AE0B
    sta  $02                        ; AE0E
    lda  $03                        ; AE10
    adc  $0401                      ; AE12
    sta  $03                        ; AE15
    lda  char_level,x               ; AE17
    sta  zp_num_hi                  ; AE1A
    ldy  #$02                       ; AE1C
    jsr  FarRead_Text               ; AE1E
    sta  zp_num_lo                  ; AE21
    iny                             ; AE23
    jsr  FarRead_Text               ; AE24
    sta  zp_num_mid                 ; AE27
    jsr  CalcStat                    ; AE29
    lda  zp_num_lo                  ; AE2C
    sta  $6F2F                      ; AE2E
    lda  zp_num_mid                 ; AE31
    sta  $6F30                      ; AE33
    iny                             ; AE36
    jsr  FarRead_Text               ; AE37
    sta  zp_num_lo                  ; AE3A
    iny                             ; AE3C
    jsr  FarRead_Text               ; AE3D
    sta  zp_num_mid                 ; AE40
    jsr  CalcStat                    ; AE42
    lda  zp_num_lo                  ; AE45
    sta  $6F31                      ; AE47
    lda  zp_num_mid                 ; AE4A
    sta  $6F32                      ; AE4C
    iny                             ; AE4F
    jsr  FarRead_Text               ; AE50
    sta  zp_num_lo                  ; AE53
    iny                             ; AE55
    jsr  FarRead_Text               ; AE56
    sta  zp_num_mid                 ; AE59
    jsr  CalcStat                    ; AE5B
    lda  zp_num_lo                  ; AE5E
    sta  $6F33                      ; AE60
    lda  zp_num_mid                 ; AE63
    sta  $6F34                      ; AE65
    iny                             ; AE68
    jsr  FarRead_Text               ; AE69
    sta  zp_num_lo                  ; AE6C
    iny                             ; AE6E
    jsr  FarRead_Text               ; AE6F
    sta  zp_num_mid                 ; AE72
    jsr  CalcStat                    ; AE74
    lda  zp_num_lo                  ; AE77
    sta  $6F35                      ; AE79
    lda  zp_num_mid                 ; AE7C
    sta  $6F36                      ; AE7E
    iny                             ; AE81
    jsr  FarRead_Text               ; AE82
    sta  zp_num_lo                  ; AE85
    iny                             ; AE87
    jsr  FarRead_Text               ; AE88
    sta  zp_num_mid                 ; AE8B
    jsr  CalcStat                    ; AE8D
    lda  zp_num_lo                  ; AE90
    sta  $6F37                      ; AE92
    lda  zp_num_mid                 ; AE95
    sta  $6F3A                      ; AE97
    iny                             ; AE9A
    jsr  FarRead_Text               ; AE9B
    sta  $6F3D                      ; AE9E
    iny                             ; AEA1
    jsr  FarRead_Text               ; AEA2
    sta  $6F3E                      ; AEA5
    lda  helmet,x                   ; AEA8
    beq  @skip                      ; AEAB
    sta  sel_id                     ; AEAD
    lda  #$00                       ; AEB0
    sta  sel_slot                   ; AEB2
    jsr  LoadEquip                    ; AEB5
    jsr  AddEquipStats                    ; AEB8
@skip:
    lda  armor,x                    ; AEBB
    beq  @skip2                     ; AEBE
    sta  sel_id                     ; AEC0
    lda  #$01                       ; AEC3
    sta  sel_slot                   ; AEC5
    jsr  LoadEquip                    ; AEC8
    jsr  AddEquipStats                    ; AECB
@skip2:
    lda  arm,x                      ; AECE
    beq  @skip3                     ; AED1
    sta  sel_id                     ; AED3
    lda  #$02                       ; AED6
    sta  sel_slot                   ; AED8
    jsr  LoadEquip                    ; AEDB
    jsr  AddEquipStats                    ; AEDE
@skip3:
    lda  accessory,x                ; AEE1
    beq  @skip4                     ; AEE4
    sta  sel_id                     ; AEE6
    lda  #$03                       ; AEE9
    sta  sel_slot                   ; AEEB
    jsr  LoadEquip                    ; AEEE
    jsr  AddEquipStats                    ; AEF1
@skip4:
    txa                             ; AEF4
    jsr  LoadExpNeed                ; AEF5
    txa                             ; AEF8
    jsr  AddBonusStats                    ; AEF9
    rts                             ; AEFC

LoadExpNeed:
    tax                             ; AEFD
    lda  #$05                       ; AEFE
    sta  $0141                      ; AF00
    lda  zp_cur_bank                ; AF03
    sta  $0149                      ; AF05
    lda  #$80                       ; AF08
    sta  $03                        ; AF0A
    lda  #$08                       ; AF0C
    sta  $02                        ; AF0E
    ldy  #$00                       ; AF10
    jsr  FarRead_Text               ; AF12
    pha                             ; AF15
    iny                             ; AF16
    jsr  FarRead_Text               ; AF17
    sta  $03                        ; AF1A
    pla                             ; AF1C
    sta  $02                        ; AF1D
    lda  #$00                       ; AF1F
    sta  $8D                        ; AF21
    lda  char_level,x               ; AF23
    asl  a                          ; AF26
    rol  $8D                        ; AF27
    asl  a                          ; AF29
    rol  $8D                        ; AF2A
    clc                             ; AF2C
    adc  $02                        ; AF2D
    sta  $02                        ; AF2F
    lda  $03                        ; AF31
    adc  $8D                        ; AF33
    sta  $03                        ; AF35
    ldy  #$00                       ; AF37
    jsr  FarRead_Text               ; AF39
    sta  $6F41                      ; AF3C
    iny                             ; AF3F
    iny                             ; AF40
    jsr  FarRead_Text               ; AF41
    sta  $6F3F                      ; AF44
    iny                             ; AF47
    jsr  FarRead_Text               ; AF48
    sta  $6F40                      ; AF4B
    rts                             ; AF4E

AddEquipStats:
    lda  $6F2F                      ; AF4F
    clc                             ; AF52
    adc  $6F26                      ; AF53
    sta  $6F2F                      ; AF56
    lda  $6F30                      ; AF59
    adc  #$00                       ; AF5C
    sta  $6F30                      ; AF5E
    lda  $6F31                      ; AF61
    clc                             ; AF64
    adc  $6F27                      ; AF65
    sta  $6F31                      ; AF68
    lda  $6F32                      ; AF6B
    adc  #$00                       ; AF6E
    sta  $6F32                      ; AF70
    lda  $6F33                      ; AF73
    clc                             ; AF76
    adc  $6F28                      ; AF77
    sta  $6F33                      ; AF7A
    lda  $6F34                      ; AF7D
    adc  #$00                       ; AF80
    sta  $6F34                      ; AF82
    lda  $6F35                      ; AF85
    clc                             ; AF88
    adc  $6F29                      ; AF89
    sta  $6F35                      ; AF8C
    lda  $6F36                      ; AF8F
    adc  #$00                       ; AF92
    sta  $6F36                      ; AF94
    lda  $6F37                      ; AF97
    clc                             ; AF9A
    adc  $6F2A                      ; AF9B
    sta  $6F37                      ; AF9E
    lda  $6F3A                      ; AFA1
    adc  #$00                       ; AFA4
    sta  $6F3A                      ; AFA6
    rts                             ; AFA9

CalcStat:
    lda  zp_num_lo                  ; AFAA
    sta  stub_0400                  ; AFAC
    lda  zp_num_mid                 ; AFAF
    sta  $0401                      ; AFB1
    lda  zp_num_hi                  ; AFB4
    sta  $0402                      ; AFB6
    lda  #$00                       ; AFB9
    sta  $0403                      ; AFBB
    jsr  Mul16                      ; AFBE
    lda  #$32                       ; AFC1
    sta  $0404                      ; AFC3
    lda  #$00                       ; AFC6
    sta  $0405                      ; AFC8
    jsr  Div32_16                   ; AFCB
    lda  stub_0400                  ; AFCE
    sta  zp_num_lo                  ; AFD1
    lda  $0401                      ; AFD3
    sta  zp_num_mid                 ; AFD6
    lda  zp_num_hi                  ; AFD8
    cmp  #$64                       ; AFDA
    bcc  @skip                      ; AFDC
    lda  zp_num_lo                  ; AFDE
    clc                             ; AFE0
    adc  #$01                       ; AFE1
    sta  zp_num_lo                  ; AFE3
    lda  zp_num_mid                 ; AFE5
    adc  #$00                       ; AFE7
    sta  zp_num_mid                 ; AFE9
@skip:
    lda  zp_num_lo                  ; AFEB
    clc                             ; AFED
; Status screen stat: ADC #0A here (battle 04:AE7E adds 5)
MenuStatAdd10:
    adc  #$0A                       ; AFEE
    sta  zp_num_lo                  ; AFF0
    lda  zp_num_mid                 ; AFF2
    adc  #$00                       ; AFF4
    sta  zp_num_mid                 ; AFF6
    rts                             ; AFF8

AddBonusStats:
    tax                             ; AFF9
    lda  bonus_attack,x             ; AFFA
    beq  @skip                      ; AFFD
    clc                             ; AFFF
    adc  $6F2F                      ; B000
    sta  $6F2F                      ; B003
    lda  $6F30                      ; B006
    adc  #$00                       ; B009
    sta  $6F30                      ; B00B
@skip:
    lda  bonus_defense,x            ; B00E
    beq  @skip2                     ; B011
    clc                             ; B013
    adc  $6F31                      ; B014
    sta  $6F31                      ; B017
    lda  $6F32                      ; B01A
    adc  #$00                       ; B01D
    sta  $6F32                      ; B01F
@skip2:
    lda  bonus_magic_attack,x       ; B022
    beq  @skip3                     ; B025
    clc                             ; B027
    adc  $6F33                      ; B028
    sta  $6F33                      ; B02B
    lda  $6F34                      ; B02E
    adc  #$00                       ; B031
    sta  $6F34                      ; B033
@skip3:
    lda  bonus_magic_defense,x      ; B036
    beq  @skip4                     ; B039
    clc                             ; B03B
    adc  $6F35                      ; B03C
    sta  $6F35                      ; B03F
    lda  $6F36                      ; B042
    adc  #$00                       ; B045
    sta  $6F36                      ; B047
@skip4:
    lda  bonus_speed,x              ; B04A
    beq  @done                      ; B04D
    clc                             ; B04F
    adc  $6F37                      ; B050
    sta  $6F37                      ; B053
    lda  $6F3A                      ; B056
    adc  #$00                       ; B059
    sta  $6F3A                      ; B05B
@done:
    rts                             ; B05E

StatusWeapon:
    ldx  $6F1F                      ; B05F
    lda  party_ids,x                ; B062
    tax                             ; B065
    lda  weapon,x                   ; B066
    bne  @skip                      ; B069
    rts                             ; B06B

@skip:
    sta  sel_id                     ; B06C
    jsr  LoadWeapon                 ; B06F
    lda  #$07                       ; B072
    sta  $0A                        ; B074
    lda  #$00                       ; B076
    sta  $09                        ; B078
    lda  #$23                       ; B07A
    sta  $0F                        ; B07C
    lda  #$03                       ; B07E
    sta  $0E                        ; B080
    lda  #$05                       ; B082
    sta  $6A                        ; B084
    lda  sel_id                     ; B086
    sta  $69                        ; B089
    jsr  WaitNMI                    ; B08B
    jsr  MenuStringB                ; B08E
    jsr  WaitNMI                    ; B091
    lda  #$01                       ; B094
    sta  $0617                      ; B096
    lda  #$F6                       ; B099
    sta  zp_fill_tile               ; B09B
    lda  #$25                       ; B09D
    sta  $0611                      ; B09F
    lda  #$26                       ; B0A2
    sta  $0612                      ; B0A4
    lda  #$02                       ; B0A7
    sta  zp_num_width               ; B0A9
    lda  #$23                       ; B0AB
    sta  $0F                        ; B0AD
    lda  #$2B                       ; B0AF
    sta  $0E                        ; B0B1
    lda  $6F29                      ; B0B3
    sta  zp_num_lo                  ; B0B6
    lda  #$00                       ; B0B8
    sta  zp_num_mid                 ; B0BA
    sta  zp_num_hi                  ; B0BC
    jsr  QueueNumberTiles2                    ; B0BE
    lda  $6F2A                      ; B0C1
    sta  $6C                        ; B0C4
    lda  $6F2B                      ; B0C6
    sta  $6D                        ; B0C9
    lda  #$00                       ; B0CB
    sta  $6E                        ; B0CD
    lda  $6F2C                      ; B0CF
    sta  $6F                        ; B0D2
    lda  $6F2D                      ; B0D4
    sta  $70                        ; B0D7
    lda  #$00                       ; B0D9
    sta  $71                        ; B0DB
    lda  #$23                       ; B0DD
    sta  $6A                        ; B0DF
    lda  #$2F                       ; B0E1
    sta  $6B                        ; B0E3
    lda  #$02                       ; B0E5
    jsr  DrawGauge                    ; B0E7
    lda  #$03                       ; B0EA
    sta  zp_num_width               ; B0EC
    lda  #$23                       ; B0EE
    sta  $0F                        ; B0F0
    lda  #$39                       ; B0F2
    sta  $0E                        ; B0F4
    lda  $6F25                      ; B0F6
    sta  zp_num_lo                  ; B0F9
    lda  #$00                       ; B0FB
    sta  zp_num_mid                 ; B0FD
    sta  zp_num_hi                  ; B0FF
    jsr  QueueNumber                    ; B101
    lda  $6F2A                      ; B104
    sec                             ; B107
    sbc  $6F2C                      ; B108
    lda  $6F2B                      ; B10B
    sbc  $6F2D                      ; B10E
    bcc  @done                      ; B111
    lda  #$23                       ; B113
    sta  $0F                        ; B115
    lda  #$12                       ; B117
    sta  $0E                        ; B119
    lda  #$40                       ; B11B
    jsr  QueueTiles3                ; B11D
@done:
    rts                             ; B120

StatusMateria:
    ldx  $6F1F                      ; B121
    lda  party_ids,x                ; B124
    tax                             ; B127
    lda  materia,x                  ; B128
    bne  @skip                      ; B12B
    rts                             ; B12D

@skip:
    sta  sel_id                     ; B12E
    jsr  LoadMateria                ; B131
    lda  #$08                       ; B134
    sta  $0A                        ; B136
    lda  #$00                       ; B138
    sta  $09                        ; B13A
    lda  #$23                       ; B13C
    sta  $0F                        ; B13E
    lda  #$43                       ; B140
    sta  $0E                        ; B142
    lda  #$06                       ; B144
    sta  $6A                        ; B146
    lda  sel_id                     ; B148
    sta  $69                        ; B14B
    jsr  WaitNMI                    ; B14D
    jsr  MenuStringB                ; B150
    jsr  WaitNMI                    ; B153
    lda  #$01                       ; B156
    sta  $0617                      ; B158
    lda  #$F6                       ; B15B
    sta  zp_fill_tile               ; B15D
    lda  #$25                       ; B15F
    sta  $0611                      ; B161
    lda  #$26                       ; B164
    sta  $0612                      ; B166
    lda  #$02                       ; B169
    sta  zp_num_width               ; B16B
    lda  #$23                       ; B16D
    sta  $0F                        ; B16F
    lda  #$6B                       ; B171
    sta  $0E                        ; B173
    lda  $6F25                      ; B175
    sta  zp_num_lo                  ; B178
    lda  #$00                       ; B17A
    sta  zp_num_mid                 ; B17C
    sta  zp_num_hi                  ; B17E
    jsr  QueueNumberTiles2                    ; B180
    lda  $6F26                      ; B183
    sta  $6C                        ; B186
    lda  $6F27                      ; B188
    sta  $6D                        ; B18B
    lda  #$00                       ; B18D
    sta  $6E                        ; B18F
    lda  $6F28                      ; B191
    sta  $6F                        ; B194
    lda  $6F29                      ; B196
    sta  $70                        ; B199
    lda  #$00                       ; B19B
    sta  $71                        ; B19D
    lda  #$23                       ; B19F
    sta  $6A                        ; B1A1
    lda  #$6F                       ; B1A3
    sta  $6B                        ; B1A5
    lda  #$02                       ; B1A7
    jsr  DrawGauge                    ; B1A9
    lda  $6F26                      ; B1AC
    sec                             ; B1AF
    sbc  $6F28                      ; B1B0
    lda  $6F27                      ; B1B3
    sbc  $6F29                      ; B1B6
    bcc  @done                      ; B1B9
    lda  #$23                       ; B1BB
    sta  $0F                        ; B1BD
    lda  #$52                       ; B1BF
    sta  $0E                        ; B1C1
    lda  #$40                       ; B1C3
    jsr  QueueTiles3                ; B1C5
@done:
    rts                             ; B1C8

MemberHpFull:
    tax                             ; B1C9
    lda  party_ids,x                ; B1CA
    tax                             ; B1CD
    lda  char_hp_lo,x               ; B1CE
    sec                             ; B1D1
    sbc  char_maxhp_lo,x            ; B1D2
    lda  char_hp_hi,x               ; B1D5
    sbc  char_maxhp_hi,x            ; B1D8
    rts                             ; B1DB

MemberHp:
    tax                             ; B1DC
    lda  party_ids,x                ; B1DD
    tax                             ; B1E0
    lda  char_hp_lo,x               ; B1E1
    ora  char_hp_hi,x               ; B1E4
    rts                             ; B1E7

; copy of 04:B078
ConsumeItem:
    ldx  sel_id                     ; B1E8
    dec  char_maxhp_hi+6,x          ; B1EB
    rts                             ; B1EE

HealParty:
    tax                             ; B1EF
    lda  party_ids,x                ; B1F0
    tax                             ; B1F3
    lda  char_hp_lo,x               ; B1F4
    clc                             ; B1F7
    adc  battle_damage              ; B1F8
    sta  char_hp_lo,x               ; B1FB
    lda  char_hp_hi,x               ; B1FE
    adc  $060D                      ; B201
    sta  char_hp_hi,x               ; B204
    bcs  @skip                      ; B207
    lda  char_maxhp_lo,x            ; B209
    sec                             ; B20C
    sbc  char_hp_lo,x               ; B20D
    lda  char_maxhp_hi,x            ; B210
    sbc  char_hp_hi,x               ; B213
    bcs  @done                      ; B216
@skip:
    lda  char_maxhp_lo,x            ; B218
    sta  char_hp_lo,x               ; B21B
    lda  char_maxhp_hi,x            ; B21E
    sta  char_hp_hi,x               ; B221
@done:
    rts                             ; B224

DrawMemberHp:
    lda  #$01                       ; B225
    sta  $0617                      ; B227
    lda  #$F6                       ; B22A
    sta  zp_fill_tile               ; B22C
    lda  #$3D                       ; B22E
    sta  $0611                      ; B230
    lda  #$04                       ; B233
    sta  zp_num_width               ; B235
    lda  #$21                       ; B237
    sta  $0F                        ; B239
    lda  #$A7                       ; B23B
    sta  $0E                        ; B23D
    ldx  $6F1F                      ; B23F
    lda  party_ids,x                ; B242
    tax                             ; B245
    lda  char_hp_lo,x               ; B246
    sta  zp_num_lo                  ; B249
    lda  char_hp_hi,x               ; B24B
    sta  zp_num_mid                 ; B24E
    lda  #$00                       ; B250
    sta  zp_num_hi                  ; B252
    jsr  QueueNumber                    ; B254
    lda  #$21                       ; B257
    sta  $0F                        ; B259
    lda  #$AB                       ; B25B
    sta  $0E                        ; B25D
    ldx  $6F1F                      ; B25F
    lda  party_ids,x                ; B262
    tax                             ; B265
    lda  char_maxhp_lo,x            ; B266
    sta  zp_num_lo                  ; B269
    lda  char_maxhp_hi,x            ; B26B
    sta  zp_num_mid                 ; B26E
    lda  #$00                       ; B270
    sta  zp_num_hi                  ; B272
    jsr  QueueNumberTile                    ; B274
    lda  #$20                       ; B277
    sta  $0F                        ; B279
    lda  #$D9                       ; B27B
    sta  $0E                        ; B27D
    lda  $6F2F                      ; B27F
    sta  zp_num_lo                  ; B282
    lda  $6F30                      ; B284
    sta  zp_num_mid                 ; B287
    lda  #$00                       ; B289
    sta  zp_num_hi                  ; B28B
    jsr  QueueNumber                    ; B28D
    lda  #$21                       ; B290
    sta  $0F                        ; B292
    lda  #$39                       ; B294
    sta  $0E                        ; B296
    lda  $6F31                      ; B298
    sta  zp_num_lo                  ; B29B
    lda  $6F32                      ; B29D
    sta  zp_num_mid                 ; B2A0
    lda  #$00                       ; B2A2
    sta  zp_num_hi                  ; B2A4
    jsr  QueueNumber                    ; B2A6
    lda  #$21                       ; B2A9
    sta  $0F                        ; B2AB
    lda  #$99                       ; B2AD
    sta  $0E                        ; B2AF
    lda  $6F33                      ; B2B1
    sta  zp_num_lo                  ; B2B4
    lda  $6F34                      ; B2B6
    sta  zp_num_mid                 ; B2B9
    lda  #$00                       ; B2BB
    sta  zp_num_hi                  ; B2BD
    jsr  QueueNumber                    ; B2BF
    lda  #$21                       ; B2C2
    sta  $0F                        ; B2C4
    lda  #$F9                       ; B2C6
    sta  $0E                        ; B2C8
    lda  $6F35                      ; B2CA
    sta  zp_num_lo                  ; B2CD
    lda  $6F36                      ; B2CF
    sta  zp_num_mid                 ; B2D2
    lda  #$00                       ; B2D4
    sta  zp_num_hi                  ; B2D6
    jsr  QueueNumber                    ; B2D8
    lda  #$22                       ; B2DB
    sta  $0F                        ; B2DD
    lda  #$59                       ; B2DF
    sta  $0E                        ; B2E1
    lda  $6F37                      ; B2E3
    sta  zp_num_lo                  ; B2E6
    lda  $6F3A                      ; B2E8
    sta  zp_num_mid                 ; B2EB
    lda  #$00                       ; B2ED
    sta  zp_num_hi                  ; B2EF
    jsr  QueueNumber                    ; B2F1
    rts                             ; B2F4

MemberPortraitPalette:
    ldx  $6F1F                      ; B2F5
    lda  party_ids,x                ; B2F8
    clc                             ; B2FB
    adc  #$01                       ; B2FC
    jsr  PortraitPtr                    ; B2FE
    ldx  #$10                       ; B301
    ldy  #$00                       ; B303
@loop:
    jsr  $0130                      ; B305
    sta  palette_buf,x              ; B308
    inx                             ; B30B
    iny                             ; B30C
    cpy  #$0C                       ; B30D
    bcc  @loop                      ; B30F
    ldx  #$01                       ; B311
    lda  #$0C                       ; B313
    sta  vram_queue,x               ; B315
    inx                             ; B318
    lda  #$3F                       ; B319
    sta  vram_queue,x               ; B31B
    inx                             ; B31E
    lda  #$10                       ; B31F
    sta  vram_queue,x               ; B321
    inx                             ; B324
    ldy  #$00                       ; B325
@loop2:
    jsr  $0130                      ; B327
    sta  vram_queue,x               ; B32A
    inx                             ; B32D
    iny                             ; B32E
    cpy  #$0C                       ; B32F
    bne  @loop2                     ; B331
    lda  #$01                       ; B333
    sta  vram_queue                 ; B335
    lda  #$FF                       ; B338
    sta  zp_vram_queue_on           ; B33A
    jsr  WaitNMI                    ; B33C
    rts                             ; B33F

EquipOfActor:
    lda  battle_actor               ; B340
    sta  $6F1F                      ; B343
    jsr  ShowEquipScreen                    ; B346
EquipOfActor_Loop:
    jsr  WaitNMI                    ; B349
    ldx  #$08                       ; B34C
    lda  zp_joy_new                 ; B34E
@loop:
    lsr  a                          ; B350
    bcs  @skip                      ; B351
    dex                             ; B353
    bne  @loop                      ; B354
    beq  EquipOfActor_Loop                      ; B356
@skip:
    dex                             ; B358
    txa                             ; B359
    asl  a                          ; B35A
    tax                             ; B35B
    lda  EquipOfActorTable,x                    ; B35C
    sta  $02                        ; B35F
    inx                             ; B361
    lda  EquipOfActorTable,x                    ; B362
    sta  $03                        ; B365
    jmp  ($02)                      ; B367

EquipOfActorTable:
    .word EquipOfActorTable_00, EquipOfActorTable_01, EquipOfActorTable_02, EquipOfActorTable_02                                ; B36A
    .word EquipOfActorTable_04, EquipOfActorTable_05, EquipOfActorTable_04, EquipOfActorTable_05                                ; B372
EquipOfActorTable_01:
    clc                             ; B37A
    rts                             ; B37B

EquipOfActorTable_02:
    jmp  EquipOfActor_Loop                      ; B37C

EquipOfActorTable_04:
    lda  party_count                ; B37F
    cmp  #$02                       ; B382
    bcc  EquipOfActor_Loop                      ; B384
    ldx  $6F1F                      ; B386
    dex                             ; B389
    bpl  EquipOfActor_Loop2                      ; B38A
    ldx  party_count                ; B38C
    dex                             ; B38F
EquipOfActor_Loop2:
    stx  $6F1F                      ; B390
    jsr  ScreenOff                  ; B393
    jsr  ShowEquipScreen                    ; B396
    jmp  EquipOfActor_Loop                      ; B399

EquipOfActorTable_05:
    lda  party_count                ; B39C
    cmp  #$02                       ; B39F
    bcc  EquipOfActor_Loop                      ; B3A1
    ldx  $6F1F                      ; B3A3
    inx                             ; B3A6
    cpx  party_count                ; B3A7
    bcc  EquipOfActor_Loop2                      ; B3AA
    ldx  #$00                       ; B3AC
    beq  EquipOfActor_Loop2                      ; B3AE
EquipOfActorTable_00:
    lda  #$01                       ; B3B0
    sta  $6F21                      ; B3B2
    jsr  EquipSlotCursor                    ; B3B5
    jsr  DrawFrameBB6F                    ; B3B8
    jsr  DrawFrameB89D                    ; B3BB
    jsr  DrawEquipSlots                    ; B3BE
EquipOfActor_Tail:
    lda  #$00                       ; B3C1
    sta  $DB                        ; B3C3
    sta  $DC                        ; B3C5
EquipOfActor_Loop3:
    jsr  BlinkCursor                ; B3C7
    jsr  WaitNMI                    ; B3CA
    ldx  #$08                       ; B3CD
    lda  zp_joy_new                 ; B3CF
@loop:
    lsr  a                          ; B3D1
    bcs  @skip                      ; B3D2
    dex                             ; B3D4
    bne  @loop                      ; B3D5
    beq  EquipOfActor_Loop3                      ; B3D7
@skip:
    dex                             ; B3D9
    txa                             ; B3DA
    asl  a                          ; B3DB
    tax                             ; B3DC
    lda  EquipOfActorTable2,x                    ; B3DD
    sta  $02                        ; B3E0
    inx                             ; B3E2
    lda  EquipOfActorTable2,x                    ; B3E3
    sta  $03                        ; B3E6
    jmp  ($02)                      ; B3E8

EquipOfActorTable2:
    .word EquipOfActorTable2_00, EquipOfActorTable2_01, EquipOfActorTable2_02, EquipOfActorTable2_02                                ; B3EB
    .word EquipOfActorTable2_04, EquipOfActorTable2_05, EquipOfActorTable2_06, EquipOfActorTable2_06                                ; B3F3
EquipOfActorTable2_01:
    jsr  HideCursor                 ; B3FB
    jsr  ClearEquipRows                    ; B3FE
    jmp  EquipOfActor_Loop                      ; B401

EquipOfActorTable2_02:
    jmp  EquipOfActor_Loop3                      ; B404

EquipOfActorTable2_06:
    lda  $6F21                      ; B407
    eor  #$01                       ; B40A
    beq  EquipOfActor_Loop3                      ; B40C
    cmp  #$02                       ; B40E
    beq  EquipOfActor_Loop3                      ; B410
EquipOfActor_Loop4:
    sta  $6F21                      ; B412
    jsr  EquipSlotCursor                    ; B415
    jsr  ClearEquipInfo                    ; B418
    jsr  DrawEquipSlots                    ; B41B
    jmp  EquipOfActor_Tail                      ; B41E

EquipOfActorTable2_05:
    lda  $6F21                      ; B421
    clc                             ; B424
    adc  #$02                       ; B425
    and  #$07                       ; B427
    beq  @skip                      ; B429
    bne  EquipOfActor_Loop4                      ; B42B
@skip:
    lda  #$04                       ; B42D
    bne  EquipOfActor_Loop4                      ; B42F
EquipOfActorTable2_04:
    lda  $6F21                      ; B431
    sec                             ; B434
    sbc  #$02                       ; B435
    and  #$07                       ; B437
    cmp  #$02                       ; B439
    beq  @skip                      ; B43B
    bne  EquipOfActor_Loop4                      ; B43D
@skip:
    lda  #$06                       ; B43F
    bne  EquipOfActor_Loop4                      ; B441
EquipOfActorTable2_00:
    jsr  HideCursor                 ; B443
    jsr  ClearEquipRows                    ; B446
    lda  sel_slot                   ; B449
    cmp  #$04                       ; B44C
    bcc  @skip                      ; B44E
    jmp  @skip2                     ; B450

@skip:
    jsr  DrawFrameBB71                    ; B453
    jsr  DrawFrameB89F                    ; B456
    jsr  BuildEquipChoices                    ; B459
    lda  #$00                       ; B45C
    sta  $0613                      ; B45E
    jsr  DrawEquipChoices                    ; B461
    lda  #$00                       ; B464
    sta  $6F22                      ; B466
    jsr  EquipChoiceCursor                    ; B469
    jsr  DrawEquipChoiceInfo                    ; B46C
    jmp  EquipOfActor_Tail2                      ; B46F

@skip2:
    jsr  DrawFrameBB6F                    ; B472
    jsr  DrawFrameB89D                    ; B475
    lda  sel_slot                   ; B478
    cmp  #$05                       ; B47B
    bcc  @skip3                     ; B47D
    jmp  @skip4                     ; B47F

@skip3:
    jsr  BuildWeaponChoices                    ; B482
    lda  #$00                       ; B485
    sta  $0613                      ; B487
    jsr  DrawWeaponChoices                    ; B48A
    lda  #$00                       ; B48D
    sta  $6F22                      ; B48F
    jsr  EquipChoiceCursor                    ; B492
    jmp  WeaponChoicePageNo_Tail                      ; B495

@skip4:
    jsr  BuildMateriaChoices                    ; B498
    lda  #$00                       ; B49B
    sta  $0613                      ; B49D
    jsr  DrawMateriaChoices                    ; B4A0
    lda  #$00                       ; B4A3
    sta  $6F22                      ; B4A5
    jsr  EquipChoiceCursor                    ; B4A8
    jmp  DrawMateriaChoiceRow_Tail                      ; B4AB

EquipOfActor_Tail2:
    lda  #$00                       ; B4AE
    sta  $DB                        ; B4B0
    sta  $DC                        ; B4B2
EquipOfActor_Tail3:
    jsr  BlinkCursor                ; B4B4
    jsr  WaitNMI                    ; B4B7
    ldx  #$08                       ; B4BA
    lda  zp_joy_new                 ; B4BC
@loop:
    lsr  a                          ; B4BE
    bcs  @skip                      ; B4BF
    dex                             ; B4C1
    bne  @loop                      ; B4C2
    beq  EquipOfActor_Tail3                      ; B4C4
@skip:
    dex                             ; B4C6
    txa                             ; B4C7
    asl  a                          ; B4C8
    tax                             ; B4C9
    lda  EquipOfActorTable3,x                    ; B4CA
    sta  $02                        ; B4CD
    inx                             ; B4CF
    lda  EquipOfActorTable3,x                    ; B4D0
    sta  $03                        ; B4D3
    jmp  ($02)                      ; B4D5

EquipOfActorTable3:
    .word EquipOfActorTable3_00, EquipOfActorTable3_01, EquipOfActorTable3_02, EquipOfActorTable3_02                                ; B4D8
    .word EquipOfActorTable3_04, EquipOfActorTable3_05, EquipOfActorTable3_06, EquipOfActorTable3_07                                ; B4E0
EquipOfActorTable3_01:
    jsr  HideCursor                 ; B4E8
    jsr  HideSprites40                    ; B4EB
    jsr  ClearEquipRows                    ; B4EE
    jsr  EquipSlotCursor                    ; B4F1
    jsr  DrawFrameBB6F                    ; B4F4
    jsr  DrawFrameB89D                    ; B4F7
    jsr  DrawEquipSlots                    ; B4FA
    jmp  EquipOfActor_Tail                      ; B4FD

EquipOfActorTable3_02:
    jmp  EquipOfActor_Tail3                      ; B500

EquipOfActorTable3_04:
    lda  $0615                      ; B503
    cmp  #$02                       ; B506
    bcc  EquipOfActor_Tail3                      ; B508
    ldx  $6F22                      ; B50A
    dex                             ; B50D
    bpl  EquipOfActor_Loop5                      ; B50E
    ldx  $0615                      ; B510
    dex                             ; B513
EquipOfActor_Loop5:
    stx  $6F22                      ; B514
    jsr  EquipChoiceCursor                    ; B517
    jsr  ClearEquipStats                    ; B51A
    jsr  DrawEquipChoiceInfo                    ; B51D
    jmp  EquipOfActor_Tail2                      ; B520

EquipOfActorTable3_05:
    lda  $0615                      ; B523
    cmp  #$02                       ; B526
    bcc  EquipOfActor_Tail3                      ; B528
    ldx  $6F22                      ; B52A
    inx                             ; B52D
    cpx  $0615                      ; B52E
    bcc  EquipOfActor_Loop5                      ; B531
    ldx  #$00                       ; B533
    beq  EquipOfActor_Loop5                      ; B535
EquipOfActorTable3_06:
    lda  $0614                      ; B537
    cmp  #$02                       ; B53A
    bcc  EquipOfActor_Loop7                      ; B53C
    ldx  $0613                      ; B53E
    dex                             ; B541
    bpl  EquipOfActor_Loop6                      ; B542
    ldx  $0614                      ; B544
    dex                             ; B547
EquipOfActor_Loop6:
    stx  $0613                      ; B548
    jsr  HideCursor                 ; B54B
    jsr  ClearEquipCompare                    ; B54E
    jsr  QueueDivider238E                    ; B551
    jsr  ClearEquipStats                    ; B554
    jsr  DrawEquipChoices                    ; B557
    lda  #$00                       ; B55A
    sta  $6F22                      ; B55C
    jsr  EquipChoiceCursor                    ; B55F
    jsr  DrawEquipChoiceInfo                    ; B562
    jmp  EquipOfActor_Tail2                      ; B565

EquipOfActor_Loop7:
    jmp  EquipOfActor_Tail3                      ; B568

EquipOfActorTable3_07:
    lda  $0614                      ; B56B
    cmp  #$02                       ; B56E
    bcc  EquipOfActor_Loop7                      ; B570
    ldx  $0613                      ; B572
    inx                             ; B575
    cpx  $0614                      ; B576
    bcc  EquipOfActor_Loop6                      ; B579
    ldx  #$00                       ; B57B
    beq  EquipOfActor_Loop6                      ; B57D
ShowEquipScreen:
    jsr  HideSprites                ; B57F
    jsr  WaitNMI                    ; B582
    lda  #$02                       ; B585
    sta  $A9                        ; B587
    jsr  LoadFullScreen                    ; B589
    lda  #$03                       ; B58C
    sta  $0618                      ; B58E
    lda  #$02                       ; B591
    sta  $0619                      ; B593
    jsr  LoadFontTiles                    ; B596
    jsr  UploadHandCursorAt1100                    ; B599
    jsr  DrawEquipScreen                    ; B59C
    jsr  ScreenOn                   ; B59F
    rts                             ; B5A2

DrawEquipScreen:
    lda  #$03                       ; B5A3
    sta  $0A                        ; B5A5
    lda  #$C0                       ; B5A7
    sta  $09                        ; B5A9
    jsr  StatusName                    ; B5AB
    jsr  WaitNMI                    ; B5AE
    jsr  StatusPortrait                    ; B5B1
    lda  #$00                       ; B5B4
@loop:
    pha                             ; B5B6
    jsr  DrawEquippedName                    ; B5B7
    pla                             ; B5BA
    clc                             ; B5BB
    adc  #$01                       ; B5BC
    cmp  #$06                       ; B5BE
    bcc  @loop                      ; B5C0
    jsr  WaitNMI                    ; B5C2
    rts                             ; B5C5

UploadHandCursorAt1100:
    lda  #$11                       ; B5C6
    sta  $0A                        ; B5C8
    lda  #$00                       ; B5CA
    sta  $09                        ; B5CC
    jsr  UploadHandCursorTiles                    ; B5CE
    rts                             ; B5D1

EquipSlotCursor:
    lda  $6F21                      ; B5D2
    asl  a                          ; B5D5
    tax                             ; B5D6
    lda  EquipSlotCursorPos,x                    ; B5D7
    sta  zp_sprite_x                ; B5DA
    inx                             ; B5DC
    lda  EquipSlotCursorPos,x                    ; B5DD
    sta  zp_battle_cursor_y         ; B5E0
    ldx  #$F0                       ; B5E2
    lda  #$10                       ; B5E4
    jsr  DrawSprite2x2              ; B5E6
    rts                             ; B5E9

; 8 x (x, y) of the hand cursor by $6F21: two columns (x 10, 78) by four rows (y 30-78)
EquipSlotCursorPos:
    .byte $10,$30                                               ; B5EA entry 0
    .byte $78,$30                                               ; B5EC entry 1
    .byte $10,$48                                               ; B5EE entry 2
    .byte $78,$48                                               ; B5F0 entry 3
    .byte $10,$60                                               ; B5F2 entry 4
    .byte $78,$60                                               ; B5F4 entry 5
    .byte $10,$78                                               ; B5F6 entry 6
    .byte $78,$78                                               ; B5F8 entry 7
; OAM entries F0-FF
HideCursor:
    ldx  #$F0                       ; B5FA
    jsr  HideSpriteGroup            ; B5FC
    rts                             ; B5FF

DrawEquippedName:
    pha                             ; B600
    asl  a                          ; B601
    asl  a                          ; B602
    tax                             ; B603
    lda  EquippedNameAddrs,x                    ; B604
    sta  $0A                        ; B607
    inx                             ; B609
    lda  EquippedNameAddrs,x                    ; B60A
    sta  $09                        ; B60D
    inx                             ; B60F
    lda  EquippedNameAddrs,x                    ; B610
    sta  $0F                        ; B613
    inx                             ; B615
    lda  EquippedNameAddrs,x                    ; B616
    sta  $0E                        ; B619
    pla                             ; B61B
    pha                             ; B61C
    clc                             ; B61D
    adc  #$01                       ; B61E
    sta  $6A                        ; B620
    pla                             ; B622
    pha                             ; B623
    sta  $69                        ; B624
    asl  a                          ; B626
    asl  a                          ; B627
    asl  a                          ; B628
    sec                             ; B629
    sbc  $69                        ; B62A
    ldx  $6F1F                      ; B62C
    clc                             ; B62F
    adc  party_ids,x                ; B630
    tax                             ; B633
    lda  helmet,x                   ; B634
    beq  @skip                      ; B637
    sta  $69                        ; B639
    jsr  WaitNMI                    ; B63B
    jsr  MenuStringB                ; B63E
@skip:
    pla                             ; B641
    rts                             ; B642

; by slot A 0-5 (helmet, armor, arm, accessory, weapon, materia): CHR address hi, lo for the name's glyphs ($0A/$09: 04C0 + 100 x A) and nametable address hi, lo ($0F/$0E)
EquippedNameAddrs:
    .byte $04,$C0,$20,$D4                                       ; B643 slot 0
    .byte $05,$C0,$21,$34                                       ; B647 slot 1
    .byte $06,$C0,$21,$94                                       ; B64B slot 2
    .byte $07,$C0,$21,$F4                                       ; B64F slot 3
    .byte $08,$C0,$21,$87                                       ; B653 slot 4
    .byte $09,$C0,$21,$E7                                       ; B657 slot 5
DrawEquipSlots:
    ldx  $6F21                      ; B65B
    lda  EquipEntrySlot,x                    ; B65E
    sta  sel_slot                   ; B661
    asl  a                          ; B664
    asl  a                          ; B665
    asl  a                          ; B666
    sec                             ; B667
    sbc  sel_slot                   ; B668
    ldx  $6F1F                      ; B66B
    clc                             ; B66E
    adc  party_ids,x                ; B66F
    tax                             ; B672
    lda  helmet,x                   ; B673
    beq  @done                      ; B676
    sta  sel_id                     ; B678
    lda  sel_slot                   ; B67B
    cmp  #$04                       ; B67E
    bcc  @skip                      ; B680
    jmp  @skip2                     ; B682

@done:
    rts                             ; B685

@skip:
    jsr  LoadEquip                    ; B686
    lda  #$00                       ; B689
    sta  $0617                      ; B68B
    lda  #$05                       ; B68E
    sta  zp_fill_tile               ; B690
    lda  #$39                       ; B692
    sta  $0611                      ; B694
    lda  #$03                       ; B697
    sta  zp_num_width               ; B699
    lda  #$0A                       ; B69B
    sta  $0A                        ; B69D
    lda  #$C0                       ; B69F
    sta  $09                        ; B6A1
    lda  #$06                       ; B6A3
    asl  a                          ; B6A5
    tax                             ; B6A6
    lda  EquipSlotsInfoAddrs,x                    ; B6A7
    sta  $0F                        ; B6AA
    inx                             ; B6AC
    lda  EquipSlotsInfoAddrs,x                    ; B6AD
    sta  $0E                        ; B6B0
    lda  #$00                       ; B6B2
    sta  $6A                        ; B6B4
    lda  $6F2B                      ; B6B6
    clc                             ; B6B9
    adc  #$09                       ; B6BA
    sta  $69                        ; B6BC
    jsr  MenuString                 ; B6BE
    jsr  WaitNMI                    ; B6C1
    lda  #$00                       ; B6C4
@loop:
    pha                             ; B6C6
    asl  a                          ; B6C7
    tax                             ; B6C8
    lda  EquipSlotsInfoAddrs,x                    ; B6C9
    sta  $0F                        ; B6CC
    inx                             ; B6CE
    lda  EquipSlotsInfoAddrs,x                    ; B6CF
    sta  $0E                        ; B6D2
    lda  #$00                       ; B6D4
    sta  $6A                        ; B6D6
    pla                             ; B6D8
    pha                             ; B6D9
    clc                             ; B6DA
    adc  #$0E                       ; B6DB
    sta  $69                        ; B6DD
    jsr  MenuString                 ; B6DF
    jsr  WaitNMI                    ; B6E2
    lda  $0E                        ; B6E5
    clc                             ; B6E7
    adc  #$20                       ; B6E8
    sta  $0E                        ; B6EA
    lda  $0F                        ; B6EC
    adc  #$00                       ; B6EE
    sta  $0F                        ; B6F0
    pla                             ; B6F2
    pha                             ; B6F3
    tax                             ; B6F4
    lda  $6F25,x                    ; B6F5
    sta  zp_num_lo                  ; B6F8
    lda  #$00                       ; B6FA
    sta  zp_num_mid                 ; B6FC
    sta  zp_num_hi                  ; B6FE
    jsr  QueueNumberTile                    ; B700
    pla                             ; B703
    clc                             ; B704
    adc  #$01                       ; B705
    cmp  #$06                       ; B707
    bcc  @loop                      ; B709
    rts                             ; B70B

@skip2:
    beq  @skip3                     ; B70C
    jmp  @skip4                     ; B70E

@skip3:
    jsr  LoadWeapon                 ; B711
    lda  #$01                       ; B714
    sta  $0617                      ; B716
    lda  #$F6                       ; B719
    sta  zp_fill_tile               ; B71B
    lda  #$34                       ; B71D
    sta  $0611                      ; B71F
    lda  #$35                       ; B722
    sta  $0612                      ; B724
    lda  #$02                       ; B727
    sta  zp_num_width               ; B729
    lda  #$22                       ; B72B
    sta  $0F                        ; B72D
    lda  #$E6                       ; B72F
    sta  $0E                        ; B731
    lda  $6F29                      ; B733
    sta  zp_num_lo                  ; B736
    lda  #$00                       ; B738
    sta  zp_num_mid                 ; B73A
    sta  zp_num_hi                  ; B73C
    jsr  QueueNumberTiles2                    ; B73E
    lda  $6F2A                      ; B741
    sta  $6C                        ; B744
    lda  $6F2B                      ; B746
    sta  $6D                        ; B749
    lda  #$00                       ; B74B
    sta  $6E                        ; B74D
    lda  $6F2C                      ; B74F
    sta  $6F                        ; B752
    lda  $6F2D                      ; B754
    sta  $70                        ; B757
    lda  #$00                       ; B759
    sta  $71                        ; B75B
    lda  #$22                       ; B75D
    sta  $6A                        ; B75F
    lda  #$EB                       ; B761
    sta  $6B                        ; B763
    lda  #$01                       ; B765
    jsr  DrawGauge                    ; B767
    lda  #$03                       ; B76A
    sta  zp_num_width               ; B76C
    lda  #$22                       ; B76E
    sta  $0F                        ; B770
    lda  #$F6                       ; B772
    sta  $0E                        ; B774
    lda  $6F25                      ; B776
    sta  zp_num_lo                  ; B779
    lda  #$00                       ; B77B
    sta  zp_num_mid                 ; B77D
    sta  zp_num_hi                  ; B77F
    jsr  QueueNumber                    ; B781
    lda  $6F2A                      ; B784
    sec                             ; B787
    sbc  $6F2C                      ; B788
    lda  $6F2B                      ; B78B
    sbc  $6F2D                      ; B78E
    bcc  @done2                     ; B791
    lda  #$22                       ; B793
    sta  $0F                        ; B795
    lda  #$CE                       ; B797
    sta  $0E                        ; B799
    lda  #$36                       ; B79B
    jsr  QueueTiles3                ; B79D
@done2:
    rts                             ; B7A0

@skip4:
    jsr  LoadMateria                ; B7A1
    lda  #$01                       ; B7A4
    sta  $0617                      ; B7A6
    lda  #$F6                       ; B7A9
    sta  zp_fill_tile               ; B7AB
    lda  #$34                       ; B7AD
    sta  $0611                      ; B7AF
    lda  #$35                       ; B7B2
    sta  $0612                      ; B7B4
    lda  #$02                       ; B7B7
    sta  zp_num_width               ; B7B9
    lda  #$22                       ; B7BB
    sta  $0F                        ; B7BD
    lda  #$E6                       ; B7BF
    sta  $0E                        ; B7C1
    lda  $6F25                      ; B7C3
    sta  zp_num_lo                  ; B7C6
    lda  #$00                       ; B7C8
    sta  zp_num_mid                 ; B7CA
    sta  zp_num_hi                  ; B7CC
    jsr  QueueNumberTiles2                    ; B7CE
    lda  $6F26                      ; B7D1
    sta  $6C                        ; B7D4
    lda  $6F27                      ; B7D6
    sta  $6D                        ; B7D9
    lda  #$00                       ; B7DB
    sta  $6E                        ; B7DD
    lda  $6F28                      ; B7DF
    sta  $6F                        ; B7E2
    lda  $6F29                      ; B7E4
    sta  $70                        ; B7E7
    lda  #$00                       ; B7E9
    sta  $71                        ; B7EB
    lda  #$22                       ; B7ED
    sta  $6A                        ; B7EF
    lda  #$EB                       ; B7F1
    sta  $6B                        ; B7F3
    lda  #$01                       ; B7F5
    jsr  DrawGauge                    ; B7F7
    lda  $6F26                      ; B7FA
    sec                             ; B7FD
    sbc  $6F28                      ; B7FE
    lda  $6F27                      ; B801
    sbc  $6F29                      ; B804
    bcc  @done3                     ; B807
    lda  #$22                       ; B809
    sta  $0F                        ; B80B
    lda  #$CE                       ; B80D
    sta  $0E                        ; B80F
    lda  #$36                       ; B811
    jsr  QueueTiles3                ; B813
@done3:
    rts                             ; B816

; by equip-screen entry $6F21 0-7 (EquipSlotCursorPos order): the equipment slot it shows, sel_slot: 0 0 0 1 4 2 5 3
EquipEntrySlot:
    .byte $00,$00,$00,$01,$04,$02,$05,$03                           ; B817
; nametable addresses (hi, lo) for DrawEquipSlots: 0-5 the six stat labels, 6 the name (22A4)
EquipSlotsInfoAddrs:
    .byte $22,$E4                                               ; B81F stat label 0
    .byte $22,$EC                                               ; B821 stat label 1
    .byte $22,$F4                                               ; B823 stat label 2
    .byte $23,$24                                               ; B825 stat label 3
    .byte $23,$2C                                               ; B827 stat label 4
    .byte $23,$34                                               ; B829 stat label 5
    .byte $22,$A4                                               ; B82B name
DrawFrameB89D:
    lda  DrawFrameB89DData                      ; B82D
    sta  $02                        ; B830
    lda  DrawFrameB89DData2                      ; B832
    sta  $03                        ; B835
    bne  DrawFrameB89F_Tail                      ; B837
DrawFrameB89F:
    lda  DrawFrameB89FData                      ; B839
    sta  $02                        ; B83C
    lda  DrawFrameB89FData2                      ; B83E
    sta  $03                        ; B841
DrawFrameB89F_Tail:
    lda  #$22                       ; B843
    sta  $0F                        ; B845
    lda  #$60                       ; B847
    sta  $0E                        ; B849
    lda  #$05                       ; B84B
    sta  $9C                        ; B84D
@loop:
    ldx  #$01                       ; B84F
    lda  #$40                       ; B851
    sta  vram_queue,x               ; B853
    sta  $9D                        ; B856
    inx                             ; B858
    lda  $0F                        ; B859
    sta  vram_queue,x               ; B85B
    inx                             ; B85E
    lda  $0E                        ; B85F
    sta  vram_queue,x               ; B861
    inx                             ; B864
    ldy  #$00                       ; B865
@loop2:
    lda  ($02),y                    ; B867
    sta  vram_queue,x               ; B869
    inx                             ; B86C
    iny                             ; B86D
    dec  $9D                        ; B86E
    bne  @loop2                     ; B870
    lda  #$01                       ; B872
    sta  vram_queue                 ; B874
    lda  #$FF                       ; B877
    sta  zp_vram_queue_on           ; B879
    jsr  WaitNMI                    ; B87B
    lda  $02                        ; B87E
    clc                             ; B880
    adc  #$40                       ; B881
    sta  $02                        ; B883
    lda  $03                        ; B885
    adc  #$00                       ; B887
    sta  $03                        ; B889
    lda  $0E                        ; B88B
    clc                             ; B88D
    adc  #$40                       ; B88E
    sta  $0E                        ; B890
    lda  $0F                        ; B892
    adc  #$00                       ; B894
    sta  $0F                        ; B896
    dec  $9C                        ; B898
    bne  @loop                      ; B89A
    rts                             ; B89C

DrawFrameB89DData:
    .byte <WideBoxTiles                                                ; B89D
DrawFrameB89DData2:
    .byte >WideBoxTiles                                                ; B89E
DrawFrameB89FData:
    .byte <TwoBoxTiles                                                ; B89F
DrawFrameB89FData2:
    .byte >TwoBoxTiles                                                ; B8A0
WideBoxTiles:
    .byte $00,$01,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02; B8A1
    .byte $02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$03; B8B0
    .byte $00,$00,$04,$05,$05,$05,$05,$05,$05,$05,$05,$05,$05,$05,$05,$05; B8C0
    .byte $05,$05,$05,$05,$05,$05,$05,$05,$05,$05,$05,$05,$05,$05,$05,$06; B8D0
    .byte $00,$00,$04,$05,$05,$05,$05,$05,$05,$05,$05,$05,$05,$05,$05,$05; B8E0
    .byte $05,$05,$05,$05,$05,$05,$05,$05,$05,$05,$05,$05,$05,$05,$05,$06; B8F0
    .byte $00,$00,$04,$05,$05,$05,$05,$05,$05,$05,$05,$05,$05,$05,$05,$05; B900
    .byte $05,$05,$05,$05,$05,$05,$05,$05,$05,$05,$05,$05,$05,$05,$05,$06; B910
    .byte $00,$00,$04,$05,$05,$05,$05,$05,$05,$05,$05,$05,$05,$05,$05,$05; B920
    .byte $05,$05,$05,$05,$05,$05,$05,$05,$05,$05,$05,$05,$05,$05,$05,$06; B930
    .byte $00,$00,$04,$05,$05,$05,$05,$05,$05,$05,$05,$05,$05,$05,$05,$05; B940
    .byte $05,$05,$05,$05,$05,$05,$05,$05,$05,$05,$05,$05,$05,$05,$05,$06; B950
    .byte $00,$00,$04,$05,$05,$05,$05,$05,$05,$05,$05,$05,$05,$05,$05,$05; B960
    .byte $05,$05,$05,$05,$05,$05,$05,$05,$05,$05,$05,$05,$05,$05,$05,$06; B970
    .byte $00,$00,$04,$05,$05,$05,$05,$05,$05,$05,$05,$05,$05,$05,$05,$05; B980
    .byte $05,$05,$05,$05,$05,$05,$05,$05,$05,$05,$05,$05,$05,$05,$05,$06; B990
    .byte $00,$00,$04,$05,$05,$05,$05,$05,$05,$05,$05,$05,$05,$05,$05,$05; B9A0
    .byte $05,$05,$05,$05,$05,$05,$05,$05,$05,$05,$05,$05,$05,$05,$05,$06; B9B0
    .byte $00,$00,$07,$08,$08,$08,$08,$08,$08,$08,$08,$08,$08,$08,$08,$08; B9C0
    .byte $08,$08,$08,$08,$08,$08,$08,$08,$08,$08,$08,$08,$08,$08,$08,$09; B9D0
    .byte $00                                                   ; B9E0
TwoBoxTiles:
    .byte $00,$01,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02; B9E1
    .byte $02,$03,$01,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$03; B9F0
    .byte $00,$00,$04,$05,$05,$05,$05,$05,$05,$05,$05,$05,$05,$05,$05,$05; BA00
    .byte $05,$06,$04,$05,$05,$05,$05,$05,$05,$05,$05,$05,$05,$05,$05,$06; BA10
    .byte $00,$00,$04,$05,$05,$05,$05,$05,$05,$05,$05,$05,$05,$05,$05,$05; BA20
    .byte $05,$06,$04,$05,$05,$05,$05,$05,$05,$05,$05,$05,$05,$05,$05,$06; BA30
    .byte $00,$00,$04,$05,$05,$05,$05,$05,$05,$05,$05,$05,$05,$05,$05,$05; BA40
    .byte $05,$06,$04,$05,$05,$05,$05,$05,$05,$05,$05,$05,$05,$05,$05,$06; BA50
    .byte $00,$00,$04,$05,$05,$05,$05,$05,$05,$05,$05,$05,$05,$05,$05,$05; BA60
    .byte $05,$06,$04,$05,$05,$05,$05,$05,$05,$05,$05,$05,$05,$05,$05,$06; BA70
    .byte $00,$00,$04,$05,$05,$05,$05,$05,$05,$05,$05,$05,$05,$05,$05,$05; BA80
    .byte $05,$06,$04,$05,$05,$05,$05,$05,$05,$05,$05,$05,$05,$05,$05,$06; BA90
    .byte $00,$00,$04,$05,$05,$05,$05,$05,$05,$05,$05,$05,$05,$05,$05,$05; BAA0
    .byte $05,$06,$04,$05,$05,$05,$05,$05,$05,$05,$05,$05,$05,$05,$05,$06; BAB0
    .byte $00,$00,$04,$05,$05,$05,$05,$05,$05,$05,$05,$05,$05,$05,$05,$05; BAC0
    .byte $05,$06,$04,$05,$05,$05,$05,$05,$05,$05,$05,$05,$05,$05,$05,$06; BAD0
    .byte $00,$00,$04,$05,$05,$05,$05,$05,$05,$05,$05,$05,$05,$05,$05,$05; BAE0
    .byte $05,$06,$04,$05,$05,$05,$05,$05,$05,$05,$05,$05,$05,$05,$05,$06; BAF0
    .byte $00,$00,$07,$08,$08,$08,$08,$08,$08,$08,$08,$08,$08,$08,$08,$08; BB00
    .byte $08,$09,$07,$08,$08,$08,$08,$08,$08,$08,$08,$08,$08,$08,$08,$09; BB10
    .byte $00                                                       ; BB20
DrawFrameBB6F:
    lda  DrawFrameBB6FData                      ; BB21
    sta  $02                        ; BB24
    lda  DrawFrameBB6FData2                      ; BB26
    sta  $03                        ; BB29
    bne  DrawFrameBB71_Tail                      ; BB2B
DrawFrameBB71:
    lda  DrawFrameBB71Data                      ; BB2D
    sta  $02                        ; BB30
    lda  DrawFrameBB71Data2                      ; BB32
    sta  $03                        ; BB35
DrawFrameBB71_Tail:
    lda  #$23                       ; BB37
    sta  $0F                        ; BB39
    lda  #$E8                       ; BB3B
    sta  $0E                        ; BB3D
    ldx  #$01                       ; BB3F
    lda  #$10                       ; BB41
    sta  vram_queue,x               ; BB43
    sta  $9D                        ; BB46
    inx                             ; BB48
    lda  $0F                        ; BB49
    sta  vram_queue,x               ; BB4B
    inx                             ; BB4E
    lda  $0E                        ; BB4F
    sta  vram_queue,x               ; BB51
    inx                             ; BB54
    ldy  #$00                       ; BB55
@loop:
    lda  ($02),y                    ; BB57
    sta  vram_queue,x               ; BB59
    inx                             ; BB5C
    iny                             ; BB5D
    dec  $9D                        ; BB5E
    bne  @loop                      ; BB60
    lda  #$01                       ; BB62
    sta  vram_queue                 ; BB64
    lda  #$FF                       ; BB67
    sta  zp_vram_queue_on           ; BB69
    jsr  WaitNMI                    ; BB6B
    rts                             ; BB6E

DrawFrameBB6FData:
    .byte <FrameAttrs1                                                ; BB6F
DrawFrameBB6FData2:
    .byte >FrameAttrs1                                                ; BB70
DrawFrameBB71Data:
    .byte <FrameAttrs2                                                ; BB71
DrawFrameBB71Data2:
    .byte >FrameAttrs2                                                ; BB72
FrameAttrs1:
    .byte $44,$55,$55,$55,$55,$55,$55,$11,$44,$55,$55,$55,$55,$55,$55; BB73
    .byte $11                                                   ; BB82
FrameAttrs2:
    .byte $44,$55,$55,$55,$44,$55,$55,$11,$44,$55,$55,$55,$44,$55,$55; BB83
    .byte $11                                                       ; BB92
ClearEquipRows:
    lda  #$23                       ; BB93
    sta  $0F                        ; BB95
    lda  #$80                       ; BB97
    sta  $0E                        ; BB99
    lda  #$0A                       ; BB9B
    sta  $9C                        ; BB9D
@loop:
    ldx  #$01                       ; BB9F
    lda  #$20                       ; BBA1
    sta  vram_queue,x               ; BBA3
    sta  $9D                        ; BBA6
    inx                             ; BBA8
    lda  $0F                        ; BBA9
    sta  vram_queue,x               ; BBAB
    inx                             ; BBAE
    lda  $0E                        ; BBAF
    sta  vram_queue,x               ; BBB1
    inx                             ; BBB4
    lda  #$00                       ; BBB5
@loop2:
    sta  vram_queue,x               ; BBB7
    inx                             ; BBBA
    dec  $9D                        ; BBBB
    bne  @loop2                     ; BBBD
    lda  #$01                       ; BBBF
    sta  vram_queue                 ; BBC1
    lda  #$FF                       ; BBC4
    sta  zp_vram_queue_on           ; BBC6
    jsr  WaitNMI                    ; BBC8
    lda  $0E                        ; BBCB
    sec                             ; BBCD
    sbc  #$20                       ; BBCE
    sta  $0E                        ; BBD0
    lda  $0F                        ; BBD2
    sbc  #$00                       ; BBD4
    sta  $0F                        ; BBD6
    dec  $9C                        ; BBD8
    bne  @loop                      ; BBDA
    rts                             ; BBDC

ClearEquipInfo:
    lda  #$22                       ; BBDD
    sta  rect_ppu_hi                ; BBDF
    lda  #$82                       ; BBE2
    sta  rect_ppu_lo                ; BBE4
    lda  #$1C                       ; BBE7
    sta  rect_w                     ; BBE9
    lda  #$02                       ; BBEC
    sta  rect_h                     ; BBEE
    lda  #$05                       ; BBF1
    sta  zp_fill_tile               ; BBF3
    lda  #$04                       ; BBF5
@loop:
    pha                             ; BBF7
    jsr  FillTileRect               ; BBF8
    lda  rect_ppu_lo                ; BBFB
    clc                             ; BBFE
    adc  #$40                       ; BBFF
    sta  rect_ppu_lo                ; BC01
    lda  rect_ppu_hi                ; BC04
    adc  #$00                       ; BC07
    sta  rect_ppu_hi                ; BC09
    pla                             ; BC0C
    sec                             ; BC0D
    sbc  #$01                       ; BC0E
    bne  @loop                      ; BC10
    rts                             ; BC12

BuildEquipChoices:
    ldx  $6F1F                      ; BC13
    lda  party_ids,x                ; BC16
    asl  a                          ; BC19
    asl  a                          ; BC1A
    clc                             ; BC1B
    adc  sel_slot                   ; BC1C
    asl  a                          ; BC1F
    tax                             ; BC20
    lda  EquipIdRanges,x            ; BC21
    sta  $07                        ; BC24
    inx                             ; BC26
    lda  EquipIdRanges,x            ; BC27
    sta  $08                        ; BC2A
    lda  sel_slot                   ; BC2C
    asl  a                          ; BC2F
    tax                             ; BC30
    lda  EquipChoiceCounts,x                    ; BC31
    sta  $02                        ; BC34
    inx                             ; BC36
    lda  EquipChoiceCounts,x                    ; BC37
    sta  $03                        ; BC3A
    ldx  #$00                       ; BC3C
    lda  #$00                       ; BC3E
    sta  $0645,x                    ; BC40
    inx                             ; BC43
    ldy  $07                        ; BC44
@loop:
    lda  ($02),y                    ; BC46
    beq  @skip                      ; BC48
    tya                             ; BC4A
    sta  $0645,x                    ; BC4B
    inx                             ; BC4E
@skip:
    iny                             ; BC4F
    cpy  $08                        ; BC50
    bne  @loop                      ; BC52
    txa                             ; BC54
    sta  $0616                      ; BC55
    ldx  #$01                       ; BC58
    sec                             ; BC5A
@loop2:
    sbc  #$04                       ; BC5B
    bcc  @skip2                     ; BC5D
    beq  @skip2                     ; BC5F
    inx                             ; BC61
    bne  @loop2                     ; BC62
@skip2:
    stx  $0614                      ; BC64
    rts                             ; BC67

; by slot sel_slot 0-3: the count array less one (counts are by id from 1)
EquipChoiceCounts:
    .word helmets-1, armors-1, arms-1, accessories-1                ; BC68
; equipment id ranges each character may wear
EquipIdRanges:
    .byte $08,$38,$18,$81,$12,$6A,$01,$3B,$01,$38,$01,$81,$01,$6A,$01,$3B; BC70
    .byte $15,$38,$33,$81,$28,$6A,$01,$3B,$1F,$38,$4B,$81,$3F,$6A,$01,$3B; BC80
    .byte $15,$38,$33,$81,$28,$6A,$01,$3B,$1F,$38,$4B,$81,$3F,$6A,$01,$3B; BC90
    .byte $08,$38,$18,$81,$12,$6A,$01,$3B                           ; BCA0
DrawEquipChoices:
    lda  #$F6                       ; BCA8
    sta  zp_fill_tile               ; BCAA
    lda  #$02                       ; BCAC
    sta  zp_num_width               ; BCAE
    lda  #$01                       ; BCB0
    sta  $0617                      ; BCB2
    lda  #$0A                       ; BCB5
    sta  $0A                        ; BCB7
    lda  #$C0                       ; BCB9
    sta  $09                        ; BCBB
    lda  #$00                       ; BCBD
    sta  $97                        ; BCBF
@loop:
    jsr  DrawEquipChoiceRow                    ; BCC1
    inc  $97                        ; BCC4
    jsr  EquipPageBase                    ; BCC6
    clc                             ; BCC9
    adc  $97                        ; BCCA
    cmp  $0616                      ; BCCC
    bcs  @skip                      ; BCCF
    lda  $97                        ; BCD1
    cmp  #$04                       ; BCD3
    bcc  @loop                      ; BCD5
@skip:
    lda  $97                        ; BCD7
    sta  $0615                      ; BCD9
    jsr  EquipChoicePageNo                    ; BCDC
    rts                             ; BCDF

DrawEquipChoiceRow:
    lda  $97                        ; BCE0
    asl  a                          ; BCE2
    tax                             ; BCE3
    lda  EquipChoiceNameAddrs,x                    ; BCE4
    sta  $0F                        ; BCE7
    inx                             ; BCE9
    lda  EquipChoiceNameAddrs,x                    ; BCEA
    sta  $0E                        ; BCED
    lda  sel_slot                   ; BCEF
    clc                             ; BCF2
    adc  #$01                       ; BCF3
    sta  $6A                        ; BCF5
    jsr  EquipPageBase                    ; BCF7
    clc                             ; BCFA
    adc  $97                        ; BCFB
    tax                             ; BCFD
    lda  $0645,x                    ; BCFE
    beq  @skip                      ; BD01
    pha                             ; BD03
    sta  $69                        ; BD04
    jsr  MenuString                 ; BD06
    jsr  WaitNMI                    ; BD09
    lda  $97                        ; BD0C
    asl  a                          ; BD0E
    tax                             ; BD0F
    lda  EquipChoiceCountAddrs,x                    ; BD10
    sta  $0F                        ; BD13
    inx                             ; BD15
    lda  EquipChoiceCountAddrs,x                    ; BD16
    sta  $0E                        ; BD19
    lda  sel_slot                   ; BD1B
    asl  a                          ; BD1E
    tax                             ; BD1F
    lda  EquipChoiceCounts,x                    ; BD20
    sta  $02                        ; BD23
    inx                             ; BD25
    lda  EquipChoiceCounts,x                    ; BD26
    sta  $03                        ; BD29
    pla                             ; BD2B
    pha                             ; BD2C
    tay                             ; BD2D
    lda  ($02),y                    ; BD2E
    sta  zp_num_lo                  ; BD30
    lda  #$00                       ; BD32
    sta  zp_num_mid                 ; BD34
    sta  zp_num_hi                  ; BD36
    jsr  QueueNumber                    ; BD38
    pla                             ; BD3B
    jsr  DrawGradeIcon                    ; BD3C
    rts                             ; BD3F

@skip:
    lda  #$00                       ; BD40
    sta  $6A                        ; BD42
    lda  #$19                       ; BD44
    sta  $69                        ; BD46
    jsr  MenuString                 ; BD48
    jsr  WaitNMI                    ; BD4B
    rts                             ; BD4E

EquipPageBase:
    lda  $0613                      ; BD4F
    asl  a                          ; BD52
    asl  a                          ; BD53
    rts                             ; BD54

; by choice row $97 0-3: nametable address (hi, lo) of the piece's name: 2283, 22C3, 2303, 2343
EquipChoiceNameAddrs:
    .byte $22,$83                                               ; BD55 row 0
    .byte $22,$C3                                               ; BD57 row 1
    .byte $23,$03                                               ; BD59 row 2
    .byte $23,$43                                               ; BD5B row 3
; by choice row $97 0-3: nametable address (hi, lo) of the count: 22AB, 22EB, 232B, 236B
EquipChoiceCountAddrs:
    .byte $22,$AB                                               ; BD5D row 0
    .byte $22,$EB                                               ; BD5F row 1
    .byte $23,$2B                                               ; BD61 row 2
    .byte $23,$6B                                               ; BD63 row 3
EquipChoicePageNo:
    lda  #$F6                       ; BD65
    sta  zp_fill_tile               ; BD67
    lda  #$02                       ; BD69
    sta  zp_num_width               ; BD6B
    lda  #$01                       ; BD6D
    sta  $0617                      ; BD6F
    lda  #$23                       ; BD72
    sta  $0F                        ; BD74
    lda  #$8E                       ; BD76
    sta  $0E                        ; BD78
    lda  $0613                      ; BD7A
    clc                             ; BD7D
    adc  #$01                       ; BD7E
    sta  zp_num_lo                  ; BD80
    lda  #$00                       ; BD82
    sta  zp_num_mid                 ; BD84
    sta  zp_num_hi                  ; BD86
    jsr  QueueNumber                    ; BD88
    rts                             ; BD8B

EquipChoiceCursor:
    lda  $6F22                      ; BD8C
    asl  a                          ; BD8F
    tax                             ; BD90
    lda  EquipChoiceCursorPos,x                    ; BD91
    sta  zp_sprite_x                ; BD94
    inx                             ; BD96
    lda  EquipChoiceCursorPos,x                    ; BD97
    sta  zp_battle_cursor_y         ; BD9A
    ldx  #$F0                       ; BD9C
    lda  #$10                       ; BD9E
    jsr  DrawSprite2x2              ; BDA0
    rts                             ; BDA3

; by choice row $6F22 0-3: (x, y) of the hand cursor: x 08, y 9F-CF
EquipChoiceCursorPos:
    .byte $08,$9F                                               ; BDA4 row 0
    .byte $08,$AF                                               ; BDA6 row 1
    .byte $08,$BF                                               ; BDA8 row 2
    .byte $08,$CF                                               ; BDAA row 3
DrawEquipChoiceInfo:
    jsr  EquipPageBase                    ; BDAC
    clc                             ; BDAF
    adc  $6F22                      ; BDB0
    tax                             ; BDB3
    lda  $0645,x                    ; BDB4
    bne  @skip                      ; BDB7
    rts                             ; BDB9

@skip:
    sta  sel_id                     ; BDBA
    jsr  LoadEquip                    ; BDBD
    lda  #$00                       ; BDC0
    sta  $0617                      ; BDC2
    lda  #$05                       ; BDC5
    sta  zp_fill_tile               ; BDC7
    lda  #$39                       ; BDC9
    sta  $0611                      ; BDCB
    lda  #$03                       ; BDCE
    sta  zp_num_width               ; BDD0
    lda  #$00                       ; BDD2
@loop:
    pha                             ; BDD4
    asl  a                          ; BDD5
    tax                             ; BDD6
    lda  EquipChoiceIconPos,x                    ; BDD7
    sta  zp_sprite_x                ; BDDA
    inx                             ; BDDC
    lda  EquipChoiceIconPos,x                    ; BDDD
    sta  zp_battle_cursor_y         ; BDE0
    pla                             ; BDE2
    pha                             ; BDE3
    asl  a                          ; BDE4
    asl  a                          ; BDE5
    asl  a                          ; BDE6
    asl  a                          ; BDE7
    clc                             ; BDE8
    adc  #$80                       ; BDE9
    tax                             ; BDEB
    pla                             ; BDEC
    pha                             ; BDED
    asl  a                          ; BDEE
    asl  a                          ; BDEF
    clc                             ; BDF0
    adc  #$14                       ; BDF1
    jsr  DrawSprite2x2              ; BDF3
    pla                             ; BDF6
    pha                             ; BDF7
    asl  a                          ; BDF8
    tax                             ; BDF9
    lda  EquipChoiceStatAddrs,x                    ; BDFA
    sta  $0F                        ; BDFD
    inx                             ; BDFF
    lda  EquipChoiceStatAddrs,x                    ; BE00
    sta  $0E                        ; BE03
    pla                             ; BE05
    pha                             ; BE06
    tax                             ; BE07
    lda  $6F25,x                    ; BE08
    sta  zp_num_lo                  ; BE0B
    lda  #$00                       ; BE0D
    sta  zp_num_mid                 ; BE0F
    sta  zp_num_hi                  ; BE11
    jsr  QueueNumberTile                    ; BE13
    pla                             ; BE16
    clc                             ; BE17
    adc  #$01                       ; BE18
    cmp  #$06                       ; BE1A
    bcc  @loop                      ; BE1C
    rts                             ; BE1E

; by stat 0-5: (x, y) of its grade icon on the choice screen: x 90 / C0, y A7-C7
EquipChoiceIconPos:
    .byte $90,$A7                                               ; BE1F stat 0
    .byte $C0,$A7                                               ; BE21 stat 1
    .byte $90,$B7                                               ; BE23 stat 2
    .byte $C0,$B7                                               ; BE25 stat 3
    .byte $90,$C7                                               ; BE27 stat 4
    .byte $C0,$C7                                               ; BE29 stat 5
; by stat 0-5: nametable address (hi, lo) of its value: 22D4, 22DA, 2314, 231A, 2354, 235A
EquipChoiceStatAddrs:
    .byte $22,$D4                                               ; BE2B stat 0
    .byte $22,$DA                                               ; BE2D stat 1
    .byte $23,$14                                               ; BE2F stat 2
    .byte $23,$1A                                               ; BE31 stat 3
    .byte $23,$54                                               ; BE33 stat 4
    .byte $23,$5A                                               ; BE35 stat 5
ClearEquipCompare:
    lda  #$10                       ; BE37
    sta  $9C                        ; BE39
    ldx  #$40                       ; BE3B
    lda  #$F0                       ; BE3D
@loop:
    sta  $0200,x                    ; BE3F
    inx                             ; BE42
    inx                             ; BE43
    inx                             ; BE44
    inx                             ; BE45
    dec  $9C                        ; BE46
    bne  @loop                      ; BE48
    lda  #$22                       ; BE4A
    sta  rect_ppu_hi                ; BE4C
    lda  #$82                       ; BE4F
    sta  rect_ppu_lo                ; BE51
    lda  #$0C                       ; BE54
    sta  rect_w                     ; BE56
    lda  #$02                       ; BE59
    sta  rect_h                     ; BE5B
    lda  #$05                       ; BE5E
    sta  zp_fill_tile               ; BE60
    lda  #$00                       ; BE62
@loop2:
    pha                             ; BE64
    jsr  FillTileRect               ; BE65
    lda  rect_ppu_lo                ; BE68
    clc                             ; BE6B
    adc  #$40                       ; BE6C
    sta  rect_ppu_lo                ; BE6E
    lda  rect_ppu_hi                ; BE71
    adc  #$00                       ; BE74
    sta  rect_ppu_hi                ; BE76
    pla                             ; BE79
    clc                             ; BE7A
    adc  #$01                       ; BE7B
    cmp  #$04                       ; BE7D
    bcc  @loop2                     ; BE7F
    rts                             ; BE81

QueueDivider238E:
    ldx  #$01                       ; BE82
    lda  #$02                       ; BE84
    sta  vram_queue,x               ; BE86
    inx                             ; BE89
    lda  #$23                       ; BE8A
    sta  vram_queue,x               ; BE8C
    inx                             ; BE8F
    lda  #$8E                       ; BE90
    sta  vram_queue,x               ; BE92
    inx                             ; BE95
    lda  #$08                       ; BE96
    sta  vram_queue,x               ; BE98
    inx                             ; BE9B
    lda  #$08                       ; BE9C
    sta  vram_queue,x               ; BE9E
    lda  #$01                       ; BEA1
    sta  vram_queue                 ; BEA3
    lda  #$FF                       ; BEA6
    sta  zp_vram_queue_on           ; BEA8
    jsr  WaitNMI                    ; BEAA
    rts                             ; BEAD

ClearEquipStats:
    lda  #$22                       ; BEAE
    sta  rect_ppu_hi                ; BEB0
    lda  #$B2                       ; BEB3
    sta  rect_ppu_lo                ; BEB5
    lda  #$0C                       ; BEB8
    sta  rect_w                     ; BEBA
    lda  #$02                       ; BEBD
    sta  rect_h                     ; BEBF
    lda  #$05                       ; BEC2
    sta  zp_fill_tile               ; BEC4
    lda  #$00                       ; BEC6
@loop:
    pha                             ; BEC8
    jsr  FillTileRect               ; BEC9
    lda  rect_ppu_lo                ; BECC
    clc                             ; BECF
    adc  #$40                       ; BED0
    sta  rect_ppu_lo                ; BED2
    lda  rect_ppu_hi                ; BED5
    adc  #$00                       ; BED8
    sta  rect_ppu_hi                ; BEDA
    pla                             ; BEDD
    clc                             ; BEDE
    adc  #$01                       ; BEDF
    cmp  #$03                       ; BEE1
    bcc  @loop                      ; BEE3
    lda  #$18                       ; BEE5
    sta  $9C                        ; BEE7
    ldx  #$80                       ; BEE9
    lda  #$F0                       ; BEEB
@loop2:
    sta  $0200,x                    ; BEED
    inx                             ; BEF0
    inx                             ; BEF1
    inx                             ; BEF2
    inx                             ; BEF3
    dec  $9C                        ; BEF4
    bne  @loop2                     ; BEF6
    jsr  WaitNMI                    ; BEF8
    rts                             ; BEFB

DrawGradeIcon:
    sta  $8D                        ; BEFC
    lda  sel_slot                   ; BEFE
    asl  a                          ; BF01
    asl  a                          ; BF02
    tax                             ; BF03
    ldy  #$00                       ; BF04
@loop:
    lda  GradeThresholds,x                    ; BF06
    beq  @skip2                     ; BF09
    cmp  $8D                        ; BF0B
    beq  @skip                      ; BF0D
    bcc  @skip                      ; BF0F
    bcs  @skip2                     ; BF11
@skip:
    iny                             ; BF13
    inx                             ; BF14
    bne  @loop                      ; BF15
@skip2:
    tya                             ; BF17
    asl  a                          ; BF18
    asl  a                          ; BF19
    clc                             ; BF1A
    adc  #$2C                       ; BF1B
    pha                             ; BF1D
    lda  $97                        ; BF1E
    asl  a                          ; BF20
    tax                             ; BF21
    lda  GradeIconPos,x                    ; BF22
    sta  zp_sprite_x                ; BF25
    inx                             ; BF27
    lda  GradeIconPos,x                    ; BF28
    sta  zp_battle_cursor_y         ; BF2B
    lda  $97                        ; BF2D
    asl  a                          ; BF2F
    asl  a                          ; BF30
    asl  a                          ; BF31
    asl  a                          ; BF32
    clc                             ; BF33
    adc  #$40                       ; BF34
    tax                             ; BF36
    pla                             ; BF37
    jsr  DrawSprite2x2              ; BF38
    rts                             ; BF3B

; by row $97 0-3: (x, y) of the grade icon (x 70, y 9F-CF)
GradeIconPos:
    .byte $70,$9F                                               ; BF3C row 0
    .byte $70,$AF                                               ; BF3E row 1
    .byte $70,$BF                                               ; BF40 row 2
    .byte $70,$CF                                               ; BF42 row 3
; by slot sel_slot 0-3: up to three value thresholds, 00-ended; the grade is how many of them the value reaches (helmet 8/21/31, armor 24/51/75, arm 18/40/63, accessory 1 x3)
GradeThresholds:
    .byte $08,$15,$1F,$00                                       ; BF44 helmet
    .byte $18,$33,$4B,$00                                       ; BF48 armor
    .byte $12,$28,$3F,$00                                       ; BF4C arm
    .byte $01,$01,$01,$00                                       ; BF50 accessory
HideSprites40:
    lda  #$28                       ; BF54
    sta  $9C                        ; BF56
    ldx  #$40                       ; BF58
    lda  #$F0                       ; BF5A
@loop:
    sta  $0200,x                    ; BF5C
    inx                             ; BF5F
    inx                             ; BF60
    inx                             ; BF61
    inx                             ; BF62
    dec  $9C                        ; BF63
    bne  @loop                      ; BF65
    jsr  WaitNMI                    ; BF67
    rts                             ; BF6A

BuildWeaponChoices:
    ldx  $6F1F                      ; BF6B
    lda  party_ids,x                ; BF6E
    asl  a                          ; BF71
    tax                             ; BF72
    lda  WeaponRanges,x                    ; BF73
    sta  $07                        ; BF76
    inx                             ; BF78
    lda  WeaponRanges,x                    ; BF79
    sta  $08                        ; BF7C
    ldx  #$00                       ; BF7E
    lda  #$00                       ; BF80
    sta  $0645,x                    ; BF82
    inx                             ; BF85
    ldy  $07                        ; BF86
@loop:
    lda  key_items+1,y              ; BF88
    beq  @skip                      ; BF8B
    and  #$80                       ; BF8D
    beq  @skip                      ; BF8F
    tya                             ; BF91
    sta  $0645,x                    ; BF92
    inx                             ; BF95
@skip:
    iny                             ; BF96
    cpy  $08                        ; BF97
    bne  @loop                      ; BF99
    txa                             ; BF9B
    sta  $0616                      ; BF9C
    ldx  #$01                       ; BF9F
    sec                             ; BFA1
@loop2:
    sbc  #$04                       ; BFA2
    bcc  @skip2                     ; BFA4
    beq  @skip2                     ; BFA6
    inx                             ; BFA8
    bne  @loop2                     ; BFA9
@skip2:
    stx  $0614                      ; BFAB
    rts                             ; BFAE

; by character: first weapon id and the id after the last (as 04:WeaponRanges)
WeaponRanges:
    .byte $01,$11                                               ; BFAF Cloud
    .byte $11,$21                                               ; BFB1 Barret
    .byte $21,$31                                               ; BFB3 Tifa
    .byte $31,$3C                                               ; BFB5 Aeris
    .byte $3C,$4A                                               ; BFB7 Red XIII
    .byte $4A,$57                                               ; BFB9 Cait Sith
    .byte $57,$65                                               ; BFBB Cid
DrawWeaponChoices:
    lda  #$0A                       ; BFBD
    sta  $0A                        ; BFBF
    lda  #$C0                       ; BFC1
    sta  $09                        ; BFC3
    lda  #$00                       ; BFC5
    sta  $97                        ; BFC7
@loop:
    jsr  DrawWeaponChoiceRow                    ; BFC9
    inc  $97                        ; BFCC
    jsr  WeaponPageBase                    ; BFCE
    clc                             ; BFD1
    adc  $97                        ; BFD2
    cmp  $0616                      ; BFD4
    bcs  @skip                      ; BFD7
    lda  $97                        ; BFD9
    cmp  #$04                       ; BFDB
    bcc  @loop                      ; BFDD
@skip:
    lda  $97                        ; BFDF
    sta  $0615                      ; BFE1
    jsr  WeaponChoicePageNo                    ; BFE4
    rts                             ; BFE7

DrawWeaponChoiceRow:
    lda  $97                        ; BFE8
    asl  a                          ; BFEA
    tax                             ; BFEB
    lda  WeaponRowNameAddrs,x                    ; BFEC
    sta  $0F                        ; BFEF
    inx                             ; BFF1
    lda  WeaponRowNameAddrs,x                    ; BFF2
    sta  $0E                        ; BFF5
    lda  sel_slot                   ; BFF7
    clc                             ; BFFA
    adc  #$01                       ; BFFB
    sta  $6A                        ; BFFD
    jsr  WeaponPageBase                    ; BFFF
    clc                             ; C002
    adc  $97                        ; C003
    tax                             ; C005
    lda  $0645,x                    ; C006
    bne  @skip                      ; C009
    jmp  @skip2                     ; C00B

@skip:
    sta  sel_id                     ; C00E
    sta  $69                        ; C011
    jsr  MenuString                 ; C013
    jsr  WaitNMI                    ; C016
    jsr  LoadWeapon                 ; C019
    lda  #$01                       ; C01C
    sta  $0617                      ; C01E
    lda  #$F6                       ; C021
    sta  zp_fill_tile               ; C023
    lda  #$34                       ; C025
    sta  $0611                      ; C027
    lda  #$35                       ; C02A
    sta  $0612                      ; C02C
    lda  #$02                       ; C02F
    sta  zp_num_width               ; C031
    lda  $97                        ; C033
    asl  a                          ; C035
    tax                             ; C036
    lda  WeaponRowPowerAddrs,x                    ; C037
    sta  $0F                        ; C03A
    inx                             ; C03C
    lda  WeaponRowPowerAddrs,x                    ; C03D
    sta  $0E                        ; C040
    lda  $6F29                      ; C042
    sta  zp_num_lo                  ; C045
    lda  #$00                       ; C047
    sta  zp_num_mid                 ; C049
    sta  zp_num_hi                  ; C04B
    jsr  QueueNumberTiles2                    ; C04D
    lda  $6F2A                      ; C050
    sta  $6C                        ; C053
    lda  $6F2B                      ; C055
    sta  $6D                        ; C058
    lda  #$00                       ; C05A
    sta  $6E                        ; C05C
    lda  $6F2C                      ; C05E
    sta  $6F                        ; C061
    lda  $6F2D                      ; C063
    sta  $70                        ; C066
    lda  #$00                       ; C068
    sta  $71                        ; C06A
    lda  $97                        ; C06C
    asl  a                          ; C06E
    tax                             ; C06F
    lda  WeaponRowBarAddrs,x                    ; C070
    sta  $6A                        ; C073
    inx                             ; C075
    lda  WeaponRowBarAddrs,x                    ; C076
    sta  $6B                        ; C079
    lda  #$01                       ; C07B
    jsr  DrawGauge                    ; C07D
    lda  #$03                       ; C080
    sta  zp_num_width               ; C082
    lda  $97                        ; C084
    asl  a                          ; C086
    tax                             ; C087
    lda  WeaponRowLevelAddrs,x                    ; C088
    sta  $0F                        ; C08B
    inx                             ; C08D
    lda  WeaponRowLevelAddrs,x                    ; C08E
    sta  $0E                        ; C091
    lda  $6F25                      ; C093
    sta  zp_num_lo                  ; C096
    lda  #$00                       ; C098
    sta  zp_num_mid                 ; C09A
    sta  zp_num_hi                  ; C09C
    jsr  QueueNumber                    ; C09E
    lda  $6F2A                      ; C0A1
    sec                             ; C0A4
    sbc  $6F2C                      ; C0A5
    lda  $6F2B                      ; C0A8
    sbc  $6F2D                      ; C0AB
    bcc  @done                      ; C0AE
    lda  $97                        ; C0B0
    asl  a                          ; C0B2
    tax                             ; C0B3
    lda  WeaponRowMarkAddrs,x                    ; C0B4
    sta  $0F                        ; C0B7
    inx                             ; C0B9
    lda  WeaponRowMarkAddrs,x                    ; C0BA
    sta  $0E                        ; C0BD
    lda  #$36                       ; C0BF
    jsr  QueueTiles3                ; C0C1
@done:
    rts                             ; C0C4

@skip2:
    lda  #$00                       ; C0C5
    sta  $6A                        ; C0C7
    lda  #$19                       ; C0C9
    sta  $69                        ; C0CB
    jsr  MenuString                 ; C0CD
    jsr  WaitNMI                    ; C0D0
    rts                             ; C0D3

WeaponPageBase:
    lda  $0613                      ; C0D4
    asl  a                          ; C0D7
    asl  a                          ; C0D8
    rts                             ; C0D9

; by weapon row $97 0-3: nametable address (hi, lo) of the weapon's name: 2283 ... 2343
WeaponRowNameAddrs:
    .byte $22,$83                                               ; C0DA row 0
    .byte $22,$C3                                               ; C0DC row 1
    .byte $23,$03                                               ; C0DE row 2
    .byte $23,$43                                               ; C0E0 row 3
; by weapon row $97 0-3: nametable address (hi, lo) of the number from $6F29: 22AB ... 236B
WeaponRowPowerAddrs:
    .byte $22,$AB                                               ; C0E2 row 0
    .byte $22,$EB                                               ; C0E4 row 1
    .byte $23,$2B                                               ; C0E6 row 2
    .byte $23,$6B                                               ; C0E8 row 3
; by weapon row $97 0-3: nametable address (hi, lo, into $6A/$6B) of the use bar (DrawGauge gauge 1): 22AF ... 236F
WeaponRowBarAddrs:
    .byte $22,$AF                                               ; C0EA row 0
    .byte $22,$EF                                               ; C0EC row 1
    .byte $23,$2F                                               ; C0EE row 2
    .byte $23,$6F                                               ; C0F0 row 3
; by weapon row $97 0-3: nametable address (hi, lo) of the level ($6F25): 22B9 ... 2379
WeaponRowLevelAddrs:
    .byte $22,$B9                                               ; C0F2 row 0
    .byte $22,$F9                                               ; C0F4 row 1
    .byte $23,$39                                               ; C0F6 row 2
    .byte $23,$79                                               ; C0F8 row 3
; by weapon row $97 0-3: nametable address (hi, lo) of the tile-36 mark and string 19 drawn when the row's test passes: 2292 ... 2352
WeaponRowMarkAddrs:
    .byte $22,$92                                               ; C0FA row 0
    .byte $22,$D2                                               ; C0FC row 1
    .byte $23,$12                                               ; C0FE row 2
    .byte $23,$52                                               ; C100 row 3
WeaponChoicePageNo:
    lda  #$F6                       ; C102
    sta  zp_fill_tile               ; C104
    lda  #$02                       ; C106
    sta  zp_num_width               ; C108
    lda  #$01                       ; C10A
    sta  $0617                      ; C10C
    lda  #$23                       ; C10F
    sta  $0F                        ; C111
    lda  #$9A                       ; C113
    sta  $0E                        ; C115
    lda  $0613                      ; C117
    clc                             ; C11A
    adc  #$01                       ; C11B
    sta  zp_num_lo                  ; C11D
    lda  #$00                       ; C11F
    sta  zp_num_mid                 ; C121
    sta  zp_num_hi                  ; C123
    jsr  QueueNumber                    ; C125
    rts                             ; C128

WeaponChoicePageNo_Tail:
    lda  #$00                       ; C129
    sta  $DB                        ; C12B
    sta  $DC                        ; C12D
WeaponChoicePageNo_Tail2:
    jsr  BlinkCursor                ; C12F
    jsr  WaitNMI                    ; C132
    ldx  #$08                       ; C135
    lda  zp_joy_new                 ; C137
@loop:
    lsr  a                          ; C139
    bcs  @skip                      ; C13A
    dex                             ; C13C
    bne  @loop                      ; C13D
    beq  WeaponChoicePageNo_Tail2                      ; C13F
@skip:
    dex                             ; C141
    txa                             ; C142
    asl  a                          ; C143
    tax                             ; C144
    lda  WeaponChoicePageNoTable,x                    ; C145
    sta  $02                        ; C148
    inx                             ; C14A
    lda  WeaponChoicePageNoTable,x                    ; C14B
    sta  $03                        ; C14E
    jmp  ($02)                      ; C150

WeaponChoicePageNoTable:
    .word WeaponChoicePageNoTable_00, WeaponChoicePageNoTable_01, WeaponChoicePageNoTable_02, WeaponChoicePageNoTable_02                                ; C153
    .word WeaponChoicePageNoTable_04, WeaponChoicePageNoTable_05, WeaponChoicePageNoTable_06, WeaponChoicePageNoTable_07                                ; C15B
WeaponChoicePageNoTable_01:
    jsr  HideCursor                 ; C163
    jsr  ClearEquipRows                    ; C166
    jsr  EquipSlotCursor                    ; C169
    jsr  DrawFrameBB6F                    ; C16C
    jsr  DrawFrameB89D                    ; C16F
    jsr  DrawEquipSlots                    ; C172
    jmp  EquipOfActor_Tail                      ; C175

WeaponChoicePageNoTable_02:
    jmp  WeaponChoicePageNo_Tail2                      ; C178

WeaponChoicePageNoTable_04:
    lda  $0615                      ; C17B
    cmp  #$02                       ; C17E
    bcc  WeaponChoicePageNo_Tail2                      ; C180
    ldx  $6F22                      ; C182
    dex                             ; C185
    bpl  WeaponChoicePageNo_Loop                      ; C186
    ldx  $0615                      ; C188
    dex                             ; C18B
WeaponChoicePageNo_Loop:
    stx  $6F22                      ; C18C
    jsr  EquipChoiceCursor                    ; C18F
    jmp  WeaponChoicePageNo_Tail                      ; C192

WeaponChoicePageNoTable_05:
    lda  $0615                      ; C195
    cmp  #$02                       ; C198
    bcc  WeaponChoicePageNo_Tail2                      ; C19A
    ldx  $6F22                      ; C19C
    inx                             ; C19F
    cpx  $0615                      ; C1A0
    bcc  WeaponChoicePageNo_Loop                      ; C1A3
    ldx  #$00                       ; C1A5
    beq  WeaponChoicePageNo_Loop                      ; C1A7
WeaponChoicePageNoTable_06:
    lda  $0614                      ; C1A9
    cmp  #$02                       ; C1AC
    bcc  WeaponChoicePageNo_Loop3                      ; C1AE
    ldx  $0613                      ; C1B0
    dex                             ; C1B3
    bpl  WeaponChoicePageNo_Loop2                      ; C1B4
    ldx  $0614                      ; C1B6
    dex                             ; C1B9
WeaponChoicePageNo_Loop2:
    stx  $0613                      ; C1BA
    jsr  HideCursor                 ; C1BD
    jsr  ClearEquipInfo                    ; C1C0
    jsr  ClearPageNo239A                    ; C1C3
    jsr  DrawWeaponChoices                    ; C1C6
    lda  #$00                       ; C1C9
    sta  $6F22                      ; C1CB
    jsr  EquipChoiceCursor                    ; C1CE
    jmp  WeaponChoicePageNo_Tail                      ; C1D1

WeaponChoicePageNo_Loop3:
    jmp  WeaponChoicePageNo_Tail2                      ; C1D4

WeaponChoicePageNoTable_07:
    lda  $0614                      ; C1D7
    cmp  #$02                       ; C1DA
    bcc  WeaponChoicePageNo_Loop3                      ; C1DC
    ldx  $0613                      ; C1DE
    inx                             ; C1E1
    cpx  $0614                      ; C1E2
    bcc  WeaponChoicePageNo_Loop2                      ; C1E5
    ldx  #$00                       ; C1E7
    beq  WeaponChoicePageNo_Loop2                      ; C1E9
ClearPageNo239A:
    ldx  #$01                       ; C1EB
    lda  #$02                       ; C1ED
    sta  vram_queue,x               ; C1EF
    inx                             ; C1F2
    lda  #$23                       ; C1F3
    sta  vram_queue,x               ; C1F5
    inx                             ; C1F8
    lda  #$9A                       ; C1F9
    sta  vram_queue,x               ; C1FB
    inx                             ; C1FE
    lda  #$08                       ; C1FF
    sta  vram_queue,x               ; C201
    inx                             ; C204
    lda  #$08                       ; C205
    sta  vram_queue,x               ; C207
    lda  #$01                       ; C20A
    sta  vram_queue                 ; C20C
    lda  #$FF                       ; C20F
    sta  zp_vram_queue_on           ; C211
    jsr  WaitNMI                    ; C213
    rts                             ; C216

BuildMateriaChoices:
    lda  #$01                       ; C217
    sta  $07                        ; C219
    lda  #$08                       ; C21B
    sta  $08                        ; C21D
    ldx  #$00                       ; C21F
    lda  #$00                       ; C221
    sta  $0645,x                    ; C223
    inx                             ; C226
    ldy  $07                        ; C227
@loop:
    lda  weapon_use_hi+99,y         ; C229
    beq  @skip                      ; C22C
    and  #$80                       ; C22E
    beq  @skip                      ; C230
    tya                             ; C232
    sta  $0645,x                    ; C233
    inx                             ; C236
@skip:
    iny                             ; C237
    cpy  $08                        ; C238
    bne  @loop                      ; C23A
    txa                             ; C23C
    sta  $0616                      ; C23D
    ldx  #$01                       ; C240
    sec                             ; C242
@loop2:
    sbc  #$04                       ; C243
    bcc  @skip2                     ; C245
    beq  @skip2                     ; C247
    inx                             ; C249
    bne  @loop2                     ; C24A
@skip2:
    stx  $0614                      ; C24C
    rts                             ; C24F

DrawMateriaChoices:
    lda  #$0A                       ; C250
    sta  $0A                        ; C252
    lda  #$C0                       ; C254
    sta  $09                        ; C256
    lda  #$00                       ; C258
    sta  $97                        ; C25A
@loop:
    jsr  DrawMateriaChoiceRow                    ; C25C
    inc  $97                        ; C25F
    jsr  WeaponPageBase                    ; C261
    clc                             ; C264
    adc  $97                        ; C265
    cmp  $0616                      ; C267
    bcs  @skip                      ; C26A
    lda  $97                        ; C26C
    cmp  #$04                       ; C26E
    bcc  @loop                      ; C270
@skip:
    lda  $97                        ; C272
    sta  $0615                      ; C274
    jsr  WeaponChoicePageNo                    ; C277
    rts                             ; C27A

DrawMateriaChoiceRow:
    lda  $97                        ; C27B
    asl  a                          ; C27D
    tax                             ; C27E
    lda  WeaponRowNameAddrs,x                    ; C27F
    sta  $0F                        ; C282
    inx                             ; C284
    lda  WeaponRowNameAddrs,x                    ; C285
    sta  $0E                        ; C288
    lda  sel_slot                   ; C28A
    clc                             ; C28D
    adc  #$01                       ; C28E
    sta  $6A                        ; C290
    jsr  WeaponPageBase                    ; C292
    clc                             ; C295
    adc  $97                        ; C296
    tax                             ; C298
    lda  $0645,x                    ; C299
    bne  @skip                      ; C29C
    jmp  @skip2                     ; C29E

@skip:
    sta  sel_id                     ; C2A1
    sta  $69                        ; C2A4
    jsr  MenuString                 ; C2A6
    jsr  WaitNMI                    ; C2A9
    jsr  LoadMateria                ; C2AC
    lda  #$01                       ; C2AF
    sta  $0617                      ; C2B1
    lda  #$F6                       ; C2B4
    sta  zp_fill_tile               ; C2B6
    lda  #$34                       ; C2B8
    sta  $0611                      ; C2BA
    lda  #$35                       ; C2BD
    sta  $0612                      ; C2BF
    lda  #$02                       ; C2C2
    sta  zp_num_width               ; C2C4
    lda  $97                        ; C2C6
    asl  a                          ; C2C8
    tax                             ; C2C9
    lda  WeaponRowPowerAddrs,x                    ; C2CA
    sta  $0F                        ; C2CD
    inx                             ; C2CF
    lda  WeaponRowPowerAddrs,x                    ; C2D0
    sta  $0E                        ; C2D3
    lda  $6F25                      ; C2D5
    sta  zp_num_lo                  ; C2D8
    lda  #$00                       ; C2DA
    sta  zp_num_mid                 ; C2DC
    sta  zp_num_hi                  ; C2DE
    jsr  QueueNumberTiles2                    ; C2E0
    lda  $6F26                      ; C2E3
    sta  $6C                        ; C2E6
    lda  $6F27                      ; C2E8
    sta  $6D                        ; C2EB
    lda  #$00                       ; C2ED
    sta  $6E                        ; C2EF
    lda  $6F28                      ; C2F1
    sta  $6F                        ; C2F4
    lda  $6F29                      ; C2F6
    sta  $70                        ; C2F9
    lda  #$00                       ; C2FB
    sta  $71                        ; C2FD
    lda  $97                        ; C2FF
    asl  a                          ; C301
    tax                             ; C302
    lda  WeaponRowBarAddrs,x                    ; C303
    sta  $6A                        ; C306
    inx                             ; C308
    lda  WeaponRowBarAddrs,x                    ; C309
    sta  $6B                        ; C30C
    lda  #$01                       ; C30E
    jsr  DrawGauge                    ; C310
    lda  $6F26                      ; C313
    sec                             ; C316
    sbc  $6F28                      ; C317
    lda  $6F27                      ; C31A
    sbc  $6F29                      ; C31D
    bcc  @done                      ; C320
    lda  $97                        ; C322
    asl  a                          ; C324
    tax                             ; C325
    lda  WeaponRowMarkAddrs,x                    ; C326
    sta  $0F                        ; C329
    inx                             ; C32B
    lda  WeaponRowMarkAddrs,x                    ; C32C
    sta  $0E                        ; C32F
    lda  #$36                       ; C331
    jsr  QueueTiles3                ; C333
@done:
    rts                             ; C336

@skip2:
    lda  #$00                       ; C337
    sta  $6A                        ; C339
    lda  #$19                       ; C33B
    sta  $69                        ; C33D
    jsr  MenuString                 ; C33F
    jsr  WaitNMI                    ; C342
    rts                             ; C345

DrawMateriaChoiceRow_Tail:
    lda  #$00                       ; C346
    sta  $DB                        ; C348
    sta  $DC                        ; C34A
DrawMateriaChoiceRow_Loop:
    jsr  BlinkCursor                ; C34C
    jsr  WaitNMI                    ; C34F
    ldx  #$08                       ; C352
    lda  zp_joy_new                 ; C354
@loop:
    lsr  a                          ; C356
    bcs  @skip                      ; C357
    dex                             ; C359
    bne  @loop                      ; C35A
    beq  DrawMateriaChoiceRow_Loop                      ; C35C
@skip:
    dex                             ; C35E
    txa                             ; C35F
    asl  a                          ; C360
    tax                             ; C361
    lda  DrawMateriaChoiceRowTable,x                    ; C362
    sta  $02                        ; C365
    inx                             ; C367
    lda  DrawMateriaChoiceRowTable,x                    ; C368
    sta  $03                        ; C36B
    jmp  ($02)                      ; C36D

DrawMateriaChoiceRowTable:
    .word DrawMateriaChoiceRowTable_00, DrawMateriaChoiceRowTable_01, DrawMateriaChoiceRowTable_02, DrawMateriaChoiceRowTable_02                                ; C370
    .word DrawMateriaChoiceRowTable_04, DrawMateriaChoiceRowTable_05, DrawMateriaChoiceRowTable_06, DrawMateriaChoiceRowTable_07                                ; C378
DrawMateriaChoiceRowTable_01:
    jsr  HideCursor                 ; C380
    jsr  ClearEquipRows                    ; C383
    jsr  EquipSlotCursor                    ; C386
    jsr  DrawFrameBB6F                    ; C389
    jsr  DrawFrameB89D                    ; C38C
    jsr  DrawEquipSlots                    ; C38F
    jmp  EquipOfActor_Tail                      ; C392

DrawMateriaChoiceRowTable_02:
    jmp  DrawMateriaChoiceRow_Loop                      ; C395

DrawMateriaChoiceRowTable_04:
    lda  $0615                      ; C398
    cmp  #$02                       ; C39B
    bcc  DrawMateriaChoiceRow_Loop                      ; C39D
    ldx  $6F22                      ; C39F
    dex                             ; C3A2
    bpl  DrawMateriaChoiceRow_Loop2                      ; C3A3
    ldx  $0615                      ; C3A5
    dex                             ; C3A8
DrawMateriaChoiceRow_Loop2:
    stx  $6F22                      ; C3A9
    jsr  EquipChoiceCursor                    ; C3AC
    jmp  DrawMateriaChoiceRow_Tail                      ; C3AF

DrawMateriaChoiceRowTable_05:
    lda  $0615                      ; C3B2
    cmp  #$02                       ; C3B5
    bcc  DrawMateriaChoiceRow_Loop                      ; C3B7
    ldx  $6F22                      ; C3B9
    inx                             ; C3BC
    cpx  $0615                      ; C3BD
    bcc  DrawMateriaChoiceRow_Loop2                      ; C3C0
    ldx  #$00                       ; C3C2
    beq  DrawMateriaChoiceRow_Loop2                      ; C3C4
DrawMateriaChoiceRowTable_06:
    lda  $0614                      ; C3C6
    cmp  #$02                       ; C3C9
    bcc  DrawMateriaChoiceRow_Loop4                      ; C3CB
    ldx  $0613                      ; C3CD
    dex                             ; C3D0
    bpl  DrawMateriaChoiceRow_Loop3                      ; C3D1
    ldx  $0614                      ; C3D3
    dex                             ; C3D6
DrawMateriaChoiceRow_Loop3:
    stx  $0613                      ; C3D7
    jsr  HideCursor                 ; C3DA
    jsr  ClearEquipInfo                    ; C3DD
    jsr  ClearPageNo239A                    ; C3E0
    jsr  DrawMateriaChoices                    ; C3E3
    lda  #$00                       ; C3E6
    sta  $6F22                      ; C3E8
    jsr  EquipChoiceCursor                    ; C3EB
    jmp  DrawMateriaChoiceRow_Tail                      ; C3EE

DrawMateriaChoiceRow_Loop4:
    jmp  DrawMateriaChoiceRow_Loop                      ; C3F1

DrawMateriaChoiceRowTable_07:
    lda  $0614                      ; C3F4
    cmp  #$02                       ; C3F7
    bcc  DrawMateriaChoiceRow_Loop4                      ; C3F9
    ldx  $0613                      ; C3FB
    inx                             ; C3FE
    cpx  $0614                      ; C3FF
    bcc  DrawMateriaChoiceRow_Loop3                      ; C402
    ldx  #$00                       ; C404
    beq  DrawMateriaChoiceRow_Loop3                      ; C406
DrawMateriaChoiceRowTable_00:
    lda  sel_slot                   ; C408
    asl  a                          ; C40B
    asl  a                          ; C40C
    asl  a                          ; C40D
    sec                             ; C40E
    sbc  sel_slot                   ; C40F
    ldx  $6F1F                      ; C412
    clc                             ; C415
    adc  party_ids,x                ; C416
    tax                             ; C419
    lda  helmet,x                   ; C41A
    sta  sel_id                     ; C41D
    beq  @skip                      ; C420
    tay                             ; C422
    lda  weapon_use_hi+99,y         ; C423
    ora  #$80                       ; C426
    sta  weapon_use_hi+99,y         ; C428
    lda  #$00                       ; C42B
    sta  helmet,x                   ; C42D
    txa                             ; C430
    pha                             ; C431
    jsr  DrawSelSlotLabel                    ; C432
    pla                             ; C435
    tax                             ; C436
@skip:
    jsr  WeaponPageBase                    ; C437
    clc                             ; C43A
    adc  $6F22                      ; C43B
    tay                             ; C43E
    lda  $0645,y                    ; C43F
    beq  @skip4                     ; C442
    tay                             ; C444
    lda  weapon_use_hi+99,y         ; C445
    and  #$7F                       ; C448
    sta  weapon_use_hi+99,y         ; C44A
    tya                             ; C44D
    sta  helmet,x                   ; C44E
    jsr  DrawSelSlotLabel                    ; C451
@loop:
    jsr  HideCursor                 ; C454
    jsr  ClearEquipInfo                    ; C457
    jsr  ClearPageNo239A                    ; C45A
    jsr  BuildMateriaChoices                    ; C45D
    lda  $0613                      ; C460
    beq  @skip2                     ; C463
    cmp  $0614                      ; C465
    bcc  @skip2                     ; C468
    dec  $0613                      ; C46A
    jsr  DrawMateriaChoices                    ; C46D
    lda  $0615                      ; C470
    sec                             ; C473
    sbc  #$01                       ; C474
    sta  $6F22                      ; C476
    jsr  EquipChoiceCursor                    ; C479
    jmp  DrawMateriaChoiceRow_Tail                      ; C47C

@skip2:
    jsr  DrawMateriaChoices                    ; C47F
    lda  $6F22                      ; C482
    beq  @skip3                     ; C485
    cmp  $0615                      ; C487
    bcc  @skip3                     ; C48A
    dec  $6F22                      ; C48C
@skip3:
    jsr  EquipChoiceCursor                    ; C48F
    jmp  DrawMateriaChoiceRow_Tail                      ; C492

@skip4:
    lda  sel_id                     ; C495
    bne  @loop                      ; C498
    jmp  DrawMateriaChoiceRow_Loop                      ; C49A

DrawSelSlotLabel:
    lda  sel_slot                   ; C49D
    asl  a                          ; C4A0
    asl  a                          ; C4A1
    tax                             ; C4A2
    lda  EquippedNameAddrs,x                    ; C4A3
    sta  $0A                        ; C4A6
    inx                             ; C4A8
    lda  EquippedNameAddrs,x                    ; C4A9
    sta  $09                        ; C4AC
    inx                             ; C4AE
    lda  EquippedNameAddrs,x                    ; C4AF
    sta  $0F                        ; C4B2
    inx                             ; C4B4
    lda  EquippedNameAddrs,x                    ; C4B5
    sta  $0E                        ; C4B8
    lda  sel_slot                   ; C4BA
    clc                             ; C4BD
    adc  #$01                       ; C4BE
    sta  $6A                        ; C4C0
    lda  sel_slot                   ; C4C2
    sta  $69                        ; C4C5
    asl  a                          ; C4C7
    asl  a                          ; C4C8
    asl  a                          ; C4C9
    sec                             ; C4CA
    sbc  $69                        ; C4CB
    ldx  $6F1F                      ; C4CD
    clc                             ; C4D0
    adc  party_ids,x                ; C4D1
    tax                             ; C4D4
    lda  helmet,x                   ; C4D5
    beq  @skip                      ; C4D8
    sta  $69                        ; C4DA
    jsr  MenuString                 ; C4DC
    jsr  WaitNMI                    ; C4DF
    rts                             ; C4E2

@skip:
    lda  #$00                       ; C4E3
    sta  $6A                        ; C4E5
    lda  #$0D                       ; C4E7
    sta  $69                        ; C4E9
    jsr  MenuString                 ; C4EB
    jsr  WaitNMI                    ; C4EE
    rts                             ; C4F1

WeaponChoicePageNoTable_00:
    lda  sel_slot                   ; C4F2
    asl  a                          ; C4F5
    asl  a                          ; C4F6
    asl  a                          ; C4F7
    sec                             ; C4F8
    sbc  sel_slot                   ; C4F9
    ldx  $6F1F                      ; C4FC
    clc                             ; C4FF
    adc  party_ids,x                ; C500
    tax                             ; C503
    lda  helmet,x                   ; C504
    sta  sel_id                     ; C507
    beq  @skip                      ; C50A
    tay                             ; C50C
    lda  key_items+1,y              ; C50D
    ora  #$80                       ; C510
    sta  key_items+1,y              ; C512
    lda  #$00                       ; C515
    sta  helmet,x                   ; C517
    txa                             ; C51A
    pha                             ; C51B
    jsr  DrawSelSlotLabel                    ; C51C
    pla                             ; C51F
    tax                             ; C520
@skip:
    jsr  WeaponPageBase                    ; C521
    clc                             ; C524
    adc  $6F22                      ; C525
    tay                             ; C528
    lda  $0645,y                    ; C529
    beq  @skip4                     ; C52C
    tay                             ; C52E
    lda  key_items+1,y              ; C52F
    and  #$7F                       ; C532
    sta  key_items+1,y              ; C534
    tya                             ; C537
    sta  helmet,x                   ; C538
    jsr  DrawSelSlotLabel                    ; C53B
@loop:
    jsr  HideCursor                 ; C53E
    jsr  ClearEquipInfo                    ; C541
    jsr  ClearPageNo239A                    ; C544
    jsr  BuildWeaponChoices                    ; C547
    lda  $0613                      ; C54A
    beq  @skip2                     ; C54D
    cmp  $0614                      ; C54F
    bcc  @skip2                     ; C552
    dec  $0613                      ; C554
    jsr  DrawWeaponChoices                    ; C557
    lda  $0615                      ; C55A
    sec                             ; C55D
    sbc  #$01                       ; C55E
    sta  $6F22                      ; C560
    jsr  EquipChoiceCursor                    ; C563
    jmp  WeaponChoicePageNo_Tail                      ; C566

@skip2:
    jsr  DrawWeaponChoices                    ; C569
    lda  $6F22                      ; C56C
    beq  @skip3                     ; C56F
    cmp  $0615                      ; C571
    bcc  @skip3                     ; C574
    dec  $6F22                      ; C576
@skip3:
    jsr  EquipChoiceCursor                    ; C579
    jmp  WeaponChoicePageNo_Tail                      ; C57C

@skip4:
    lda  sel_id                     ; C57F
    bne  @loop                      ; C582
    jmp  WeaponChoicePageNo_Tail2                      ; C584

EquipOfActorTable3_00:
    lda  #$00                       ; C587
    sta  $6F25                      ; C589
    lda  sel_slot                   ; C58C
    asl  a                          ; C58F
    asl  a                          ; C590
    asl  a                          ; C591
    sec                             ; C592
    sbc  sel_slot                   ; C593
    ldx  $6F1F                      ; C596
    clc                             ; C599
    adc  party_ids,x                ; C59A
    tax                             ; C59D
    lda  helmet,x                   ; C59E
    sta  sel_id                     ; C5A1
    beq  @skip                      ; C5A4
    pha                             ; C5A6
    lda  sel_slot                   ; C5A7
    asl  a                          ; C5AA
    tay                             ; C5AB
    lda  EquipChoiceCounts,y                    ; C5AC
    sta  $02                        ; C5AF
    iny                             ; C5B1
    lda  EquipChoiceCounts,y                    ; C5B2
    sta  $03                        ; C5B5
    pla                             ; C5B7
    tay                             ; C5B8
    lda  ($02),y                    ; C5B9
    clc                             ; C5BB
    adc  #$01                       ; C5BC
    sta  ($02),y                    ; C5BE
    lda  #$00                       ; C5C0
    sta  helmet,x                   ; C5C2
    txa                             ; C5C5
    pha                             ; C5C6
    jsr  DrawSelSlotLabel                    ; C5C7
    jsr  LoadEquip                    ; C5CA
    pla                             ; C5CD
    tax                             ; C5CE
@skip:
    jsr  EquipPageBase                    ; C5CF
    clc                             ; C5D2
    adc  $6F22                      ; C5D3
    tay                             ; C5D6
    lda  $0645,y                    ; C5D7
    bne  @skip2                     ; C5DA
    lda  $6F25                      ; C5DC
    sta  $6F26                      ; C5DF
    lda  #$00                       ; C5E2
    sta  $6F25                      ; C5E4
    lda  sel_id                     ; C5E7
    bne  @skip3                     ; C5EA
    jmp  EquipOfActor_Tail3                      ; C5EC

@skip2:
    pha                             ; C5EF
    lda  sel_slot                   ; C5F0
    asl  a                          ; C5F3
    tay                             ; C5F4
    lda  EquipChoiceCounts,y                    ; C5F5
    sta  $02                        ; C5F8
    iny                             ; C5FA
    lda  EquipChoiceCounts,y                    ; C5FB
    sta  $03                        ; C5FE
    pla                             ; C600
    tay                             ; C601
    lda  ($02),y                    ; C602
    sec                             ; C604
    sbc  #$01                       ; C605
    sta  ($02),y                    ; C607
    tya                             ; C609
    sta  helmet,x                   ; C60A
    sta  sel_id                     ; C60D
    jsr  DrawSelSlotLabel                    ; C610
    lda  $6F25                      ; C613
    pha                             ; C616
    jsr  LoadEquip                    ; C617
    pla                             ; C61A
    sta  $6F26                      ; C61B
@skip3:
    ldx  $6F1F                      ; C61E
    lda  party_ids,x                ; C621
    tax                             ; C624
    lda  char_maxhp_lo,x            ; C625
    sec                             ; C628
    sbc  $6F26                      ; C629
    sta  char_maxhp_lo,x            ; C62C
    lda  char_maxhp_hi,x            ; C62F
    sbc  #$00                       ; C632
    sta  char_maxhp_hi,x            ; C634
    lda  char_maxhp_lo,x            ; C637
    clc                             ; C63A
    adc  $6F25                      ; C63B
    sta  char_maxhp_lo,x            ; C63E
    lda  char_maxhp_hi,x            ; C641
    adc  #$00                       ; C644
    sta  char_maxhp_hi,x            ; C646
    lda  char_maxhp_lo,x            ; C649
    sec                             ; C64C
    sbc  char_hp_lo,x               ; C64D
    lda  char_maxhp_hi,x            ; C650
    sbc  char_hp_hi,x               ; C653
    bcs  @skip4                     ; C656
    lda  char_maxhp_lo,x            ; C658
    sta  char_hp_lo,x               ; C65B
    lda  char_maxhp_hi,x            ; C65E
    sta  char_hp_hi,x               ; C661
@skip4:
    jsr  HideCursor                 ; C664
    jsr  ClearEquipCompare                    ; C667
    jsr  QueueDivider238E                    ; C66A
    jsr  ClearEquipStats                    ; C66D
    jsr  BuildEquipChoices                    ; C670
    lda  $0613                      ; C673
    beq  @skip5                     ; C676
    cmp  $0614                      ; C678
    bcc  @skip5                     ; C67B
    dec  $0613                      ; C67D
    jsr  DrawEquipChoices                    ; C680
    lda  $0615                      ; C683
    sec                             ; C686
    sbc  #$01                       ; C687
    sta  $6F22                      ; C689
    jsr  EquipChoiceCursor                    ; C68C
    jsr  DrawEquipChoiceInfo                    ; C68F
    jmp  EquipOfActor_Tail2                      ; C692

@skip5:
    jsr  DrawEquipChoices                    ; C695
    lda  $6F22                      ; C698
    beq  @skip6                     ; C69B
    cmp  $0615                      ; C69D
    bcc  @skip6                     ; C6A0
    dec  $6F22                      ; C6A2
@skip6:
    jsr  EquipChoiceCursor                    ; C6A5
    jsr  DrawEquipChoiceInfo                    ; C6A8
    jmp  EquipOfActor_Tail2                      ; C6AB

ItemMenu:
    jsr  DrawItemScreen                    ; C6AE
    lda  #$00                       ; C6B1
    sta  $6F42                      ; C6B3
    lda  $060E                      ; C6B6
    beq  @skip                      ; C6B9
    jsr  ScreenOn                   ; C6BB
    jsr  WaitNMI                    ; C6BE
    jmp  ItemMenuTable_00                      ; C6C1

@skip:
    jsr  ItemModeCursor                    ; C6C4
    jsr  ScreenOn                   ; C6C7
    jsr  WaitNMI                    ; C6CA
ItemMenu_Loop:
    lda  #$00                       ; C6CD
    sta  $DB                        ; C6CF
    sta  $DC                        ; C6D1
ItemMenu_Loop2:
    jsr  BlinkCursor                ; C6D3
    jsr  WaitNMI                    ; C6D6
    ldx  #$08                       ; C6D9
    lda  zp_joy_new                 ; C6DB
@loop:
    lsr  a                          ; C6DD
    bcs  @skip                      ; C6DE
    dex                             ; C6E0
    bne  @loop                      ; C6E1
    beq  ItemMenu_Loop2                      ; C6E3
@skip:
    dex                             ; C6E5
    txa                             ; C6E6
    asl  a                          ; C6E7
    tax                             ; C6E8
    lda  ItemMenuTable,x                    ; C6E9
    sta  $02                        ; C6EC
    inx                             ; C6EE
    lda  ItemMenuTable,x                    ; C6EF
    sta  $03                        ; C6F2
    jmp  ($02)                      ; C6F4

ItemMenuTable:
    .word ItemMenuTable_00, ItemMenuTable_01, ItemMenuTable_02, ItemMenuTable_02                                ; C6F7
    .word ItemMenuTable_02, ItemMenuTable_02, ItemMenuTable_06, ItemMenuTable_06                                ; C6FF
ItemMenuTable_01:
    clc                             ; C707
    rts                             ; C708

ItemMenuTable_02:
    jmp  ItemMenu_Loop2                      ; C709

ItemMenuTable_06:
    lda  $6F42                      ; C70C
    eor  #$01                       ; C70F
    sta  $6F42                      ; C711
    jsr  ItemModeCursor                    ; C714
    jmp  ItemMenu_Loop                      ; C717

ItemMenuTable_00:
    jsr  BuildItemList                    ; C71A
    lda  #$00                       ; C71D
    sta  $0613                      ; C71F
    jsr  DrawItemList                    ; C722
    lda  #$00                       ; C725
    sta  $6F43                      ; C727
    jsr  ItemCursor                    ; C72A
    jsr  DrawItemInfo                    ; C72D
ItemMenu_Loop3:
    lda  #$00                       ; C730
    sta  $DB                        ; C732
    sta  $DC                        ; C734
ItemMenu_Loop4:
    jsr  BlinkCursor                ; C736
    jsr  WaitNMI                    ; C739
    ldx  #$08                       ; C73C
    lda  zp_joy_new                 ; C73E
@loop:
    lsr  a                          ; C740
    bcs  @skip                      ; C741
    dex                             ; C743
    bne  @loop                      ; C744
    beq  ItemMenu_Loop4                      ; C746
@skip:
    dex                             ; C748
    txa                             ; C749
    asl  a                          ; C74A
    tax                             ; C74B
    lda  ItemMenuTable2,x                    ; C74C
    sta  $02                        ; C74F
    inx                             ; C751
    lda  ItemMenuTable2,x                    ; C752
    sta  $03                        ; C755
    jmp  ($02)                      ; C757

ItemMenuTable2:
    .word ItemMenuTable2_00, ItemMenuTable2_01, ItemMenuTable2_02, ItemMenuTable2_02                                ; C75A
    .word ItemMenuTable2_04, ItemMenuTable2_05, ItemMenuTable2_06, ItemMenuTable2_07                                ; C762
ItemMenuTable2_01:
    lda  $060E                      ; C76A
    bne  @skip                      ; C76D
    jsr  HideCursorSprites                    ; C76F
    jsr  ClearItemArea                    ; C772
    jsr  QueueItemDivider                    ; C775
    jsr  ClearItemInfo                    ; C778
    jsr  ItemModeCursor                    ; C77B
    jmp  ItemMenu_Loop                      ; C77E

@skip:
    clc                             ; C781
    rts                             ; C782

ItemMenuTable2_02:
    jmp  ItemMenu_Loop4                      ; C783

ItemMenuTable2_04:
    lda  $0615                      ; C786
    cmp  #$02                       ; C789
    bcc  ItemMenu_Loop4                      ; C78B
    ldx  $6F43                      ; C78D
    dex                             ; C790
    bpl  ItemMenu_Loop5                      ; C791
    ldx  $0615                      ; C793
    dex                             ; C796
ItemMenu_Loop5:
    stx  $6F43                      ; C797
    jsr  ItemCursor                    ; C79A
    jsr  ClearItemInfo                    ; C79D
    jsr  DrawItemInfo                    ; C7A0
    jmp  ItemMenu_Loop3                      ; C7A3

ItemMenuTable2_05:
    lda  $0615                      ; C7A6
    cmp  #$02                       ; C7A9
    bcc  ItemMenu_Loop4                      ; C7AB
    ldx  $6F43                      ; C7AD
    inx                             ; C7B0
    cpx  $0615                      ; C7B1
    bcc  ItemMenu_Loop5                      ; C7B4
    ldx  #$00                       ; C7B6
    beq  ItemMenu_Loop5                      ; C7B8
ItemMenuTable2_06:
    lda  $0614                      ; C7BA
    cmp  #$02                       ; C7BD
    bcc  ItemMenu_Skip                      ; C7BF
    ldx  $0613                      ; C7C1
    dex                             ; C7C4
    bpl  ItemMenu_Loop6                      ; C7C5
    ldx  $0614                      ; C7C7
    dex                             ; C7CA
ItemMenu_Loop6:
    stx  $0613                      ; C7CB
    jsr  HideCursorSprites                    ; C7CE
    jsr  ClearItemArea                    ; C7D1
    jsr  QueueItemDivider                    ; C7D4
    jsr  ClearItemInfo                    ; C7D7
    jsr  DrawItemList                    ; C7DA
    lda  #$00                       ; C7DD
    sta  $6F43                      ; C7DF
    jsr  ItemCursor                    ; C7E2
    jsr  DrawItemInfo                    ; C7E5
    jmp  ItemMenu_Loop3                      ; C7E8

ItemMenuTable2_07:
    lda  $0614                      ; C7EB
    cmp  #$02                       ; C7EE
    bcc  ItemMenu_Skip                      ; C7F0
    ldx  $0613                      ; C7F2
    inx                             ; C7F5
    cpx  $0614                      ; C7F6
    bcc  ItemMenu_Loop6                      ; C7F9
    ldx  #$00                       ; C7FB
    beq  ItemMenu_Loop6                      ; C7FD
ItemMenu_Skip:
    jmp  ItemMenu_Loop4                      ; C7FF

ItemMenuTable2_00:
    jsr  ItemPageBase                    ; C802
    clc                             ; C805
    adc  $6F43                      ; C806
    tax                             ; C809
    lda  $0645,x                    ; C80A
    beq  @skip2                     ; C80D
    sta  sel_id                     ; C80F
    sta  $6F45                      ; C812
    bmi  @skip                      ; C815
    lda  $6F42                      ; C817
    bne  @skip3                     ; C81A
    jmp  @skip4                     ; C81C

@skip:
    sec                             ; C81F
    rts                             ; C820

@skip2:
    jmp  ItemMenu_Loop4                      ; C821

@skip3:
    lda  sel_id                     ; C824
    cmp  $6F1A                      ; C827
    bne  @skip2                     ; C82A
    lda  #$FF                       ; C82C
    sta  $6F1A                      ; C82E
    jsr  ScreenOff                  ; C831
    pla                             ; C834
    pla                             ; C835
    jmp  StopSoundJmp_Tail                      ; C836

@skip4:
    jsr  LoadItem                   ; C839
    lda  $060E                      ; C83C
    beq  @skip5                     ; C83F
    jmp  @skip11                    ; C841

@skip5:
    lda  $6F26                      ; C844
    cmp  #$03                       ; C847
    bne  @skip6                     ; C849
    jmp  ItemMenu_Loop4                      ; C84B

@skip6:
    cmp  #$01                       ; C84E
    beq  @skip7                     ; C850
    jsr  ScreenOff                  ; C852
    lda  #$00                       ; C855
    sta  battle_actor               ; C857
    lda  #$01                       ; C85A
    sta  $6F20                      ; C85C
    jsr  StatusOfActor                    ; C85F
    jsr  ScreenOff                  ; C862
    jmp  @skip8                     ; C865

@skip7:
    jsr  ScreenOff                  ; C868
    lda  #$00                       ; C86B
    sta  battle_actor               ; C86D
    lda  #$01                       ; C870
    sta  $6F20                      ; C872
    jsr  MagicMenu                    ; C875
    jsr  ScreenOff                  ; C878
@skip8:
    jsr  DrawItemScreen                    ; C87B
    jsr  ScreenOn                   ; C87E
    jsr  WaitNMI                    ; C881
    jsr  BuildItemList                    ; C884
    lda  $0613                      ; C887
    beq  @skip9                     ; C88A
    cmp  $0614                      ; C88C
    bcc  @skip9                     ; C88F
    dec  $0613                      ; C891
    jsr  DrawItemList                    ; C894
    lda  $0615                      ; C897
    sec                             ; C89A
    sbc  #$01                       ; C89B
    sta  $6F43                      ; C89D
    jsr  ItemCursor                    ; C8A0
    jsr  DrawItemInfo                    ; C8A3
    jmp  ItemMenu_Loop3                      ; C8A6

@skip9:
    jsr  DrawItemList                    ; C8A9
    lda  $6F43                      ; C8AC
    beq  @skip10                    ; C8AF
    cmp  $0615                      ; C8B1
    bcc  @skip10                    ; C8B4
    dec  $6F43                      ; C8B6
@skip10:
    jsr  ItemCursor                    ; C8B9
    jsr  DrawItemInfo                    ; C8BC
    jmp  ItemMenu_Loop3                      ; C8BF

@skip11:
    lda  $6F26                      ; C8C2
    cmp  #$04                       ; C8C5
    bcs  @skip12                    ; C8C7
    sec                             ; C8C9
    rts                             ; C8CA

@skip12:
    jmp  ItemMenu_Loop4                      ; C8CB

DrawItemScreen:
    jsr  HideSprites                ; C8CE
    jsr  WaitNMI                    ; C8D1
    lda  #$03                       ; C8D4
    sta  $A9                        ; C8D6
    jsr  LoadFullScreen                    ; C8D8
    lda  #$03                       ; C8DB
    sta  $0618                      ; C8DD
    lda  #$02                       ; C8E0
    sta  $0619                      ; C8E2
    jsr  LoadFontTiles                    ; C8E5
    jsr  UploadHandCursorAt1000c                    ; C8E8
    jsr  DrawGil                    ; C8EB
    rts                             ; C8EE

UploadHandCursorAt1000c:
    lda  #$10                       ; C8EF
    sta  $0A                        ; C8F1
    lda  #$00                       ; C8F3
    sta  $09                        ; C8F5
    jsr  UploadHandCursorTiles                    ; C8F7
    rts                             ; C8FA

ItemModeCursor:
    lda  $6F42                      ; C8FB
    asl  a                          ; C8FE
    tax                             ; C8FF
    lda  ItemModeCursorPos,x                    ; C900
    sta  zp_sprite_x                ; C903
    inx                             ; C905
    lda  ItemModeCursorPos,x                    ; C906
    sta  zp_battle_cursor_y         ; C909
    ldx  #$F0                       ; C90B
    lda  #$00                       ; C90D
    jsr  DrawSprite2x2              ; C90F
    rts                             ; C912

; by item-screen mode $6F42 0-1: (x, y) of the hand cursor (copy of 04:ItemModeCursorPos)
ItemModeCursorPos:
    .byte $08,$10                                               ; C913 mode 0
    .byte $58,$10                                               ; C915 mode 1
BuildItemList:
    lda  $6F42                      ; C917
    beq  @skip2                     ; C91A
    lda  key_items                  ; C91C
    sta  $07                        ; C91F
    lda  key_items+1                ; C921
    sta  $08                        ; C924
    ldx  #$12                       ; C926
    ldy  #$00                       ; C928
@loop:
    lsr  $08                        ; C92A
    ror  $07                        ; C92C
    bcc  @skip                      ; C92E
    txa                             ; C930
    sta  $0645,y                    ; C931
    iny                             ; C934
@skip:
    inx                             ; C935
    cpx  #$20                       ; C936
    bne  @loop                      ; C938
    beq  @skip4                     ; C93A
@skip2:
    ldx  #$01                       ; C93C
    ldy  #$00                       ; C93E
@loop2:
    lda  char_maxhp_hi+6,x          ; C940
    beq  @skip3                     ; C943
    txa                             ; C945
    sta  $0645,y                    ; C946
    iny                             ; C949
@skip3:
    inx                             ; C94A
    cpx  #$12                       ; C94B
    bne  @loop2                     ; C94D
@skip4:
    jsr  ListFreeMateria                    ; C94F
    tya                             ; C952
    bne  @skip5                     ; C953
    lda  #$00                       ; C955
    sta  $0645                      ; C957
    lda  #$01                       ; C95A
    sta  $0616                      ; C95C
    sta  $0614                      ; C95F
    rts                             ; C962

@skip5:
    sta  $0616                      ; C963
    ldx  #$01                       ; C966
    sec                             ; C968
@loop3:
    sbc  #$06                       ; C969
    bcc  @skip6                     ; C96B
    beq  @skip6                     ; C96D
    inx                             ; C96F
    bne  @loop3                     ; C970
@skip6:
    stx  $0614                      ; C972
    rts                             ; C975

DrawItemList:
    lda  #$F6                       ; C976
    sta  zp_fill_tile               ; C978
    lda  #$02                       ; C97A
    sta  zp_num_width               ; C97C
    lda  #$01                       ; C97E
    sta  $0617                      ; C980
    lda  #$03                       ; C983
    sta  $0A                        ; C985
    lda  #$00                       ; C987
    sta  $09                        ; C989
    lda  #$00                       ; C98B
    sta  $97                        ; C98D
@loop:
    jsr  DrawItemRow                    ; C98F
    inc  $97                        ; C992
    jsr  ItemPageBase                    ; C994
    clc                             ; C997
    adc  $97                        ; C998
    cmp  $0616                      ; C99A
    bcs  @skip                      ; C99D
    lda  $97                        ; C99F
    cmp  #$06                       ; C9A1
    bcc  @loop                      ; C9A3
@skip:
    lda  $97                        ; C9A5
    sta  $0615                      ; C9A7
    jsr  DrawItemPageNo                    ; C9AA
    rts                             ; C9AD

DrawItemRow:
    lda  $97                        ; C9AE
    asl  a                          ; C9B0
    tax                             ; C9B1
    lda  ItemRowAddrs,x                    ; C9B2
    sta  $0F                        ; C9B5
    inx                             ; C9B7
    lda  ItemRowAddrs,x                    ; C9B8
    sta  $0E                        ; C9BB
    lda  #$08                       ; C9BD
    sta  $6A                        ; C9BF
    jsr  ItemPageBase                    ; C9C1
    clc                             ; C9C4
    adc  $97                        ; C9C5
    tax                             ; C9C7
    lda  $0645,x                    ; C9C8
    bmi  @skip                      ; C9CB
    pha                             ; C9CD
    sta  $69                        ; C9CE
    jsr  MenuString                 ; C9D0
    jsr  WaitNMI                    ; C9D3
    pla                             ; C9D6
    beq  @done                      ; C9D7
    lda  $6F42                      ; C9D9
    bne  @done                      ; C9DC
    lda  $97                        ; C9DE
    asl  a                          ; C9E0
    tax                             ; C9E1
    lda  ItemCountAddrs,x                    ; C9E2
    sta  $0F                        ; C9E5
    inx                             ; C9E7
    lda  ItemCountAddrs,x                    ; C9E8
    sta  $0E                        ; C9EB
    jsr  ItemPageBase                    ; C9ED
    clc                             ; C9F0
    adc  $97                        ; C9F1
    tax                             ; C9F3
    lda  $0645,x                    ; C9F4
    tax                             ; C9F7
    lda  char_maxhp_hi+6,x          ; C9F8
    sta  zp_num_lo                  ; C9FB
    lda  #$00                       ; C9FD
    sta  zp_num_mid                 ; C9FF
    sta  zp_num_hi                  ; CA01
    jsr  QueueNumber                    ; CA03
@done:
    rts                             ; CA06

@skip:
    and  #$7F                       ; CA07
    sta  $69                        ; CA09
    lda  #$06                       ; CA0B
    sta  $6A                        ; CA0D
    jsr  MenuString                 ; CA0F
    jsr  WaitNMI                    ; CA12
    rts                             ; CA15

ItemPageBase:
    lda  $0613                      ; CA16
    asl  a                          ; CA19
    clc                             ; CA1A
    adc  $0613                      ; CA1B
    asl  a                          ; CA1E
    rts                             ; CA1F

; by item row $97 0-5: nametable address (hi, lo) of the item name: 20E6 ... 2226 (also the shop rows, 9CF7)
ItemRowAddrs:
    .byte $20,$E6                                               ; CA20 row 0
    .byte $21,$26                                               ; CA22 row 1
    .byte $21,$66                                               ; CA24 row 2
    .byte $21,$A6                                               ; CA26 row 3
    .byte $21,$E6                                               ; CA28 row 4
    .byte $22,$26                                               ; CA2A row 5
; by item row $97 0-5: nametable address (hi, lo) of the count, in mode 0: 2116 ... 2256
ItemCountAddrs:
    .byte $21,$16                                               ; CA2C row 0
    .byte $21,$56                                               ; CA2E row 1
    .byte $21,$96                                               ; CA30 row 2
    .byte $21,$D6                                               ; CA32 row 3
    .byte $22,$16                                               ; CA34 row 4
    .byte $22,$56                                               ; CA36 row 5
DrawItemPageNo:
    lda  #$F6                       ; CA38
    sta  zp_fill_tile               ; CA3A
    lda  #$02                       ; CA3C
    sta  zp_num_width               ; CA3E
    lda  #$01                       ; CA40
    sta  $0617                      ; CA42
    lda  #$22                       ; CA45
    sta  $0F                        ; CA47
    lda  #$9B                       ; CA49
    sta  $0E                        ; CA4B
    lda  $0613                      ; CA4D
    clc                             ; CA50
    adc  #$01                       ; CA51
    sta  zp_num_lo                  ; CA53
    lda  #$00                       ; CA55
    sta  zp_num_mid                 ; CA57
    sta  zp_num_hi                  ; CA59
    jsr  QueueNumber                    ; CA5B
    rts                             ; CA5E

ItemCursor:
    lda  $6F43                      ; CA5F
    asl  a                          ; CA62
    tax                             ; CA63
    lda  ItemCursorPos,x                    ; CA64
    sta  zp_sprite_x                ; CA67
    inx                             ; CA69
    lda  ItemCursorPos,x                    ; CA6A
    sta  zp_battle_cursor_y         ; CA6D
    ldx  #$F0                       ; CA6F
    lda  #$00                       ; CA71
    jsr  DrawSprite2x2              ; CA73
    rts                             ; CA76

; by item row $6F43 0-5: (x, y) of the hand cursor (as 04:ItemCursorPos)
ItemCursorPos:
    .byte $20,$38                                               ; CA77 row 0
    .byte $20,$48                                               ; CA79 row 1
    .byte $20,$58                                               ; CA7B row 2
    .byte $20,$68                                               ; CA7D row 3
    .byte $20,$78                                               ; CA7F row 4
    .byte $20,$88                                               ; CA81 row 5
DrawItemInfo:
    lda  #$09                       ; CA83
    sta  $6A                        ; CA85
    jsr  ItemPageBase                    ; CA87
    clc                             ; CA8A
    adc  $6F43                      ; CA8B
    tax                             ; CA8E
    lda  $0645,x                    ; CA8F
    bmi  @skip                      ; CA92
    sta  $69                        ; CA94
    jsr  ItemDescription                    ; CA96
    rts                             ; CA99

@skip:
    and  #$7F                       ; CA9A
    sta  sel_id                     ; CA9C
    jsr  LoadMateria                ; CA9F
    lda  #$01                       ; CAA2
    sta  $0617                      ; CAA4
    lda  #$F6                       ; CAA7
    sta  zp_fill_tile               ; CAA9
    lda  #$23                       ; CAAB
    sta  $0611                      ; CAAD
    lda  #$24                       ; CAB0
    sta  $0612                      ; CAB2
    lda  #$02                       ; CAB5
    sta  zp_num_width               ; CAB7
    lda  #$23                       ; CAB9
    sta  $0F                        ; CABB
    lda  #$06                       ; CABD
    sta  $0E                        ; CABF
    lda  $6F25                      ; CAC1
    sta  zp_num_lo                  ; CAC4
    lda  #$00                       ; CAC6
    sta  zp_num_mid                 ; CAC8
    sta  zp_num_hi                  ; CACA
    jsr  QueueNumberTiles2                    ; CACC
    lda  $6F26                      ; CACF
    sta  $6C                        ; CAD2
    lda  $6F27                      ; CAD4
    sta  $6D                        ; CAD7
    lda  #$00                       ; CAD9
    sta  $6E                        ; CADB
    lda  $6F28                      ; CADD
    sta  $6F                        ; CAE0
    lda  $6F29                      ; CAE2
    sta  $70                        ; CAE5
    lda  #$00                       ; CAE7
    sta  $71                        ; CAE9
    lda  #$23                       ; CAEB
    sta  $6A                        ; CAED
    lda  #$0A                       ; CAEF
    sta  $6B                        ; CAF1
    lda  #$04                       ; CAF3
    jsr  DrawGauge                    ; CAF5
    lda  $6F26                      ; CAF8
    sec                             ; CAFB
    sbc  $6F28                      ; CAFC
    lda  $6F27                      ; CAFF
    sbc  $6F29                      ; CB02
    bcc  @done                      ; CB05
    lda  #$22                       ; CB07
    sta  $0F                        ; CB09
    lda  #$ED                       ; CB0B
    sta  $0E                        ; CB0D
    lda  #$25                       ; CB0F
    jsr  QueueTiles3                ; CB11
@done:
    rts                             ; CB14

ClearItemArea:
    lda  #$20                       ; CB15
    sta  rect_ppu_hi                ; CB17
    lda  #$E6                       ; CB1A
    sta  rect_ppu_lo                ; CB1C
    lda  #$16                       ; CB1F
    sta  rect_w                     ; CB21
    lda  #$03                       ; CB24
    sta  rect_h                     ; CB26
    lda  #$05                       ; CB29
    sta  zp_fill_tile               ; CB2B
    lda  #$00                       ; CB2D
@loop:
    pha                             ; CB2F
    jsr  FillTileRect               ; CB30
    lda  rect_ppu_lo                ; CB33
    clc                             ; CB36
    adc  #$60                       ; CB37
    sta  rect_ppu_lo                ; CB39
    lda  rect_ppu_hi                ; CB3C
    adc  #$00                       ; CB3F
    sta  rect_ppu_hi                ; CB41
    pla                             ; CB44
    clc                             ; CB45
    adc  #$01                       ; CB46
    cmp  #$04                       ; CB48
    bcc  @loop                      ; CB4A
    rts                             ; CB4C

QueueItemDivider:
    ldx  #$01                       ; CB4D
    lda  #$02                       ; CB4F
    sta  vram_queue,x               ; CB51
    inx                             ; CB54
    lda  #$22                       ; CB55
    sta  vram_queue,x               ; CB57
    inx                             ; CB5A
    lda  #$9B                       ; CB5B
    sta  vram_queue,x               ; CB5D
    inx                             ; CB60
    lda  #$18                       ; CB61
    sta  vram_queue,x               ; CB63
    inx                             ; CB66
    lda  #$18                       ; CB67
    sta  vram_queue,x               ; CB69
    lda  #$01                       ; CB6C
    sta  vram_queue                 ; CB6E
    lda  #$FF                       ; CB71
    sta  zp_vram_queue_on           ; CB73
    jsr  WaitNMI                    ; CB75
    rts                             ; CB78

ItemDescription:
    lda  #$09                       ; CB79
    sta  $0A                        ; CB7B
    lda  #$00                       ; CB7D
    sta  $09                        ; CB7F
    lda  #$22                       ; CB81
    sta  $0F                        ; CB83
    sta  $79                        ; CB85
    lda  #$E6                       ; CB87
    sta  $0E                        ; CB89
    sta  $78                        ; CB8B
    lda  #$F9                       ; CB8D
    sta  $77                        ; CB8F
    lda  #$FF                       ; CB91
    sta  $88                        ; CB93
    jsr  MenuString                 ; CB95
    jsr  WaitNMI                    ; CB98
    lda  #$00                       ; CB9B
    sta  $88                        ; CB9D
    rts                             ; CB9F

ClearItemInfo:
    lda  #$22                       ; CBA0
    sta  rect_ppu_hi                ; CBA2
    lda  #$E6                       ; CBA5
    sta  rect_ppu_lo                ; CBA7
    lda  #$14                       ; CBAA
    sta  rect_w                     ; CBAC
    lda  #$02                       ; CBAF
    sta  rect_h                     ; CBB1
    lda  #$05                       ; CBB4
    sta  zp_fill_tile               ; CBB6
    lda  #$00                       ; CBB8
@loop:
    pha                             ; CBBA
    jsr  FillTileRect               ; CBBB
    lda  rect_ppu_lo                ; CBBE
    clc                             ; CBC1
    adc  #$40                       ; CBC2
    sta  rect_ppu_lo                ; CBC4
    lda  rect_ppu_hi                ; CBC7
    adc  #$00                       ; CBCA
    sta  rect_ppu_hi                ; CBCC
    pla                             ; CBCF
    clc                             ; CBD0
    adc  #$01                       ; CBD1
    cmp  #$02                       ; CBD3
    bcc  @loop                      ; CBD5
    rts                             ; CBD7

HideCursorSprites:
    ldx  #$F0                       ; CBD8
    jsr  HideSpriteGroup            ; CBDA
    rts                             ; CBDD

LoadItem:
    ldy  sel_id                     ; CBDE
    lda  ItemInfo-1,y               ; CBE1
    pha                             ; CBE4
    and  #$08                       ; CBE5
    sta  $6F25                      ; CBE7
    pla                             ; CBEA
    pha                             ; CBEB
    and  #$07                       ; CBEC
    sta  $6F27                      ; CBEE
    pla                             ; CBF1
    lsr  a                          ; CBF2
    lsr  a                          ; CBF3
    lsr  a                          ; CBF4
    lsr  a                          ; CBF5
    sta  $6F26                      ; CBF6
LoadItem_Done:
    rts                             ; CBF9

; by item id 1-17 (LoadItem): high nibble = kind -> $6F26 (FieldItemHandlers order: 0 heal, 1 Ether, 2 revive, 3, 4 Hero Drink,
; 5-9 attack/defense/magic/magic defense/speed up), bit 3 = whole party -> $6F25, bits 0-2 = amount index -> $6F27
ItemInfo:
    .byte $01                                                   ; CBFA item 1: heal, amount 1
    .byte $02                                                   ; CBFB item 2: heal, amount 2
    .byte $08                                                   ; CBFC item 3: heal (party), amount 0
    .byte $03                                                   ; CBFD item 4: heal, amount 3
    .byte $09                                                   ; CBFE item 5: heal (party), amount 1
    .byte $0A                                                   ; CBFF item 6: heal (party), amount 2
    .byte $0B                                                   ; CC00 item 7: heal (party), amount 3
    .byte $10                                                   ; CC01 item 8: Ether, amount 0
    .byte $11                                                   ; CC02 item 9: Ether, amount 1
    .byte $20                                                   ; CC03 item 10: revive, amount 0
    .byte $38                                                   ; CC04 item 11: kind 3 (party), amount 0
    .byte $40                                                   ; CC05 item 12: Hero Drink, amount 0
    .byte $50                                                   ; CC06 item 13: attack up, amount 0
    .byte $60                                                   ; CC07 item 14: defense up, amount 0
    .byte $70                                                   ; CC08 item 15: magic up, amount 0
    .byte $80                                                   ; CC09 item 16: magic defense up, amount 0
    .byte $90                                                   ; CC0A item 17: speed up, amount 0
ListFreeMateria:
    lda  $060E                      ; CC0B
    bne  @skip                      ; CC0E
    rts                             ; CC10

@skip:
    ldx  #$01                       ; CC11
@loop:
    lda  weapon_use_hi+99,x         ; CC13
    and  #$80                       ; CC16
    beq  @skip2                     ; CC18
    txa                             ; CC1A
    ora  #$80                       ; CC1B
    sta  $0645,y                    ; CC1D
    iny                             ; CC20
@skip2:
    inx                             ; CC21
    cpx  #$08                       ; CC22
    bne  @loop                      ; CC24
    rts                             ; CC26

DrawGil:
    lda  #$05                       ; CC27
    sta  zp_fill_tile               ; CC29
    lda  #$07                       ; CC2B
    sta  zp_num_width               ; CC2D
    lda  #$00                       ; CC2F
    sta  $0617                      ; CC31
    lda  #$20                       ; CC34
    sta  $0F                        ; CC36
    lda  #$77                       ; CC38
    sta  $0E                        ; CC3A
    lda  gil                        ; CC3C
    sta  zp_num_lo                  ; CC3F
    lda  gil+1                      ; CC41
    sta  zp_num_mid                 ; CC44
    lda  gil+2                      ; CC46
    sta  zp_num_hi                  ; CC49
    jsr  QueueNumber                    ; CC4B
    rts                             ; CC4E

MagicMenu:
    lda  battle_actor               ; CC4F
    sta  $6F1F                      ; CC52
    jsr  DrawMagicScreen                    ; CC55
    lda  $060E                      ; CC58
    bne  MagicMenuTable_00                      ; CC5B
MagicMenu_Loop:
    jsr  WaitNMI                    ; CC5D
    ldx  #$08                       ; CC60
    lda  zp_joy_new                 ; CC62
@loop:
    lsr  a                          ; CC64
    bcs  @skip                      ; CC65
    dex                             ; CC67
    bne  @loop                      ; CC68
    beq  MagicMenu_Loop                      ; CC6A
@skip:
    dex                             ; CC6C
    txa                             ; CC6D
    asl  a                          ; CC6E
    tax                             ; CC6F
    lda  MagicMenuTable,x                    ; CC70
    sta  $02                        ; CC73
    inx                             ; CC75
    lda  MagicMenuTable,x                    ; CC76
    sta  $03                        ; CC79
    jmp  ($02)                      ; CC7B

MagicMenuTable:
    .word MagicMenuTable_00, MagicMenuTable_01, MagicMenuTable_02, MagicMenuTable_02                                ; CC7E
    .word MagicMenuTable_04, MagicMenuTable_05, MagicMenuTable_04, MagicMenuTable_05                                ; CC86
MagicMenuTable_01:
    clc                             ; CC8E
    rts                             ; CC8F

MagicMenuTable_02:
    jmp  MagicMenu_Loop                      ; CC90

MagicMenuTable_04:
    lda  party_count                ; CC93
    cmp  #$02                       ; CC96
    bcc  MagicMenu_Loop                      ; CC98
    ldx  $6F1F                      ; CC9A
    dex                             ; CC9D
    bpl  MagicMenu_Loop2                      ; CC9E
    ldx  party_count                ; CCA0
    dex                             ; CCA3
MagicMenu_Loop2:
    stx  $6F1F                      ; CCA4
    jsr  ScreenOff                  ; CCA7
    jsr  DrawMagicScreen                    ; CCAA
    jmp  MagicMenu_Loop                      ; CCAD

MagicMenuTable_05:
    lda  party_count                ; CCB0
    cmp  #$02                       ; CCB3
    bcc  MagicMenu_Loop                      ; CCB5
    ldx  $6F1F                      ; CCB7
    inx                             ; CCBA
    cpx  party_count                ; CCBB
    bcc  MagicMenu_Loop2                      ; CCBE
    ldx  #$00                       ; CCC0
    beq  MagicMenu_Loop2                      ; CCC2
MagicMenuTable_00:
    lda  #$00                       ; CCC4
    sta  $6F44                      ; CCC6
    jsr  DrawMagicCursor                    ; CCC9
    jsr  DrawMagicBox                    ; CCCC
    jsr  DrawSpellInfo                    ; CCCF
MagicMenu_Loop3:
    lda  #$00                       ; CCD2
    sta  $DB                        ; CCD4
    sta  $DC                        ; CCD6
MagicMenu_Loop4:
    jsr  BlinkCursor                ; CCD8
    jsr  WaitNMI                    ; CCDB
    ldx  #$08                       ; CCDE
    lda  zp_joy_new                 ; CCE0
@loop:
    lsr  a                          ; CCE2
    bcs  @skip                      ; CCE3
    dex                             ; CCE5
    bne  @loop                      ; CCE6
    beq  MagicMenu_Loop4                      ; CCE8
@skip:
    dex                             ; CCEA
    txa                             ; CCEB
    asl  a                          ; CCEC
    tax                             ; CCED
    lda  MagicMenuTable2,x                    ; CCEE
    sta  $02                        ; CCF1
    inx                             ; CCF3
    lda  MagicMenuTable2,x                    ; CCF4
    sta  $03                        ; CCF7
    jmp  ($02)                      ; CCF9

MagicMenuTable2:
    .word MagicMenuTable2_00, MagicMenuTable2_01, MagicMenuTable2_02, MagicMenuTable2_02                                ; CCFC
    .word MagicMenuTable2_04, MagicMenuTable2_05, MagicMenuTable2_06, MagicMenuTable2_06                                ; CD04
MagicMenuTable2_01:
    lda  $060E                      ; CD0C
    bne  @skip                      ; CD0F
    jsr  HideCursorSprites2                    ; CD11
    jsr  ClearMagicRows                    ; CD14
    jmp  MagicMenu_Loop                      ; CD17

@skip:
    clc                             ; CD1A
    rts                             ; CD1B

MagicMenuTable2_02:
    jmp  MagicMenu_Loop4                      ; CD1C

MagicMenuTable2_06:
    lda  $0616                      ; CD1F
    cmp  #$02                       ; CD22
    bcc  MagicMenu_Loop4                      ; CD24
    lda  $6F44                      ; CD26
    eor  #$01                       ; CD29
    cmp  $0616                      ; CD2B
    bcs  MagicMenu_Loop4                      ; CD2E
MagicMenu_Loop5:
    cmp  $6F44                      ; CD30
    beq  MagicMenu_Loop4                      ; CD33
    sta  $6F44                      ; CD35
    jsr  DrawMagicCursor                    ; CD38
    jsr  ClearSpellInfo                    ; CD3B
    jsr  DrawSpellInfo                    ; CD3E
    jmp  MagicMenu_Loop3                      ; CD41

MagicMenuTable2_05:
    lda  $0616                      ; CD44
    cmp  #$03                       ; CD47
    bcc  MagicMenu_Loop4                      ; CD49
    lda  $6F44                      ; CD4B
    clc                             ; CD4E
    adc  #$02                       ; CD4F
    cmp  $0616                      ; CD51
    bcc  MagicMenu_Loop5                      ; CD54
    and  #$01                       ; CD56
    jmp  MagicMenu_Loop5                      ; CD58

MagicMenu_Loop6:
    jmp  MagicMenu_Loop4                      ; CD5B

MagicMenuTable2_04:
    lda  $0616                      ; CD5E
    cmp  #$03                       ; CD61
    bcc  MagicMenu_Loop6                      ; CD63
    lda  $6F44                      ; CD65
    sec                             ; CD68
    sbc  #$02                       ; CD69
    bpl  MagicMenu_Loop5                      ; CD6B
    and  #$01                       ; CD6D
    sta  $8D                        ; CD6F
    lda  $0616                      ; CD71
    and  #$01                       ; CD74
    cmp  $8D                        ; CD76
    beq  @skip                      ; CD78
    lda  $0616                      ; CD7A
    sec                             ; CD7D
    sbc  #$01                       ; CD7E
    bne  MagicMenu_Loop5                      ; CD80
@skip:
    lda  $0616                      ; CD82
    sec                             ; CD85
    sbc  #$02                       ; CD86
    bne  MagicMenu_Loop5                      ; CD88
MagicMenuTable2_00:
    ldx  $6F44                      ; CD8A
    lda  $0645,x                    ; CD8D
    bne  @skip                      ; CD90
@loop:
    jmp  MagicMenu_Loop4                      ; CD92

@skip:
    lda  $6F20                      ; CD95
    cmp  #$01                       ; CD98
    beq  @skip2                     ; CD9A
    cmp  #$02                       ; CD9C
    beq  MagicMenu_Skip                      ; CD9E
    lda  $060E                      ; CDA0
    beq  @loop                      ; CDA3
    lda  $6F26                      ; CDA5
    beq  @loop                      ; CDA8
    sec                             ; CDAA
    rts                             ; CDAB

@loop2:
    lda  sel_id                     ; CDAC
    sta  $6F45                      ; CDAF
    sec                             ; CDB2
    rts                             ; CDB3

@skip2:
    lda  $060E                      ; CDB4
    bne  @loop2                     ; CDB7
    ldx  $6F45                      ; CDB9
    stx  sel_id                     ; CDBC
    lda  char_maxhp_hi+6,x          ; CDBF
    bne  @skip3                     ; CDC2
    jmp  MagicMenu_Loop4                      ; CDC4

@skip3:
    jsr  LoadItem                   ; CDC7
    ldx  $6F27                      ; CDCA
    lda  EtherAmounts,x                    ; CDCD
    sta  battle_damage              ; CDD0
    ldx  $6F44                      ; CDD3
    lda  $0645,x                    ; CDD6
    sta  sel_id                     ; CDD9
    jsr  LoadPartySpell             ; CDDC
    lda  $6F26                      ; CDDF
    sec                             ; CDE2
    sbc  $6F2B                      ; CDE3
    bcs  @skip6                     ; CDE6
    lda  $6F26                      ; CDE8
    clc                             ; CDEB
    adc  battle_damage              ; CDEC
    sta  $6F26                      ; CDEF
    bcs  @skip4                     ; CDF2
    lda  $6F2B                      ; CDF4
    sec                             ; CDF7
    sbc  $6F26                      ; CDF8
    bcs  @skip5                     ; CDFB
@skip4:
    lda  $6F2B                      ; CDFD
    sta  $6F26                      ; CE00
@skip5:
    ldx  sel_id                     ; CE03
    lda  $6F26                      ; CE06
    sta  spell_use_hi+62,x          ; CE09
    jsr  DrawSpellUses                    ; CE0C
    ldx  $6F45                      ; CE0F
    dec  char_maxhp_hi+6,x          ; CE12
@skip6:
    jmp  MagicMenu_Loop4                      ; CE15

; spell uses restored by amount index $6F27: 5, 99, 99 (copy of 04:EtherAmounts)
EtherAmounts:
    .byte $05,$63,$63                                               ; CE18
MagicMenu_Skip:
    ldx  $6F44                      ; CE1B
    lda  $0645,x                    ; CE1E
    sta  sel_id                     ; CE21
    jsr  LoadPartySpell             ; CE24
    lda  $6F25                      ; CE27
    cmp  #$14                       ; CE2A
    bcs  @skip                      ; CE2C
    lda  $6F27                      ; CE2E
    sec                             ; CE31
    sbc  $6F2D                      ; CE32
    lda  $6F28                      ; CE35
    sbc  $6F2E                      ; CE38
    bcc  @skip2                     ; CE3B
    lda  #$20                       ; CE3D
    jsr  Far_PlaySfx                ; CE3F
    ldx  #$14                       ; CE42
    jsr  WaitXFrames                ; CE44
    lda  #$20                       ; CE47
    jsr  Far_PlaySfx                ; CE49
    ldx  #$14                       ; CE4C
    jsr  WaitXFrames                ; CE4E
    lda  #$20                       ; CE51
    jsr  Far_PlaySfx                ; CE53
    ldx  #$14                       ; CE56
    jsr  WaitXFrames                ; CE58
    ldx  sel_id                     ; CE5B
    lda  materia_exp_hi+6,x         ; CE5E
    clc                             ; CE61
    adc  #$01                       ; CE62
    sta  materia_exp_hi+6,x         ; CE64
    lda  #$00                       ; CE67
    sta  spell_level+62,x           ; CE69
    sta  spell_use_lo+62,x          ; CE6C
    lda  $6F2B                      ; CE6F
    sta  spell_use_hi+62,x          ; CE72
    lda  #$00                       ; CE75
    sta  $6A                        ; CE77
    lda  #$46                       ; CE79
    sta  $69                        ; CE7B
@loop:
    jsr  ClearSpellInfo                    ; CE7D
    jsr  SpellDescription                    ; CE80
    jsr  WaitButtonPress            ; CE83
    jsr  ClearSpellInfo                    ; CE86
    jsr  DrawSpellInfo                    ; CE89
    jmp  MagicMenu_Loop4                      ; CE8C

@skip:
    lda  #$00                       ; CE8F
    sta  $6A                        ; CE91
    lda  #$44                       ; CE93
    sta  $69                        ; CE95
    bne  @loop                      ; CE97
@skip2:
    lda  #$00                       ; CE99
    sta  $6A                        ; CE9B
    lda  #$45                       ; CE9D
    sta  $69                        ; CE9F
    bne  @loop                      ; CEA1
DrawMagicScreen:
    jsr  HideSprites                ; CEA3
    jsr  WaitNMI                    ; CEA6
    lda  #$04                       ; CEA9
    sta  $A9                        ; CEAB
    jsr  LoadFullScreen                    ; CEAD
    lda  #$03                       ; CEB0
    sta  $0618                      ; CEB2
    lda  #$02                       ; CEB5
    sta  $0619                      ; CEB7
    jsr  LoadFontTiles                    ; CEBA
    jsr  UploadHandCursorAt1100b                    ; CEBD
    lda  #$02                       ; CEC0
    sta  $0A                        ; CEC2
    lda  #$40                       ; CEC4
    sta  $09                        ; CEC6
    jsr  StatusName                    ; CEC8
    jsr  WaitNMI                    ; CECB
    jsr  StatusPortrait                    ; CECE
    jsr  BuildSpellList                    ; CED1
    jsr  DrawSpellList                    ; CED4
    jsr  ScreenOn                   ; CED7
    rts                             ; CEDA

DrawSpellList:
    lda  #$00                       ; CEDB
@loop:
    pha                             ; CEDD
    jsr  DrawSpellSlot                    ; CEDE
    pla                             ; CEE1
    clc                             ; CEE2
    adc  #$01                       ; CEE3
    cmp  $0616                      ; CEE5
    bcc  @loop                      ; CEE8
    jsr  WaitNMI                    ; CEEA
    rts                             ; CEED

UploadHandCursorAt1100b:
    lda  #$11                       ; CEEE
    sta  $0A                        ; CEF0
    lda  #$00                       ; CEF2
    sta  $09                        ; CEF4
    jsr  UploadHandCursorTiles                    ; CEF6
    rts                             ; CEF9

DrawMagicCursor:
    lda  $6F44                      ; CEFA
    asl  a                          ; CEFD
    tax                             ; CEFE
    lda  MagicCursorPos,x                    ; CEFF
    sta  zp_sprite_x                ; CF02
    inx                             ; CF04
    lda  MagicCursorPos,x                    ; CF05
    sta  zp_battle_cursor_y         ; CF08
    ldx  #$F0                       ; CF0A
    lda  #$10                       ; CF0C
    jsr  DrawSprite2x2              ; CF0E
    rts                             ; CF11

; 10 x (x, y) of the hand cursor by $6F44: two columns (x 50, A0) by five rows (y 30-70)
MagicCursorPos:
    .byte $50,$30                                               ; CF12 slot 0
    .byte $A0,$30                                               ; CF14 slot 1
    .byte $50,$40                                               ; CF16 slot 2
    .byte $A0,$40                                               ; CF18 slot 3
    .byte $50,$50                                               ; CF1A slot 4
    .byte $A0,$50                                               ; CF1C slot 5
    .byte $50,$60                                               ; CF1E slot 6
    .byte $A0,$60                                               ; CF20 slot 7
    .byte $50,$70                                               ; CF22 slot 8
    .byte $A0,$70                                               ; CF24 slot 9
HideCursorSprites2:
    ldx  #$F0                       ; CF26
    jsr  HideSpriteGroup            ; CF28
    rts                             ; CF2B

DrawSpellSlot:
    pha                             ; CF2C
    asl  a                          ; CF2D
    asl  a                          ; CF2E
    tax                             ; CF2F
    lda  SpellSlotAddrs,x                    ; CF30
    sta  $0A                        ; CF33
    inx                             ; CF35
    lda  SpellSlotAddrs,x                    ; CF36
    sta  $09                        ; CF39
    inx                             ; CF3B
    lda  SpellSlotAddrs,x                    ; CF3C
    sta  $0F                        ; CF3F
    inx                             ; CF41
    lda  SpellSlotAddrs,x                    ; CF42
    sta  $0E                        ; CF45
    lda  #$07                       ; CF47
    sta  $6A                        ; CF49
    pla                             ; CF4B
    pha                             ; CF4C
    tax                             ; CF4D
    lda  $0645,x                    ; CF4E
    sta  $69                        ; CF51
    jsr  WaitNMI                    ; CF53
    jsr  MenuStringB                ; CF56
    pla                             ; CF59
    rts                             ; CF5A

; 9 spell slots x 4, by A: CHR address hi, lo for the name's glyph tiles ($0A/$09: 0340 + slot x 100) and nametable address hi, lo ($0F/$0E: two columns, 20CC/20D6, +40 a row)
SpellSlotAddrs:
    .byte $03,$40,$20,$CC                                       ; CF5B slot 0
    .byte $04,$40,$20,$D6                                       ; CF5F slot 1
    .byte $05,$40,$21,$0C                                       ; CF63 slot 2
    .byte $06,$40,$21,$16                                       ; CF67 slot 3
    .byte $07,$40,$21,$4C                                       ; CF6B slot 4
    .byte $08,$40,$21,$56                                       ; CF6F slot 5
    .byte $09,$40,$21,$8C                                       ; CF73 slot 6
    .byte $0A,$40,$21,$96                                       ; CF77 slot 7
    .byte $0B,$40,$21,$CC                                       ; CF7B slot 8
DrawSpellInfo:
    ldx  $6F44                      ; CF7F
    lda  $0645,x                    ; CF82
    beq  @done                      ; CF85
    sta  sel_id                     ; CF87
    bne  @skip                      ; CF8A
@done:
    rts                             ; CF8C

@skip:
    jsr  LoadPartySpell             ; CF8D
    lda  #$01                       ; CF90
    sta  $0617                      ; CF92
    lda  #$F6                       ; CF95
    sta  zp_fill_tile               ; CF97
    lda  #$1C                       ; CF99
    sta  $0611                      ; CF9B
    lda  #$1D                       ; CF9E
    sta  $0612                      ; CFA0
    lda  #$02                       ; CFA3
    sta  zp_num_width               ; CFA5
    lda  #$22                       ; CFA7
    sta  $0F                        ; CFA9
    lda  #$A4                       ; CFAB
    sta  $0E                        ; CFAD
    lda  $6F25                      ; CFAF
    sta  zp_num_lo                  ; CFB2
    lda  #$00                       ; CFB4
    sta  zp_num_mid                 ; CFB6
    sta  zp_num_hi                  ; CFB8
    jsr  QueueNumberTiles2                    ; CFBA
    lda  $6F27                      ; CFBD
    sta  $6C                        ; CFC0
    lda  $6F28                      ; CFC2
    sta  $6D                        ; CFC5
    lda  #$00                       ; CFC7
    sta  $6E                        ; CFC9
    lda  $6F2D                      ; CFCB
    sta  $6F                        ; CFCE
    lda  $6F2E                      ; CFD0
    sta  $70                        ; CFD3
    lda  #$00                       ; CFD5
    sta  $71                        ; CFD7
    lda  #$22                       ; CFD9
    sta  $6A                        ; CFDB
    lda  #$A9                       ; CFDD
    sta  $6B                        ; CFDF
    lda  #$03                       ; CFE1
    jsr  DrawGauge                    ; CFE3
    lda  $6F27                      ; CFE6
    sec                             ; CFE9
    sbc  $6F2D                      ; CFEA
    lda  $6F28                      ; CFED
    sbc  $6F2E                      ; CFF0
    bcc  @skip2                     ; CFF3
    lda  #$22                       ; CFF5
    sta  $0F                        ; CFF7
    lda  #$8C                       ; CFF9
    sta  $0E                        ; CFFB
    lda  #$1E                       ; CFFD
    jsr  QueueTiles3                ; CFFF
@skip2:
    lda  #$03                       ; D002
    sta  zp_num_width               ; D004
    lda  #$22                       ; D006
    sta  $0F                        ; D008
    lda  #$B5                       ; D00A
    sta  $0E                        ; D00C
    lda  $6F29                      ; D00E
    sta  zp_num_lo                  ; D011
    lda  $6F2A                      ; D013
    sta  zp_num_mid                 ; D016
    lda  #$00                       ; D018
    sta  zp_num_hi                  ; D01A
    jsr  QueueNumber                    ; D01C
    lda  #$0C                       ; D01F
    sta  $0A                        ; D021
    lda  #$40                       ; D023
    sta  $09                        ; D025
    lda  #$23                       ; D027
    sta  $0F                        ; D029
    lda  #$04                       ; D02B
    sta  $0E                        ; D02D
    lda  #$00                       ; D02F
    sta  $6A                        ; D031
    lda  $6F2C                      ; D033
    clc                             ; D036
    adc  #$15                       ; D037
    sta  $69                        ; D039
    jsr  MenuString                 ; D03B
    jsr  WaitNMI                    ; D03E
    lda  #$02                       ; D041
    sta  zp_num_width               ; D043
    lda  #$23                       ; D045
    sta  $0F                        ; D047
    lda  #$2E                       ; D049
    sta  $0E                        ; D04B
    lda  $6F26                      ; D04D
    sta  zp_num_lo                  ; D050
    lda  #$00                       ; D052
    sta  zp_num_mid                 ; D054
    sta  zp_num_hi                  ; D056
    jsr  QueueNumber                    ; D058
    lda  #$21                       ; D05B
    sta  $0611                      ; D05D
    lda  #$23                       ; D060
    sta  $0F                        ; D062
    lda  #$30                       ; D064
    sta  $0E                        ; D066
    lda  $6F2B                      ; D068
    sta  zp_num_lo                  ; D06B
    lda  #$00                       ; D06D
    sta  zp_num_mid                 ; D06F
    sta  zp_num_hi                  ; D071
    jsr  QueueNumberTile                    ; D073
    rts                             ; D076

DrawMagicBox:
    lda  DrawMagicBoxData                      ; D077
    sta  $02                        ; D07A
    lda  DrawMagicBoxData2                      ; D07C
    sta  $03                        ; D07F
    lda  #$22                       ; D081
    sta  $0F                        ; D083
    lda  #$40                       ; D085
    sta  $0E                        ; D087
    lda  #$06                       ; D089
    sta  $9C                        ; D08B
@loop:
    ldx  #$01                       ; D08D
    lda  #$40                       ; D08F
    sta  vram_queue,x               ; D091
    sta  $9D                        ; D094
    inx                             ; D096
    lda  $0F                        ; D097
    sta  vram_queue,x               ; D099
    inx                             ; D09C
    lda  $0E                        ; D09D
    sta  vram_queue,x               ; D09F
    inx                             ; D0A2
    ldy  #$00                       ; D0A3
@loop2:
    lda  ($02),y                    ; D0A5
    sta  vram_queue,x               ; D0A7
    inx                             ; D0AA
    iny                             ; D0AB
    dec  $9D                        ; D0AC
    bne  @loop2                     ; D0AE
    lda  #$01                       ; D0B0
    sta  vram_queue                 ; D0B2
    lda  #$FF                       ; D0B5
    sta  zp_vram_queue_on           ; D0B7
    jsr  WaitNMI                    ; D0B9
    lda  $02                        ; D0BC
    clc                             ; D0BE
    adc  #$40                       ; D0BF
    sta  $02                        ; D0C1
    lda  $03                        ; D0C3
    adc  #$00                       ; D0C5
    sta  $03                        ; D0C7
    lda  $0E                        ; D0C9
    clc                             ; D0CB
    adc  #$40                       ; D0CC
    sta  $0E                        ; D0CE
    lda  $0F                        ; D0D0
    adc  #$00                       ; D0D2
    sta  $0F                        ; D0D4
    dec  $9C                        ; D0D6
    bne  @loop                      ; D0D8
    rts                             ; D0DA

DrawMagicBoxData:
    .byte <MagicBoxTiles                                                ; D0DB
DrawMagicBoxData2:
    .byte >MagicBoxTiles                                                ; D0DC
MagicBoxTiles:
    .byte $00,$01,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02; D0DD
    .byte $02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$02,$03; D0EC
    .byte $00,$00,$04,$05,$05,$05,$05,$05,$05,$05,$05,$05,$05,$05,$05,$05; D0FC
    .byte $05,$05,$05,$05,$05,$05,$05,$05,$05,$05,$05,$05,$05,$05,$05,$06; D10C
    .byte $00,$00,$04,$05,$05,$05,$05,$05,$05,$05,$05,$05,$05,$05,$05,$05; D11C
    .byte $05,$05,$05,$05,$05,$05,$05,$05,$05,$05,$05,$05,$05,$05,$05,$06; D12C
    .byte $00,$00,$04,$05,$05,$05,$05,$05,$05,$05,$05,$05,$05,$05,$05,$05; D13C
    .byte $05,$05,$05,$05,$05,$05,$05,$05,$05,$05,$05,$05,$05,$05,$05,$06; D14C
    .byte $00,$00,$04,$05,$05,$05,$05,$05,$05,$05,$05,$05,$05,$05,$05,$05; D15C
    .byte $05,$05,$05,$05,$05,$05,$05,$05,$05,$05,$05,$05,$05,$05,$05,$06; D16C
    .byte $00,$00,$04,$05,$05,$05,$05,$05,$05,$05,$05,$05,$05,$05,$05,$05; D17C
    .byte $05,$05,$05,$05,$05,$05,$05,$05,$05,$05,$05,$05,$05,$05,$05,$06; D18C
    .byte $00,$00,$04,$05,$05,$05,$05,$05,$05,$05,$05,$05,$05,$05,$05,$05; D19C
    .byte $05,$05,$05,$05,$05,$05,$05,$05,$05,$05,$05,$05,$05,$05,$05,$06; D1AC
    .byte $00,$00,$04,$05,$05,$05,$05,$05,$05,$05,$05,$05,$05,$05,$05,$05; D1BC
    .byte $05,$05,$05,$05,$05,$05,$05,$05,$05,$05,$05,$05,$05,$05,$05,$06; D1CC
    .byte $00,$00,$04,$05,$05,$05,$05,$05,$05,$05,$05,$05,$05,$05,$05,$05; D1DC
    .byte $05,$05,$05,$05,$05,$05,$05,$05,$05,$05,$05,$05,$05,$05,$05,$06; D1EC
    .byte $00,$00,$04,$05,$05,$05,$05,$05,$05,$05,$05,$05,$05,$05,$05,$05; D1FC
    .byte $05,$05,$05,$05,$05,$05,$05,$05,$05,$05,$05,$05,$05,$05,$05,$06; D20C
    .byte $00,$00,$07,$08,$08,$08,$08,$08,$08,$08,$08,$08,$08,$08,$08,$08; D21C
    .byte $08,$08,$08,$08,$08,$08,$08,$08,$08,$08,$08,$08,$08,$08,$08,$09; D22C
    .res 33, $00                                                    ; D23C
ClearMagicRows:
    lda  #$23                       ; D25D
    sta  $0F                        ; D25F
    lda  #$80                       ; D261
    sta  $0E                        ; D263
    lda  #$0B                       ; D265
    sta  $9C                        ; D267
@loop:
    ldx  #$01                       ; D269
    lda  #$20                       ; D26B
    sta  vram_queue,x               ; D26D
    sta  $9D                        ; D270
    inx                             ; D272
    lda  $0F                        ; D273
    sta  vram_queue,x               ; D275
    inx                             ; D278
    lda  $0E                        ; D279
    sta  vram_queue,x               ; D27B
    inx                             ; D27E
    lda  #$00                       ; D27F
@loop2:
    sta  vram_queue,x               ; D281
    inx                             ; D284
    dec  $9D                        ; D285
    bne  @loop2                     ; D287
    lda  #$01                       ; D289
    sta  vram_queue                 ; D28B
    lda  #$FF                       ; D28E
    sta  zp_vram_queue_on           ; D290
    jsr  WaitNMI                    ; D292
    lda  $0E                        ; D295
    sec                             ; D297
    sbc  #$20                       ; D298
    sta  $0E                        ; D29A
    lda  $0F                        ; D29C
    sbc  #$00                       ; D29E
    sta  $0F                        ; D2A0
    dec  $9C                        ; D2A2
    bne  @loop                      ; D2A4
    rts                             ; D2A6

ClearSpellInfo:
    lda  #$22                       ; D2A7
    sta  rect_ppu_hi                ; D2A9
    lda  #$84                       ; D2AC
    sta  rect_ppu_lo                ; D2AE
    lda  #$18                       ; D2B1
    sta  rect_w                     ; D2B3
    lda  #$02                       ; D2B6
    sta  rect_h                     ; D2B8
    lda  #$05                       ; D2BB
    sta  zp_fill_tile               ; D2BD
    lda  #$03                       ; D2BF
@loop:
    pha                             ; D2C1
    jsr  FillTileRect               ; D2C2
    lda  rect_ppu_lo                ; D2C5
    clc                             ; D2C8
    adc  #$40                       ; D2C9
    sta  rect_ppu_lo                ; D2CB
    lda  rect_ppu_hi                ; D2CE
    adc  #$00                       ; D2D1
    sta  rect_ppu_hi                ; D2D3
    pla                             ; D2D6
    sec                             ; D2D7
    sbc  #$01                       ; D2D8
    bne  @loop                      ; D2DA
    rts                             ; D2DC

BuildSpellList:
    ldx  $6F1F                      ; D2DD
    lda  party_ids,x                ; D2E0
    tax                             ; D2E3
    lda  materia,x                  ; D2E4
    sta  sel_slot                   ; D2E7
    beq  @skip                      ; D2EA
    tax                             ; D2EC
    sec                             ; D2ED
    sbc  #$01                       ; D2EE
    sta  $8D                        ; D2F0
    asl  a                          ; D2F2
    asl  a                          ; D2F3
    asl  a                          ; D2F4
    clc                             ; D2F5
    adc  $8D                        ; D2F6
    sta  $8D                        ; D2F8
    lda  weapon_use_hi+99,x         ; D2FA
    and  #$7F                       ; D2FD
    sta  $0616                      ; D2FF
    lda  $8D                        ; D302
    ldx  #$00                       ; D304
@loop:
    clc                             ; D306
    adc  #$01                       ; D307
    sta  $0645,x                    ; D309
    inx                             ; D30C
    cpx  $0616                      ; D30D
    bcc  @loop                      ; D310
    rts                             ; D312

@skip:
    lda  #$00                       ; D313
    sta  $0645                      ; D315
    lda  #$01                       ; D318
    sta  $0616                      ; D31A
    rts                             ; D31D

LoadPartySpell:
    ldx  sel_id                     ; D31E
    lda  materia_exp_hi+6,x         ; D321
    sta  $6F25                      ; D324
    lda  spell_use_hi+62,x          ; D327
    sta  $6F26                      ; D32A
    lda  spell_level+62,x           ; D32D
    sta  $6F27                      ; D330
    lda  spell_use_lo+62,x          ; D333
    sta  $6F28                      ; D336
    lda  #$05                       ; D339
    sta  $0141                      ; D33B
    lda  zp_cur_bank                ; D33E
    sta  $0149                      ; D340
    lda  #$80                       ; D343
    sta  $03                        ; D345
    lda  #$10                       ; D347
    sta  $02                        ; D349
    ldy  #$00                       ; D34B
    jsr  FarRead_Text               ; D34D
    pha                             ; D350
    iny                             ; D351
    jsr  FarRead_Text               ; D352
    sta  $03                        ; D355
    pla                             ; D357
    sta  $02                        ; D358
    lda  #$00                       ; D35A
    sta  $6F2A                      ; D35C
    lda  sel_id                     ; D35F
    sec                             ; D362
    sbc  #$01                       ; D363
    sta  $6F29                      ; D365
    asl  a                          ; D368
    rol  $6F2A                      ; D369
    asl  a                          ; D36C
    rol  $6F2A                      ; D36D
    clc                             ; D370
    adc  $02                        ; D371
    sta  $02                        ; D373
    lda  $03                        ; D375
    adc  $6F2A                      ; D377
    sta  $03                        ; D37A
    lda  $02                        ; D37C
    clc                             ; D37E
    adc  $6F29                      ; D37F
    sta  $02                        ; D382
    lda  $03                        ; D384
    adc  #$00                       ; D386
    sta  $03                        ; D388
    ldy  #$00                       ; D38A
    jsr  FarRead_Text               ; D38C
    sta  $6F29                      ; D38F
    iny                             ; D392
    jsr  FarRead_Text               ; D393
    sta  $6F2A                      ; D396
    iny                             ; D399
    jsr  FarRead_Text               ; D39A
    sta  $6F2B                      ; D39D
    iny                             ; D3A0
    jsr  FarRead_Text               ; D3A1
    sta  $6F2C                      ; D3A4
    iny                             ; D3A7
    jsr  FarRead_Text               ; D3A8
    sta  $8D                        ; D3AB
    lda  #$00                       ; D3AD
    ldy  $6F25                      ; D3AF
    dey                             ; D3B2
    beq  @skip                      ; D3B3
    clc                             ; D3B5
@loop:
    adc  $8D                        ; D3B6
    dey                             ; D3B8
    bne  @loop                      ; D3B9
@skip:
    clc                             ; D3BB
    adc  $6F29                      ; D3BC
    sta  $6F29                      ; D3BF
    lda  $6F2A                      ; D3C2
    adc  #$00                       ; D3C5
    sta  $6F2A                      ; D3C7
    lda  #$80                       ; D3CA
    sta  $03                        ; D3CC
    lda  #$12                       ; D3CE
    sta  $02                        ; D3D0
    ldy  #$00                       ; D3D2
    jsr  FarRead_Text               ; D3D4
    pha                             ; D3D7
    iny                             ; D3D8
    jsr  FarRead_Text               ; D3D9
    sta  $03                        ; D3DC
    pla                             ; D3DE
    sta  $02                        ; D3DF
    lda  #$00                       ; D3E1
    sta  $6F2E                      ; D3E3
    lda  sel_id                     ; D3E6
    sec                             ; D3E9
    sbc  #$01                       ; D3EA
    sta  $6F2D                      ; D3EC
    asl  $6F2D                      ; D3EF
    rol  $6F2E                      ; D3F2
    asl  $6F2D                      ; D3F5
    rol  $6F2E                      ; D3F8
    asl  $6F2D                      ; D3FB
    rol  $6F2E                      ; D3FE
    lda  $02                        ; D401
    clc                             ; D403
    adc  $6F2D                      ; D404
    sta  $02                        ; D407
    lda  $03                        ; D409
    adc  $6F2E                      ; D40B
    sta  $03                        ; D40E
    asl  $6F2D                      ; D410
    rol  $6F2E                      ; D413
    asl  $6F2D                      ; D416
    rol  $6F2E                      ; D419
    lda  $02                        ; D41C
    clc                             ; D41E
    adc  $6F2D                      ; D41F
    sta  $02                        ; D422
    lda  $03                        ; D424
    adc  $6F2E                      ; D426
    sta  $03                        ; D429
    lda  $6F25                      ; D42B
    sec                             ; D42E
    sbc  #$01                       ; D42F
    asl  a                          ; D431
    tay                             ; D432
    jsr  FarRead_Text               ; D433
    sta  $6F2D                      ; D436
    iny                             ; D439
    jsr  FarRead_Text               ; D43A
    sta  $6F2E                      ; D43D
    rts                             ; D440

DrawSpellUses:
    lda  #$01                       ; D441
    sta  $0617                      ; D443
    lda  #$F6                       ; D446
    sta  zp_fill_tile               ; D448
    lda  #$02                       ; D44A
    sta  zp_num_width               ; D44C
    lda  #$23                       ; D44E
    sta  $0F                        ; D450
    lda  #$2E                       ; D452
    sta  $0E                        ; D454
    lda  $6F26                      ; D456
    sta  zp_num_lo                  ; D459
    lda  #$00                       ; D45B
    sta  zp_num_mid                 ; D45D
    sta  zp_num_hi                  ; D45F
    jsr  QueueNumber                    ; D461
    rts                             ; D464

SpellDescription:
    lda  #$0C                       ; D465
    sta  $0A                        ; D467
    lda  #$40                       ; D469
    sta  $09                        ; D46B
    lda  #$22                       ; D46D
    sta  $0F                        ; D46F
    sta  $79                        ; D471
    lda  #$C6                       ; D473
    sta  $0E                        ; D475
    sta  $78                        ; D477
    lda  #$D9                       ; D479
    sta  $77                        ; D47B
    lda  #$FF                       ; D47D
    sta  $88                        ; D47F
    jsr  MenuString                 ; D481
    jsr  WaitNMI                    ; D484
    lda  #$00                       ; D487
    sta  $88                        ; D489
    rts                             ; D48B

PartyOrderScreen:
    jsr  HideSprites                ; D48C
    jsr  WaitNMI                    ; D48F
    lda  #$09                       ; D492
    sta  $A9                        ; D494
    jsr  LoadFullScreen                    ; D496
    lda  #$03                       ; D499
    sta  $0618                      ; D49B
    lda  #$02                       ; D49E
    sta  $0619                      ; D4A0
    jsr  LoadFontTiles                    ; D4A3
    jsr  UploadHandCursorAt1000c                    ; D4A6
    lda  #$01                       ; D4A9
    jsr  DrawPartyList                    ; D4AB
    lda  #$00                       ; D4AE
    sta  $6F42                      ; D4B0
    jsr  PartyPickCursor                    ; D4B3
    jsr  ScreenOn                   ; D4B6
PartyOrderScreen_Loop:
    lda  #$00                       ; D4B9
    sta  $DB                        ; D4BB
    sta  $DC                        ; D4BD
PartyOrderScreen_Loop2:
    jsr  BlinkCursor                ; D4BF
    jsr  WaitNMI                    ; D4C2
    ldx  #$08                       ; D4C5
    lda  zp_joy_new                 ; D4C7
@loop:
    lsr  a                          ; D4C9
    bcs  @skip                      ; D4CA
    dex                             ; D4CC
    bne  @loop                      ; D4CD
    beq  PartyOrderScreen_Loop2                      ; D4CF
@skip:
    dex                             ; D4D1
    txa                             ; D4D2
    asl  a                          ; D4D3
    tax                             ; D4D4
    lda  PartyOrderScreenTable,x                    ; D4D5
    sta  $02                        ; D4D8
    inx                             ; D4DA
    lda  PartyOrderScreenTable,x                    ; D4DB
    sta  $03                        ; D4DE
    jmp  ($02)                      ; D4E0

PartyOrderScreenTable:
    .word PartyOrderScreenTable_00, PartyOrderScreenTable_01, PartyOrderScreenTable_02, PartyOrderScreenTable_02                                ; D4E3
    .word PartyOrderScreenTable_04, PartyOrderScreenTable_05, PartyOrderScreenTable_02, PartyOrderScreenTable_02                                ; D4EB
PartyOrderScreenTable_01:
    clc                             ; D4F3
    rts                             ; D4F4

PartyOrderScreenTable_02:
    jmp  PartyOrderScreen_Loop2                      ; D4F5

PartyOrderScreenTable_04:
    lda  party_count                ; D4F8
    cmp  #$02                       ; D4FB
    bcc  PartyOrderScreen_Loop2                      ; D4FD
    ldx  $6F42                      ; D4FF
    dex                             ; D502
    bpl  PartyOrderScreen_Loop3                      ; D503
    ldx  party_count                ; D505
    dex                             ; D508
PartyOrderScreen_Loop3:
    stx  $6F42                      ; D509
    jsr  PartyPickCursor                    ; D50C
    jmp  PartyOrderScreen_Loop                      ; D50F

PartyOrderScreenTable_05:
    lda  party_count                ; D512
    cmp  #$02                       ; D515
    bcc  PartyOrderScreen_Loop2                      ; D517
    ldx  $6F42                      ; D519
    inx                             ; D51C
    cpx  party_count                ; D51D
    bcc  PartyOrderScreen_Loop3                      ; D520
    ldx  #$00                       ; D522
    beq  PartyOrderScreen_Loop3                      ; D524
PartyOrderScreenTable_00:
    lda  party_count                ; D526
    cmp  #$02                       ; D529
    bcc  PartyOrderScreen_Loop2                      ; D52B
    lda  $6F42                      ; D52D
    sta  $6F43                      ; D530
    jsr  PartySwapCursor                    ; D533
PartyOrderScreen_Loop4:
    lda  #$00                       ; D536
    sta  $DB                        ; D538
    sta  $DC                        ; D53A
PartyOrderScreen_Loop5:
    jsr  BlinkSprites00                    ; D53C
    jsr  WaitNMI                    ; D53F
    ldx  #$08                       ; D542
    lda  zp_joy_new                 ; D544
@loop:
    lsr  a                          ; D546
    bcs  @skip                      ; D547
    dex                             ; D549
    bne  @loop                      ; D54A
    beq  PartyOrderScreen_Loop5                      ; D54C
@skip:
    dex                             ; D54E
    txa                             ; D54F
    asl  a                          ; D550
    tax                             ; D551
    lda  PartyOrderScreenTable2,x                    ; D552
    sta  $02                        ; D555
    inx                             ; D557
    lda  PartyOrderScreenTable2,x                    ; D558
    sta  $03                        ; D55B
    jmp  ($02)                      ; D55D

PartyOrderScreenTable2:
    .word PartyOrderScreenTable2_00, PartyOrderScreenTable2_01, PartyOrderScreenTable2_02, PartyOrderScreenTable2_02                                ; D560
    .word PartyOrderScreenTable2_04, PartyOrderScreenTable2_05, PartyOrderScreenTable2_02, PartyOrderScreenTable2_02                                ; D568
PartyOrderScreenTable2_01:
    jsr  HideSpriteGroup00                    ; D570
    jmp  PartyOrderScreen_Loop                      ; D573

PartyOrderScreenTable2_02:
    jmp  PartyOrderScreen_Loop5                      ; D576

PartyOrderScreenTable2_04:
    ldx  $6F43                      ; D579
    dex                             ; D57C
    bpl  PartyOrderScreen_Loop6                      ; D57D
    ldx  party_count                ; D57F
    dex                             ; D582
PartyOrderScreen_Loop6:
    stx  $6F43                      ; D583
    jsr  PartySwapCursor                    ; D586
    jmp  PartyOrderScreen_Loop4                      ; D589

PartyOrderScreenTable2_05:
    ldx  $6F43                      ; D58C
    inx                             ; D58F
    cpx  party_count                ; D590
    bcc  PartyOrderScreen_Loop6                      ; D593
    ldx  #$00                       ; D595
    beq  PartyOrderScreen_Loop6                      ; D597
PartyOrderScreenTable2_00:
    lda  $6F43                      ; D599
    cmp  $6F42                      ; D59C
    beq  PartyOrderScreen_Loop5                      ; D59F
    ldx  $6F43                      ; D5A1
    ldy  $6F42                      ; D5A4
    lda  party_ids,x                ; D5A7
    pha                             ; D5AA
    lda  party_ids,y                ; D5AB
    sta  party_ids,x                ; D5AE
    pla                             ; D5B1
    sta  party_ids,y                ; D5B2
    jsr  HideSpriteGroup00                    ; D5B5
    jsr  HideCursorSprites                    ; D5B8
    jsr  ClearPartyList                    ; D5BB
    lda  #$00                       ; D5BE
    jsr  DrawPartyList                    ; D5C0
    jsr  PartyPickCursor                    ; D5C3
    jmp  PartyOrderScreen_Loop                      ; D5C6

DrawPartyList:
    sta  $6F25                      ; D5C9
    lda  #$03                       ; D5CC
    sta  $0A                        ; D5CE
    lda  #$00                       ; D5D0
    sta  $09                        ; D5D2
    lda  #$21                       ; D5D4
    sta  $0F                        ; D5D6
    lda  #$08                       ; D5D8
    sta  $0E                        ; D5DA
    ldx  #$00                       ; D5DC
@loop:
    lda  $0F                        ; D5DE
    pha                             ; D5E0
    lda  $0E                        ; D5E1
    pha                             ; D5E3
    cpx  #$03                       ; D5E4
    bcs  @skip                      ; D5E6
    lda  #$14                       ; D5E8
    sta  $69                        ; D5EA
    bne  @skip2                     ; D5EC
@skip:
    lda  #$42                       ; D5EE
    sta  $69                        ; D5F0
@skip2:
    lda  #$00                       ; D5F2
    sta  $6A                        ; D5F4
    txa                             ; D5F6
    pha                             ; D5F7
    lda  $6F25                      ; D5F8
    beq  @skip3                     ; D5FB
    jsr  WaitNMI                    ; D5FD
    jsr  MenuStringB                ; D600
    jmp  @skip4                     ; D603

@skip3:
    jsr  MenuString                 ; D606
    jsr  WaitNMI                    ; D609
@skip4:
    pla                             ; D60C
    tax                             ; D60D
    lda  party_ids,x                ; D60E
    clc                             ; D611
    adc  #$02                       ; D612
    sta  $69                        ; D614
    lda  #$00                       ; D616
    sta  $6A                        ; D618
    txa                             ; D61A
    pha                             ; D61B
    lda  $6F25                      ; D61C
    beq  @skip5                     ; D61F
    jsr  WaitNMI                    ; D621
    jsr  MenuStringB                ; D624
    jmp  @skip6                     ; D627

@skip5:
    jsr  MenuString                 ; D62A
    jsr  WaitNMI                    ; D62D
@skip6:
    pla                             ; D630
    tax                             ; D631
    pla                             ; D632
    clc                             ; D633
    adc  #$40                       ; D634
    sta  $0E                        ; D636
    pla                             ; D638
    adc  #$00                       ; D639
    sta  $0F                        ; D63B
    inx                             ; D63D
    cpx  party_count                ; D63E
    bcc  @loop                      ; D641
    jsr  WaitNMI                    ; D643
    rts                             ; D646

PartyPickCursor:
    lda  $6F42                      ; D647
    asl  a                          ; D64A
    tax                             ; D64B
    lda  PartyPickCursorPos,x                    ; D64C
    sta  zp_sprite_x                ; D64F
    inx                             ; D651
    lda  PartyPickCursorPos,x                    ; D652
    sta  zp_battle_cursor_y         ; D655
    ldx  #$F0                       ; D657
    lda  #$00                       ; D659
    jsr  DrawSprite2x2              ; D65B
    rts                             ; D65E

; by order-screen entry $6F42 0-6: (x, y) of the hand cursor: x 30, y 3F-9F
PartyPickCursorPos:
    .byte $30,$3F                                               ; D65F entry 0
    .byte $30,$4F                                               ; D661 entry 1
    .byte $30,$5F                                               ; D663 entry 2
    .byte $30,$6F                                               ; D665 entry 3
    .byte $30,$7F                                               ; D667 entry 4
    .byte $30,$8F                                               ; D669 entry 5
    .byte $30,$9F                                               ; D66B entry 6
PartySwapCursor:
    lda  $6F43                      ; D66D
    asl  a                          ; D670
    tax                             ; D671
    lda  PartySwapCursorPos,x                    ; D672
    sta  zp_sprite_x                ; D675
    inx                             ; D677
    lda  PartySwapCursorPos,x                    ; D678
    sta  zp_battle_cursor_y         ; D67B
    ldx  #$00                       ; D67D
    lda  #$00                       ; D67F
    jsr  DrawSprite2x2              ; D681
    rts                             ; D684

; by order-screen entry $6F43 0-6: (x, y) of the second (swap) cursor: x 2D, y 42-A2
PartySwapCursorPos:
    .byte $2D,$42                                               ; D685 entry 0
    .byte $2D,$52                                               ; D687 entry 1
    .byte $2D,$62                                               ; D689 entry 2
    .byte $2D,$72                                               ; D68B entry 3
    .byte $2D,$82                                               ; D68D entry 4
    .byte $2D,$92                                               ; D68F entry 5
    .byte $2D,$A2                                               ; D691 entry 6
BlinkSprites00:
    ldx  #$00                       ; D693
    jsr  BlinkSprites               ; D695
    rts                             ; D698

HideSpriteGroup00:
    ldx  #$00                       ; D699
    jsr  HideSpriteGroup            ; D69B
    rts                             ; D69E

ClearPartyList:
    lda  #$21                       ; D69F
    sta  rect_ppu_hi                ; D6A1
    lda  #$08                       ; D6A4
    sta  rect_ppu_lo                ; D6A6
    lda  #$0A                       ; D6A9
    sta  rect_w                     ; D6AB
    lda  #$05                       ; D6AE
    sta  rect_h                     ; D6B0
    lda  #$05                       ; D6B3
    sta  zp_fill_tile               ; D6B5
    lda  #$00                       ; D6B7
@loop:
    pha                             ; D6B9
    jsr  FillTileRect               ; D6BA
    lda  rect_ppu_lo                ; D6BD
    clc                             ; D6C0
    adc  #$A0                       ; D6C1
    sta  rect_ppu_lo                ; D6C3
    lda  rect_ppu_hi                ; D6C6
    adc  #$00                       ; D6C9
    sta  rect_ppu_hi                ; D6CB
    pla                             ; D6CE
    clc                             ; D6CF
    adc  #$01                       ; D6D0
    cmp  #$03                       ; D6D2
    bcc  @loop                      ; D6D4
    rts                             ; D6D6

; writes all three copies
MenuSave:
    jsr  HideSprites                ; D6D7
    jsr  WaitNMI                    ; D6DA
    lda  #$0A                       ; D6DD
    sta  $A9                        ; D6DF
    jsr  LoadFullScreen                    ; D6E1
    jsr  ScreenOn                   ; D6E4
    jsr  WaitNMI                    ; D6E7
    lda  #$00                       ; D6EA
    sta  $6F17                      ; D6EC
@loop:
    jsr  SaveGame                    ; D6EF
    inc  $6F17                      ; D6F2
    lda  $6F17                      ; D6F5
    cmp  #$03                       ; D6F8
    bne  @loop                      ; D6FA
    ldx  #$64                       ; D6FC
    jsr  WaitXFrames                ; D6FE
    jsr  ScreenOff                  ; D701
    rts                             ; D704

; by save slot $6F17 0-2: (hi, lo) of the slot's 16-byte info block in battery RAM: 7F00, 7F10, 7F20 (copy of 00:SaveInfoAddrs)
SaveInfoAddrs:
    .byte $7F,$00                                               ; D705 slot 0
    .byte $7F,$10                                               ; D707 slot 1
    .byte $7F,$20                                               ; D709 slot 2
; by save slot $6F17 0-2: (hi, lo) of the slot's 3 pages for 6000-62FF, then of its pages for 6300-64FF and 0300 (copy of 00:SaveSlotAddrs)
SaveSlotAddrs:
    .byte $65,$00,$70,$00                                       ; D70B slot 0
    .byte $73,$00,$76,$00                                       ; D70F slot 1
    .byte $79,$00,$7C,$00                                       ; D713 slot 2
; by save slot $6F17 0-2: (hi, lo) of the checksum byte + AA 55 A5 5A signature: 7F30, 7F40, 7F50 (copy of 00:SaveCheckAddrs)
SaveCheckAddrs:
    .byte $7F,$30                                               ; D717 slot 0
    .byte $7F,$40                                               ; D719 slot 1
    .byte $7F,$50                                               ; D71B slot 2
SaveGame:
    jsr  SaveCopyBlocks                    ; D71D
    jsr  SaveWriteInfo                    ; D720
    rts                             ; D723

SaveCopyBlocks:
    lda  $6F17                      ; D724
    asl  a                          ; D727
    asl  a                          ; D728
    tay                             ; D729
    lda  SaveSlotAddrs,y                    ; D72A
    sta  $03                        ; D72D
    iny                             ; D72F
    lda  SaveSlotAddrs,y                    ; D730
    sta  $02                        ; D733
    iny                             ; D735
    lda  SaveSlotAddrs,y                    ; D736
    sta  $05                        ; D739
    iny                             ; D73B
    lda  SaveSlotAddrs,y                    ; D73C
    sta  $04                        ; D73F
    lda  #$60                       ; D741
    sta  $D7                        ; D743
    lda  #$00                       ; D745
    sta  $D6                        ; D747
    ldx  #$03                       ; D749
    ldy  #$00                       ; D74B
@loop:
    lda  ($D6),y                    ; D74D
    sta  ($02),y                    ; D74F
    iny                             ; D751
    bne  @loop                      ; D752
    inc  $D7                        ; D754
    inc  $03                        ; D756
    dex                             ; D758
    bne  @loop                      ; D759
    ldx  #$02                       ; D75B
    ldy  #$00                       ; D75D
@loop2:
    lda  ($D6),y                    ; D75F
    sta  ($04),y                    ; D761
    iny                             ; D763
    bne  @loop2                     ; D764
    inc  $D7                        ; D766
    inc  $05                        ; D768
    dex                             ; D76A
    bne  @loop2                     ; D76B
    ldy  #$00                       ; D76D
@loop3:
    lda  $0300,y                    ; D76F
    sta  ($04),y                    ; D772
    iny                             ; D774
    bne  @loop3                     ; D775
    rts                             ; D777

SaveWriteInfo:
    lda  $6F17                      ; D778
    asl  a                          ; D77B
    tay                             ; D77C
    lda  SaveInfoAddrs,y                    ; D77D
    sta  $03                        ; D780
    iny                             ; D782
    lda  SaveInfoAddrs,y                    ; D783
    sta  $02                        ; D786
    ldy  #$00                       ; D788
    lda  $07FB                      ; D78A
    sta  ($02),y                    ; D78D
    iny                             ; D78F
    lda  $07FC                      ; D790
    sta  ($02),y                    ; D793
    iny                             ; D795
    lda  $07FD                      ; D796
    sta  ($02),y                    ; D799
    iny                             ; D79B
    lda  $07FE                      ; D79C
    sta  ($02),y                    ; D79F
    iny                             ; D7A1
    lda  $07FF                      ; D7A2
    sta  ($02),y                    ; D7A5
    iny                             ; D7A7
    lda  zp_map_id                  ; D7A8
    sta  ($02),y                    ; D7AA
    iny                             ; D7AC
    lda  zp_map_screen              ; D7AD
    sta  ($02),y                    ; D7AF
    iny                             ; D7B1
    lda  $1D                        ; D7B2
    sta  ($02),y                    ; D7B4
    iny                             ; D7B6
    lda  $1E                        ; D7B7
    sta  ($02),y                    ; D7B9
    iny                             ; D7BB
    lda  $1C                        ; D7BC
    sta  ($02),y                    ; D7BE
    iny                             ; D7C0
    lda  $86                        ; D7C1
    sta  ($02),y                    ; D7C3
    iny                             ; D7C5
    lda  $87                        ; D7C6
    sta  ($02),y                    ; D7C8
    iny                             ; D7CA
    lda  $8A                        ; D7CB
    sta  ($02),y                    ; D7CD
    jsr  SaveChecksumMenu           ; D7CF
    pha                             ; D7D2
    lda  $6F17                      ; D7D3
    asl  a                          ; D7D6
    tay                             ; D7D7
    lda  SaveCheckAddrs,y                    ; D7D8
    sta  $03                        ; D7DB
    iny                             ; D7DD
    lda  SaveCheckAddrs,y                    ; D7DE
    sta  $02                        ; D7E1
    ldy  #$00                       ; D7E3
    pla                             ; D7E5
    sta  ($02),y                    ; D7E6
    iny                             ; D7E8
    lda  #$AA                       ; D7E9
    sta  ($02),y                    ; D7EB
    iny                             ; D7ED
    lda  #$55                       ; D7EE
    sta  ($02),y                    ; D7F0
    iny                             ; D7F2
    lda  #$A5                       ; D7F3
    sta  ($02),y                    ; D7F5
    iny                             ; D7F7
    lda  #$5A                       ; D7F8
    sta  ($02),y                    ; D7FA
    rts                             ; D7FC

; same as 00:D3EC
SaveChecksumMenu:
    lda  $6F17                      ; D7FD
    asl  a                          ; D800
    asl  a                          ; D801
    tay                             ; D802
    lda  SaveSlotAddrs,y                    ; D803
    sta  $03                        ; D806
    iny                             ; D808
    lda  SaveSlotAddrs,y                    ; D809
    sta  $02                        ; D80C
    iny                             ; D80E
    lda  SaveSlotAddrs,y                    ; D80F
    sta  $05                        ; D812
    iny                             ; D814
    lda  SaveSlotAddrs,y                    ; D815
    sta  $04                        ; D818
    lda  #$00                       ; D81A
    sta  $06                        ; D81C
    clc                             ; D81E
    ldx  #$03                       ; D81F
    ldy  #$00                       ; D821
@loop:
    lda  ($02),y                    ; D823
    adc  $06                        ; D825
    sta  $06                        ; D827
    iny                             ; D829
    bne  @loop                      ; D82A
    inc  $03                        ; D82C
    dex                             ; D82E
    bne  @loop                      ; D82F
    ldx  #$03                       ; D831
    ldy  #$00                       ; D833
@loop2:
    lda  ($04),y                    ; D835
    adc  $06                        ; D837
    sta  $06                        ; D839
    iny                             ; D83B
    bne  @loop2                     ; D83C
    inc  $05                        ; D83E
    dex                             ; D840
    bne  @loop2                     ; D841
    php                             ; D843
    lda  $6F17                      ; D844
    asl  a                          ; D847
    tay                             ; D848
    lda  SaveInfoAddrs,y                    ; D849
    sta  $03                        ; D84C
    iny                             ; D84E
    lda  SaveInfoAddrs,y                    ; D84F
    sta  $02                        ; D852
    plp                             ; D854
    ldy  #$00                       ; D855
@loop3:
    lda  ($02),y                    ; D857
    adc  $06                        ; D859
    sta  $06                        ; D85B
    iny                             ; D85D
    cpy  #$10                       ; D85E
    bne  @loop3                     ; D860
    rts                             ; D862

DrawMenuParty:
    lda  #$00                       ; D863
@loop:
    pha                             ; D865
    pla                             ; D866
    pha                             ; D867
    jsr  DrawMenuMemberName                    ; D868
    pla                             ; D86B
    pha                             ; D86C
    jsr  DrawMenuMemberHp                    ; D86D
    pla                             ; D870
    pha                             ; D871
    jsr  DrawMenuMemberLv                    ; D872
    pla                             ; D875
    clc                             ; D876
    adc  #$01                       ; D877
    cmp  party_count                ; D879
    bcs  @done                      ; D87C
    cmp  #$03                       ; D87E
    bcc  @loop                      ; D880
@done:
    rts                             ; D882

DrawMenuMemberName:
    pha                             ; D883
    asl  a                          ; D884
    asl  a                          ; D885
    tax                             ; D886
    lda  MenuMemberNameAddrs,x                    ; D887
    sta  $0A                        ; D88A
    inx                             ; D88C
    lda  MenuMemberNameAddrs,x                    ; D88D
    sta  $09                        ; D890
    inx                             ; D892
    lda  MenuMemberNameAddrs,x                    ; D893
    sta  $0F                        ; D896
    inx                             ; D898
    lda  MenuMemberNameAddrs,x                    ; D899
    sta  $0E                        ; D89C
    lda  #$0A                       ; D89E
    sta  $6A                        ; D8A0
    pla                             ; D8A2
    tax                             ; D8A3
    lda  party_ids,x                ; D8A4
    clc                             ; D8A7
    adc  #$01                       ; D8A8
    sta  $69                        ; D8AA
    jsr  WaitNMI                    ; D8AC
    jsr  MenuStringB                ; D8AF
    jsr  WaitNMI                    ; D8B2
    rts                             ; D8B5

; by party member 0-2, 4 bytes: CHR address hi, lo for the name glyphs ($0A/$09: 0500, 0600, 0700), nametable address hi, lo (2085, 2145, 2205)
MenuMemberNameAddrs:
    .byte $05,$00,$20,$85                                       ; D8B6 member 0
    .byte $06,$00,$21,$45                                       ; D8BA member 1
    .byte $07,$00,$22,$05                                       ; D8BE member 2
DrawMenuMemberHp:
    pha                             ; D8C2
    asl  a                          ; D8C3
    tax                             ; D8C4
    lda  MenuMemberHpAddrs,x                    ; D8C5
    sta  $0F                        ; D8C8
    inx                             ; D8CA
    lda  MenuMemberHpAddrs,x                    ; D8CB
    sta  $0E                        ; D8CE
    jsr  PutHpLabel                    ; D8D0
    lda  $0E                        ; D8D3
    clc                             ; D8D5
    adc  #$03                       ; D8D6
    sta  $0E                        ; D8D8
    lda  $0F                        ; D8DA
    adc  #$00                       ; D8DC
    sta  $0F                        ; D8DE
    pla                             ; D8E0
    tax                             ; D8E1
    lda  party_ids,x                ; D8E2
    tax                             ; D8E5
    lda  char_level,x               ; D8E6
    sta  zp_num_lo                  ; D8E9
    lda  #$00                       ; D8EB
    sta  zp_num_mid                 ; D8ED
    sta  zp_num_hi                  ; D8EF
    lda  #$01                       ; D8F1
    sta  $0617                      ; D8F3
    lda  #$F6                       ; D8F6
    sta  zp_fill_tile               ; D8F8
    lda  #$03                       ; D8FA
    sta  zp_num_width               ; D8FC
    jsr  QueueNumber                    ; D8FE
    rts                             ; D901

; by party member 0-2: nametable address (hi, lo) of the HP line: 20C5, 2185, 2245
MenuMemberHpAddrs:
    .byte $20,$C5                                               ; D902 member 0
    .byte $21,$85                                               ; D904 member 1
    .byte $22,$45                                               ; D906 member 2
PutHpLabel:
    lda  $0F                        ; D908
    sta  PPUADDR                    ; D90A
    lda  $0E                        ; D90D
    sta  PPUADDR                    ; D90F
    lda  #$13                       ; D912
    sta  PPUDATA                    ; D914
    lda  #$14                       ; D917
    sta  PPUDATA                    ; D919
    rts                             ; D91C

DrawMenuMemberLv:
    pha                             ; D91D
    asl  a                          ; D91E
    tax                             ; D91F
    lda  MenuMemberLvAddrs,x                    ; D920
    sta  $0F                        ; D923
    inx                             ; D925
    lda  MenuMemberLvAddrs,x                    ; D926
    sta  $0E                        ; D929
    jsr  PutLvLabel                    ; D92B
    lda  $0E                        ; D92E
    clc                             ; D930
    adc  #$03                       ; D931
    sta  $0E                        ; D933
    lda  $0F                        ; D935
    adc  #$00                       ; D937
    sta  $0F                        ; D939
    pla                             ; D93B
    pha                             ; D93C
    tax                             ; D93D
    lda  party_ids,x                ; D93E
    tax                             ; D941
    lda  char_hp_lo,x               ; D942
    sta  zp_num_lo                  ; D945
    lda  char_hp_hi,x               ; D947
    sta  zp_num_mid                 ; D94A
    lda  #$00                       ; D94C
    sta  zp_num_hi                  ; D94E
    lda  #$01                       ; D950
    sta  $0617                      ; D952
    lda  #$F6                       ; D955
    sta  zp_fill_tile               ; D957
    lda  #$04                       ; D959
    sta  zp_num_width               ; D95B
    jsr  QueueNumber                    ; D95D
    lda  $0E                        ; D960
    clc                             ; D962
    adc  #$04                       ; D963
    sta  $0E                        ; D965
    lda  $0F                        ; D967
    adc  #$00                       ; D969
    sta  $0F                        ; D96B
    pla                             ; D96D
    tax                             ; D96E
    lda  party_ids,x                ; D96F
    tax                             ; D972
    lda  char_maxhp_lo,x            ; D973
    sta  zp_num_lo                  ; D976
    lda  char_maxhp_hi,x            ; D978
    sta  zp_num_mid                 ; D97B
    lda  #$00                       ; D97D
    sta  zp_num_hi                  ; D97F
    lda  #$1B                       ; D981
    sta  $0611                      ; D983
    jsr  QueueNumberTile                    ; D986
    rts                             ; D989

; by party member 0-2: nametable address (hi, lo) of the level: 20E5, 21A5, 2265
MenuMemberLvAddrs:
    .byte $20,$E5                                               ; D98A member 0
    .byte $21,$A5                                               ; D98C member 1
    .byte $22,$65                                               ; D98E member 2
PutLvLabel:
    lda  $0F                        ; D990
    sta  PPUADDR                    ; D992
    lda  $0E                        ; D995
    sta  PPUADDR                    ; D997
    lda  #$19                       ; D99A
    sta  PPUDATA                    ; D99C
    lda  #$1A                       ; D99F
    sta  PPUDATA                    ; D9A1
    rts                             ; D9A4

MenuDrawGil:
    lda  #$05                       ; D9A5
    sta  zp_fill_tile               ; D9A7
    lda  #$07                       ; D9A9
    sta  zp_num_width               ; D9AB
    lda  #$00                       ; D9AD
    sta  $0617                      ; D9AF
    lda  #$23                       ; D9B2
    sta  $0F                        ; D9B4
    lda  #$48                       ; D9B6
    sta  $0E                        ; D9B8
    lda  gil                        ; D9BA
    sta  zp_num_lo                  ; D9BD
    lda  gil+1                      ; D9BF
    sta  zp_num_mid                 ; D9C2
    lda  gil+2                      ; D9C4
    sta  zp_num_hi                  ; D9C7
    jsr  QueueNumber                    ; D9C9
    rts                             ; D9CC

MenuDrawGil_Tail:
    jmp  StopSoundJmp_Tail                      ; D9CD

MenuDrawGil_Tail2:
    jsr  HideSprites                ; D9D0
    jsr  WaitNMI                    ; D9D3
    lda  #$0B                       ; D9D6
    sta  $A9                        ; D9D8
    jsr  LoadFullScreen                    ; D9DA
    lda  #$03                       ; D9DD
    sta  $0618                      ; D9DF
    lda  #$02                       ; D9E2
    sta  $0619                      ; D9E4
    jsr  LoadFontTiles                    ; D9E7
    jsr  UploadHandCursorAt1000c                    ; D9EA
    lda  party_count                ; D9ED
    cmp  #$04                       ; D9F0
    bcc  @skip                      ; D9F2
    lda  #$03                       ; D9F4
@skip:
    sta  $0616                      ; D9F6
    jsr  DrawWeaponLvList                    ; D9F9
    lda  #$00                       ; D9FC
    sta  $6F42                      ; D9FE
    jsr  WeaponLvCursor                    ; DA01
    jsr  ScreenOn                   ; DA04
    jsr  ClearDBDC3                    ; DA07
    jsr  ScreenOff                  ; DA0A
    jmp  StopSoundJmp_Tail                      ; DA0D

ClearDBDC3:
    lda  #$00                       ; DA10
    sta  $DB                        ; DA12
    sta  $DC                        ; DA14
ClearDBDC3_Loop:
    jsr  BlinkCursor                ; DA16
    jsr  WaitNMI                    ; DA19
    ldx  #$08                       ; DA1C
    lda  zp_joy_new                 ; DA1E
@loop:
    lsr  a                          ; DA20
    bcs  @skip                      ; DA21
    dex                             ; DA23
    bne  @loop                      ; DA24
    beq  ClearDBDC3_Loop                      ; DA26
@skip:
    dex                             ; DA28
    txa                             ; DA29
    asl  a                          ; DA2A
    tax                             ; DA2B
    lda  ClearDBDC3Table,x                    ; DA2C
    sta  $02                        ; DA2F
    inx                             ; DA31
    lda  ClearDBDC3Table,x                    ; DA32
    sta  $03                        ; DA35
    jmp  ($02)                      ; DA37

ClearDBDC3Table:
    .word ClearDBDC3Table_00, ClearDBDC3Table_01, ClearDBDC3Table_02, ClearDBDC3Table_02                                ; DA3A
    .word ClearDBDC3Table_04, ClearDBDC3Table_05, ClearDBDC3Table_02, ClearDBDC3Table_02                                ; DA42
ClearDBDC3Table_01:
    clc                             ; DA4A
    rts                             ; DA4B

ClearDBDC3Table_02:
    jmp  ClearDBDC3_Loop                      ; DA4C

ClearDBDC3Table_04:
    ldx  $6F42                      ; DA4F
    dex                             ; DA52
    bpl  ClearDBDC3_Loop2                      ; DA53
    ldx  $0616                      ; DA55
    dex                             ; DA58
ClearDBDC3_Loop2:
    stx  $6F42                      ; DA59
    jsr  WeaponLvCursor                    ; DA5C
    jmp  ClearDBDC3                    ; DA5F

ClearDBDC3Table_05:
    ldx  $6F42                      ; DA62
    inx                             ; DA65
    cpx  $0616                      ; DA66
    bcc  ClearDBDC3_Loop2                      ; DA69
    ldx  #$00                       ; DA6B
    beq  ClearDBDC3_Loop2                      ; DA6D
ClearDBDC3Table_00:
    ldx  $6F42                      ; DA6F
    lda  party_ids,x                ; DA72
    tax                             ; DA75
    lda  weapon,x                   ; DA76
    beq  ClearDBDC3_Loop                      ; DA79
    sta  sel_id                     ; DA7B
    jsr  LoadWeapon                 ; DA7E
    lda  $6F29                      ; DA81
    cmp  #$14                       ; DA84
    bcs  ClearDBDC3_Skip                      ; DA86
    lda  $6F2A                      ; DA88
    sec                             ; DA8B
    sbc  $6F2C                      ; DA8C
    lda  $6F2B                      ; DA8F
    sbc  $6F2D                      ; DA92
    bcc  ClearDBDC3_Skip2                      ; DA95
    lda  #$20                       ; DA97
    jsr  Far_PlaySfx                ; DA99
    ldx  #$14                       ; DA9C
    jsr  WaitXFrames                ; DA9E
    lda  #$20                       ; DAA1
    jsr  Far_PlaySfx                ; DAA3
    ldx  #$14                       ; DAA6
    jsr  WaitXFrames                ; DAA8
    lda  #$20                       ; DAAB
    jsr  Far_PlaySfx                ; DAAD
    ldx  #$05                       ; DAB0
    jsr  WaitXFrames                ; DAB2
    jsr  WeaponLvClearMax                    ; DAB5
    jsr  WeaponBarDrain                    ; DAB8
    ldx  sel_id                     ; DABB
    lda  key_items+1,x              ; DABE
    clc                             ; DAC1
    adc  #$01                       ; DAC2
    sta  key_items+1,x              ; DAC4
    lda  #$00                       ; DAC7
    sta  weapons+99,x               ; DAC9
    sta  weapon_use_lo+99,x         ; DACC
ClearDBDC3_DACF:
    inc  $6F29                      ; DACF
    jsr  DrawWeaponLevel                    ; DAD2
    lda  $6F25                      ; DAD5
    clc                             ; DAD8
    adc  $6F27                      ; DAD9
    sta  $6F25                      ; DADC
    jsr  DrawWeaponPower                    ; DADF
    lda  #$00                       ; DAE2
    sta  $6A                        ; DAE4
    lda  #$46                       ; DAE6
    sta  $69                        ; DAE8
    jsr  ItemDescription                    ; DAEA
    jsr  WaitButtonPress            ; DAED
    jsr  ClearItemInfo                    ; DAF0
    jmp  ClearDBDC3_Loop                      ; DAF3

ClearDBDC3_Skip:
    lda  #$00                       ; DAF6
    sta  $6A                        ; DAF8
    lda  #$44                       ; DAFA
    sta  $69                        ; DAFC
    jsr  ItemDescription                    ; DAFE
    jsr  WaitButtonPress            ; DB01
    jsr  ClearItemInfo                    ; DB04
    jmp  ClearDBDC3_Loop                      ; DB07

ClearDBDC3_Skip2:
    lda  #$00                       ; DB0A
    sta  $6A                        ; DB0C
    lda  #$45                       ; DB0E
    sta  $69                        ; DB10
    jsr  ItemDescription                    ; DB12
    jsr  WaitButtonPress            ; DB15
    jsr  ClearItemInfo                    ; DB18
    jmp  ClearDBDC3_Loop                      ; DB1B

WeaponLvCursor:
    lda  $6F42                      ; DB1E
    asl  a                          ; DB21
    tax                             ; DB22
    lda  WeaponLvCursorPos,x                    ; DB23
    sta  zp_sprite_x                ; DB26
    inx                             ; DB28
    lda  WeaponLvCursorPos,x                    ; DB29
    sta  zp_battle_cursor_y         ; DB2C
    ldx  #$F0                       ; DB2E
    lda  #$00                       ; DB30
    jsr  DrawSprite2x2              ; DB32
    rts                             ; DB35

; by member $6F42 0-2 on the weapon-level screen: (x, y) of the hand cursor: x 10, y 28, 58, 88
WeaponLvCursorPos:
    .byte $10,$28                                               ; DB36 member 0
    .byte $10,$58                                               ; DB38 member 1
    .byte $10,$88                                               ; DB3A member 2
DrawWeaponLvList:
    lda  #$03                       ; DB3C
    sta  $0A                        ; DB3E
    lda  #$00                       ; DB40
    sta  $09                        ; DB42
    lda  #$00                       ; DB44
@loop:
    pha                             ; DB46
    pha                             ; DB47
    jsr  DrawWeaponLvName                    ; DB48
    pla                             ; DB4B
    jsr  DrawWeaponLvRow                    ; DB4C
    pla                             ; DB4F
    clc                             ; DB50
    adc  #$01                       ; DB51
    cmp  $0616                      ; DB53
    bcc  @loop                      ; DB56
    jsr  WaitNMI                    ; DB58
    rts                             ; DB5B

DrawWeaponLvName:
    pha                             ; DB5C
    asl  a                          ; DB5D
    tax                             ; DB5E
    lda  WeaponLvNameAddrs,x                    ; DB5F
    sta  $0F                        ; DB62
    inx                             ; DB64
    lda  WeaponLvNameAddrs,x                    ; DB65
    sta  $0E                        ; DB68
    lda  #$0A                       ; DB6A
    sta  $6A                        ; DB6C
    pla                             ; DB6E
    tax                             ; DB6F
    lda  party_ids,x                ; DB70
    clc                             ; DB73
    adc  #$01                       ; DB74
    sta  $69                        ; DB76
    jsr  WaitNMI                    ; DB78
    jsr  MenuStringB                ; DB7B
    rts                             ; DB7E

; by member 0-2 on the weapon-level screen: nametable address (hi, lo) of the name: 2064, 2124, 21E4
WeaponLvNameAddrs:
    .byte $20,$64                                               ; DB7F member 0
    .byte $21,$24                                               ; DB81 member 1
    .byte $21,$E4                                               ; DB83 member 2
DrawWeaponLvRow:
    pha                             ; DB85
    asl  a                          ; DB86
    tax                             ; DB87
    lda  WeaponLvNameAddrs,x                    ; DB88
    sta  $0F                        ; DB8B
    inx                             ; DB8D
    lda  WeaponLvNameAddrs,x                    ; DB8E
    clc                             ; DB91
    adc  #$40                       ; DB92
    sta  $0E                        ; DB94
    lda  $0F                        ; DB96
    adc  #$00                       ; DB98
    sta  $0F                        ; DB9A
    pla                             ; DB9C
    pha                             ; DB9D
    tax                             ; DB9E
    lda  party_ids,x                ; DB9F
    tax                             ; DBA2
    lda  weapon,x                   ; DBA3
    bne  @skip                      ; DBA6
    lda  #$00                       ; DBA8
    sta  $6A                        ; DBAA
    lda  #$43                       ; DBAC
    sta  $69                        ; DBAE
    jsr  WaitNMI                    ; DBB0
    jsr  MenuStringB                ; DBB3
    pla                             ; DBB6
    rts                             ; DBB7

@skip:
    sta  sel_id                     ; DBB8
    lda  #$05                       ; DBBB
    sta  $6A                        ; DBBD
    lda  sel_id                     ; DBBF
    sta  $69                        ; DBC2
    jsr  WaitNMI                    ; DBC4
    jsr  MenuStringB                ; DBC7
    jsr  WaitNMI                    ; DBCA
    jsr  LoadWeapon                 ; DBCD
    lda  #$01                       ; DBD0
    sta  $0617                      ; DBD2
    lda  #$F6                       ; DBD5
    sta  zp_fill_tile               ; DBD7
    lda  #$13                       ; DBD9
    sta  $0611                      ; DBDB
    lda  #$14                       ; DBDE
    sta  $0612                      ; DBE0
    lda  #$02                       ; DBE3
    sta  zp_num_width               ; DBE5
    pla                             ; DBE7
    pha                             ; DBE8
    asl  a                          ; DBE9
    tax                             ; DBEA
    lda  WeaponLvNameAddrs,x                    ; DBEB
    sta  $0F                        ; DBEE
    inx                             ; DBF0
    lda  WeaponLvNameAddrs,x                    ; DBF1
    clc                             ; DBF4
    adc  #$68                       ; DBF5
    sta  $0E                        ; DBF7
    lda  $0F                        ; DBF9
    adc  #$00                       ; DBFB
    sta  $0F                        ; DBFD
    lda  $6F29                      ; DBFF
    sta  zp_num_lo                  ; DC02
    lda  #$00                       ; DC04
    sta  zp_num_mid                 ; DC06
    sta  zp_num_hi                  ; DC08
    jsr  DrawNumberTiles2                    ; DC0A
    lda  $6F2A                      ; DC0D
    sta  $6C                        ; DC10
    lda  $6F2B                      ; DC12
    sta  $6D                        ; DC15
    lda  #$00                       ; DC17
    sta  $6E                        ; DC19
    lda  $6F2C                      ; DC1B
    sta  $6F                        ; DC1E
    lda  $6F2D                      ; DC20
    sta  $70                        ; DC23
    lda  #$00                       ; DC25
    sta  $71                        ; DC27
    pla                             ; DC29
    pha                             ; DC2A
    asl  a                          ; DC2B
    tax                             ; DC2C
    lda  WeaponLvNameAddrs,x                    ; DC2D
    sta  $6A                        ; DC30
    inx                             ; DC32
    lda  WeaponLvNameAddrs,x                    ; DC33
    clc                             ; DC36
    adc  #$6C                       ; DC37
    sta  $6B                        ; DC39
    lda  $6A                        ; DC3B
    adc  #$00                       ; DC3D
    sta  $6A                        ; DC3F
    lda  #$05                       ; DC41
    jsr  DrawGauge                    ; DC43
    lda  #$03                       ; DC46
    sta  zp_num_width               ; DC48
    pla                             ; DC4A
    pha                             ; DC4B
    asl  a                          ; DC4C
    tax                             ; DC4D
    lda  WeaponLvNameAddrs,x                    ; DC4E
    sta  $0F                        ; DC51
    inx                             ; DC53
    lda  WeaponLvNameAddrs,x                    ; DC54
    clc                             ; DC57
    adc  #$76                       ; DC58
    sta  $0E                        ; DC5A
    lda  $0F                        ; DC5C
    adc  #$00                       ; DC5E
    sta  $0F                        ; DC60
    lda  $6F25                      ; DC62
    sta  zp_num_lo                  ; DC65
    lda  #$00                       ; DC67
    sta  zp_num_mid                 ; DC69
    sta  zp_num_hi                  ; DC6B
    jsr  DrawNumber                    ; DC6D
    lda  $6F2A                      ; DC70
    sec                             ; DC73
    sbc  $6F2C                      ; DC74
    lda  $6F2B                      ; DC77
    sbc  $6F2D                      ; DC7A
    bcc  @skip2                     ; DC7D
    pla                             ; DC7F
    pha                             ; DC80
    asl  a                          ; DC81
    tax                             ; DC82
    lda  WeaponLvNameAddrs,x                    ; DC83
    sta  $0F                        ; DC86
    inx                             ; DC88
    lda  WeaponLvNameAddrs,x                    ; DC89
    clc                             ; DC8C
    adc  #$4F                       ; DC8D
    sta  $0E                        ; DC8F
    lda  $0F                        ; DC91
    adc  #$00                       ; DC93
    sta  $0F                        ; DC95
    lda  #$15                       ; DC97
    jsr  QueueTiles3                ; DC99
@skip2:
    pla                             ; DC9C
    rts                             ; DC9D

WeaponLvClearMax:
    lda  $6F42                      ; DC9E
    asl  a                          ; DCA1
    tax                             ; DCA2
    lda  WeaponLvNameAddrs,x                    ; DCA3
    sta  $0F                        ; DCA6
    inx                             ; DCA8
    lda  WeaponLvNameAddrs,x                    ; DCA9
    clc                             ; DCAC
    adc  #$4F                       ; DCAD
    sta  $0E                        ; DCAF
    lda  $0F                        ; DCB1
    adc  #$00                       ; DCB3
    sta  $0F                        ; DCB5
    lda  #$05                       ; DCB7
    jsr  QueueTile3Times                    ; DCB9
    rts                             ; DCBC

WeaponBarDrain:
    lda  $6F2A                      ; DCBD
    sta  $07                        ; DCC0
    lda  $6F2B                      ; DCC2
    sta  $08                        ; DCC5
    lsr  $08                        ; DCC7
    ror  $07                        ; DCC9
    lsr  $08                        ; DCCB
    ror  $07                        ; DCCD
    lsr  $08                        ; DCCF
    ror  $07                        ; DCD1
    lsr  $08                        ; DCD3
    ror  $07                        ; DCD5
    lda  $07                        ; DCD7
    ora  $08                        ; DCD9
    bne  @skip                      ; DCDB
    lda  #$01                       ; DCDD
    sta  $07                        ; DCDF
@skip:
    lda  $6F2A                      ; DCE1
    sec                             ; DCE4
    sbc  $07                        ; DCE5
    sta  $6F2A                      ; DCE7
    lda  $6F2B                      ; DCEA
    sbc  $08                        ; DCED
    sta  $6F2B                      ; DCEF
    bcc  @skip2                     ; DCF2
    lda  $6F2A                      ; DCF4
    ora  $6F2B                      ; DCF7
    beq  @skip3                     ; DCFA
    jsr  DrawWeaponUseBar                    ; DCFC
    jmp  @skip                      ; DCFF

@skip2:
    lda  #$00                       ; DD02
    sta  $6F2A                      ; DD04
    sta  $6F2B                      ; DD07
@skip3:
    jsr  DrawWeaponUseBar                    ; DD0A
    rts                             ; DD0D

DrawWeaponUseBar:
    lda  $6F2A                      ; DD0E
    sta  $6C                        ; DD11
    lda  $6F2B                      ; DD13
    sta  $6D                        ; DD16
    lda  #$00                       ; DD18
    sta  $6E                        ; DD1A
    lda  $6F2C                      ; DD1C
    sta  $6F                        ; DD1F
    lda  $6F2D                      ; DD21
    sta  $70                        ; DD24
    lda  #$00                       ; DD26
    sta  $71                        ; DD28
    lda  $6F42                      ; DD2A
    asl  a                          ; DD2D
    tax                             ; DD2E
    lda  WeaponLvNameAddrs,x                    ; DD2F
    sta  $6A                        ; DD32
    inx                             ; DD34
    lda  WeaponLvNameAddrs,x                    ; DD35
    clc                             ; DD38
    adc  #$6C                       ; DD39
    sta  $6B                        ; DD3B
    lda  $6A                        ; DD3D
    adc  #$00                       ; DD3F
    sta  $6A                        ; DD41
    lda  #$05                       ; DD43
    jsr  DrawGauge                    ; DD45
    rts                             ; DD48

DrawWeaponLevel:
    lda  #$01                       ; DD49
    sta  $0617                      ; DD4B
    lda  #$F6                       ; DD4E
    sta  zp_fill_tile               ; DD50
    lda  #$02                       ; DD52
    sta  zp_num_width               ; DD54
    lda  $6F42                      ; DD56
    asl  a                          ; DD59
    tax                             ; DD5A
    lda  WeaponLvNameAddrs,x                    ; DD5B
    sta  $0F                        ; DD5E
    inx                             ; DD60
    lda  WeaponLvNameAddrs,x                    ; DD61
    clc                             ; DD64
    adc  #$6A                       ; DD65
    sta  $0E                        ; DD67
    lda  $0F                        ; DD69
    adc  #$00                       ; DD6B
    sta  $0F                        ; DD6D
    lda  $6F29                      ; DD6F
    sta  zp_num_lo                  ; DD72
    lda  #$00                       ; DD74
    sta  zp_num_mid                 ; DD76
    sta  zp_num_hi                  ; DD78
    jsr  QueueNumber                    ; DD7A
    rts                             ; DD7D

DrawWeaponPower:
    lda  #$01                       ; DD7E
    sta  $0617                      ; DD80
    lda  #$F6                       ; DD83
    sta  zp_fill_tile               ; DD85
    lda  #$03                       ; DD87
    sta  zp_num_width               ; DD89
    lda  $6F42                      ; DD8B
    asl  a                          ; DD8E
    tax                             ; DD8F
    lda  WeaponLvNameAddrs,x                    ; DD90
    sta  $0F                        ; DD93
    inx                             ; DD95
    lda  WeaponLvNameAddrs,x                    ; DD96
    clc                             ; DD99
    adc  #$76                       ; DD9A
    sta  $0E                        ; DD9C
    lda  $0F                        ; DD9E
    adc  #$00                       ; DDA0
    sta  $0F                        ; DDA2
    lda  $6F25                      ; DDA4
    sta  zp_num_lo                  ; DDA7
    lda  #$00                       ; DDA9
    sta  zp_num_mid                 ; DDAB
    sta  zp_num_hi                  ; DDAD
    jsr  QueueNumber                    ; DDAF
    rts                             ; DDB2

DrawWeaponPower_Tail:
    lda  #$00                       ; DDB3
    sta  battle_actor               ; DDB5
    lda  #$02                       ; DDB8
    sta  $6F20                      ; DDBA
    jsr  MagicMenu                    ; DDBD
    jsr  ScreenOff                  ; DDC0
    jmp  StopSoundJmp_Tail                      ; DDC3

NMI_b0E:
    pha                             ; DDC6
    tya                             ; DDC7
    pha                             ; DDC8
    txa                             ; DDC9
    pha                             ; DDCA
    lda  #$00                       ; DDCB
    sta  OAMADDR                    ; DDCD
    lda  #$02                       ; DDD0
    sta  OAMDMA                     ; DDD2
    jsr  NmiFlushVramQueue                    ; DDD5
    lda  zp_ppuctrl                 ; DDD8
    sta  PPUCTRL                    ; DDDA
    lda  zp_ppumask                 ; DDDD
    sta  PPUMASK                    ; DDDF
    lda  zp_scroll_x                ; DDE2
    sta  PPUSCROLL                  ; DDE4
    lda  zp_scroll_y                ; DDE7
    sta  PPUSCROLL                  ; DDE9
    jsr  Far_ReadJoypad             ; DDEC
    jsr  Far_SoundUpdate            ; DDEF
    inc  zp_frame_lo                ; DDF2
    bne  @skip                      ; DDF4
    inc  $4C                        ; DDF6
@skip:
    lda  #$00                       ; DDF8
    sta  zp_nmi_wait                ; DDFA
    inc  zp_rng_lo                  ; DDFC
    pla                             ; DDFE
    tax                             ; DDFF
    pla                             ; DE00
    tay                             ; DE01
    pla                             ; DE02
    rti                             ; DE03

IRQ_b0E:
    rti                             ; DE04

PlaySongJmp:
    jmp  Far_PlaySong               ; DE05

    .byte $60                                                       ; DE08
StopSoundJmp:
    jmp  Far_StopSound              ; DE09

    .byte $60                                                       ; DE0C
StopSoundJmp_Tail:
    jsr  WaitNMI                    ; DE0D
    ldx  #$00                       ; DE10
@loop:
    lda  StopSoundJmp_Skip,x                    ; DE12
    sta  stub_0400,x                ; DE15
    inx                             ; DE18
    bne  @loop                      ; DE19
    jmp  stub_0400                  ; DE1B

StopSoundJmp_Skip:
; copied to $0400 and run there
.scope
.org $0400
    lda  $3F                        ; DE1E (RAM 0400)
    sta  M163_PRGLO                 ; DE20 (RAM 0402)
    sta  zp_cur_bank                ; DE23 (RAM 0405)
    lda  $41                        ; DE25 (RAM 0407)
    pha                             ; DE27 (RAM 0409)
    lda  $40                        ; DE28 (RAM 040A)
    pha                             ; DE2A (RAM 040C)
    rts                             ; DE2B (RAM 040D)

.reloc
.endscope

LoadFullScreen:
    lda  $A9                        ; DE2C
    cmp  #$07                       ; DE2E
    bcs  @skip                      ; DE30
    pha                             ; DE32
    lda  #>(Bank05Tables)           ; DE33
    sta  $03                        ; DE35
    lda  #<(Bank05Tables)           ; DE37
    sta  $02                        ; DE39
    lda  #$05                       ; DE3B
    pha                             ; DE3D
    bne  @skip2                     ; DE3E
@skip:
    sbc  #$07                       ; DE40
    pha                             ; DE42
    lda  #>(D8004_B01)              ; DE43
    sta  $03                        ; DE45
    lda  #<(D8004_B01)              ; DE47
    sta  $02                        ; DE49
    lda  #$01                       ; DE4B
    pha                             ; DE4D
@skip2:
    ldx  #$00                       ; DE4E
@loop:
    lda  LoadFullScreen_Skip,x                    ; DE50
    sta  stub_0400,x                ; DE53
    inx                             ; DE56
    bne  @loop                      ; DE57
    jmp  stub_0400                  ; DE59

LoadFullScreen_Skip:
; copied to $0400 and run there
.scope
.org $0400
    pla                             ; DE5C (RAM 0400)
    sta  M163_PRGLO                 ; DE5D (RAM 0401)
    ldy  #$00                       ; DE60 (RAM 0404)
    lda  ($02),y                    ; DE62 (RAM 0406)
    pha                             ; DE64 (RAM 0408)
    iny                             ; DE65 (RAM 0409)
    lda  ($02),y                    ; DE66 (RAM 040A)
    sta  $03                        ; DE68 (RAM 040C)
    pla                             ; DE6A (RAM 040E)
    sta  $02                        ; DE6B (RAM 040F)
    pla                             ; DE6D (RAM 0411)
    asl  a                          ; DE6E (RAM 0412)
    asl  a                          ; DE6F (RAM 0413)
    asl  a                          ; DE70 (RAM 0414)
    pha                             ; DE71 (RAM 0415)
    tay                             ; DE72 (RAM 0416)
    lda  $03                        ; DE73 (RAM 0417)
    pha                             ; DE75 (RAM 0419)
    lda  $02                        ; DE76 (RAM 041A)
    pha                             ; DE78 (RAM 041C)
    lda  ($02),y                    ; DE79 (RAM 041D)
    sta  $04                        ; DE7B (RAM 041F)
    iny                             ; DE7D (RAM 0421)
    lda  ($02),y                    ; DE7E (RAM 0422)
    sta  $05                        ; DE80 (RAM 0424)
    iny                             ; DE82 (RAM 0426)
    lda  ($02),y                    ; DE83 (RAM 0427)
    pha                             ; DE85 (RAM 0429)
    iny                             ; DE86 (RAM 042A)
    lda  ($02),y                    ; DE87 (RAM 042B)
    sta  $03                        ; DE89 (RAM 042D)
    pla                             ; DE8B (RAM 042F)
    sta  $02                        ; DE8C (RAM 0430)
    lda  $04                        ; DE8E (RAM 0432)
    cmp  $02                        ; DE90 (RAM 0434)
    bne  R0440                      ; DE92 (RAM 0436)
    lda  $05                        ; DE94 (RAM 0438)
    cmp  $03                        ; DE96 (RAM 043A)
    bne  R0440                      ; DE98 (RAM 043C)
    beq  R045B                      ; DE9A (RAM 043E)
R0440:
    lda  #$10                       ; DE9C (RAM 0440)
    sta  PPUADDR                    ; DE9E (RAM 0442)
    lda  #$00                       ; DEA1 (RAM 0445)
    sta  PPUADDR                    ; DEA3 (RAM 0447)
    ldy  #$00                       ; DEA6 (RAM 044A)
    ldx  #$10                       ; DEA8 (RAM 044C)
R044E:
    lda  ($04),y                    ; DEAA (RAM 044E)
    sta  PPUDATA                    ; DEAC (RAM 0450)
    iny                             ; DEAF (RAM 0453)
    bne  R044E                      ; DEB0 (RAM 0454)
    inc  $05                        ; DEB2 (RAM 0456)
    dex                             ; DEB4 (RAM 0458)
    bne  R044E                      ; DEB5 (RAM 0459)
R045B:
    lda  #$00                       ; DEB7 (RAM 045B)
    sta  PPUADDR                    ; DEB9 (RAM 045D)
    lda  #$00                       ; DEBC (RAM 0460)
    sta  PPUADDR                    ; DEBE (RAM 0462)
    ldy  #$00                       ; DEC1 (RAM 0465)
    ldx  #$10                       ; DEC3 (RAM 0467)
R0469:
    lda  ($02),y                    ; DEC5 (RAM 0469)
    sta  PPUDATA                    ; DEC7 (RAM 046B)
    iny                             ; DECA (RAM 046E)
    bne  R0469                      ; DECB (RAM 046F)
    inc  $03                        ; DECD (RAM 0471)
    dex                             ; DECF (RAM 0473)
    bne  R0469                      ; DED0 (RAM 0474)
    pla                             ; DED2 (RAM 0476)
    sta  $02                        ; DED3 (RAM 0477)
    pla                             ; DED5 (RAM 0479)
    sta  $03                        ; DED6 (RAM 047A)
    pla                             ; DED8 (RAM 047C)
    clc                             ; DED9 (RAM 047D)
    adc  #$04                       ; DEDA (RAM 047E)
    tay                             ; DEDC (RAM 0480)
    lda  $03                        ; DEDD (RAM 0481)
    pha                             ; DEDF (RAM 0483)
    lda  $02                        ; DEE0 (RAM 0484)
    pha                             ; DEE2 (RAM 0486)
    tya                             ; DEE3 (RAM 0487)
    pha                             ; DEE4 (RAM 0488)
    lda  ($02),y                    ; DEE5 (RAM 0489)
    pha                             ; DEE7 (RAM 048B)
    iny                             ; DEE8 (RAM 048C)
    lda  ($02),y                    ; DEE9 (RAM 048D)
    sta  $03                        ; DEEB (RAM 048F)
    pla                             ; DEED (RAM 0491)
    sta  $02                        ; DEEE (RAM 0492)
    lda  #$20                       ; DEF0 (RAM 0494)
    sta  PPUADDR                    ; DEF2 (RAM 0496)
    lda  #$00                       ; DEF5 (RAM 0499)
    sta  PPUADDR                    ; DEF7 (RAM 049B)
    ldx  #$04                       ; DEFA (RAM 049E)
    ldy  #$00                       ; DEFC (RAM 04A0)
R04A2:
    lda  ($02),y                    ; DEFE (RAM 04A2)
    sta  PPUDATA                    ; DF00 (RAM 04A4)
    iny                             ; DF03 (RAM 04A7)
    bne  R04A2                      ; DF04 (RAM 04A8)
    inc  $03                        ; DF06 (RAM 04AA)
    dex                             ; DF08 (RAM 04AC)
    bne  R04A2                      ; DF09 (RAM 04AD)
    lda  $02                        ; DF0B (RAM 04AF)
    sec                             ; DF0D (RAM 04B1)
    sbc  #$40                       ; DF0E (RAM 04B2)
    sta  $02                        ; DF10 (RAM 04B4)
    lda  $03                        ; DF12 (RAM 04B6)
    sbc  #$00                       ; DF14 (RAM 04B8)
    sta  $03                        ; DF16 (RAM 04BA)
    ldy  #$00                       ; DF18 (RAM 04BC)
R04BE:
    lda  ($02),y                    ; DF1A (RAM 04BE)
    sta  menu_scratch,y             ; DF1C (RAM 04C0)
    iny                             ; DF1F (RAM 04C3)
    cpy  #$40                       ; DF20 (RAM 04C4)
    bne  R04BE                      ; DF22 (RAM 04C6)
    pla                             ; DF24 (RAM 04C8)
    clc                             ; DF25 (RAM 04C9)
    adc  #$02                       ; DF26 (RAM 04CA)
    tay                             ; DF28 (RAM 04CC)
    pla                             ; DF29 (RAM 04CD)
    sta  $02                        ; DF2A (RAM 04CE)
    pla                             ; DF2C (RAM 04D0)
    sta  $03                        ; DF2D (RAM 04D1)
    lda  ($02),y                    ; DF2F (RAM 04D3)
    pha                             ; DF31 (RAM 04D5)
    iny                             ; DF32 (RAM 04D6)
    lda  ($02),y                    ; DF33 (RAM 04D7)
    sta  $03                        ; DF35 (RAM 04D9)
    pla                             ; DF37 (RAM 04DB)
    sta  $02                        ; DF38 (RAM 04DC)
    ldy  #$00                       ; DF3A (RAM 04DE)
R04E0:
    lda  ($02),y                    ; DF3C (RAM 04E0)
    sta  palette_buf,y              ; DF3E (RAM 04E2)
    iny                             ; DF41 (RAM 04E5)
    cpy  #$20                       ; DF42 (RAM 04E6)
    bne  R04E0                      ; DF44 (RAM 04E8)
    lda  zp_cur_bank                ; DF46 (RAM 04EA)
    sta  M163_PRGLO                 ; DF48 (RAM 04EC)
    rts                             ; DF4B (RAM 04EF)

.reloc
.endscope

; 32 x 0E to 3F00
QueueBlackPalette:
    ldx  #$01                       ; DF4C
    lda  #$20                       ; DF4E
    sta  vram_queue,x               ; DF50
    inx                             ; DF53
    lda  #$3F                       ; DF54
    sta  vram_queue,x               ; DF56
    inx                             ; DF59
    lda  #$00                       ; DF5A
    sta  vram_queue,x               ; DF5C
    inx                             ; DF5F
    ldy  #$20                       ; DF60
    lda  #$0E                       ; DF62
@loop:
    sta  vram_queue,x               ; DF64
    inx                             ; DF67
    dey                             ; DF68
    bne  @loop                      ; DF69
    lda  #$01                       ; DF6B
    sta  vram_queue                 ; DF6D
    lda  #$FF                       ; DF70
    sta  zp_vram_queue_on           ; DF72
    jsr  WaitNMI                    ; DF74
    rts                             ; DF77

WaitNMI:
    lda  #$FF                       ; DF78
    sta  zp_nmi_wait                ; DF7A
@loop:
    lda  zp_nmi_wait                ; DF7C
    bne  @loop                      ; DF7E
    rts                             ; DF80

WaitXFrames:
    jsr  WaitNMI                    ; DF81
    dex                             ; DF84
    bne  WaitXFrames                ; DF85
    rts                             ; DF87

    .byte $AD,$02,$20,$A9,$00,$8D,$06,$20,$8D,$06,$20,$60           ; DF88
HideSprites:
    ldx  #$00                       ; DF94
    lda  #$F0                       ; DF96
@loop:
    sta  $0200,x                    ; DF98
    inx                             ; DF9B
    inx                             ; DF9C
    inx                             ; DF9D
    inx                             ; DF9E
    bne  @loop                      ; DF9F
    rts                             ; DFA1

    .byte $20,$78,$DF,$A5,$22,$10,$F9,$60                           ; DFA2
NmiFlushVramQueue:
    lda  zp_vram_queue_on           ; DFAA
    beq  @done                      ; DFAC
    lda  vram_queue                 ; DFAE
    beq  @done                      ; DFB1
    ldx  #$01                       ; DFB3
@loop:
    lda  vram_queue,x               ; DFB5
    tay                             ; DFB8
    inx                             ; DFB9
    lda  vram_queue,x               ; DFBA
    sta  PPUADDR                    ; DFBD
    inx                             ; DFC0
    lda  vram_queue,x               ; DFC1
    sta  PPUADDR                    ; DFC4
    inx                             ; DFC7
@loop2:
    lda  vram_queue,x               ; DFC8
    sta  PPUDATA                    ; DFCB
    inx                             ; DFCE
    dey                             ; DFCF
    bne  @loop2                     ; DFD0
    dec  vram_queue                 ; DFD2
    bne  @loop                      ; DFD5
    lda  #$00                       ; DFD7
    sta  PPUADDR                    ; DFD9
    sta  PPUADDR                    ; DFDC
    sta  zp_vram_queue_on           ; DFDF
    rts                             ; DFE1

@done:
    rts                             ; DFE2

; scroll 0, NMI and rendering on, fade in
ScreenOn:
    lda  #$00                       ; DFE3
    sta  PPUSCROLL                  ; DFE5
    sta  PPUSCROLL                  ; DFE8
    sta  PPUADDR                    ; DFEB
    sta  PPUADDR                    ; DFEE
    sta  zp_scroll_x                ; DFF1
    sta  zp_scroll_y                ; DFF3
    lda  #$88                       ; DFF5
    sta  PPUCTRL                    ; DFF7
    sta  zp_ppuctrl                 ; DFFA
    lda  #$1E                       ; DFFC
    sta  PPUMASK                    ; DFFE
    sta  zp_ppumask                 ; E001
    jsr  WaitNMI                    ; E003
    jsr  FadeInSteps                ; E006
    jsr  WaitNMI                    ; E009
    rts                             ; E00C

; fade out, hide sprites, rendering off
ScreenOff:
    jsr  WaitNMI                    ; E00D
    jsr  FadeOutSteps               ; E010
    jsr  HideSprites                ; E013
    jsr  WaitNMI                    ; E016
    lda  #$06                       ; E019
    sta  zp_ppumask                 ; E01B
    jsr  WaitNMI                    ; E01D
    rts                             ; E020

; steps 0-3
FadeInSteps:
    lda  #$00                       ; E021
    jsr  QueuePaletteLevel          ; E023
    ldx  #$05                       ; E026
    jsr  WaitXFrames                ; E028
    lda  #$01                       ; E02B
    jsr  QueuePaletteLevel          ; E02D
    ldx  #$03                       ; E030
    jsr  WaitXFrames                ; E032
    lda  #$02                       ; E035
    jsr  QueuePaletteLevel          ; E037
    ldx  #$02                       ; E03A
    jsr  WaitXFrames                ; E03C
    lda  #$03                       ; E03F
    jsr  QueuePaletteLevel          ; E041
    rts                             ; E044

; steps 4, 5, 6 then black
FadeOutSteps:
    lda  #$04                       ; E045
    jsr  QueuePaletteLevel          ; E047
    ldx  #$05                       ; E04A
    jsr  WaitXFrames                ; E04C
    lda  #$05                       ; E04F
    jsr  QueuePaletteLevel          ; E051
    ldx  #$03                       ; E054
    jsr  WaitXFrames                ; E056
    lda  #$06                       ; E059
    jsr  QueuePaletteLevel          ; E05B
    ldx  #$02                       ; E05E
    jsr  WaitXFrames                ; E060
    jsr  QueueBlackPalette          ; E063
    rts                             ; E066

; A = brightness step: palette_buf darkened into the VRAM queue
QueuePaletteLevel:
    sta  $06                        ; E067
    ldx  #$01                       ; E069
    lda  #$20                       ; E06B
    sta  vram_queue,x               ; E06D
    lda  #$3F                       ; E070
    inx                             ; E072
    sta  vram_queue,x               ; E073
    lda  #$00                       ; E076
    inx                             ; E078
    sta  vram_queue,x               ; E079
    jsr  BuildFadedPalette          ; E07C
    lda  #$01                       ; E07F
    sta  vram_queue                 ; E081
    lda  #$FF                       ; E084
    sta  zp_vram_queue_on           ; E086
    rts                             ; E088

; 32 bytes of palette_buf, each through FadeColor, into the VRAM queue
BuildFadedPalette:
    ldy  #$00                       ; E089
@loop:
    lda  palette_buf,y              ; E08B
    sta  $08                        ; E08E
    tya                             ; E090
    pha                             ; E091
    jsr  FadeColor                  ; E092
    inx                             ; E095
    sta  vram_queue,x               ; E096
    pla                             ; E099
    tay                             ; E09A
    iny                             ; E09B
    cpy  #$20                       ; E09C
    bne  @loop                      ; E09E
    rts                             ; E0A0

; color $08 at step $06
FadeColor:
    lda  $08                        ; E0A1
    and  #$0F                       ; E0A3
    sta  $07                        ; E0A5
    lda  $08                        ; E0A7
    lsr  a                          ; E0A9
    lsr  a                          ; E0AA
    lsr  a                          ; E0AB
    lsr  a                          ; E0AC
    cmp  #$00                       ; E0AD
    beq  @skip                      ; E0AF
    sec                             ; E0B1
    sbc  #$01                       ; E0B2
    asl  a                          ; E0B4
    asl  a                          ; E0B5
    asl  a                          ; E0B6
    clc                             ; E0B7
    adc  $06                        ; E0B8
    tay                             ; E0BA
    lda  FadeColorData,y                    ; E0BB
@skip:
    asl  a                          ; E0BE
    asl  a                          ; E0BF
    asl  a                          ; E0C0
    asl  a                          ; E0C1
    ora  $07                        ; E0C2
    rts                             ; E0C4

; fade: row = level-1 (levels 1-3), column = $06 (0-7): brightness steps (x 16) taken off the color (copy of 00:FadeColorData)
FadeColorData:
    .byte $00,$01,$01,$01,$00,$00,$00,$00                       ; E0C5 level 1
    .byte $00,$01,$02,$02,$01,$00,$00,$00                       ; E0CD level 2
    .byte $00,$01,$02,$03,$02,$01,$00,$00                       ; E0D5 level 3
    .byte $FF,$00,$00                                           ; E0DD unused (FadeColor reads rows 0-2 only)
EquipStock0:
    .byte $37,$36,$35,$34,$33                                   ; E0E0
    .byte $32,$31,$30,$2F,$2E,$1E,$1D,$1C,$1B,$1A,$19,$18,$17,$16,$15,$14; E0E5
    .byte $13,$12,$11,$10,$0F,$0E,$0D,$0C,$0A,$07,$06,$05,$04,$03,$02,$01; E0F5
    .res 27, $00                                                    ; E105
EquipStock1:
    .byte $80,$7F,$7E,$7D,$7C,$7B,$7A,$79,$78,$77,$4A,$49,$48,$47,$46,$45; E120
    .byte $44,$43,$42,$41,$32,$31,$30,$2F,$2E,$2D,$2C,$2B,$2A,$29,$17,$16; E130
    .byte $15,$14,$13,$12,$11,$10,$0F,$0E,$00,$00,$00,$00,$00,$00,$00,$00; E140
    .res 96, $00                                                    ; E150
EquipStock2:
    .byte $69,$68,$67,$66,$65,$64,$63,$62,$61,$60,$3E,$3D,$3C,$3B,$3A,$39; E1B0
    .byte $38,$37,$36,$35,$27,$26,$25,$24,$23,$22,$21,$20,$1F,$1E,$11,$10; E1C0
    .byte $0F,$0E,$0D,$0C,$0B,$0A,$09,$08,$00,$00,$00,$00,$00,$00,$00,$00; E1D0
    .res 64, $00                                                    ; E1E0
EquipStock3:
    .byte $3A,$39,$38,$37,$36,$35,$34,$33,$32,$31,$30,$2F,$2E,$2D,$2C,$2B; E220
    .byte $2A,$29,$28,$27,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00; E230
    .res 32, $00                                                    ; E240
EquipStock4:
    .byte $01,$02,$03,$04,$05,$06,$07,$08,$09,$11,$12,$13,$14,$15,$16,$17; E260
    .byte $18,$21,$22,$23,$24,$25,$26,$27,$28,$31,$32,$33,$34,$35,$36,$37; E270
    .byte $38,$3C,$3D,$3E,$3F,$40,$41,$42,$43,$4A,$4B,$4C,$4D,$4E,$4F,$50; E280
    .byte $51,$57,$58,$59,$5A,$5B,$5C,$00,$00,$3A,$3B,$3C,$3D,$3E,$3F,$40; E290
    .byte $41,$42,$43,$44,$45,$46,$47,$48,$49,$4A,$4B,$4C,$4D,$4E,$4F,$50; E2A0
    .byte $51,$52,$53,$54,$55,$56,$57,$58,$59,$5A,$5B,$5C,$5D,$5E,$5F,$60; E2B0
    .byte $61,$62,$63,$64,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00; E2C0
; 5 categories
EquipStockPtrs:
    .word EquipStock0, EquipStock1, EquipStock2, EquipStock3                            ; E2D0
    .word EquipStock4                                                 ; E2D8
    .byte $00,$00,$00,$00,$00,$00                               ; E2DA
; by equipment type $6FCA 0-4: (x, y) of the hand cursor on the shop's type row
EquipTypeCursorPos:
    .byte $18,$30                                                   ; E2E0 helmets
    .byte $40,$30                                                   ; E2E2 armor
    .byte $68,$30                                                   ; E2E4 arms
    .byte $90,$30                                                   ; E2E6 accessories
    .byte $B8,$30                                                   ; E2E8 weapons
    .byte $00,$00,$00,$00,$00,$00                                   ; E2EA unused
PrevEquipType:
    bne  @skip                      ; E2F0
    lda  #$04                       ; E2F2
    rts                             ; E2F4

@skip:
    sec                             ; E2F5
    sbc  #$01                       ; E2F6
    rts                             ; E2F8

    .byte $01,$60,$00,$00,$00,$00,$00                               ; E2F9
NextEquipType:
    cmp  #$04                       ; E300
    bne  @skip                      ; E302
    lda  #$00                       ; E304
    rts                             ; E306

@skip:
    clc                             ; E307
    adc  #$01                       ; E308
    rts                             ; E30A

    .byte $00,$00,$00,$00,$00                                       ; E30B
EquipRecordAddr:
    lda  $6FCA                      ; E310
    cmp  #$04                       ; E313
    bne  @skip9                     ; E315
    cpy  #$01                       ; E317
    bne  @skip                      ; E319
    lda  #$00                       ; E31B
    sta  $03                        ; E31D
    lda  sel_id                     ; E31F
    sta  $02                        ; E322
    clc                             ; E324
    rol  $02                        ; E325
    rol  $03                        ; E327
    rol  $02                        ; E329
    rol  $03                        ; E32B
    lda  $02                        ; E32D
    clc                             ; E32F
    adc  #$AB                       ; E330
    sta  $02                        ; E332
    lda  $03                        ; E334
    adc  #$D2                       ; E336
    sta  $03                        ; E338
    lda  #$05                       ; E33A
    sta  $0141                      ; E33C
    jsr  FarRead_Text               ; E33F
    rts                             ; E342

@skip:
    cpy  #$06                       ; E343
    bne  @skip8                     ; E345
    lda  sel_id                     ; E347
    cmp  #$11                       ; E34A
    bcc  @skip7                     ; E34C
    cmp  #$21                       ; E34E
    bcc  @skip6                     ; E350
    cmp  #$31                       ; E352
    bcc  @skip5                     ; E354
    cmp  #$3C                       ; E356
    bcc  @skip4                     ; E358
    cmp  #$4A                       ; E35A
    bcc  @skip3                     ; E35C
    cmp  #$57                       ; E35E
    bcc  @skip2                     ; E360
    lda  #$06                       ; E362
    rts                             ; E364

@skip2:
    lda  #$05                       ; E365
    rts                             ; E367

@skip3:
    lda  #$04                       ; E368
    rts                             ; E36A

@skip4:
    lda  #$03                       ; E36B
    rts                             ; E36D

@skip5:
    lda  #$02                       ; E36E
    rts                             ; E370

@skip6:
    lda  #$01                       ; E371
    rts                             ; E373

@skip7:
    lda  #$00                       ; E374
    rts                             ; E376

@skip8:
    lda  #$00                       ; E377
    rts                             ; E379

@skip9:
    jsr  FarRead_Text               ; E37A
    rts                             ; E37D

    .byte $00,$00                                                   ; E37E
EquipNameId:
    lda  $6FCA                      ; E380
    cmp  #$04                       ; E383
    bne  @skip                      ; E385
    lda  $6F2B                      ; E387
    clc                             ; E38A
    adc  #$49                       ; E38B
    rts                             ; E38D

@skip:
    lda  $6F2B                      ; E38E
    clc                             ; E391
    adc  #$09                       ; E392
    rts                             ; E394

    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00               ; E395
; by equipment type $6FCA 0-4: the count array less one (by id from 1); weapons (4) holds levels, bit 7 = owned unequipped
EquipCounts:
    .word helmets-1, armors-1, arms-1, accessories-1, weapons-1     ; E3A0
    .byte $00,$00,$00,$00,$00,$00                                   ; E3AA unused
EquipNewCount:
    lda  $6FCA                      ; E3B0
    cmp  #$04                       ; E3B3
    bne  @skip                      ; E3B5
    lda  $6F19                      ; E3B7
    ora  #$80                       ; E3BA
    rts                             ; E3BC

@skip:
    lda  ($02),y                    ; E3BD
    clc                             ; E3BF
    adc  $6F19                      ; E3C0
    rts                             ; E3C3

    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00           ; E3C4
EquipOwnedCount:
    tay                             ; E3D0
    lda  $6FCA                      ; E3D1
    cmp  #$04                       ; E3D4
    bne  @skip                      ; E3D6
    lda  ($02),y                    ; E3D8
    beq  @done                      ; E3DA
    lda  #$01                       ; E3DC
    rts                             ; E3DE

@done:
    rts                             ; E3DF

@skip:
    lda  ($02),y                    ; E3E0
    rts                             ; E3E2

    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00       ; E3E3
EquipCountCheck:
    lda  $6FCA                      ; E3F0
    cmp  #$04                       ; E3F3
    bne  @skip                      ; E3F5
    lda  ($02),y                    ; E3F7
    clc                             ; E3F9
    adc  $6F19                      ; E3FA
    cmp  #$01                       ; E3FD
    rts                             ; E3FF

@skip:
    lda  ($02),y                    ; E400
    clc                             ; E402
    adc  $6F19                      ; E403
    cmp  #$63                       ; E406
    rts                             ; E408

    .byte $00,$00,$00,$00,$00,$00,$00                               ; E409
EquipAtCap:
    lda  $6FCA                      ; E410
    cmp  #$04                       ; E413
    bne  @skip                      ; E415
    lda  ($02),y                    ; E417
    cmp  #$01                       ; E419
    rts                             ; E41B

@skip:
    lda  ($02),y                    ; E41C
    cmp  #$63                       ; E41E
    rts                             ; E420

    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00; E421
; by equipment type $6FCA 0-4: first id and the id after the last (helmets 01-37, armor 01-80, arms 01-69,
; accessories 01-3A, weapons 01-64)
EquipTypeIdRanges:
    .byte $01,$38                                                   ; E430 helmets
    .byte $01,$81                                                   ; E432 armor
    .byte $01,$6A                                                   ; E434 arms
    .byte $01,$3B                                                   ; E436 accessories
    .byte $01,$65                                                   ; E438 weapons
    .byte $00,$00,$00,$00,$00,$00                                   ; E43A unused
SellUnequipWeapon:
    lda  $6FCA                      ; E440
    cmp  #$04                       ; E443
    bne  @skip2                     ; E445
    ldx  #$00                       ; E447
@loop:
    lda  weapon,x                   ; E449
    eor  sel_id                     ; E44C
    and  #$7F                       ; E44F
    bne  @skip                      ; E451
    sta  weapon,x                   ; E453
@skip:
    inx                             ; E456
    txa                             ; E457
    cmp  #$07                       ; E458
    bcc  @loop                      ; E45A
    lda  #$00                       ; E45C
    rts                             ; E45E

@skip2:
    lda  ($02),y                    ; E45F
    sec                             ; E461
    sbc  $6F19                      ; E462
    rts                             ; E465

; free space: $E466-$FBFF (6042 bytes of $00, the linker fills up to the fixed tail)

; ---- fixed from $FC00 on (segment BANK0E_FIXED, placed by src/ff7.cfg): the far-call page, reset code, boot stub, vectors
.segment "BANK0E_FIXED"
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
    .byte $68,$20,$DE,$FE,$A9,$0E,$8D,$00,$50,$60                   ; FEE4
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

    .res 107, $00                                                   ; FF25
; HP = max HP / 4 (Phoenix Down from the field menu, handler A873): max HP is 10-bit
QuarterMaxHp:
    lda  char_maxhp_lo,x            ; FF90
    lsr  a                          ; FF93
    lsr  a                          ; FF94
    sta  $7000                      ; FF95
    lda  char_maxhp_hi,x            ; FF98
    and  #$03                       ; FF9B
    asl  a                          ; FF9D
    asl  a                          ; FF9E
    asl  a                          ; FF9F
    asl  a                          ; FFA0
    asl  a                          ; FFA1
    asl  a                          ; FFA2
    clc                             ; FFA3
    adc  $7000                      ; FFA4
    sta  char_hp_lo,x               ; FFA7
    lda  char_maxhp_hi,x            ; FFAA
    lsr  a                          ; FFAD
    lsr  a                          ; FFAE
; sta char_hp_hi,x (9D 51 60) split by the IRQ vector's label (every bank's IRQ vector is FFB0)
    .byte $9D                                                       ; FFAF
Vectors_01:
    .byte <char_hp_hi,>char_hp_hi                                   ; FFB0
    rts                             ; FFB2

; unused zeros up to BootStub
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00       ; FFB3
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
    .word NMI_b0E, Vectors_01, IRQ_b0E                                   ; FFFA

; one byte used by two pointers: they must keep sharing it
.assert <(MenuGroups) = 0, error, "0E:8B19 computes the low byte: the table must start on a page"
.assert <(MenuGroups) = 0, error, "0E:8F0B computes the low byte: the table must start on a page"
