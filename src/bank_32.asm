; Bank 32  (file offset $190010)
; first written by tools/make_src.py (code/data split by tools/trace_code.py, data layouts by tools/src_data.py);
; edited by hand since. Address comments are where a line was in the original ROM
.include "ram.inc"
.include "macros.inc"
.export AnimGfxTable
.segment "BANK32"

AnimGfxTable:
    .word AnimGfx_00, AnimGfx_00, AnimGfx_02, AnimGfx_03            ; 8000
    .word AnimGfx_04, AnimGfx_05, AnimGfx_06, AnimGfx_07            ; 8008
    .word AnimGfx_08, AnimGfx_09, AnimGfx_0A, AnimGfx_0B            ; 8010
    .word AnimGfx_0C, AnimGfx_0D, AnimGfx_0E, AnimGfx_0F            ; 8018
    .word AnimGfx_10, AnimGfx_11, AnimGfx_12, AnimGfx_13            ; 8020
    .word AnimGfx_14, AnimGfx_15, AnimGfx_16, AnimGfx_17            ; 8028
    .word AnimGfx_18, AnimGfx_19, AnimGfx_1A, AnimGfx_1B            ; 8030
    .word AnimGfx_1C, AnimGfx_1D, AnimGfx_1E, AnimGfx_1F            ; 8038
    .word AnimGfx_20, AnimGfx_21, AnimGfx_22, AnimGfx_23            ; 8040
    .word AnimGfx_24, AnimGfx_25, AnimGfx_26, AnimGfx_27            ; 8048
    .word AnimGfx_28, AnimGfx_29, AnimGfx_2A, AnimGfx_2B            ; 8050
    .word AnimGfx_2C, AnimGfx_2D, AnimGfx_2E, AnimGfx_2F            ; 8058
    .word AnimGfx_30, AnimGfx_31                                    ; 8060
    .byte $40                                                       ; 8064
AnimGfx_00:
    ENEMY_GFX 4, 4, 28, $4C, $39, $3C, $09  ; 8065 EnemyGfx
    .byte $19,$29                   ; 806C header (animation)
    .byte $00,$01,$02,$00           ; 806E tile map row 0
    .byte $03,$04,$05,$00           ; 8072 tile map row 1
    .byte $06,$07,$08,$09           ; 8076 tile map row 2
    .byte $00,$00,$00,$00           ; 807A tile map row 3
    .byte $00,$0A,$0B,$0C           ; 807E tile map row 4
    .byte $00,$0D,$0E,$0F           ; 8082 tile map row 5
    .byte $00,$10,$11,$12           ; 8086 tile map row 6
    .byte $00,$00,$00,$00           ; 808A tile map row 7
    .byte $13,$14,$0B,$0C           ; 808E tile map row 8
    .byte $15,$16,$17,$00           ; 8092 tile map row 9
    .byte $18,$19,$1A,$1B           ; 8096 tile map row 10
    .byte $00,$00,$00,$00           ; 809A tile map row 11
    .byte $FF,$FF,$FF               ; 809E attributes
    .byte $0F,$36,$38,$12,$0F,$36,$30,$16,$0F,$27,$19,$18,$0F,$36,$16,$18; 80A1 palette
    .incbin "gfx/anims/32_8065.chr"         ; 80B1-8270 (448 bytes)
AnimGfx_02:
    ENEMY_GFX 4, 4, 45, $4C, $39, $3C, $09  ; 8271 EnemyGfx
    .byte $19,$29                   ; 8278 header (animation)
    .byte $00,$01,$02,$03           ; 827A tile map row 0
    .byte $04,$05,$06,$07           ; 827E tile map row 1
    .byte $08,$09,$0A,$0B           ; 8282 tile map row 2
    .byte $0C,$0D,$0E,$0F           ; 8286 tile map row 3
    .byte $10,$11,$12,$00           ; 828A tile map row 4
    .byte $13,$14,$15,$16           ; 828E tile map row 5
    .byte $17,$18,$19,$1A           ; 8292 tile map row 6
    .byte $1B,$1C,$1D,$1E           ; 8296 tile map row 7
    .byte $00,$1F,$20,$00           ; 829A tile map row 8
    .byte $21,$22,$23,$24           ; 829E tile map row 9
    .byte $25,$26,$27,$28           ; 82A2 tile map row 10
    .byte $29,$2A,$2B,$2C           ; 82A6 tile map row 11
    .byte $FF,$FF,$FF               ; 82AA attributes
    .byte $0F,$36,$38,$12,$0F,$36,$30,$16,$0F,$27,$19,$18,$0F,$36,$16,$18; 82AD palette
    .incbin "gfx/anims/32_8271.chr"         ; 82BD-858C (720 bytes)
AnimGfx_03:
    ENEMY_GFX 4, 4, 41, $4C, $39, $3C, $09  ; 858D EnemyGfx
    .byte $19,$29                   ; 8594 header (animation)
    .byte $00,$01,$02,$03           ; 8596 tile map row 0
    .byte $04,$05,$06,$07           ; 859A tile map row 1
    .byte $08,$09,$0A,$0B           ; 859E tile map row 2
    .byte $0C,$0D,$0E,$0C           ; 85A2 tile map row 3
    .byte $0F,$10,$11,$12           ; 85A6 tile map row 4
    .byte $13,$14,$15,$16           ; 85AA tile map row 5
    .byte $17,$18,$19,$1A           ; 85AE tile map row 6
    .byte $0C,$1B,$1C,$0C           ; 85B2 tile map row 7
    .byte $00,$1D,$1E,$1F           ; 85B6 tile map row 8
    .byte $20,$21,$22,$07           ; 85BA tile map row 9
    .byte $23,$24,$25,$26           ; 85BE tile map row 10
    .byte $0C,$27,$28,$0C           ; 85C2 tile map row 11
    .byte $FF,$FF,$FF               ; 85C6 attributes
    .byte $0F,$36,$38,$12,$0F,$36,$30,$16,$0F,$27,$19,$18,$0F,$36,$16,$18; 85C9 palette
    .incbin "gfx/anims/32_858D.chr"         ; 85D9-8868 (656 bytes)
AnimGfx_04:
    ENEMY_GFX 4, 4, 47, $4C, $39, $3C, $09  ; 8869 EnemyGfx
    .byte $19,$29                   ; 8870 header (animation)
    .byte $00,$01,$02,$03           ; 8872 tile map row 0
    .byte $04,$05,$06,$07           ; 8876 tile map row 1
    .byte $08,$09,$0A,$0B           ; 887A tile map row 2
    .byte $0C,$0D,$0E,$0F           ; 887E tile map row 3
    .byte $10,$11,$12,$13           ; 8882 tile map row 4
    .byte $14,$15,$16,$17           ; 8886 tile map row 5
    .byte $18,$19,$1A,$1B           ; 888A tile map row 6
    .byte $1C,$1D,$1E,$1F           ; 888E tile map row 7
    .byte $20,$01,$21,$22           ; 8892 tile map row 8
    .byte $23,$24,$25,$26           ; 8896 tile map row 9
    .byte $27,$28,$29,$2A           ; 889A tile map row 10
    .byte $2B,$2C,$2D,$2E           ; 889E tile map row 11
    .byte $FF,$FF,$FF               ; 88A2 attributes
    .byte $0F,$36,$38,$12,$0F,$36,$30,$16,$0F,$27,$19,$18,$0F,$36,$16,$18; 88A5 palette
    .incbin "gfx/anims/32_8869.chr"         ; 88B5-8BA4 (752 bytes)
AnimGfx_05:
    ENEMY_GFX 4, 4, 38, $4C, $39, $3C, $09  ; 8BA5 EnemyGfx
    .byte $19,$29                   ; 8BAC header (animation)
    .byte $00,$01,$02,$03           ; 8BAE tile map row 0
    .byte $04,$05,$06,$07           ; 8BB2 tile map row 1
    .byte $08,$09,$0A,$0B           ; 8BB6 tile map row 2
    .byte $0C,$0D,$0E,$0F           ; 8BBA tile map row 3
    .byte $00,$10,$11,$03           ; 8BBE tile map row 4
    .byte $04,$12,$13,$14           ; 8BC2 tile map row 5
    .byte $15,$16,$17,$18           ; 8BC6 tile map row 6
    .byte $0C,$19,$1A,$1B           ; 8BCA tile map row 7
    .byte $1C,$1D,$1E,$1F           ; 8BCE tile map row 8
    .byte $20,$21,$22,$23           ; 8BD2 tile map row 9
    .byte $15,$24,$25,$18           ; 8BD6 tile map row 10
    .byte $0C,$19,$1A,$1B           ; 8BDA tile map row 11
    .byte $FF,$FF,$FF               ; 8BDE attributes
    .byte $0F,$36,$38,$12,$0F,$36,$30,$16,$0F,$27,$19,$18,$0F,$36,$16,$18; 8BE1 palette
    .incbin "gfx/anims/32_8BA5.chr"         ; 8BF1-8E50 (608 bytes)
AnimGfx_06:
    ENEMY_GFX 4, 4, 31, $4C, $39, $3C, $09  ; 8E51 EnemyGfx
    .byte $19,$29                   ; 8E58 header (animation)
    .byte $00,$01,$02,$03           ; 8E5A tile map row 0
    .byte $04,$05,$06,$07           ; 8E5E tile map row 1
    .byte $08,$09,$0A,$0B           ; 8E62 tile map row 2
    .byte $0C,$0D,$0E,$0F           ; 8E66 tile map row 3
    .byte $10,$11,$12,$13           ; 8E6A tile map row 4
    .byte $14,$15,$16,$17           ; 8E6E tile map row 5
    .byte $18,$19,$1A,$1B           ; 8E72 tile map row 6
    .byte $1C,$1D,$1E,$0C           ; 8E76 tile map row 7
    .byte $00,$01,$02,$03           ; 8E7A tile map row 8
    .byte $04,$05,$06,$07           ; 8E7E tile map row 9
    .byte $08,$09,$0A,$0B           ; 8E82 tile map row 10
    .byte $0C,$0D,$0E,$0F           ; 8E86 tile map row 11
    .byte $FF,$FF,$FF               ; 8E8A attributes
    .byte $0F,$36,$38,$12,$0F,$36,$30,$16,$0F,$27,$19,$18,$0F,$36,$16,$18; 8E8D palette
    .incbin "gfx/anims/32_8E51.chr"         ; 8E9D-908C (496 bytes)
AnimGfx_07:
    ENEMY_GFX 4, 4, 37, $4C, $39, $3C, $09  ; 908D EnemyGfx
    .byte $19,$29                   ; 9094 header (animation)
    .byte $00,$00,$00,$00           ; 9096 tile map row 0
    .byte $00,$01,$02,$00           ; 909A tile map row 1
    .byte $00,$03,$04,$00           ; 909E tile map row 2
    .byte $00,$00,$00,$00           ; 90A2 tile map row 3
    .byte $05,$06,$07,$08           ; 90A6 tile map row 4
    .byte $09,$0A,$0B,$0C           ; 90AA tile map row 5
    .byte $0D,$0E,$0F,$10           ; 90AE tile map row 6
    .byte $11,$12,$13,$14           ; 90B2 tile map row 7
    .byte $15,$16,$17,$18           ; 90B6 tile map row 8
    .byte $19,$1A,$1B,$1C           ; 90BA tile map row 9
    .byte $1D,$1E,$1F,$20           ; 90BE tile map row 10
    .byte $21,$22,$23,$24           ; 90C2 tile map row 11
    .byte $FF,$FF,$FF               ; 90C6 attributes
    .byte $0F,$36,$38,$12,$0F,$36,$30,$16,$0F,$27,$19,$18,$0F,$36,$16,$18; 90C9 palette
    .incbin "gfx/anims/32_908D.chr"         ; 90D9-9328 (592 bytes)
AnimGfx_08:
    ENEMY_GFX 4, 4, 26, $4C, $39, $3C, $09  ; 9329 EnemyGfx
    .byte $19,$29                   ; 9330 header (animation)
    .byte $00,$01,$02,$03           ; 9332 tile map row 0
    .byte $04,$05,$06,$07           ; 9336 tile map row 1
    .byte $08,$09,$0A,$0B           ; 933A tile map row 2
    .byte $0C,$0D,$0E,$0F           ; 933E tile map row 3
    .byte $10,$11,$02,$03           ; 9342 tile map row 4
    .byte $12,$13,$06,$07           ; 9346 tile map row 5
    .byte $14,$15,$16,$17           ; 934A tile map row 6
    .byte $18,$18,$18,$18           ; 934E tile map row 7
    .byte $19,$19,$19,$19           ; 9352 tile map row 8
    .byte $10,$11,$02,$03           ; 9356 tile map row 9
    .byte $12,$13,$06,$07           ; 935A tile map row 10
    .byte $12,$13,$06,$07           ; 935E tile map row 11
    .byte $FF,$FF,$FF               ; 9362 attributes
    .byte $0F,$36,$38,$12,$0F,$36,$30,$16,$0F,$27,$19,$18,$0F,$36,$16,$18; 9365 palette
    .incbin "gfx/anims/32_9329.chr"         ; 9375-9514 (416 bytes)
AnimGfx_09:
    ENEMY_GFX 4, 4, 32, $4C, $39, $3C, $09  ; 9515 EnemyGfx
    .byte $19,$29                   ; 951C header (animation)
    .byte $00,$01,$02,$03           ; 951E tile map row 0
    .byte $04,$05,$06,$07           ; 9522 tile map row 1
    .byte $08,$09,$0A,$0B           ; 9526 tile map row 2
    .byte $0C,$0D,$0E,$0F           ; 952A tile map row 3
    .byte $10,$11,$12,$13           ; 952E tile map row 4
    .byte $14,$15,$16,$17           ; 9532 tile map row 5
    .byte $18,$19,$1A,$1B           ; 9536 tile map row 6
    .byte $1C,$1D,$1E,$1F           ; 953A tile map row 7
    .byte $00,$01,$02,$03           ; 953E tile map row 8
    .byte $04,$05,$06,$07           ; 9542 tile map row 9
    .byte $08,$09,$0A,$0B           ; 9546 tile map row 10
    .byte $0C,$0D,$0E,$0F           ; 954A tile map row 11
    .byte $FF,$FF,$FF               ; 954E attributes
    .byte $0F,$36,$38,$12,$0F,$36,$30,$16,$0F,$27,$19,$18,$0F,$36,$16,$18; 9551 palette
    .incbin "gfx/anims/32_9515.chr"         ; 9561-9760 (512 bytes)
AnimGfx_0A:
    ENEMY_GFX 4, 4, 28, $4C, $39, $3C, $09  ; 9761 EnemyGfx
    .byte $19,$29                   ; 9768 header (animation)
    .byte $00,$01,$02,$03           ; 976A tile map row 0
    .byte $04,$05,$04,$05           ; 976E tile map row 1
    .byte $06,$07,$01,$08           ; 9772 tile map row 2
    .byte $09,$04,$05,$0A           ; 9776 tile map row 3
    .byte $0B,$0C,$0D,$0E           ; 977A tile map row 4
    .byte $0F,$01,$10,$06           ; 977E tile map row 5
    .byte $0C,$0D,$0C,$0D           ; 9782 tile map row 6
    .byte $11,$12,$01,$13           ; 9786 tile map row 7
    .byte $14,$04,$15,$16           ; 978A tile map row 8
    .byte $06,$17,$01,$18           ; 978E tile map row 9
    .byte $04,$15,$04,$15           ; 9792 tile map row 10
    .byte $19,$01,$1A,$1B           ; 9796 tile map row 11
    .byte $00,$00,$00               ; 979A attributes
    .byte $0F,$36,$38,$12,$0F,$36,$30,$16,$0F,$27,$19,$18,$0F,$36,$16,$18; 979D palette
    .incbin "gfx/anims/32_9761.chr"         ; 97AD-996C (448 bytes)
AnimGfx_0B:
    ENEMY_GFX 4, 4, 39, $4C, $39, $3C, $09  ; 996D EnemyGfx
    .byte $19,$29                   ; 9974 header (animation)
    .byte $00,$00,$00,$00           ; 9976 tile map row 0
    .byte $01,$02,$03,$04           ; 997A tile map row 1
    .byte $05,$06,$07,$08           ; 997E tile map row 2
    .byte $00,$00,$00,$00           ; 9982 tile map row 3
    .byte $09,$0A,$0B,$0C           ; 9986 tile map row 4
    .byte $0D,$0E,$0F,$10           ; 998A tile map row 5
    .byte $11,$12,$13,$14           ; 998E tile map row 6
    .byte $15,$16,$17,$00           ; 9992 tile map row 7
    .byte $18,$19,$1A,$1B           ; 9996 tile map row 8
    .byte $1C,$1D,$1E,$1F           ; 999A tile map row 9
    .byte $20,$21,$22,$23           ; 999E tile map row 10
    .byte $00,$24,$25,$26           ; 99A2 tile map row 11
    .byte $00,$00,$00               ; 99A6 attributes
    .byte $0F,$36,$38,$12,$0F,$36,$30,$16,$0F,$27,$19,$18,$0F,$36,$16,$18; 99A9 palette
    .incbin "gfx/anims/32_996D.chr"         ; 99B9-9C28 (624 bytes)
AnimGfx_0C:
    ENEMY_GFX 4, 4, 9, $4C, $39, $3C, $09   ; 9C29 EnemyGfx
    .byte $19,$29                   ; 9C30 header (animation)
    .byte $00,$00,$00,$00           ; 9C32 tile map row 0
    .byte $00,$01,$02,$00           ; 9C36 tile map row 1
    .byte $00,$03,$04,$00           ; 9C3A tile map row 2
    .byte $00,$00,$00,$00           ; 9C3E tile map row 3
    .byte $00,$00,$00,$00           ; 9C42 tile map row 4
    .byte $00,$05,$06,$00           ; 9C46 tile map row 5
    .byte $00,$07,$08,$00           ; 9C4A tile map row 6
    .byte $00,$00,$00,$00           ; 9C4E tile map row 7
    .byte $00,$00,$00,$00           ; 9C52 tile map row 8
    .byte $00,$01,$02,$00           ; 9C56 tile map row 9
    .byte $00,$03,$04,$00           ; 9C5A tile map row 10
    .byte $00,$00,$00,$00           ; 9C5E tile map row 11
    .byte $00,$00,$00               ; 9C62 attributes
    .byte $0F,$36,$38,$12,$0F,$36,$30,$16,$0F,$27,$19,$18,$0F,$36,$16,$18; 9C65 palette
    .incbin "gfx/anims/32_9C29.chr"         ; 9C75-9D04 (144 bytes)
AnimGfx_0D:
    ENEMY_GFX 4, 4, 30, $4C, $39, $3C, $09  ; 9D05 EnemyGfx
    .byte $19,$29                   ; 9D0C header (animation)
    .byte $00,$01,$02,$03           ; 9D0E tile map row 0
    .byte $04,$05,$06,$07           ; 9D12 tile map row 1
    .byte $08,$09,$0A,$0B           ; 9D16 tile map row 2
    .byte $0C,$0D,$0E,$0F           ; 9D1A tile map row 3
    .byte $10,$11,$02,$03           ; 9D1E tile map row 4
    .byte $12,$13,$06,$07           ; 9D22 tile map row 5
    .byte $14,$15,$0A,$0B           ; 9D26 tile map row 6
    .byte $16,$17,$0E,$0F           ; 9D2A tile map row 7
    .byte $18,$18,$18,$18           ; 9D2E tile map row 8
    .byte $10,$19,$1A,$03           ; 9D32 tile map row 9
    .byte $14,$1B,$1C,$1D           ; 9D36 tile map row 10
    .byte $16,$17,$0E,$0F           ; 9D3A tile map row 11
    .byte $00,$00,$00               ; 9D3E attributes
    .byte $0F,$36,$38,$12,$0F,$36,$30,$16,$0F,$27,$19,$18,$0F,$36,$16,$18; 9D41 palette
    .incbin "gfx/anims/32_9D05.chr"         ; 9D51-9F30 (480 bytes)
AnimGfx_0E:
    ENEMY_GFX 4, 4, 38, $4C, $39, $3C, $09  ; 9F31 EnemyGfx
    .byte $19,$29                   ; 9F38 header (animation)
    .byte $00,$01,$02,$03           ; 9F3A tile map row 0
    .byte $04,$05,$06,$07           ; 9F3E tile map row 1
    .byte $08,$09,$0A,$0B           ; 9F42 tile map row 2
    .byte $0C,$0D,$0E,$0F           ; 9F46 tile map row 3
    .byte $00,$10,$11,$03           ; 9F4A tile map row 4
    .byte $04,$12,$13,$14           ; 9F4E tile map row 5
    .byte $15,$16,$17,$18           ; 9F52 tile map row 6
    .byte $0C,$19,$1A,$1B           ; 9F56 tile map row 7
    .byte $1C,$1D,$1E,$1F           ; 9F5A tile map row 8
    .byte $20,$21,$22,$23           ; 9F5E tile map row 9
    .byte $15,$24,$25,$18           ; 9F62 tile map row 10
    .byte $0C,$19,$1A,$1B           ; 9F66 tile map row 11
    .byte $00,$00,$00               ; 9F6A attributes
    .byte $0F,$36,$38,$12,$0F,$36,$30,$16,$0F,$27,$19,$18,$0F,$36,$16,$18; 9F6D palette
    .incbin "gfx/anims/32_9F31.chr"         ; 9F7D-A1DC (608 bytes)
AnimGfx_0F:
    ENEMY_GFX 4, 4, 36, $4C, $39, $3C, $09  ; A1DD EnemyGfx
    .byte $19,$29                   ; A1E4 header (animation)
    .byte $00,$01,$02,$03           ; A1E6 tile map row 0
    .byte $04,$05,$06,$07           ; A1EA tile map row 1
    .byte $08,$09,$0A,$0B           ; A1EE tile map row 2
    .byte $0C,$0D,$0E,$0F           ; A1F2 tile map row 3
    .byte $00,$01,$02,$03           ; A1F6 tile map row 4
    .byte $04,$10,$11,$07           ; A1FA tile map row 5
    .byte $08,$12,$13,$0B           ; A1FE tile map row 6
    .byte $0C,$0D,$0E,$0F           ; A202 tile map row 7
    .byte $14,$15,$16,$17           ; A206 tile map row 8
    .byte $18,$19,$1A,$1B           ; A20A tile map row 9
    .byte $1C,$1D,$1E,$1F           ; A20E tile map row 10
    .byte $20,$21,$22,$23           ; A212 tile map row 11
    .byte $00,$00,$00               ; A216 attributes
    .byte $0F,$36,$38,$12,$0F,$36,$30,$16,$0F,$27,$19,$18,$0F,$36,$16,$18; A219 palette
    .incbin "gfx/anims/32_A1DD.chr"         ; A229-A468 (576 bytes)
AnimGfx_10:
    ENEMY_GFX 4, 4, 21, $4C, $39, $3C, $09  ; A469 EnemyGfx
    .byte $19,$29                   ; A470 header (animation)
    .byte $00,$00,$00,$00           ; A472 tile map row 0
    .byte $01,$02,$01,$02           ; A476 tile map row 1
    .byte $00,$01,$02,$03           ; A47A tile map row 2
    .byte $00,$00,$03,$00           ; A47E tile map row 3
    .byte $00,$04,$05,$06           ; A482 tile map row 4
    .byte $07,$08,$09,$08           ; A486 tile map row 5
    .byte $0A,$0B,$08,$0C           ; A48A tile map row 6
    .byte $00,$00,$0D,$00           ; A48E tile map row 7
    .byte $00,$0E,$0F,$06           ; A492 tile map row 8
    .byte $10,$11,$12,$11           ; A496 tile map row 9
    .byte $13,$01,$02,$14           ; A49A tile map row 10
    .byte $00,$00,$03,$00           ; A49E tile map row 11
    .byte $00,$00,$00               ; A4A2 attributes
    .byte $0F,$36,$38,$12,$0F,$36,$30,$16,$0F,$27,$19,$18,$0F,$36,$16,$18; A4A5 palette
    .incbin "gfx/anims/32_A469.chr"         ; A4B5-A604 (336 bytes)
AnimGfx_11:
    ENEMY_GFX 4, 4, 45, $4C, $39, $3C, $09  ; A605 EnemyGfx
    .byte $19,$29                   ; A60C header (animation)
    .byte $00,$01,$02,$03           ; A60E tile map row 0
    .byte $04,$05,$06,$07           ; A612 tile map row 1
    .byte $08,$09,$0A,$0B           ; A616 tile map row 2
    .byte $0C,$0D,$0E,$0C           ; A61A tile map row 3
    .byte $0F,$10,$11,$12           ; A61E tile map row 4
    .byte $13,$14,$15,$16           ; A622 tile map row 5
    .byte $17,$18,$19,$1A           ; A626 tile map row 6
    .byte $1B,$1C,$1D,$1E           ; A62A tile map row 7
    .byte $1F,$20,$21,$22           ; A62E tile map row 8
    .byte $23,$24,$25,$26           ; A632 tile map row 9
    .byte $27,$28,$29,$2A           ; A636 tile map row 10
    .byte $1B,$2B,$2C,$1E           ; A63A tile map row 11
    .byte $00,$00,$00               ; A63E attributes
    .byte $0F,$36,$38,$12,$0F,$36,$30,$16,$0F,$27,$19,$18,$0F,$36,$16,$18; A641 palette
    .incbin "gfx/anims/32_A605.chr"         ; A651-A920 (720 bytes)
AnimGfx_12:
    ENEMY_GFX 4, 4, 32, $4C, $39, $3C, $09  ; A921 EnemyGfx
    .byte $19,$29                   ; A928 header (animation)
    .byte $00,$01,$02,$03           ; A92A tile map row 0
    .byte $04,$05,$06,$07           ; A92E tile map row 1
    .byte $08,$09,$0A,$0B           ; A932 tile map row 2
    .byte $0C,$0D,$0E,$0F           ; A936 tile map row 3
    .byte $10,$11,$12,$13           ; A93A tile map row 4
    .byte $14,$15,$16,$17           ; A93E tile map row 5
    .byte $18,$19,$1A,$1B           ; A942 tile map row 6
    .byte $1C,$1D,$1E,$1F           ; A946 tile map row 7
    .byte $00,$01,$02,$03           ; A94A tile map row 8
    .byte $04,$05,$06,$07           ; A94E tile map row 9
    .byte $08,$09,$0A,$0B           ; A952 tile map row 10
    .byte $0C,$0D,$0E,$0F           ; A956 tile map row 11
    .byte $00,$00,$00               ; A95A attributes
    .byte $0F,$36,$38,$12,$0F,$36,$30,$16,$0F,$27,$19,$18,$0F,$36,$16,$18; A95D palette
    .incbin "gfx/anims/32_A921.chr"         ; A96D-AB6C (512 bytes)
AnimGfx_13:
    ENEMY_GFX 4, 4, 39, $4C, $39, $3C, $09  ; AB6D EnemyGfx
    .byte $19,$29                   ; AB74 header (animation)
    .byte $00,$00,$01,$00           ; AB76 tile map row 0
    .byte $00,$02,$03,$00           ; AB7A tile map row 1
    .byte $04,$05,$06,$07           ; AB7E tile map row 2
    .byte $08,$00,$08,$00           ; AB82 tile map row 3
    .byte $09,$0A,$0B,$0C           ; AB86 tile map row 4
    .byte $0D,$0E,$0F,$10           ; AB8A tile map row 5
    .byte $11,$12,$13,$14           ; AB8E tile map row 6
    .byte $15,$16,$17,$00           ; AB92 tile map row 7
    .byte $18,$19,$1A,$1B           ; AB96 tile map row 8
    .byte $1C,$1D,$1E,$1F           ; AB9A tile map row 9
    .byte $20,$21,$22,$23           ; AB9E tile map row 10
    .byte $00,$24,$25,$26           ; ABA2 tile map row 11
    .byte $00,$00,$00               ; ABA6 attributes
    .byte $0F,$36,$38,$12,$0F,$36,$30,$16,$0F,$27,$19,$18,$0F,$36,$16,$18; ABA9 palette
    .incbin "gfx/anims/32_AB6D.chr"         ; ABB9-AE28 (624 bytes)
AnimGfx_14:
    ENEMY_GFX 4, 4, 41, $4C, $39, $3C, $09  ; AE29 EnemyGfx
    .byte $19,$29                   ; AE30 header (animation)
    .byte $00,$00,$01,$00           ; AE32 tile map row 0
    .byte $02,$03,$04,$00           ; AE36 tile map row 1
    .byte $05,$06,$07,$08           ; AE3A tile map row 2
    .byte $09,$0A,$0B,$0C           ; AE3E tile map row 3
    .byte $00,$0D,$00,$00           ; AE42 tile map row 4
    .byte $00,$0E,$0F,$10           ; AE46 tile map row 5
    .byte $11,$12,$13,$14           ; AE4A tile map row 6
    .byte $15,$16,$17,$18           ; AE4E tile map row 7
    .byte $19,$1A,$1B,$1C           ; AE52 tile map row 8
    .byte $1D,$1E,$1F,$20           ; AE56 tile map row 9
    .byte $21,$22,$23,$24           ; AE5A tile map row 10
    .byte $25,$26,$27,$28           ; AE5E tile map row 11
    .byte $00,$00,$00               ; AE62 attributes
    .byte $0F,$36,$38,$12,$0F,$36,$30,$16,$0F,$27,$19,$18,$0F,$36,$16,$18; AE65 palette
    .incbin "gfx/anims/32_AE29.chr"         ; AE75-B104 (656 bytes)
AnimGfx_15:
    ENEMY_GFX 4, 4, 23, $4C, $39, $3C, $09  ; B105 EnemyGfx
    .byte $19,$29                   ; B10C header (animation)
    .byte $00,$01,$02,$00           ; B10E tile map row 0
    .byte $01,$03,$04,$00           ; B112 tile map row 1
    .byte $00,$05,$06,$00           ; B116 tile map row 2
    .byte $07,$08,$00,$00           ; B11A tile map row 3
    .byte $00,$01,$09,$00           ; B11E tile map row 4
    .byte $01,$0A,$0B,$00           ; B122 tile map row 5
    .byte $00,$0C,$0D,$00           ; B126 tile map row 6
    .byte $07,$0E,$00,$00           ; B12A tile map row 7
    .byte $00,$0F,$10,$00           ; B12E tile map row 8
    .byte $0F,$11,$12,$00           ; B132 tile map row 9
    .byte $00,$13,$14,$00           ; B136 tile map row 10
    .byte $15,$16,$00,$00           ; B13A tile map row 11
    .byte $00,$00,$00               ; B13E attributes
    .byte $0F,$36,$38,$12,$0F,$36,$30,$16,$0F,$27,$19,$18,$0F,$36,$16,$18; B141 palette
    .incbin "gfx/anims/32_B105.chr"         ; B151-B2C0 (368 bytes)
AnimGfx_16:
    ENEMY_GFX 4, 4, 44, $4C, $39, $3C, $09  ; B2C1 EnemyGfx
    .byte $19,$29                   ; B2C8 header (animation)
    .byte $00,$01,$02,$03           ; B2CA tile map row 0
    .byte $04,$05,$06,$07           ; B2CE tile map row 1
    .byte $08,$09,$0A,$0B           ; B2D2 tile map row 2
    .byte $0C,$0D,$0E,$0F           ; B2D6 tile map row 3
    .byte $10,$11,$12,$03           ; B2DA tile map row 4
    .byte $13,$14,$15,$16           ; B2DE tile map row 5
    .byte $17,$18,$19,$1A           ; B2E2 tile map row 6
    .byte $0C,$1B,$1C,$1D           ; B2E6 tile map row 7
    .byte $00,$1E,$1F,$20           ; B2EA tile map row 8
    .byte $21,$22,$23,$24           ; B2EE tile map row 9
    .byte $25,$26,$27,$28           ; B2F2 tile map row 10
    .byte $29,$2A,$2B,$0F           ; B2F6 tile map row 11
    .byte $00,$00,$00               ; B2FA attributes
    .byte $0F,$36,$38,$12,$0F,$36,$30,$16,$0F,$27,$19,$18,$0F,$36,$16,$18; B2FD palette
    .incbin "gfx/anims/32_B2C1.chr"         ; B30D-B5CC (704 bytes)
AnimGfx_17:
    ENEMY_GFX 4, 4, 47, $4C, $39, $3C, $09  ; B5CD EnemyGfx
    .byte $19,$29                   ; B5D4 header (animation)
    .byte $00,$01,$02,$03           ; B5D6 tile map row 0
    .byte $04,$05,$06,$07           ; B5DA tile map row 1
    .byte $08,$09,$0A,$0B           ; B5DE tile map row 2
    .byte $0C,$0D,$0E,$0F           ; B5E2 tile map row 3
    .byte $10,$11,$12,$13           ; B5E6 tile map row 4
    .byte $14,$15,$16,$17           ; B5EA tile map row 5
    .byte $18,$19,$1A,$1B           ; B5EE tile map row 6
    .byte $1C,$1D,$1E,$1F           ; B5F2 tile map row 7
    .byte $20,$21,$20,$22           ; B5F6 tile map row 8
    .byte $23,$24,$25,$26           ; B5FA tile map row 9
    .byte $27,$28,$29,$2A           ; B5FE tile map row 10
    .byte $2B,$2C,$2D,$2E           ; B602 tile map row 11
    .byte $00,$00,$00               ; B606 attributes
    .byte $0F,$36,$38,$12,$0F,$36,$30,$16,$0F,$27,$19,$18,$0F,$36,$16,$18; B609 palette
    .incbin "gfx/anims/32_B5CD.chr"         ; B619-B908 (752 bytes)
AnimGfx_18:
    ENEMY_GFX 4, 4, 32, $4C, $39, $3C, $09  ; B909 EnemyGfx
    .byte $19,$29                   ; B910 header (animation)
    .byte $00,$01,$02,$03           ; B912 tile map row 0
    .byte $04,$05,$06,$07           ; B916 tile map row 1
    .byte $08,$09,$0A,$0B           ; B91A tile map row 2
    .byte $0C,$0D,$0E,$0F           ; B91E tile map row 3
    .byte $10,$11,$12,$13           ; B922 tile map row 4
    .byte $14,$15,$16,$17           ; B926 tile map row 5
    .byte $18,$19,$1A,$1B           ; B92A tile map row 6
    .byte $1C,$1D,$1E,$1F           ; B92E tile map row 7
    .byte $00,$01,$02,$03           ; B932 tile map row 8
    .byte $04,$05,$06,$07           ; B936 tile map row 9
    .byte $08,$09,$0A,$0B           ; B93A tile map row 10
    .byte $0C,$0D,$0E,$0F           ; B93E tile map row 11
    .byte $00,$00,$00               ; B942 attributes
    .byte $0F,$36,$38,$12,$0F,$36,$30,$16,$0F,$27,$19,$18,$0F,$36,$16,$18; B945 palette
    .incbin "gfx/anims/32_B909.chr"         ; B955-BB54 (512 bytes)
AnimGfx_19:
    ENEMY_GFX 4, 4, 33, $4C, $39, $3C, $09  ; BB55 EnemyGfx
    .byte $19,$29                   ; BB5C header (animation)
    .byte $00,$01,$02,$03           ; BB5E tile map row 0
    .byte $04,$05,$06,$07           ; BB62 tile map row 1
    .byte $08,$09,$0A,$0B           ; BB66 tile map row 2
    .byte $00,$0C,$0D,$00           ; BB6A tile map row 3
    .byte $00,$0E,$0F,$10           ; BB6E tile map row 4
    .byte $11,$12,$13,$14           ; BB72 tile map row 5
    .byte $15,$16,$17,$18           ; BB76 tile map row 6
    .byte $00,$19,$1A,$00           ; BB7A tile map row 7
    .byte $00,$01,$1B,$03           ; BB7E tile map row 8
    .byte $04,$1C,$1D,$1E           ; BB82 tile map row 9
    .byte $08,$1F,$20,$0B           ; BB86 tile map row 10
    .byte $00,$0C,$0D,$00           ; BB8A tile map row 11
    .byte $00,$00,$00               ; BB8E attributes
    .byte $0F,$36,$38,$12,$0F,$36,$30,$16,$0F,$27,$19,$18,$0F,$36,$16,$18; BB91 palette
    .incbin "gfx/anims/32_BB55.chr"         ; BBA1-BDB0 (528 bytes)
AnimGfx_1A:
    ENEMY_GFX 4, 4, 47, $4C, $39, $3C, $09  ; BDB1 EnemyGfx
    .byte $19,$29                   ; BDB8 header (animation)
    .byte $00,$01,$02,$03           ; BDBA tile map row 0
    .byte $04,$05,$06,$07           ; BDBE tile map row 1
    .byte $08,$09,$0A,$0B           ; BDC2 tile map row 2
    .byte $0C,$0D,$0E,$0F           ; BDC6 tile map row 3
    .byte $10,$11,$12,$13           ; BDCA tile map row 4
    .byte $14,$15,$16,$17           ; BDCE tile map row 5
    .byte $18,$19,$1A,$1B           ; BDD2 tile map row 6
    .byte $1C,$1D,$1E,$1F           ; BDD6 tile map row 7
    .byte $20,$01,$21,$22           ; BDDA tile map row 8
    .byte $23,$24,$25,$26           ; BDDE tile map row 9
    .byte $27,$28,$29,$2A           ; BDE2 tile map row 10
    .byte $2B,$2C,$2D,$2E           ; BDE6 tile map row 11
    .byte $00,$00,$00               ; BDEA attributes
    .byte $0F,$36,$38,$12,$0F,$36,$30,$16,$0F,$27,$19,$18,$0F,$36,$16,$18; BDED palette
    .incbin "gfx/anims/32_BDB1.chr"         ; BDFD-C0EC (752 bytes)
AnimGfx_1B:
    ENEMY_GFX 4, 4, 48, $4C, $39, $3C, $09  ; C0ED EnemyGfx
    .byte $19,$29                   ; C0F4 header (animation)
    .byte $00,$01,$02,$03           ; C0F6 tile map row 0
    .byte $04,$05,$06,$07           ; C0FA tile map row 1
    .byte $08,$09,$0A,$0B           ; C0FE tile map row 2
    .byte $0C,$0D,$0E,$0F           ; C102 tile map row 3
    .byte $10,$11,$12,$13           ; C106 tile map row 4
    .byte $14,$15,$16,$17           ; C10A tile map row 5
    .byte $18,$19,$1A,$1B           ; C10E tile map row 6
    .byte $1C,$1D,$1E,$1F           ; C112 tile map row 7
    .byte $20,$21,$22,$23           ; C116 tile map row 8
    .byte $24,$25,$26,$27           ; C11A tile map row 9
    .byte $28,$29,$2A,$2B           ; C11E tile map row 10
    .byte $2C,$2D,$2E,$2F           ; C122 tile map row 11
    .byte $00,$00,$00               ; C126 attributes
    .byte $0F,$36,$38,$12,$0F,$36,$30,$16,$0F,$27,$19,$18,$0F,$36,$16,$18; C129 palette
    .incbin "gfx/anims/32_C0ED.chr"         ; C139-C438 (768 bytes)
AnimGfx_1C:
    ENEMY_GFX 4, 4, 44, $4C, $39, $3C, $09  ; C439 EnemyGfx
    .byte $19,$29                   ; C440 header (animation)
    .byte $00,$01,$02,$03           ; C442 tile map row 0
    .byte $04,$05,$06,$07           ; C446 tile map row 1
    .byte $08,$09,$0A,$0B           ; C44A tile map row 2
    .byte $0C,$0D,$0E,$0D           ; C44E tile map row 3
    .byte $00,$0F,$10,$11           ; C452 tile map row 4
    .byte $12,$13,$14,$15           ; C456 tile map row 5
    .byte $16,$17,$18,$19           ; C45A tile map row 6
    .byte $1A,$1B,$1C,$0D           ; C45E tile map row 7
    .byte $1D,$1E,$1F,$20           ; C462 tile map row 8
    .byte $21,$22,$23,$24           ; C466 tile map row 9
    .byte $25,$26,$27,$28           ; C46A tile map row 10
    .byte $29,$2A,$2B,$0D           ; C46E tile map row 11
    .byte $AA,$AA,$AA               ; C472 attributes
    .byte $0F,$36,$38,$12,$0F,$36,$30,$16,$0F,$27,$19,$18,$0F,$36,$16,$18; C475 palette
    .incbin "gfx/anims/32_C439.chr"         ; C485-C744 (704 bytes)
AnimGfx_1D:
    ENEMY_GFX 4, 4, 38, $4C, $39, $3C, $09  ; C745 EnemyGfx
    .byte $19,$29                   ; C74C header (animation)
    .byte $00,$01,$02,$03           ; C74E tile map row 0
    .byte $04,$05,$06,$07           ; C752 tile map row 1
    .byte $08,$09,$0A,$0B           ; C756 tile map row 2
    .byte $0C,$0D,$0E,$0C           ; C75A tile map row 3
    .byte $0F,$10,$11,$12           ; C75E tile map row 4
    .byte $13,$14,$15,$16           ; C762 tile map row 5
    .byte $17,$18,$19,$1A           ; C766 tile map row 6
    .byte $0C,$1B,$1C,$0C           ; C76A tile map row 7
    .byte $1D,$01,$1E,$03           ; C76E tile map row 8
    .byte $1F,$20,$21,$07           ; C772 tile map row 9
    .byte $0C,$22,$23,$0B           ; C776 tile map row 10
    .byte $0C,$24,$25,$0C           ; C77A tile map row 11
    .byte $AA,$AA,$AA               ; C77E attributes
    .byte $0F,$36,$38,$12,$0F,$36,$30,$16,$0F,$27,$19,$18,$0F,$36,$16,$18; C781 palette
    .incbin "gfx/anims/32_C745.chr"         ; C791-C9F0 (608 bytes)
AnimGfx_1E:
    ENEMY_GFX 4, 4, 21, $4C, $39, $3C, $09  ; C9F1 EnemyGfx
    .byte $19,$29                   ; C9F8 header (animation)
    .byte $00,$01,$02,$00           ; C9FA tile map row 0
    .byte $03,$04,$05,$06           ; C9FE tile map row 1
    .byte $07,$08,$09,$0A           ; CA02 tile map row 2
    .byte $00,$00,$00,$00           ; CA06 tile map row 3
    .byte $00,$01,$02,$00           ; CA0A tile map row 4
    .byte $0B,$0C,$0D,$0E           ; CA0E tile map row 5
    .byte $07,$08,$09,$0A           ; CA12 tile map row 6
    .byte $00,$00,$00,$00           ; CA16 tile map row 7
    .byte $00,$00,$00,$00           ; CA1A tile map row 8
    .byte $0F,$10,$11,$12           ; CA1E tile map row 9
    .byte $03,$04,$05,$06           ; CA22 tile map row 10
    .byte $00,$13,$14,$00           ; CA26 tile map row 11
    .byte $AA,$AA,$AA               ; CA2A attributes
    .byte $0F,$36,$38,$12,$0F,$36,$30,$16,$0F,$27,$19,$18,$0F,$36,$16,$18; CA2D palette
    .incbin "gfx/anims/32_C9F1.chr"         ; CA3D-CB8C (336 bytes)
AnimGfx_1F:
    ENEMY_GFX 4, 4, 41, $4C, $39, $3C, $09  ; CB8D EnemyGfx
    .byte $19,$29                   ; CB94 header (animation)
    .byte $00,$01,$02,$03           ; CB96 tile map row 0
    .byte $04,$05,$06,$07           ; CB9A tile map row 1
    .byte $08,$09,$0A,$0B           ; CB9E tile map row 2
    .byte $0C,$0D,$0E,$0C           ; CBA2 tile map row 3
    .byte $0F,$10,$11,$12           ; CBA6 tile map row 4
    .byte $13,$14,$15,$16           ; CBAA tile map row 5
    .byte $17,$18,$19,$1A           ; CBAE tile map row 6
    .byte $0C,$1B,$1C,$0C           ; CBB2 tile map row 7
    .byte $00,$1D,$1E,$1F           ; CBB6 tile map row 8
    .byte $20,$21,$22,$07           ; CBBA tile map row 9
    .byte $23,$24,$25,$26           ; CBBE tile map row 10
    .byte $0C,$27,$28,$0C           ; CBC2 tile map row 11
    .byte $AA,$AA,$AA               ; CBC6 attributes
    .byte $0F,$36,$38,$12,$0F,$36,$30,$16,$0F,$27,$19,$18,$0F,$36,$16,$18; CBC9 palette
    .incbin "gfx/anims/32_CB8D.chr"         ; CBD9-CE68 (656 bytes)
AnimGfx_20:
    ENEMY_GFX 4, 4, 44, $4C, $39, $3C, $09  ; CE69 EnemyGfx
    .byte $19,$29                   ; CE70 header (animation)
    .byte $00,$01,$02,$03           ; CE72 tile map row 0
    .byte $04,$05,$06,$07           ; CE76 tile map row 1
    .byte $08,$09,$0A,$0B           ; CE7A tile map row 2
    .byte $0C,$0D,$0E,$0F           ; CE7E tile map row 3
    .byte $10,$11,$12,$03           ; CE82 tile map row 4
    .byte $13,$14,$15,$07           ; CE86 tile map row 5
    .byte $16,$17,$18,$19           ; CE8A tile map row 6
    .byte $0C,$0D,$1A,$1B           ; CE8E tile map row 7
    .byte $1C,$1D,$1E,$1F           ; CE92 tile map row 8
    .byte $20,$21,$22,$23           ; CE96 tile map row 9
    .byte $24,$25,$26,$27           ; CE9A tile map row 10
    .byte $28,$29,$2A,$2B           ; CE9E tile map row 11
    .byte $AA,$AA,$AA               ; CEA2 attributes
    .byte $0F,$36,$38,$12,$0F,$36,$30,$16,$0F,$27,$19,$18,$0F,$36,$16,$18; CEA5 palette
    .incbin "gfx/anims/32_CE69.chr"         ; CEB5-D174 (704 bytes)
AnimGfx_21:
    ENEMY_GFX 4, 4, 48, $4C, $39, $3C, $09  ; D175 EnemyGfx
    .byte $19,$29                   ; D17C header (animation)
    .byte $00,$01,$02,$03           ; D17E tile map row 0
    .byte $04,$05,$06,$07           ; D182 tile map row 1
    .byte $08,$09,$0A,$0B           ; D186 tile map row 2
    .byte $0C,$0D,$0E,$0F           ; D18A tile map row 3
    .byte $10,$11,$12,$13           ; D18E tile map row 4
    .byte $14,$15,$16,$17           ; D192 tile map row 5
    .byte $18,$19,$1A,$1B           ; D196 tile map row 6
    .byte $1C,$1D,$1E,$1F           ; D19A tile map row 7
    .byte $20,$21,$22,$23           ; D19E tile map row 8
    .byte $24,$25,$26,$27           ; D1A2 tile map row 9
    .byte $28,$29,$2A,$2B           ; D1A6 tile map row 10
    .byte $2C,$2D,$2E,$2F           ; D1AA tile map row 11
    .byte $AA,$AA,$AA               ; D1AE attributes
    .byte $0F,$36,$38,$12,$0F,$36,$30,$16,$0F,$27,$19,$18,$0F,$36,$16,$18; D1B1 palette
    .incbin "gfx/anims/32_D175.chr"         ; D1C1-D4C0 (768 bytes)
AnimGfx_22:
    ENEMY_GFX 4, 4, 29, $4C, $39, $3C, $09  ; D4C1 EnemyGfx
    .byte $19,$29                   ; D4C8 header (animation)
    .byte $00,$01,$02,$03           ; D4CA tile map row 0
    .byte $04,$05,$06,$07           ; D4CE tile map row 1
    .byte $08,$09,$0A,$0B           ; D4D2 tile map row 2
    .byte $03,$0C,$0D,$0E           ; D4D6 tile map row 3
    .byte $03,$0F,$10,$11           ; D4DA tile map row 4
    .byte $12,$13,$14,$15           ; D4DE tile map row 5
    .byte $16,$17,$18,$19           ; D4E2 tile map row 6
    .byte $1A,$1B,$1C,$03           ; D4E6 tile map row 7
    .byte $00,$01,$02,$03           ; D4EA tile map row 8
    .byte $04,$05,$06,$07           ; D4EE tile map row 9
    .byte $08,$09,$0A,$0B           ; D4F2 tile map row 10
    .byte $03,$0C,$0D,$0E           ; D4F6 tile map row 11
    .byte $AA,$AA,$AA               ; D4FA attributes
    .byte $0F,$36,$38,$12,$0F,$36,$30,$16,$0F,$27,$19,$18,$0F,$36,$16,$18; D4FD palette
    .incbin "gfx/anims/32_D4C1.chr"         ; D50D-D6DC (464 bytes)
AnimGfx_23:
    ENEMY_GFX 4, 4, 40, $4C, $39, $3C, $09  ; D6DD EnemyGfx
    .byte $19,$29                   ; D6E4 header (animation)
    .byte $00,$01,$02,$03           ; D6E6 tile map row 0
    .byte $04,$05,$06,$07           ; D6EA tile map row 1
    .byte $08,$09,$0A,$0B           ; D6EE tile map row 2
    .byte $0C,$0D,$0E,$0F           ; D6F2 tile map row 3
    .byte $10,$11,$12,$13           ; D6F6 tile map row 4
    .byte $14,$15,$16,$17           ; D6FA tile map row 5
    .byte $18,$19,$1A,$1B           ; D6FE tile map row 6
    .byte $1C,$1D,$1E,$1F           ; D702 tile map row 7
    .byte $00,$20,$21,$03           ; D706 tile map row 8
    .byte $04,$22,$23,$07           ; D70A tile map row 9
    .byte $08,$24,$25,$0B           ; D70E tile map row 10
    .byte $0C,$26,$27,$0F           ; D712 tile map row 11
    .byte $AA,$AA,$AA               ; D716 attributes
    .byte $0F,$36,$38,$12,$0F,$36,$30,$16,$0F,$27,$19,$18,$0F,$36,$16,$18; D719 palette
    .incbin "gfx/anims/32_D6DD.chr"         ; D729-D9A8 (640 bytes)
AnimGfx_24:
    ENEMY_GFX 4, 4, 43, $4C, $39, $3C, $09  ; D9A9 EnemyGfx
    .byte $19,$29                   ; D9B0 header (animation)
    .byte $00,$01,$02,$03           ; D9B2 tile map row 0
    .byte $04,$05,$06,$07           ; D9B6 tile map row 1
    .byte $08,$09,$0A,$0B           ; D9BA tile map row 2
    .byte $0C,$0D,$0E,$0F           ; D9BE tile map row 3
    .byte $10,$11,$12,$13           ; D9C2 tile map row 4
    .byte $14,$15,$16,$17           ; D9C6 tile map row 5
    .byte $18,$19,$1A,$1B           ; D9CA tile map row 6
    .byte $1C,$1D,$1E,$1F           ; D9CE tile map row 7
    .byte $20,$21,$22,$23           ; D9D2 tile map row 8
    .byte $1C,$1D,$1E,$1F           ; D9D6 tile map row 9
    .byte $24,$25,$26,$27           ; D9DA tile map row 10
    .byte $28,$29,$2A,$28           ; D9DE tile map row 11
    .byte $AA,$AA,$AA               ; D9E2 attributes
    .byte $0F,$36,$38,$12,$0F,$36,$30,$16,$0F,$27,$19,$18,$0F,$36,$16,$18; D9E5 palette
    .incbin "gfx/anims/32_D9A9.chr"         ; D9F5-DCA4 (688 bytes)
AnimGfx_25:
    ENEMY_GFX 4, 4, 32, $4C, $39, $3C, $09  ; DCA5 EnemyGfx
    .byte $19,$29                   ; DCAC header (animation)
    .byte $00,$01,$02,$03           ; DCAE tile map row 0
    .byte $04,$05,$06,$07           ; DCB2 tile map row 1
    .byte $08,$09,$0A,$0B           ; DCB6 tile map row 2
    .byte $0C,$0D,$0E,$0F           ; DCBA tile map row 3
    .byte $10,$11,$12,$13           ; DCBE tile map row 4
    .byte $14,$15,$16,$17           ; DCC2 tile map row 5
    .byte $18,$19,$1A,$1B           ; DCC6 tile map row 6
    .byte $1C,$1D,$1E,$1F           ; DCCA tile map row 7
    .byte $00,$01,$02,$03           ; DCCE tile map row 8
    .byte $04,$05,$06,$07           ; DCD2 tile map row 9
    .byte $08,$09,$0A,$0B           ; DCD6 tile map row 10
    .byte $0C,$0D,$0E,$0F           ; DCDA tile map row 11
    .byte $55,$55,$55               ; DCDE attributes
    .byte $0F,$36,$38,$12,$0F,$36,$30,$16,$0F,$27,$19,$18,$0F,$36,$16,$18; DCE1 palette
    .incbin "gfx/anims/32_DCA5.chr"         ; DCF1-DEF0 (512 bytes)
AnimGfx_26:
    ENEMY_GFX 4, 4, 35, $4C, $39, $3C, $09  ; DEF1 EnemyGfx
    .byte $19,$29                   ; DEF8 header (animation)
    .byte $00,$00,$00,$00           ; DEFA tile map row 0
    .byte $00,$00,$00,$00           ; DEFE tile map row 1
    .byte $01,$02,$03,$04           ; DF02 tile map row 2
    .byte $05,$06,$07,$08           ; DF06 tile map row 3
    .byte $09,$00,$00,$0A           ; DF0A tile map row 4
    .byte $0B,$0C,$0D,$0E           ; DF0E tile map row 5
    .byte $0F,$10,$11,$04           ; DF12 tile map row 6
    .byte $12,$13,$14,$08           ; DF16 tile map row 7
    .byte $15,$16,$17,$18           ; DF1A tile map row 8
    .byte $19,$1A,$1B,$1C           ; DF1E tile map row 9
    .byte $1D,$10,$11,$1E           ; DF22 tile map row 10
    .byte $1F,$20,$21,$22           ; DF26 tile map row 11
    .byte $A0,$AA,$AA               ; DF2A attributes
    .byte $0F,$36,$38,$12,$0F,$36,$30,$16,$0F,$27,$19,$18,$0F,$36,$16,$18; DF2D palette
    .incbin "gfx/anims/32_DEF1.chr"         ; DF3D-E16C (560 bytes)
AnimGfx_27:
    ENEMY_GFX 4, 4, 38, $4C, $39, $3C, $09  ; E16D EnemyGfx
    .byte $19,$29                   ; E174 header (animation)
    .byte $00,$01,$02,$03           ; E176 tile map row 0
    .byte $04,$05,$06,$07           ; E17A tile map row 1
    .byte $08,$09,$0A,$0B           ; E17E tile map row 2
    .byte $0C,$0D,$0E,$0F           ; E182 tile map row 3
    .byte $00,$10,$11,$03           ; E186 tile map row 4
    .byte $04,$12,$13,$14           ; E18A tile map row 5
    .byte $15,$16,$17,$18           ; E18E tile map row 6
    .byte $0C,$19,$1A,$1B           ; E192 tile map row 7
    .byte $1C,$1D,$1E,$1F           ; E196 tile map row 8
    .byte $20,$21,$22,$23           ; E19A tile map row 9
    .byte $15,$24,$25,$18           ; E19E tile map row 10
    .byte $0C,$19,$1A,$1B           ; E1A2 tile map row 11
    .byte $AA,$AA,$AA               ; E1A6 attributes
    .byte $0F,$36,$38,$12,$0F,$36,$30,$16,$0F,$27,$19,$18,$0F,$36,$16,$18; E1A9 palette
    .incbin "gfx/anims/32_E16D.chr"         ; E1B9-E418 (608 bytes)
AnimGfx_28:
    ENEMY_GFX 4, 4, 26, $4C, $39, $3C, $09  ; E419 EnemyGfx
    .byte $19,$29                   ; E420 header (animation)
    .byte $00,$00,$00,$00           ; E422 tile map row 0
    .byte $00,$00,$00,$00           ; E426 tile map row 1
    .byte $01,$02,$03,$04           ; E42A tile map row 2
    .byte $05,$06,$07,$08           ; E42E tile map row 3
    .byte $00,$00,$00,$00           ; E432 tile map row 4
    .byte $00,$00,$00,$00           ; E436 tile map row 5
    .byte $09,$0A,$0B,$0C           ; E43A tile map row 6
    .byte $0D,$0D,$0D,$0D           ; E43E tile map row 7
    .byte $0E,$0F,$10,$11           ; E442 tile map row 8
    .byte $0E,$0F,$10,$11           ; E446 tile map row 9
    .byte $12,$13,$14,$15           ; E44A tile map row 10
    .byte $16,$17,$18,$19           ; E44E tile map row 11
    .byte $A0,$A0,$AA               ; E452 attributes
    .byte $0F,$36,$38,$12,$0F,$36,$30,$16,$0F,$27,$19,$18,$0F,$36,$16,$18; E455 palette
    .incbin "gfx/anims/32_E419.chr"         ; E465-E604 (416 bytes)
AnimGfx_29:
    ENEMY_GFX 4, 4, 36, $4C, $39, $3C, $09  ; E605 EnemyGfx
    .byte $19,$29                   ; E60C header (animation)
    .byte $00,$01,$02,$03           ; E60E tile map row 0
    .byte $04,$05,$06,$07           ; E612 tile map row 1
    .byte $08,$09,$0A,$0B           ; E616 tile map row 2
    .byte $08,$0C,$0D,$0E           ; E61A tile map row 3
    .byte $0F,$10,$11,$03           ; E61E tile map row 4
    .byte $12,$13,$14,$15           ; E622 tile map row 5
    .byte $04,$05,$06,$07           ; E626 tile map row 6
    .byte $08,$09,$0A,$0B           ; E62A tile map row 7
    .byte $00,$16,$17,$18           ; E62E tile map row 8
    .byte $19,$1A,$1B,$1C           ; E632 tile map row 9
    .byte $1D,$1E,$1F,$20           ; E636 tile map row 10
    .byte $21,$22,$23,$0E           ; E63A tile map row 11
    .byte $55,$55,$55               ; E63E attributes
    .byte $0F,$36,$38,$12,$0F,$36,$30,$16,$0F,$27,$19,$18,$0F,$36,$16,$18; E641 palette
    .incbin "gfx/anims/32_E605.chr"         ; E651-E890 (576 bytes)
AnimGfx_2A:
    ENEMY_GFX 4, 4, 45, $4C, $39, $3C, $09  ; E891 EnemyGfx
    .byte $19,$29                   ; E898 header (animation)
    .byte $00,$01,$02,$03           ; E89A tile map row 0
    .byte $04,$05,$06,$07           ; E89E tile map row 1
    .byte $08,$09,$0A,$0B           ; E8A2 tile map row 2
    .byte $0C,$0D,$0E,$0C           ; E8A6 tile map row 3
    .byte $0F,$10,$11,$12           ; E8AA tile map row 4
    .byte $13,$14,$15,$16           ; E8AE tile map row 5
    .byte $17,$18,$19,$1A           ; E8B2 tile map row 6
    .byte $0C,$1B,$1C,$1D           ; E8B6 tile map row 7
    .byte $1E,$1F,$20,$21           ; E8BA tile map row 8
    .byte $22,$23,$24,$25           ; E8BE tile map row 9
    .byte $26,$27,$28,$29           ; E8C2 tile map row 10
    .byte $2A,$2B,$2C,$0C           ; E8C6 tile map row 11
    .byte $AA,$AA,$AA               ; E8CA attributes
    .byte $0F,$36,$38,$12,$0F,$36,$30,$16,$0F,$27,$19,$18,$0F,$36,$16,$18; E8CD palette
    .incbin "gfx/anims/32_E891.chr"         ; E8DD-EBAC (720 bytes)
AnimGfx_2B:
    ENEMY_GFX 4, 4, 36, $4C, $39, $3C, $09  ; EBAD EnemyGfx
    .byte $19,$29                   ; EBB4 header (animation)
    .byte $00,$01,$00,$01           ; EBB6 tile map row 0
    .byte $02,$03,$02,$03           ; EBBA tile map row 1
    .byte $04,$05,$04,$05           ; EBBE tile map row 2
    .byte $06,$07,$06,$07           ; EBC2 tile map row 3
    .byte $08,$09,$0A,$0B           ; EBC6 tile map row 4
    .byte $0C,$0D,$0E,$0F           ; EBCA tile map row 5
    .byte $10,$11,$12,$13           ; EBCE tile map row 6
    .byte $14,$15,$16,$15           ; EBD2 tile map row 7
    .byte $17,$18,$19,$1A           ; EBD6 tile map row 8
    .byte $1B,$1C,$1D,$1E           ; EBDA tile map row 9
    .byte $1F,$20,$21,$22           ; EBDE tile map row 10
    .byte $16,$15,$16,$23           ; EBE2 tile map row 11
    .byte $AA,$AA,$AA               ; EBE6 attributes
    .byte $0F,$36,$38,$12,$0F,$36,$30,$16,$0F,$27,$19,$18,$0F,$36,$16,$18; EBE9 palette
    .incbin "gfx/anims/32_EBAD.chr"         ; EBF9-EE38 (576 bytes)
AnimGfx_2C:
    ENEMY_GFX 4, 4, 39, $4C, $39, $3C, $09  ; EE39 EnemyGfx
    .byte $19,$29                   ; EE40 header (animation)
    .byte $00,$00,$00,$00           ; EE42 tile map row 0
    .byte $01,$02,$03,$04           ; EE46 tile map row 1
    .byte $05,$06,$07,$08           ; EE4A tile map row 2
    .byte $00,$00,$00,$00           ; EE4E tile map row 3
    .byte $09,$0A,$0B,$0C           ; EE52 tile map row 4
    .byte $0D,$0E,$0F,$10           ; EE56 tile map row 5
    .byte $11,$12,$13,$14           ; EE5A tile map row 6
    .byte $15,$16,$17,$00           ; EE5E tile map row 7
    .byte $18,$19,$1A,$1B           ; EE62 tile map row 8
    .byte $1C,$1D,$1E,$1F           ; EE66 tile map row 9
    .byte $20,$21,$22,$23           ; EE6A tile map row 10
    .byte $00,$24,$25,$26           ; EE6E tile map row 11
    .byte $AA,$AA,$AA               ; EE72 attributes
    .byte $0F,$36,$38,$12,$0F,$36,$30,$16,$0F,$27,$19,$18,$0F,$36,$16,$18; EE75 palette
    .incbin "gfx/anims/32_EE39.chr"         ; EE85-F0F4 (624 bytes)
AnimGfx_2D:
    ENEMY_GFX 4, 4, 47, $4C, $39, $3C, $09  ; F0F5 EnemyGfx
    .byte $19,$29                   ; F0FC header (animation)
    .byte $00,$01,$02,$03           ; F0FE tile map row 0
    .byte $04,$05,$06,$07           ; F102 tile map row 1
    .byte $08,$09,$0A,$0B           ; F106 tile map row 2
    .byte $0C,$0D,$0E,$0F           ; F10A tile map row 3
    .byte $10,$11,$12,$13           ; F10E tile map row 4
    .byte $14,$15,$16,$17           ; F112 tile map row 5
    .byte $18,$19,$1A,$1B           ; F116 tile map row 6
    .byte $1C,$1D,$1E,$1F           ; F11A tile map row 7
    .byte $20,$01,$21,$22           ; F11E tile map row 8
    .byte $23,$24,$25,$26           ; F122 tile map row 9
    .byte $27,$28,$29,$2A           ; F126 tile map row 10
    .byte $2B,$2C,$2D,$2E           ; F12A tile map row 11
    .byte $AA,$AA,$AA               ; F12E attributes
    .byte $0F,$36,$38,$12,$0F,$36,$30,$16,$0F,$27,$19,$18,$0F,$36,$16,$18; F131 palette
    .incbin "gfx/anims/32_F0F5.chr"         ; F141-F430 (752 bytes)
AnimGfx_2E:
    ENEMY_GFX 4, 4, 19, $4C, $39, $3C, $09  ; F431 EnemyGfx
    .byte $19,$29                   ; F438 header (animation)
    .byte $00,$01,$02,$03           ; F43A tile map row 0
    .byte $01,$01,$04,$05           ; F43E tile map row 1
    .byte $01,$01,$01,$01           ; F442 tile map row 2
    .byte $01,$00,$01,$01           ; F446 tile map row 3
    .byte $00,$01,$06,$07           ; F44A tile map row 4
    .byte $01,$00,$08,$09           ; F44E tile map row 5
    .byte $0A,$07,$01,$01           ; F452 tile map row 6
    .byte $08,$0B,$01,$00           ; F456 tile map row 7
    .byte $0C,$0D,$01,$0E           ; F45A tile map row 8
    .byte $0F,$10,$01,$01           ; F45E tile map row 9
    .byte $01,$0E,$0C,$11           ; F462 tile map row 10
    .byte $0E,$01,$12,$10           ; F466 tile map row 11
    .byte $15,$55,$55               ; F46A attributes
    .byte $0F,$36,$38,$12,$0F,$36,$30,$16,$0F,$27,$19,$18,$0F,$36,$16,$18; F46D palette
    .incbin "gfx/anims/32_F431.chr"         ; F47D-F5AC (304 bytes)
AnimGfx_2F:
    ENEMY_GFX 4, 4, 39, $4C, $39, $3C, $09  ; F5AD EnemyGfx
    .byte $19,$29                   ; F5B4 header (animation)
    .byte $00,$00,$00,$00           ; F5B6 tile map row 0
    .byte $00,$01,$02,$00           ; F5BA tile map row 1
    .byte $00,$03,$04,$00           ; F5BE tile map row 2
    .byte $00,$05,$06,$00           ; F5C2 tile map row 3
    .byte $07,$08,$09,$0A           ; F5C6 tile map row 4
    .byte $0B,$0C,$0D,$0E           ; F5CA tile map row 5
    .byte $0F,$10,$11,$12           ; F5CE tile map row 6
    .byte $13,$14,$15,$16           ; F5D2 tile map row 7
    .byte $17,$18,$19,$1A           ; F5D6 tile map row 8
    .byte $1B,$1C,$1D,$1E           ; F5DA tile map row 9
    .byte $1F,$20,$21,$22           ; F5DE tile map row 10
    .byte $23,$24,$25,$26           ; F5E2 tile map row 11
    .byte $00,$00,$00               ; F5E6 attributes
    .byte $0F,$36,$38,$12,$0F,$36,$30,$16,$0F,$27,$19,$18,$0F,$36,$16,$18; F5E9 palette
    .incbin "gfx/anims/32_F5AD.chr"         ; F5F9-F868 (624 bytes)
AnimGfx_30:
    ENEMY_GFX 4, 4, 30, $4C, $39, $3C, $09  ; F869 EnemyGfx
    .byte $19,$29                   ; F870 header (animation)
    .byte $00,$01,$02,$03           ; F872 tile map row 0
    .byte $04,$05,$06,$07           ; F876 tile map row 1
    .byte $08,$09,$0A,$0B           ; F87A tile map row 2
    .byte $0C,$0D,$0E,$0F           ; F87E tile map row 3
    .byte $10,$11,$12,$10           ; F882 tile map row 4
    .byte $13,$14,$15,$16           ; F886 tile map row 5
    .byte $17,$18,$19,$1A           ; F88A tile map row 6
    .byte $10,$1B,$1C,$1D           ; F88E tile map row 7
    .byte $00,$01,$02,$03           ; F892 tile map row 8
    .byte $04,$05,$06,$07           ; F896 tile map row 9
    .byte $08,$09,$0A,$0B           ; F89A tile map row 10
    .byte $0C,$0D,$0E,$0F           ; F89E tile map row 11
    .byte $00,$00,$00               ; F8A2 attributes
    .byte $0F,$36,$38,$12,$0F,$36,$30,$16,$0F,$27,$19,$18,$0F,$36,$16,$18; F8A5 palette
    .incbin "gfx/anims/32_F869.chr"         ; F8B5-FA94 (480 bytes)
AnimGfx_31:
    ENEMY_GFX 4, 4, 28, $4C, $39, $3C, $09  ; FA95 EnemyGfx
    .byte $19,$29                   ; FA9C header (animation)
    .byte $00,$01,$02,$03           ; FA9E tile map row 0
    .byte $04,$05,$06,$07           ; FAA2 tile map row 1
    .byte $08,$09,$0A,$0B           ; FAA6 tile map row 2
    .byte $0C,$0D,$0E,$0F           ; FAAA tile map row 3
    .byte $10,$11,$12,$10           ; FAAE tile map row 4
    .byte $13,$14,$15,$16           ; FAB2 tile map row 5
    .byte $17,$09,$0A,$18           ; FAB6 tile map row 6
    .byte $10,$19,$1A,$1B           ; FABA tile map row 7
    .byte $00,$01,$02,$03           ; FABE tile map row 8
    .byte $04,$05,$06,$07           ; FAC2 tile map row 9
    .byte $08,$09,$0A,$0B           ; FAC6 tile map row 10
    .byte $0C,$0D,$0E,$0F           ; FACA tile map row 11
    .byte $00,$00,$00               ; FACE attributes
    .byte $0F,$36,$38,$12,$0F,$36,$30,$16,$0F,$27,$19,$18,$0F,$36,$16,$18; FAD1 palette
    .incbin "gfx/anims/32_FA95.chr"         ; FAE1-FCA0 (448 bytes)
    .byte $FF,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00; FCA1
; free space: $FCB1-$FFAF (767 bytes of $00, the linker fills up to the fixed tail)

; ---- fixed from $FFB0 on (segment BANK32_FIXED, placed by src/ff7.cfg): reset code, boot stub, vectors
.segment "BANK32_FIXED"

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
