; Bank 0C  (file offset $060010)
; first written by tools/make_src.py (code/data split by tools/trace_code.py, data layouts by tools/src_data.py);
; edited by hand since. Address comments are where a line was in the original ROM
.include "ram.inc"
.segment "BANK0C"

MsgSet_A:
    .word MsgTable_A                                                ; 8000
MsgSet_B:
    .word MsgTable_B                                                ; 8002
    .byte $FF,$FF,$40                                               ; 8004
MsgTable_A:
    .word Msg_A_00, Msg_A_01, Msg_A_02, Msg_A_03                    ; 8007
    .word Msg_A_04, Msg_A_05, Msg_A_06, Msg_A_07                    ; 800F
    .word Msg_A_08, Msg_A_09, Msg_A_0A, Msg_A_0B                    ; 8017
    .word Msg_A_0C, Msg_A_0D, Msg_A_0E, Msg_A_0F                    ; 801F
    .word Msg_A_10, Msg_A_11, Msg_A_12, Msg_A_13                    ; 8027
    .word Msg_A_14, Msg_A_15, Msg_A_16, Msg_A_17                    ; 802F
    .word Msg_A_18, Msg_A_19, Msg_A_1A, Msg_A_1B                    ; 8037
    .word Msg_A_1C, Msg_A_1D, Msg_A_1E, Msg_A_1F                    ; 803F
    .word Msg_A_20, Msg_A_21, Msg_A_22, Msg_A_23                    ; 8047
    .word Msg_A_24, Msg_A_25, Msg_A_26, Msg_A_27                    ; 804F
    .word Msg_A_28, Msg_A_29, Msg_A_2A, Msg_A_2B                    ; 8057
    .word Msg_A_2C, Msg_A_2D, Msg_A_2E, Msg_A_2F                    ; 805F
    .word Msg_A_30, Msg_A_31, Msg_A_32, Msg_A_33                    ; 8067
    .word Msg_A_34, Msg_A_35, Msg_A_36, Msg_A_37                    ; 806F
    .word Msg_A_38, Msg_A_39, Msg_A_3A, Msg_A_3B                    ; 8077
    .word Msg_A_3C, Msg_A_3D, Msg_A_3E, Msg_A_3F                    ; 807F
    .word Msg_A_40, Msg_A_41, Msg_A_42, Msg_A_43                    ; 8087
    .word Msg_A_44, Msg_A_45, Msg_A_46, Msg_A_47                    ; 808F
    .word Msg_A_48, Msg_A_49, Msg_A_4A, Msg_A_4B                    ; 8097
    .word Msg_A_4C, Msg_A_4D, Msg_A_4E, Msg_A_4F                    ; 809F
    .word Msg_A_50, Msg_A_51, Msg_A_52, Msg_A_53                    ; 80A7
    .word Msg_A_54, Msg_A_55, Msg_A_56, Msg_A_57                    ; 80AF
    .word Msg_A_58, Msg_A_59, Msg_A_5A, Msg_A_5B                    ; 80B7
    .word Msg_A_5C, Msg_A_5D, Msg_A_5E, Msg_A_5F                    ; 80BF
    .word Msg_A_60, Msg_A_61, Msg_A_62, Msg_A_63                    ; 80C7
    .word Msg_A_64, Msg_A_65, Msg_A_66, Msg_A_67                    ; 80CF
    .word Msg_A_68, Msg_A_69, Msg_A_6A, Msg_A_6B                    ; 80D7
    .word Msg_A_6C, Msg_A_6D, Msg_A_6E, Msg_A_6F                    ; 80DF
    .word Msg_A_70, Msg_A_71, Msg_A_72, Msg_A_73                    ; 80E7
    .word Msg_A_74, Msg_A_75, Msg_A_76, Msg_A_77                    ; 80EF
    .word Msg_A_78, Msg_A_79, Msg_A_7A, Msg_A_7B                    ; 80F7
    .word Msg_A_7C, Msg_A_7D, Msg_A_7E, Msg_A_7F                    ; 80FF
    .word Msg_A_80, Msg_A_81, Msg_A_82, Msg_A_83                    ; 8107
    .word Msg_A_84, Msg_A_85, Msg_A_86, Msg_A_87                    ; 810F
    .word Msg_A_88, Msg_A_89, Msg_A_8A, Msg_A_8B                    ; 8117
    .word Msg_A_8C, Msg_A_8D, Msg_A_8E, Msg_A_8F                    ; 811F
    .word Msg_A_90, Msg_A_91, Msg_A_92, Msg_A_93                    ; 8127
    .word Msg_A_94, Msg_A_95, Msg_A_96, Msg_A_97                    ; 812F
    .word Msg_A_98, Msg_A_99, Msg_A_9A, Msg_A_9B                    ; 8137
    .word Msg_A_9C, Msg_A_9D, Msg_A_9E, Msg_A_9F                    ; 813F
    .word Msg_A_A0, Msg_A_A1, Msg_A_A2, Msg_A_A3                    ; 8147
    .word Msg_A_A4, Msg_A_A5, Msg_A_A6, Msg_A_A7                    ; 814F
    .word Msg_A_A8, Msg_A_A9, Msg_A_AA, Msg_A_AB                    ; 8157
    .word Msg_A_AC, Msg_A_AD, Msg_A_AE, Msg_A_AF                    ; 815F
    .word Msg_A_B0, Msg_A_B1, Msg_A_B2, Msg_A_B3                    ; 8167
    .word Msg_A_B4, Msg_A_B5, Msg_A_B6, Msg_A_B7                    ; 816F
    .word Msg_A_B8, Msg_A_B9, Msg_A_BA, Msg_A_BB                    ; 8177
    .word Msg_A_BC, Msg_A_BD, Msg_A_BE, Msg_A_BF                    ; 817F
    .word Msg_A_C0, Msg_A_C1, Msg_A_C2, Msg_A_C3                    ; 8187
    .word Msg_A_C4, Msg_A_C5, $3D3D, $3D3D                          ; 818F
    .word $3D3D, $3D3D, $3D3D, $3D3D                                ; 8197
    .word $3D3D, $3D3D, $3D3D, $3D3D                                ; 819F
    .word $3D3D, $3D3D, $3D3D, $3D3D                                ; 81A7
    .word $3D3D, $3D3D, $3D3D, $3D3D                                ; 81AF
    .word $3D3D, $3D3D, $3D3D, $3D3D                                ; 81B7
    .word $3030, Msg_A_DD, Msg_A_DE, Msg_A_DF                       ; 81BF
    .word Msg_A_E0, Msg_A_E1, Msg_A_E2, Msg_A_E3                    ; 81C7
    .word Msg_A_E4, Msg_A_E5, Msg_A_E6, Msg_A_E7                    ; 81CF
    .word Msg_A_E8, Msg_A_E9, Msg_A_EA, Msg_A_EB                    ; 81D7
    .word Msg_A_EC, Msg_A_ED, Msg_A_EE, Msg_A_EF                    ; 81DF
    .word Msg_A_F0, Msg_A_F1, Msg_A_F2, Msg_A_F3                    ; 81E7
    .word Msg_A_F4, Msg_A_F5, Msg_A_F6, Msg_A_F7                    ; 81EF
    .word Msg_A_F8, Msg_A_F9, Msg_A_FA                              ; 81F7
Msg_A_00:
    .byte "Huh?Oh,another\"                                         ; 81FD
    .byte "customer.You sure\"                                      ; 820C
    .byte "picked an out of\"                                       ; 821E
    .byte "the way place but__But if it's the\"                     ; 822F
    .byte "Keystone you're\"                                        ; 8252
    .byte "looking for,you're\"                                     ; 8262
    .byte "too late.Don't haveit.",$0A                              ; 8275
Msg_A_01:
    .byte "@1Keystone?",$0A                                         ; 828C
Msg_A_02:
    .byte "What?You didn't\"                                        ; 8298
    .byte "come here for that?The Keystone is thekey that u"        ; 82A8
    .byte "nlocks\"                                                 ; 82D8
    .byte "the gate to a very\"                                     ; 82DF
    .byte "old temple\"                                             ; 82F2
    .byte "somewhere.You're\"                                       ; 82FD
    .byte "not going to\"                                           ; 830E
    .byte "believe your ears,\"                                     ; 831B
    .byte "But I heard it was\"                                     ; 832E
    .byte "the Temple of the\"                                      ; 8341
    .byte "Ancients!",$0A                                           ; 8353
Msg_A_03:
    .byte "@1The Temple of the\"                                    ; 835D
    .byte "Ancients__",$0A                                          ; 8371
Msg_A_04:
    .byte "Kya,hah hah hah__\"                                      ; 837C
    .byte "Don't take it\"                                          ; 838E
    .byte "seriously.It's justa legend!",$0A                        ; 839C
Msg_A_05:
    .byte "@1Where is this\"                                        ; 83B9
    .byte "Keystone?",$0A                                           ; 83C9
Msg_A_06:
    .byte "I sold it already.\"                                     ; 83D3
    .byte "Yeah well,to tell\"                                      ; 83E6
    .byte "the truth,I didn't\"                                     ; 83F8
    .byte "really want to sellit but__That guy\"                    ; 840B
    .byte "had a way about himthat made you feel\"                  ; 842F
    .byte "like it may not be\"                                     ; 8455
    .byte "a good idea NOT to\"                                     ; 8468
    .byte "sell it to him__",$0A                                    ; 847B
Msg_A_07:
    .byte "@1Who did you sell itto?",$0A                            ; 848C
Msg_A_08:
    .byte "The manager of the\"                                     ; 84A5
    .byte "Gold Saucer__think\"                                     ; 84B8
    .byte "his name was Dio.\"                                      ; 84CB
    .byte "Said he was going\"                                      ; 84DD
    .byte "to put it in his\"                                       ; 84EF
    .byte "museum,then he tookoff out of here.",$0A                 ; 8500
Msg_A_09:
    .byte "@1Where is the\"                                         ; 8524
    .byte "Temple?",$0A                                             ; 8533
Msg_A_0A:
    .byte "Come on__it's only\"                                     ; 853B
    .byte "a legend.But if it\"                                     ; 854E
    .byte "were true,that surewould be something,huh?Now th"        ; 8561
    .byte "at you\"                                                 ; 8591
    .byte "mention it,I have\"                                      ; 8598
    .byte "heard of something\"                                     ; 85AA
    .byte "called Ultimate\"                                        ; 85BD
    .byte "Destruction Magic\"                                      ; 85CD
    .byte "was supposed to be\"                                     ; 85DF
    .byte "hidden somewhere inthe Temple of the\"                   ; 85F2
    .byte "Ancients.",$0A                                           ; 8617
Msg_A_0B:
    .byte "@1Ultimate\"                                             ; 8621
    .byte "Destruction Magic_?",$0A                                 ; 862C
Msg_A_0C:
    .byte "Come on!I told you\"                                     ; 8640
    .byte "not to take it\"                                         ; 8653
    .byte "seriously!",$0A                                          ; 8662
Msg_A_0D:
    .byte "@1Let's change the\"                                     ; 866D
    .byte "subject.",$0A                                            ; 8680
Msg_A_0E:
    .byte "All the weapons yousee here I made\"                     ; 8689
    .byte "myself.But lately Ihaven't been able\"                   ; 86AC
    .byte "to get materials__",$0A                                  ; 86D1
Msg_A_0F:
    .byte "@1It's the Keystone__",$0A                               ; 86E4
Msg_A_10:
    .byte "@QDio:Heh,heh,heh.\"                                     ; 86FA
    .byte "Long time no see,myboy.Hmm?You like\"                    ; 870D
    .byte "that,huh?",$0A                                           ; 8731
Msg_A_11:
    .byte "@1Can you let me\"                                       ; 873B
    .byte "borrow this?",$0A                                        ; 874C
Msg_A_12:
    .byte "@QHeh,heh,heh.but\"                                      ; 8759
    .byte "it's not for rent.\"                                     ; 876B
    .byte "Hmm,Since you've\"                                       ; 877E
    .byte "been good to me in\"                                     ; 878F
    .byte "the past,I CAN let\"                                     ; 87A2
    .byte "you have it on one\"                                     ; 87B5
    .byte "condition.",$0A                                          ; 87C8
Msg_A_13:
    .byte "@1One condition?",$0A                                    ; 87D3
Msg_A_14:
    .byte "@QHeh,heh,heh.\"                                         ; 87E4
    .byte "Entertain me!",$0A                                       ; 87F3
Msg_A_15:
    .byte "@1What'd you want me\"                                   ; 8801
    .byte "to do?",$0A                                              ; 8816
Msg_A_16:
    .byte "@QHoo boy!Heh,heh,\"                                     ; 881D
    .byte "heh.It's not\"                                           ; 8830
    .byte "something that's\"                                       ; 883D
    .byte "really difficult.\"                                      ; 884E
    .byte "This is the Battle\"                                     ; 8860
    .byte "Arena.Show me your\"                                     ; 8873
    .byte "fighting skills.\"                                       ; 8886
    .byte "Just you,my boy,I'mexpecting a good\"                    ; 8897
    .byte "fight!",$0A                                              ; 88BB
Msg_A_17:
    .byte "@QThat's the best youcould do?Well,a\"                   ; 88C2
    .byte "promise is a\"                                           ; 88E7
    .byte "promise.Go ahead,\"                                      ; 88F4
    .byte "take it.",$0A                                            ; 8906
Msg_A_18:
    .byte "Got Keystone.",$0A                                       ; 890F
Msg_A_19:
    .byte "@QWell then,we shall\"                                   ; 891D
    .byte "meet again!Heh,heh,heh.",$0A                             ; 8932
Msg_A_1A:
    .byte "Staff:Excuse me,\"                                       ; 894A
    .byte "sir.I'm sorry.The\"                                      ; 895B
    .byte "Tram is out of\"                                         ; 896D
    .byte "order right now.",$0A                                    ; 897C
Msg_A_1B:
    .byte "@1__so?",$0A                                             ; 898D
Msg_A_1C:
    .byte "I'm really sorry!\"                                      ; 8995
    .byte "I'm afraid you\"                                         ; 89A7
    .byte "won't be able to\"                                       ; 89B6
    .byte "leave until it's\"                                       ; 89C7
    .byte "fully repaired.",$0A                                     ; 89D8
Msg_A_1D:
    .byte "@6What's wrong?",$0A                                     ; 89E8
Msg_A_1E:
    .byte "@1The Tram is down.",$0A                                 ; 89F8
Msg_A_1F:
    .byte "@6Too bad.It happens,though.I know!Let'sstay at "        ; 8A0C
    .byte "the hotel!\"                                             ; 8A3C
    .byte "They know me here.\"                                     ; 8A47
    .byte "I'll go talk to\"                                        ; 8A5A
    .byte "them.",$0A                                               ; 8A6A
Msg_A_20:
    .byte "I will let you knowonce the repairs\"                    ; 8A70
    .byte "are completed.",$0A                                      ; 8A94
Msg_A_21:
    .byte "@6We don't usually\"                                     ; 8AA3
    .byte "get the chance to\"                                      ; 8AB6
    .byte "be together like\"                                       ; 8AC8
    .byte "this,huh?Cloud,how\"                                     ; 8AD9
    .byte "'bout it?Can you\"                                       ; 8AEC
    .byte "tell us what's\"                                         ; 8AFD
    .byte "happened so far?I\"                                      ; 8B0C
    .byte "don't really know\"                                      ; 8B1E
    .byte "what's gon' on\"                                         ; 8B30
    .byte "because I wasn't\"                                       ; 8B3F
    .byte "here in the\"                                            ; 8B50
    .byte "beginning.",$0A                                          ; 8B5C
Msg_A_22:
    .byte "@7Yeah!I'm all for\"                                     ; 8B67
    .byte "it!",$0A                                                 ; 8B7A
Msg_A_23:
    .byte "@2I been here since\"                                    ; 8B7E
    .byte "the beginnin',an' Istill don't know\"                    ; 8B92
    .byte "what the hell's\"                                        ; 8BB6
    .byte "goin' on either.\"                                       ; 8BC6
    .byte "Cloud,the hell's\"                                       ; 8BD7
    .byte "goin' on?C'mon,tellus!",$0A                              ; 8BE8
Msg_A_24:
    .byte "@1All right,I'll giveit a shot__",$0A                    ; 8BFF
Msg_A_25:
    .byte "@1We are going after\"                                   ; 8C20
    .byte "Sephiroth.Sephirothmust be in search\"                   ; 8C35
    .byte "of the Promised\"                                        ; 8C5A
    .byte "Land.",$0A                                               ; 8C6A
Msg_A_26:
    .byte "@7The Promised Land?",$0A                                ; 8C70
Msg_A_27:
    .byte "@1A land full of Makoenergy,__or at\"                    ; 8C85
    .byte "least that's what\"                                      ; 8CA9
    .byte "the Shinra believe.I don't know if it\"                  ; 8CBB
    .byte "actually exists.",$0A                                    ; 8CE1
Msg_A_28:
    .byte "@4The Cetras return\"                                    ; 8CF2
    .byte "to the Promised\"                                        ; 8D06
    .byte "Land.A land that\"                                       ; 8D16
    .byte "promises boundless\"                                     ; 8D27
    .byte "happiness.",$0A                                          ; 8D3A
Msg_A_29:
    .byte "@2Cetra?That some\"                                      ; 8D45
    .byte "kinda disease?",$0A                                      ; 8D57
Msg_A_2A:
    .byte "@4That's what the\"                                      ; 8D66
    .byte "Ancients call\"                                          ; 8D78
    .byte "themselves.Hey,\"                                        ; 8D86
    .byte "didn't you listen\"                                      ; 8D96
    .byte "to the elders at\"                                       ; 8DA8
    .byte "Cosmo Canyon?__You\"                                     ; 8DB9
    .byte "don't ",$22,"know",$22," where\"                         ; 8DCC
    .byte "the Promised Land\"                                      ; 8DDF
    .byte "of the Ancients is.You search and\"                      ; 8DF1
    .byte "travel,until you\"                                       ; 8E13
    .byte "feel it.Like you\"                                       ; 8E24
    .byte "just know,__this isthe Promised Land.",$0A               ; 8E35
Msg_A_2B:
    .byte "@1Aeris__can you feelit too?",$0A                        ; 8E5B
Msg_A_2C:
    .byte "@4I think so.",$0A                                       ; 8E78
Msg_A_2D:
    .byte "@3So Sephiroth is\"                                      ; 8E86
    .byte "traveling the worldbecause he's\"                        ; 8E98
    .byte "searching for the\"                                      ; 8EB8
    .byte "Promised Land?Is\"                                       ; 8ECA
    .byte "that it?",$0A                                            ; 8EDB
Msg_A_2E:
    .byte "@4That,and one other\"                                   ; 8EE4
    .byte "thing he's\"                                             ; 8EF9
    .byte "searching for.",$0A                                      ; 8F04
Msg_A_2F:
    .byte "@1The Black Materia__",$0A                               ; 8F13
Msg_A_30:
    .byte "@6I heard from Dio\"                                     ; 8F29
    .byte "that a man in a\"                                        ; 8F3C
    .byte "Black Cape was\"                                         ; 8F4C
    .byte "lookin' for the\"                                        ; 8F5B
    .byte "Black Materia.",$0A                                      ; 8F6B
Msg_A_31:
    .byte "@3I don't even know\"                                    ; 8F7A
    .byte "what the Black Capeis__How many men\"                    ; 8F8E
    .byte "with Black Capes\"                                       ; 8FB2
    .byte "and number tattoos\"                                     ; 8FC3
    .byte "are there?",$0A                                          ; 8FD6
Msg_A_32:
    .byte "@5__you know,of\"                                        ; 8FE1
    .byte "course__My tattoo\"                                      ; 8FF1
    .byte "is number 13.",$0A                                       ; 9003
Msg_A_33:
    .byte "@1How did you get\"                                      ; 9011
    .byte "that tattoo?",$0A                                        ; 9023
Msg_A_34:
    .byte "@5__Hojo put it on\"                                     ; 9030
    .byte "me.Everything else\"                                     ; 9043
    .byte "is just war scars,\"                                     ; 9056
    .byte "but the number was\"                                     ; 9069
    .byte "done by Hojo.",$0A                                       ; 907C
Msg_A_35:
    .byte "@3So there are at\"                                      ; 908A
    .byte "least 13!?",$0A                                          ; 909C
Msg_A_36:
    .byte "@4__You know__I thinkHojo did something\"                ; 90A7
    .byte "to those men in theBlack Capes.But I\"                   ; 90CF
    .byte "don't know what it\"                                     ; 90F4
    .byte "has to do with\"                                         ; 9107
    .byte "Sephiroth though__\"                                     ; 9116
    .byte "That's why I think\"                                     ; 9129
    .byte "we should just go\"                                      ; 913C
    .byte "after Sephiroth\"                                        ; 914E
    .byte "himself.",$0A                                            ; 915E
Msg_A_37:
    .byte "@2Yeah,me too!It's\"                                     ; 9167
    .byte "all just to damn\"                                       ; 917A
    .byte "confusin'.",$0A                                          ; 918B
Msg_A_38:
    .byte "@4And__I'm sorry,\"                                      ; 9196
    .byte "forget it!I think\"                                      ; 91A8
    .byte "I'm tired.I'm goingto bed now.",$0A                      ; 91BA
Msg_A_39:
    .byte "@6What was that,all\"                                    ; 91D9
    .byte "of a sudden!?Is\"                                        ; 91ED
    .byte "that all?How 'bout\"                                     ; 91FD
    .byte "the Black Materia?",$0A                                  ; 9210
Msg_A_3A:
    .byte "@1You wouldn't\"                                         ; 9223
    .byte "understand even if\"                                     ; 9232
    .byte "I told you.",$0A                                         ; 9245
Msg_A_3B:
    .byte "@2Now all we gotta dois take action!\"                   ; 9251
    .byte "We're startin'\"                                         ; 9276
    .byte "tomorrow!",$0A                                           ; 9285
Msg_A_3C:
    .byte "@5Cloud__",$0A                                           ; 928F
Msg_A_3D:
    .byte "@5I'm number 13.Am I\"                                   ; 9299
    .byte "going to go mad\"                                        ; 92AE
    .byte "too?",$0A                                                ; 92BE
Msg_A_3E:
    .byte "@3I don't know what\"                                    ; 92C3
    .byte "Hojo did to you,butyou've been all\"                     ; 92D7
    .byte "right so far,right?",$0A                                 ; 92FA
Msg_A_3F:
    .byte "@5But__",$0A                                             ; 930E
Msg_A_40:
    .byte "@3Be strong.",$0A                                        ; 9316
Msg_A_41:
    .byte "@5But,I__",$0A                                           ; 9323
Msg_A_42:
    .byte "@3Stop it,RedX`!Be\"                                     ; 932D
    .byte "strong!",$0A                                             ; 9340
Msg_A_43:
    .byte "@1Tifa?",$0A                                             ; 9348
Msg_A_44:
    .byte "@3You're not the onlyone who's worried!",$0A             ; 9350
Msg_A_45:
    .byte "@6I don't know what'sgoin' on,but we're\"                ; 9378
    .byte "in a bad\"                                               ; 93A0
    .byte "situation__",$0A                                         ; 93A9
Msg_A_46:
    .byte "@7__zzz__zzz__",$0A                                      ; 93B5
Msg_A_47:
    .byte "@4Hee,hee!",$0A                                          ; 93C4
Msg_A_48:
    .byte "@1What's wrong?",$0A                                     ; 93CF
Msg_A_49:
    .byte "@4You want to go on adate?",$0A                          ; 93DF
Msg_A_4A:
    .byte "@1What?",$0A                                             ; 93FA
Msg_A_4B:
    .byte "@4A DA-TE!Or haven't\"                                   ; 9402
    .byte "you ever gone on\"                                       ; 9417
    .byte "one?",$0A                                                ; 9428
Msg_A_4C:
    .byte "@1Well,not a real\"                                      ; 942D
    .byte "one__",$0A                                               ; 943F
Msg_A_4D:
    .byte "@4No,just a mixed-up\"                                   ; 9445
    .byte "kid__",$0A                                               ; 945A
Msg_A_4E:
    .byte "@4Oh well.Come on,\"                                     ; 9460
    .byte "let's go.",$0A                                           ; 9473
Msg_A_4F:
    .byte "@1Hey.",$0A                                              ; 947D
Msg_A_50:
    .byte "Tonight's\"                                              ; 9484
    .byte "Enchantment Night!\"                                     ; 948E
    .byte "All the attractionsare free.How 'bout\"                  ; 94A1
    .byte "it you two?There's\"                                     ; 94C7
    .byte "going to be an\"                                         ; 94DA
    .byte "entertaining show\"                                      ; 94E9
    .byte "in Event Square!",$0A                                    ; 94FB
Msg_A_51:
    .byte "@4Come on,let's go.",$0A                                 ; 950C
Msg_A_52:
    .byte "Congratulations!Youare our 100th\"                       ; 9520
    .byte "couple today!",$0A                                       ; 9541
Msg_A_53:
    .byte "You 2 will be the\"                                      ; 954F
    .byte "leads in tonight's\"                                     ; 9561
    .byte "show!",$0A                                               ; 9574
Msg_A_54:
    .byte "@1Wha?",$0A                                              ; 957A
Msg_A_55:
    .byte "Oh,now,it's not\"                                        ; 9581
    .byte "hard.Just play it\"                                      ; 9591
    .byte "however you want toand the rest of thecast will "        ; 95A3
    .byte "cover up\"                                               ; 95D3
    .byte "for you.Come this\"                                      ; 95DC
    .byte "way.",$0A                                                ; 95EE
Msg_A_56:
    .byte "@1H,hey!",$0A                                            ; 95F3
Msg_A_57:
    .byte "@4This sounds like\"                                     ; 95FC
    .byte "fun.Come on Cloud,\"                                     ; 960F
    .byte "let's do it.",$0A                                        ; 9622
Msg_A_58:
    .byte "Narration:Long,longago__An evil shadowappeared o"        ; 962F
    .byte "ver the\"                                                ; 965F
    .byte "peaceful kingdom ofGaldia__Princess\"                    ; 9667
    .byte "Rosa was just\"                                          ; 968B
    .byte "kidnapped by the\"                                       ; 9699
    .byte "Evil Dragon King,\"                                      ; 96AA
    .byte "Valvados.What will\"                                     ; 96BC
    .byte "become of her?Just\"                                     ; 96CF
    .byte "then,the legendary\"                                     ; 96E2
    .byte "hero,Alfred,\"                                           ; 96F5
    .byte "appears!",$0A                                            ; 9702
Msg_A_59:
    .byte "Wizard:Oh__You mustbe the legendary\"                    ; 970B
    .byte "hero__Alfred!",$0A                                       ; 972F
Msg_A_5A:
    .byte "__(Hey! It's your\"                                      ; 973D
    .byte "line!)",$0A                                              ; 974F
Msg_A_5B:
    .byte "@1Me?",$0A                                               ; 9756
Msg_A_5C:
    .byte "(Yeah you!) Ahem!",$0A                                   ; 975C
Msg_A_5D:
    .byte "Oh__You must be\"                                        ; 976E
    .byte "the legendary\"                                          ; 977E
    .byte "hero__Alfred!\"                                          ; 978C
    .byte "I know in my soul",$0A                                   ; 979A
Msg_A_5E:
    .byte " Please__please\"                                        ; 97AC
    .byte "save Princess Rosa!",$0A                                 ; 97BC
Msg_A_5F:
    .byte "On the peak of a\"                                       ; 97D0
    .byte "dangerous mountain\"                                     ; 97E1
    .byte "__lives the Evil\"                                       ; 97F4
    .byte "Dragon King,\"                                           ; 9805
    .byte "Valvados__who's\"                                        ; 9812
    .byte "kidnapped Princess Rosa!",$0A                            ; 9822
Msg_A_60:
    .byte "@1What is the Evil\"                                     ; 983B
    .byte "Dragon King's\"                                          ; 984E
    .byte "weakness?",$0A                                           ; 985C
Msg_A_61:
    .byte "Wizard: Ahh, the\"                                       ; 9866
    .byte "weakness of the\"                                        ; 9877
    .byte "Evil Dragon King.\"                                      ; 9887
    .byte "It must be, it\"                                         ; 9899
    .byte "must be__Yes, it\"                                       ; 98A8
    .byte "must be__True love!",$0A                                 ; 98B9
Msg_A_62:
    .byte "The power of love__is the only weapon that can w"        ; 98CD
    .byte "ithstand the fangs of the\"                              ; 98FD
    .byte "Evil Dragon King__!",$0A                                 ; 9917
Msg_A_63:
    .byte "Narrator:Oh what\"                                       ; 992B
    .byte "is going to happen\"                                     ; 993C
    .byte "next__!\"                                                ; 994F
    .byte "Oh__Legendary\"                                          ; 9957
    .byte "Hero__look!",$0A                                         ; 9965
Msg_A_64:
    .byte "Evil Dragon King:\"                                      ; 9971
    .byte "Gaaaaaah!",$0A                                           ; 9983
Msg_A_65:
    .byte "I am the Evil\"                                          ; 998D
    .byte "Dragon King \"                                           ; 999B
    .byte "Valvados! I have\"                                       ; 99A8
    .byte "not harmed the\"                                         ; 99B9
    .byte "Princess__I have\"                                       ; 99C8
    .byte "been expecting \"                                        ; 99D9
    .byte "you!",$0A                                                ; 99E9
Msg_A_66:
    .byte "@4Princess: Please\"                                     ; 99EE
    .byte "help me__Legendary\"                                     ; 9A01
    .byte "Hero!",$0A                                               ; 9A14
Msg_A_67:
    .byte "@4(Psst__like\"                                          ; 9A1A
    .byte "that?)",$0A                                              ; 9A28
Msg_A_68:
    .byte "Valvados: Gaaah!\"                                       ; 9A2F
    .byte "Here I come\"                                            ; 9A40
    .byte "Legendary Hero \"                                        ; 9A4C
    .byte "Alfred! I already\"                                      ; 9A5C
    .byte "know__your name!\"                                       ; 9A6E
    .byte "Gaaaah!",$0A                                             ; 9A7F
Msg_A_69:
    .byte "Wizard: Hurry! A\"                                       ; 9A87
    .byte "kiss! The power of True Love!!",$0A                      ; 9A98
Msg_A_6A:
    .byte "Valvados:Wh,what!?\"                                     ; 9AB7
    .byte "____URRRRGH!!",$0A                                       ; 9ACA
Msg_A_6B:
    .byte "Beautiful Girl:\"                                        ; 9AD8
    .byte "Thank you, You've\"                                      ; 9AE8
    .byte "released me__from\"                                      ; 9AFA
    .byte "the spell and I\"                                        ; 9B0C
    .byte "am back to my\"                                          ; 9B1C
    .byte "normal self__",$0A                                       ; 9B2A
Msg_A_6C:
    .byte "Wizard:Oh look!\"                                        ; 9B38
    .byte "Love has triumphed!Now let's all\"                       ; 9B48
    .byte "return to\"                                              ; 9B69
    .byte "celebrate!  ",$0A                                        ; 9B73
Msg_A_6D:
    .byte "@4Wh,what is this!?",$0A                                 ; 9B80
Msg_A_6E:
    .byte "Narrator: Oh, how\"                                      ; 9B94
    .byte "profound the power of love__And so thelegendary "        ; 9BA6
    .byte "hero \"                                                  ; 9BD6
    .byte "Alfred and our\"                                         ; 9BDC
    .byte "story live on\"                                          ; 9BEB
    .byte "happily ever after.",$0A                                 ; 9BF9
Msg_A_6F:
    .byte "@4But!__You can't do this!!",$0A                         ; 9C0D
Msg_A_70:
    .byte "@4___",$0A                                               ; 9C29
Msg_A_71:
    .byte "@1What's wrong Aeris?",$0A                               ; 9C2F
Msg_A_72:
    .byte "@4It's beautiful,\"                                      ; 9C45
    .byte "isn't it?",$0A                                           ; 9C57
Msg_A_73:
    .byte "@4__first off,it\"                                       ; 9C61
    .byte "bothered me how youlooked exactly\"                      ; 9C72
    .byte "alike.Two\"                                              ; 9C94
    .byte "completely\"                                             ; 9C9E
    .byte "different people,\"                                      ; 9CA9
    .byte "but look exactly\"                                       ; 9CBB
    .byte "the same.The way\"                                       ; 9CCC
    .byte "you walk,gesture__Ithink I must have\"                   ; 9CDD
    .byte "seen him again,in\"                                      ; 9D02
    .byte "you__",$0A                                               ; 9D14
Msg_A_74:
    .byte "@4But you're\"                                           ; 9D1A
    .byte "different.",$0A                                          ; 9D27
Msg_A_75:
    .byte "@4Things are\"                                           ; 9D32
    .byte "different__",$0A                                         ; 9D3F
Msg_A_76:
    .byte "@4Cloud__I'm\"                                           ; 9D4B
    .byte "searching for you__",$0A                                 ; 9D58
Msg_A_77:
    .byte "@1__?",$0A                                               ; 9D6C
Msg_A_78:
    .byte "@4I want to meet you.",$0A                               ; 9D72
Msg_A_79:
    .byte "@1But I'm right here.",$0A                               ; 9D88
Msg_A_7A:
    .byte "@4I know, I know, but what I mean is___I want to"        ; 9D9E
    .byte " meet__\"                                                ; 9DCE
    .byte "you.",$0A                                                ; 9DD6
Msg_A_7B:
    .byte "@1___Aeris?",$0A                                         ; 9DDB
Msg_A_7C:
    .byte "@4__",$0A                                                ; 9DE7
Msg_A_7D:
    .byte "Hello, welcome\"                                         ; 9DEC
    .byte "to the battle\"                                          ; 9DFB
    .byte "arena.",$0A                                              ; 9E09
Msg_A_7E:
    .byte "Let me explain the rules of the battlearena.",$0A        ; 9E10
    .byte $00                                                       ; 9E3D
Msg_A_7F:
    .byte "You will be\"                                            ; 9E3E
    .byte "challenged by a\"                                        ; 9E4A
    .byte "series of ten\"                                          ; 9E5A
    .byte "battles\"                                                ; 9E68
    .byte "consecutively.",$0A                                      ; 9E70
Msg_A_80:
    .byte "If you manage to\"                                       ; 9E7F
    .byte "win all ten\"                                            ; 9E90
    .byte "battles, then you\"                                      ; 9E9C
    .byte "will recieve a\"                                         ; 9EAE
    .byte "fabulous prize.",$0A                                     ; 9EBD
Msg_A_81:
    .byte "But keep in mind\"                                       ; 9ECD
    .byte "that these are realmonsters you will\"                   ; 9EDE
    .byte "be battling, so we cannot guarantee\"                    ; 9F03
    .byte "your saftey, so we recommend you save your game "        ; 9F27
    .byte "before\"                                                 ; 9F57
    .byte "entering.",$0A                                           ; 9F5E
Msg_A_82:
    .byte "So would you like\"                                      ; 9F68
    .byte "to enter the battlearena? ",$0A                          ; 9F7A
Msg_A_83:
    .byte "Enter           Don't Enter       ",$0A                  ; 9F95
Msg_A_84:
    .byte "Good Luck!",$0A                                          ; 9FB8
Msg_A_85:
    .byte "Okay, come back anytime.",$0A                            ; 9FC3
Msg_A_86:
    .byte "Congratulations,\"                                       ; 9FDC
    .byte "here is your prize.",$0A                                 ; 9FED
Msg_A_87:
    .byte "Recieved\"                                               ; A001
    .byte "10,000 Gil!!! ",$0A                                      ; A00A
Msg_B_90:
    .byte "@6Oops! This looks\"                                     ; A019
    .byte "like I came at a\"                                       ; A02C
    .byte "bad time!",$0A                                           ; A03D
Msg_B_91:
    .byte "@6I'm Cait Sith No.2.Pleased to meet youall!",$0A        ; A047
Msg_A_8E:
    .byte "@LGuard: Why hello\"                                     ; A074
    .byte "there. Care to\"                                         ; A087
    .byte "purchase something?",$0A                                 ; A096
    .byte $20,$20,$20,$20,$20                                       ; A0AA
Msg_A_8F:
    .byte "@LGuard: Thanks.\"                                       ; A0AF
    .byte "Now I can buy\"                                          ; A0C0
    .byte "stuff.",$0A                                              ; A0CE
    .byte $20,$20,$20                                               ; A0D5
Msg_A_90:
    .byte "@LGuard: Shinra pay\"                                    ; A0D8
    .byte "is awful.\"                                              ; A0EC
    .byte "I sell items\"                                           ; A0F6
    .byte "on lunch.",$0A                                           ; A103
    .res 92, $20                                                    ; A10D
Msg_A_91:
    .byte "@LGuard: Need items?\"                                   ; A169
    .byte "If the boss asks,\"                                      ; A17E
    .byte "you never\"                                              ; A190
    .byte "saw me.",$0A                                             ; A19A
    .byte $20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20; A1A2
Msg_A_92:
    .byte "Hello, I run the\"                                       ; A1B1
    .byte "magic shop. Can I\"                                      ; A1C2
    .byte "help you?",$0A                                           ; A1D4
    .res 31, $30                                                    ; A1DE
Msg_A_94:
    .byte "Hi,I manage the\"                                        ; A1FD
    .byte "weapon shop. Can\"                                       ; A20D
    .byte "I help you?",$0A                                         ; A21E
    .res 25, $30                                                    ; A22A
Msg_A_DD:
    .byte "@4I had fun tonight",$00                                 ; A243
    .byte $5C,$4C,$65,$74,$27,$73,$20,$67,$6F,$20,$74,$6F,$67,$65,$74,$68; A257
    .byte $65,$72,$5C,$61,$67,$61,$69,$6E,$2E,$0A                   ; A267
Msg_A_DE:
    .byte "@4__You don't\"                                          ; A271
    .byte "like being with me?",$0A                                 ; A27F
Msg_A_DF:
    .byte "@1That's not it.",$0A                                    ; A293
Msg_A_E0:
    .byte "@4I'm glad.Next time\"                                   ; A2A4
    .byte "we come,let's take\"                                     ; A2B9
    .byte "our time and go on\"                                     ; A2CC
    .byte "more rides.",$0A                                         ; A2DF
Msg_A_E1:
    .byte "@4Oh,look at the\"                                       ; A2EB
    .byte "time.We'd better\"                                       ; A2FC
    .byte "get going.",$0A                                          ; A30D
Msg_A_E2:
    .byte "@4Hey?What's CaitSithdoing?",$0A                         ; A318
Msg_A_E3:
    .byte "@1Is that the__\"                                        ; A334
    .byte "Keystone!Hey!\"                                          ; A344
    .byte "CaitSith!",$0A                                           ; A352
Msg_A_E4:
    .byte "@6Here!The Keystone!",$0A                                ; A35C
Msg_A_E5:
    .byte "@CWell done.",$0A                                        ; A371
Msg_A_E6:
    .byte "@1Hey!",$0A                                              ; A37E
Msg_A_E7:
    .byte "@6W,wait a second.I\"                                    ; A385
    .byte "won't run or hide.\"                                     ; A399
    .byte "Yes,I was a spy.I\"                                      ; A3AC
    .byte "was hired by the\"                                       ; A3BE
    .byte "Shinra.",$0A                                             ; A3CF
Msg_A_E8:
    .byte "@4__I trusted you.I\"                                    ; A3D7
    .byte "can't believe you!",$0A                                  ; A3EB
Msg_A_E9:
    .byte "@6I couldn't help it.How 'bout if we\"                   ; A3FE
    .byte "continue like\"                                          ; A423
    .byte "nothing ever\"                                           ; A431
    .byte "happened?",$0A                                           ; A43E
Msg_A_EA:
    .byte "@1No way,cat!You\"                                       ; A448
    .byte "gotta lot of guts\"                                      ; A459
    .byte "acting like a\"                                          ; A46B
    .byte "friend but being a\"                                     ; A479
    .byte "spy!",$0A                                                ; A48C
Msg_A_EB:
    .byte "@6Then what are you\"                                    ; A491
    .byte "goin' to do?Kill\"                                       ; A4A5
    .byte "me?You'd just be\"                                       ; A4B6
    .byte "wastin' your time\"                                      ; A4C7
    .byte "if you tried.This\"                                      ; A4D9
    .byte "body's just a toy\"                                      ; A4EB
    .byte "anyway.My real\"                                         ; A4FD
    .byte "body's at Shinra HQin Midgar.I'm\"                       ; A50C
    .byte "controllin' this\"                                       ; A52D
    .byte "toy cat from there.",$0A                                 ; A53E
Msg_A_EC:
    .byte "@4So you're from the\"                                   ; A552
    .byte "Shinra.Who?Who are\"                                     ; A567
    .byte "you!Tell me!",$0A                                        ; A57A
Msg_A_ED:
    .byte "@6Whoa,I can't tell\"                                    ; A587
    .byte "you my name.",$0A                                        ; A59B
Msg_A_EE:
    .byte "@1We're not gettin'\"                                    ; A5A8
    .byte "anywhere.",$0A                                           ; A5BC
Msg_A_EF:
    .byte "@6See?I told you!\"                                      ; A5C6
    .byte "Talking won't do\"                                       ; A5D8
    .byte "any good,so can't\"                                      ; A5E9
    .byte "we just continue\"                                       ; A5FB
    .byte "our journey?",$0A                                        ; A60C
Msg_A_F0:
    .byte "@1You think I'm\"                                        ; A619
    .byte "jokin'!?",$0A                                            ; A629
Msg_A_F1:
    .byte "@6__Alright,yes,I am\"                                   ; A632
    .byte "a Shinra employee.\"                                     ; A647
    .byte "But we're not\"                                          ; A65A
    .byte "entirely enemies__\"                                     ; A668
    .byte "Something bothers\"                                      ; A67B
    .byte "me.I think it's\"                                        ; A68D
    .byte "your way of life.\"                                      ; A69D
    .byte "You don't get paid.You don't get\"                       ; A6AF
    .byte "praised.Yet,you\"                                        ; A6D0
    .byte "still risk your\"                                        ; A6E0
    .byte "lives and continue\"                                     ; A6F0
    .byte "on your journey.\"                                       ; A703
    .byte "Seeing that makes\"                                      ; A714
    .byte "me__",$0A                                                ; A726
Msg_A_F2:
    .byte "@6It just makes me\"                                     ; A72B
    .byte "think about my\"                                         ; A73E
    .byte "life.I don't think\"                                     ; A74D
    .byte "I'd feel too good\"                                      ; A760
    .byte "if things ended theway they are now.",$0A                ; A772
Msg_A_F3:
    .byte "@4__And so on,and so\"                                   ; A797
    .byte "on__",$0A                                                ; A7AC
Msg_A_F4:
    .byte "@1He'll never tell\"                                     ; A7B1
    .byte "the truth.Once a\"                                       ; A7C4
    .byte "spy,always a spy.Wecan't go on with\"                    ; A7D5
    .byte "someone like that.\"                                     ; A7F9
    .byte "C'mon,get real!",$0A                                     ; A80C
Msg_A_F5:
    .byte "@6__just as I\"                                          ; A81C
    .byte "thought.Talking\"                                        ; A82A
    .byte "won't make a bit ofdifference.But I\"                    ; A83A
    .byte "prepared something\"                                     ; A85E
    .byte "in case this\"                                           ; A871
    .byte "happened.Why don't\"                                     ; A87E
    .byte "you listen to this?",$0A                                 ; A891
Msg_A_F6:
    .byte "Papa!Tifa!",$0A                                          ; A8A5
Msg_A_F7:
    .byte "@4Hey!That's Marlene!",$0A                               ; A8B0
Msg_A_F8:
    .byte "Hey!It's the flowerlady!Flower lady__",$0A               ; A8C6
Msg_A_F9:
    .byte "@6__So,you have to doas I say.",$0A                      ; A8EC
Msg_A_FA:
    .byte "@1__you're the\"                                         ; A90B
    .byte "lowest__",$0A                                            ; A91A
    .byte $FF,$FF                                                   ; A923
MsgTable_B:
    .word Msg_B_00, Msg_B_01, Msg_B_02, Msg_B_03                    ; A925
    .word Msg_B_04, Msg_B_05, Msg_B_06, Msg_B_07                    ; A92D
    .word Msg_B_08, Msg_B_09, Msg_B_0A, Msg_B_0B                    ; A935
    .word Msg_B_0C, Msg_B_0D, Msg_B_0E, Msg_B_0F                    ; A93D
    .word Msg_B_10, Msg_B_11, Msg_B_12, Msg_B_13                    ; A945
    .word Msg_B_14, Msg_B_15, Msg_B_16, Msg_B_17                    ; A94D
    .word Msg_B_18, Msg_B_19, Msg_B_1A, Msg_B_1B                    ; A955
    .word Msg_B_1C, Msg_B_1D, Msg_B_1E, Msg_B_1F                    ; A95D
    .word Msg_B_20, Msg_B_21, Msg_B_22, Msg_B_23                    ; A965
    .word Msg_B_24, Msg_B_25, Msg_B_26, Msg_B_27                    ; A96D
    .word Msg_B_28, Msg_B_29, Msg_B_2A, Msg_B_2B                    ; A975
    .word Msg_B_2C, Msg_B_2D, Msg_B_2E, Msg_B_2F                    ; A97D
    .word Msg_B_30, Msg_B_31, Msg_B_32, Msg_B_33                    ; A985
    .word Msg_B_34, Msg_B_35, Msg_B_36, Msg_B_37                    ; A98D
    .word Msg_B_38, Msg_B_39, Msg_B_3A, Msg_B_3B                    ; A995
    .word Msg_B_3C, Msg_B_3D, Msg_B_3E, Msg_B_3F                    ; A99D
    .word Msg_B_40, Msg_B_41, Msg_B_42, Msg_B_43                    ; A9A5
    .word Msg_B_44, Msg_B_45, Msg_B_46, Msg_B_47                    ; A9AD
    .word Msg_B_48, Msg_B_49, Msg_B_4A, Msg_B_4B                    ; A9B5
    .word Msg_B_4C, Msg_B_4D, Msg_B_4E, Msg_B_4F                    ; A9BD
    .word Msg_B_50, Msg_B_51, Msg_B_52, Msg_B_53                    ; A9C5
    .word Msg_B_54, Msg_B_55, Msg_B_56, Msg_B_57                    ; A9CD
    .word Msg_B_58, Msg_B_59, Msg_B_5A, Msg_B_5B                    ; A9D5
    .word Msg_B_5C, Msg_B_5D, Msg_B_5E, Msg_B_5F                    ; A9DD
    .word Msg_B_60, Msg_B_61, Msg_B_62, Msg_B_63                    ; A9E5
    .word Msg_B_64, Msg_B_65, Msg_B_66, Msg_B_67                    ; A9ED
    .word Msg_B_68, Msg_B_69, Msg_B_6A, Msg_B_6B                    ; A9F5
    .word Msg_B_6C, Msg_B_6D, Msg_B_6E, Msg_B_6F                    ; A9FD
    .word Msg_B_70, Msg_B_71, Msg_B_72, Msg_B_73                    ; AA05
    .word Msg_B_74, Msg_B_75, Msg_B_76, Msg_B_77                    ; AA0D
    .word Msg_B_78, Msg_B_79, Msg_B_7A, Msg_B_7B                    ; AA15
    .word Msg_B_7C, Msg_B_7D, Msg_B_7E, Msg_B_7F                    ; AA1D
    .word Msg_B_80, Msg_B_81, Msg_B_82, Msg_B_83                    ; AA25
    .word Msg_B_84, Msg_B_85, Msg_B_86, Msg_B_87                    ; AA2D
    .word Msg_B_88, Msg_B_89, Msg_B_8A, Msg_B_8B                    ; AA35
    .word Msg_B_8C, Msg_B_8D, Msg_B_8E, Msg_B_8F                    ; AA3D
    .word Msg_B_90, Msg_B_91, Msg_B_92, $0000                       ; AA45
    .word Msg_B_94, Msg_B_95, Msg_B_96, Msg_B_97                    ; AA4D
    .word Msg_B_98, Msg_B_99, Msg_B_9A, Msg_B_9B                    ; AA55
    .word Msg_B_9C, Msg_B_9D, Msg_B_9E, Msg_B_9F                    ; AA5D
    .word Msg_B_A0, Msg_B_A1, Msg_B_A2, Msg_B_A3                    ; AA65
Msg_B_00:
    .byte "@6I didn't want to dothis__using dirty\"                 ; AA6D
    .byte "tricks and taking\"                                      ; AA94
    .byte "hostages__But this\"                                     ; AAA6
    .byte "is how it is__no\"                                       ; AAB9
    .byte "compromises.So why\"                                     ; AACA
    .byte "don't we continue\"                                      ; AADD
    .byte "on as we did?",$0A                                       ; AAEF
Msg_B_01:
    .byte "@6Tomorrow is the\"                                      ; AAFD
    .byte "Temple of the\"                                          ; AB0F
    .byte "Ancients,right?I\"                                       ; AB1D
    .byte "know where it is soI'll tell you\"                       ; AB2E
    .byte "later.Of course,\"                                       ; AB4F
    .byte "we'll get there\"                                        ; AB60
    .byte "after the Shinra,\"                                      ; AB70
    .byte "but you'll have to\"                                     ; AB82
    .byte "deal with that.",$0A                                     ; AB95
Msg_B_02:
    .byte "@1__Well,we're\"                                         ; ABA5
    .byte "stuck__We'll have\"                                      ; ABB4
    .byte "to do what he says.",$0A                                 ; ABC6
Msg_B_03:
    .byte "@4I wonder if Marleneis all right__I\"                   ; ABDA
    .byte "wonder what\"                                            ; ABFF
    .byte "happened to Mom.",$0A                                    ; AC0B
Msg_B_04:
    .byte "@6What took you so\"                                     ; AC1C
    .byte "long,Cloud?Oh yeah,about the Temple ofthe Ancien"        ; AC2F
    .byte "ts.I\"                                                   ; AC5F
    .byte "think if we take\"                                       ; AC64
    .byte "the Tiny Bronco\"                                        ; AC75
    .byte "East towards the\"                                       ; AC85
    .byte "sea,we should be\"                                       ; AC96
    .byte "able to find it.\"                                       ; ACA7
    .byte "Well then,shall we\"                                     ; ACB8
    .byte "get goin? Time's a wastin",$0A                           ; ACCB
Msg_B_05:
    .byte "@4This is__the Templeof the Ancients__\"                 ; ACE5
    .byte "I__I know__I feel\"                                      ; AD0C
    .byte "it__the knowledge\"                                      ; AD1E
    .byte "of the Ancients__\"                                      ; AD30
    .byte "floating__You couldbecome one with thePlanet,but"        ; AD42
    .byte " you're\"                                                ; AD72
    .byte "stopping it with\"                                       ; AD7A
    .byte "the strength of\"                                        ; AD8B
    .byte "will.For the\"                                           ; AD9B
    .byte "future?For us?",$0A                                      ; ADA8
Msg_B_06:
    .byte "@1What are you\"                                         ; ADB7
    .byte "saying?Do you\"                                          ; ADC6
    .byte "understand?",$0A                                         ; ADD4
Msg_B_07:
    .byte "@4You're uneasy__But\"                                   ; ADE0
    .byte "happy?Because I'm\"                                      ; ADF5
    .byte "here?I'm sorry__I\"                                      ; AE07
    .byte "don't understand.I\"                                     ; AE19
    .byte "want to go inside!",$0A                                  ; AE2C
Msg_B_08:
    .byte "@4Hey!It's Tseng!",$0A                                   ; AE3F
Msg_B_09:
    .byte "@1Tseng?Of the Turks?",$0A                               ; AE51
Msg_B_0A:
    .byte "@CUh__I've been had.",$0A                                ; AE67
Msg_B_0B:
    .byte "@CIt's not the\"                                         ; AE7C
    .byte "Promised Land__\"                                        ; AE8B
    .byte "Sephiroth's\"                                            ; AE9B
    .byte "searching for__",$0A                                     ; AEA7
Msg_B_0C:
    .byte "@1Sephiroth?He's\"                                       ; AEB7
    .byte "inside!?",$0A                                            ; AEC8
Msg_B_0D:
    .byte "@CLook__for\"                                            ; AED1
    .byte "yourself__",$0A                                          ; AEDD
Msg_B_0E:
    .byte "@CDamn__Letting Aerisgo was the start__\"                ; AEE8
    .byte "of my__bad luck__\"                                      ; AF10
    .byte "The President__was\"                                     ; AF22
    .byte "wrong__",$0A                                             ; AF35
Msg_B_0F:
    .byte "@4You're wrong.The\"                                     ; AF3D
    .byte "Promised Land isn'tlike what you\"                       ; AF50
    .byte "imagined.",$0A                                           ; AF71
Msg_B_10:
    .byte "@4And,I'm not going\"                                    ; AF7B
    .byte "to help.Either way,there was no way\"                    ; AF8F
    .byte "Shinra could have\"                                      ; AFB3
    .byte "won.",$0A                                                ; AFC5
Msg_B_11:
    .byte "@C__pretty harsh.\"                                      ; AFCA
    .byte "Sounds like\"                                            ; AFDC
    .byte "something__you'd\"                                       ; AFE8
    .byte "say.",$0A                                                ; AFF9
Msg_B_12:
    .byte "@CThe Keystone__placeit__on__the altar__",$0A            ; AFFE
Msg_B_13:
    .byte "Got Keystone.",$0A                                       ; B027
Msg_B_14:
    .byte "@1You crying?",$0A                                       ; B035
Msg_B_15:
    .byte "@4__Tseng's with our\"                                   ; B043
    .byte "enemy,the Turks,butI've known him\"                      ; B058
    .byte "since we were\"                                          ; B07A
    .byte "little__There's nota lot of people I\"                   ; B088
    .byte "can say that about.In fact,there are\"                   ; B0AD
    .byte "probably only a\"                                        ; B0D2
    .byte "handful of people\"                                      ; B0E2
    .byte "in the world who\"                                       ; B0F4
    .byte "really know me.",$0A                                     ; B105
Msg_B_16:
    .byte "@1Let's put the\"                                        ; B115
    .byte "Keystone in.",$0A                                        ; B125
Msg_B_17:
    .byte "@4Words__feelings__Somany of them here.",$0A             ; B132
Msg_B_18:
    .byte "@3What a strange\"                                       ; B15A
    .byte "place.Do you think\"                                     ; B16B
    .byte "we're welcome here?",$0A                                 ; B17E
Msg_B_19:
    .byte "@4__Cloud!I know it'sgoing to be tough,\"                ; B192
    .byte "but__Don't give up!We can do it!",$0A                    ; B1BA
Msg_B_1A:
    .byte "@<Splendid.",$0A                                         ; B1DB
Msg_B_1B:
    .byte "@<A treasure house ofknowledge__",$0A                    ; B1E7
Msg_B_1C:
    .byte "@1I don't understand\"                                   ; B208
    .byte "what you're saying!",$0A                                 ; B21D
Msg_B_1D:
    .byte "@<Look well.",$0A                                        ; B231
Msg_B_1E:
    .byte "@1At what!?",$0A                                         ; B23E
Msg_B_1F:
    .byte "@<At that which adds\"                                   ; B24A
    .byte "to the knowledge\"                                       ; B25F
    .byte "of__",$0A                                                ; B270
Msg_B_20:
    .byte "@<I am becoming one\"                                    ; B275
    .byte "with the Planet.",$0A                                    ; B289
Msg_B_21:
    .byte "@<Mother__it's almosttime__Soon__we willbecome o"        ; B29A
    .byte "ne.",$0A                                                 ; B2CA
Msg_B_22:
    .byte "@4How do you intend\"                                    ; B2CE
    .byte "to become one with\"                                     ; B2E2
    .byte "the Planet?",$0A                                         ; B2F5
Msg_B_23:
    .byte "@<It's simple.Once\"                                     ; B301
    .byte "the Planet is hurt,it gathers Spirit\"                   ; B314
    .byte "Energy to heal the\"                                     ; B339
    .byte "injury.",$0A                                             ; B34C
Msg_B_24:
    .byte "@<The amount of\"                                        ; B354
    .byte "energy gathered\"                                        ; B364
    .byte "depends on the sizeof the injury.",$0A                   ; B374
Msg_B_25:
    .byte "@<__What would happenif there was an\"                   ; B396
    .byte "injury that\"                                            ; B3BB
    .byte "threatened the verylife of the Planet?Think how "        ; B3C7
    .byte "much\"                                                   ; B3F7
    .byte "energy would be\"                                        ; B3FC
    .byte "gathered!",$0A                                           ; B40C
Msg_B_26:
    .byte "@<Ha ha ha.And at thecenter of that\"                    ; B416
    .byte "injury,will be me.\"                                     ; B43A
    .byte "All that boundless\"                                     ; B44D
    .byte "energy will be\"                                         ; B460
    .byte "mine.",$0A                                               ; B46F
Msg_B_27:
    .byte "@<By merging with allthe energy of the\"                 ; B475
    .byte "Planet,I will\"                                          ; B49C
    .byte "become a new life\"                                      ; B4AA
    .byte "form,a new\"                                             ; B4BC
    .byte "existence.Melding\"                                      ; B4C7
    .byte "with the Planet__I\"                                     ; B4D9
    .byte "will cease to existas I am now.Only tobe reborn "        ; B4EC
    .byte "as a God\"                                               ; B51C
    .byte "to rule over every\"                                     ; B525
    .byte "soul.",$0A                                               ; B538
Msg_B_28:
    .byte "@4An injury powerful\"                                   ; B53E
    .byte "enough to destroy\"                                      ; B553
    .byte "the Planet?Injure__the Planet?",$0A                      ; B565
Msg_B_29:
    .byte "@<Behold that mural.\"                                   ; B584
    .byte "The Ultimate\"                                           ; B599
    .byte "Destructive Magic__Meteor.",$0A                          ; B5A6
Msg_B_2A:
    .byte "@1That'll never\"                                        ; B5C1
    .byte "happen!",$0A                                             ; B5D1
Msg_B_2B:
    .byte "@1Where are you!\"                                       ; B5D9
    .byte "Sephiroth!",$0A                                          ; B5EA
Msg_B_2C:
    .byte "@4Wait!Cloud!",$0A                                       ; B5F5
Msg_B_2D:
    .byte "@4Cloud!",$0A                                            ; B603
Msg_B_2E:
    .byte "@3Hey,Cloud!",$0A                                        ; B60C
Msg_B_2F:
    .byte "@1Ha ha ha__Black\"                                      ; B619
    .byte "Materia.Ha ha ha__\"                                     ; B62B
    .byte "Call Meteor.",$0A                                        ; B63E
Msg_B_30:
    .byte "@4Cloud!Get a hold ofyourself!",$0A                      ; B64B
Msg_B_31:
    .byte "@1Cloud__I'm__Cloud__",$0A                               ; B66A
Msg_B_32:
    .byte "@1How should I?",$0A                                     ; B680
Msg_B_33:
    .byte "@1__I remember!I\"                                       ; B690
    .byte "remember my way.",$0A                                    ; B6A1
Msg_B_34:
    .byte "@4__Cloud.",$0A                                          ; B6B2
Msg_B_35:
    .byte "@1Mm?What's wrong?Is\"                                   ; B6BD
    .byte "something wrong?",$0A                                    ; B6D2
Msg_B_36:
    .byte "@4__It's nothing so\"                                    ; B6E3
    .byte "don't worry about\"                                      ; B6F7
    .byte "it.",$0A                                                 ; B709
Msg_B_37:
    .byte "@4Right,Cloud!It's\"                                     ; B70D
    .byte "nothing.",$0A                                            ; B720
Msg_B_38:
    .byte "@4Sephiroth got away.",$0A                               ; B729
Msg_B_39:
    .byte "@1__Don't worry aboutit.I understood\"                   ; B73F
    .byte "what he was saying.",$0A                                 ; B764
Msg_B_3A:
    .byte "@1So this must be\"                                      ; B778
    .byte "Meteor,right?",$0A                                       ; B78A
Msg_B_3B:
    .byte "@3Is something going\"                                   ; B798
    .byte "to fall from the\"                                       ; B7AD
    .byte "sky?",$0A                                                ; B7BE
Msg_B_3C:
    .byte "@4__this must be\"                                       ; B7C3
    .byte "magic.Just what\"                                        ; B7D4
    .byte "Sephiroth was\"                                          ; B7E4
    .byte "saying.",$0A                                             ; B7F2
Msg_B_3D:
    .byte "@4The Ultimate\"                                         ; B7FA
    .byte "Destructive Magic,\"                                     ; B809
    .byte "Meteor.It finds\"                                        ; B81C
    .byte "small drifting\"                                         ; B82C
    .byte "planets with its\"                                       ; B83B
    .byte "magic.",$0A                                              ; B84C
Msg_B_3E:
    .byte "@4And then collides\"                                    ; B853
    .byte "with them.This\"                                         ; B867
    .byte "Planet might get\"                                       ; B876
    .byte "wiped out\"                                              ; B887
    .byte "entirely__",$0A                                          ; B891
Msg_B_3F:
    .byte "@1Sephiroth!?",$0A                                       ; B89C
Msg_B_40:
    .byte "@<Ha ha ha__It is notme.",$0A                            ; B8AA
Msg_B_41:
    .byte "@1What is this?",$0A                                     ; B8C3
Msg_B_42:
    .byte "@4There's something\"                                    ; B8D3
    .byte "written on it.",$0A                                      ; B8E7
Msg_B_43:
    .byte "@4__B.l.a.c.k__M.a.t.e.r.i.a.",$0A                       ; B8F6
Msg_B_44:
    .byte "@1Black Materia?",$0A                                    ; B914
Msg_B_45:
    .byte "@4Hey!__Black\"                                          ; B925
    .byte "Materia.What shouldwe do,Cloud?",$0A                     ; B933
Msg_B_46:
    .byte "@1Shake it?",$0A                                         ; B953
Msg_B_47:
    .byte "@4Wait a minute.I'll\"                                   ; B95F
    .byte "ask!",$0A                                                ; B974
Msg_B_48:
    .byte "@4I don't\"                                              ; B979
    .byte "understand__",$0A                                        ; B983
Msg_B_49:
    .byte "@4What?Really?",$0A                                      ; B990
Msg_B_4A:
    .byte "@4They said that the\"                                   ; B99F
    .byte "Temple itself is\"                                       ; B9B4
    .byte "the Black Materia.",$0A                                  ; B9C5
Msg_B_4B:
    .byte "@1What do they mean?",$0A                                ; B9D8
Msg_B_4C:
    .byte "@4So,this whole\"                                        ; B9ED
    .byte "building is the\"                                        ; B9FD
    .byte "Black Materia?",$0A                                      ; BA0D
Msg_B_4D:
    .byte "@1This huge Temple?\"                                    ; BA1C
    .byte "This is the Black\"                                      ; BA30
    .byte "Materia!?Then no\"                                       ; BA42
    .byte "one could take it.",$0A                                  ; BA53
Msg_B_4E:
    .byte "@4Hmm,it's pretty\"                                      ; BA66
    .byte "hard.You see this\"                                      ; BA78
    .byte "is a model of the\"                                      ; BA8A
    .byte "Temple.And inside\"                                      ; BA9C
    .byte "it is a device,\"                                        ; BAAE
    .byte "which gets smaller\"                                     ; BABE
    .byte "each time you solvea puzzle.As the\"                     ; BAD1
    .byte "model becomes\"                                          ; BAF4
    .byte "smaller,you become\"                                     ; BB02
    .byte "smaller too.Until\"                                      ; BB15
    .byte "it's small enough\"                                      ; BB27
    .byte "to fit in the palm\"                                     ; BB39
    .byte "of your hand.",$0A                                       ; BB4C
Msg_B_4F:
    .byte "@1So,if we solve the\"                                   ; BB5A
    .byte "puzzles,the Black\"                                      ; BB6F
    .byte "Materia will get\"                                       ; BB81
    .byte "smaller and smallerand we can take it\"                  ; BB92
    .byte "out?",$0A                                                ; BBB8
Msg_B_50:
    .byte "@4Yes,but there's onething__You can onlyanswer p"        ; BBBD
    .byte "uzzles\"                                                 ; BBED
    .byte "inside the Temple.\"                                     ; BBF4
    .byte "So,anyone who\"                                          ; BC07
    .byte "solves the puzzle\"                                      ; BC15
    .byte "will be crushed by\"                                     ; BC27
    .byte "the Temple.",$0A                                         ; BC3A
Msg_B_51:
    .byte "@1I see__the Ancientsdidn't want\"                       ; BC46
    .byte "dangerous magic to\"                                     ; BC67
    .byte "be taken out of theTemple so easily__",$0A               ; BC7A
Msg_B_52:
    .byte "@3Let's just leave\"                                     ; BCA0
    .byte "it,OK?",$0A                                              ; BCB3
Msg_B_53:
    .byte "@1No.We've got to\"                                      ; BCBA
    .byte "think of a way to\"                                      ; BCCC
    .byte "get it out.Because\"                                     ; BCDE
    .byte "Sephiroth has lots\"                                     ; BCF1
    .byte "of different\"                                           ; BD04
    .byte "flunkies.It's\"                                          ; BD11
    .byte "nothing to him to\"                                      ; BD1F
    .byte "throw their lives\"                                      ; BD31
    .byte "away to get the\"                                        ; BD43
    .byte "Black Materia.",$0A                                      ; BD53
Msg_B_54:
    .byte "@1This place isn't\"                                     ; BD62
    .byte "safe.",$0A                                               ; BD75
Msg_B_55:
    .byte "@4So what are we\"                                       ; BD7B
    .byte "going to do?",$0A                                        ; BD8C
Msg_B_56:
    .byte "@6Don't forget about\"                                   ; BD99
    .byte "me.Everything you\"                                      ; BDAE
    .byte "said makes perfect\"                                     ; BDC0
    .byte "sense!You can use\"                                      ; BDD3
    .byte "my stuffed body forthe future of the\"                   ; BDE5
    .byte "Planet.",$0A                                             ; BE0A
Msg_B_57:
    .byte "@1We can't let\"                                         ; BE12
    .byte "Sephiroth get his\"                                      ; BE21
    .byte "hands on the Black\"                                     ; BE33
    .byte "Materia.And we\"                                         ; BE46
    .byte "can't let the\"                                          ; BE55
    .byte "Shinra get theirs\"                                      ; BE63
    .byte "on it either.",$0A                                       ; BE75
Msg_B_58:
    .byte "@6But Cloud.There's\"                                    ; BE83
    .byte "really nothing elseyou can do.\"                         ; BE97
    .byte "Everyone,please\"                                        ; BEB6
    .byte "trust me.",$0A                                           ; BEC6
Msg_B_59:
    .byte "@1I guess we have no\"                                   ; BED0
    .byte "choice.",$0A                                             ; BEE5
Msg_B_5A:
    .byte "@6All righty then!\"                                     ; BEED
    .byte "Leave it all to me!Please hurry,you'vegot to get"        ; BF00
    .byte " out of\"                                                ; BF30
    .byte "there!I'll be\"                                          ; BF38
    .byte "waiting at the\"                                         ; BF46
    .byte "exit!",$0A                                               ; BF55
Msg_B_5B:
    .byte "@1It's warm__",$0A                                       ; BF5B
Msg_B_5C:
    .byte "@1This isn't good__",$0A                                 ; BF69
Msg_B_5D:
    .byte "@4Cloud__behind you.",$0A                                ; BF7D
Msg_B_5E:
    .byte "@6Sorry to keep you\"                                    ; BF92
    .byte "waiting!It's me!\"                                       ; BFA6
    .byte "I'll handle the\"                                        ; BFB7
    .byte "rest!",$0A                                               ; BFC7
Msg_B_5F:
    .byte "@6Well,everyone__Takecare of yourselves!",$0A            ; BFCD
Msg_B_60:
    .byte "@4CaitSith__",$0A                                        ; BFF6
Msg_B_61:
    .byte "@4Come on,Cloud__Say\"                                   ; C003
    .byte "something.",$0A                                          ; C018
Msg_B_62:
    .byte "@1I'm not good at\"                                      ; C023
    .byte "this.",$0A                                               ; C035
Msg_B_63:
    .byte "@6Mmm,I understand.I\"                                   ; C03B
    .byte "feel the same too.",$0A                                  ; C050
Msg_B_64:
    .byte "@4Why don't you read\"                                   ; C063
    .byte "our fortunes?",$0A                                       ; C078
Msg_B_65:
    .byte "@6Say,that's right__Ihaven't done it in\"                ; C086
    .byte "a while,huh?I'm so\"                                     ; C0AE
    .byte "excited.Right or\"                                       ; C0C1
    .byte "wrong,I'm still thesame 'ol me.Now,\"                    ; C0D2
    .byte "what should I\"                                          ; C0F6
    .byte "predict?",$0A                                            ; C104
Msg_B_66:
    .byte "@4Hmm,let's see how\"                                    ; C10D
    .byte "compatible Cloud\"                                       ; C121
    .byte "and I are!",$0A                                          ; C132
Msg_B_67:
    .byte "@6That'll cost ya.\"                                     ; C13D
    .byte "Exactly one date!",$0A                                   ; C150
Msg_B_68:
    .byte "@6Here I go!",$0A                                        ; C162
Msg_B_69:
    .byte "@6This isn't good.I\"                                    ; C16F
    .byte "can't say it.Poor\"                                      ; C183
    .byte "Tifa.",$0A                                               ; C195
Msg_B_6A:
    .byte "@4No!Tell me!I\"                                         ; C19B
    .byte "promise I won't getmad!",$0A                             ; C1AA
Msg_B_6B:
    .byte "@6Is that so?Then\"                                      ; C1C2
    .byte "I'll tell you.Looksgood.You are\"                        ; C1D4
    .byte "perfect for each\"                                       ; C1F4
    .byte "other!Aeris's star\"                                     ; C205
    .byte "and Cloud's star!\"                                      ; C218
    .byte "They show a great\"                                      ; C22A
    .byte "future!Cloud,I'll\"                                      ; C23C
    .byte "be your matchmaker,preacher__I'll do\"                   ; C24E
    .byte "whatever you want\"                                      ; C273
    .byte "me to!You just callme when it all\"                      ; C285
    .byte "happens!",$0A                                            ; C2A7
Msg_B_6C:
    .byte "@6Thank you for\"                                        ; C2B0
    .byte "believing in me,\"                                       ; C2C0
    .byte "knowing that I was\"                                     ; C2D1
    .byte "a spy.This is the\"                                      ; C2E4
    .byte "final,final\"                                            ; C2F6
    .byte "farewell!",$0A                                           ; C302
Msg_B_6D:
    .byte "@4Be strong CaitSith!",$0A                               ; C30C
Msg_B_6E:
    .byte "@6She told me to 'Be\"                                   ; C322
    .byte "strong.' I feel so\"                                     ; C337
    .byte "happy.",$0A                                              ; C34A
    .res 42, $30                                                    ; C351
Msg_B_71:
    .byte "@6This must be it!TheAncients sure did agreat jo"        ; C37B
    .byte "b making\"                                               ; C3AB
    .byte "this.",$0A                                               ; C3B4
Msg_B_72:
    .byte "@6I can protect the\"                                    ; C3BA
    .byte "Planet too!I'm\"                                         ; C3CE
    .byte "kinda embarrassed__",$0A                                 ; C3DD
Msg_B_73:
    .byte "@6There's plenty of\"                                    ; C3F1
    .byte "stuffed toys like\"                                      ; C405
    .byte "my body around,but\"                                     ; C417
    .byte "there's only one\"                                       ; C42A
    .byte "me!",$0A                                                 ; C43B
Msg_B_74:
    .byte "@6Don't forget me\"                                      ; C43F
    .byte "even if another\"                                        ; C451
    .byte "CaitSith comes\"                                         ; C461
    .byte "along.",$0A                                              ; C470
Msg_B_75:
    .byte "@6Good bye,then!I\"                                      ; C477
    .byte "guess I'm off to\"                                       ; C489
    .byte "save the Planet__",$0A                                   ; C49A
Msg_B_76:
    .byte "@1This's the Black\"                                     ; C4AC
    .byte "Materia__",$0A                                           ; C4BF
Msg_B_77:
    .byte "@1As long as we have\"                                   ; C4C9
    .byte "this,Sephiroth\"                                         ; C4DE
    .byte "won't be able to\"                                       ; C4ED
    .byte "use Meteor.",$0A                                         ; C4FE
Msg_B_78:
    .byte "Got Black",$87,".",$0A                                   ; C50A
Msg_B_79:
    .byte "@1Mmm? Can we use \"                                     ; C516
    .byte "it?",$0A                                                 ; C529
    .byte $30,$30,$30,$0A                                           ; C52D
Msg_B_7A:
    .byte "@4Nope,we can't use\"                                    ; C531
    .byte "it right now.You\"                                       ; C545
    .byte "need great\"                                             ; C556
    .byte "spiritual power to\"                                     ; C561
    .byte "use it.",$0A                                             ; C574
Msg_B_7B:
    .byte "@1You mean lots of\"                                     ; C57C
    .byte "Spiritual energy?",$0A                                   ; C58F
Msg_B_7C:
    .byte "@4That's right.One\"                                     ; C5A1
    .byte "person's power\"                                         ; C5B4
    .byte "alone won't do it.\"                                     ; C5C3
    .byte "Somewhere special.\"                                     ; C5D6
    .byte "Where there's\"                                          ; C5E9
    .byte "plenty of the\"                                          ; C5F7
    .byte "Planet's energy__Ohyeah!The Promised\"                   ; C605
    .byte "Land!",$0A                                               ; C62A
Msg_B_7D:
    .byte "@1The Promised Land?\"                                   ; C630
    .byte "No,but__",$0A                                            ; C645
Msg_B_7E:
    .byte "@4Sephiroth is\"                                         ; C64E
    .byte "different.He's not\"                                     ; C65D
    .byte "an Ancient.",$0A                                         ; C670
Msg_B_7F:
    .byte "@1He shouldn't be\"                                      ; C67C
    .byte "able to find the\"                                       ; C68E
    .byte "Promised Land.",$0A                                      ; C69F
Msg_B_80:
    .byte "@<__Ah,but I have.",$0A                                  ; C6AE
Msg_B_81:
    .byte "@<I'm far superior tothe Ancients.I\"                    ; C6C1
    .byte "became a traveler\"                                      ; C6E5
    .byte "of the Lifestream\"                                      ; C6F7
    .byte "and gained the\"                                         ; C709
    .byte "knowledge and\"                                          ; C718
    .byte "wisdom of the\"                                          ; C726
    .byte "Ancients.I also\"                                        ; C734
    .byte "gained the\"                                             ; C744
    .byte "knowledge and\"                                          ; C74F
    .byte "wisdom of those\"                                        ; C75D
    .byte "after the\"                                              ; C76D
    .byte "extinction of the\"                                      ; C777
    .byte "Ancients.And soon,Iwill create the\"                     ; C789
    .byte "future.",$0A                                             ; C7AC
Msg_B_82:
    .byte "@4I won't let you do\"                                   ; C7B4
    .byte "it!The future is\"                                       ; C7C9
    .byte "not only yours!",$0A                                     ; C7DA
Msg_B_83:
    .byte "@<Ha,ha,ha__I wonder?",$0A                               ; C7EA
Msg_B_84:
    .byte "@<Wake up!",$0A                                          ; C800
Msg_B_85:
    .byte "@1Sh__shut up!",$0A                                      ; C80B
Msg_B_86:
    .byte "@<There,Cloud__good\"                                    ; C81A
    .byte "boy.",$0A                                                ; C82E
Msg_B_87:
    .byte "@1The__Noise__",$0A                                      ; C833
Msg_B_88:
    .byte "@1Wa__aa__aa",$0A                                        ; C842
Msg_B_89:
    .byte "@<__Well done.",$0A                                      ; C84F
Msg_B_8A:
    .byte "@4Cloud,are you all\"                                    ; C85E
    .byte "right?",$0A                                              ; C872
Msg_B_8B:
    .byte "@1__I gave the Black\"                                   ; C879
    .byte "Materia to\"                                             ; C88E
    .byte "Sephiroth_?",$0A                                         ; C899
Msg_B_8C:
    .byte "@1Wha__what did I\"                                      ; C8A5
    .byte "do__tell me,Aeris.",$0A                                  ; C8B7
Msg_B_8D:
    .byte "@4Cloud__be strong,\"                                    ; C8CA
    .byte "OK?",$0A                                                 ; C8DE
Msg_B_8E:
    .byte "@1__Urrgh__What have\"                                   ; C8E2
    .byte "I done!?",$0A                                            ; C8F7
Msg_B_8F:
    .byte "@4Cloud__you haven't\"                                   ; C900
    .byte "done anything.It's\"                                     ; C915
    .byte "not your fault.",$0A                                     ; C928
    .res 56, $30                                                    ; C938
Msg_B_92:
    .byte "@1Everything is\"                                        ; C970
    .byte "white__What did I\"                                      ; C980
    .byte "do?I don't rememberanything__My\"                        ; C992
    .byte "memory__since\"                                          ; C9B2
    .byte "when_?If\"                                               ; C9C0
    .byte "everything's a\"                                         ; C9C9
    .byte "dream,don't wake\"                                       ; C9D8
    .byte "me.",$0A                                                 ; C9E9
Msg_B_94:
    .byte "@4Cloud,can you hear\"                                   ; C9ED
    .byte "me?",$0A                                                 ; CA02
Msg_B_95:
    .byte "@1Yeah,I hear you.\"                                     ; CA06
    .byte "Sorry for what\"                                         ; CA19
    .byte "happened.",$0A                                           ; CA28
Msg_B_96:
    .byte "@4Don't worry about\"                                    ; CA32
    .byte "it.",$0A                                                 ; CA46
Msg_B_97:
    .byte "@1__I can't help it__",$0A                               ; CA4A
Msg_B_98:
    .byte "@4Oh__",$0A                                              ; CA60
Msg_B_99:
    .byte "@4Then,why don't you\"                                   ; CA67
    .byte "REALLY worry about\"                                     ; CA7C
    .byte "it?",$0A                                                 ; CA8F
Msg_B_9A:
    .byte "@4And let me handle\"                                    ; CA93
    .byte "Sephiroth.",$0A                                          ; CAA7
Msg_B_9B:
    .byte "@4And Cloud,you take\"                                   ; CAB2
    .byte "care of yourself.",$0A                                   ; CAC7
Msg_B_9C:
    .byte "@4So you don't have abreakdown,okay?",$0A                ; CAD9
Msg_B_9D:
    .byte "@4This forest leads\"                                    ; CAFE
    .byte "to the City of the\"                                     ; CB12
    .byte "Ancients__and is\"                                       ; CB25
    .byte "called Sleeping\"                                        ; CB36
    .byte "Forest.It's only a\"                                     ; CB46
    .byte "matter of time\"                                         ; CB59
    .byte "before Sephiroth\"                                       ; CB68
    .byte "uses Meteor.That's\"                                     ; CB79
    .byte "why I'm going to\"                                       ; CB8C
    .byte "protect it.Only a\"                                      ; CB9D
    .byte "survivor of the\"                                        ; CBAF
    .byte "Cetra,like me,can\"                                      ; CBBF
    .byte "do it.",$0A                                              ; CBD1
Msg_B_9E:
    .byte "@4The secret is just\"                                   ; CBD8
    .byte "up here.",$0A                                            ; CBED
Msg_B_9F:
    .byte "@4At least it should\"                                   ; CBF6
    .byte "be__I feel it.It\"                                       ; CC0B
    .byte "feels like I'm\"                                         ; CC1C
    .byte "being led by\"                                           ; CC2B
    .byte "something.",$0A                                          ; CC38
Msg_B_A0:
    .byte "@4Then,I'll be going\"                                   ; CC43
    .byte "now.I'll come back\"                                     ; CC58
    .byte "when it's all over.",$0A                                 ; CC6B
Msg_B_A1:
    .byte "@1Aeris?",$0A                                            ; CC7F
Msg_B_A2:
    .byte "@<Hmm__She's thinkingof interfering?She\"                ; CC88
    .byte "will be a difficultone,don't you\"                       ; CCB0
    .byte "think?",$0A                                              ; CCD1
Msg_B_A3:
    .byte "@<We must stop that\"                                    ; CCD8
    .byte "girl soon.",$0A                                          ; CCEC
Msg_A_88:
    .byte "@1Hmm? A VCR and a\"                                     ; CCF7
    .byte "set of video tapes.Let's see what's\"                    ; CD0A
    .byte "on them.",$0A                                            ; CD2E
Msg_A_89:
    .byte "Tape 1: The\"                                            ; CD37
    .byte "original crisis\"                                        ; CD43
    .byte " \"                                                      ; CD53
    .byte " \"                                                      ; CD55
    .byte "Gast: Camera's\"                                         ; CD57
    .byte "ready!, Then\"                                           ; CD66
    .byte "Ifalna, please tellus about the Cetra.Ifalna: 20"        ; CD73
    .byte "00 years ago, our ancestors,the Cetra, heard\"           ; CDA3
    .byte "the cries of the\"                                       ; CDD0
    .byte "Planet. The first\"                                      ; CDE1
    .byte "ones to discover\"                                       ; CDF3
    .byte "the Planet's wound\"                                     ; CE04
    .byte "were the Cetra at\"                                      ; CE17
    .byte "the Knowlespole.\"                                       ; CE29
    .byte " \"                                                      ; CE3A
    .byte " \"                                                      ; CE3C
    .byte " \"                                                      ; CE3E
    .byte "Gast: Tell us\"                                          ; CE40
    .byte "Ifalna__where is\"                                       ; CE4E
    .byte "Knowlespole?\"                                           ; CE5F
    .byte " \"                                                      ; CE6C
    .byte "Ifalna: Knowlespolerefers to this\"                      ; CE6E
    .byte "area. The Cetra\"                                        ; CE90
    .byte "then began a\"                                           ; CEA0
    .byte "planet-reading.\"                                        ; CEAD
    .byte " \"                                                      ; CEBD
    .byte " \"                                                      ; CEBF
    .byte " \"                                                      ; CEC1
    .byte "Gast: Ifalna, what exactly does\"                        ; CEC3
    .byte "Planet-reading\"                                         ; CEE3
    .byte "entail?\"                                                ; CEF2
    .byte "Ifalna: __I can't\"                                      ; CEFA
    .byte "explain it very\"                                        ; CF0C
    .byte "well, but it's\"                                         ; CF1C
    .byte "like having a\"                                          ; CF2B
    .byte "conversation with\"                                      ; CF39
    .byte "the Planet__It saidsomething fell fromthe sky ma"        ; CF4B
    .byte "king a\"                                                 ; CF7B
    .byte "large wound.\"                                           ; CF82
    .byte "Thousands of Cetra\"                                     ; CF8F
    .byte "pulled together,\"                                       ; CFA2
    .byte "trying to heal the\"                                     ; CFB3
    .byte "Planet__But, due tothe severity of thewound, it "        ; CFC6
    .byte "was only able to heal\"                                  ; CFF6
    .byte "itself, over many\"                                      ; D00C
    .byte "years.\"                                                 ; D01E
    .byte " \"                                                      ; D025
    .byte " \"                                                      ; D027
    .byte "Gast: Do the\"                                           ; D029
    .byte "Ancients,rather,\"                                       ; D036
    .byte "the Cetra, have\"                                        ; D047
    .byte "special powers to\"                                      ; D057
    .byte "heal the Planet?\"                                       ; D069
    .byte " \"                                                      ; D07A
    .byte " \"                                                      ; D07C
    .byte " \"                                                      ; D07E
    .byte "Ifalna: No,it's notthat kind of power.The life f"        ; D080
    .byte "orce of\"                                                ; D0B0
    .byte "all living things\"                                      ; D0B8
    .byte "on this Planet\"                                         ; D0CA
    .byte "becomes the energy.The Cetra tried\"                     ; D0D9
    .byte "desperately to\"                                         ; D0FC
    .byte "cultivate the land so as not to\"                        ; D10B
    .byte "diminish the neededenergy__\"                            ; D12B
    .byte "Gast: Hmm, even\"                                        ; D147
    .byte "here so close to\"                                       ; D157
    .byte "the North Cave, thesnow never melts.\"                   ; D168
    .byte "Is that because theplanet's energy is gathered h"        ; D18D
    .byte "ere to\"                                                 ; D1BD
    .byte "heal its injury?\"                                       ; D1C4
    .byte "Ifalna: Yes, the\"                                       ; D1D5
    .byte "energy that was\"                                        ; D1E6
    .byte "needed to heal the Planet withered\"                     ; D1F6
    .byte "away the land__thenthe Planet__The\"                     ; D219
    .byte "Planet tried to\"                                        ; D23C
    .byte "persuade the Cetra to leave the\"                        ; D24C
    .byte "Knowlespole, but__\"                                     ; D26C
    .byte "When the Cetra__\"                                       ; D27F
    .byte "were preparing to\"                                      ; D290
    .byte "part with the land they loved__That's when it ap"        ; D2A2
    .byte "peared!\"                                                ; D2D2
    .byte "It looked like__our__our dead mothers\"                  ; D2DA
    .byte "__and our dead\"                                         ; D300
    .byte "brothers. Showing\"                                      ; D30F
    .byte "us spectres of\"                                         ; D321
    .byte "their past.\"                                            ; D330
    .byte " \"                                                      ; D33C
    .byte " \"                                                      ; D33E
    .byte " \"                                                      ; D340
    .byte "Gast: Who is the\"                                       ; D342
    .byte "person that\"                                            ; D353
    .byte "appeared at the\"                                        ; D35F
    .byte "North Cave? I\"                                          ; D36F
    .byte "haven't any idea.\"                                      ; D37D
    .byte " \"                                                      ; D38F
    .byte " \"                                                      ; D391
    .byte " \"                                                      ; D393
    .byte "Ifalna:That's\"                                          ; D395
    .byte "when the one who\"                                       ; D3A3
    .byte "injured the Planet\"                                     ; D3B4
    .byte "__or the ",$22,"Crisis\"                                 ; D3C7
    .byte "from the sky",$22," as wecall him, came.He\"             ; D3D8
    .byte "first approached asa friend, deceived\"                  ; D3FD
    .byte "them, and finally__gave them the\"                       ; D423
    .byte "virus. The Cetra\"                                       ; D444
    .byte "were attacked by\"                                       ; D455
    .byte "the virus and went mad__transforming\"                   ; D466
    .byte "into monsters.\"                                         ; D48B
    .byte "Then, just as he\"                                       ; D49A
    .byte "had at the\"                                             ; D4AB
    .byte "Knowlespole. He\"                                        ; D4B6
    .byte "approached other\"                                       ; D4C6
    .byte "Cetra clans__\"                                          ; D4D7
    .byte "infecting them\"                                         ; D4E5
    .byte "with__the virus__\"                                      ; D4F4
    .byte " \"                                                      ; D506
    .byte " \"                                                      ; D508
    .byte "Gast: You don't\"                                        ; D50A
    .byte "look well__Let's\"                                       ; D51A
    .byte "call it a day.\"                                         ; D52B
    .byte " \"                                                      ; D53A
    .byte " \"                                                      ; D53C
    .byte " \"                                                      ; D53E
    .byte " \"                                                      ; D540
    .byte " \"                                                      ; D542
    .byte "Tape 2:\"                                                ; D544
    .byte "What is Weapon?\"                                        ; D54C
    .byte " \"                                                      ; D55C
    .byte " \"                                                      ; D55E
    .byte "Gast: Ifalna, can\"                                      ; D560
    .byte "you comment on the thing called\"                        ; D572
    .byte "Weapon?\"                                                ; D592
    .byte "Ifalna: Yes,\"                                           ; D59A
    .byte "Professor. The one the Professor\"                       ; D5A7
    .byte "mistook for a\"                                          ; D5C8
    .byte "Cetra__was named\"                                       ; D5D6
    .byte "Jenova. That is the",$22,"Crisis from the\"              ; D5E7
    .byte "Sky",$22,". The Planet\"                                 ; D60B
    .byte "knew it had to\"                                         ; D61C
    .byte "destroy the\"                                            ; D62B
    .byte $22,"Crisis from the\"                                    ; D637
    .byte "sky",$22," You see, as\"                                 ; D648
    .byte "long as Jenova\"                                         ; D659
    .byte "exists, the Planet will never be able to fully h"        ; D668
    .byte "eal\"                                                    ; D698
    .byte "itself.\"                                                ; D69C
    .byte " \"                                                      ; D6A4
    .byte " \"                                                      ; D6A6
    .byte " \"                                                      ; D6A8
    .byte "Gast: Back then,\"                                       ; D6AA
    .byte "Weapon was a\"                                           ; D6BB
    .byte "weapon the Planet\"                                      ; D6C8
    .byte "produced of its ownwill?\"                               ; D6DA
    .byte " \"                                                      ; D6F3
    .byte " \"                                                      ; D6F5
    .byte " \"                                                      ; D6F7
    .byte "Ifalna: Yes, but__\"                                     ; D6F9
    .byte "There is no record of Weapon ever\"                      ; D70C
    .byte "being used. A smallnumber of the\"                       ; D72E
    .byte "surviving Cetra\"                                        ; D74F
    .byte "defeated Jenova andconfined it. The\"                    ; D75F
    .byte "Planet produced\"                                        ; D783
    .byte "Weapon__But it was no longer necessaryto use it."        ; D793
    .byte " To this day Weapon remains asleep somewhere ont"        ; D7C3
    .byte "he Planet. Even\"                                        ; D7F3
    .byte "though Jenova is\"                                       ; D803
    .byte "confined, it could come back to life\"                   ; D814
    .byte "at some time__The\"                                      ; D839
    .byte "Planet has not\"                                         ; D84B
    .byte "fully healed itselfyet. It is still\"                    ; D85A
    .byte "watching Jenova.\"                                       ; D87E
    .byte " \"                                                      ; D88F
    .byte "Gast: Where is\"                                         ; D891
    .byte "Weapon?\"                                                ; D8A0
    .byte " \"                                                      ; D8A8
    .byte " \"                                                      ; D8AA
    .byte "Ifalna: I don't\"                                        ; D8AC
    .byte "know__I can't hear the voice of the\"                    ; D8BC
    .byte "Planet well__Times\"                                     ; D8E0
    .byte "__have changed. ThePlanet__is\"                          ; D8F3
    .byte "probably watching\"                                      ; D911
    .byte "this situation\"                                         ; D923
    .byte "closely.\"                                               ; D932
    .byte " \"                                                      ; D93B
    .byte " \"                                                      ; D93D
    .byte " \"                                                      ; D93F
    .byte "Gast: __Thank you, Ifalna, that will\"                   ; D941
    .byte "be all for today.\"                                      ; D966
    .byte " \"                                                      ; D978
    .byte " \"                                                      ; D97A
    .byte " \"                                                      ; D97C
    .byte " \"                                                      ; D97E
    .byte " \"                                                      ; D980
    .byte "Tape 3:\"                                                ; D982
    .byte "Daughter's Record: 10th Day after\"                      ; D98A
    .byte "birth\"                                                  ; D9AC
    .byte "Ifalna: What are\"                                       ; D9B2
    .byte "you doing, Profes__I mean, honey?\"                      ; D9C3
    .byte " \"                                                      ; D9E5
    .byte "Gast: Oh, I'm\"                                          ; D9E7
    .byte "thinking of taping it on video. But,\"                   ; D9F5
    .byte "the video's not\"                                        ; DA1A
    .byte "working right__\"                                        ; DA2A
    .byte " \"                                                      ; DA3A
    .byte " \"                                                      ; DA3C
    .byte " \"                                                      ; DA3E
    .byte "Ifalna: What are\"                                       ; DA40
    .byte "you going to tape? Is there still\"                      ; DA51
    .byte "something I haven'tmentioned?\"                          ; DA73
    .byte " \"                                                      ; DA91
    .byte " \"                                                      ; DA93
    .byte " \"                                                      ; DA95
    .byte "Gast: No, that's\"                                       ; DA97
    .byte "not it. I'm going\"                                      ; DAA8
    .byte "to record my\"                                           ; DABA
    .byte "beautiful daughter.And when she's\"                      ; DAC7
    .byte "sleeping, her\"                                          ; DAE9
    .byte "face__looks like anangel.\"                              ; DAF7
    .byte "Ifalna: First, we\"                                      ; DB11
    .byte "have to figure out her name. We can\"                    ; DB23
    .byte "take the video\"                                         ; DB47
    .byte "later!\"                                                 ; DB56
    .byte " \"                                                      ; DB5D
    .byte " \"                                                      ; DB5F
    .byte " \"                                                      ; DB61
    .byte "Gast: I've already decided! Her name\"                   ; DB63
    .byte "will be Aerith.            \"                            ; DB88
    .byte "That's that!\"                                           ; DBA4
    .byte " \"                                                      ; DBB1
    .byte " \"                                                      ; DBB3
    .byte " \"                                                      ; DBB5
    .byte "Ifalna: You are SO selfish! But Aerithis a good "        ; DBB7
    .byte "name!\"                                                  ; DBE7
    .byte "Hee hee__it's a\"                                        ; DBED
    .byte "good name,\"                                             ; DBFD
    .byte "considering it cameout of that\"                         ; DC08
    .byte "forgetful head of\"                                      ; DC27
    .byte "yours!\"                                                 ; DC39
    .byte " \"                                                      ; DC40
    .byte " \"                                                      ; DC42
    .byte " \"                                                      ; DC44
    .byte "Gast: Right!? Oh,\"                                      ; DC46
    .byte "the video tape__\"                                       ; DC58
    .byte " \"                                                      ; DC69
    .byte " \"                                                      ; DC6B
    .byte " \"                                                      ; DC6D
    .byte " \"                                                      ; DC6F
    .byte " \"                                                      ; DC71
    .byte " \"                                                      ; DC73
    .byte "Tape 4:\"                                                ; DC75
    .byte "Daughter's Record: 20th Day after\"                      ; DC7D
    .byte "birth\"                                                  ; DC9F
    .byte "Ifalna: Video\"                                          ; DCA5
    .byte "again? You just gotthrough taping!\"                     ; DCB3
    .byte " \"                                                      ; DCD6
    .byte "Gast: __Please\"                                         ; DCD8
    .byte "don't say it that\"                                      ; DCE7
    .byte "way. It's our\"                                          ; DCF9
    .byte "lovely daughter,\"                                       ; DD07
    .byte "both yours__and\"                                        ; DD18
    .byte "mine! Don't you\"                                        ; DD28
    .byte "want to capture herchildhood on\"                        ; DD38
    .byte "videotape?\"                                             ; DD58
    .byte " \"                                                      ; DD63
    .byte " \"                                                      ; DD65
    .byte " \"                                                      ; DD67
    .byte "Ifalna: If you keepdoting on her like that, she "        ; DD69
    .byte "won't\"                                                  ; DD99
    .byte "grow up to be\"                                          ; DD9F
    .byte "strong__Aerith is\"                                      ; DDAD
    .byte "different from the other children. I\"                   ; DDBF
    .byte "wonder what dangersawait her__\"                         ; DDE4
    .byte " \"                                                      ; DE03
    .byte " \"                                                      ; DE05
    .byte " \"                                                      ; DE07
    .byte "Gast: Never say\"                                        ; DE09
    .byte "that! I will\"                                           ; DE19
    .byte "protect you and\"                                        ; DE26
    .byte "Aerith no matter\"                                       ; DE36
    .byte "what!! You and\"                                         ; DE47
    .byte "Aerith are my only treasures. I'll\"                     ; DE56
    .byte "never let you go!!\"                                     ; DE79
    .byte "Ifalna: I feel so\"                                      ; DE8C
    .byte "much better now,\"                                       ; DE9E
    .byte "darling. If I\"                                          ; DEAF
    .byte "hadn't met you, I____(Knock,Knock)\"                     ; DEBD
    .byte " \"                                                      ; DEE0
    .byte " \"                                                      ; DEE2
    .byte " \"                                                      ; DEE4
    .byte "Gast: Who could\"                                        ; DEE6
    .byte "that--! I was just about to__Damn!!\"                    ; DEF6
    .byte "How dare they\"                                          ; DF1A
    .byte "intrude on our\"                                         ; DF28
    .byte $22,"private time",$22,"\"                                ; DF37
    .byte "together!__I'll\"                                        ; DF46
    .byte "send them away.\"                                        ; DF56
    .byte "Ifalna: Yes, at\"                                        ; DF66
    .byte "once!!__Who the\"                                        ; DF76
    .byte "devil?\"                                                 ; DF86
    .byte " \"                                                      ; DF8D
    .byte "Gast: It, it's\"                                         ; DF8F
    .byte "them!!\"                                                 ; DF9E
    .byte " \"                                                      ; DFA5
    .byte " \"                                                      ; DFA7
    .byte " \"                                                      ; DFA9
    .byte " \"                                                      ; DFAB
    .byte " \"                                                      ; DFAD
    .byte " \"                                                      ; DFAF
    .byte "Hojo: Heh, heh, heh__I've been\"                         ; DFB1
    .byte "searching for you, Ifalna__or should\"                   ; DFD0
    .byte "I say, Cetra! Long time no see,\"                        ; DFF5
    .byte "Professor Gast!\"                                        ; E015
    .byte " \"                                                      ; E025
    .byte "Gast: Hojo__How didyou know?\"                           ; E027
    .byte " \"                                                      ; E044
    .byte " \"                                                      ; E046
    .byte "Hojo: Believe me, Ihad to turn over a stone or t"        ; E048
    .byte "wo to\"                                                  ; E078
    .byte "find you. Two\"                                          ; E07E
    .byte "years I waited__\"                                       ; E08C
    .byte "That's how much I\"                                      ; E09D
    .byte "wanted this new\"                                        ; E0AF
    .byte "sample__Ha, ha, ha.Gast: __New sample?You don't "        ; E0BF
    .byte "mean\"                                                   ; E0EF
    .byte "Aerith!?\"                                               ; E0F4
    .byte " \"                                                      ; E0FD
    .byte "Hojo: Hmm, Aerith? What a nice\"                         ; E0FF
    .byte "name__Ha, ha, ha.\"                                      ; E11E
    .byte " \"                                                      ; E130
    .byte "Gast: That's it!\"                                       ; E132
    .byte "I'm severing all\"                                       ; E143
    .byte "ties with the\"                                          ; E154
    .byte "Shinra. Hojo,\"                                          ; E162
    .byte "please leave.\"                                          ; E170
    .byte " \"                                                      ; E17E
    .byte " \"                                                      ; E180
    .byte " \"                                                      ; E182
    .byte "Ifalna: Please,\"                                        ; E184
    .byte "Aerith has nothing to do with it!\"                      ; E194
    .byte "All you want is\"                                        ; E1B6
    .byte "me, right?\"                                             ; E1C6
    .byte " \"                                                      ; E1D1
    .byte " \"                                                      ; E1D3
    .byte " \"                                                      ; E1D5
    .byte "Gast: Ifalna!\"                                          ; E1D7
    .byte " \"                                                      ; E1E5
    .byte " \"                                                      ; E1E7
    .byte " \"                                                      ; E1E9
    .byte "Hojo: I'll need\"                                        ; E1EB
    .byte "all of you for my\"                                      ; E1FB
    .byte "experiment.  You\"                                       ; E20D
    .byte "understand, don't\"                                      ; E21E
    .byte "you, Professor\"                                         ; E230
    .byte "Gast? We can changethe future of the\"                   ; E23F
    .byte "Planet!\"                                                ; E264
    .byte "Gast: Don't worry, Ifalna. I'll take\"                   ; E26C
    .byte "care of this!\"                                          ; E291
    .byte " \"                                                      ; E29F
    .byte "Hojo: Please don't put up a fight. I\"                   ; E2A1
    .byte "don't want any harmto come to my\"                       ; E2C6
    .byte "precious sample__\"                                      ; E2E7
    .byte "Mmm? What a funny\"                                      ; E2F9
    .byte "looking camera.\"                                        ; E30B
    .byte "Guard! Destroy it!\"                                     ; E31B
    .byte "__*Crash*\"                                              ; E32E
    .byte "(The video is out\"                                      ; E338
    .byte "but sound can stillbe heard)\"                           ; E34A
    .byte "Hojo: Be careful\"                                       ; E367
    .byte "with her!! Ha, ha, ha__\"                                ; E378
    .byte " \"                                                      ; E390
    .byte "Gast: Wh__what are you doing,\"                          ; E392
    .byte "Professor!? Ifalna!Take Aerith and\"                     ; E3B0
    .byte "run!!\"                                                  ; E3D3
    .byte " \"                                                      ; E3D9
    .byte " \"                                                      ; E3DB
    .byte " \"                                                      ; E3DD
    .byte "*Bang*\"                                                 ; E3DF
    .byte " \"                                                      ; E3E6
    .byte " \"                                                      ; E3E8
    .byte " \"                                                      ; E3EA
    .byte "Gast: Eyaaaaah__\"                                       ; E3EC
    .byte "Darling__!\"                                             ; E3FD
    .byte " \"                                                      ; E408
    .byte " \"                                                      ; E40A
    .byte " \"                                                      ; E40C
    .byte " \"                                                      ; E40E
    .byte " \"                                                      ; E410
    .byte " \"                                                      ; E412
    .byte "Hojo: __Oh, and\"                                        ; E414
    .byte "uh__don't forget\"                                       ; E424
    .byte "the child!__Hmm, a\"                                     ; E435
    .byte "video? The\"                                             ; E448
    .byte "Ancients__Weapon!? Heh, heh, heh__a\"                    ; E453
    .byte "mountain of\"                                            ; E477
    .byte "treasure! Thank\"                                        ; E483
    .byte "you, Professor\"                                         ; E493
    .byte "__Ha,ha, ha.\"                                           ; E4A2
    .byte " \"                                                      ; E4AF
    .byte " \"                                                      ; E4B1
    .byte " \"                                                      ; E4B3
    .byte " \"                                                      ; E4B5
    .byte " \"                                                      ; E4B7
    .byte " ",$0A                                                   ; E4B9
Msg_A_8A:
    .byte "@1__the master of my\"                                   ; E4BB
    .byte "own illusionary\"                                        ; E4D0
    .byte "world.But I can't\"                                      ; E4E0
    .byte "remain trapped in\"                                      ; E4F2
    .byte "an illusion any\"                                        ; E504
    .byte "more__I'm going to\"                                     ; E514
    .byte "live my life\"                                           ; E527
    .byte "without pretending.",$0A                                 ; E534
Msg_A_8B:
    .byte "@1We must stop\"                                         ; E548
    .byte "Sephiroth.\"                                             ; E557
    .byte "__I'm the reason\"                                       ; E562
    .byte "why Meteor is\"                                          ; E573
    .byte "falling towards us.That's why I have\"                   ; E581
    .byte "to do everything inmy power to fight\"                   ; E5A6
    .byte "this thing.",$0A                                         ; E5CB
Msg_A_8C:
    .byte "@1There ain't no\"                                       ; E5D7
    .byte "gettin' offa this\"                                      ; E5E8
    .byte "train we on!",$0A                                        ; E5FA
Msg_A_8D:
    .byte "@2The train we on\"                                      ; E607
    .byte "don't make no\"                                          ; E619
    .byte "stops!",$0A                                              ; E627
Msg_B_70:
    .byte "Sephiroth was\"                                          ; E62E
    .byte "created to be a\"                                        ; E63C
    .byte "hero. Shinra's\"                                         ; E64C
    .byte "terrible\"                                               ; E65B
    .byte "experiments twistedhis soul, though,\"                   ; E664
    .byte "consuming him with unquenchable\"                        ; E689
    .byte "hatred. Using the\"                                      ; E6A9
    .byte "power endowed to\"                                       ; E6BB
    .byte "him, he manipulatedthe ancient\"                         ; E6CC
    .byte "creature Jenova,\"                                       ; E6EB
    .byte "intending to\"                                           ; E6FC
    .byte "destroy the planet.  \"                                  ; E709
    .byte "Cloud was meant to be a pawn, a Shinradrone to b"        ; E71F
    .byte "e used\"                                                 ; E74F
    .byte "and discarded by\"                                       ; E756
    .byte "Sephiroth. Cloud\"                                       ; E767
    .byte "found a power,\"                                         ; E778
    .byte "however, Sephiroth had no hope of\"                      ; E787
    .byte "besting: Friendshipand love. Aided by friends, C"        ; E7A9
    .byte "loud\"                                                   ; E7D9
    .byte "engaged in a fiercebattle against\"                      ; E7DE
    .byte "Sephiroth__Body\"                                        ; E800
    .byte "and mind exhausted,he bested the evil and exorci"        ; E810
    .byte "sed\"                                                    ; E840
    .byte "Sephiroth from his heart.\"                              ; E844
    .byte " \"                                                      ; E85E
    .byte "This struggle has\"                                      ; E860
    .byte "proved humanity's\"                                      ; E872
    .byte "worth. In\"                                              ; E884
    .byte "obliterating the\"                                       ; E88E
    .byte "Meteor, Holy has\"                                       ; E89F
    .byte "given man a second chance. And so__\"                    ; E8B0
    .byte "Cloud,Tifa,Barret, RedX`, Cait Sith,\"                   ; E8D4
    .byte "and Cid journey\"                                        ; E8F9
    .byte "home to rebuild.\"                                       ; E909
    .byte "__To live out theirdays in peace.",$0A                   ; E91A
Msg_B_6F:
    .byte "It is Holy, the\"                                        ; E93C
    .byte "ultimate magic,\"                                        ; E94C
    .byte "summoned to resist the Meteor.\"                         ; E95C
    .byte "Cloud and the\"                                          ; E97B
    .byte "others watch with\"                                      ; E989
    .byte "wide eyes as\"                                           ; E99B
    .byte "Lifestream gushes\"                                      ; E9A8
    .byte "from the wounded\"                                       ; E9BA
    .byte "planet. Controlled by Aerith's will,\"                   ; E9CB
    .byte "Lifestream\"                                             ; E9F0
    .byte "amplifies the Holy.Together, Light\"                     ; E9FB
    .byte "smites Darkness.\"                                       ; EA1E
    .byte "Dazzling light\"                                         ; EA2F
    .byte "blinds onlooking\"                                       ; EA3E
    .byte "eyes as the Meteor is destroyed.",$0A                    ; EA4F
Msg_A_93:
    .byte "Hm? Why am I here?\"                                     ; EA70
    .byte "There was some\"                                         ; EA83
    .byte "commotion down-\"                                        ; EA92
    .byte "stairs and I was\"                                       ; EAA2
    .byte "sent up here until further notice.\"                     ; EAB3
    .byte "Anyway, enjoy your day sir.",$0A                         ; EAD6
Msg_A_95:
    .byte "Huh? Why am I here?There was a\"                         ; EAF2
    .byte "security breach\"                                        ; EB11
    .byte "downstairs, I was\"                                      ; EB21
    .byte "sent here until\"                                        ; EB33
    .byte "further notice.\"                                        ; EB43
    .byte "Anyway__Have a\"                                         ; EB53
    .byte "good day sir.",$0A                                       ; EB62
Msg_A_96:
    .byte "@<It's your first\"                                      ; EB70
    .byte "time back to your\"                                      ; EB82
    .byte "hometown in a long time,right? So how does it fe"        ; EB94
    .byte "el?\"                                                    ; EBC4
    .byte "__I wouldn't know\"                                      ; EBC8
    .byte "because I don't\"                                        ; EBDA
    .byte "have a hometown__",$0A                                   ; EBEA
Msg_A_97:
    .byte "@vZack:Ummm__how\"                                       ; EBFC
    .byte "'bout your parents?",$0A                                 ; EC0D
Msg_A_98:
    .byte "@<My mother is\"                                         ; EC21
    .byte "Jenova.She died\"                                        ; EC30
    .byte "right after she\"                                        ; EC40
    .byte "gave birth to me.\"                                      ; EC50
    .byte "My father__ha,ha,ha__Ha,Ha,Ha!\"                         ; EC62
    .byte "___What does it\"                                        ; EC81
    .byte "matter__?",$0A                                           ; EC91
Msg_A_99:
    .byte "@<The Mako smell is\"                                    ; EC9B
    .byte "pretty bad here\"                                        ; ECAF
    .byte "__Alright, let's\"                                       ; ECBF
    .byte "go!",$0A                                                 ; ECD0
Msg_A_9A:
    .byte "@uIt's so boring,\"                                      ; ECD4
    .byte "being on watch.",$0A                                     ; ECE6
Msg_A_9B:
    .byte "@vJust sit tight,\"                                      ; ECF6
    .byte "it's you job,\"                                          ; ED08
    .byte "right?",$0A                                              ; ED16
Msg_A_9C:
    .byte "@1Hmm__Something\"                                       ; ED1D
    .byte "tells me I should\"                                      ; ED2E
    .byte "save my game\"                                           ; ED40
    .byte "before I go any\"                                        ; ED4D
    .byte "further__",$0A                                           ; ED5D
Msg_A_9D:
    .byte "@tLugia2009: Hello\"                                     ; ED67
    .byte "friend!",$0A                                             ; ED7A
Msg_A_9E:
    .byte "@tI'm Lugia2009,the\"                                    ; ED82
    .byte "lead hacker for\"                                        ; ED96
    .byte "this game.I was\"                                        ; EDA6
    .byte "hoping to see you\"                                      ; EDB6
    .byte "again,remember me\"                                      ; EDC8
    .byte "from Shinra HQ?",$0A                                     ; EDDA
Msg_A_9F:
    .byte "@tI'm glad you came, I want to give you\"                ; EDEA
    .byte "a reward!",$0A                                           ; EE12
Msg_A_A0:
    .byte "@tLet's see__I know! How about some\"                    ; EE1C
    .byte "money so you can\"                                       ; EE40
    .byte "buy some new\"                                           ; EE51
    .byte "equipment for your characters?",$0A                      ; EE5E
Msg_A_A1:
    .byte "@tLet me just hack\"                                     ; EE7D
    .byte "the Gil amount in\"                                      ; EE90
    .byte "your inventory__\"                                       ; EEA2
    .byte "Let's see__\"                                            ; EEB3
    .byte "aaaaaannnddd__\"                                         ; EEBF
    .byte "Done!!",$0A                                              ; EECE
Msg_A_A2:
    .byte "@tWh,what?!\"                                            ; EED5
    .byte "Something's wrong\"                                      ; EEE1
    .byte "with the computer! __A virus?",$0A                       ; EEF3
Msg_A_A3:
    .byte "@tC'mon__\"                                              ; EF11
    .byte "Ctrl,Alt,Delete!",$0A                                    ; EF1B
Msg_A_A4:
    .byte "@m__I'm__Cloud_!",$0A                                    ; EF2C
Msg_A_A5:
    .byte "@o__I'm__Tifa_!",$0A                                     ; EF3D
Msg_A_A6:
    .byte "@s__I'm__Cid_!",$0A                                      ; EF4D
Msg_A_A7:
    .byte "@tHuh? Those are the old characters I\"                  ; EF5C
    .byte "replaced!",$0A                                           ; EF82
Msg_A_A8:
    .byte "@p__I'm__Aeris_!",$0A                                    ; EF8C
Msg_A_A9:
    .byte "@r__I'm__Cait Sith_!",$0A                                ; EF9D
Msg_A_AA:
    .byte "@n__I'm__Barret_!",$0A                                   ; EFB2
Msg_A_AB:
    .byte "@q__I'm__RedX`_!",$0A                                    ; EFC4
Msg_A_AC:
    .byte "@tI can't believe\"                                      ; EFD5
    .byte "what happened__",$0A                                     ; EFE7
Msg_A_AD:
    .byte "@tHeh,they were\"                                        ; EFF7
    .byte "pretty weak,I'm\"                                        ; F007
    .byte "glad I replaced\"                                        ; F017
    .byte "them.___Hmm__     ",$0A                                  ; F027
Msg_A_AE:
    .byte "@tHey,y'know what?\"                                     ; F03A
    .byte "I wish to challengeyou! Hope your\"                      ; F04D
    .byte "characters are\"                                         ; F06F
    .byte "on a high level!",$0A                                    ; F07E
    .byte $30,$30,$30,$30,$30,$30                                   ; F08F
Msg_A_AF:
    .byte "@tGood job! I think\"                                    ; F095
    .byte "you've earned\"                                          ; F0A9
    .byte "every bit of Gil\"                                       ; F0B7
    .byte "I've given you.\"                                        ; F0C8
    .byte "Well,I've got otherprojects to work\"                    ; F0D8
    .byte "on. Hope you enjoy the rest of the\"                     ; F0FC
    .byte "game!",$0A                                               ; F11F
Msg_A_B0:
    .byte "@tHave a pleasant\"                                      ; F125
    .byte "day!",$0A                                                ; F137
Msg_A_B1:
    .byte "@1__This place looks abandoned__\"                       ; F13C
    .byte "It looks like the\"                                      ; F15D
    .byte "TV is still on.\"                                        ; F16F
    .byte "Maybe I should\"                                         ; F17F
    .byte "check it out__",$0A                                      ; F18E
Msg_A_B2:
    .byte "@1We shouldn't leave just yet__",$0A                     ; F19D
Msg_A_B3:
    .byte "Welcome to our Itemshop,we've been in\"                  ; F1BD
    .byte "business here for\"                                      ; F1E3
    .byte "over 10 years! Whatwould you like?",$0A                  ; F1F5
Msg_A_B4:
    .byte "Thanks,come again!\"                                     ; F218
    .byte "__Huh? Burnt down?\"                                     ; F22B
    .byte " \"                                                      ; F23E
    .byte "______Please leave!",$0A                                 ; F240
Msg_A_B5:
    .byte "Welcome to the \"                                        ; F254
    .byte "Nibelheim Armor\"                                        ; F264
    .byte "shop, we've been inbusiness for over\"                   ; F274
    .byte "10 years! What can I get you?",$0A                       ; F299
Msg_A_B6:
    .byte "Thank you!__Huh?\"                                       ; F2B7
    .byte "Burnt down?__Pleasesir, don't say suchthings!",$0A       ; F2C8
Msg_A_B7:
    .byte "Welcome to the\"                                         ; F2F6
    .byte "Nibelheim weapon\"                                       ; F305
    .byte "shop, we've been\"                                       ; F316
    .byte "in business for\"                                        ; F327
    .byte "years! Would you\"                                       ; F337
    .byte "like me to upgrade your weapons?",$0A                    ; F348
Msg_A_B8:
    .byte "Have a nice--Huh?\"                                      ; F369
    .byte "Burnt down? That\"                                       ; F37B
    .byte "NEVER happened!\"                                        ; F38C
    .byte "Don't say such\"                                         ; F39C
    .byte "things!",$0A                                             ; F3AB
Msg_A_B9:
    .byte "Welcome to the\"                                         ; F3B3
    .byte "Nibelheim Magic\"                                        ; F3C2
    .byte "Shop, our family's been in business\"                    ; F3D2
    .byte "here for years!\"                                        ; F3F6
    .byte "Would you like us\"                                      ; F406
    .byte "to upgrade your\"                                        ; F418
    .byte "magic?",$0A                                              ; F428
Msg_A_BA:
    .byte "Thank you, come\"                                        ; F42F
    .byte "again!__Wha!?\"                                          ; F43F
    .byte "Burnt down? Are yousick__saying those things! Pl"        ; F44D
    .byte "ease\"                                                   ; F47D
    .byte "leave!",$0A                                              ; F482
Msg_A_BB:
    .byte "@1Hmm__It looks like something gets\"                    ; F489
    .byte "inserted here.\"                                         ; F4AD
    .byte "Something's writtenhere__",$0A                           ; F4BC
Msg_A_BC:
    .byte "@4Let me see____\"                                       ; F4D6
    .byte "K.E.Y.S.T.O.N.E.?",$0A                                   ; F4E7
Msg_A_BD:
    .byte "@5Key Stone? Hey,\"                                      ; F4F9
    .byte "While we were in\"                                       ; F50B
    .byte "the Gold Saucer, I heard Dio talking\"                   ; F51C
    .byte "about a Keystone.",$0A                                   ; F541
Msg_A_BE:
    .byte "@2What'd he say?",$0A                                    ; F553
Msg_A_BF:
    .byte "@5He wants to add it to his museum, thatthere's "        ; F564
    .byte "a man who\"                                              ; F594
    .byte "lives near Gongaga that has it.",$0A                     ; F59E
Msg_A_C0:
    .byte "@3Hope we're not too late__",$0A                         ; F5BE
Msg_A_C1:
    .byte "@7What're we waitin' for? Let's get\"                    ; F5DA
    .byte "goin'!",$0A                                              ; F5FE
Msg_A_C2:
    .byte "@6I wonder if the guywould even sell it to him__"        ; F605
    .byte "or us for\"                                              ; F635
    .byte "that matter.",$0A                                        ; F63F
Msg_A_C3:
    .byte "@tHey! You can use\"                                     ; F64C
    .byte "that to restore\"                                        ; F65F
    .byte "your HP and MP\"                                         ; F66F
    .byte "anytime you wish.\"                                      ; F67E
    .byte "Just let me turn iton__",$0A                             ; F690
Msg_A_C4:
    .byte "@tThere you are!\"                                       ; F6A8
    .byte "All set!",$0A                                            ; F6B9
Msg_A_C5:
    .byte "@tGood luck!",$0A                                        ; F6C2
; free space: $F6CF-$FFAF (2273 bytes of $30, the linker fills up to the fixed tail)

; ---- fixed from $FFB0 on (segment BANK0C_FIXED, placed by src/ff7.cfg): reset code, boot stub, vectors
.segment "BANK0C_FIXED"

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
