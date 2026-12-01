; Bank 0F  (file offset $078010)
; first written by tools/make_src.py (code/data split by tools/trace_code.py, data layouts by tools/src_data.py);
; edited by hand since. Address comments are where a line was in the original ROM
.include "ram.inc"
.export FontChr
.import Vectors_B00
.segment "BANK0F"

MsgSet_3:
    .word MsgTable_3                                                ; 8000
MsgSet_4:
    .word MsgTable_4                                                ; 8002
    .byte $FF,$FF,$40,$00,$00,$00,$00,$00,$00,$00,$00,$00           ; 8004
FontChr:
    .incbin "gfx/font.chr"                  ; 8010-8FFF (4080 bytes)
    .byte $40                                                       ; 9000
MsgTable_3:
    .word Msg_3_00, Msg_3_01, Msg_3_02, Msg_3_03                    ; 9001
    .word Msg_3_04, Msg_3_05, Msg_3_06, Msg_3_07                    ; 9009
    .word Msg_3_08, Msg_3_09, Msg_3_0A, Msg_3_0B                    ; 9011
    .word Msg_3_0C, Msg_3_0D, Msg_3_0E, Msg_3_0F                    ; 9019
    .word Msg_3_10, Msg_3_11, Msg_3_12, Msg_3_13                    ; 9021
    .word Msg_3_14, Msg_3_15, Msg_3_16, Msg_3_17                    ; 9029
    .word Msg_3_18, Msg_3_19, Msg_3_1A, Msg_3_1B                    ; 9031
    .word Msg_3_1C, Msg_3_1D, Msg_3_1E, Msg_3_1F                    ; 9039
    .word Msg_3_20, Msg_3_21, Msg_3_22, Msg_3_23                    ; 9041
    .word Msg_3_24, Msg_3_25, Msg_3_26, Msg_3_27                    ; 9049
    .word Msg_3_28, Msg_3_29, Msg_3_2A, Msg_3_2B                    ; 9051
    .word Msg_3_2C, Msg_3_2D, Msg_3_2E, Msg_3_2F                    ; 9059
    .word Msg_3_30, Msg_3_31, Msg_3_32, Msg_3_33                    ; 9061
    .word Msg_3_34, Msg_3_35, Msg_3_36, Msg_3_37                    ; 9069
    .word Msg_3_38, Msg_3_39, Msg_3_3A, Msg_3_3B                    ; 9071
    .word Msg_3_3C, Msg_3_3D, Msg_3_3E, Msg_3_3F                    ; 9079
    .word Msg_3_40, Msg_3_41, Msg_3_42, Msg_3_43                    ; 9081
    .word Msg_3_44, Msg_3_45, Msg_3_46, Msg_3_47                    ; 9089
    .word Msg_3_48, Msg_3_47, Msg_3_4A, Msg_3_4B                    ; 9091
    .word Msg_3_4C, Msg_3_4D, Msg_3_4E, Msg_3_4F                    ; 9099
    .word Msg_3_50, Msg_3_51, Msg_3_52, Msg_3_53                    ; 90A1
    .word Msg_3_54, Msg_3_55, Msg_3_56, Msg_3_57                    ; 90A9
    .word Msg_3_58, Msg_3_59, Msg_3_5A, Msg_3_5B                    ; 90B1
    .word Msg_3_5C, Msg_3_5D, Msg_3_5E, Msg_3_5F                    ; 90B9
    .word Msg_3_60, Msg_3_61, Msg_3_62, Msg_3_63                    ; 90C1
    .word Msg_3_64, Msg_3_65, Msg_3_66, Msg_3_67                    ; 90C9
    .word Msg_3_68, Msg_3_69, Msg_3_6A, Msg_3_6B                    ; 90D1
    .word Msg_3_6C, Msg_3_6D, Msg_3_6E, Msg_3_6F                    ; 90D9
    .word Msg_3_70, Msg_3_71, Msg_3_72, Msg_3_73                    ; 90E1
    .word Msg_3_74, Msg_3_75, Msg_3_76, Msg_3_77                    ; 90E9
    .word Msg_3_78, Msg_3_79, Msg_3_7A, Msg_3_7B                    ; 90F1
    .word Msg_3_7C, Msg_3_7D, Msg_3_7E, Msg_3_7A                    ; 90F9
    .word Msg_3_80, Msg_3_81, Msg_3_82, Msg_3_83                    ; 9101
    .word Msg_3_84, Msg_3_85, Msg_3_86, Msg_3_87                    ; 9109
    .word Msg_3_88, Msg_3_89, Msg_3_8A, Msg_3_8B                    ; 9111
    .word Msg_3_8C, Msg_3_8D, Msg_3_8E, Msg_3_8F                    ; 9119
    .word Msg_3_90, Msg_3_91, Msg_3_92, Msg_3_93                    ; 9121
    .word Msg_3_94, Msg_3_95, Msg_3_96, Msg_3_97                    ; 9129
    .word Msg_3_98, Msg_3_99, Msg_3_9A, Msg_3_9B                    ; 9131
    .word Msg_3_9C, Msg_3_8B, Msg_3_9E, Msg_3_9F                    ; 9139
    .word Msg_3_A0, Msg_3_A1, Msg_3_A2, Msg_3_A3                    ; 9141
    .word Msg_3_A4, Msg_3_A5, Msg_3_A6, Msg_3_A7                    ; 9149
    .word Msg_3_A8, Msg_3_A9, Msg_3_AA, Msg_3_8B                    ; 9151
    .word Msg_3_AC, Msg_3_AD, Msg_3_AE, Msg_3_AF                    ; 9159
    .word Msg_3_B0, Msg_3_B1, Msg_3_B2, Msg_3_B3                    ; 9161
    .word Msg_3_B4, Msg_3_B5, Msg_3_B6, Msg_3_B7                    ; 9169
    .word Msg_3_B8, Msg_3_B9, Msg_3_BA, Msg_3_BB                    ; 9171
    .word Msg_3_BC, Msg_3_BD, Msg_3_BE, Msg_3_BF                    ; 9179
    .word Msg_3_C0, Msg_3_C1, Msg_3_C2, Msg_3_C3                    ; 9181
    .word Msg_3_C4, Msg_3_C5, Msg_3_C6, Msg_3_C7                    ; 9189
    .word Msg_3_C8, Msg_3_C9, Msg_3_CA, Msg_3_CB                    ; 9191
    .word Msg_3_CC, Msg_3_CD, Msg_3_CE, Msg_3_CF                    ; 9199
    .word Msg_3_D0, Msg_3_D1, Msg_3_D2, Msg_3_D3                    ; 91A1
    .word Msg_3_D4, Msg_3_D5, Msg_3_D6, Msg_3_D7                    ; 91A9
    .word Msg_3_D8, Msg_3_D9, Msg_3_DA, Msg_3_8B                    ; 91B1
    .word Msg_3_DC, Msg_3_DD, Msg_3_DE, Msg_3_DF                    ; 91B9
    .word Msg_3_E0, Msg_3_E1, Msg_3_E2, Msg_3_E3                    ; 91C1
    .word Msg_3_E4, Msg_3_E5, Msg_3_E6, Msg_3_E7                    ; 91C9
    .word Msg_3_E8, Msg_3_E9, Msg_3_EA, Msg_3_EB                    ; 91D1
    .word Msg_3_EC, Msg_3_ED, Msg_3_EE, Msg_3_EF                    ; 91D9
    .word Msg_3_F0, Msg_3_F1, Msg_3_F2, Msg_3_F3                    ; 91E1
    .word Msg_3_F4, Msg_3_F5, Msg_3_F6, Msg_3_F7                    ; 91E9
    .word Msg_3_F8, Msg_3_F9, Msg_3_FA, Msg_3_FB                    ; 91F1
Msg_3_00:
    .byte "Kotch:All right\"                                        ; 91F9
    .byte "ladies!Line up in\"                                      ; 9209
    .byte "front of the Don!",$0A                                   ; 921B
Msg_3_01:
    .byte "@OCorneo:Hmm!Good,\"                                     ; 922D
    .byte "splendid!Now,let's\"                                     ; 9240
    .byte "see__which girl\"                                        ; 9253
    .byte "should I choose?\"                                       ; 9263
    .byte "Hmm__hmm_!",$0A                                          ; 9274
Msg_3_02:
    .byte "@OThis one?",$0A                                         ; 927F
Msg_3_03:
    .byte "@OOr this one?",$0A                                      ; 928B
Msg_3_04:
    .byte "@OWoo-hoo,I've made\"                                    ; 929A
    .byte "up my mind!My\"                                          ; 92AE
    .byte "choice for tonight\"                                     ; 92BC
    .byte "is__",$0A                                                ; 92CF
Msg_3_05:
    .byte "@OThis healthy\"                                         ; 92D4
    .byte "looking girl!",$0A                                       ; 92E3
Msg_3_06:
    .byte "@3Fu,fu,fu__Be nice,\"                                   ; 92F1
    .byte "Don.",$0A                                                ; 9306
Msg_3_07:
    .byte "@OYou can have the\"                                     ; 930B
    .byte "other ones!",$0A                                         ; 931E
Msg_3_08:
    .byte "Yes,sir!Thank you\"                                      ; 932A
    .byte "sir!",$0A                                                ; 933C
Msg_3_09:
    .byte "@OWell then,shall we\"                                   ; 9341
    .byte "go my pretty?",$0A                                       ; 9356
Msg_3_0A:
    .byte "Scotch:Hey guys!\"                                       ; 9364
    .byte "We've got guests.",$0A                                   ; 9375
Msg_3_0B:
    .byte "We'll take REAL\"                                        ; 9387
    .byte "good care of you.",$0A                                   ; 9397
Msg_3_0C:
    .byte "This is all thanks\"                                     ; 93A9
    .byte "to the big boss,DonCorneo!",$0A                          ; 93BC
Msg_3_0D:
    .byte "Hey!Hey!Hey!",$0A                                        ; 93D7
Msg_3_0E:
    .byte "Heh,heh__Well\"                                          ; 93E4
    .byte "sweatie,are you, \"                                      ; 93F2
    .byte "uh, ready?",$0A                                          ; 9404
Msg_3_0F:
    .byte "Hey__what's wrong?\"                                     ; 940F
    .byte "Want me to keep youcompany?",$0A                         ; 9422
Msg_3_10:
    .byte "@1No__I'm flattered,\"                                   ; 943E
    .byte "but no thanks.\"                                         ; 9453
    .byte "Because__",$0A                                           ; 9462
Msg_3_11:
    .byte "Because_?",$0A                                           ; 946C
Msg_3_12:
    .byte "@1Because__I ain't\"                                     ; 9476
    .byte "INTERESTED in a\"                                        ; 9489
    .byte "buncha scrubs like\"                                     ; 9499
    .byte "you!",$0A                                                ; 94AC
Msg_3_13:
    .byte "Wha__a MAN!?God\"                                        ; 94B1
    .byte "damn it!You think\"                                      ; 94C1
    .byte "you can get away\"                                       ; 94D3
    .byte "with this!Get him!\"                                     ; 94E4
    .byte "Knock the crap out\"                                     ; 94F7
    .byte "of him!",$0A                                             ; 950A
Msg_3_14:
    .byte "Grr!C'mon,What's\"                                       ; 9512
    .byte "the matter with yougood for nothings!?All right "        ; 9523
    .byte "now,COME\"                                               ; 9553
    .byte "ON!I'll show you\"                                       ; 955C
    .byte "how it's done!",$0A                                      ; 956D
Msg_3_15:
    .byte "@4No_!Help!",$0A                                         ; 957C
Msg_3_16:
    .byte "@4No_!",$0A                                              ; 9588
Msg_3_17:
    .byte "Kotch:Ha ha ha__\"                                       ; 958F
    .byte "Wait,you!",$0A                                           ; 95A0
Msg_3_18:
    .byte "@4I'm so sorry!",$0A                                     ; 95AA
Msg_3_19:
    .byte "Oh,oh,oh__",$0A                                          ; 95BA
Msg_3_1A:
    .byte "@1Aeris!You all\"                                        ; 95C5
    .byte "right?",$0A                                              ; 95D5
Msg_3_1B:
    .byte "@4I told you.I'm usedto danger.To tell\"                 ; 95DC
    .byte "you the truth,my\"                                       ; 9603
    .byte "heart was pounding.",$0A                                 ; 9614
Msg_3_1C:
    .byte "@OWoo-hoo!Come,come,\"                                   ; 9628
    .byte "don't be so shy__",$0A                                   ; 963D
Msg_3_1D:
    .byte "@3I know__But you\"                                      ; 964F
    .byte "know,Don Corneo,I'dlike you to explainsomething "        ; 9661
    .byte "before westart__",$0A                                    ; 9691
Msg_3_1E:
    .byte "@OHm?Oh,you mean\"                                       ; 96A2
    .byte "about THAT?Don't\"                                       ; 96B3
    .byte "worry.I'm single.\"                                      ; 96C4
    .byte "There,feel better\"                                      ; 96D6
    .byte "now?",$0A                                                ; 96E8
Msg_3_1F:
    .byte "@3No__I'm not asking\"                                   ; 96ED
    .byte "about that__Wa__\"                                       ; 9702
    .byte "wait a minute!No,\"                                      ; 9713
    .byte "not yet!",$0A                                            ; 9725
Msg_3_20:
    .byte "@OCome!Come!Aoooh!I\"                                    ; 972E
    .byte "can't wait any\"                                         ; 9742
    .byte "longer!Here comes\"                                      ; 9751
    .byte "papa!",$0A                                               ; 9763
Msg_3_21:
    .byte "@3Cloud!",$0A                                            ; 9769
Msg_3_22:
    .byte "@OWha__what the hell?Who goes there?",$0A                ; 9772
Msg_3_23:
    .byte "@3You still don't getit do you,Don\"                     ; 9797
    .byte "Corneo?",$0A                                             ; 97BA
Msg_3_24:
    .byte "@OGet what?",$0A                                         ; 97C2
Msg_3_25:
    .byte "@3Shut up,we're\"                                        ; 97CE
    .byte "asking the\"                                             ; 97DE
    .byte "questions now__Whatdid your assistantsfind out?T"        ; 97E9
    .byte "alk!If\"                                                 ; 9819
    .byte "you don't tell us__",$0A                                 ; 9820
Msg_3_26:
    .byte "@1__I'll chop them\"                                     ; 9834
    .byte "off.",$0A                                                ; 9847
Msg_3_27:
    .byte "@ONo!Not that!I'll\"                                     ; 984C
    .byte "talk!I'll tell you\"                                     ; 985F
    .byte "everything!",$0A                                         ; 9872
Msg_3_28:
    .byte "@3So__talk.",$0A                                         ; 987E
Msg_3_29:
    .byte "@O__I made 'em find\"                                    ; 988A
    .byte "out where the man\"                                      ; 989E
    .byte "with the gun-arm\"                                       ; 98B0
    .byte "was.But that's whatI was ordered to\"                    ; 98C1
    .byte "do.",$0A                                                 ; 98E5
Msg_3_2A:
    .byte "@3By who?",$0A                                           ; 98E9
Msg_3_2B:
    .byte "@ONo_!If I told you\"                                    ; 98F3
    .byte "that,I'd be killed!",$0A                                 ; 9907
Msg_3_2C:
    .byte "@3Talk!If you don't\"                                    ; 991B
    .byte "tell us__",$0A                                           ; 992F
Msg_3_2D:
    .byte "@4__I'll rip them\"                                      ; 9939
    .byte "off.",$0A                                                ; 994B
Msg_3_2E:
    .byte "@OWaaah_!It was\"                                        ; 9950
    .byte "Heidegger of\"                                           ; 9960
    .byte "Shinra!Heidegger,\"                                      ; 996D
    .byte "Heidegger,the head\"                                     ; 997F
    .byte "of Public Safety\"                                       ; 9992
    .byte "Maintenance!",$0A                                        ; 99A3
Msg_3_2F:
    .byte "@1The head of Public\"                                   ; 99B0
    .byte "Safety Maintenance?",$0A                                 ; 99C5
Msg_3_30:
    .byte "@3Did you say the\"                                      ; 99D9
    .byte "Shinra!?What are\"                                       ; 99EB
    .byte "they up to!?Talk!Ifyou don't tell us__",$0A              ; 99FC
Msg_3_31:
    .byte "@3I'll smash them.",$0A                                  ; 9A23
Msg_3_32:
    .byte "@O__You're serious,\"                                    ; 9A36
    .byte "aren't you__ohboy,\"                                     ; 9A4A
    .byte "ohboy,ohboy__I'm\"                                       ; 9A5D
    .byte "not fooling around\"                                     ; 9A6E
    .byte "here either,you\"                                        ; 9A81
    .byte "know.Shinra's\"                                          ; 9A91
    .byte "trying to crush a\"                                      ; 9A9F
    .byte "small rebel group\"                                      ; 9AB1
    .byte "called AVALANCHE,\"                                      ; 9AC3
    .byte "and want to\"                                            ; 9AD5
    .byte "infiltrate their\"                                       ; 9AE1
    .byte "hideout.And they'rereally going to\"                     ; 9AF2
    .byte "crush them__\"                                           ; 9B15
    .byte "literally.By\"                                           ; 9B22
    .byte "breaking the\"                                           ; 9B2F
    .byte "support holding up\"                                     ; 9B3C
    .byte "the plate above\"                                        ; 9B4F
    .byte "them.",$0A                                               ; 9B5F
Msg_3_33:
    .byte "@3Break the support!?",$0A                               ; 9B65
Msg_3_34:
    .byte "@OYou know what's\"                                      ; 9B7B
    .byte "going to happen?Theplate'll go PING\"                    ; 9B8D
    .byte "and everything's\"                                       ; 9BB1
    .byte "gonna go BAMMM!I\"                                       ; 9BC2
    .byte "heard their\"                                            ; 9BD3
    .byte "hideout's in the\"                                       ; 9BDF
    .byte "Sec.7 Slums__I'm\"                                       ; 9BF0
    .byte "just glad it's not\"                                     ; 9C01
    .byte "here in Sec.6.",$0A                                      ; 9C14
Msg_3_35:
    .byte "@3They're going to\"                                     ; 9C23
    .byte "wipe out the Sec.7\"                                     ; 9C36
    .byte "Slums?",$0A                                              ; 9C49
Msg_3_36:
    .byte "@3Cloud,will you comewith me to Sec.7?",$0A              ; 9C50
Msg_3_37:
    .byte "@1Of course,Tifa.",$0A                                   ; 9C77
Msg_3_38:
    .byte "@OJust a second!",$0A                                    ; 9C89
Msg_3_39:
    .byte "@1Shut up!",$0A                                          ; 9C9A
Msg_3_3A:
    .byte "@ONo wait,it'll only\"                                   ; 9CA5
    .byte "take a second.How\"                                      ; 9CBA
    .byte "do you think scum\"                                      ; 9CCC
    .byte "like me feels when\"                                     ; 9CDE
    .byte "they babble on\"                                         ; 9CF1
    .byte "about the truth?",$0A                                    ; 9D00
Msg_3_3B:
    .byte "@1They're sure\"                                         ; 9D11
    .byte "they'll win.",$0A                                        ; 9D20
Msg_3_3C:
    .byte "@OWoo-hoo!Right!",$0A                                    ; 9D2D
Msg_3_3D:
    .byte "@=How are the\"                                          ; 9D3E
    .byte "preparations going?",$0A                                 ; 9D4C
Msg_3_3E:
    .byte "@?Heidegger:Ha,ha,ha!Smoothly,very\"                     ; 9D60
    .byte "smoothly!I assignedthe Turks to this.",$0A               ; 9D83
Msg_3_3F:
    .byte "@BReeve:President!Arewe really going to\"                ; 9DA9
    .byte "do this?Simply\"                                         ; 9DD1
    .byte "destroy a group\"                                        ; 9DE0
    .byte "with only a few\"                                        ; 9DF0
    .byte "members__",$0A                                           ; 9E00
Msg_3_40:
    .byte "@=What's the problem,Reeve?You want out?",$0A            ; 9E0A
Msg_3_41:
    .byte "@B__No.But,as head ofthe Urban\"                         ; 9E33
    .byte "Development Dept,I\"                                     ; 9E52
    .byte "have been involved\"                                     ; 9E65
    .byte "in the building andrunning of Midgar.\"                  ; 9E78
    .byte "That's why__",$0A                                        ; 9E9E
Msg_3_42:
    .byte "@?Reeve,you should\"                                     ; 9EAB
    .byte "flush those\"                                            ; 9EBE
    .byte "personal problems\"                                      ; 9ECA
    .byte "in the morning!",$0A                                     ; 9EDC
Msg_3_43:
    .byte "@BThe Mayor's againstthis anyway__",$0A                  ; 9EEC
Msg_3_44:
    .byte "@?Mayor?He just sits\"                                   ; 9F0F
    .byte "in his building allday feeding his\"                     ; 9F24
    .byte "face!You still callthat a Mayor?Now ifyou'll exc"        ; 9F47
    .byte "use me\"                                                 ; 9F77
    .byte "sir!",$0A                                                ; 9F7E
Msg_3_45:
    .byte "@=You're tired.Why\"                                     ; 9F83
    .byte "don't you take a\"                                       ; 9F96
    .byte "couple of days off\"                                     ; 9FA7
    .byte "and go somewhere.",$0A                                   ; 9FBA
Msg_3_46:
    .byte "@=We'll destroy Sec.7and report that\"                   ; 9FCC
    .byte "AVALANCHE did it.\"                                      ; 9FF1
    .byte "Then we'll send in\"                                     ; A003
    .byte "the rescue\"                                             ; A016
    .byte "operation care of\"                                      ; A021
    .byte "Shinra,Inc__Heh,\"                                       ; A033
    .byte "heh,heh__this is\"                                       ; A044
    .byte "perfect.",$0A                                            ; A055
Msg_3_47:
    .byte "@1You alright?",$0A                                      ; A05E
Msg_3_48:
    .byte "@4Yeah.",$0A                                             ; A06D
Msg_3_4A:
    .byte "@3Man!This is\"                                          ; A075
    .byte "terrible.",$0A                                           ; A083
Msg_3_4B:
    .byte "@4Well,the worst is\"                                    ; A08D
    .byte "over__Maybe not__",$0A                                   ; A0A1
Msg_3_4C:
    .byte "Tifa joins you.",$0A                                     ; A0B3
Msg_3_4D:
    .byte "Aeris joins you.",$0A                                    ; A0C3
Msg_3_4E:
    .byte "@3It's too late__\"                                      ; A0D4
    .byte "Marlene__Barret__\"                                      ; A0E6
    .byte "the people of the\"                                      ; A0F8
    .byte "slums.",$0A                                              ; A10A
Msg_3_4F:
    .byte "@4Don't give up,nevergive up hope.It's\"                 ; A111
    .byte "not easy to destroythe pillar,right?",$0A                ; A138
Msg_3_50:
    .byte "@3__Yeah__you're\"                                       ; A15D
    .byte "right!We still havetime.",$0A                            ; A16E
Msg_3_51:
    .byte "@1Aeris.I got you\"                                      ; A187
    .byte "mixed up in all of\"                                     ; A199
    .byte "this__",$0A                                              ; A1AC
Msg_3_52:
    .byte "@4Don't tell me to gohome.",$0A                          ; A1B3
Msg_3_53:
    .byte "@3Let's see__If we\"                                     ; A1CE
    .byte "can just get past\"                                      ; A1E1
    .byte "the trains,we\"                                          ; A1F3
    .byte "should be able to\"                                      ; A201
    .byte "get out of here.",$0A                                    ; A213
Msg_3_54:
    .byte "@3We made it!The\"                                       ; A224
    .byte "pillar's standing!",$0A                                  ; A235
Msg_3_55:
    .byte "@1Wait!You hear\"                                        ; A248
    .byte "something__above\"                                       ; A258
    .byte "us?",$0A                                                 ; A269
Msg_3_56:
    .byte "@4__gun fire?",$0A                                       ; A26D
Msg_3_57:
    .byte "@1Wedge!You all\"                                        ; A27B
    .byte "right!?",$0A                                             ; A28B
Msg_3_58:
    .byte "@:__Cloud__You\"                                         ; A293
    .byte "remembered__my\"                                         ; A2A2
    .byte "name.Barret's up\"                                       ; A2B1
    .byte "top__help him__An'\"                                     ; A2C2
    .byte "Cloud__Sorry,I\"                                         ; A2D5
    .byte "wasn't any help.",$0A                                    ; A2E4
Msg_3_59:
    .byte "@1I'm going up!Aeris!You look after\"                    ; A2F5
    .byte "Wedge.",$0A                                              ; A319
Msg_3_5A:
    .byte "@4Don't worry.",$0A                                      ; A320
Msg_3_5B:
    .byte "@3Aeris,do me a\"                                        ; A32F
    .byte "favor.I have a bar\"                                     ; A33F
    .byte "called 7th Heaven\"                                      ; A352
    .byte "in this\"                                                ; A364
    .byte "neighborhood.\"                                          ; A36C
    .byte "There's a little\"                                       ; A37A
    .byte "girl named Marlene\"                                     ; A38B
    .byte "there__",$0A                                             ; A39E
Msg_3_5C:
    .byte "@4Don't worry.I'll\"                                     ; A3A6
    .byte "put her somewhere\"                                      ; A3B9
    .byte "safe.",$0A                                               ; A3CB
Msg_3_5D:
    .byte "@3It's dangerous\"                                       ; A3D1
    .byte "here!Everyone get\"                                      ; A3E2
    .byte "away from the\"                                          ; A3F4
    .byte "pillar,quickly!\"                                        ; A402
    .byte "Everyone get out ofSec.7!",$0A                           ; A412
Msg_3_5E:
    .byte "L,look__This is my\"                                     ; A42C
    .byte "job,so I have to behere until the\"                      ; A43F
    .byte "absolute last\"                                          ; A461
    .byte "minute.",$0A                                             ; A46F
Msg_3_5F:
    .byte "Umm__I just LOVE\"                                       ; A477
    .byte "men with a sense ofduty.Let me stay\"                    ; A488
    .byte "here with you.",$0A                                      ; A4AC
Msg_3_60:
    .byte "Doh!And this was\"                                       ; A4BB
    .byte "supposed to be my\"                                      ; A4CC
    .byte "last job!Do\"                                            ; A4DE
    .byte "something!",$0A                                          ; A4EA
Msg_3_61:
    .byte "I never thought\"                                        ; A4F5
    .byte "this would ever\"                                        ; A505
    .byte "happen to me!\"                                          ; A515
    .byte "Great__I'm quittingtomorrow!",$0A                        ; A523
Msg_3_62:
    .byte "Uh oh__There goes\"                                      ; A540
    .byte "the pillar.",$0A                                         ; A552
Msg_3_63:
    .byte "Uhh__Help!My\"                                           ; A55E
    .byte "strange and\"                                            ; A56B
    .byte "wonderful little\"                                       ; A577
    .byte "place.",$0A                                              ; A588
Msg_3_64:
    .byte "If things get too\"                                      ; A58F
    .byte "hairy,we'll escape.It's not something\"                  ; A5A1
    .byte "you'll see happen\"                                      ; A5C7
    .byte "very often.",$0A                                         ; A5D9
Msg_3_65:
    .byte "@8Cloud__so you don'tcare__what\"                        ; A5E5
    .byte "happens__to the__\"                                      ; A605
    .byte "Planet?",$0A                                             ; A617
Msg_3_66:
    .byte "@1You're wounded__",$0A                                  ; A61F
Msg_3_67:
    .byte "@8Thanks,Cloud__don'tworry 'bout me__\"                  ; A632
    .byte "Barret's__fighting\"                                     ; A658
    .byte "up there.Go help\"                                       ; A66B
    .byte "him__",$0A                                               ; A67C
Msg_3_68:
    .byte "@9__Cloud__I'm glad__I could talk with\"                 ; A682
    .byte "you one last time.",$0A                                  ; A6A9
Msg_3_69:
    .byte "@1Don't say ",$22,"last",$22,"__",$0A                    ; A6BC
Msg_3_6A:
    .byte "@9That's__all right__Because of our\"                    ; A6D1
    .byte "actions__many__\"                                        ; A6F5
    .byte "people died__this\"                                      ; A705
    .byte "probably__is our\"                                       ; A717
    .byte "punishment__",$0A                                        ; A728
Msg_3_6B:
    .byte "@1Is that so__",$0A                                      ; A735
Msg_3_6C:
    .byte "@9__Ha__cool__as\"                                       ; A744
    .byte "usual__ex-SOLDIER__always__I liked\"                     ; A755
    .byte "that__in you__",$0A                                      ; A778
Msg_3_6D:
    .byte "@2Tifa!Cloud!You\"                                       ; A787
    .byte "came!Be careful!",$0A                                    ; A798
Msg_3_6E:
    .byte "@3Here they come!",$0A                                   ; A7A9
Msg_3_6F:
    .byte "@DYou're too late.\"                                     ; A7BB
    .byte "Once I push this\"                                       ; A7CE
    .byte "button__That's all,folks!Mission\"                       ; A7DF
    .byte "accomplished.",$0A                                       ; A800
Msg_3_70:
    .byte "@3We have to disarm\"                                    ; A80E
    .byte "it!Cloud!Barret!\"                                       ; A822
    .byte "Please!",$0A                                             ; A833
Msg_3_71:
    .byte "@DI can't have you dothat.No one gets inthe way "        ; A83B
    .byte "of Reno andthe Turks__",$0A                              ; A86B
Msg_3_72:
    .byte "@DIt's time.",$0A                                        ; A882
Msg_3_73:
    .byte "@3Cloud!I don't know\"                                   ; A88F
    .byte "how to stop this!\"                                      ; A8A4
    .byte "Try it!",$0A                                             ; A8B6
Msg_3_74:
    .byte "@1It's not a normal\"                                    ; A8BE
    .byte "time bomb.",$0A                                          ; A8D2
Msg_3_75:
    .byte "@CTseng:That's right.You'll have a hard\"                ; A8DD
    .byte "time disarming thatone.It'll blow the\"                  ; A905
    .byte "second some stupid\"                                     ; A92B
    .byte "jerk touches it.",$0A                                    ; A93E
Msg_3_76:
    .byte "@3Please,stop it!",$0A                                   ; A94F
Msg_3_77:
    .byte "@CHa,ha,ha__Only a\"                                     ; A961
    .byte "Shinra Executive\"                                       ; A974
    .byte "can set up or\"                                          ; A985
    .byte "disarm the\"                                             ; A993
    .byte "Emergency Plate\"                                        ; A99E
    .byte "Release System.",$0A                                     ; A9AE
Msg_3_78:
    .byte "@2Shut yer hole!",$0A                                    ; A9BE
Msg_3_79:
    .byte "@CI wouldn't try\"                                       ; A9CF
    .byte "that__You just\"                                         ; A9E0
    .byte "might make me\"                                          ; A9EF
    .byte "injure our special\"                                     ; A9FD
    .byte "guest.",$0A                                              ; AA10
Msg_3_7A:
    .byte "@3Aeris!",$0A                                            ; AA17
Msg_3_7B:
    .byte "@COh,you know each\"                                     ; AA20
    .byte "other?How nice you\"                                     ; AA33
    .byte "could see each\"                                         ; AA46
    .byte "other one last\"                                         ; AA55
    .byte "time.You should\"                                        ; AA64
    .byte "thank me.",$0A                                           ; AA74
Msg_3_7C:
    .byte "@1What are you gonna\"                                   ; AA7E
    .byte "do with Aeris?",$0A                                      ; AA93
Msg_3_7D:
    .byte "@CI haven't decided.\"                                   ; AAA2
    .byte "Our orders were to\"                                     ; AAB7
    .byte "find and catch the\"                                     ; AACA
    .byte "last remaining\"                                         ; AADD
    .byte "Ancient.It's taken\"                                     ; AAEC
    .byte "us a long time,but\"                                     ; AAFF
    .byte "now I can finally\"                                      ; AB12
    .byte "report this to the\"                                     ; AB24
    .byte "President.",$0A                                          ; AB37
Msg_3_7E:
    .byte "@4Tifa,don't worry!\"                                    ; AB42
    .byte "She's all right!",$0A                                    ; AB56
Msg_3_80:
    .byte "@4Hurry and get out!",$0A                                ; AB67
Msg_3_81:
    .byte "@CHa,ha,ha__Well,it\"                                    ; AB7C
    .byte "should be starting\"                                     ; AB90
    .byte "right about now.\"                                       ; ABA3
    .byte "Think you can\"                                          ; ABB4
    .byte "escape in time?",$0A                                     ; ABC2
Msg_3_82:
    .byte "@3Once that plate\"                                      ; ABD2
    .byte "starts coming down\"                                     ; ABE4
    .byte "it's too late.We\"                                       ; ABF7
    .byte "gotta hurry!",$0A                                        ; AC08
Msg_3_83:
    .byte "@2Yo,we can use this\"                                   ; AC15
    .byte "wire to get out!",$0A                                    ; AC2A
Msg_3_84:
    .byte "@2Biggs__Wedge__\"                                       ; AC3B
    .byte "Jessie__Marlene__\"                                      ; AC4C
    .byte "GOD DAMN IT!DAMMIT!DAMMIT ALL TO HELL!What the h"        ; AC5E
    .byte "ell's it\"                                               ; AC8E
    .byte "all for!?ARGGHH!",$0A                                    ; AC97
Msg_3_85:
    .byte "@1Hey,Barret!",$0A                                       ; ACA8
Msg_3_86:
    .byte "@3Barret!",$0A                                           ; ACB6
Msg_3_87:
    .byte "@2ARGGHH!",$0A                                           ; ACC0
Msg_3_88:
    .byte "@1Hey!",$0A                                              ; ACCA
Msg_3_89:
    .byte "@3Barret,stop__Pleasestop,Barret.",$0A                   ; ACD1
Msg_3_8A:
    .byte "@2URGHH!God damn__",$0A                                  ; ACF3
Msg_3_8B:
    .byte "@1__",$0A                                                ; AD06
Msg_3_8C:
    .byte "@2Marlene__",$0A                                         ; AD0B
Msg_3_8D:
    .byte "@3__Barret_?Marlene\"                                    ; AD17
    .byte "is__I think Marleneis safe.",$0A                         ; AD2B
Msg_3_8E:
    .byte "@2__huh?",$0A                                            ; AD47
Msg_3_8F:
    .byte "@3Right before they\"                                    ; AD50
    .byte "took Aeris,she\"                                         ; AD64
    .byte "said,",$22,"Don't worry,\"                               ; AD73
    .byte "she's all right.\"                                       ; AD86
    .byte " She was probably\"                                      ; AD97
    .byte "talking about\"                                          ; ADA9
    .byte "Marlene.",$0A                                            ; ADB7
Msg_3_90:
    .byte "@2R,really!?",$0A                                        ; ADC0
Msg_3_91:
    .byte "@3But__",$0A                                             ; ADCD
Msg_3_92:
    .byte "@2Biggs__Wedge__\"                                       ; ADD5
    .byte "Jessie__",$0A                                            ; ADE6
Msg_3_93:
    .byte "@1All 3 of them were\"                                   ; ADEF
    .byte "in the pillar.",$0A                                      ; AE04
Msg_3_94:
    .byte "@2Think I don't know\"                                   ; AE13
    .byte "that?But__we,all ofus fought together.I don't wa"        ; AE28
    .byte "nna thinkof them as dead!",$0A                           ; AE58
Msg_3_95:
    .byte "@3And the other\"                                        ; AE72
    .byte "people in Sec.7.",$0A                                    ; AE82
Msg_3_96:
    .byte "@2This is all screwedup!They destroyed\"                 ; AE93
    .byte "an entire village\"                                      ; AEBA
    .byte "just to get to us!\"                                     ; AECC
    .byte "They killed so manypeople__",$0A                         ; AEDF
Msg_3_97:
    .byte "@3__are you saying\"                                     ; AEFB
    .byte "it's our fault?\"                                        ; AF0E
    .byte "Because AVALANCHE\"                                      ; AF1E
    .byte "was here?Innocent\"                                      ; AF30
    .byte "people lost their\"                                      ; AF42
    .byte "lives because of\"                                       ; AF54
    .byte "us?",$0A                                                 ; AF65
Msg_3_98:
    .byte "@2No,Tifa!That ain't\"                                   ; AF69
    .byte "it!Hell no!It ain'tus!It's the damn\"                    ; AF7E
    .byte "Shinra!It's never\"                                      ; AFA2
    .byte "been nobody but theShinra!They're eviland destro"        ; AFB4
    .byte "yin' our\"                                               ; AFE4
    .byte "planet just to__\"                                       ; AFED
    .byte "build their power\"                                      ; AFFE
    .byte "and line their own\"                                     ; B010
    .byte "damn pockets with\"                                      ; B023
    .byte "gold!They're gonna\"                                     ; B035
    .byte "kill this planet!\"                                      ; B048
    .byte "Our fight ain't\"                                        ; B05A
    .byte "never gonna be overuntil we get rid ofthem!",$0A         ; B06A
Msg_3_99:
    .byte "@3__I don't know.",$0A                                   ; B096
Msg_3_9A:
    .byte "@2What don't you\"                                       ; B0A8
    .byte "know!?You don't\"                                        ; B0B9
    .byte "believe me?",$0A                                         ; B0C9
Msg_3_9B:
    .byte "@3It's not that.I'm\"                                    ; B0D5
    .byte "not sure about__me.My feelings.",$0A                     ; B0E9
Msg_3_9C:
    .byte "@2An' what about you?",$0A                               ; B109
Msg_3_9E:
    .byte "@2Yo! Cloud!",$0A                                        ; B11F
Msg_4_63:
    .byte "Palmer:Oh man!",$0A                                      ; B12C
    .byte $30,$30,$30,$30,$30                                       ; B13B
Msg_3_9F:
    .byte "@3Oh!Aeris!",$0A                                         ; B140
Msg_3_A0:
    .byte "@2Oh yeah,that girl.\"                                   ; B14C
    .byte "What's up with her?",$0A                                 ; B161
Msg_3_A1:
    .byte "@3__I don't really\"                                     ; B175
    .byte "know__But she's theone I left Marlene\"                  ; B188
    .byte "with.",$0A                                               ; B1AE
Msg_3_A2:
    .byte "@2Tifa.There ain't noturnin' back now.",$0A              ; B1B4
Msg_3_A3:
    .byte "@3You're going to\"                                      ; B1DB
    .byte "help Aeris?",$0A                                         ; B1ED
Msg_3_A4:
    .byte "@1Yeah__But before\"                                     ; B1F9
    .byte "that,there's\"                                           ; B20C
    .byte "something I want toknow.",$0A                            ; B219
Msg_3_A5:
    .byte "@3What's that?",$0A                                      ; B232
Msg_3_A6:
    .byte "@1It's about the\"                                       ; B241
    .byte "Ancients__",$0A                                          ; B252
Msg_3_A7:
    .byte "@3Are you all right?",$0A                                ; B25D
Msg_3_A8:
    .byte "@2Pull it together,\"                                    ; B272
    .byte "man!",$0A                                                ; B286
Msg_3_A9:
    .byte "@1Aeris's home isn't\"                                   ; B28B
    .byte "far.Let's go.",$0A                                       ; B2A0
Msg_3_AA:
    .byte "@NCloud__wasn't it?",$0A                                 ; B2AE
Msg_3_AC:
    .byte "@NIt's about Aeris,\"                                    ; B2C2
    .byte "isn't it?",$0A                                           ; B2D6
Msg_3_AD:
    .byte "@1__Sorry.The Shinra\"                                   ; B2E0
    .byte "have her.",$0A                                           ; B2F5
Msg_3_AE:
    .byte "@NI know.They took\"                                     ; B2FF
    .byte "her from here.",$0A                                      ; B312
Msg_3_AF:
    .byte "@1They were here?",$0A                                   ; B321
Msg_3_B0:
    .byte "@NThat's what Aeris\"                                    ; B333
    .byte "wanted__",$0A                                            ; B347
Msg_3_B1:
    .byte "@1Why is Shinra afterAeris?",$0A                         ; B350
Msg_3_B2:
    .byte "@NAeris is an\"                                          ; B36C
    .byte "Ancient.The sole\"                                       ; B37A
    .byte "survivor.",$0A                                           ; B38B
Msg_3_B3:
    .byte "@2__What did you say?But,aren't you her\"                ; B395
    .byte "mother?",$0A                                             ; B3BD
Msg_3_B4:
    .byte "@N__Not her real\"                                       ; B3C5
    .byte "mother.Oh__it must\"                                     ; B3D6
    .byte "have been 15 years\"                                     ; B3E9
    .byte "ago__during the\"                                        ; B3FC
    .byte "war.My husband was\"                                     ; B40C
    .byte "sent to the front.\"                                     ; B41F
    .byte "One day,I went to\"                                      ; B432
    .byte "the station becauseI got a letter\"                      ; B444
    .byte "saying he was\"                                          ; B466
    .byte "coming home on\"                                         ; B474
    .byte "leave.But__My\"                                          ; B483
    .byte "husband never came\"                                     ; B491
    .byte "back.I wonder if\"                                       ; B4A4
    .byte "something happened\"                                     ; B4B5
    .byte "to him?No,I'm sure\"                                     ; B4C8
    .byte "his leave was just\"                                     ; B4DB
    .byte "canceled.I went to\"                                     ; B4EE
    .byte "the station\"                                            ; B501
    .byte "everyday.Then,one\"                                      ; B50D
    .byte "day__There was a\"                                       ; B51F
    .byte "woman lying on the\"                                     ; B530
    .byte "platform.A young\"                                       ; B543
    .byte "girl running aroundher,crying__You\"                     ; B554
    .byte "used to see this\"                                       ; B577
    .byte "sort of thing a lotduring the war.Her\"                  ; B588
    .byte "last words were,\"                                       ; B5AE
    .byte $22,"Please take Aeris\"                                  ; B5BF
    .byte "somewhere safe.",$22,"My\"                               ; B5D2
    .byte "husband never came\"                                     ; B5E5
    .byte "back.I had no\"                                          ; B5F8
    .byte "child.I was\"                                            ; B606
    .byte "probably lonely.So\"                                     ; B612
    .byte "I decided to take\"                                      ; B625
    .byte "her home with me.",$0A                                   ; B637
Msg_3_B5:
    .byte "Aeris and I became\"                                     ; B649
    .byte "close very quickly.That child loved totalk.She u"        ; B65C
    .byte "sed to\"                                                 ; B68C
    .byte "talk to me about\"                                       ; B693
    .byte "everything.She toldme she escaped formsome sort "        ; B6A4
    .byte "of\"                                                     ; B6D4
    .byte "research lab\"                                           ; B6D7
    .byte "somewhere.And that\"                                     ; B6E4
    .byte "her mother had\"                                         ; B6F7
    .byte "already returned tothe planet,so she\"                   ; B706
    .byte "wasn't lonely__and\"                                     ; B72B
    .byte "many other things.",$0A                                  ; B73E
Msg_3_B6:
    .byte "@2Returned to the\"                                      ; B751
    .byte "planet?",$0A                                             ; B763
Msg_3_B7:
    .byte "@NI didn't know what\"                                   ; B76B
    .byte "she meant.I asked\"                                      ; B780
    .byte "if she meant a starin the sky.But she\"                  ; B792
    .byte "said it was this\"                                       ; B7B8
    .byte "planet__She was a\"                                      ; B7C9
    .byte "mysterious child inmany ways__A lot\"                    ; B7DB
    .byte "had happened,but wewere happy!But I\"                    ; B7FF
    .byte "knew.I knew about\"                                      ; B823
    .byte "her mysterious\"                                         ; B835
    .byte "powers__She tried\"                                      ; B844
    .byte "so hard to hide it,so I acted as\"                       ; B856
    .byte "though I never\"                                         ; B877
    .byte "noticed.",$0A                                            ; B886
Msg_3_B8:
    .byte "@1It's amazing how\"                                     ; B88F
    .byte "she's avoided the\"                                      ; B8A2
    .byte "Shinra for all\"                                         ; B8B4
    .byte "these years__",$0A                                       ; B8C3
Msg_3_B9:
    .byte "@NThe Shinra needed\"                                    ; B8D1
    .byte "her.So I guess theywouldn't harm her.",$0A               ; B8E5
Msg_3_BA:
    .byte "@3But,why now__",$0A                                     ; B90B
Msg_3_BB:
    .byte "@NShe brought a\"                                        ; B91B
    .byte "little girl here\"                                       ; B92B
    .byte "with her.On the wayhere,Tseng found\"                    ; B93C
    .byte "them.She decided togo to the Shinra inexchange f"        ; B960
    .byte "or the\"                                                 ; B990
    .byte "little girl's\"                                          ; B997
    .byte "safety.",$0A                                             ; B9A5
Msg_3_BC:
    .byte "@1Must be Marlene.",$0A                                  ; B9AD
Msg_3_BD:
    .byte "@2Marlene!Aeris was\"                                    ; B9C0
    .byte "caught because of\"                                      ; B9D4
    .byte "Marlene!?I'm sorry.Marlene's my\"                        ; B9E6
    .byte "daughter.I'm__\"                                         ; BA06
    .byte "really__sorry__",$0A                                     ; BA15
Msg_3_BE:
    .byte "@NYou're her father!?How in the world\"                  ; BA25
    .byte "could you ever\"                                         ; BA4B
    .byte "leave a child alonelike that!?",$0A                      ; BA5A
Msg_3_BF:
    .byte "@2__please don't\"                                       ; BA79
    .byte "start with that.I\"                                      ; BA8A
    .byte "think about it all\"                                     ; BA9C
    .byte "the time.What wouldhappen to Marlene,\"                  ; BAAF
    .byte "if I__But you gottaunderstand\"                          ; BAD5
    .byte "somethin'__I don't\"                                     ; BAF3
    .byte "got an answer.I\"                                        ; BB06
    .byte "wanna be with\"                                          ; BB16
    .byte "Marlene__But I\"                                         ; BB24
    .byte "gotta fight.'Cause\"                                     ; BB33
    .byte "if I don't__the\"                                        ; BB46
    .byte "planet's gonna die.So I'm gonna keep\"                   ; BB56
    .byte "fightin'!But,I'm\"                                       ; BB7B
    .byte "worried 'bout\"                                          ; BB8C
    .byte "Marlene.I really\"                                       ; BB9A
    .byte "just wanna be with\"                                     ; BBAB
    .byte "her__always.See?I'mgoin' in circles,\"                   ; BBBE
    .byte "now.",$0A                                                ; BBE3
Msg_3_C0:
    .byte "@NI think I\"                                            ; BBE8
    .byte "understand what\"                                        ; BBF4
    .byte "you're saying__\"                                        ; BC04
    .byte "She's upstairs\"                                         ; BC14
    .byte "asleep.Why don't\"                                       ; BC23
    .byte "you go and see her.",$0A                                 ; BC34
Msg_3_C1:
    .byte "@3It's my fault__I\"                                     ; BC48
    .byte "was the one who gotAeris involved in\"                   ; BC5B
    .byte "this.",$0A                                               ; BC80
Msg_3_C2:
    .byte "@NDon't say that.\"                                      ; BC86
    .byte "Aeris doesn't thinkthat.",$0A                            ; BC98
Msg_3_C3:
    .byte "@2I'm so glad__I'm soglad you're all\"                   ; BCB1
    .byte "right__",$0A                                             ; BCD6
Msg_3_C4:
    .byte "@;Daddy,don't cry.\"                                     ; BCDE
    .byte "Your whiskers hurt!",$0A                                 ; BCF1
Msg_3_C5:
    .byte "@2Cloud!",$0A                                            ; BD05
Msg_3_C6:
    .byte "@1?",$0A                                                 ; BD0E
Msg_3_C7:
    .byte "@2You gonna go help\"                                    ; BD12
    .byte "Aeris,right?She's\"                                      ; BD26
    .byte "done so much for\"                                       ; BD38
    .byte "me__If it's the\"                                        ; BD49
    .byte "Shinra you're\"                                          ; BD59
    .byte "dealin' with,I\"                                         ; BD67
    .byte "can't just sit\"                                         ; BD76
    .byte "here!I'm comin',\"                                       ; BD85
    .byte "too!",$0A                                                ; BD96
Msg_3_C8:
    .byte "@;Guess what?Guess\"                                     ; BD9B
    .byte "what?Aeris was\"                                         ; BDAE
    .byte "asking me lots of\"                                      ; BDBD
    .byte "questions.Like whatkind of person\"                      ; BDCF
    .byte "Cloud is.I bet she\"                                     ; BDF1
    .byte "likes you,Cloud!",$0A                                    ; BE04
Msg_3_C9:
    .byte "@1Let's hope so.",$0A                                    ; BE15
Msg_3_CA:
    .byte "@;I won't tell Tifa.",$0A                                ; BE26
Msg_3_CB:
    .byte "@3You're going after\"                                   ; BE3B
    .byte "Aeris,right?",$0A                                        ; BE50
Msg_3_CC:
    .byte "@1Yeah.",$0A                                             ; BE5D
Msg_3_CD:
    .byte "@3I'm going with you.",$0A                               ; BE65
Msg_3_CE:
    .byte "@1We're going right\"                                    ; BE7B
    .byte "into Shinra HQ__Yougotta be prepared\"                   ; BE8F
    .byte "for the worst.",$0A                                      ; BEB4
Msg_3_CF:
    .byte "@3I know.Right now,I\"                                   ; BEC3
    .byte "feel I have to pushmyself to the\"                       ; BED8
    .byte "limit.If I stayed\"                                      ; BEF9
    .byte "here__I'll go\"                                          ; BF0B
    .byte "crazy.",$0A                                              ; BF19
Msg_3_D0:
    .byte "@2Sorry,but can you\"                                    ; BF20
    .byte "take care of\"                                           ; BF34
    .byte "Marlene a bit\"                                          ; BF41
    .byte "longer?",$0A                                             ; BF4F
Msg_3_D1:
    .byte "@NYes,I don't mind.",$0A                                 ; BF57
Msg_3_D2:
    .byte "@2This place is\"                                        ; BF6B
    .byte "dangerous now.You\"                                      ; BF7B
    .byte "better go somewhereelse.",$0A                            ; BF8D
Msg_3_D3:
    .byte "@N__You're right.But\"                                   ; BFA6
    .byte "promise me that\"                                        ; BFBB
    .byte "you'll come back toher.Don't get\"                       ; BFCB
    .byte "yourself killed.",$0A                                    ; BFEC
Msg_3_D4:
    .byte "@3How do we get to\"                                     ; BFFD
    .byte "the Shinra\"                                             ; C010
    .byte "Building?",$0A                                           ; C01B
Msg_3_D5:
    .byte "@2There ain't no\"                                       ; C025
    .byte "train that goes up\"                                     ; C036
    .byte "there anymore__\"                                        ; C049
    .byte "Well,let's just go\"                                     ; C059
    .byte "to Wall Market.We\"                                      ; C06C
    .byte "might be able to\"                                       ; C07E
    .byte "find something\"                                         ; C08F
    .byte "there.",$0A                                              ; C09E
Msg_3_D6:
    .byte "You goin' up to theplate?You better\"                    ; C0A5
    .byte "have a battery.",$0A                                     ; C0C9
Msg_3_D7:
    .byte "@1You're gonna sell\"                                    ; C0D9
    .byte "me something you\"                                       ; C0ED
    .byte "just found?",$0A                                         ; C0FE
Msg_3_D8:
    .byte "Hey,you knew?But I\"                                     ; C10A
    .byte "repaired it,so it'sall right.",$0A                       ; C11D
Msg_3_D9:
    .byte "@1Why do I need a\"                                      ; C13B
    .byte "battery to climb upto the plate?",$0A                    ; C14D
Msg_3_DA:
    .byte "You'll find out\"                                        ; C16E
    .byte "when you get there.How 'bout 100G for\"                  ; C17E
    .byte "one?",$0A                                                ; C1A4
Msg_3_DC:
    .byte "Yes             No              ",$0A                    ; C1A9
Msg_3_DD:
    .byte "Buy",$0A                                                 ; C1CA
Msg_3_DE:
    .byte "Buy",$0A                                                 ; C1CE
Msg_3_DF:
    .byte "@1All right,I'll takethem.",$0A                          ; C1D2
Msg_3_E0:
    .byte "Everyone climbed upthis wire.Looks\"                     ; C1ED
    .byte "scary__Brr.",$0A                                         ; C210
Msg_3_E1:
    .byte "@3Can we climb it?",$0A                                  ; C21C
Msg_3_E2:
    .byte "Yeah.It leads to\"                                       ; C22F
    .byte "the Upper World.",$0A                                    ; C240
Msg_3_E3:
    .byte "@2Awright!We'll climbthis wire!",$0A                     ; C251
Msg_3_E4:
    .byte "@1There's no way we\"                                    ; C271
    .byte "can do this.You\"                                        ; C285
    .byte "know how far it\"                                        ; C295
    .byte "goes up?",$0A                                            ; C2A5
Msg_3_E5:
    .byte "@2There IS a way!\"                                      ; C2AE
    .byte "Look!What's that\"                                       ; C2C0
    .byte "look like?",$0A                                          ; C2D1
Msg_3_E6:
    .byte "@1Just a normal wire.",$0A                               ; C2DC
Msg_3_E7:
    .byte "@2Oh yeah?Well to me\"                                   ; C2F2
    .byte "it looks like a\"                                        ; C307
    .byte "golden shiny wire\"                                      ; C317
    .byte "of hope.",$0A                                            ; C329
Msg_3_E8:
    .byte "@3You're right.This\"                                    ; C332
    .byte "is the only way to\"                                     ; C346
    .byte "save Aeris__",$0A                                        ; C359
Msg_3_E9:
    .byte "@1Ok,that was a bad\"                                    ; C366
    .byte "analogy,but,Barret,I understand how\"                    ; C37A
    .byte "you feel.Let's go!",$0A                                  ; C39E
Msg_3_EA:
    .byte "@1We can't climb any\"                                   ; C3B1
    .byte "more__",$0A                                              ; C3C6
Msg_3_EB:
    .byte "@3We could reach thatwire if__Oh,we'd\"                  ; C3CD
    .byte "need a battery\"                                         ; C3F3
    .byte "here__",$0A                                              ; C402
Msg_3_EC:
    .byte "@2Dammit!Now how do\"                                    ; C409
    .byte "we get up!?",$0A                                         ; C41D
Msg_3_ED:
    .byte "@3It worked!Now we\"                                     ; C429
    .byte "can reach it__",$0A                                      ; C43C
Msg_3_EE:
    .byte "@2Hey,you oughta knowthis building well.",$0A            ; C44B
Msg_3_EF:
    .byte "@1__Not really,now\"                                     ; C474
    .byte "that I think about\"                                     ; C487
    .byte "it.This's the firsttime I've ever beento the HQ.",$0A    ; C49A
Msg_3_F0:
    .byte "@2I heard about this\"                                   ; C4CB
    .byte "place before.Every\"                                     ; C4E0
    .byte "floor above the\"                                        ; C4F3
    .byte "60th is special andnot easy to get to\"                  ; C503
    .byte "even for employees.Must be where they\"                  ; C529
    .byte "took Aeris.The\"                                         ; C54F
    .byte "security's pretty\"                                      ; C55E
    .byte "light now.Awright,\"                                     ; C570
    .byte "let's go!",$0A                                           ; C583
Msg_3_F1:
    .byte "@3Wait a second!\"                                       ; C58D
    .byte "You're not thinkingof just going rightthrough th"        ; C59E
    .byte "e main\"                                                 ; C5CE
    .byte "entrance,are you?",$0A                                   ; C5D5
Msg_3_F2:
    .byte "@2Well what else doesit look like!?I'm\"                 ; C5E7
    .byte "gonna kick some\"                                        ; C60E
    .byte "Shinra butt and__",$0A                                   ; C61E
Msg_3_F3:
    .byte "@3That's not going towork!We've got to\"                 ; C630
    .byte "find another way__",$0A                                  ; C657
Msg_3_F4:
    .byte "@2Ain't gonna be no\"                                    ; C66A
    .byte "other way!If we\"                                        ; C67E
    .byte "keep wastin' time\"                                      ; C68E
    .byte "like this,\"                                             ; C6A0
    .byte "Aeris'll__",$0A                                          ; C6AB
Msg_3_F5:
    .byte "@3I know that!But if\"                                   ; C6B6
    .byte "we get caught\"                                          ; C6CB
    .byte "here__Hey,Cloud__\"                                      ; C6D9
    .byte "What should we do?",$0A                                  ; C6EB
Msg_3_F6:
    .byte "Bust on in      Sneak in quietly",$0A                    ; C6FE
Msg_3_F7:
    .byte "@1Let's sneak in\"                                       ; C71F
    .byte "quietly.",$0A                                            ; C730
Msg_3_F8:
    .byte "@1Let's bust on in!",$0A                                 ; C739
Msg_3_F9:
    .byte "@2That's more like\"                                     ; C74D
    .byte "it!C'mon,let's go!",$0A                                  ; C760
Msg_3_FA:
    .byte "Excuse me!If you\"                                       ; C773
    .byte "don't have an\"                                          ; C784
    .byte "appointment,you'll\"                                     ; C792
    .byte "just have to__",$0A                                      ; C7A5
Msg_3_FB:
    .byte "Barret!?This isn't\"                                     ; C7B4
    .byte "good!",$0A                                               ; C7C7
    .byte $FF,$FF                                                   ; C7CD
MsgTable_4:
    .word Msg_4_00, Msg_4_01, Msg_4_02, Msg_4_03                    ; C7CF
    .word Msg_4_04, Msg_4_05, Msg_4_06, Msg_4_07                    ; C7D7
    .word Msg_4_08, Msg_4_09, Msg_4_0A, Msg_4_0B                    ; C7DF
    .word Msg_4_0C, Msg_4_0D, Msg_4_0E, Msg_4_0F                    ; C7E7
    .word Msg_4_10, Msg_4_11, Msg_4_12, Msg_4_13                    ; C7EF
    .word Msg_4_14, Msg_4_15, Msg_4_16, Msg_4_17                    ; C7F7
    .word Msg_4_18, Msg_4_19, Msg_4_1A, Msg_4_1B                    ; C7FF
    .word Msg_4_1C, Msg_4_1D, Msg_4_1E, Msg_4_1F                    ; C807
    .word Msg_4_20, Msg_4_21, Msg_4_22, Msg_4_23                    ; C80F
    .word Msg_4_24, Msg_4_25, Msg_4_26, Msg_4_27                    ; C817
    .word Msg_4_28, Msg_4_29, Msg_4_2A, Msg_4_2B                    ; C81F
    .word Msg_4_2C, Msg_4_2D, Msg_4_2E, Msg_4_2F                    ; C827
    .word Msg_4_30, Msg_4_31, Msg_4_32, Msg_4_33                    ; C82F
    .word Msg_4_34, Msg_4_35, Msg_4_36, Msg_4_37                    ; C837
    .word Msg_4_38, Msg_4_39, Msg_4_3A, Msg_4_3B                    ; C83F
    .word Msg_4_3C, Msg_4_3D, Msg_4_3E, Msg_4_3F                    ; C847
    .word Msg_4_40, Msg_4_41, Msg_4_3E, Msg_4_43                    ; C84F
    .word Msg_4_44, Msg_4_45, Msg_4_46, Msg_4_47                    ; C857
    .word Msg_4_48, Msg_4_49, Msg_4_4A, Msg_4_4B                    ; C85F
    .word Msg_4_4C, Msg_4_4D, Msg_4_4E, Msg_4_4F                    ; C867
    .word Msg_4_50, Msg_4_51, Msg_4_52, Msg_4_53                    ; C86F
    .word Msg_4_54, Msg_4_55, Msg_4_56, Msg_4_57                    ; C877
    .word Msg_4_58, Msg_4_59, Msg_4_5A, Msg_4_5B                    ; C87F
    .word Msg_4_5C, Msg_4_5D, Msg_4_5E, Msg_4_5F                    ; C887
    .word Msg_4_60, Msg_4_61, Msg_4_62, Msg_4_63                    ; C88F
    .word Msg_4_64, Msg_4_65, Msg_4_66, Msg_4_67                    ; C897
    .word Msg_4_68, Msg_4_69, Msg_4_6A, Msg_4_6B                    ; C89F
    .word Msg_4_6C, Msg_4_6D, Msg_4_6E, Msg_4_6F                    ; C8A7
    .word Msg_4_70, Msg_4_71, Msg_4_72, Msg_4_73                    ; C8AF
    .word Msg_4_74, Msg_4_75, Msg_4_76, Msg_4_77                    ; C8B7
    .word Msg_4_78, Msg_4_79, Msg_4_7A, Msg_4_7B                    ; C8BF
    .word Msg_4_7C, Msg_4_7D, Msg_4_7E, Msg_4_7F                    ; C8C7
    .word Msg_4_80, Msg_4_81, Msg_4_82, Msg_4_83                    ; C8CF
    .word Msg_4_84, Msg_4_85, Msg_4_86, Msg_4_87                    ; C8D7
    .word Msg_4_88, Msg_4_89, Msg_4_8A, Msg_4_8B                    ; C8DF
    .word Msg_4_8C, Msg_4_8D, Msg_4_8E, Msg_4_8F                    ; C8E7
    .word Msg_4_90, Msg_4_91, Msg_4_92, Msg_4_93                    ; C8EF
    .word Msg_4_94, Msg_4_95, Msg_4_96, Msg_4_97                    ; C8F7
    .word Msg_4_98, Msg_4_99, Msg_4_9A, Msg_4_9B                    ; C8FF
    .word Msg_4_9C, Msg_4_9D, Msg_4_9E, Msg_4_9F                    ; C907
    .word Msg_4_A0, Msg_4_A1, Msg_4_A2, Msg_4_A3                    ; C90F
    .word Msg_4_A4, Msg_4_A5, Msg_4_A6, Msg_4_A7                    ; C917
    .word Msg_4_A8, Msg_4_A9, Msg_4_AA, Msg_4_AB                    ; C91F
    .word Msg_4_AC, Msg_4_AD, Msg_4_AE, Msg_4_AF                    ; C927
    .word Msg_4_B0, Msg_4_B1, Msg_4_B2, Msg_4_B3                    ; C92F
    .word Msg_4_B4, Msg_4_B5, Msg_4_B6, Msg_4_B7                    ; C937
    .word Msg_4_B8, Msg_4_B9, Msg_4_BA, Msg_4_BB                    ; C93F
    .word Msg_4_BC, Msg_4_BD, Msg_4_BE, Msg_4_BF                    ; C947
    .word Msg_4_C0, Msg_4_C0+30, Msg_4_C2, Msg_4_C3                 ; C94F
    .word Msg_4_C4, Msg_4_C5, Msg_4_C6, Msg_4_C7                    ; C957
    .word Msg_4_C8, Msg_4_C9, Msg_4_CA, Msg_4_CB                    ; C95F
    .word Msg_4_CC, Msg_4_CD, Msg_4_CE, Msg_4_CF                    ; C967
    .word Msg_4_D0, Msg_4_D1, Msg_4_D2, Msg_4_D3                    ; C96F
    .word Msg_4_D4, Msg_4_D5, Msg_4_D6, Msg_4_D7                    ; C977
    .word Msg_4_D8, Msg_4_D9, Msg_4_DA, Msg_4_DB                    ; C97F
    .word Msg_4_DC, Msg_4_DD, Msg_4_DE, Msg_4_DF                    ; C987
    .word Msg_4_E0, Msg_4_E1, Msg_4_E2, Msg_4_E3                    ; C98F
    .word Msg_4_E4, Msg_4_E5, Msg_4_E6, Msg_4_E7                    ; C997
    .word Msg_4_E8, Msg_4_E9, Msg_4_EA, Msg_4_EB                    ; C99F
    .word Msg_4_EC, Msg_4_ED, Msg_4_EE, Msg_4_EF                    ; C9A7
    .word Msg_4_F0, Msg_4_F1, Msg_4_F2, Msg_4_F3                    ; C9AF
    .word Msg_4_4D, Msg_4_F5, Msg_4_F6                              ; C9B7
Msg_4_00:
    .byte "@2Don't need no\"                                        ; C9BD
    .byte "appointment__This\"                                      ; C9CD
    .byte "is a 'mergency!\"                                        ; C9DF
    .byte "Anyone who don't\"                                       ; C9EF
    .byte "wanna get their\"                                        ; CA00
    .byte "face bashed in\"                                         ; CA10
    .byte "better git outta\"                                       ; CA1F
    .byte "the way!",$0A                                            ; CA30
Msg_4_01:
    .byte "Who do they think\"                                      ; CA39
    .byte "they are?",$0A                                           ; CA4B
Msg_4_02:
    .byte "@LGuard: Hey, you\"                                      ; CA55
    .byte "don't think that's\"                                     ; CA67
    .byte "AVALANCHE?\"                                             ; CA7A
    .byte "Intruders!Sieze\"                                        ; CA85
    .byte "them!",$0A                                               ; CA95
Msg_4_03:
    .byte "@2Let's go to the\"                                      ; CA9B
    .byte "top!",$0A                                                ; CAAD
Msg_4_04:
    .byte "@1We should use the\"                                    ; CAB2
    .byte "elevators if we\"                                        ; CAC6
    .byte "can.",$0A                                                ; CAD6
Msg_4_05:
    .byte "@1Let's sneak in\"                                       ; CADB
    .byte "quietly.",$0A                                            ; CAEC
Msg_4_06:
    .byte "@3See?Let's be\"                                         ; CAF5
    .byte "careful and find a\"                                     ; CB04
    .byte "different route!",$0A                                    ; CB17
Msg_4_07:
    .byte "@2Yo__You really\"                                       ; CB28
    .byte "gonna take these\"                                       ; CB39
    .byte "stairs all the way\"                                     ; CB4A
    .byte "up?",$0A                                                 ; CB5D
Msg_4_08:
    .byte "@3Well we've got to\"                                    ; CB61
    .byte "get to Aeris to\"                                        ; CB75
    .byte "help her somehow.",$0A                                   ; CB85
Msg_4_09:
    .byte "@2Talk about out of\"                                    ; CB97
    .byte "the way__",$0A                                           ; CBAB
Msg_4_0A:
    .byte "@3I don't have time\"                                    ; CBB5
    .byte "to argue with you!\"                                     ; CBC9
    .byte "I'm going!",$0A                                          ; CBDC
Msg_4_0B:
    .byte "@2Y,yo,Tifa!Don't go\"                                   ; CBE7
    .byte "off alone!",$0A                                          ; CBFC
Msg_4_0C:
    .byte "@2Don't know__why thehell__we gotta\"                    ; CC07
    .byte "climb__",$0A                                             ; CC2B
Msg_4_0D:
    .byte "@1__because we don't\"                                   ; CC33
    .byte "want to start a\"                                        ; CC48
    .byte "commotion until\"                                        ; CC58
    .byte "we've saved Aeris.Idoubt that's\"                        ; CC68
    .byte "possible though__",$0A                                   ; CC88
Msg_4_0E:
    .byte "@2__heh heh heh.",$0A                                    ; CC9A
Msg_4_0F:
    .byte "@1Knock it off.You'regiving me the\"                     ; CCAB
    .byte "creeps.",$0A                                             ; CCCE
Msg_4_10:
    .byte "@2So even you will\"                                     ; CCD6
    .byte "fight for someone\"                                      ; CCE9
    .byte "else.I had you\"                                         ; CCFB
    .byte "figured wrong I\"                                        ; CD0A
    .byte "guess.",$0A                                              ; CD1A
Msg_4_11:
    .byte "@1Who cares what you\"                                   ; CD21
    .byte "figured!",$0A                                            ; CD36
Msg_4_12:
    .byte "@2I'm just sayin'\"                                      ; CD3F
    .byte "mebbe I was wrong__",$0A                                 ; CD51
Msg_4_13:
    .byte "@3Heh heh heh__",$0A                                     ; CD65
Msg_4_14:
    .byte "@1What's that\"                                          ; CD75
    .byte "supposed to mean,\"                                      ; CD83
    .byte "Tifa?",$0A                                               ; CD95
Msg_4_15:
    .byte "@2How much farther dothese stairs go on?",$0A            ; CD9B
Msg_4_16:
    .byte "@3Why don't you ask\"                                    ; CDC4
    .byte "them?",$0A                                               ; CDD8
Msg_4_17:
    .byte "@2It's not one of\"                                      ; CDDE
    .byte "them endless\"                                           ; CDF0
    .byte "stairways or\"                                           ; CDFD
    .byte "somethin',d'ya\"                                         ; CE0A
    .byte "think?",$0A                                              ; CE19
Msg_4_18:
    .byte "@3Of course not!",$0A                                    ; CE20
Msg_4_19:
    .byte "@2Right__couldn't be\"                                   ; CE31
    .byte "that__",$0A                                              ; CE46
Msg_4_1A:
    .byte "@2Are we there yet?",$0A                                 ; CE4D
Msg_4_1B:
    .byte "@3Not yet.",$0A                                          ; CE61
Msg_4_1C:
    .byte "@2__we close? ",$0A                                      ; CE6C
Msg_4_1D:
    .byte "@3I said not yet!",$0A                                   ; CE7B
Msg_4_1E:
    .byte "@2Yo__",$0A                                              ; CE8D
Msg_4_1F:
    .byte "@3Look,don't even\"                                      ; CE94
    .byte "ask!We're way way\"                                      ; CEA6
    .byte "way way far away\"                                       ; CEB8
    .byte "from being there,\"                                      ; CEC9
    .byte "OK!?",$0A                                                ; CEDB
Msg_4_20:
    .byte "@2Damn,man!I've had\"                                    ; CEE0
    .byte "it!I'm going back!",$0A                                  ; CEF4
Msg_4_21:
    .byte "@3And take just as\"                                     ; CF07
    .byte "long going down as\"                                     ; CF1A
    .byte "you did coming up?",$0A                                  ; CF2D
Msg_4_22:
    .byte "@2__",$0A                                                ; CF40
Msg_4_23:
    .byte "@3C'mon,Barret.Pull\"                                    ; CF45
    .byte "it together!",$0A                                        ; CF59
Msg_4_24:
    .byte "@2Yeah,well all I\"                                      ; CF66
    .byte "know is I'm just\"                                       ; CF78
    .byte "flesh 'n' blood__\"                                      ; CF89
    .byte "'cept for this arm\"                                     ; CF9B
    .byte "of mine.Don't treatme like I'm some\"                    ; CFAE
    .byte "ex-member of\"                                           ; CFD2
    .byte "SOLDIER or\"                                             ; CFDF
    .byte "somethin'__",$0A                                         ; CFEA
Msg_4_25:
    .byte "@3What about me!?I'm\"                                   ; CFF6
    .byte "human too!Oh,do\"                                        ; D00B
    .byte "what you want,I'm\"                                      ; D01B
    .byte "going on!",$0A                                           ; D02D
Msg_4_26:
    .byte "@2What're ya\"                                           ; D037
    .byte "ignorant?I didn't\"                                      ; D044
    .byte "mean that__",$0A                                         ; D056
Msg_4_27:
    .byte "@3All right,all\"                                        ; D062
    .byte "right!",$0A                                              ; D072
Msg_4_28:
    .byte "@3Cloud,you go on\"                                      ; D079
    .byte "ahead too!",$0A                                          ; D08B
Msg_4_29:
    .byte "@2Yo__What floor is\"                                    ; D096
    .byte "this?",$0A                                               ; D0AA
Msg_4_2A:
    .byte "@3__I gave up\"                                          ; D0B0
    .byte "counting.",$0A                                           ; D0BE
Msg_4_2B:
    .byte "@2Why they gotta\"                                       ; D0C8
    .byte "build these\"                                            ; D0D9
    .byte "buildings so damn\"                                      ; D0E5
    .byte "tall?That Shinra__\"                                     ; D0F7
    .byte "They're just no\"                                        ; D10A
    .byte "damn good.",$0A                                          ; D11A
Msg_4_2C:
    .byte "@3__",$0A                                                ; D125
Msg_4_2D:
    .byte "@2huff__Man,I'm\"                                        ; D12A
    .byte "beat__Marlene,Daddywanted to see your\"                  ; D13A
    .byte "face one more\"                                          ; D160
    .byte "time__",$0A                                              ; D16E
Msg_4_2E:
    .byte "@3Would you stop\"                                       ; D175
    .byte "acting like a\"                                          ; D186
    .byte "retard and climb?\"                                      ; D194
    .byte "It's just a bit\"                                        ; D1A6
    .byte "more!__maybe.",$0A                                       ; D1B6
Msg_4_2F:
    .byte "@2F__finally__M__madeit__N__never wanna\"                ; D1C4
    .byte "see__no more stairsthe rest of my\"                      ; D1EC
    .byte "life__",$0A                                              ; D20E
Msg_4_30:
    .byte "@3huff__puff__this\"                                     ; D215
    .byte "really takes it outof you__But this isit.We'd be"        ; D228
    .byte "tter get\"                                               ; D258
    .byte "ready_!",$0A                                             ; D261
Msg_4_31:
    .byte "@LGuard: Destroy the intruders!",$0A                     ; D269
Msg_4_32:
    .byte "@1What's this?",$0A                                      ; D289
Msg_4_33:
    .byte "Got 61F Card.",$0A                                       ; D298
Msg_4_34:
    .byte "@2This is the real\"                                     ; D2A6
    .byte "thing.Don't let\"                                        ; D2B9
    .byte "your guard down.",$0A                                    ; D2C9
Msg_4_35:
    .byte "@3I hope Aeris is allright.",$0A                         ; D2DA
Msg_4_36:
    .byte "What's keeping her?Did she forget her\"                  ; D2F6
    .byte "keycard?",$0A                                            ; D31C
Msg_4_37:
    .byte "Even employees\"                                         ; D325
    .byte "can't walk around\"                                      ; D334
    .byte "above the 60th\"                                         ; D346
    .byte "floor without a\"                                        ; D355
    .byte "keycard__",$0A                                           ; D365
Msg_4_38:
    .byte "This is the lounge\"                                     ; D36F
    .byte "floor.Above us are\"                                     ; D382
    .byte "the special floors\"                                     ; D395
    .byte "for the big wigs inthe company.",$0A                     ; D3A8
Msg_4_39:
    .byte "It's tough working\"                                     ; D3C8
    .byte "under someone.Tiresyou out.",$0A                         ; D3DB
Msg_4_3A:
    .byte "I thought I heard aruckus downstairs aminute ago"        ; D3F7
    .byte ".Do you\"                                                ; D427
    .byte "know what that was\"                                     ; D42F
    .byte "all about?",$0A                                          ; D442
Msg_4_3B:
    .byte "No idea.But no needto worry because\"                    ; D44D
    .byte "everything above\"                                       ; D471
    .byte "the 60th floor is\"                                      ; D482
    .byte "safe.",$0A                                               ; D494
Msg_4_3C:
    .byte "The hell are you?\"                                      ; D49A
    .byte "What're you doin'\"                                      ; D4AC
    .byte "around here?",$0A                                        ; D4BE
Msg_4_3D:
    .byte "Where's Aeris?  __               ",$0A                   ; D4CB
Msg_4_3E:
    .byte "__",$0A                                                  ; D4ED
Msg_4_3F:
    .byte "Where's Aeris?",$0A                                      ; D4F0
Msg_4_40:
    .byte "@1Where's Aeris?",$0A                                    ; D4FF
Msg_4_41:
    .byte "Aeris,you mean thatkid.The\"                             ; D510
    .byte "receptionist?Yeah,Iwas starting to\"                     ; D52B
    .byte "worry about her\"                                        ; D54E
    .byte "myself.She's\"                                           ; D55E
    .byte "new and is having\"                                      ; D56B
    .byte "trouble with\"                                           ; D57D
    .byte "her new job.wait,\"                                      ; D58A
    .byte "she's not?It's\"                                         ; D59C
    .byte "someone else?",$0A                                       ; D5AB
Msg_4_43:
    .byte "Oh,I see.So you\"                                        ; D5B9
    .byte "must be the whatchacall it__Shinra,IncRepair Div"        ; D5C9
    .byte "ision!Youknow,it looks like\"                            ; D5F9
    .byte "this building is\"                                       ; D615
    .byte "starting to fall\"                                       ; D626
    .byte "apart.This door wasjust pushed open.\"                   ; D637
    .byte "You ought to fix\"                                       ; D65C
    .byte "this right away.Oh\"                                     ; D66D
    .byte "yeah,and take a\"                                        ; D680
    .byte "look on the other\"                                      ; D690
    .byte "floors too.I'll\"                                        ; D6A2
    .byte "give you this.",$0A                                      ; D6B2
Msg_4_44:
    .byte "Got 62F Card.",$0A                                       ; D6C1
Msg_4_45:
    .byte "I don't remember\"                                       ; D6CF
    .byte "seeing your face\"                                       ; D6E0
    .byte "here.You new here?\"                                     ; D6F1
    .byte "Say,you're cute.Letme teach you some__things.",$0A       ; D704
Msg_4_46:
    .byte "@1Things?",$0A                                           ; D732
Msg_4_47:
    .byte "Wipe that stupid\"                                       ; D73C
    .byte "look off your face.I was only going toteach you "        ; D74D
    .byte "how to\"                                                 ; D77D
    .byte "get to the next\"                                        ; D784
    .byte "floor.The higher\"                                       ; D794
    .byte "ups in the company\"                                     ; D7A5
    .byte "use the floors\"                                         ; D7B8
    .byte "above the 60th\"                                         ; D7C7
    .byte "floor.But You can'tget there without akeycard.Ge"        ; D7D6
    .byte "t a\"                                                    ; D806
    .byte "keycard and you canuse the elevators\"                   ; D80A
    .byte "freely.Just\"                                            ; D82F
    .byte "remember there are\"                                     ; D83B
    .byte "different types of\"                                     ; D84E
    .byte "cards.One keycard\"                                      ; D861
    .byte "won't let you go\"                                       ; D873
    .byte "everywhere.For\"                                         ; D884
    .byte "example,Keycard 60\"                                     ; D893
    .byte "only takes you to\"                                      ; D8A6
    .byte "the 60th floor.\"                                        ; D8B8
    .byte "Keycard 65 only\"                                        ; D8C8
    .byte "takes you to the\"                                       ; D8D8
    .byte "65th floor.It's a\"                                      ; D8E9
    .byte "security system\"                                        ; D8FB
    .byte "worthy of Shinra.\"                                      ; D90B
    .byte "After all,all the\"                                      ; D91D
    .byte "power in Midgar andthe world,for that\"                  ; D92F
    .byte "matter,is\"                                              ; D955
    .byte "controlled by them.Oh,I have to go.\"                    ; D95F
    .byte "Gotta get back to\"                                      ; D983
    .byte "work!",$0A                                               ; D995
Msg_4_48:
    .byte "@IHart:How do you do?This is the Midgar\"                ; D99B
    .byte "Mayor's Office.\"                                        ; D9C3
    .byte "Mayor Domino is in\"                                     ; D9D3
    .byte "his office.I am theDeputy Mayor.If youshould hav"        ; D9E6
    .byte "e any\"                                                  ; DA16
    .byte "questions feel freeto ask me__",$0A                      ; DA1C
Msg_4_49:
    .byte "@HDomino:Hmm?Oh,and\"                                    ; DA3B
    .byte "who might you be?\"                                      ; DA4F
    .byte "You all must be\"                                        ; DA61
    .byte "those__ahem__Me?I'mDomino,the Mayor ofMidgar.Act"        ; DA71
    .byte "ually,I'mMayor in name only.The city and\"               ; DAA1
    .byte "everything in it isreally run by\"                       ; DACA
    .byte "Shinra,Inc.My only\"                                     ; DAEB
    .byte "real job is\"                                            ; DAFE
    .byte "watching over\"                                          ; DB0A
    .byte "Shinra's\"                                               ; DB18
    .byte "documents__Me!The\"                                      ; DB21
    .byte "Mayor!A librarian!\"                                     ; DB33
    .byte "Ohh__You want to\"                                       ; DB46
    .byte "get upstairs?I tellyou what,if you canguess the "        ; DB57
    .byte "password,I'll give you my\"                              ; DB87
    .byte "keycard.",$0A                                            ; DBA1
Msg_4_4A:
    .byte "@1What?",$0A                                             ; DBAA
Msg_4_4B:
    .byte "@HA:MAKO\"                                               ; DBB2
    .byte "B:BEST\"                                                 ; DBBB
    .byte "(Look for clues to this)",$0A                            ; DBC2
Msg_4_4C:
    .byte "@IDid you speak with\"                                   ; DBDB
    .byte "the Mayor?What?A\"                                       ; DBF0
    .byte "password?Oh,I get\"                                      ; DC01
    .byte "it__He's got way\"                                       ; DC13
    .byte "too much time on\"                                       ; DC24
    .byte "his hands.But you\"                                      ; DC35
    .byte "can't really blame\"                                     ; DC47
    .byte "him.Everything in\"                                      ; DC5A
    .byte "Midgar is\"                                              ; DC6C
    .byte "controlled by Pres.Shinra.Maybe I can\"                  ; DC76
    .byte "help you.",$0A                                           ; DC9C
Msg_4_4D:
    .byte "@HBEST!! God,I love\"                                    ; DCA6
    .byte "the sound of  \"                                         ; DCBA
    .byte "that! Best!! BEST!!I AM the best__ME!\"                  ; DCC9
    .byte "No matter what\"                                         ; DCEF
    .byte "anyone else says,\"                                      ; DCFE
    .byte "you'd better\"                                           ; DD10
    .byte "believe it__hmm.\"                                       ; DD1D
    .byte "Well,ok.Here,take\"                                      ; DD2E
    .byte "it.",$0A                                                 ; DD40
Msg_4_4E:
    .byte "Got 64F Card.",$0A                                       ; DD44
Msg_4_4F:
    .byte "Got 65F Card.",$0A                                       ; DD52
Msg_4_50:
    .byte "@HWhy would I do\"                                       ; DD60
    .byte "something like\"                                         ; DD71
    .byte "this,you ask?To\"                                        ; DD80
    .byte "mess with them,of\"                                      ; DD90
    .byte "course!Shinra's\"                                        ; DDA2
    .byte "been torturing me\"                                      ; DDB2
    .byte "forever.That's why\"                                     ; DDC4
    .byte "I was a little\"                                         ; DDD7
    .byte "rough on you all\"                                       ; DDE6
    .byte "just now.Now go up\"                                     ; DDF7
    .byte "there and really\"                                       ; DE0A
    .byte "make them suffer.\"                                      ; DE1B
    .byte "This ought to make\"                                     ; DE2D
    .byte "us even!Heh heh\"                                        ; DE40
    .byte "heh__",$0A                                               ; DE50
Msg_4_51:
    .byte "__huff__wheeze__",$0A                                    ; DE56
Msg_4_52:
    .byte "I'm starting to\"                                        ; DE67
    .byte "worry about my\"                                         ; DE77
    .byte "belly__",$0A                                             ; DE86
Msg_4_53:
    .byte "Hmph,hmph__Since\"                                       ; DE8E
    .byte "I'm head of\"                                            ; DE9F
    .byte "security for this\"                                      ; DEAB
    .byte "building,stamina's\"                                     ; DEBD
    .byte "very important to\"                                      ; DED0
    .byte "me.",$0A                                                 ; DEE2
Msg_4_54:
    .byte "You must be a\"                                          ; DEE6
    .byte "visitor.Please feelfree to use any\"                     ; DEF4
    .byte "unused machines",$0A                                     ; DF17
Msg_4_55:
    .byte "You look tired,\"                                        ; DF27
    .byte "why don't you take a nap?",$0A                           ; DF37
Msg_4_56:
    .byte "Got 66F Card.",$0A                                       ; DF51
Msg_4_57:
    .byte "@1They're having an\"                                    ; DF5F
    .byte "executive meeting.\"                                     ; DF73
    .byte "I wonder if it's\"                                       ; DF86
    .byte "about that Plate\"                                       ; DF97
    .byte "incident.",$0A                                           ; DFA8
    .byte $30                                                       ; DFB2
Msg_4_58:
    .byte "It gives me the\"                                        ; DFB3
    .byte "feeling that I AM\"                                      ; DFC3
    .byte "alive.The feeling\"                                      ; DFD5
    .byte "of moving this\"                                         ; DFE7
    .byte "world,just with my\"                                     ; DFF6
    .byte "hands.",$0A                                              ; E009
Msg_4_59:
    .byte "Come on,We're\"                                          ; E010
    .byte "building the futureof Mako!",$0A                         ; E01E
Msg_4_5A:
    .byte "@2Geez_!That's a\"                                       ; E03A
    .byte "lotta suits!",$0A                                        ; E04B
Msg_4_5B:
    .byte "@BWe have the damage\"                                   ; E058
    .byte "estimates for Sec.\"                                     ; E06D
    .byte "7.Considering thosefactories we\"                        ; E080
    .byte "already set up and\"                                     ; E0A0
    .byte "all the\"                                                ; E0B3
    .byte "investments,the\"                                        ; E0BB
    .byte "damage is estimatedat approximately 10Billion gi"        ; E0CB
    .byte "l__The\"                                                 ; E0FB
    .byte "estimated cost to\"                                      ; E102
    .byte "rebuild Sec.7 is__",$0A                                  ; E114
Msg_4_5C:
    .byte "@=We're not\"                                            ; E127
    .byte "rebuilding.",$0A                                         ; E133
Msg_4_5D:
    .byte "@BWhat?",$0A                                             ; E13F
Msg_4_5E:
    .byte "@=We're leaving Sec.7as it is.And\"                      ; E147
    .byte "restarting the\"                                         ; E169
    .byte "Neo-Midgar plan.",$0A                                    ; E178
Msg_4_5F:
    .byte "@B__then the\"                                           ; E189
    .byte "Ancients?",$0A                                           ; E196
Msg_4_60:
    .byte "@=The Promised Land\"                                    ; E1A0
    .byte "will soon be ours.Iwant you to raise\"                   ; E1B4
    .byte "the Mako rates 15%\"                                     ; E1D9
    .byte "in every area.",$0A                                      ; E1EC
Msg_4_61:
    .byte "Palmer: Rate hike! \"                                    ; E1FB
    .byte "Rate hike!Tra,la,\"                                      ; E20F
    .byte "la!And please\"                                          ; E221
    .byte "include our Space\"                                      ; E22F
    .byte "Program in the\"                                         ; E241
    .byte "budget!",$0A                                             ; E250
Msg_4_62:
    .byte "@=Reeve and Scarlet\"                                    ; E258
    .byte "will divide the\"                                        ; E26C
    .byte "extra income from\"                                      ; E27C
    .byte "the rate increase.",$0A                                  ; E28E
    .byte $30,$30,$30,$30,$30,$30,$30,$30,$30                       ; E2A1
Msg_4_64:
    .byte "@BSir,if you raise\"                                     ; E2AA
    .byte "the rates,the\"                                          ; E2BD
    .byte "people will lose\"                                       ; E2CB
    .byte "confidence__",$0A                                        ; E2DC
Msg_4_65:
    .byte "@=It'll be all right.The ignorant\"                      ; E2E9
    .byte "citizens won't loseconfidence,they'll\"                  ; E30B
    .byte "trust Shinra,Inc\"                                       ; E331
    .byte "even more.",$0A                                          ; E342
Msg_4_66:
    .byte "@?Ha ha ha!After all,we're the ones who\"                ; E34D
    .byte "saved Sec.7 from\"                                       ; E375
    .byte "AVALANCHE!",$0A                                          ; E386
Msg_4_67:
    .byte "@2That dirty #$*$^!",$0A                                 ; E391
Msg_4_68:
    .byte "@=Hojo.How's the\"                                       ; E3A5
    .byte "girl?",$0A                                               ; E3B6
Msg_4_69:
    .byte "@AHojo:As a specimen,she is inferior to\"                ; E3BC
    .byte "her mother.I'm\"                                         ; E3E4
    .byte "still in the\"                                           ; E3F3
    .byte "process of\"                                             ; E400
    .byte "comparing her to\"                                       ; E40B
    .byte "her mother,Ifalna,\"                                     ; E41C
    .byte "but for now the\"                                        ; E42F
    .byte "difference is 18%.",$0A                                  ; E43F
Msg_4_6A:
    .byte "@=How long will the\"                                    ; E452
    .byte "research take?",$0A                                      ; E466
Msg_4_6B:
    .byte "@AProbably 120 years.It's probably\"                     ; E475
    .byte "impossible to\"                                          ; E498
    .byte "finish in our\"                                          ; E4A6
    .byte "lifetime.Or in the\"                                     ; E4B4
    .byte "lifetime of the\"                                        ; E4C7
    .byte "specimen too,for\"                                       ; E4D7
    .byte "that matter.That's\"                                     ; E4E8
    .byte "why we're thinking\"                                     ; E4FB
    .byte "of breeding her.\"                                       ; E50E
    .byte "Then we could\"                                          ; E51F
    .byte "create one that\"                                        ; E52D
    .byte "would withstand ourresearch for a longtime.",$0A         ; E53D
Msg_4_6C:
    .byte "@=What about the\"                                       ; E569
    .byte "Promised Land?Won'tit hinder our\"                       ; E57A
    .byte "plans?",$0A                                              ; E59B
Msg_4_6D:
    .byte "@AThat's what I need\"                                   ; E5A2
    .byte "to plan.The mother\"                                     ; E5B7
    .byte "is strong__and yet\"                                     ; E5CA
    .byte "has her weaknesses.",$0A                                 ; E5DD
Msg_4_6E:
    .byte "@=That concludes our\"                                   ; E5F1
    .byte "meeting.",$0A                                            ; E606
Msg_4_6F:
    .byte "@1They were talking\"                                    ; E60F
    .byte "about Aeris__right?",$0A                                 ; E623
Msg_4_70:
    .byte "@2I dunno.",$0A                                          ; E637
Msg_4_71:
    .byte "@3Probably.",$0A                                         ; E642
Msg_4_72:
    .byte "@1Let's follow 'em.\"                                    ; E64E
    .byte "Hojo__huh_?",$0A                                         ; E662
Msg_4_73:
    .byte "@2I remember him.ThatHojo guy.He's in\"                  ; E66E
    .byte "charge of the\"                                          ; E694
    .byte "Shinra's Science\"                                       ; E6A2
    .byte "Dept.Cloud,don't\"                                       ; E6B3
    .byte "you know him?",$0A                                       ; E6C4
Msg_4_74:
    .byte "@1This is the first\"                                    ; E6D2
    .byte "time I've actually\"                                     ; E6E6
    .byte "ever seen him.So__\"                                     ; E6F9
    .byte "that's what he\"                                         ; E70C
    .byte "looks like__",$0A                                        ; E71B
Msg_4_75:
    .byte "Is this today's\"                                        ; E728
    .byte "specimen?",$0A                                           ; E738
Msg_4_76:
    .byte "@AYes.We're starting\"                                   ; E742
    .byte "right away.Raise itto the upper level.",$0A              ; E757
Msg_4_77:
    .byte "@AMy precious\"                                          ; E77E
    .byte "specimen__",$0A                                          ; E78C
Msg_4_78:
    .byte "@3Precious specimen__Is it going to be\"                 ; E797
    .byte "used for a\"                                             ; E7BE
    .byte "biological\"                                             ; E7C9
    .byte "experiment?",$0A                                         ; E7D4
Msg_4_79:
    .byte "@1Jenova__\"                                             ; E7E0
    .byte "Sephiroth's__So__\"                                      ; E7EB
    .byte "they've brought it\"                                     ; E7FD
    .byte "here.",$0A                                               ; E810
Msg_4_7A:
    .byte "@3Cloud,be strong!",$0A                                  ; E816
Msg_4_7B:
    .byte "@1Did you see it?",$0A                                   ; E829
Msg_4_7C:
    .byte "@2See what?",$0A                                         ; E83B
Msg_4_7D:
    .byte "@1It's moving__still\"                                   ; E847
    .byte "alive?",$0A                                              ; E85C
Msg_4_7E:
    .byte "@2Where's its $#&*&@\"                                   ; E863
    .byte "head?This whole\"                                        ; E878
    .byte "thing's stupid.\"                                        ; E888
    .byte "Let's keep goin'.",$0A                                   ; E898
Msg_4_7F:
    .byte "@1Aeris!",$0A                                            ; E8AA
Msg_4_80:
    .byte "@AAeris?Oh,is that\"                                     ; E8B3
    .byte "her name?What do\"                                       ; E8C6
    .byte "you want?",$0A                                           ; E8D7
Msg_4_81:
    .byte "@1We're taking Aeris\"                                   ; E8E1
    .byte "back.",$0A                                               ; E8F6
Msg_4_82:
    .byte "@AOutsiders__",$0A                                       ; E8FC
Msg_4_83:
    .byte "@2Shoulda noticed it\"                                   ; E90A
    .byte "earlier,you__",$0A                                       ; E91F
Msg_4_84:
    .byte "@AThere's so many\"                                      ; E92D
    .byte "frivolous things inthis world.",$0A                      ; E93F
Msg_4_85:
    .byte "@AAre you going to\"                                     ; E95E
    .byte "kill me?I don't\"                                        ; E971
    .byte "think you should.\"                                      ; E981
    .byte "The equipment here\"                                     ; E993
    .byte "is extremely\"                                           ; E9A6
    .byte "delicate.Without\"                                       ; E9B3
    .byte "me,who could\"                                           ; E9C4
    .byte "operate it?Hmm?",$0A                                     ; E9D1
Msg_4_86:
    .byte "@1Ugh.",$0A                                              ; E9E1
Msg_4_87:
    .byte "@AThat's right.I\"                                       ; E9E8
    .byte "recommend you thinkthings out\"                          ; E9F9
    .byte "logically before\"                                       ; EA17
    .byte "you make any rash\"                                      ; EA28
    .byte "moves.Now,bring in\"                                     ; EA3A
    .byte "the Specimen!",$0A                                       ; EA4D
Msg_4_88:
    .byte "@4Cloud,help!",$0A                                       ; EA5B
Msg_4_89:
    .byte "@1What do you think\"                                    ; EA69
    .byte "you're doin'?",$0A                                       ; EA7D
Msg_4_8A:
    .byte "@ALending a helping\"                                    ; EA8B
    .byte "hand to an\"                                             ; EA9F
    .byte "endangered\"                                             ; EAAA
    .byte "species__Both of\"                                       ; EAB5
    .byte "them are on the\"                                        ; EAC6
    .byte "brink of\"                                               ; EAD6
    .byte "extinction__If I\"                                       ; EADF
    .byte "don't help,all\"                                         ; EAF0
    .byte "these animals will\"                                     ; EAFF
    .byte "disappear.",$0A                                          ; EB12
Msg_4_8B:
    .byte "@3__animal?That's\"                                      ; EB1D
    .byte "terrible!Aeris is ahuman being!",$0A                     ; EB2F
Msg_4_8C:
    .byte "@2You're gonna pay!",$0A                                 ; EB4F
Msg_4_8D:
    .byte "@1Barret!Can't you doanything!",$0A                      ; EB63
Msg_4_8E:
    .byte "@2Awright!Step back!",$0A                                ; EB82
Msg_4_8F:
    .byte "@AStop!Wh__what are\"                                    ; EB97
    .byte "you do__Oh!My\"                                          ; EBAB
    .byte "precious\"                                               ; EBB9
    .byte "specimens__",$0A                                         ; EBC2
Msg_4_90:
    .byte "@1Now's our chance toget Aeris!",$0A                     ; EBCE
Msg_4_91:
    .byte "@4Thanks,Cloud.",$0A                                     ; EBEE
Msg_4_92:
    .byte "@3Cloud__what's\"                                        ; EBFE
    .byte "wrong?",$0A                                              ; EC0E
Msg_4_93:
    .byte "@1__The elevator is\"                                    ; EC15
    .byte "moving.",$0A                                             ; EC29
Msg_4_94:
    .byte "@AThis is no ordinaryspecimen.This is a\"                ; EC31
    .byte "very ferocious\"                                         ; EC59
    .byte "specimen!",$0A                                           ; EC68
Msg_4_95:
    .byte "@5He's rather strong.I'll help you all\"                 ; EC72
    .byte "out.",$0A                                                ; EC99
Msg_4_96:
    .byte "@3It talked!?",$0A                                       ; EC9E
Msg_4_97:
    .byte "@5I'll talk as much\"                                    ; ECAC
    .byte "as you want later,\"                                     ; ECC0
    .byte "Miss.",$0A                                               ; ECD3
Msg_4_98:
    .byte "@1We'll take care of\"                                   ; ECD9
    .byte "that monster.\"                                          ; ECEE
    .byte "Somebody take Aerissomewhere safe__\"                    ; ECFC
    .byte "Barret,take care ofher!",$0A                             ; ED20
Msg_4_99:
    .byte "RedX` joins you.",$0A                                    ; ED38
Msg_4_9A:
    .byte "@1What's your name?",$0A                                 ; ED49
Msg_4_9B:
    .byte "@5Hojo has named me,\"                                   ; ED5D
    .byte "RedX`.A name with\"                                      ; ED72
    .byte "no meaning\"                                             ; ED84
    .byte "whatsoever to me.",$0A                                   ; ED8F
Msg_4_9C:
    .byte "@1Come on!",$0A                                          ; EDA1
Msg_4_9D:
    .byte "@1Aeris,you all\"                                        ; EDAC
    .byte "right?",$0A                                              ; EDBC
Msg_4_9E:
    .byte "@3She seems all\"                                        ; EDC3
    .byte "right,__in many\"                                        ; EDD3
    .byte "ways.",$0A                                               ; EDE3
Msg_4_9F:
    .byte "@5I have a right to\"                                    ; EDE9
    .byte "choose,too.I don't\"                                     ; EDFD
    .byte "like 2-legged\"                                          ; EE10
    .byte "things.",$0A                                             ; EE1E
Msg_4_A0:
    .byte "@2What are you?",$0A                                     ; EE26
Msg_4_A1:
    .byte "@5An informed\"                                          ; EE36
    .byte "question.But\"                                           ; EE44
    .byte "difficult to\"                                           ; EE51
    .byte "answer.I am what\"                                       ; EE5E
    .byte "you see__You must\"                                      ; EE6F
    .byte "have many\"                                              ; EE81
    .byte "questions,but\"                                          ; EE8B
    .byte "first,let's get outof here.I'll lead\"                   ; EE99
    .byte "the way.",$0A                                            ; EEBE
Msg_4_A2:
    .byte "@4Cloud__so you did\"                                    ; EEC7
    .byte "come for me.",$0A                                        ; EEDB
Msg_4_A3:
    .byte "@5I apologize for\"                                      ; EEE8
    .byte "what happened back\"                                     ; EEFA
    .byte "there.I was merely\"                                     ; EF0D
    .byte "acting to throw\"                                        ; EF20
    .byte "Hojo off guard__",$0A                                    ; EF30
Msg_4_A4:
    .byte "@2Now we've saved\"                                      ; EF41
    .byte "Aeris,ain't no needto be in this\"                       ; EF53
    .byte "buildin'!So let's\"                                      ; EF74
    .byte "get the hell outta\"                                     ; EF86
    .byte "here!",$0A                                               ; EF99
Msg_4_A5:
    .byte "@1If all of us go\"                                      ; EF9F
    .byte "together,we'll be\"                                      ; EFB1
    .byte "noticed.Let's breakinto groups.",$0A                     ; EFC3
Msg_4_A6:
    .byte "@2I'll see you later!We'll be waiting atthe 69th"        ; EFE3
    .byte " Floor\"                                                 ; F013
    .byte "Elevator.",$0A                                           ; F01A
Msg_4_A7:
    .byte "@3We'll be going\"                                       ; F024
    .byte "first!Meet at the\"                                      ; F035
    .byte "69th Floor\"                                             ; F047
    .byte "Elevator.",$0A                                           ; F052
Msg_4_A8:
    .byte "Please don't kill\"                                      ; F05C
    .byte "me.I only did what\"                                     ; F06E
    .byte "Hojo told me to do.Here,this is the\"                    ; F081
    .byte "keycard to the 68thFloor.Would I be\"                    ; F0A5
    .byte "doing this if I wasthe enemy?",$0A                       ; F0C9
Msg_4_A9:
    .byte "Got 68F Card.",$0A                                       ; F0E7
Msg_4_AA:
    .byte "@1H,hey!What is it?",$0A                                 ; F0F5
Msg_4_AB:
    .byte "@CGoing somewhere?            ",$0A                      ; F109
Msg_4_AC:
    .byte "@1Turks?Must be a\"                                      ; F128
    .byte "trap__",$0A                                              ; F13A
Msg_4_AD:
    .byte "@CIt must have been areal thrill for\"                   ; F141
    .byte "you__Did you enjoy\"                                     ; F166
    .byte "it?",$0A                                                 ; F179
Msg_4_AE:
    .byte "@1You all got caught,too?",$0A                           ; F17D
Msg_4_B3:
    .byte "@=Cetra,or the\"                                         ; F197
    .byte "Ancients will show\"                                     ; F1A6
    .byte "us the way to the\"                                      ; F1B9
    .byte "Promised Land.I'm\"                                      ; F1CB
    .byte "expecting a lot outof her.",$0A                          ; F1DD
Msg_4_B4:
    .byte "@5The Promised Land?\"                                   ; F1F8
    .byte "Isn't that just a\"                                      ; F20D
    .byte "legend?",$0A                                             ; F21F
Msg_4_B5:
    .byte "@=Even so,it's just\"                                    ; F227
    .byte "too appealing to\"                                       ; F23B
    .byte "not to pursue.It's\"                                     ; F24C
    .byte "been said the\"                                          ; F25F
    .byte "Promised Land is\"                                       ; F26D
    .byte "very fertile__If\"                                       ; F27E
    .byte "the land is\"                                            ; F28F
    .byte "fertile__",$0A                                           ; F29B
Msg_4_B6:
    .byte "@2Then there's gotta\"                                   ; F2A5
    .byte "be Mako!",$0A                                            ; F2BA
Msg_4_B7:
    .byte "@=Exactly.That is whyour money sucking\"                 ; F2C3
    .byte "Mako Reactor is a\"                                      ; F2EA
    .byte "necessity.The\"                                          ; F2FC
    .byte "abundant Mako will\"                                     ; F30A
    .byte "just come out on\"                                       ; F31D
    .byte "its own.That is\"                                        ; F32E
    .byte "where Neo-Midgar\"                                       ; F33E
    .byte "will be built.\"                                         ; F34F
    .byte "Shinra's new\"                                           ; F35E
    .byte "glory__",$0A                                             ; F36B
Msg_4_B8:
    .byte "@2@$#^%!Quit\"                                           ; F373
    .byte "dreamin'!",$0A                                           ; F380
Msg_4_B9:
    .byte "@=Oh really,don't youknow?These days allit takes"        ; F38A
    .byte " for your\"                                              ; F3BA
    .byte "dreams to come trueis money and\"                        ; F3C4
    .byte "science.Well,that\"                                      ; F3E4
    .byte "is all for our\"                                         ; F3F6
    .byte "meeting.",$0A                                            ; F405
Msg_4_BA:
    .byte "@ERude:Come on!Outta\"                                   ; F40E
    .byte "his way!",$0A                                            ; F423
Msg_4_BB:
    .byte "@2Hold it!I got a lotI wanna say to you!",$0A            ; F42C
Msg_4_BC:
    .byte "@=If you need\"                                          ; F455
    .byte "something else__\"                                       ; F463
    .byte "talk to my\"                                             ; F474
    .byte "secretary.",$0A                                          ; F47F
Msg_4_BD:
    .byte "@3Can we get out?",$0A                                   ; F48A
Msg_4_BE:
    .byte "@1Kinda hard.",$0A                                       ; F49C
Msg_4_BF:
    .byte "@3Don't give up!",$0A                                    ; F4AA
Msg_4_C0:
    .byte "@1(I wonder how \"                                       ; F4BB
    .byte "everyone else is\"                                       ; F4CC
    .byte "doing__)",$0A                                            ; F4DD
    .byte $52,$65,$64,$58,$60,$5C,$69,$73,$20,$64,$6F,$69,$6E,$67,$5F,$5F; F4E6
    .byte $0A                                                       ; F4F6
Msg_4_C2:
    .byte "I wonder how Aeris\"                                     ; F4F7
    .byte "is doing__",$0A                                          ; F50A
Msg_4_C3:
    .byte "@2Hey!Aeris is an\"                                      ; F515
    .byte "Ancient and the\"                                        ; F527
    .byte "real name of the\"                                       ; F537
    .byte "Ancients is Cetra.\"                                     ; F548
    .byte "The Ancients know\"                                      ; F55B
    .byte "where the Promised\"                                     ; F56D
    .byte "Land is and the\"                                        ; F580
    .byte "Shinra is searchingfor that Promised\"                   ; F590
    .byte "Land.I don't know\"                                      ; F5B5
    .byte "if it really\"                                           ; F5C7
    .byte "exists.Is that\"                                         ; F5D4
    .byte "right?The Shinra\"                                       ; F5E3
    .byte "believe it's full\"                                      ; F5F4
    .byte "of Mako energy.\"                                        ; F606
    .byte "Which means,if the\"                                     ; F616
    .byte "Shinra get there,\"                                      ; F629
    .byte "they'll suck up allthe Mako energy__\"                   ; F63B
    .byte "and the land'll\"                                        ; F660
    .byte "wither away.The\"                                        ; F670
    .byte "Planet's gonna get\"                                     ; F680
    .byte "weaker.",$0A                                             ; F693
Msg_4_C4:
    .byte "@2I can't just leave\"                                   ; F69B
    .byte "'em be.I'm\"                                             ; F6B0
    .byte "recruitin' new\"                                         ; F6BB
    .byte "members!Me,Tifa,\"                                       ; F6CA
    .byte "Cloud__and Aeris\"                                       ; F6DB
    .byte "too.",$0A                                                ; F6EC
Msg_4_C5:
    .byte "@2How 'bout you?",$0A                                    ; F6F1
Msg_4_C6:
    .byte "@5__",$0A                                                ; F702
Msg_4_C7:
    .byte "@2You're so damn\"                                       ; F707
    .byte "boring.",$0A                                             ; F718
Msg_4_C8:
    .byte "@5__Grandpa.",$0A                                        ; F720
Msg_4_C9:
    .byte "@2Grandpa!?Ha,ha,ha__Grandpa,hmm__ha,ha,ha__",$0A        ; F72D
Msg_4_CA:
    .byte "@5What's so funny?",$0A                                  ; F75A
Msg_4_CB:
    .byte "@2Nothin'__ha,ha.",$0A                                   ; F76D
Msg_4_CC:
    .byte "@4Cloud,are you\"                                        ; F77F
    .byte "there?",$0A                                              ; F78F
Msg_4_CD:
    .byte "@1Aeris!?You safe?",$0A                                  ; F796
Msg_4_CE:
    .byte "@4Yeah,I'm all right.I knew that you  \"                 ; F7A9
    .byte "would come for me.",$0A                                  ; F7D0
Msg_4_CF:
    .byte "@1Hey,I'm your\"                                         ; F7E3
    .byte "bodyguard,right?",$0A                                    ; F7F2
Msg_4_D0:
    .byte "@4The deal was for 1\"                                   ; F803
    .byte "date,right?",$0A                                         ; F818
Msg_4_D1:
    .byte "@3__oh,I get it.",$0A                                    ; F824
Msg_4_D2:
    .byte "@4_!?Tifa!Tifa,you'rethere too!",$0A                     ; F835
Msg_4_D3:
    .byte "@3EXCUSE me.You know,Aeris,I have a\"                    ; F855
    .byte "question.",$0A                                           ; F879
Msg_4_D4:
    .byte "@4What?",$0A                                             ; F883
Msg_4_D5:
    .byte "@3Does the Promised\"                                    ; F88B
    .byte "Land really exist?",$0A                                  ; F89F
Msg_4_D6:
    .byte "@4__I don't know.All\"                                   ; F8B2
    .byte "I know is__The\"                                         ; F8C7
    .byte "Cetra were born\"                                        ; F8D6
    .byte "from the Planet,andspeak with the\"                      ; F8E6
    .byte "Planet,and unlock\"                                      ; F908
    .byte "the Planet.And__\"                                       ; F91A
    .byte "then__The Cetra\"                                        ; F92B
    .byte "will return to the\"                                     ; F93B
    .byte "Promised Land.A\"                                        ; F94E
    .byte "land that promises\"                                     ; F95E
    .byte "supreme happiness.",$0A                                  ; F971
Msg_4_D7:
    .byte "@3__What does that\"                                     ; F984
    .byte "mean?",$0A                                               ; F997
Msg_4_D8:
    .byte "@4More than words__I\"                                   ; F99D
    .byte "don't know.",$0A                                         ; F9B2
Msg_4_D9:
    .byte "@1__Speak with the\"                                     ; F9BE
    .byte "Planet?",$0A                                             ; F9D1
Msg_4_DA:
    .byte "@3Just what does the\"                                   ; F9D9
    .byte "Planet say?",$0A                                         ; F9EE
Msg_4_DB:
    .byte "@4It's full of peopleand noise.That's\"                  ; F9FA
    .byte "why I can't make\"                                       ; FA20
    .byte "out what they're\"                                       ; FA31
    .byte "saying.",$0A                                             ; FA42
Msg_4_DC:
    .byte "@1You hear it now?",$0A                                  ; FA4A
Msg_4_DD:
    .byte "@4I,I only heard it\"                                    ; FA5D
    .byte "at the Church in\"                                       ; FA71
    .byte "the Slums.Mother\"                                       ; FA82
    .byte "said that Midgar\"                                       ; FA93
    .byte "was no longer safe.That is__my real\"                    ; FAA4
    .byte "mother.Someday I'llget out of Midgar__Speak with"        ; FAC8
    .byte " the\"                                                   ; FAF8
    .byte "Planet and find my\"                                     ; FAFD
    .byte "Promised Land__\"                                        ; FB10
    .byte "That's what mom\"                                        ; FB20
    .byte "said.I thought I\"                                       ; FB30
    .byte "would stop hearing\"                                     ; FB41
    .byte "her voice as I grewup,but__",$0A                         ; FB54
Msg_4_DE:
    .byte "@1Let's just get somesleep.",$0A                         ; FB70
Msg_4_DF:
    .byte "@1The door's open__\"                                    ; FB8C
    .byte "When did it open?",$0A                                   ; FBA0
Msg_4_E0:
    .byte "@1What's happened?",$0A                                  ; FBB2
Msg_4_E1:
    .byte "@1Tifa__Wake up!",$0A                                    ; FBC5
Msg_4_E2:
    .byte "@3What's wrong?",$0A                                     ; FBD6
Msg_4_E3:
    .byte "@1Something's wrong.\"                                   ; FBE6
    .byte "Look outside.",$0A                                       ; FBFB
Msg_4_E4:
    .byte "@3I wonder what\"                                        ; FC09
    .byte "happened__",$0A                                          ; FC19
Msg_4_E5:
    .byte "@1He should have the\"                                   ; FC24
    .byte "key on him__",$0A                                        ; FC39
Msg_4_E6:
    .byte "Got Keys.",$0A                                           ; FC46
Msg_4_E7:
    .byte "@1Come on,Tifa,get\"                                     ; FC50
    .byte "Aeris,I'll go help\"                                     ; FC63
    .byte "Barret and RedX`.     ",$0A                              ; FC76
Msg_4_E8:
    .byte "@1Barret,RedX`__come\"                                   ; FC8D
    .byte "with me.Something'swrong.",$0A                           ; FCA2
Msg_4_E9:
    .byte "@2How'd you get in?\"                                    ; FCBC
    .byte "Why's the door\"                                         ; FCD0
    .byte "open!?The hell's\"                                       ; FCDF
    .byte "goin' on!?",$0A                                          ; FCF0
Msg_4_EA:
    .byte "@5No human could've\"                                    ; FCFB
    .byte "done this.I'll go\"                                      ; FD0F
    .byte "on ahead.",$0A                                           ; FD21
Msg_4_EB:
    .byte "@2I'll clean up back\"                                   ; FD2B
    .byte "here,so you guys goahead.And don't getcaught by "        ; FD40
    .byte "Shinra!",$0A                                             ; FD70
Msg_4_EC:
    .byte "Tifa and Aeris joinyou.",$0A                             ; FD78
Msg_4_ED:
    .byte "@3Come on,let's\"                                        ; FD90
    .byte "follow RedX`!",$0A                                       ; FDA0
Msg_4_EE:
    .byte "Used keycard.",$0A                                       ; FDAE
Msg_4_EF:
    .byte "Locked!",$0A                                             ; FDBC
Msg_4_F0:
    .byte $22,"Shinra's World\"                                     ; FDC4
    .byte "Domination Plan",$22,"__",$0A                            ; FDD4
Msg_4_F1:
    .byte "The mayor's diary__",$22,"Curse Pres.Shinra\"            ; FDE7
    .byte "with short life!",$22,$0A                                ; FE0D
Msg_4_F2:
    .byte "MAKO            BEST            ",$0A                    ; FE1F
Msg_4_F3:
    .byte "@HYou must be\"                                          ; FE40
    .byte "impossibly stupid!",$0A                                  ; FE4E
    .byte $50,$72,$65,$73,$73,$65,$64,$20,$62,$75,$74,$74,$6F,$6E,$5F,$5F; FE61
    .byte $0A                                                       ; FE71
Msg_4_F6:
    .byte "Please don't kill\"                                      ; FE72
    .byte "me!",$0A                                                 ; FE84
Msg_4_AF:
    .byte "@1Where is Aerith!?",$0A                                 ; FE88
Msg_4_B0:
    .byte "@=In a safe place.",$0A                                  ; FE9C
Msg_4_B1:
    .byte "@=She's the last\"                                       ; FEAF
    .byte "surviving Ancient\"                                      ; FEC0
    .byte "__Don't you know?\"                                      ; FED2
    .byte "They called\"                                            ; FEE4
    .byte "themselves the\"                                         ; FEF0
    .byte "Cetra, and lived\"                                       ; FEFF
    .byte "thousands of years ago. Now they are\"                   ; FF10
    .byte "just a forgotten\"                                       ; FF35
    .byte "page in history.",$0A                                    ; FF46
Msg_4_B2:
    .byte "@5Cetra__That girl,\"                                    ; FF57
    .byte "she's a survivor ofthe Cetra?",$0A                       ; FF6B

; ---- fixed from $FF89 on (segment BANK0F_FIXED, placed by src/ff7.cfg): reset code, boot stub, vectors
.segment "BANK0F_FIXED"

Msg_4_F5:
    .byte "There's a switch.\"                                      ; FF89
    .byte "*Click*__Hm? I\"                                         ; FF9B
    .byte "heard something\"                                        ; FFAA
    .byte "open.",$0A                                               ; FFBA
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
    jmp  (Vectors_B00+2)            ; FFF4 (RAM 040D)

.reloc
.endscope

    .byte $EA,$EA                                                   ; FFF7
Vectors_00:
    rti                             ; FFF9

Vectors:
    .word Vectors_00, BootStub, Vectors_00                                    ; FFFA
