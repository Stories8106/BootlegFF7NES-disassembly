; Bank 36  (file offset $1B0010)
; first written by tools/make_src.py (code/data split by tools/trace_code.py, data layouts by tools/src_data.py);
; edited by hand since. Address comments are where a line was in the original ROM
.include "ram.inc"
.include "macros.inc"
.import MapColl_00
.segment "BANK36"

MapHeaders:
    .word MapHeader_00, $0000, $0000, $0000                         ; 8000
    .byte $00,$00,$00,$00,$00,$00,$00,$00                           ; 8008
MapHeader_00:
    .byte $01,$01,$E3,$00,$00,$01,$01,$01,<(MapColl_00),>(MapColl_00),<(MapActors_00),>(MapActors_00),<(Map_obj_36_908B),>(Map_obj_36_908B); 8010 map 00 header: 1x1 screens, 1 palettes/CHR sets, world, collision 8000, actors 8028, CHR 908B
    .byte $5B,$80                                                   ; 801E
MapHeader_00_NT:
    .word WorldAttrTable                                            ; 8020
MapHeader_00_Attr:
    .word Map_obj_36_908B+1168                                                ; 8022
MapHeader_00_ObjPal:
    .word Map_obj_36_908B+1152                                                ; 8024
MapHeader_00_BgPal:
    .word Map_bg_36_805B                                                     ; 8026
MapActors_00:
    MAP_ACTOR $00, $03, $00, $00, $00A0, $0080, Map_obj_36_908B+1184; 8028
    MAP_ACTOR $00, $03, $00, $00, $FF00, $0080, Map_obj_36_908B+1280; 8032
    MAP_ACTOR $00, $03, $00, $00, $FF00, $0080, Map_obj_36_908B+1376; 803C
    MAP_ACTOR $00, $03, $00, $00, $FF00, $0080, Map_obj_36_908B+1472; 8046
    MAP_ACTOR $00, $03, $00, $00, $FF00, $0080, Map_obj_36_908B+1568; 8050
    .byte $FF                                                   ; 805A end
Map_bg_36_805B:
    .incbin "gfx/maps/bg_36_805B.chr"       ; 805B-905A (4096 bytes)
    .byte $03,$0C,$10,$2C,$11,$25,$19,$0F,$03,$0F,$1F,$3F,$1F,$3F,$1F,$0F; 905B
    .byte $03,$0C,$10,$2C,$11,$25,$19,$0F,$03,$0F,$1F,$3F,$1F,$3F,$1F,$0F; 906B
    .byte $03,$0C,$10,$2C,$11,$25,$19,$0F,$03,$0F,$1F,$3F,$1F,$3F,$1F,$0F; 907B
Map_obj_36_908B:
    .incbin "gfx/maps/obj_36_908B.chr"      ; 908B-970A (1664 bytes)
WorldAttrTable:
    .word World_atr_00, World_atr_01, World_atr_02, World_atr_03                                ; 970B
    .word World_atr_04, World_atr_05, World_atr_06, World_atr_07                                ; 9713
    .word World_atr_08, World_atr_09, World_atr_0A, World_atr_0B                                ; 971B
    .word World_atr_0C, World_atr_0D, World_atr_0E, World_atr_0F                                ; 9723
    .word World_atr_10, World_atr_11, World_atr_12, World_atr_13                                ; 972B
    .word World_atr_14, World_atr_15, World_atr_16, World_atr_17                                ; 9733
    .word World_atr_18, World_atr_19, World_atr_1A, World_atr_1B                                ; 973B
    .word World_atr_1C, World_atr_1D, World_atr_1E, World_atr_1F                                ; 9743
    .word World_atr_20, World_atr_21, World_atr_22, World_atr_23                                ; 974B
    .word World_atr_24, World_atr_25, World_atr_26, World_atr_27                                ; 9753
    .word World_atr_28, World_atr_29, World_atr_2A, World_atr_2B                                ; 975B
    .word World_atr_2C, World_atr_2D, World_atr_2E, World_atr_2F                                ; 9763
    .word World_atr_30, World_atr_31, World_atr_32, World_atr_33                                ; 976B
    .word World_atr_34, World_atr_35, World_atr_36, World_atr_37                                ; 9773
    .word World_atr_38, World_atr_39, World_atr_3A, World_atr_3B                                ; 977B
    .word World_atr_3C, World_atr_3D, World_atr_3E, World_atr_3F                                ; 9783
    .word World_atr_40, World_atr_41, World_atr_42, World_atr_43                                ; 978B
    .word World_atr_44, World_atr_45, World_atr_46, World_atr_47                                ; 9793
    .word World_atr_48, World_atr_49, World_atr_4A, World_atr_4B                                ; 979B
    .word World_atr_4C, World_atr_4D, World_atr_4E, World_atr_4F                                ; 97A3
    .word World_atr_50, World_atr_51, World_atr_52, World_atr_53                                ; 97AB
    .word World_atr_54, World_atr_55, World_atr_56, World_atr_57                                ; 97B3
    .word World_atr_58, World_atr_59, World_atr_5A, World_atr_5B                                ; 97BB
    .word World_atr_5C, World_atr_5D, World_atr_5E, World_atr_5F                                ; 97C3
    .word World_atr_60, World_atr_61, World_atr_62, World_atr_63                                ; 97CB
    .word World_atr_64, World_atr_65, World_atr_66, World_atr_67                                ; 97D3
    .word World_atr_68, World_atr_69, World_atr_6A, World_atr_6B                                ; 97DB
    .word World_atr_6C, World_atr_6D, World_atr_6E, World_atr_6F                                ; 97E3
    .word World_atr_70, World_atr_71, World_atr_72, World_atr_73                                ; 97EB
    .word World_atr_74, World_atr_75, World_atr_76, World_atr_77                                ; 97F3
    .word World_atr_78, World_atr_79, World_atr_7A, World_atr_7B                                ; 97FB
    .word World_atr_7C, World_atr_7D, World_atr_7E, World_atr_7F                                ; 9803
    .word World_atr_80, World_atr_81, World_atr_82, World_atr_83                                ; 980B
    .word World_atr_84, World_atr_85, World_atr_86, World_atr_87                                ; 9813
    .word World_atr_88, World_atr_89, World_atr_8A, World_atr_8B                                ; 981B
    .word World_atr_8C, World_atr_8D, World_atr_8E, World_atr_8F                                ; 9823
    .word World_atr_90, World_atr_91, World_atr_92, World_atr_93                                ; 982B
    .word World_atr_94, World_atr_95, World_atr_96, World_atr_97                                ; 9833
    .word World_atr_98, World_atr_99, World_atr_9A, World_atr_9B                                ; 983B
    .word World_atr_9C, World_atr_9D, World_atr_9E, World_atr_9F                                ; 9843
    .word World_atr_A0, World_atr_A1, World_atr_A2, World_atr_A3                                ; 984B
    .word World_atr_A4, World_atr_A5, World_atr_A6, World_atr_A7                                ; 9853
    .word World_atr_A8, World_atr_A9, World_atr_AA, World_atr_AB                                ; 985B
    .word World_atr_AC, World_atr_AD, World_atr_AE, World_atr_AF                                ; 9863
    .word World_atr_B0, World_atr_B1, World_atr_B2, World_atr_B3                                ; 986B
    .word World_atr_B4, World_atr_B5, World_atr_B6, World_atr_B7                                ; 9873
    .word World_atr_B8, World_atr_B9, World_atr_BA, World_atr_BB                                ; 987B
    .word World_atr_BC, World_atr_BD, World_atr_BE, World_atr_BF                                ; 9883
    .word World_atr_C0, World_atr_C1, World_atr_C2, World_atr_C3                                ; 988B
    .word World_atr_C4, World_atr_C5, World_atr_C6, World_atr_C7                                ; 9893
    .word World_atr_C8, World_atr_C9, World_atr_CA, World_atr_CB                                ; 989B
    .word World_atr_CC, World_atr_CD, World_atr_CE, World_atr_CF                                ; 98A3
    .word World_atr_D0, World_atr_D1, World_atr_D2, World_atr_D3                                ; 98AB
    .word World_atr_D4, World_atr_D5, World_atr_D6, World_atr_D7                                ; 98B3
    .word World_atr_D8, World_atr_D9, World_atr_DA, World_atr_DB                                ; 98BB
    .word World_atr_DC, World_atr_DD, World_atr_DE, World_atr_DF                                ; 98C3
    .word World_atr_E0, World_atr_E1, World_atr_E2, World_atr_E3                                ; 98CB
    .word World_atr_E4, World_atr_E5, World_atr_E6, World_atr_E7                                ; 98D3
    .word World_atr_E8, World_atr_E9, World_atr_EA, World_atr_EB                                ; 98DB
    .word World_atr_EC, World_atr_ED, World_atr_EE, World_atr_EF                                ; 98E3
    .word World_atr_F0, World_atr_F1, World_atr_F2, World_atr_F3                                ; 98EB
    .word World_atr_F4, World_atr_F5, World_atr_F6, World_atr_F7                                ; 98F3
    .word World_atr_F8, World_atr_F9, World_atr_FA, World_atr_FB                                ; 98FB
    .word World_atr_FC, World_atr_FD, World_atr_FE, World_atr_FF                                ; 9903
World_atr_00:
    .incbin "gfx/world/atr_00.atr"          ; 990B-994A (64 bytes)
World_atr_01:
    .incbin "gfx/world/atr_01.atr"          ; 994B-998A (64 bytes)
World_atr_02:
    .incbin "gfx/world/atr_02.atr"          ; 998B-99CA (64 bytes)
World_atr_03:
    .incbin "gfx/world/atr_03.atr"          ; 99CB-9A0A (64 bytes)
World_atr_04:
    .incbin "gfx/world/atr_04.atr"          ; 9A0B-9A4A (64 bytes)
World_atr_05:
    .incbin "gfx/world/atr_05.atr"          ; 9A4B-9A8A (64 bytes)
World_atr_06:
    .incbin "gfx/world/atr_06.atr"          ; 9A8B-9ACA (64 bytes)
World_atr_07:
    .incbin "gfx/world/atr_07.atr"          ; 9ACB-9B0A (64 bytes)
World_atr_08:
    .incbin "gfx/world/atr_08.atr"          ; 9B0B-9B4A (64 bytes)
World_atr_09:
    .incbin "gfx/world/atr_09.atr"          ; 9B4B-9B8A (64 bytes)
World_atr_0A:
    .incbin "gfx/world/atr_0A.atr"          ; 9B8B-9BCA (64 bytes)
World_atr_0B:
    .incbin "gfx/world/atr_0B.atr"          ; 9BCB-9C0A (64 bytes)
World_atr_0C:
    .incbin "gfx/world/atr_0C.atr"          ; 9C0B-9C4A (64 bytes)
World_atr_0D:
    .incbin "gfx/world/atr_0D.atr"          ; 9C4B-9C8A (64 bytes)
World_atr_0E:
    .incbin "gfx/world/atr_0E.atr"          ; 9C8B-9CCA (64 bytes)
World_atr_0F:
    .incbin "gfx/world/atr_0F.atr"          ; 9CCB-9D0A (64 bytes)
World_atr_10:
    .incbin "gfx/world/atr_10.atr"          ; 9D0B-9D4A (64 bytes)
World_atr_11:
    .incbin "gfx/world/atr_11.atr"          ; 9D4B-9D8A (64 bytes)
World_atr_12:
    .incbin "gfx/world/atr_12.atr"          ; 9D8B-9DCA (64 bytes)
World_atr_13:
    .incbin "gfx/world/atr_13.atr"          ; 9DCB-9E0A (64 bytes)
World_atr_14:
    .incbin "gfx/world/atr_14.atr"          ; 9E0B-9E4A (64 bytes)
World_atr_15:
    .incbin "gfx/world/atr_15.atr"          ; 9E4B-9E8A (64 bytes)
World_atr_16:
    .incbin "gfx/world/atr_16.atr"          ; 9E8B-9ECA (64 bytes)
World_atr_17:
    .incbin "gfx/world/atr_17.atr"          ; 9ECB-9F0A (64 bytes)
World_atr_18:
    .incbin "gfx/world/atr_18.atr"          ; 9F0B-9F4A (64 bytes)
World_atr_19:
    .incbin "gfx/world/atr_19.atr"          ; 9F4B-9F8A (64 bytes)
World_atr_1A:
    .incbin "gfx/world/atr_1A.atr"          ; 9F8B-9FCA (64 bytes)
World_atr_1B:
    .incbin "gfx/world/atr_1B.atr"          ; 9FCB-A00A (64 bytes)
World_atr_1C:
    .incbin "gfx/world/atr_1C.atr"          ; A00B-A04A (64 bytes)
World_atr_1D:
    .incbin "gfx/world/atr_1D.atr"          ; A04B-A08A (64 bytes)
World_atr_1E:
    .incbin "gfx/world/atr_1E.atr"          ; A08B-A0CA (64 bytes)
World_atr_1F:
    .incbin "gfx/world/atr_1F.atr"          ; A0CB-A10A (64 bytes)
World_atr_20:
    .incbin "gfx/world/atr_20.atr"          ; A10B-A14A (64 bytes)
World_atr_21:
    .incbin "gfx/world/atr_21.atr"          ; A14B-A18A (64 bytes)
World_atr_22:
    .incbin "gfx/world/atr_22.atr"          ; A18B-A1CA (64 bytes)
World_atr_23:
    .incbin "gfx/world/atr_23.atr"          ; A1CB-A20A (64 bytes)
World_atr_24:
    .incbin "gfx/world/atr_24.atr"          ; A20B-A24A (64 bytes)
World_atr_25:
    .incbin "gfx/world/atr_25.atr"          ; A24B-A28A (64 bytes)
World_atr_26:
    .incbin "gfx/world/atr_26.atr"          ; A28B-A2CA (64 bytes)
World_atr_27:
    .incbin "gfx/world/atr_27.atr"          ; A2CB-A30A (64 bytes)
World_atr_28:
    .incbin "gfx/world/atr_28.atr"          ; A30B-A34A (64 bytes)
World_atr_29:
    .incbin "gfx/world/atr_29.atr"          ; A34B-A38A (64 bytes)
World_atr_2A:
    .incbin "gfx/world/atr_2A.atr"          ; A38B-A3CA (64 bytes)
World_atr_2B:
    .incbin "gfx/world/atr_2B.atr"          ; A3CB-A40A (64 bytes)
World_atr_2C:
    .incbin "gfx/world/atr_2C.atr"          ; A40B-A44A (64 bytes)
World_atr_2D:
    .incbin "gfx/world/atr_2D.atr"          ; A44B-A48A (64 bytes)
World_atr_2E:
    .incbin "gfx/world/atr_2E.atr"          ; A48B-A4CA (64 bytes)
World_atr_2F:
    .incbin "gfx/world/atr_2F.atr"          ; A4CB-A50A (64 bytes)
World_atr_30:
    .incbin "gfx/world/atr_30.atr"          ; A50B-A54A (64 bytes)
World_atr_31:
    .incbin "gfx/world/atr_31.atr"          ; A54B-A58A (64 bytes)
World_atr_32:
    .incbin "gfx/world/atr_32.atr"          ; A58B-A5CA (64 bytes)
World_atr_33:
    .incbin "gfx/world/atr_33.atr"          ; A5CB-A60A (64 bytes)
World_atr_34:
    .incbin "gfx/world/atr_34.atr"          ; A60B-A64A (64 bytes)
World_atr_35:
    .incbin "gfx/world/atr_35.atr"          ; A64B-A68A (64 bytes)
World_atr_36:
    .incbin "gfx/world/atr_36.atr"          ; A68B-A6CA (64 bytes)
World_atr_37:
    .incbin "gfx/world/atr_37.atr"          ; A6CB-A70A (64 bytes)
World_atr_38:
    .incbin "gfx/world/atr_38.atr"          ; A70B-A74A (64 bytes)
World_atr_39:
    .incbin "gfx/world/atr_39.atr"          ; A74B-A78A (64 bytes)
World_atr_3A:
    .incbin "gfx/world/atr_3A.atr"          ; A78B-A7CA (64 bytes)
World_atr_3B:
    .incbin "gfx/world/atr_3B.atr"          ; A7CB-A80A (64 bytes)
World_atr_3C:
    .incbin "gfx/world/atr_3C.atr"          ; A80B-A84A (64 bytes)
World_atr_3D:
    .incbin "gfx/world/atr_3D.atr"          ; A84B-A88A (64 bytes)
World_atr_3E:
    .incbin "gfx/world/atr_3E.atr"          ; A88B-A8CA (64 bytes)
World_atr_3F:
    .incbin "gfx/world/atr_3F.atr"          ; A8CB-A90A (64 bytes)
World_atr_40:
    .incbin "gfx/world/atr_40.atr"          ; A90B-A94A (64 bytes)
World_atr_41:
    .incbin "gfx/world/atr_41.atr"          ; A94B-A98A (64 bytes)
World_atr_42:
    .incbin "gfx/world/atr_42.atr"          ; A98B-A9CA (64 bytes)
World_atr_43:
    .incbin "gfx/world/atr_43.atr"          ; A9CB-AA0A (64 bytes)
World_atr_44:
    .incbin "gfx/world/atr_44.atr"          ; AA0B-AA4A (64 bytes)
World_atr_45:
    .incbin "gfx/world/atr_45.atr"          ; AA4B-AA8A (64 bytes)
World_atr_46:
    .incbin "gfx/world/atr_46.atr"          ; AA8B-AACA (64 bytes)
World_atr_47:
    .incbin "gfx/world/atr_47.atr"          ; AACB-AB0A (64 bytes)
World_atr_48:
    .incbin "gfx/world/atr_48.atr"          ; AB0B-AB4A (64 bytes)
World_atr_49:
    .incbin "gfx/world/atr_49.atr"          ; AB4B-AB8A (64 bytes)
World_atr_4A:
    .incbin "gfx/world/atr_4A.atr"          ; AB8B-ABCA (64 bytes)
World_atr_4B:
    .incbin "gfx/world/atr_4B.atr"          ; ABCB-AC0A (64 bytes)
World_atr_4C:
    .incbin "gfx/world/atr_4C.atr"          ; AC0B-AC4A (64 bytes)
World_atr_4D:
    .incbin "gfx/world/atr_4D.atr"          ; AC4B-AC8A (64 bytes)
World_atr_4E:
    .incbin "gfx/world/atr_4E.atr"          ; AC8B-ACCA (64 bytes)
World_atr_4F:
    .incbin "gfx/world/atr_4F.atr"          ; ACCB-AD0A (64 bytes)
World_atr_50:
    .incbin "gfx/world/atr_50.atr"          ; AD0B-AD4A (64 bytes)
World_atr_51:
    .incbin "gfx/world/atr_51.atr"          ; AD4B-AD8A (64 bytes)
World_atr_52:
    .incbin "gfx/world/atr_52.atr"          ; AD8B-ADCA (64 bytes)
World_atr_53:
    .incbin "gfx/world/atr_53.atr"          ; ADCB-AE0A (64 bytes)
World_atr_54:
    .incbin "gfx/world/atr_54.atr"          ; AE0B-AE4A (64 bytes)
World_atr_55:
    .incbin "gfx/world/atr_55.atr"          ; AE4B-AE8A (64 bytes)
World_atr_56:
    .incbin "gfx/world/atr_56.atr"          ; AE8B-AECA (64 bytes)
World_atr_57:
    .incbin "gfx/world/atr_57.atr"          ; AECB-AF0A (64 bytes)
World_atr_58:
    .incbin "gfx/world/atr_58.atr"          ; AF0B-AF4A (64 bytes)
World_atr_59:
    .incbin "gfx/world/atr_59.atr"          ; AF4B-AF8A (64 bytes)
World_atr_5A:
    .incbin "gfx/world/atr_5A.atr"          ; AF8B-AFCA (64 bytes)
World_atr_5B:
    .incbin "gfx/world/atr_5B.atr"          ; AFCB-B00A (64 bytes)
World_atr_5C:
    .incbin "gfx/world/atr_5C.atr"          ; B00B-B04A (64 bytes)
World_atr_5D:
    .incbin "gfx/world/atr_5D.atr"          ; B04B-B08A (64 bytes)
World_atr_5E:
    .incbin "gfx/world/atr_5E.atr"          ; B08B-B0CA (64 bytes)
World_atr_5F:
    .incbin "gfx/world/atr_5F.atr"          ; B0CB-B10A (64 bytes)
World_atr_60:
    .incbin "gfx/world/atr_60.atr"          ; B10B-B14A (64 bytes)
World_atr_61:
    .incbin "gfx/world/atr_61.atr"          ; B14B-B18A (64 bytes)
World_atr_62:
    .incbin "gfx/world/atr_62.atr"          ; B18B-B1CA (64 bytes)
World_atr_63:
    .incbin "gfx/world/atr_63.atr"          ; B1CB-B20A (64 bytes)
World_atr_64:
    .incbin "gfx/world/atr_64.atr"          ; B20B-B24A (64 bytes)
World_atr_65:
    .incbin "gfx/world/atr_65.atr"          ; B24B-B28A (64 bytes)
World_atr_66:
    .incbin "gfx/world/atr_66.atr"          ; B28B-B2CA (64 bytes)
World_atr_67:
    .incbin "gfx/world/atr_67.atr"          ; B2CB-B30A (64 bytes)
World_atr_68:
    .incbin "gfx/world/atr_68.atr"          ; B30B-B34A (64 bytes)
World_atr_69:
    .incbin "gfx/world/atr_69.atr"          ; B34B-B38A (64 bytes)
World_atr_6A:
    .incbin "gfx/world/atr_6A.atr"          ; B38B-B3CA (64 bytes)
World_atr_6B:
    .incbin "gfx/world/atr_6B.atr"          ; B3CB-B40A (64 bytes)
World_atr_6C:
    .incbin "gfx/world/atr_6C.atr"          ; B40B-B44A (64 bytes)
World_atr_6D:
    .incbin "gfx/world/atr_6D.atr"          ; B44B-B48A (64 bytes)
World_atr_6E:
    .incbin "gfx/world/atr_6E.atr"          ; B48B-B4CA (64 bytes)
World_atr_6F:
    .incbin "gfx/world/atr_6F.atr"          ; B4CB-B50A (64 bytes)
World_atr_70:
    .incbin "gfx/world/atr_70.atr"          ; B50B-B54A (64 bytes)
World_atr_71:
    .incbin "gfx/world/atr_71.atr"          ; B54B-B58A (64 bytes)
World_atr_72:
    .incbin "gfx/world/atr_72.atr"          ; B58B-B5CA (64 bytes)
World_atr_73:
    .incbin "gfx/world/atr_73.atr"          ; B5CB-B60A (64 bytes)
World_atr_74:
    .incbin "gfx/world/atr_74.atr"          ; B60B-B64A (64 bytes)
World_atr_75:
    .incbin "gfx/world/atr_75.atr"          ; B64B-B68A (64 bytes)
World_atr_76:
    .incbin "gfx/world/atr_76.atr"          ; B68B-B6CA (64 bytes)
World_atr_77:
    .incbin "gfx/world/atr_77.atr"          ; B6CB-B70A (64 bytes)
World_atr_78:
    .incbin "gfx/world/atr_78.atr"          ; B70B-B74A (64 bytes)
World_atr_79:
    .incbin "gfx/world/atr_79.atr"          ; B74B-B78A (64 bytes)
World_atr_7A:
    .incbin "gfx/world/atr_7A.atr"          ; B78B-B7CA (64 bytes)
World_atr_7B:
    .incbin "gfx/world/atr_7B.atr"          ; B7CB-B80A (64 bytes)
World_atr_7C:
    .incbin "gfx/world/atr_7C.atr"          ; B80B-B84A (64 bytes)
World_atr_7D:
    .incbin "gfx/world/atr_7D.atr"          ; B84B-B88A (64 bytes)
World_atr_7E:
    .incbin "gfx/world/atr_7E.atr"          ; B88B-B8CA (64 bytes)
World_atr_7F:
    .incbin "gfx/world/atr_7F.atr"          ; B8CB-B90A (64 bytes)
World_atr_80:
    .incbin "gfx/world/atr_80.atr"          ; B90B-B94A (64 bytes)
World_atr_81:
    .incbin "gfx/world/atr_81.atr"          ; B94B-B98A (64 bytes)
World_atr_82:
    .incbin "gfx/world/atr_82.atr"          ; B98B-B9CA (64 bytes)
World_atr_83:
    .incbin "gfx/world/atr_83.atr"          ; B9CB-BA0A (64 bytes)
World_atr_84:
    .incbin "gfx/world/atr_84.atr"          ; BA0B-BA4A (64 bytes)
World_atr_85:
    .incbin "gfx/world/atr_85.atr"          ; BA4B-BA8A (64 bytes)
World_atr_86:
    .incbin "gfx/world/atr_86.atr"          ; BA8B-BACA (64 bytes)
World_atr_87:
    .incbin "gfx/world/atr_87.atr"          ; BACB-BB0A (64 bytes)
World_atr_88:
    .incbin "gfx/world/atr_88.atr"          ; BB0B-BB4A (64 bytes)
World_atr_89:
    .incbin "gfx/world/atr_89.atr"          ; BB4B-BB8A (64 bytes)
World_atr_8A:
    .incbin "gfx/world/atr_8A.atr"          ; BB8B-BBCA (64 bytes)
World_atr_8B:
    .incbin "gfx/world/atr_8B.atr"          ; BBCB-BC0A (64 bytes)
World_atr_8C:
    .incbin "gfx/world/atr_8C.atr"          ; BC0B-BC4A (64 bytes)
World_atr_8D:
    .incbin "gfx/world/atr_8D.atr"          ; BC4B-BC8A (64 bytes)
World_atr_8E:
    .incbin "gfx/world/atr_8E.atr"          ; BC8B-BCCA (64 bytes)
World_atr_8F:
    .incbin "gfx/world/atr_8F.atr"          ; BCCB-BD0A (64 bytes)
World_atr_90:
    .incbin "gfx/world/atr_90.atr"          ; BD0B-BD4A (64 bytes)
World_atr_91:
    .incbin "gfx/world/atr_91.atr"          ; BD4B-BD8A (64 bytes)
World_atr_92:
    .incbin "gfx/world/atr_92.atr"          ; BD8B-BDCA (64 bytes)
World_atr_93:
    .incbin "gfx/world/atr_93.atr"          ; BDCB-BE0A (64 bytes)
World_atr_94:
    .incbin "gfx/world/atr_94.atr"          ; BE0B-BE4A (64 bytes)
World_atr_95:
    .incbin "gfx/world/atr_95.atr"          ; BE4B-BE8A (64 bytes)
World_atr_96:
    .incbin "gfx/world/atr_96.atr"          ; BE8B-BECA (64 bytes)
World_atr_97:
    .incbin "gfx/world/atr_97.atr"          ; BECB-BF0A (64 bytes)
World_atr_98:
    .incbin "gfx/world/atr_98.atr"          ; BF0B-BF4A (64 bytes)
World_atr_99:
    .incbin "gfx/world/atr_99.atr"          ; BF4B-BF8A (64 bytes)
World_atr_9A:
    .incbin "gfx/world/atr_9A.atr"          ; BF8B-BFCA (64 bytes)
World_atr_9B:
    .incbin "gfx/world/atr_9B.atr"          ; BFCB-C00A (64 bytes)
World_atr_9C:
    .incbin "gfx/world/atr_9C.atr"          ; C00B-C04A (64 bytes)
World_atr_9D:
    .incbin "gfx/world/atr_9D.atr"          ; C04B-C08A (64 bytes)
World_atr_9E:
    .incbin "gfx/world/atr_9E.atr"          ; C08B-C0CA (64 bytes)
World_atr_9F:
    .incbin "gfx/world/atr_9F.atr"          ; C0CB-C10A (64 bytes)
World_atr_A0:
    .incbin "gfx/world/atr_A0.atr"          ; C10B-C14A (64 bytes)
World_atr_A1:
    .incbin "gfx/world/atr_A1.atr"          ; C14B-C18A (64 bytes)
World_atr_A2:
    .incbin "gfx/world/atr_A2.atr"          ; C18B-C1CA (64 bytes)
World_atr_A3:
    .incbin "gfx/world/atr_A3.atr"          ; C1CB-C20A (64 bytes)
World_atr_A4:
    .incbin "gfx/world/atr_A4.atr"          ; C20B-C24A (64 bytes)
World_atr_A5:
    .incbin "gfx/world/atr_A5.atr"          ; C24B-C28A (64 bytes)
World_atr_A6:
    .incbin "gfx/world/atr_A6.atr"          ; C28B-C2CA (64 bytes)
World_atr_A7:
    .incbin "gfx/world/atr_A7.atr"          ; C2CB-C30A (64 bytes)
World_atr_A8:
    .incbin "gfx/world/atr_A8.atr"          ; C30B-C34A (64 bytes)
World_atr_A9:
    .incbin "gfx/world/atr_A9.atr"          ; C34B-C38A (64 bytes)
World_atr_AA:
    .incbin "gfx/world/atr_AA.atr"          ; C38B-C3CA (64 bytes)
World_atr_AB:
    .incbin "gfx/world/atr_AB.atr"          ; C3CB-C40A (64 bytes)
World_atr_AC:
    .incbin "gfx/world/atr_AC.atr"          ; C40B-C44A (64 bytes)
World_atr_AD:
    .incbin "gfx/world/atr_AD.atr"          ; C44B-C48A (64 bytes)
World_atr_AE:
    .incbin "gfx/world/atr_AE.atr"          ; C48B-C4CA (64 bytes)
World_atr_AF:
    .incbin "gfx/world/atr_AF.atr"          ; C4CB-C50A (64 bytes)
World_atr_B0:
    .incbin "gfx/world/atr_B0.atr"          ; C50B-C54A (64 bytes)
World_atr_B1:
    .incbin "gfx/world/atr_B1.atr"          ; C54B-C58A (64 bytes)
World_atr_B2:
    .incbin "gfx/world/atr_B2.atr"          ; C58B-C5CA (64 bytes)
World_atr_B3:
    .incbin "gfx/world/atr_B3.atr"          ; C5CB-C60A (64 bytes)
World_atr_B4:
    .incbin "gfx/world/atr_B4.atr"          ; C60B-C64A (64 bytes)
World_atr_B5:
    .incbin "gfx/world/atr_B5.atr"          ; C64B-C68A (64 bytes)
World_atr_B6:
    .incbin "gfx/world/atr_B6.atr"          ; C68B-C6CA (64 bytes)
World_atr_B7:
    .incbin "gfx/world/atr_B7.atr"          ; C6CB-C70A (64 bytes)
World_atr_B8:
    .incbin "gfx/world/atr_B8.atr"          ; C70B-C74A (64 bytes)
World_atr_B9:
    .incbin "gfx/world/atr_B9.atr"          ; C74B-C78A (64 bytes)
World_atr_BA:
    .incbin "gfx/world/atr_BA.atr"          ; C78B-C7CA (64 bytes)
World_atr_BB:
    .incbin "gfx/world/atr_BB.atr"          ; C7CB-C80A (64 bytes)
World_atr_BC:
    .incbin "gfx/world/atr_BC.atr"          ; C80B-C84A (64 bytes)
World_atr_BD:
    .incbin "gfx/world/atr_BD.atr"          ; C84B-C88A (64 bytes)
World_atr_BE:
    .incbin "gfx/world/atr_BE.atr"          ; C88B-C8CA (64 bytes)
World_atr_BF:
    .incbin "gfx/world/atr_BF.atr"          ; C8CB-C90A (64 bytes)
World_atr_C0:
    .incbin "gfx/world/atr_C0.atr"          ; C90B-C94A (64 bytes)
World_atr_C1:
    .incbin "gfx/world/atr_C1.atr"          ; C94B-C98A (64 bytes)
World_atr_C2:
    .incbin "gfx/world/atr_C2.atr"          ; C98B-C9CA (64 bytes)
World_atr_C3:
    .incbin "gfx/world/atr_C3.atr"          ; C9CB-CA0A (64 bytes)
World_atr_C4:
    .incbin "gfx/world/atr_C4.atr"          ; CA0B-CA4A (64 bytes)
World_atr_C5:
    .incbin "gfx/world/atr_C5.atr"          ; CA4B-CA8A (64 bytes)
World_atr_C6:
    .incbin "gfx/world/atr_C6.atr"          ; CA8B-CACA (64 bytes)
World_atr_C7:
    .incbin "gfx/world/atr_C7.atr"          ; CACB-CB0A (64 bytes)
World_atr_C8:
    .incbin "gfx/world/atr_C8.atr"          ; CB0B-CB4A (64 bytes)
World_atr_C9:
    .incbin "gfx/world/atr_C9.atr"          ; CB4B-CB8A (64 bytes)
World_atr_CA:
    .incbin "gfx/world/atr_CA.atr"          ; CB8B-CBCA (64 bytes)
World_atr_CB:
    .incbin "gfx/world/atr_CB.atr"          ; CBCB-CC0A (64 bytes)
World_atr_CC:
    .incbin "gfx/world/atr_CC.atr"          ; CC0B-CC4A (64 bytes)
World_atr_CD:
    .incbin "gfx/world/atr_CD.atr"          ; CC4B-CC8A (64 bytes)
World_atr_CE:
    .incbin "gfx/world/atr_CE.atr"          ; CC8B-CCCA (64 bytes)
World_atr_CF:
    .incbin "gfx/world/atr_CF.atr"          ; CCCB-CD0A (64 bytes)
World_atr_D0:
    .incbin "gfx/world/atr_D0.atr"          ; CD0B-CD4A (64 bytes)
World_atr_D1:
    .incbin "gfx/world/atr_D1.atr"          ; CD4B-CD8A (64 bytes)
World_atr_D2:
    .incbin "gfx/world/atr_D2.atr"          ; CD8B-CDCA (64 bytes)
World_atr_D3:
    .incbin "gfx/world/atr_D3.atr"          ; CDCB-CE0A (64 bytes)
World_atr_D4:
    .incbin "gfx/world/atr_D4.atr"          ; CE0B-CE4A (64 bytes)
World_atr_D5:
    .incbin "gfx/world/atr_D5.atr"          ; CE4B-CE8A (64 bytes)
World_atr_D6:
    .incbin "gfx/world/atr_D6.atr"          ; CE8B-CECA (64 bytes)
World_atr_D7:
    .incbin "gfx/world/atr_D7.atr"          ; CECB-CF0A (64 bytes)
World_atr_D8:
    .incbin "gfx/world/atr_D8.atr"          ; CF0B-CF4A (64 bytes)
World_atr_D9:
    .incbin "gfx/world/atr_D9.atr"          ; CF4B-CF8A (64 bytes)
World_atr_DA:
    .incbin "gfx/world/atr_DA.atr"          ; CF8B-CFCA (64 bytes)
World_atr_DB:
    .incbin "gfx/world/atr_DB.atr"          ; CFCB-D00A (64 bytes)
World_atr_DC:
    .incbin "gfx/world/atr_DC.atr"          ; D00B-D04A (64 bytes)
World_atr_DD:
    .incbin "gfx/world/atr_DD.atr"          ; D04B-D08A (64 bytes)
World_atr_DE:
    .incbin "gfx/world/atr_DE.atr"          ; D08B-D0CA (64 bytes)
World_atr_DF:
    .incbin "gfx/world/atr_DF.atr"          ; D0CB-D10A (64 bytes)
World_atr_E0:
    .incbin "gfx/world/atr_E0.atr"          ; D10B-D14A (64 bytes)
World_atr_E1:
    .incbin "gfx/world/atr_E1.atr"          ; D14B-D18A (64 bytes)
World_atr_E2:
    .incbin "gfx/world/atr_E2.atr"          ; D18B-D1CA (64 bytes)
World_atr_E3:
    .incbin "gfx/world/atr_E3.atr"          ; D1CB-D20A (64 bytes)
World_atr_E4:
    .incbin "gfx/world/atr_E4.atr"          ; D20B-D24A (64 bytes)
World_atr_E5:
    .incbin "gfx/world/atr_E5.atr"          ; D24B-D28A (64 bytes)
World_atr_E6:
    .incbin "gfx/world/atr_E6.atr"          ; D28B-D2CA (64 bytes)
World_atr_E7:
    .incbin "gfx/world/atr_E7.atr"          ; D2CB-D30A (64 bytes)
World_atr_E8:
    .incbin "gfx/world/atr_E8.atr"          ; D30B-D34A (64 bytes)
World_atr_E9:
    .incbin "gfx/world/atr_E9.atr"          ; D34B-D38A (64 bytes)
World_atr_EA:
    .incbin "gfx/world/atr_EA.atr"          ; D38B-D3CA (64 bytes)
World_atr_EB:
    .incbin "gfx/world/atr_EB.atr"          ; D3CB-D40A (64 bytes)
World_atr_EC:
    .incbin "gfx/world/atr_EC.atr"          ; D40B-D44A (64 bytes)
World_atr_ED:
    .incbin "gfx/world/atr_ED.atr"          ; D44B-D48A (64 bytes)
World_atr_EE:
    .incbin "gfx/world/atr_EE.atr"          ; D48B-D4CA (64 bytes)
World_atr_EF:
    .incbin "gfx/world/atr_EF.atr"          ; D4CB-D50A (64 bytes)
World_atr_F0:
    .incbin "gfx/world/atr_F0.atr"          ; D50B-D54A (64 bytes)
World_atr_F1:
    .incbin "gfx/world/atr_F1.atr"          ; D54B-D58A (64 bytes)
World_atr_F2:
    .incbin "gfx/world/atr_F2.atr"          ; D58B-D5CA (64 bytes)
World_atr_F3:
    .incbin "gfx/world/atr_F3.atr"          ; D5CB-D60A (64 bytes)
World_atr_F4:
    .incbin "gfx/world/atr_F4.atr"          ; D60B-D64A (64 bytes)
World_atr_F5:
    .incbin "gfx/world/atr_F5.atr"          ; D64B-D68A (64 bytes)
World_atr_F6:
    .incbin "gfx/world/atr_F6.atr"          ; D68B-D6CA (64 bytes)
World_atr_F7:
    .incbin "gfx/world/atr_F7.atr"          ; D6CB-D70A (64 bytes)
World_atr_F8:
    .incbin "gfx/world/atr_F8.atr"          ; D70B-D74A (64 bytes)
World_atr_F9:
    .incbin "gfx/world/atr_F9.atr"          ; D74B-D78A (64 bytes)
World_atr_FA:
    .incbin "gfx/world/atr_FA.atr"          ; D78B-D7CA (64 bytes)
World_atr_FB:
    .incbin "gfx/world/atr_FB.atr"          ; D7CB-D80A (64 bytes)
World_atr_FC:
    .incbin "gfx/world/atr_FC.atr"          ; D80B-D84A (64 bytes)
World_atr_FD:
    .incbin "gfx/world/atr_FD.atr"          ; D84B-D88A (64 bytes)
World_atr_FE:
    .incbin "gfx/world/atr_FE.atr"          ; D88B-D8CA (64 bytes)
World_atr_FF:
    .incbin "gfx/world/atr_FF.atr"          ; D8CB-D90A (64 bytes)
    .byte $FF,$40,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00; D90B
; free space: $D91B-$FFAF (9877 bytes of $00, the linker fills up to the fixed tail)

; ---- fixed from $FFB0 on (segment BANK36_FIXED, placed by src/ff7.cfg): reset code, boot stub, vectors
.segment "BANK36_FIXED"

    .res 16, $00                                                    ; FFB0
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
