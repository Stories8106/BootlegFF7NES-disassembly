; Bank 07  (file offset $038010)
; first written by tools/make_src.py (code/data split by tools/trace_code.py, data layouts by tools/src_data.py);
; edited by hand since. Address comments are where a line was in the original ROM
.include "ram.inc"
.segment "BANK07"

MsgSet_0:
    .word MsgTable_0                                                ; 8000
MsgSet_1:
    .word MsgTable_1                                                ; 8002
MsgSet_2:
    .word MsgTable_2                                                ; 8004
    .byte $FF,$FF,$40                                               ; 8006
MsgTable_0:
    .word Msg_0_00, Msg_0_01, Msg_0_01, Msg_0_03                    ; 8009
    .word Msg_0_04, Msg_0_05, Msg_0_06, Msg_0_07                    ; 8011
    .word Msg_0_08, Msg_0_09, Msg_0_0A, Msg_0_0B                    ; 8019
    .word Msg_0_0C, Msg_0_0D, Msg_0_0E, Msg_0_0F                    ; 8021
    .word Msg_0_10, Msg_0_11, Msg_0_12, Msg_0_13                    ; 8029
    .word Msg_0_14, Msg_0_15, Msg_0_16, Msg_0_17                    ; 8031
    .word Msg_0_18, Msg_0_19, Msg_0_1A, Msg_0_1B                    ; 8039
    .word Msg_0_1C, Msg_0_1D, Msg_0_1E, Msg_0_1F                    ; 8041
    .word Msg_0_20, Msg_0_21, Msg_0_22, Msg_0_23                    ; 8049
    .word Msg_0_24, Msg_0_25, Msg_0_26, Msg_0_27                    ; 8051
    .word Msg_0_28, Msg_0_29, Msg_0_2A, Msg_0_2B                    ; 8059
    .word Msg_0_2C, Msg_0_2D, Msg_0_2E, Msg_0_2F                    ; 8061
    .word Msg_0_30, Msg_0_31, Msg_0_32, Msg_0_33                    ; 8069
    .word Msg_0_34, Msg_0_35, Msg_0_36, Msg_0_37                    ; 8071
    .word Msg_0_38, Msg_0_39, Msg_0_3A, Msg_0_3B                    ; 8079
    .word Msg_0_3C, Msg_0_3D, Msg_0_3E, Msg_0_3F                    ; 8081
    .word Msg_0_40, Msg_0_41, Msg_0_42, Msg_0_43                    ; 8089
    .word Msg_0_44, Msg_0_45, Msg_0_46, Msg_0_40                    ; 8091
    .word Msg_0_48, Msg_0_49, Msg_0_4A, Msg_0_4B                    ; 8099
    .word Msg_0_4C, Msg_0_4D, Msg_0_4E, Msg_0_4F                    ; 80A1
    .word Msg_0_50, Msg_0_51, Msg_0_52, Msg_0_53                    ; 80A9
    .word Msg_0_54, Msg_0_55, Msg_0_56, Msg_0_57                    ; 80B1
    .word Msg_0_58, Msg_0_59, Msg_0_5A, Msg_0_5B                    ; 80B9
    .word Msg_0_5C, Msg_0_5D, Msg_0_5E, Msg_0_5F                    ; 80C1
    .word Msg_0_60, Msg_0_61, Msg_0_62, Msg_0_63                    ; 80C9
    .word Msg_0_64, Msg_0_65, Msg_0_66, Msg_0_67                    ; 80D1
    .word Msg_0_68, Msg_0_69, Msg_0_6A, Msg_0_6B                    ; 80D9
    .word Msg_0_6C, Msg_0_6D, Msg_0_6E, Msg_0_6F                    ; 80E1
    .word Msg_0_70, Msg_0_71, Msg_0_72, Msg_0_73                    ; 80E9
    .word Msg_0_74, Msg_0_75, Msg_0_76, Msg_0_77                    ; 80F1
    .word Msg_0_78, Msg_0_79, Msg_0_7A, Msg_0_7B                    ; 80F9
    .word Msg_0_7C, Msg_0_7D, Msg_0_7E, Msg_0_7F                    ; 8101
    .word Msg_0_80, Msg_0_81, Msg_0_82, Msg_0_83                    ; 8109
    .word Msg_0_84, Msg_0_85, Msg_0_86, Msg_0_87                    ; 8111
    .word Msg_0_88, Msg_0_89, Msg_0_8A, Msg_0_8B                    ; 8119
    .word Msg_0_8C, Msg_0_8D, Msg_0_8E, Msg_0_8F                    ; 8121
    .word Msg_0_90, Msg_0_91, Msg_0_92, Msg_0_93                    ; 8129
    .word Msg_0_94, Msg_0_95, Msg_0_96, Msg_0_97                    ; 8131
    .word Msg_0_98, Msg_0_99, Msg_0_9A, Msg_0_9B                    ; 8139
    .word Msg_0_9C, Msg_0_9C+19, Msg_0_9C+43, Msg_0_9F              ; 8141
    .word Msg_0_A0, Msg_0_1D, Msg_0_69+3, Msg_0_69+343              ; 8149
    .word Msg_0_A4, Msg_0_A5, Msg_0_A6, Msg_0_A7                    ; 8151
    .word Msg_0_A8, Msg_0_A9, Msg_0_AA, Msg_0_AB                    ; 8159
    .word Msg_0_AC, Msg_0_AD, Msg_0_AD+33, Msg_0_AD+115             ; 8161
    .word Msg_0_AD+134, Msg_0_B1, Msg_0_B2, Msg_0_B3                ; 8169
    .word Msg_0_B4, Msg_0_B5, Msg_0_B6, Msg_0_B7                    ; 8171
    .word Msg_0_B8, Msg_0_B9, Msg_0_BA, Msg_0_BB                    ; 8179
    .word Msg_0_BC, Msg_0_BD, Msg_0_BE, Msg_0_BF                    ; 8181
    .word Msg_0_C0, Msg_0_C1, Msg_0_C2, Msg_0_C3                    ; 8189
    .word Msg_0_C4, Msg_0_C5, Msg_0_C6, Msg_0_C7                    ; 8191
    .word Msg_0_C8, Msg_0_C9, Msg_0_CA, Msg_0_CB                    ; 8199
    .word Msg_0_CC, Msg_0_CD, Msg_0_CE, Msg_0_CF                    ; 81A1
    .word Msg_0_D0, Msg_0_D1, Msg_0_8F, Msg_0_90+109                ; 81A9
    .word Msg_0_66+18, Msg_0_66+96, Msg_0_66+124, Msg_0_66+149      ; 81B1
    .word Msg_0_66+225, Msg_0_66+268, Msg_0_66+389, Msg_0_DB        ; 81B9
    .word Msg_0_DC, Msg_0_DD, Msg_0_DE, Msg_0_DF                    ; 81C1
    .word Msg_0_E0, Msg_0_E1, Msg_0_E2, Msg_0_E3                    ; 81C9
    .word Msg_0_E4, Msg_0_E5, Msg_0_E6, Msg_0_E7                    ; 81D1
    .word Msg_0_E8, Msg_0_E9, Msg_0_EA, Msg_0_EB                    ; 81D9
    .word Msg_0_EC, Msg_0_ED, Msg_0_EE, Msg_0_EF                    ; 81E1
    .word Msg_0_F0, Msg_0_F1, Msg_0_F2, Msg_0_F3                    ; 81E9
    .word Msg_0_F4, Msg_0_F5, Msg_0_F6, Msg_0_F7                    ; 81F1
    .word Msg_0_F8, Msg_0_F9, Msg_0_FA, Msg_0_2D                    ; 81F9
    .word Msg_0_FC, Msg_0_74, Msg_0_8D                              ; 8201
Msg_0_00:
    .byte "@2Barret:C'mon\"                                         ; 8207
    .byte "newcomer.Follow me.",$0A                                 ; 8216
Msg_0_01:
    .byte "@LGuard: Intruder! ",$0A                                 ; 822A
Msg_0_03:
    .byte "@8Biggs:Wow!You used\"                                   ; 823E
    .byte "to be in SOLDIER\"                                       ; 8253
    .byte "all right!Not\"                                          ; 8264
    .byte "everyday ya find\"                                       ; 8272
    .byte "one in a group likeAVALANCHE.",$0A                       ; 8283
Msg_0_04:
    .byte "@9Jessie:SOLDIER?\"                                      ; 82A1
    .byte "Aren't they the\"                                        ; 82B3
    .byte "enemy?What's he\"                                        ; 82C3
    .byte "doing with us in\"                                       ; 82D3
    .byte "AVALANCHE?",$0A                                          ; 82E4
Msg_0_05:
    .byte "@8Hold it,Jessie.He\"                                    ; 82EF
    .byte "WAS in SOLDIER.He\"                                      ; 8303
    .byte "quit them and now\"                                      ; 8315
    .byte "is one of us.Didn'tcatch your name__",$0A                ; 8327
Msg_0_06:
    .byte "@1Cloud:__Cloud.",$0A                                    ; 834C
Msg_0_07:
    .byte "@8Cloud,eh?I'm__",$0A                                    ; 835D
Msg_0_08:
    .byte "@1I don't care what\"                                    ; 836E
    .byte "your names are.Oncethis job's over__\"                   ; 8382
    .byte "I'm outta here.",$0A                                     ; 83A7
Msg_0_09:
    .byte "@2The hell you all\"                                     ; 83B7
    .byte "doin'!?I thought I\"                                     ; 83CA
    .byte "told you never to\"                                      ; 83DD
    .byte "move in a group!",$0A                                    ; 83EF
Msg_0_0A:
    .byte "@2Ex-SOLDIER,huh?\"                                      ; 8400
    .byte "Don't trust ya!\"                                        ; 8412
    .byte "(If you hold B\"                                         ; 8422
    .byte "while pressing the directional button,you can ru"        ; 8431
    .byte "n)",$0A                                                  ; 8461
    .byte $30,$30,$30,$30,$30,$30,$30,$30,$30                       ; 8464
Msg_0_0B:
    .byte "@:Wedge:I'll secure\"                                    ; 846D
    .byte "the escape passage.Concentrate on the\"                  ; 8481
    .byte "mission,Cloud.Geez,we're really gonna\"                  ; 84A7
    .byte "blow this huge\"                                         ; 84CD
    .byte "furnace up?This'll\"                                     ; 84DC
    .byte "be somethin' to\"                                        ; 84EF
    .byte "see!",$0A                                                ; 84FF
Msg_0_0C:
    .byte "@2Yo!This your first\"                                   ; 8504
    .byte "time in a reactor?",$0A                                  ; 8519
Msg_0_0D:
    .byte "@1No.After all,I did\"                                   ; 852C
    .byte "work for Shinra,\"                                       ; 8541
    .byte "y'know.",$0A                                             ; 8552
Msg_0_0E:
    .byte "@2The planet's full\"                                    ; 855A
    .byte "of Mako energy.\"                                        ; 856E
    .byte "People here use it\"                                     ; 857E
    .byte "every day.It's the\"                                     ; 8591
    .byte "life blood of the\"                                      ; 85A4
    .byte "planet.But Shinra\"                                      ; 85B6
    .byte "keeps suckin' the\"                                      ; 85C8
    .byte "blood out with\"                                         ; 85DA
    .byte "these machines.",$0A                                     ; 85E9
Msg_0_0F:
    .byte "@1I'm not here for a\"                                   ; 85F9
    .byte "lecture.Let's just\"                                     ; 860E
    .byte "hurry.",$0A                                              ; 8621
Msg_0_10:
    .byte "@2That's it!You're\"                                     ; 8628
    .byte "comin' with me fromnow on.",$0A                          ; 863B
Msg_0_11:
    .byte "Barret joins you.",$0A                                   ; 8656
Msg_0_12:
    .byte "@9Biggs and I got thecode for this door.",$0A            ; 8668
Msg_0_13:
    .byte "@8Code deciphered.",$0A                                  ; 8691
Msg_0_14:
    .byte "@8Think how many of\"                                    ; 86A4
    .byte "our people risked\"                                      ; 86B8
    .byte "their lives,just\"                                       ; 86CA
    .byte "for this code__",$0A                                     ; 86DB
Msg_0_15:
    .byte "@9Code deciphered.",$0A                                  ; 86EB
Msg_0_16:
    .byte "@2Little by little\"                                     ; 86FE
    .byte "the reactors'll\"                                        ; 8711
    .byte "drain out all the\"                                      ; 8721
    .byte "life.And that'll bethat.",$0A                            ; 8733
Msg_0_17:
    .byte "@1It's not my\"                                          ; 874C
    .byte "problem.",$0A                                            ; 875A
Msg_0_18:
    .byte "@2The planet's dyin',Cloud!",$0A                         ; 8763
Msg_0_19:
    .byte "@1The only thing I\"                                     ; 877F
    .byte "care about is\"                                          ; 8792
    .byte "finishin' this job\"                                     ; 87A0
    .byte "before security andthe Roboguards\"                      ; 87B3
    .byte "comes.",$0A                                              ; 87D5
Msg_0_1A:
    .byte "@2When we blow this\"                                    ; 87DC
    .byte "place,this ain't\"                                       ; 87F0
    .byte "gonna be nothin'\"                                       ; 8801
    .byte "more than a hunka\"                                      ; 8812
    .byte "junk.Cloud,you set\"                                     ; 8824
    .byte "the bomb.",$0A                                           ; 8837
Msg_0_1B:
    .byte "@1Shouldn't you do\"                                     ; 8841
    .byte "it?",$0A                                                 ; 8854
Msg_0_1C:
    .byte "@2Jus' do it!I gotta\"                                   ; 8858
    .byte "watch to make sure\"                                     ; 886D
    .byte "you don't pull\"                                         ; 8880
    .byte "nothin'.",$0A                                            ; 888F
    .res 20, $30                                                    ; 8898
Msg_0_1E:
    .byte "@2__What's wrong?",$0A                                   ; 88AC
Msg_0_1F:
    .byte "@1Huh?",$0A                                              ; 88BE
Msg_0_20:
    .byte "@2What's wrong,Cloud?Hurry it up!",$0A                   ; 88C5
Msg_0_21:
    .byte "@1Yeah,sorry.",$0A                                       ; 88E7
Msg_0_22:
    .byte "@2Heads up,here they\"                                   ; 88F5
    .byte "come!",$0A                                               ; 890A
Msg_0_23:
    .byte "@1Come on,let's get\"                                    ; 8910
    .byte "outta here!",$0A                                         ; 8924
Msg_0_24:
    .byte "@2Let's finish this!",$0A                                ; 8930
Msg_0_25:
    .byte "@2We did it,let's getoutta here!",$0A                    ; 8945
Msg_0_26:
    .byte "@1You all right?",$0A                                    ; 8966
Msg_0_27:
    .byte "@9My leg got stuck.",$0A                                 ; 8977
Msg_0_28:
    .byte "@1I'll help you.",$0A                                    ; 898B
Msg_0_29:
    .byte "@9Thanks!",$0A                                           ; 899C
Msg_0_2A:
    .byte "@9Alright,be careful.",$0A                               ; 89A6
Msg_0_2B:
    .byte "@8That should keep\"                                     ; 89BC
    .byte "the planet going__\"                                     ; 89CF
    .byte "at least a little\"                                      ; 89E2
    .byte "longer.",$0A                                             ; 89F4
Msg_0_2C:
    .byte "@:Yeah.",$0A                                             ; 89FC
Msg_0_2D:
    .byte "@8Let's go!",$0A                                         ; 8A04
Msg_0_2E:
    .byte "@2All right,now let'sget out of here.\"                  ; 8A10
    .byte "Rendezvous at Sec.8station!Split up\"                    ; 8A36
    .byte "and get on the\"                                         ; 8A5A
    .byte "train!",$0A                                              ; 8A69
Msg_0_2F:
    .byte "@1H,hey!",$0A                                            ; 8A70
Msg_0_30:
    .byte "@2If it's about your\"                                   ; 8A79
    .byte "money save it 'til\"                                     ; 8A8E
    .byte "we're back at the\"                                      ; 8AA1
    .byte "hideout.",$0A                                            ; 8AB3
Msg_0_31:
    .byte "@4FlowerGirl:Excuse\"                                    ; 8ABC
    .byte "me.What happened?",$0A                                   ; 8AD0
Msg_0_32:
    .byte "@1Nothing__Don't see\"                                   ; 8AE2
    .byte "many flowers aroundhere.",$0A                            ; 8AF7
Msg_0_33:
    .byte "@4Oh,these?Do you\"                                      ; 8B10
    .byte "like them?They're\"                                      ; 8B22
    .byte "only a gil_?",$0A                                        ; 8B34
Msg_0_34:
    .byte "@1I'll buy one.",$0A                                     ; 8B41
Msg_0_35:
    .byte "@4Oh,thank you!Here\"                                    ; 8B51
    .byte "you are!",$0A                                            ; 8B65
Msg_0_36:
    .byte "Just what the\"                                          ; 8B6E
    .byte "hell's going on!?",$0A                                   ; 8B7C
Msg_0_37:
    .byte "Wonder what that ison the wall over\"                    ; 8B8E
    .byte "there.Let's see__\"                                      ; 8BB2
    .byte $22,"Don't be fooled byShinra!Mako energy\"               ; 8BC4
    .byte "doesn't last\"                                           ; 8BEA
    .byte "forever!Mako is theplanet's\"                            ; 8BF7
    .byte "lifesource!The end\"                                     ; 8C13
    .byte "is in sight!\"                                           ; 8C26
    .byte "Protectors of the\"                                      ; 8C33
    .byte "planet:AVALANCHE",$22,$0A                                ; 8C45
Msg_0_38:
    .byte "@LGuard: Hey! You\"                                      ; 8C57
    .byte "there!",$0A                                              ; 8C69
Msg_0_39:
    .byte "@1Shinra guards__  ",$0A                                 ; 8C70
Msg_0_3A:
    .byte "@LGuard: That's as \"                                    ; 8C84
    .byte "far as you go.",$0A                                      ; 8C98
Msg_0_3B:
    .byte "@1I don't have time\"                                    ; 8CA7
    .byte "to be messin'\"                                          ; 8CBB
    .byte "around with you\"                                        ; 8CC9
    .byte "guys.",$0A                                               ; 8CD9
Msg_0_3C:
    .byte "@LGuard: Enough \"                                       ; 8CDF
    .byte "babbling!Grab him!",$0A                                  ; 8CF0
Msg_0_3D:
    .byte "@:Cloud never came.",$0A                                 ; 8D03
Msg_0_3E:
    .byte "@8Cloud__Wonder if hewas killed?",$0A                    ; 8D17
Msg_0_3F:
    .byte "@2No way!",$0A                                           ; 8D38
Msg_0_40:
    .byte "@9Cloud__",$0A                                           ; 8D42
Msg_0_41:
    .byte "@8Say,do you think\"                                     ; 8D4C
    .byte "Cloud's__going to\"                                      ; 8D5F
    .byte "fight to the end\"                                       ; 8D71
    .byte "for AVALANCHE?",$0A                                      ; 8D82
Msg_0_42:
    .byte "@2The hell would I\"                                     ; 8D91
    .byte "know?Do I look likea mind reader?Hmph!If y'all w"        ; 8DA4
    .byte "eren't\"                                                 ; 8DD4
    .byte "such screw-ups__",$0A                                    ; 8DDB
Msg_0_43:
    .byte "@:Hey Barret!What\"                                      ; 8DEC
    .byte "about our money_?",$0A                                   ; 8DFE
Msg_0_44:
    .byte "@2__  ",$0A                                              ; 8E10
Msg_0_45:
    .byte "@:Uh,nothin'__sorry.\"                                   ; 8E17
    .byte "Ahh__",$0A                                               ; 8E2C
Msg_0_46:
    .byte "@8Cloud!",$0A                                            ; 8E32
Msg_0_48:
    .byte "@:Cloud!",$0A                                            ; 8E3B
Msg_0_49:
    .byte "@1Looks like I'm a\"                                     ; 8E44
    .byte "little late.",$0A                                        ; 8E57
Msg_0_4A:
    .byte "@2You damn right,\"                                      ; 8E64
    .byte "you're late!Come\"                                       ; 8E76
    .byte "waltzin' in here\"                                       ; 8E87
    .byte "makin' a big scene!",$0A                                 ; 8E98
Msg_0_4B:
    .byte "@1It's no big deal.\"                                    ; 8EAC
    .byte "Just what I always\"                                     ; 8EC0
    .byte "do.",$0A                                                 ; 8ED3
Msg_0_4C:
    .byte "@2Shi't!Havin'\"                                         ; 8ED7
    .byte "everyone worried\"                                       ; 8EE6
    .byte "like that you don'tgive a damn 'bout\"                   ; 8EF7
    .byte "no one but\"                                             ; 8F1C
    .byte "yourself!",$0A                                           ; 8F27
Msg_0_4D:
    .byte "@1Hmm__You were\"                                        ; 8F31
    .byte "worried about me!",$0A                                   ; 8F41
Msg_0_4E:
    .byte "@2Wha?I'm takin' it\"                                    ; 8F53
    .byte "outta your money,\"                                      ; 8F67
    .byte "hot stuff!Wake up!\"                                     ; 8F79
    .byte "We're movin' out!\"                                      ; 8F8C
    .byte "Follow me!",$0A                                          ; 8F9E
Msg_0_4F:
    .byte "@:Hey,Cloud!You were\"                                   ; 8FA9
    .byte "great back there!",$0A                                   ; 8FBE
Msg_0_50:
    .byte "@8Heh heh__Cloud!\"                                      ; 8FD0
    .byte "We'll do even\"                                          ; 8FE2
    .byte "better next time.",$0A                                   ; 8FF0
Msg_0_51:
    .byte "@9Be careful,I'll\"                                      ; 9002
    .byte "shut this.",$0A                                          ; 9014
Msg_0_52:
    .byte "@9Oh,Cloud!Your face\"                                   ; 901F
    .byte "is pitch-black__\"                                       ; 9034
    .byte "There you go!Say,\"                                      ; 9045
    .byte "thanks for helping\"                                     ; 9057
    .byte "me back there at\"                                       ; 906A
    .byte "the Reactor!",$0A                                        ; 907B
Msg_0_53:
    .byte "You see the\"                                            ; 9088
    .byte "headlines in the\"                                       ; 9094
    .byte "Shinra Times?The\"                                       ; 90A5
    .byte "terrorists that\"                                        ; 90B6
    .byte "bombed the #1\"                                          ; 90C6
    .byte "Reactor are based\"                                      ; 90D4
    .byte "somewhere in the\"                                       ; 90E6
    .byte "slums.",$0A                                              ; 90F7
Msg_0_54:
    .byte "Blowing up a\"                                           ; 90FE
    .byte "Reactor__they sure\"                                     ; 910B
    .byte "put some thought\"                                       ; 911E
    .byte "into this one.",$0A                                      ; 912F
Msg_0_55:
    .byte "They must have a\"                                       ; 913E
    .byte "real calculating\"                                       ; 914F
    .byte "leader.I wonder\"                                        ; 9160
    .byte "what they'll do\"                                        ; 9170
    .byte "next?",$0A                                               ; 9180
Msg_0_56:
    .byte "@2Stop actin' like a\"                                   ; 9186
    .byte "damn kid.Si'down\"                                       ; 919B
    .byte "an' shu'up!",$0A                                         ; 91AC
Msg_0_57:
    .byte "@9Hey Cloud.You want to look at this\"                   ; 91B8
    .byte "with me? It's a\"                                        ; 91DD
    .byte "map of the Midgar\"                                      ; 91ED
    .byte "Rail System. I'll\"                                      ; 91FF
    .byte "explain it to you. I like this kind ofstuff. Bom"        ; 9211
    .byte "bs and\"                                                 ; 9241
    .byte "Monitors__You know,flashy stuff.",$0A                    ; 9248
Msg_0_58:
    .byte "@9This is a complete\"                                   ; 9269
    .byte "model of Midgar. A main support\"                        ; 927E
    .byte "structure holds theplate up in the\"                     ; 929E
    .byte "center, and there\"                                      ; 92C1
    .byte "are other supports built in each\"                       ; 92D3
    .byte "section. The 8\"                                         ; 92F4
    .byte "reactors provide\"                                       ; 9303
    .byte "Midgar with\"                                            ; 9314
    .byte "electricity.At eachcheckpoint an ID\"                    ; 9320
    .byte "sensor device is\"                                       ; 9344
    .byte "set up.It can checkthe ID's and\"                        ; 9355
    .byte "backgrounds on\"                                         ; 9375
    .byte "each and every\"                                         ; 9384
    .byte "passenger on the\"                                       ; 9393
    .byte "train by linking itup to the central\"                   ; 93A4
    .byte "DB at Shinra HQ.\"                                       ; 93C9
    .byte "__Anyone could\"                                         ; 93DA
    .byte "tell that we look\"                                      ; 93E9
    .byte "suspicious, so\"                                         ; 93FB
    .byte "we're using fake\"                                       ; 940A
    .byte "IDs.",$0A                                                ; 941B
Msg_0_59:
    .byte "@9Speak of the devil.__That light means we're in"        ; 9420
    .byte " the ID\"                                                ; 9450
    .byte "Security check area__When the lights\"                   ; 9458
    .byte "go off, you never\"                                      ; 947D
    .byte "know what kind of\"                                      ; 948F
    .byte "creeps'll come out.Anyhow we're\"                        ; 94A1
    .byte "almost back now.",$0A                                    ; 94C1
Msg_0_5A:
    .byte "@2Look__you can see\"                                    ; 94D2
    .byte "the surface now,\"                                       ; 94E6
    .byte "this city don't\"                                        ; 94F7
    .byte "have no day or\"                                         ; 9507
    .byte "night.If that plateweren't there__we\"                   ; 9516
    .byte "could see the sky.",$0A                                  ; 953B
Msg_0_5B:
    .byte "@1A floating city__\"                                    ; 954E
    .byte "Pretty unsettling\"                                      ; 9562
    .byte "scenery.",$0A                                            ; 9574
Msg_0_5C:
    .byte "@2Huh? Never expect\"                                    ; 957D
    .byte "to hear that outta\"                                     ; 9591
    .byte "someone like you__\"                                     ; 95A4
    .byte "You jes' full of\"                                       ; 95B7
    .byte "surprises.\"                                             ; 95C8
    .byte "The upper world__a city on a plate__\"                   ; 95D3
    .byte "It's cuz of that\"                                       ; 95F8
    .byte "&^#$# 'pizza' that\"                                     ; 9609
    .byte "the people under-\"                                      ; 961C
    .byte "neath are sufferin!And the city below\"                  ; 962E
    .byte "is full of poluted air. On topa that, the Reacto"        ; 9654
    .byte "r keeps\"                                                ; 9684
    .byte "drainin' up all theenergy.",$0A                          ; 968C
Msg_0_5D:
    .byte "@1Then why doesn't\"                                     ; 96A7
    .byte "everyone move onto\"                                     ; 96BA
    .byte "the plate?",$0A                                          ; 96CD
Msg_0_5E:
    .byte "@2Dunno.Probably 'cuzthey ain't got no\"                 ; 96D8
    .byte "money.Or, maybe__\"                                      ; 96FF
    .byte "'cuz they love\"                                         ; 9711
    .byte "their land, no\"                                         ; 9720
    .byte "matter how\"                                             ; 972F
    .byte "polluted it gets.",$0A                                   ; 973A
Msg_0_5F:
    .byte "@1I know__no one\"                                       ; 974C
    .byte "lives in the slums\"                                     ; 975D
    .byte "because they want\"                                      ; 9770
    .byte "to. It's like this train. It can't runanywhere e"        ; 9782
    .byte "xcept\"                                                  ; 97B2
    .byte "where its rails\"                                        ; 97B8
    .byte "take it.",$0A                                            ; 97C8
Msg_0_60:
    .byte "@2Yo! Get over here,\"                                   ; 97D1
    .byte "all ya!",$0A                                             ; 97E6
Msg_0_61:
    .byte "@2This mission was a\"                                   ; 97EE
    .byte "success.But don't\"                                      ; 9803
    .byte "get lazy now.The\"                                       ; 9815
    .byte "hard part's still\"                                      ; 9826
    .byte "to come!Don't y'allbe scared of that\"                   ; 9838
    .byte "explosion!'Cause\"                                       ; 985D
    .byte "the next one's\"                                         ; 986E
    .byte "gonna be bigger\"                                        ; 987D
    .byte "than that!Meet backat the hideout!Moveout!",$0A          ; 988D
Msg_0_62:
    .byte "You meet a lot of\"                                      ; 98B8
    .byte "interesting people working at this\"                     ; 98CA
    .byte "train station.",$0A                                      ; 98ED
Msg_0_63:
    .byte "There's only the\"                                       ; 98FC
    .byte "Train Graveyard\"                                        ; 990D
    .byte "around here,people\"                                     ; 991D
    .byte "say it's haunted.",$0A                                   ; 9930
Msg_0_64:
    .byte "What?You're going\"                                      ; 9942
    .byte "to the Train\"                                           ; 9954
    .byte "Graveyard?It's too\"                                     ; 9961
    .byte "dangerous,I can't\"                                      ; 9974
    .byte "let you take the\"                                       ; 9986
    .byte "risk!",$0A                                               ; 9997
    .res 64, $30                                                    ; 999D
Msg_0_67:
    .byte "Huh?You come to seeit,too?",$0A                          ; 99DD
Msg_0_68:
    .byte "There was a bombingon top.If this\"                      ; 99F8
    .byte "pillar should come\"                                     ; 9A1A
    .byte "down,everyone in\"                                       ; 9A2D
    .byte "the slums is dust__",$0A                                 ; 9A3E
    .byte $54,$68,$69,$73,$20,$69,$73,$20,$61,$20,$73,$74,$72,$61,$6E,$67; 9A52
    .byte $65,$5C,$61,$6E,$64,$20,$77,$6F,$6E,$64,$65,$72,$66,$75,$6C,$5C; 9A62
    .byte $70,$6C,$61,$63,$65,$2E,$0A                               ; 9A72
Msg_0_6A:
    .byte "@3Marlene! Aren't yougoing to say\"                      ; 9A79
    .byte "anything to Cloud?",$0A                                  ; 9A9B
Msg_0_6B:
    .byte "@3Welcome home,\"                                        ; 9AAE
    .byte "Cloud.Looks like\"                                       ; 9ABE
    .byte "everything went\"                                        ; 9ACF
    .byte "well.Sorry about\"                                       ; 9ADF
    .byte "Marlene,she seems\"                                      ; 9AF0
    .byte "a little shy.Did\"                                       ; 9B02
    .byte "you fight with\"                                         ; 9B13
    .byte "Barret?",$0A                                             ; 9B22
Msg_0_6C:
    .byte "@1Not this time.",$0A                                    ; 9B2A
Msg_0_6D:
    .byte "@3Hmm.You've grown\"                                     ; 9B3B
    .byte "up.When you were\"                                       ; 9B4E
    .byte "little you used to\"                                     ; 9B5F
    .byte "get into fights at\"                                     ; 9B72
    .byte "the drop of a hat.\"                                     ; 9B85
    .byte "Flowers?How nice__\"                                     ; 9B98
    .byte "You almost never\"                                       ; 9BAB
    .byte "see them here in\"                                       ; 9BBC
    .byte "the slums.But__A\"                                       ; 9BCD
    .byte "flower for me?Oh\"                                       ; 9BDE
    .byte "Cloud,you shouldn'thave__",$0A                           ; 9BEF
Msg_0_6E:
    .byte "@1Here...",$0A                                           ; 9C09
Msg_0_6F:
    .byte "@3Thank you,Cloud.It\"                                   ; 9C13
    .byte "smells wonderful.\"                                      ; 9C28
    .byte "Maybe I should fillthe store with\"                      ; 9C3A
    .byte "flowers.",$0A                                            ; 9C5C
Msg_0_70:
    .byte "@:Oh.Cloud!Tifa\"                                        ; 9C65
    .byte "really knows how tocook.Mmm,mmm__\"                      ; 9C75
    .byte "Anyway,let me tell\"                                     ; 9C97
    .byte "you somethin'.",$0A                                      ; 9CAA
Msg_0_71:
    .byte "@1About what?",$0A                                       ; 9CB9
Msg_0_72:
    .byte "@:Tifa always lets metaste her cooking.\"                ; 9CC7
    .byte "And look at me now,I'm rolly-polly.\"                    ; 9CEF
    .byte "Don't know whether\"                                     ; 9D13
    .byte "I should be happy\"                                      ; 9D26
    .byte "or sad.But it's thegood food and\"                       ; 9D38
    .byte "drinks that make\"                                       ; 9D59
    .byte "this shop famous.",$0A                                   ; 9D6A
Msg_0_73:
    .byte "@9Careless__You're\"                                     ; 9D7C
    .byte "getting all\"                                            ; 9D8F
    .byte "excited.Wonder whatfor_?",$0A                            ; 9D9B
Msg_0_74:
    .byte "@8Aah!Nothin' like\"                                     ; 9DB4
    .byte "that first drink\"                                       ; 9DC7
    .byte "after a job.Hic!Whydon't you have one\"                  ; 9DD8
    .byte "too?",$0A                                                ; 9DFE
Msg_0_75:
    .byte "@1Yeah,why not?",$0A                                     ; 9E03
Msg_0_76:
    .byte "@8Oh!That's more likeit!Even if you werewith SOL"        ; 9E13
    .byte "DIER,you'restill a rookie\"                              ; 9E43
    .byte "here.So you'd\"                                          ; 9E5D
    .byte "better listen to\"                                       ; 9E6B
    .byte "whatever I tell ya!Hic_!Oh__Don't tellBarret wha"        ; 9E7C
    .byte "t I\"                                                    ; 9EAC
    .byte "said.",$0A                                               ; 9EB0
    .byte $30,$30,$30,$30                                           ; 9EB6
Msg_0_77:
    .byte "@;Papa welcome home!",$0A                                ; 9EBA
    .byte $30,$30,$30,$30,$30,$30,$30,$30                           ; 9ECF
Msg_0_79:
    .byte "@3You all right\"                                        ; 9ED7
    .byte "Barret?",$0A                                             ; 9EE7
Msg_0_78:
    .byte "@2Hey,Marlene.",$0A                                      ; 9EEF
    .byte $30,$30,$30,$30,$30,$30,$30,$30,$30,$30                   ; 9EFE
Msg_0_86:
    .byte "@2Great!Get in here,\"                                   ; 9F08
    .byte "fools!We're\"                                            ; 9F1D
    .byte "startin' the\"                                           ; 9F29
    .byte "meetin'!",$0A                                            ; 9F36
Msg_0_7A:
    .byte "__That reminds me.",$0A                                  ; 9F3F
Msg_0_7B:
    .byte "@1(You again?\"                                          ; 9F52
    .byte "__Who are you?)",$0A                                     ; 9F60
Msg_0_7C:
    .byte "__You'll find out\"                                      ; 9F70
    .byte "soon.__But more\"                                        ; 9F82
    .byte "importantly, 5\"                                         ; 9F92
    .byte "years ago in\"                                           ; 9FA1
    .byte "Nibelheim__When\"                                        ; 9FAE
    .byte "you went to\"                                            ; 9FBE
    .byte "Mt.Nibel then, Tifawas your guide, \"                    ; 9FCA
    .byte "right?",$0A                                              ; 9FEE
Msg_0_7D:
    .byte "@1(Yeah__I was\"                                         ; 9FF5
    .byte "surprised.)",$0A                                         ; A004
Msg_0_7E:
    .byte "But where was Tifa other than that?\"                    ; A010
    .byte "__It was a great\"                                       ; A034
    .byte "place for you two\"                                      ; A045
    .byte "to see each other\"                                      ; A057
    .byte "again.\"                                                 ; A069
    .byte "__Why couldn't you see each other\"                      ; A070
    .byte "alone?",$0A                                              ; A092
Msg_0_7F:
    .byte "@1(I don't know, I\"                                     ; A099
    .byte "can't remember\"                                         ; A0AC
    .byte "clearly__)",$0A                                          ; A0BB
Msg_0_80:
    .byte "Why don't you try\"                                      ; A0C6
    .byte "asking Tifa?",$0A                                        ; A0D8
Msg_0_81:
    .byte "@1(__Yeah.)",$0A                                         ; A0E5
Msg_0_82:
    .byte "Then, get up!",$0A                                       ; A0F1
Msg_0_83:
    .byte "@3Hey wake up.\"                                         ; A0FF
    .byte "Wake up, Cloud!",$0A                                     ; A10E
Msg_0_84:
    .byte "@RYuffie:Ah, Cloud!\"                                    ; A11E
    .byte "Would you like me\"                                      ; A132
    .byte "to upgrade your\"                                        ; A144
    .byte "Materia?",$0A                                            ; A154
Msg_0_85:
    .byte "@RCome back anytime!",$0A                                ; A15D
    .res 17, $30                                                    ; A172
Msg_0_87:
    .byte "@3You know,I'm\"                                         ; A183
    .byte "relieved you made\"                                      ; A192
    .byte "it back safely.",$0A                                     ; A1A4
Msg_0_88:
    .byte "@1What's with you allof a sudden?That\"                  ; A1B4
    .byte "wasn't even a toughjob.",$0A                             ; A1DA
Msg_0_89:
    .byte "@3I guess not__You\"                                     ; A1F2
    .byte "were in SOLDIER.\"                                       ; A205
    .byte "Make sure you get\"                                      ; A216
    .byte "your pay from\"                                          ; A228
    .byte "Barret.",$0A                                             ; A236
Msg_0_8A:
    .byte "@1Don't worry.Once I\"                                   ; A23E
    .byte "get that money,I'm\"                                     ; A253
    .byte "outta here.",$0A                                         ; A266
Msg_0_8B:
    .byte "@3Cloud,are you\"                                        ; A272
    .byte "feeling all right?",$0A                                  ; A282
Msg_0_8C:
    .byte "@1__Yeah__Why?",$0A                                      ; A295
Msg_0_8D:
    .byte "@3No reason.You just\"                                   ; A2A4
    .byte "look a little tiredI guess.You'd\"                       ; A2B9
    .byte "better go down\"                                         ; A2DA
    .byte "below.",$0A                                              ; A2E9
Msg_0_8E:
    .byte $0A                                                       ; A2F0
    .byte $40,$30,$30,$30,$30,$30,$30,$30,$30,$30,$30,$30,$30,$30,$30,$30; A2F1
    .res 22, $30                                                    ; A301
    .byte $40,$30,$30,$30,$30,$30,$30,$30,$30                       ; A317
Msg_0_91:
    .byte "@:The next mission\"                                     ; A320
    .byte "will be to blow up\"                                     ; A333
    .byte "the Sec.5 Reactor.\"                                     ; A346
    .byte "Cloud,you're great!Don't you ever get\"                  ; A359
    .byte "nervous?Or are you\"                                     ; A37F
    .byte "like,impervious to\"                                     ; A392
    .byte "feelings?",$0A                                           ; A3A5
Msg_0_92:
    .byte "@:Naw,that couldn't\"                                    ; A3AF
    .byte "be it.",$0A                                              ; A3C3
Msg_0_93:
    .byte "@9Oops__Hey,Look at\"                                    ; A3CA
    .byte "the news__What a\"                                       ; A3DE
    .byte "blast.Think it was\"                                     ; A3EF
    .byte "all because of my\"                                      ; A402
    .byte "bomb?But all I\"                                         ; A414
    .byte "really did was justmake it like the\"                    ; A423
    .byte "computer told me.Ohno!I must've made amiscalcula"        ; A447
    .byte "tion\"                                                   ; A477
    .byte "somewhere.",$0A                                          ; A47C
Msg_0_94:
    .byte "@2Yo.Cloud!There's\"                                     ; A487
    .byte "somethin' I wanna\"                                      ; A49A
    .byte "ask ya.Was there\"                                       ; A4AC
    .byte "anyone from SOLDIERfighting us today?",$0A               ; A4BD
Msg_0_95:
    .byte "@1None.I'm positive.",$0A                                ; A4E3
Msg_0_96:
    .byte "@2You sound pretty\"                                     ; A4F8
    .byte "sure.",$0A                                               ; A50B
Msg_0_97:
    .byte "@1If there was anyonefrom SOLDIER you\"                  ; A511
    .byte "wouldn't be\"                                            ; A537
    .byte "standing here now.",$0A                                  ; A543
Msg_0_98:
    .byte "@2Don't go thinkin'\"                                    ; A556
    .byte "you so bad jes cuz\"                                     ; A56A
    .byte "you was in SOLDIER.",$0A                                 ; A57D
Msg_0_99:
    .byte "@1__",$0A                                                ; A591
Msg_0_9A:
    .byte "@2Yeah,you're strong.Probably all them\"                 ; A596
    .byte "guys in SOLDIER\"                                        ; A5BD
    .byte "are.But don't\"                                          ; A5CD
    .byte "forget your skinny\"                                     ; A5DB
    .byte "ass's working for\"                                      ; A5EE
    .byte "AVALANCHE now!Don'tget no ideas 'bout\"                  ; A600
    .byte "hangin' on to\"                                          ; A626
    .byte "Shinra.",$0A                                             ; A634
Msg_0_9B:
    .byte "@1Stayin' with\"                                         ; A63C
    .byte "Shinra?You asked mea question and I\"                    ; A64B
    .byte "answered it__that'sall.I'm going\"                       ; A66F
    .byte "upstairs.I want to\"                                     ; A690
    .byte "talk about my\"                                          ; A6A3
    .byte "money.",$0A                                              ; A6B1
Msg_0_9C:
    .byte "0000000000000000000000000000000000000000000@3Wai"        ; A6B8
    .byte "t,Cloud!",$0A                                            ; A6E8
Msg_0_9F:
    .byte "@2Tifa!Let him go!\"                                     ; A6F1
    .byte "Looks like he stillmisses the Shinra!",$0A               ; A704
Msg_0_A0:
    .byte "@1Shut up!I don't\"                                      ; A72A
    .byte "care about either\"                                      ; A73C
    .byte "Shinra or SOLDIER!\"                                     ; A74E
    .byte "But don't get me\"                                       ; A761
    .byte "wrong!I don't care\"                                     ; A772
    .byte "about AVALANCHE or\"                                     ; A785
    .byte "the Planet for thatmatter!",$0A                          ; A798
Msg_0_1D:
    .byte "(Watch out!)\"                                           ; A7B3
    .byte "(This isn't just a reactor!)",$0A                        ; A7C0
Msg_0_69:
    .byte "Hey!Let me tell yousomething about\"                     ; A7DD
    .byte "Weapons!As you use a weapon,it will\"                    ; A800
    .byte "gain EXP. Once it\"                                      ; A824
    .byte "reaches a certain\"                                      ; A836
    .byte "point you can go toa weapon shop to\"                    ; A848
    .byte "level up your\"                                          ; A86C
    .byte "weapons and\"                                            ; A87A
    .byte "increase their\"                                         ; A886
    .byte "power.The same goesfor magic! Cool \"                    ; A895
    .byte "huh? Oh! and\"                                           ; A8B9
    .byte "although there\"                                         ; A8C6
    .byte "isn't one here,\"                                        ; A8D5
    .byte "there are Inns you can stay in to\"                      ; A8E5
    .byte "replenish your HP\"                                      ; A907
    .byte "and MP. There's\"                                        ; A919
    .byte "also item shops\"                                        ; A929
    .byte "located inside of\"                                      ; A939
    .byte "the Inns too. Just be careful on how\"                   ; A94B
    .byte "you spend.\"                                             ; A970
    .byte "Have fun!",$0A                                           ; A97B
    .res 25, $30                                                    ; A985
Msg_0_A4:
    .byte "@3Listen,Cloud.I'm\"                                     ; A99E
    .byte "asking you.Please\"                                      ; A9B1
    .byte "join us.",$0A                                            ; A9C3
Msg_0_A5:
    .byte "@1Sorry Tifa__",$0A                                      ; A9CC
Msg_0_A6:
    .byte "@3The Planet is\"                                        ; A9DB
    .byte "dying.Slowly but\"                                       ; A9EB
    .byte "surely it's dying.\"                                     ; A9FC
    .byte "Someone has to do\"                                      ; AA0F
    .byte "something.",$0A                                          ; AA21
Msg_0_A7:
    .byte "@1So let Barret and\"                                    ; AA2C
    .byte "his buddies do\"                                         ; AA40
    .byte "something about it.It's got nothin' todo with me"        ; AA4F
    .byte ".",$0A                                                   ; AA7F
Msg_0_A8:
    .byte "@3So!You're really\"                                     ; AA81
    .byte "leaving!?You're\"                                        ; AA94
    .byte "just going to walk\"                                     ; AAA4
    .byte "right out ignoring\"                                     ; AAB7
    .byte "your childhood\"                                         ; AACA
    .byte "friend!?",$0A                                            ; AAD9
Msg_0_A9:
    .byte "@1What?How can you\"                                     ; AAE2
    .byte "say that!",$0A                                           ; AAF5
Msg_0_AA:
    .byte "@3You forgot the\"                                       ; AAFF
    .byte "promise,too.",$0A                                        ; AB10
Msg_0_AB:
    .byte "@1Promise?",$0A                                          ; AB1D
Msg_0_AC:
    .byte "@3So you DID forget.\"                                   ; AB28
    .byte "Remember__Cloud.It\"                                     ; AB3D
    .byte "was 7 years ago__",$0A                                   ; AB50
Msg_0_AD:
    .byte "000000000000000000000000000000000000000000000000"        ; AB62
    .byte "000000000000000000000000000000000000000000000000"        ; AB92
    .byte "00000000000000000000000000000000000000Sorry I'm "        ; ABC2
    .byte "late.",$0A                                               ; ABF2
    .byte $30,$30                                                   ; ABF8
Msg_0_B1:
    .byte "You said you wantedto talk to me aboutsomething?",$0A    ; ABFA
    .byte $30,$30                                                   ; AC2B
Msg_0_B2:
    .byte "Come this spring__\"                                     ; AC2D
    .byte "I'm leaving this\"                                       ; AC40
    .byte "town for Midgar.",$0A                                    ; AC51
    .byte $30,$30                                                   ; AC62
Msg_0_B3:
    .byte "All boys are\"                                           ; AC64
    .byte "leaving our town.",$0A                                   ; AC71
    .byte $30,$30                                                   ; AC83
Msg_0_B4:
    .byte "But I'm different\"                                      ; AC85
    .byte "from all of them.\"                                      ; AC97
    .byte "I'm not just going\"                                     ; ACA9
    .byte "to find a job.I\"                                        ; ACBC
    .byte "want to join\"                                           ; ACCC
    .byte "SOLDIER.I'm going\"                                      ; ACD9
    .byte "to be the best\"                                         ; ACEB
    .byte "there is,just like\"                                     ; ACFA
    .byte "Sephiroth.",$0A                                          ; AD0D
    .byte $30,$30                                                   ; AD18
Msg_0_B5:
    .byte "Sephiroth__The\"                                         ; AD1A
    .byte "Great Sephiroth.\"                                       ; AD29
    .byte "Isn't it hard to\"                                       ; AD3A
    .byte "join SOLDIER?",$0A                                       ; AD4B
    .byte $30,$30                                                   ; AD59
Msg_0_B6:
    .byte "__I probably won't\"                                     ; AD5B
    .byte "be able to come\"                                        ; AD6E
    .byte "back to this town\"                                      ; AD7E
    .byte "for a while.",$0A                                        ; AD90
    .byte $30,$30                                                   ; AD9D
Msg_0_B7:
    .byte "Will you be in the\"                                     ; AD9F
    .byte "newspapers if you\"                                      ; ADB2
    .byte "do well?",$0A                                            ; ADC4
    .byte $30,$30                                                   ; ADCD
Msg_0_B8:
    .byte "I'll try.",$0A                                           ; ADCF
    .byte $30,$30                                                   ; ADD9
Msg_0_B9:
    .byte "Hey,why don't we\"                                       ; ADDB
    .byte "make a promise?Umm,if you get really\"                   ; ADEC
    .byte "famous and I'm everin a bind__You comesave me,al"        ; AE11
    .byte "l right?",$0A                                            ; AE41
    .byte $30,$30                                                   ; AE4A
Msg_0_BA:
    .byte "What?",$0A                                               ; AE4C
    .byte $30,$30                                                   ; AE52
Msg_0_BB:
    .byte "Whenever I'm in\"                                        ; AE54
    .byte "trouble,my hero\"                                        ; AE64
    .byte "will come and\"                                          ; AE74
    .byte "rescue me.I want toat least experiencethat once.",$0A    ; AE82
    .byte $30,$30                                                   ; AEB3
Msg_0_BC:
    .byte "What?",$0A                                               ; AEB5
    .byte $30,$30                                                   ; AEBB
Msg_0_BD:
    .byte "Come on_!Promise\"                                       ; AEBD
    .byte "me_!",$0A                                                ; AECE
    .byte $30,$30                                                   ; AED3
Msg_0_BE:
    .byte "All right__I\"                                           ; AED5
    .byte "promise.",$0A                                            ; AEE2
    .byte $30,$30                                                   ; AEEB
Msg_0_BF:
    .byte "@3You remember now?__Our promise?",$0A                   ; AEED
Msg_0_C0:
    .byte "@1I'm not a hero and\"                                   ; AF0F
    .byte "I'm not famous.I\"                                       ; AF24
    .byte "can't keep__the\"                                        ; AF35
    .byte "promise.",$0A                                            ; AF45
Msg_0_C1:
    .byte "@3But you got your\"                                     ; AF4E
    .byte "childhood dream,\"                                       ; AF61
    .byte "didn't you?You\"                                         ; AF72
    .byte "joined SOLDIER.",$0A                                     ; AF81
Msg_0_C2:
    .byte "@1__",$0A                                                ; AF91
Msg_0_C3:
    .byte "@3So come on!You've\"                                    ; AF96
    .byte "got to keep your\"                                       ; AFAA
    .byte "promise__",$0A                                           ; AFBB
Msg_0_C4:
    .byte "@2Wait a sec big-timeSOLDIER!A promise\"                 ; AFC5
    .byte "is a promise!Here!",$0A                                  ; AFEC
Msg_0_C5:
    .byte "Got 1500G.",$0A                                          ; AFFF
Msg_0_C6:
    .byte "@1This is my pay?\"                                      ; B00A
    .byte "Don't make me\"                                          ; B01C
    .byte "laugh.",$0A                                              ; B02A
Msg_0_C7:
    .byte "@3What?Then you'll!!",$0A                                ; B031
Msg_0_C8:
    .byte "@1You got the next\"                                     ; B046
    .byte "mission lined up?\"                                      ; B059
    .byte "I'll do it for\"                                         ; B06B
    .byte "3000.",$0A                                               ; B07A
Msg_0_C9:
    .byte "@2What!!?",$0A                                           ; B080
Msg_0_CA:
    .byte "@22000!",$0A                                             ; B08A
Msg_0_CB:
    .byte "@3Thanks,Cloud.",$0A                                     ; B092
Msg_0_CC:
    .byte "@3Good Morning!Cloud!Did you sleep well?",$0A            ; B0A2
Msg_0_CD:
    .byte "@1Barret's snoring\"                                     ; B0CB
    .byte "kept me up__",$0A                                        ; B0DE
Msg_0_CE:
    .byte "@2Our target's the\"                                     ; B0EB
    .byte "Sec.5 Reactor.Head\"                                     ; B0FE
    .byte "for the station\"                                        ; B111
    .byte "first.I'll fill youin on the train.",$0A                 ; B121
Msg_0_CF:
    .byte "@3Marlene,you watch\"                                    ; B145
    .byte "the store while\"                                        ; B159
    .byte "we're gone!",$0A                                         ; B169
Msg_0_D0:
    .byte "@;All right!Good\"                                       ; B175
    .byte "Luck.",$0A                                               ; B186
Msg_0_D1:
    .byte "Tifa joins you.",$0A                                     ; B18C
Msg_0_8F:
    .byte "@1Ugh!!(Everything's dark__wha? Tifa!?)",$0A             ; B19C
    .byte $40,$33                                                   ; B1C4
Msg_0_90:
    .byte "(Papa__Sephiroth?))\"                                    ; B1C6
    .byte " \"                                                      ; B1DA
    .byte " \"                                                      ; B1DC
    .byte " \"                                                      ; B1DE
    .byte "(Sephiroth did thisto you,didn't he!?)(Sephiroth"        ; B1E0
    .byte "__\"                                                     ; B210
    .byte "SOLDIER__\"                                              ; B213
    .byte "Mako Reactors__\"                                        ; B21D
    .byte "Shinra__Everything)(I hate them all!!)",$0A              ; B22D
Msg_0_66:
    .byte "Hey!I should tell\"                                      ; B254
    .byte "you about Materia\"                                      ; B266
    .byte "too! Listen up!\"                                        ; B278
    .byte "Each Materia can\"                                       ; B288
    .byte "let you cast\"                                           ; B299
    .byte "different types of\"                                     ; B2A6
    .byte "spells, each\"                                           ; B2B9
    .byte "Materia can be\"                                         ; B2C6
    .byte "leveled up in orderto learn new spellswith that "        ; B2D5
    .byte "Materia, but that's not all.Each individual\"            ; B305
    .byte "spell can also\"                                         ; B331
    .byte "level up and becomemore powerful too. Just keep "        ; B340
    .byte "casting\"                                                ; B370
    .byte "magic to gain\"                                          ; B378
    .byte "experience. Be sureto visit the magic shop to le"        ; B386
    .byte "vel up\"                                                 ; B3B6
    .byte "the spells. No needto thank me,I'm\"                     ; B3BD
    .byte "happy to help out\"                                      ; B3E0
    .byte "the newbies.",$0A                                        ; B3F2
    .byte $30,$30,$30,$30                                           ; B3FF
Msg_0_DB:
    .byte "@2YO!Looks like this\"                                   ; B403
    .byte "ain't no private\"                                       ; B418
    .byte "car!So split up!",$0A                                    ; B429
Msg_0_DC:
    .byte "Manager:__Hoodlums\"                                     ; B43A
    .byte "again.God,Don't I\"                                      ; B44D
    .byte "just have all the\"                                      ; B45F
    .byte "luck__",$0A                                              ; B471
Msg_0_DD:
    .byte "@2You say sumthin'?I\"                                   ; B478
    .byte "said,'you say\"                                          ; B48D
    .byte "sumthin'!?",$0A                                          ; B49B
Msg_0_DE:
    .byte "@2Yo,look at that!It\"                                   ; B4A6
    .byte "got empty alluva\"                                       ; B4BB
    .byte "sudden.What's goin'on?",$0A                              ; B4CC
Msg_0_DF:
    .byte "DAMN!I__it's empty\"                                     ; B4E3
    .byte "because of__g,guys\"                                     ; B4F6
    .byte "like you__",$0A                                          ; B509
Msg_0_E0:
    .byte "@2__",$0A                                                ; B514
Msg_0_E1:
    .byte "Y,Y,YIPES!You__\"                                        ; B519
    .byte "you've seen the\"                                        ; B529
    .byte "news,right?\"                                            ; B539
    .byte "AVALANCHE says\"                                         ; B545
    .byte "there'll be more\"                                       ; B554
    .byte "bombings.Only\"                                          ; B565
    .byte "devoted employees\"                                      ; B573
    .byte "like me would go toMidgar on a day\"                     ; B585
    .byte "like today.",$0A                                         ; B5A8
Msg_0_E2:
    .byte "@2You workin' for\"                                      ; B5B4
    .byte "Shinra?",$0A                                             ; B5C6
Msg_0_E3:
    .byte "I won't give in to\"                                     ; B5CE
    .byte "violence!!",$0A                                          ; B5E1
Msg_0_E4:
    .byte "@3Barret!",$0A                                           ; B5EC
Msg_0_E5:
    .byte "@2&$#%!You lucky\"                                       ; B5F6
    .byte "^$#$,!",$0A                                              ; B607
Msg_0_E6:
    .byte "@1So,what are we\"                                       ; B60E
    .byte "going to do now?",$0A                                    ; B61F
Msg_0_E7:
    .byte "@2Shit!The hell you\"                                    ; B630
    .byte "so calm about?You\"                                      ; B644
    .byte "bustin up my\"                                           ; B656
    .byte "rhythm__",$0A                                            ; B663
Msg_0_E8:
    .byte "@3Seems like they\"                                      ; B66C
    .byte "just finished\"                                          ; B67E
    .byte "connecting the\"                                         ; B68C
    .byte "cars.We're finally\"                                     ; B69B
    .byte "leaving.",$0A                                            ; B6AE
Msg_0_E9:
    .byte "@1So what's our next\"                                   ; B6B7
    .byte "target?",$0A                                             ; B6CC
Msg_0_EA:
    .byte "@2Hah!Listen to Mr.\"                                    ; B6D4
    .byte "Serious-about-his\"                                      ; B6E8
    .byte "work! Awright__I'lltell ya!There's a\"                   ; B6FA
    .byte "security check\"                                         ; B71F
    .byte "point at the top\"                                       ; B72E
    .byte "plate.It's an ID\"                                       ; B73F
    .byte "scan system\"                                            ; B750
    .byte "checkin' all the\"                                       ; B75C
    .byte "trains.",$0A                                             ; B76D
    .byte $30                                                       ; B775
Msg_0_EB:
    .byte "@3Which Shinra is\"                                      ; B776
    .byte "very proud of.",$0A                                      ; B788
Msg_0_EC:
    .byte "@2We can't use our\"                                     ; B797
    .byte "fake ID's anymore__",$0A                                 ; B7AA
Msg_0_ED:
    .byte "@TIntercom:Good\"                                        ; B7BE
    .byte "Morning,and welcometo Midgar Lines.\"                    ; B7CE
    .byte "Arrival time at\"                                        ; B7F2
    .byte "Sec.4 station will\"                                     ; B802
    .byte "be 11:45.",$0A                                           ; B815
Msg_0_EE:
    .byte "@3That means we've\"                                     ; B81F
    .byte "only got 3 more\"                                        ; B832
    .byte "minutes to the ID\"                                      ; B842
    .byte "check point.",$0A                                        ; B854
Msg_0_EF:
    .byte "@2Alright,in 3\"                                         ; B861
    .byte "minutes,we're\"                                          ; B870
    .byte "jumpin' off this\"                                       ; B87E
    .byte "train.Got it!?",$0A                                      ; B88F
Msg_0_F0:
    .byte "@3That's odd.The ID\"                                    ; B89E
    .byte "check point was\"                                        ; B8B2
    .byte "supposed to be\"                                         ; B8C2
    .byte "further down.",$0A                                       ; B8D1
Msg_0_F1:
    .byte "@TIntercom:Type A\"                                      ; B8DF
    .byte "Security Alert!\"                                        ; B8F1
    .byte "Unidentified\"                                           ; B901
    .byte "passengers\"                                             ; B90E
    .byte "confirmed__A searchof all cars will beconducted!",$0A    ; B919
Msg_0_F2:
    .byte "@3What's happening?",$0A                                 ; B94A
Msg_0_F3:
    .byte "@2What's goin' on!",$0A                                  ; B95E
Msg_0_F4:
    .byte "@9We're in trouble.\"                                    ; B971
    .byte "I'll explain later.Hurry!Get to the\"                    ; B985
    .byte "next car!",$0A                                           ; B9A9
Msg_0_F5:
    .byte "@2^%#@%!Someone blew\"                                   ; B9B3
    .byte "it__Let's go!Keep\"                                      ; B9C8
    .byte "it up!",$0A                                              ; B9DA
Msg_0_F6:
    .byte "@:They're gonna lock\"                                   ; B9E1
    .byte "the door,sir!",$0A                                       ; B9F6
Msg_0_F7:
    .byte "@2Awright!We clear?",$0A                                 ; BA04
Msg_0_F8:
    .byte "@2Let's go!We're\"                                       ; BA18
    .byte "gonna dive outta\"                                       ; BA29
    .byte "here!",$0A                                               ; BA3A
Msg_0_F9:
    .byte "@3Scary__huh.",$0A                                       ; BA40
Msg_0_FA:
    .byte "@1Too late to be\"                                       ; BA4E
    .byte "saying that now.\"                                       ; BA5F
    .byte "Why'd you come\"                                         ; BA70
    .byte "along anyway?",$0A                                       ; BA7F
Msg_0_FC:
    .byte "@LDammit!",$0A                                           ; BA8D
    .byte $30,$30,$30,$30,$FF,$FF                                   ; BA97
MsgTable_1:
    .word Msg_1_00, Msg_1_01, Msg_1_02, Msg_1_03                    ; BA9D
    .word Msg_1_04, Msg_1_05, Msg_1_06, Msg_1_07                    ; BAA5
    .word Msg_1_08, Msg_1_09, Msg_1_0A, Msg_1_0B                    ; BAAD
    .word Msg_1_0C, Msg_1_0D, Msg_1_0E, Msg_1_0F                    ; BAB5
    .word Msg_1_10, Msg_1_11, Msg_1_12, Msg_1_13                    ; BABD
    .word Msg_1_14, Msg_1_15, Msg_1_16, Msg_1_17                    ; BAC5
    .word Msg_1_18, Msg_1_19, Msg_1_1A, Msg_1_1B                    ; BACD
    .word Msg_1_1C, Msg_1_1D, Msg_1_1E, Msg_1_1F                    ; BAD5
    .word Msg_1_20, Msg_1_21, Msg_1_22, Msg_1_23                    ; BADD
    .word Msg_1_24, Msg_1_25, Msg_1_26, Msg_1_27                    ; BAE5
    .word Msg_1_28, Msg_1_29, Msg_1_2A, Msg_1_2B                    ; BAED
    .word Msg_1_2C, Msg_1_2D, Msg_1_2E, Msg_1_2F                    ; BAF5
    .word Msg_1_30, Msg_1_31, Msg_1_32, Msg_1_33                    ; BAFD
    .word Msg_1_34, Msg_1_35, Msg_1_36, Msg_1_37                    ; BB05
    .word Msg_1_38, Msg_1_39, Msg_1_3A, Msg_1_3B                    ; BB0D
    .word Msg_1_3C, Msg_1_3D, Msg_1_3E, Msg_1_3F                    ; BB15
    .word Msg_1_40, Msg_1_41, Msg_1_42, Msg_1_43                    ; BB1D
    .word Msg_1_44, Msg_1_45, Msg_1_46, Msg_1_47                    ; BB25
    .word Msg_1_48, Msg_1_49, Msg_1_4A, Msg_1_4B                    ; BB2D
    .word Msg_1_4C, Msg_1_4D, Msg_1_4E, Msg_1_4F                    ; BB35
    .word Msg_1_50, Msg_1_51, Msg_1_52, Msg_1_53                    ; BB3D
    .word Msg_1_54, Msg_1_55, Msg_1_56, Msg_1_57                    ; BB45
    .word Msg_1_58, Msg_1_59, Msg_1_5A, Msg_1_5B                    ; BB4D
    .word Msg_1_5C, Msg_1_5D, Msg_1_5E, Msg_1_5F                    ; BB55
    .word Msg_1_60, Msg_1_61, Msg_1_62, Msg_1_63                    ; BB5D
    .word Msg_1_64, Msg_1_65, Msg_1_66, Msg_1_67                    ; BB65
    .word Msg_1_68, Msg_1_69, Msg_1_6A, Msg_1_6B                    ; BB6D
    .word Msg_1_6C, Msg_1_6D, Msg_1_6E, Msg_1_6F                    ; BB75
    .word Msg_1_70, Msg_1_71, Msg_1_72, Msg_1_73                    ; BB7D
    .word Msg_1_74, $0000, $0000, Msg_1_77                          ; BB85
    .word Msg_1_78, Msg_1_79, Msg_1_7A, Msg_1_7B                    ; BB8D
    .word Msg_1_7C, Msg_1_7D, Msg_1_7E, Msg_1_7F                    ; BB95
    .word Msg_1_80, Msg_1_81, Msg_1_82, Msg_1_83                    ; BB9D
    .word Msg_1_84, Msg_1_85, Msg_1_86, Msg_1_87                    ; BBA5
    .word Msg_1_88, Msg_1_89, Msg_1_8A, Msg_1_8B                    ; BBAD
    .word Msg_1_8C, Msg_1_8D, Msg_1_8E, Msg_1_8F                    ; BBB5
    .word Msg_1_90, Msg_1_91, Msg_1_92, Msg_1_93                    ; BBBD
    .word Msg_1_94, Msg_1_95, Msg_1_96, Msg_1_97                    ; BBC5
    .word Msg_1_98, Msg_1_99, Msg_1_9A, Msg_1_9B                    ; BBCD
    .word Msg_1_9C, Msg_1_9D, Msg_1_9E, Msg_1_9F                    ; BBD5
    .word Msg_1_A0, Msg_1_A1, Msg_1_A2, Msg_1_A3                    ; BBDD
    .word Msg_1_A4, Msg_1_A5, Msg_1_A6, Msg_1_A7                    ; BBE5
    .word Msg_1_A8, Msg_1_A9, Msg_1_AA, Msg_1_AB                    ; BBED
    .word Msg_1_AC, Msg_1_AD, Msg_1_AE, Msg_1_AF                    ; BBF5
    .word Msg_1_B0, Msg_1_B1, Msg_1_B2, Msg_1_B3                    ; BBFD
    .word Msg_1_B4, Msg_1_B5, Msg_1_B6, Msg_1_B7                    ; BC05
    .word Msg_1_B8, Msg_1_B9, Msg_1_BA, Msg_1_BB                    ; BC0D
    .word Msg_1_BC, Msg_1_BD, Msg_1_BE, Msg_1_BF                    ; BC15
    .word Msg_1_C0, Msg_1_C1, Msg_1_C2, Msg_1_C3                    ; BC1D
    .word Msg_1_C4, Msg_1_C5, Msg_1_C6, Msg_1_C7                    ; BC25
    .word Msg_1_C8, Msg_1_C9, Msg_1_CA, Msg_1_CB                    ; BC2D
    .word Msg_1_CC, Msg_1_CD, Msg_1_CE, Msg_1_CF                    ; BC35
    .word Msg_1_D0, Msg_1_D1, Msg_1_D2, Msg_1_D3                    ; BC3D
    .word Msg_1_D4, Msg_1_D5, Msg_1_D6, Msg_1_D7                    ; BC45
    .word Msg_1_D8, Msg_1_D9, Msg_1_DA, Msg_1_DB                    ; BC4D
    .word Msg_1_DC, Msg_1_DD, Msg_1_DE, Msg_1_DF                    ; BC55
    .word Msg_1_E0, Msg_1_E1, Msg_1_E2, Msg_1_E3                    ; BC5D
    .word Msg_1_E4, Msg_1_E5, Msg_1_E6, Msg_1_E7                    ; BC65
    .word Msg_1_E8, Msg_1_E9, Msg_1_EA, Msg_1_EB                    ; BC6D
    .word Msg_1_EC, Msg_1_ED, Msg_1_EE, Msg_1_EF                    ; BC75
    .word Msg_1_F0, Msg_1_F1, Msg_1_F2, Msg_1_F3                    ; BC7D
    .word Msg_1_F4, Msg_1_F5, Msg_1_F6, Msg_1_F7                    ; BC85
    .word Msg_1_F8, Msg_1_F9, Msg_1_FA, Msg_1_D6                    ; BC8D
    .word Msg_1_DB, Msg_1_FD, Msg_1_FE, $3030                       ; BC95
    .byte $30,$30,$30,$30,$30,$30,$30,$0A                           ; BC9D
Msg_1_01:
    .byte "@2Hey you 2!There\"                                      ; BCA5
    .byte "ain't no time for\"                                      ; BCB7
    .byte "that!",$0A                                               ; BCC9
Msg_1_02:
    .byte "@3Yeah!I've made up\"                                    ; BCCF
    .byte "my mind.Watch\"                                          ; BCE3
    .byte "closely.I'm gonna\"                                      ; BCF1
    .byte "jump!",$0A                                               ; BD03
Msg_1_03:
    .byte "@1You don't care if Igo first?",$0A                      ; BD09
Msg_1_04:
    .byte "@2A leader always\"                                      ; BD28
    .byte "stays till the end.Don't worry 'bout\"                   ; BD3A
    .byte "me,just go!",$0A                                         ; BD5F
Msg_1_05:
    .byte "@2Later!You take careof the rest!",$0A                   ; BD6B
Msg_1_06:
    .byte "@2Good,so far\"                                          ; BD8D
    .byte "everything's going\"                                     ; BD9B
    .byte "as planned.Better\"                                      ; BDAE
    .byte "not let your guard\"                                     ; BDC0
    .byte "down till we get tothe Sec.5 reactor.\"                  ; BDD3
    .byte "Biggs,Wedge,and\"                                        ; BDF9
    .byte "Jessie got\"                                             ; BE09
    .byte "everything ready\"                                       ; BE14
    .byte "for us.So MOVE it.\"                                     ; BE25
    .byte "Well,the reactor's\"                                     ; BE38
    .byte "just down this\"                                         ; BE4B
    .byte "tunnel!",$0A                                             ; BE5A
Msg_1_07:
    .byte "@1Those light beams\"                                    ; BE62
    .byte "are the Shinra's\"                                       ; BE76
    .byte "security sensors.Wecan't go any\"                        ; BE87
    .byte "further.",$0A                                            ; BEA7
Msg_1_08:
    .byte "@2That's one damn\"                                      ; BEB0
    .byte "tiny hole.You\"                                          ; BEC2
    .byte "tellin' me to\"                                          ; BED0
    .byte "squeeze into that\"                                      ; BEDE
    .byte "to get under the\"                                       ; BEF0
    .byte "Plate?No way!Yo,\"                                       ; BF01
    .byte "Cloud,what're we\"                                       ; BF12
    .byte "gonna do?",$0A                                           ; BF23
Msg_1_09:
    .byte "@1Look inside.",$0A                                      ; BF2D
Msg_1_0A:
    .byte "@3There seems to be\"                                    ; BF3C
    .byte "nothing that'll getus stuck in this\"                    ; BF50
    .byte "duct.",$0A                                               ; BF74
Msg_1_0B:
    .byte "@1Looks like we don'thave any other\"                    ; BF7A
    .byte "choice but to go\"                                       ; BF9E
    .byte "down.",$0A                                               ; BFAF
    .byte $30,$30,$30,$30,$30,$30,$30,$30,$30,$30,$30               ; BFB5
Msg_1_0C:
    .byte "@2Don't be wastin'\"                                     ; BFC0
    .byte "time.Never know\"                                        ; BFD3
    .byte "when the Shinra'll\"                                     ; BFE3
    .byte "find us.Cloud,you\"                                      ; BFF6
    .byte "jes' gotta go.",$0A                                      ; C008
Msg_1_0D:
    .byte "@:Cloud,this way.The\"                                   ; C017
    .byte "reactor's up this\"                                      ; C02C
    .byte "ladder.",$0A                                             ; C03E
Msg_1_0E:
    .byte "@9I'm sorry.The ID\"                                     ; C046
    .byte "scan problem on thetrain was all my\"                    ; C059
    .byte "fault.I made your\"                                      ; C07D
    .byte "ID card special__Sothat's why it\"                       ; C08F
    .byte "happened.I put my\"                                      ; C0B0
    .byte "heart into making\"                                      ; C0C2
    .byte "it.But I failed.",$0A                                    ; C0D4
Msg_1_0F:
    .byte "@9Next time,I'll giveyou something more\"                ; C0E5
    .byte "decent.I'll be backat the hideout in\"                   ; C10D
    .byte "the research room\"                                      ; C132
    .byte "workin' on it.",$0A                                      ; C144
Msg_1_10:
    .byte "@8We're gonna pull\"                                     ; C153
    .byte "out now.We'll meet\"                                     ; C166
    .byte "up at the hideout.\"                                     ; C179
    .byte "Cloud,we're\"                                            ; C18C
    .byte "countin' on you to\"                                     ; C198
    .byte "blow the reactor!",$0A                                   ; C1AB
Msg_1_11:
    .byte "@2How did Jessie tellus to open the\"                    ; C1BD
    .byte "gate?",$0A                                               ; C1E1
Msg_1_00:
    .byte "@3Because__",$0A                                         ; C1E7
    .byte $30,$30,$30,$30,$30,$30,$30,$30,$30,$0A                   ; C1F3
Msg_1_13:
    .byte "@2Damn man,get a holdof yourself!",$0A                   ; C1FD
Msg_1_14:
    .byte "@3You all right?",$0A                                    ; C21F
Msg_1_15:
    .byte "@1__Tifa.",$0A                                           ; C230
Msg_1_16:
    .byte "@3Mmm?",$0A                                              ; C23A
Msg_1_17:
    .byte "@1No__forget__Come\"                                     ; C241
    .byte "on,let's hurry!",$0A                                     ; C254
Msg_1_18:
    .byte "@2Easy getaway,huh?",$0A                                 ; C264
Msg_1_19:
    .byte "@3Let's just hurry!",$0A                                 ; C278
Msg_1_1A:
    .byte "@2This way!",$0A                                         ; C28C
Msg_1_1B:
    .byte "@2Shinra soldiers!?\"                                    ; C298
    .byte "SHIT!What the\"                                          ; C2AC
    .byte "hell's goin' on?",$0A                                    ; C2BA
Msg_1_1C:
    .byte "@1A trap__",$0A                                          ; C2CB
Msg_1_1D:
    .byte "@2Pres.Shinra?",$0A                                      ; C2D6
Msg_1_1E:
    .byte "@3Why is the\"                                           ; C2E5
    .byte "President here?",$0A                                     ; C2F2
Msg_1_1F:
    .byte "@=Pres.Shinra:Hmm__Soyou all must be\"                   ; C302
    .byte "that__what was it?",$0A                                  ; C327
Msg_1_20:
    .byte "@2AVALANCHE!And don'tya forget it!And\"                  ; C33A
    .byte "you're Pres.Shinra,huh?",$0A                             ; C360
Msg_1_21:
    .byte "@1Long time no see,\"                                    ; C378
    .byte "President",$0A                                           ; C38C
Msg_1_22:
    .byte "@=__Long time no see?Oh__you.You're the\"                ; C396
    .byte "one who quit\"                                           ; C3BE
    .byte "SOLDIER and joined\"                                     ; C3CB
    .byte "AVALANCHE.I knew\"                                       ; C3DE
    .byte "you were exposed toMako,from the glow\"                  ; C3EF
    .byte "in your eyes__Tell\"                                     ; C415
    .byte "me,traitor__what\"                                       ; C428
    .byte "was your name?",$0A                                      ; C439
Msg_1_23:
    .byte "@1Cloud.",$0A                                            ; C448
Msg_1_24:
    .byte "@=Forgive me for\"                                       ; C451
    .byte "asking,but I can't\"                                     ; C462
    .byte "be expected to\"                                         ; C475
    .byte "remember each\"                                          ; C484
    .byte "person's name.\"                                         ; C492
    .byte "Unless you become\"                                      ; C4A1
    .byte "another Sephiroth.\"                                     ; C4B3
    .byte "Yes,Sephiroth__He\"                                      ; C4C6
    .byte "was brilliant.\"                                         ; C4D8
    .byte "Perhaps too\"                                            ; C4E7
    .byte "brilliant__",$0A                                         ; C4F3
Msg_1_25:
    .byte "@1Sephiroth_?",$0A                                       ; C4FF
Msg_1_26:
    .byte "@2Don't give a damn\"                                    ; C50D
    .byte "'bout none of that!This place's goin'\"                  ; C521
    .byte "up with a big BANG\"                                     ; C547
    .byte "soon!Serves y'all\"                                      ; C55A
    .byte "right!",$0A                                              ; C56C
Msg_1_27:
    .byte "@=And such a waste ofgood fireworks,justto get r"        ; C573
    .byte "id of\"                                                  ; C5A3
    .byte "vermin like you__",$0A                                   ; C5A9
Msg_1_28:
    .byte "@2VERMIN?That's all\"                                    ; C5BB
    .byte "you can say__\"                                          ; C5CF
    .byte "VERMIN!Y'all\"                                           ; C5DD
    .byte "Shinra're the\"                                          ; C5EA
    .byte "VERMIN,killing the\"                                     ; C5F8
    .byte "planet!And that\"                                        ; C60B
    .byte "makes you King\"                                         ; C61B
    .byte "VERMIN!So shu'up\"                                       ; C62A
    .byte "jackass!",$0A                                            ; C63B
Msg_1_29:
    .byte "@=__You are beginningto bore me.I'm a\"                  ; C644
    .byte "very busy man,so ifyou'll excuse me__Ihave a din"        ; C66A
    .byte "ner I\"                                                  ; C69A
    .byte "must attend.",$0A                                        ; C6A0
Msg_1_2A:
    .byte "@2Dinner!?Don't gimmethat!I ain't even\"                 ; C6AD
    .byte "started wit' you\"                                       ; C6D4
    .byte "yet!",$0A                                                ; C6E5
Msg_1_2B:
    .byte "@=But,I've made\"                                        ; C6EA
    .byte "arrangements for a\"                                     ; C6FA
    .byte "playmate for you\"                                       ; C70D
    .byte "all.",$0A                                                ; C71E
Msg_1_2C:
    .byte "@3!?What's that\"                                        ; C723
    .byte "noise?",$0A                                              ; C733
Msg_1_2D:
    .byte "@2The hell is this!?",$0A                                ; C73A
Msg_1_2E:
    .byte "@=Meet Airbuster,a\"                                     ; C74F
    .byte "techno-soldier.Our\"                                     ; C762
    .byte "Weapon Development\"                                     ; C775
    .byte "Dept created him.\"                                      ; C788
    .byte "I'm sure the data\"                                      ; C79A
    .byte "he'll extract from\"                                     ; C7AC
    .byte "your dead bodies\"                                       ; C7BF
    .byte "will be of great\"                                       ; C7D0
    .byte "use to us in futureexperiments.",$0A                     ; C7E1
Msg_1_2F:
    .byte "@1__Techno-soldier?",$0A                                 ; C801
Msg_1_30:
    .byte "@=Now then,if you'll\"                                   ; C815
    .byte "excuse me.",$0A                                          ; C82A
Msg_1_31:
    .byte "@1Wait,President!",$0A                                   ; C835
Msg_1_32:
    .byte "@2Yo,Cloud!We've\"                                       ; C847
    .byte "gotta do somethin'\"                                     ; C858
    .byte "about him!",$0A                                          ; C86B
Msg_1_33:
    .byte "@3Help,Cloud!THIS__isfrom SOLDIER?",$0A                  ; C876
Msg_1_34:
    .byte "@1No way!It's just a\"                                   ; C899
    .byte "machine!",$0A                                            ; C8AE
Msg_1_35:
    .byte "@2I don't care what\"                                    ; C8B7
    .byte "it is!I'm gonna\"                                        ; C8CB
    .byte "bust him up!",$0A                                        ; C8DB
Msg_1_36:
    .byte "@2It's gonna blow!\"                                     ; C8E8
    .byte "Let's go,Tifa!",$0A                                      ; C8FB
Msg_1_37:
    .byte "@3Barret!Can't you dosomething?",$0A                     ; C90A
Msg_1_38:
    .byte "@2Not a damn thing.",$0A                                 ; C92A
Msg_1_39:
    .byte "@3Cloud!Please don't\"                                   ; C93E
    .byte "die!You can't die!\"                                     ; C953
    .byte "There's still so\"                                       ; C966
    .byte "much I want to tellyou!",$0A                             ; C977
Msg_1_3A:
    .byte "@1I know,Tifa__",$0A                                     ; C98F
Msg_1_3B:
    .byte "@2Hey,you gonna be\"                                     ; C99F
    .byte "awright?",$0A                                            ; C9B2
Msg_1_3C:
    .byte "@1__You worry about\"                                    ; C9BB
    .byte "yourselves!I'm all\"                                     ; C9CF
    .byte "right,but take careof Tifa!",$0A                         ; C9E2
Msg_1_3D:
    .byte "@2__Alright.Sorry\"                                      ; C9FE
    .byte "'bout all this.",$0A                                     ; CA10
Msg_1_3E:
    .byte "@1Stop talkin' like\"                                    ; CA20
    .byte "this is the end!",$0A                                    ; CA34
Msg_1_3F:
    .byte "@2Alright,then,later.",$0A                               ; CA45
Msg_1_12:
    .byte "@3We should be able\"                                    ; CA5B
    .byte "to enter the codes she gave us into\"                    ; CA6F
    .byte "the 6 main computerterminals.",$0A                       ; CA93
    .byte $30,$30                                                   ; CAB1
Msg_1_40:
    .byte "You all right?\"                                         ; CAB3
    .byte "__Can you hear me?",$00                                  ; CAC2
Msg_1_41:
    .byte "@1__Yeah__",$00                                          ; CAD5
    .byte $30,$30,$30,$30,$30,$30,$30,$30,$30,$30,$30               ; CAE0
Msg_1_42:
    .byte "Back then__You\"                                         ; CAEB
    .byte "could get by with\"                                      ; CAFA
    .byte "just skinned\"                                           ; CB0C
    .byte "knees__",$00                                             ; CB19
Msg_1_43:
    .byte "@1What do you mean by",$22,"back then",$22,"?",$00       ; CB21
Msg_1_44:
    .byte "What about now?Can\"                                     ; CB43
    .byte "you get up?",$00                                         ; CB56
Msg_1_45:
    .byte "@1__What do you mean\"                                   ; CB62
    .byte "by ",$22,"that time",$22,"?__\"                          ; CB77
    .byte "What about now?",$0A                                     ; CB89
Msg_1_46:
    .byte "Don't worry about\"                                      ; CB99
    .byte "me.You just worry\"                                      ; CBAB
    .byte "about yourself now.",$0A                                 ; CBBD
Msg_1_47:
    .byte "@1__I'll give it a\"                                     ; CBD1
    .byte "try.",$0A                                                ; CBE4
Msg_1_48:
    .byte "@4Oh! He moved!",$0A                                     ; CBE9
Msg_1_49:
    .byte "__How about that?\"                                      ; CBF9
    .byte "Take it slow now.\"                                      ; CC0B
    .byte "Little by little__",$0A                                  ; CC1D
Msg_1_4A:
    .byte "@4Hello, hello?",$0A                                     ; CC30
Msg_1_4B:
    .byte "@1___I know.",$0A                                        ; CC40
Msg_1_4C:
    .byte "@1Hey__who are\"                                         ; CC4D
    .byte "you?",$0A                                                ; CC5C
Msg_1_4D:
    .byte "@4Hello, hello!",$0A                                     ; CC61
Msg_1_4E:
    .byte "@4You okay?This is a\"                                   ; CC71
    .byte "church in the Sec.5slums.You suddenly\"                  ; CC86
    .byte "fell on top of me.\"                                     ; CCAC
    .byte "You really gave me\"                                     ; CCBF
    .byte "quite a scare.",$0A                                      ; CCD2
Msg_1_4F:
    .byte "@1__I came crashing\"                                    ; CCE1
    .byte "down?",$0A                                               ; CCF5
Msg_1_50:
    .byte "@4The roof and the\"                                     ; CCFB
    .byte "flower bed must\"                                        ; CD0E
    .byte "have broken your\"                                       ; CD1E
    .byte "fall.You're lucky.",$0A                                  ; CD2F
Msg_1_51:
    .byte "@1Flower bed__is thisyours?Sorry about\"                 ; CD42
    .byte "that.",$0A                                               ; CD69
Msg_1_52:
    .byte "@4That's all right.\"                                    ; CD6F
    .byte "The flowers here\"                                       ; CD83
    .byte "are quite resilientbecause this is a\"                   ; CD94
    .byte "sacred place.They\"                                      ; CDB9
    .byte "say you can't grow\"                                     ; CDCB
    .byte "grass and flowers\"                                      ; CDDE
    .byte "in Midgar.But for\"                                      ; CDF0
    .byte "some reason,the\"                                        ; CE02
    .byte "flowers have no\"                                        ; CE12
    .byte "trouble blooming\"                                       ; CE22
    .byte "here.I love it\"                                         ; CE33
    .byte "here__So,we meet\"                                       ; CE42
    .byte "again.Don't you\"                                        ; CE53
    .byte "remember me?",$0A                                        ; CE63
Msg_1_53:
    .byte "@1Yeah,I remember\"                                      ; CE70
    .byte "you,you were\"                                           ; CE82
    .byte "selling flowers.",$0A                                    ; CE8F
Msg_1_54:
    .byte "@4Oh,I'm so happy!\"                                     ; CEA0
    .byte "Thanks for buying\"                                      ; CEB3
    .byte "my flowers.Say,do\"                                      ; CEC5
    .byte "you have any\"                                           ; CED7
    .byte "materia?",$0A                                            ; CEE4
Msg_1_55:
    .byte "@1Yes,some.Nowadays\"                                    ; CEED
    .byte "you can find\"                                           ; CF01
    .byte "materia anywhere.",$0A                                   ; CF0E
Msg_1_56:
    .byte "@4But mine is\"                                          ; CF20
    .byte "special.It's good\"                                      ; CF2E
    .byte "for absolutely\"                                         ; CF40
    .byte "nothing.",$0A                                            ; CF4F
Msg_1_57:
    .byte "@1__Good for nothing?You probably just\"                 ; CF58
    .byte "don't know how to\"                                      ; CF7F
    .byte "use it.",$0A                                             ; CF91
Msg_1_58:
    .byte "@4No,I do__it just\"                                     ; CF99
    .byte "doesn't do\"                                             ; CFAC
    .byte "anything.I feel\"                                        ; CFB7
    .byte "safe just having\"                                       ; CFC7
    .byte "it.It was my\"                                           ; CFD8
    .byte "mother's__Say,I\"                                        ; CFE5
    .byte "feel like talking.\"                                     ; CFF5
    .byte "Do you feel up to\"                                      ; D008
    .byte "it?",$0A                                                 ; D01A
Msg_1_59:
    .byte "@1I don't mind",$0A                                      ; D01E
Msg_1_5A:
    .byte "@4Just a little\"                                        ; D02D
    .byte "longer.Oh!Now that\"                                     ; D03D
    .byte "you mention it__We\"                                     ; D050
    .byte "don't know each\"                                        ; D063
    .byte "other's names,do\"                                       ; D073
    .byte "we?I'm Aeris,the\"                                       ; D084
    .byte "flower girl.Nice tomeet you.",$0A                        ; D095
Msg_1_5B:
    .byte "@1The name's Cloud.\"                                    ; D0B2
    .byte "Me__I do a little\"                                      ; D0C6
    .byte "bit of everything.",$0A                                  ; D0D8
Msg_1_5C:
    .byte "@4Aeris:Oh__a jack ofall trades.",$0A                    ; D0EB
Msg_1_5D:
    .byte "@1Yeah,I do\"                                            ; D10C
    .byte "whatever's needed.\"                                     ; D118
    .byte "What's so funny?\"                                       ; D12B
    .byte "What are you\"                                           ; D13C
    .byte "laughing at?",$0A                                        ; D149
Msg_1_5E:
    .byte "@4Sorry__I just__",$0A                                   ; D156
Msg_1_5F:
    .byte "@4Sorry,bad timing onmy part.",$0A                       ; D168
Msg_1_60:
    .byte "@4Cloud!Don't let it\"                                   ; D186
    .byte "get to you!",$0A                                         ; D19B
Msg_1_61:
    .byte "@4Say,Cloud.Have you\"                                   ; D1A7
    .byte "ever been a\"                                            ; D1BC
    .byte "bodyguard?You DO doeverything,right?",$0A                ; D1C8
Msg_1_62:
    .byte "@1Yeah,that's right.",$0A                                ; D1ED
Msg_1_63:
    .byte "@4Then,get me out of\"                                   ; D202
    .byte "here.Take me home.",$0A                                  ; D217
Msg_1_64:
    .byte "@1OK,I'll do it__but\"                                   ; D22A
    .byte "it'll cost you.",$0A                                     ; D23F
Msg_1_65:
    .byte "@4Well then,let's\"                                      ; D24F
    .byte "see__How about if Igo out with you\"                     ; D261
    .byte "once?",$0A                                               ; D284
    .byte $20,$20                                                   ; D28A
Msg_1_66:
    .byte "Aeris joins you.",$0A                                    ; D28C
Msg_1_67:
    .byte "@1I don't know who\"                                     ; D29D
    .byte "you are,but__",$0A                                       ; D2B0
Msg_1_68:
    .byte "@DYou don't know me?\"                                   ; D2BE
    .byte "__I know you",$0A                                        ; D2D3
Msg_1_69:
    .byte "@1Oh yeah__I know\"                                      ; D2E0
    .byte "you.That uniform__",$0A                                  ; D2F2
Msg_1_6A:
    .byte "@LHey,sis,\"                                             ; D305
    .byte "this one's a littleweird.",$0A                           ; D310
Msg_1_6B:
    .byte "@1Shut up!You Shinra\"                                   ; D32A
    .byte "spy!",$0A                                                ; D33F
Msg_1_6C:
    .byte "@LReno!Want\"                                            ; D344
    .byte "him taken out?",$0A                                      ; D350
Msg_1_6D:
    .byte "@DReno:I haven't\"                                       ; D35F
    .byte "decided yet.",$0A                                        ; D370
Msg_1_6E:
    .byte "@4Don't fight here!\"                                    ; D37D
    .byte "You'll ruin the\"                                        ; D391
    .byte "flowers!",$0A                                            ; D3A1
Msg_1_6F:
    .byte "@DThey were__Mako\"                                      ; D3AA
    .byte "eyes.Yeah,all\"                                          ; D3BC
    .byte "right.Back to work.Oh!And dont step onthe flower"        ; D3CA
    .byte "s___",$0A                                                ; D3FA
Msg_1_70:
    .byte "@LHey Reno,you just\"                                    ; D3FF
    .byte "stepped on them!",$0A                                    ; D413
Msg_1_71:
    .byte "@LThey're all ruined!",$0A                               ; D424
Msg_1_72:
    .byte "@LYou're gonna catch\"                                   ; D43A
    .byte "holy hell!",$0A                                          ; D44F
    .byte $30,$30,$30,$30,$30,$30,$30,$30,$40,$31,$4C,$6F,$6F,$6B,$73,$20; D45A
    .byte $6C,$69,$6B,$65,$5C,$74,$68,$65,$79,$20,$61,$72,$65,$6E,$27,$74; D46A
    .byte $20,$67,$6F,$69,$6E,$67,$5C,$74,$6F,$20,$6C,$65,$74,$20,$75,$73; D47A
    .byte $20,$67,$6F,$2E,$0A                                       ; D48A
Msg_1_73:
    .byte "@4What should we do?",$0A                                ; D48F
Msg_1_74:
    .byte "@1Well we can't let\"                                    ; D4A4
    .byte "them catch us,can\"                                      ; D4B8
    .byte "we?Then,there's\"                                        ; D4CA
    .byte "only one thing\"                                         ; D4DA
    .byte "left.",$0A                                               ; D4E9
Msg_1_77:
    .byte "@1Damn!",$0A                                             ; D4EF
Msg_1_78:
    .byte "@4Thanks,Cloud.",$0A                                     ; D4F7
Msg_1_79:
    .byte "@4Let's go,Bodyguard!",$0A                               ; D507
Msg_1_7A:
    .byte "@1OK.",$0A                                               ; D51D
Msg_1_7B:
    .byte "@4Ha,ha__They're\"                                       ; D523
    .byte "looking for me\"                                         ; D534
    .byte "again.",$0A                                              ; D543
Msg_1_7C:
    .byte "@1You mean it's not\"                                    ; D54A
    .byte "the first time\"                                         ; D55E
    .byte "they've been after\"                                     ; D56D
    .byte "you?",$0A                                                ; D580
Msg_1_7D:
    .byte "@4__no.",$0A                                             ; D585
Msg_1_7E:
    .byte "@1They're the Turks.",$0A                                ; D58D
Msg_1_7F:
    .byte "@4Hmm__",$0A                                             ; D5A2
Msg_1_80:
    .byte "@1The Turks are an\"                                     ; D5AA
    .byte "organization in\"                                        ; D5BD
    .byte "Shinra.They scout\"                                      ; D5CD
    .byte "for possible\"                                           ; D5DF
    .byte "candidates for\"                                         ; D5EC
    .byte "SOLDIER.",$0A                                            ; D5FB
Msg_1_81:
    .byte "@4This violently?I\"                                     ; D604
    .byte "thought they were\"                                      ; D617
    .byte "kidnapping someone.",$0A                                 ; D629
Msg_1_82:
    .byte "@1They're also\"                                         ; D63D
    .byte "involved in a lot\"                                      ; D64C
    .byte "of dirty stuff on\"                                      ; D65E
    .byte "the side.Spying,\"                                       ; D670
    .byte "murder__you know.",$0A                                   ; D681
Msg_1_83:
    .byte "@4They look like it.",$0A                                ; D693
Msg_1_84:
    .byte "@1But,why're they\"                                      ; D6A8
    .byte "after you?There\"                                        ; D6BA
    .byte "must be a reason,\"                                      ; D6CA
    .byte "right?",$0A                                              ; D6DC
Msg_1_85:
    .byte "@4No,not really.I\"                                      ; D6E3
    .byte "think they believe\"                                     ; D6F5
    .byte "I have what it\"                                         ; D708
    .byte "takes to be in\"                                         ; D717
    .byte "SOLDIER!",$0A                                            ; D726
Msg_1_86:
    .byte "@1Maybe you do.You\"                                     ; D72F
    .byte "want to join?",$0A                                       ; D742
Msg_1_87:
    .byte "@4I don't know__But Idon't want to get\"                 ; D750
    .byte "caught by THOSE\"                                        ; D777
    .byte "people!",$0A                                             ; D787
Msg_1_88:
    .byte "@1Lets get going",$0A                                    ; D78F
Msg_1_89:
    .byte "@4Whew! We made it!\"                                    ; D7A0
    .byte "That was close! My house is over here.Let's hurr"        ; D7B4
    .byte "y before\"                                               ; D7E4
    .byte "it gets dark. ",$0A                                      ; D7ED
Msg_1_8A:
    .byte "@4I'm home,mom.",$0A                                     ; D7FC
Msg_1_8B:
    .byte "@4This is Cloud,my\"                                     ; D80C
    .byte "bodyguard.",$0A                                          ; D81F
Msg_1_8C:
    .byte "@NElmyra:Bodyguard_?\"                                   ; D82A
    .byte "You mean you were\"                                      ; D83F
    .byte "followed again!?Areyou all right!?\"                     ; D851
    .byte "You're not hurt,areyou!?",$0A                            ; D874
Msg_1_8D:
    .byte "@4I'm all right.I hadCloud with me.",$0A                 ; D88D
Msg_1_8E:
    .byte "@NThank you,Cloud.",$0A                                  ; D8B1
Msg_1_8F:
    .byte "@4So,what are you\"                                      ; D8C4
    .byte "going to do now?",$0A                                    ; D8D6
Msg_1_90:
    .byte "@1Is Sec.7 far from\"                                    ; D8E7
    .byte "here?I want to go\"                                      ; D8FB
    .byte "to Tifa's bar.",$0A                                      ; D90D
Msg_1_91:
    .byte "@4Is Tifa__a girl?",$0A                                  ; D91C
Msg_1_92:
    .byte "@1Yeah.",$0A                                             ; D92F
Msg_1_93:
    .byte "@4A girl__friend?",$0A                                   ; D937
Msg_1_94:
    .byte "@1Girlfriend!",$0A                                       ; D949
Msg_1_95:
    .byte "@4Hee hee hee__You\"                                     ; D957
    .byte "don't have to get\"                                      ; D96A
    .byte "THAT upset__",$0A                                        ; D97C
Msg_1_96:
    .byte "@4Well,that's__nice.\"                                   ; D989
    .byte "Let's see,Sec.7?\"                                       ; D99E
    .byte "I'll show you the\"                                      ; D9AF
    .byte "way.",$0A                                                ; D9C1
Msg_1_97:
    .byte "@1You gotta be\"                                         ; D9C6
    .byte "kidding.Why do you\"                                     ; D9D5
    .byte "want to put\"                                            ; D9E8
    .byte "yourself in danger\"                                     ; D9F4
    .byte "again?",$0A                                              ; DA07
Msg_1_98:
    .byte "@4I'm used to it.",$0A                                   ; DA0E
Msg_1_99:
    .byte "@1Used to it!?__Well,I don't know__\"                    ; DA20
    .byte "getting help from agirl__",$0A                           ; DA44
Msg_1_9A:
    .byte "@4A girl!What do you\"                                   ; DA5E
    .byte "mean by that!?You\"                                      ; DA73
    .byte "expect me to just\"                                      ; DA85
    .byte "sit by and listen,\"                                     ; DA97
    .byte "after hearing you\"                                      ; DAAA
    .byte "say something like\"                                     ; DABC
    .byte "that!?Mom!I'm\"                                          ; DACF
    .byte "taking Cloud to\"                                        ; DADD
    .byte "Sec.7.I'll be back\"                                     ; DAED
    .byte "in a while.",$0A                                         ; DB00
Msg_1_9B:
    .byte "@NBut dear__I give\"                                     ; DB0C
    .byte "up.You never listenonce you've made upyour mind."        ; DB1F
    .byte "But If\"                                                 ; DB4F
    .byte "you must go,why\"                                        ; DB56
    .byte "don't you go\"                                           ; DB66
    .byte "tomorrow?It's\"                                          ; DB73
    .byte "getting late now.",$0A                                   ; DB81
Msg_1_9C:
    .byte "@4Yeah,you're right,\"                                   ; DB93
    .byte "mom.",$0A                                                ; DBA8
Msg_1_9D:
    .byte "@NAeris,please go andmake the bed.",$0A                  ; DBAD
Msg_1_9E:
    .byte "@NThat glow in your\"                                    ; DBD0
    .byte "eyes__you're from\"                                      ; DBE4
    .byte "SOLDIER,right?",$0A                                      ; DBF6
Msg_1_9F:
    .byte "@1Yeah.Rather I used\"                                   ; DC05
    .byte "to be__",$0A                                             ; DC1A
Msg_1_A0:
    .byte "@N__I don't know how\"                                   ; DC22
    .byte "to say this,but__\"                                      ; DC37
    .byte "Would you please\"                                       ; DC49
    .byte "leave here,tonight?Without telling\"                     ; DC5A
    .byte "Aeris.",$0A                                              ; DC7D
Msg_1_A1:
    .byte "@4You need to go\"                                       ; DC84
    .byte "through Sec.6 to\"                                       ; DC95
    .byte "get to Sec.7.Sec.6\"                                     ; DCA6
    .byte "is a little\"                                            ; DCB9
    .byte "dangerous so you'd\"                                     ; DCC5
    .byte "better get some\"                                        ; DCD8
    .byte "rest tonight.Good\"                                      ; DCE8
    .byte "night.",$0A                                              ; DCFA
    .res 29, $30                                                    ; DD01
Msg_1_A3:
    .byte "@1Sec.7's past Sec.\"                                    ; DD1E
    .byte "6__I should be all\"                                     ; DD32
    .byte "right by myself__",$0A                                   ; DD45
Msg_1_A4:
    .byte "@4Where are you goingso late?",$0A                       ; DD57
Msg_1_A5:
    .byte "@1I__am__",$0A                                           ; DD75
Msg_1_A6:
    .byte "@4You'd better not besneaking out!",$0A                  ; DD7F
Msg_1_A7:
    .byte "TV:And now for the\"                                     ; DDA2
    .byte "news.Due to a\"                                          ; DDB5
    .byte "terrorist attack bythe group named\"                     ; DDC3
    .byte "AVALANCHE,parts of\"                                     ; DDE6
    .byte "Midgar that were\"                                       ; DDF9
    .byte "temporarily out of\"                                     ; DE0A
    .byte "power will be\"                                          ; DE1D
    .byte "restored\"                                               ; DE2B
    .byte "momentarily.\"                                           ; DE34
    .byte "Following Pres.\"                                        ; DE41
    .byte "Shinra's lead,MayorDomino also spoke\"                   ; DE51
    .byte "out public against\"                                     ; DE76
    .byte "AVALANCHE.",$0A                                          ; DE89
Msg_1_A8:
    .byte "@4You're up bright\"                                     ; DE94
    .byte "and early.",$0A                                          ; DEA7
Msg_1_A9:
    .byte "@1How could I ask youto go along when I\"                ; DEB2
    .byte "knew it would be\"                                       ; DEDA
    .byte "dangerous?",$0A                                          ; DEEB
Msg_1_AA:
    .byte "@4Are you done?You\"                                     ; DEF6
    .byte "have to go through\"                                     ; DF09
    .byte "the slum in Sec.6\"                                      ; DF1C
    .byte "to get to Tifa's\"                                       ; DF2E
    .byte "7th Heaven.I'll\"                                        ; DF3F
    .byte "take you there.Comeon!",$0A                              ; DF4F
Msg_1_AB:
    .byte "Aeris joins you.",$0A                                    ; DF66
Msg_1_AC:
    .byte "@4The gate to Sec.7'sin there.",$0A                      ; DF77
Msg_1_AD:
    .byte "@1Thanks.I guess thisis goodbye.You\"                    ; DF96
    .byte "gonna be all right\"                                     ; DFBA
    .byte "going home?",$0A                                         ; DFCD
Msg_1_AE:
    .byte "@4Oh no!",$22,"Whatever\"                                ; DFD9
    .byte "will I do!?",$22,"__isn'tthat what you want\"            ; DFEB
    .byte "me to say?",$0A                                          ; E011
Msg_1_AF:
    .byte "@1I'll take you home.",$0A                               ; E01C
Msg_1_B0:
    .byte "@4Isn't that a littleout of the way?",$0A                ; E032
Msg_1_B1:
    .byte "@1Yeah,I guess so.",$0A                                  ; E057
Msg_1_B2:
    .byte "@4Can we take a\"                                        ; E06A
    .byte "break?",$0A                                              ; E07A
Msg_1_B3:
    .byte "@4I can't believe\"                                      ; E081
    .byte "it's still here.",$0A                                    ; E093
Msg_1_B4:
    .byte "@4Cloud,get over\"                                       ; E0A4
    .byte "here!",$0A                                               ; E0B5
Msg_1_B5:
    .byte "@4What rank were you?",$0A                               ; E0BB
Msg_1_B6:
    .byte "@1Rank?",$0A                                             ; E0D1
Msg_1_B7:
    .byte "@4You know,in\"                                          ; E0D9
    .byte "SOLDIER.",$0A                                            ; E0E7
Msg_1_B8:
    .byte "@1Oh,I was__1st Class",$0A                               ; E0F0
Msg_1_B9:
    .byte "@4Just the same as\"                                     ; E106
    .byte "him.",$0A                                                ; E119
Msg_1_BA:
    .byte "@1The same as who?",$0A                                  ; E11E
Msg_1_BB:
    .byte "@4My first boyfriend.",$0A                               ; E131
Msg_1_BC:
    .byte "@1You were__serious?",$0A                                ; E147
Msg_1_BD:
    .byte "@4No.But I liked him\"                                   ; E15C
    .byte "for a while.",$0A                                        ; E171
Msg_1_BE:
    .byte "@1I probably knew\"                                      ; E17E
    .byte "him.What was his\"                                       ; E190
    .byte "name?",$0A                                               ; E1A1
Msg_1_BF:
    .byte "@4It doesn't really\"                                    ; E1A7
    .byte "matter.",$0A                                             ; E1BB
Msg_1_C0:
    .byte "@1Huh?Hey,back\"                                         ; E1C3
    .byte "there__Tifa!?",$0A                                       ; E1D2
Msg_1_C1:
    .byte "@4That girl was Tifa?Where was she\"                     ; E1E0
    .byte "going?She looked\"                                       ; E203
    .byte "kind of odd__",$0A                                       ; E214
Msg_1_C2:
    .byte "@1Wait!I'll go on\"                                      ; E222
    .byte "alone!You go home!",$0A                                  ; E234
Msg_1_C3:
    .byte "@4You'd let me wanderby myself?",$0A                     ; E247
Msg_1_C4:
    .byte "@1__",$0A                                                ; E267
Msg_1_C5:
    .byte "@4This place is scaryin a lot of ways.\"                 ; E26C
    .byte "Especially for a\"                                       ; E293
    .byte "girl.So we've got\"                                      ; E2A4
    .byte "to find Tifa fast!",$0A                                  ; E2B6
Msg_1_C6:
    .byte "Hey boy!You shore\"                                      ; E2C9
    .byte "got a good lookin'\"                                     ; E2DB
    .byte "heifer there!Take\"                                      ; E2EE
    .byte "her to Don's place,and you'll make a\"                   ; E300
    .byte "mint.",$0A                                               ; E325
Msg_1_C7:
    .byte "Whoa!Why don't you\"                                     ; E32B
    .byte "say something,if\"                                       ; E33E
    .byte "you're standing\"                                        ; E34F
    .byte "there?",$0A                                              ; E35F
Msg_1_C8:
    .byte "It's thanks to the\"                                     ; E366
    .byte "Don that we can eatlike this.",$0A                       ; E379
Msg_1_C9:
    .byte "Umf__grunt__smack__Don't sneak up on\"                   ; E397
    .byte "me like that!",$0A                                       ; E3BC
Msg_1_CA:
    .byte "It's a little earlyto start eating.\"                    ; E3CA
    .byte "Come back in a bit.",$0A                                 ; E3EE
Msg_1_CB:
    .byte "Don't push!\"                                            ; E402
    .byte "Hooligan!",$0A                                           ; E40E
Msg_1_CC:
    .byte "All this trash.\"                                        ; E418
    .byte "Can't we do\"                                            ; E428
    .byte "anything with it?",$0A                                   ; E434
Msg_1_CD:
    .byte "All this,belongs tothe owner of the\"                    ; E446
    .byte "Weapons Shop.He\"                                        ; E46A
    .byte "keeps picking\"                                          ; E47A
    .byte "things up and\"                                          ; E488
    .byte "saving them here.",$0A                                   ; E496
Msg_1_CE:
    .byte "Oh,you mean the\"                                        ; E4A8
    .byte "owner who even has\"                                     ; E4B8
    .byte "a tank in his shop.",$0A                                 ; E4CB
Msg_1_CF:
    .byte "But no matter how\"                                      ; E4DF
    .byte "you look at it,it'sjust trash__",$0A                     ; E4F1
Msg_1_D0:
    .byte "Join the club.",$0A                                      ; E511
Msg_1_D1:
    .byte "Try it with us.",$0A                                     ; E520
Msg_1_D2:
    .byte "Hey,could you do\"                                       ; E530
    .byte "somethin' for me?\"                                      ; E541
    .byte "Someone's been in\"                                      ; E553
    .byte "there all day and\"                                      ; E565
    .byte "they're not comin'\"                                     ; E577
    .byte "out.I can't hold itanymore!",$0A                         ; E58A
Msg_1_D3:
    .byte "HEY__someone's IN\"                                      ; E5A6
    .byte "here__Don't look!",$0A                                   ; E5B8
Msg_1_D4:
    .byte "@GMan__Should I go__\"                                   ; E5CA
    .byte "or not?I get so\"                                        ; E5DF
    .byte "mental at times\"                                        ; E5EF
    .byte "like this.I'm\"                                          ; E5FF
    .byte "hopeless!Hey!Aren'tyou_?What!You mean,you're__to"        ; E60D
    .byte "o?",$0A                                                  ; E63D
Msg_1_D5:
    .byte "@1Yeah,me too.",$0A                                      ; E640
Msg_1_D6:
    .byte "@GYou're Tifa's\"                                        ; E64F
    .byte "childhood friend,\"                                      ; E65F
    .byte "and you brought a\"                                      ; E671
    .byte "girlfriend to a\"                                        ; E683
    .byte "place like this!?\"                                      ; E693
    .byte "What kind of guy\"                                       ; E6A5
    .byte "are you!",$0A                                            ; E6B6
Msg_1_D7:
    .byte "Welcome!Even\"                                           ; E6BF
    .byte "unpopular dweebs,\"                                      ; E6CC
    .byte "like you may meet\"                                      ; E6DE
    .byte "your destiny here!",$0A                                  ; E6F0
Msg_1_D8:
    .byte "You looking for a\"                                      ; E703
    .byte "girlfriend too?",$0A                                     ; E715
Msg_1_D9:
    .byte "@1You know a girl\"                                      ; E725
    .byte "named Tifa?",$0A                                         ; E737
Msg_1_DA:
    .byte "Hey,you're pretty\"                                      ; E743
    .byte "fast.Tifa's our\"                                        ; E755
    .byte "newest girl.But,\"                                       ; E765
    .byte "unfortunately,she'shaving an interviewright now."        ; E776
    .byte "Here at\"                                                ; E7A6
    .byte "the Honey Bee Inn,\"                                     ; E7AE
    .byte "it's customary for\"                                     ; E7C1
    .byte "all the new girls\"                                      ; E7D4
    .byte "to be taken to Don\"                                     ; E7E6
    .byte "Corneo's mansion.\"                                      ; E7F9
    .byte "Don Corneo's a\"                                         ; E80B
    .byte "famous dilettante.\"                                     ; E81A
    .byte "Now he wants to\"                                        ; E82D
    .byte "settle down and is\"                                     ; E83D
    .byte "in the market for abride.",$0A                           ; E850
Msg_1_DB:
    .byte "The Honey Bee Inn\"                                      ; E86A
    .byte "is a private club.\"                                     ; E87C
    .byte "Only members can goin.Shoo,shoo!",$0A                    ; E88F
Msg_1_DC:
    .byte "@MDoorman:This is themansion of Don\"                    ; E8B0
    .byte "Corneo,the most\"                                        ; E8D4
    .byte "powerful man in\"                                        ; E8E4
    .byte "Wall Market.Look,\"                                      ; E8F4
    .byte "the Don's not into\"                                     ; E906
    .byte "men.So don't let mecatch you around\"                    ; E919
    .byte "here again__Hey,andyou got another\"                     ; E93D
    .byte "cute one with you!",$0A                                  ; E960
Msg_1_DD:
    .byte "@4Hey,this looks likethe Don's mansion.\"                ; E973
    .byte "I'll go take a\"                                         ; E99B
    .byte "look.I'll tell Tifaabout you.",$0A                       ; E9AA
Msg_1_DE:
    .byte "@1No!You can't!",$0A                                     ; E9C8
Msg_1_DF:
    .byte "@4Why?",$0A                                              ; E9D8
Msg_1_E0:
    .byte "@1You DO know__what\"                                    ; E9DF
    .byte "kind of__place thisis,don't you?",$0A                    ; E9F3
Msg_1_E1:
    .byte "@4Then,what am I\"                                       ; EA14
    .byte "supposed to do?You\"                                     ; EA25
    .byte "want to go in with\"                                     ; EA38
    .byte "me?",$0A                                                 ; EA4B
Msg_1_E2:
    .byte "@1Well being a man,\"                                    ; EA4F
    .byte "that'll be pretty\"                                      ; EA63
    .byte "hard.Besides If I\"                                      ; EA75
    .byte "bust in there,it'llcause too much\"                      ; EA87
    .byte "commotion.",$0A                                          ; EAA9
Msg_1_E3:
    .byte "@4Tee hee__",$0A                                         ; EAB4
Msg_1_E4:
    .byte "@1But,I just can't\"                                     ; EAC0
    .byte "let you go in\"                                          ; EAD3
    .byte "alone__Oh,man__1st,we'll need to find\"                  ; EAE1
    .byte "out if Tifa's\"                                          ; EB07
    .byte "alright__What's so\"                                     ; EB15
    .byte "funny,Aeris?",$0A                                        ; EB28
Msg_1_E5:
    .byte "@4Cloud,why don't youdress up like a\"                   ; EB35
    .byte "girl?It's the only\"                                     ; EB5A
    .byte "way.",$0A                                                ; EB6D
Msg_1_E6:
    .byte "@1WHAT!?",$0A                                            ; EB72
Msg_1_E7:
    .byte "@4Just wait.I've got\"                                   ; EB7B
    .byte "a cute friend I\"                                        ; EB90
    .byte "want to bring.",$0A                                      ; EBA0
Msg_1_E8:
    .byte "@1Aeris!I can't__",$0A                                   ; EBAF
Msg_1_E9:
    .byte "@4You ARE worried\"                                      ; EBC1
    .byte "about Tifa,aren't\"                                      ; EBD3
    .byte "you?Then come on,\"                                      ; EBE5
    .byte "hurry!",$0A                                              ; EBF7
Msg_1_EA:
    .byte "@4Excuse me!I'd like\"                                   ; EBFE
    .byte "to get a dress.",$0A                                     ; EC13
Msg_1_EB:
    .byte "Umm,it might take alittle time.Will\"                    ; EC23
    .byte "that be all right?",$0A                                  ; EC47
Msg_1_EC:
    .byte "@4What's the problem?",$0A                               ; EC5A
Msg_1_ED:
    .byte "Well,my father,the\"                                     ; EC70
    .byte "owner,has been in aslump lately.You\"                    ; EC83
    .byte "see,he makes all\"                                       ; ECA7
    .byte "the dresses.",$0A                                        ; ECB8
Msg_1_EE:
    .byte "@4And,where is your\"                                    ; ECC5
    .byte "father?",$0A                                             ; ECD9
Msg_1_EF:
    .byte "He's probably\"                                          ; ECE1
    .byte "plastered at the\"                                       ; ECEF
    .byte "bar.",$0A                                                ; ED00
Msg_1_F0:
    .byte "@4So__You're saying\"                                    ; ED05
    .byte "we can't get a\"                                         ; ED19
    .byte "dress unless we do\"                                     ; ED28
    .byte "something about\"                                        ; ED3B
    .byte "your father?",$0A                                        ; ED4B
Msg_1_F1:
    .byte "Yes.I'm sorry.He's\"                                     ; ED58
    .byte "caused so much\"                                         ; ED6B
    .byte "trouble.You'd help\"                                     ; ED7A
    .byte "me bring him back?",$0A                                  ; ED8D
Msg_1_F2:
    .byte "@4Well,if don't do\"                                     ; EDA0
    .byte "something,we don't\"                                     ; EDB3
    .byte "get a dress,right?",$0A                                  ; EDC6
Msg_1_F3:
    .byte "Really!?Please helpmy crazy old dad.I\"                  ; EDD9
    .byte "just don't know\"                                        ; EDFF
    .byte "what to do\"                                             ; EE0F
    .byte "anymore__",$0A                                           ; EE1A
Msg_1_F4:
    .byte "@4All right,we'll do\"                                   ; EE24
    .byte "something.Let's go,Cloud!",$0A                           ; EE39
Msg_1_F5:
    .byte "@4Excuse us,are you\"                                    ; EE53
    .byte "the father of the\"                                      ; EE67
    .byte "girl at the\"                                            ; EE79
    .byte "Clothing Store?",$0A                                     ; EE85
Msg_1_F6:
    .byte "StoreOwner:I own\"                                       ; EE95
    .byte "the Clothes Shop__\"                                     ; EEA6
    .byte "but I ain't your\"                                       ; EEB9
    .byte "father.",$0A                                             ; EECA
Msg_1_F7:
    .byte "@4I didn't say that__",$0A                               ; EED2
Msg_1_F8:
    .byte "@1Make me some\"                                         ; EEE8
    .byte "clothes.",$0A                                            ; EEF7
Msg_1_F9:
    .byte "I don't make men's\"                                     ; EF00
    .byte "clothes.And I don'tfeel like makin'\"                    ; EF13
    .byte "anything right now.",$0A                                 ; EF37
Msg_1_FA:
    .byte "@4Cloud,you wait overthere for a second.I'll try"        ; EF4B
    .byte " and talk\"                                              ; EF7B
    .byte "to him.Why don't\"                                       ; EF85
    .byte "you go over there\"                                      ; EF96
    .byte "and have something\"                                     ; EFA8
    .byte "to drink.",$0A                                           ; EFBB
Msg_1_FD:
    .byte "@MLook,the Don's not\"                                   ; EFC5
    .byte "into men.",$0A                                           ; EFDA
    .byte $FF,$FF                                                   ; EFE4
MsgTable_2:
    .word Msg_2_00, Msg_2_01, Msg_2_02, Msg_2_03                    ; EFE6
    .word Msg_2_04, Msg_2_05, Msg_2_06, Msg_2_07                    ; EFEE
    .word Msg_2_08, Msg_2_09, Msg_2_0A, Msg_2_0B                    ; EFF6
    .word Msg_2_0C, Msg_2_0D, Msg_2_0E, Msg_2_0F                    ; EFFE
    .word Msg_2_10, Msg_2_11, Msg_2_12, Msg_2_13                    ; F006
    .word Msg_2_14, Msg_2_15, Msg_2_16, Msg_2_17                    ; F00E
    .word Msg_2_18, Msg_2_19, Msg_2_1A, Msg_2_1B                    ; F016
    .word Msg_2_1C, Msg_2_1D, Msg_2_1E, Msg_2_1F                    ; F01E
    .word Msg_2_20, Msg_2_21, Msg_2_22, Msg_2_23                    ; F026
    .word Msg_2_24, Msg_2_25, Msg_2_26, Msg_2_27                    ; F02E
    .word Msg_2_28, Msg_2_29, Msg_2_2A, Msg_2_2B                    ; F036
    .word Msg_2_2C, Msg_2_2D, Msg_2_2E, Msg_2_2F                    ; F03E
    .word Msg_2_30, Msg_2_31, Msg_2_32, Msg_2_33                    ; F046
    .word Msg_2_34, Msg_2_35, Msg_2_36, Msg_2_37                    ; F04E
    .word Msg_2_38, Msg_2_39, Msg_2_3A, Msg_2_3B                    ; F056
    .word Msg_2_3C, Msg_2_3D, Msg_2_3E, Msg_2_3F                    ; F05E
    .word Msg_2_40, Msg_2_41, Msg_2_42, Msg_2_43                    ; F066
Msg_2_00:
    .byte "@4You know,mister.He\"                                   ; F06E
    .byte "always said that\"                                       ; F083
    .byte "just once,he'd liketo dress up as a\"                    ; F094
    .byte "girl.So,That's why\"                                     ; F0B8
    .byte "I wanted a cute\"                                        ; F0CB
    .byte "dress for him__",$0A                                     ; F0DB
Msg_2_01:
    .byte "What?A tough lookinguy like that?",$0A                   ; F0EB
Msg_2_02:
    .byte "@4So,how 'bout it?\"                                     ; F10D
    .byte "Will you make him\"                                      ; F120
    .byte "one?",$0A                                                ; F132
Msg_2_03:
    .byte "__Might be\"                                             ; F137
    .byte "interesting.I was\"                                      ; F142
    .byte "gettin' a little\"                                       ; F154
    .byte "bored just makin'\"                                      ; F165
    .byte "regular clothes.",$0A                                    ; F177
Msg_2_04:
    .byte "@4Then you'll do it\"                                    ; F188
    .byte "for us?",$0A                                             ; F19C
Msg_2_05:
    .byte "Yeah,all right.Whatkind of dress you\"                   ; F1A4
    .byte "want?",$0A                                               ; F1C9
Msg_2_06:
    .byte "@4Something__that\"                                      ; F1CF
    .byte "feels soft.And\"                                         ; F1E1
    .byte "something__that\"                                        ; F1F0
    .byte "shimmers.",$0A                                           ; F200
Msg_2_07:
    .byte "Hmm,got it.Y'know Igot a friend that\"                   ; F20A
    .byte "has the same taste\"                                     ; F22F
    .byte "as him.I'll go talkto him.",$0A                          ; F242
Msg_2_08:
    .byte "Oh,you're here.It'sready.Go try it on.",$0A              ; F25D
Msg_2_09:
    .byte "@1How__do you put\"                                      ; F284
    .byte "this thing on?",$0A                                      ; F296
Msg_2_0A:
    .byte "@4Aren't you going tochange?",$0A                        ; F2A5
Msg_2_0B:
    .byte "@1Okay__I'm ready.",$0A                                  ; F2C2
Msg_2_0C:
    .byte "Hmm,not bad.This\"                                       ; F2D5
    .byte "may be a new\"                                           ; F2E6
    .byte "business for me.",$0A                                    ; F2F3
Msg_2_0D:
    .byte "Yeah,you're right.\"                                     ; F304
    .byte "Should we try it?",$0A                                   ; F317
Msg_2_0E:
    .byte "Thanks for showing\"                                     ; F329
    .byte "us something new.Myfather's got his\"                    ; F33C
    .byte "motivation back\"                                        ; F360
    .byte "now.So the dress ison the house.",$0A                    ; F370
Msg_2_0F:
    .byte "@4Walk more nicely\"                                     ; F391
    .byte "like__this.Miss\"                                        ; F3A4
    .byte "Cloud.",$0A                                              ; F3B4
Msg_2_10:
    .byte "@1What do you mean\"                                     ; F3BB
    .byte "'nicely'?",$0A                                           ; F3CE
Msg_2_11:
    .byte "@4Oh you're so cute,\"                                   ; F3D8
    .byte "Miss Cloud.Aaah,I\"                                      ; F3ED
    .byte "want one.Do you\"                                        ; F3FF
    .byte "have one that'll\"                                       ; F40F
    .byte "look good on me\"                                        ; F420
    .byte "too?",$0A                                                ; F430
Msg_2_12:
    .byte "How's this?",$0A                                         ; F435
Msg_2_13:
    .byte "How about that one?",$0A                                 ; F441
Msg_2_14:
    .byte "Father,what are youtalking about?This\"                  ; F455
    .byte "one's much better.",$0A                                  ; F47B
Msg_2_15:
    .byte "No,what are you\"                                        ; F48E
    .byte "saying?This one.",$0A                                    ; F49E
Msg_2_16:
    .byte "@4__I want THIS one.",$0A                                ; F4AF
Msg_2_17:
    .byte "@4I'm going to go\"                                      ; F4C4
    .byte "change.",$0A                                             ; F4D6
Msg_2_18:
    .byte "@4__No peeking!",$0A                                     ; F4DE
Msg_2_19:
    .byte "@4So?How do I look?",$0A                                 ; F4EE
Msg_2_1A:
    .byte "@1__",$0A                                                ; F502
Msg_2_1B:
    .byte "@4Oh,you're no fun!",$0A                                 ; F507
Msg_2_1C:
    .byte "@MDoorman:Damn!Your\"                                    ; F51B
    .byte "friend's hot,too!\"                                      ; F52F
    .byte "Come in,come in!2\"                                      ; F541
    .byte "ladies coming\"                                          ; F553
    .byte "through!",$0A                                            ; F561
Msg_2_1D:
    .byte "Hey,ladies.I'll go\"                                     ; F56A
    .byte "and let the Don\"                                        ; F57D
    .byte "know you're here.\"                                      ; F58D
    .byte "Wait here.Don't go\"                                     ; F59F
    .byte "wandering around__",$0A                                  ; F5B2
Msg_2_1E:
    .byte "@4Now's our chance.\"                                    ; F5C5
    .byte "Let's find Tifa.",$0A                                    ; F5D9
Msg_2_1F:
    .byte "@4__Tifa?Nice to meetyou.I'm Aeris.\"                    ; F5EA
    .byte "Cloud's told me a\"                                      ; F60E
    .byte "lot about you.",$0A                                      ; F620
Msg_2_20:
    .byte "@3__And you are?Hey\"                                    ; F62F
    .byte "you're the one withCloud in the park__",$0A              ; F643
Msg_2_21:
    .byte "@4Right,with Cloud.",$0A                                 ; F66A
Msg_2_22:
    .byte "@3Oh__",$0A                                              ; F67E
Msg_2_23:
    .byte "@4Don't worry.We justmet.It's nothing.",$0A              ; F685
Msg_2_24:
    .byte "@3What do you mean,\"                                    ; F6AC
    .byte $22,"Don't worry",$22,"__\"                               ; F6C0
    .byte "about what?No,don'tmisunderstand.Cloudand I grew"        ; F6D0
    .byte " up\"                                                    ; F700
    .byte "together.Nothing\"                                       ; F704
    .byte "more.",$0A                                               ; F715
Msg_2_25:
    .byte "@4Poor Cloud,having\"                                    ; F71B
    .byte "to stand here and\"                                      ; F72F
    .byte "listen to both of\"                                      ; F741
    .byte "us call him\"                                            ; F753
    .byte "nothing.",$0A                                            ; F75F
Msg_2_26:
    .byte "@4Right,Cloud?",$0A                                      ; F768
Msg_2_27:
    .byte "@3Cloud?",$0A                                            ; F777
Msg_2_28:
    .byte "@3Cloud!?Why are you\"                                   ; F780
    .byte "dressed like that!?And what are you\"                    ; F795
    .byte "doing here!?Forget\"                                     ; F7B9
    .byte "that,what happened\"                                     ; F7CC
    .byte "to you after the\"                                       ; F7DF
    .byte "fall!?Are you hurt?",$0A                                 ; F7F0
    .byte $30                                                       ; F804
Msg_2_29:
    .byte "@1Hey,give me a\"                                        ; F805
    .byte "chance to explain.\"                                     ; F815
    .byte "I'm dressed like\"                                       ; F828
    .byte "this__because therewas no other way toget in her"        ; F839
    .byte "e.I'm allright.Aeris helped\"                            ; F869
    .byte "me out.",$0A                                             ; F885
Msg_2_2A:
    .byte "@3Oh,Aeris did__",$0A                                    ; F88D
Msg_2_2B:
    .byte "@1Tifa,explain.What\"                                    ; F89E
    .byte "are you doing in a\"                                     ; F8B2
    .byte "place like this?",$0A                                    ; F8C5
Msg_2_2C:
    .byte "@3Yeah,umm__",$0A                                        ; F8D6
Msg_2_2D:
    .byte "@4Ahem!I'll just plugmy ears.",$0A                       ; F8E3
Msg_2_2E:
    .byte "@3I'm glad you're OK.",$0A                               ; F901
Msg_2_2F:
    .byte "@1Thanks.What\"                                          ; F917
    .byte "happened?",$0A                                           ; F925
Msg_2_30:
    .byte "@3When we got back\"                                     ; F92F
    .byte "from the #5\"                                            ; F942
    .byte "reactor,there was\"                                      ; F94E
    .byte "this weird man.So\"                                      ; F960
    .byte "Barret caught him\"                                      ; F972
    .byte "and squeezed some\"                                      ; F984
    .byte "information out of\"                                     ; F996
    .byte "him.",$0A                                                ; F9A9
Msg_2_31:
    .byte "@1That's when the\"                                      ; F9AE
    .byte "Don's name popped\"                                      ; F9C0
    .byte "up.",$0A                                                 ; F9D2
Msg_2_32:
    .byte "@3Right,Don Corneo.\"                                    ; F9D6
    .byte "Barret told me to\"                                      ; F9EA
    .byte "leave the lech\"                                         ; F9FC
    .byte "alone__But\"                                             ; FA0B
    .byte "something's been\"                                       ; FA16
    .byte "bothering me.",$0A                                       ; FA27
Msg_2_33:
    .byte "@1I see.So You wantedto get the story\"                  ; FA35
    .byte "straight from\"                                          ; FA5B
    .byte "Corneo's mouth.",$0A                                     ; FA69
Msg_2_34:
    .byte "@3So I made it here,\"                                   ; FA79
    .byte "but now I'm in a\"                                       ; FA8E
    .byte "bind.Corneo is\"                                         ; FA9F
    .byte "looking for a\"                                          ; FAAE
    .byte "bride.Everyday,he\"                                      ; FABC
    .byte "gets 3 girls,\"                                          ; FACE
    .byte "chooses one of\"                                         ; FADC
    .byte "them,and then__and,well__Anyway,I haveto be the "        ; FAEB
    .byte "girl__or\"                                               ; FB1B
    .byte "I'm out for\"                                            ; FB24
    .byte "tonight.",$0A                                            ; FB30
Msg_2_35:
    .byte "@4Sorry__but I\"                                         ; FB39
    .byte "overheard__If you\"                                      ; FB48
    .byte "know the 3 girls,\"                                      ; FB5A
    .byte "there's no problem,right?",$0A                           ; FB6C
Msg_2_36:
    .byte "@3I guess so,but__",$0A                                  ; FB86
Msg_2_37:
    .byte "@4We have 2 here,\"                                      ; FB99
    .byte "right?",$0A                                              ; FBAB
Msg_2_38:
    .byte "@1No,Aeris!I can't\"                                     ; FBB2
    .byte "have you get\"                                           ; FBC5
    .byte "involved.",$0A                                           ; FBD2
Msg_2_39:
    .byte "@4Oh?So it's all\"                                       ; FBDC
    .byte "right for Tifa to\"                                      ; FBED
    .byte "be in danger?",$0A                                       ; FBFF
Msg_2_3A:
    .byte "@1No,I don't want\"                                      ; FC0D
    .byte "Tifa in__",$0A                                           ; FC1F
Msg_2_3B:
    .byte "@3Is it all right?",$0A                                  ; FC29
Msg_2_3C:
    .byte "@4I grew up in the\"                                     ; FC3C
    .byte "slums__I'm used to\"                                     ; FC4F
    .byte "danger.",$0A                                             ; FC62
Msg_2_3D:
    .byte "@4Do you trust me?",$0A                                  ; FC6A
Msg_2_3E:
    .byte "@3Yes.Thanks,Ms\"                                        ; FC7D
    .byte "Aeris.",$0A                                              ; FC8D
Msg_2_3F:
    .byte "@4Call me Aeris.",$0A                                    ; FC94
Msg_2_40:
    .byte "Hey!It's time,\"                                         ; FCA5
    .byte "ladies!The Don is\"                                      ; FCB4
    .byte "waiting!I told ya\"                                      ; FCC6
    .byte "not to wander\"                                          ; FCD8
    .byte "around__I tell ya,\"                                     ; FCE6
    .byte "women nowadays__\"                                       ; FCF9
    .byte "Hurry up,will ya!",$0A                                   ; FD0A
Msg_2_41:
    .byte "@1I probably don't\"                                     ; FD1C
    .byte "need to ask but theother girl is__me__right?",$0A        ; FD2F
Msg_2_42:
    .byte "@3You're right,there\"                                   ; FD5C
    .byte "was no need__",$0A                                       ; FD71
Msg_2_43:
    .byte "@4__to ask.",$0A                                         ; FD7F
Msg_1_FE:
    .byte "(__Seem pretty\"                                         ; FD8B
    .byte "tired__)\"                                               ; FD9A
    .byte " \"                                                      ; FDA3
    .byte " \"                                                      ; FDA5
    .byte "Cloud: __!?\"                                            ; FDA7
    .byte " \"                                                      ; FDB3
    .byte " \"                                                      ; FDB5
    .byte " \"                                                      ; FDB7
    .byte "(I haven't slept ina bed like this__\"                   ; FDB9
    .byte "in a long time.)\"                                       ; FDDE
    .byte " \"                                                      ; FDEF
    .byte "Cloud: __Oh yeah.\"                                      ; FDF1
    .byte " \"                                                      ; FE03
    .byte " \"                                                      ; FE05
    .byte " \"                                                      ; FE07
    .byte "(Ever since that\"                                       ; FE09
    .byte "time.)",$0A                                              ; FE1A
Msg_1_A2:
    .byte "@1__Hmm?__I must've\"                                    ; FE21
    .byte "fallen asleep.",$0A                                      ; FE35

; ---- fixed from $FE44 on (segment BANK07_FIXED, placed by src/ff7.cfg): reset code, boot stub, vectors
.segment "BANK07_FIXED"

Msg_0_65:
    .byte "Hey,you're new\"                                         ; FE44
    .byte "right? Let me tell you something aboutArmor,ther"        ; FE53
    .byte "e are\"                                                  ; FE83
    .byte "4 kinds of them,\"                                       ; FE89
    .byte "your status screen will tell what can be equippe"        ; FE9A
    .byte "d by eachcharacter. The\"                                ; FECA
    .byte "Armor type will be displayed next to\"                   ; FEE2
    .byte "the armor in the\"                                       ; FF07
    .byte "shop menu.Be sure\"                                      ; FF18
    .byte "to check which\"                                         ; FF2A
    .byte "Armor type you can equip before you\"                    ; FF39
    .byte "buy.Oh!Before I\"                                        ; FF5D
    .byte "forget,you can alsobuy weapons there\"                   ; FF6D
    .byte "too.Just be wise\"                                       ; FF92
    .byte "about your\"                                             ; FFA3
    .byte "spending.",$0A                                           ; FFAE
    .byte $30,$30,$30,$30,$30,$FF,$FF,$FF                           ; FFB8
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
