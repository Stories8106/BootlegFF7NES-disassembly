; Bank 06  (file offset $030010)
; first written by tools/make_src.py (code/data split by tools/trace_code.py, data layouts by tools/src_data.py);
; edited by hand since. Address comments are where a line was in the original ROM
.include "ram.inc"
.export EncReplace_AE00, EncReplace_B600, EncPageByMap, MenuGroups
.segment "BANK06"

MenuGroups:
    .word MenuTable_0, MenuTable_1, MenuTable_2, MenuTable_3        ; 8000
    .word MenuTable_4, MenuTable_5, MenuTable_6, MenuTable_7        ; 8008
    .word MenuTable_8, MenuTable_9, MenuTable_A                     ; 8010
    .byte $FF,$FF,$40                                               ; 8016
MenuTable_0:
    .word Menu_0_00, Menu_0_01, Menu_0_02, Menu_0_03                ; 8019
    .word Menu_0_04, Menu_0_05, Menu_0_06, Menu_0_07                ; 8021
    .word Menu_0_08, Menu_0_09, Menu_0_0A, Menu_0_0B                ; 8029
    .word Menu_0_0C, Menu_0_0D, Menu_0_0E, Menu_0_0F                ; 8031
    .word Menu_0_10, Menu_0_11, Menu_0_12, Menu_0_13                ; 8039
    .word Menu_0_14, Menu_0_15, Menu_0_16, Menu_0_17                ; 8041
    .word Menu_0_18, Menu_0_19, Menu_0_1A, Menu_0_1B                ; 8049
    .word Menu_0_1C, Menu_0_1D, Menu_0_1E, Menu_0_1F                ; 8051
    .word Menu_0_20, Menu_0_21, Menu_0_22, Menu_0_23                ; 8059
    .word Menu_0_24, Menu_0_25, Menu_0_26, Menu_0_27                ; 8061
    .word Menu_0_28, Menu_0_29, Menu_0_2A, Menu_0_2B                ; 8069
    .word Menu_0_2C, Menu_0_2D, Menu_0_2E, Menu_0_2F                ; 8071
    .word Menu_0_30, Menu_0_31, Menu_0_32, Menu_0_33                ; 8079
    .word Menu_0_34, Menu_0_35, Menu_0_36, Menu_0_37                ; 8081
    .word Menu_0_38, Menu_0_39, Menu_0_3A, Menu_0_3B                ; 8089
    .word Menu_0_3C, Menu_0_3D, Menu_0_3E, Menu_0_3F                ; 8091
    .word Menu_0_40, Menu_0_41, Menu_0_42, Menu_0_43                ; 8099
    .word Menu_0_44, Menu_0_45, Menu_0_46, Menu_0_47                ; 80A1
    .word Menu_0_48, Menu_0_49, Menu_0_4A, Menu_0_4B                ; 80A9
    .word Menu_0_4C, Menu_0_4D, Menu_0_4E, Menu_0_4F                ; 80B1
Menu_0_00:
    .byte "Fight ",$0D                                              ; 80B9
    .byte $0A                                                       ; 80C0
Menu_0_01:
    .byte "Shenzhen Nanjing",$0D                                    ; 80C1
    .byte $0A                                                       ; 80D2
Menu_0_02:
    .byte "Cloud   ",$0D                                            ; 80D3
    .byte $0A                                                       ; 80DC
Menu_0_03:
    .byte "Barret  ",$0D                                            ; 80DD
    .byte $0A                                                       ; 80E6
Menu_0_04:
    .byte "Tifa    ",$0D                                            ; 80E7
    .byte $0A                                                       ; 80F0
Menu_0_05:
    .byte "Aeris   ",$0D                                            ; 80F1
    .byte $0A                                                       ; 80FA
Menu_0_06:
    .byte "RedX` ",$0D                                              ; 80FB
    .byte $0A                                                       ; 8102
Menu_0_07:
    .byte "CaitSith",$0D                                            ; 8103
    .byte $0A                                                       ; 810C
Menu_0_08:
    .byte "Cid     ",$0D                                            ; 810D
    .byte $0A                                                       ; 8116
Menu_0_09:
    .byte $C0,$B7,$0D                                               ; 8117
    .byte $0A                                                       ; 811A
Menu_0_0A:
    .byte $C0,$B8,$0D                                               ; 811B
    .byte $0A                                                       ; 811E
Menu_0_0B:
    .byte $C0,$B9,$0D                                               ; 811F
    .byte $0A                                                       ; 8122
Menu_0_0C:
    .byte $C0,$BA,$0D                                               ; 8123
    .byte $0A                                                       ; 8126
Menu_0_0D:
    .byte "        ",$0D                                            ; 8127
    .byte $0A                                                       ; 8130
Menu_0_0E:
    .byte "HP ",$0D                                                 ; 8131
    .byte $0A                                                       ; 8135
Menu_0_0F:
    .byte "Str",$0D                                                 ; 8136
    .byte $0A                                                       ; 813A
Menu_0_10:
    .byte "Vit",$0D                                                 ; 813B
    .byte $0A                                                       ; 813F
Menu_0_11:
    .byte "Int",$0D                                                 ; 8140
    .byte $0A                                                       ; 8144
Menu_0_12:
    .byte "Spr",$0D                                                 ; 8145
    .byte $0A                                                       ; 8149
Menu_0_13:
    .byte "Agl",$0D                                                 ; 814A
    .byte $0A                                                       ; 814E
Menu_0_14:
    .byte "* ",$0D                                                  ; 814F
    .byte $0A                                                       ; 8152
Menu_0_15:
    .byte "Fight One ",$0D                                          ; 8153
    .byte $0A                                                       ; 815E
Menu_0_16:
    .byte "Fight All ",$0D                                          ; 815F
    .byte $0A                                                       ; 816A
Menu_0_17:
    .byte "To One ",$0D                                             ; 816B
    .byte $0A                                                       ; 8173
Menu_0_18:
    .byte "To All ",$0D                                             ; 8174
    .byte $0A                                                       ; 817C
Menu_0_19:
    .byte "None",$0D                                                ; 817D
    .byte $0A                                                       ; 8182
Menu_0_1A:
    .byte "Cloud",$0D                                               ; 8183
    .byte $0A                                                       ; 8189
Menu_0_1B:
    .byte "Barret",$0D                                              ; 818A
    .byte $0A                                                       ; 8191
Menu_0_1C:
    .byte "Tifa",$0D                                                ; 8192
    .byte $0A                                                       ; 8197
Menu_0_1D:
    .byte "Aeris",$0D                                               ; 8198
    .byte $0A                                                       ; 819E
Menu_0_1E:
    .byte "RedX`",$0D                                               ; 819F
    .byte $0A                                                       ; 81A5
Menu_0_1F:
    .byte "CaitSith",$0D                                            ; 81A6
    .byte $0A                                                       ; 81AF
Menu_0_20:
    .byte "Cid",$0D                                                 ; 81B0
    .byte $0A                                                       ; 81B4
Menu_0_21:
    .byte $C0,$BB,$C0,$BC,$0D                                       ; 81B5
    .byte $0A                                                       ; 81BA
Menu_0_22:
    .byte $C0,$BD,$C0,$BE,$0D                                       ; 81BB
    .byte $0A                                                       ; 81C0
Menu_0_23:
    .byte $C0,$BF,$C0,$C0,$0D                                       ; 81C1
    .byte $0A                                                       ; 81C6
Menu_0_24:
    .byte $C0,$C1,$C0,$C2,$0D                                       ; 81C7
    .byte $0A                                                       ; 81CC
Menu_0_25:
    .byte "Used ",$0D                                               ; 81CD
    .byte $0A                                                       ; 81D3
Menu_0_26:
    .byte "Escaped!",$0D                                            ; 81D4
    .byte $0A                                                       ; 81DD
Menu_0_27:
    .byte "No escape__",$0D                                         ; 81DE
    .byte $0A                                                       ; 81EA
Menu_0_28:
    .byte "No effect__",$0D                                         ; 81EB
    .byte $0A                                                       ; 81F7
Menu_0_29:
    .byte "Healed Self ",$0D                                        ; 81F8
    .byte $0A                                                       ; 8205
Menu_0_2A:
    .byte "Healed ",$0D                                             ; 8206
    .byte $0A                                                       ; 820E
Menu_0_2B:
    .byte "Defeated__",$0D                                          ; 820F
    .byte $0A                                                       ; 821A
Menu_0_2C:
    .byte "Game Over!",$0D                                          ; 821B
    .byte $0A                                                       ; 8226
Menu_0_2D:
    .byte "Self ",$0D                                               ; 8227
    .byte $0A                                                       ; 822D
Menu_0_2E:
    .byte "HP Restored ",$0D                                        ; 822E
    .byte $0A                                                       ; 823B
Menu_0_2F:
    .byte "MP Restored ",$0D                                        ; 823C
    .byte $0A                                                       ; 8249
Menu_0_30:
    .byte "All ",$0D                                                ; 824A
    .byte $0A                                                       ; 824F
Menu_0_31:
    .byte "Revived ",$0D                                            ; 8250
    .byte $0A                                                       ; 8259
Menu_0_32:
    .byte "Victory!",$0D                                            ; 825A
    .byte $0A                                                       ; 8263
Menu_0_33:
    .byte "EXP:",$0D                                                ; 8264
    .byte $0A                                                       ; 8269
Menu_0_34:
    .byte "Gil:",$0D                                                ; 826A
    .byte $0A                                                       ; 826F
Menu_0_35:
    .byte "Level Up!",$0D                                           ; 8270
    .byte $0A                                                       ; 827A
Menu_0_36:
    .byte "Got ",$0D                                                ; 827B
    .byte $0A                                                       ; 8280
Menu_0_37:
    .byte "Buy?",$0D                                                ; 8281
    .byte $0A                                                       ; 8286
Menu_0_38:
    .byte "Sell?",$0D                                               ; 8287
    .byte $0A                                                       ; 828D
Menu_0_39:
    .byte "Deal!",$0D                                               ; 828E
    .byte $0A                                                       ; 8294
Menu_0_3A:
    .byte "Can't ",$0D                                              ; 8295
    .byte $0A                                                       ; 829C
Menu_0_3B:
    .byte "Not enough Gil!",$0D                                     ; 829D
    .byte $0A                                                       ; 82AD
Menu_0_3C:
    .byte "HP ",$0D                                                 ; 82AE
    .byte $0A                                                       ; 82B2
Menu_0_3D:
    .byte "Str",$0D                                                 ; 82B3
    .byte $0A                                                       ; 82B7
Menu_0_3E:
    .byte "Vit",$0D                                                 ; 82B8
    .byte $0A                                                       ; 82BC
Menu_0_3F:
    .byte "Int",$0D                                                 ; 82BD
    .byte $0A                                                       ; 82C1
Menu_0_40:
    .byte "Spr",$0D                                                 ; 82C2
    .byte $0A                                                       ; 82C6
Menu_0_41:
    .byte "Agl",$0D                                                 ; 82C7
    .byte $0A                                                       ; 82CB
Menu_0_42:
    .byte " ",$0D                                                   ; 82CC
    .byte $0A                                                       ; 82CE
Menu_0_43:
    .byte "None",$0D                                                ; 82CF
    .byte $0A                                                       ; 82D4
Menu_0_44:
    .byte "Mastered!",$0D                                           ; 82D5
    .byte $0A                                                       ; 82DF
Menu_0_45:
    .byte "Not enough EXP!",$0D                                     ; 82E0
    .byte $0A                                                       ; 82F0
Menu_0_46:
    .byte "Enhanced!",$0D                                           ; 82F1
    .byte $0A                                                       ; 82FB
Menu_0_47:
    .byte "To ",$0D                                                 ; 82FC
    .byte $0A                                                       ; 8300
Menu_0_48:
    .byte "Equipped ",$0D                                           ; 8301
    .byte $0A                                                       ; 830B
Menu_0_49:
    .byte "Clo",$0D                                                 ; 830C
    .byte $0A                                                       ; 8310
Menu_0_4A:
    .byte "Bar",$0D                                                 ; 8311
    .byte $0A                                                       ; 8315
Menu_0_4B:
    .byte "Tif",$0D                                                 ; 8316
    .byte $0A                                                       ; 831A
Menu_0_4C:
    .byte "Aer",$0D                                                 ; 831B
    .byte $0A                                                       ; 831F
Menu_0_4D:
    .byte "Red",$0D                                                 ; 8320
    .byte $0A                                                       ; 8324
Menu_0_4E:
    .byte "Cat",$0D                                                 ; 8325
    .byte $0A                                                       ; 8329
Menu_0_4F:
    .byte "Cid",$0D                                                 ; 832A
    .byte $0A,$FF,$FF                                               ; 832E
MenuTable_1:
    .word Menu_1_00, Menu_1_01, Menu_1_02, Menu_1_03                ; 8331
    .word Menu_1_04, Menu_1_05, Menu_1_06, Menu_1_07                ; 8339
    .word Menu_1_08, Menu_1_09, Menu_1_0A, Menu_1_0B                ; 8341
    .word Menu_1_0C, Menu_1_0D, Menu_1_0E, Menu_1_0F                ; 8349
    .word Menu_1_10, Menu_1_11, Menu_1_12, Menu_1_13                ; 8351
    .word Menu_1_14, Menu_1_15, Menu_1_16, Menu_1_17                ; 8359
    .word Menu_1_18, Menu_1_19, Menu_1_1A, Menu_1_1B                ; 8361
    .word Menu_1_1C, Menu_1_1D, Menu_1_1E, Menu_1_1F                ; 8369
    .word Menu_1_20, Menu_1_21, Menu_1_22, Menu_1_23                ; 8371
    .word Menu_1_24, Menu_1_25, Menu_1_26, Menu_1_27                ; 8379
    .word Menu_1_28, Menu_1_29, Menu_1_2A, Menu_1_2B                ; 8381
    .word Menu_1_2C, Menu_1_2D, Menu_1_2E, Menu_1_2F                ; 8389
    .word Menu_1_30, Menu_1_31, Menu_1_32, Menu_1_33                ; 8391
    .word Menu_1_34, Menu_1_35, Menu_1_36, Menu_1_37                ; 8399
Menu_1_00:
    .byte "None",$0D                                                ; 83A1
    .byte $0A                                                       ; 83A6
Menu_1_01:
    .byte "{Wrath",$0D                                              ; 83A7
    .byte $0A                                                       ; 83AE
Menu_1_02:
    .byte "{Force",$0D                                              ; 83AF
    .byte $0A                                                       ; 83B6
Menu_1_03:
    .byte "{Lion",$0D                                               ; 83B7
    .byte $0A                                                       ; 83BD
Menu_1_04:
    .byte "{White",$0D                                              ; 83BE
    .byte $0A                                                       ; 83C5
Menu_1_05:
    .byte "{Light",$0D                                              ; 83C6
    .byte $0A                                                       ; 83CD
Menu_1_06:
    .byte "{Sierra",$0D                                             ; 83CE
    .byte $0A                                                       ; 83D6
Menu_1_07:
    .byte "{Valor",$0D                                              ; 83D7
    .byte $0A                                                       ; 83DE
Menu_1_08:
    .byte "{Skull",$0D                                              ; 83DF
    .byte $0A                                                       ; 83E6
Menu_1_09:
    .byte "{Warlord",$0D                                            ; 83E7
    .byte $0A                                                       ; 83F0
Menu_1_0A:
    .byte "{Beast",$0D                                              ; 83F1
    .byte $0A                                                       ; 83F8
; (Name_Helmet11 = Menu_1_0B+1)
Menu_1_0B:
    .byte "{Blaze",$0D                                              ; 83F9
    .byte $0A                                                       ; 8400
Menu_1_0C:
    .byte "{Tyrant",$0D                                             ; 8401
    .byte $0A                                                       ; 8409
Menu_1_0D:
    .byte "{Frost",$0D                                              ; 840A
    .byte $0A                                                       ; 8411
Menu_1_0E:
    .byte "{Violent",$0D                                            ; 8412
    .byte $0A                                                       ; 841B
Menu_1_0F:
    .byte "{Forest",$0D                                             ; 841C
    .byte $0A                                                       ; 8424
Menu_1_10:
    .byte "{Element",$0D                                            ; 8425
    .byte $0A                                                       ; 842E
Menu_1_11:
    .byte "{Blaze",$0D                                              ; 842F
    .byte $0A                                                       ; 8436
Menu_1_12:
    .byte "{Scale",$0D                                              ; 8437
    .byte $0A                                                       ; 843E
Menu_1_13:
    .byte "{Dual",$0D                                               ; 843F
    .byte $0A                                                       ; 8445
Menu_1_14:
    .byte "{Basket",$0D                                             ; 8446
    .byte $0A                                                       ; 844E
Menu_1_15:
    .byte "{Marshal",$0D                                            ; 844F
    .byte $0A                                                       ; 8458
Menu_1_16:
    .byte "{Pale",$0D                                               ; 8459
    .byte $0A                                                       ; 845F
Menu_1_17:
    .byte "{Lark",$0D                                               ; 8460
    .byte $0A                                                       ; 8466
Menu_1_18:
    .byte "{Thief",$0D                                              ; 8467
    .byte $0A                                                       ; 846E
Menu_1_19:
    .byte "{Rune",$0D                                               ; 846F
    .byte $0A                                                       ; 8475
Menu_1_1A:
    .byte "{Flame",$0D                                              ; 8476
    .byte $0A                                                       ; 847D
Menu_1_1B:
    .byte "{Flint",$0D                                              ; 847E
    .byte $0A                                                       ; 8485
Menu_1_1C:
    .byte "{Dragon",$0D                                             ; 8486
    .byte $0A                                                       ; 848E
Menu_1_1D:
    .byte "{Storm",$0D                                              ; 848F
    .byte $0A                                                       ; 8496
Menu_1_1E:
    .byte "{Guard",$0D                                              ; 8497
    .byte $0A                                                       ; 849E
Menu_1_1F:
    .byte "{Arcane",$0D                                             ; 849F
    .byte $0A                                                       ; 84A7
Menu_1_20:
    .byte "{Satin",$0D                                              ; 84A8
    .byte $0A                                                       ; 84AF
Menu_1_21:
    .byte "{Silk",$0D                                               ; 84B0
    .byte $0A                                                       ; 84B6
Menu_1_22:
    .byte "{Demon",$0D                                              ; 84B7
    .byte $0A                                                       ; 84BE
Menu_1_23:
    .byte "}DarkEye",$0D                                            ; 84BF
    .byte $0A                                                       ; 84C8
Menu_1_24:
    .byte "{Crystal",$0D                                            ; 84C9
    .byte $0A                                                       ; 84D2
Menu_1_25:
    .byte "{Prophet",$0D                                            ; 84D3
    .byte $0A                                                       ; 84DC
Menu_1_26:
    .byte "{Scholar",$0D                                            ; 84DD
    .byte $0A                                                       ; 84E6
Menu_1_27:
    .byte "{Goggle",$0D                                             ; 84E7
    .byte $0A                                                       ; 84EF
Menu_1_28:
    .byte "{Mist",$0D                                               ; 84F0
    .byte $0A                                                       ; 84F6
Menu_1_29:
    .byte "{Shroud",$0D                                             ; 84F7
    .byte $0A                                                       ; 84FF
Menu_1_2A:
    .byte "{Pope",$0D                                               ; 8500
    .byte $0A                                                       ; 8506
Menu_1_2B:
    .byte "{Devout",$0D                                             ; 8507
    .byte $0A                                                       ; 850F
Menu_1_2C:
    .byte "{Major",$0D                                              ; 8510
    .byte $0A                                                       ; 8517
Menu_1_2D:
    .byte "{Sacred",$0D                                             ; 8518
    .byte $0A                                                       ; 8520
Menu_1_2E:
    .byte "{Spark",$0D                                              ; 8521
    .byte $0A                                                       ; 8528
Menu_1_2F:
    .byte "{Crimson",$0D                                            ; 8529
    .byte $0A                                                       ; 8532
Menu_1_30:
    .byte "{Pearl",$0D                                              ; 8533
    .byte $0A                                                       ; 853A
Menu_1_31:
    .byte "{Bishop",$0D                                             ; 853B
    .byte $0A                                                       ; 8543
Menu_1_32:
    .byte "{Scarf",$0D                                              ; 8544
    .byte $0A                                                       ; 854B
Menu_1_33:
    .byte "{Burqa",$0D                                              ; 854C
    .byte $0A                                                       ; 8553
Menu_1_34:
    .byte "{Rimmed",$0D                                             ; 8554
    .byte $0A                                                       ; 855C
Menu_1_35:
    .byte "{Woven",$0D                                              ; 855D
    .byte $0A                                                       ; 8564
Menu_1_36:
    .byte "{Knitted",$0D                                            ; 8565
    .byte $0A                                                       ; 856E
Menu_1_37:
    .byte "{Hood",$0D                                               ; 856F
    .byte $0A,$FF,$FF                                               ; 8575
MenuTable_2:
    .word Menu_2_00, Menu_2_01, Menu_2_02, Menu_2_03                ; 8578
    .word Menu_2_04, Menu_2_05, Menu_2_06, Menu_2_07                ; 8580
    .word Menu_2_08, Menu_2_09, Menu_2_0A, Menu_2_0B                ; 8588
    .word Menu_2_0C, Menu_2_0D, Menu_2_0E, Menu_2_0F                ; 8590
    .word Menu_2_10, Menu_2_11, Menu_2_12, Menu_2_13                ; 8598
    .word Menu_2_14, Menu_2_15, Menu_2_16, Menu_2_17                ; 85A0
    .word Menu_2_18, Menu_2_19, Menu_2_1A, Menu_2_1B                ; 85A8
    .word Menu_2_1C, Menu_2_1D, Menu_2_1E, Menu_2_1F                ; 85B0
    .word Menu_2_20, Menu_2_21, Menu_2_22, Menu_2_23                ; 85B8
    .word Menu_2_24, Menu_2_25, Menu_2_26, Menu_2_27                ; 85C0
    .word Menu_2_28, Menu_2_29, Menu_2_2A, Menu_2_2B                ; 85C8
    .word Menu_2_2C, Menu_2_2D, Menu_2_2E, Menu_2_2F                ; 85D0
    .word Menu_2_30, Menu_2_31, Menu_2_32, Menu_2_33                ; 85D8
    .word Menu_2_34, Menu_2_35, Menu_2_36, Menu_2_37                ; 85E0
    .word Menu_2_38, Menu_2_39, Menu_2_3A, Menu_2_3B                ; 85E8
    .word Menu_2_3C, Menu_2_3D, Menu_2_3E, Menu_2_3F                ; 85F0
    .word Menu_2_40, Menu_2_41, Menu_2_42, Menu_2_43                ; 85F8
    .word Menu_2_44, Menu_2_45, Menu_2_46, Menu_2_47                ; 8600
    .word Menu_2_48, Menu_2_49, Menu_2_4A, Menu_2_4B                ; 8608
    .word Menu_2_4C, Menu_2_4D, Menu_2_4E, Menu_2_4F                ; 8610
    .word Menu_2_50, Menu_2_51, Menu_2_52, Menu_2_53                ; 8618
    .word Menu_2_54, Menu_2_55, Menu_2_56, Menu_2_57                ; 8620
    .word Menu_2_58, Menu_2_59, Menu_2_5A, Menu_2_5B                ; 8628
    .word Menu_2_5C, Menu_2_5D, Menu_2_5E, Menu_2_5F                ; 8630
    .word Menu_2_60, Menu_2_61, Menu_2_62, Menu_2_63                ; 8638
    .word Menu_2_64, Menu_2_65, Menu_2_66, Menu_2_67                ; 8640
    .word Menu_2_68, Menu_2_69, Menu_2_6A, Menu_2_6B                ; 8648
    .word Menu_2_6C, Menu_2_6D, Menu_2_6E, Menu_2_6F                ; 8650
    .word Menu_2_70, Menu_2_71, Menu_2_72, Menu_2_73                ; 8658
    .word Menu_2_74, Menu_2_75, Menu_2_76, Menu_2_77                ; 8660
    .word Menu_2_78, Menu_2_79, Menu_2_7A, Menu_2_7B                ; 8668
    .word Menu_2_7C, Menu_2_7D, Menu_2_7E, Menu_2_7F                ; 8670
    .word Menu_2_80                                                 ; 8678
Menu_2_00:
    .byte "None",$0D                                                ; 867A
    .byte $0A                                                       ; 867F
Menu_2_01:
    .byte "|Dragoon",$0D                                            ; 8680
    .byte $0A                                                       ; 8689
Menu_2_02:
    .byte "|Law",$0D                                                ; 868A
    .byte $0A                                                       ; 868F
Menu_2_03:
    .byte "|Light",$0D                                              ; 8690
    .byte $0A                                                       ; 8697
Menu_2_04:
    .byte "|Power",$0D                                              ; 8698
    .byte $0A                                                       ; 869F
Menu_2_05:
    .byte "|Hilltop",$0D                                            ; 86A0
    .byte $0A                                                       ; 86A9
Menu_2_06:
    .byte "|Midgard",$0D                                            ; 86AA
    .byte $0A                                                       ; 86B3
Menu_2_07:
    .byte "|Alloy",$0D                                              ; 86B4
    .byte $0A                                                       ; 86BB
Menu_2_08:
    .byte "|Chrono",$0D                                             ; 86BC
    .byte $0A                                                       ; 86C4
Menu_2_09:
    .byte "|Shaman",$0D                                             ; 86C5
    .byte $0A                                                       ; 86CD
Menu_2_0A:
    .byte "|Crush",$0D                                              ; 86CE
    .byte $0A                                                       ; 86D5
Menu_2_0B:
    .byte "|Death",$0D                                              ; 86D6
    .byte $0A                                                       ; 86DD
Menu_2_0C:
    .byte "|Valor",$0D                                              ; 86DE
    .byte $0A                                                       ; 86E5
Menu_2_0D:
    .byte "|Silver",$0D                                             ; 86E6
    .byte $0A                                                       ; 86EE
Menu_2_0E:
    .byte "|Gear",$0D                                               ; 86EF
    .byte $0A                                                       ; 86F5
Menu_2_0F:
    .byte "|Board",$0D                                              ; 86F6
    .byte $0A                                                       ; 86FD
Menu_2_10:
    .byte "|Defend",$0D                                             ; 86FE
    .byte $0A                                                       ; 8706
Menu_2_11:
    .byte "|Serpent",$0D                                            ; 8707
    .byte $0A                                                       ; 8710
Menu_2_12:
    .byte "|Knight",$0D                                             ; 8711
    .byte $0A                                                       ; 8719
Menu_2_13:
    .byte "|Demon",$0D                                              ; 871A
    .byte $0A                                                       ; 8721
Menu_2_14:
    .byte "|Ghost",$0D                                              ; 8722
    .byte $0A                                                       ; 8729
Menu_2_15:
    .byte "|Noble",$0D                                              ; 872A
    .byte $0A                                                       ; 8731
Menu_2_16:
    .byte "|Titan",$0D                                              ; 8732
    .byte $0A                                                       ; 8739
Menu_2_17:
    .byte "|Templar",$0D                                            ; 873A
    .byte $0A                                                       ; 8743
Menu_2_18:
    .byte "|Ice",$0D                                                ; 8744
    .byte $0A                                                       ; 8749
Menu_2_19:
    .byte "|Warlord",$0D                                            ; 874A
    .byte $0A                                                       ; 8753
Menu_2_1A:
    .byte "|Beast",$0D                                              ; 8754
    .byte $0A                                                       ; 875B
Menu_2_1B:
    .byte "|Evade",$0D                                              ; 875C
    .byte $0A                                                       ; 8763
Menu_2_1C:
    .byte "|Savage",$0D                                             ; 8764
    .byte $0A                                                       ; 876C
Menu_2_1D:
    .byte "|Pagoda",$0D                                             ; 876D
    .byte $0A                                                       ; 8775
Menu_2_1E:
    .byte "|Anneal",$0D                                             ; 8776
    .byte $0A                                                       ; 877E
Menu_2_1F:
    .byte "|Avenge",$0D                                             ; 877F
    .byte $0A                                                       ; 8787
Menu_2_20:
    .byte "|Pelt",$0D                                               ; 8788
    .byte $0A                                                       ; 878E
Menu_2_21:
    .byte "|Bone",$0D                                               ; 878F
    .byte $0A                                                       ; 8795
Menu_2_22:
    .byte "|Turtle",$0D                                             ; 8796
    .byte $0A                                                       ; 879E
Menu_2_23:
    .byte "|Lamell",$0D                                             ; 879F
    .byte $0A                                                       ; 87A7
Menu_2_24:
    .byte "|Mirage",$0D                                             ; 87A8
    .byte $0A                                                       ; 87B0
Menu_2_25:
    .byte "|Scale",$0D                                              ; 87B1
    .byte $0A                                                       ; 87B8
Menu_2_26:
    .byte "|BluDrgn",$0D                                            ; 87B9
    .byte $0A                                                       ; 87C2
Menu_2_27:
    .byte "|Green",$0D                                              ; 87C3
    .byte $0A                                                       ; 87CA
Menu_2_28:
    .byte "|Polishd",$0D                                            ; 87CB
    .byte $0A                                                       ; 87D4
Menu_2_29:
    .byte "|Marshal",$0D                                            ; 87D5
    .byte $0A                                                       ; 87DE
Menu_2_2A:
    .byte "|SoulEat",$0D                                            ; 87DF
    .byte $0A                                                       ; 87E8
Menu_2_2B:
    .byte "|Chain",$0D                                              ; 87E9
    .byte $0A                                                       ; 87F0
Menu_2_2C:
    .byte "|Frost",$0D                                              ; 87F1
    .byte $0A                                                       ; 87F8
Menu_2_2D:
    .byte "|Necro",$0D                                              ; 87F9
    .byte $0A                                                       ; 8800
Menu_2_2E:
    .byte "|Dream",$0D                                              ; 8801
    .byte $0A                                                       ; 8808
Menu_2_2F:
    .byte "|IronRib",$0D                                            ; 8809
    .byte $0A                                                       ; 8812
Menu_2_30:
    .byte "|Blood",$0D                                              ; 8813
    .byte $0A                                                       ; 881A
Menu_2_31:
    .byte "|Berserk",$0D                                            ; 881B
    .byte $0A                                                       ; 8824
Menu_2_32:
    .byte "|Argent",$0D                                             ; 8825
    .byte $0A                                                       ; 882D
Menu_2_33:
    .byte "|Rohan",$0D                                              ; 882E
    .byte $0A                                                       ; 8835
Menu_2_34:
    .byte "|Vampire",$0D                                            ; 8836
    .byte $0A                                                       ; 883F
Menu_2_35:
    .byte "|Bane",$0D                                               ; 8840
    .byte $0A                                                       ; 8846
Menu_2_36:
    .byte "|Leather",$0D                                            ; 8847
    .byte $0A                                                       ; 8850
Menu_2_37:
    .byte "|Lark",$0D                                               ; 8851
    .byte $0A                                                       ; 8857
Menu_2_38:
    .byte "|Pale",$0D                                               ; 8858
    .byte $0A                                                       ; 885E
Menu_2_39:
    .byte "|Dark",$0D                                               ; 885F
    .byte $0A                                                       ; 8865
Menu_2_3A:
    .byte "|Wolf",$0D                                               ; 8866
    .byte $0A                                                       ; 886C
Menu_2_3B:
    .byte "|Thunder",$0D                                            ; 886D
    .byte $0A                                                       ; 8876
Menu_2_3C:
    .byte "|Ordeal",$0D                                             ; 8877
    .byte $0A                                                       ; 887F
Menu_2_3D:
    .byte "|Sorcery",$0D                                            ; 8880
    .byte $0A                                                       ; 8889
Menu_2_3E:
    .byte "|Shroom",$0D                                             ; 888A
    .byte $0A                                                       ; 8892
Menu_2_3F:
    .byte "|Grave",$0D                                              ; 8893
    .byte $0A                                                       ; 889A
Menu_2_40:
    .byte "|Serene",$0D                                             ; 889B
    .byte $0A                                                       ; 88A3
Menu_2_41:
    .byte "|RawHide",$0D                                            ; 88A4
    .byte $0A                                                       ; 88AD
Menu_2_42:
    .byte "|Night",$0D                                              ; 88AE
    .byte $0A                                                       ; 88B5
Menu_2_43:
    .byte "|Wind",$0D                                               ; 88B6
    .byte $0A                                                       ; 88BC
Menu_2_44:
    .byte "|Feather",$0D                                            ; 88BD
    .byte $0A                                                       ; 88C6
Menu_2_45:
    .byte "|Star",$0D                                               ; 88C7
    .byte $0A                                                       ; 88CD
Menu_2_46:
    .byte "|Shadow",$0D                                             ; 88CE
    .byte $0A                                                       ; 88D6
Menu_2_47:
    .byte "|Heart",$0D                                              ; 88D7
    .byte $0A                                                       ; 88DE
Menu_2_48:
    .byte "|Gloom",$0D                                              ; 88DF
    .byte $0A                                                       ; 88E6
Menu_2_49:
    .byte "|Plumed",$0D                                             ; 88E7
    .byte $0A                                                       ; 88EF
Menu_2_4A:
    .byte "|Bear",$0D                                               ; 88F0
    .byte $0A                                                       ; 88F6
Menu_2_4B:
    .byte "}Wave",$0D                                               ; 88F7
    .byte $0A                                                       ; 88FD
Menu_2_4C:
    .byte "}Archaic",$0D                                            ; 88FE
    .byte $0A                                                       ; 8907
Menu_2_4D:
    .byte "}Master",$0D                                             ; 8908
    .byte $0A                                                       ; 8910
Menu_2_4E:
    .byte "}Wisdom",$0D                                             ; 8911
    .byte $0A                                                       ; 8919
Menu_2_4F:
    .byte "}Chiffon",$0D                                            ; 891A
    .byte $0A                                                       ; 8923
Menu_2_50:
    .byte "}Demon",$0D                                              ; 8924
    .byte $0A                                                       ; 892B
Menu_2_51:
    .byte "}Belief",$0D                                             ; 892C
    .byte $0A                                                       ; 8934
Menu_2_52:
    .byte "}Void",$0D                                               ; 8935
    .byte $0A                                                       ; 893B
Menu_2_53:
    .byte "}Prophet",$0D                                            ; 893C
    .byte $0A                                                       ; 8945
Menu_2_54:
    .byte "}Winter",$0D                                             ; 8946
    .byte $0A                                                       ; 894E
Menu_2_55:
    .byte "}Bone",$0D                                               ; 894F
    .byte $0A                                                       ; 8955
Menu_2_56:
    .byte "}Mist",$0D                                               ; 8956
    .byte $0A                                                       ; 895C
Menu_2_57:
    .byte "}Ice",$0D                                                ; 895D
    .byte $0A                                                       ; 8962
Menu_2_58:
    .byte "}Royal",$0D                                              ; 8963
    .byte $0A                                                       ; 896A
Menu_2_59:
    .byte "}Legion",$0D                                             ; 896B
    .byte $0A                                                       ; 8973
Menu_2_5A:
    .byte "}Piety",$0D                                              ; 8974
    .byte $0A                                                       ; 897B
Menu_2_5B:
    .byte "}Mind",$0D                                               ; 897C
    .byte $0A                                                       ; 8982
Menu_2_5C:
    .byte "}Eternal",$0D                                            ; 8983
    .byte $0A                                                       ; 898C
Menu_2_5D:
    .byte "}Courier",$0D                                            ; 898D
    .byte $0A                                                       ; 8996
Menu_2_5E:
    .byte "}Lunar",$0D                                              ; 8997
    .byte $0A                                                       ; 899E
Menu_2_5F:
    .byte "}Honor",$0D                                              ; 899F
    .byte $0A                                                       ; 89A6
Menu_2_60:
    .byte "}Elder",$0D                                              ; 89A7
    .byte $0A                                                       ; 89AE
Menu_2_61:
    .byte "}Vital",$0D                                              ; 89AF
    .byte $0A                                                       ; 89B6
Menu_2_62:
    .byte "}Thistle",$0D                                            ; 89B7
    .byte $0A                                                       ; 89C0
Menu_2_63:
    .byte "}Dusk",$0D                                               ; 89C1
    .byte $0A                                                       ; 89C7
Menu_2_64:
    .byte "}Dark",$0D                                               ; 89C8
    .byte $0A                                                       ; 89CE
Menu_2_65:
    .byte "}White",$0D                                              ; 89CF
    .byte $0A                                                       ; 89D6
Menu_2_66:
    .byte "}Warm",$0D                                               ; 89D7
    .byte $0A                                                       ; 89DD
Menu_2_67:
    .byte "}Sheet",$0D                                              ; 89DE
    .byte $0A                                                       ; 89E5
Menu_2_68:
    .byte "}Color",$0D                                              ; 89E6
    .byte $0A                                                       ; 89ED
Menu_2_69:
    .byte "}Red",$0D                                                ; 89EE
    .byte $0A                                                       ; 89F3
Menu_2_6A:
    .byte "}Snow",$0D                                               ; 89F4
    .byte $0A                                                       ; 89FA
Menu_2_6B:
    .byte "}Cloth",$0D                                              ; 89FB
    .byte $0A                                                       ; 8A02
Menu_2_6C:
    .byte "}Woven",$0D                                              ; 8A03
    .byte $0A                                                       ; 8A0A
Menu_2_6D:
    .byte "}Dressy",$0D                                             ; 8A0B
    .byte $0A                                                       ; 8A13
Menu_2_6E:
    .byte "}Linen",$0D                                              ; 8A14
    .byte $0A                                                       ; 8A1B
Menu_2_6F:
    .byte "}Ragged",$0D                                             ; 8A1C
    .byte $0A                                                       ; 8A24
Menu_2_70:
    .byte "}Plain",$0D                                              ; 8A25
    .byte $0A                                                       ; 8A2C
Menu_2_71:
    .byte "}Burning",$0D                                            ; 8A2D
    .byte $0A                                                       ; 8A36
Menu_2_72:
    .byte "}Soft",$0D                                               ; 8A37
    .byte $0A                                                       ; 8A3D
Menu_2_73:
    .byte "}Silk",$0D                                               ; 8A3E
    .byte $0A                                                       ; 8A44
Menu_2_74:
    .byte "}Dual",$0D                                               ; 8A45
    .byte $0A                                                       ; 8A4B
Menu_2_75:
    .byte "}Student",$0D                                            ; 8A4C
    .byte $0A                                                       ; 8A55
Menu_2_76:
    .byte "}Wizard",$0D                                             ; 8A56
    .byte $0A                                                       ; 8A5E
Menu_2_77:
    .byte "}Knitted",$0D                                            ; 8A5F
    .byte $0A                                                       ; 8A68
Menu_2_78:
    .byte "}Flaxen",$0D                                             ; 8A69
    .byte $0A                                                       ; 8A71
Menu_2_79:
    .byte "}Web",$0D                                                ; 8A72
    .byte $0A                                                       ; 8A77
Menu_2_7A:
    .byte "}Twill",$0D                                              ; 8A78
    .byte $0A                                                       ; 8A7F
Menu_2_7B:
    .byte "}Monk",$0D                                               ; 8A80
    .byte $0A                                                       ; 8A86
Menu_2_7C:
    .byte "}Cotton",$0D                                             ; 8A87
    .byte $0A                                                       ; 8A8F
Menu_2_7D:
    .byte "}Canvas",$0D                                             ; 8A90
    .byte $0A                                                       ; 8A98
Menu_2_7E:
    .byte "}Apprent",$0D                                            ; 8A99
    .byte $0A                                                       ; 8AA2
Menu_2_7F:
    .byte "}Novice",$0D                                             ; 8AA3
    .byte $0A                                                       ; 8AAB
Menu_2_80:
    .byte "}Scholar",$0D                                            ; 8AAC
    .byte $0A,$FF,$FF                                               ; 8AB5
MenuTable_3:
    .word Menu_3_00, Menu_3_01, Menu_3_02, Menu_3_03                ; 8AB8
    .word Menu_3_04, Menu_3_05, Menu_3_06, Menu_3_07                ; 8AC0
    .word Menu_3_08, Menu_3_09, Menu_3_0A, Menu_3_0B                ; 8AC8
    .word Menu_3_0C, Menu_3_0D, Menu_3_0E, Menu_3_0F                ; 8AD0
    .word Menu_3_10, Menu_3_11, Menu_3_12, Menu_3_13                ; 8AD8
    .word Menu_3_14, Menu_3_15, Menu_3_16, Menu_3_17                ; 8AE0
    .word Menu_3_18, Menu_3_19, Menu_3_1A, Menu_3_1B                ; 8AE8
    .word Menu_3_1C, Menu_3_1D, Menu_3_1E, Menu_3_1F                ; 8AF0
    .word Menu_3_20, Menu_3_21, Menu_3_22, Menu_3_23                ; 8AF8
    .word Menu_3_24, Menu_3_25, Menu_3_26, Menu_3_27                ; 8B00
    .word Menu_3_28, Menu_3_29, Menu_3_2A, Menu_3_2B                ; 8B08
    .word Menu_3_2C, Menu_3_2D, Menu_3_2E, Menu_3_2F                ; 8B10
    .word Menu_3_30, Menu_3_31, Menu_3_32, Menu_3_33                ; 8B18
    .word Menu_3_34, Menu_3_35, Menu_3_36, Menu_3_37                ; 8B20
    .word Menu_3_38, Menu_3_39, Menu_3_3A, Menu_3_3B                ; 8B28
    .word Menu_3_3C, Menu_3_3D, Menu_3_3E, Menu_3_3F                ; 8B30
    .word Menu_3_40, Menu_3_41, Menu_3_42, Menu_3_43                ; 8B38
    .word Menu_3_44, Menu_3_45, Menu_3_46, Menu_3_47                ; 8B40
    .word Menu_3_48, Menu_3_49, Menu_3_4A, Menu_3_4B                ; 8B48
    .word Menu_3_4C, Menu_3_4D, Menu_3_4E, Menu_3_4F                ; 8B50
    .word Menu_3_50, Menu_3_51, Menu_3_52, Menu_3_53                ; 8B58
    .word Menu_3_54, Menu_3_55, Menu_3_56, Menu_3_57                ; 8B60
    .word Menu_3_58, Menu_3_59, Menu_3_5A, Menu_3_5B                ; 8B68
    .word Menu_3_5C, Menu_3_5D, Menu_3_5E, Menu_3_5F                ; 8B70
    .word Menu_3_60, Menu_3_61, Menu_3_62, Menu_3_63                ; 8B78
    .word Menu_3_64, Menu_3_65, Menu_3_66, Menu_3_67                ; 8B80
    .word Menu_3_68, Menu_3_69                                      ; 8B88
Menu_3_00:
    .byte "None",$0D                                                ; 8B8C
    .byte $0A                                                       ; 8B91
Menu_3_01:
    .byte "~Cloud",$0D                                              ; 8B92
    .byte $0A                                                       ; 8B99
Menu_3_02:
    .byte "~Arson",$0D                                              ; 8B9A
    .byte $0A                                                       ; 8BA1
Menu_3_03:
    .byte "~Law",$0D                                                ; 8BA2
    .byte $0A                                                       ; 8BA7
Menu_3_04:
    .byte "~Chitin",$0D                                             ; 8BA8
    .byte $0A                                                       ; 8BB0
Menu_3_05:
    .byte "~Light",$0D                                              ; 8BB1
    .byte $0A                                                       ; 8BB8
Menu_3_06:
    .byte "~Puppet",$0D                                             ; 8BB9
    .byte $0A                                                       ; 8BC1
Menu_3_07:
    .byte "~Winged",$0D                                             ; 8BC2
    .byte $0A                                                       ; 8BCA
Menu_3_08:
    .byte "~Silver",$0D                                             ; 8BCB
    .byte $0A                                                       ; 8BD3
Menu_3_09:
    .byte "~Eternal",$0D                                            ; 8BD4
    .byte $0A                                                       ; 8BDD
Menu_3_0A:
    .byte "~Valor",$0D                                              ; 8BDE
    .byte $0A                                                       ; 8BE5
Menu_3_0B:
    .byte "~Elemnt",$0D                                             ; 8BE6
    .byte $0A                                                       ; 8BEE
Menu_3_0C:
    .byte "~Wrath",$0D                                              ; 8BEF
    .byte $0A                                                       ; 8BF6
Menu_3_0D:
    .byte "~Command",$0D                                            ; 8BF7
    .byte $0A                                                       ; 8C00
Menu_3_0E:
    .byte "~Emblem",$0D                                             ; 8C01
    .byte $0A                                                       ; 8C09
Menu_3_0F:
    .byte "~Halite",$0D                                             ; 8C0A
    .byte $0A                                                       ; 8C12
Menu_3_10:
    .byte "~Envoy",$0D                                              ; 8C13
    .byte $0A                                                       ; 8C1A
Menu_3_11:
    .byte "~Easy",$0D                                               ; 8C1B
    .byte $0A                                                       ; 8C21
Menu_3_12:
    .byte "~Defiant",$0D                                            ; 8C22
    .byte $0A                                                       ; 8C2B
Menu_3_13:
    .byte "~General",$0D                                            ; 8C2C
    .byte $0A                                                       ; 8C35
Menu_3_14:
    .byte "~Valued",$0D                                             ; 8C36
    .byte $0A                                                       ; 8C3E
Menu_3_15:
    .byte "~Destryr",$0D                                            ; 8C3F
    .byte $0A                                                       ; 8C48
Menu_3_16:
    .byte "~Fire",$0D                                               ; 8C49
    .byte $0A                                                       ; 8C4F
Menu_3_17:
    .byte "~Dream",$0D                                              ; 8C50
    .byte $0A                                                       ; 8C57
Menu_3_18:
    .byte "~Dual",$0D                                               ; 8C58
    .byte $0A                                                       ; 8C5E
Menu_3_19:
    .byte "~Vortex",$0D                                             ; 8C5F
    .byte $0A                                                       ; 8C67
Menu_3_1A:
    .byte "~Crescnt",$0D                                            ; 8C68
    .byte $0A                                                       ; 8C71
Menu_3_1B:
    .byte "~Wind",$0D                                               ; 8C72
    .byte $0A                                                       ; 8C78
Menu_3_1C:
    .byte "~Miracle",$0D                                            ; 8C79
    .byte $0A                                                       ; 8C82
Menu_3_1D:
    .byte "~Color",$0D                                              ; 8C83
    .byte $0A                                                       ; 8C8A
Menu_3_1E:
    .byte "~Scute",$0D                                              ; 8C8B
    .byte $0A                                                       ; 8C92
Menu_3_1F:
    .byte "~Heavy",$0D                                              ; 8C93
    .byte $0A                                                       ; 8C9A
Menu_3_20:
    .byte "~Strong",$0D                                             ; 8C9B
    .byte $0A                                                       ; 8CA3
Menu_3_21:
    .byte "~Bright",$0D                                             ; 8CA4
    .byte $0A                                                       ; 8CAC
Menu_3_22:
    .byte "~Bear",$0D                                               ; 8CAD
    .byte $0A                                                       ; 8CB3
Menu_3_23:
    .byte "~Mail",$0D                                               ; 8CB4
    .byte $0A                                                       ; 8CBA
Menu_3_24:
    .byte "~Scale",$0D                                              ; 8CBB
    .byte $0A                                                       ; 8CC2
Menu_3_25:
    .byte "~Loose",$0D                                              ; 8CC3
    .byte $0A                                                       ; 8CCA
Menu_3_26:
    .byte "~Chain",$0D                                              ; 8CCB
    .byte $0A                                                       ; 8CD2
Menu_3_27:
    .byte "~Control",$0D                                            ; 8CD3
    .byte $0A                                                       ; 8CDC
Menu_3_28:
    .byte "~Connor",$0D                                             ; 8CDD
    .byte $0A                                                       ; 8CE5
Menu_3_29:
    .byte "~Bane",$0D                                               ; 8CE6
    .byte $0A                                                       ; 8CEC
Menu_3_2A:
    .byte "~Killer",$0D                                             ; 8CED
    .byte $0A                                                       ; 8CF5
Menu_3_2B:
    .byte "~World",$0D                                              ; 8CF6
    .byte $0A                                                       ; 8CFD
Menu_3_2C:
    .byte "~Wanton",$0D                                             ; 8CFE
    .byte $0A                                                       ; 8D06
Menu_3_2D:
    .byte "~Aeolus",$0D                                             ; 8D07
    .byte $0A                                                       ; 8D0F
Menu_3_2E:
    .byte "~Ghost",$0D                                              ; 8D10
    .byte $0A                                                       ; 8D17
Menu_3_2F:
    .byte "~Canine",$0D                                             ; 8D18
    .byte $0A                                                       ; 8D20
Menu_3_30:
    .byte "~Kensei",$0D                                             ; 8D21
    .byte $0A                                                       ; 8D29
Menu_3_31:
    .byte "~Raptor",$0D                                             ; 8D2A
    .byte $0A                                                       ; 8D32
Menu_3_32:
    .byte "~Baptist",$0D                                            ; 8D33
    .byte $0A                                                       ; 8D3C
Menu_3_33:
    .byte "~Slayer",$0D                                             ; 8D3D
    .byte $0A                                                       ; 8D45
Menu_3_34:
    .byte "~Thunder",$0D                                            ; 8D46
    .byte $0A                                                       ; 8D4F
Menu_3_35:
    .byte "~Travel",$0D                                             ; 8D50
    .byte $0A                                                       ; 8D58
Menu_3_36:
    .byte "~Voodoo",$0D                                             ; 8D59
    .byte $0A                                                       ; 8D61
Menu_3_37:
    .byte "~Lamell",$0D                                             ; 8D62
    .byte $0A                                                       ; 8D6A
Menu_3_38:
    .byte "~Fate",$0D                                               ; 8D6B
    .byte $0A                                                       ; 8D71
Menu_3_39:
    .byte "~Lizard",$0D                                             ; 8D72
    .byte $0A                                                       ; 8D7A
Menu_3_3A:
    .byte "~Moss",$0D                                               ; 8D7B
    .byte $0A                                                       ; 8D81
Menu_3_3B:
    .byte "~Shadow",$0D                                             ; 8D82
    .byte $0A                                                       ; 8D8A
Menu_3_3C:
    .byte "~Kuma",$0D                                               ; 8D8B
    .byte $0A                                                       ; 8D91
Menu_3_3D:
    .byte "~War",$0D                                                ; 8D92
    .byte $0A                                                       ; 8D97
Menu_3_3E:
    .byte "~Bristle",$0D                                            ; 8D98
    .byte $0A                                                       ; 8DA1
Menu_3_3F:
    .byte "~Archaic",$0D                                            ; 8DA2
    .byte $0A                                                       ; 8DAB
Menu_3_40:
    .byte "~Demon",$0D                                              ; 8DAC
    .byte $0A                                                       ; 8DB3
Menu_3_41:
    .byte "~Mana",$0D                                               ; 8DB4
    .byte $0A                                                       ; 8DBA
Menu_3_42:
    .byte "~Storm",$0D                                              ; 8DBB
    .byte $0A                                                       ; 8DC2
Menu_3_43:
    .byte "~Magic",$0D                                              ; 8DC3
    .byte $0A                                                       ; 8DCA
Menu_3_44:
    .byte "~Prophet",$0D                                            ; 8DCB
    .byte $0A                                                       ; 8DD4
Menu_3_45:
    .byte "~Mare",$0D                                               ; 8DD5
    .byte $0A                                                       ; 8DDB
Menu_3_46:
    .byte "~Acclaim",$0D                                            ; 8DDC
    .byte $0A                                                       ; 8DE5
Menu_3_47:
    .byte "~Valley",$0D                                             ; 8DE6
    .byte $0A                                                       ; 8DEE
Menu_3_48:
    .byte "~Ashen",$0D                                              ; 8DEF
    .byte $0A                                                       ; 8DF6
Menu_3_49:
    .byte "~Hope",$0D                                               ; 8DF7
    .byte $0A                                                       ; 8DFD
Menu_3_4A:
    .byte "~Mist",$0D                                               ; 8DFE
    .byte $0A                                                       ; 8E04
Menu_3_4B:
    .byte "~Binding",$0D                                            ; 8E05
    .byte $0A                                                       ; 8E0E
Menu_3_4C:
    .byte "~Barren",$0D                                             ; 8E0F
    .byte $0A                                                       ; 8E17
Menu_3_4D:
    .byte "~Cleric",$0D                                             ; 8E18
    .byte $0A                                                       ; 8E20
Menu_3_4E:
    .byte "~Fang",$0D                                               ; 8E21
    .byte $0A                                                       ; 8E27
Menu_3_4F:
    .byte "~Devout",$0D                                             ; 8E28
    .byte $0A                                                       ; 8E30
Menu_3_50:
    .byte "~Sacred",$0D                                             ; 8E31
    .byte $0A                                                       ; 8E39
Menu_3_51:
    .byte "~Stone",$0D                                              ; 8E3A
    .byte $0A                                                       ; 8E41
Menu_3_52:
    .byte "~Sky",$0D                                                ; 8E42
    .byte $0A                                                       ; 8E47
Menu_3_53:
    .byte "~Mage",$0D                                               ; 8E48
    .byte $0A                                                       ; 8E4E
Menu_3_54:
    .byte "~Vampire",$0D                                            ; 8E4F
    .byte $0A                                                       ; 8E58
Menu_3_55:
    .byte "~Courier",$0D                                            ; 8E59
    .byte $0A                                                       ; 8E62
Menu_3_56:
    .byte "~Rain",$0D                                               ; 8E63
    .byte $0A                                                       ; 8E69
Menu_3_57:
    .byte "~Lunar",$0D                                              ; 8E6A
    .byte $0A                                                       ; 8E71
Menu_3_58:
    .byte "~Natural",$0D                                            ; 8E72
    .byte $0A                                                       ; 8E7B
Menu_3_59:
    .byte "~Sheet",$0D                                              ; 8E7C
    .byte $0A                                                       ; 8E83
Menu_3_5A:
    .byte "~Red",$0D                                                ; 8E84
    .byte $0A                                                       ; 8E89
Menu_3_5B:
    .byte "~Thick",$0D                                              ; 8E8A
    .byte $0A                                                       ; 8E91
Menu_3_5C:
    .byte "~Woven",$0D                                              ; 8E92
    .byte $0A                                                       ; 8E99
Menu_3_5D:
    .byte "~Flaxen",$0D                                             ; 8E9A
    .byte $0A                                                       ; 8EA2
Menu_3_5E:
    .byte "~Firm",$0D                                               ; 8EA3
    .byte $0A                                                       ; 8EA9
Menu_3_5F:
    .byte "~Dressy",$0D                                             ; 8EAA
    .byte $0A                                                       ; 8EB2
Menu_3_60:
    .byte "~Ragged",$0D                                             ; 8EB3
    .byte $0A                                                       ; 8EBB
Menu_3_61:
    .byte "~Broken",$0D                                             ; 8EBC
    .byte $0A                                                       ; 8EC4
Menu_3_62:
    .byte "~Hunting",$0D                                            ; 8EC5
    .byte $0A                                                       ; 8ECE
Menu_3_63:
    .byte "~Novice",$0D                                             ; 8ECF
    .byte $0A                                                       ; 8ED7
Menu_3_64:
    .byte "~Assasin",$0D                                            ; 8ED8
    .byte $0A                                                       ; 8EE1
Menu_3_65:
    .byte "~Thief",$0D                                              ; 8EE2
    .byte $0A                                                       ; 8EE9
Menu_3_66:
    .byte "~Cotton",$0D                                             ; 8EEA
    .byte $0A                                                       ; 8EF2
Menu_3_67:
    .byte "~Servant",$0D                                            ; 8EF3
    .byte $0A                                                       ; 8EFC
Menu_3_68:
    .byte "~Monk",$0D                                               ; 8EFD
    .byte $0A                                                       ; 8F03
Menu_3_69:
    .byte "~Recruit",$0D                                            ; 8F04
    .byte $0A,$FF,$FF                                               ; 8F0D
MenuTable_4:
    .word Menu_4_00, Menu_4_01, Menu_4_02, Menu_4_03                ; 8F10
    .word Menu_4_04, Menu_4_05, Menu_4_06, Menu_4_07                ; 8F18
    .word Menu_4_08, Menu_4_09, Menu_4_0A, Menu_4_0B                ; 8F20
    .word Menu_4_0C, Menu_4_0D, Menu_4_0E, Menu_4_0F                ; 8F28
    .word Menu_4_10, Menu_4_11, Menu_4_12, Menu_4_13                ; 8F30
    .word Menu_4_14, Menu_4_15, Menu_4_16, Menu_4_17                ; 8F38
    .word Menu_4_18, Menu_4_19, Menu_4_1A, Menu_4_1B                ; 8F40
    .word Menu_4_1C, Menu_4_1D, Menu_4_1E, Menu_4_1F                ; 8F48
    .word Menu_4_20, Menu_4_21, Menu_4_22, Menu_4_23                ; 8F50
    .word Menu_4_24, Menu_4_25, Menu_4_26, Menu_4_27                ; 8F58
    .word Menu_4_28, Menu_4_29, Menu_4_2A, Menu_4_2B                ; 8F60
    .word Menu_4_2C, Menu_4_2D, Menu_4_2E, Menu_4_2F                ; 8F68
    .word Menu_4_30, Menu_4_31, Menu_4_32, Menu_4_33                ; 8F70
    .word Menu_4_34, Menu_4_35, Menu_4_36, Menu_4_37                ; 8F78
    .word Menu_4_38, Menu_4_39, Menu_4_3A                           ; 8F80
Menu_4_00:
    .byte "None",$0D                                                ; 8F86
    .byte $0A                                                       ; 8F8B
Menu_4_01:
    .byte $7F,"Blessed",$0D                                         ; 8F8C
    .byte $0A                                                       ; 8F95
Menu_4_02:
    .byte $7F,"Change",$0D                                          ; 8F96
    .byte $0A                                                       ; 8F9E
Menu_4_03:
    .byte $7F,"Hide",$0D                                            ; 8F9F
    .byte $0A                                                       ; 8FA5
Menu_4_04:
    .byte $7F,"Strong",$0D                                          ; 8FA6
    .byte $0A                                                       ; 8FAE
Menu_4_05:
    .byte $7F,"Eclipse",$0D                                         ; 8FAF
    .byte $0A                                                       ; 8FB8
Menu_4_06:
    .byte $7F,"Barrier",$0D                                         ; 8FB9
    .byte $0A                                                       ; 8FC2
Menu_4_07:
    .byte $7F,"Harmony",$0D                                         ; 8FC3
    .byte $0A                                                       ; 8FCC
Menu_4_08:
    .byte $7F,"Pulse",$0D                                           ; 8FCD
    .byte $0A                                                       ; 8FD4
Menu_4_09:
    .byte $7F,"Sentry",$0D                                          ; 8FD5
    .byte $0A                                                       ; 8FDD
Menu_4_0A:
    .byte $7F,"Guard",$0D                                           ; 8FDE
    .byte $0A                                                       ; 8FE5
Menu_4_0B:
    .byte $7F,"Oracle",$0D                                          ; 8FE6
    .byte $0A                                                       ; 8FEE
Menu_4_0C:
    .byte $7F,"Statue",$0D                                          ; 8FEF
    .byte $0A                                                       ; 8FF7
Menu_4_0D:
    .byte $7F,"Frost",$0D                                           ; 8FF8
    .byte $0A                                                       ; 8FFF
Menu_4_0E:
    .byte $7F,"Redmoon",$0D                                         ; 9000
    .byte $0A                                                       ; 9009
Menu_4_0F:
    .byte $7F,"Spirit",$0D                                          ; 900A
    .byte $0A                                                       ; 9012
Menu_4_10:
    .byte $7F,"Roland",$0D                                          ; 9013
    .byte $0A                                                       ; 901B
Menu_4_11:
    .byte $7F,"Flame",$0D                                           ; 901C
    .byte $0A                                                       ; 9023
Menu_4_12:
    .byte $7F,"Noble",$0D                                           ; 9024
    .byte $0A                                                       ; 902B
Menu_4_13:
    .byte $7F,"Mirage",$0D                                          ; 902C
    .byte $0A                                                       ; 9034
Menu_4_14:
    .byte $7F,"Royal",$0D                                           ; 9035
    .byte $0A                                                       ; 903C
Menu_4_15:
    .byte $7F,"Pyro",$0D                                            ; 903D
    .byte $0A                                                       ; 9043
Menu_4_16:
    .byte $7F,"Flame",$0D                                           ; 9044
    .byte $0A                                                       ; 904B
Menu_4_17:
    .byte $7F,"Blaze",$0D                                           ; 904C
    .byte $0A                                                       ; 9053
Menu_4_18:
    .byte $7F,"Wooden",$0D                                          ; 9054
    .byte $0A                                                       ; 905C
Menu_4_19:
    .byte $7F,"Tiger",$0D                                           ; 905D
    .byte $0A                                                       ; 9064
Menu_4_1A:
    .byte $7F,"Sarge",$0D                                           ; 9065
    .byte $0A                                                       ; 906C
Menu_4_1B:
    .byte $7F,"Warm",$0D                                            ; 906D
    .byte $0A                                                       ; 9073
Menu_4_1C:
    .byte $7F,"Thin",$0D                                            ; 9074
    .byte $0A                                                       ; 907A
Menu_4_1D:
    .byte $7F,"Woven",$0D                                           ; 907B
    .byte $0A                                                       ; 9082
Menu_4_1E:
    .byte $7F,"Grunt",$0D                                           ; 9083
    .byte $0A                                                       ; 908A
Menu_4_1F:
    .byte $7F,"Demon",$0D                                           ; 908B
    .byte $0A                                                       ; 9092
Menu_4_20:
    .byte $7F,"Cortex",$0D                                          ; 9093
    .byte $0A                                                       ; 909B
Menu_4_21:
    .byte $7F,"Mage",$0D                                            ; 909C
    .byte $0A                                                       ; 90A2
Menu_4_22:
    .byte $7F,"Simple",$0D                                          ; 90A3
    .byte $0A                                                       ; 90AB
Menu_4_23:
    .byte $7F,"Emblem",$0D                                          ; 90AC
    .byte $0A                                                       ; 90B4
Menu_4_24:
    .byte $7F,"Troop",$0D                                           ; 90B5
    .byte $0A                                                       ; 90BC
Menu_4_25:
    .byte $7F,"Lore",$0D                                            ; 90BD
    .byte $0A                                                       ; 90C3
Menu_4_26:
    .byte $7F,"Militry",$0D                                         ; 90C4
    .byte $0A                                                       ; 90CD
Menu_4_27:
    .byte $7F,"Soldier",$0D                                         ; 90CE
    .byte $0A                                                       ; 90D7
Menu_4_28:
    .byte $7F,"Wave",$0D                                            ; 90D8
    .byte $0A                                                       ; 90DE
Menu_4_29:
    .byte $7F,"Spun",$0D                                            ; 90DF
    .byte $0A                                                       ; 90E5
Menu_4_2A:
    .byte $7F,"Worn",$0D                                            ; 90E6
    .byte $0A                                                       ; 90EC
Menu_4_2B:
    .byte $7F,"Torn",$0D                                            ; 90ED
    .byte $0A                                                       ; 90F3
Menu_4_2C:
    .byte $7F,"Daylit",$0D                                          ; 90F4
    .byte $0A                                                       ; 90FC
Menu_4_2D:
    .byte $7F,"Mount",$0D                                           ; 90FD
    .byte $0A                                                       ; 9104
Menu_4_2E:
    .byte $7F,"Work",$0D                                            ; 9105
    .byte $0A                                                       ; 910B
Menu_4_2F:
    .byte $7F,"Reed",$0D                                            ; 910C
    .byte $0A                                                       ; 9112
Menu_4_30:
    .byte $7F,"Hunting",$0D                                         ; 9113
    .byte $0A                                                       ; 911C
Menu_4_31:
    .byte $7F,"Natural",$0D                                         ; 911D
    .byte $0A                                                       ; 9126
Menu_4_32:
    .byte $7F,"Native",$0D                                          ; 9127
    .byte $0A                                                       ; 912F
Menu_4_33:
    .byte $7F,"Snow",$0D                                            ; 9130
    .byte $0A                                                       ; 9136
Menu_4_34:
    .byte $7F,"Wool",$0D                                            ; 9137
    .byte $0A                                                       ; 913D
Menu_4_35:
    .byte $7F,"Flaxen",$0D                                          ; 913E
    .byte $0A                                                       ; 9146
Menu_4_36:
    .byte $7F,"Primal",$0D                                          ; 9147
    .byte $0A                                                       ; 914F
Menu_4_37:
    .byte $7F,"Scale",$0D                                           ; 9150
    .byte $0A                                                       ; 9157
Menu_4_38:
    .byte $7F,"Canvas",$0D                                          ; 9158
    .byte $0A                                                       ; 9160
Menu_4_39:
    .byte $7F,"Ancient",$0D                                         ; 9161
    .byte $0A                                                       ; 916A
Menu_4_3A:
    .byte $7F,"Lowly",$0D                                           ; 916B
    .byte $0A,$FF,$FF                                               ; 9172
MenuTable_5:
    .word Menu_5_00, Menu_5_01, Menu_5_02, Menu_5_03                ; 9175
    .word Menu_5_04, Menu_5_05, Menu_5_06, Menu_5_07                ; 917D
    .word Menu_5_08, Menu_5_09, Menu_5_0A, Menu_5_0B                ; 9185
    .word Menu_5_0C, Menu_5_0D, Menu_5_0E, Menu_5_0F                ; 918D
    .word Menu_5_10, Menu_5_11, Menu_5_12, Menu_5_13                ; 9195
    .word Menu_5_14, Menu_5_15, Menu_5_16, Menu_5_17                ; 919D
    .word Menu_5_18, Menu_5_19, Menu_5_1A, Menu_5_1B                ; 91A5
    .word Menu_5_1C, Menu_5_1D, Menu_5_1E, Menu_5_1F                ; 91AD
    .word Menu_5_20, Menu_5_21, Menu_5_22, Menu_5_23                ; 91B5
    .word Menu_5_24, Menu_5_25, Menu_5_26, Menu_5_27                ; 91BD
    .word Menu_5_28, Menu_5_29, Menu_5_2A, Menu_5_2B                ; 91C5
    .word Menu_5_2C, Menu_5_2D, Menu_5_2E, Menu_5_2F                ; 91CD
    .word Menu_5_30, Menu_5_31, Menu_5_32, Menu_5_33                ; 91D5
    .word Menu_5_34, Menu_5_35, Menu_5_36, Menu_5_37                ; 91DD
    .word Menu_5_38, Menu_5_39, Menu_5_3A, Menu_5_3B                ; 91E5
    .word Menu_5_3C, Menu_5_3D, Menu_5_3E, Menu_5_3F                ; 91ED
    .word Menu_5_40, Menu_5_41, Menu_5_42, Menu_5_43                ; 91F5
    .word Menu_5_44, Menu_5_45, Menu_5_46, Menu_5_47                ; 91FD
    .word Menu_5_48, Menu_5_49, Menu_5_4A, Menu_5_4B                ; 9205
    .word Menu_5_4C, Menu_5_4D, Menu_5_4E, Menu_5_4F                ; 920D
    .word Menu_5_50, Menu_5_51, Menu_5_52, Menu_5_53                ; 9215
    .word Menu_5_54, Menu_5_55, Menu_5_56, Menu_5_57                ; 921D
    .word Menu_5_58, Menu_5_59, Menu_5_5A, Menu_5_5B                ; 9225
    .word Menu_5_5C, Menu_5_5D, Menu_5_5E, Menu_5_5F                ; 922D
    .word Menu_5_60, Menu_5_61, Menu_5_62, Menu_5_63                ; 9235
    .word Menu_5_64                                                 ; 923D
Menu_5_00:
    .byte "None",$0D                                                ; 923F
    .byte $0A                                                       ; 9244
Menu_5_01:
    .byte $80,"Buster",$0D                                          ; 9245
    .byte $0A                                                       ; 924D
Menu_5_02:
    .byte $80,"Mythril",$0D                                         ; 924E
    .byte $0A                                                       ; 9257
Menu_5_03:
    .byte $80,"Hard",$0D                                            ; 9258
    .byte $0A                                                       ; 925E
Menu_5_04:
    .byte $80,"Butrfly",$0D                                         ; 925F
    .byte $0A                                                       ; 9268
Menu_5_05:
    .byte $80,"Enhance",$0D                                         ; 9269
    .byte $0A                                                       ; 9272
Menu_5_06:
    .byte $80,"Organic",$0D                                         ; 9273
    .byte $0A                                                       ; 927C
Menu_5_07:
    .byte $80,"Crystal",$0D                                         ; 927D
    .byte $0A                                                       ; 9286
Menu_5_08:
    .byte $80,"Force",$0D                                           ; 9287
    .byte $0A                                                       ; 928E
Menu_5_09:
    .byte $80,"Rune",$0D                                            ; 928F
    .byte $0A                                                       ; 9295
Menu_5_0A:
    .byte $80,"Murasam",$0D                                         ; 9296
    .byte $0A                                                       ; 929F
Menu_5_0B:
    .byte $80,"Nailbat",$0D                                         ; 92A0
    .byte $0A                                                       ; 92A9
Menu_5_0C:
    .byte $80,"Yoshiyu",$0D                                         ; 92AA
    .byte $0A                                                       ; 92B3
Menu_5_0D:
    .byte $80,"Apocaly",$0D                                         ; 92B4
    .byte $0A                                                       ; 92BD
Menu_5_0E:
    .byte $80,"Heaven",$0D                                          ; 92BE
    .byte $0A                                                       ; 92C6
Menu_5_0F:
    .byte $80,"Ragnrok",$0D                                         ; 92C7
    .byte $0A                                                       ; 92D0
Menu_5_10:
    .byte $80,"Ultima",$0D                                          ; 92D1
    .byte $0A                                                       ; 92D9
Menu_5_11:
    .byte $81,"Gatling",$0D                                         ; 92DA
    .byte $0A                                                       ; 92E3
Menu_5_12:
    .byte $81,"Assault",$0D                                         ; 92E4
    .byte $0A                                                       ; 92ED
Menu_5_13:
    .byte $81,"Cannon",$0D                                          ; 92EE
    .byte $0A                                                       ; 92F6
Menu_5_14:
    .byte $81,"Atomic",$0D                                          ; 92F7
    .byte $0A                                                       ; 92FF
Menu_5_15:
    .byte $81,"HVulcan",$0D                                         ; 9300
    .byte $0A                                                       ; 9309
Menu_5_16:
    .byte $81,"ChainSw",$0D                                         ; 930A
    .byte $0A                                                       ; 9313
Menu_5_17:
    .byte $81,"MicroLS",$0D                                         ; 9314
    .byte $0A                                                       ; 931D
Menu_5_18:
    .byte $81,"AM",$0D                                              ; 931E
    .byte $0A                                                       ; 9322
Menu_5_19:
    .byte $81,"Machine",$0D                                         ; 9323
    .byte $0A                                                       ; 932C
Menu_5_1A:
    .byte $81,"Drill",$0D                                           ; 932D
    .byte $0A                                                       ; 9334
Menu_5_1B:
    .byte $81,"Bazooka",$0D                                         ; 9335
    .byte $0A                                                       ; 933E
Menu_5_1C:
    .byte $81,"Rocket",$0D                                          ; 933F
    .byte $0A                                                       ; 9347
Menu_5_1D:
    .byte $81,"Launchr",$0D                                         ; 9348
    .byte $0A                                                       ; 9351
Menu_5_1E:
    .byte $81,"Pile",$0D                                            ; 9352
    .byte $0A                                                       ; 9358
Menu_5_1F:
    .byte $81,"MaxRay",$0D                                          ; 9359
    .byte $0A                                                       ; 9361
Menu_5_20:
    .byte $81,"MScore",$0D                                          ; 9362
    .byte $0A                                                       ; 936A
Menu_5_21:
    .byte $82,"Leather",$0D                                         ; 936B
    .byte $0A                                                       ; 9374
Menu_5_22:
    .byte $82,"Metal",$0D                                           ; 9375
    .byte $0A                                                       ; 937C
Menu_5_23:
    .byte $82,"Mythril",$0D                                         ; 937D
    .byte $0A                                                       ; 9386
Menu_5_24:
    .byte $82,"Grand",$0D                                           ; 9387
    .byte $0A                                                       ; 938E
Menu_5_25:
    .byte $82,"Tiger",$0D                                           ; 938F
    .byte $0A                                                       ; 9396
Menu_5_26:
    .byte $82,"Diamond",$0D                                         ; 9397
    .byte $0A                                                       ; 93A0
Menu_5_27:
    .byte $82,"Dragon",$0D                                          ; 93A1
    .byte $0A                                                       ; 93A9
Menu_5_28:
    .byte $82,"Crystal",$0D                                         ; 93AA
    .byte $0A                                                       ; 93B3
Menu_5_29:
    .byte $82,"Motor",$0D                                           ; 93B4
    .byte $0A                                                       ; 93BB
Menu_5_2A:
    .byte $82,"Platnum",$0D                                         ; 93BC
    .byte $0A                                                       ; 93C5
Menu_5_2B:
    .byte $82,"Kaiser",$0D                                          ; 93C6
    .byte $0A                                                       ; 93CE
Menu_5_2C:
    .byte $82,"Work",$0D                                            ; 93CF
    .byte $0A                                                       ; 93D5
Menu_5_2D:
    .byte $82,"PwrSoul",$0D                                         ; 93D6
    .byte $0A                                                       ; 93DF
Menu_5_2E:
    .byte $82,"Master",$0D                                          ; 93E0
    .byte $0A                                                       ; 93E8
Menu_5_2F:
    .byte $82,"God's",$0D                                           ; 93E9
    .byte $0A                                                       ; 93F0
Menu_5_30:
    .byte $82,"Heart",$0D                                           ; 93F1
    .byte $0A                                                       ; 93F8
Menu_5_31:
    .byte $83,"Guard",$0D                                           ; 93F9
    .byte $0A                                                       ; 9400
Menu_5_32:
    .byte $83,"Mythril",$0D                                         ; 9401
    .byte $0A                                                       ; 940A
Menu_5_33:
    .byte $83,"FulMetl",$0D                                         ; 940B
    .byte $0A                                                       ; 9414
Menu_5_34:
    .byte $83,"Strike",$0D                                          ; 9415
    .byte $0A                                                       ; 941D
Menu_5_35:
    .byte $83,"Prism",$0D                                           ; 941E
    .byte $0A                                                       ; 9425
Menu_5_36:
    .byte $83,"Aurora",$0D                                          ; 9426
    .byte $0A                                                       ; 942E
Menu_5_37:
    .byte $83,"Wizard",$0D                                          ; 942F
    .byte $0A                                                       ; 9437
Menu_5_38:
    .byte $83,"Wiser",$0D                                           ; 9438
    .byte $0A                                                       ; 943F
Menu_5_39:
    .byte $83,"FairyTl",$0D                                         ; 9440
    .byte $0A                                                       ; 9449
Menu_5_3A:
    .byte $83,"Umbrela",$0D                                         ; 944A
    .byte $0A                                                       ; 9453
Menu_5_3B:
    .byte $83,"Princss",$0D                                         ; 9454
    .byte $0A                                                       ; 945D
Menu_5_3C:
    .byte $84,"Mythril",$0D                                         ; 945E
    .byte $0A                                                       ; 9467
Menu_5_3D:
    .byte $84,"Diamond",$0D                                         ; 9468
    .byte $0A                                                       ; 9471
Menu_5_3E:
    .byte $84,"Silver",$0D                                          ; 9472
    .byte $0A                                                       ; 947A
Menu_5_3F:
    .byte $84,"Gold",$0D                                            ; 947B
    .byte $0A                                                       ; 9481
Menu_5_40:
    .byte $84,"Adaman",$0D                                          ; 9482
    .byte $0A                                                       ; 948A
Menu_5_41:
    .byte $84,"Crystal",$0D                                         ; 948B
    .byte $0A                                                       ; 9494
Menu_5_42:
    .byte $84,"Magic",$0D                                           ; 9495
    .byte $0A                                                       ; 949C
Menu_5_43:
    .byte $84,"Plus",$0D                                            ; 949D
    .byte $0A                                                       ; 94A3
Menu_5_44:
    .byte $84,"Cent",$0D                                            ; 94A4
    .byte $0A                                                       ; 94AA
Menu_5_45:
    .byte $94,"Hairpin",$0D                                         ; 94AB
    .byte $0A                                                       ; 94B4
Menu_5_46:
    .byte $84,"Seraph",$0D                                          ; 94B5
    .byte $0A                                                       ; 94BD
Menu_5_47:
    .byte $84,"Behemot",$0D                                         ; 94BE
    .byte $0A                                                       ; 94C7
Menu_5_48:
    .byte $84,"SprnGun",$0D                                         ; 94C8
    .byte $0A                                                       ; 94D1
Menu_5_49:
    .byte $84,"LimMoon",$0D                                         ; 94D2
    .byte $0A                                                       ; 94DB
Menu_5_4A:
    .byte $85,"Yellow",$0D                                          ; 94DC
    .byte $0A                                                       ; 94E4
Menu_5_4B:
    .byte $85,"Green",$0D                                           ; 94E5
    .byte $0A                                                       ; 94EC
Menu_5_4C:
    .byte $85,"Blue",$0D                                            ; 94ED
    .byte $0A                                                       ; 94F3
Menu_5_4D:
    .byte $85,"Red",$0D                                             ; 94F4
    .byte $0A                                                       ; 94F9
Menu_5_4E:
    .byte $85,"Crystal",$0D                                         ; 94FA
    .byte $0A                                                       ; 9503
Menu_5_4F:
    .byte $85,"White",$0D                                           ; 9504
    .byte $0A                                                       ; 950B
Menu_5_50:
    .byte $85,"Black",$0D                                           ; 950C
    .byte $0A                                                       ; 9513
Menu_5_51:
    .byte $85,"Silver",$0D                                          ; 9514
    .byte $0A                                                       ; 951C
Menu_5_52:
    .byte $85,"Trumpet",$0D                                         ; 951D
    .byte $0A                                                       ; 9526
Menu_5_53:
    .byte $85,"Gold",$0D                                            ; 9527
    .byte $0A                                                       ; 952D
Menu_5_54:
    .byte $85,"Battle",$0D                                          ; 952E
    .byte $0A                                                       ; 9536
Menu_5_55:
    .byte $85,"Starlit",$0D                                         ; 9537
    .byte $0A                                                       ; 9540
Menu_5_56:
    .byte $85,"Shout",$0D                                           ; 9541
    .byte $0A                                                       ; 9548
Menu_5_57:
    .byte $86,"Spear",$0D                                           ; 9549
    .byte $0A                                                       ; 9550
Menu_5_58:
    .byte $86,"Slash",$0D                                           ; 9551
    .byte $0A                                                       ; 9558
Menu_5_59:
    .byte $86,"Trident",$0D                                         ; 9559
    .byte $0A                                                       ; 9562
Menu_5_5A:
    .byte $86,"MastAxe",$0D                                         ; 9563
    .byte $0A                                                       ; 956C
Menu_5_5B:
    .byte $86,"Partsan",$0D                                         ; 956D
    .byte $0A                                                       ; 9576
Menu_5_5C:
    .byte $86,"Viper",$0D                                           ; 9577
    .byte $0A                                                       ; 957E
Menu_5_5D:
    .byte $86,"Javelin",$0D                                         ; 957F
    .byte $0A                                                       ; 9588
Menu_5_5E:
    .byte $86,"Grow",$0D                                            ; 9589
    .byte $0A                                                       ; 958F
Menu_5_5F:
    .byte $86,"Mop",$0D                                             ; 9590
    .byte $0A                                                       ; 9595
Menu_5_60:
    .byte $86,"Dragoon",$0D                                         ; 9596
    .byte $0A                                                       ; 959F
Menu_5_61:
    .byte $86,"Scimitr",$0D                                         ; 95A0
    .byte $0A                                                       ; 95A9
Menu_5_62:
    .byte $86,"Flayer",$0D                                          ; 95AA
    .byte $0A                                                       ; 95B2
Menu_5_63:
    .byte $86,"Spirit",$0D                                          ; 95B3
    .byte $0A                                                       ; 95BB
Menu_5_64:
    .byte $86,"Venus",$0D                                           ; 95BC
    .byte $0A,$FF,$FF                                               ; 95C3
MenuTable_6:
    .word Menu_6_00, Menu_6_01, Menu_6_02, Menu_6_03                ; 95C6
    .word Menu_6_04, Menu_6_05, Menu_6_06, Menu_6_07                ; 95CE
Menu_6_00:
    .byte "None",$0D                                                ; 95D6
    .byte $0A                                                       ; 95DB
Menu_6_01:
    .byte $87,"Fire",$0D                                            ; 95DC
    .byte $0A                                                       ; 95E2
Menu_6_02:
    .byte $87,"Water",$0D                                           ; 95E3
    .byte $0A                                                       ; 95EA
Menu_6_03:
    .byte $87,"Bolt",$0D                                            ; 95EB
    .byte $0A                                                       ; 95F1
Menu_6_04:
    .byte $87,"Wind",$0D                                            ; 95F2
    .byte $0A                                                       ; 95F8
Menu_6_05:
    .byte $87,"Earth",$0D                                           ; 95F9
    .byte $0A                                                       ; 9600
Menu_6_06:
    .byte $87,"Light",$0D                                           ; 9601
    .byte $0A                                                       ; 9608
Menu_6_07:
    .byte $87,"Ice ",$0D                                            ; 9609
    .byte $0A,$FF,$FF                                               ; 960F
MenuTable_7:
    .word Menu_7_00, Menu_7_01, Menu_7_02, Menu_7_03                ; 9612
    .word Menu_7_04, Menu_7_05, Menu_7_06, Menu_7_07                ; 961A
    .word Menu_7_08, Menu_7_09, Menu_7_0A, Menu_7_0B                ; 9622
    .word Menu_7_0C, Menu_7_0D, Menu_7_0E, Menu_7_0F                ; 962A
    .word Menu_7_10, Menu_7_11, Menu_7_12, Menu_7_13                ; 9632
    .word Menu_7_14, Menu_7_15, Menu_7_16, Menu_7_17                ; 963A
    .word Menu_7_18, Menu_7_19, Menu_7_1A, Menu_7_1B                ; 9642
    .word Menu_7_1C, Menu_7_1D, Menu_7_1E, Menu_7_1F                ; 964A
    .word Menu_7_20, Menu_7_21, Menu_7_22, Menu_7_23                ; 9652
    .word Menu_7_24, Menu_7_25, Menu_7_26, Menu_7_27                ; 965A
    .word Menu_7_28, Menu_7_29, Menu_7_2A, Menu_7_2B                ; 9662
    .word Menu_7_2C, Menu_7_2D, Menu_7_2E, Menu_7_2F                ; 966A
    .word Menu_7_30, Menu_7_31, Menu_7_32, Menu_7_33                ; 9672
    .word Menu_7_34, Menu_7_35, Menu_7_36, Menu_7_37                ; 967A
    .word Menu_7_38, Menu_7_39, Menu_7_3A, Menu_7_3B                ; 9682
    .word Menu_7_3C, Menu_7_3D, Menu_7_3E, Menu_7_3F                ; 968A
Menu_7_00:
    .byte "None",$0D                                                ; 9692
    .byte $0A                                                       ; 9697
Menu_7_01:
    .byte $C0,$AF,"Fire",$0D                                        ; 9698
    .byte $0A,$30                                                   ; 969F
Menu_7_02:
    .byte $C0,$AF,"Blaze ",$0D                                      ; 96A1
    .byte $0A                                                       ; 96AA
Menu_7_03:
    .byte $C0,$AF,"Fire2",$0D                                       ; 96AB
    .byte $0A                                                       ; 96B3
Menu_7_04:
    .byte $C0,$AF,"Blaze2",$0D                                      ; 96B4
    .byte $0A                                                       ; 96BD
Menu_7_05:
    .byte $C0,$AF,"Fire3",$0D                                       ; 96BE
    .byte $0A                                                       ; 96C6
Menu_7_06:
    .byte $C0,$AF,"Blaze3",$0D                                      ; 96C7
    .byte $0A                                                       ; 96D0
Menu_7_07:
    .byte $C0,$AF,"Fire4",$0D                                       ; 96D1
    .byte $0A                                                       ; 96D9
Menu_7_08:
    .byte $C0,$AF,"Blaze4",$0D                                      ; 96DA
    .byte $0A                                                       ; 96E3
Menu_7_09:
    .byte $C0,$AF,"Ifrit",$0D                                       ; 96E4
    .byte $0A                                                       ; 96EC
Menu_7_0A:
    .byte $C0,$B0,"Water ",$0D                                      ; 96ED
    .byte $0A                                                       ; 96F6
Menu_7_0B:
    .byte $C0,$B0,"Flood",$0D                                       ; 96F7
    .byte $0A                                                       ; 96FF
Menu_7_0C:
    .byte $C0,$B0,"Water2",$0D                                      ; 9700
    .byte $0A                                                       ; 9709
Menu_7_0D:
    .byte $C0,$B0,"Cure2",$0D                                       ; 970A
    .byte $0A                                                       ; 9712
Menu_7_0E:
    .byte $C0,$B0,"Water3",$0D                                      ; 9713
    .byte $0A                                                       ; 971C
Menu_7_0F:
    .byte $C0,$B0,"Flood2",$0D                                      ; 971D
Menu_7_10:
    .byte $C0,$B0,"Water4",$0D                                      ; 9726
    .byte $0A                                                       ; 972F
Menu_7_11:
    .byte $C0,$B0,"Cure3",$0D                                       ; 9730
    .byte $0A                                                       ; 9738
Menu_7_12:
    .byte $C0,$B0,"Leviat",$0D                                      ; 9739
    .byte $0A                                                       ; 9742
Menu_7_13:
    .byte $C0,$B1,"Bolt ",$0D                                       ; 9743
    .byte $0A                                                       ; 974B
Menu_7_14:
    .byte $C0,$B1,"Shock",$0D                                       ; 974C
    .byte $0A                                                       ; 9754
Menu_7_15:
    .byte $C0,$B1,"Bolt2",$0D                                       ; 9755
    .byte $0A                                                       ; 975D
Menu_7_16:
    .byte $C0,$B1,"Shock2",$0D                                      ; 975E
Menu_7_17:
    .byte $C0,$B1,"Bolt3",$0D                                       ; 9767
    .byte $0A                                                       ; 976F
Menu_7_18:
    .byte $C0,$B1,"Shock3",$0D                                      ; 9770
Menu_7_19:
    .byte $C0,$B1,"Bolt4",$0D                                       ; 9779
    .byte $0A                                                       ; 9781
Menu_7_1A:
    .byte $C0,$B1,"Shock4",$0D                                      ; 9782
Menu_7_1B:
    .byte $C0,$B1,"Ramuh",$0D                                       ; 978B
    .byte $0A                                                       ; 9793
Menu_7_1C:
    .byte $C0,$B2,"Aero ",$0D                                       ; 9794
    .byte $0A                                                       ; 979C
Menu_7_1D:
    .byte $C0,$B2,"Gale",$0D                                        ; 979D
    .byte $0A,$0D,$0A                                               ; 97A4
Menu_7_1E:
    .byte $C0,$B2,"Aero2",$0D                                       ; 97A7
    .byte $0A                                                       ; 97AF
Menu_7_1F:
    .byte $C0,$B2,"Cure2",$0D                                       ; 97B0
    .byte $0A                                                       ; 97B8
Menu_7_20:
    .byte $C0,$B2,"Aero3",$0D                                       ; 97B9
    .byte $0A                                                       ; 97C1
Menu_7_21:
    .byte $C0,$B2,"Gale2",$0D                                       ; 97C2
    .byte $0A,$20                                                   ; 97CA
Menu_7_22:
    .byte $C0,$B2,"Aero4",$0D                                       ; 97CC
    .byte $0A                                                       ; 97D4
Menu_7_23:
    .byte $C0,$B2,"Cure3",$0D                                       ; 97D5
    .byte $0A                                                       ; 97DD
Menu_7_24:
    .byte $C0,$B2,"Typhon",$0D                                      ; 97DE
    .byte $0A                                                       ; 97E7
Menu_7_25:
    .byte $C0,$B3,"Stone",$0D                                       ; 97E8
    .byte $0A                                                       ; 97F0
Menu_7_26:
    .byte $C0,$B3,"Quake ",$0D                                      ; 97F1
    .byte $0A                                                       ; 97FA
Menu_7_27:
    .byte $C0,$B3,"Stone2",$0D                                      ; 97FB
Menu_7_28:
    .byte $C0,$B3,"Quake2",$0D                                      ; 9804
    .byte $0A                                                       ; 980D
Menu_7_29:
    .byte $C0,$B3,"Stone3",$0D                                      ; 980E
Menu_7_2A:
    .byte $C0,$B3,"Quake3",$0D                                      ; 9817
    .byte $0A                                                       ; 9820
Menu_7_2B:
    .byte $C0,$B3,"Stone4",$0D                                      ; 9821
Menu_7_2C:
    .byte $C0,$B3,"Quake4",$0D                                      ; 982A
    .byte $0A                                                       ; 9833
Menu_7_2D:
    .byte $C0,$B3,"Titan",$0D                                       ; 9834
    .byte $0A                                                       ; 983C
Menu_7_2E:
    .byte $C0,$B4,"Cure ",$0D                                       ; 983D
    .byte $0A                                                       ; 9845
Menu_7_2F:
    .byte $C0,$B4,"Dia",$0D                                         ; 9846
    .byte $0A,$00,$00                                               ; 984C
Menu_7_30:
    .byte $C0,$B4,"Cure2",$0D                                       ; 984F
    .byte $0A                                                       ; 9857
Menu_7_31:
    .byte $C0,$B4,"Heal ",$0D                                       ; 9858
    .byte $0A                                                       ; 9860
Menu_7_32:
    .byte $C0,$B4,"Cure3",$0D                                       ; 9861
    .byte $0A                                                       ; 9869
Menu_7_33:
    .byte $C0,$B4,"Dia2",$0D                                        ; 986A
    .byte $0A,$00                                                   ; 9871
Menu_7_34:
    .byte $C0,$B4,"Cure4",$0D                                       ; 9873
    .byte $0A                                                       ; 987B
Menu_7_35:
    .byte $C0,$B4,"Heal2",$0D                                       ; 987C
    .byte $0A                                                       ; 9884
Menu_7_36:
    .byte $C0,$B4,"Bahamt",$0D                                      ; 9885
    .byte $0A                                                       ; 988E
Menu_7_37:
    .byte $C0,$B5,"Ice  ",$0D                                       ; 988F
    .byte $0A                                                       ; 9897
Menu_7_38:
    .byte $C0,$B5,"Hail  ",$0D                                      ; 9898
    .byte $0A                                                       ; 98A1
Menu_7_39:
    .byte $C0,$B5,"Ice2 ",$0D                                       ; 98A2
    .byte $0A                                                       ; 98AA
Menu_7_3A:
    .byte $C0,$B5,"Hail2 ",$0D                                      ; 98AB
    .byte $0A                                                       ; 98B4
Menu_7_3B:
    .byte $C0,$B5,"Ice3 ",$0D                                       ; 98B5
    .byte $0A                                                       ; 98BD
Menu_7_3C:
    .byte $C0,$B5,"Hail3 ",$0D                                      ; 98BE
    .byte $0A                                                       ; 98C7
Menu_7_3D:
    .byte $C0,$B5,"Ice4 ",$0D                                       ; 98C8
    .byte $0A                                                       ; 98D0
Menu_7_3E:
    .byte $C0,$B5,"Hail4 ",$0D                                      ; 98D1
    .byte $0A                                                       ; 98DA
Menu_7_3F:
    .byte $C0,$B5,"Shiva",$0D                                       ; 98DB
    .byte $FF,$FF                                                   ; 98E3
MenuTable_8:
    .word Menu_8_00, Menu_8_01, Menu_8_02, Menu_8_03                ; 98E5
    .word Menu_8_04, Menu_8_05, Menu_8_06, Menu_8_07                ; 98ED
    .word Menu_8_08, Menu_8_09, Menu_8_0A, Menu_8_0B                ; 98F5
    .word Menu_8_0C, Menu_8_0D, Menu_8_0E, Menu_8_0F                ; 98FD
    .word Menu_8_10, Menu_8_11, Menu_8_12, Menu_8_13                ; 9905
    .word Menu_8_14, Menu_8_15, Menu_8_16, Menu_8_17                ; 990D
    .word Menu_8_18, Menu_8_19, Menu_8_1A, Menu_8_1B                ; 9915
    .word Menu_8_1C, Menu_8_1D, Menu_8_1E, Menu_8_1F                ; 991D
Menu_8_00:
    .byte "None",$0D                                                ; 9925
    .byte $0A                                                       ; 992A
Menu_8_01:
    .byte "Potion",$0D                                              ; 992B
    .byte $0A                                                       ; 9932
Menu_8_02:
    .byte "Hi-Potion",$0D                                           ; 9933
Menu_8_03:
    .byte "Low-Mega",$0D                                            ; 993D
    .byte $0A                                                       ; 9946
Menu_8_04:
    .byte "X-Potion",$0D                                            ; 9947
    .byte $0A                                                       ; 9950
Menu_8_05:
    .byte "Mega",$0D                                                ; 9951
    .byte $0A                                                       ; 9956
Menu_8_06:
    .byte "Hi-Mega",$0D                                             ; 9957
Menu_8_07:
    .byte "X-Mega",$0D                                              ; 995F
    .byte $0A                                                       ; 9966
Menu_8_08:
    .byte "Ether",$0D                                               ; 9967
    .byte $0A                                                       ; 996D
Menu_8_09:
    .byte "Hi-Ether",$0D                                            ; 996E
Menu_8_0A:
    .byte "Phoenix",$0D                                             ; 9977
    .byte $0A                                                       ; 997F
Menu_8_0B:
    .byte "Smoke",$0D                                               ; 9980
    .byte $0A,$48,$50,$2B,$0D,$0A                                   ; 9986
Menu_8_0D:
    .byte "Str+",$0D                                                ; 998C
    .byte $0A                                                       ; 9991
Menu_8_0E:
    .byte "Vit+",$0D                                                ; 9992
    .byte $0A                                                       ; 9997
Menu_8_0F:
    .byte "Int+",$0D                                                ; 9998
    .byte $0A                                                       ; 999D
Menu_8_10:
    .byte "Spr+",$0D                                                ; 999E
    .byte $0A                                                       ; 99A3
Menu_8_11:
    .byte "Agl+",$0D                                                ; 99A4
    .byte $0A                                                       ; 99A9
Menu_8_12:
    .byte "Battery",$0D                                             ; 99AA
    .byte $0A                                                       ; 99B2
Menu_8_13:
    .byte "ChocLure",$0D                                            ; 99B3
    .byte $0A                                                       ; 99BC
Menu_8_14:
    .byte "DynePend",$0D                                            ; 99BD
    .byte $0A                                                       ; 99C6
Menu_8_15:
    .byte "KeyStone",$0D                                            ; 99C7
    .byte $0A                                                       ; 99D0
Menu_8_16:
    .byte "Black",$87,$0D                                           ; 99D1
    .byte $0A                                                       ; 99D8
Menu_8_17:
    .byte "LunrHarp",$0D                                            ; 99D9
    .byte $0A                                                       ; 99E2
Menu_8_18:
    .byte "61F Card",$0D                                            ; 99E3
    .byte $0A                                                       ; 99EC
Menu_8_19:
    .byte "62F Card",$0D                                            ; 99ED
    .byte $0A                                                       ; 99F6
Menu_8_1A:
    .byte "64F Card",$0D                                            ; 99F7
    .byte $0A                                                       ; 9A00
Menu_8_1B:
    .byte "65F Card",$0D                                            ; 9A01
    .byte $0A                                                       ; 9A0A
Menu_8_1C:
    .byte "66F Card",$0D                                            ; 9A0B
    .byte $0A                                                       ; 9A14
Menu_8_1D:
    .byte "68F Card",$0D                                            ; 9A15
    .byte $0A                                                       ; 9A1E
Menu_8_1E:
    .byte "Snowbord",$0D                                            ; 9A1F
    .byte $0A                                                       ; 9A28
Menu_8_1F:
    .byte "Map",$0D                                                 ; 9A29
    .byte $0A,$FF,$FF                                               ; 9A2D
MenuTable_9:
    .word Menu_9_00, Menu_9_01, Menu_9_02, Menu_9_03                ; 9A30
    .word Menu_9_04, Menu_9_05, Menu_9_06, Menu_9_07                ; 9A38
    .word Menu_9_08, Menu_9_09, Menu_9_0A, Menu_9_0B                ; 9A40
    .word Menu_9_0C, Menu_9_0D, Menu_9_0E, Menu_9_0F                ; 9A48
    .word Menu_9_10, Menu_9_11, Menu_9_12, Menu_9_13                ; 9A50
    .word Menu_9_14, Menu_9_15, Menu_9_16, Menu_9_17                ; 9A58
    .word Menu_9_18, Menu_9_19, Menu_9_1A, Menu_9_1B                ; 9A60
    .word Menu_9_1C, Menu_9_1D, Menu_9_1E, Menu_9_1F                ; 9A68
Menu_9_00:
    .byte "Nothing__",$0D                                           ; 9A70
    .byte $0A,$52,$65,$73,$74,$6F,$72,$65,$20,$35,$30,$30,$20,$48,$50,$20; 9A7A
    .byte $74,$6F,$20,$20,$61,$6C,$6C,$79,$0D,$0A,$52,$65,$73,$74,$6F,$72; 9A8A
    .byte $65,$20,$31,$30,$30,$30,$20,$48,$50,$20,$74,$6F,$20,$61,$6C,$6C; 9A9A
    .byte $79,$0D,$0A,$52,$65,$73,$74,$6F,$72,$65,$20,$32,$30,$30,$20,$48; 9AAA
    .byte $50,$20,$74,$6F,$20,$20,$61,$6C,$6C,$20,$0D,$0A,$52,$65,$73,$74; 9ABA
    .byte $6F,$72,$65,$20,$61,$6C,$6C,$20,$48,$50,$20,$74,$6F,$20,$20,$61; 9ACA
    .byte $6C,$6C,$79,$0D,$0A,$52,$65,$73,$74,$6F,$72,$65,$20,$35,$30,$30; 9ADA
    .byte $20,$48,$50,$20,$74,$6F,$20,$20,$61,$6C,$6C,$0D,$0A,$52,$65,$73; 9AEA
    .byte $74,$6F,$72,$65,$20,$31,$30,$30,$30,$20,$48,$50,$20,$74,$6F,$20; 9AFA
    .byte $61,$6C,$6C,$0D,$0A,$52,$65,$63,$6F,$76,$65,$72,$20,$31,$30,$30; 9B0A
    .byte $25,$20,$48,$50,$20,$74,$6F,$20,$61,$6C,$6C,$0D,$0A,$52,$65,$73; 9B1A
    .byte $74,$6F,$72,$65,$20,$35,$20,$4D,$50,$20,$74,$6F,$20,$61,$20,$20; 9B2A
    .byte $73,$70,$65,$6C,$6C,$0D,$0A,$52,$65,$73,$74,$6F,$72,$65,$20,$61; 9B3A
    .byte $6C,$6C,$20,$4D,$50,$20,$74,$6F,$20,$61,$73,$70,$65,$6C,$6C,$0D; 9B4A
    .byte $0A,$52,$65,$76,$69,$76,$65,$20,$61,$6C,$6C,$79,$0D,$0A,$45,$73; 9B5A
    .byte $63,$61,$70,$65,$20,$66,$72,$6F,$6D,$20,$62,$61,$74,$74,$6C,$65; 9B6A
    .byte $0D,$0A,$4D,$61,$78,$20,$48,$50,$20,$2B,$35,$30,$0D       ; 9B7A
Menu_9_0D:
    .byte "Strength +1 ",$0D                                        ; 9B87
Menu_9_0E:
    .byte "Vitality +1 ",$0D                                        ; 9B94
Menu_9_0F:
    .byte "Intelligence +1 ",$0D                                    ; 9BA1
Menu_9_10:
    .byte "Spirit +1 ",$0D                                          ; 9BB2
Menu_9_11:
    .byte "Agility +1 ",$0D                                         ; 9BBD
Menu_9_12:
    .byte "Provide electricity",$0D                                 ; 9BC9
    .byte $0A                                                       ; 9BDD
Menu_9_13:
    .byte "Need this to catch chocobo",$0D                          ; 9BDE
    .byte $0A                                                       ; 9BF9
Menu_9_14:
    .byte "Dyne's Pendant",$0D                                      ; 9BFA
    .byte $0A                                                       ; 9C09
Menu_9_15:
    .byte "Enter Temple of theAncients",$0D                         ; 9C0A
    .byte $0A                                                       ; 9C26
Menu_9_16:
    .byte "Summon Meteor      __Don't do that",$0D                  ; 9C27
    .byte $0A                                                       ; 9C4A
Menu_9_17:
    .byte "Awaken Sleeping    Forest",$0D                           ; 9C4B
    .byte $0A                                                       ; 9C65
Menu_9_18:
    .byte "Access 61F",$0D                                          ; 9C66
    .byte $0A                                                       ; 9C71
Menu_9_19:
    .byte "Access 62F",$0D                                          ; 9C72
    .byte $0A                                                       ; 9C7D
Menu_9_1A:
    .byte "Access 64F",$0D                                          ; 9C7E
    .byte $0A                                                       ; 9C89
Menu_9_1B:
    .byte "Access 65F",$0D                                          ; 9C8A
    .byte $0A                                                       ; 9C95
Menu_9_1C:
    .byte "Access 66F",$0D                                          ; 9C96
    .byte $0A                                                       ; 9CA1
Menu_9_1D:
    .byte "Access 68F",$0D                                          ; 9CA2
    .byte $0A                                                       ; 9CAD
Menu_9_1E:
    .byte "Get to Great       Glacier",$0D                          ; 9CAE
    .byte $0A                                                       ; 9CC9
Menu_9_1F:
    .byte "Map of Great       Glacier",$0D                          ; 9CCA
    .byte $0A,$FF,$FF                                               ; 9CE5
MenuTable_A:
    .word Menu_A_00, Menu_A_01, Menu_A_02, Menu_A_03                ; 9CE8
    .word Menu_A_04, Menu_A_05, Menu_A_06, Menu_A_07                ; 9CF0
    .word Menu_A_08, Menu_A_09, Menu_A_0A, Menu_A_0B                ; 9CF8
    .word Menu_A_0C, Menu_A_0D, Menu_A_00, Menu_A_0F                ; 9D00
    .word Menu_A_10, Menu_A_11, Menu_A_12, Menu_A_13                ; 9D08
    .word Menu_A_14, Menu_A_15, Menu_A_16, Menu_A_17                ; 9D10
    .word Menu_A_18, Menu_A_19, Menu_A_1A, Menu_A_1B                ; 9D18
    .word Menu_A_1C, Menu_A_1D, Menu_A_1E, Menu_A_1F                ; 9D20
    .word Menu_A_20, Menu_A_21, Menu_A_22, Menu_A_23                ; 9D28
    .word Menu_A_24, Menu_A_25, Menu_A_26, Menu_A_27                ; 9D30
    .word Menu_A_28, Menu_A_29, Menu_A_2A, Menu_A_2B                ; 9D38
    .word Menu_A_2C, Menu_A_2D, Menu_A_2E, Menu_A_2F                ; 9D40
    .word Menu_A_30, Menu_A_31, Menu_A_32, Menu_A_33                ; 9D48
    .word Menu_A_34, Menu_A_35, Menu_A_36, Menu_A_37                ; 9D50
    .word Menu_A_38, Menu_A_39, Menu_A_3A, Menu_A_3B                ; 9D58
    .word Menu_A_3C, Menu_A_3D, Menu_A_3E, Menu_A_3F                ; 9D60
    .word Menu_A_40, Menu_A_41, Menu_A_42, Menu_A_43                ; 9D68
    .word Menu_A_44, Menu_A_45, Menu_A_46, Menu_A_47                ; 9D70
    .word Menu_A_48, Menu_A_49, Menu_A_4A, Menu_A_4B                ; 9D78
    .word Menu_A_4C, Menu_A_4D, Menu_A_4E, Menu_A_4F                ; 9D80
    .word Menu_A_50, Menu_A_51, Menu_A_52, Menu_A_53                ; 9D88
    .word Menu_A_54, Menu_A_55, Menu_A_56, Menu_A_57                ; 9D90
    .word Menu_A_58, Menu_A_59, Menu_A_5A, Menu_A_5B                ; 9D98
    .word Menu_A_5C, Menu_A_5D, Menu_A_5E, Menu_A_5F                ; 9DA0
    .word Menu_A_60, Menu_A_61, Menu_A_62, Menu_A_63                ; 9DA8
Menu_A_00:
    .byte "Lugia209",$0D                                            ; 9DB0
Menu_A_01:
    .byte "Cloud",$0D                                               ; 9DB9
    .byte $0A                                                       ; 9DBF
Menu_A_02:
    .byte "Barret",$0D                                              ; 9DC0
    .byte $0A                                                       ; 9DC7
Menu_A_03:
    .byte "Tifa",$0D                                                ; 9DC8
    .byte $0A                                                       ; 9DCD
Menu_A_04:
    .byte "Aeris",$0D                                               ; 9DCE
    .byte $0A                                                       ; 9DD4
Menu_A_05:
    .byte "RedX`",$0D                                               ; 9DD5
    .byte $0A                                                       ; 9DDB
Menu_A_06:
    .byte "CaitSith",$0D                                            ; 9DDC
    .byte $0A                                                       ; 9DE5
Menu_A_07:
    .byte "Cid",$0D                                                 ; 9DE6
    .byte $0A                                                       ; 9DEA
Menu_A_08:
    .byte "Guard",$0D                                               ; 9DEB
    .byte $0A,$30,$30                                               ; 9DF1
Menu_A_09:
    .byte "Scorpion",$0D                                            ; 9DF4
    .byte $0A                                                       ; 9DFD
Menu_A_0A:
    .byte "AirBustr",$0D                                            ; 9DFE
    .byte $0A                                                       ; 9E07
Menu_A_0B:
    .byte "Reno",$0D                                                ; 9E08
    .byte $0A                                                       ; 9E0D
Menu_A_0C:
    .byte "Flunky",$0D                                              ; 9E0E
    .byte $0A                                                       ; 9E15
Menu_A_0D:
    .byte "General",$0D                                             ; 9E16
    .byte $0A,$30,$30,$30,$30,$30,$30                               ; 9E1E
Menu_A_0F:
    .byte "Aps",$0D                                                 ; 9E25
    .byte $0A                                                       ; 9E29
Menu_A_10:
    .byte "Specimen",$0D                                            ; 9E2A
    .byte $0A                                                       ; 9E33
Menu_A_11:
    .byte "H.Gunner",$0D                                            ; 9E34
    .byte $0A                                                       ; 9E3D
Menu_A_12:
    .byte "Rufus",$0D                                               ; 9E3E
    .byte $0A                                                       ; 9E44
Menu_A_13:
    .byte "DarkNatn",$0D                                            ; 9E45
    .byte $0A                                                       ; 9E4E
Menu_A_14:
    .byte "MotorBal",$0D                                            ; 9E4F
    .byte $0A                                                       ; 9E58
Menu_A_15:
    .byte "BotmSwel",$0D                                            ; 9E59
    .byte $0A                                                       ; 9E62
Menu_A_16:
    .byte "Jenova",$0D                                              ; 9E63
    .byte $0A                                                       ; 9E6A
Menu_A_17:
    .byte "Dyne",$0D                                                ; 9E6B
    .byte $0A                                                       ; 9E70
Menu_A_18:
    .byte "Rude",$0D                                                ; 9E71
    .byte $0A                                                       ; 9E76
Menu_A_19:
    .byte "GiNattak",$0D                                            ; 9E77
    .byte $0A                                                       ; 9E80
Menu_A_1A:
    .byte "Gi",$0D                                                  ; 9E81
    .byte $0A                                                       ; 9E84
Menu_A_1B:
    .byte "Palmer",$0D                                              ; 9E85
    .byte $0A                                                       ; 9E8C
Menu_A_1C:
    .byte "R.Dragon",$0D                                            ; 9E8D
    .byte $0A                                                       ; 9E96
Menu_A_1D:
    .byte "DemnGate",$0D                                            ; 9E97
    .byte $0A                                                       ; 9EA0
Menu_A_1E:
    .byte "Schizo",$0D                                              ; 9EA1
Menu_A_1F:
    .byte "Sephirot",$0D                                            ; 9EA8
    .byte $0D                                                       ; 9EB1
Menu_A_20:
    .byte "Sephirot",$0D                                            ; 9EB2
Menu_A_21:
    .byte "1WngAngl",$0D                                            ; 9EBB
    .byte $0A                                                       ; 9EC4
Menu_A_22:
    .byte "Zolom",$0D                                               ; 9EC5
    .byte $0A,$48,$6F,$72,$6E,$65,$74,$0D,$0A                       ; 9ECB
Menu_A_24:
    .byte "Goblin",$0D                                              ; 9ED4
    .byte $0A,$42,$69,$67,$52,$61,$74,$0D,$0A,$53,$74,$69,$6E,$67,$72,$61; 9EDB
    .byte $79,$0D,$0A,$50,$79,$67,$6D,$61,$6E,$0D,$0A,$52,$65,$64,$57,$69; 9EEB
    .byte $73,$70,$0D,$0A,$4B,$69,$6C,$6C,$72,$42,$65,$65,$0D,$0A,$48,$65; 9EFB
    .byte $6C,$63,$61,$6E,$0D,$0A,$4E,$65,$65,$64,$6C,$65,$72,$0D,$0A,$44; 9F0B
    .byte $61,$72,$6B,$46,$61,$63,$65,$0D,$0A,$46,$6C,$79,$65,$72,$0D,$0A; 9F1B
    .byte $53,$61,$68,$75,$61,$67,$69,$6E,$0D,$0A,$42,$61,$73,$69,$6C,$69; 9F2B
    .byte $73,$6B,$0D,$0A,$42,$69,$67,$54,$6F,$61,$64,$0D,$0A,$52,$65,$64; 9F3B
    .byte $57,$6F,$72,$6D,$0D,$0A,$4D,$61,$67,$65,$0D,$0A,$53,$63,$79,$74; 9F4B
    .byte $68,$65,$72,$0D,$0A,$42,$65,$61,$72,$0D,$0A,$45,$79,$65,$46,$61; 9F5B
    .byte $6E,$67,$0D,$0A,$53,$70,$69,$64,$65,$72,$0D,$0A,$4E,$61,$67,$61; 9F6B
    .byte $0D,$0A,$50,$75,$74,$69,$0D,$0A,$4D,$75,$6D,$6D,$79,$0D,$0A,$5A; 9F7B
    .byte $6F,$6D,$62,$69,$65,$0D,$0A,$4E,$69,$6E,$6A,$61,$0D,$0A,$4B,$72; 9F8B
    .byte $61,$6B,$65,$6E,$0D,$0A,$42,$69,$72,$64,$0D,$0A,$47,$61,$72,$67; 9F9B
    .byte $6F,$79,$6C,$65,$0D,$0A,$42,$6C,$75,$6B,$0D,$0A,$4C,$69,$67,$65; 9FAB
    .byte $72,$0D,$0A,$54,$68,$6F,$72,$0D,$0A,$47,$72,$69,$66,$66,$69,$6E; 9FBB
    .byte $0D,$0A,$50,$74,$65,$72,$61,$67,$6F,$6E,$0D,$0A,$50,$65,$72,$79; 9FCB
    .byte $74,$6F,$6E,$0D,$0A,$53,$65,$61,$4C,$69,$6F,$6E,$0D,$0A,$4D,$61; 9FDB
    .byte $6E,$74,$69,$63,$6F,$72,$0D,$0A,$54,$77,$69,$6E,$48,$65,$61,$64; 9FEB
    .byte $0D,$0A,$45,$61,$67,$6C,$65,$0D,$0A,$4F,$67,$72,$65,$0D,$0A,$41; 9FFB
    .byte $7A,$72,$61,$65,$6C,$0D,$0A,$43,$61,$70,$72,$63,$6F,$72,$6E,$0D; A00B
    .byte $0A,$48,$65,$72,$6D,$69,$74,$0D,$0A,$53,$65,$72,$70,$65,$6E,$74; A01B
    .byte $0D,$0A,$43,$6F,$72,$61,$6C,$0D,$0A,$41,$6E,$67,$6C,$65,$72,$0D; A02B
    .byte $0A,$41,$64,$61,$6D,$61,$6E,$0D,$0A,$53,$65,$61,$68,$6F,$72,$73; A03B
    .byte $65,$0D,$0A,$4E,$69,$74,$65,$6D,$61,$72,$65,$0D,$0A,$43,$72,$6F; A04B
    .byte $63,$6F,$74,$74,$61,$0D,$0A,$4C,$69,$7A,$61,$6C,$66,$6F,$73,$0D; A05B
    .byte $0A,$43,$65,$72,$62,$65,$72,$75,$73,$0D,$0A,$4D,$69,$6E,$6F,$74; A06B
    .byte $61,$75,$72,$0D,$0A,$43,$68,$69,$6D,$65,$72,$61,$0D,$0A,$43,$79; A07B
    .byte $63,$6C,$6F,$70,$73,$0D,$0A,$44,$65,$76,$69,$6C,$0D,$0A,$50,$61; A08B
    .byte $72,$61,$6C,$79,$6D,$61,$0D,$0A,$43,$61,$74,$6F,$62,$6C,$65,$70; A09B
    .byte $0D,$0A,$43,$6C,$61,$77,$67,$72,$69,$70,$0D,$0A,$43,$72,$6F,$6E; A0AB
    .byte $6F,$73,$0D,$0A,$4D,$75,$74,$61,$6E,$74,$0D,$0A,$53,$74,$72,$6F; A0BB
    .byte $70,$65,$72,$0D,$0A,$57,$69,$74,$63,$68,$0D,$0A,$53,$6C,$65,$69; A0CB
    .byte $70,$6E,$69,$72,$0D,$0A,$4F,$70,$68,$69,$75,$63,$68,$73,$0D,$0A; A0DB
    .byte $4D,$61,$6E,$64,$72,$61,$6B,$65,$0D,$0A,$FF,$FF,$FF,$BD,$DE,$0D; A0EB
    .byte $0A,$BA,$F9,$B0,$B9,$0D,$0A,$B4,$B6,$B4,$F3,$B0,$FE,$0D,$0A,$BA; A0FB
    .byte $D2,$BA,$B1,$0D,$0A,$BC,$EA,$B3,$D3,$0D,$0A,$BA,$D2,$B1,$A4,$BA; A10B
    .byte $B1,$0D,$0A,$BD,$DF,$BD,$E0,$B3,$D3,$0D,$0A,$BB,$AE,$BC,$E8,$BD; A11B
    .byte $D2,$0D,$0A,$BB,$A2,$B7,$F8,$0D,$0A,$BA,$ED,$B2,$C1,$B7,$F8,$0D; A12B
    .byte $0A,$B5,$BE,$B2,$C1,$0D,$0A,$B5,$B0,$BC,$E8,$BA,$B1,$0D,$0A,$BB; A13B
    .byte $F5,$BB,$F6,$B3,$B0,$B0,$C2,$0D,$0A,$B4,$B6,$B1,$AB,$B8,$C5,$0D; A14B
    .byte $0A,$BB,$B4,$B1,$AB,$B0,$B9,$0D,$0A,$B4,$B6,$B1,$D9,$B3,$D3,$0D; A15B
    .byte $0A,$B6,$F4,$B0,$C2,$0D,$0A,$BA,$AD,$B1,$A4,$0D,$0A,$BD,$D2,$B1; A16B
    .byte $A4,$0D,$0A,$B1,$D6,$BB,$B4,$0D,$0A,$B5,$BE,$B1,$D6,$BD,$E1,$0D; A17B
    .byte $0A,$BA,$EE,$B0,$B9,$B3,$B0,$B0,$C2,$0D,$0A,$BD,$E2,$B4,$EE,$BA; A18B
    .byte $BB,$B8,$DD,$0D,$0A,$BC,$E4,$BD,$E3,$B3,$D3,$0D,$0A,$B5,$E2,$BC; A19B
    .byte $B4,$B0,$AE,$0D,$0A,$BA,$F0,$BA,$C6,$B2,$C1,$0D,$0A,$B0,$E5,$B0; A1AB
    .byte $B0,$B4,$F4,$B0,$B1,$0D,$0A,$BC,$DC,$B8,$EA,$0D,$0A,$FF,$FF,$FF; A1BB
Menu_A_23:
    .byte "B.Float",$0D                                             ; A1CB
    .byte $0A,$47,$6F,$62,$6C,$69,$6E,$0D,$0A                       ; A1D3
Menu_A_25:
    .byte "Gargoyle",$0D                                            ; A1DC
    .byte $0A                                                       ; A1E5
Menu_A_26:
    .byte "Tonberry",$0D                                            ; A1E6
    .byte $0A                                                       ; A1EF
Menu_A_27:
    .byte "Gremlin",$0D                                             ; A1F0
    .byte $0A                                                       ; A1F8
Menu_A_28:
    .byte "Needle",$0D                                              ; A1F9
    .byte $0A                                                       ; A200
Menu_A_29:
    .byte "Zolkartr",$0D                                            ; A201
    .byte $0A                                                       ; A20A
Menu_A_2A:
    .byte "Launcher",$0D                                            ; A20B
    .byte $0A                                                       ; A214
Menu_A_2B:
    .byte "M.Drive",$0D                                             ; A215
    .byte $0A                                                       ; A21D
Menu_A_2C:
    .byte "Crawler",$0D                                             ; A21E
    .byte $0A                                                       ; A226
Menu_A_2D:
    .byte "Mirage",$0D                                              ; A227
    .byte $0A                                                       ; A22E
Menu_A_2E:
    .byte "Ceasar",$0D                                              ; A22F
    .byte $0A                                                       ; A236
Menu_A_2F:
    .byte "Ninja",$0D                                               ; A237
    .byte $0A,$0A                                                   ; A23D
Menu_A_30:
    .byte "Cactuar",$0D                                             ; A23F
    .byte $0A                                                       ; A247
Menu_A_31:
    .byte "HedgePie",$0D                                            ; A248
    .byte $0A                                                       ; A251
Menu_A_32:
    .byte "RazrWeed",$0D                                            ; A252
    .byte $0A                                                       ; A25B
Menu_A_33:
    .byte "Jayjujay",$0D                                            ; A25C
    .byte $0A                                                       ; A265
Menu_A_34:
    .byte "Warning",$0D                                             ; A266
    .byte $0A                                                       ; A26E
Menu_A_35:
    .byte "Mu",$0D                                                  ; A26F
    .byte $0A                                                       ; A272
Menu_A_36:
    .byte "Jemnezmy",$0D                                            ; A273
    .byte $0A                                                       ; A27C
Menu_A_37:
    .byte "Joker",$0D                                               ; A27D
    .byte $0A                                                       ; A283
Menu_A_38:
    .byte "BrainPod",$0D                                            ; A284
    .byte $0A                                                       ; A28D
Menu_A_39:
    .byte "Screamer",$0D                                            ; A28E
    .byte $0A                                                       ; A297
Menu_A_3A:
    .byte "SneakStp",$0D                                            ; A298
    .byte $0A                                                       ; A2A1
Menu_A_3B:
    .byte "BatryCap",$0D                                            ; A2A2
    .byte $0A                                                       ; A2AB
Menu_A_3C:
    .byte "Ghroflgo",$0D                                            ; A2AC
    .byte $0A                                                       ; A2B5
Menu_A_3D:
    .byte "Sweeper",$0D                                             ; A2B6
    .byte $0A                                                       ; A2BE
Menu_A_3E:
    .byte "Bomb",$0D                                                ; A2BF
    .byte $0A                                                       ; A2C4
Menu_A_3F:
    .byte "Alemange",$0D                                            ; A2C5
    .byte $0A                                                       ; A2CE
Menu_A_40:
    .byte "Spector",$0D                                             ; A2CF
    .byte $0A                                                       ; A2D7
Menu_A_41:
    .byte "Cuahl",$0D                                               ; A2D8
    .byte $0A                                                       ; A2DE
Menu_A_42:
    .byte "Zemzelet",$0D                                            ; A2DF
    .byte $0A                                                       ; A2E8
Menu_A_43:
    .byte "Elfadunk",$0D                                            ; A2E9
    .byte $0A                                                       ; A2F2
Menu_A_44:
    .byte "Doorbull",$0D                                            ; A2F3
    .byte $0A                                                       ; A2FC
Menu_A_45:
    .byte "BlackBat",$0D                                            ; A2FD
    .byte $0A                                                       ; A306
Menu_A_46:
    .byte "Malboro",$0D                                             ; A307
    .byte $0A                                                       ; A30F
Menu_A_47:
    .byte "Diablo",$0D                                              ; A310
    .byte $0A                                                       ; A317
Menu_A_48:
    .byte "Chrstofr",$0D                                            ; A318
    .byte $0A                                                       ; A321
Menu_A_49:
    .byte "Ironite",$0D                                             ; A322
    .byte $0A                                                       ; A32A
Menu_A_4A:
    .byte "Hellhous",$0D                                            ; A32B
    .byte $0A                                                       ; A334
Menu_A_4B:
    .byte "Ochu",$0D                                                ; A335
    .byte $0A                                                       ; A33A
Menu_A_4C:
    .byte "8-Eye",$0D                                               ; A33B
    .byte $0A                                                       ; A341
Menu_A_4D:
    .byte "D.Claw",$0D                                              ; A342
    .byte $0A                                                       ; A349
Menu_A_4E:
    .byte "Bndrsnch",$0D                                            ; A34A
    .byte $0A                                                       ; A353
Menu_A_4F:
    .byte "Bad Rap",$0D                                             ; A354
    .byte $0A                                                       ; A35C
Menu_A_50:
    .byte "Bandit",$0D                                              ; A35D
    .byte $0A                                                       ; A364
Menu_A_51:
    .byte "Bgndrana",$0D                                            ; A365
    .byte $0A                                                       ; A36E
Menu_A_52:
    .byte "DorkFace",$0D                                            ; A36F
    .byte $0A                                                       ; A378
Menu_A_53:
    .byte "GrndHorn",$0D                                            ; A379
    .byte $0A                                                       ; A382
Menu_A_54:
    .byte "Unknown",$0D                                             ; A383
    .byte $0A                                                       ; A38B
Menu_A_55:
    .byte "Grangaln",$0D                                            ; A38C
    .byte $0A                                                       ; A395
Menu_A_56:
    .byte "X-Canon",$0D                                             ; A396
    .byte $0A                                                       ; A39E
Menu_A_57:
    .byte "U.Lizard",$0D                                            ; A39F
    .byte $0A                                                       ; A3A8
Menu_A_58:
    .byte "Kimara",$0D                                              ; A3A9
    .byte $0A                                                       ; A3B0
Menu_A_59:
    .byte "A.Dragon",$0D                                            ; A3B1
    .byte $0A                                                       ; A3BA
Menu_A_5A:
    .byte "Sahagin",$0D                                             ; A3BB
    .byte $0A                                                       ; A3C3
Menu_A_5B:
    .byte "SwrdDanc",$0D                                            ; A3C4
    .byte $0A                                                       ; A3CD
Menu_A_5C:
    .byte "DverNest",$0D                                            ; A3CE
    .byte $0A                                                       ; A3D7
Menu_A_5D:
    .byte "Eligor",$0D                                              ; A3D8
    .byte $0A                                                       ; A3DF
Menu_A_5E:
    .byte "Epiolnis",$0D                                            ; A3E0
    .byte $0A                                                       ; A3E9
Menu_A_5F:
    .byte "A.Combat",$0D                                            ; A3EA
    .byte $0A                                                       ; A3F3
Menu_A_60:
    .byte "DevlRide",$0D                                            ; A3F4
    .byte $0A                                                       ; A3FD
Menu_A_61:
    .byte "HeadHunt",$0D                                            ; A3FE
    .byte $0A                                                       ; A407
Menu_A_62:
    .byte "Rilfsak",$0D                                             ; A408
    .byte $0A                                                       ; A410
Menu_A_63:
    .byte "Spiral",$0D                                              ; A411
    .byte $0A,$FF,$FF,$FF,$FF,$FF,$FF,$FF                           ; A418
Menu_8_0C:
    .byte "Hero Drink",$0D                                          ; A420
Menu_9_0C:
    .byte "Temporarilly       Increases HP by 250",$0D              ; A42B
Menu_9_01:
    .byte "Restores 500 HP to a single ally",$0D                    ; A452
Menu_9_02:
    .byte "Restores 1000 HP   to a single ally",$0D                 ; A473
Menu_9_04:
    .byte "Fully restores HP  to a single ally",$0D                 ; A497
Menu_9_03:
    .byte "Restores 200 HP to all allies",$0D                       ; A4BB
Menu_9_05:
    .byte "Restores 500 HP to all allies",$0D                       ; A4D9
Menu_9_06:
    .byte "Restores 1000 HP toall allies",$0D                       ; A4F7
Menu_9_07:
    .byte "Fully restores HP  to all allies",$0D                    ; A515
Menu_9_08:
    .byte "Restores 5 MP to a single spell",$0D                     ; A536
Menu_9_09:
    .byte "Fully restores MP  to a single spell",$0D                ; A556
Menu_9_0A:
    .byte "Revives an ally    with 25% of HP",$0D                   ; A57B
    .byte $69,$72,$48,$50,$0D,$00,$00,$00,$00,$00,$00,$00,$00       ; A59D
Menu_9_0B:
    .byte "Easily escape from a fight",$0D                          ; A5AA
    .res 59, $00                                                    ; A5C5
; nonzero = enemy replacement page
EncPageByMap:
    .res 60, $00                                                    ; A600
    .byte $B3,$00,$00,$00,$00,$00,$B4,$00,$00,$00,$00,$00,$B5       ; A63C
    .byte >(EncReplace_B600)                                                  ; A649
    .res 182, $00                                                   ; A64A
; world map, by area $17
EncPageByArea:
    .res 22, $00                                                    ; A700
    .byte $B0,$B0,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$B0; A716
    .byte $B0,$B0,$B0,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$AF; A726
    .byte $AF,$AF,$AF,$00,$00,$00,$00,$00,$00,$00,$AC,$AC,$00,$00,$00,$AF; A736
    .byte $AF,$AF,$AF,$AF,$00,$00,$00,$00,$00,$00,$AC,$AC,$00,$00,$00; A746
    .byte >(EncReplace_AE00)                                                  ; A755
    .byte $AE,$AE,$AE,$AE,$00,$00,$00,$B2,$B2,$00,$AC,$AC,$AB,$AB,$00,$AE; A756
    .byte $AE,$AE,$AE,$AE,$00,$00,$00,$00,$B2,$00,$AC,$AC,$AB,$AB,$AB,$00; A766
    .byte $00,$AE,$AE,$00,$00,$00,$00,$00,$00,$00,$AC,$AC,$AB,$AB,$00,$00; A776
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$AC,$AC,$AA,$AA,$00,$00; A786
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$AC,$AC,$AA,$AA,$00,$00; A796
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$B1,$AC,$AC,$00,$A9,$00,$00; A7A6
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$B1,$AC,$AC,$00,$A9,$A9,$A8; A7B6
    .byte $A8,$A8,$00,$00,$00,$00,$00,$00,$B1,$B1,$00,$00,$00,$A9,$A9,$A8; A7C6
    .byte $A8,$AD,$AD,$AD,$00,$00,$B1,$B1,$B1,$B1,$00,$00,$00,$00,$A9,$A8; A7D6
    .byte $A8,$AD,$AD,$AD,$B1,$B1,$B1,$B1,$B1,$B1,$00,$00,$00,$00,$00,$00; A7E6
    .byte $00,$00,$00,$00,$00,$B1,$B1,$B1,$B1,$00,$53,$53,$55,$55,$53,$53; A7F6
    .byte $55,$55,$53,$53,$55,$55,$53,$53,$55,$55,$53,$53,$55,$55,$53,$53; A806
    .byte $55,$55,$53,$53,$55,$55,$53,$53,$55,$55,$00,$00,$00,$00,$00,$00; A816
    .res 218, $00                                                   ; A826
    .byte $53,$53,$5A,$5A,$58,$58,$53,$53,$5A,$5A,$58,$58,$53,$53,$5A,$5A; A900
    .byte $58,$58,$53,$53,$5A,$5A,$58,$58,$53,$53,$5A,$5A,$58,$58,$53,$53; A910
    .res 224, $00                                                   ; A920
    .byte $3B,$3B,$52,$2D,$2D,$52,$3B,$3B,$52,$2D,$2D,$52,$3B,$3B,$52,$2D; AA00
    .byte $2D,$52,$3B,$3B,$52,$2D,$2D,$52,$3B,$3B,$52,$2D,$2D,$52,$3B,$3B; AA10
    .res 224, $00                                                   ; AA20
    .byte $3B,$3B,$53,$53,$3B,$3B,$53,$53,$3B,$3B,$53,$53,$3B,$3B,$53,$53; AB00
    .byte $3B,$3B,$53,$53,$3B,$3B,$53,$53,$3B,$3B,$53,$53,$3B,$3B,$53,$53; AB10
    .res 224, $00                                                   ; AB20
    .byte $32,$32,$33,$33,$32,$32,$33,$33,$32,$32,$33,$33,$32,$32,$33,$33; AC00
    .byte $32,$32,$33,$33,$32,$32,$33,$33,$32,$32,$33,$33,$32,$32,$33,$33; AC10
    .res 224, $00                                                   ; AC20
    .byte $57,$57,$44,$44,$59,$59,$57,$57,$44,$44,$59,$59,$57,$57,$44,$44; AD00
    .byte $59,$59,$57,$57,$44,$44,$59,$59,$57,$57,$44,$44,$59,$59,$57,$57; AD10
    .res 224, $00                                                   ; AD20
EncReplace_AE00:
    .byte $4E,$4E,$57,$57,$4E,$4E,$57,$57,$4E,$4E,$57,$57,$4E,$4E,$57,$57; AE00
    .byte $4E,$4E,$57,$57,$4E,$4E,$57,$57,$4E,$4E,$57,$57,$4E,$4E,$57,$57; AE10
    .res 224, $00                                                   ; AE20
    .byte $4E,$4E,$41,$41,$4E,$4E,$41,$41,$4E,$4E,$41,$41,$4E,$4E,$41,$41; AF00
    .byte $4E,$4E,$41,$41,$4E,$4E,$41,$41,$4E,$4E,$41,$41,$4E,$4E,$41,$41; AF10
    .res 224, $00                                                   ; AF20
    .byte $27,$27,$49,$49,$27,$27,$49,$49,$27,$27,$49,$49,$27,$27,$49,$49; B000
    .byte $27,$27,$49,$49,$27,$27,$49,$49,$27,$27,$49,$49,$27,$27,$49,$49; B010
    .res 224, $00                                                   ; B020
    .byte $61,$61,$63,$63,$61,$61,$63,$63,$61,$61,$63,$63,$61,$61,$63,$63; B100
    .byte $61,$61,$63,$63,$61,$61,$63,$63,$61,$61,$63,$63,$61,$61,$63,$63; B110
    .res 224, $00                                                   ; B120
    .byte $24,$24,$57,$57,$24,$24,$57,$57,$24,$24,$57,$57,$24,$24,$57,$57; B200
    .byte $24,$24,$57,$57,$24,$24,$57,$57,$24,$24,$57,$57,$24,$24,$57,$57; B210
    .res 224, $00                                                   ; B220
    .byte $3A,$40,$40,$3A,$3A,$40,$40,$3A,$3A,$40,$40,$3A,$3A,$40,$40,$3A; B300
    .byte $3A,$40,$40,$3A,$3A,$40,$40,$3A,$3A,$40,$40,$3A,$3A,$40,$40,$3A; B310
    .res 224, $00                                                   ; B320
    .byte $57,$57,$44,$44,$59,$59,$4C,$4C,$36,$36,$57,$57,$44,$44,$59,$59; B400
    .byte $4C,$4C,$36,$36,$57,$57,$44,$44,$59,$59,$4C,$4C,$36,$36,$57,$57; B410
    .res 224, $00                                                   ; B420
    .byte $4E,$4E,$41,$41,$4E,$4E,$41,$41,$4E,$4E,$41,$41,$4E,$4E,$41,$41; B500
    .byte $4E,$4E,$41,$41,$4E,$4E,$41,$41,$4E,$4E,$41,$41,$4E,$4E,$41,$41; B510
    .res 224, $00                                                   ; B520
EncReplace_B600:
    .byte $41,$41,$46,$46,$29,$29,$41,$41,$46,$46,$29,$29,$41,$41,$46,$46; B600
    .byte $29,$29,$41,$41,$46,$46,$29,$29,$41,$41,$46,$46,$29,$29,$41,$41; B610
; free space: $B620-$FFAF (18832 bytes of $00, the linker fills up to the fixed tail)

; ---- fixed from $FFB0 on (segment BANK06_FIXED, placed by src/ff7.cfg): reset code, boot stub, vectors
.segment "BANK06_FIXED"

Vectors_01:
    brk                             ; FFB0
    brk                             ; FFB1
    brk                             ; FFB2
    brk                             ; FFB3
    brk                             ; FFB4
    brk                             ; FFB5
    brk                             ; FFB6
    brk                             ; FFB7
    brk                             ; FFB8
    brk                             ; FFB9
    brk                             ; FFBA
    brk                             ; FFBB
    brk                             ; FFBC
    brk                             ; FFBD
    brk                             ; FFBE
    brk                             ; FFBF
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
