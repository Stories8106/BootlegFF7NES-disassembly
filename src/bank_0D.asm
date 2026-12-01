; Bank 0D  (file offset $068010)
; first written by tools/make_src.py (code/data split by tools/trace_code.py, data layouts by tools/src_data.py);
; edited by hand since. Address comments are where a line was in the original ROM
.include "ram.inc"
.segment "BANK0D"

MsgSet_C:
    .word MsgTable_C                                                ; 8000
MsgSet_D:
    .word MsgTable_D                                                ; 8002
MsgSet_E:
    .word MsgTable_E                                                ; 8004
    .byte $FF,$FF,$40                                               ; 8006
MsgTable_C:
    .word Msg_C_00, Msg_C_01, Msg_C_02, Msg_C_03                    ; 8009
    .word Msg_C_04, Msg_C_05, Msg_C_06, Msg_C_07                    ; 8011
    .word Msg_C_08, Msg_C_09, Msg_C_0A, Msg_C_0B                    ; 8019
    .word Msg_C_0C, Msg_C_0D, Msg_C_0E, Msg_C_0F                    ; 8021
    .word Msg_C_10, Msg_C_11, Msg_C_12, Msg_C_13                    ; 8029
    .word Msg_C_14, Msg_C_15, Msg_C_16, Msg_C_17                    ; 8031
    .word Msg_C_18, Msg_C_19, Msg_C_1A, Msg_C_1B                    ; 8039
    .word Msg_C_1C, Msg_C_1D, Msg_C_1E, Msg_C_1F                    ; 8041
    .word Msg_C_20, Msg_C_21, Msg_C_22, Msg_C_23                    ; 8049
    .word Msg_C_24, Msg_C_25, Msg_C_26, Msg_C_27                    ; 8051
    .word Msg_C_28, Msg_C_29, Msg_C_2A, Msg_C_2B                    ; 8059
    .word Msg_C_2C, Msg_C_2D, Msg_C_2E, Msg_C_2F                    ; 8061
    .word Msg_C_30, Msg_C_31, Msg_C_32, Msg_C_33                    ; 8069
    .word Msg_C_34, Msg_C_35, Msg_C_36, Msg_C_37                    ; 8071
    .word Msg_C_38, Msg_C_39, Msg_C_3A, Msg_C_3B                    ; 8079
    .word Msg_C_3C, Msg_C_3D, Msg_C_3E, Msg_C_3F                    ; 8081
    .word Msg_C_40, Msg_C_41, Msg_C_42, Msg_C_43                    ; 8089
    .word Msg_C_44, Msg_C_45, Msg_C_46, Msg_C_47                    ; 8091
    .word Msg_C_48, Msg_C_49, Msg_C_4A, Msg_C_4B                    ; 8099
    .word Msg_C_4C, Msg_C_4D, Msg_C_4E, Msg_C_4F                    ; 80A1
    .word Msg_C_50, Msg_C_51, Msg_C_52, Msg_C_53                    ; 80A9
    .word Msg_C_54, Msg_C_55, Msg_C_56, Msg_C_57                    ; 80B1
    .word Msg_C_58, Msg_C_59, Msg_C_5A, Msg_C_5B                    ; 80B9
    .word Msg_C_5C, Msg_C_5D, Msg_C_5E, Msg_C_5F                    ; 80C1
    .word Msg_C_60, Msg_C_61, Msg_C_62, Msg_C_63                    ; 80C9
    .word Msg_C_64, Msg_C_65, Msg_C_66, Msg_C_67                    ; 80D1
    .word Msg_C_68, Msg_C_69, Msg_C_6A, Msg_C_6B                    ; 80D9
    .word Msg_C_6C, Msg_C_6D, Msg_C_6E, $0000                       ; 80E1
    .word $0000, Msg_C_71, Msg_C_72, Msg_C_73                       ; 80E9
    .word Msg_C_74, Msg_C_75, Msg_C_76, Msg_C_77                    ; 80F1
    .word Msg_C_78, Msg_C_79, Msg_C_7A, Msg_C_7B                    ; 80F9
    .word Msg_C_7C, Msg_C_7D, Msg_C_7E, Msg_C_7F                    ; 8101
    .word Msg_C_80, Msg_C_81, Msg_C_82, Msg_C_83                    ; 8109
    .word Msg_C_83+12, Msg_C_85, Msg_C_85+11, Msg_C_87              ; 8111
    .word Msg_C_88, Msg_C_89, Msg_C_8A, Msg_C_8B                    ; 8119
    .word Msg_C_8C, Msg_C_8D, Msg_C_8E, Msg_C_8F                    ; 8121
    .word Msg_C_90, Msg_C_91, Msg_C_92, Msg_C_93                    ; 8129
    .word Msg_C_94, Msg_C_95, Msg_C_96, Msg_C_97                    ; 8131
    .word Msg_C_98, Msg_C_99, Msg_C_9A, Msg_C_9B                    ; 8139
    .word Msg_C_9C, Msg_C_9D, Msg_C_9E, Msg_C_9F                    ; 8141
    .word Msg_C_A0, Msg_C_A1, Msg_C_A2, Msg_C_A3                    ; 8149
    .word Msg_C_A4, Msg_C_A5, Msg_C_A6, Msg_C_A7                    ; 8151
    .word Msg_C_A8, Msg_C_A9, Msg_C_AA, Msg_C_AB                    ; 8159
    .word Msg_C_AC, Msg_C_AD, Msg_C_AE, Msg_C_AF                    ; 8161
    .word Msg_C_B0, Msg_C_B1, Msg_C_B2, Msg_C_B3                    ; 8169
    .word Msg_C_B4, Msg_C_B5, Msg_C_B6, Msg_C_B7                    ; 8171
    .word Msg_C_B8, Msg_C_B9, Msg_C_BA, Msg_C_BB                    ; 8179
    .word Msg_C_BC, Msg_C_BD, Msg_C_BE, Msg_C_BF                    ; 8181
    .word Msg_C_C0, Msg_C_C1, Msg_C_C2, Msg_C_C3                    ; 8189
    .word Msg_C_C4, Msg_C_C5, Msg_C_C6, Msg_C_C7                    ; 8191
    .word Msg_C_C8, Msg_C_C9, Msg_C_CA, Msg_C_CB                    ; 8199
    .word Msg_C_CC, Msg_C_CD, Msg_C_CE, Msg_C_CF                    ; 81A1
    .word Msg_C_D0, Msg_C_D1, Msg_C_D2, Msg_C_D3                    ; 81A9
    .word Msg_C_D4, Msg_C_D5, Msg_C_D6, Msg_C_D7                    ; 81B1
    .word Msg_C_D8, Msg_C_D9, Msg_C_DA, Msg_C_DB                    ; 81B9
    .word Msg_C_DC, Msg_C_DD, Msg_C_DE, Msg_C_DF                    ; 81C1
    .word Msg_C_E0, Msg_C_E1, Msg_C_E2, Msg_C_E3                    ; 81C9
    .word Msg_C_E4, Msg_C_E5, Msg_C_E6, Msg_C_E7                    ; 81D1
    .word Msg_C_E8, Msg_C_E9, Msg_C_EA, Msg_C_EB                    ; 81D9
    .word Msg_C_EC, Msg_C_ED, Msg_C_EE, Msg_C_EF                    ; 81E1
    .word Msg_C_F0, Msg_C_F1, Msg_C_F2, Msg_C_F3                    ; 81E9
    .word Msg_C_F4, Msg_C_F5, Msg_C_F6, $0000                       ; 81F1
    .word $0000, $0000, $0000, Msg_C_FB                             ; 81F9
    .word Msg_C_FC, Msg_C_FD, Msg_C_FE                              ; 8201
Msg_C_00:
    .byte "@2You look like you\"                                    ; 8207
    .byte "was havin' a\"                                           ; 821B
    .byte "nightmare.How are\"                                      ; 8228
    .byte "you feeling?",$0A                                        ; 823A
Msg_C_01:
    .byte "@1I seem to be OK.",$0A                                  ; 8247
Msg_C_02:
    .byte "@2That's good.Man,I\"                                    ; 825A
    .byte "didn't know what\"                                       ; 826E
    .byte "was gonna happen.",$0A                                   ; 827F
Msg_C_03:
    .byte "@3You know,Cloud,\"                                      ; 8291
    .byte "Aeris is gone.",$0A                                      ; 82A3
Msg_C_04:
    .byte "@2Everyone's out\"                                       ; 82B2
    .byte "looking for Aeris.",$0A                                  ; 82C3
Msg_C_05:
    .byte "@1__City of the\"                                        ; 82D6
    .byte "Ancients.Aeris is\"                                      ; 82E6
    .byte "headed there.",$0A                                       ; 82F8
Msg_C_06:
    .byte "@2By herself!?Why didshe go by herself!?Hey,we'r"        ; 8306
    .byte "e goin'\"                                                ; 8336
    .byte "too.",$0A                                                ; 833E
Msg_C_07:
    .byte "@1Only the Ancients,\"                                   ; 8343
    .byte "only Aeris can saveus from Meteor__",$0A                 ; 8358
Msg_C_08:
    .byte "@3Then we must go.\"                                     ; 837C
    .byte "What'll we do if\"                                       ; 838F
    .byte "something happens\"                                      ; 83A0
    .byte "to Aeris?If\"                                            ; 83B2
    .byte "Sephiroth finds\"                                        ; 83BE
    .byte "her,she's in\"                                           ; 83CE
    .byte "trouble.",$0A                                            ; 83DB
Msg_C_09:
    .byte "@1Sephiroth__already\"                                   ; 83E4
    .byte "knows.",$0A                                              ; 83F9
Msg_C_0A:
    .byte "@2Hey!Why are you\"                                      ; 8400
    .byte "still sittin'\"                                          ; 8412
    .byte "around?",$0A                                             ; 8420
Msg_C_0B:
    .byte "@3Let's go,Cloud.",$0A                                   ; 8428
Msg_C_0C:
    .byte "@1No.",$0A                                               ; 843A
Msg_C_0D:
    .byte "@1I might lose it\"                                      ; 8440
    .byte "again.If Sephiroth\"                                     ; 8452
    .byte "comes near me I\"                                        ; 8465
    .byte "might__",$0A                                             ; 8475
Msg_C_0E:
    .byte "@2Yeah,godammit!It's\"                                   ; 847D
    .byte "'cuz of you that\"                                       ; 8492
    .byte "Sephiroth got the\"                                      ; 84A3
    .byte "Black Materia in\"                                       ; 84B5
    .byte "the first place.\"                                       ; 84C6
    .byte "It's your damn\"                                         ; 84D7
    .byte "fault!",$0A                                              ; 84E6
Msg_C_0F:
    .byte "@1My fault?",$0A                                         ; 84ED
Msg_C_10:
    .byte "@2I know you got\"                                       ; 84F9
    .byte "problems__hell,we\"                                      ; 850A
    .byte "all do.But,you\"                                         ; 851C
    .byte "don't even\"                                             ; 852B
    .byte "understand\"                                             ; 8536
    .byte "yourself.But you\"                                       ; 8541
    .byte "gotta understand\"                                       ; 8552
    .byte "that there ain't nogettin' offa this\"                   ; 8563
    .byte "train we're on,tillget to the end of\"                   ; 8588
    .byte "the line.",$0A                                           ; 85AD
Msg_C_11:
    .byte "@3Cloud,we came this\"                                   ; 85B7
    .byte "far__Aren't you\"                                        ; 85CC
    .byte "even going to\"                                          ; 85DC
    .byte "settle up with\"                                         ; 85EA
    .byte "Sephiroth?",$0A                                          ; 85F9
Msg_C_12:
    .byte "@1No__",$0A                                              ; 8604
Msg_C_13:
    .byte "@1I'm afraid.If this\"                                   ; 860B
    .byte "keeps up,I may go\"                                      ; 8620
    .byte "crazy!I'm afraid__",$0A                                  ; 8632
Msg_C_14:
    .byte "@2Just a damn\"                                          ; 8645
    .byte "jackass,that's whatyou are__Yo,jes'\"                    ; 8653
    .byte "think about it__Howmany people in thisworld do y"        ; 8677
    .byte "a think\"                                                ; 86A7
    .byte "really understand\"                                      ; 86AF
    .byte "themselves?People\"                                      ; 86C1
    .byte "get depressed in\"                                       ; 86D3
    .byte "life because they\"                                      ; 86E4
    .byte "don't know what's\"                                      ; 86F6
    .byte "up.But,they go on\"                                      ; 8708
    .byte "living.They don't\"                                      ; 871A
    .byte "run away__isn't\"                                        ; 872C
    .byte "that how it is?",$0A                                     ; 873C
Msg_C_15:
    .byte "@3Cloud__you'll come\"                                   ; 874C
    .byte "with us,right?I\"                                        ; 8761
    .byte "believe in you.",$0A                                     ; 8771
Msg_C_16:
    .byte "@1What__am I supposedto do?Pull out of\"                 ; 8781
    .byte "here?Pull out?__To\"                                     ; 87A8
    .byte "where?",$0A                                              ; 87BB
Msg_C_17:
    .byte "@3Cloud__",$0A                                           ; 87C2
Msg_C_18:
    .byte "@2Wait a minute,Tifa.Give him a little\"                 ; 87CC
    .byte "time.He has to\"                                         ; 87F3
    .byte "decide this on his\"                                     ; 8802
    .byte "own.",$0A                                                ; 8815
Msg_C_19:
    .byte "@2You believe in\"                                       ; 881A
    .byte "Cloud__right?",$0A                                       ; 882B
Msg_C_1A:
    .byte "@1__I'm afraid to\"                                      ; 8839
    .byte "find out the\"                                           ; 884B
    .byte "truth_?But__why?",$0A                                    ; 8858
Msg_C_1B:
    .byte "You awake?Those\"                                        ; 8869
    .byte "people were so\"                                         ; 8879
    .byte "worried that they\"                                      ; 8888
    .byte "stayed by your sideuntil you woke up.\"                  ; 889A
    .byte "You sure do have\"                                       ; 88C0
    .byte "good friends.",$0A                                       ; 88D1
Msg_C_1C:
    .byte "@3Cloud__",$0A                                           ; 88DF
Msg_C_1D:
    .byte "@2Hey,how are you?I\"                                    ; 88E9
    .byte "just wanna know,\"                                       ; 88FD
    .byte "which is it gonna\"                                      ; 890E
    .byte "be?You wanna find\"                                      ; 8920
    .byte "out about yourself?Or are you afraid\"                   ; 8932
    .byte "to find out?Either\"                                     ; 8957
    .byte "way,you stay aroundhere and about all\"                  ; 896A
    .byte "you can do is worryabout it.Even if\"                    ; 8990
    .byte "you do go nuts\"                                         ; 89B4
    .byte "again when you see\"                                     ; 89C3
    .byte "Sephiroth__If it\"                                       ; 89D6
    .byte "happens,it happens.I'll go upside yourspikey whi"        ; 89E7
    .byte "te head\"                                                ; 8A17
    .byte "and bring you back\"                                     ; 8A1F
    .byte "to normal!",$0A                                          ; 8A32
Msg_C_1E:
    .byte "@3Cloud,it'll be all\"                                   ; 8A3D
    .byte "right.We're all\"                                        ; 8A52
    .byte "with you.",$0A                                           ; 8A62
Msg_C_1F:
    .byte "@1But__",$0A                                             ; 8A6C
Msg_C_20:
    .byte "@2If it happens,it\"                                     ; 8A74
    .byte "happens.Don't worry'bout it.",$0A                        ; 8A87
Msg_C_21:
    .byte "@1__You're__right__\"                                    ; 8AA4
    .byte "He's right,isn't\"                                       ; 8AB8
    .byte "he?",$0A                                                 ; 8AC9
Msg_C_22:
    .byte "@3Come on,let's go\"                                     ; 8ACD
    .byte "and find Aeris_?",$0A                                    ; 8AE0
Msg_C_23:
    .byte "Welcome to Bone\"                                        ; 8AF1
    .byte "Village,a town for\"                                     ; 8B01
    .byte "nature lovers.What\"                                     ; 8B14
    .byte "do you want?",$0A                                        ; 8B27
Msg_C_24:
    .byte "@1Where is the City\"                                    ; 8B34
    .byte "of the Ancients?",$0A                                    ; 8B48
Msg_C_25:
    .byte "The City of the\"                                        ; 8B59
    .byte "Ancients?Oh,you\"                                        ; 8B69
    .byte "must mean the\"                                          ; 8B79
    .byte "Forgotten City.",$0A                                     ; 8B87
Msg_C_26:
    .byte "@1Do you know where\"                                    ; 8B97
    .byte "Aeris is?",$0A                                           ; 8BAB
Msg_C_27:
    .byte "Are you talking\"                                        ; 8BB5
    .byte "about that girl?I\"                                      ; 8BC5
    .byte "warned her,but she\"                                     ; 8BD7
    .byte "went into the\"                                          ; 8BEA
    .byte "Sleeping Forest\"                                        ; 8BF8
    .byte "anyway.",$0A                                             ; 8C08
Msg_C_28:
    .byte "@1What are you doing?",$0A                               ; 8C10
Msg_C_29:
    .byte "We're excavating.\"                                      ; 8C26
    .byte "It's like the\"                                          ; 8C38
    .byte "land's telling a\"                                       ; 8C46
    .byte "history of the\"                                         ; 8C57
    .byte "planet.",$0A                                             ; 8C66
Msg_C_2A:
    .byte "You can awaken the\"                                     ; 8C6E
    .byte "Sleeping Forest if\"                                     ; 8C81
    .byte "you have the Lunar\"                                     ; 8C94
    .byte "Harp.Once awake,\"                                       ; 8CA7
    .byte "they say the forestwill open a road\"                    ; 8CB8
    .byte "for you.The girl inpink that just wentin also us"        ; 8CDC
    .byte "ed a\"                                                   ; 8D0C
    .byte "Lunar Harp to get\"                                      ; 8D11
    .byte "through.",$0A                                            ; 8D23
Msg_C_2B:
    .byte "The forest just\"                                        ; 8D2C
    .byte "beyond here is\"                                         ; 8D3C
    .byte "called the SleepingForest.Right now\"                    ; 8D4B
    .byte "the forest is\"                                          ; 8D6F
    .byte "asleep and anyone\"                                      ; 8D7D
    .byte "who wanders in\"                                         ; 8D8F
    .byte "while it's asleep,\"                                     ; 8D9E
    .byte "it confuses.You cango in,but you may\"                   ; 8DB1
    .byte "never come out__",$0A                                    ; 8DD6
Msg_C_2C:
    .byte "But just now,a girlin pink and a man\"                   ; 8DE7
    .byte "in a Black Cape\"                                        ; 8E0C
    .byte "went in.You think\"                                      ; 8E1C
    .byte "they'll be all\"                                         ; 8E2E
    .byte "right?",$0A                                              ; 8E3D
Msg_C_2D:
    .byte "The Lunar Harp is\"                                      ; 8E44
    .byte "somewhere in the\"                                       ; 8E56
    .byte "ground here.We\"                                         ; 8E67
    .byte "could excavate it\"                                      ; 8E76
    .byte "for you if you wantto.",$0A                              ; 8E88
Msg_C_2E:
    .byte "@1Start diggin'.",$0A                                    ; 8E9F
Msg_C_2F:
    .byte "It's not just the\"                                      ; 8EB0
    .byte "Lunar Harp you're\"                                      ; 8EC2
    .byte "after.We else are\"                                      ; 8ED4
    .byte "you having us dig\"                                      ; 8EE6
    .byte "for?",$0A                                                ; 8EF8
Msg_C_30:
    .byte "Normal treasure",$0A                                     ; 8EFD
Msg_C_31:
    .byte "Good treasure   Lunar Harp      ",$0A                    ; 8F0D
Msg_C_32:
    .byte "Lunar Harp",$0A                                          ; 8F2E
Msg_C_33:
    .byte "All right!Then I'lllend you some of mystaff.Show"        ; 8F39
    .byte " us whereyou want to dig!",$0A                           ; 8F69
Msg_C_34:
    .byte "Select the Dig\"                                         ; 8F83
    .byte "Point by moving to\"                                     ; 8F92
    .byte "the point and\"                                          ; 8FA5
    .byte "pressing the A\"                                         ; 8FB3
    .byte "button.",$0A                                             ; 8FC2
Msg_C_35:
    .byte "The rock piles\"                                         ; 8FCA
    .byte "indicate the site\"                                      ; 8FD9
    .byte "for the dig.Each\"                                       ; 8FEB
    .byte "dig costs 100G.",$0A                                     ; 8FFC
    .byte $30                                                       ; 900C
Msg_C_36:
    .byte "Now,the staff will\"                                     ; 900D
    .byte "dig here.",$0A                                           ; 9020
Msg_C_37:
    .byte "The Sleeping Forestawoke__",$0A                          ; 902A
Msg_C_38:
    .byte "@7Yeah,and it looks\"                                    ; 9045
    .byte "pretty comfortable.",$0A                                 ; 9059
Msg_C_39:
    .byte "@3Shall we take a\"                                      ; 906D
    .byte "break here?",$0A                                         ; 907F
Msg_C_3A:
    .byte "Yes             No              ",$0A                    ; 908B
Msg_C_3B:
    .byte "No",$0A                                                  ; 90AC
Msg_C_3C:
    .byte "Yes",$0A                                                 ; 90AF
Msg_C_3D:
    .byte "@1I feel it__",$0A                                       ; 90B3
Msg_C_3E:
    .byte "@2Do you know what\"                                     ; 90C1
    .byte "TIME it is!?",$0A                                        ; 90D4
Msg_C_3F:
    .byte "@1Aeris is here__and\"                                   ; 90E1
    .byte "so is Sephiroth.",$0A                                    ; 90F6
Msg_C_40:
    .byte "@6Wa,wa,wait a\"                                         ; 9107
    .byte "minute.You serious? ",$0A                                ; 9116
Msg_C_41:
    .byte "@5But how can you\"                                      ; 912B
    .byte "tell?",$0A                                               ; 913D
Msg_C_42:
    .byte "@1__It's not an\"                                        ; 9143
    .byte "excuse.I feel it inmy soul.",$0A                         ; 9153
Msg_C_43:
    .byte "@7Shit,Cloud,we can'tbe sittin' around\"                 ; 916F
    .byte "on our asses.",$0A                                       ; 9196
Msg_C_44:
    .byte "@1__right.Let's hurryand find Aeris.",$0A                ; 91A4
Msg_C_45:
    .byte "@1Aeris's voice__\"                                      ; 91C9
    .byte "Coming from there?",$0A                                  ; 91DB
Msg_C_46:
    .byte "@1Aeris?",$0A                                            ; 91EE
Msg_C_47:
    .byte "@7Cloud!",$0A                                            ; 91F7
Msg_C_48:
    .byte "@3Stop!",$0A                                             ; 9200
Msg_C_49:
    .byte "@1Ugh__what are you\"                                    ; 9208
    .byte "making me do?",$0A                                       ; 921C
Msg_C_4A:
    .byte "@1__Aeris.",$0A                                          ; 922A
Msg_C_4B:
    .byte "@1This can't be real!",$0A                               ; 9235
Msg_C_4C:
    .byte "@<Do not worry.Soon\"                                    ; 924B
    .byte "the girl will\"                                          ; 925F
    .byte "become part of the\"                                     ; 926D
    .byte "Planet's energy.Allthat is left is to\"                  ; 9280
    .byte "go North.The\"                                           ; 92A6
    .byte "Promised Land waitsfor me over the\"                     ; 92B3
    .byte "snowy fields.There\"                                     ; 92D6
    .byte "I will become a newbeing by uniting\"                    ; 92E9
    .byte "with the planet.As\"                                     ; 930D
    .byte "will this girl__",$0A                                    ; 9320
Msg_C_4D:
    .byte "@1__Shut up.",$0A                                        ; 9331
Msg_C_4E:
    .byte "@1The cycle of natureand your stupid\"                   ; 933E
    .byte "plan don't mean a\"                                      ; 9363
    .byte "thing.",$0A                                              ; 9375
Msg_C_4F:
    .byte "@1Aeris is gone.Aeriswill no longer\"                    ; 937C
    .byte "talk,no longer\"                                         ; 93A0
    .byte "laugh,cry__or get\"                                      ; 93AF
    .byte "angry__",$0A                                             ; 93C1
Msg_C_50:
    .byte "@1What about us__whatare WE supposed to\"                ; 93C9
    .byte "do?",$0A                                                 ; 93F1
Msg_C_51:
    .byte "@1What about my pain?",$0A                               ; 93F5
Msg_C_52:
    .byte "@1My fingers are\"                                       ; 940B
    .byte "tingling.My mouth\"                                      ; 941C
    .byte "is dry.My eyes are\"                                     ; 942E
    .byte "burning!",$0A                                            ; 9441
Msg_C_53:
    .byte "@<What are you\"                                         ; 944A
    .byte "saying?Are you\"                                         ; 9459
    .byte "trying to tell me\"                                      ; 9468
    .byte "you have feelings\"                                      ; 947A
    .byte "too?",$0A                                                ; 948C
Msg_C_54:
    .byte "@1Of course!Who do\"                                     ; 9491
    .byte "you think I am!?",$0A                                    ; 94A4
Msg_C_55:
    .byte "@<Ha,ha,ha__Stop\"                                       ; 94B5
    .byte "acting as if you\"                                       ; 94C6
    .byte "were sad.There's noneed to act as\"                      ; 94D7
    .byte "though you're angryeither.",$0A                          ; 94F9
Msg_C_56:
    .byte "@<Because,Cloud.You\"                                    ; 9514
    .byte "are__",$0A                                               ; 9528
Msg_C_57:
    .byte "Jenova:Because,you\"                                     ; 952E
    .byte "are__a puppet.",$0A                                      ; 9541
Msg_C_58:
    .byte "@1I'm__a puppet?",$0A                                    ; 9550
Msg_C_59:
    .byte "@1Everyone,listen to\"                                   ; 9561
    .byte "me.",$0A                                                 ; 9576
Msg_C_5A:
    .byte "@1I'm Cloud,\"                                           ; 957A
    .byte "ex-SOLDIER,born in\"                                     ; 9587
    .byte "Nibelheim.I came tosettle up with\"                      ; 959A
    .byte "Sephiroth.",$0A                                          ; 95BC
Msg_C_5B:
    .byte "@6__What's going on?",$0A                                ; 95C7
Msg_C_5C:
    .byte "@1I came here by my\"                                    ; 95DC
    .byte "own free will__Or\"                                      ; 95F0
    .byte "so I thought.\"                                          ; 9602
    .byte "However__",$0A                                           ; 9610
Msg_C_5D:
    .byte "@1__To tell the\"                                        ; 961A
    .byte "truth,I'm afraid ofmyself.",$0A                          ; 962A
Msg_C_5E:
    .byte "@1__There is a part\"                                    ; 9645
    .byte "of me that I don't\"                                     ; 9659
    .byte "understand.That\"                                        ; 966C
    .byte "part that made me\"                                      ; 967C
    .byte "give the Black\"                                         ; 968E
    .byte "Materia to\"                                             ; 969D
    .byte "Sephiroth.",$0A                                          ; 96A8
Msg_C_5F:
    .byte "@1If you hadn't\"                                        ; 96B3
    .byte "stopped me,Aeris\"                                       ; 96C3
    .byte "might've been__\"                                        ; 96D4
    .byte "There's something\"                                      ; 96E4
    .byte "inside of me.A\"                                         ; 96F6
    .byte "person who is not\"                                      ; 9705
    .byte "really me.",$0A                                          ; 9717
Msg_C_60:
    .byte "@1That's why I shouldquit this journey.\"                ; 9722
    .byte "Before I do\"                                            ; 974A
    .byte "something terrible.",$0A                                 ; 9756
Msg_C_61:
    .byte "@1But I am going.He\"                                    ; 976A
    .byte "destroyed my\"                                           ; 977E
    .byte "hometown 5 years\"                                       ; 978B
    .byte "ago,killed Aeris,\"                                      ; 979C
    .byte "and is now trying\"                                      ; 97AE
    .byte "to destroy the\"                                         ; 97C0
    .byte "Planet.I'll never\"                                      ; 97CF
    .byte "forgive__Sephiroth.",$0A                                 ; 97E1
Msg_C_62:
    .byte "@1I__I must go on.",$0A                                  ; 97F5
Msg_C_63:
    .byte "@1__I have a favor toask of you.Will youall come"        ; 9808
    .byte " with me?",$0A                                           ; 9838
Msg_C_64:
    .byte "@1__to save me from\"                                    ; 9842
    .byte "doing something\"                                        ; 9856
    .byte "terrible.",$0A                                           ; 9866
Msg_C_65:
    .byte "@7Well,we'll face it\"                                   ; 9870
    .byte "when that happens.",$0A                                  ; 9885
Msg_C_66:
    .byte "@1I don't know how\"                                     ; 9898
    .byte "Aeris tried to savethe planet from theMeteor.And"        ; 98AB
    .byte " I guess\"                                               ; 98DB
    .byte "now,we'll never\"                                        ; 98E4
    .byte "know.But!",$0A                                           ; 98F4
Msg_C_67:
    .byte "@1We still have a\"                                      ; 98FE
    .byte "chance.We must get\"                                     ; 9910
    .byte "that Black Materia\"                                     ; 9923
    .byte "back before\"                                            ; 9936
    .byte "Sephiroth uses it.\"                                     ; 9942
    .byte "Let's go.",$0A                                           ; 9955
Msg_C_68:
    .byte "@5Sephiroth__I wonderwhich way he went?",$0A             ; 995F
Msg_C_69:
    .byte "@1__ugh.",$0A                                            ; 9987
Msg_C_6A:
    .byte "@2Ey,hey!You alright?",$0A                               ; 9990
Msg_C_6B:
    .byte "@1Hmm__Sephiroth saidto me__Head North__past the"        ; 99A6
    .byte " Snow\"                                                  ; 99D6
    .byte "Fields__",$0A                                            ; 99DC
Msg_C_6C:
    .byte "Next time,I'm gonnamake an even biggerone.",$0A          ; 99E5
Msg_C_6D:
    .byte "It's almost\"                                            ; 9A10
    .byte "finished!",$0A                                           ; 9A1C
Msg_C_6E:
    .byte "My boy got hurt\"                                        ; 9A26
    .byte "right about the\"                                        ; 9A36
    .byte "time we moved\"                                          ; 9A46
    .byte "here__I never\"                                          ; 9A54
    .byte "should've bought\"                                       ; 9A62
    .byte "him a snowboard.",$0A                                    ; 9A73
    .res 18, $30                                                    ; 9A84
Msg_C_71:
    .byte "My husband left 20\"                                     ; 9A96
    .byte "years ago an still\"                                     ; 9AA9
    .byte "hasn't come back.Heshould at least be\"                  ; 9ABC
    .byte "at the foot of the\"                                     ; 9AE2
    .byte "Gaea Cliffs.It's\"                                       ; 9AF5
    .byte "marked with a checkon the map__\"                        ; 9B06
    .byte "The master is an\"                                       ; 9B26
    .byte "experienced\"                                            ; 9B37
    .byte "climber,you know.\"                                      ; 9B43
    .byte "I've heard that he\"                                     ; 9B55
    .byte "knows every corner\"                                     ; 9B68
    .byte "of the Great\"                                           ; 9B7B
    .byte "Glacier!",$0A                                            ; 9B88
Msg_C_72:
    .byte "It's nearly\"                                            ; 9B91
    .byte "impossible to reachthe Northern limitswithout a "        ; 9B9D
    .byte "map.If\"                                                 ; 9BCD
    .byte "you're thinkin'\"                                        ; 9BD4
    .byte "'bout going to the\"                                     ; 9BE4
    .byte "Northern limits,\"                                       ; 9BF7
    .byte "you'd better take\"                                      ; 9C08
    .byte "that map on the\"                                        ; 9C1A
    .byte "wall.",$0A                                               ; 9C2A
Msg_C_73:
    .byte "You heard about thegnarly hill in thistown?They "        ; 9C30
    .byte "tell me\"                                                ; 9C60
    .byte "it's off limits!",$0A                                    ; 9C68
Msg_C_74:
    .byte "No,don't!It's a\"                                        ; 9C79
    .byte "steep downgrade\"                                        ; 9C89
    .byte "past here!It's\"                                         ; 9C99
    .byte "dangerous,please\"                                       ; 9CA8
    .byte "don't go!",$0A                                           ; 9CB9
Msg_C_75:
    .byte "@1I'm still going.",$0A                                  ; 9CC3
Msg_C_76:
    .byte "Damn,I was just\"                                        ; 9CD6
    .byte "being nice__What\"                                       ; 9CE6
    .byte "the?Who are those\"                                      ; 9CF7
    .byte "people over there?\"                                     ; 9D09
    .byte "Looks like trouble!",$0A                                 ; 9D1C
Msg_C_77:
    .byte "@FThere they are\"                                       ; 9D30
    .byte "hurry!",$0A                                              ; 9D41
Msg_C_78:
    .byte "@LYes Ma'am",$0A                                         ; 9D48
Msg_C_79:
    .byte "@FCloud__huff__\"                                        ; 9D54
    .byte "wheeze.I won't let\"                                     ; 9D64
    .byte "you go any further!",$0A                                 ; 9D77
Msg_C_7A:
    .byte "@1What's down there?",$0A                                ; 9D8B
Msg_C_7B:
    .byte "@FIt's a SE-CR-ET.It\"                                   ; 9DA0
    .byte "really doesn't\"                                         ; 9DB5
    .byte "matter!But you\"                                         ; 9DC4
    .byte "really got guts\"                                        ; 9DD3
    .byte "doin' my boss in\"                                       ; 9DE3
    .byte "like that!",$0A                                          ; 9DF4
Msg_C_7C:
    .byte "@1You mean Boss__\"                                      ; 9DFF
    .byte "Tseng?That wasn't\"                                      ; 9E11
    .byte "us.Sephiroth did\"                                       ; 9E23
    .byte "it.",$0A                                                 ; 9E34
Msg_C_7D:
    .byte "@FNo!Don't think you\"                                   ; 9E38
    .byte "can fool me,liar!",$0A                                   ; 9E4D
Msg_C_7E:
    .byte "@1I'm not lying__it\"                                    ; 9E5F
    .byte "was Sephiroth.",$0A                                      ; 9E73
Msg_C_7F:
    .byte "@FDon't try to act\"                                     ; 9E82
    .byte "innocent.I'll neverforget it!",$0A                       ; 9E95
Msg_C_80:
    .byte "@1Oh,man__",$0A                                          ; 9EB3
Msg_C_81:
    .byte "@FLooks like talking\"                                   ; 9EBE
    .byte "alone won't cut it.You're going to\"                     ; 9ED3
    .byte "have to feel some\"                                      ; 9EF6
    .byte "pain!",$0A                                               ; 9F08
Msg_C_82:
    .byte "@FNo,I can handle\"                                      ; 9F0E
    .byte "him!There's no way\"                                     ; 9F20
    .byte "he can avoid my\"                                        ; 9F33
    .byte "punch.",$0A                                              ; 9F43
Msg_C_83:
    .byte "@LWhat?Yeah__",$0A                                       ; 9F4A
Msg_D_7D:
    .byte $40,$36,$4D,$65,$74,$65,$6F,$72,$27,$73,$20,$62,$65,$65,$6E,$5C; 9F58
    .byte $73,$75,$6D,$6D,$6F,$6E,$65,$64,$2C,$20,$69,$74,$20,$6D,$61; 9F68
Msg_C_85:
    .byte "y\"                                                      ; 9F77
    .byte "be too late__",$0A                                       ; 9F79
    .byte $30,$30,$30,$30                                           ; 9F87
Msg_C_87:
    .byte "@FTake this!",$0A                                        ; 9F8B
    .byte $35,$30,$30,$20,$59,$65,$61,$72,$73,$20,$4C,$61,$74,$65,$72,$5F; 9F98
    .byte $5F,$5C,$4D,$69,$64,$67,$61,$72,$0A,$30                   ; 9FA8
Msg_C_88:
    .byte "@LEle__Elena!!",$0A                                      ; 9FB2
Msg_C_89:
    .byte "Andy: I got hurt\"                                       ; 9FC1
    .byte "on my snowboard,andnow I can't go out for a whil"        ; 9FD2
    .byte "e__Hey,\"                                                ; A002
    .byte "I'll give you my\"                                       ; A00A
    .byte "snowboard. Tell me when you get good\"                   ; A01B
    .byte "at it.",$0A                                              ; A040
Msg_D_7E:
    .byte "@2Good!Then you're\"                                     ; A047
    .byte "gonna keep fightin'to save the planet!?",$0A             ; A05A
    .byte $30,$30,$30,$30,$30,$30,$30,$30,$30,$30,$30,$30           ; A082
Msg_C_8A:
    .byte "Got Snowbord.",$0A                                       ; A08E
Msg_C_8B:
    .byte "You don't have a\"                                       ; A09C
    .byte "snowboard and a\"                                        ; A0AD
    .byte "map.If you go now\"                                      ; A0BD
    .byte "it will only lead\"                                      ; A0CF
    .byte "to your death.I\"                                        ; A0E1
    .byte "can't let you go.",$0A                                   ; A0F1
Msg_C_8C:
    .byte "@1Ugh__",$0A                                             ; A103
Msg_C_8D:
    .byte "@1I guess we're stillin one piece.\"                     ; A10B
    .byte "Everyone all right?",$0A                                 ; A12E
Msg_C_8E:
    .byte "@3Yeah,somehow.",$0A                                     ; A142
Msg_C_8F:
    .byte "@7I can't be doin'\"                                     ; A152
    .byte "this!Damn!",$0A                                          ; A165
Msg_C_90:
    .byte "@1So where did we\"                                      ; A170
    .byte "land?Looks like\"                                        ; A182
    .byte "we've jumped prettyfar__",$0A                            ; A192
Msg_C_91:
    .byte "@1It sure is cold.\"                                     ; A1AB
    .byte "We'll freeze if we\"                                     ; A1BE
    .byte "stay here any\"                                          ; A1D1
    .byte "longer.",$0A                                             ; A1DF
Msg_C_92:
    .byte "You awake?",$0A                                          ; A1E7
Msg_C_93:
    .byte "You collapsed at\"                                       ; A1F2
    .byte "the Great Glacier.\"                                     ; A203
    .byte "It's a miracle\"                                         ; A216
    .byte "you're all right.Myname is Holzoff.\"                    ; A225
    .byte "I've been living\"                                       ; A249
    .byte "here 20 years now.\"                                     ; A25A
    .byte "If you are planningto head North,you'dbetter lis"        ; A26D
    .byte "ten to mystory.Why don't we\"                            ; A29D
    .byte "go to the next roomand sit down.",$0A                    ; A2B9
Msg_C_94:
    .byte "Holzoff:You ever\"                                       ; A2DA
    .byte "hear about those\"                                       ; A2EB
    .byte "who challenged the\"                                     ; A2FC
    .byte "cliff?",$0A                                              ; A30F
Msg_C_95:
    .byte "@1No.",$0A                                               ; A316
Msg_C_96:
    .byte "There's an old\"                                         ; A31C
    .byte "legend that says\"                                       ; A32B
    .byte "something fell fromthe sky here a longtime ago.T"        ; A33C
    .byte "hat's\"                                                  ; A36C
    .byte "what's supposed to\"                                     ; A372
    .byte "have pushed the\"                                        ; A385
    .byte "land up and formed\"                                     ; A395
    .byte "this cliff.30 Yearsago,Yamski and I\"                    ; A3A8
    .byte "took this cliff on\"                                     ; A3CC
    .byte "to see what was on\"                                     ; A3DF
    .byte "the other side.But,we weren't preparedfor it.We "        ; A3F2
    .byte "did\"                                                    ; A422
    .byte "expect the\"                                             ; A426
    .byte "temperature to be\"                                      ; A431
    .byte "low but__On that\"                                       ; A443
    .byte "cliff,there's\"                                          ; A454
    .byte "always a biting\"                                        ; A462
    .byte "cold wind.The cold\"                                     ; A472
    .byte "air lowers your\"                                        ; A485
    .byte "body temperature.",$0A                                   ; A495
Msg_C_97:
    .byte "Yamski,was below\"                                       ; A4A7
    .byte "me.He cut his own\"                                      ; A4B8
    .byte "rope__and I didn't\"                                     ; A4CA
    .byte "even notice__",$0A                                       ; A4DD
Msg_C_98:
    .byte "Ever since then,\"                                       ; A4EB
    .byte "I've settled here__continuing to\"                       ; A4FC
    .byte "challenge the\"                                          ; A51D
    .byte "cliff,and provide\"                                      ; A52B
    .byte "warning and shelterto my fellow\"                        ; A53D
    .byte "climbers.",$0A                                           ; A55D
Msg_C_99:
    .byte "@2You know,I've been\"                                   ; A567
    .byte "thinkin'_?",$0A                                          ; A57C
Msg_C_9A:
    .byte "@1What is it?",$0A                                       ; A587
Msg_C_9B:
    .byte "@2Seein' a place likethis,makes you\"                    ; A595
    .byte "realize how awesomenature is.But,if\"                    ; A5B9
    .byte "anyone ever told meto live here,I'd\"                    ; A5DD
    .byte "tell them to__you\"                                      ; A601
    .byte "know__I tell you\"                                       ; A613
    .byte "one thing though.IfI did have to live\"                  ; A624
    .byte "here I'd change\"                                        ; A64A
    .byte "things around 'n'\"                                      ; A65A
    .byte "make it better.I\"                                       ; A66C
    .byte "guess the total\"                                        ; A67D
    .byte "opposite of this\"                                       ; A68D
    .byte "would be__Midgar.\"                                      ; A69E
    .byte "When you think of\"                                      ; A6B0
    .byte "it that way,Shinra\"                                     ; A6C2
    .byte "don't seem so bad__",$0A                                 ; A6D5
Msg_C_9C:
    .byte "@2Uurrgh!What the\"                                      ; A6E9
    .byte "hell am I sayin'!?\"                                     ; A6FB
    .byte "The Shinra,not bad? ",$0A                                ; A70E
Msg_C_9D:
    .byte "@1We should hurry\"                                      ; A723
    .byte "on ahead.",$0A                                           ; A735
    .res 16, $30                                                    ; A73F
Msg_C_9E:
    .byte "Errrgaahhh!!",$0A                                        ; A74F
    .byte $30,$30                                                   ; A75C
Msg_C_9F:
    .byte "@1An old crater__\"                                      ; A75E
    .byte "Something fell out\"                                     ; A770
    .byte "of the sky and\"                                         ; A783
    .byte "crashed down here__Leaving a scar on\"                   ; A792
    .byte "the planet.",$0A                                         ; A7B7
Msg_C_A0:
    .byte "@5Incredible,the\"                                       ; A7C3
    .byte "planet has gatheredup all that energy to try and"        ; A7D4
    .byte " heal\"                                                  ; A804
    .byte "itself__",$0A                                            ; A80A
    .byte $30                                                       ; A813
Msg_C_A1:
    .byte "@1Sephiroth took thatenergy and is\"                     ; A814
    .byte "trying to use\"                                          ; A837
    .byte "Meteor.Next time\"                                       ; A845
    .byte "the wound won't be\"                                     ; A856
    .byte "so small.",$0A                                           ; A869
Msg_C_A2:
    .byte "@3The time has come\"                                    ; A873
    .byte "to settle things\"                                       ; A887
    .byte "with Sephiroth,huh?",$0A                                 ; A898
Msg_C_A3:
    .byte "@3I,too,have lost\"                                      ; A8AC
    .byte "many things becauseof Sephiroth.",$0A                    ; A8BE
Msg_C_A4:
    .byte "@3Let's go!",$0A                                         ; A8DF
Msg_C_A5:
    .byte "@1That's_!",$0A                                          ; A8EB
Msg_C_A6:
    .byte "@>So,I finally found\"                                   ; A8F6
    .byte "you.",$0A                                                ; A90B
Msg_C_A7:
    .byte "@@Kyaa haa hah.",$0A                                     ; A910
Msg_C_A8:
    .byte "@@Kyaa haa hah.Haa\"                                     ; A920
    .byte "hah.haa__hah.This\"                                      ; A933
    .byte "is incredible__",$0A                                     ; A945
Msg_C_A9:
    .byte "@?This is the\"                                          ; A955
    .byte $22,"Promised Land",$22," thePresident has been\"         ; A963
    .byte "searching for.",$0A                                      ; A989
Msg_C_AA:
    .byte "@>But,I'll be the onewho gets it.",$0A                   ; A998
Msg_C_AB:
    .byte "@>Sorry,old man.",$0A                                    ; A9BA
Msg_C_AC:
    .byte "@AHeh heh heh__",$0A                                     ; A9CB
Msg_C_AD:
    .byte "@AThat land is no\"                                      ; A9DB
    .byte "one's.",$0A                                              ; A9ED
Msg_C_AE:
    .byte "@AIt's where the\"                                       ; A9F4
    .byte "Reunion will take\"                                      ; AA05
    .byte "place__They will\"                                       ; AA17
    .byte "all gather here__I\"                                     ; AA28
    .byte "wonder if I will\"                                       ; AA3B
    .byte "see__Sephiroth?",$0A                                     ; AA4C
Msg_C_AF:
    .byte "@1Sephiroth!",$0A                                        ; AA5C
Msg_C_B0:
    .byte "@<This is the end!\"                                     ; AA69
    .byte "You're right.This\"                                      ; AA7C
    .byte "is the end of this\"                                     ; AA8E
    .byte "body's usefulness.",$0A                                  ; AAA1
Msg_C_B1:
    .byte "@1He disappeared!?",$0A                                  ; AAB4
Msg_C_B2:
    .byte "@3He might still be\"                                    ; AAC7
    .byte "nearby__",$0A                                            ; AADB
Msg_C_B3:
    .byte "Our purpose is to\"                                      ; AAE4
    .byte "deliver the Black\"                                      ; AAF6
    .byte "Materia to our\"                                         ; AB08
    .byte "master.",$0A                                             ; AB17
Msg_C_B4:
    .byte "@1Our_?",$0A                                             ; AB1F
Msg_C_B5:
    .byte "@7Hey,hey!What's\"                                       ; AB27
    .byte "goin' on?",$0A                                           ; AB38
Msg_C_B6:
    .byte "@1Master_!?",$0A                                         ; AB42
Msg_C_B7:
    .byte "Of course__\"                                            ; AB4E
    .byte "Sephiroth.",$0A                                          ; AB5A
Msg_C_B8:
    .byte "@1Jenova's cells__\"                                     ; AB65
    .byte "hmm.So that's what\"                                     ; AB78
    .byte "this is all about.\"                                     ; AB8B
    .byte "The Jenova\"                                             ; AB9E
    .byte "Reunion__",$0A                                           ; ABA9
Msg_C_B9:
    .byte "@3Not Sephiroth!?You\"                                   ; ABB3
    .byte "mean all this time\"                                     ; ABC8
    .byte "it wasn't Sephirothwe were after?",$0A                   ; ABDB
Msg_C_BA:
    .byte "@1I'll explain later.Right now,the only\"                ; ABFD
    .byte "thing I'm thinking\"                                     ; AC25
    .byte "about is beating\"                                       ; AC38
    .byte "Sephiroth.",$0A                                          ; AC49
Msg_C_BB:
    .byte "@3But Sephiroth is__",$0A                                ; AC54
Msg_C_BC:
    .byte "@1He's here.The real\"                                   ; AC69
    .byte "Sephiroth is just\"                                      ; AC7E
    .byte "beyond here.It's\"                                       ; AC90
    .byte "both incredibly\"                                        ; ACA1
    .byte "wicked and cruel__\"                                     ; ACB1
    .byte "But it's releasing\"                                     ; ACC4
    .byte "a powerfully strongwill from deep\"                      ; ACD7
    .byte "within this\"                                            ; ACF9
    .byte "planet's wound.",$0A                                     ; AD05
Msg_C_BD:
    .byte "@1__The Black Materiais back in our\"                    ; AD15
    .byte "hands.Now all we\"                                       ; AD39
    .byte "have to do is\"                                          ; AD4A
    .byte "defeat Sephiroth\"                                       ; AD58
    .byte "and that'll be the\"                                     ; AD69
    .byte "end of it.",$0A                                          ; AD7C
Msg_C_BE:
    .byte "@3We'd better not\"                                      ; AD87
    .byte "take the Black\"                                         ; AD99
    .byte "Materia any\"                                            ; ADA8
    .byte "further.Why don't\"                                      ; ADB4
    .byte "you give it to\"                                         ; ADC6
    .byte "someone else to\"                                        ; ADD5
    .byte "hold on to?",$0A                                         ; ADE5
Msg_C_BF:
    .byte "@5You want me to takethe Black Materia?\"                ; ADF1
    .byte "__all right,I\"                                          ; AE19
    .byte "understand.",$0A                                         ; AE27
Msg_C_C0:
    .byte "@1Don't give it to\"                                     ; AE33
    .byte "ANYONE.I'm countingon you.",$0A                          ; AE46
Msg_C_C1:
    .byte "@3Let's find\"                                           ; AE61
    .byte "Sephiroth!",$0A                                          ; AE6E
Msg_C_C2:
    .byte "@1We're going in\"                                       ; AE79
    .byte "first!You guys stayand keep watch.",$0A                  ; AE8A
Msg_C_C3:
    .byte "@3What? What is this?",$0A                               ; AEAD
Msg_C_C4:
    .byte "@1Calm down, Tifa.\"                                     ; AEC3
    .byte "Sephiroth is near. Anything could\"                      ; AED6
    .byte "happen.",$0A                                             ; AEF8
Msg_C_C5:
    .byte "@3Nibelheim__",$0A                                       ; AF00
Msg_C_C6:
    .byte "@1This is an illusion Sephioth made up.\"                ; AF0E
    .byte "He's trying to\"                                         ; AF36
    .byte "confuse us. Don't\"                                      ; AF45
    .byte "worry, Tifa.__As\"                                       ; AF57
    .byte "long as we know\"                                        ; AF68
    .byte "it's an illusion,\"                                      ; AF78
    .byte "there's nothing to be afraid of.\"                       ; AF8A
    .byte "Come on, let's keepgoing.",$0A                           ; AFAB
    .byte $20                                                       ; AFC5
Msg_C_C7:
    .byte "@3Yeah, you're right__Hm!? Cloud look!",$0A              ; AFC6
Msg_C_C8:
    .byte "@<All right, let's\"                                     ; AFED
    .byte "go.",$0A                                                 ; B000
Msg_C_C9:
    .byte "@3Stop__Sephiroth.",$0A                                  ; B004
Msg_C_CA:
    .byte "@1This is so stupid.",$0A                                ; B017
Msg_C_CB:
    .byte "@3Cloud__It's just\"                                     ; B02C
    .byte "an illusion. Don't worry about it.",$0A                  ; B03F
Msg_C_CC:
    .byte "@1What's next?",$0A                                      ; B062
Msg_C_CD:
    .byte "@3Stop it already!",$0A                                  ; B071
Msg_C_CE:
    .byte "@1__This is what\"                                       ; B084
    .byte "actually happened\"                                      ; B095
    .byte "5 years ago.But\"                                        ; B0A7
    .byte "It's probably not\"                                      ; B0B7
    .byte "me that's going to come out of the\"                     ; B0C9
    .byte "mansion. He's goingto try and show us another st"        ; B0EC
    .byte "upid\"                                                   ; B11C
    .byte "illusion.",$0A                                           ; B121
    .byte $30                                                       ; B12B
Msg_C_CF:
    .byte "@1See__didn't I tell you?",$0A                           ; B12C
Msg_C_D0:
    .byte "Zangan:Hey! It's\"                                       ; B146
    .byte "you!",$0A                                                ; B157
Msg_C_D1:
    .byte "You're still\"                                           ; B15C
    .byte "sane right?",$0A                                         ; B169
Msg_C_D2:
    .byte "Then come over\"                                         ; B175
    .byte "here and help me!",$0A                                   ; B184
Msg_C_D3:
    .byte "@3I don't__want to\"                                     ; B196
    .byte "watch this. Cloud__don't watch!",$0A                     ; B1A9
Msg_C_D4:
    .byte "I'll check this\"                                        ; B1C9
    .byte "house. You check\"                                       ; B1D9
    .byte "that one over there",$0A                                 ; B1EA
Msg_C_D5:
    .byte "@1Sephiroth! I know\"                                    ; B1FE
    .byte "you're listening!\"                                      ; B212
    .byte "I know what you\"                                        ; B224
    .byte "want to say.\"                                           ; B234
    .byte "That I wasn't in\"                                       ; B241
    .byte "Nibelheim 5 years\"                                      ; B252
    .byte "ago. That's it\"                                         ; B264
    .byte "isn't it?",$0A                                           ; B273
Msg_C_D6:
    .byte "@<I see you finally\"                                    ; B27D
    .byte "understand.",$0A                                         ; B291
Msg_C_D7:
    .byte "@1Even making me see this won't affect\"                 ; B29D
    .byte "me. I remember it\"                                      ; B2C4
    .byte "all. The heat of\"                                       ; B2D6
    .byte "the fire__the pain in my body__and in my heart!",$0A     ; B2E7
    .byte $30,$30,$30                                               ; B317
Msg_C_D8:
    .byte "@<Oh,is that so?You\"                                    ; B31A
    .byte "are just a puppet__you have no heart__and cannot"        ; B32E
    .byte " feel anypain__How can therebe any meaning in\"          ; B35E
    .byte "the memory of such\"                                     ; B38C
    .byte "a being?What I haveshown you is\"                        ; B39F
    .byte "reality.What you\"                                       ; B3BF
    .byte "remember,that is\"                                       ; B3D0
    .byte "the illusion.__Do\"                                      ; B3E1
    .byte "you understand?",$0A                                     ; B3F3
Msg_C_D9:
    .byte "@1I don't want to\"                                      ; B403
    .byte "understand.But,I\"                                       ; B415
    .byte "want to ask you\"                                        ; B426
    .byte "one thing.Why__why are you doing this?",$0A              ; B436
Msg_C_DA:
    .byte "@<Ha,ha,ha__I want totake you back to\"                  ; B45D
    .byte "your real self.The\"                                     ; B483
    .byte "one who gave me theBlack Materia that\"                  ; B496
    .byte "day__Who would haveever thought a\"                      ; B4BC
    .byte "failed experiment\"                                      ; B4DE
    .byte "would prove so\"                                         ; B4F0
    .byte "useful?Hojo would\"                                      ; B4FF
    .byte "die if he knew.",$0A                                     ; B511
Msg_C_DB:
    .byte "@1Hojo!?What does he\"                                   ; B521
    .byte "have to do with\"                                        ; B536
    .byte "me!?",$0A                                                ; B546
Msg_C_DC:
    .byte "@<5 years ago you\"                                      ; B54B
    .byte "were__constructed\"                                      ; B55D
    .byte "by Hojo,piece by\"                                       ; B56F
    .byte "piece,right after\"                                      ; B580
    .byte "Nibelheim was\"                                          ; B592
    .byte "burnt.A puppet madeup of vibrant\"                       ; B5A0
    .byte "Jenova cells,her\"                                       ; B5C1
    .byte "knowledge,and the\"                                      ; B5D2
    .byte "power of Mako.An\"                                       ; B5E4
    .byte "incomplete\"                                             ; B5F5
    .byte "Sephiroth clone.Noteven given a\"                        ; B600
    .byte "number__That is\"                                        ; B620
    .byte "your reality.",$0A                                       ; B630
Msg_C_DD:
    .byte "@3Cloud__Don't listento him__Close your\"                ; B63E
    .byte "ears!Close your\"                                        ; B666
    .byte "eyes!All that talk of Hojo\"                             ; B676
    .byte "constructing you\"                                       ; B691
    .byte "is a lie.Don't\"                                         ; B6A2
    .byte "we have our\"                                            ; B6B1
    .byte "memories together?\"                                     ; B6BD
    .byte "Being kids\"                                             ; B6D0
    .byte "together,starlit\"                                       ; B6DB
    .byte "nights__",$0A                                            ; B6EC
Msg_C_DE:
    .byte "@<Ha,ha,ha__Tifa__Whyare you so worried\"                ; B6F5
    .byte "and scared by thosewords?Hmm__Shall I\"                  ; B71D
    .byte "show everyone here\"                                     ; B743
    .byte "what's in your\"                                         ; B756
    .byte "heart?__Ha,ha,ha!\"                                      ; B765
    .byte "You look like\"                                          ; B777
    .byte "you're not feeling\"                                     ; B785
    .byte "well.",$0A                                               ; B798
Msg_C_DF:
    .byte "@1__Tifa?Is Sephirothright?",$0A                         ; B79E
Msg_C_E0:
    .byte "@3Cloud__",$0A                                           ; B7BA
Msg_C_E1:
    .byte "@1Why are you so\"                                       ; B7C4
    .byte "scared?Don't worry\"                                     ; B7D5
    .byte "about me.I'm all\"                                       ; B7E8
    .byte "right.No matter howconfused I am,I'll\"                  ; B7F9
    .byte "never believe a\"                                        ; B81F
    .byte "word that Sephirothsays.\"                               ; B82F
    .byte "__It's true that\"                                       ; B848
    .byte "sometimes I can't\"                                      ; B859
    .byte "figure out who I\"                                       ; B86B
    .byte "am.There's a lot ofthings muddled up\"                   ; B87C
    .byte "in my memories.But,Tifa__But you said,",$22,"Long time"  ; B8A1
    .byte " no see,\"                                               ; B8D1
    .byte "Cloud",$22," right?Those\"                               ; B8DA
    .byte "words will always\"                                      ; B8ED
    .byte "support me.I am theone you grew up\"                     ; B8FF
    .byte "with.I'm Cloud of\"                                      ; B922
    .byte "Nibelheim.No matterhow much I lose\"                     ; B934
    .byte "faith in myself,\"                                       ; B957
    .byte "that is the truth. __That's why you\"                    ; B968
    .byte "shouldn't be so\"                                        ; B98C
    .byte "scared.No matter\"                                       ; B99C
    .byte "what anyone else\"                                       ; B9AD
    .byte "says to me,it's\"                                        ; B9BE
    .byte "your attitude that\"                                     ; B9CE
    .byte "counts__",$0A                                            ; B9E1
Msg_C_E2:
    .byte "@3No,that's not true,Cloud__",$0A                        ; B9EA
Msg_C_E3:
    .byte "@1What's not?Aren't Ithe same Cloud you\"                ; BA07
    .byte "grew up with?",$0A                                       ; BA2F
Msg_C_E4:
    .byte "@3That's not what I\"                                    ; BA3D
    .byte "meant__I don't knowhow to say it__\"                     ; BA51
    .byte "Cloud,I need some\"                                      ; BA74
    .byte "time__Just give me\"                                     ; BA86
    .byte "a little time__",$0A                                     ; BA99
Msg_C_E5:
    .byte "@<Cloud__Don't blame\"                                   ; BAA9
    .byte "Tifa.The ability tochange one's looks,voice,and "        ; BABE
    .byte "words,is\"                                               ; BAEE
    .byte "the power of\"                                           ; BAF7
    .byte "Jenova.Inside of\"                                       ; BB04
    .byte "you,Jenova has\"                                         ; BB15
    .byte "merged with Tifa's\"                                     ; BB24
    .byte "memories,creating\"                                      ; BB37
    .byte "you.Out of Tifa's\"                                      ; BB49
    .byte "memory__A boy namedCloud might've justbeen a par"        ; BB5B
    .byte "t of\"                                                   ; BB8B
    .byte "them.",$0A                                               ; BB90
Msg_C_E6:
    .byte "@3Cloud__Please__\"                                      ; BB96
    .byte "don't think right\"                                      ; BBA8
    .byte "now.",$0A                                                ; BBBA
Msg_C_E7:
    .byte "@<Ha,ha,ha__Think,\"                                     ; BBBF
    .byte "Cloud!__Cloud?Ha,\"                                      ; BBD2
    .byte "ha,ha__Oh,excuse\"                                       ; BBE4
    .byte "me.You never had a\"                                     ; BBF5
    .byte "name.",$0A                                               ; BC08
Msg_C_E8:
    .byte "@1Shut up__Sephiroth.",$0A                               ; BC0E
Msg_C_E9:
    .byte "@<You still don't\"                                      ; BC24
    .byte "understand? Then,doyou remember the \"                   ; BC36
    .byte "picture that we\"                                        ; BC5B
    .byte "took before we\"                                         ; BC6B
    .byte "headed for\"                                             ; BC7A
    .byte "Mt.Nibel?__Tifa,\"                                       ; BC85
    .byte "you remember,right?__But there's no\"                    ; BC96
    .byte "way he would know.",$0A                                  ; BCBA
Msg_C_EA:
    .byte "@<Now,what happened\"                                    ; BCCD
    .byte "to that picture?",$0A                                    ; BCE1
Msg_C_EB:
    .byte "@<__Is this it?",$0A                                     ; BCF2
Msg_C_EC:
    .byte "@<Do you want to see it? It turned out\"                 ; BD02
    .byte "pretty good.",$0A                                        ; BD29
Msg_C_ED:
    .byte "@3Cloud don't__",$0A                                     ; BD36
Msg_C_EE:
    .byte "@1I should be in the picture. Even if\"                  ; BD46
    .byte "I'm not in there,I\"                                     ; BD6C
    .byte "know this is just\"                                      ; BD7F
    .byte "an illusion.",$0A                                        ; BD91
Msg_C_EF:
    .byte "@1The truth is in my\"                                   ; BD9E
    .byte "memory__5 years\"                                        ; BDB3
    .byte "ago,I came back to\"                                     ; BDC3
    .byte "Nibelheim,to\"                                           ; BDD6
    .byte "inspect the\"                                            ; BDE3
    .byte "reactor.I was 16.\"                                      ; BDEF
    .byte "I was excited,this was my 1st mission after beco"        ; BE01
    .byte "ming 1st Class in SOLDIER.",$0A                          ; BE31
Msg_C_F0:
    .byte "@1__SOLDIER,1st\"                                        ; BE4C
    .byte "Class?",$0A                                              ; BE5C
Msg_C_F1:
    .byte "@1__SOLDIER!?",$0A                                       ; BE63
Msg_C_F2:
    .byte "@1When did I enter\"                                     ; BE71
    .byte "SOLDIER?",$0A                                            ; BE84
Msg_C_F3:
    .byte "@1__How did I join\"                                     ; BE8D
    .byte "SOLDIER!?",$0A                                           ; BEA0
Msg_C_F4:
    .byte "@1__Why__why can't I\"                                   ; BEAA
    .byte "remember?",$00                                           ; BEBF
Msg_C_F5:
    .byte "@3Cloud?",$0A                                            ; BEC9
Msg_C_F6:
    .byte "@1I'm__I'm__Ngh__",$0A                                   ; BED2
Msg_D_7F:
    .byte "@2You ready?",$0A                                        ; BEE4
    .byte $30,$30,$30,$30,$30,$30,$30                               ; BEF1
Msg_C_FB:
    .byte "I am really worriedabout that girl!",$0A                 ; BEF8
Msg_C_FC:
    .byte "In my years,I have\"                                     ; BF1C
    .byte "never seen anyone\"                                      ; BF2F
    .byte "come out of that\"                                       ; BF41
    .byte "forest!",$0A                                             ; BF52
Msg_C_FD:
    .byte "Who are you!?Nobodycan change my mind!",$0A              ; BF5A
Msg_C_FE:
    .byte "Boss,you already\"                                       ; BF81
    .byte "found Lunar Harp,\"                                      ; BF92
    .byte "what more do you\"                                       ; BFA4
    .byte "want?You're such a\"                                     ; BFB5
    .byte "greedy fellow!",$0A                                      ; BFC8
    .byte $FF,$FF                                                   ; BFD7
MsgTable_D:
    .word Msg_D_00, $3030, Msg_D_02, Msg_D_03                       ; BFD9
    .word Msg_D_04, Msg_D_05, Msg_D_06, Msg_D_07                    ; BFE1
    .word Msg_D_08, Msg_D_09, Msg_D_0A, Msg_D_0B                    ; BFE9
    .word Msg_D_0C, Msg_D_0D, Msg_D_0E, Msg_D_0F                    ; BFF1
    .word Msg_D_10, Msg_D_11, Msg_D_12, Msg_D_13                    ; BFF9
    .word Msg_D_14, Msg_D_15, Msg_D_16, Msg_D_17                    ; C001
    .word Msg_D_18, Msg_D_19, Msg_D_1A, Msg_D_1B                    ; C009
    .word Msg_D_1C, Msg_D_1D, Msg_D_1E, Msg_D_1F                    ; C011
    .word Msg_D_20, Msg_D_21, Msg_D_22, Msg_D_23                    ; C019
    .word Msg_D_24, Msg_D_25, Msg_D_26, Msg_D_27                    ; C021
    .word Msg_D_28, Msg_D_29, Msg_D_2A, Msg_D_2B                    ; C029
    .word Msg_D_2C, Msg_D_2D, Msg_D_2E, Msg_D_2F                    ; C031
    .word Msg_D_30, Msg_D_31, Msg_D_32, Msg_D_33                    ; C039
    .word Msg_D_34, Msg_D_35, Msg_D_36, Msg_D_37                    ; C041
    .word Msg_D_38, Msg_D_39, Msg_D_3A, Msg_D_3B                    ; C049
    .word Msg_D_3C, Msg_D_3D, Msg_D_3E, Msg_D_3F                    ; C051
    .word Msg_D_40, Msg_D_41, Msg_D_42, Msg_D_43                    ; C059
    .word Msg_D_44, Msg_D_45, Msg_D_46, Msg_D_47                    ; C061
    .word Msg_D_48, Msg_D_49, Msg_D_4A, Msg_D_4B                    ; C069
    .word Msg_D_4C, Msg_D_4D, Msg_D_4E, Msg_D_4F                    ; C071
    .word Msg_D_50, Msg_D_51, Msg_D_52, Msg_D_53                    ; C079
    .word Msg_D_54, Msg_D_55, Msg_D_56, Msg_D_57                    ; C081
    .word Msg_D_58, Msg_D_59, Msg_D_0D, Msg_D_5B                    ; C089
    .word Msg_D_5C, Msg_D_5D, Msg_D_5E, Msg_D_5F                    ; C091
    .word Msg_D_60, Msg_D_61, Msg_D_62, Msg_D_63                    ; C099
    .word Msg_D_64, Msg_D_65, Msg_D_66, Msg_D_67                    ; C0A1
    .word Msg_D_68, Msg_D_69, Msg_D_6A, Msg_D_6B                    ; C0A9
    .word Msg_D_6C, Msg_D_6D, Msg_D_6E, Msg_D_6F                    ; C0B1
    .word Msg_D_70, Msg_D_71, Msg_D_72, Msg_D_73                    ; C0B9
    .word Msg_D_74, Msg_D_75, Msg_D_76, Msg_D_77                    ; C0C1
    .word Msg_D_78, Msg_D_79, Msg_D_7A, Msg_D_7B                    ; C0C9
    .word Msg_D_7C, Msg_D_7D, Msg_D_7E, Msg_D_7F                    ; C0D1
    .word Msg_D_80, Msg_D_81, Msg_D_82, Msg_D_83                    ; C0D9
    .word Msg_D_84, Msg_D_85, Msg_D_86, Msg_D_87                    ; C0E1
    .word Msg_D_88, Msg_D_89, Msg_D_8A, Msg_D_8B                    ; C0E9
    .word Msg_D_8C, Msg_D_8D, Msg_D_8E, Msg_D_8F                    ; C0F1
    .word Msg_D_90, Msg_D_91, Msg_D_92, Msg_D_93                    ; C0F9
    .word Msg_D_94, Msg_D_95, Msg_D_96, Msg_D_97                    ; C101
    .word Msg_D_98, Msg_D_99, Msg_D_9A, Msg_D_9B                    ; C109
    .word Msg_D_9C, Msg_D_9D, Msg_D_9E, Msg_D_9F                    ; C111
    .word Msg_D_A0, Msg_D_A1, Msg_D_A2, Msg_D_A3                    ; C119
    .word Msg_D_A4, Msg_D_A5, Msg_D_A6, Msg_D_A7                    ; C121
    .word Msg_D_A8, Msg_D_A9, Msg_D_AA, Msg_D_AB                    ; C129
    .word Msg_D_AC, Msg_D_AD, $3030, $3030                          ; C131
    .word $3030, $3030                                              ; C139
Msg_D_00:
    .byte "@1Just as I\"                                            ; C13D
    .byte "thought, This\"                                          ; C149
    .byte "picture's fake.",$0A                                     ; C157
    .byte $30,$30,$30,$30,$30                                       ; C167
Msg_D_02:
    .byte "@@Wow!That's amazing!It's all Materia?",$0A              ; C16C
Msg_D_03:
    .byte "@>The outside's rich\"                                   ; C193
    .byte "with Mako energy,\"                                      ; C1A8
    .byte "The inside is a\"                                        ; C1BA
    .byte "treasure trove of\"                                      ; C1CA
    .byte "Materia.This truly\"                                     ; C1DC
    .byte "is the Promised\"                                        ; C1EF
    .byte "Land.",$0A                                               ; C1FF
Msg_D_04:
    .byte "@AThere is no such\"                                     ; C205
    .byte "thing as the\"                                           ; C218
    .byte "Promised Land.It's\"                                     ; C225
    .byte "a legend__an old\"                                       ; C238
    .byte "wives tale__it's\"                                       ; C249
    .byte "utterly ridiculous.",$0A                                 ; C25A
Msg_D_05:
    .byte "@>Everything as I\"                                      ; C26E
    .byte "imagined it to be.\"                                     ; C280
    .byte "Isn't it splendid?\"                                     ; C293
    .byte "It is that kind of\"                                     ; C2A6
    .byte "dullness that makesyou a 2nd-rate\"                      ; C2B9
    .byte "scientist.",$0A                                          ; C2DB
Msg_D_06:
    .byte "@>What's happening?",$0A                                 ; C2E6
Msg_D_07:
    .byte "@AWeapon__Then it\"                                      ; C2FA
    .byte "really does exist__I didn't believe init.",$0A           ; C30C
Msg_D_08:
    .byte "@>What does this\"                                       ; C336
    .byte "mean?",$0A                                               ; C347
Msg_D_09:
    .byte "@A__Weapon.Monsters\"                                    ; C34D
    .byte "created by the\"                                         ; C361
    .byte "Planet.That's what\"                                     ; C370
    .byte "was stated in\"                                          ; C383
    .byte "Professor Gast's\"                                       ; C391
    .byte "report.",$0A                                             ; C3A2
Msg_D_0A:
    .byte "@>I never saw that\"                                     ; C3AA
    .byte "report__Where is\"                                       ; C3BD
    .byte "it?",$0A                                                 ; C3CE
Msg_D_0B:
    .byte "@AHere,right here.",$0A                                  ; C3D2
Msg_D_0C:
    .byte "@>You keep a lot of\"                                    ; C3E5
    .byte "things to yourself.",$0A                                 ; C3F9
Msg_D_0D:
    .byte "@3Cloud__",$0A                                           ; C40D
    .byte $30,$30,$30,$30,$30,$30,$30,$30,$30,$30,$30,$30,$30,$30,$30; C417
Msg_D_0E:
    .byte "@5What's going on?\"                                     ; C426
    .byte "Where am I!?Don't\"                                      ; C439
    .byte "leave me alone!",$0A                                     ; C44B
Msg_D_0F:
    .byte "RedX`,you're here!\"                                     ; C45B
    .byte "I'm so glad?",$0A                                        ; C46E
Msg_D_10:
    .byte "@5Tifa!",$0A                                             ; C47B
Msg_D_11:
    .byte "@5Something is\"                                         ; C483
    .byte "strange__Why was itdark all of a\"                       ; C492
    .byte "sudden and Where iseverybody?",$0A                       ; C4B3
Msg_D_12:
    .byte "Everyone's waiting!Cloud's in trouble!",$0A              ; C4D1
Msg_D_13:
    .byte "Please come.Help\"                                       ; C4F8
    .byte "us!",$0A                                                 ; C509
Msg_D_14:
    .byte "Over there!",$0A                                         ; C50D
Msg_D_15:
    .byte "@5R,right!I'm not\"                                      ; C519
    .byte "sure I understand__but I'll go if you\"                  ; C52B
    .byte "want me to.",$0A                                         ; C551
Msg_D_16:
    .byte "__hee hee hee__And\"                                     ; C55D
    .byte "remember__",$0A                                          ; C570
Msg_D_17:
    .byte "__the Black\"                                            ; C57B
    .byte "Materia!",$0A                                            ; C587
Msg_D_18:
    .byte "@@Mr.President__I've\"                                   ; C590
    .byte "got a bad feeling\"                                      ; C5A5
    .byte "about this place__",$0A                                  ; C5B7
Msg_D_19:
    .byte "@>Hmm__perhaps we\"                                      ; C5CA
    .byte "should return to\"                                       ; C5DC
    .byte "the ship now.We\"                                        ; C5ED
    .byte "need to prepare forthe inspection\"                      ; C5FD
    .byte "anyway.",$0A                                             ; C61F
Msg_D_1A:
    .byte "@@Hey!Where did you\"                                    ; C627
    .byte "come from?",$0A                                          ; C63B
Msg_D_1B:
    .byte "@1__don't know__",$0A                                    ; C646
Msg_D_1C:
    .byte "@1This place is goingto get rough.Betterleave th"        ; C657
    .byte "ings to me\"                                             ; C687
    .byte "and get out of herewhile you still\"                     ; C692
    .byte "can!",$0A                                                ; C6B5
Msg_D_1D:
    .byte "@>Leave things to\"                                      ; C6BA
    .byte "you?Hmph__I don't\"                                      ; C6CC
    .byte "know what you mean",$0A                                  ; C6DE
Msg_D_1E:
    .byte "@1This is where the\"                                    ; C6F1
    .byte "Reunion is\"                                             ; C705
    .byte "happening.Where\"                                        ; C710
    .byte "everything begins\"                                      ; C720
    .byte "and ends.",$0A                                           ; C732
Msg_D_1F:
    .byte "@3Cloud!",$0A                                            ; C73C
Msg_D_20:
    .byte "@5I'm here to help\"                                     ; C745
    .byte "you,Cloud!",$0A                                          ; C758
Msg_D_21:
    .byte "@1Thanks__RedX`.\"                                       ; C763
    .byte "Where's the Black\"                                      ; C774
    .byte "Materia?",$0A                                            ; C786
Msg_D_22:
    .byte "@3Cloud!",$0A                                            ; C78F
Msg_D_23:
    .byte "@5It's safe.I'm\"                                        ; C798
    .byte "holding onto it.",$0A                                    ; C7A8
Msg_D_24:
    .byte "@1I'll take it from\"                                    ; C7B9
    .byte "here.Give me the__\"                                     ; C7CD
    .byte "Black Materia.",$0A                                      ; C7E0
Msg_D_25:
    .byte "@3Can't you hear me\"                                    ; C7EF
    .byte "Cloud!?",$0A                                             ; C803
Msg_D_26:
    .byte "@5Are you all right,\"                                   ; C80B
    .byte "Cloud?",$0A                                              ; C820
Msg_D_27:
    .byte "@5Then__here you go.Iwas a little\"                      ; C827
    .byte "apprehensive\"                                           ; C849
    .byte "holding this thing.",$0A                                 ; C856
Msg_D_28:
    .byte "@3No,RedX`!! Please\"                                    ; C86A
    .byte "stop,Cloud!",$0A                                         ; C87E
Msg_D_29:
    .byte "@1Thanks__leave the\"                                    ; C88A
    .byte "rest to me.",$0A                                         ; C89E
Msg_D_2A:
    .byte "@1Everyone,thanks foreverything.And__I'msorry.",$0A      ; C8AA
Msg_D_2B:
    .byte "@1__Sorry.",$0A                                          ; C8D9
Msg_D_2C:
    .byte "@1Especially you,\"                                      ; C8E4
    .byte "Tifa.I'm really\"                                        ; C8F6
    .byte "sorry.You've been\"                                      ; C906
    .byte "good to me__I don'tknow what to say__\"                  ; C918
    .byte "I never lived up tobeing Cloud.Tifa__\"                  ; C93E
    .byte "Maybe one day\"                                          ; C964
    .byte "you'll meet the\"                                        ; C972
    .byte "real Cloud.",$0A                                         ; C982
Msg_D_2D:
    .byte "@AHa,ha,ha__this is\"                                    ; C98E
    .byte "perfect!It means\"                                       ; C9A2
    .byte "that my experiment\"                                     ; C9B3
    .byte "was a complete\"                                         ; C9C6
    .byte "success!",$0A                                            ; C9D5
Msg_D_2E:
    .byte "@AWhat number were\"                                     ; C9DE
    .byte "you?Huh?Where is\"                                       ; C9F1
    .byte "your tattoo?",$0A                                        ; CA02
Msg_D_2F:
    .byte "@1Prof.Hojo__I don't\"                                   ; CA0F
    .byte "have a number.You\"                                      ; CA24
    .byte "didn't give me one\"                                     ; CA36
    .byte "because I was a\"                                        ; CA49
    .byte "failed experiment.",$0A                                  ; CA59
Msg_D_30:
    .byte "@AWhat the_?You mean\"                                   ; CA6C
    .byte "only a failure madeit here?",$0A                         ; CA81
Msg_D_31:
    .byte "@1Professor__please\"                                    ; CA9D
    .byte "give me a number.\"                                      ; CAB1
    .byte "Please,Professor__",$0A                                  ; CAC3
Msg_D_32:
    .byte "@AShut up,miserable\"                                    ; CAD6
    .byte "failure__",$0A                                           ; CAEA
Msg_D_33:
    .byte "@>Who__is that? ",$0A                                    ; CAF4
Msg_D_34:
    .byte "@A__He's a Sephiroth\"                                   ; CB05
    .byte "clone I created\"                                        ; CB1A
    .byte "after the real\"                                         ; CB2A
    .byte "Sephiroth died 5\"                                       ; CB39
    .byte "years ago.Jenova\"                                       ; CB4A
    .byte "cells and Mako,withmy knowledge and\"                    ; CB5B
    .byte "skills,have been\"                                       ; CB7F
    .byte "combined with\"                                          ; CB90
    .byte "science and nature\"                                     ; CB9E
    .byte "to bring him to\"                                        ; CBB1
    .byte "life.",$0A                                               ; CBC1
Msg_D_35:
    .byte "@A__I'm not wild\"                                       ; CBC7
    .byte "about the failure\"                                      ; CBD8
    .byte "part,but the JenovaReunion Theory has\"                  ; CBEA
    .byte "now been proven.",$0A                                    ; CC10
Msg_D_36:
    .byte "@AYou see,even if\"                                      ; CC21
    .byte "Jenova's body is\"                                       ; CC33
    .byte "dismembered,it willeventually become\"                   ; CC44
    .byte "one again.That's\"                                       ; CC69
    .byte "what is meant by\"                                       ; CC7A
    .byte "Jenova's Reunion.",$0A                                   ; CC8B
Msg_D_37:
    .byte "@AI have been waitingfor the Reunion to\"                ; CC9D
    .byte "start.5 years have\"                                     ; CCC5
    .byte "passed,and now the\"                                     ; CCD8
    .byte "Clones have begun\"                                      ; CCEB
    .byte "to return.",$0A                                          ; CCFD
Msg_D_38:
    .byte "@AI thought the\"                                        ; CD08
    .byte "clones would begin\"                                     ; CD18
    .byte "to gather at Midgarwhere Jenova is\"                     ; CD2B
    .byte "stored.But my\"                                          ; CD4E
    .byte "predictions were\"                                       ; CD5C
    .byte "not entirely\"                                           ; CD6D
    .byte "correct.Jenova\"                                         ; CD7A
    .byte "itself began to\"                                        ; CD89
    .byte "move away from the\"                                     ; CD99
    .byte "Shinra Building.",$0A                                    ; CDAC
Msg_D_39:
    .byte "@ABut being a genius\"                                   ; CDBD
    .byte "that I am,I soon\"                                       ; CDD2
    .byte "figured it out.You\"                                     ; CDE3
    .byte "see it was all\"                                         ; CDF6
    .byte "Sephiroth's doing.\"                                     ; CE05
    .byte "Sephiroth is not\"                                       ; CE18
    .byte "just content to\"                                        ; CE29
    .byte "diffuse his will\"                                       ; CE39
    .byte "into the\"                                               ; CE4A
    .byte "Lifestream__he\"                                         ; CE53
    .byte "wants to maniplate\"                                     ; CE62
    .byte "the Clones himself.",$0A                                 ; CE75
Msg_D_3A:
    .byte "@1Yes,that was how itgot started.",$0A                   ; CE89
Msg_D_3B:
    .byte "@AI wondered where\"                                     ; CEAB
    .byte "the clones were\"                                        ; CEBE
    .byte "going,but I was\"                                        ; CECE
    .byte "never able to\"                                          ; CEDE
    .byte "figure it out.",$0A                                      ; CEEC
Msg_D_3C:
    .byte "@1I couldn't figure\"                                    ; CEFB
    .byte "it out,either.",$0A                                      ; CF0F
Msg_D_3D:
    .byte "@AThe one thing that\"                                   ; CF1E
    .byte "I did know was thatSephiroth was at\"                    ; CF33
    .byte "their final\"                                            ; CF57
    .byte "destinations.",$0A                                       ; CF63
Msg_D_3E:
    .byte "@1I wasn't pursuing\"                                    ; CF71
    .byte "Sephiroth.\"                                             ; CF85
    .byte "I was being\"                                            ; CF90
    .byte "summoned by\"                                            ; CF9C
    .byte "Sephiroth.All the\"                                      ; CFA8
    .byte "anger and hatred I\"                                     ; CFBA
    .byte "bore him made it\"                                       ; CFCD
    .byte "impossible for me\"                                      ; CFDE
    .byte "to ever forget him.That and what he\"                    ; CFF0
    .byte "gave me.",$0A                                            ; D014
Msg_D_3F:
    .byte "@1Sephiroth?\"                                           ; D01D
    .byte "Sephiroth?I'm here.And I have brought\"                  ; D02A
    .byte "you the Black\"                                          ; D050
    .byte "Materia.Show\"                                           ; D05E
    .byte "yourself to me.\"                                        ; D06B
    .byte "Where are you?",$0A                                      ; D07B
Msg_D_40:
    .byte "@1Sephiroth__So we\"                                     ; D08A
    .byte "finally meet again.",$0A                                 ; D09D
Msg_D_41:
    .byte "@ADid you see it!It'sSephiroth!So he IS\"                ; D0B1
    .byte "here!",$0A                                               ; D0D9
Msg_D_42:
    .byte "@AThis is perfect!\"                                     ; D0DF
    .byte "Both Jenova's\"                                          ; D0F2
    .byte "Reunion and\"                                            ; D100
    .byte "Sephiroth's will \"                                      ; D10C
    .byte "will not be  \"                                          ; D11E
    .byte "diffused into the\"                                      ; D12C
    .byte "Lifestream,but\"                                         ; D13E
    .byte "gathered here!\"                                         ; D14D
    .byte "Mwa haa,ha__",$0A                                        ; D15C
Msg_D_43:
    .byte "@3What are you so\"                                      ; D169
    .byte "happy about,\"                                           ; D17B
    .byte "Professor?You know\"                                     ; D188
    .byte "what this means,\"                                       ; D19B
    .byte "don't you?Cloud hasthe Black Materia!\"                  ; D1AC
    .byte "Sephiroth is going\"                                     ; D1D2
    .byte "to summon Meteor!\"                                      ; D1E5
    .byte "Every single personis going to die!",$0A                 ; D1F7
Msg_D_44:
    .byte "@>Whatever I say now\"                                   ; D21B
    .byte "is too little__too\"                                     ; D230
    .byte "late__We must\"                                          ; D243
    .byte "evacuate.",$0A                                           ; D251
Msg_D_45:
    .byte "@5Cloud,NO!Stop!\"                                       ; D25B
    .byte "Please!",$0A                                             ; D26C
Msg_D_46:
    .byte "@3Cloud!!!",$0A                                          ; D274
Msg_D_47:
    .byte "@1__Tifa__",$0A                                          ; D27F
Msg_D_48:
    .byte "@3Is that you?Cloud!",$0A                                ; D28A
Msg_D_49:
    .byte "@3Cloud__Talk to me.\"                                   ; D29F
    .byte "About anything,someimportant memory toyou__Now t"        ; D2B4
    .byte "hat I \"                                                 ; D2E4
    .byte "think of it,Why didyou want to join\"                    ; D2EB
    .byte "SOLDIER in the\"                                         ; D30F
    .byte "first place?I\"                                          ; D31E
    .byte "always thought it\"                                      ; D32C
    .byte "was a sudden\"                                           ; D33E
    .byte "decision you made__",$0A                                 ; D34B
    .byte $30                                                       ; D35F
Msg_D_4A:
    .byte "@1__I was\"                                              ; D360
    .byte "devastated__I\"                                          ; D36A
    .byte "wanted to be\"                                           ; D378
    .byte "noticed.\"                                               ; D385
    .byte "I thought if I got\"                                     ; D38E
    .byte "stronger I could\"                                       ; D3A1
    .byte "get someone to\"                                         ; D3B2
    .byte "notice__",$0A                                            ; D3C1
Msg_D_4B:
    .byte "@3Someone has to\"                                       ; D3CA
    .byte "notice you_?__who?",$0A                                  ; D3DB
Msg_D_4C:
    .byte "@1You__",$0A                                             ; D3EE
Msg_D_4D:
    .byte "@3__Me?Why!?",$0A                                        ; D3F6
Msg_D_4E:
    .byte "@1Tifa__did you\"                                        ; D403
    .byte "forget__about thosedays?",$0A                            ; D413
Msg_D_4F:
    .byte "@3Look__I__I'm\"                                         ; D42C
    .byte "sorry__But what areyou talking about?",$0A               ; D43B
Msg_D_50:
    .byte "@1No__it's all right.You were having a\"                 ; D461
    .byte "hard time back\"                                         ; D488
    .byte "then.It's only\"                                         ; D497
    .byte "natural you don't\"                                      ; D4A6
    .byte "remember me back\"                                       ; D4B8
    .byte "then.It's importantto me__I hate to\"                    ; D4C9
    .byte "say it but__It's a\"                                     ; D4ED
    .byte "very important\"                                         ; D500
    .byte "memory__",$0A                                            ; D50F
Msg_D_51:
    .byte "@1I only used to\"                                       ; D518
    .byte "look up at your\"                                        ; D529
    .byte "house from outside.",$0A                                 ; D539
Msg_D_52:
    .byte "@3__that's right.We\"                                    ; D54D
    .byte "lived next to each\"                                     ; D561
    .byte "other.But I really\"                                     ; D574
    .byte "didn't know you\"                                        ; D587
    .byte "that well.",$0A                                          ; D597
Msg_D_53:
    .byte "@1you always used to be with that\"                      ; D5A2
    .byte "threesome.",$0A                                          ; D5C4
Msg_D_54:
    .byte "@3__That's right.",$0A                                   ; D5CF
Msg_D_55:
    .byte "@1I used to think__\"                                    ; D5E1
    .byte "they were all\"                                          ; D5F5
    .byte "stupid.",$0A                                             ; D603
Msg_D_56:
    .byte "@3What?",$0A                                             ; D60B
Msg_D_57:
    .byte "@1You were all\"                                         ; D613
    .byte "childish,laughing\"                                      ; D622
    .byte "at every little\"                                        ; D634
    .byte "stupid thing.\"                                          ; D644
    .byte "__I know.I'm the\"                                       ; D652
    .byte "one that was\"                                           ; D663
    .byte "stupid.I really\"                                        ; D670
    .byte "wanted to play witheveryone,but I was\"                  ; D680
    .byte "never allowed into\"                                     ; D6A6
    .byte "the group.Then\"                                         ; D6B9
    .byte "later__I began to\"                                      ; D6C8
    .byte "think I was\"                                            ; D6DA
    .byte "different from\"                                         ; D6E6
    .byte "those immature\"                                         ; D6F5
    .byte "kids.That then__\"                                       ; D704
    .byte "maybe__Just maybe,\"                                     ; D715
    .byte "they would invite\"                                      ; D728
    .byte "me in.I thought\"                                        ; D73A
    .byte "that might happen,\"                                     ; D74A
    .byte "so I hung around__\"                                     ; D75D
    .byte "That night I calledyou out to the \"                     ; D770
    .byte "well__I thought to\"                                     ; D793
    .byte "myself you would \"                                      ; D7A6
    .byte "never come,that youhated me.",$0A                        ; D7B8
Msg_D_58:
    .byte "@3Yeah__it was so\"                                      ; D7D5
    .byte "sudden.I was__a bitsurprised.But__It'strue that "        ; D7E7
    .byte "we\"                                                     ; D817
    .byte "weren't THAT close,but__After you lefttown,I rea"        ; D81A
    .byte "lly\"                                                    ; D84A
    .byte "thought about you alot.I used to\"                       ; D84E
    .byte "wonder how Cloud\"                                       ; D86F
    .byte "was doing.I wonder\"                                     ; D880
    .byte "if Cloud was able\"                                      ; D893
    .byte "to get into\"                                            ; D8A5
    .byte "SOLDIER?I started\"                                      ; D8B1
    .byte "reading the\"                                            ; D8C3
    .byte "newspapers,thinkingthat there might bean article"        ; D8CF
    .byte " about\"                                                 ; D8FF
    .byte "you.",$0A                                                ; D906
Msg_D_59:
    .byte "@1That was the first\"                                   ; D90B
    .byte "time I heard about\"                                     ; D920
    .byte "Sephiroth.If I got\"                                     ; D933
    .byte "strong like\"                                            ; D946
    .byte "Sephiroth,then\"                                         ; D952
    .byte "everyone might__If\"                                     ; D961
    .byte "I could just get\"                                       ; D974
    .byte "stronger__Then evenyou would have to \"                  ; D985
    .byte "notice me__",$0A                                         ; D9AB
    .byte $43,$6C,$6F,$75,$64,$5F,$5F,$0A                           ; D9B7
Msg_D_5B:
    .byte "@1Uh__Tifa__",$0A                                        ; D9BF
Msg_D_5C:
    .byte "@3Oh,Cloud_!It's\"                                       ; D9CC
    .byte "really you,isn't\"                                       ; D9DD
    .byte "it?",$0A                                                 ; D9EE
Msg_D_5D:
    .byte "@1Yeah__Tifa__We\"                                       ; D9F2
    .byte "finally__meet\"                                          ; DA03
    .byte "again__",$0A                                             ; DA11
Msg_D_5E:
    .byte "@3You stupid jerk!Youhad us all worried\"                ; DA19
    .byte "sick!",$0A                                               ; DA41
Msg_D_5F:
    .byte "@1Krgh_!",$0A                                            ; DA47
Msg_D_60:
    .byte "@3Cloud!?Are you all\"                                   ; DA50
    .byte "right!?",$0A                                             ; DA65
Msg_D_61:
    .byte "@2Hey,uh,Tifa?\"                                         ; DA6D
    .byte "don't like askin'\"                                      ; DA7C
    .byte "this but__Is he\"                                        ; DA8E
    .byte "really your\"                                            ; DA9E
    .byte "childhood friend?\"                                      ; DAAA
    .byte "And not Sephiroth'sshadow?",$0A                          ; DABC
Msg_D_62:
    .byte "@3No,I'm sure of it!",$0A                                ; DAD7
Msg_D_63:
    .byte "@2Awright,I know__I\"                                    ; DAEC
    .byte "shouldn't have\"                                         ; DB00
    .byte "doubted him.",$0A                                        ; DB0F
Msg_D_64:
    .byte "@3I mean,I didn't\"                                      ; DB1C
    .byte "really find him.\"                                       ; DB2E
    .byte "Cloud found himselfon his own__",$0A                     ; DB3F
Msg_D_65:
    .byte "@2But,I can't win\"                                      ; DB5F
    .byte "against you.You're\"                                     ; DB71
    .byte "some kinda lady.",$0A                                    ; DB84
Msg_D_66:
    .byte "@3People have so manythings pent up\"                    ; DB95
    .byte "inside of\"                                              ; DBB9
    .byte "themselves__And\"                                        ; DBC3
    .byte "they can forget so\"                                     ; DBD3
    .byte "many things__\"                                          ; DBE6
    .byte "Strange__isn't it__",$0A                                 ; DBF4
Msg_D_67:
    .byte "@1Everyone__",$0A                                        ; DC08
Msg_D_68:
    .byte "@5Don't say anything,Cloud.All you've\"                  ; DC15
    .byte "been doing is\"                                          ; DC3B
    .byte "apologizing.",$0A                                        ; DC49
Msg_D_69:
    .byte "@1I remeber every-\"                                     ; DC56
    .byte "thing now__I never was in SOLDIER.",$0A                  ; DC69
Msg_D_6A:
    .byte "@3But Cloud__how\"                                       ; DC8C
    .byte "did you recall whathappened? You\"                       ; DC9D
    .byte "weren't there that day__",$0A                            ; DCBE
Msg_D_6B:
    .byte "@1I became a guard\"                                     ; DCD7
    .byte "employed by Shinra.After a few years\"                   ; DCEA
    .byte "I became friends\"                                       ; DD0F
    .byte "with Zack, a 1st\"                                       ; DD20
    .byte "Class member of\"                                        ; DD31
    .byte "SOLDIER.I was latersent on a mission\"                   ; DD41
    .byte "to accompany Zack\"                                      ; DD66
    .byte "and Sephiroth on a mission to\"                          ; DD78
    .byte "Nibelheim to\"                                           ; DD96
    .byte "investigate the\"                                        ; DDA3
    .byte "reactor.",$0A                                            ; DDB3
Msg_D_6C:
    .byte "@3Zack?Aeris's lost\"                                    ; DDBC
    .byte "boyfriend?",$0A                                          ; DDD0
Msg_D_6D:
    .byte "@1I saw you,but I wasso ashamed,I\"                      ; DDDB
    .byte "couldn't show my\"                                       ; DDFD
    .byte "face,I hid my\"                                          ; DE0E
    .byte "identity from you__But I saw every-\"                    ; DE1C
    .byte "thing__I saw the\"                                       ; DE40
    .byte "reactor,saw\"                                            ; DE51
    .byte "Sephiroth fall intoa state of madness after lear"        ; DE5D
    .byte "ning of\"                                                ; DE8D
    .byte "the Jenova Project and I witnessed\"                     ; DE95
    .byte "Nibelheim burn. My mother,everyone,\"                    ; DEB8
    .byte "the whole town__.",$0A                                   ; DEDC
Msg_D_6E:
    .byte "@1After setting the\"                                    ; DEEE
    .byte "town on fire,\"                                          ; DF02
    .byte "Sephiroth made his way to the reactor to get to "        ; DF10
    .byte "Jenova__ Zack and I\"                                    ; DF40
    .byte "followed__.",$0A                                         ; DF54
Msg_D_6F:
    .byte "@1Zack made his way\"                                    ; DF60
    .byte "to fight Sephiroth while I helped you in the rea"        ; DF74
    .byte "ctor__ButZack was wounded bySephiroth__ Zack\"           ; DFA4
    .byte "gave me his sword\"                                      ; DFD1
    .byte "and told me to killSephiroth__ I ran\"                   ; DFE3
    .byte "into Jenova's room and stabbed\"                         ; E008
    .byte "Sephiroth__I then\"                                      ; E027
    .byte "returned to you andZack.",$0A                            ; E039
Msg_D_70:
    .byte "@1Then I saw him,\"                                      ; E052
    .byte "Sephiroth, limping away carrying the\"                   ; E064
    .byte "head of Jenova__I\"                                      ; E089
    .byte "ran after him__He\"                                      ; E09B
    .byte "stabbed me with hissword, but somehow I was able"        ; E0AD
    .byte " to knockSephiroth off of\"                              ; E0DD
    .byte "the reactor bridge,where he plunged tohis death.",$0A    ; E0F7
Msg_D_71:
    .byte "@1__I never was in\"                                     ; E128
    .byte "SOLDIER.I created\"                                      ; E13B
    .byte "an illusion of\"                                         ; E14D
    .byte "myself made up of\"                                      ; E15C
    .byte "what I had seen in\"                                     ; E16E
    .byte "my life__and the\"                                       ; E181
    .byte "stories Zack told\"                                      ; E192
    .byte "me about his\"                                           ; E1A4
    .byte "experiences in\"                                         ; E1B1
    .byte "SOLDIER.And I\"                                          ; E1C0
    .byte "continued to play\"                                      ; E1CE
    .byte "the charade as if\"                                      ; E1E0
    .byte "it were true.",$0A                                       ; E1F2
Msg_D_72:
    .byte "@2Illusion,huh_?\"                                       ; E200
    .byte "Pretty damn strong\"                                     ; E211
    .byte "for a 'lusion,I'd\"                                      ; E224
    .byte "say.",$0A                                                ; E236
Msg_D_73:
    .byte "@1Zack and I were\"                                      ; E23B
    .byte "captured by Hojo inthe reactor, Zack\"                   ; E24D
    .byte "and I were\"                                             ; E272
    .byte "experimented on forseveral years__Zackbroke out "        ; E27D
    .byte "of the\"                                                 ; E2AD
    .byte "capsule prison we\"                                      ; E2B4
    .byte "were in and helped me escape with\"                      ; E2C6
    .byte "him__ We were\"                                          ; E2E8
    .byte "hunted by Shinra\"                                       ; E2F6
    .byte "troops, Zack was\"                                       ; E307
    .byte "cornered and\"                                           ; E318
    .byte "attacked by Shinra guards__I was in a haze and c"        ; E325
    .byte "ould not move or respond,\"                              ; E355
    .byte "so the guards let\"                                      ; E36F
    .byte "me be. When I was\"                                      ; E381
    .byte "able to move again,I made my way to\"                    ; E393
    .byte "Zack, before he\"                                        ; E3B7
    .byte "died, he gave me\"                                       ; E3C7
    .byte "his sword. I was \"                                      ; E3D8
    .byte "still in a daze\"                                        ; E3EA
    .byte "from all of the\"                                        ; E3FA
    .byte "experimentations,\"                                      ; E40A
    .byte "but I managed to \"                                      ; E41C
    .byte "make my way to\"                                         ; E42E
    .byte "Midgar where you\"                                       ; E43D
    .byte "found me, Tifa.",$0A                                     ; E44E
Msg_D_74:
    .byte "@3So that was it__\"                                     ; E45E
    .byte "Sorry,Cloud.If I\"                                       ; E471
    .byte "had only rememberedmore clearly what\"                   ; E482
    .byte "had happened,I\"                                         ; E4A7
    .byte "could have done\"                                        ; E4B6
    .byte "something sooner__",$0A                                  ; E4C6
Msg_D_75:
    .byte "@1It's not your\"                                        ; E4D9
    .byte "fault,Tifa.",$0A                                         ; E4E9
Msg_D_76:
    .byte "@1I'm physically\"                                       ; E4F5
    .byte "built like someone\"                                     ; E506
    .byte "on SOLDIER.Hojo's\"                                      ; E519
    .byte "plan to clone\"                                          ; E52B
    .byte "Sephiroth wasn't\"                                       ; E539
    .byte "that difficult.It\"                                      ; E54A
    .byte "was just the same\"                                      ; E55C
    .byte "procedure they use\"                                     ; E56E
    .byte "when creating\"                                          ; E581
    .byte "members of SOLDIER.",$0A                                 ; E58F
Msg_D_77:
    .byte "@1You see,Someone in\"                                   ; E5A3
    .byte "SOLDIER isn't\"                                          ; E5B8
    .byte "simply exposed to\"                                      ; E5C6
    .byte "Mako energy.Their\"                                      ; E5D8
    .byte "bodies are actuallyinjected with\"                       ; E5EA
    .byte "Jenova cells__For\"                                      ; E60B
    .byte "better or for\"                                          ; E61D
    .byte "worse,only the\"                                         ; E62B
    .byte "strong can enter\"                                       ; E63A
    .byte "SOLDIER.It has\"                                         ; E64B
    .byte "nothing to do with\"                                     ; E65A
    .byte "the Jenova Reunion.But weak people__\"                   ; E66D
    .byte "like me,get lost inthe whole thing.",$0A                 ; E692
Msg_D_79:
    .byte "@2That means there\"                                     ; E6B6
    .byte "ain't no differencefrom before!?",$0A                    ; E6C9
Msg_D_7C:
    .byte "@5Oh,uh,you mean\"                                       ; E6EA
    .byte "that!",$0A                                               ; E6FB
Msg_D_80:
    .byte "@1Uuuugh__!!\"                                           ; E701
    .byte "__Sephiroth!!",$0A                                       ; E70E
Msg_D_81:
    .byte "@2Ugh_!Is this__the\"                                    ; E71C
    .byte "true power of\"                                          ; E730
    .byte "Sephiroth?",$0A                                          ; E73E
Msg_D_82:
    .byte "@7My__my body__I\"                                       ; E749
    .byte "can't control my\"                                       ; E75A
    .byte "body__Uugh!?",$0A                                        ; E76B
Msg_D_83:
    .byte "@5My front legs__my\"                                    ; E778
    .byte "hind legs__my\"                                          ; E78C
    .byte "tail's about to\"                                        ; E79A
    .byte "tear off!",$0A                                           ; E7AA
Msg_D_84:
    .byte "@6This is definitely not good__He's way outta ou"        ; E7B4
    .byte "r league__",$0A                                          ; E7E4
Msg_D_85:
    .byte "@3Cloud__Cloud__",$0A                                    ; E7EF
Msg_D_86:
    .byte "@1Ugh__Ugh__there\"                                      ; E800
    .byte "__It's__there__",$0A                                     ; E812
Msg_D_87:
    .byte "@3Cloud__?",$0A                                          ; E822
Msg_D_88:
    .byte "@1__Holy__Holy is\"                                      ; E82D
    .byte "there__The Holy is\"                                     ; E83F
    .byte "shining__Aerith's\"                                      ; E852
    .byte "prayer is shining__",$0A                                 ; E864
Msg_D_89:
    .byte "@3Holy__Aerith__",$0A                                    ; E878
Msg_D_8A:
    .byte "@1It's not over yet__This isn't the end yet!!",$0A       ; E889
Msg_D_8B:
    .byte "Eyaaaahhhhhh!!",$0A                                      ; E8B7
Msg_D_8C:
    .byte "@6I'm so happy to\"                                      ; E8C6
    .byte "have met you all,\"                                      ; E8D8
    .byte "really! Everyone's\"                                     ; E8EA
    .byte "clounting on us!\"                                       ; E8FD
    .byte "This is it!",$0A                                         ; E90E
Msg_D_8D:
    .byte "@7I can't be foolin'\"                                   ; E91A
    .byte "around in the\"                                          ; E92F
    .byte "bottom of this hellhole__I still have\"                  ; E93D
    .byte "lots of stuff to dowith my life!__\"                     ; E963
    .byte "Shera__Don't worry Shera! I'm coming\"                   ; E986
    .byte "back in one piece!\"                                     ; E9AB
    .byte "It'll take more\"                                        ; E9BE
    .byte "than this to kill\"                                      ; E9CE
    .byte "me!",$0A                                                 ; E9E0
Msg_D_8E:
    .byte "@5All life on this\"                                     ; E9E4
    .byte "planet,indeed the\"                                      ; E9F7
    .byte "very life of this\"                                      ; EA09
    .byte "planet is in our\"                                       ; EA1B
    .byte "hands__Father!\"                                         ; EA2C
    .byte "Mother! Grandpa!\"                                       ; EA3B
    .byte "I'll see to the\"                                        ; EA4C
    .byte "safety of this\"                                         ; EA5C
    .byte "planet! I won't\"                                        ; EA6B
    .byte "lose!!",$0A                                              ; EA7B
Msg_D_8F:
    .byte "@2Don't worry\"                                          ; EA82
    .byte "Marlene! Daddy's\"                                       ; EA90
    .byte "comin'back home!\"                                       ; EAA1
    .byte "This is our last\"                                       ; EAB2
    .byte "big job! Biggs!\"                                        ; EAC3
    .byte "Wedge! Jesie!\"                                          ; EAD3
    .byte "Avalanche's\"                                            ; EAE1
    .byte "dream'll be\"                                            ; EAED
    .byte "realized here!",$0A                                      ; EAF9
Msg_D_90:
    .byte "@3__We're not gonna\"                                    ; EB08
    .byte "lose!!",$0A                                              ; EB1C
Msg_D_91:
    .byte "@3Aerith is here__\"                                     ; EB23
    .byte "everyone is here__\"                                     ; EB36
    .byte "Cloud is here with\"                                     ; EB49
    .byte "us! There's still\"                                      ; EB5C
    .byte "many things for us\"                                     ; EB6E
    .byte "to do__I'm not\"                                         ; EB81
    .byte "giving up!!",$0A                                         ; EB90
Msg_D_92:
    .byte "@1__Sephiroth!Aeris'smemories__Our\"                     ; EB9C
    .byte "memories__We came__to tell you__our\"                    ; EBBF
    .byte "memories__Come\"                                         ; EBE3
    .byte "Planet!Show us youranswer!And\"                          ; EBF2
    .byte "Sephiroth!To the\"                                       ; EC10
    .byte "settling of\"                                            ; EC21
    .byte "everything!",$0A                                         ; EC2D
Msg_D_93:
    .byte "@1This was all we\"                                      ; EC39
    .byte "could do.",$0A                                           ; EC4B
Msg_D_94:
    .byte "@2Wait!What about\"                                      ; EC55
    .byte "Holy?What's gonna\"                                      ; EC67
    .byte "happen to the\"                                          ; EC79
    .byte "Planet?",$0A                                             ; EC87
Msg_D_95:
    .byte "@1That__I don't know.Isn't the rest up\"                 ; EC8F
    .byte "to the Planet?",$0A                                      ; ECB6
Msg_D_96:
    .byte "@3__You're right.\"                                      ; ECC5
    .byte "We've done all thatwe could do.",$0A                     ; ECD7
Msg_D_97:
    .byte "@1All right,everyone.It's no use\"                       ; ECF7
    .byte "thinking about it.\"                                     ; ED18
    .byte "We'll leave all ourworries here.",$0A                    ; ED2B
Msg_D_98:
    .byte "@1Let's go home\"                                        ; ED4C
    .byte "proud.",$0A                                              ; ED5C
Msg_D_99:
    .byte "@3What happened?",$0A                                    ; ED63
Msg_D_9A:
    .byte "@1__I feel it__",$0A                                     ; ED74
Msg_D_9B:
    .byte "@3What__",$0A                                            ; ED84
Msg_D_9C:
    .byte "@1He is still__here.",$0A                                ; ED8D
Msg_D_9D:
    .byte "@2Yo Cloud!",$0A                                         ; EDA2
Msg_D_9E:
    .byte "@1Still__",$0A                                           ; EDAE
Msg_D_9F:
    .byte "@5Cloud__?",$0A                                          ; EDB8
Msg_D_A0:
    .byte "@1He's__laughing__",$0A                                  ; EDC3
Msg_D_A1:
    .byte "@3Cloud!!",$0A                                           ; EDD6
Msg_D_A2:
    .byte "@1__Lifestream?",$0A                                     ; EDE0
Msg_D_A3:
    .byte "@1__I think I'm\"                                        ; EDF0
    .byte "beginning to\"                                           ; EE00
    .byte "understand.",$0A                                         ; EE0D
Msg_D_A4:
    .byte "@3What?",$0A                                             ; EE19
Msg_D_A5:
    .byte "@1An answer from the\"                                   ; EE21
    .byte "Planet__",$0A                                            ; EE36
Msg_D_A6:
    .byte "@1The Promised Land__I think I can meet\"                ; EE3F
    .byte "her__there.",$0A                                         ; EE67
Msg_D_A7:
    .byte "@3Yeah,let's go meet\"                                   ; EE73
    .byte "her.",$0A                                                ; EE88
Msg_D_A8:
    .byte "@2Now what're we\"                                       ; EE8D
    .byte "going to do?",$0A                                        ; EE9E
Msg_D_A9:
    .byte "@5Holy should be\"                                       ; EEAB
    .byte "moving soon, and\"                                       ; EEBC
    .byte "that means this\"                                        ; EECD
    .byte "place will__",$0A                                        ; EEDD
Msg_D_AA:
    .byte "@6We should get\"                                        ; EEEA
    .byte "going.",$0A                                              ; EEFA
Msg_D_AB:
    .byte "@1Come on everyone,\"                                    ; EF01
    .byte "let's head home.",$0A                                    ; EF15
Msg_D_AC:
    .byte "The Cetra feared\"                                       ; EF26
    .byte "total destruction\"                                      ; EF37
    .byte "should Meteor ever be unsealed. Now\"                    ; EF49
    .byte "death plummets\"                                         ; EF6D
    .byte "toward Midgar,\"                                         ; EF7C
    .byte "glowing red on a\"                                       ; EF8B
    .byte "million innocent\"                                       ; EF9C
    .byte "faces. Shinra HQ \"                                      ; EFAD
    .byte "is first to fall.\"                                      ; EFBF
    .byte "With the monument\"                                      ; EFD1
    .byte "to greed crushed topowder and raining destructio"        ; EFE3
    .byte "n over\"                                                 ; F013
    .byte "the city, a faint\"                                      ; F01A
    .byte "light sparks hope\"                                      ; F02C
    .byte "in the distance.",$0A                                    ; F03E
Msg_D_AD:
    .byte "Century after\"                                          ; F04F
    .byte "century,the world\"                                      ; F05D
    .byte "heals_",$0A                                              ; F06F
    .byte $FF,$FF                                                   ; F076
MsgTable_E:
    .word Msg_E_00, Msg_E_01, Msg_E_02, Msg_E_03                    ; F078
    .word Msg_E_04, Msg_E_05, Msg_E_06, Msg_E_07                    ; F080
    .word Msg_E_08, Msg_E_09, Msg_E_0A, Msg_E_0B                    ; F088
    .word Msg_E_0C, Msg_E_0D, Msg_E_0E, Msg_E_0F                    ; F090
    .word Msg_E_10, Msg_E_11, Msg_E_11+23, Msg_E_13                 ; F098
    .word Msg_E_14, Msg_E_15, Msg_E_16, Msg_E_17                    ; F0A0
    .word Msg_E_18, Msg_E_19, Msg_E_1A, Msg_E_1B                    ; F0A8
    .word Msg_E_1C, Msg_E_1D, Msg_E_1E, Msg_E_1F                    ; F0B0
    .word Msg_E_20, Msg_E_21, Msg_E_22, Msg_E_23                    ; F0B8
    .word Msg_E_24, Msg_E_25, Msg_E_26, Msg_E_27                    ; F0C0
    .word Msg_E_28, Msg_E_29, Msg_E_2A, Msg_E_2B                    ; F0C8
    .word Msg_E_2C, Msg_E_2D, Msg_E_2E, Msg_E_2F                    ; F0D0
    .word Msg_E_30, Msg_E_31, Msg_E_32, Msg_E_33                    ; F0D8
    .word Msg_E_34, Msg_E_35, Msg_E_36, Msg_E_37                    ; F0E0
    .word Msg_E_38, Msg_E_39, $0000, Msg_E_3B                       ; F0E8
    .word Msg_E_3C, Msg_E_3D, Msg_E_3E, Msg_E_3F                    ; F0F0
    .word Msg_E_40, Msg_E_41, Msg_E_42, Msg_E_43                    ; F0F8
    .word Msg_E_44, Msg_E_45, Msg_E_46, Msg_E_47                    ; F100
    .word Msg_E_46, Msg_E_49, Msg_E_4A, Msg_E_4B                    ; F108
    .word Msg_E_4C, Msg_E_4D, Msg_E_4E, Msg_E_4F                    ; F110
    .word Msg_E_50, Msg_E_51, Msg_E_52, Msg_E_53                    ; F118
    .word Msg_E_54, Msg_E_55, Msg_E_56, Msg_E_57                    ; F120
    .word Msg_E_54, Msg_E_56, Msg_E_5A, Msg_E_5B                    ; F128
    .word Msg_E_54, Msg_E_5D, Msg_E_53, Msg_E_5F                    ; F130
    .word Msg_E_5F, Msg_E_5F, Msg_E_62, Msg_E_63                    ; F138
    .word Msg_E_64, Msg_E_65, Msg_E_66, Msg_E_67                    ; F140
    .word Msg_E_68, Msg_E_69, Msg_E_6A, Msg_E_6B                    ; F148
    .word Msg_E_6C, Msg_E_6D, Msg_E_6E, Msg_E_6F                    ; F150
    .word Msg_E_70, Msg_E_71, Msg_E_72, Msg_E_72+31                 ; F158
    .word Msg_E_74                                                  ; F160
Msg_E_00:
    .byte "@:Concentrate on the\"                                   ; F162
    .byte "mission,Cloud.Geez,we're really gonna\"                  ; F177
    .byte "blow this huge\"                                         ; F19D
    .byte "furnace up?This'll\"                                     ; F1AC
    .byte "be somethin' to\"                                        ; F1BF
    .byte "see!",$0A                                                ; F1CF
Msg_E_01:
    .byte "@1The gate is locked!",$0A                               ; F1D4
Msg_E_02:
    .byte "@8Cloud,be careful!",$0A                                 ; F1EA
Msg_E_03:
    .byte "@9Take care!",$0A                                        ; F1FE
Msg_E_04:
    .byte "@4Thank you!",$0A                                        ; F20B
Msg_E_05:
    .byte "It's over!",$0A                                          ; F218
Msg_E_06:
    .byte "@;__",$0A                                                ; F223
Msg_E_07:
    .byte "@2Didn't I tell you\"                                    ; F228
    .byte "to go?Why are you\"                                      ; F23C
    .byte "still here!",$0A                                         ; F24E
Msg_E_08:
    .byte "Entered the code.",$0A                                   ; F25A
Msg_E_09:
    .byte "Damn,it's locked!",$0A                                   ; F26C
Msg_E_0A:
    .byte "@4My house is nearby!",$0A                               ; F27E
Msg_E_0B:
    .byte "@1Okay!",$0A                                             ; F294
Msg_E_0C:
    .byte "@1Are you just\"                                         ; F29C
    .byte "leaving like this!?__",$0A                               ; F2AB
Msg_E_0D:
    .byte "@1How did the wire\"                                     ; F2C1
    .byte "break!?",$0A                                             ; F2D4
Msg_E_0E:
    .byte "The next time you\"                                      ; F2DC
    .byte "want new clothes,\"                                      ; F2EE
    .byte "look for me!",$0A                                        ; F300
Msg_E_0F:
    .byte "@4Now's our chance tosave Tifa,where areyou goin"        ; F30D
    .byte "g?",$0A                                                  ; F33D
Msg_E_10:
    .byte "@1These clothes are\"                                    ; F340
    .byte "too tight,it's\"                                         ; F354
    .byte "making my head\"                                         ; F363
    .byte "dizzy!",$0A                                              ; F372
Msg_E_11:
    .byte "@1I can't leave just\"                                   ; F379
    .byte "yet.",$0A                                                ; F38E
    .res 30, $30                                                    ; F393
Msg_E_14:
    .byte "@1Let's help Tifa\"                                      ; F3B1
    .byte "first!",$0A                                              ; F3C3
Msg_E_15:
    .byte "@1I shouldn't disturbthem__",$0A                         ; F3CA
Msg_E_16:
    .byte "@NAeris is an ill\"                                      ; F3E6
    .byte "fated child__",$0A                                       ; F3F8
Msg_E_17:
    .byte "@;Cloud,do you need\"                                    ; F406
    .byte "anything?",$0A                                           ; F41A
Msg_E_18:
    .byte "@1__No,I just wanted\"                                   ; F424
    .byte "to see you!",$0A                                         ; F439
Msg_E_19:
    .byte "With this little\"                                       ; F445
    .byte "money,you still\"                                        ; F456
    .byte "have the guts to\"                                       ; F466
    .byte "come here!Ha ha\"                                        ; F477
    .byte "ha__",$0A                                                ; F487
Msg_E_1A:
    .byte "What'll it be,do\"                                       ; F48C
    .byte "you want or not?",$0A                                    ; F49D
Msg_E_1B:
    .byte "@1The Shinra\"                                           ; F4AE
    .byte "Building's not far,we still have time!",$0A              ; F4BB
Msg_E_1C:
    .byte "@2Cloud,who's coming\"                                   ; F4E2
    .byte "with you?",$0A                                           ; F4F7
Msg_E_1D:
    .byte "Take            Leave           ",$0A                    ; F501
Msg_E_1E:
    .byte "@2Cloud!Shall we\"                                       ; F522
    .byte "leave?",$0A                                              ; F533
Msg_E_1F:
    .byte "@1Where to__I'll go\"                                    ; F53A
    .byte "this way!",$0A                                           ; F54E
Msg_E_20:
    .byte "@2Cloud!We go\"                                          ; F558
    .byte "together,so you\"                                        ; F566
    .byte "don't get your selfkilled!",$0A                          ; F576
Msg_E_21:
    .byte "@1I see your point!\"                                    ; F591
    .byte "Pick another!",$0A                                       ; F5A5
Msg_E_22:
    .byte "@1Cloud!What do you\"                                    ; F5B3
    .byte "mean!?",$0A                                              ; F5C7
Msg_E_23:
    .byte "@1__A simple matter!",$0A                                ; F5CE
Msg_E_24:
    .byte "@1No going back,\"                                       ; F5E3
    .byte "Midgar sure gave ussome memories!",$0A                   ; F5F4
Msg_E_25:
    .byte "Not enough Gil!",$0A                                     ; F616
Msg_E_26:
    .byte "@1I really want to\"                                     ; F626
    .byte "buy,but money's\"                                        ; F639
    .byte "been short__You\"                                        ; F649
    .byte "could give us a\"                                        ; F659
    .byte "discount__",$0A                                          ; F669
Msg_E_27:
    .byte "Hmph!Who do you\"                                        ; F674
    .byte "think you are!No\"                                       ; F684
    .byte "exceptions!",$0A                                         ; F695
Msg_E_28:
    .byte "Chocobo Lure,buy itnow!",$0A                             ; F6A1
Msg_E_29:
    .byte "You're strange\"                                         ; F6B9
    .byte "folk.You bought thelast Chocobo Lure,\"                  ; F6C8
    .byte "yet you keep\"                                           ; F6EE
    .byte "nagging!",$0A                                            ; F6FB
Msg_E_2A:
    .byte "Here you go!__\"                                         ; F704
    .byte "Chole!See our guestout!",$0A                             ; F713
Msg_E_2B:
    .byte "@1I heard you can\"                                      ; F72B
    .byte "catch a Chocobo\"                                        ; F73D
    .byte "here,but how!?",$0A                                      ; F74D
Msg_E_2C:
    .byte "Chocobo escaped!",$0A                                    ; F75C
Msg_E_2D:
    .byte "A Chocobo came!  ",$0A                                   ; F76D
Msg_E_2E:
    .byte "All aboard!",$0A                                         ; F77F
Msg_E_2F:
    .byte "I'm sorry.The Tram\"                                     ; F78B
    .byte "is out of order\"                                        ; F79E
    .byte "right now.",$0A                                          ; F7AE
Msg_E_30:
    .byte "I'm afraid you\"                                         ; F7B9
    .byte "won't be able to\"                                       ; F7C8
    .byte "leave.",$0A                                              ; F7D9
Msg_E_31:
    .byte "@1I guess we're stuckhere!",$0A                          ; F7E0
Msg_E_32:
    .byte "Select the dig\"                                         ; F7FB
    .byte "point!",$0A                                              ; F80A
Msg_E_33:
    .byte "We found nothing__",$0A                                  ; F811
Msg_E_34:
    .byte "We found the Lunar\"                                     ; F824
    .byte "Harp!",$0A                                               ; F837
Msg_E_35:
    .byte "You can't hire any\"                                     ; F83D
    .byte "more!",$0A                                               ; F850
Msg_E_36:
    .byte "Not enough Gil!",$0A                                     ; F856
Msg_E_37:
    .byte "I can't wait for myson to recover__",$0A                 ; F866
Msg_E_38:
    .byte "Got Map.",$0A                                            ; F88A
Msg_E_13:
    .byte "@4Aerith's Voice:No! Help!",$0A                          ; F893
Msg_E_40:
    .byte "@5Don't worry,Cloud.\"                                   ; F8AE
    .byte "I'll keep it safe.",$0A                                  ; F8C3
    .byte $30,$30                                                   ; F8D6
Msg_E_3B:
    .byte "Andy:Be careful\"                                        ; F8D8
    .byte "not to slip!",$0A                                        ; F8E8
Msg_E_3C:
    .byte "I'm just an old\"                                        ; F8F5
    .byte "man,I don't need tobe friendly!",$0A                     ; F905
Msg_E_3D:
    .byte "You wanna thank me?",$0A                                 ; F925
Msg_E_3E:
    .byte "@1__",$0A                                                ; F939
Msg_E_3F:
    .byte "I think we're\"                                          ; F93E
    .byte "finished!",$0A                                           ; F94C
    .byte $30,$30,$30,$30,$0A                                       ; F956
Msg_E_41:
    .byte "@7Hey,we got it\"                                        ; F95B
    .byte "handled,so no\"                                          ; F96B
    .byte "worries!",$0A                                            ; F979
Msg_E_42:
    .byte "Congratulations!Youwon!",$0A                             ; F982
Msg_E_43:
    .byte "@2Sephiroth won't\"                                      ; F99A
    .byte "play nice,you\"                                          ; F9AC
    .byte "really ready?",$0A                                       ; F9BA
Msg_E_44:
    .byte "Just a minute.  I'm ready!      ",$0A                    ; F9C8
    .byte $30,$30,$30,$30,$30,$30,$30,$30,$30,$30,$30,$30,$30,$30,$30; F9E9
Msg_E_46:
    .byte "Welcome!What would\"                                     ; F9F8
    .byte "you like?",$0A                                           ; FA0B
Msg_E_47:
    .byte "Goodbye!",$0A                                            ; FA15
Msg_E_49:
    .byte "Welcome!Need a\"                                         ; FA1E
    .byte "weapon enhancement?",$0A                                 ; FA2D
Msg_E_4A:
    .byte "Welcome!Need a\"                                         ; FA41
    .byte "magic enhancement?",$0A                                  ; FA50
Msg_E_4B:
    .byte "Welcome!Need a\"                                         ; FA63
    .byte "rest?",$0A                                               ; FA72
Msg_E_4C:
    .byte "Rest (100 Gil)  Don't rest      ",$0A                    ; FA78
Msg_E_4D:
    .byte "Not enough Gil!",$0A                                     ; FA99
Msg_E_4E:
    .byte "Have a nice day!",$0A                                    ; FAA9
Msg_E_4F:
    .byte "The Mako reactor\"                                       ; FABA
    .byte "was bombed,get awayfrom here!",$0A                       ; FACB
Msg_E_50:
    .byte "Waiter:The boss is\"                                     ; FAE9
    .byte "out,please come\"                                        ; FAFC
    .byte "back in a few days!",$0A                                 ; FB0C
Msg_E_51:
    .byte "Got Potion.",$0A                                         ; FB20
Msg_E_52:
    .byte "Got Ether.",$0A                                          ; FB2C
Msg_E_53:
    .byte "Got Int+.",$0A                                           ; FB37
Msg_E_54:
    .byte "Got MdPotion.",$0A                                       ; FB41
Msg_E_55:
    .byte "Got Str+.",$0A                                           ; FB4F
Msg_E_56:
    .byte "Got Phoenix.",$0A                                        ; FB59
Msg_E_57:
    .byte "Got HiPotion.",$0A                                       ; FB66
Msg_E_5A:
    .byte "Got Spr+.",$0A                                           ; FB74
Msg_E_5B:
    .byte "Got Agl+.",$0A                                           ; FB7E
Msg_E_5D:
    .byte "Got Smoke.",$0A                                          ; FB88
Msg_E_5F:
    .byte "Got HP+.",$0A                                            ; FB93
Msg_E_62:
    .byte "Father is much\"                                         ; FB9C
    .byte "better now!",$0A                                         ; FBAB
Msg_E_63:
    .byte "Father is not here.I can't help you\"                    ; FBB7
    .byte "until he comes\"                                         ; FBDB
    .byte "back.",$0A                                               ; FBEA
Msg_E_64:
    .byte "Please help my\"                                         ; FBF0
    .byte "crazy old dad.I\"                                        ; FBFF
    .byte "just don't know\"                                        ; FC0F
    .byte "what to do\"                                             ; FC1F
    .byte "anymore__",$0A                                           ; FC2A
Msg_E_65:
    .byte "Waiter:The boss is\"                                     ; FC34
    .byte "out.I can't cover\"                                      ; FC47
    .byte "for him much\"                                           ; FC59
    .byte "longer.",$0A                                             ; FC66
Msg_E_66:
    .byte "@GGood looking girl!\"                                   ; FC6E
    .byte "Shame I have no\"                                        ; FC83
    .byte "money!Otherwise__\"                                      ; FC93
    .byte "Heh heh!",$0A                                            ; FCA5
Msg_E_67:
    .byte "How much for the\"                                       ; FCAE
    .byte "night,sir!",$0A                                          ; FCBF
Msg_E_68:
    .byte "@1_!",$0A                                                ; FCCA
Msg_E_69:
    .byte "@;Can Aeris stay\"                                       ; FCCF
    .byte "longer?",$0A                                             ; FCE0
Msg_E_6A:
    .byte "The hotel is free,\"                                     ; FCE8
    .byte "Please feel free to rest",$0A                            ; FCFB
Msg_E_6B:
    .byte "Recovered all!",$0A                                      ; FD14
Msg_E_6C:
    .byte "@8Cloud,our train's\"                                    ; FD23
    .byte "here,take care!",$0A                                     ; FD37
Msg_E_6D:
    .byte "@:I'll wait for you\"                                    ; FD47
    .byte "at the train!",$0A                                       ; FD5B
Msg_E_6E:
    .byte "@:Our train's here,\"                                    ; FD69
    .byte "let's go!",$0A                                           ; FD7D
Msg_E_6F:
    .byte "@1I'm coming.",$0A                                       ; FD87
    .res 16, $30                                                    ; FD95
Msg_E_70:
    .byte "Young man,you want\"                                     ; FDA5
    .byte "to rest,right!",$0A                                      ; FDB8
Msg_E_39:
    .byte "Andy:My cowboy and astronaut dolls areso lifelik"        ; FDC7
    .byte "e!",$0A                                                  ; FDF7
    .byte $00,$00,$00,$00,$00,$00,$10,$0C,$04,$FF,$04,$04,$3F,$24,$08,$FC; FDFA
    .byte $0B,$48,$48,$49,$4F,$48,$10,$30,$44,$FE,$40,$48,$FC,$48,$40,$48; FE0A
    .byte $FC,$40,$B0,$14,$FE,$08,$24,$38,$20,$2F,$20,$20,$3F,$20,$7D,$05; FE1A
    .byte $05,$1D,$E5,$45,$14,$08,$48,$38,$08,$E8,$08,$08,$F8,$08,$E8,$28; FE2A
    .byte $28,$28,$E8,$08,$28,$10,$00,$00,$00,$00                   ; FE3A
Msg_E_71:
    .byte "The map is\"                                             ; FE44
    .byte "important,don't\"                                        ; FE4F
    .byte "lose it!",$0A                                            ; FE5F
Msg_E_72:
    .byte "@NAeris is an\"                                          ; FE68
    .byte "unfortunate child.",$0A                                  ; FE76
    .byte $40,$37,$49,$20,$68,$61,$76,$65,$6E,$27,$74,$20,$73,$6C,$65,$70; FE89
    .byte $74,$5C,$74,$68,$61,$74,$20,$77,$65,$6C,$6C,$20,$69,$6E,$20,$61; FE99
    .byte $67,$65,$73                                               ; FEA9
Msg_E_74:
    .byte "!",$0A                                                   ; FEAC
    .byte $40,$33,$4C,$65,$74,$27,$73,$20,$67,$65,$74,$20,$67,$6F,$69,$6E; FEAE
    .byte $67,$21,$54,$68,$65,$20,$74,$72,$75,$74,$68,$20,$69,$73,$20,$69; FEBE
    .byte $6E,$5C,$6D,$79,$20,$6D,$65,$6D,$6F,$72,$79,$2E,$0A       ; FECE
Msg_E_45:
    .byte "@2Let's settle this!",$0A                                ; FEDB
Msg_D_78:
    .byte "@1The combination of\"                                   ; FEF0
    .byte "Jenova cells,\"                                          ; FF05
    .byte "Sephiroth's strong\"                                     ; FF13
    .byte "will,and my own\"                                        ; FF26
    .byte "weaknesses are whatcreated me.Everyoneknew that."        ; FF36
    .byte "I'm__\"                                                  ; FF66
    .byte "Cloud.",$0A                                              ; FF6C
Msg_D_7A:
    .byte "@7Sephiroth went intothe Lifestream!",$0A                ; FF73

; ---- fixed from $FF98 on (segment BANK0D_FIXED, placed by src/ff7.cfg): reset code, boot stub, vectors
.segment "BANK0D_FIXED"

Msg_D_7B:
    .byte "@1It's like you\"                                        ; FF98
    .byte "always told me,\"                                        ; FFA8
    .byte "Barret.",$0A                                             ; FFB8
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
    .word Vectors_00, BootStub, Vectors_00                                    ; FFFA
