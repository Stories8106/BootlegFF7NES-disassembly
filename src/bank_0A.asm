; Bank 0A  (file offset $050010)
; first written by tools/make_src.py (code/data split by tools/trace_code.py, data layouts by tools/src_data.py);
; edited by hand since. Address comments are where a line was in the original ROM
.include "ram.inc"
.segment "BANK0A"

MsgSet_5:
    .word MsgTable_5                                                ; 8000
MsgSet_6:
    .word MsgTable_6                                                ; 8002
MsgSet_F:
    .word MsgTable_F                                                ; 8004
    .byte $FF,$FF,$40                                               ; 8006
MsgTable_5:
    .word Msg_5_00, Msg_5_01, Msg_5_02, Msg_5_03                    ; 8009
    .word Msg_5_04, Msg_5_05, Msg_5_06, Msg_5_07                    ; 8011
    .word Msg_5_08, Msg_5_09, Msg_5_0A, Msg_5_0B                    ; 8019
    .word Msg_5_0C, Msg_5_0D, Msg_5_0E, Msg_5_0F                    ; 8021
    .word Msg_5_10, Msg_5_11, Msg_5_12, Msg_5_13                    ; 8029
    .word Msg_5_14, Msg_5_15, Msg_5_16, Msg_5_17                    ; 8031
    .word Msg_5_18, Msg_5_19, Msg_5_1A, Msg_5_1B                    ; 8039
    .word Msg_5_1C, Msg_5_1D, Msg_5_1E, Msg_5_1F                    ; 8041
    .word Msg_5_20, Msg_5_21, Msg_5_22, Msg_5_23                    ; 8049
    .word Msg_5_24, Msg_5_25, Msg_5_26, Msg_5_27                    ; 8051
    .word Msg_5_28, Msg_5_29, Msg_5_2A, Msg_5_2B                    ; 8059
    .word Msg_5_2C, Msg_5_2D, Msg_5_2E, Msg_5_2F                    ; 8061
    .word Msg_5_30, Msg_5_31, Msg_5_32, Msg_5_33                    ; 8069
    .word Msg_5_34, Msg_5_35, Msg_5_36, Msg_5_37                    ; 8071
    .word Msg_5_38, Msg_5_39, Msg_5_3A, Msg_5_3B                    ; 8079
    .word Msg_5_3C, Msg_5_3D, Msg_5_3E, Msg_5_3F                    ; 8081
    .word Msg_5_40, Msg_5_41, Msg_5_42, Msg_5_43                    ; 8089
    .word Msg_5_44, Msg_5_45, Msg_5_46, Msg_5_47                    ; 8091
    .word Msg_5_48, Msg_5_49, Msg_5_4A, Msg_5_4B                    ; 8099
    .word Msg_5_4C, Msg_5_4D, Msg_5_4E, Msg_5_4F                    ; 80A1
    .word Msg_5_50, Msg_5_51, Msg_5_52, Msg_5_53                    ; 80A9
    .word Msg_5_54, Msg_5_55, Msg_5_56, Msg_5_57                    ; 80B1
    .word Msg_5_58, Msg_5_59, Msg_5_5A, Msg_5_5B                    ; 80B9
    .word Msg_5_5C, Msg_5_5D, Msg_5_5E, Msg_5_5F                    ; 80C1
    .word Msg_5_60, Msg_5_61, Msg_5_62, Msg_5_63                    ; 80C9
    .word Msg_5_64, Msg_5_65, Msg_5_66, Msg_5_67                    ; 80D1
    .word Msg_5_68, Msg_5_69, Msg_5_6A, Msg_5_6B                    ; 80D9
    .word Msg_5_6C, Msg_5_6D, Msg_5_6E, Msg_5_6F                    ; 80E1
    .word Msg_5_70, Msg_5_71, Msg_5_72, Msg_5_73                    ; 80E9
    .word Msg_5_74, Msg_5_75, Msg_5_6E+24, Msg_5_6F+56              ; 80F1
    .word Msg_5_6F+70, Msg_5_72+27, Msg_5_73+16, Msg_5_73+25        ; 80F9
    .word Msg_5_7C, Msg_5_7D, Msg_5_7E, Msg_5_7F                    ; 8101
    .word Msg_5_80, Msg_5_81, Msg_5_82, Msg_5_83                    ; 8109
    .word Msg_5_84, Msg_5_85, Msg_5_86, Msg_5_87                    ; 8111
    .word Msg_5_88, Msg_5_89, Msg_5_8A, Msg_5_8B                    ; 8119
    .word Msg_5_8C, Msg_5_8D, Msg_5_8E, Msg_5_8F                    ; 8121
    .word Msg_5_90, Msg_5_91, Msg_5_92, Msg_5_93                    ; 8129
    .word Msg_5_94, Msg_5_95, Msg_5_96, Msg_5_97                    ; 8131
    .word Msg_5_98, Msg_5_99, Msg_5_9A, Msg_5_9B                    ; 8139
    .word Msg_5_9C, Msg_5_9D, Msg_5_9E, Msg_5_9F                    ; 8141
    .word Msg_5_A0, $0000, $0000, $0000                             ; 8149
    .word $0000, Msg_5_A5, Msg_5_A6, Msg_5_A7                       ; 8151
    .word Msg_5_A8, Msg_5_A9, Msg_5_AA, Msg_5_AB                    ; 8159
    .word Msg_5_AC, Msg_5_AD, Msg_5_AE, Msg_5_AF                    ; 8161
    .word Msg_5_B0, Msg_5_B1, Msg_5_B2, Msg_5_B3                    ; 8169
    .word Msg_5_B4, Msg_5_B5, Msg_5_B6, Msg_5_B7                    ; 8171
    .word Msg_5_B8, Msg_5_B9, Msg_5_BA, Msg_5_BB                    ; 8179
    .word Msg_5_BC, Msg_5_BD, Msg_5_BE, Msg_5_BF                    ; 8181
    .word Msg_5_C0, Msg_5_C1, Msg_5_C2, Msg_5_C3                    ; 8189
    .word Msg_5_C4, Msg_5_C5, Msg_5_C6, Msg_5_C7                    ; 8191
    .word Msg_5_C8, Msg_5_C9, Msg_5_CA, Msg_5_CB                    ; 8199
    .word Msg_5_CC, Msg_5_CD, Msg_5_CE, Msg_5_CF                    ; 81A1
    .word Msg_5_D0, Msg_5_D1, Msg_5_D2, Msg_5_D3                    ; 81A9
    .word Msg_5_D4, Msg_5_D5, Msg_5_D6, Msg_5_D7                    ; 81B1
    .word Msg_5_D8, Msg_5_D9, Msg_5_DA, Msg_5_DB                    ; 81B9
    .word Msg_5_DC, Msg_5_DD, Msg_5_DE, Msg_5_DF                    ; 81C1
    .word Msg_5_E0, Msg_5_E1, Msg_5_E2, Msg_5_E3                    ; 81C9
    .word Msg_5_E4, Msg_5_E5, Msg_5_E6, Msg_5_E7                    ; 81D1
    .word Msg_5_E8, Msg_5_E9, Msg_5_EA, Msg_5_EB                    ; 81D9
    .word Msg_5_EC, Msg_5_ED, Msg_5_EE, Msg_5_EF                    ; 81E1
    .word Msg_5_F0, Msg_5_F1, Msg_5_F2, Msg_5_F3                    ; 81E9
    .word Msg_5_F4, Msg_5_F5, Msg_5_F6, Msg_5_F7                    ; 81F1
    .word Msg_5_F8, Msg_5_F9, Msg_5_FA, Msg_5_FB                    ; 81F9
    .word Msg_5_FC, Msg_5_FD, Msg_5_FE                              ; 8201
Msg_5_00:
    .byte "@2He's dead__The\"                                       ; 8207
    .byte "leader of Shinra,\"                                      ; 8218
    .byte "Inc is dead.",$0A                                        ; 822A
Msg_5_01:
    .byte "@3Then this sword\"                                      ; 8237
    .byte "must be_!?",$0A                                          ; 8249
Msg_5_02:
    .byte "@1Sephiroth's!",$0A                                      ; 8254
Msg_5_03:
    .byte "@3__Sephiroth is\"                                       ; 8263
    .byte "alive?",$0A                                              ; 8274
Msg_5_04:
    .byte "@1__Looks like it.\"                                     ; 827B
    .byte "Only Sephiroth can\"                                     ; 828E
    .byte "use that sword.",$0A                                     ; 82A1
Msg_5_05:
    .byte "@2Who cares who did\"                                    ; 82B1
    .byte "it!?This is the endof the Shinra now!",$0A               ; 82C5
    .byte $FF,$FF                                                   ; 82EB
Msg_5_06:
    .byte "P,p,p,please,don't\"                                     ; 82ED
    .byte "kill me!",$0A                                            ; 8300
Msg_5_07:
    .byte "@1What happened?",$0A                                    ; 8309
    .byte $FF,$FF                                                   ; 831A
Msg_5_08:
    .byte "Se__Sephiroth.\"                                         ; 831C
    .byte "Sephiroth came.",$0A                                     ; 832B
Msg_5_09:
    .byte "@1Did you see him?Didyou see Sephiroth?",$0A             ; 833B
    .byte $FF,$FF                                                   ; 8363
Msg_5_0A:
    .byte "Yeah,I saw him!I\"                                       ; 8365
    .byte "saw him with my owneyes!",$0A                            ; 8376
Msg_5_0B:
    .byte "@1You really saw him?",$0A                               ; 838F
    .byte $FF,$FF                                                   ; 83A5
Msg_5_0C:
    .byte "Uh!Would I lie to\"                                      ; 83A7
    .byte "you at a time like\"                                     ; 83B9
    .byte "this!?And I heard\"                                      ; 83CC
    .byte "his voice too!Um,hewas saying\"                          ; 83DE
    .byte "something about notletting us have thePromised L"        ; 83FC
    .byte "and.",$0A                                                ; 842C
Msg_5_0D:
    .byte "@3Then what?Does thatmean that the\"                     ; 8431
    .byte "Promised Land\"                                          ; 8454
    .byte "really exists and\"                                      ; 8462
    .byte "that Sephiroth's\"                                       ; 8474
    .byte "here to save it\"                                        ; 8485
    .byte "from Shinra?",$0A                                        ; 8495
Msg_5_0E:
    .byte "@2So he's a good guy\"                                   ; 84A2
    .byte "then?",$0A                                               ; 84B7
Msg_5_0F:
    .byte "@1Save the Promised\"                                    ; 84BD
    .byte "Land?A good guy?No\"                                     ; 84D1
    .byte "way!It's not that\"                                      ; 84E4
    .byte "simple!I know him!\"                                     ; 84F6
    .byte "Sephiroth's missionis different!",$0A                    ; 8509
Msg_5_10:
    .byte "@2Rufus!&*%$!I forgotabout him!",$0A                     ; 852A
Msg_5_11:
    .byte "@3Who's that?",$0A                                       ; 854A
Msg_5_12:
    .byte "@2Vice President\"                                       ; 8558
    .byte "Rufus.The\"                                              ; 8569
    .byte "President's son.",$0A                                    ; 8573
Msg_5_13:
    .byte "@3I wonder what kind\"                                   ; 8584
    .byte "of person he is__",$0A                                   ; 8599
Msg_5_14:
    .byte "@4I've heard that no\"                                   ; 85AB
    .byte "one's ever seen himbleed or cry.",$0A                    ; 85C0
Msg_5_15:
    .byte "@2I heard that he's\"                                    ; 85E1
    .byte "been assigned\"                                          ; 85F5
    .byte "somewhere else for\"                                     ; 8603
    .byte "a long time__",$0A                                       ; 8616
Msg_5_16:
    .byte "@5I only know his\"                                      ; 8624
    .byte "name.",$0A                                               ; 8636
Msg_5_17:
    .byte "@>Rufus:So__So\"                                         ; 863C
    .byte "Sephiroth was\"                                          ; 864B
    .byte "actually here__By\"                                      ; 8659
    .byte "the way.",$0A                                            ; 866B
Msg_5_18:
    .byte "@>Who are you guys?",$0A                                 ; 8674
Msg_5_19:
    .byte "@1I'm Cloud,former\"                                     ; 8688
    .byte "SOLDIER 1st Class!",$0A                                  ; 869B
Msg_5_1A:
    .byte "@2I'm from AVALANCHE!",$0A                               ; 86AE
Msg_5_1B:
    .byte "@3Same here!",$0A                                        ; 86C4
Msg_5_1C:
    .byte "@4__a flower girl\"                                      ; 86D1
    .byte "from the slums.",$0A                                     ; 86E3
Msg_5_1D:
    .byte "@5A research\"                                           ; 86F3
    .byte "specimen.",$0A                                           ; 8700
Msg_5_1E:
    .byte "@>What a crew__Well,\"                                   ; 870A
    .byte "I'm Rufus.The\"                                          ; 871F
    .byte "President of\"                                           ; 872D
    .byte "Shinra,Inc.",$0A                                         ; 873A
Msg_5_1F:
    .byte "@2You only President,'cause your old mandied!",$0A       ; 8746
Msg_5_20:
    .byte "@>That's right.I'll\"                                    ; 8774
    .byte "let you hear my newappointment speech.",$0A              ; 8788
Msg_5_21:
    .byte "@>Old man tried to\"                                     ; 87AF
    .byte "control the world\"                                      ; 87C2
    .byte "with money.It seemsto have been\"                        ; 87D4
    .byte "working.",$0A                                            ; 87F4
Msg_5_22:
    .byte "@>The population\"                                       ; 87FD
    .byte "thought that Shinrawould protect them.",$0A              ; 880E
Msg_5_23:
    .byte "@>Work at Shinra,get\"                                   ; 8835
    .byte "your pay.If a\"                                          ; 884A
    .byte "terrorist attacks,\"                                     ; 8858
    .byte "the Shinra army\"                                        ; 886B
    .byte "will help you.It\"                                       ; 887B
    .byte "looks perfect on\"                                       ; 888C
    .byte "the outside.But,I\"                                      ; 889D
    .byte "do things\"                                              ; 88AF
    .byte "differently.I'll\"                                       ; 88B9
    .byte "control the world\"                                      ; 88CA
    .byte "with fear.It takes\"                                     ; 88DC
    .byte "too much to do it\"                                      ; 88EF
    .byte "like my old man.",$0A                                    ; 8901
Msg_5_24:
    .byte "@>A little fear will\"                                   ; 8912
    .byte "control the minds\"                                      ; 8927
    .byte "of the common\"                                          ; 8939
    .byte "people.There's no\"                                      ; 8947
    .byte "reason to waste\"                                        ; 8959
    .byte "money on them.",$0A                                      ; 8969
Msg_5_25:
    .byte "@3He likes to make\"                                     ; 8978
    .byte "speeches just like\"                                     ; 898B
    .byte "his father.",$0A                                         ; 899E
Msg_5_26:
    .byte "@1Get outta this\"                                       ; 89AA
    .byte "building with\"                                          ; 89BB
    .byte "Aeris!",$0A                                              ; 89C9
Msg_5_27:
    .byte "@2What?",$0A                                             ; 89D0
Msg_5_28:
    .byte "@1I'll explain later!Barret!This is the\"                ; 89D8
    .byte "real crisis for thePlanet!",$0A                          ; 8A00
Msg_5_29:
    .byte "@2The hell's that\"                                      ; 8A1B
    .byte "supposed to mean?",$0A                                   ; 8A2D
Msg_5_2A:
    .byte "@1I'll tell you\"                                        ; 8A3F
    .byte "later!Just take my\"                                     ; 8A4F
    .byte "word for it!I'll goafter I take care\"                   ; 8A62
    .byte "of him!",$0A                                             ; 8A87
Msg_5_2B:
    .byte "@2Awright,Cloud!",$0A                                    ; 8A8F
Msg_5_2C:
    .byte "@4Cloud__I just\"                                        ; 8AA0
    .byte "thought of\"                                             ; 8AB0
    .byte "something.",$0A                                          ; 8ABB
Msg_5_2D:
    .byte "@3__I'll wait for\"                                      ; 8AC6
    .byte "Cloud!Everyone,get\"                                     ; 8AD8
    .byte "to the elevator!",$0A                                    ; 8AEB
Msg_5_2E:
    .byte "@4Hmm,it's going to\"                                    ; 8AFC
    .byte "get pretty ugly\"                                        ; 8B10
    .byte "from here on.",$0A                                       ; 8B20
Msg_5_2F:
    .byte "@>Why do you want to\"                                   ; 8B2E
    .byte "fight me?",$0A                                           ; 8B43
Msg_5_30:
    .byte "@1You seek the\"                                         ; 8B4D
    .byte "Promised Land and\"                                      ; 8B5C
    .byte "Sephiroth.",$0A                                          ; 8B6E
Msg_5_31:
    .byte "@>Hm,exactly.Mm?Did\"                                    ; 8B79
    .byte "you know that\"                                          ; 8B8D
    .byte "Sephiroth is an\"                                        ; 8B9B
    .byte "Ancient?",$0A                                            ; 8BAB
Msg_5_32:
    .byte "@1A lot has happened.Anyway,I can't let\"                ; 8BB4
    .byte "either you or\"                                          ; 8BDC
    .byte "Sephiroth have the\"                                     ; 8BEA
    .byte "Promised Land!",$0A                                      ; 8BFD
Msg_5_33:
    .byte "@>I see.I guess this\"                                   ; 8C0C
    .byte "means we won't\"                                         ; 8C21
    .byte "become friends.",$0A                                     ; 8C30
Msg_5_34:
    .byte "@>Heh__That's all fortoday.",$0A                         ; 8C40
Msg_5_35:
    .byte "@3Where's Rufus?",$0A                                    ; 8C5C
Msg_5_36:
    .byte "@1I couldn't finish\"                                    ; 8C6D
    .byte "'em.Looks like\"                                         ; 8C81
    .byte "this's gonna get\"                                       ; 8C90
    .byte "complicated.",$0A                                        ; 8CA1
Msg_5_37:
    .byte "@2I'll go on ahead!\"                                    ; 8CAE
    .byte "*&^%(*__surrounded,huh?If I was alone\"                  ; 8CC2
    .byte "this wouldn't be a\"                                     ; 8CE8
    .byte "thang but,I gotta\"                                      ; 8CFB
    .byte "reputation to\"                                          ; 8D0D
    .byte "protect.",$0A                                            ; 8D1B
Msg_5_38:
    .byte "@4You all get out\"                                      ; 8D24
    .byte "while you can.It's\"                                     ; 8D36
    .byte "not you they're\"                                        ; 8D49
    .byte "after__it's me.",$0A                                     ; 8D59
Msg_5_39:
    .byte "@2Yeah,well that\"                                       ; 8D69
    .byte "ain't happenin'.Yougot caught up in\"                    ; 8D7A
    .byte "this over Marlene.\"                                     ; 8D9E
    .byte "Now,it's my turn towatch out for you!",$0A               ; 8DB1
Msg_5_3A:
    .byte "@2Ok,playtime's over\"                                   ; 8DD7
    .byte "for you jackasses__",$0A                                 ; 8DEC
Msg_5_3B:
    .byte "@4Thank you,Mr.\"                                        ; 8E00
    .byte "Barret!",$0A                                             ; 8E10
Msg_5_3C:
    .byte "@2Who you callin' Mr.Barret?That don't\"                 ; 8E18
    .byte "sound right!",$0A                                        ; 8E3F
Msg_5_3D:
    .byte "@5Well then__If you\"                                    ; 8E4C
    .byte "are through\"                                            ; 8E60
    .byte "talking,may I\"                                          ; 8E6C
    .byte "suggest that we\"                                        ; 8E7A
    .byte "think of a way to\"                                      ; 8E8A
    .byte "get out of here.",$0A                                    ; 8E9C
Msg_5_3E:
    .byte "@2Huh?Oh,oh yeah__Youa cold man.Just\"                   ; 8EAD
    .byte "like somone else\"                                       ; 8ED2
    .byte "'round here I know.",$0A                                 ; 8EE3
Msg_5_3F:
    .byte "@5Did you say\"                                          ; 8EF7
    .byte "something?",$0A                                          ; 8F05
Msg_5_40:
    .byte "@2Notta thing.So\"                                       ; 8F10
    .byte "what're we gonna\"                                       ; 8F21
    .byte "do?",$0A                                                 ; 8F32
Msg_5_41:
    .byte "@3We can head out\"                                      ; 8F36
    .byte "that way!       \"                                       ; 8F48
    .byte "Let's hurry!",$0A                                        ; 8F59
    .byte $30,$30,$30,$30,$30,$30                                   ; 8F66
Msg_5_42:
    .byte "@2Nowhere else to\"                                      ; 8F6C
    .byte "go__",$0A                                                ; 8F7E
Msg_5_43:
    .byte "@1I have things to\"                                     ; 8F83
    .byte "settle__",$0A                                            ; 8F96
Msg_5_44:
    .byte "@3We're all in this\"                                    ; 8F9F
    .byte "together.",$0A                                           ; 8FB3
Msg_5_45:
    .byte "@2Well,what do we do\"                                   ; 8FBD
    .byte "now?",$0A                                                ; 8FD2
Msg_5_46:
    .byte "@1Sephiroth is alive.I__I have to settlethe scor"        ; 8FD7
    .byte "e.",$0A                                                  ; 9007
Msg_5_47:
    .byte "@2And that'll save\"                                     ; 900A
    .byte "the Planet?",$0A                                         ; 901D
Msg_5_48:
    .byte "@1Seems like it.",$0A                                    ; 9029
Msg_5_49:
    .byte "@2Awright,I'm going.",$0A                                ; 903A
Msg_5_4A:
    .byte "@4I'll go too__I havethings that I want\"                ; 904F
    .byte "to find out.",$0A                                        ; 9077
Msg_5_4B:
    .byte "@1About the Ancients?",$0A                               ; 9084
Msg_5_4C:
    .byte "@4__Many things.",$0A                                    ; 909A
Msg_5_4D:
    .byte "@3I guess this's goodbye,Midgar.",$0A                    ; 90AB
Msg_5_4E:
    .byte "@5I'm going back to\"                                    ; 90CC
    .byte "my hometown.I'll gowith you as far as\"                  ; 90E0
    .byte "that.",$0A                                               ; 9106
Msg_5_4F:
    .byte "@3I guess this is thestart of our\"                      ; 910C
    .byte "journey__",$0A                                           ; 912E
Msg_5_50:
    .byte "@1You hate traveling?",$0A                               ; 9138
Msg_5_51:
    .byte "@3I don't know.But,I\"                                   ; 914E
    .byte "don't have anywhereelse to go.So I\"                     ; 9163
    .byte "guess it doesn't\"                                       ; 9186
    .byte "really matter\"                                          ; 9197
    .byte "whether I like to\"                                      ; 91A5
    .byte "travel or not.",$0A                                      ; 91B7
Msg_5_52:
    .byte "@4You know what?This\"                                   ; 91C6
    .byte "is the first time\"                                      ; 91DB
    .byte "I've ever left\"                                         ; 91ED
    .byte "Midgar__",$0A                                            ; 91FC
Msg_5_53:
    .byte "@1It's dangerous.You\"                                   ; 9205
    .byte "sure you want to\"                                       ; 921A
    .byte "go?",$0A                                                 ; 922B
Msg_5_54:
    .byte "@4I thought you'd saythat!",$0A                          ; 922F
Msg_5_55:
    .byte "@2We told Aeris's momto go somewhere\"                   ; 924A
    .byte "safe,so Marlene\"                                        ; 926F
    .byte "should be safe too.",$0A                                 ; 927F
Msg_5_56:
    .byte "@1Yeah,she should be.",$0A                               ; 9293
Msg_5_57:
    .byte "@4She said she didn'twant to stay in\"                   ; 92A9
    .byte "Midgar anymore__\"                                       ; 92CE
    .byte "Maybe it's for the\"                                     ; 92DF
    .byte "best.",$0A                                               ; 92F2
Msg_5_58:
    .byte "@1Then__Let's go!",$0A                                   ; 92F8
Msg_5_59:
    .byte "@2We need a group\"                                      ; 930A
    .byte "leader for our\"                                         ; 931C
    .byte "journey.'Course\"                                        ; 932B
    .byte "only me could be\"                                       ; 933B
    .byte "the leader.",$0A                                         ; 934C
Msg_5_5A:
    .byte "@3You think so_?",$0A                                    ; 9358
Msg_5_5B:
    .byte "@4It would have to beCloud.",$0A                         ; 9369
Msg_5_5C:
    .byte "@2^#$^%__awright.Go\"                                    ; 9385
    .byte "Northeast to a towncalled Kalm.If\"                      ; 9399
    .byte "something happens,\"                                     ; 93BB
    .byte "we'll meet up\"                                          ; 93CE
    .byte "there.",$0A                                              ; 93DC
Msg_5_5D:
    .byte "@3So this is Kalm?",$0A                                  ; 93E3
Msg_5_5E:
    .byte "@4Let's head to the\"                                    ; 93F6
    .byte "Inn.",$0A                                                ; 940A
Msg_5_5F:
    .byte "@3Let's go Cloud.",$0A                                   ; 940F
Msg_5_60:
    .byte "@2So Cloud, let's\"                                      ; 9421
    .byte "hear your story__\"                                      ; 9433
    .byte "You know,about you and Sephiroth.",$0A                   ; 9445
Msg_5_61:
    .byte "@1__I wanted to be\"                                     ; 9467
    .byte "like Sephiroth, so\"                                     ; 947A
    .byte "I joined SOLDIER.\"                                      ; 948D
    .byte "After working with\"                                     ; 949F
    .byte "Sephiroth on a few\"                                     ; 94B2
    .byte "missions, we\"                                           ; 94C5
    .byte "became friends.",$0A                                     ; 94D2
Msg_5_62:
    .byte "@2You call that a\"                                      ; 94E2
    .byte "friend?",$0A                                             ; 94F4
Msg_5_63:
    .byte "@1Yeah, well__He's\"                                     ; 94FC
    .byte "older than me, and he hardly ever\"                      ; 950F
    .byte "spoke about himself",$0A                                 ; 9531
Msg_5_64:
    .byte "@1We trusted each\"                                      ; 9545
    .byte "other. Until one\"                                       ; 9557
    .byte "day__",$0A                                               ; 9568
Msg_5_65:
    .byte "@1We were sent on a\"                                    ; 956E
    .byte "mision to Nibelheimto investigate a\"                    ; 9582
    .byte "malfunctioning\"                                         ; 95A6
    .byte "reactor. Tifa was\"                                      ; 95B5
    .byte "our guide to lead\"                                      ; 95C7
    .byte "us to the reactor.",$0A                                  ; 95D9
    .byte $65,$20,$72,$65,$61,$63,$74,$6F,$72,$2E,$0A               ; 95EC
Msg_5_66:
    .byte "@1Inside the reactor we discovered\"                     ; 95F7
    .byte "creatures created\"                                      ; 961A
    .byte "by Shinra. Normal\"                                      ; 962C
    .byte "SODIER members are\"                                     ; 963E
    .byte "exposed to mako\"                                        ; 9651
    .byte "But these people\"                                       ; 9661
    .byte "were exposed to\"                                        ; 9672
    .byte "high amounts of\"                                        ; 9682
    .byte "Mako. Sephiroth\"                                        ; 9692
    .byte "was unlike normal\"                                      ; 96A2
    .byte "members of SOLDIER_",$0A                                 ; 96B4
Msg_5_67:
    .byte "@1After realizing he\"                                   ; 96C8
    .byte "may have been made\"                                     ; 96DD
    .byte "the same way as\"                                        ; 96F0
    .byte "those monsters, he\"                                     ; 9700
    .byte "went into the\"                                          ; 9713
    .byte "Shinra mansion and\"                                     ; 9721
    .byte "learned about the\"                                      ; 9734
    .byte "Cetra and The\"                                          ; 9746
    .byte "Jenova Project. A\"                                      ; 9754
    .byte "project to create\"                                      ; 9766
    .byte "a human with the\"                                       ; 9778
    .byte "powers of the Cetraby using Jenova's\"                   ; 9789
    .byte "cells. He went mad\"                                     ; 97AE
    .byte "and set the town\"                                       ; 97C1
    .byte "on fire, my family,and friends were\"                    ; 97D2
    .byte "killed.",$0A                                             ; 97F6
Msg_5_68:
    .byte "@3My father__",$0A                                       ; 97FE
Msg_5_69:
    .byte "@1Tifa went after\"                                      ; 980C
    .byte "him. Inside the\"                                        ; 981E
    .byte "reactor I found\"                                        ; 982E
    .byte "Tifa injured.\"                                          ; 983E
    .byte "I went after\"                                           ; 984C
    .byte "Sephiroth.",$0A                                          ; 9859
Msg_5_6A:
    .byte "@1Sephiroth found\"                                      ; 9864
    .byte "his mother, Jenova\"                                     ; 9876
    .byte "He believed she\"                                        ; 9889
    .byte "was destined to\"                                        ; 9899
    .byte "rule the world__\"                                       ; 98A9
    .byte "and that's the end\"                                     ; 98BA
    .byte "of my story.",$0A                                        ; 98CD
Msg_5_6B:
    .byte "@4What happened to\"                                     ; 98DA
    .byte "Sephiroth?",$0A                                          ; 98ED
Msg_5_6C:
    .byte "@1In terms of skill\"                                    ; 98F8
    .byte "I couldn't have\"                                        ; 990C
    .byte "killed him.",$0A                                         ; 991C
Msg_5_6D:
    .byte "@3Official records\"                                     ; 9928
    .byte "state Sephiroth is\"                                     ; 993B
    .byte "dead.",$0A                                               ; 994E
Msg_5_6E:
    .byte "@4Shinra owns the\"                                      ; 9954
    .byte "paper,so you can't\"                                     ; 9966
    .byte "rely on them.",$0A                                       ; 9979
Msg_5_6F:
    .byte "@1I want to know\"                                       ; 9987
    .byte "what happened then.I challenged\"                        ; 9998
    .byte "Sephiroth and lived Why didn't he kill me?",$0A          ; 99B8
Msg_5_70:
    .byte "@4What about\"                                           ; 99E3
    .byte "Jenova?",$0A                                             ; 99F0
Msg_5_71:
    .byte "@1Shinra shipped it\"                                    ; 99F8
    .byte "to Midgar.",$0A                                          ; 9A0C
Msg_5_72:
    .byte "@4It was missing\"                                       ; 9A17
    .byte "from the Shinra\"                                        ; 9A28
    .byte "building.",$0A                                           ; 9A38
Msg_5_73:
    .byte "@2Damn! Don't none ofthis make sense!\"                  ; 9A42
    .byte "I'm going!",$0A                                          ; 9A68
Msg_5_74:
    .byte "@5__what a\"                                             ; 9A73
    .byte "fascinating story",$0A                                   ; 9A7E
Msg_5_75:
    .byte "@3Let's get going",$0A                                   ; 9A90
Msg_5_7C:
    .byte "Some guy in a\"                                          ; 9AA2
    .byte "black cloak walked\"                                     ; 9AB0
    .byte "east towards that\"                                      ; 9AC3
    .byte "grassy field.",$0A                                       ; 9AD5
Msg_5_7D:
    .byte "And he's got this\"                                      ; 9AE3
    .byte "killer sword,and islooking REAL\"                        ; 9AF5
    .byte "scary__",$0A                                             ; 9B15
    .byte $79,$5F,$5F,$0A                                           ; 9B1D
Msg_5_7E:
    .byte "Thanks to Shinra,\"                                      ; 9B21
    .byte "Inc developing Makoenergy for us,\"                      ; 9B33
    .byte "everything's more\"                                      ; 9B55
    .byte "convenient now.",$0A                                     ; 9B67
Msg_5_7F:
    .byte "The famous floatingcity,Midgar__Just\"                   ; 9B77
    .byte "once I'd love to\"                                       ; 9B9C
    .byte "see it in person.",$0A                                   ; 9BAD
Msg_5_80:
    .byte "I heard Pres.Shinrawas killed.And his\"                  ; 9BBF
    .byte "son Rufus,the new\"                                      ; 9BE5
    .byte "president,was badlyhurt.",$0A                            ; 9BF7
Msg_5_81:
    .byte "Hey,I bet that's\"                                       ; 9C10
    .byte "news to you?",$0A                                        ; 9C21
Msg_5_82:
    .byte "Heh,heh,heh__This\"                                      ; 9C2E
    .byte "is just between us.I heard it was thatthere Ava-"        ; 9C40
    .byte "whaddya\"                                                ; 9C70
    .byte "call-ums that\"                                          ; 9C78
    .byte "attacked the Pres.\"                                     ; 9C86
    .byte "Shinra and his son.",$0A                                 ; 9C99
Msg_5_83:
    .byte "Shinra is leading\"                                      ; 9CAD
    .byte "the world around bythe nose,and you\"                    ; 9CBF
    .byte "guys are just gonnasit back and take\"                   ; 9CE3
    .byte "it?",$0A                                                 ; 9D08
Msg_5_84:
    .byte "I hear that the\"                                        ; 9D0C
    .byte "natural resources\"                                      ; 9D1C
    .byte "near the reactors\"                                      ; 9D2E
    .byte "are being sucked\"                                       ; 9D40
    .byte "dry.We're better\"                                       ; 9D51
    .byte "off with them\"                                          ; 9D62
    .byte "bringing in the\"                                        ; 9D70
    .byte "Mako energy.",$0A                                        ; 9D80
Msg_5_85:
    .byte "My old man was a\"                                       ; 9D8D
    .byte "miner,but he\"                                           ; 9D9E
    .byte "couldn't go to workafter monsters\"                      ; 9DAB
    .byte "started appearing\"                                      ; 9DCD
    .byte "in the Mythril\"                                         ; 9DDF
    .byte "Mine.Now all he\"                                        ; 9DEE
    .byte "does is sit around\"                                     ; 9DFE
    .byte "getting drunk in\"                                       ; 9E11
    .byte "the bar__",$0A                                           ; 9E22
Msg_5_86:
    .byte "Is it true that\"                                        ; 9E2C
    .byte "Shinra made a\"                                          ; 9E3C
    .byte "Monster?",$0A                                            ; 9E4A
Msg_5_87:
    .byte "Yeah,well,either\"                                       ; 9E53
    .byte "way,as long as\"                                         ; 9E64
    .byte "we're using the\"                                        ; 9E73
    .byte "reactor,we can't\"                                       ; 9E83
    .byte "stand up to Shinra.",$0A                                 ; 9E94
Msg_5_88:
    .byte "I got my health,andenough to eat__\"                     ; 9EA8
    .byte "all's well.",$0A                                         ; 9ECB
Msg_5_89:
    .byte "Thanks to Mako\"                                         ; 9ED7
    .byte "energy,life's\"                                          ; 9EE6
    .byte "pretty darn\"                                            ; 9EF4
    .byte "convenient.Thanks\"                                      ; 9F00
    .byte "to Shinra.Don't youthink?",$0A                           ; 9F12
Msg_5_8A:
    .byte "Yeah,Mako energy's\"                                     ; 9F2C
    .byte "made our lives mucheasier.And it's allthanks to "        ; 9F3F
    .byte "Shinra,\"                                                ; 9F6F
    .byte "Inc.",$0A                                                ; 9F77
Msg_5_8B:
    .byte "Mako energy's made\"                                     ; 9F7C
    .byte "things a lot more\"                                      ; 9F8F
    .byte "convenient__But\"                                        ; 9FA1
    .byte "seems like a lot ofplants and animals\"                  ; 9FB1
    .byte "have been\"                                              ; 9FD7
    .byte "disappearing at a\"                                      ; 9FE1
    .byte "rapid pace.I think\"                                     ; 9FF3
    .byte "the old life was\"                                       ; A006
    .byte "better.Don't you\"                                       ; A017
    .byte "think so?",$0A                                           ; A028
Msg_5_8C:
    .byte "Me?I used to work\"                                      ; A032
    .byte "in a coal mine downsouth called\"                        ; A044
    .byte "Mythril Mine.But,\"                                      ; A064
    .byte "right around then,\"                                     ; A076
    .byte "monsters started\"                                       ; A089
    .byte "appearing.After\"                                        ; A09A
    .byte "that,business went\"                                     ; A0AA
    .byte "to pot and now I\"                                       ; A0BD
    .byte "spend the days heredrinking.",$0A                        ; A0CE
Msg_5_8D:
    .byte "It seems there was\"                                     ; A0EB
    .byte "this group called\"                                      ; A0FE
    .byte "AVALANCHE runnin'\"                                      ; A110
    .byte "around,but I guess\"                                     ; A122
    .byte "they finally got\"                                       ; A135
    .byte "wiped out by\"                                           ; A146
    .byte "SOLDIER.",$0A                                            ; A153
Msg_5_8E:
    .byte "ChocoBill:Thinking\"                                     ; A15C
    .byte "of crossing the\"                                        ; A16F
    .byte "marshes?",$0A                                            ; A17F
Msg_5_8F:
    .byte "@1Yeah.",$0A                                             ; A188
Msg_5_90:
    .byte "Hmm,then it'll\"                                         ; A190
    .byte "probably be safer\"                                      ; A19F
    .byte "for you to get a\"                                       ; A1B1
    .byte "Chocobo.That way\"                                       ; A1C2
    .byte "you can zip throughthe marshes with\"                    ; A1D3
    .byte "the Chocobo.It's\"                                       ; A1F7
    .byte "the only way to\"                                        ; A208
    .byte "avoid being\"                                            ; A218
    .byte "attacked by the\"                                        ; A224
    .byte "Midgar Zolom.MidgarZolom_?It's a\"                       ; A234
    .byte "serpent-like\"                                           ; A255
    .byte "creature over 30\"                                       ; A262
    .byte "feet tall!It picks\"                                     ; A273
    .byte "up on footsteps\"                                        ; A286
    .byte "that enter the\"                                         ; A296
    .byte "marshes__And then,\"                                     ; A2A5
    .byte "BAM!It attacks!To\"                                      ; A2B8
    .byte "avoid that,buy a\"                                       ; A2CA
    .byte "Chocobo at the\"                                         ; A2DB
    .byte "ChocoBill and\"                                          ; A2EA
    .byte "ChocoBilly Chocobo\"                                     ; A2F8
    .byte "Farm.To purchase a\"                                     ; A30B
    .byte "Chocobo,please talkto my grandson.He'sin the Cho"        ; A31E
    .byte "cobo\"                                                   ; A34E
    .byte "stables at the far\"                                     ; A353
    .byte "right end of the\"                                       ; A366
    .byte "farm.",$0A                                               ; A377
Msg_5_91:
    .byte "ChocoBilly:Do you\"                                      ; A37D
    .byte "want a Chocobo?",$0A                                     ; A38F
Msg_5_92:
    .byte "@1Mmm__",$0A                                             ; A39F
Msg_5_93:
    .byte "@1Give me one.",$0A                                      ; A3A7
Msg_5_94:
    .byte "You old folks are\"                                      ; A3B6
    .byte "out of luck!",$0A                                        ; A3C8
Msg_5_95:
    .byte "@1Old folks_?",$0A                                       ; A3D5
Msg_5_96:
    .byte "We're all out of\"                                       ; A3E3
    .byte "Chocobos.I'm takingcare of those ones\"                  ; A3F4
    .byte "out there for\"                                          ; A41A
    .byte "someone else.",$0A                                       ; A428
Msg_5_97:
    .byte "You know,if you\"                                        ; A436
    .byte "really want a\"                                          ; A446
    .byte "Chocobo,you should\"                                     ; A454
    .byte "go out and catch\"                                       ; A467
    .byte "one.",$0A                                                ; A478
    .res 34, $30                                                    ; A47D
Msg_5_98:
    .byte "@1Where are they?",$0A                                   ; A49F
Msg_5_99:
    .byte "You see the ChocoboForest out there?\"                   ; A4B1
    .byte "Wild Chocobo's willappear in those\"                     ; A4D6
    .byte "areas.But,if you\"                                       ; A4F9
    .byte "don't have Chocobo\"                                     ; A50A
    .byte "Lure they won't\"                                        ; A51D
    .byte "come out.They're\"                                       ; A52D
    .byte "very cautious\"                                          ; A53E
    .byte "animals by nature.",$0A                                  ; A54C
Msg_5_9A:
    .byte "@1Chocobo Lure?",$0A                                     ; A55F
Msg_5_9B:
    .byte "Chocobo Lure is a\"                                      ; A56F
    .byte "type of materia\"                                        ; A581
    .byte "which attracts\"                                         ; A591
    .byte "Chocobos.If you\"                                        ; A5A0
    .byte "equip this,they'll\"                                     ; A5B0
    .byte "come to you.But,\"                                       ; A5C3
    .byte "without it,they\"                                        ; A5D4
    .byte "won't appear.",$0A                                       ; A5E4
Msg_5_9C:
    .byte "Want to know how tocatch a Chocobo?",$0A                 ; A5F2
Msg_5_9D:
    .byte "@1How do I catch one?     ",$0A                          ; A616
    .res 46, $30                                                    ; A631
Msg_5_9E:
    .byte "Go to Chocobo\"                                          ; A65F
    .byte "Forest and use the\"                                     ; A66D
    .byte "Chocobo Lure at thebig tree!Whatever\"                   ; A680
    .byte "you do,don't make\"                                      ; A6A5
    .byte "Chocobos angry.\"                                        ; A6B7
    .byte "They're usually\"                                        ; A6C7
    .byte "calm,but if you getthem angry,you'll\"                   ; A6D7
    .byte "get hurt.Oh,and\"                                        ; A6FC
    .byte "remember,once you\"                                      ; A70C
    .byte "get off a Chocobo,\"                                     ; A71E
    .byte "it'll escape.",$0A                                       ; A731
Msg_5_9F:
    .byte "Well then,shall we\"                                     ; A73F
    .byte "get down to\"                                            ; A752
    .byte "business?I'll sell\"                                     ; A75E
    .byte "you the Chocobo\"                                        ; A771
    .byte "Lure for 2000 gil,\"                                     ; A781
    .byte "right now.You want\"                                     ; A794
    .byte "it?",$0A                                                 ; A7A7
Msg_5_A5:
    .byte "Buy it          Don't buy it    ",$0A                    ; A7AB
Msg_5_A6:
    .byte "Don't buy.",$0A                                          ; A7CC
Msg_5_A7:
    .byte "Thanks!",$0A                                             ; A7D7
Msg_5_A8:
    .byte "Mmm,if you don't\"                                       ; A7DF
    .byte "have it,you'll\"                                         ; A7F0
    .byte "never catch one.",$0A                                    ; A7FF
Msg_5_A9:
    .byte "Chole:Wasn't it\"                                        ; A810
    .byte "really expensive?\"                                      ; A820
    .byte "But don't be mad atmy brother or\"                       ; A832
    .byte "Grandpa.Ever since\"                                     ; A853
    .byte "dad and mom died,\"                                      ; A866
    .byte "it's been like\"                                         ; A878
    .byte "this__",$0A                                              ; A887
Msg_5_AA:
    .byte "By the way,there\"                                       ; A88E
    .byte "was another person\"                                     ; A89F
    .byte "heading towards theMarshes.Without a\"                   ; A8B2
    .byte "Chocobo,the Midgar\"                                     ; A8D7
    .byte "Zolom probably got\"                                     ; A8EA
    .byte "him.It was a man ina Black Cape.",$0A                    ; A8FD
Msg_5_AB:
    .byte "@1Did Sephiroth__do\"                                    ; A91E
    .byte "this_?",$0A                                              ; A932
Msg_5_AC:
    .byte "@3Amazing__",$0A                                         ; A939
Msg_5_AD:
    .byte "@4Our enemy is\"                                         ; A945
    .byte "someone that could\"                                     ; A954
    .byte "do this_?",$0A                                           ; A967
Msg_5_AE:
    .byte "@EJust a second!",$0A                                    ; A971
Msg_5_AF:
    .byte "@3Who are you?",$0A                                      ; A982
Msg_5_B0:
    .byte "@EDo you know who I\"                                    ; A991
    .byte "am?",$0A                                                 ; A9A5
Msg_5_B1:
    .byte "@1From the Turks,\"                                      ; A9A9
    .byte "right?",$0A                                              ; A9BB
Msg_5_B2:
    .byte "@EWell if you know,\"                                    ; A9C2
    .byte "this won't take\"                                        ; A9D6
    .byte "long.It's difficultto explain what theTurks do__",$0A    ; A9E6
Msg_5_B3:
    .byte "@1Kidnapping,right?",$0A                                 ; AA17
Msg_5_B4:
    .byte "@ETo put it\"                                            ; AA2B
    .byte "negatively__you\"                                        ; AA37
    .byte "could say that__\"                                       ; AA47
    .byte "But,that's not all\"                                     ; AA58
    .byte "there is to it,\"                                        ; AA6B
    .byte "anymore__",$0A                                           ; AA7B
Msg_5_B5:
    .byte "@FIt's all right,\"                                      ; AA85
    .byte "Rude!I know you\"                                        ; AA97
    .byte "don't like\"                                             ; AAA7
    .byte "speeches,so don't\"                                      ; AAB2
    .byte "force it!",$0A                                           ; AAC4
Msg_5_B6:
    .byte "@ERude:__Then Elena,\"                                   ; AACE
    .byte "explain.",$0A                                            ; AAE3
Msg_5_B7:
    .byte "@FElena:I'm the\"                                        ; AAEC
    .byte "newest member of\"                                       ; AAFC
    .byte "the Turks,Elena.\"                                       ; AB0D
    .byte "Thanks to what you\"                                     ; AB1E
    .byte "did to Reno,we're\"                                      ; AB31
    .byte "short of people__\"                                      ; AB43
    .byte "Although,because ofthat,I got promotedto the Tur"        ; AB55
    .byte "ks__In\"                                                 ; AB85
    .byte "any case,our job isto find out where\"                   ; AB8C
    .byte "Sephiroth is\"                                           ; ABB1
    .byte "headed.And to try\"                                      ; ABBE
    .byte "and stop you every\"                                     ; ABD0
    .byte "step of the way.",$0A                                    ; ABE3
Msg_5_B8:
    .byte "@FWait a minute,it's\"                                   ; ABF4
    .byte "the other way\"                                          ; AC09
    .byte "around.You're the\"                                      ; AC17
    .byte "ones that are\"                                          ; AC29
    .byte "getting in our way.",$0A                                 ; AC37
Msg_5_B9:
    .byte "@C__Elena.You talk\"                                     ; AC4B
    .byte "too much.",$0A                                           ; AC5E
Msg_5_BA:
    .byte "@FMr Tseng!?",$0A                                        ; AC68
Msg_5_BB:
    .byte "@CNo need to tell\"                                      ; AC75
    .byte "them about our\"                                         ; AC87
    .byte "orders.",$0A                                             ; AC96
Msg_5_BC:
    .byte "@FSorry__Tseng.",$0A                                     ; AC9E
Msg_5_BD:
    .byte "@CI thought I gave\"                                     ; ACAE
    .byte "you other orders.\"                                      ; ACC1
    .byte "Now go.Don't forgetto file your\"                        ; ACD3
    .byte "report.",$0A                                             ; ACF3
Msg_5_BE:
    .byte "@FOh!Right!",$0A                                         ; ACFB
Msg_5_BF:
    .byte "@FVery well,Rude and\"                                   ; AD07
    .byte "I will go after\"                                        ; AD1C
    .byte "Sephiroth,who's\"                                        ; AD2C
    .byte "heading for Junon\"                                      ; AD3C
    .byte "Harbor!",$0A                                             ; AD4E
Msg_5_C0:
    .byte "@C__Elena.You don't\"                                    ; AD56
    .byte "seem to understand.",$0A                                 ; AD6A
Msg_5_C1:
    .byte "@FOh!I'm,I'm sorry__",$0A                                ; AD7E
Msg_5_C2:
    .byte "@C__Go.Don't let\"                                       ; AD93
    .byte "Sephiroth get away.",$0A                                 ; ADA4
Msg_5_C3:
    .byte "@EYes sir!",$0A                                          ; ADB8
Msg_5_C4:
    .byte "@FYes sir!",$0A                                          ; ADC3
Msg_5_C5:
    .byte "@E__Reno said he\"                                       ; ADCE
    .byte "wanted to see you\"                                      ; ADDF
    .byte "after the injuries\"                                     ; ADF1
    .byte "you gave him\"                                           ; AE04
    .byte "healed.He wants to\"                                     ; AE11
    .byte "show his affection\"                                     ; AE24
    .byte "for you all__with anew weapon.",$0A                      ; AE37
Msg_5_C6:
    .byte "@CWell,then__Aeris.\"                                    ; AE56
    .byte "Long time no see.\"                                      ; AE6A
    .byte "Looks like you got\"                                     ; AE7C
    .byte "away from Shinra\"                                       ; AE8F
    .byte "for a while,now\"                                        ; AEA0
    .byte "that Sephiroth\"                                         ; AEB0
    .byte "reappeared.",$0A                                         ; AEBF
Msg_5_C7:
    .byte "@4__so what are you\"                                    ; AECB
    .byte "saying?That I\"                                          ; AEDF
    .byte "should be grateful\"                                     ; AEED
    .byte "to Sephiroth?",$0A                                       ; AF00
Msg_5_C8:
    .byte "@CNo__Well,I won't beseeing too much of\"                ; AF0E
    .byte "you,so take care.",$0A                                   ; AF36
Msg_5_C9:
    .byte "@4__strange,hearing\"                                    ; AF48
    .byte "that from you.",$0A                                      ; AF5C
Msg_5_CA:
    .byte "@CWell then,stay out\"                                   ; AF6B
    .byte "of Shinra's way.",$0A                                    ; AF80
Msg_5_CB:
    .byte "@1What happened to\"                                     ; AF91
    .byte "this town?It's so\"                                      ; AFA4
    .byte "run-down__",$0A                                          ; AFB6
Msg_5_CC:
    .byte "Wow,now this is\"                                        ; AFC1
    .byte "rare.We almost\"                                         ; AFD1
    .byte "never have anyone\"                                      ; AFE0
    .byte "other than the\"                                         ; AFF2
    .byte "Shinra people visitthis town.",$0A                       ; B001
Msg_5_CD:
    .byte "Ever since__Shinra\"                                     ; B01F
    .byte "built that city up\"                                     ; B032
    .byte "above during the\"                                       ; B045
    .byte "war,__ugh,ugh.\"                                         ; B056
    .byte "There's been no\"                                        ; B065
    .byte "fish in the water!\"                                     ; B075
    .byte "It got so\"                                              ; B088
    .byte "polluted__phew__",$0A                                    ; B092
Msg_5_CE:
    .byte "@1What kinda place isthis?",$0A                          ; B0A3
Msg_5_CF:
    .byte "Who are you people?Where did you come\"                  ; B0BE
    .byte "from?",$0A                                               ; B0E4
Msg_5_D0:
    .byte "@1Did you see a man\"                                    ; B0EA
    .byte "with a black cape?",$0A                                  ; B0FE
Msg_5_D1:
    .byte "Hmm__I've never\"                                        ; B111
    .byte "seen that feller\"                                       ; B121
    .byte "before.",$0A                                             ; B132
Msg_5_D2:
    .byte "HEY!This is Shinra,Inc's elevator.\"                     ; B13A
    .byte "Don't be snooping\"                                      ; B15D
    .byte "around here!",$0A                                        ; B16F
Msg_5_D3:
    .byte "@PHey!Mr.Dolphin!",$0A                                   ; B17C
Msg_5_D4:
    .byte "@PPriscilla:My name\"                                    ; B18E
    .byte "is__Priscilla!Now\"                                      ; B1A2
    .byte "you say it.",$0A                                         ; B1B4
Msg_5_D5:
    .byte "@PWho are you guys?\"                                    ; B1C0
    .byte "Are you members of\"                                     ; B1D4
    .byte "the Shinra,Inc?",$0A                                     ; B1E7
Msg_5_D6:
    .byte "@3No you're wrong!We\"                                   ; B1F7
    .byte "have nothing to do\"                                     ; B20C
    .byte "with the Shinra.",$0A                                    ; B21F
Msg_5_D7:
    .byte "@1__that's how it is.",$0A                               ; B230
Msg_5_D8:
    .byte "@PI don't believe\"                                      ; B246
    .byte "you!Get out of\"                                         ; B258
    .byte "here!",$0A                                               ; B267
Msg_5_D9:
    .byte "@1Great__",$0A                                           ; B26D
Msg_5_DA:
    .byte "@3Look at that!",$0A                                     ; B277
Msg_5_DB:
    .byte "@PBe careful Mr.\"                                       ; B287
    .byte "Dolphin!",$0A                                            ; B298
Msg_5_DC:
    .byte "@1Hey!Hold on,we're\"                                    ; B2A1
    .byte "coming!",$0A                                             ; B2B5
Msg_5_DD:
    .byte "@1This is bad__You\"                                     ; B2BD
    .byte "don't think she's\"                                      ; B2D0
    .byte "dead,do you?",$0A                                        ; B2E2
Msg_5_DE:
    .byte "Priscilla!",$0A                                          ; B2EF
Msg_5_DF:
    .byte "Nope__she's not\"                                        ; B2FA
    .byte "breathing__Young\"                                       ; B30A
    .byte "man,CPR,now!",$0A                                        ; B31B
Msg_5_E0:
    .byte "@1Mouth to mouth!?",$0A                                  ; B328
Msg_5_E1:
    .byte "@4Cloud,hurry!",$0A                                      ; B33B
Msg_5_E2:
    .byte "@1But__she's just a\"                                    ; B34A
    .byte "girl__",$0A                                              ; B35E
Msg_5_E3:
    .byte "@3Cloud,what are you\"                                   ; B365
    .byte "going to do?",$0A                                        ; B37A
Msg_5_E4:
    .byte "What?You don't knowhow?Come over here,I'll show "        ; B387
    .byte "you.",$0A                                                ; B3B7
Msg_5_E5:
    .byte "@1Guess I gotta do\"                                     ; B3BC
    .byte "it__",$0A                                                ; B3CF
Msg_5_E6:
    .byte "Just take a deep\"                                       ; B3D4
    .byte "breath,hold it in.\"                                     ; B3E5
    .byte "Then breathe into\"                                      ; B3F8
    .byte "her.Hurry up and doit!",$0A                              ; B40A
Msg_5_E7:
    .byte "@PUh__ugh__",$0A                                         ; B421
Msg_5_E8:
    .byte "Hey hey!Priscilla,\"                                     ; B42D
    .byte "are you alright?",$0A                                    ; B440
Msg_5_E9:
    .byte "Sorry,Cloud.\"                                           ; B451
    .byte "Priscilla needs to\"                                     ; B45E
    .byte "rest for a while.",$0A                                   ; B471
Msg_5_EA:
    .byte "Hey,come in for a\"                                      ; B483
    .byte "while.",$0A                                              ; B495
Msg_5_EB:
    .byte "I heard what\"                                           ; B49C
    .byte "happened.You've\"                                        ; B4A9
    .byte "done so much for\"                                       ; B4B9
    .byte "Priscilla.You all\"                                      ; B4CA
    .byte "must be tired.If\"                                       ; B4DC
    .byte "you want some rest,stay here.",$0A                       ; B4ED
Msg_5_EC:
    .byte "@4Want to rest?",$0A                                     ; B50B
Msg_5_ED:
    .byte "@1Yeah__",$0A                                            ; B51B
Msg_5_EE:
    .byte "@1Tifa__When\"                                           ; B524
    .byte "Sephiroth and I\"                                        ; B531
    .byte "went to Nibelheim,\"                                     ; B541
    .byte "where were you?",$0A                                     ; B554
Msg_5_EF:
    .byte "@3__We saw each\"                                        ; B564
    .byte "other,right?",$0A                                        ; B574
Msg_5_F0:
    .byte "@1The other time.",$0A                                   ; B581
Msg_5_F1:
    .byte "@3No__it was 5 years\"                                   ; B593
    .byte "ago.I don't\"                                            ; B5A8
    .byte "remember.But,\"                                          ; B5B4
    .byte "something seems\"                                        ; B5C2
    .byte "strange outside.\"                                       ; B5D2
    .byte "Cloud,come quick.",$0A                                   ; B5E3
Msg_5_F2:
    .byte "@4I heard that girl\"                                    ; B5F5
    .byte "regained\"                                               ; B609
    .byte "consciousness.",$0A                                      ; B612
Msg_5_F3:
    .byte "@3Doesn't it seem a\"                                    ; B621
    .byte "little strange?\"                                        ; B635
    .byte "Everything getting\"                                     ; B645
    .byte "so noisy all of a\"                                      ; B658
    .byte "sudden_?",$0A                                            ; B66A
Msg_5_F4:
    .byte "@2Seems like\"                                           ; B673
    .byte "something's goin'\"                                      ; B680
    .byte "on up there!",$0A                                        ; B692
Msg_5_F5:
    .byte "@5Does this have\"                                       ; B69F
    .byte "something to do\"                                        ; B6B0
    .byte "with the Shinra?",$0A                                    ; B6C0
Msg_5_F6:
    .byte "@1Are you all right\"                                    ; B6D1
    .byte "now?",$0A                                                ; B6E5
Msg_5_F7:
    .byte "@PUmm__thanks for\"                                      ; B6EA
    .byte "helping__I'm sorry,I mistook you for\"                   ; B6FC
    .byte "one of those\"                                           ; B721
    .byte "Shinra,Inc__",$0A                                        ; B72E
Msg_5_F8:
    .byte "@1That's all right.",$0A                                 ; B73B
Msg_5_F9:
    .byte "@PI'll give you\"                                        ; B74F
    .byte "something SPECIAL!\"                                     ; B75F
    .byte "It's an amulet.Takegood care of it,ok?",$0A              ; B772
Msg_5_FA:
    .byte "@2What's that music?\"                                   ; B799
    .byte "It sure sounds\"                                         ; B7AE
    .byte "lively.",$0A                                             ; B7BD
Msg_5_FB:
    .byte "@4Leave it up to\"                                       ; B7C5
    .byte "Cloud to handle!",$0A                                    ; B7D6
Msg_5_FC:
    .byte "@3Hold on__I'll wait\"                                   ; B7E7
    .byte "for Cloud!",$0A                                          ; B7FC
Msg_5_FD:
    .byte "Hey,big guy let me\"                                     ; B807
    .byte "out of here!\"                                           ; B81A
    .byte "Otherwise don't\"                                        ; B827
    .byte "blame me for not\"                                       ; B837
    .byte "being courteous!",$0A                                    ; B848
Msg_5_FE:
    .byte "Please stop\"                                            ; B859
    .byte "bothering this poorfamily,will you!?",$0A                ; B865
    .byte $FF,$FF                                                   ; B88A
MsgTable_6:
    .word Msg_6_00, Msg_6_01, Msg_6_02, Msg_6_03                    ; B88C
    .word Msg_6_04, Msg_6_05, Msg_6_06, Msg_6_07                    ; B894
    .word Msg_6_08, Msg_6_09, Msg_6_0A, Msg_6_0B                    ; B89C
    .word Msg_6_0C, Msg_6_0D, Msg_6_0E, Msg_6_0F                    ; B8A4
    .word Msg_6_10, Msg_6_11, Msg_6_12, Msg_6_13                    ; B8AC
    .word Msg_6_14, Msg_6_15, Msg_6_16, Msg_6_17                    ; B8B4
    .word Msg_6_18, Msg_6_19, Msg_6_1A, Msg_6_1B                    ; B8BC
    .word Msg_6_1C, Msg_6_1D, Msg_6_1E, Msg_6_1F                    ; B8C4
    .word Msg_6_20, Msg_6_21, Msg_6_22, Msg_6_23                    ; B8CC
    .word Msg_6_24, Msg_6_25, Msg_6_26, Msg_6_27                    ; B8D4
    .word Msg_6_28, Msg_6_29, Msg_6_2A, Msg_6_2B                    ; B8DC
    .word Msg_6_2C, Msg_6_2D, Msg_6_2E, Msg_6_2F                    ; B8E4
    .word Msg_6_30, Msg_6_31, Msg_6_32, Msg_6_33                    ; B8EC
    .word Msg_6_34, Msg_6_35, Msg_6_36, Msg_6_37                    ; B8F4
    .word Msg_6_38, Msg_6_39, Msg_6_3A, Msg_6_3B                    ; B8FC
    .word Msg_6_3C, Msg_6_3D, Msg_6_3E, Msg_6_3F                    ; B904
    .word Msg_6_40, Msg_6_41, Msg_6_42, Msg_6_43                    ; B90C
    .word Msg_6_44, Msg_6_45, Msg_6_46, Msg_6_47                    ; B914
    .word Msg_6_48, Msg_6_49, Msg_6_4A, Msg_6_4B                    ; B91C
    .word Msg_6_4C, Msg_6_4D, Msg_6_4E, Msg_6_4F                    ; B924
    .word Msg_6_50, Msg_6_51, Msg_6_52, Msg_6_53                    ; B92C
    .word Msg_6_54, Msg_6_55, Msg_6_56, Msg_6_57                    ; B934
    .word Msg_6_58, Msg_6_59, Msg_6_5A, Msg_6_5B                    ; B93C
    .word Msg_6_5C, Msg_6_5D, Msg_6_5E, Msg_6_5F                    ; B944
    .word Msg_6_60, Msg_6_61, Msg_6_62, Msg_6_63                    ; B94C
    .word Msg_6_64, Msg_6_65, Msg_6_66, Msg_6_67                    ; B954
    .word Msg_6_68, Msg_6_69, Msg_6_6A, Msg_6_6B                    ; B95C
    .word Msg_6_6C, Msg_6_6D, Msg_6_6E, Msg_6_6F                    ; B964
    .word Msg_6_70, Msg_6_71, Msg_6_72, Msg_6_73                    ; B96C
    .word Msg_6_74, Msg_6_75, Msg_6_76, Msg_6_77                    ; B974
    .word Msg_6_78, Msg_6_79, Msg_6_7A, Msg_6_7B                    ; B97C
    .word Msg_6_7C, Msg_6_7D, Msg_6_7E, Msg_6_7F                    ; B984
    .word Msg_6_80, Msg_6_81, Msg_6_82, Msg_6_83                    ; B98C
    .word Msg_6_84, Msg_6_85, Msg_6_86, Msg_6_87                    ; B994
    .word Msg_6_88, Msg_6_89, Msg_6_8A, Msg_6_8B                    ; B99C
    .word Msg_6_8C, Msg_6_8D, Msg_6_8E, Msg_6_8F                    ; B9A4
    .word Msg_6_90, Msg_6_91, Msg_6_92, Msg_6_93                    ; B9AC
    .word Msg_6_94, Msg_6_95, Msg_6_96, Msg_6_97                    ; B9B4
    .word Msg_6_98, Msg_6_99, Msg_6_9A, Msg_6_9B                    ; B9BC
    .word Msg_6_9C, Msg_6_9D, Msg_6_9E, Msg_6_9F                    ; B9C4
    .word Msg_6_A0, Msg_6_A1, Msg_6_A2, Msg_6_A3                    ; B9CC
    .word Msg_6_A4, Msg_6_A5, Msg_6_A6, Msg_6_A7                    ; B9D4
    .word Msg_6_A8, Msg_6_A9, Msg_6_AA, Msg_6_AB                    ; B9DC
    .word Msg_6_AC, Msg_6_AD, Msg_6_AE, Msg_6_AF                    ; B9E4
    .word Msg_6_B0, Msg_6_B1, Msg_6_B2, Msg_6_B3                    ; B9EC
    .word Msg_6_B4, Msg_6_B5, Msg_6_B6, Msg_6_B7                    ; B9F4
    .word Msg_6_B8, Msg_6_B9, Msg_6_BA, Msg_6_BB                    ; B9FC
    .word Msg_6_BC, Msg_6_BD, Msg_6_BE, Msg_6_BF                    ; BA04
    .word Msg_6_C0, Msg_6_C1, Msg_6_C2, Msg_6_C3                    ; BA0C
    .word Msg_6_C4, Msg_6_C5, Msg_6_C6                              ; BA14
Msg_6_00:
    .byte "@PI heard they're\"                                      ; BA1A
    .byte "rehearsing the\"                                         ; BA2C
    .byte "reception for the\"                                      ; BA3B
    .byte "new Shinra\"                                             ; BA4D
    .byte "president.",$0A                                          ; BA58
Msg_6_01:
    .byte "@2Rufus!?I gotta pay\"                                   ; BA63
    .byte "my respects.",$0A                                        ; BA78
Msg_6_02:
    .byte "@PGrandpa and grandmatold me this beach\"                ; BA85
    .byte "was beautiful when\"                                     ; BAAD
    .byte "they were small.Butafter the Shinra\"                    ; BAC0
    .byte "built that city\"                                        ; BAE4
    .byte "above,the sun\"                                          ; BAF4
    .byte "stopped shining\"                                        ; BB02
    .byte "here,and the water\"                                     ; BB12
    .byte "got polluted__I wasraised on that\"                      ; BB25
    .byte "story and hate\"                                         ; BB47
    .byte "Shinra so much,I\"                                       ; BB56
    .byte "could die!",$0A                                          ; BB67
Msg_6_03:
    .byte "@4You think Rufus is\"                                   ; BB72
    .byte "thinking about\"                                         ; BB87
    .byte "crossing the ocean\"                                     ; BB96
    .byte "from here,too?",$0A                                      ; BBA9
Msg_6_04:
    .byte "@5Cloud,didn't you\"                                     ; BBB8
    .byte "finish Rufus off?",$0A                                   ; BBCB
Msg_6_05:
    .byte "@2We gotta get to thetown up there__\"                   ; BBDD
    .byte "Mebbe we could\"                                         ; BC02
    .byte "climb the tower?",$0A                                    ; BC11
Msg_6_06:
    .byte "@PYou can climb the\"                                    ; BC22
    .byte "high voltage\"                                           ; BC36
    .byte "tower, follow me!",$0A                                   ; BC43
Msg_6_07:
    .byte "@1What!?",$0A                                            ; BC55
Msg_6_08:
    .byte "@3High voltage\"                                         ; BC5E
    .byte "tower__I guess this means Cloud'll be all right.",$0A    ; BC6D
Msg_6_09:
    .byte "@4Yeah, better leave it to Cloud!",$00                   ; BC9E
Msg_6_0A:
    .byte "@5We're counting on\"                                    ; BCC0
    .byte "you, Cloud",$00                                          ; BCD4
    .byte $00                                                       ; BCDF
Msg_6_0B:
    .byte "@1Wait a second!",$0A                                    ; BCE0
    .byte $20                                                       ; BCF1
Msg_6_0C:
    .byte "@PWait.If you jump\"                                     ; BCF2
    .byte "just right,You can\"                                     ; BD05
    .byte "climb to the top ofthe town.",$0A                        ; BD18
Msg_6_0D:
    .byte "@1Alright",$0A                                           ; BD35
Msg_6_0E:
    .byte "@KCaptain:Hey!You\"                                      ; BD3F
    .byte "still dressed like\"                                     ; BD51
    .byte "that!?",$0A                                              ; BD64
Msg_6_0F:
    .byte "@KToday's the big daywhen we welcome\"                   ; BD6B
    .byte "Pres.Rufus!Hurry upand change!",$0A                      ; BD90
Msg_6_10:
    .byte "@1It's the Shinra\"                                      ; BDAF
    .byte "uniform.",$0A                                            ; BDC1
Msg_6_11:
    .byte "@1Brings back\"                                          ; BDCA
    .byte "memories__",$0A                                          ; BDD8
Msg_6_12:
    .byte "@KQuit yappin'!Hurry\"                                   ; BDE3
    .byte "up!",$0A                                                 ; BDF8
Msg_6_13:
    .byte "@1A Shinra uniform__Iwas so proud when Ifirst pu"        ; BDFC
    .byte "t it on.I\"                                              ; BE2C
    .byte "wonder when it\"                                         ; BE36
    .byte "was__I couldn't\"                                        ; BE45
    .byte "stand wearing this\"                                     ; BE55
    .byte "thing anymore.",$0A                                      ; BE68
Msg_6_14:
    .byte "@KWow!You look good\"                                    ; BE77
    .byte "in it!Good!Make\"                                        ; BE8B
    .byte "sure you do well atthe real parade!",$0A                 ; BE9B
Msg_6_15:
    .byte "Rufus has arrived!\"                                     ; BEBF
    .byte "Preparation\"                                            ; BED2
    .byte "completed!",$0A                                          ; BEDE
Msg_6_16:
    .byte "@KAll right,show\"                                       ; BEE9
    .byte "time!Don't disgraceyourselves!",$0A                      ; BEFA
Msg_6_17:
    .byte "@>How's the job?",$0A                                    ; BF19
Msg_6_18:
    .byte "@?__",$0A                                                ; BF2A
Msg_6_19:
    .byte "@>What happened to\"                                     ; BF2F
    .byte "the Airship?",$0A                                        ; BF42
Msg_6_1A:
    .byte "@?The long range\"                                       ; BF4F
    .byte "airship is still\"                                       ; BF60
    .byte "being prepared.It\"                                      ; BF71
    .byte "should be ready in\"                                     ; BF83
    .byte "about three more\"                                       ; BF96
    .byte "days.Gya ha ha!",$0A                                     ; BFA7
Msg_6_1B:
    .byte "@>Even the Air\"                                         ; BFB7
    .byte "Force's Gelnika?",$0A                                    ; BFC6
Msg_6_1C:
    .byte "@?__Gya ha ha!",$0A                                      ; BFD7
Msg_6_1D:
    .byte "@>Stop that stupid\"                                     ; BFE6
    .byte "horse laugh.Things\"                                     ; BFF9
    .byte "are different than\"                                     ; C00C
    .byte "when father was in\"                                     ; C01F
    .byte "charge.",$0A                                             ; C032
Msg_6_1E:
    .byte "@?Gya__",$0A                                             ; C03A
Msg_6_1F:
    .byte "@>Is the ship ready?",$0A                                ; C042
Msg_6_20:
    .byte "@?Yes Sir,we'll get\"                                    ; C057
    .byte "it ready quickly.",$0A                                   ; C06B
Msg_6_21:
    .byte "@KHey!Hey you!You\"                                      ; C07D
    .byte "messing with the\"                                       ; C08F
    .byte "army?",$0A                                               ; C0A0
Msg_6_22:
    .byte "@1Who cares?",$0A                                        ; C0A6
Msg_6_23:
    .byte "@KYou're too lazy!No\"                                   ; C0B3
    .byte "break for you!Get\"                                      ; C0C8
    .byte "over here!",$0A                                          ; C0DA
Msg_6_24:
    .byte "@KThis is the\"                                          ; C0E5
    .byte "military,soldier!\"                                      ; C0F3
    .byte "The orders for\"                                         ; C105
    .byte "today are to send\"                                      ; C114
    .byte "off Pres.Rufus at\"                                      ; C126
    .byte "the dock!I'll keep\"                                     ; C138
    .byte "drilling you until\"                                     ; C14B
    .byte "it's time!Don't\"                                        ; C15E
    .byte "mess up during the\"                                     ; C16E
    .byte "real thing!",$0A                                         ; C181
Msg_6_25:
    .byte "@1Yes,sir.",$0A                                          ; C18D
Msg_6_26:
    .byte "@KWell then!Meet at\"                                    ; C198
    .byte "the dock!",$0A                                           ; C1AC
Msg_6_27:
    .byte "@KAll right,it's\"                                       ; C1B6
    .byte "time!",$0A                                               ; C1C7
Msg_6_28:
    .byte "@KPres.Rufus__has nowarrived!",$0A                       ; C1CD
Msg_6_29:
    .byte "@KTen__HUT!",$0A                                         ; C1EB
Msg_6_2A:
    .byte "@>Well done.Keep up\"                                    ; C1F7
    .byte "the good work for\"                                      ; C20B
    .byte "Shinra,Inc.",$0A                                         ; C21D
Msg_6_2B:
    .byte "@?Gya ha ha_!",$0A                                       ; C229
Msg_6_2C:
    .byte "@>Once the word gets\"                                   ; C237
    .byte "out that\"                                               ; C24C
    .byte "Sephiroth's here,\"                                      ; C255
    .byte "Cloud and his\"                                          ; C267
    .byte "friends will show\"                                      ; C275
    .byte "up,too.",$0A                                             ; C287
Msg_6_2D:
    .byte "@?We'll crush them assoon as we find\"                   ; C28F
    .byte "them!",$0A                                               ; C2B4
Msg_6_2E:
    .byte "@>We can't have them\"                                   ; C2BA
    .byte "get in our way.",$0A                                     ; C2CF
Msg_6_2F:
    .byte "@?Leave it up to me,\"                                   ; C2DF
    .byte "sir!Gya ha ha!",$0A                                      ; C2F4
Msg_6_30:
    .byte "@>I thought I told\"                                     ; C303
    .byte "you to stop that\"                                       ; C316
    .byte "stupid laugh__",$0A                                      ; C327
Msg_6_31:
    .byte "@?Gya__",$0A                                             ; C336
Msg_6_32:
    .byte "@KAll right!\"                                           ; C33E
    .byte "Dismissed!",$0A                                          ; C34B
Msg_6_33:
    .byte "@LSoldier:That was\"                                     ; C356
    .byte "close.",$0A                                              ; C369
Msg_6_34:
    .byte "@LSoldier:Heideggers\"                                   ; C370
    .byte "been really edgy\"                                       ; C385
    .byte "lately. ",$0A                                            ; C396
Msg_6_35:
    .byte "@LBecause Hojo\"                                         ; C39F
    .byte "disappeared,leavinga letter of\"                         ; C3AE
    .byte "resignation.",$0A                                        ; C3CD
Msg_6_36:
    .byte "@LHeidegger's been\"                                     ; C3DA
    .byte "forced to take careof that\"                             ; C3ED
    .byte "investigation,too.",$0A                                  ; C408
Msg_6_37:
    .byte "@KHey!I thought you\"                                    ; C41B
    .byte "were dismissed!",$0A                                     ; C42F
Msg_6_38:
    .byte "@KWe've got some\"                                       ; C43F
    .byte "cleaning to do!\"                                        ; C450
    .byte "Hurry up!",$0A                                           ; C460
Msg_6_39:
    .byte "@1We'll cross the\"                                      ; C46A
    .byte "ocean,to the new\"                                       ; C47C
    .byte "continent__even if\"                                     ; C48D
    .byte "we are wearing\"                                         ; C4A0
    .byte "Shinra's uniforms__",$0A                                 ; C4AF
Msg_6_3A:
    .byte "I'm workin' hard\"                                       ; C4C3
    .byte "already,and you\"                                        ; C4D4
    .byte "still want me to domore?",$0A                            ; C4E4
Msg_6_3B:
    .byte "The new President'sprobably the same.",$0A               ; C4FD
Msg_6_3C:
    .byte "He's just gonna\"                                        ; C523
    .byte "order us around\"                                        ; C533
    .byte "anyway.",$0A                                             ; C543
Msg_6_3D:
    .byte "It won't do any\"                                        ; C54B
    .byte "good trying to stopme!",$0A                              ; C55B
Msg_6_3E:
    .byte "All right!I'm goingto show the new\"                     ; C572
    .byte "President what I'm\"                                     ; C595
    .byte "made of!",$0A                                            ; C5A8
Msg_6_3F:
    .byte "Hey,get to work!",$0A                                    ; C5B1
Msg_6_40:
    .byte "Both the new Pres.\"                                     ; C5C2
    .byte "Rufus and Heideggerare aboard this\"                     ; C5D5
    .byte "ship!",$0A                                               ; C5F8
Msg_6_41:
    .byte "If we do good,we\"                                       ; C5FE
    .byte "could get promoted!",$0A                                 ; C60F
Msg_6_42:
    .byte "@4Umm__It's me,Aeris.",$0A                               ; C623
Msg_6_43:
    .byte "@4Hey,Cloud.Did you\"                                    ; C639
    .byte "see the Airship at\"                                     ; C64D
    .byte "Junon?",$0A                                              ; C660
Msg_6_44:
    .byte "@1__I heard it was\"                                     ; C667
    .byte "big,but I didn't\"                                       ; C67A
    .byte "expect it to be\"                                        ; C68B
    .byte "THAT big.",$0A                                           ; C69B
Msg_6_45:
    .byte "@4That was REALLY\"                                      ; C6A5
    .byte "something.Hey,do\"                                       ; C6B7
    .byte "you think I could\"                                      ; C6C8
    .byte "get on it?",$0A                                          ; C6DA
Msg_6_46:
    .byte "@1I'll take you\"                                        ; C6E5
    .byte "someday.",$0A                                            ; C6F5
Msg_6_47:
    .byte "@4Wow!I'm really\"                                       ; C6FE
    .byte "looking forward to\"                                     ; C70F
    .byte "it!Let's ride the\"                                      ; C722
    .byte "Airship together,\"                                      ; C734
    .byte "OK?Promise,promise\"                                     ; C746
    .byte "me!",$0A                                                 ; C759
Msg_6_48:
    .byte "@3Yes sir!Everything\"                                   ; C75D
    .byte "quiet,sir!__It's\"                                       ; C772
    .byte "me,Tifa.",$0A                                            ; C783
Msg_6_49:
    .byte "@3__But,you know\"                                       ; C78C
    .byte "what?I really hate\"                                     ; C79D
    .byte "this uniform.\"                                          ; C7B0
    .byte "Uniforms,soldiers,\"                                     ; C7BE
    .byte "war.I hate 'em all.They take away the\"                  ; C7D1
    .byte "things and people\"                                      ; C7F7
    .byte "you love__I wish\"                                       ; C809
    .byte "they'd all\"                                             ; C81A
    .byte "disappear.Right,\"                                       ; C825
    .byte "Cloud?",$0A                                              ; C836
Msg_6_4A:
    .byte "@1Yeah__",$0A                                            ; C83D
Msg_6_4B:
    .byte "@3You're right!Uh,yessir,I'll continue\"                 ; C846
    .byte "my watch sir!Hee\"                                       ; C86D
    .byte "hee__",$0A                                               ; C87E
Msg_6_4C:
    .byte "@5__It's me,RedX`.",$0A                                  ; C884
Msg_6_4D:
    .byte "@5I'm a little woozy,but I shouldn't getcaught.H"        ; C897
    .byte "umans only\"                                             ; C8C7
    .byte "look at appearancesanyway.Anyway you\"                   ; C8D2
    .byte "look at it,I'd say\"                                     ; C8F7
    .byte "I make a fine humanbeing.It's pretty\"                   ; C90A
    .byte "hard standing on\"                                       ; C92F
    .byte "two feet__",$0A                                          ; C940
Msg_6_4E:
    .byte "@4Hey,Cloud,did you\"                                    ; C94B
    .byte "see Barret?I hope\"                                      ; C95F
    .byte "he's not doing\"                                         ; C971
    .byte "anything stupid__",$0A                                   ; C980
Msg_6_4F:
    .byte "@2Look,Cloud.It'\"                                       ; C992
    .byte "Rufus and\"                                              ; C9A3
    .byte "Heidegger.They're\"                                      ; C9AD
    .byte "this close but we\"                                      ; C9BF
    .byte "can't do a thing to'em__Umm__Gmm__How\"                  ; C9D1
    .byte "can he__Goin' off\"                                      ; C9F7
    .byte "laughin' like that?Because of him,\"                     ; CA09
    .byte "Biggs__Wedge__\"                                         ; CA2C
    .byte "Jessie_!Gggh__\"                                         ; CA3B
    .byte "Gggh_!Ggghh!",$0A                                        ; CA4A
Msg_6_50:
    .byte "@2God!I can't take itanymore!I'm gonna\"                 ; CA57
    .byte "settle things here\"                                     ; CA7E
    .byte "and now__",$0A                                           ; CA91
Msg_6_51:
    .byte "@TSiren:Emergency\"                                      ; CA9B
    .byte "alert!Reports of a\"                                     ; CAAD
    .byte "suspicious\"                                             ; CAC0
    .byte "character found!\"                                       ; CACB
    .byte "Those not on\"                                           ; CADC
    .byte "detail,search the\"                                      ; CAE9
    .byte "ship.Report when\"                                       ; CAFB
    .byte "found!",$0A                                              ; CB0C
Msg_6_52:
    .byte "@2Damn,did they find\"                                   ; CB13
    .byte "us?Hey,that don't\"                                      ; CB28
    .byte "seem like us.Do\"                                        ; CB3A
    .byte "they mean__Tifa andthe others!?",$0A                     ; CB4A
Msg_6_53:
    .byte "@3Everyone all right? ",$0A                              ; CB6A
Msg_6_54:
    .byte "@2You all right!?",$0A                                   ; CB81
Msg_6_55:
    .byte "@4Yes.",$0A                                              ; CB93
Msg_6_56:
    .byte "@5Everyone's here__\"                                    ; CB9A
    .byte "right?",$0A                                              ; CBAE
Msg_6_57:
    .byte "@2Hey,wait.You don't\"                                   ; CBB5
    .byte "think that\"                                             ; CBCA
    .byte "suspicious\"                                             ; CBD5
    .byte "character is__\"                                         ; CBE0
    .byte "Sephiroth!?",$0A                                         ; CBEF
Msg_6_58:
    .byte "@3Really!?",$0A                                          ; CBFB
Msg_6_59:
    .byte "@2How the hell am I\"                                    ; CC06
    .byte "supposed to know?",$0A                                   ; CC1A
Msg_6_5A:
    .byte "@1__Let's find out.",$0A                                 ; CC2C
Msg_6_5B:
    .byte "@5It's the most\"                                        ; CC40
    .byte "logical thing to\"                                       ; CC50
    .byte "do.Then,let's get\"                                      ; CC61
    .byte "going. ",$0A                                             ; CC73
Msg_6_5C:
    .byte "@1__Sephiroth__All\"                                     ; CC7B
    .byte "right,let's go!",$0A                                     ; CC8E
Msg_6_5D:
    .byte "_the Engine Room__a suspicious__\"                       ; CC9E
    .byte "character__No__\"                                        ; CCBF
    .byte "there's no way__\"                                       ; CCCF
    .byte "That's not_a human__That thing's not\"                   ; CCE0
    .byte "human__",$0A                                             ; CD05
Msg_6_5E:
    .byte "@1Is it__Sephiroth?",$0A                                 ; CD0D
Msg_6_5F:
    .byte "@1No__not Sephiroth!",$0A                                ; CD21
Msg_6_60:
    .byte "After a long\"                                           ; CD36
    .byte "sleep__",$0A                                             ; CD43
Msg_6_61:
    .byte "__the time__",$0A                                        ; CD4B
Msg_6_62:
    .byte "__time has__come__",$0A                                  ; CD58
Msg_6_63:
    .byte "@4Look,Cloud!",$0A                                       ; CD6B
Msg_6_64:
    .byte "@1Sephiroth!You're\"                                     ; CD79
    .byte "alive!",$0A                                              ; CD8C
Msg_6_65:
    .byte "@<Sephiroth:__Who areyou?",$0A                           ; CD93
Msg_6_66:
    .byte "@1You don't remember\"                                   ; CDAD
    .byte "me!?I'm Cloud!",$0A                                      ; CDC2
Msg_6_67:
    .byte "@<Cloud__",$0A                                           ; CDD1
Msg_6_68:
    .byte "@1Sephiroth!What are\"                                   ; CDDB
    .byte "you thinking!?What\"                                     ; CDF0
    .byte "are you doing!?",$0A                                     ; CE03
Msg_6_69:
    .byte "@<__the time__is\"                                       ; CE13
    .byte "now__",$0A                                               ; CE24
Msg_6_6A:
    .byte "@1What are you\"                                         ; CE2A
    .byte "saying!?Be more__",$0A                                   ; CE39
Msg_6_6B:
    .byte "@3I've seen this\"                                       ; CE4B
    .byte "somewhere__before.",$0A                                  ; CE5C
Msg_6_6C:
    .byte "@1__Jenova.The arm ofJenova.",$0A                        ; CE6F
Msg_6_6D:
    .byte "@4Jenova__With this\"                                    ; CE8C
    .byte "thing?",$0A                                              ; CEA0
Msg_6_6E:
    .byte "@1So it WAS\"                                            ; CEA7
    .byte "Sephiroth.",$0A                                          ; CEB3
Msg_6_6F:
    .byte "@3He said something\"                                    ; CEBE
    .byte "about it being timefor something.",$0A                   ; CED2
Msg_6_70:
    .byte "@1__Time__is now?",$0A                                   ; CEF4
Msg_6_71:
    .byte "@4Hmm__I don't get\"                                     ; CF06
    .byte "it.Hey,Cloud.Can\"                                       ; CF19
    .byte "you explain it to\"                                      ; CF2A
    .byte "us?",$0A                                                 ; CF3C
Msg_6_72:
    .byte "@1I'll try,but don't\"                                   ; CF40
    .byte "interrupt me while\"                                     ; CF55
    .byte "I'm explaining.\"                                        ; CF68
    .byte "Sephiroth went off\"                                     ; CF78
    .byte "searching for the\"                                      ; CF8B
    .byte "Promised Land,so hecould become the\"                    ; CF9D
    .byte "ruler of the\"                                           ; CFC1
    .byte "planet__That was 5\"                                     ; CFCE
    .byte "years ago.Then\"                                         ; CFE1
    .byte "Sephiroth came backand killed Pres.\"                    ; CFF0
    .byte "Shinra.",$0A                                             ; D014
Msg_6_73:
    .byte "@1And then just now\"                                    ; D01C
    .byte "all of us saw\"                                          ; D030
    .byte "Sephiroth.",$0A                                          ; D03E
Msg_6_74:
    .byte "@1He was carrying\"                                      ; D049
    .byte "Jenova with him__\"                                      ; D05B
    .byte "This much I do\"                                         ; D06D
    .byte "know.He told me he\"                                     ; D07C
    .byte "wants to go to the\"                                     ; D08F
    .byte "Promised Land with\"                                     ; D0A2
    .byte "his mother,Jenova__I guess that's\"                      ; D0B5
    .byte "about it.",$0A                                           ; D0D7
Msg_6_75:
    .byte "@TIntercom:Dock\"                                        ; D0E1
    .byte "workers__We will bedocking in Costa\"                    ; D0F1
    .byte "del Sol in 5\"                                           ; D115
    .byte "minutes.Prepare fordocking.",$0A                         ; D122
Msg_6_76:
    .byte "@4Maybe we shouldn't\"                                   ; D13E
    .byte "stay in here\"                                           ; D153
    .byte "anymore__",$0A                                           ; D160
Msg_6_77:
    .byte "@1Sephiroth__is\"                                        ; D16A
    .byte "alive__The PromisedLand__Does it\"                       ; D17A
    .byte "really exist_?",$0A                                      ; D19B
Msg_6_78:
    .byte "@2Damn!Sure is hot\"                                     ; D1AA
    .byte "here!But I sure\"                                        ; D1BD
    .byte "feel better now\"                                        ; D1CD
    .byte "that I can say\"                                         ; D1DD
    .byte "good-bye to this\"                                       ; D1EC
    .byte "sailor suit.Yo\"                                         ; D1FD
    .byte "listen up!Y'all be\"                                     ; D20C
    .byte "sure to mingle likeregular folks here!",$0A              ; D21F
Msg_6_79:
    .byte "@4Oh,too bad.I liked\"                                   ; D246
    .byte "Barret's sailor\"                                        ; D25B
    .byte "suit.He looked so\"                                      ; D26B
    .byte "cute.",$0A                                               ; D27D
Msg_6_7A:
    .byte "@2__What'ya mean\"                                       ; D283
    .byte $22,"cute",$22,"?",$0A                                    ; D294
Msg_6_7B:
    .byte "@3Right__well,uh__\"                                     ; D29C
    .byte "Barret,why don't\"                                       ; D2AF
    .byte "you use that sailorsuit for pajamas?\"                   ; D2C0
    .byte "Right,Cloud?",$0A                                        ; D2E5
Msg_6_7C:
    .byte "@1Remember,this isn'ta vacation.We're\"                  ; D2F2
    .byte "here after\"                                             ; D318
    .byte "Sephiroth.I'm goingon ahead.",$0A                        ; D323
Msg_6_7D:
    .byte "@2Hmmph,Cloud.You're\"                                   ; D340
    .byte "the one,who's\"                                          ; D355
    .byte "always hangin'\"                                         ; D363
    .byte "around wastin'\"                                         ; D372
    .byte "time.I'm going to\"                                      ; D381
    .byte "skip this resort!",$0A                                   ; D393
Msg_6_7E:
    .byte "@5__puff__puff_?Wouldyou kindly hurry?\"                 ; D3A5
    .byte "The heat here is\"                                       ; D3CC
    .byte "drying my nose.",$0A                                     ; D3DD
Msg_6_7F:
    .byte "@1All right.We'll\"                                      ; D3ED
    .byte "take a break here\"                                      ; D3FF
    .byte "and then head off.\"                                     ; D411
    .byte "Don't wander too\"                                       ; D424
    .byte "far off.",$0A                                            ; D435
Msg_6_80:
    .byte "@2I'll wander\"                                          ; D43E
    .byte "wherever I damn\"                                        ; D44C
    .byte "well want!Who made\"                                     ; D45C
    .byte "him the leader?",$0A                                     ; D46F
Msg_6_81:
    .byte "@5It looks like my\"                                     ; D47F
    .byte "mane got messed up.I'm going to rest\"                   ; D492
    .byte "somewhere cool.",$0A                                     ; D4B7
Msg_6_82:
    .byte "@>Hmm__Good work\"                                       ; D4C7
    .byte "everyone__",$0A                                          ; D4D8
Msg_6_83:
    .byte "@?Gya,Heh,heh__,ha!",$0A                                 ; D4E3
Msg_6_84:
    .byte "@>I heard Sephiroth\"                                    ; D4F7
    .byte "was on board.",$0A                                       ; D50B
Msg_6_85:
    .byte "@?__Yes.",$0A                                            ; D519
Msg_6_86:
    .byte "@>And it seems Cloud\"                                   ; D522
    .byte "and the others wereon board,too.",$0A                    ; D537
Msg_6_87:
    .byte "@?__Yes.",$0A                                            ; D558
Msg_6_88:
    .byte "@>They all slipped\"                                     ; D561
    .byte "through__You messedup big this time,\"                   ; D574
    .byte "Heidegger.",$0A                                          ; D599
Msg_6_89:
    .byte "@?I'm ashamed of\"                                       ; D5A4
    .byte "myself.",$0A                                             ; D5B5
Msg_6_8A:
    .byte "@>Is that all you cando_?Give one word\"                 ; D5BD
    .byte "answers and\"                                            ; D5E4
    .byte "apologize for\"                                          ; D5F0
    .byte "everything?",$0A                                         ; D5FE
Msg_6_8B:
    .byte "Ready for\"                                              ; D60A
    .byte "departure,sir!",$0A                                      ; D614
Msg_6_8C:
    .byte "@>__Do something.I'llbe expecting\"                      ; D623
    .byte "results.",$0A                                            ; D645
Msg_6_8D:
    .byte "Hey!Spread out,all\"                                     ; D64E
    .byte "of you,out!",$0A                                         ; D661
Msg_6_8E:
    .byte "He's quite\"                                             ; D66D
    .byte "handsome,isn't he?\"                                     ; D678
    .byte "__Oh,don't worry,\"                                      ; D68B
    .byte "I'm not talking\"                                        ; D69D
    .byte "about you.I'm\"                                          ; D6AD
    .byte "talking about Pres.Rufus.Charming,\"                     ; D6BB
    .byte "rich,blond__He evenlooks good in a\"                     ; D6DE
    .byte "double-breasted\"                                        ; D701
    .byte "suit.",$0A                                               ; D711
Msg_6_8F:
    .byte "Rufus complimented\"                                     ; D717
    .byte "me on my job!Wow!I\"                                     ; D72A
    .byte "guess it pays to dogood work.",$0A                       ; D73D
Msg_6_90:
    .byte "Heidegger's such anidiot!And Rufus,\"                    ; D75B
    .byte "acting all big!God,that sure felt\"                      ; D77F
    .byte "good__Oops!You mustbe those AVALANCHE\"                  ; D7A1
    .byte "guys!Quick!Let's\"                                       ; D7C7
    .byte "get outta here!\"                                        ; D7D8
    .byte "Heidegger's in\"                                         ; D7E8
    .byte "charge of the\"                                          ; D7F7
    .byte "transport ship.\"                                        ; D805
    .byte "That's tough for\"                                       ; D815
    .byte "both of us.",$0A                                         ; D826
Msg_6_91:
    .byte "What a fluffy bed__feels so great__",$0A                 ; D832
Msg_6_92:
    .byte "__SNORE__SNORE__",$0A                                    ; D856
Msg_6_93:
    .byte "Well, we're lucky\"                                      ; D867
    .byte "to have that cutie working for us\"                      ; D879
    .byte "part-time.",$0A                                          ; D89B
    .byte $30,$30,$30,$30,$30,$30,$5C,$70,$61,$72,$6B,$2E,$42,$75,$74,$20; D8A6
    .byte $69,$66,$20,$79,$6F,$75,$27,$72,$65,$5C,$70,$6C,$61,$6E,$6E,$69; D8B6
    .byte $6E,$67,$20,$74,$6F,$20,$77,$61,$6C,$6B,$2C,$5C,$79,$6F,$75,$27; D8C6
    .byte $6C,$6C,$20,$68,$61,$76,$65,$20,$74,$6F,$5C,$63,$72,$6F,$73,$73; D8D6
    .byte $20,$6D,$6F,$75,$6E,$74,$61,$69,$6E,$73,$20,$61,$6E,$64,$76,$61; D8E6
    .byte $6C,$6C,$65,$79,$73,$2E,$49,$20,$77,$6F,$75,$6C,$64,$6E,$27,$74; D8F6
    .byte $5C,$72,$65,$63,$6F,$6D,$6D,$65,$6E,$64,$20,$69,$74,$2E,$42,$75; D906
    .byte $74,$20,$69,$66,$79,$6F,$75,$27,$72,$65,$20,$6F,$6E,$20,$61,$5C; D916
    .byte $76,$61,$63,$61,$74,$69,$6F,$6E,$2C,$79,$6F,$75,$20,$73,$68,$6F; D926
    .byte $75,$6C,$64,$67,$6F,$20,$74,$68,$65,$72,$65,$20,$61,$74,$20,$6C; D936
    .byte $65,$61,$73,$74,$5C,$6F,$6E,$63,$65,$2E,$0A               ; D946
Msg_6_94:
    .byte "Whew!",$0A                                               ; D951
Msg_6_95:
    .byte "Hey!",$0A                                                ; D957
Msg_6_96:
    .byte "You're actually\"                                        ; D95C
    .byte "talking to me.",$0A                                      ; D96C
Msg_6_97:
    .byte "@1What is it?",$0A                                       ; D97B
Msg_6_98:
    .byte "I just passed a guyin a black cape\"                     ; D989
    .byte "back there.I just\"                                      ; D9AC
    .byte "tried to tell him\"                                      ; D9BE
    .byte "that it's dangerousup ahead,and he\"                     ; D9D0
    .byte "ignored me!",$0A                                         ; D9F3
Msg_6_99:
    .byte "@1Sephiroth__",$0A                                       ; D9FF
Msg_6_9A:
    .byte "@4There was a\"                                          ; DA0D
    .byte "black-cloaked guy\"                                      ; DA1B
    .byte "here,too?",$0A                                           ; DA2D
Msg_6_9B:
    .byte "@3Let's hurry on.",$0A                                   ; DA37
Msg_6_9C:
    .byte "Well,lookey here!\"                                      ; DA49
    .byte "Never thought I'd\"                                      ; DA5B
    .byte "ever see your face\"                                     ; DA6D
    .byte "again.",$0A                                              ; DA80
Msg_6_9D:
    .byte "They kick you out\"                                      ; DA87
    .byte "of another town or\"                                     ; DA99
    .byte "somethin'?You\"                                          ; DAAC
    .byte "destroy everything\"                                     ; DABA
    .byte "you touch.",$0A                                          ; DACD
Msg_6_9E:
    .byte "You got a lot of\"                                       ; DAD8
    .byte "balls comin' back\"                                      ; DAE9
    .byte "here!Look at this\"                                      ; DAFB
    .byte "place!It's all yourfault North Corel\"                   ; DB0D
    .byte "turned into a\"                                          ; DB32
    .byte "garbage heap!",$0A                                       ; DB40
Msg_6_9F:
    .byte "Why doncha say\"                                         ; DB4E
    .byte "something!?Or did\"                                      ; DB5D
    .byte "ya forget what you\"                                     ; DB6F
    .byte "done here already?",$0A                                  ; DB82
Msg_6_A0:
    .byte "@2__I'm sorry__",$0A                                     ; DB95
Msg_6_A1:
    .byte "^%$#!You ain't evenworth the effort.",$0A                ; DBA5
Msg_6_A2:
    .byte "Don't waste your\"                                       ; DBCA
    .byte "time talkin' to theTechno-freak.",$0A                    ; DBDB
Msg_6_A3:
    .byte "@2You heard 'em__It'smy fault this town\"                ; DBFC
    .byte "was__destroyed__",$0A                                    ; DC24
Msg_6_A4:
    .byte "YOU know who's\"                                         ; DC35
    .byte "responsible for\"                                        ; DC44
    .byte "North Corel windingup like this!",$0A                    ; DC54
Msg_6_A5:
    .byte "The next train's\"                                       ; DC75
    .byte "coming in soon.",$0A                                     ; DC86
Msg_6_A6:
    .byte "Grandpa used to be\"                                     ; DC96
    .byte "a coal train\"                                           ; DCA9
    .byte "engineer.He still\"                                      ; DCB6
    .byte "can't kick his old\"                                     ; DCC8
    .byte "habits from then.",$0A                                   ; DCDB
Msg_6_A7:
    .byte "Take that road on\"                                      ; DCED
    .byte "the left to the\"                                        ; DCFF
    .byte "Ropeway station!TheRoadway'll take youto the Gol"        ; DD0F
    .byte "d Saucer.It don't mean much\"                            ; DD3F
    .byte "to the poor folks\"                                      ; DD5B
    .byte "though__",$0A                                            ; DD6D
Msg_6_A8:
    .byte "I hear it's a big\"                                      ; DD76
    .byte "fad now in the cityto get tattoos.Is\"                   ; DD88
    .byte "that right?I guess\"                                     ; DDAD
    .byte "I should get a ",$22,"0",$22,"\"                         ; DDC0
    .byte "tattoo!For a poor\"                                      ; DDD3
    .byte "man like me,",$22,"0",$22,"\"                            ; DDE5
    .byte "oughtta be perfect.",$0A                                 ; DDF5
Msg_6_A9:
    .byte "@1I wouldn't know.",$0A                                  ; DE09
Msg_6_AA:
    .byte "Really_?I saw a big",$22,"1",$22," on the arm of ayoung guy "; DE1C
    .byte "heading\"                                                ; DE4C
    .byte "towards the\"                                            ; DE54
    .byte "Ropeway.That Black\"                                     ; DE60
    .byte "Cape he had on was\"                                     ; DE73
    .byte "really cool.",$0A                                        ; DE86
Msg_6_AB:
    .byte "Because of them__\"                                      ; DE93
    .byte "ugh my husband got\"                                     ; DEA5
    .byte "into that\"                                              ; DEB8
    .byte "accident__He used\"                                      ; DEC2
    .byte "to be such a strongman__",$0A                            ; DED4
Msg_6_AC:
    .byte "How am I supposed\"                                      ; DEED
    .byte "to continue living\"                                     ; DEFF
    .byte "in a town that's\"                                       ; DF12
    .byte "lost everything_?Tohell with the Mako\"                  ; DF23
    .byte "reactor!",$0A                                            ; DF49
Msg_6_AD:
    .byte "@1Barret,what\"                                          ; DF52
    .byte "happened?",$0A                                           ; DF60
Msg_6_AE:
    .byte "@2Sorry.",$0A                                            ; DF6A
Msg_6_AF:
    .byte "@1What happened?",$0A                                    ; DF73
Msg_6_B0:
    .byte "@2My hometown used tobe around here.",$0A                ; DF84
Msg_6_B1:
    .byte "@1What do you mean\"                                     ; DFA9
    .byte $22,"used to",$22,"?",$0A                                 ; DFBC
Msg_6_B2:
    .byte "@2It ain't here no\"                                     ; DFC7
    .byte "more.Heard it got\"                                      ; DFDA
    .byte "buried__in just 4\"                                      ; DFEC
    .byte "years.",$0A                                              ; DFFE
Msg_6_B3:
    .byte "@1But how could thosepeople say those\"                  ; E005
    .byte "terrible things?",$0A                                    ; E02B
Msg_6_B4:
    .byte "@2An' it's my fault.\"                                   ; E03C
    .byte "ALL my fault.Corel\"                                     ; E051
    .byte "was always a coal\"                                      ; E064
    .byte "mining town.It's sodusty,but calm and\"                  ; E076
    .byte "so poor__a real\"                                        ; E09C
    .byte "small town,this\"                                        ; E0AC
    .byte "one.That's the\"                                         ; E0BC
    .byte "first time I ever\"                                      ; E0CB
    .byte "heard the word\"                                         ; E0DD
    .byte $22,"Mako reactor",$22,"\"                                ; E0EC
    .byte "mentioned since\"                                        ; E0FB
    .byte "that time__",$0A                                         ; E10B
Msg_6_B5:
    .byte "Headman:What are wegoing to do?The\"                     ; E117
    .byte "only one against\"                                       ; E13A
    .byte "this is Dyne.",$0A                                       ; E14B
Msg_6_B6:
    .byte "@JDyne:I am\"                                            ; E159
    .byte "definitely against\"                                     ; E165
    .byte "it,no matter what.\"                                     ; E178
    .byte "There's nothing to\"                                     ; E18B
    .byte "talk about if\"                                          ; E19E
    .byte "you're thinking of\"                                     ; E1AC
    .byte "throwing away our\"                                      ; E1BF
    .byte "coal!Our coal's\"                                        ; E1D1
    .byte "been protected for\"                                     ; E1E1
    .byte "generations.Our\"                                        ; E1F4
    .byte "fathers,and theirs\"                                     ; E204
    .byte "before them,risked\"                                     ; E217
    .byte "their lives for it.We have no right tothrow it a"        ; E22A
    .byte "ll away\"                                                ; E25A
    .byte "so easily!",$0A                                          ; E262
Msg_6_B7:
    .byte "@2But listen,Dyne.No\"                                   ; E26D
    .byte "one uses coal\"                                          ; E282
    .byte "nowadays.It's the\"                                      ; E290
    .byte "sign of the times.",$0A                                  ; E2A2
Msg_6_B8:
    .byte "@@Right,everything isMako,now.It'll be\"                 ; E2B5
    .byte "all right,Dyne.\"                                        ; E2DC
    .byte "Shinra,Inc will\"                                        ; E2EC
    .byte "guarantee your\"                                         ; E2FC
    .byte "livelihood once theMako Reactor is\"                     ; E30B
    .byte "completed.",$0A                                          ; E32E
Msg_6_B9:
    .byte "@2Listen.Dyne.I don'twant my wife,Myrna,to suffe"        ; E339
    .byte "r anymore.",$0A                                          ; E369
Msg_6_BA:
    .byte "@JDyne:I know how youfeel!I feel the\"                   ; E374
    .byte "same way too,damn\"                                      ; E399
    .byte "it!But even so,I\"                                       ; E3AB
    .byte "won't give away ourcoal mines!",$0A                      ; E3BC
Msg_6_BB:
    .byte "Dyne__you've got tounderstand.",$0A                      ; E3DB
Msg_6_BC:
    .byte "@2That's how the\"                                       ; E3FA
    .byte "Corel Reactor was\"                                      ; E40B
    .byte "built__and\"                                             ; E41D
    .byte "completed.We all\"                                       ; E428
    .byte "thought it would\"                                       ; E439
    .byte "bring us an easier\"                                     ; E44A
    .byte "life.It happened\"                                       ; E45D
    .byte "when Dyne and I\"                                        ; E46E
    .byte "were out of town\"                                       ; E47E
    .byte "for a few days.\"                                        ; E48F
    .byte "Corel was burned\"                                       ; E49F
    .byte "down by the Shinra\"                                     ; E4B0
    .byte "troops.All the\"                                         ; E4C3
    .byte "townspeople__All myrelatives__\"                         ; E4D2
    .byte "Everyone__\"                                             ; E4F1
    .byte "Everything__",$0A                                        ; E4FC
Msg_6_BD:
    .byte "@1Shinra troops?What\"                                   ; E509
    .byte "for?",$0A                                                ; E51E
Msg_6_BE:
    .byte "@2There was an\"                                         ; E523
    .byte "explosion at a\"                                         ; E532
    .byte "reactor.Shinra\"                                         ; E541
    .byte "blamed the accidenton the people.Said\"                  ; E550
    .byte "it was done by a\"                                       ; E576
    .byte "rebel faction.",$0A                                      ; E587
Msg_6_BF:
    .byte "@1That's so terrible!",$0A                               ; E596
Msg_6_C0:
    .byte "@2Well,I guess that'strue.But more than\"                ; E5AC
    .byte "Shinra,I couldn't\"                                      ; E5D4
    .byte "forgive myself.\"                                        ; E5E6
    .byte "Never should have\"                                      ; E5F6
    .byte "gone along with thebuilding of the\"                     ; E608
    .byte "reactor__",$0A                                           ; E62B
Msg_6_C1:
    .byte "@1Don't blame\"                                          ; E635
    .byte "yourself.We were\"                                       ; E643
    .byte "all fooled by the\"                                      ; E654
    .byte "promises Shinra\"                                        ; E666
    .byte "made back then.",$0A                                     ; E676
Msg_6_C2:
    .byte "@2That's why__that's\"                                   ; E686
    .byte "why I get so pissedoff!Not only did\"                    ; E69B
    .byte "they take advantageof me__But I lost\"                   ; E6BF
    .byte "my wife,Myrna,too__",$0A                                 ; E6E4
Msg_6_C3:
    .byte "Hey everyone!If youwant to go to the\"                   ; E6F8
    .byte "Gold Saucer,hurry\"                                      ; E71D
    .byte "and get on!",$0A                                         ; E72F
Msg_6_C4:
    .byte "@1Go on.",$0A                                            ; E73B
Msg_6_C5:
    .byte "@2Dyne was my best\"                                     ; E744
    .byte "friend.We was closeever since we was\"                   ; E757
    .byte "kids__",$0A                                              ; E77C
Msg_6_C6:
    .byte "@4Wow!I'm really\"                                       ; E783
    .byte "looking forward to\"                                     ; E794
    .byte "it!Let's ride the\"                                      ; E7A7
    .byte "Airship together,\"                                      ; E7B9
    .byte "OK?Promise me!",$0A                                      ; E7CB
    .byte $FF,$FF                                                   ; E7DA
MsgTable_F:
    .word Msg_F_00, Msg_F_01, Msg_F_02, Msg_F_03                    ; E7DC
    .word Msg_F_04, Msg_F_05, Msg_F_06, Msg_F_00                    ; E7E4
    .word Msg_F_00, Msg_F_00, Msg_F_00, Msg_F_00                    ; E7EC
    .word Msg_F_0C, Msg_F_0D, Msg_F_0E, Msg_F_00                    ; E7F4
    .word Msg_F_10, Msg_F_00, Msg_F_12, Msg_F_13                    ; E7FC
    .word Msg_F_00, Msg_F_00, Msg_F_16, Msg_F_00                    ; E804
    .word Msg_F_18, Msg_F_19, Msg_F_00, Msg_F_1B                    ; E80C
    .word Msg_F_1C, Msg_F_1D, Msg_F_00, Msg_F_1F                    ; E814
    .word Msg_F_20, Msg_F_21, Msg_F_22, Msg_F_23                    ; E81C
    .word Msg_F_23+11                                               ; E824
Msg_F_00:
    .byte $0A                                                       ; E826
Msg_F_01:
    .byte "Midgar",$0A                                              ; E827
Msg_F_02:
    .byte "Kalm",$0A                                                ; E82E
Msg_F_03:
    .byte "ChocoboFarm ",$0A                                        ; E833
Msg_F_04:
    .byte "   Forest ",$0A                                          ; E840
Msg_F_05:
    .byte "Mythril Mine",$0A                                        ; E84B
Msg_F_06:
    .byte "Junon",$0A                                               ; E858
Msg_F_0C:
    .byte "Costa De Sol",$0A                                        ; E85E
Msg_F_0D:
    .byte "North Corel",$0A                                         ; E86B
Msg_F_0E:
    .byte "Gold Saucer",$0A                                         ; E877
Msg_F_10:
    .byte "Corel Prison",$0A                                        ; E883
Msg_F_12:
    .byte "Gongaga",$0A                                             ; E890
Msg_F_13:
    .byte "Cosmo Canyon",$0A                                        ; E898
Msg_F_16:
    .byte "Nibelheim",$0A                                           ; E8A5
Msg_F_18:
    .byte "Rocket Town",$0A                                         ; E8AF
Msg_F_19:
    .byte "Temple",$0A                                              ; E8BB
Msg_F_1B:
    .byte "Bone Village",$0A                                        ; E8C2
Msg_F_1C:
    .byte "Sleep Forest",$0A                                        ; E8CF
Msg_F_1D:
    .byte "Forgot City",$0A                                         ; E8DC
Msg_F_1F:
    .byte "Icicle Inn",$0A                                          ; E8E8
Msg_F_20:
    .byte "GreatGlacir",$0A                                         ; E8F3
Msg_F_21:
    .byte "Gaea's Cliff",$0A                                        ; E8FF
Msg_F_22:
    .byte "Materia Tree",$0A                                        ; E90C
Msg_F_23:
    .byte "Planet Core",$0A                                         ; E919
    .byte $FF,$FF,$FF,$00,$00,$00,$00,$00,$00,$00,$00               ; E925
Msg_5_A0:
    .byte "Shera: It happened the day Shinra #26 was set to"        ; E930
    .byte " launch.\"                                               ; E960
    .byte "The Captain was so happy back then.\"                    ; E969
    .byte "He'd always dreamedof flying into\"                      ; E98D
    .byte "space. I was a\"                                         ; E9AF
    .byte "mechanic on the\"                                        ; E9BE
    .byte "rocket and my\"                                          ; E9CE
    .byte "pre-launch check\"                                       ; E9DC
    .byte "of the Engine Room uncovered a leak\"                    ; E9ED
    .byte "in one of the\"                                          ; EA11
    .byte "oxygen tanks.\"                                          ; EA1F
    .byte "Diagnostics\"                                            ; EA2D
    .byte "indicated it could compromise the\"                      ; EA39
    .byte "launch. The Captaintold me not to\"                      ; EA5B
    .byte "worry, but I\"                                           ; EA7D
    .byte "wouldn't risk\"                                          ; EA8A
    .byte "failure.\"                                               ; EA98
    .byte "Unbeknownst to the Captain, I stayed\"                   ; EAA1
    .byte "in the Engine Room while he started\"                    ; EAC6
    .byte "the countdown. It\"                                      ; EAEA
    .byte "was too late for\"                                       ; EAFC
    .byte "me to join him in\"                                      ; EB0D
    .byte "the cockpit when\"                                       ; EB1F
    .byte "he finally realizedI was still in the Engine Roo"        ; EB30
    .byte "m. The\"                                                 ; EB60
    .byte "Captain ordered me to evacuate...but\"                   ; EB67
    .byte "I couldn't. Not\"                                        ; EB8C
    .byte "when there existed the possibility of an O2 expl"        ; EB9C
    .byte "osion.\"                                                 ; EBCC
    .byte "I stayed to fix\"                                        ; EBD3
    .byte "the tanks, even\"                                        ; EBE3
    .byte "though it meant\"                                        ; EBF3
    .byte "I'd probably be\"                                        ; EC03
    .byte "burned alive by\"                                        ; EC13
    .byte "the Engines. I'd\"                                       ; EC23
    .byte "worked too hard\"                                        ; EC34
    .byte "for the launch to\"                                      ; EC44
    .byte "fail at zero hour. But as the\"                          ; EC56
    .byte "countdown dwindled,and the Captain\"                     ; EC74
    .byte "realized I still\"                                       ; EC97
    .byte "hadn't evacuated...he... he...silly\"                    ; ECA8
    .byte "man. He pushed the Emergency Shutdown.The Rocket"        ; ECCC
    .byte " failed. The Captain killed his dreams to save m"        ; ECFC
    .byte "y life.",$0D                                             ; ED2C
; free space: $ED34-$FFAF (4732 bytes of $30, the linker fills up to the fixed tail)

; ---- fixed from $FFB0 on (segment BANK0A_FIXED, placed by src/ff7.cfg): reset code, boot stub, vectors
.segment "BANK0A_FIXED"

Vectors_01:
    bmi  BootStub_Tail                      ; FFB0
    bmi  BootStub_Tail2                      ; FFB2
    bmi  BootStub_Tail2+2                    ; FFB4
    bmi  BootStub_Tail3+1                    ; FFB6
    bmi  BootStub_Tail3+3                    ; FFB8
    bmi  BootStub_Tail3+5                    ; FFBA
    .byte $FF,$FF,$FF,$FF                                           ; FFBC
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
BootStub_Loop:
    lda  BootStub_Tail3,x                    ; FFDB
    sta  stub_0400,x                ; FFDE
    inx                             ; FFE1
BootStub_Tail:
    bne  BootStub_Loop                      ; FFE2
BootStub_Tail2:
    jmp  stub_0400                  ; FFE4

BootStub_Tail3:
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
