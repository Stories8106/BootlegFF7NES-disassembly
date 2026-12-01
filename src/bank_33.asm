; Bank 33  (file offset $198010)
; first written by tools/make_src.py (code/data split by tools/trace_code.py, data layouts by tools/src_data.py);
; edited by hand since. Address comments are where a line was in the original ROM
.include "ram.inc"
.include "macros.inc"
.segment "BANK33"

EnemyGfxTable:
    .word EnemyGfx_35, EnemyGfx_36, EnemyGfx_37, EnemyGfx_38        ; 8000
    .word EnemyGfx_39, EnemyGfx_3A, EnemyGfx_3B, EnemyGfx_3C        ; 8008
    .word EnemyGfx_3D, EnemyGfx_3E, EnemyGfx_3F, EnemyGfx_40        ; 8010
    .word EnemyGfx_41, EnemyGfx_42, EnemyGfx_43, EnemyGfx_44        ; 8018
    .word EnemyGfx_45, EnemyGfx_46, EnemyGfx_47, EnemyGfx_48        ; 8020
    .word EnemyGfx_49, EnemyGfx_4A, EnemyGfx_4B, EnemyGfx_4C        ; 8028
    .word EnemyGfx_4D, EnemyGfx_4E, EnemyGfx_4F, EnemyGfx_50        ; 8030
    .word EnemyGfx_51, EnemyGfx_52, EnemyGfx_53, EnemyGfx_54        ; 8038
    .word EnemyGfx_55, EnemyGfx_56, EnemyGfx_57, EnemyGfx_58        ; 8040
    .word EnemyGfx_59, EnemyGfx_5A, EnemyGfx_5B, EnemyGfx_5C        ; 8048
    .word EnemyGfx_5D, EnemyGfx_5E, EnemyGfx_5F, EnemyGfx_60        ; 8050
    .word EnemyGfx_61, EnemyGfx_62, EnemyGfx_63                     ; 8058
    .byte $40                                                       ; 805E
EnemyGfx_35:
    ENEMY_GFX 6, 6, 23, $37, $2B, $2F, $07  ; 805F EnemyGfx
    .byte $00,$01,$02,$00,$00,$00   ; 8066 tile map row 0
    .byte $00,$03,$05,$06,$07,$00   ; 806C tile map row 1
    .byte $00,$08,$09,$0A,$0B,$00   ; 8072 tile map row 2
    .byte $00,$0C,$0D,$0E,$0F,$00   ; 8078 tile map row 3
    .byte $00,$10,$11,$12,$13,$00   ; 807E tile map row 4
    .byte $00,$00,$14,$15,$16,$00   ; 8084 tile map row 5
    .byte $00,$00,$00,$00           ; 808A attributes
    .byte $0F,$01,$17,$30,$0F,$16,$22,$37; 808E palette
    .incbin "gfx/enemies/33_805F.chr"       ; 8096-8205 (368 bytes)
EnemyGfx_36:
    ENEMY_GFX 6, 6, 25, $37, $2B, $2F, $07  ; 8206 EnemyGfx
    .byte $00,$01,$02,$03,$04,$00   ; 820D tile map row 0
    .byte $00,$05,$06,$07,$08,$00   ; 8213 tile map row 1
    .byte $00,$09,$0A,$0B,$0C,$00   ; 8219 tile map row 2
    .byte $00,$0D,$0E,$0F,$10,$00   ; 821F tile map row 3
    .byte $00,$11,$12,$13,$14,$00   ; 8225 tile map row 4
    .byte $00,$15,$16,$17,$18,$00   ; 822B tile map row 5
    .byte $00,$00,$00,$00           ; 8231 attributes
    .byte $0F,$13,$22,$30,$0F,$02,$12,$30; 8235 palette
    .incbin "gfx/enemies/33_8206.chr"       ; 823D-83CC (400 bytes)
EnemyGfx_37:
    ENEMY_GFX 6, 6, 25, $37, $2B, $2F, $07  ; 83CD EnemyGfx
    .byte $00,$01,$02,$03,$04,$00   ; 83D4 tile map row 0
    .byte $00,$05,$06,$07,$08,$00   ; 83DA tile map row 1
    .byte $00,$09,$0A,$0B,$0C,$00   ; 83E0 tile map row 2
    .byte $00,$0D,$0E,$0F,$10,$00   ; 83E6 tile map row 3
    .byte $00,$11,$12,$13,$14,$00   ; 83EC tile map row 4
    .byte $00,$15,$16,$17,$18,$00   ; 83F2 tile map row 5
    .byte $55,$55,$55,$55           ; 83F8 attributes
    .byte $0F,$13,$22,$30,$0F,$02,$12,$30; 83FC palette
    .incbin "gfx/enemies/33_83CD.chr"       ; 8404-8593 (400 bytes)
EnemyGfx_38:
    ENEMY_GFX 6, 6, 23, $37, $2B, $2F, $07  ; 8594 EnemyGfx
    .byte $00,$00,$01,$02,$03,$00   ; 859B tile map row 0
    .byte $00,$04,$05,$06,$07,$00   ; 85A1 tile map row 1
    .byte $00,$08,$09,$0A,$0B,$00   ; 85A7 tile map row 2
    .byte $00,$0C,$0D,$0E,$0F,$00   ; 85AD tile map row 3
    .byte $00,$10,$11,$12,$13,$00   ; 85B3 tile map row 4
    .byte $00,$00,$14,$15,$16,$00   ; 85B9 tile map row 5
    .byte $00,$00,$00,$00           ; 85BF attributes
    .byte $0F,$12,$22,$38,$0F,$00,$23,$32; 85C3 palette
    .incbin "gfx/enemies/33_8594.chr"       ; 85CB-873A (368 bytes)
EnemyGfx_39:
    ENEMY_GFX 6, 6, 25, $37, $2B, $2F, $07  ; 873B EnemyGfx
    .byte $00,$01,$02,$03,$04,$04   ; 8742 tile map row 0
    .byte $05,$06,$07,$08,$04,$04   ; 8748 tile map row 1
    .byte $09,$0A,$0B,$0C,$04,$04   ; 874E tile map row 2
    .byte $0D,$0E,$0F,$10,$04,$04   ; 8754 tile map row 3
    .byte $11,$12,$13,$14,$04,$04   ; 875A tile map row 4
    .byte $15,$16,$17,$18,$04,$04   ; 8760 tile map row 5
    .byte $00,$00,$00,$00           ; 8766 attributes
    .byte $0F,$17,$28,$38,$0F,$07,$17,$37; 876A palette
    .incbin "gfx/enemies/33_873B.chr"       ; 8772-8901 (400 bytes)
EnemyGfx_3A:
    ENEMY_GFX 6, 6, 25, $37, $2B, $2F, $07  ; 8902 EnemyGfx
    .byte $00,$01,$02,$03,$04,$00   ; 8909 tile map row 0
    .byte $00,$05,$06,$07,$08,$00   ; 890F tile map row 1
    .byte $00,$09,$0A,$0B,$0C,$00   ; 8915 tile map row 2
    .byte $00,$0D,$0E,$0F,$10,$00   ; 891B tile map row 3
    .byte $00,$11,$12,$13,$14,$00   ; 8921 tile map row 4
    .byte $00,$15,$16,$17,$18,$00   ; 8927 tile map row 5
    .byte $00,$00,$00,$00           ; 892D attributes
    .byte $0F,$07,$17,$27,$0F,$13,$27,$30; 8931 palette
    .incbin "gfx/enemies/33_8902.chr"       ; 8939-8AC8 (400 bytes)
EnemyGfx_3B:
    ENEMY_GFX 6, 6, 22, $37, $2B, $2F, $07  ; 8AC9 EnemyGfx
    .byte $00,$01,$02,$03,$00,$00   ; 8AD0 tile map row 0
    .byte $00,$05,$06,$07,$08,$00   ; 8AD6 tile map row 1
    .byte $00,$09,$0A,$0B,$0C,$00   ; 8ADC tile map row 2
    .byte $00,$0D,$0E,$0F,$10,$00   ; 8AE2 tile map row 3
    .byte $00,$00,$00,$00,$00,$00   ; 8AE8 tile map row 4
    .byte $00,$00,$00,$00,$00,$00   ; 8AEE tile map row 5
    .byte $00,$00,$00,$00           ; 8AF4 attributes
    .byte $0F,$14,$23,$30,$0F,$14,$26,$22; 8AF8 palette
    .incbin "gfx/enemies/33_8AC9.chr"       ; 8B00-8C5F (352 bytes)
EnemyGfx_3C:
    ENEMY_GFX 6, 6, 33, $37, $2B, $2F, $07  ; 8C60 EnemyGfx
    .byte $00,$01,$02,$00,$03,$04   ; 8C67 tile map row 0
    .byte $05,$06,$07,$08,$09,$0A   ; 8C6D tile map row 1
    .byte $00,$0B,$0C,$0D,$0E,$0F   ; 8C73 tile map row 2
    .byte $10,$11,$12,$13,$14,$15   ; 8C79 tile map row 3
    .byte $16,$17,$18,$19,$1A,$1B   ; 8C7F tile map row 4
    .byte $1C,$1D,$1E,$1F,$20,$00   ; 8C85 tile map row 5
    .byte $00,$55,$55,$55           ; 8C8B attributes
    .byte $0F,$17,$10,$28,$0F,$00,$10,$30; 8C8F palette
    .incbin "gfx/enemies/33_8C60.chr"       ; 8C97-8EA6 (528 bytes)
EnemyGfx_3D:
    ENEMY_GFX 6, 6, 33, $37, $2B, $2F, $07  ; 8EA7 EnemyGfx
    .byte $01,$02,$03,$00,$00,$00   ; 8EAE tile map row 0
    .byte $04,$05,$06,$07,$08,$00   ; 8EB4 tile map row 1
    .byte $09,$0A,$0B,$0C,$0D,$0E   ; 8EBA tile map row 2
    .byte $0F,$10,$11,$12,$13,$14   ; 8EC0 tile map row 3
    .byte $15,$16,$17,$18,$19,$1A   ; 8EC6 tile map row 4
    .byte $1B,$1C,$1D,$1E,$1F,$20   ; 8ECC tile map row 5
    .byte $00,$00,$00,$00           ; 8ED2 attributes
    .byte $0F,$10,$17,$19,$0F,$00,$15,$37; 8ED6 palette
    .incbin "gfx/enemies/33_8EA7.chr"       ; 8EDE-90ED (528 bytes)
EnemyGfx_3E:
    ENEMY_GFX 6, 6, 33, $37, $2B, $2F, $07  ; 90EE EnemyGfx
    .byte $00,$01,$02,$03,$04,$00   ; 90F5 tile map row 0
    .byte $00,$05,$06,$07,$08,$09   ; 90FB tile map row 1
    .byte $0A,$0B,$0C,$0D,$0E,$0F   ; 9101 tile map row 2
    .byte $10,$11,$12,$13,$14,$15   ; 9107 tile map row 3
    .byte $16,$17,$18,$19,$1A,$1B   ; 910D tile map row 4
    .byte $00,$00,$1C,$1D,$1E,$1F   ; 9113 tile map row 5
    .byte $00,$00,$00,$00           ; 9119 attributes
    .byte $0F,$07,$17,$28,$0F,$03,$17,$28; 911D palette
    .incbin "gfx/enemies/33_90EE.chr"       ; 9125-9334 (528 bytes)
EnemyGfx_3F:
    ENEMY_GFX 6, 6, 32, $37, $2B, $2F, $07  ; 9335 EnemyGfx
    .byte $00,$00,$01,$02,$03,$04   ; 933C tile map row 0
    .byte $05,$06,$07,$08,$09,$0A   ; 9342 tile map row 1
    .byte $0B,$0C,$0D,$0E,$0F,$10   ; 9348 tile map row 2
    .byte $11,$12,$13,$14,$15,$16   ; 934E tile map row 3
    .byte $17,$18,$19,$1A,$1B,$1C   ; 9354 tile map row 4
    .byte $00,$00,$1D,$1E,$1F,$00   ; 935A tile map row 5
    .byte $55,$55,$55,$55           ; 9360 attributes
    .byte $0F,$07,$17,$28,$0F,$03,$17,$28; 9364 palette
    .incbin "gfx/enemies/33_9335.chr"       ; 936C-956B (512 bytes)
EnemyGfx_40:
    ENEMY_GFX 6, 6, 30, $37, $2B, $2F, $07  ; 956C EnemyGfx
    .byte $01,$02,$03,$04,$05,$00   ; 9573 tile map row 0
    .byte $06,$07,$08,$09,$0A,$0B   ; 9579 tile map row 1
    .byte $00,$0C,$0D,$0E,$0F,$10   ; 957F tile map row 2
    .byte $11,$12,$13,$14,$15,$16   ; 9585 tile map row 3
    .byte $00,$17,$18,$19,$1A,$00   ; 958B tile map row 4
    .byte $1B,$1C,$00,$1D,$00,$00   ; 9591 tile map row 5
    .byte $55,$55,$55,$55           ; 9597 attributes
    .byte $0F,$07,$17,$27,$0F,$13,$27,$30; 959B palette
    .incbin "gfx/enemies/33_956C.chr"       ; 95A3-9782 (480 bytes)
EnemyGfx_41:
    ENEMY_GFX 6, 6, 35, $37, $2B, $2F, $07  ; 9783 EnemyGfx
    .byte $00,$01,$02,$03,$04,$05   ; 978A tile map row 0
    .byte $06,$07,$08,$09,$0A,$00   ; 9790 tile map row 1
    .byte $0B,$0C,$0D,$0E,$0F,$10   ; 9796 tile map row 2
    .byte $11,$12,$13,$14,$15,$16   ; 979C tile map row 3
    .byte $17,$18,$19,$1A,$1B,$1C   ; 97A2 tile map row 4
    .byte $1D,$1E,$1F,$20,$21,$22   ; 97A8 tile map row 5
    .byte $00,$00,$00,$00           ; 97AE attributes
    .byte $0F,$06,$17,$28,$0F,$18,$2B,$38; 97B2 palette
    .incbin "gfx/enemies/33_9783.chr"       ; 97BA-99E9 (560 bytes)
EnemyGfx_42:
    ENEMY_GFX 6, 6, 33, $37, $2B, $2F, $07  ; 99EA EnemyGfx
    .byte $01,$02,$03,$04,$05,$06   ; 99F1 tile map row 0
    .byte $07,$08,$09,$0A,$0B,$0C   ; 99F7 tile map row 1
    .byte $0D,$0E,$0F,$10,$11,$12   ; 99FD tile map row 2
    .byte $13,$14,$15,$16,$17,$18   ; 9A03 tile map row 3
    .byte $19,$1A,$1B,$1C,$1D,$1E   ; 9A09 tile map row 4
    .byte $1F,$00,$20,$00,$00,$00   ; 9A0F tile map row 5
    .byte $00,$00,$00,$00           ; 9A15 attributes
    .byte $0F,$18,$28,$32,$0F,$07,$17,$28; 9A19 palette
    .incbin "gfx/enemies/33_99EA.chr"       ; 9A21-9C30 (528 bytes)
EnemyGfx_43:
    ENEMY_GFX 6, 6, 30, $37, $2B, $2F, $07  ; 9C31 EnemyGfx
    .byte $01,$02,$03,$04,$05,$06   ; 9C38 tile map row 0
    .byte $07,$08,$09,$0A,$0B,$0C   ; 9C3E tile map row 1
    .byte $0D,$0E,$0F,$10,$11,$12   ; 9C44 tile map row 2
    .byte $13,$14,$15,$16,$17,$00   ; 9C4A tile map row 3
    .byte $18,$19,$1A,$1B,$00,$00   ; 9C50 tile map row 4
    .byte $00,$1C,$1D,$00,$00,$00   ; 9C56 tile map row 5
    .byte $55,$55,$55,$55           ; 9C5C attributes
    .byte $0F,$01,$17,$30,$0F,$16,$22,$37; 9C60 palette
    .incbin "gfx/enemies/33_9C31.chr"       ; 9C68-9E47 (480 bytes)
EnemyGfx_44:
    ENEMY_GFX 6, 6, 35, $37, $2B, $2F, $07  ; 9E48 EnemyGfx
    .byte $21,$01,$02,$03,$04,$05   ; 9E4F tile map row 0
    .byte $06,$07,$08,$09,$0A,$00   ; 9E55 tile map row 1
    .byte $0B,$0C,$0D,$0E,$0F,$10   ; 9E5B tile map row 2
    .byte $11,$12,$13,$14,$00,$00   ; 9E61 tile map row 3
    .byte $15,$16,$17,$18,$19,$1A   ; 9E67 tile map row 4
    .byte $1B,$1C,$1D,$1E,$1F,$20   ; 9E6D tile map row 5
    .byte $05,$55,$00,$00           ; 9E73 attributes
    .byte $0F,$13,$28,$22,$0F,$17,$27,$33; 9E77 palette
    .incbin "gfx/enemies/33_9E48.chr"       ; 9E7F-A0AE (560 bytes)
EnemyGfx_45:
    ENEMY_GFX 6, 6, 29, $37, $2B, $2F, $07  ; A0AF EnemyGfx
    .byte $01,$02,$03,$04,$05,$06   ; A0B6 tile map row 0
    .byte $07,$08,$09,$0A,$0B,$00   ; A0BC tile map row 1
    .byte $0C,$0D,$0E,$0F,$10,$11   ; A0C2 tile map row 2
    .byte $00,$12,$13,$14,$15,$16   ; A0C8 tile map row 3
    .byte $17,$18,$19,$1A,$1B,$00   ; A0CE tile map row 4
    .byte $1C,$00,$00,$00,$00,$00   ; A0D4 tile map row 5
    .byte $00,$00,$00,$00           ; A0DA attributes
    .byte $0F,$08,$17,$28,$0F,$1C,$17,$20; A0DE palette
    .incbin "gfx/enemies/33_A0AF.chr"       ; A0E6-A2B5 (464 bytes)
EnemyGfx_46:
    ENEMY_GFX 6, 6, 31, $37, $2B, $2F, $07  ; A2B6 EnemyGfx
    .byte $00,$01,$02,$03,$04,$00   ; A2BD tile map row 0
    .byte $05,$06,$07,$08,$09,$0A   ; A2C3 tile map row 1
    .byte $0B,$0C,$0D,$0E,$0F,$10   ; A2C9 tile map row 2
    .byte $11,$12,$13,$14,$15,$00   ; A2CF tile map row 3
    .byte $16,$17,$18,$19,$1A,$00   ; A2D5 tile map row 4
    .byte $00,$1B,$1C,$1D,$1E,$00   ; A2DB tile map row 5
    .byte $00,$00,$00,$00           ; A2E1 attributes
    .byte $0F,$19,$16,$29,$0F,$19,$29,$26; A2E5 palette
    .incbin "gfx/enemies/33_A2B6.chr"       ; A2ED-A4DC (496 bytes)
EnemyGfx_47:
    ENEMY_GFX 6, 6, 36, $37, $2B, $2F, $07  ; A4DD EnemyGfx
    .byte $00,$01,$02,$03,$04,$05   ; A4E4 tile map row 0
    .byte $06,$07,$08,$09,$0A,$0B   ; A4EA tile map row 1
    .byte $0C,$0D,$0E,$0F,$10,$11   ; A4F0 tile map row 2
    .byte $12,$13,$14,$15,$16,$17   ; A4F6 tile map row 3
    .byte $18,$19,$1A,$1B,$1C,$1D   ; A4FC tile map row 4
    .byte $1E,$1F,$20,$21,$22,$23   ; A502 tile map row 5
    .byte $55,$55,$55,$55           ; A508 attributes
    .byte $0F,$19,$16,$29,$0F,$19,$29,$26; A50C palette
    .incbin "gfx/enemies/33_A4DD.chr"       ; A514-A753 (576 bytes)
EnemyGfx_48:
    ENEMY_GFX 6, 6, 30, $37, $2B, $2F, $07  ; A754 EnemyGfx
    .byte $00,$01,$02,$03,$04,$05   ; A75B tile map row 0
    .byte $06,$07,$08,$09,$0A,$00   ; A761 tile map row 1
    .byte $0B,$0C,$0D,$0E,$0F,$10   ; A767 tile map row 2
    .byte $00,$11,$12,$13,$14,$00   ; A76D tile map row 3
    .byte $00,$15,$16,$17,$18,$00   ; A773 tile map row 4
    .byte $00,$00,$19,$1A,$1B,$1C   ; A779 tile map row 5
    .byte $00,$00,$00,$00           ; A77F attributes
    .byte $0F,$13,$27,$37,$0F,$06,$16,$30; A783 palette
    .incbin "gfx/enemies/33_A754.chr"       ; A78B-A96A (480 bytes)
EnemyGfx_49:
    ENEMY_GFX 6, 6, 34, $37, $2B, $2F, $07  ; A96B EnemyGfx
    .byte $01,$02,$03,$04,$05,$06   ; A972 tile map row 0
    .byte $00,$07,$08,$09,$0A,$0B   ; A978 tile map row 1
    .byte $00,$0C,$0D,$0E,$0F,$10   ; A97E tile map row 2
    .byte $11,$12,$13,$14,$15,$16   ; A984 tile map row 3
    .byte $00,$17,$18,$19,$1A,$1B   ; A98A tile map row 4
    .byte $1C,$1D,$1E,$1F,$20,$21   ; A990 tile map row 5
    .byte $00,$00,$00,$00           ; A996 attributes
    .byte $0F,$14,$24,$34,$0F,$13,$27,$16; A99A palette
    .incbin "gfx/enemies/33_A96B.chr"       ; A9A2-ABC1 (544 bytes)
EnemyGfx_4A:
    ENEMY_GFX 6, 6, 31, $37, $2B, $2F, $07  ; ABC2 EnemyGfx
    .byte $00,$01,$02,$03,$04,$00   ; ABC9 tile map row 0
    .byte $00,$05,$06,$07,$08,$09   ; ABCF tile map row 1
    .byte $0A,$0B,$0C,$0D,$0E,$0F   ; ABD5 tile map row 2
    .byte $10,$11,$12,$13,$14,$15   ; ABDB tile map row 3
    .byte $16,$17,$18,$19,$1A,$1B   ; ABE1 tile map row 4
    .byte $1C,$1D,$00,$1E,$00,$00   ; ABE7 tile map row 5
    .byte $00,$00,$00,$00           ; ABED attributes
    .byte $0F,$18,$16,$28,$0F,$18,$15,$34; ABF1 palette
    .incbin "gfx/enemies/33_ABC2.chr"       ; ABF9-ADE8 (496 bytes)
EnemyGfx_4B:
    ENEMY_GFX 6, 6, 36, $37, $2B, $2F, $07  ; ADE9 EnemyGfx
    .byte $00,$01,$02,$03,$04,$05   ; ADF0 tile map row 0
    .byte $06,$07,$08,$09,$0A,$0B   ; ADF6 tile map row 1
    .byte $0C,$0D,$0E,$0F,$10,$11   ; ADFC tile map row 2
    .byte $12,$13,$14,$15,$16,$17   ; AE02 tile map row 3
    .byte $18,$19,$1A,$1B,$1C,$1D   ; AE08 tile map row 4
    .byte $1E,$1F,$20,$21,$22,$23   ; AE0E tile map row 5
    .byte $00,$00,$00,$00           ; AE14 attributes
    .byte $0F,$19,$29,$15,$0F,$19,$16,$29; AE18 palette
    .incbin "gfx/enemies/33_ADE9.chr"       ; AE20-B05F (576 bytes)
EnemyGfx_4C:
    ENEMY_GFX 6, 6, 35, $37, $2B, $2F, $07  ; B060 EnemyGfx
    .byte $00,$01,$02,$03,$04,$00   ; B067 tile map row 0
    .byte $00,$05,$06,$07,$08,$09   ; B06D tile map row 1
    .byte $0A,$0B,$0C,$0D,$0E,$0F   ; B073 tile map row 2
    .byte $10,$11,$12,$13,$14,$15   ; B079 tile map row 3
    .byte $16,$17,$18,$19,$1A,$1B   ; B07F tile map row 4
    .byte $1C,$1D,$1E,$1F,$20,$21   ; B085 tile map row 5
    .byte $55,$55,$55,$55           ; B08B attributes
    .byte $0F,$13,$27,$37,$0F,$06,$16,$30; B08F palette
    .incbin "gfx/enemies/33_B060.chr"       ; B097-B2C6 (560 bytes)
EnemyGfx_4D:
    ENEMY_GFX 6, 6, 35, $37, $2B, $2F, $07  ; B2C7 EnemyGfx
    .byte $01,$02,$03,$04,$05,$06   ; B2CE tile map row 0
    .byte $07,$08,$09,$0A,$0B,$0C   ; B2D4 tile map row 1
    .byte $0D,$0E,$0F,$10,$11,$12   ; B2DA tile map row 2
    .byte $13,$14,$15,$16,$17,$18   ; B2E0 tile map row 3
    .byte $00,$19,$1A,$1B,$1C,$1D   ; B2E6 tile map row 4
    .byte $1E,$1F,$20,$00,$21,$22   ; B2EC tile map row 5
    .byte $00,$00,$00,$00           ; B2F2 attributes
    .byte $0F,$18,$22,$38,$0F,$06,$13,$1A; B2F6 palette
    .incbin "gfx/enemies/33_B2C7.chr"       ; B2FE-B52D (560 bytes)
EnemyGfx_4E:
    ENEMY_GFX 6, 6, 36, $37, $2B, $2F, $07  ; B52E EnemyGfx
    .byte $01,$02,$03,$04,$00,$00   ; B535 tile map row 0
    .byte $05,$06,$07,$08,$09,$0A   ; B53B tile map row 1
    .byte $0B,$0C,$0D,$0E,$0F,$10   ; B541 tile map row 2
    .byte $11,$12,$13,$14,$15,$16   ; B547 tile map row 3
    .byte $17,$18,$19,$1A,$1B,$1C   ; B54D tile map row 4
    .byte $1D,$1E,$1F,$00,$20,$00   ; B553 tile map row 5
    .byte $00,$00,$00,$00           ; B559 attributes
    .byte $0F,$10,$28,$30,$0F,$17,$12,$27; B55D palette
    .incbin "gfx/enemies/33_B52E.chr"       ; B565-B7A4 (576 bytes)
EnemyGfx_4F:
    ENEMY_GFX 6, 6, 36, $37, $2B, $2F, $07  ; B7A5 EnemyGfx
    .byte $01,$02,$00,$03,$04,$05   ; B7AC tile map row 0
    .byte $06,$07,$08,$09,$0A,$0B   ; B7B2 tile map row 1
    .byte $0C,$0D,$0E,$0F,$10,$11   ; B7B8 tile map row 2
    .byte $12,$13,$14,$15,$16,$00   ; B7BE tile map row 3
    .byte $00,$17,$18,$19,$1A,$1B   ; B7C4 tile map row 4
    .byte $00,$1C,$1D,$1E,$1F,$20   ; B7CA tile map row 5
    .byte $00,$00,$00,$00           ; B7D0 attributes
    .byte $0F,$12,$14,$2A,$0F,$13,$1A,$27; B7D4 palette
    .incbin "gfx/enemies/33_B7A5.chr"       ; B7DC-BA1B (576 bytes)
EnemyGfx_50:
    ENEMY_GFX 6, 6, 32, $37, $2B, $2F, $07  ; BA1C EnemyGfx
    .byte $00,$00,$01,$02,$00,$00   ; BA23 tile map row 0
    .byte $03,$04,$05,$06,$07,$00   ; BA29 tile map row 1
    .byte $08,$09,$0A,$0B,$0C,$00   ; BA2F tile map row 2
    .byte $0D,$0E,$0F,$10,$11,$00   ; BA35 tile map row 3
    .byte $12,$13,$14,$15,$16,$00   ; BA3B tile map row 4
    .byte $00,$17,$18,$19,$00,$00   ; BA41 tile map row 5
    .byte $55,$55,$55,$55           ; BA47 attributes
    .byte $0F,$10,$28,$30,$0F,$17,$12,$27; BA4B palette
    .incbin "gfx/enemies/33_BA1C.chr"       ; BA53-BC52 (512 bytes)
EnemyGfx_51:
    ENEMY_GFX 6, 6, 35, $37, $2B, $2F, $07  ; BC53 EnemyGfx
    .byte $00,$01,$02,$03,$04,$05   ; BC5A tile map row 0
    .byte $06,$07,$08,$09,$0A,$0B   ; BC60 tile map row 1
    .byte $0C,$0D,$0E,$0F,$10,$11   ; BC66 tile map row 2
    .byte $12,$13,$14,$15,$16,$17   ; BC6C tile map row 3
    .byte $18,$19,$1A,$1B,$1C,$1D   ; BC72 tile map row 4
    .byte $1E,$1F,$20,$21,$00,$00   ; BC78 tile map row 5
    .byte $00,$00,$00,$00           ; BC7E attributes
    .byte $0F,$14,$1B,$30,$0F,$1B,$2B,$16; BC82 palette
    .incbin "gfx/enemies/33_BC53.chr"       ; BC8A-BEB9 (560 bytes)
EnemyGfx_52:
    ENEMY_GFX 6, 6, 28, $37, $2B, $2F, $07  ; BEBA EnemyGfx
    .byte $00,$01,$02,$03,$00,$00   ; BEC1 tile map row 0
    .byte $00,$04,$05,$06,$07,$00   ; BEC7 tile map row 1
    .byte $00,$08,$09,$0A,$0B,$00   ; BECD tile map row 2
    .byte $0C,$0D,$0E,$0F,$10,$00   ; BED3 tile map row 3
    .byte $11,$12,$13,$14,$15,$1B   ; BED9 tile map row 4
    .byte $00,$16,$17,$18,$19,$1A   ; BEDF tile map row 5
    .byte $00,$00,$00,$00           ; BEE5 attributes
    .byte $0F,$17,$27,$30,$0F,$17,$12,$10; BEE9 palette
    .incbin "gfx/enemies/33_BEBA.chr"       ; BEF1-C0B0 (448 bytes)
EnemyGfx_53:
    ENEMY_GFX 6, 6, 33, $37, $2B, $2F, $07  ; C0B1 EnemyGfx
    .byte $00,$01,$02,$03,$04,$00   ; C0B8 tile map row 0
    .byte $00,$05,$06,$07,$08,$00   ; C0BE tile map row 1
    .byte $09,$0A,$0B,$0C,$0D,$0E   ; C0C4 tile map row 2
    .byte $0F,$10,$11,$12,$13,$14   ; C0CA tile map row 3
    .byte $15,$16,$17,$18,$19,$1A   ; C0D0 tile map row 4
    .byte $1B,$1C,$1D,$1E,$1F,$20   ; C0D6 tile map row 5
    .byte $55,$55,$55,$55           ; C0DC attributes
    .byte $0F,$17,$28,$38,$0F,$07,$17,$37; C0E0 palette
    .incbin "gfx/enemies/33_C0B1.chr"       ; C0E8-C2F7 (528 bytes)
EnemyGfx_54:
    ENEMY_GFX 6, 6, 31, $37, $2B, $2F, $07  ; C2F8 EnemyGfx
    .byte $01,$02,$03,$04,$05,$06   ; C2FF tile map row 0
    .byte $07,$08,$09,$0A,$0B,$0C   ; C305 tile map row 1
    .byte $0D,$0E,$0F,$10,$11,$00   ; C30B tile map row 2
    .byte $12,$13,$14,$15,$00,$00   ; C311 tile map row 3
    .byte $16,$17,$18,$19,$1A,$1B   ; C317 tile map row 4
    .byte $00,$00,$00,$1C,$1D,$1E   ; C31D tile map row 5
    .byte $55,$55,$55,$55           ; C323 attributes
    .byte $0F,$18,$22,$38,$0F,$06,$13,$1A; C327 palette
    .incbin "gfx/enemies/33_C2F8.chr"       ; C32F-C51E (496 bytes)
EnemyGfx_55:
    ENEMY_GFX 6, 6, 30, $37, $2B, $2F, $07  ; C51F EnemyGfx
    .byte $01,$02,$03,$04,$00,$00   ; C526 tile map row 0
    .byte $05,$06,$07,$08,$00,$00   ; C52C tile map row 1
    .byte $09,$0A,$0B,$0C,$0D,$0E   ; C532 tile map row 2
    .byte $0F,$10,$11,$12,$13,$14   ; C538 tile map row 3
    .byte $00,$00,$00,$00,$00,$00   ; C53E tile map row 4
    .byte $00,$00,$00,$00,$00,$00   ; C544 tile map row 5
    .byte $55,$55,$55,$55           ; C54A attributes
    .byte $0F,$18,$28,$32,$0F,$07,$17,$28; C54E palette
    .incbin "gfx/enemies/33_C51F.chr"       ; C556-C735 (480 bytes)
EnemyGfx_56:
    ENEMY_GFX 6, 6, 32, $37, $2B, $2F, $07  ; C736 EnemyGfx
    .byte $01,$00,$00,$02,$03,$04   ; C73D tile map row 0
    .byte $05,$06,$07,$08,$00,$09   ; C743 tile map row 1
    .byte $0A,$0B,$0C,$0D,$0E,$0F   ; C749 tile map row 2
    .byte $10,$11,$12,$13,$14,$15   ; C74F tile map row 3
    .byte $16,$17,$18,$19,$1A,$00   ; C755 tile map row 4
    .byte $1B,$1C,$1D,$1E,$1F,$00   ; C75B tile map row 5
    .byte $00,$00,$00,$00           ; C761 attributes
    .byte $0F,$1B,$16,$28,$0F,$13,$16,$24; C765 palette
    .incbin "gfx/enemies/33_C736.chr"       ; C76D-C96C (512 bytes)
EnemyGfx_57:
    ENEMY_GFX 6, 6, 35, $37, $2B, $2F, $07  ; C96D EnemyGfx
    .byte $01,$02,$00,$00,$00,$00   ; C974 tile map row 0
    .byte $03,$04,$05,$06,$00,$00   ; C97A tile map row 1
    .byte $00,$07,$08,$09,$0A,$00   ; C980 tile map row 2
    .byte $00,$0B,$0C,$0D,$0E,$00   ; C986 tile map row 3
    .byte $00,$0F,$10,$11,$12,$00   ; C98C tile map row 4
    .byte $00,$00,$13,$14,$15,$00   ; C992 tile map row 5
    .byte $55,$55,$55,$55           ; C998 attributes
    .byte $0F,$14,$1B,$30,$0F,$1B,$2B,$16; C99C palette
    .incbin "gfx/enemies/33_C96D.chr"       ; C9A4-CBD3 (560 bytes)
EnemyGfx_58:
    ENEMY_GFX 6, 6, 36, $37, $2B, $2F, $07  ; CBD4 EnemyGfx
    .byte $00,$01,$02,$03,$04,$05   ; CBDB tile map row 0
    .byte $06,$07,$08,$09,$0A,$0B   ; CBE1 tile map row 1
    .byte $0C,$0D,$0E,$0F,$10,$11   ; CBE7 tile map row 2
    .byte $12,$13,$14,$15,$16,$17   ; CBED tile map row 3
    .byte $18,$19,$1A,$1B,$1C,$1D   ; CBF3 tile map row 4
    .byte $1E,$1F,$20,$21,$22,$23   ; CBF9 tile map row 5
    .byte $55,$55,$55,$55           ; CBFF attributes
    .byte $0F,$19,$29,$15,$0F,$19,$16,$29; CC03 palette
    .incbin "gfx/enemies/33_CBD4.chr"       ; CC0B-CE4A (576 bytes)
EnemyGfx_59:
    ENEMY_GFX 6, 6, 35, $37, $2B, $2F, $07  ; CE4B EnemyGfx
    .byte $00,$01,$02,$03,$00,$00   ; CE52 tile map row 0
    .byte $00,$04,$05,$06,$07,$00   ; CE58 tile map row 1
    .byte $00,$08,$09,$0A,$0B,$00   ; CE5E tile map row 2
    .byte $00,$0C,$0D,$0E,$0F,$00   ; CE64 tile map row 3
    .byte $00,$00,$10,$11,$00,$00   ; CE6A tile map row 4
    .byte $00,$12,$13,$14,$00,$00   ; CE70 tile map row 5
    .byte $55,$55,$55,$55           ; CE76 attributes
    .byte $0F,$06,$17,$28,$0F,$18,$2B,$38; CE7A palette
    .incbin "gfx/enemies/33_CE4B.chr"       ; CE82-D0B1 (560 bytes)
EnemyGfx_5A:
    ENEMY_GFX 6, 6, 35, $37, $2B, $2F, $07  ; D0B2 EnemyGfx
    .byte $00,$00,$00,$00,$00,$00   ; D0B9 tile map row 0
    .byte $00,$01,$02,$03,$04,$00   ; D0BF tile map row 1
    .byte $00,$05,$06,$07,$08,$00   ; D0C5 tile map row 2
    .byte $00,$09,$0A,$0B,$0C,$00   ; D0CB tile map row 3
    .byte $00,$0D,$0E,$0F,$10,$00   ; D0D1 tile map row 4
    .byte $00,$00,$00,$00,$00,$00   ; D0D7 tile map row 5
    .byte $00,$00,$00,$00           ; D0DD attributes
    .byte $0F,$17,$19,$37,$0F,$13,$25,$37; D0E1 palette
    .incbin "gfx/enemies/33_D0B2.chr"       ; D0E9-D318 (560 bytes)
EnemyGfx_5B:
    ENEMY_GFX 6, 6, 35, $37, $2B, $2F, $07  ; D319 EnemyGfx
    .byte $00,$00,$00,$00,$00,$00   ; D320 tile map row 0
    .byte $01,$02,$03,$04,$05,$00   ; D326 tile map row 1
    .byte $06,$07,$08,$09,$0A,$0B   ; D32C tile map row 2
    .byte $00,$00,$0C,$0D,$0E,$0F   ; D332 tile map row 3
    .byte $00,$00,$10,$11,$12,$13   ; D338 tile map row 4
    .byte $00,$00,$00,$00,$00,$00   ; D33E tile map row 5
    .byte $55,$55,$55,$55           ; D344 attributes
    .byte $0F,$12,$22,$38,$0F,$00,$23,$32; D348 palette
    .incbin "gfx/enemies/33_D319.chr"       ; D350-D57F (560 bytes)
EnemyGfx_5C:
    ENEMY_GFX 6, 6, 36, $37, $2B, $2F, $07  ; D580 EnemyGfx
    .byte $01,$02,$03,$04,$00,$00   ; D587 tile map row 0
    .byte $05,$06,$07,$08,$00,$00   ; D58D tile map row 1
    .byte $09,$0A,$0B,$0C,$00,$00   ; D593 tile map row 2
    .byte $0D,$0E,$0F,$10,$00,$00   ; D599 tile map row 3
    .byte $11,$12,$13,$00,$00,$00   ; D59F tile map row 4
    .byte $14,$00,$00,$00,$00,$00   ; D5A5 tile map row 5
    .byte $55,$55,$55,$55           ; D5AB attributes
    .byte $0F,$12,$14,$2A,$0F,$13,$1A,$27; D5AF palette
    .incbin "gfx/enemies/33_D580.chr"       ; D5B7-D7F6 (576 bytes)
EnemyGfx_5D:
    ENEMY_GFX 6, 6, 35, $37, $2B, $2F, $07  ; D7F7 EnemyGfx
    .byte $00,$00,$00,$00,$00,$01   ; D7FE tile map row 0
    .byte $00,$00,$00,$02,$03,$04   ; D804 tile map row 1
    .byte $00,$00,$05,$06,$07,$00   ; D80A tile map row 2
    .byte $08,$09,$0A,$0B,$0C,$0D   ; D810 tile map row 3
    .byte $0E,$0F,$10,$11,$12,$00   ; D816 tile map row 4
    .byte $00,$13,$00,$14,$00,$00   ; D81C tile map row 5
    .byte $55,$55,$55,$55           ; D822 attributes
    .byte $0F,$13,$28,$22,$0F,$17,$27,$33; D826 palette
    .incbin "gfx/enemies/33_D7F7.chr"       ; D82E-DA5D (560 bytes)
EnemyGfx_5E:
    ENEMY_GFX 6, 6, 34, $37, $2B, $2F, $07  ; DA5E EnemyGfx
    .byte $00,$00,$01,$02,$03,$00   ; DA65 tile map row 0
    .byte $00,$04,$05,$06,$07,$00   ; DA6B tile map row 1
    .byte $00,$08,$09,$0A,$0B,$00   ; DA71 tile map row 2
    .byte $00,$0C,$0D,$0E,$0F,$00   ; DA77 tile map row 3
    .byte $00,$10,$11,$12,$13,$00   ; DA7D tile map row 4
    .byte $00,$00,$14,$15,$00,$00   ; DA83 tile map row 5
    .byte $00,$00,$00,$00           ; DA89 attributes
    .byte $0F,$00,$15,$37,$0F,$12,$22,$32; DA8D palette
    .incbin "gfx/enemies/33_DA5E.chr"       ; DA95-DCB4 (544 bytes)
EnemyGfx_5F:
    ENEMY_GFX 6, 6, 36, $37, $2B, $2F, $07  ; DCB5 EnemyGfx
    .byte $00,$00,$01,$02,$03,$04   ; DCBC tile map row 0
    .byte $00,$00,$05,$06,$07,$00   ; DCC2 tile map row 1
    .byte $00,$08,$09,$0A,$00,$00   ; DCC8 tile map row 2
    .byte $0B,$0C,$0D,$0E,$00,$00   ; DCCE tile map row 3
    .byte $00,$0F,$10,$00,$00,$00   ; DCD4 tile map row 4
    .byte $00,$11,$12,$00,$00,$00   ; DCDA tile map row 5
    .byte $55,$55,$55,$55           ; DCE0 attributes
    .byte $0F,$10,$17,$19,$0F,$00,$15,$37; DCE4 palette
    .incbin "gfx/enemies/33_DCB5.chr"       ; DCEC-DF2B (576 bytes)
EnemyGfx_60:
    ENEMY_GFX 6, 6, 35, $37, $2B, $2F, $07  ; DF2C EnemyGfx
    .byte $00,$00,$00,$00,$00,$00   ; DF33 tile map row 0
    .byte $00,$01,$02,$03,$00,$00   ; DF39 tile map row 1
    .byte $04,$05,$06,$07,$08,$00   ; DF3F tile map row 2
    .byte $09,$0A,$0B,$0C,$0D,$0E   ; DF45 tile map row 3
    .byte $0F,$10,$11,$12,$13,$14   ; DF4B tile map row 4
    .byte $00,$00,$00,$00,$00,$00   ; DF51 tile map row 5
    .byte $55,$55,$55,$55           ; DF57 attributes
    .byte $0F,$1B,$16,$28,$0F,$13,$16,$24; DF5B palette
    .incbin "gfx/enemies/33_DF2C.chr"       ; DF63-E192 (560 bytes)
EnemyGfx_61:
    ENEMY_GFX 6, 6, 36, $37, $2B, $2F, $07  ; E193 EnemyGfx
    .byte $00,$00,$00,$00,$00,$00   ; E19A tile map row 0
    .byte $01,$02,$03,$04,$05,$00   ; E1A0 tile map row 1
    .byte $06,$07,$08,$09,$0A,$00   ; E1A6 tile map row 2
    .byte $0B,$0C,$0D,$0E,$0F,$10   ; E1AC tile map row 3
    .byte $00,$00,$11,$12,$13,$14   ; E1B2 tile map row 4
    .byte $00,$00,$00,$00,$00,$00   ; E1B8 tile map row 5
    .byte $00,$00,$00,$00           ; E1BE attributes
    .byte $0F,$19,$14,$29,$0F,$16,$19,$28; E1C2 palette
    .incbin "gfx/enemies/33_E193.chr"       ; E1CA-E409 (576 bytes)
EnemyGfx_62:
    ENEMY_GFX 6, 6, 36, $37, $2B, $2F, $07  ; E40A EnemyGfx
    .byte $00,$00,$01,$02,$03,$00   ; E411 tile map row 0
    .byte $00,$04,$05,$06,$07,$00   ; E417 tile map row 1
    .byte $00,$08,$09,$0A,$00,$00   ; E41D tile map row 2
    .byte $00,$0B,$0C,$00,$00,$00   ; E423 tile map row 3
    .byte $00,$0D,$0E,$00,$00,$00   ; E429 tile map row 4
    .byte $00,$0F,$10,$00,$00,$00   ; E42F tile map row 5
    .byte $00,$00,$00,$00           ; E435 attributes
    .byte $0F,$19,$14,$29,$0F,$17,$19,$37; E439 palette
    .incbin "gfx/enemies/33_E40A.chr"       ; E441-E680 (576 bytes)
EnemyGfx_63:
    ENEMY_GFX 6, 6, 36, $37, $2B, $2F, $07  ; E681 EnemyGfx
    .byte $00,$00,$00,$00,$00,$00   ; E688 tile map row 0
    .byte $00,$00,$01,$02,$03,$00   ; E68E tile map row 1
    .byte $00,$04,$05,$06,$07,$08   ; E694 tile map row 2
    .byte $09,$0A,$0B,$0C,$0D,$0E   ; E69A tile map row 3
    .byte $00,$0F,$10,$11,$12,$13   ; E6A0 tile map row 4
    .byte $00,$00,$00,$00,$00,$00   ; E6A6 tile map row 5
    .byte $55,$55,$55,$55           ; E6AC attributes
    .byte $0F,$17,$19,$37,$0F,$13,$25,$37; E6B0 palette
    .incbin "gfx/enemies/33_E681.chr"       ; E6B8-E8F7 (576 bytes)
    .byte $FF,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00; E8F8
; free space: $E908-$FFAF (5800 bytes of $00, the linker fills up to the fixed tail)

; ---- fixed from $FFB0 on (segment BANK33_FIXED, placed by src/ff7.cfg): reset code, boot stub, vectors
.segment "BANK33_FIXED"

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
