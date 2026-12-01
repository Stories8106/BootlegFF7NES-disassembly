; Bank 35  (file offset $1A8010)
; first written by tools/make_src.py (code/data split by tools/trace_code.py, data layouts by tools/src_data.py);
; edited by hand since. Address comments are where a line was in the original ROM
.include "ram.inc"
.export GfxRecordTable
.segment "BANK35"

GfxRecordTable:
    .word GfxRecordTable+121, GfxRecordTable_01, GfxRecordTable_02, GfxRecordTable_03                   ; 8000
    .word GfxRecordTable_04, GfxRecordTable_05, GfxRecordTable_06, GfxRecordTable_07                                ; 8008
    .word GfxRecordTable_08, GfxRecordTable_09, GfxRecordTable_0A, GfxRecordTable_0B                                ; 8010
    .word GfxRecordTable_0C, GfxRecordTable_0D, GfxRecordTable_0E, GfxRecordTable_0F                                ; 8018
    .word GfxRecordTable_10, GfxRecordTable_11, GfxRecordTable_12, GfxRecordTable_13                                ; 8020
    .word GfxRecordTable_14, GfxRecordTable_15, GfxRecordTable_16, GfxRecordTable_17                                ; 8028
    .word GfxRecordTable_18, GfxRecordTable_19, GfxRecordTable_1A, GfxRecordTable_1B                                ; 8030
    .word GfxRecordTable_1C, GfxRecordTable_1D, GfxRecordTable_1E, GfxRecordTable_1F                                ; 8038
    .word GfxRecordTable_20, GfxRecordTable_21, GfxRecordTable_22, GfxRecordTable_23                                ; 8040
    .word GfxRecordTable_24, GfxRecordTable_25, GfxRecordTable_25, GfxRecordTable_27                                ; 8048
    .word GfxRecordTable_28, GfxRecordTable_29, GfxRecordTable_2A, GfxRecordTable_2B                                ; 8050
    .word GfxRecordTable_2C, AnimGfx_32, AnimGfx_33, AnimGfx_34                 ; 8058
    .word AnimGfx_35, AnimGfx_36, AnimGfx_37, AnimGfx_38            ; 8060
    .word AnimGfx_39, AnimGfx_3A, AnimGfx_3B, AnimGfx_3C            ; 8068
    .word AnimGfx_3D, AnimGfx_3E, AnimGfx_3F, AnimGfx_40            ; 8070
    .word $0040, GfxRecordTable_3D, GfxRecordTable_3E, GfxRecordTable_3F                                ; 8078
    .word GfxRecordTable_40, GfxRecordTable_41, GfxRecordTable_42, GfxRecordTable_43                                ; 8080
    .word GfxRecordTable_44, GfxRecordTable_45, GfxRecordTable_46, $0000                                ; 8088
    .res 237, $00                                                   ; 8090
GfxRecordTable_02:
    .byte $03,$03,$03,$03                                           ; 817D
    .incbin "gfx/portraits/02.chr"          ; 8181-8280 (256 bytes)
GfxRecordTable_03:
    .byte $03,$03,$03,$03                                           ; 8281
    .incbin "gfx/portraits/03.chr"          ; 8285-8384 (256 bytes)
GfxRecordTable_04:
    .byte $03,$03,$03,$03                                           ; 8385
    .incbin "gfx/portraits/04.chr"          ; 8389-8488 (256 bytes)
GfxRecordTable_05:
    .byte $03,$03,$03,$03                                           ; 8489
    .incbin "gfx/portraits/05.chr"          ; 848D-858C (256 bytes)
GfxRecordTable_06:
    .byte $01,$01,$01,$01                                           ; 858D
    .incbin "gfx/portraits/06.chr"          ; 8591-8690 (256 bytes)
GfxRecordTable_07:
    .byte $00,$00,$03,$03                                           ; 8691
    .incbin "gfx/portraits/07.chr"          ; 8695-8794 (256 bytes)
GfxRecordTable_08:
    .byte $02,$02,$02,$03                                           ; 8795
    .incbin "gfx/portraits/08.chr"          ; 8799-8898 (256 bytes)
GfxRecordTable_09:
    .byte $03,$03,$03,$03                                           ; 8899
    .incbin "gfx/portraits/09.chr"          ; 889D-899C (256 bytes)
GfxRecordTable_0A:
    .byte $02,$02,$03,$03                                           ; 899D
    .incbin "gfx/portraits/10.chr"          ; 89A1-8AA0 (256 bytes)
GfxRecordTable_0B:
    .byte $03,$03,$03,$03                                           ; 8AA1
    .incbin "gfx/portraits/11.chr"          ; 8AA5-8BA4 (256 bytes)
GfxRecordTable_0C:
    .byte $01,$01,$01,$01                                           ; 8BA5
    .incbin "gfx/portraits/12.chr"          ; 8BA9-8CA8 (256 bytes)
GfxRecordTable_0D:
    .byte $03,$03,$03,$03                                           ; 8CA9
    .incbin "gfx/portraits/13.chr"          ; 8CAD-8DAC (256 bytes)
GfxRecordTable_0E:
    .byte $03,$03,$03,$03                                           ; 8DAD
    .incbin "gfx/portraits/14.chr"          ; 8DB1-8EB0 (256 bytes)
GfxRecordTable_0F:
    .byte $03,$03,$03,$03                                           ; 8EB1
    .incbin "gfx/portraits/15.chr"          ; 8EB5-8FB4 (256 bytes)
GfxRecordTable_10:
    .byte $03,$03,$03,$03                                           ; 8FB5
    .incbin "gfx/portraits/16.chr"          ; 8FB9-90B8 (256 bytes)
GfxRecordTable_11:
    .byte $03,$03,$03,$03                                           ; 90B9
    .incbin "gfx/portraits/17.chr"          ; 90BD-91BC (256 bytes)
GfxRecordTable_12:
    .byte $03,$03,$03,$03                                           ; 91BD
    .incbin "gfx/portraits/18.chr"          ; 91C1-92C0 (256 bytes)
GfxRecordTable_13:
    .byte $03,$03,$03,$03                                           ; 92C1
    .incbin "gfx/portraits/19.chr"          ; 92C5-93C4 (256 bytes)
GfxRecordTable_14:
    .byte $03,$03,$03,$03                                           ; 93C5
    .incbin "gfx/portraits/20.chr"          ; 93C9-94C8 (256 bytes)
GfxRecordTable_15:
    .byte $03,$03,$03,$03                                           ; 94C9
    .incbin "gfx/portraits/21.chr"          ; 94CD-95CC (256 bytes)
GfxRecordTable_16:
    .byte $03,$03,$03,$03                                           ; 95CD
    .incbin "gfx/portraits/22.chr"          ; 95D1-96D0 (256 bytes)
GfxRecordTable_17:
    .byte $03,$03,$03,$03                                           ; 96D1
    .incbin "gfx/portraits/23.chr"          ; 96D5-97D4 (256 bytes)
GfxRecordTable_18:
    .byte $03,$03,$03,$03                                           ; 97D5
    .incbin "gfx/portraits/24.chr"          ; 97D9-98D8 (256 bytes)
GfxRecordTable_19:
    .byte $03,$03,$03,$03                                           ; 98D9
    .incbin "gfx/portraits/25.chr"          ; 98DD-99DC (256 bytes)
GfxRecordTable_1A:
    .byte $02,$03,$03,$03                                           ; 99DD
    .incbin "gfx/portraits/26.chr"          ; 99E1-9AE0 (256 bytes)
GfxRecordTable_1B:
    .byte $03,$03,$03,$03                                           ; 9AE1
    .incbin "gfx/portraits/27.chr"          ; 9AE5-9BE4 (256 bytes)
GfxRecordTable_1C:
    .byte $01,$01,$01,$01                                           ; 9BE5
    .incbin "gfx/portraits/28.chr"          ; 9BE9-9CE8 (256 bytes)
GfxRecordTable_1D:
    .byte $00,$00,$03,$03                                           ; 9CE9
    .incbin "gfx/portraits/29.chr"          ; 9CED-9DEC (256 bytes)
GfxRecordTable_1E:
    .byte $03,$03,$03,$03                                           ; 9DED
    .incbin "gfx/portraits/30.chr"          ; 9DF1-9EF0 (256 bytes)
GfxRecordTable_1F:
    .byte $03,$03,$03,$03                                           ; 9EF1
    .incbin "gfx/portraits/31.chr"          ; 9EF5-9FF4 (256 bytes)
GfxRecordTable_20:
    .byte $03,$03,$03,$03                                           ; 9FF5
    .incbin "gfx/portraits/32.chr"          ; 9FF9-A0F8 (256 bytes)
GfxRecordTable_21:
    .byte $03,$03,$03,$03                                           ; A0F9
    .incbin "gfx/portraits/33.chr"          ; A0FD-A1FC (256 bytes)
GfxRecordTable_22:
    .byte $03,$03,$03,$03                                           ; A1FD
    .incbin "gfx/portraits/34.chr"          ; A201-A300 (256 bytes)
GfxRecordTable_23:
    .byte $03,$03,$03,$01                                           ; A301
    .incbin "gfx/portraits/35.chr"          ; A305-A404 (256 bytes)
GfxRecordTable_24:
    .byte $03,$03,$03,$03                                           ; A405
    .incbin "gfx/portraits/36.chr"          ; A409-A508 (256 bytes)
GfxRecordTable_25:
    .byte $0F,$36,$28,$0F,$0F,$36,$12,$0F,$0F,$36,$12,$0F,$00,$00,$01,$02; A509
    .byte $61,$C2,$94,$08,$10,$61,$A2,$C4,$27,$6E,$CC,$88,$00,$00,$61,$43; A519
    .byte $11,$23,$47,$8F,$9B,$37,$47,$46,$0F,$1F,$3F,$7F,$7F,$FE,$FC,$FC; A529
    .byte $D8,$B4,$6A,$6C,$5F,$7F,$FF,$0E,$E0,$F8,$FC,$FE,$FE,$D2,$02,$03; A539
    .byte $90,$88,$49,$4F,$47,$07,$27,$24,$7F,$7F,$3F,$3F,$3F,$3F,$1F,$1F; A549
    .byte $0C,$99,$92,$35,$2B,$4F,$7C,$FF,$C3,$87,$8F,$8E,$1C,$38,$38,$3E; A559
    .byte $A4,$28,$48,$D0,$D0,$30,$20,$00,$FC,$F8,$F8,$70,$70,$20,$20,$00; A569
    .byte $07,$02,$02,$00,$00,$00,$07,$7F,$01,$01,$01,$01,$01,$01,$1F,$FF; A579
    .byte $26,$87,$D4,$C6,$C6,$62,$EB,$EB,$9F,$9F,$8F,$8F,$8F,$CF,$C7,$C7; A589
    .byte $F3,$F2,$F0,$F0,$F0,$F0,$F8,$58,$77,$63,$60,$E0,$E0,$B0,$B0,$58; A599
    .byte $87,$CF,$07,$04,$0E,$0E,$0F,$1F,$07,$8F,$04,$00,$00,$08,$08,$0C; A5A9
    .byte $E4,$C0,$81,$1F,$01,$01,$03,$8F,$FE,$0C,$00,$00,$00,$00,$00,$00; A5B9
    .byte $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$E3,$E3,$F3,$33,$33,$33,$33,$39; A5C9
    .byte $4C,$4E,$4F,$27,$27,$23,$13,$13,$48,$4C,$46,$23,$21,$20,$10,$10; A5D9
    .byte $1F,$1F,$01,$9F,$C7,$E1,$F1,$F1,$1C,$08,$00,$07,$80,$C0,$E0,$70; A5E9
    .byte $FF,$FF,$FF,$FF,$FF,$FF,$FE,$FC,$00,$00,$00,$80,$01,$03,$0F,$1F; A5F9
    .byte $FF,$FF,$FF,$FE,$FE,$F7,$47,$C7,$39,$39,$79,$F9,$F9,$FD,$FF,$FF; A609
GfxRecordTable_27:
    .byte $0F,$36,$17,$0F,$0F,$30,$30,$30,$0F,$30,$30,$30,$00,$00,$00,$00; A619
    .byte $0E,$06,$0D,$0A,$02,$04,$08,$38,$07,$0C,$08,$01,$01,$03,$07,$07; A629
    .byte $80,$80,$00,$00,$01,$01,$03,$07,$7F,$7F,$FF,$FF,$FE,$FF,$FF,$FF; A639
    .byte $00,$00,$30,$18,$80,$C0,$80,$00,$FF,$FF,$FF,$FF,$7F,$FF,$FF,$FF; A649
    .byte $7F,$7F,$3F,$3F,$3F,$7F,$0F,$07,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF; A659
    .byte $30,$62,$62,$AB,$8B,$FF,$38,$30,$2F,$3F,$5F,$1F,$FF,$FF,$3F,$3F; A669
    .byte $0E,$1F,$7D,$F8,$FF,$FC,$61,$FC,$FF,$FF,$FA,$F0,$F3,$FF,$FE,$FF; A679
    .byte $00,$F8,$F8,$F2,$02,$00,$00,$00,$FF,$FF,$F7,$ED,$FD,$FF,$FF,$FF; A689
    .byte $07,$07,$07,$07,$07,$07,$0F,$0F,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF; A699
    .byte $59,$6B,$9F,$4F,$FF,$7B,$F5,$FF,$77,$F7,$FF,$BF,$7F,$7F,$7F,$FF; A6A9
    .byte $5F,$1F,$FF,$FF,$C1,$C0,$FF,$FF,$BF,$FF,$FF,$FF,$FF,$FF,$FF,$FF; A6B9
    .byte $00,$00,$C0,$F0,$FE,$7F,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF; A6C9
    .byte $1F,$3F,$3F,$1F,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF; A6D9
    .byte $F0,$E8,$F7,$F9,$F9,$FB,$FE,$FE,$FF,$F7,$FF,$FF,$FF,$FF,$FF,$FF; A6E9
    .byte $38,$00,$FF,$F1,$F8,$FE,$FF,$FF,$C7,$FF,$FF,$FF,$FF,$FF,$FF,$FF; A6F9
    .byte $3F,$0F,$07,$E7,$07,$0F,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF; A709
    .res 16, $FF                                                    ; A719
GfxRecordTable_28:
    .byte $0F,$36,$17,$0F,$0F,$36,$17,$0F,$0F,$30,$30,$30,$00,$00,$00,$01; A729
    .byte $00,$00,$00,$00,$00,$03,$05,$0B,$00,$00,$00,$00,$01,$00,$03,$07; A739
    .byte $00,$03,$20,$C3,$DF,$70,$C0,$80,$00,$00,$1F,$3F,$3F,$FF,$E1,$C3; A749
    .byte $00,$18,$7F,$8F,$FB,$7F,$FF,$00,$00,$E0,$FF,$FF,$FF,$FF,$FF,$FF; A759
    .byte $00,$00,$00,$A0,$D0,$E0,$F0,$18,$00,$00,$80,$C0,$E0,$F0,$F8,$FC; A769
    .byte $17,$0E,$3C,$1D,$7F,$7E,$7D,$7A,$0F,$1F,$1F,$3F,$3F,$3F,$3F,$3D; A779
    .byte $08,$30,$F6,$FF,$C8,$E3,$C7,$CB,$BC,$7F,$FF,$FF,$FF,$CF,$E7,$80; A789
    .byte $83,$2B,$53,$C2,$82,$0E,$C6,$6E,$1F,$73,$E1,$81,$01,$F1,$F9,$F1; A799
    .byte $8C,$C6,$C3,$C3,$C1,$E1,$E8,$E1,$BC,$DE,$EF,$EF,$EF,$EF,$EF,$EF; A7A9
    .byte $34,$34,$14,$18,$2E,$2C,$2E,$2E,$38,$38,$38,$3C,$1C,$1E,$1E,$1F; A7B9
    .byte $08,$29,$68,$0C,$7F,$83,$1F,$1F,$11,$30,$70,$70,$80,$7C,$00,$00; A7C9
    .byte $B7,$0F,$3D,$3C,$FA,$FE,$FB,$F6,$F9,$F1,$03,$03,$05,$01,$06,$0F; A7D9
    .byte $EA,$FD,$2A,$7D,$EE,$DF,$6F,$EF,$EF,$FF,$DF,$EF,$9F,$3F,$FF,$FF; A7E9
    .byte $07,$07,$07,$07,$03,$03,$03,$03,$1F,$0F,$0F,$0F,$0F,$0F,$0F,$0F; A7F9
    .byte $3F,$87,$FE,$FB,$97,$B1,$90,$A0,$80,$FF,$FF,$FC,$F8,$D8,$F8,$F8; A809
    .byte $BA,$BB,$FA,$FA,$FB,$FF,$1D,$3F,$46,$C7,$07,$07,$07,$03,$03,$01; A819
    .byte $E7,$67,$6B,$63,$31,$35,$91,$9A,$FF,$EF,$E7,$E7,$F7,$F3,$F3,$F9; A829
GfxRecordTable_29:
    .byte $0F,$36,$17,$0F,$0F,$36,$17,$0F,$0F,$30,$30,$30,$00,$01,$00,$01; A839
    .byte $7B,$4C,$06,$07,$03,$01,$07,$03,$FD,$3F,$0F,$02,$01,$03,$02,$06; A849
    .byte $1F,$8A,$6F,$E4,$3C,$18,$00,$00,$F9,$FD,$FF,$FC,$18,$00,$00,$00; A859
    .byte $F2,$F2,$BC,$3C,$C6,$76,$72,$3B,$F3,$F9,$F9,$FC,$3C,$0E,$0F,$07; A869
    .byte $97,$D8,$E8,$A8,$C4,$04,$6E,$A0,$6F,$27,$17,$17,$1B,$4B,$01,$01; A879
    .byte $06,$06,$04,$04,$0A,$8D,$47,$AB,$04,$04,$04,$04,$04,$87,$C1,$67; A889
    .byte $00,$00,$00,$00,$00,$02,$81,$E3,$00,$00,$00,$00,$00,$81,$C3,$C0; A899
    .byte $1B,$1B,$0A,$06,$BF,$F8,$7E,$AF,$07,$07,$07,$0F,$7F,$FF,$FF,$7F; A8A9
    .byte $C1,$90,$62,$31,$E6,$97,$5B,$1B,$80,$C0,$C0,$E2,$FB,$7B,$BF,$FF; A8B9
    .byte $56,$ED,$2E,$04,$05,$05,$02,$02,$37,$DC,$3D,$07,$06,$06,$03,$03; A8C9
    .byte $C0,$C0,$A0,$25,$01,$0A,$07,$06,$E0,$E0,$C0,$82,$06,$07,$0F,$0F; A8D9
    .byte $69,$31,$1B,$07,$81,$C1,$7F,$7F,$3C,$1C,$00,$00,$00,$00,$80,$80; A8E9
    .byte $9F,$5F,$FF,$EF,$EF,$AF,$D9,$A3,$FF,$FF,$1F,$3F,$7F,$DF,$3F,$7F; A8F9
    .byte $01,$01,$00,$00,$00,$00,$00,$00,$01,$01,$00,$00,$00,$00,$00,$00; A909
    .byte $83,$40,$25,$90,$48,$54,$5A,$5D,$00,$80,$CB,$E3,$70,$78,$7C,$7E; A919
    .byte $FF,$FF,$DF,$3F,$3F,$3F,$3C,$61,$00,$00,$E0,$C0,$00,$00,$03,$1F; A929
    .byte $EF,$FF,$FA,$F6,$EE,$FF,$FF,$FF,$13,$03,$07,$0F,$1F,$3F,$FF,$FF; A939
GfxRecordTable_2A:
    .byte $0F,$36,$17,$0F,$0F,$30,$30,$30,$0F,$30,$30,$30,$00,$00,$00,$00; A949
    .byte $29,$DB,$16,$0B,$D5,$71,$0F,$07,$F0,$3C,$0F,$07,$E3,$FF,$1F,$FF; A959
    .byte $61,$B0,$D8,$9C,$FF,$FF,$FF,$FF,$F3,$79,$3D,$FF,$FF,$FF,$FF,$FF; A969
    .byte $8D,$CB,$F9,$FB,$FF,$FF,$FF,$FF,$E9,$E9,$EB,$EF,$FF,$FF,$FF,$FF; A979
    .byte $FF,$FF,$FF,$FF,$FF,$FF,$1F,$1F,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF; A989
    .byte $FF,$0B,$4F,$B2,$C3,$03,$08,$09,$1F,$07,$1F,$7F,$E4,$8C,$0F,$1B; A999
    .byte $FF,$FF,$FC,$50,$84,$03,$18,$1C,$FF,$FF,$FF,$8F,$03,$80,$00,$E3; A9A9
    .byte $FF,$E0,$40,$00,$01,$03,$5F,$39,$FF,$FF,$FF,$FF,$FE,$FC,$20,$FE; A9B9
    .byte $FC,$DE,$33,$EF,$C3,$C7,$C3,$C3,$FF,$E1,$CF,$1F,$3F,$3F,$3F,$3F; A9C9
    .byte $11,$13,$26,$2B,$20,$7F,$7F,$73,$13,$33,$27,$6C,$60,$70,$7F,$40; A9D9
    .byte $F7,$DC,$23,$4C,$92,$0C,$18,$13,$FF,$3D,$3F,$3F,$7F,$F7,$EF,$FF; A9E9
    .byte $F4,$E7,$D0,$9E,$02,$60,$80,$78,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF; A9F9
    .byte $C3,$07,$87,$07,$07,$0F,$1F,$3F,$3F,$FF,$FF,$FF,$FF,$FF,$FF,$FF; AA09
    .byte $B8,$1C,$07,$05,$02,$01,$00,$00,$00,$08,$06,$03,$03,$01,$00,$00; AA19
    .byte $84,$CD,$DB,$E5,$08,$F4,$F8,$00,$7F,$3F,$3E,$FF,$FD,$F9,$A1,$01; AA29
    .byte $8F,$87,$40,$40,$C0,$C0,$C0,$60,$87,$80,$C0,$C0,$C0,$C0,$E0,$E0; AA39
    .byte $FF,$FF,$CF,$47,$01,$02,$03,$00,$FF,$FF,$5F,$0C,$06,$03,$00,$01; AA49
GfxRecordTable_2B:
    .byte $0F,$36,$12,$0F,$0F,$30,$30,$30,$0F,$30,$30,$30,$00,$00,$00,$00; AA59
    .byte $06,$0B,$07,$03,$13,$1F,$9F,$7F,$05,$09,$07,$01,$00,$1E,$0F,$DF; AA69
    .byte $19,$26,$1A,$DE,$FE,$6E,$76,$B8,$19,$3F,$1F,$DF,$3F,$1F,$0F,$07; AA79
    .byte $CF,$DF,$FF,$3E,$7E,$3F,$3F,$3F,$5F,$7F,$7F,$FF,$FF,$FF,$FF,$FF; AA89
    .byte $04,$14,$34,$34,$BA,$FA,$3A,$FA,$FC,$FC,$EC,$EC,$E6,$C6,$E6,$E6; AA99
    .byte $7F,$E8,$F3,$0C,$02,$33,$C3,$83,$20,$30,$FF,$FF,$FF,$FF,$FE,$7E; AAA9
    .byte $B8,$F0,$FF,$47,$FF,$C6,$98,$7A,$07,$0F,$F7,$FF,$BF,$3F,$77,$F7; AAB9
    .byte $7F,$FF,$FF,$FF,$FF,$01,$40,$00,$FF,$FF,$FF,$FF,$FF,$FE,$BF,$FF; AAC9
    .byte $FA,$FA,$FB,$FC,$FF,$FF,$7F,$3F,$C6,$E6,$FF,$FF,$FF,$FF,$FF,$FF; AAD9
    .byte $B2,$FE,$77,$96,$E7,$3F,$0D,$04,$7F,$0D,$0D,$0D,$FC,$1C,$04,$04; AAE9
    .byte $9A,$97,$13,$0B,$04,$01,$80,$83,$F7,$FF,$FF,$FF,$FF,$FF,$7F,$7F; AAF9
    .byte $40,$88,$00,$00,$C0,$C0,$40,$D0,$BF,$07,$80,$80,$80,$C0,$80,$E0; AB09
    .byte $2F,$4F,$CF,$EF,$9F,$8F,$0F,$1F,$FF,$FF,$FF,$9F,$81,$00,$00,$00; AB19
    .byte $02,$02,$03,$02,$02,$03,$06,$04,$02,$02,$03,$03,$03,$03,$03,$07; AB29
    .byte $C4,$48,$60,$A0,$A0,$C0,$F4,$FF,$3F,$3F,$1F,$9F,$DF,$FF,$FF,$FF; AB39
    .byte $40,$83,$81,$C9,$8D,$C3,$3C,$FF,$80,$01,$00,$01,$03,$00,$C0,$FF; AB49
    .byte $8F,$FF,$CF,$09,$0A,$D2,$C6,$F9,$08,$38,$F9,$FF,$FF,$FF,$3F,$FE; AB59
GfxRecordTable_2C:
    .byte $0F,$36,$17,$0F,$0F,$36,$12,$0F,$0F,$36,$28,$0F,$02,$02,$00,$00; AB69
    .byte $00,$00,$00,$00,$01,$02,$07,$1E,$00,$00,$00,$00,$00,$00,$04,$3F; AB79
    .byte $02,$60,$60,$C0,$00,$7E,$86,$7F,$04,$00,$40,$80,$01,$01,$7F,$FF; AB89
    .byte $21,$03,$00,$00,$00,$00,$00,$FB,$40,$81,$07,$78,$83,$3F,$FF,$84; AB99
    .byte $C0,$C0,$C0,$30,$18,$08,$0F,$FF,$80,$80,$80,$00,$E0,$F0,$F0,$01; ABA9
    .byte $7F,$FD,$98,$FF,$FF,$7C,$3F,$1F,$3F,$67,$0D,$FF,$7C,$3F,$1F,$08; ABB9
    .byte $FF,$FB,$F0,$E0,$FD,$7F,$FF,$F7,$FF,$E7,$8F,$CF,$F0,$FF,$FF,$0F; ABC9
    .byte $FF,$FC,$7C,$7F,$FF,$FE,$FC,$FE,$E0,$73,$3F,$3F,$7F,$FF,$FE,$FF; ABD9
    .byte $D9,$01,$E3,$FF,$FF,$7F,$7F,$3F,$07,$9F,$FF,$FF,$FF,$FF,$3F,$FF; ABE9
    .byte $13,$13,$1D,$0D,$05,$05,$07,$06,$0D,$14,$10,$08,$04,$04,$07,$06; ABF9
    .byte $ED,$EA,$11,$E0,$50,$6D,$EA,$2E,$1E,$E7,$E6,$00,$E0,$F2,$19,$1D; AC09
    .byte $A7,$C3,$68,$70,$E0,$E1,$E1,$61,$5F,$1F,$17,$0F,$1F,$1F,$1F,$9F; AC19
    .byte $FE,$FE,$7E,$EC,$9C,$8E,$F8,$FF,$FF,$FF,$FF,$F6,$E6,$FC,$FC,$FC; AC29
    .byte $5E,$69,$00,$01,$03,$05,$08,$14,$CF,$D2,$03,$00,$01,$03,$07,$08; AC39
    .byte $06,$FC,$E7,$FC,$B7,$F8,$18,$E0,$F9,$03,$18,$03,$CF,$FF,$E7,$1F; AC49
    .byte $43,$CF,$BF,$DF,$3F,$3F,$30,$00,$BF,$3F,$7F,$FF,$FF,$FF,$FF,$FF; AC59
    .byte $FF,$F0,$F0,$FC,$FF,$FC,$00,$00,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF; AC69
AnimGfx_32:
    .byte $04,$04,$2F,$4C,$39,$3C,$09; AC79 EnemyGfx
    .byte $19,$29                   ; AC80 header (animation)
    .byte $00,$01,$02,$03           ; AC82 tile map row 0
    .byte $04,$05,$06,$07           ; AC86 tile map row 1
    .byte $08,$09,$0A,$0B           ; AC8A tile map row 2
    .byte $0C,$0D,$0E,$0F           ; AC8E tile map row 3
    .byte $10,$11,$12,$13           ; AC92 tile map row 4
    .byte $14,$15,$16,$17           ; AC96 tile map row 5
    .byte $18,$19,$1A,$1B           ; AC9A tile map row 6
    .byte $1C,$1D,$1E,$1F           ; AC9E tile map row 7
    .byte $20,$21,$22,$23           ; ACA2 tile map row 8
    .byte $24,$25,$26,$27           ; ACA6 tile map row 9
    .byte $28,$23,$29,$2A           ; ACAA tile map row 10
    .byte $2B,$2C,$2D,$2E           ; ACAE tile map row 11
    .byte $00,$00,$00               ; ACB2 attributes
    .byte $0F,$36,$38,$12,$0F,$36,$30,$16,$0F,$27,$19,$18,$0F,$36,$16,$18; ACB5 palette
    .incbin "gfx/anims/35_AC79.chr"         ; ACC5-AFB4 (752 bytes)
AnimGfx_33:
    .byte $04,$04,$2C,$4C,$39,$3C,$09; AFB5 EnemyGfx
    .byte $19,$29                   ; AFBC header (animation)
    .byte $00,$01,$02,$03           ; AFBE tile map row 0
    .byte $04,$05,$06,$07           ; AFC2 tile map row 1
    .byte $08,$09,$0A,$0B           ; AFC6 tile map row 2
    .byte $0C,$0D,$0E,$0F           ; AFCA tile map row 3
    .byte $10,$11,$12,$13           ; AFCE tile map row 4
    .byte $14,$15,$16,$17           ; AFD2 tile map row 5
    .byte $18,$19,$1A,$1B           ; AFD6 tile map row 6
    .byte $1C,$1D,$1E,$1F           ; AFDA tile map row 7
    .byte $10,$11,$12,$13           ; AFDE tile map row 8
    .byte $20,$21,$22,$23           ; AFE2 tile map row 9
    .byte $24,$25,$26,$27           ; AFE6 tile map row 10
    .byte $28,$29,$2A,$2B           ; AFEA tile map row 11
    .byte $00,$00,$00               ; AFEE attributes
    .byte $0F,$36,$38,$12,$0F,$36,$30,$16,$0F,$27,$19,$18,$0F,$36,$16,$18; AFF1 palette
    .incbin "gfx/anims/35_AFB5.chr"         ; B001-B2C0 (704 bytes)
AnimGfx_34:
    .byte $04,$04,$13,$4C,$39,$3C,$09; B2C1 EnemyGfx
    .byte $19,$29                   ; B2C8 header (animation)
    .byte $00,$01,$02,$00           ; B2CA tile map row 0
    .byte $00,$03,$04,$00           ; B2CE tile map row 1
    .byte $00,$05,$06,$00           ; B2D2 tile map row 2
    .byte $00,$07,$08,$00           ; B2D6 tile map row 3
    .byte $00,$09,$0A,$00           ; B2DA tile map row 4
    .byte $0B,$0C,$0B,$0C           ; B2DE tile map row 5
    .byte $00,$05,$06,$00           ; B2E2 tile map row 6
    .byte $00,$0D,$0E,$00           ; B2E6 tile map row 7
    .byte $0F,$10,$0F,$10           ; B2EA tile map row 8
    .byte $11,$12,$11,$12           ; B2EE tile map row 9
    .byte $00,$05,$06,$00           ; B2F2 tile map row 10
    .byte $00,$0D,$0E,$00           ; B2F6 tile map row 11
    .byte $00,$00,$00               ; B2FA attributes
    .byte $0F,$36,$38,$12,$0F,$36,$30,$16,$0F,$27,$19,$18,$0F,$36,$16,$18; B2FD palette
    .incbin "gfx/anims/35_B2C1.chr"         ; B30D-B43C (304 bytes)
AnimGfx_35:
    .byte $04,$04,$2D,$4C,$39,$3C,$09; B43D EnemyGfx
    .byte $19,$29                   ; B444 header (animation)
    .byte $00,$01,$02,$03           ; B446 tile map row 0
    .byte $04,$05,$06,$07           ; B44A tile map row 1
    .byte $08,$09,$0A,$00           ; B44E tile map row 2
    .byte $0B,$0C,$00,$00           ; B452 tile map row 3
    .byte $0D,$0E,$0F,$10           ; B456 tile map row 4
    .byte $11,$12,$13,$14           ; B45A tile map row 5
    .byte $15,$16,$17,$18           ; B45E tile map row 6
    .byte $19,$1A,$1B,$1C           ; B462 tile map row 7
    .byte $1D,$1E,$1F,$20           ; B466 tile map row 8
    .byte $21,$22,$23,$24           ; B46A tile map row 9
    .byte $25,$26,$27,$28           ; B46E tile map row 10
    .byte $29,$2A,$2B,$2C           ; B472 tile map row 11
    .byte $55,$55,$55               ; B476 attributes
    .byte $0F,$36,$38,$12,$0F,$36,$30,$16,$0F,$27,$19,$18,$0F,$36,$16,$18; B479 palette
    .incbin "gfx/anims/35_B43D.chr"         ; B489-B758 (720 bytes)
AnimGfx_36:
    .byte $04,$04,$1B,$4C,$39,$3C,$09; B759 EnemyGfx
    .byte $19,$29                   ; B760 header (animation)
    .byte $00,$01,$02,$00           ; B762 tile map row 0
    .byte $03,$04,$05,$06           ; B766 tile map row 1
    .byte $07,$08,$09,$0A           ; B76A tile map row 2
    .byte $00,$0B,$0C,$0D           ; B76E tile map row 3
    .byte $0E,$0F,$10,$00           ; B772 tile map row 4
    .byte $11,$12,$13,$14           ; B776 tile map row 5
    .byte $15,$16,$17,$18           ; B77A tile map row 6
    .byte $00,$19,$1A,$00           ; B77E tile map row 7
    .byte $00,$01,$02,$00           ; B782 tile map row 8
    .byte $03,$04,$05,$06           ; B786 tile map row 9
    .byte $07,$08,$09,$0A           ; B78A tile map row 10
    .byte $00,$0B,$0C,$0D           ; B78E tile map row 11
    .byte $00,$00,$00               ; B792 attributes
    .byte $0F,$36,$38,$12,$0F,$36,$30,$16,$0F,$27,$19,$18,$0F,$36,$16,$18; B795 palette
    .incbin "gfx/anims/35_B759.chr"         ; B7A5-B954 (432 bytes)
AnimGfx_37:
    .byte $04,$04,$2F,$4C,$39,$3C,$09; B955 EnemyGfx
    .byte $19,$29                   ; B95C header (animation)
    .byte $00,$01,$02,$03           ; B95E tile map row 0
    .byte $04,$05,$06,$07           ; B962 tile map row 1
    .byte $08,$09,$0A,$0B           ; B966 tile map row 2
    .byte $0C,$0D,$0E,$0F           ; B96A tile map row 3
    .byte $10,$11,$12,$13           ; B96E tile map row 4
    .byte $14,$15,$16,$17           ; B972 tile map row 5
    .byte $18,$19,$1A,$1B           ; B976 tile map row 6
    .byte $1C,$1D,$1E,$1F           ; B97A tile map row 7
    .byte $13,$20,$21,$22           ; B97E tile map row 8
    .byte $23,$24,$25,$26           ; B982 tile map row 9
    .byte $27,$28,$29,$2A           ; B986 tile map row 10
    .byte $2B,$2C,$2D,$2E           ; B98A tile map row 11
    .byte $00,$00,$00               ; B98E attributes
    .byte $0F,$36,$38,$12,$0F,$36,$30,$16,$0F,$27,$19,$18,$0F,$36,$16,$18; B991 palette
    .incbin "gfx/anims/35_B955.chr"         ; B9A1-BC90 (752 bytes)
AnimGfx_38:
    .byte $04,$04,$1D,$4C,$39,$3C,$09; BC91 EnemyGfx
    .byte $19,$29                   ; BC98 header (animation)
    .byte $00,$01,$02,$03           ; BC9A tile map row 0
    .byte $03,$04,$05,$03           ; BC9E tile map row 1
    .byte $06,$07,$08,$09           ; BCA2 tile map row 2
    .byte $03,$05,$0A,$03           ; BCA6 tile map row 3
    .byte $0B,$0C,$0D,$03           ; BCAA tile map row 4
    .byte $03,$0E,$0F,$03           ; BCAE tile map row 5
    .byte $10,$11,$12,$13           ; BCB2 tile map row 6
    .byte $03,$14,$15,$03           ; BCB6 tile map row 7
    .byte $0B,$0C,$0D,$03           ; BCBA tile map row 8
    .byte $03,$16,$17,$03           ; BCBE tile map row 9
    .byte $18,$19,$1A,$1B           ; BCC2 tile map row 10
    .byte $03,$17,$1C,$03           ; BCC6 tile map row 11
    .byte $00,$00,$AA               ; BCCA attributes
    .byte $0F,$36,$38,$12,$0F,$36,$30,$16,$0F,$27,$19,$18,$0F,$36,$16,$18; BCCD palette
    .incbin "gfx/anims/35_BC91.chr"         ; BCDD-BEAC (464 bytes)
AnimGfx_39:
    .byte $04,$04,$20,$4C,$39,$3C,$09; BEAD EnemyGfx
    .byte $19,$29                   ; BEB4 header (animation)
    .byte $00,$01,$02,$03           ; BEB6 tile map row 0
    .byte $04,$05,$06,$07           ; BEBA tile map row 1
    .byte $08,$09,$0A,$0B           ; BEBE tile map row 2
    .byte $0C,$0D,$0E,$0F           ; BEC2 tile map row 3
    .byte $10,$11,$12,$13           ; BEC6 tile map row 4
    .byte $14,$15,$16,$17           ; BECA tile map row 5
    .byte $12,$13,$10,$11           ; BECE tile map row 6
    .byte $16,$17,$14,$15           ; BED2 tile map row 7
    .byte $00,$01,$18,$19           ; BED6 tile map row 8
    .byte $04,$05,$1A,$1B           ; BEDA tile map row 9
    .byte $12,$13,$1C,$1D           ; BEDE tile map row 10
    .byte $16,$17,$1E,$1F           ; BEE2 tile map row 11
    .byte $00,$00,$00               ; BEE6 attributes
    .byte $0F,$36,$38,$12,$0F,$36,$30,$16,$0F,$27,$19,$18,$0F,$36,$16,$18; BEE9 palette
    .incbin "gfx/anims/35_BEAD.chr"         ; BEF9-C0F8 (512 bytes)
AnimGfx_3A:
    .byte $04,$04,$25,$4C,$39,$3C,$09; C0F9 EnemyGfx
    .byte $19,$29                   ; C100 header (animation)
    .byte $00,$01,$02,$00           ; C102 tile map row 0
    .byte $03,$04,$05,$06           ; C106 tile map row 1
    .byte $07,$08,$09,$0A           ; C10A tile map row 2
    .byte $0B,$0C,$0D,$0E           ; C10E tile map row 3
    .byte $00,$0F,$10,$00           ; C112 tile map row 4
    .byte $11,$12,$13,$14           ; C116 tile map row 5
    .byte $15,$16,$17,$18           ; C11A tile map row 6
    .byte $19,$1A,$1B,$1C           ; C11E tile map row 7
    .byte $1D,$0F,$10,$1E           ; C122 tile map row 8
    .byte $1F,$12,$13,$20           ; C126 tile map row 9
    .byte $21,$22,$23,$24           ; C12A tile map row 10
    .byte $19,$1A,$1B,$1C           ; C12E tile map row 11
    .byte $00,$00,$00               ; C132 attributes
    .byte $0F,$36,$38,$12,$0F,$36,$30,$16,$0F,$27,$19,$18,$0F,$36,$16,$18; C135 palette
    .incbin "gfx/anims/35_C0F9.chr"         ; C145-C394 (592 bytes)
AnimGfx_3B:
    .byte $04,$04,$28,$4C,$39,$3C,$09; C395 EnemyGfx
    .byte $19,$29                   ; C39C header (animation)
    .byte $00,$01,$02,$03           ; C39E tile map row 0
    .byte $04,$05,$06,$07           ; C3A2 tile map row 1
    .byte $08,$09,$0A,$0B           ; C3A6 tile map row 2
    .byte $0C,$0D,$0E,$0F           ; C3AA tile map row 3
    .byte $10,$11,$12,$13           ; C3AE tile map row 4
    .byte $14,$15,$16,$17           ; C3B2 tile map row 5
    .byte $18,$19,$1A,$1B           ; C3B6 tile map row 6
    .byte $1C,$1D,$1E,$1F           ; C3BA tile map row 7
    .byte $00,$01,$02,$03           ; C3BE tile map row 8
    .byte $04,$05,$06,$07           ; C3C2 tile map row 9
    .byte $20,$21,$22,$23           ; C3C6 tile map row 10
    .byte $24,$25,$26,$27           ; C3CA tile map row 11
    .byte $FF,$FF,$FF               ; C3CE attributes
    .byte $0F,$36,$38,$12,$0F,$36,$30,$16,$0F,$27,$19,$18,$0F,$36,$16,$18; C3D1 palette
    .incbin "gfx/anims/35_C395.chr"         ; C3E1-C660 (640 bytes)
AnimGfx_3C:
    .byte $04,$04,$29,$4C,$39,$3C,$09; C661 EnemyGfx
    .byte $19,$29                   ; C668 header (animation)
    .byte $00,$01,$02,$03           ; C66A tile map row 0
    .byte $04,$05,$06,$07           ; C66E tile map row 1
    .byte $08,$09,$0A,$00           ; C672 tile map row 2
    .byte $0B,$0C,$00,$00           ; C676 tile map row 3
    .byte $00,$00,$0D,$0E           ; C67A tile map row 4
    .byte $00,$0F,$10,$11           ; C67E tile map row 5
    .byte $12,$13,$14,$15           ; C682 tile map row 6
    .byte $16,$17,$18,$00           ; C686 tile map row 7
    .byte $19,$1A,$1B,$1C           ; C68A tile map row 8
    .byte $1D,$1E,$1F,$20           ; C68E tile map row 9
    .byte $21,$22,$23,$24           ; C692 tile map row 10
    .byte $25,$26,$27,$28           ; C696 tile map row 11
    .byte $00,$00,$00               ; C69A attributes
    .byte $0F,$36,$38,$12,$0F,$36,$30,$16,$0F,$27,$19,$18,$0F,$36,$16,$18; C69D palette
    .incbin "gfx/anims/35_C661.chr"         ; C6AD-C93C (656 bytes)
AnimGfx_3D:
    .byte $04,$04,$15,$4C,$39,$3C,$09; C93D EnemyGfx
    .byte $19,$29                   ; C944 header (animation)
    .byte $00,$00,$00,$00           ; C946 tile map row 0
    .byte $01,$02,$01,$02           ; C94A tile map row 1
    .byte $00,$01,$02,$03           ; C94E tile map row 2
    .byte $00,$00,$03,$00           ; C952 tile map row 3
    .byte $00,$04,$05,$06           ; C956 tile map row 4
    .byte $07,$08,$09,$08           ; C95A tile map row 5
    .byte $0A,$0B,$08,$0C           ; C95E tile map row 6
    .byte $00,$00,$0D,$00           ; C962 tile map row 7
    .byte $00,$0E,$0F,$06           ; C966 tile map row 8
    .byte $10,$11,$12,$11           ; C96A tile map row 9
    .byte $13,$01,$02,$14           ; C96E tile map row 10
    .byte $00,$00,$03,$00           ; C972 tile map row 11
    .byte $FF,$FF,$FF               ; C976 attributes
    .byte $0F,$36,$38,$12,$0F,$36,$30,$16,$0F,$27,$19,$18,$0F,$36,$16,$18; C979 palette
    .incbin "gfx/anims/35_C93D.chr"         ; C989-CAD8 (336 bytes)
AnimGfx_3E:
    .byte $04,$04,$2E,$4C,$39,$3C,$09; CAD9 EnemyGfx
    .byte $19,$29                   ; CAE0 header (animation)
    .byte $00,$01,$02,$03           ; CAE2 tile map row 0
    .byte $04,$05,$06,$07           ; CAE6 tile map row 1
    .byte $08,$09,$0A,$0B           ; CAEA tile map row 2
    .byte $0C,$0D,$0E,$0F           ; CAEE tile map row 3
    .byte $10,$11,$12,$13           ; CAF2 tile map row 4
    .byte $14,$15,$16,$17           ; CAF6 tile map row 5
    .byte $18,$19,$1A,$1B           ; CAFA tile map row 6
    .byte $1C,$1D,$1E,$1F           ; CAFE tile map row 7
    .byte $20,$21,$22,$23           ; CB02 tile map row 8
    .byte $24,$25,$26,$27           ; CB06 tile map row 9
    .byte $28,$29,$2A,$2B           ; CB0A tile map row 10
    .byte $2C,$2D,$0E,$0F           ; CB0E tile map row 11
    .byte $AA,$00,$FF               ; CB12 attributes
    .byte $0F,$36,$38,$12,$0F,$36,$30,$16,$0F,$27,$19,$18,$0F,$36,$16,$18; CB15 palette
    .incbin "gfx/anims/35_CAD9.chr"         ; CB25-CE04 (736 bytes)
AnimGfx_3F:
    .byte $04,$04,$30,$4C,$39,$3C,$09; CE05 EnemyGfx
    .byte $19,$29                   ; CE0C header (animation)
    .byte $00,$01,$02,$03           ; CE0E tile map row 0
    .byte $04,$05,$06,$07           ; CE12 tile map row 1
    .byte $08,$09,$0A,$0B           ; CE16 tile map row 2
    .byte $0C,$0D,$0E,$0F           ; CE1A tile map row 3
    .byte $10,$11,$12,$13           ; CE1E tile map row 4
    .byte $14,$15,$16,$17           ; CE22 tile map row 5
    .byte $18,$19,$1A,$1B           ; CE26 tile map row 6
    .byte $1C,$1D,$1E,$1F           ; CE2A tile map row 7
    .byte $20,$21,$22,$23           ; CE2E tile map row 8
    .byte $24,$25,$26,$27           ; CE32 tile map row 9
    .byte $28,$29,$2A,$2B           ; CE36 tile map row 10
    .byte $2C,$2D,$2E,$2F           ; CE3A tile map row 11
    .byte $00,$00,$00               ; CE3E attributes
    .byte $0F,$36,$38,$12,$0F,$36,$30,$16,$0F,$27,$19,$18,$0F,$36,$16,$18; CE41 palette
    .incbin "gfx/anims/35_CE05.chr"         ; CE51-D150 (768 bytes)
AnimGfx_40:
    .byte $04,$04,$0A,$4C,$39,$3C,$09; D151 EnemyGfx
    .byte $19,$29                   ; D158 header (animation)
    .byte $00,$01,$02,$01           ; D15A tile map row 0
    .byte $01,$03,$01,$04           ; D15E tile map row 1
    .byte $01,$01,$05,$06           ; D162 tile map row 2
    .byte $02,$07,$08,$09           ; D166 tile map row 3
    .byte $01,$01,$05,$06           ; D16A tile map row 4
    .byte $02,$07,$08,$09           ; D16E tile map row 5
    .byte $04,$01,$04,$02           ; D172 tile map row 6
    .byte $01,$03,$01,$04           ; D176 tile map row 7
    .byte $00,$01,$02,$01           ; D17A tile map row 8
    .byte $01,$03,$01,$04           ; D17E tile map row 9
    .byte $04,$01,$04,$02           ; D182 tile map row 10
    .byte $01,$03,$01,$04           ; D186 tile map row 11
    .byte $FF,$FF,$FF               ; D18A attributes
    .byte $0F,$36,$38,$12,$0F,$36,$30,$16,$0F,$27,$19,$18,$0F,$36,$16,$18; D18D palette
    .incbin "gfx/anims/35_D151.chr"         ; D19D-D23C (160 bytes)
    .byte $FF,$00,$00,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF; D23D
    .byte $FF,$FF,$FF                                               ; D24D
GfxRecordTable_01:
    .byte $00,$00,$01,$01                                           ; D250
    .incbin "gfx/portraits/01.chr"          ; D254-D353 (256 bytes)
GfxRecordTable_3D:
    .byte $00,$00,$01,$01                                           ; D354
    .incbin "gfx/portraits/61.chr"          ; D358-D457 (256 bytes)
GfxRecordTable_3E:
    .byte $03,$03,$03,$03                                           ; D458
    .incbin "gfx/portraits/62.chr"          ; D45C-D55B (256 bytes)
GfxRecordTable_3F:
    .byte $01,$01,$01,$01                                           ; D55C
    .incbin "gfx/portraits/63.chr"          ; D560-D65F (256 bytes)
GfxRecordTable_40:
    .byte $03,$03,$01,$01                                           ; D660
    .incbin "gfx/portraits/64.chr"          ; D664-D763 (256 bytes)
GfxRecordTable_41:
    .byte $03,$03,$03,$03                                           ; D764
    .incbin "gfx/portraits/65.chr"          ; D768-D867 (256 bytes)
GfxRecordTable_42:
    .byte $01,$01,$01,$01                                           ; D868
    .incbin "gfx/portraits/66.chr"          ; D86C-D96B (256 bytes)
GfxRecordTable_43:
    .byte $02,$02,$01,$01                                           ; D96C
    .incbin "gfx/portraits/67.chr"          ; D970-DA6F (256 bytes)
GfxRecordTable_44:
    .byte $02,$02,$02,$02                                           ; DA70
    .incbin "gfx/portraits/68.chr"          ; DA74-DB73 (256 bytes)
GfxRecordTable_45:
    .byte $01,$01,$01,$01                                           ; DB74
    .incbin "gfx/portraits/69.chr"          ; DB78-DC77 (256 bytes)
GfxRecordTable_46:
    .byte $01,$01,$01,$01                                           ; DC78
    .incbin "gfx/portraits/70.chr"          ; DC7C-DD7B (256 bytes)
    .res 8740, $00                                                  ; DD7C
    .byte $10,$15,$19,$08,$21,$01,$03,$15,$12,$05,$03,$12,$15,$21,$20,$09; FFA0

; ---- fixed from $FFB0 on (segment BANK35_FIXED, placed by src/ff7.cfg): reset code, boot stub, vectors
.segment "BANK35_FIXED"

    .byte $14,$07,$03,$12,$15,$21,$20,$09,$14,$07,$00,$00,$00,$00,$00,$00; FFB0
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
