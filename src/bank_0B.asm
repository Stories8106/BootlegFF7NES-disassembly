; Bank 0B  (file offset $058010)
; first written by tools/make_src.py (code/data split by tools/trace_code.py, data layouts by tools/src_data.py);
; edited by hand since. Address comments are where a line was in the original ROM
.include "ram.inc"
.segment "BANK0B"

MsgSet_7:
    .word MsgTable_7                                                ; 8000
MsgSet_8:
    .word MsgTable_8                                                ; 8002
MsgSet_9:
    .word MsgTable_9                                                ; 8004
    .byte $FF,$FF,$40                                               ; 8006
MsgTable_7:
    .word Msg_7_00, Msg_7_01, Msg_7_02, Msg_7_03                    ; 8009
    .word Msg_7_02, Msg_7_05, Msg_7_06, Msg_7_07                    ; 8011
    .word Msg_7_08, Msg_7_09, Msg_7_0A, Msg_7_0B                    ; 8019
    .word Msg_7_0C, Msg_7_0D, Msg_7_0E, Msg_7_0F                    ; 8021
    .word Msg_7_10, Msg_7_11, Msg_7_12, Msg_7_13                    ; 8029
    .word Msg_7_14, Msg_7_15, Msg_7_16, Msg_7_17                    ; 8031
    .word Msg_7_18, Msg_7_19, Msg_7_1A, Msg_7_1B                    ; 8039
    .word Msg_7_1C, Msg_7_1D, Msg_7_1E, Msg_7_1F                    ; 8041
    .word Msg_7_20, Msg_7_21, Msg_7_22, Msg_7_23                    ; 8049
    .word Msg_7_24, Msg_7_25, Msg_7_26, Msg_7_27                    ; 8051
    .word Msg_7_28, Msg_7_29, Msg_7_2A, Msg_7_2B                    ; 8059
    .word Msg_7_2C, Msg_7_2D, Msg_7_2E, Msg_7_2F                    ; 8061
    .word Msg_7_30, Msg_7_31, Msg_7_32, Msg_7_33                    ; 8069
    .word Msg_7_34, Msg_7_35, Msg_7_36, Msg_7_37                    ; 8071
    .word Msg_7_38, Msg_7_39, Msg_7_3A, Msg_7_3B                    ; 8079
    .word Msg_7_3C, Msg_7_3D, Msg_7_3E, Msg_7_3F                    ; 8081
    .word Msg_7_40, Msg_7_41, Msg_7_42, Msg_7_43                    ; 8089
    .word Msg_7_44, Msg_7_45, Msg_7_46, Msg_7_47                    ; 8091
    .word Msg_7_48, Msg_7_49, Msg_7_4A, Msg_7_4B                    ; 8099
    .word Msg_7_4C, Msg_7_4D, Msg_7_4E, Msg_7_4F                    ; 80A1
    .word Msg_7_50, Msg_7_51, Msg_7_52, Msg_7_53                    ; 80A9
    .word Msg_7_54, Msg_7_55, Msg_7_56, Msg_7_57                    ; 80B1
    .word Msg_7_58, Msg_7_59, Msg_7_5A, Msg_7_5B                    ; 80B9
    .word Msg_7_5C, Msg_7_5D, Msg_7_5E, Msg_7_5F                    ; 80C1
    .word Msg_7_60, Msg_7_61, Msg_7_62, Msg_7_63                    ; 80C9
    .word Msg_7_64, Msg_7_65, Msg_7_66, Msg_7_67                    ; 80D1
    .word Msg_7_68, Msg_7_69, Msg_7_6A, Msg_7_6B                    ; 80D9
    .word Msg_7_6C, Msg_7_6D, Msg_7_6E, Msg_7_6F                    ; 80E1
    .word Msg_7_70, Msg_7_71, Msg_7_72, Msg_7_73                    ; 80E9
    .word Msg_7_74, Msg_7_1C, Msg_7_76, Msg_7_1C                    ; 80F1
    .word Msg_7_78, Msg_7_79, Msg_7_7A, Msg_7_7B                    ; 80F9
    .word Msg_7_7C, Msg_7_7D, Msg_7_7E, Msg_7_7F                    ; 8101
    .word Msg_7_80, Msg_7_81, Msg_7_82, Msg_7_83                    ; 8109
    .word Msg_7_84, Msg_7_85, Msg_7_86, Msg_7_87                    ; 8111
    .word Msg_7_88, Msg_7_89, Msg_7_8A, Msg_7_8B                    ; 8119
    .word Msg_7_8C, Msg_7_8D, Msg_7_8E, Msg_7_8F                    ; 8121
    .word Msg_7_90, Msg_7_91, Msg_7_92, Msg_7_93                    ; 8129
    .word Msg_7_94, Msg_7_95, Msg_7_96, Msg_7_97                    ; 8131
    .word Msg_7_98, Msg_7_99, Msg_7_9A, Msg_7_9B                    ; 8139
    .word Msg_7_9C, Msg_7_9D, Msg_7_9E, Msg_7_9F                    ; 8141
    .word Msg_7_A0, Msg_7_A1, Msg_7_A2, Msg_7_A3                    ; 8149
    .word Msg_7_A4, Msg_7_A5, Msg_7_A6, Msg_7_A7                    ; 8151
    .word Msg_7_A8, Msg_7_A9, Msg_7_AA, Msg_7_AB                    ; 8159
    .word Msg_7_AC, Msg_7_AD, Msg_7_AE, Msg_7_AF                    ; 8161
    .word Msg_7_B0, Msg_7_AD, Msg_7_B2, Msg_7_B3                    ; 8169
    .word Msg_7_B4, Msg_7_B5, Msg_7_B6, Msg_7_B7                    ; 8171
    .word Msg_7_B8, Msg_7_B9, Msg_7_BA, Msg_7_BB                    ; 8179
    .word Msg_7_BC, Msg_7_BD, Msg_7_BE, Msg_7_BF                    ; 8181
    .word Msg_7_C0, Msg_7_C1, Msg_7_C2, Msg_7_C3                    ; 8189
    .word Msg_7_C4, Msg_7_C5, Msg_7_C6, Msg_7_C7                    ; 8191
    .word Msg_7_C8, Msg_7_C9, Msg_7_CA, Msg_7_CB                    ; 8199
    .word Msg_7_CC, Msg_7_CD, Msg_7_CE, Msg_7_CF                    ; 81A1
    .word Msg_7_D0, Msg_7_D1, Msg_7_D2, Msg_7_D3                    ; 81A9
    .word Msg_7_D4, Msg_7_D5, Msg_7_D6, Msg_7_D7                    ; 81B1
    .word Msg_7_D8, Msg_7_D9, Msg_7_DA, Msg_7_DB                    ; 81B9
    .word Msg_7_DC, Msg_7_DD, Msg_7_DE, Msg_7_DF                    ; 81C1
    .word Msg_7_E0, Msg_7_E1, Msg_7_E2, Msg_7_E3                    ; 81C9
    .word Msg_7_E4, Msg_7_E5, Msg_7_E6, Msg_7_E7                    ; 81D1
    .word Msg_7_E8, Msg_7_E9, Msg_7_EA, Msg_7_EB                    ; 81D9
    .word Msg_7_EC, Msg_7_ED, Msg_7_EE, Msg_7_EF                    ; 81E1
    .word Msg_7_F0, Msg_7_F1, Msg_7_F2, Msg_7_F3                    ; 81E9
    .word Msg_7_F4, Msg_7_F5, Msg_7_F6, Msg_7_F7                    ; 81F1
    .word Msg_7_F8, Msg_7_F9, Msg_7_FA, Msg_7_FB                    ; 81F9
    .word Msg_7_FC, Msg_7_FD                                        ; 8201
Msg_7_00:
    .byte "Welcome to the GoldSaucer.Are you\"                      ; 8205
    .byte "together?A single\"                                      ; 8227
    .byte "pass is 300 gil,or\"                                     ; 8239
    .byte "you can purchase a\"                                     ; 824C
    .byte "lifetime pass for\"                                      ; 825F
    .byte "3000 gil.",$0A                                           ; 8271
Msg_7_01:
    .byte "Pay 300 gil     Pay 3000 gil    ",$0A                    ; 827B
Msg_7_02:
    .byte "Come on in!",$0A                                         ; 829C
Msg_7_03:
    .byte "Buy it          Don't buy it    ",$0A                    ; 82A8
Msg_7_05:
    .byte "@4Wow!Let's have fun!",$0A                               ; 82C9
Msg_7_06:
    .byte "@4I know this isn't\"                                    ; 82DF
    .byte "the right time to\"                                      ; 82F3
    .byte "do this.",$0A                                            ; 8305
Msg_7_07:
    .byte "@4Hey,Barret,cheer\"                                     ; 830E
    .byte "up!",$0A                                                 ; 8321
Msg_7_08:
    .byte "@2I ain't in no\"                                        ; 8325
    .byte "cheery mood.So jes'leave me alone.",$0A                  ; 8335
Msg_7_09:
    .byte "@4Really?That's too\"                                    ; 8358
    .byte "bad.",$0A                                                ; 836C
Msg_7_0A:
    .byte "@4Let's go!",$0A                                         ; 8371
Msg_7_0B:
    .byte "@3Wasn't that a\"                                        ; 837D
    .byte "little harsh,Aeris? ",$0A                                ; 838D
Msg_7_0C:
    .byte "@4Just act normal\"                                      ; 83A2
    .byte "when this happens.",$0A                                  ; 83B4
Msg_7_0D:
    .byte "@3You think so_?",$0A                                    ; 83C7
Msg_7_0E:
    .byte "@4Of course!",$0A                                        ; 83D8
Msg_7_0F:
    .byte "@4We're gonna go\"                                       ; 83E5
    .byte "play__",$0A                                              ; 83F6
Msg_7_10:
    .byte "@2So PLAY!__messin'\"                                    ; 83FD
    .byte "round #@^%$!Don't\"                                      ; 8411
    .byte "forget we're after\"                                     ; 8423
    .byte "Sephiroth!",$0A                                          ; 8436
Msg_7_11:
    .byte "@4__I think he's mad.",$0A                               ; 8441
Msg_7_12:
    .byte "@3He'll be fine.He\"                                     ; 8457
    .byte "seems to be doing alittle better now.",$0A               ; 846A
Msg_7_13:
    .byte "Aeris joins you.Theothers leave.",$0A                    ; 8490
Msg_7_14:
    .byte "What's your\"                                            ; 84B1
    .byte "problem?Can't you\"                                      ; 84BD
    .byte "see we wanna be\"                                        ; 84CF
    .byte "alone?",$0A                                              ; 84DF
Msg_7_15:
    .byte "Geez,you're a real\"                                     ; 84E6
    .byte "bummer.Why don't\"                                       ; 84F9
    .byte "you leave us alone?",$0A                                 ; 850A
Msg_7_16:
    .byte "We put on a really\"                                     ; 851E
    .byte "unusual show here.\"                                     ; 8531
    .byte "It's not on today,\"                                     ; 8544
    .byte "but come back againsometime and see\"                    ; 8557
    .byte "it.",$0A                                                 ; 857B
Msg_7_17:
    .byte "@QHey boy.",$0A                                          ; 857F
Msg_7_18:
    .byte "@1Boy__",$0A                                             ; 858A
Msg_7_19:
    .byte "@QHow is it?You\"                                        ; 8592
    .byte "having fun?Mmm,so\"                                      ; 85A2
    .byte "you ARE having fun.Well,good,good for\"                  ; 85B4
    .byte "you boy.",$0A                                            ; 85DA
Msg_7_1A:
    .byte "@1My name's Cloud.Andstop calling me\"                   ; 85E3
    .byte "boy.",$0A                                                ; 8608
Msg_7_1B:
    .byte "@QMmm?Me?I'm the\"                                       ; 860D
    .byte "owner of the Gold\"                                      ; 861E
    .byte "Saucer.The name's\"                                      ; 8630
    .byte "Dio.Just call me\"                                       ; 8642
    .byte "Dio.",$0A                                                ; 8653
Msg_7_1C:
    .byte "@1__",$0A                                                ; 8658
Msg_7_1D:
    .byte "@QDio:By the way,boy,do you know what a\"                ; 865D
    .byte "Black Materia is?",$0A                                   ; 8685
Msg_7_1E:
    .byte "@1What is it?",$0A                                       ; 8697
Msg_7_1F:
    .byte "@QHa ha ha__that,I\"                                     ; 86A5
    .byte "say,that's a good\"                                      ; 86B8
    .byte "one,boy!But it's\"                                       ; 86CA
    .byte "not good to lie.Youcan't fool me.",$0A                   ; 86DB
Msg_7_20:
    .byte "@1Why d'you ask me?",$0A                                 ; 86FD
Msg_7_21:
    .byte "@QWell,a while back,aboy your age came\"                 ; 8711
    .byte "in and asked me if\"                                     ; 8738
    .byte "I had a Black\"                                          ; 874B
    .byte "Materia.I thought\"                                      ; 8759
    .byte "you might know who\"                                     ; 876B
    .byte "he was,seein' as\"                                       ; 877E
    .byte "how you're both\"                                        ; 878F
    .byte "about the same age.",$0A                                 ; 879F
Msg_7_22:
    .byte "@1Did he happen to\"                                     ; 87B3
    .byte "have__a Black\"                                          ; 87C6
    .byte "Cape__",$0A                                              ; 87D4
Msg_7_23:
    .byte "@QWhy yes,yes indeed.And a tattoo on hishand tha"        ; 87DB
    .byte "t said ",$22,"1",$22,".",$0A                             ; 880B
Msg_7_24:
    .byte "@1Where did he go!?",$0A                                 ; 8817
Msg_7_25:
    .byte "@QHa ha ha,I have no\"                                   ; 882B
    .byte "idea.Well then.I\"                                       ; 8840
    .byte "say,stop by the\"                                        ; 8851
    .byte "Battle Arena if youlike,boy.You'll\"                     ; 8861
    .byte "probably like it.\"                                      ; 8884
    .byte "Many of my\"                                             ; 8896
    .byte "collections are on\"                                     ; 88A1
    .byte "display there.Ha haha.",$0A                              ; 88B4
Msg_7_26:
    .byte "I'm sorry,we're\"                                        ; 88CB
    .byte "currently\"                                              ; 88DB
    .byte "renovating.Please\"                                      ; 88E5
    .byte "come again.",$0A                                         ; 88F7
Msg_7_27:
    .byte "@6Hey you!What're youlookin' so down\"                   ; 8903
    .byte "for!?How 'bout it?\"                                     ; 8928
    .byte "Want me to read\"                                        ; 893B
    .byte "your fortune!?A\"                                        ; 894B
    .byte "bright future!A\"                                        ; 895B
    .byte "happy future!Oh,butdon't hold it\"                       ; 896B
    .byte "against me if it's\"                                     ; 898C
    .byte "not a great\"                                            ; 899F
    .byte "prediction!Oh,so\"                                       ; 89AB
    .byte "sorry!I'm a fortunetelling machine.Thename's__Ca"        ; 89BC
    .byte "itSith",$0A                                              ; 89EC
Msg_7_28:
    .byte "@1You can only read\"                                    ; 89F3
    .byte "the future?",$0A                                         ; 8A07
Msg_7_29:
    .byte "@6CaitSith:You\"                                         ; 8A13
    .byte "kidding!?I can findmissing things,\"                     ; 8A22
    .byte "missing people,\"                                        ; 8A45
    .byte "anything!",$0A                                           ; 8A55
Msg_7_2A:
    .byte "@1Then can you tell\"                                    ; 8A5F
    .byte "me where a man\"                                         ; 8A73
    .byte "named Sephiroth is?",$0A                                 ; 8A82
Msg_7_2B:
    .byte "@6Sephiroth,right?\"                                     ; 8A96
    .byte "Okay,here goes!",$0A                                     ; 8AA9
Msg_7_2C:
    .byte "@1__Ordinary luck.It\"                                   ; 8AB9
    .byte "will be an active\"                                      ; 8ACE
    .byte "fortune.Give into\"                                      ; 8AE0
    .byte "the good will of\"                                       ; 8AF2
    .byte "others,and\"                                             ; 8B03
    .byte "something big'll\"                                       ; 8B0E
    .byte "happen by summer__\"                                     ; 8B1F
    .byte "wait__what's this?",$0A                                  ; 8B32
Msg_7_2D:
    .byte "@6Huh?Let me try\"                                       ; 8B45
    .byte "again.",$0A                                              ; 8B56
Msg_7_2E:
    .byte "@1Be careful of\"                                        ; 8B5D
    .byte "forgetfulness.Your\"                                     ; 8B6D
    .byte "lucky color is__\"                                       ; 8B80
    .byte "blue?__Forget it.",$0A                                   ; 8B91
Msg_7_2F:
    .byte "@6Wait,wait give me\"                                    ; 8BA3
    .byte "another chance!\"                                        ; 8BB7
    .byte "Wait!Let me try it\"                                     ; 8BC7
    .byte "again!",$0A                                              ; 8BDA
Msg_7_30:
    .byte "@1__What the!?",$0A                                      ; 8BE1
Msg_7_31:
    .byte "@5Read it out loud\"                                     ; 8BF0
    .byte "Cloud.",$0A                                              ; 8C03
Msg_7_32:
    .byte "@1What you pursue\"                                      ; 8C0A
    .byte "will be yours.But\"                                      ; 8C1C
    .byte "you will lose\"                                          ; 8C2E
    .byte "something dear.",$0A                                     ; 8C3C
Msg_7_33:
    .byte "@6I don't know if\"                                      ; 8C4C
    .byte "it's good OR bad__\"                                     ; 8C5E
    .byte "This's the first\"                                       ; 8C71
    .byte "time I ever got\"                                        ; 8C82
    .byte "something like\"                                         ; 8C92
    .byte "THIS__Then shall\"                                       ; 8CA1
    .byte "we?",$0A                                                 ; 8CB2
Msg_7_34:
    .byte "@5To where?",$0A                                         ; 8CB6
Msg_7_35:
    .byte "@6As a fortune\"                                         ; 8CC2
    .byte "teller,I can't helpbut think about\"                     ; 8CD1
    .byte "this.If I don't seewhat it leads to,I\"                  ; 8CF4
    .byte "won't be able to\"                                       ; 8D1A
    .byte "relax.That's why\"                                       ; 8D2B
    .byte "I'm going with you!",$0A                                 ; 8D3C
Msg_7_36:
    .byte "@5Is it alright\"                                        ; 8D50
    .byte "with you Cloud? ",$0A                                    ; 8D60
Msg_7_37:
    .byte "@6I'm comin' with youno matter WHAT you\"                ; 8D71
    .byte "say!",$0A                                                ; 8D99
Msg_7_38:
    .byte "CaitSith joins you.",$0A                                 ; 8D9E
Msg_7_39:
    .byte "Come now,no\"                                            ; 8DB2
    .byte "running!",$0A                                            ; 8DBE
Msg_7_3A:
    .byte "Man,I just want to\"                                     ; 8DC7
    .byte "scream.",$0A                                             ; 8DDA
Msg_7_3B:
    .byte "__Don't worry 'boutme.Go ahead and\"                     ; 8DE2
    .byte "play.",$0A                                               ; 8E05
Msg_7_3C:
    .byte "I get so caught up\"                                     ; 8E0B
    .byte "in these__",$0A                                          ; 8E1E
Msg_7_3D:
    .byte "@1!",$0A                                                 ; 8E29
Msg_7_3E:
    .byte "@1Mm!?",$0A                                              ; 8E2D
Msg_7_3F:
    .byte "@1Dead__",$0A                                            ; 8E34
Msg_7_40:
    .byte "@5What the__",$0A                                        ; 8E3D
Msg_7_41:
    .byte "@5Hey Cloud!",$0A                                        ; 8E4A
    .res 16, $30                                                    ; 8E57
    .byte $0A                                                       ; 8E67
Msg_7_42:
    .byte "@1Did Sephiroth do\"                                     ; 8E68
    .byte "this!?",$0A                                              ; 8E7B
Msg_7_43:
    .byte "@1No__it's not him__\"                                   ; 8E82
    .byte "They're all shot__\"                                     ; 8E97
    .byte "Sephiroth would\"                                        ; 8EAA
    .byte "never use a gun__",$0A                                   ; 8EBA
Msg_7_44:
    .byte "Ugh,uggh.",$0A                                           ; 8ECC
Msg_7_45:
    .byte "@1Hey,what happened!",$0A                                ; 8ED6
Msg_7_46:
    .byte "Ugh__ugh__a man\"                                        ; 8EEB
    .byte "with a gun__on his\"                                     ; 8EFB
    .byte "arm__",$0A                                               ; 8F0E
Msg_7_47:
    .byte "@5__did he!?",$0A                                        ; 8F14
    .byte $21,$3F,$0A                                               ; 8F21
Msg_7_48:
    .byte "Hold it right\"                                          ; 8F24
    .byte "there!And stay\"                                         ; 8F32
    .byte "quiet!",$0A                                              ; 8F41
Msg_7_49:
    .byte "@QDid you guys do\"                                      ; 8F48
    .byte "this!?",$0A                                              ; 8F5A
Msg_7_4A:
    .byte "@1N__no,it wasn't us!",$0A                               ; 8F61
Msg_7_4B:
    .byte "@QI must've been\"                                       ; 8F77
    .byte "wrong__",$0A                                             ; 8F88
Msg_7_4C:
    .byte "@6Hurry and run,it's\"                                   ; 8F90
    .byte "gonna get ugly.",$0A                                     ; 8FA5
Msg_7_4D:
    .byte "@1H__hey!",$0A                                           ; 8FB5
Msg_7_4E:
    .byte "@QHold them!",$0A                                        ; 8FBF
Msg_7_4F:
    .byte "@QThat's as far as\"                                     ; 8FCC
    .byte "you go.",$0A                                             ; 8FDF
Msg_7_50:
    .byte "@1Wait,listen to__",$0A                                  ; 8FE7
Msg_7_51:
    .byte "@6Cloud__",$0A                                           ; 8FFA
Msg_7_52:
    .byte "@1Hey!Pay attention!",$0A                                ; 9004
Msg_7_53:
    .byte "@QThere's no need to\"                                   ; 9019
    .byte "listen.Pay for yourcrime down below!",$0A                ; 902E
Msg_7_54:
    .byte "@5You all right?",$0A                                    ; 9053
Msg_7_55:
    .byte "@1Where are we?",$0A                                     ; 9064
Msg_7_56:
    .byte "@6A desert prison__\"                                    ; 9074
    .byte "Corel Prison__",$0A                                      ; 9088
Msg_7_57:
    .byte "@1A desert prison?",$0A                                  ; 9097
Msg_7_58:
    .byte "@6Yup,a natural\"                                        ; 90AA
    .byte "prison in the\"                                          ; 90BA
    .byte "middle of the\"                                          ; 90C8
    .byte "desert__surrounded\"                                     ; 90D6
    .byte "entirely by\"                                            ; 90E9
    .byte "quicksand.I heard\"                                      ; 90F5
    .byte "that once you get\"                                      ; 9107
    .byte "in,you never get\"                                       ; 9119
    .byte "out__But,there was\"                                     ; 912A
    .byte "one special\"                                            ; 913D
    .byte "exception__",$0A                                         ; 9149
Msg_7_59:
    .byte "@5Mmm?Barret?",$0A                                       ; 9155
Msg_7_5A:
    .byte "@1Barret__",$0A                                          ; 9163
Msg_7_5B:
    .byte "@5Did he really__",$0A                                   ; 916E
Msg_7_5C:
    .byte "@2Stay back!This's\"                                     ; 9180
    .byte "something I gotta\"                                      ; 9193
    .byte "deal with.",$0A                                          ; 91A5
Msg_7_5D:
    .byte "@2Jes' leave me\"                                        ; 91B0
    .byte "alone__",$0A                                             ; 91C0
Msg_7_5E:
    .byte "@6Whew!That's one of\"                                   ; 91C8
    .byte "your friends?He\"                                        ; 91DD
    .byte "sure looks\"                                             ; 91ED
    .byte "dangerous__",$0A                                         ; 91F8
Msg_7_5F:
    .byte "@5Cloud,what should\"                                    ; 9204
    .byte "we do?Barret's not\"                                     ; 9218
    .byte "his normal self.",$0A                                    ; 922B
Msg_7_60:
    .byte "@1This one's been\"                                      ; 923C
    .byte "shot too__",$0A                                          ; 924E
Msg_7_61:
    .byte "Wo-ho!Welcome to\"                                       ; 9259
    .byte "Corel Prison.",$0A                                       ; 926A
Msg_7_62:
    .byte "I'll tell you one\"                                      ; 9278
    .byte "thing,rookie.This\"                                      ; 928A
    .byte "desert is extremelydangerous.It'll\"                     ; 929C
    .byte "welcome you in,but\"                                     ; 92BF
    .byte "when you try to\"                                        ; 92D2
    .byte "leave,it'll swallowya.I hear tell,someof them ne"        ; 92E2
    .byte "ver make\"                                               ; 9312
    .byte "it out__the best\"                                       ; 931B
    .byte "thing is to stay\"                                       ; 932C
    .byte "out of the desert\"                                      ; 933D
    .byte "entirely__",$0A                                          ; 934F
Msg_7_63:
    .byte "This place is\"                                          ; 935A
    .byte "heaven.",$0A                                             ; 9368
Msg_7_64:
    .byte "Man with a gun on\"                                      ; 9370
    .byte "his arm?",$0A                                            ; 9382
Msg_7_65:
    .byte "Never heard of him.",$0A                                 ; 938B
Msg_7_66:
    .byte "You wanna see the\"                                      ; 939F
    .byte "Boss?",$0A                                               ; 93B1
Msg_7_67:
    .byte "Go Southwest and\"                                       ; 93B7
    .byte "you'll meet him.",$0A                                    ; 93C8
Msg_7_68:
    .byte "Once out in the\"                                        ; 93D9
    .byte "desert,stay still\"                                      ; 93E9
    .byte "and don't walk.",$0A                                     ; 93FB
Msg_7_69:
    .byte "You new?Then go andpay your respects\"                   ; 940B
    .byte "to Mr.Coates.",$0A                                       ; 9430
Msg_7_6A:
    .byte "Mr.Coates: Never \"                                      ; 943E
    .byte "seen your faces\"                                        ; 9450
    .byte "'round here before.Goin' up?",$0A                        ; 9460
Msg_7_6B:
    .byte "@1Yeah,up.",$0A                                          ; 947D
Msg_7_6C:
    .byte "You don't seem to  \"                                    ; 9488
    .byte "understand how\"                                         ; 949C
    .byte "things work down\"                                       ; 94AB
    .byte "here.This is the\"                                       ; 94BC
    .byte "Gold Saucer's\"                                          ; 94CD
    .byte "garbage dump.And\"                                       ; 94DB
    .byte "that makes alluv yascrubs.The only wayto get bac"        ; 94EC
    .byte "k up\"                                                   ; 951C
    .byte "there is if you gotthe boss's\"                          ; 9521
    .byte "premission,but\"                                         ; 953F
    .byte "YOU'll never get\"                                       ; 954E
    .byte "that!Ha ha ha.",$0A                                      ; 955F
Msg_7_6D:
    .byte "@2Didn't I tell you\"                                    ; 956E
    .byte "not to come here!?",$0A                                  ; 9582
Msg_7_6E:
    .byte "@6Ju__just hold on\"                                     ; 9595
    .byte "for a second!We\"                                        ; 95A8
    .byte "just want to talk!\"                                     ; 95B8
    .byte "You'll understand\"                                      ; 95CB
    .byte "if you just hear usout!",$0A                             ; 95DD
Msg_7_6F:
    .byte "@2Didn't want none ofya to get\"                         ; 95F5
    .byte "involved__",$0A                                          ; 9614
Msg_7_70:
    .byte "@4Hey that's Cloud's\"                                   ; 961F
    .byte "line!",$22,"__It's too\"                                 ; 9634
    .byte "dangerous,I can't\"                                      ; 9645
    .byte "let you get\"                                            ; 9657
    .byte "involved__",$22," blah,\"                                ; 9663
    .byte "blah,blah__",$0A                                         ; 9675
Msg_7_71:
    .byte "@3Yeah.We're already\"                                   ; 9681
    .byte "involved in this.Wesaw you and hurriedhere.So co"        ; 9696
    .byte "me on\"                                                  ; 96C6
    .byte "Barret,just tell uswhat's going on.",$0A                 ; 96CC
Msg_7_72:
    .byte "@2You guys__",$0A                                        ; 96F0
Msg_7_73:
    .byte "@5I heard that the\"                                     ; 96FD
    .byte "murders at the\"                                         ; 9710
    .byte "Battle Arena were\"                                      ; 971F
    .byte "done by a man with\"                                     ; 9731
    .byte "a gun arm__Was thatyou?",$0A                             ; 9744
Msg_7_74:
    .byte "@2There's another__\"                                    ; 975C
    .byte "another man that\"                                       ; 9770
    .byte "got a gun grafted\"                                      ; 9781
    .byte "inta one of his\"                                        ; 9793
    .byte "arms__It was 4\"                                         ; 97A3
    .byte "years ago__My\"                                          ; 97B2
    .byte "friend Dyne__I\"                                         ; 97C0
    .byte "remember__We were\"                                      ; 97CF
    .byte "on our way home\"                                        ; 97E1
    .byte "from visiting a\"                                        ; 97F1
    .byte "Mako Reactor being\"                                     ; 9801
    .byte "built.The village\"                                      ; 9814
    .byte "was attacked by\"                                        ; 9826
    .byte "Shinra soldiers.We\"                                     ; 9836
    .byte "saw the village\"                                        ; 9849
    .byte "buring from the\"                                        ; 9859
    .byte "cliffside.  \"                                           ; 9869
    .byte "Soldiers chased us\"                                     ; 9876
    .byte "down and fired on\"                                      ; 9889
    .byte "us__From then on,I\"                                     ; 989B
    .byte "couldn't use my\"                                        ; 98AE
    .byte "right arm no more__I was depressed fora while.Bu"        ; 98BE
    .byte "t then I\"                                               ; 98EE
    .byte "threw away my\"                                          ; 98F7
    .byte "artificial arm and\"                                     ; 9905
    .byte "got this gun\"                                           ; 9918
    .byte "grafted in.",$0A                                         ; 9925
Msg_7_76:
    .byte "@2Got a new right armto get revenge on\"                 ; 9931
    .byte "the Shinra,who tookeverything away__\"                   ; 9958
    .byte "Back then,I heard\"                                      ; 997D
    .byte "the doc say there\"                                      ; 998F
    .byte "was another man whogot the same\"                        ; 99A1
    .byte "operation as me.\"                                       ; 99C1
    .byte "But,his was the\"                                        ; 99D2
    .byte "left arm__",$0A                                          ; 99E2
Msg_7_78:
    .byte "@4But__Dyne's injury\"                                   ; 99ED
    .byte "was the same as\"                                        ; 9A02
    .byte "yours,right?",$0A                                        ; 9A12
Msg_7_79:
    .byte "@3Yeah,that's right.\"                                   ; 9A1F
    .byte "He was deceived by\"                                     ; 9A34
    .byte "the Shinra too.\"                                        ; 9A47
    .byte "He'll probably joinus to fight againstthe Shinra"        ; 9A57
    .byte ".",$0A                                                   ; 9A87
Msg_7_7A:
    .byte "@2__wouldn't bet on\"                                    ; 9A89
    .byte "it.I gotta\"                                             ; 9A9D
    .byte "'pologize to Dyne\"                                      ; 9AA8
    .byte "before I can rest\"                                      ; 9ABA
    .byte "in peace.An' that'swhy,I gotta go\"                      ; 9ACC
    .byte "alone.",$0A                                              ; 9AEE
Msg_7_7B:
    .byte "@1Do whatever you\"                                      ; 9AF5
    .byte "want__Is that what\"                                     ; 9B07
    .byte "you want to hear?\"                                      ; 9B1A
    .byte "Well,I can't let\"                                       ; 9B2C
    .byte "you do it.Because,\"                                     ; 9B3D
    .byte "if you die on me,\"                                      ; 9B50
    .byte "I'm gonna have\"                                         ; 9B62
    .byte "nightmares.",$0A                                         ; 9B71
Msg_7_7C:
    .byte "@4Barret,this isn't\"                                    ; 9B7D
    .byte "the end.Weren't yougoing to save the\"                   ; 9B91
    .byte "Planet?",$0A                                             ; 9BB6
Msg_7_7D:
    .byte "@2Shit!Tifa,you\"                                        ; 9BBE
    .byte "oughtta know by\"                                        ; 9BCE
    .byte "now.",$0A                                                ; 9BDE
Msg_7_7E:
    .byte "@3__That's all right.I'm not so\"                        ; 9BE3
    .byte "different from you.",$0A                                 ; 9C03
Msg_7_7F:
    .byte "@4That's easier to\"                                     ; 9C17
    .byte "understand.It's\"                                        ; 9C2A
    .byte "you,Barret.",$0A                                         ; 9C3A
Msg_7_80:
    .byte "@1So there it is,\"                                      ; 9C46
    .byte "Barret.Let's go\"                                        ; 9C58
    .byte "pay Dyne a visit.",$0A                                   ; 9C68
    .byte $30,$30,$30,$30,$30,$30,$30,$30,$30                       ; 9C7A
Msg_7_81:
    .byte "@2__Dyne__Is that\"                                      ; 9C83
    .byte "you?",$0A                                                ; 9C95
Msg_7_82:
    .byte "@JDyne:Now that's a\"                                    ; 9C9A
    .byte "voice I haven't\"                                        ; 9CAE
    .byte "heard in years__A\"                                      ; 9CBE
    .byte "voice I'll never\"                                       ; 9CD0
    .byte "forget__",$0A                                            ; 9CE1
Msg_7_83:
    .byte "@2I always hoped I'd\"                                   ; 9CEA
    .byte "be able to see you\"                                     ; 9CFF
    .byte "again someday__I\"                                       ; 9D12
    .byte "knew you were alivesomewhere__we had\"                   ; 9D23
    .byte "the same operation.Listen to me Dyne.Iwant to__",$0A     ; 9D48
Msg_7_84:
    .byte "@JWhat's that?__I\"                                      ; 9D78
    .byte "hear her voice.",$0A                                     ; 9D8A
Msg_7_85:
    .byte "@2_?",$0A                                                ; 9D9A
Msg_7_86:
    .byte "@JI hear her voice,\"                                    ; 9D9F
    .byte "Eleanor's voice.\"                                       ; 9DB3
    .byte "Begging me__not to\"                                     ; 9DC4
    .byte "hate your rotten\"                                       ; 9DD7
    .byte "guts.That's why I\"                                      ; 9DE8
    .byte "didn't hunt you\"                                        ; 9DFA
    .byte "down__",$0A                                              ; 9E0A
Msg_7_87:
    .byte "@2I know I was\"                                         ; 9E11
    .byte "stupid.I'm not\"                                         ; 9E20
    .byte "asking you to\"                                          ; 9E2F
    .byte "forgive me.But__\"                                       ; 9E3D
    .byte "What're you doin'\"                                      ; 9E4E
    .byte "in a place like\"                                        ; 9E60
    .byte "this?Why ya wanna\"                                      ; 9E70
    .byte "kill those that\"                                        ; 9E82
    .byte "ain't even\"                                             ; 9E92
    .byte "involved?Why?",$0A                                       ; 9E9D
Msg_7_88:
    .byte "@J__Why!?The hell do\"                                   ; 9EAB
    .byte "you care for!?Are\"                                      ; 9EC0
    .byte "the people killed\"                                      ; 9ED2
    .byte "going to understand",$22,"why",$22,"?Are the\"           ; 9EE4
    .byte "people of Corel\"                                        ; 9F05
    .byte "going to understandjust hearing\"                        ; 9F15
    .byte "Shinra's excuses?I\"                                     ; 9F35
    .byte "don't CARE what thereason is!All they\"                  ; 9F48
    .byte "give us are\"                                            ; 9F6E
    .byte "artillery and\"                                          ; 9F7A
    .byte "stupid excuses__\"                                       ; 9F88
    .byte "What's left is a\"                                       ; 9F99
    .byte "world of despair\"                                       ; 9FAA
    .byte "and emptiness__",$0A                                     ; 9FBB
Msg_7_89:
    .byte "@2__",$0A                                                ; 9FCB
Msg_7_8A:
    .byte "@JYou still want to\"                                    ; 9FD0
    .byte "hear ",$22,"why",$22,"?__All\"                           ; 9FE4
    .byte "right,I'll tell\"                                        ; 9FF5
    .byte "you.Cause I want todestroy everything.The people"        ; A005
    .byte " of this\"                                               ; A035
    .byte "city.This city\"                                         ; A03E
    .byte "itself.The whole\"                                       ; A04D
    .byte "world!",$0A                                              ; A05E
Msg_7_8B:
    .byte "@JI got nothing left\"                                   ; A065
    .byte "in this world.\"                                         ; A07A
    .byte "Corel,Eleanor__\"                                        ; A089
    .byte "Marlene__",$0A                                           ; A099
Msg_7_8C:
    .byte "@2Dyne,Marlene__\"                                       ; A0A3
    .byte "Marlene's still\"                                        ; A0B4
    .byte "alive.",$0A                                              ; A0C4
Msg_7_8D:
    .byte "@J_?",$0A                                                ; A0CB
Msg_7_8E:
    .byte "@2I went back into\"                                     ; A0D0
    .byte "town.I thought she\"                                     ; A0E3
    .byte "was gone for sure.\"                                     ; A0F6
    .byte "That is why I\"                                          ; A109
    .byte "wanted to be by herside till the end.\"                  ; A117
    .byte "That's when I foundher__found Marlene.",$0A              ; A13D
Msg_7_8F:
    .byte "@J__",$0A                                                ; A164
Msg_7_90:
    .byte "@2She's in Midgar.\"                                     ; A169
    .byte "Let's go see her\"                                       ; A17C
    .byte "together,all right?",$0A                                 ; A18D
Msg_7_91:
    .byte "@JSo__she's still\"                                      ; A1A1
    .byte "alive__All right,\"                                      ; A1B3
    .byte "Barret.I guess thatmeans you and I\"                     ; A1C5
    .byte "gotta fight.",$0A                                        ; A1E8
Msg_7_92:
    .byte "@2What!?",$0A                                            ; A1F5
Msg_7_93:
    .byte "@JEleanor's alone allby herself.I've gotto take "        ; A1FE
    .byte "Marlene to\"                                             ; A22E
    .byte "her.",$0A                                                ; A239
Msg_7_94:
    .byte "@2Dyne__are you\"                                        ; A23E
    .byte "insane!?",$0A                                            ; A24E
Msg_7_95:
    .byte "@JMarlene wants to\"                                     ; A257
    .byte "see her Mom,don't\"                                      ; A26A
    .byte "she?",$0A                                                ; A27C
Msg_7_96:
    .byte "@2Stop,Dyne!I can't\"                                    ; A281
    .byte "die yet!",$0A                                            ; A295
Msg_7_97:
    .byte "@JOh yeah?Well my\"                                      ; A29E
    .byte "life's been over\"                                       ; A2B0
    .byte "ever since then.",$0A                                    ; A2C1
Msg_7_98:
    .byte "@2Stop it!I don't\"                                      ; A2D2
    .byte "wanna fight you!",$0A                                    ; A2E4
Msg_7_99:
    .byte "@1Barret!",$0A                                           ; A2F5
Msg_7_9A:
    .byte "@2Cloud,you stay the\"                                   ; A2FF
    .byte "hell out of it!Thisis MY problem!",$0A                   ; A314
Msg_7_9B:
    .byte "@JBack!",$0A                                             ; A336
Msg_7_9C:
    .byte "@2Dyne__",$0A                                            ; A33E
Msg_7_9D:
    .byte "@J__it wasn't just myarm__back then__I\"                 ; A347
    .byte "lost something\"                                         ; A36E
    .byte "irreplaceable.I\"                                        ; A37D
    .byte "don't know where I\"                                     ; A38D
    .byte "went wrong__",$0A                                        ; A3A0
Msg_7_9E:
    .byte "@2Dyne__I don't know\"                                   ; A3AD
    .byte "either,man.Is this\"                                     ; A3C2
    .byte "the only way__we\"                                       ; A3D5
    .byte "can resolve this?",$0A                                   ; A3E6
Msg_7_9F:
    .byte "@JI told you__I__I\"                                     ; A3F8
    .byte "want to destroy\"                                        ; A40B
    .byte "everything__\"                                           ; A41B
    .byte "Everything__This\"                                       ; A428
    .byte "crazy world__Even\"                                      ; A439
    .byte "me__",$0A                                                ; A44B
Msg_7_A0:
    .byte "@2An' what about\"                                       ; A450
    .byte "Marlene?What's\"                                         ; A461
    .byte "gonna happen to\"                                        ; A470
    .byte "her!?",$0A                                               ; A480
Msg_7_A1:
    .byte "@JThink about it__\"                                     ; A486
    .byte "Barret__How old wasMarlene back then_?Even if I "        ; A499
    .byte "did go toher now__she\"                                  ; A4C9
    .byte "wouldn't even know\"                                     ; A4DF
    .byte "me__And what's\"                                         ; A4F2
    .byte "more__Barret__Thesehands are a little\"                  ; A501
    .byte "too stained to\"                                         ; A527
    .byte "carry Marlene\"                                          ; A536
    .byte "anymore__",$0A                                           ; A544
Msg_7_A2:
    .byte "@2__",$0A                                                ; A54E
Msg_7_A3:
    .byte "@JBarret__",$0A                                          ; A553
Msg_7_A4:
    .byte "@JGive this pendant\"                                    ; A55E
    .byte "to Marlene__It\"                                         ; A572
    .byte "was__Eleanors's__mywife's__memento__",$0A                ; A581
Msg_7_A5:
    .byte "@2All right__",$0A                                       ; A5A6
Msg_7_A6:
    .byte "@J__wow__Marlene's__\"                                   ; A5B4
    .byte "already__4__",$0A                                        ; A5C9
Msg_7_A7:
    .byte "@JBarret__Don't__\"                                      ; A5D6
    .byte "make__Don't ever\"                                       ; A5E8
    .byte "make Marlene__cry__",$0A                                 ; A5F9
Msg_7_A8:
    .byte "@2Dyne_?",$0A                                            ; A60D
Msg_7_A9:
    .byte "@2Dyne!",$0A                                             ; A616
Msg_7_AA:
    .byte "@2Dy__ne!",$0A                                           ; A61E
Msg_7_AB:
    .byte "@2__Dyne.Me an' you\"                                    ; A628
    .byte "were the same__My\"                                      ; A63C
    .byte "hands ain't any\"                                        ; A64E
    .byte "cleaner__I\"                                             ; A65E
    .byte "shouldn't be able\"                                      ; A669
    .byte "to carry__Marlene\"                                      ; A67B
    .byte "either__Uurrgghh__",$0A                                  ; A68D
Msg_7_AC:
    .byte "You want somethin'?  ",$0A                               ; A6A0
Msg_7_AD:
    .byte "@2I want to go up.",$0A                                  ; A6B6
Msg_7_AE:
    .byte "Like I told you\"                                        ; A6C9
    .byte "before,you gotta\"                                       ; A6D9
    .byte "get the Boss'\"                                          ; A6EA
    .byte "permission__  ",$0A                                      ; A6F8
Msg_7_AF:
    .byte "@2Dyne's got his\"                                       ; A707
    .byte "reasons an' can't\"                                      ; A718
    .byte "speak.So,I got thisinstead.",$0A                         ; A72A
Msg_7_B0:
    .byte "Yeah,bull_!  ",$0A                                       ; A746
Msg_7_B2:
    .byte "R,right Did you\"                                        ; A754
    .byte "kill Dyne?You\"                                          ; A764
    .byte "must've.Or you'd\"                                       ; A772
    .byte "never be holding\"                                       ; A783
    .byte "that thing.So\"                                          ; A794
    .byte "Dyne's dead__Maybe\"                                     ; A7A2
    .byte "now,the place'll\"                                       ; A7B5
    .byte "calm down a little.Dyne didn't care\"                    ; A7C6
    .byte "who anyone was__  ",$0A                                  ; A7EA
Msg_7_B3:
    .byte "@2The hell do YOU\"                                      ; A7FD
    .byte "know!",$0A                                               ; A80F
Msg_7_B4:
    .byte "R__ri__right!I\"                                         ; A815
    .byte "mean,no,I DON'T\"                                        ; A824
    .byte "know anything.S,s__sorry.  ",$0A                         ; A834
Msg_7_B5:
    .byte "@1Then,will you get\"                                    ; A850
    .byte "us outta here?",$0A                                      ; A864
Msg_7_B6:
    .byte "Oh yeah,the owner\"                                      ; A873
    .byte "told me to give\"                                        ; A885
    .byte "this letter to you.               ",$0A                  ; A895
Msg_7_B7:
    .byte "@Q",$22,"Boy,I heard about Dyne,I'm sorry\"              ; A8B8
    .byte "about wrongly\"                                          ; A8DC
    .byte "accusing you and\"                                       ; A8EA
    .byte "your friends,And\"                                       ; A8FB
    .byte "also,by way of\"                                         ; A90C
    .byte "apology,I prepared a little gift for\"                   ; A91B
    .byte "you to use on your journey.Sorry I\"                     ; A940
    .byte "couldn't be there\"                                      ; A963
    .byte "to tell you this in person,but I'm a\"                   ; A975
    .byte "very busy man\"                                          ; A99A
    .byte "Sincerely,Dio",$22,$0A                                   ; A9A8
    .res 160, $30                                                   ; A9B7
Msg_7_B8:
    .byte "@1A gift?",$0A                                           ; AA57
Msg_7_B9:
    .byte "The assistant\"                                          ; AA61
    .byte "manager just\"                                           ; AA6F
    .byte "stopped by and\"                                         ; AA7C
    .byte "dropped off a buggyfor you.Now you cango over de"        ; AA8B
    .byte "serts andrivers no problem.  ",$0A                       ; AABB
Msg_7_BA:
    .byte "@1Hmm?The letter\"                                       ; AAD9
    .byte "continues__",$0A                                         ; AAEA
Msg_7_BB:
    .byte $22,"P.S.I just\"                                         ; AAF6
    .byte "recently met\"                                           ; AB02
    .byte "Sephiroth.He must\"                                      ; AB0F
    .byte "have a lot of fans\"                                     ; AB21
    .byte "with boys your age.Why don't you get\"                   ; AB34
    .byte "his autograph?It\"                                       ; AB59
    .byte "seems he's headed\"                                      ; AB6A
    .byte "toward the South ofthe river,towards\"                   ; AB7C
    .byte "Gongaga.",$22,$0A                                        ; ABA1
Msg_7_BC:
    .byte "@1Sephiroth__\"                                          ; ABAB
    .byte "Gongaga__",$0A                                           ; ABB9
Msg_7_BD:
    .byte "@1Is someone there?",$0A                                 ; ABC3
Msg_7_BE:
    .byte "@DHey,Rude.Who do youlike?",$0A                          ; ABD7
Msg_7_BF:
    .byte "@E__",$0A                                                ; ABF2
Msg_7_C0:
    .byte "@DWhat are you\"                                         ; ABF7
    .byte "getting so\"                                             ; AC06
    .byte "embarrassed about?\"                                     ; AC11
    .byte "Come on?Who do you\"                                     ; AC24
    .byte "like?",$0A                                               ; AC37
Msg_7_C1:
    .byte "@E__Tifa.",$0A                                           ; AC3D
Msg_7_C2:
    .byte "@DHmm__That's a toughone.But,poor Elena.She__you"        ; AC47
    .byte "__",$0A                                                  ; AC77
Msg_7_C3:
    .byte "@ENo,she likes Tseng.",$0A                               ; AC7A
Msg_7_C4:
    .byte "@DI never knew that!\"                                   ; AC90
    .byte "But Tseng likes\"                                        ; ACA5
    .byte "that Ancient__",$0A                                      ; ACB5
Msg_7_C5:
    .byte "@1What are they\"                                        ; ACC4
    .byte "talking about?",$0A                                      ; ACD4
Msg_7_C6:
    .byte "@FIt's so stupid!Theyalways talk about\"                 ; ACE3
    .byte "who they like or\"                                       ; AD0A
    .byte "don't like.But\"                                         ; AD1B
    .byte "Tseng is different.Ah!Oh no!",$0A                        ; AD2A
Msg_7_C7:
    .byte "@FThey're here!\"                                        ; AD47
    .byte "They're really\"                                         ; AD57
    .byte "here!",$0A                                               ; AD66
Msg_7_C8:
    .byte "@DHmm__Then it's\"                                       ; AD6C
    .byte "time__Rude__Don't\"                                      ; AD7D
    .byte "go easy on them\"                                        ; AD8F
    .byte "even though they'regirls.",$0A                           ; AD9F
Msg_7_C9:
    .byte "@E__Don't worry,I'll\"                                   ; ADB9
    .byte "do my job.",$0A                                          ; ADCE
Msg_7_CA:
    .byte "@FThen,we're countingon you.I'll report\"                ; ADD9
    .byte "to Tseng!",$0A                                           ; AE01
Msg_7_CB:
    .byte "@DIt's been a while.\"                                   ; AE0B
    .byte "Payback time for\"                                       ; AE20
    .byte "what you did in\"                                        ; AE31
    .byte "Sec.7.",$0A                                              ; AE41
Msg_7_CC:
    .byte "@1Sec.7?",$0A                                            ; AE48
Msg_7_CD:
    .byte "@DThat's sad.That's\"                                    ; AE51
    .byte "as far as you go.",$0A                                   ; AE65
Msg_7_CE:
    .byte "@4__How could they\"                                     ; AE77
    .byte "know we were cominghere?",$0A                            ; AE8A
Msg_7_CF:
    .byte "@1They followed us__\"                                   ; AEA3
    .byte "But there weren't\"                                      ; AEB8
    .byte "any signs of it.\"                                       ; AECA
    .byte "Then,that means__",$0A                                   ; AEDB
Msg_7_D0:
    .byte "@3A spy!?__No way.",$0A                                  ; AEED
Msg_7_D1:
    .byte "@1I don't even want\"                                    ; AF00
    .byte "to think that\"                                          ; AF14
    .byte "there's a spy__",$0A                                     ; AF22
Msg_7_D2:
    .byte "@1I trust everyone.",$0A                                 ; AF32
Msg_7_D3:
    .byte "@1A ruined reactor.",$0A                                 ; AF46
Msg_7_D4:
    .byte "@1Its Scarlet,Head ofShinra Weapon Dev.",$0A             ; AF5A
Msg_7_D5:
    .byte "@@__Hmph!This isn't\"                                    ; AF82
    .byte "any good either.Youonly get junky\"                      ; AF96
    .byte "materia from junky\"                                     ; AFB8
    .byte "reactors.",$0A                                           ; AFCB
Msg_7_D6:
    .byte "@@This reactor's a\"                                     ; AFD5
    .byte "failure.What I'm\"                                       ; AFE8
    .byte "looking for is big,large,huge materia.You seen a"        ; AFF9
    .byte "ny?",$0A                                                 ; B029
Msg_7_D7:
    .byte "@CNo,I haven't seen\"                                    ; B02D
    .byte "it.I'll get on it\"                                      ; B041
    .byte "right away.",$0A                                         ; B053
Msg_7_D8:
    .byte "@@Please.We could\"                                      ; B05F
    .byte "make the ultimate\"                                      ; B071
    .byte "weapon if we only\"                                      ; B083
    .byte "had some.",$0A                                           ; B095
Msg_7_D9:
    .byte "@CI just can't wait.",$0A                                ; B09F
Msg_7_DA:
    .byte "@@With Hojo gone,the\"                                   ; B0B4
    .byte "Weapon Dev.'s been\"                                     ; B0C9
    .byte "getting a bigger\"                                       ; B0DC
    .byte "budget.",$0A                                             ; B0ED
Msg_7_DB:
    .byte "@CI envy them.",$0A                                      ; B0F5
Msg_7_DC:
    .byte "@@But,even if we makethe perfect weapon,could th"        ; B104
    .byte "at stupid\"                                              ; B134
    .byte "Heidegger ever use\"                                     ; B13E
    .byte "it?",$0A                                                 ; B151
Msg_7_DD:
    .byte "@C__",$0A                                                ; B155
Msg_7_DE:
    .byte "@@Oh__sorry!I forgot\"                                   ; B15A
    .byte "Heidegger was your\"                                     ; B16F
    .byte "boss!Ha ha ha!",$0A                                      ; B182
Msg_7_DF:
    .byte "@C__",$0A                                                ; B191
Msg_7_E0:
    .byte "@@Let's go!",$0A                                         ; B196
Msg_7_E1:
    .byte "@1__Big,large,huge\"                                     ; B1A2
    .byte "materia?An ultimateweapon?The perfect\"                  ; B1B5
    .byte "weapon?Just what\"                                       ; B1DB
    .byte "are the Shinra up\"                                      ; B1EC
    .byte "to_?",$0A                                                ; B1FE
Msg_7_E2:
    .byte "3 years ago when\"                                       ; B203
    .byte "the reactor\"                                            ; B214
    .byte "exploded,my\"                                            ; B220
    .byte "husband__",$0A                                           ; B22C
Msg_7_E3:
    .byte "People can live\"                                        ; B236
    .byte "without the\"                                            ; B246
    .byte "Shinra's Mako\"                                          ; B252
    .byte "Reactors.",$0A                                           ; B260
Msg_7_E4:
    .byte "It's been a while\"                                      ; B26A
    .byte "since the\"                                              ; B27C
    .byte "explosion,but you\"                                      ; B286
    .byte "can still find\"                                         ; B298
    .byte "pieces of it left\"                                      ; B2A7
    .byte "all over town.",$0A                                      ; B2B9
Msg_7_E5:
    .byte "Shinra built the\"                                       ; B2C8
    .byte "reactor,without\"                                        ; B2D9
    .byte "even thinking aboutthe town's safety.\"                  ; B2E9
    .byte "And,this is the\"                                        ; B30F
    .byte "result.",$0A                                             ; B31F
Msg_7_E6:
    .byte "One day,there was ahuge explosion.Manytownspeopl"        ; B327
    .byte "e died init__",$0A                                       ; B357
Msg_7_E7:
    .byte "This is Gongaga\"                                        ; B365
    .byte "Village.Many peopledied here in a Makoreactor ex"        ; B375
    .byte "plosion.",$0A                                            ; B3A5
Msg_7_E8:
    .byte "The Shinra people\"                                      ; B3AE
    .byte "told us that\"                                           ; B3C0
    .byte "everyone would be\"                                      ; B3CD
    .byte "happy once the\"                                         ; B3DF
    .byte "Reactor was built.\"                                     ; B3EE
    .byte "But,All it brought\"                                     ; B401
    .byte "us was sadness__",$0A                                    ; B414
Msg_7_E9:
    .byte "You a traveller?Heywait,That glare in\"                  ; B425
    .byte "your eye__you in\"                                       ; B44B
    .byte "SOLDIER?",$0A                                            ; B45C
Msg_7_EA:
    .byte "Oh you're right!\"                                       ; B465
    .byte "Don't you know\"                                         ; B476
    .byte "anything about our\"                                     ; B485
    .byte "son?",$0A                                                ; B498
Msg_7_EB:
    .byte "His name is Zack.",$0A                                   ; B49D
Msg_7_EC:
    .byte "It's been close to\"                                     ; B4AF
    .byte "10 years since he\"                                      ; B4C2
    .byte "left for the city,\"                                     ; B4D4
    .byte "saying that he\"                                         ; B4E7
    .byte "didn't want to livein the country__",$0A                 ; B4F6
Msg_7_ED:
    .byte "He left saying he'sgoing to join\"                       ; B51A
    .byte "SOLDIER.You ever\"                                       ; B53B
    .byte "hear of a Zack in\"                                      ; B54C
    .byte "SOLDIER?",$0A                                            ; B55E
Msg_7_EE:
    .byte "@1Hmm__I don't know.",$0A                                ; B567
Msg_7_EF:
    .byte "@4Zack__",$0A                                            ; B57C
Msg_7_F0:
    .byte "Young lady,you knowhim?",$0A                             ; B585
Msg_7_F1:
    .byte "I remember he wroteus 6 or 7 years agosaying tha"        ; B59D
    .byte "t he had\"                                               ; B5CD
    .byte "a girlfriend.Could\"                                     ; B5D6
    .byte "that have been you?",$0A                                 ; B5E9
Msg_7_F2:
    .byte "@4That can't__",$0A                                      ; B5FD
Msg_7_F3:
    .byte "@3Zack__",$0A                                            ; B60C
Msg_7_F4:
    .byte "@1What happened to\"                                     ; B615
    .byte "you 2?",$0A                                              ; B628
Msg_7_F5:
    .byte "@1Aeris__",$0A                                           ; B62F
Msg_7_F6:
    .byte "@4What a shock__I\"                                      ; B639
    .byte "didn't know Zack\"                                       ; B64B
    .byte "was from this town.",$0A                                 ; B65C
Msg_7_F7:
    .byte "@1You know him?",$0A                                     ; B670
Msg_7_F8:
    .byte "@4Didn't I tell you?\"                                   ; B680
    .byte "He was my first\"                                        ; B695
    .byte "love.",$0A                                               ; B6A5
Msg_7_F9:
    .byte "@1__",$0A                                                ; B6AB
Msg_7_FA:
    .byte "@4Zack__SOLDIER 1st\"                                    ; B6B0
    .byte "Class.Same as\"                                          ; B6C4
    .byte "Cloud.",$0A                                              ; B6D2
Msg_7_FB:
    .byte "I'm sorry,you don'thave enough gil!",$0A                 ; B6D9
Msg_7_FC:
    .byte "You're a Gold\"                                          ; B6FD
    .byte "Member!Come on in!",$0A                                  ; B70B
Msg_7_FD:
    .byte "@QHa ha ha,boy,what'sthe matter,just\"                   ; B71E
    .byte "enjoy yourself__",$0A                                    ; B743
    .byte $FF,$FF                                                   ; B754
MsgTable_8:
    .word Msg_8_00, Msg_8_01, Msg_8_02, Msg_8_03                    ; B756
    .word Msg_8_04, Msg_8_05, Msg_8_06, Msg_8_05                    ; B75E
    .word Msg_8_08, Msg_8_09, Msg_8_0A, Msg_8_0B                    ; B766
    .word Msg_8_0C, Msg_8_0D, Msg_8_0E, Msg_8_0F                    ; B76E
    .word Msg_8_10, Msg_8_11, Msg_8_12, Msg_8_13                    ; B776
    .word Msg_8_14, Msg_8_15, Msg_8_16, Msg_8_17                    ; B77E
    .word Msg_8_18, Msg_8_19, Msg_8_1A, Msg_8_1B                    ; B786
    .word Msg_8_1C, Msg_8_1D, Msg_8_1E, Msg_8_1F                    ; B78E
    .word Msg_8_20, Msg_8_21, Msg_8_22, Msg_8_23                    ; B796
    .word Msg_8_24, Msg_8_25, Msg_8_26, Msg_8_27                    ; B79E
    .word Msg_8_28, Msg_8_29, Msg_8_2A, Msg_8_2B                    ; B7A6
    .word Msg_8_2C, Msg_8_2D, Msg_8_2E, Msg_8_2F                    ; B7AE
    .word Msg_8_30, Msg_8_31, Msg_8_32, Msg_8_33                    ; B7B6
    .word Msg_8_34, Msg_8_35, Msg_8_36, Msg_8_37                    ; B7BE
    .word Msg_8_38, Msg_8_39, Msg_8_3A, Msg_8_3B                    ; B7C6
    .word Msg_8_3C, Msg_8_3D, Msg_8_3E, Msg_8_3F                    ; B7CE
    .word Msg_8_40, Msg_8_41, Msg_8_42, Msg_8_43                    ; B7D6
    .word Msg_8_44, Msg_8_45, Msg_8_46, Msg_8_47                    ; B7DE
    .word Msg_8_48, Msg_8_49, Msg_8_4A, Msg_8_4B                    ; B7E6
    .word Msg_8_4C, Msg_8_4D, Msg_8_4E, Msg_8_4F                    ; B7EE
    .word Msg_8_50, Msg_8_51, Msg_8_52, Msg_8_53                    ; B7F6
    .word Msg_8_54, Msg_8_55, Msg_8_56, Msg_8_57                    ; B7FE
    .word Msg_8_58, Msg_8_59, Msg_8_5A, Msg_8_5B                    ; B806
    .word Msg_8_5C, Msg_8_5D, Msg_8_5E, Msg_8_5F                    ; B80E
    .word Msg_8_60, Msg_8_61, Msg_8_62, Msg_8_63                    ; B816
    .word Msg_8_64, Msg_8_65, Msg_8_66, Msg_8_67                    ; B81E
    .word Msg_8_68, Msg_8_69, Msg_8_6A, Msg_8_6B                    ; B826
    .word Msg_8_6C, Msg_8_6D, Msg_8_6E, Msg_8_6F                    ; B82E
    .word Msg_8_5C, Msg_8_71, Msg_8_72, Msg_8_73                    ; B836
    .word Msg_8_74, Msg_8_75, Msg_8_76, Msg_8_77                    ; B83E
    .word Msg_8_78, Msg_8_79, Msg_8_7A, Msg_8_7B                    ; B846
    .word Msg_8_7C, Msg_8_7D, Msg_8_7E, Msg_8_7F                    ; B84E
    .word Msg_8_80, Msg_8_81, Msg_8_82, Msg_8_83                    ; B856
    .word Msg_8_84, Msg_8_85, Msg_8_86, Msg_8_4D                    ; B85E
    .word Msg_8_88, Msg_8_89, Msg_8_8A, Msg_8_8B                    ; B866
    .word Msg_8_8C, Msg_8_8D, Msg_8_8E, Msg_8_8F                    ; B86E
    .word Msg_8_90, Msg_8_91, Msg_8_92, Msg_8_93                    ; B876
    .word Msg_8_94, Msg_8_95, Msg_8_96, Msg_8_97                    ; B87E
    .word Msg_8_98, Msg_8_99, Msg_8_9A, Msg_8_9B                    ; B886
    .word Msg_8_9C, Msg_8_9D, Msg_8_9E, $0000                       ; B88E
    .word $0000, Msg_8_A1, Msg_8_A2, Msg_8_A3                       ; B896
    .word Msg_8_A4, Msg_8_A5, Msg_8_A6, Msg_8_A7                    ; B89E
    .word Msg_8_A8, Msg_8_A9, Msg_8_AA, Msg_8_AA+21                 ; B8A6
    .word Msg_8_AC, Msg_8_AC+37, Msg_8_AC+94, Msg_8_AF              ; B8AE
    .word Msg_8_B0, Msg_8_B1, Msg_8_B2, Msg_8_B3                    ; B8B6
    .word Msg_8_B4, Msg_8_B5, Msg_8_B6, Msg_8_B7                    ; B8BE
    .word Msg_8_B8, Msg_8_B9, Msg_8_BA, Msg_8_BB                    ; B8C6
    .word Msg_8_BC, Msg_8_BD, Msg_8_BE, Msg_8_BF                    ; B8CE
    .word Msg_8_C0, Msg_8_C1, Msg_8_C2, Msg_8_C3                    ; B8D6
    .word Msg_8_C4, Msg_8_C5, Msg_8_C6, Msg_8_C7                    ; B8DE
    .word Msg_8_C8, Msg_8_C9, Msg_8_CA, Msg_8_CB                    ; B8E6
    .word Msg_8_CC, Msg_8_CD, Msg_8_CE, Msg_8_CF                    ; B8EE
    .word Msg_8_D0, Msg_8_D1, Msg_8_D2, Msg_8_D3                    ; B8F6
    .word Msg_8_D4, Msg_8_D5, Msg_8_D6, Msg_8_D7                    ; B8FE
    .word Msg_8_4D, Msg_8_D9, Msg_8_DA, Msg_8_DB                    ; B906
    .word Msg_8_D0, Msg_8_DD, Msg_8_DE, Msg_8_DF                    ; B90E
    .word Msg_8_E0, Msg_8_E1, Msg_8_E2, Msg_8_E3                    ; B916
    .word Msg_8_E4, Msg_8_E5, Msg_8_E6, Msg_8_E7                    ; B91E
    .word Msg_8_E8, Msg_8_E9, Msg_8_EA, Msg_8_EB                    ; B926
    .word Msg_8_EC, Msg_8_ED, Msg_8_EE, Msg_8_EF                    ; B92E
    .word Msg_8_F0, Msg_8_F1, Msg_8_F2, Msg_8_F3                    ; B936
    .word Msg_8_F4, Msg_8_F5, Msg_8_F6, Msg_8_F7                    ; B93E
    .word Msg_8_F8, Msg_8_F9, Msg_8_FA, Msg_8_FB                    ; B946
Msg_8_00:
    .byte "@1Strange,there\"                                        ; B94E
    .byte "aren't that many\"                                       ; B95E
    .byte "who make 1st Class,but I've never\"                      ; B96F
    .byte "heard of him.",$0A                                       ; B991
Msg_8_01:
    .byte "@4That's all right.\"                                    ; B99F
    .byte "It's all in the\"                                        ; B9B3
    .byte "past now.I was justworried because I\"                   ; B9C3
    .byte "heard he's been\"                                        ; B9E8
    .byte "missing.",$0A                                            ; B9F8
Msg_8_02:
    .byte "@1Missing?",$0A                                          ; BA01
Msg_8_03:
    .byte "@4I think it was 5\"                                     ; BA0C
    .byte "years ago.He went\"                                      ; BA1F
    .byte "out on a job,and\"                                       ; BA31
    .byte "never came back.He\"                                     ; BA42
    .byte "loved women,a real\"                                     ; BA55
    .byte "lady's man.He\"                                          ; BA68
    .byte "probably found\"                                         ; BA76
    .byte "someone else__",$0A                                      ; BA85
Msg_8_04:
    .byte "@4Hey?What's wrong?",$0A                                 ; BA94
Msg_8_05:
    .byte "@1__",$0A                                                ; BAA8
Msg_8_06:
    .byte "@4Are you__jealous?\"                                    ; BAAD
    .byte "Hmm?Hmm?Are you,\"                                       ; BAC1
    .byte "Cloud?",$0A                                              ; BAD2
Msg_8_08:
    .byte "@4I'm kidding.I'm\"                                      ; BAD9
    .byte "sorry.Let's go,\"                                        ; BAEB
    .byte "Cloud.",$0A                                              ; BAFB
Msg_8_09:
    .byte "@3That sounds just\"                                     ; BB02
    .byte "like you,leaving\"                                       ; BB15
    .byte "town,and saying\"                                        ; BB26
    .byte $22,"I'm joining\"                                        ; BB36
    .byte "SOLDIER!",$22,$0A                                        ; BB43
Msg_8_0A:
    .byte "@1There were a lot ofguys like that backthen.",$0A       ; BB4D
Msg_8_0B:
    .byte "@3You must really be\"                                   ; BB7B
    .byte "something making itin SOLDIER out of agroup like"        ; BB90
    .byte " that.I\"                                                ; BBC0
    .byte "really respect\"                                         ; BBC8
    .byte "you__",$0A                                               ; BBD7
Msg_8_0C:
    .byte "@1I just got lucky.",$0A                                 ; BBDD
Msg_8_0D:
    .byte "@3Don't be so humble!",$0A                               ; BBF1
Msg_8_0E:
    .byte "@5I am home!It is I,\"                                   ; BC07
    .byte "Nanaki!",$0A                                             ; BC1C
Msg_8_0F:
    .byte "Hey,Nanaki!You're\"                                      ; BC24
    .byte "safe!Come on,and\"                                       ; BC36
    .byte "say hello to\"                                           ; BC47
    .byte "Bugenhagen!",$0A                                         ; BC54
Msg_8_10:
    .byte "@1__Nanaki?",$0A                                         ; BC60
Msg_8_11:
    .byte "@4Cosmo__Canyon?I\"                                      ; BC6C
    .byte "wonder if there's\"                                      ; BC7E
    .byte "any relation to theplanet or the\"                       ; BC90
    .byte "Ancients__",$0A                                          ; BCB1
Msg_8_12:
    .byte "@3RedX` seems\"                                          ; BCBC
    .byte "different,doesn't\"                                      ; BCCA
    .byte "he?",$0A                                                 ; BCDC
Msg_8_13:
    .byte "Welcome to Cosmo\"                                       ; BCE0
    .byte "Canyon.Are you\"                                         ; BCF1
    .byte "familiar with this\"                                     ; BD00
    .byte "land?",$0A                                               ; BD13
Msg_8_14:
    .byte "@1No.",$0A                                               ; BD19
Msg_8_15:
    .byte "Let me explain.\"                                        ; BD1F
    .byte "People from all\"                                        ; BD2F
    .byte "over the world\"                                         ; BD3F
    .byte "gather here to seekthe Study of PlanetLife.",$0A         ; BD4E
Msg_8_16:
    .byte "@1Who is Nanaki?",$0A                                    ; BD7A
Msg_8_17:
    .byte "Nanaki is Nanaki.\"                                      ; BD8B
    .byte "That's his name.",$0A                                    ; BD9D
Msg_8_18:
    .byte "Welcome to Cosmo\"                                       ; BDAE
    .byte "Canyon.Make\"                                            ; BDBF
    .byte "yourselves at home.",$0A                                 ; BDCB
Msg_8_19:
    .byte "So this is Cosmo\"                                       ; BDDF
    .byte "Canyon__Quite a\"                                        ; BDF0
    .byte "mysterious place.\"                                      ; BE00
    .byte "Have you come to\"                                       ; BE12
    .byte "seek the Study of\"                                      ; BE23
    .byte "Planet Life?",$0A                                        ; BE35
Msg_8_1A:
    .byte "Yaay!Nanaki!\"                                           ; BE42
    .byte "Nanaki's back!It's\"                                     ; BE4F
    .byte "all thanks to this\"                                     ; BE62
    .byte "flame!This fire is\"                                     ; BE75
    .byte "called Cosmo\"                                           ; BE88
    .byte "Candle.It has\"                                          ; BE95
    .byte "burned for\"                                             ; BEA3
    .byte "generations.It's a\"                                     ; BEAE
    .byte "holy flame that\"                                        ; BEC1
    .byte "protects this\"                                          ; BED1
    .byte "canyon.I heard\"                                         ; BEDF
    .byte "once,It only went\"                                      ; BEEE
    .byte "out once,long ago.\"                                     ; BF00
    .byte "The elders said\"                                        ; BF13
    .byte "something\"                                              ; BF23
    .byte "horrifying\"                                             ; BF2D
    .byte "occurred,but I\"                                         ; BF38
    .byte "really don't know\"                                      ; BF47
    .byte "much about it.",$0A                                      ; BF59
Msg_8_1B:
    .byte "Bugenhagen sealed\"                                      ; BF68
    .byte "this door shut.\"                                        ; BF7A
    .byte "How'd he do that?\"                                      ; BF8A
    .byte "With super glue?",$0A                                    ; BF9C
Msg_8_1C:
    .byte "@5Here is where I\"                                      ; BFAD
    .byte "was__I mean__this\"                                      ; BFBF
    .byte "is my hometown.My\"                                      ; BFD1
    .byte "tribe were\"                                             ; BFE3
    .byte "protectors of thosewho appreciate thisbeautiful "        ; BFEE
    .byte "canyon\"                                                 ; C01E
    .byte "and the Planet.My\"                                      ; C025
    .byte "brave mother foughtand died here,but\"                   ; C037
    .byte "my cowardly father\"                                     ; C05C
    .byte "left her__I am the\"                                     ; C06F
    .byte "last of my race.",$0A                                    ; C082
Msg_8_1D:
    .byte "@1Cowardly father?",$0A                                  ; C093
Msg_8_1E:
    .byte "@5Yes.My father was awastrel.And so the\"                ; C0A6
    .byte "mission I inheritedfrom my ancestors,\"                  ; C0CE
    .byte "is to protect this\"                                     ; C0F4
    .byte "place.My journey\"                                       ; C107
    .byte "ends here.",$0A                                          ; C118
Msg_8_1F:
    .byte "Hey!Nanaki!You're\"                                      ; C123
    .byte "home!",$0A                                               ; C135
Msg_8_20:
    .byte "@5Coming,Grandpa!",$0A                                   ; C13B
Msg_8_21:
    .byte "@3That's perfect.Why\"                                   ; C14D
    .byte "don't we take a\"                                        ; C162
    .byte "break too?We can\"                                       ; C172
    .byte "meet back here in awhile,OK?",$0A                        ; C183
Msg_8_22:
    .byte "@5Cloud,this is my\"                                     ; C1A0
    .byte "grandfather,Bugen.\"                                     ; C1B3
    .byte "He is incredible.Heknows everything.",$0A                ; C1C6
Msg_8_23:
    .byte "@SBugenhagen:Ho Ho\"                                     ; C1EB
    .byte "Hooo.I hear that\"                                       ; C1FE
    .byte "you looked after\"                                       ; C20F
    .byte "Nanaki a bit.Nanakiis still a child\"                    ; C220
    .byte "you see.",$0A                                            ; C244
Msg_8_24:
    .byte "@5Please stop,\"                                         ; C24D
    .byte "grandfather.I'm 48.",$0A                                 ; C25C
Msg_8_25:
    .byte "@SHo Ho Hooo.Nanaki'stribe has\"                         ; C270
    .byte "incredible\"                                             ; C28F
    .byte "longevity.So you\"                                       ; C29A
    .byte "see his 48 years\"                                       ; C2AB
    .byte "would only be\"                                          ; C2BC
    .byte "equivalent to say\"                                      ; C2CA
    .byte "that of a 15 or 16\"                                     ; C2DC
    .byte "years old in human\"                                     ; C2EF
    .byte "reckoning.",$0A                                          ; C302
Msg_8_26:
    .byte "@115 or 16!?",$0A                                        ; C30D
Msg_8_27:
    .byte "@SHe's quiet and verydeep.You thought hewas an a"        ; C31A
    .byte "dult?",$0A                                               ; C34A
Msg_8_28:
    .byte "@5__grandfather.I\"                                      ; C350
    .byte "want to be an\"                                          ; C362
    .byte "adult.I want to\"                                        ; C370
    .byte "grow up to be able\"                                     ; C380
    .byte "to protect you and\"                                     ; C393
    .byte "the village.",$0A                                        ; C3A6
Msg_8_29:
    .byte "@SHo Ho Hooo.No\"                                        ; C3B3
    .byte "Nanaki.You can't\"                                       ; C3C3
    .byte "stand on your own\"                                      ; C3D4
    .byte "yet.To do that now\"                                     ; C3E6
    .byte "would destroy you\"                                      ; C3F9
    .byte "in the long run.",$0A                                    ; C40B
Msg_8_2A:
    .byte "@SLooking up too muchmakes you lose\"                    ; C41C
    .byte "perspective.When\"                                       ; C440
    .byte "it's time for this\"                                     ; C451
    .byte "planet to die,\"                                         ; C464
    .byte "you'll understand\"                                      ; C473
    .byte "that you know\"                                          ; C485
    .byte "absolutely nothing.",$0A                                 ; C493
Msg_8_2B:
    .byte "@1__When the planet\"                                    ; C4A7
    .byte "dies?",$0A                                               ; C4BB
Msg_8_2C:
    .byte "@SHo Ho Hooo.It may\"                                    ; C4C1
    .byte "be tomorrow,or 100\"                                     ; C4D5
    .byte "years from now__Butit's not long off.",$0A               ; C4E8
Msg_8_2D:
    .byte "@1How do you know\"                                      ; C50E
    .byte "this?",$0A                                               ; C520
Msg_8_2E:
    .byte "@SI hear the cries ofthe Planet.",$0A                    ; C526
Msg_8_2F:
    .byte "@1What's that?",$0A                                      ; C547
Msg_8_30:
    .byte "@SThe sound of the\"                                     ; C556
    .byte "stars in the\"                                           ; C569
    .byte "heavens.While this\"                                     ; C576
    .byte "goes on,planets areborn,and die.",$0A                    ; C589
Msg_8_31:
    .byte "@1What was that?",$0A                                    ; C5AA
Msg_8_32:
    .byte "@SHo Ho Hooo.That wasa scream from this\"                ; C5BB
    .byte "planet.Didn't you\"                                      ; C5E3
    .byte "hear it?As if to\"                                       ; C5F5
    .byte "say__I hurt,I\"                                          ; C606
    .byte "suffer__",$0A                                            ; C614
Msg_8_33:
    .byte "@5They have come hereon a journey to\"                   ; C61D
    .byte "save the planet.Whydon't you show themyour appar"        ; C642
    .byte "atus?",$0A                                               ; C672
Msg_8_34:
    .byte "@SI guess it\"                                           ; C678
    .byte "wouldn't hurt,come this way!  ",$0A                      ; C685
Msg_8_35:
    .byte "@SAll workings of\"                                      ; C6A4
    .byte "space are entered\"                                      ; C6B6
    .byte "into this 3D model.Eventually__all\"                     ; C6C8
    .byte "humans die.What\"                                        ; C6EB
    .byte "happens to them\"                                        ; C6FB
    .byte "after they die?The\"                                     ; C70B
    .byte "body decomposes,andreturns to the\"                      ; C71E
    .byte "Planet.That much\"                                       ; C740
    .byte "everyone knows.Whatabout their\"                         ; C751
    .byte "consciousness,theirhearts and their\"                    ; C770
    .byte "souls?The soul too\"                                     ; C794
    .byte "returns to the\"                                         ; C7A7
    .byte "Planet.And not onlythose of humans,buteverything"        ; C7B6
    .byte " on this\"                                               ; C7E6
    .byte "Planet.In fact,all\"                                     ; C7EF
    .byte "living things in\"                                       ; C802
    .byte "the universe,are\"                                       ; C813
    .byte "the same.",$0A                                           ; C824
Msg_8_36:
    .byte "@SThe spirits that\"                                     ; C82E
    .byte "return to the\"                                          ; C841
    .byte "Planet,merge with\"                                      ; C84F
    .byte "one another and\"                                        ; C861
    .byte "roam the Planet.\"                                       ; C871
    .byte "They roam,converge,and divide,becominga swell,ca"        ; C882
    .byte "lled the\"                                               ; C8B2
    .byte "Lifestream.\"                                            ; C8BB
    .byte "Lifestream__In\"                                         ; C8C7
    .byte "other words,a path\"                                     ; C8D6
    .byte "of energy of the\"                                       ; C8E9
    .byte "souls roaming the\"                                      ; C8FA
    .byte "Planet.",$0A                                             ; C90C
Msg_8_37:
    .byte "@SSpirit Energy is a\"                                   ; C914
    .byte "word that you\"                                          ; C929
    .byte "should never\"                                           ; C937
    .byte "forget.A new life__children are\"                        ; C944
    .byte "blessed with Spiritenergy and are\"                      ; C964
    .byte "brought into the\"                                       ; C986
    .byte "world.Then,the timecomes when they dieand once a"        ; C997
    .byte "gain\"                                                   ; C9C7
    .byte "return to the\"                                          ; C9CC
    .byte "Planet__Of course\"                                      ; C9DA
    .byte "there are\"                                              ; C9EC
    .byte "exceptions,but Thisis the way of the\"                   ; C9F6
    .byte "world.",$0A                                              ; CA1B
Msg_8_38:
    .byte "@SSpirit energy\"                                        ; CA22
    .byte "makes all things\"                                       ; CA32
    .byte "Possible.",$0A                                           ; CA43
Msg_8_39:
    .byte "@SNot only living\"                                      ; CA4D
    .byte "things, but also\"                                       ; CA5F
    .byte "allows planets to\"                                      ; CA70
    .byte "be planets. ",$0A                                        ; CA82
Msg_8_3A:
    .byte "@1If the Spirit\"                                        ; CA8F
    .byte "energy is lost,our\"                                     ; CA9F
    .byte "Planet is\"                                              ; CAB2
    .byte "destroyed_?",$0A                                         ; CABC
Msg_8_3B:
    .byte "@SHo Ho Hooo.Spirit\"                                    ; CAC8
    .byte "energy is efficientBECAUSE it exists\"                   ; CADC
    .byte "within nature.When\"                                     ; CB01
    .byte "Spirit energy is\"                                       ; CB14
    .byte "forcefully\"                                             ; CB25
    .byte "extracted,and\"                                          ; CB30
    .byte "manufactured,it\"                                        ; CB3E
    .byte "can't accomplish\"                                       ; CB4E
    .byte "its true purpose.",$0A                                   ; CB5F
Msg_8_3C:
    .byte "@1You're talking\"                                       ; CB71
    .byte "about Mako energy,\"                                     ; CB82
    .byte "right?",$0A                                              ; CB95
Msg_8_3D:
    .byte "@SEveryday Mako\"                                        ; CB9C
    .byte "reactors suck up\"                                       ; CBAC
    .byte "Spirit energy,\"                                         ; CBBD
    .byte "diminishing it.\"                                        ; CBCC
    .byte "Spirit energy gets\"                                     ; CBDC
    .byte "compressed in the\"                                      ; CBEF
    .byte "reactors and\"                                           ; CC01
    .byte "processed into Makoenergy.All living\"                   ; CC0E
    .byte "things are being\"                                       ; CC33
    .byte "used up and thrown\"                                     ; CC44
    .byte "away.In other\"                                          ; CC57
    .byte "words,Mako energy\"                                      ; CC65
    .byte "will only destroy\"                                      ; CC77
    .byte "the Planet__",$0A                                        ; CC89
Msg_8_3E:
    .byte "@SThe story of the\"                                     ; CC96
    .byte "planets__and those\"                                     ; CCA9
    .byte "who lived with\"                                         ; CCBC
    .byte "them__You want to\"                                      ; CCCB
    .byte "know more?Then you\"                                     ; CCDD
    .byte "must listen to the\"                                     ; CCF0
    .byte "words of the\"                                           ; CD03
    .byte "elders.",$0A                                             ; CD10
Msg_8_3F:
    .byte "@4I learned a lot.Theelders taught me\"                  ; CD18
    .byte "many things.About\"                                      ; CD3E
    .byte "the Cetra__And the\"                                     ; CD50
    .byte "Promised Land__\"                                        ; CD63
    .byte "I'm__alone__I'm allalone now__",$0A                      ; CD73
Msg_8_40:
    .byte "@1But I'm__we're herefor you,right?",$0A                 ; CD92
Msg_8_41:
    .byte "@4I know.I know,but__I am the only__\"                   ; CDB6
    .byte "Cetra.",$0A                                              ; CDDB
Msg_8_42:
    .byte "@1Does that mean we\"                                    ; CDE2
    .byte "can't help?",$0A                                         ; CDF6
Msg_8_43:
    .byte "@6I wonder how many\"                                    ; CE02
    .byte "years it's been__\"                                      ; CE16
    .byte "Gosh,it brings backmemories__",$0A                       ; CE28
Msg_8_44:
    .byte "@2Cosmo Canyon__\"                                       ; CE46
    .byte "This's where\"                                           ; CE57
    .byte "AVALANCHE was\"                                          ; CE64
    .byte "born__I promised myguys someday__when\"                  ; CE72
    .byte "we saved the planetfrom the Shinra,\"                    ; CE98
    .byte "that we'd all go toCosmo Canyon and\"                    ; CEBC
    .byte "celebrate__Biggs__\"                                     ; CEE0
    .byte "Wedge__Jessie__Now\"                                     ; CEF3
    .byte "they're all gone__\"                                     ; CF06
    .byte "died for the\"                                           ; CF19
    .byte "planet.Really?To\"                                       ; CF26
    .byte "save the planet?We\"                                     ; CF37
    .byte "all hate the\"                                           ; CF4A
    .byte "Shinra__Do I even\"                                      ; CF57
    .byte "got to go on?Will\"                                      ; CF69
    .byte "they__will they\"                                        ; CF7B
    .byte "ever forgive me?",$0A                                    ; CF8B
Msg_8_45:
    .byte "@2__Right now,I\"                                        ; CF9C
    .byte "really don't know.\"                                     ; CFAC
    .byte "But I know one\"                                         ; CFBF
    .byte "thing.If there's\"                                       ; CFCE
    .byte "anything I can do,\"                                     ; CFDF
    .byte "to save the\"                                            ; CFF2
    .byte "planet__or the\"                                         ; CFFE
    .byte "people livin' on\"                                       ; D00D
    .byte "it__Then I'm gonna\"                                     ; D01E
    .byte "do it!I don't care\"                                     ; D031
    .byte "if it's for justiceor revenge,or\"                       ; D044
    .byte "whatever.I don't\"                                       ; D065
    .byte "care__let'em decidefor 'emselves.",$0A                   ; D076
Msg_8_46:
    .byte "@2Urrgh!I'm gonna do\"                                   ; D098
    .byte "it!Again__Again__\"                                      ; D0AD
    .byte "AVALANCHE's born\"                                       ; D0BF
    .byte "again!",$0A                                              ; D0D0
Msg_8_47:
    .byte "@3Cloud__Bonfires arefunny,aren't they?\"                ; D0D7
    .byte "They make you\"                                          ; D0FF
    .byte "remember all sorts\"                                     ; D10D
    .byte "of things.",$0A                                          ; D120
Msg_8_48:
    .byte "@3You know,Cloud.5\"                                     ; D12B
    .byte "years ago__",$0A                                         ; D13E
Msg_8_49:
    .byte "@1What is it_?",$0A                                      ; D14A
Msg_8_4A:
    .byte "@3It feels like__it\"                                    ; D159
    .byte "feels like you're\"                                      ; D16D
    .byte "going far away__",$0A                                    ; D17F
Msg_8_4B:
    .byte "@3You really,really\"                                    ; D190
    .byte "are__you__right?",$0A                                    ; D1A4
Msg_8_4C:
    .byte "@5__Long ago__When I\"                                   ; D1B5
    .byte "was still very\"                                         ; D1CA
    .byte "small.We were all\"                                      ; D1D9
    .byte "around this flame__",$0A                                 ; D1EB
Msg_8_4D:
    .byte "@1What happened?",$0A                                    ; D1FF
Msg_8_4E:
    .byte "@5It's about my\"                                        ; D210
    .byte "parents.When I talkabout my mother,I\"                   ; D220
    .byte "am full of pride\"                                       ; D245
    .byte "and joy__And that'sfine__But when I\"                    ; D256
    .byte "remember my father,my heart is full ofanger__",$0A       ; D27A
Msg_8_4F:
    .byte "@S__You really can't\"                                   ; D2A8
    .byte "forgive your\"                                           ; D2BD
    .byte "father_?",$0A                                            ; D2CA
Msg_8_50:
    .byte "@5Of course.He__left\"                                   ; D2D3
    .byte "mother for dead.\"                                       ; D2E8
    .byte "When the Gi tribe\"                                      ; D2F9
    .byte "attacked,he ran offby himself,leaving\"                  ; D30B
    .byte "mother and the\"                                         ; D331
    .byte "people of the\"                                          ; D340
    .byte "Canyon!",$0A                                             ; D34E
Msg_8_51:
    .byte "@S__Come,Nanaki.\"                                       ; D356
    .byte "There's something\"                                      ; D367
    .byte "you should see.",$0A                                     ; D379
Msg_8_52:
    .byte "@5_?",$0A                                                ; D389
Msg_8_53:
    .byte "@SThe place may be\"                                     ; D38E
    .byte "dangerous.Cloud.\"                                       ; D3A1
    .byte "Will you and the\"                                       ; D3B2
    .byte "others come with\"                                       ; D3C3
    .byte "us?",$0A                                                 ; D3D4
    .byte $00,$00,$00,$00,$00,$00                                   ; D3D8
Msg_8_54:
    .byte "@SHo Ho Hooo.Are we\"                                    ; D3DE
    .byte "all set?",$0A                                            ; D3F2
Msg_8_55:
    .byte "@SAll right.Come in,\"                                   ; D3FB
    .byte "come in.",$0A                                            ; D410
Msg_8_56:
    .byte "@5Hey?Aren't you\"                                       ; D419
    .byte "going with us,\"                                         ; D42A
    .byte "Grandpa?",$0A                                            ; D439
Msg_8_57:
    .byte "@SWhat are you crazy?It's dangerous in\"                 ; D442
    .byte "there.I told you\"                                       ; D469
    .byte "that!You want an\"                                       ; D47A
    .byte "old man like me\"                                        ; D48B
    .byte "should go first?\"                                       ; D49B
    .byte "I'll be right\"                                          ; D4AC
    .byte "behind you.",$0A                                         ; D4BA
Msg_8_58:
    .byte "@SHo Ho Hooo.\"                                          ; D4C6
    .byte "Everyone's here's aGhost of the Gi\"                     ; D4D4
    .byte "Tribe.Killed in a\"                                      ; D4F7
    .byte "certain battle.",$0A                                     ; D509
Msg_8_59:
    .byte "@5A certain battle_?",$0A                                ; D519
Msg_8_5A:
    .byte "@SThe vengeful\"                                         ; D52E
    .byte "spirits of the Gi\"                                      ; D53D
    .byte "didn't disappear,\"                                      ; D54F
    .byte "and couldn't returnto the Lifestream__We still h"        ; D561
    .byte "ave far\"                                                ; D591
    .byte "to go.Ho Ho Hooo.",$0A                                   ; D599
Msg_8_5B:
    .byte "@SAs you can see,thiscave leads to the\"                 ; D5AB
    .byte "back of Cosmo\"                                          ; D5D2
    .byte "Canyon.The Gi were\"                                     ; D5E0
    .byte "larger then us.If\"                                      ; D5F3
    .byte "they attacked\"                                          ; D605
    .byte "through here,we\"                                        ; D613
    .byte "wouldn't have stooda chance.",$0A                        ; D623
Msg_8_5C:
    .byte "@5__",$0A                                                ; D640
Msg_8_5D:
    .byte "@SLet's move on.",$0A                                    ; D645
Msg_8_5E:
    .byte "@SThis warrior went\"                                    ; D656
    .byte "through the cave\"                                       ; D66A
    .byte "all alone.Fighting\"                                     ; D67B
    .byte "attackers one afteranother__",$0A                        ; D68E
Msg_8_5F:
    .byte "@5Grandpa__That\"                                        ; D6AB
    .byte "warrior__",$0A                                           ; D6BB
Msg_8_60:
    .byte "@SHo Ho Hooo.We're\"                                     ; D6C5
    .byte "almost there.",$0A                                       ; D6D8
Msg_8_61:
    .byte "@SWhat's this_?",$0A                                     ; D6E6
Msg_8_62:
    .byte "@5Grandpa_?",$0A                                         ; D6F6
Msg_8_63:
    .byte "@SAfter death__The\"                                     ; D702
    .byte "ghosts of the Gi__\"                                     ; D715
    .byte "Like stagnant air__This can't be!",$0A                   ; D728
Msg_8_64:
    .byte "@SThank you,Cloud.\"                                     ; D74A
    .byte "Because of you,we\"                                      ; D75D
    .byte "survived.Nanaki,youhave grown strong,\"                  ; D76F
    .byte "too.",$0A                                                ; D795
Msg_8_65:
    .byte "@5__Oh yeah?",$0A                                        ; D79A
Msg_8_66:
    .byte "@SNow I know that it\"                                   ; D7A7
    .byte "wasn't a mistake\"                                       ; D7BC
    .byte "bringing you here__Come,I have\"                         ; D7CD
    .byte "something I want toshow you.Right overhere.",$0A         ; D7EC
Msg_8_67:
    .byte "@5This is__",$0A                                         ; D818
Msg_8_68:
    .byte "@S__The warrior who\"                                    ; D824
    .byte "fought against the\"                                     ; D838
    .byte "Gi.He kept them\"                                        ; D84B
    .byte "from taking even\"                                       ; D85B
    .byte "one step into CosmoCanyon.But he was\"                   ; D86C
    .byte "never able to\"                                          ; D891
    .byte "return to town__",$0A                                    ; D89F
Msg_8_69:
    .byte "@SLook,Nanaki.Look atyour father,at the\"                ; D8B0
    .byte "warrior,Seto.",$0A                                       ; D8D8
Msg_8_6A:
    .byte "@5__That's__That's__\"                                   ; D8E6
    .byte "Seto?",$0A                                               ; D8FB
Msg_8_6B:
    .byte "@SSeto continued to\"                                    ; D901
    .byte "fight the Gi tribe\"                                     ; D915
    .byte "here__To protect\"                                       ; D928
    .byte "this Canyon.Even\"                                       ; D939
    .byte "after the Gi's\"                                         ; D94A
    .byte "poisonous arrows\"                                       ; D959
    .byte "turned his body to\"                                     ; D96A
    .byte "stone__Even after\"                                      ; D97D
    .byte "they all ran away__Seto,continues to\"                   ; D98F
    .byte "protect us.And he\"                                      ; D9B4
    .byte "continues to\"                                           ; D9C6
    .byte "protect us,even\"                                        ; D9D3
    .byte "now.",$0A                                                ; D9E3
Msg_8_6C:
    .byte "@5Even now__",$0A                                        ; D9E8
Msg_8_6D:
    .byte "@SYou thought that hewas a coward and\"                  ; D9F5
    .byte "ran away.But he,\"                                       ; DA1B
    .byte "alone risked his\"                                       ; DA2C
    .byte "life to protect\"                                        ; DA3D
    .byte "Cosmo Canyon.That\"                                      ; DA4D
    .byte "is your father,\"                                        ; DA5F
    .byte "Seto.",$0A                                               ; DA6F
Msg_8_6E:
    .byte "@5That__that is Seto?_!?Did mother know?",$0A            ; DA75
Msg_8_6F:
    .byte "@SHo Ho Hooo__She\"                                      ; DA9E
    .byte "knew.The 2 of them\"                                     ; DAB0
    .byte "made me promise to\"                                     ; DAC3
    .byte "keep this cave\"                                         ; DAD6
    .byte "shut.They asked me\"                                     ; DAE5
    .byte "to seal it myself\"                                      ; DAF8
    .byte "and not to tell a\"                                      ; DB0A
    .byte "soul.They said we\"                                      ; DB1C
    .byte "should forget aboutthis cave.",$0A                       ; DB2E
Msg_8_71:
    .byte "@SCloud__Would you\"                                     ; DB4C
    .byte "mind leaving the\"                                       ; DB5F
    .byte "two of us alone?",$0A                                    ; DB70
Msg_8_72:
    .byte "@SNanaki,I want you\"                                    ; DB81
    .byte "to continue your\"                                       ; DB95
    .byte "journey with Cloud\"                                     ; DBA6
    .byte "and the others.",$0A                                     ; DBB9
Msg_8_73:
    .byte "@5Grandpa!?",$0A                                         ; DBC9
Msg_8_74:
    .byte "@SListen,Nanaki.Cloudsays they are\"                     ; DBD5
    .byte "trying to save the\"                                     ; DBF8
    .byte "planet.Honestly,I\"                                      ; DC0B
    .byte "don't think it can\"                                     ; DC1D
    .byte "be done.For even ifthey stop every\"                     ; DC30
    .byte "reactor on the\"                                         ; DC53
    .byte "planet,it's only\"                                       ; DC62
    .byte "going to postpone\"                                      ; DC73
    .byte "the inevitable.Evenif they stop\"                        ; DC85
    .byte "Sephiroth,\"                                             ; DCA5
    .byte "everything will\"                                        ; DCB0
    .byte "perish.",$0A                                             ; DCC0
Msg_8_75:
    .byte "@SBut__,Nanaki.I've\"                                    ; DCC8
    .byte "been thinking\"                                          ; DCDC
    .byte "lately.I've been\"                                       ; DCEA
    .byte "thinking if there\"                                      ; DCFB
    .byte "was anything WE\"                                        ; DD0D
    .byte "could do.As a part\"                                     ; DD1D
    .byte "of the planet,\"                                         ; DD30
    .byte "something to help aplanet already in\"                   ; DD3F
    .byte "misery__No matter\"                                      ; DD64
    .byte "what happens,isn't\"                                     ; DD76
    .byte "it important to\"                                        ; DD89
    .byte "try?Am I just\"                                          ; DD99
    .byte "wishing against\"                                        ; DDA7
    .byte "fate?",$0A                                               ; DDB7
Msg_8_76:
    .byte "@SI am too old to do\"                                   ; DDBD
    .byte "anything about it__This year,I'll be\"                   ; DDD2
    .byte "130.Ho Ho Hooo.",$0A                                     ; DDF7
Msg_8_77:
    .byte "@SThat is why,Nanaki,you must go with\"                  ; DE07
    .byte "them!For my sake.",$0A                                   ; DE2D
Msg_8_78:
    .byte "@5Grandpa__",$0A                                         ; DE3F
Msg_8_79:
    .byte "@SI wanted to show\"                                     ; DE4B
    .byte "you your real\"                                          ; DE5E
    .byte "father before you\"                                      ; DE6C
    .byte "left__I'm so glad\"                                      ; DE7E
    .byte "that you came back\"                                     ; DE90
    .byte "while I was still\"                                      ; DEA3
    .byte "alive to show you.",$0A                                  ; DEB5
Msg_8_7A:
    .byte "@5Grandpa__don't talklike that.I don't\"                 ; DEC8
    .byte "want to think of\"                                       ; DEEF
    .byte "life__without you__",$0A                                 ; DF00
Msg_8_7B:
    .byte "@SHo Ho Hooo.Well,\"                                     ; DF14
    .byte "I've had a long\"                                        ; DF27
    .byte "life.",$0A                                               ; DF37
Msg_8_7C:
    .byte "@5Grandpa!You must\"                                     ; DF3D
    .byte "live!I'll see to\"                                       ; DF50
    .byte "it.I'll see to\"                                         ; DF61
    .byte "what's happening tothe planet.And I'llcome back "        ; DF70
    .byte "to tell\"                                                ; DFA0
    .byte "you.",$0A                                                ; DFA8
Msg_8_7D:
    .byte "@SNanaki__",$0A                                          ; DFAD
Msg_8_7E:
    .byte "@5I am Nanaki of\"                                       ; DFB8
    .byte "Cosmo Canyon!The\"                                       ; DFC9
    .byte "son of the warrior,Seto!I'll come backa warrior "        ; DFDA
    .byte "true to\"                                                ; E00A
    .byte "that noble name!So\"                                     ; E012
    .byte "please,Grandpa__",$0A                                    ; E025
Msg_8_7F:
    .byte "@SThat's__Seto's__\"                                     ; E036
    .byte "Seto__",$0A                                              ; E049
Msg_8_80:
    .byte "@5Seto__Fa__Father__",$0A                                ; E050
Msg_8_81:
    .byte "@1Shall we get going?",$0A                               ; E065
Msg_8_82:
    .byte "@4So this is it,\"                                       ; E07B
    .byte "RedX`__",$0A                                             ; E08C
Msg_8_83:
    .byte "@2That's just the wayit goes__You came\"                 ; E094
    .byte "in handy at times__",$0A                                 ; E0BB
Msg_8_84:
    .byte "@5Wait for me!I'm\"                                      ; E0CF
    .byte "coming too!",$0A                                         ; E0E1
Msg_8_85:
    .byte "@1Mmm?",$0A                                              ; E0ED
Msg_8_86:
    .byte "@SCloud.Please look\"                                    ; E0F4
    .byte "after Nanaki.",$0A                                       ; E108
Msg_8_88:
    .byte "@5I think I grew up alittle.That's what\"                ; E116
    .byte "happened!",$0A                                           ; E13E
Msg_8_89:
    .byte "RedX` joins you.",$0A                                    ; E148
Msg_8_8A:
    .byte "@3What_!",$0A                                            ; E159
Msg_8_8B:
    .byte "@3This was all\"                                         ; E162
    .byte "supposed to be\"                                         ; E171
    .byte "burnt down,right?",$0A                                   ; E180
Msg_8_8C:
    .byte "@1I thought so.",$0A                                     ; E192
Msg_8_8D:
    .byte "@3Then why_?My house\"                                   ; E1A2
    .byte "is still there\"                                         ; E1B7
    .byte "too__",$0A                                               ; E1C6
Msg_8_8E:
    .byte "@3__something's\"                                        ; E1CC
    .byte "strange?",$0A                                            ; E1DC
Msg_8_8F:
    .byte "@1I'm not lying!",$0A                                    ; E1E5
Msg_8_90:
    .byte "@1I remember__the\"                                      ; E1F6
    .byte "intense heat of theflames__",$0A                         ; E208
Msg_8_91:
    .byte "@1This town was\"                                        ; E224
    .byte "supposed to have\"                                       ; E234
    .byte "burnt down 5 years\"                                     ; E245
    .byte "ago.What the hell\"                                      ; E258
    .byte "is going on?",$0A                                        ; E26A
Msg_8_92:
    .byte "Sir,don't say such\"                                     ; E277
    .byte "awful things.I was\"                                     ; E28A
    .byte "born and raised in\"                                     ; E29D
    .byte "this town.What you\"                                     ; E2B0
    .byte "say never happened.",$0A                                 ; E2C3
Msg_8_93:
    .byte "@1You're lying__",$0A                                    ; E2D7
Msg_8_94:
    .byte "EXCUSE ME__That's\"                                      ; E2E8
    .byte "so rude__If you're\"                                     ; E2FA
    .byte "going to talk like\"                                     ; E30D
    .byte "that to me,I'm\"                                         ; E320
    .byte "going to have to\"                                       ; E32F
    .byte "ask you to leave.",$0A                                   ; E340
Msg_8_95:
    .byte "Nice town,huh?We'vebeen in business\"                    ; E352
    .byte "here for a long\"                                        ; E376
    .byte "time__",$0A                                              ; E386
Msg_8_96:
    .byte "@1__You're lying.",$0A                                   ; E38D
Msg_8_97:
    .byte "Do you have\"                                            ; E39F
    .byte "anything to do withthis town?",$0A                       ; E3AB
Msg_8_98:
    .byte "@1How about bein'\"                                      ; E3C9
    .byte "born and raised\"                                        ; E3DB
    .byte "here?",$0A                                               ; E3EB
Msg_8_99:
    .byte "@1I was here until I\"                                   ; E3F1
    .byte "was 14 and I don't\"                                     ; E406
    .byte "remember you.",$0A                                       ; E419
Msg_8_9A:
    .byte "It's not nice to\"                                       ; E427
    .byte "lie!",$0A                                                ; E438
Msg_8_9B:
    .byte "@1A man in a black\"                                     ; E43D
    .byte "cape!?",$0A                                              ; E450
Msg_8_9C:
    .byte "Can__you__hear?\"                                        ; E457
    .byte "The__voice__of__Se__phi__ro__th__\"                      ; E467
    .byte "The_Great_Seph__iroth__is__near\"                        ; E489
    .byte "The mansion__he's__calling__Sephiroth__is__calli"        ; E4A9
    .byte "ng\"                                                     ; E4D9
    .byte "__Urrrrrrgh__",$0A                                       ; E4DC
Msg_8_9D:
    .byte "@1The mansion__ShinraMansion? ",$0A                      ; E4EA
Msg_8_9E:
    .byte "Must__go.\"                                              ; E509
    .byte "Re__un__ion",$0A                                         ; E513
Msg_8_A1:
    .byte "@1Sephiroth!",$0A                                        ; E51F
Msg_8_A2:
    .byte "@<Being here brings\"                                    ; E52C
    .byte "back memories.Are\"                                      ; E540
    .byte "you going to\"                                           ; E552
    .byte "participate in the\"                                     ; E55F
    .byte "Reunion?",$0A                                            ; E572
Msg_8_A3:
    .byte "@1I don't even know\"                                    ; E57B
    .byte "what a Reunion is!",$0A                                  ; E58F
Msg_8_A4:
    .byte "@<Jenova will be at\"                                    ; E5A2
    .byte "the Reunion.Jenova\"                                     ; E5B6
    .byte "will rejoin the\"                                        ; E5C9
    .byte "Reunion becoming a\"                                     ; E5D9
    .byte "calamity from the\"                                      ; E5EC
    .byte "skies.",$0A                                              ; E5FE
Msg_8_A5:
    .byte "@1Jenova,a calamity\"                                    ; E605
    .byte "from the skies?You\"                                     ; E619
    .byte "mean she wasn't an\"                                     ; E62C
    .byte "Ancient!?",$0A                                           ; E63F
Msg_8_A6:
    .byte "@<__I see.I don't\"                                      ; E649
    .byte "think you have the\"                                     ; E65B
    .byte "right to\"                                               ; E66E
    .byte "participate.I will\"                                     ; E677
    .byte "go north past Mt.\"                                      ; E68A
    .byte "Nibel.If you wish\"                                      ; E69C
    .byte "to find out__then\"                                      ; E6AE
    .byte "follow__",$0A                                            ; E6C0
Msg_8_A7:
    .byte "@1__Reunion?Calamity\"                                   ; E6C9
    .byte "from the skies?",$0A                                     ; E6DE
Msg_8_A8:
    .byte "@1What's that_!?",$0A                                    ; E6EE
Msg_8_A9:
    .byte "@1A rusty old\"                                          ; E6FF
    .byte "rocket__Wonder whatthey'd make\"                         ; E70D
    .byte "something that hugefor?",$0A                             ; E72C
Msg_8_AA:
    .byte "000000000000000000000The Captain was a\"                 ; E744
    .byte "pilot when Shinra\"                                      ; E76B
    .byte "was still\"                                              ; E77D
    .byte "interested in theirSpace Program.He\"                    ; E787
    .byte "was going to be theworld's first\"                       ; E7AB
    .byte "astronaut,but therewas an accident__\"                   ; E7CC
    .byte "Ever since then,\"                                       ; E7F1
    .byte "he's been wasting\"                                      ; E802
    .byte "his life away here\"                                     ; E814
    .byte "dreaming about\"                                         ; E827
    .byte "going into outer\"                                       ; E836
    .byte "space.",$0A                                              ; E847
Msg_8_AC:
    .byte "000000000000000000000000000000000000000000000000"        ; E84E
    .byte "0000000000000000000000000000000000000000000000Ev"        ; E87E
    .byte "eryone in this\"                                         ; E8AE
    .byte "town was a mechanicback when they wereplanning t"        ; E8BD
    .byte "o launch\"                                               ; E8ED
    .byte "the rocket.",$0A                                         ; E8F6
Msg_8_AF:
    .byte "That rusted old\"                                        ; E902
    .byte "rocket is all that\"                                     ; E912
    .byte "remains of the\"                                         ; E925
    .byte "Shinra's Space\"                                         ; E934
    .byte "Program.",$0A                                            ; E943
Msg_8_B0:
    .byte "This used to be a\"                                      ; E94C
    .byte "Shinra base where\"                                      ; E95E
    .byte "they used to launchrockets.",$0A                         ; E970
Msg_8_B1:
    .byte "You saw the leaningrocket,right?That'sShinra #26"        ; E98C
    .byte ".It nevergot off the ground\"                            ; E9BC
    .byte "though.",$0A                                             ; E9D8
Msg_8_B2:
    .byte "Did you meet the\"                                       ; E9E0
    .byte "Captain already?\"                                       ; E9F1
    .byte "He's really the\"                                        ; EA02
    .byte "town's\"                                                 ; EA12
    .byte "representative,so\"                                      ; EA19
    .byte "you should really\"                                      ; EA2B
    .byte "talk with him.",$0A                                      ; EA3D
Msg_8_B3:
    .byte "@1There's a Shinra\"                                     ; EA4C
    .byte "logo on it.Tiny\"                                        ; EA5F
    .byte "Bronco__This is\"                                        ; EA6F
    .byte "cool.",$0A                                               ; EA7F
Msg_8_B4:
    .byte "@3Let's take it!OK,\"                                    ; EA85
    .byte "Cloud!",$0A                                              ; EA99
Msg_8_B5:
    .byte "Um__may I help you?",$0A                                 ; EAA0
Msg_8_B6:
    .byte "@1No__We're just\"                                       ; EAB4
    .byte "looking at it.",$0A                                      ; EAC5
Msg_8_B7:
    .byte "If you would like\"                                      ; EAD4
    .byte "to use it,please\"                                       ; EAE6
    .byte "ask the Captain.TheCaptain should be\"                   ; EAF7
    .byte "in the Rocket.I'm\"                                      ; EB1C
    .byte "Shera.And what are\"                                     ; EB2E
    .byte "your names?",$0A                                         ; EB41
Msg_8_B8:
    .byte "@1I'm Cloud.",$0A                                        ; EB4D
Msg_8_B9:
    .byte "@5I'm RedX`.",$0A                                        ; EB5A
Msg_8_BA:
    .byte "@3Tifa.Nice to meet\"                                    ; EB67
    .byte "you.",$0A                                                ; EB7B
Msg_8_BB:
    .byte "Shera:Hmm__So\"                                          ; EB80
    .byte "you're not with theShinra.I thought\"                    ; EB8E
    .byte "the approval for\"                                       ; EBB2
    .byte "the reopening of\"                                       ; EBC3
    .byte "the Space Program\"                                      ; EBD4
    .byte "came.",$0A                                               ; EBE6
Msg_8_BC:
    .byte "@1_!?",$0A                                               ; EBEC
Msg_8_BD:
    .byte "Pres.Rufus is\"                                          ; EBF2
    .byte "scheduled to come\"                                      ; EC00
    .byte "here.The Captain's\"                                     ; EC12
    .byte "been so restless\"                                       ; EC25
    .byte "all morning.",$0A                                        ; EC36
Msg_8_BE:
    .byte "@1Rufus!?",$0A                                           ; EC43
Msg_8_BF:
    .byte "@7What're you guys\"                                     ; EC4D
    .byte "doin' here?",$0A                                         ; EC60
Msg_8_C0:
    .byte "@1We heard the\"                                         ; EC6C
    .byte "Captain was here.",$0A                                   ; EC7B
Msg_8_C1:
    .byte "@7Captain?I'm the\"                                      ; EC8D
    .byte "Captain!The name's\"                                     ; EC9F
    .byte "Cid.Everyone calls\"                                     ; ECB2
    .byte "me Captain,though.\"                                     ; ECC5
    .byte "What d'ya want?",$0A                                     ; ECD8
Msg_8_C2:
    .byte "@1Tell me about this\"                                   ; ECE8
    .byte "rocket.",$0A                                             ; ECFD
Msg_8_C3:
    .byte "@7Cid:Wow!Not bad fora kid.Alright then,I'll exp"        ; ED05
    .byte "lain it to\"                                             ; ED35
    .byte "you.",$0A                                                ; ED40
Msg_8_C4:
    .byte "@7You know Shinra\"                                      ; ED45
    .byte "developed a lot of\"                                     ; ED57
    .byte "technological\"                                          ; ED6A
    .byte "gadgets during the\"                                     ; ED78
    .byte "meaningless war,\"                                       ; ED8B
    .byte "right?Now it's a\"                                       ; ED9C
    .byte "Mako company,but inthe old days it wasa weapons\"        ; EDAD
    .byte "manufacturer.",$0A                                       ; EDDD
Msg_8_C5:
    .byte "@7Well,they came up\"                                    ; EDEB
    .byte "with a Rocket\"                                          ; EDFF
    .byte "Engine.There was somuch experiment\"                     ; EE0D
    .byte "about the thought\"                                      ; EE30
    .byte "of going into outerspace.Our dreams\"                    ; EE42
    .byte "got bigger and\"                                         ; EE66
    .byte "bigger.They put a\"                                      ; EE75
    .byte "major budget into\"                                      ; EE87
    .byte "it!Finally,they\"                                        ; EE99
    .byte "completed Shinra\"                                       ; EEA9
    .byte "#26.They chose the\"                                     ; EEBA
    .byte "best pilot in\"                                          ; EECD
    .byte "Shinra__no,in the\"                                      ; EEDB
    .byte "world__me.I mean,\"                                      ; EEED
    .byte "come on.",$0A                                            ; EEFF
Msg_8_C6:
    .byte "@7And finally we get\"                                   ; EF08
    .byte "to the day of the\"                                      ; EF1D
    .byte "launch.Everything\"                                      ; EF2F
    .byte "was goin' well__",$0A                                    ; EF41
Msg_8_C7:
    .byte "@7But,because of thatdumb-ass Shera,the\"                ; EF52
    .byte "launch got messed\"                                      ; EF7A
    .byte "up.That's why they\"                                     ; EF8C
    .byte "become so anal!",$0A                                     ; EF9F
Msg_8_C8:
    .byte "@7And so,Shinra nixedtheir outer space\"                 ; EFAF
    .byte "exploration plans.\"                                     ; EFD6
    .byte "After they told me\"                                     ; EFE9
    .byte "how the future was\"                                     ; EFFC
    .byte "Space Exploration\"                                      ; F00F
    .byte "and got my damn\"                                        ; F021
    .byte "hopes up__DAMN\"                                         ; F031
    .byte "THEM!",$0A                                               ; F040
Msg_8_C9:
    .byte "@7Then,it was all\"                                      ; F046
    .byte "over once they\"                                         ; F058
    .byte "found out Mako\"                                         ; F067
    .byte "energy was\"                                             ; F076
    .byte "profitable.They\"                                        ; F081
    .byte "didn't even so muchas look at space\"                    ; F091
    .byte "exploration.Money,\"                                     ; F0B5
    .byte "moola,dinero!My\"                                        ; F0C8
    .byte "dream was just a\"                                       ; F0D8
    .byte "financial number\"                                       ; F0E9
    .byte "for them!Look at\"                                       ; F0FA
    .byte "this rusted Rocket.I was supposed to\"                   ; F10B
    .byte "be the first man inspace with this.",$0A                 ; F130
Msg_8_CA:
    .byte "@7Everyday,it tilts alittle bit more.At\"                ; F154
    .byte "this rate,I don't\"                                      ; F17C
    .byte "know which will\"                                        ; F18E
    .byte "come first,this\"                                        ; F19E
    .byte "thing falling down\"                                     ; F1AE
    .byte "or me gettin' outtahere.",$0A                            ; F1C1
Msg_8_CB:
    .byte "@7My last hope is to\"                                   ; F1DA
    .byte "talk to the\"                                            ; F1EF
    .byte "President__",$0A                                         ; F1FB
Msg_8_CC:
    .byte "Excuse me__Cloud?\"                                      ; F207
    .byte "Did the Captain sayanything?",$0A                        ; F219
Msg_8_CD:
    .byte "@1Nope__",$0A                                            ; F236
Msg_8_CE:
    .byte "Oh_?",$0A                                                ; F23F
Msg_8_CF:
    .byte "@7^%$#!Shera.What areyou blind!?We got\"                 ; F244
    .byte "guest!GET SOME TEA!^%$#!",$0A                            ; F26B
Msg_8_D0:
    .byte "I__I'm sorry.",$0A                                       ; F284
Msg_8_D1:
    .byte "@1Really,don't mind\"                                    ; F292
    .byte "us.",$0A                                                 ; F2A6
Msg_8_D2:
    .byte "@7Shut up!Sit your\"                                     ; F2AA
    .byte "ass down in that\"                                       ; F2BD
    .byte "chair and drink yougoddamn TEA!Arggh!\"                  ; F2CE
    .byte "DAMN,I'm pissed!\"                                       ; F2F4
    .byte "Shera!I'll be in\"                                       ; F305
    .byte "the backyard tunin'up Tiny Bronco!AN'\"                  ; F316
    .byte "make sure to serve\"                                     ; F33C
    .byte "them some tea!All\"                                      ; F34F
    .byte "right?",$0A                                              ; F361
Msg_8_D3:
    .byte "@4Sheesh_!What bad\"                                     ; F368
    .byte "manners!",$0A                                            ; F37B
Msg_8_D4:
    .byte "@1Sorry.It's our\"                                       ; F384
    .byte "fault.",$0A                                              ; F395
Msg_8_D5:
    .byte "No,no.He's always\"                                      ; F39C
    .byte "like this.",$0A                                          ; F3AE
Msg_8_D6:
    .byte "@1Is it always like\"                                    ; F3B9
    .byte "this_?Why is Cid sohard on you?",$0A                     ; F3CD
Msg_8_D7:
    .byte "No__It's because ofmy stupid mistake.Iwas the on"        ; F3ED
    .byte "e who\"                                                  ; F41D
    .byte "destroyed his\"                                          ; F423
    .byte "dream__",$0A                                             ; F431
Msg_8_D9:
    .byte "After that,the\"                                         ; F439
    .byte "Space Program was\"                                      ; F448
    .byte "cut back and launchwas canceled.It's\"                   ; F45A
    .byte "my fault his dream\"                                     ; F47F
    .byte "was destroyed__",$0A                                     ; F492
    .res 75, $30                                                    ; F4A2
Msg_8_DA:
    .byte "That's why__it's\"                                       ; F4ED
    .byte "all right.I don't\"                                      ; F4FE
    .byte "care what the\"                                          ; F510
    .byte "Captain says,I'll\"                                      ; F51E
    .byte "live my life for\"                                       ; F530
    .byte "him.",$0A                                                ; F541
Msg_8_DB:
    .byte "@7Shera!You still\"                                      ; F546
    .byte "haven't served 'em\"                                     ; F558
    .byte "tea!",$0A                                                ; F56B
Msg_8_DD:
    .byte "@7Hurry up and sit\"                                     ; F570
    .byte "down!Or ain't my\"                                       ; F583
    .byte "hospitality good\"                                       ; F594
    .byte "enough for you!?",$0A                                    ; F5A5
Msg_8_DE:
    .byte "@7They're late__Whereis Rufus_?",$0A                     ; F5B6
    .byte $FF,$FF                                                   ; F5D6
Msg_8_DF:
    .byte "Hey-HEY!Long time\"                                      ; F5D8
    .byte "no see!So Cid,how\"                                      ; F5EA
    .byte "ya been?",$0A                                            ; F5FC
Msg_8_E0:
    .byte "@7Well,if it ain't\"                                     ; F605
    .byte "fat man ,Palmer.Howlong were you\"                       ; F618
    .byte "figurin' on keepin'me waitin'!?So?",$0A                  ; F639
Msg_8_E1:
    .byte "@7When's the Space\"                                     ; F65C
    .byte "Program gonna startup again?",$0A                        ; F66F
    .byte $FF,$FF                                                   ; F68C
Msg_8_E2:
    .byte "Hey-hey!I don't\"                                        ; F68E
    .byte "know the\"                                               ; F69E
    .byte "President's\"                                            ; F6A7
    .byte "outside,so why\"                                         ; F6B3
    .byte "don't you ask him?",$0A                                  ; F6C2
Msg_8_E3:
    .byte "@7^$#&!Good for\"                                        ; F6D5
    .byte "nothing,fat $#&@!",$0A                                   ; F6E5
    .byte $FF,$FF                                                   ; F6F7
Msg_8_E4:
    .byte "Don't say fat!",$0A                                      ; F6F9
    .byte $FF,$FF                                                   ; F708
Msg_8_E5:
    .byte "Hey-hey!Tea!Can I\"                                      ; F70A
    .byte "have some too?With\"                                     ; F71C
    .byte "lotsa sugar and\"                                        ; F72F
    .byte "honey and__oh yeah,don't forget the\"                    ; F73F
    .byte "lard!",$0A                                               ; F763
Msg_8_E6:
    .byte "@>I want to borrow\"                                     ; F769
    .byte "the Tiny Bronco.\"                                       ; F77C
    .byte "We're going after\"                                      ; F78D
    .byte "Sephiroth.But seemslike we've been\"                     ; F79F
    .byte "going in the wrong\"                                     ; F7C2
    .byte "direction.But now,\"                                     ; F7D5
    .byte "we think we know\"                                       ; F7E8
    .byte "where he's headed.\"                                     ; F7F9
    .byte "But,we have to\"                                         ; F80C
    .byte "cross the ocean.\"                                       ; F81B
    .byte "That's why we want\"                                     ; F82C
    .byte "your plane__",$0A                                        ; F83F
Msg_8_E7:
    .byte "@7$*#&!First the\"                                       ; F84C
    .byte "Airship,then the\"                                       ; F85D
    .byte "Rocket,and now,the\"                                     ; F86E
    .byte "Tiny Bronco.Shinra\"                                     ; F881
    .byte "took outer space\"                                       ; F894
    .byte "away from me and\"                                       ; F8A5
    .byte "now you want to\"                                        ; F8B6
    .byte "take the sky away\"                                      ; F8C6
    .byte "from me too!?",$0A                                       ; F8D8
Msg_8_E8:
    .byte "@>Oh my__You seem to\"                                   ; F8E6
    .byte "forget it was\"                                          ; F8FB
    .byte "because of Shinra,\"                                     ; F909
    .byte "Inc that you were\"                                      ; F91C
    .byte "able to fly in the\"                                     ; F92E
    .byte "first place.",$0A                                        ; F941
Msg_8_E9:
    .byte "@7What!?",$0A                                            ; F94E
Msg_8_EA:
    .byte "Uh,excuse me__",$0A                                      ; F957
Msg_8_EB:
    .byte "This way__",$0A                                          ; F966
Msg_8_EC:
    .byte "You wanted to use\"                                      ; F971
    .byte "the Tiny Bronco,\"                                       ; F983
    .byte "right?",$0A                                              ; F994
Msg_8_ED:
    .byte "I believe Palmer's\"                                     ; F99B
    .byte "going to take it.\"                                      ; F9AE
    .byte "Why don't you talk\"                                     ; F9C0
    .byte "to him?",$0A                                             ; F9D3
    .byte $FF,$FF                                                   ; F9DB
Msg_8_EE:
    .byte "Hmm__Why do I have\"                                     ; F9DD
    .byte "to do this_?I'm thehead of the Space\"                   ; F9F0
    .byte "Program__",$0A                                           ; FA15
Msg_8_EF:
    .byte "@1We'll be takin'\"                                      ; FA1F
    .byte "that Tiny Bronco.",$0A                                   ; FA31
    .byte $FF,$FF                                                   ; FA43
Msg_8_F0:
    .byte "I've seen you\"                                          ; FA45
    .byte "somewhere before__",$0A                                  ; FA53
    .byte $FF,$FF                                                   ; FA66
Msg_8_F1:
    .byte "I know!The Shinra\"                                      ; FA68
    .byte "building!When the\"                                      ; FA7A
    .byte "President was\"                                          ; FA8C
    .byte "killed!Ullp!Se__\"                                       ; FA9A
    .byte "se__security!",$0A                                       ; FAAB
Msg_8_F2:
    .byte "@3It's not going to\"                                    ; FAB9
    .byte "stop!",$0A                                               ; FACD
Msg_8_F3:
    .byte "@1Forget it!Get in?",$0A                                 ; FAD3
Msg_8_F4:
    .byte "@7Shit!The tail's\"                                      ; FAE7
    .byte "been hit!",$0A                                           ; FAF9
Msg_8_F5:
    .byte "@1Emergency landing__",$0A                               ; FB03
Msg_8_F6:
    .byte "@7This's gonna be a\"                                    ; FB19
    .byte "big splash!Hold on\"                                     ; FB2D
    .byte "to your drawers,an'don't piss in 'em!",$0A               ; FB40
Msg_8_F7:
    .byte "@7She won't fly\"                                        ; FB66
    .byte "anymore.",$0A                                            ; FB76
Msg_8_F8:
    .byte "@1Can't we use it as\"                                   ; FB7F
    .byte "a boat?",$0A                                             ; FB94
Msg_8_F9:
    .byte "@7$#&%!Do whatever\"                                     ; FB9C
    .byte "you want!",$0A                                           ; FBAF
Msg_8_FA:
    .byte "@1Cid,what are you\"                                     ; FBB9
    .byte "going to do now?",$0A                                    ; FBCC
Msg_8_FB:
    .byte "Young man,you've\"                                       ; FBDD
    .byte "come into my home,\"                                     ; FBEE
    .byte "what's the matter?",$0A                                  ; FC01
    .byte $FF,$FF                                                   ; FC14
MsgTable_9:
    .word Msg_9_00, Msg_9_01, Msg_9_02, Msg_9_03                    ; FC16
    .word Msg_9_04, Msg_9_05, Msg_9_06, Msg_9_07                    ; FC1E
    .word Msg_9_08, Msg_9_09, Msg_9_0A, Msg_9_0B                    ; FC26
    .word Msg_9_0C, Msg_9_0D                                        ; FC2E
Msg_9_00:
    .byte "@7Dunno.I'm history\"                                    ; FC32
    .byte "with the Shinra andI've given up on\"                    ; FC46
    .byte "the town.",$0A                                           ; FC6A
Msg_9_01:
    .byte "@1How 'bout your\"                                       ; FC74
    .byte "wife?How 'bout\"                                         ; FC85
    .byte "Shera?",$0A                                              ; FC94
Msg_9_02:
    .byte "@7Wife?Don't make me\"                                   ; FC9B
    .byte "laugh!Just thinkin''bout marryin' her\"                  ; FCB0
    .byte "gives me the\"                                           ; FCD6
    .byte "chills.What're you\"                                     ; FCE3
    .byte "guys gonna do?",$0A                                      ; FCF6
Msg_9_03:
    .byte "@1We're going after aman named\"                         ; FD05
    .byte "Sephiroth.We'll\"                                        ; FD24
    .byte "have to get Rufus\"                                      ; FD34
    .byte "of the Shinra\"                                          ; FD46
    .byte "someday,too.",$0A                                        ; FD54
Msg_9_04:
    .byte "@7I don't know any ofthat,but__What the\"                ; FD61
    .byte "hell!?Sign me up!",$0A                                   ; FD89
Msg_9_05:
    .byte "@1How 'bout it,\"                                        ; FD9B
    .byte "everyone?",$0A                                           ; FDAB
Msg_9_06:
    .byte "@3Sure,no problem!",$0A                                  ; FDB5
Msg_9_07:
    .byte "@7Glad to be aboard,\"                                   ; FDC8
    .byte "numbskulls!",$0A                                         ; FDDD
Msg_9_08:
    .byte "@1Numbskulls_?",$0A                                      ; FDE9
Msg_9_09:
    .byte "@7Yeah.Anyone stupid\"                                   ; FDF8
    .byte "enough to go up\"                                        ; FE0D
    .byte "against Shinra\"                                         ; FE1D
    .byte "nowadays,has GOTTA\"                                     ; FE2C
    .byte "be a numbskull!I\"                                       ; FE3F
    .byte "like it!",$0A                                            ; FE50
Msg_9_0A:
    .byte "@7So,where we headed?Rufus was goin'\"                   ; FE59
    .byte "after Sephiroth\"                                        ; FE7E
    .byte "towards the Temple\"                                     ; FE8E
    .byte "of the Ancients.",$0A                                    ; FEA1
Msg_9_0B:
    .byte "@1Really!?__Where is\"                                   ; FEB2
    .byte "it?That Temple of\"                                      ; FEC7
    .byte "the Ancients?",$0A                                       ; FED9
Msg_9_0C:
    .byte "@7That numbskull kid\"                                   ; FEE7
    .byte "was tellin' me he\"                                      ; FEFC
    .byte "was headin' ",$22,"The\"                                 ; FF0E
    .byte "wrong direction",$22,"__\"                               ; FF1F
    .byte "so maybe it's off\"                                      ; FF32
    .byte "this way?",$0A                                           ; FF44
Msg_9_0D:
    .byte "@1Let's just head forland and get some\"                 ; FF4E
    .byte "information.Temple\"                                     ; FF75
    .byte "of the Ancients__\"                                      ; FF88
    .byte "that name bothers\"                                      ; FF9A
    .byte "me.",$0A                                                 ; FFAC

; ---- fixed from $FFB0 on (segment BANK0B_FIXED, placed by src/ff7.cfg): reset code, boot stub, vectors
.segment "BANK0B_FIXED"

Vectors_01:
    .byte $FF,$FF,$FF,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00; FFB0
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
