; Bank 01  (file offset $008010)
; first written by tools/make_src.py (code/data split by tools/trace_code.py, data layouts by tools/src_data.py);
; edited by hand since. Address comments are where a line was in the original ROM
.include "ram.inc"
.export AnimTileData, D8004_B01, MapObjectListsPtr, MapRecordsPtr, UploadMap
.segment "BANK01"

MapObjectListsPtr:
    .word MapObjectLists                                            ; 8000
MapRecordsPtr:
    .word MapRecords                                                ; 8002
D8004_B01:
    .word D8004_B01_00, AnimScriptPtrs                                     ; 8004
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$40,$40,$14,$80           ; 8008
MapRecords:
    .byte $36,$36,$00,$80,$80,$06,$00,$00; 8014 map 00: header bank 36 idx 0, CHR bank 36 idx 0, room 00 ...
    .byte $10,$10,$00,$80,$80,$06,$00,$00; 801C map 01: header bank 10 idx 0, CHR bank 10 idx 0, room 00 ...
    .byte $50,$50,$00,$80,$80,$06,$00,$00; 8024 map 02: header bank 10 idx 1, CHR bank 10 idx 1, room 00 ...
    .byte $90,$90,$00,$80,$80,$06,$00,$00; 802C map 03: header bank 10 idx 2, CHR bank 10 idx 2, room 00 ...
    .byte $D0,$D0,$00,$80,$80,$06,$00,$00; 8034 map 04: header bank 10 idx 3, CHR bank 10 idx 3, room 00 ...
    .byte $11,$11,$00,$80,$80,$06,$00,$00; 803C map 05: header bank 11 idx 0, CHR bank 11 idx 0, room 00 ...
    .byte $51,$51,$00,$80,$80,$06,$00,$00; 8044 map 06: header bank 11 idx 1, CHR bank 11 idx 1, room 00 ...
    .byte $91,$91,$00,$80,$80,$06,$00,$00; 804C map 07: header bank 11 idx 2, CHR bank 11 idx 2, room 00 ...
    .byte $D1,$D1,$00,$80,$80,$06,$00,$00; 8054 map 08: header bank 11 idx 3, CHR bank 11 idx 3, room 00 ...
    .byte $12,$12,$00,$80,$80,$06,$00,$00; 805C map 09: header bank 12 idx 0, CHR bank 12 idx 0, room 00 ...
    .byte $52,$52,$00,$80,$80,$06,$00,$00; 8064 map 0A: header bank 12 idx 1, CHR bank 12 idx 1, room 00 ...
    .byte $92,$92,$00,$80,$80,$06,$00,$00; 806C map 0B: header bank 12 idx 2, CHR bank 12 idx 2, room 00 ...
    .byte $13,$13,$00,$80,$80,$06,$00,$00; 8074 map 0C: header bank 13 idx 0, CHR bank 13 idx 0, room 00 ...
    .byte $53,$53,$00,$80,$80,$06,$00,$00; 807C map 0D: header bank 13 idx 1, CHR bank 13 idx 1, room 00 ...
    .byte $D2,$D2,$00,$80,$80,$06,$00,$00; 8084 map 0E: header bank 12 idx 3, CHR bank 12 idx 3, room 00 ...
    .byte $93,$93,$00,$80,$80,$06,$00,$00; 808C map 0F: header bank 13 idx 2, CHR bank 13 idx 2, room 00 ...
    .byte $14,$14,$00,$80,$80,$06,$00,$00; 8094 map 10: header bank 14 idx 0, CHR bank 14 idx 0, room 00 ...
    .byte $D3,$D3,$00,$80,$80,$06,$00,$00; 809C map 11: header bank 13 idx 3, CHR bank 13 idx 3, room 00 ...
    .byte $54,$54,$00,$80,$80,$06,$00,$00; 80A4 map 12: header bank 14 idx 1, CHR bank 14 idx 1, room 00 ...
    .byte $94,$94,$00,$80,$80,$06,$00,$00; 80AC map 13: header bank 14 idx 2, CHR bank 14 idx 2, room 00 ...
    .byte $15,$15,$00,$80,$80,$06,$00,$00; 80B4 map 14: header bank 15 idx 0, CHR bank 15 idx 0, room 00 ...
    .byte $55,$55,$00,$80,$80,$06,$00,$00; 80BC map 15: header bank 15 idx 1, CHR bank 15 idx 1, room 00 ...
    .byte $95,$95,$00,$80,$80,$06,$00,$00; 80C4 map 16: header bank 15 idx 2, CHR bank 15 idx 2, room 00 ...
    .byte $D5,$D5,$00,$80,$80,$06,$00,$00; 80CC map 17: header bank 15 idx 3, CHR bank 15 idx 3, room 00 ...
    .byte $16,$16,$00,$80,$80,$06,$00,$00; 80D4 map 18: header bank 16 idx 0, CHR bank 16 idx 0, room 00 ...
    .byte $56,$56,$00,$80,$80,$06,$00,$00; 80DC map 19: header bank 16 idx 1, CHR bank 16 idx 1, room 00 ...
    .byte $96,$96,$00,$80,$80,$06,$00,$00; 80E4 map 1A: header bank 16 idx 2, CHR bank 16 idx 2, room 00 ...
    .byte $17,$17,$00,$80,$80,$06,$00,$00; 80EC map 1B: header bank 17 idx 0, CHR bank 17 idx 0, room 00 ...
    .byte $D4,$D4,$00,$80,$80,$06,$00,$00; 80F4 map 1C: header bank 14 idx 3, CHR bank 14 idx 3, room 00 ...
    .byte $57,$57,$00,$80,$80,$06,$00,$00; 80FC map 1D: header bank 17 idx 1, CHR bank 17 idx 1, room 00 ...
    .byte $97,$97,$00,$80,$80,$06,$00,$00; 8104 map 1E: header bank 17 idx 2, CHR bank 17 idx 2, room 00 ...
    .byte $D7,$D7,$00,$80,$80,$06,$00,$00; 810C map 1F: header bank 17 idx 3, CHR bank 17 idx 3, room 00 ...
    .byte $18,$18,$00,$80,$80,$06,$00,$00; 8114 map 20: header bank 18 idx 0, CHR bank 18 idx 0, room 00 ...
    .byte $58,$58,$00,$80,$80,$06,$00,$00; 811C map 21: header bank 18 idx 1, CHR bank 18 idx 1, room 00 ...
    .byte $98,$98,$00,$80,$80,$06,$00,$00; 8124 map 22: header bank 18 idx 2, CHR bank 18 idx 2, room 00 ...
    .byte $D8,$D8,$00,$80,$80,$06,$00,$00; 812C map 23: header bank 18 idx 3, CHR bank 18 idx 3, room 00 ...
    .byte $19,$19,$00,$80,$80,$06,$00,$00; 8134 map 24: header bank 19 idx 0, CHR bank 19 idx 0, room 00 ...
    .byte $59,$59,$00,$80,$80,$06,$00,$00; 813C map 25: header bank 19 idx 1, CHR bank 19 idx 1, room 00 ...
    .byte $99,$99,$00,$80,$80,$06,$00,$00; 8144 map 26: header bank 19 idx 2, CHR bank 19 idx 2, room 00 ...
    .byte $D9,$D9,$00,$80,$80,$06,$00,$00; 814C map 27: header bank 19 idx 3, CHR bank 19 idx 3, room 00 ...
    .byte $1A,$1A,$00,$80,$80,$06,$00,$00; 8154 map 28: header bank 1A idx 0, CHR bank 1A idx 0, room 00 ...
    .byte $5A,$5A,$00,$80,$80,$06,$00,$00; 815C map 29: header bank 1A idx 1, CHR bank 1A idx 1, room 00 ...
    .byte $9A,$9A,$00,$80,$80,$06,$00,$00; 8164 map 2A: header bank 1A idx 2, CHR bank 1A idx 2, room 00 ...
    .byte $DA,$DA,$00,$80,$80,$06,$00,$00; 816C map 2B: header bank 1A idx 3, CHR bank 1A idx 3, room 00 ...
    .byte $1B,$1B,$00,$80,$80,$06,$00,$00; 8174 map 2C: header bank 1B idx 0, CHR bank 1B idx 0, room 00 ...
    .byte $5B,$5B,$00,$80,$80,$06,$00,$00; 817C map 2D: header bank 1B idx 1, CHR bank 1B idx 1, room 00 ...
    .byte $9B,$9B,$00,$80,$80,$06,$00,$00; 8184 map 2E: header bank 1B idx 2, CHR bank 1B idx 2, room 00 ...
    .byte $1C,$1C,$00,$80,$80,$06,$00,$00; 818C map 2F: header bank 1C idx 0, CHR bank 1C idx 0, room 00 ...
    .byte $5C,$5C,$00,$80,$80,$06,$00,$00; 8194 map 30: header bank 1C idx 1, CHR bank 1C idx 1, room 00 ...
    .byte $9C,$9C,$00,$80,$80,$06,$00,$00; 819C map 31: header bank 1C idx 2, CHR bank 1C idx 2, room 00 ...
    .byte $DC,$DC,$00,$80,$80,$06,$00,$00; 81A4 map 32: header bank 1C idx 3, CHR bank 1C idx 3, room 00 ...
    .byte $1D,$1D,$00,$80,$80,$06,$00,$00; 81AC map 33: header bank 1D idx 0, CHR bank 1D idx 0, room 00 ...
    .byte $5D,$5D,$00,$80,$80,$06,$00,$00; 81B4 map 34: header bank 1D idx 1, CHR bank 1D idx 1, room 00 ...
    .byte $9D,$9D,$00,$80,$80,$06,$00,$00; 81BC map 35: header bank 1D idx 2, CHR bank 1D idx 2, room 00 ...
    .byte $DB,$DB,$00,$80,$80,$06,$00,$00; 81C4 map 36: header bank 1B idx 3, CHR bank 1B idx 3, room 00 ...
    .byte $1E,$1E,$00,$80,$80,$06,$00,$00; 81CC map 37: header bank 1E idx 0, CHR bank 1E idx 0, room 00 ...
    .byte $5E,$5E,$00,$80,$80,$06,$00,$00; 81D4 map 38: header bank 1E idx 1, CHR bank 1E idx 1, room 00 ...
    .byte $9E,$9E,$00,$80,$80,$06,$00,$00; 81DC map 39: header bank 1E idx 2, CHR bank 1E idx 2, room 00 ...
    .byte $DE,$DE,$00,$80,$80,$06,$00,$00; 81E4 map 3A: header bank 1E idx 3, CHR bank 1E idx 3, room 00 ...
    .byte $1F,$1F,$00,$80,$80,$06,$00,$00; 81EC map 3B: header bank 1F idx 0, CHR bank 1F idx 0, room 00 ...
    .byte $5F,$5F,$00,$80,$80,$06,$00,$00; 81F4 map 3C: header bank 1F idx 1, CHR bank 1F idx 1, room 00 ...
    .byte $DD,$DD,$00,$80,$80,$06,$00,$00; 81FC map 3D: header bank 1D idx 3, CHR bank 1D idx 3, room 00 ...
    .byte $9F,$9F,$00,$80,$80,$06,$00,$00; 8204 map 3E: header bank 1F idx 2, CHR bank 1F idx 2, room 00 ...
    .byte $20,$20,$00,$80,$80,$06,$00,$00; 820C map 3F: header bank 20 idx 0, CHR bank 20 idx 0, room 00 ...
    .byte $60,$60,$00,$80,$80,$06,$00,$00; 8214 map 40: header bank 20 idx 1, CHR bank 20 idx 1, room 00 ...
    .byte $A0,$A0,$00,$80,$80,$06,$00,$00; 821C map 41: header bank 20 idx 2, CHR bank 20 idx 2, room 00 ...
    .byte $21,$21,$00,$80,$80,$06,$00,$00; 8224 map 42: header bank 21 idx 0, CHR bank 21 idx 0, room 00 ...
    .byte $DF,$DF,$00,$80,$80,$06,$00,$00; 822C map 43: header bank 1F idx 3, CHR bank 1F idx 3, room 00 ...
    .byte $E0,$E0,$00,$80,$80,$06,$00,$00; 8234 map 44: header bank 20 idx 3, CHR bank 20 idx 3, room 00 ...
    .byte $61,$61,$00,$80,$80,$06,$00,$00; 823C map 45: header bank 21 idx 1, CHR bank 21 idx 1, room 00 ...
    .byte $22,$22,$00,$80,$80,$06,$00,$00; 8244 map 46: header bank 22 idx 0, CHR bank 22 idx 0, room 00 ...
    .byte $62,$62,$00,$80,$80,$06,$00,$00; 824C map 47: header bank 22 idx 1, CHR bank 22 idx 1, room 00 ...
    .byte $A2,$A2,$00,$80,$80,$06,$00,$00; 8254 map 48: header bank 22 idx 2, CHR bank 22 idx 2, room 00 ...
    .byte $23,$23,$00,$80,$80,$06,$00,$00; 825C map 49: header bank 23 idx 0, CHR bank 23 idx 0, room 00 ...
    .byte $E2,$E2,$00,$80,$80,$06,$00,$00; 8264 map 4A: header bank 22 idx 3, CHR bank 22 idx 3, room 00 ...
    .byte $63,$63,$00,$80,$80,$06,$00,$00; 826C map 4B: header bank 23 idx 1, CHR bank 23 idx 1, room 00 ...
    .byte $A3,$A3,$00,$80,$80,$06,$00,$00; 8274 map 4C: header bank 23 idx 2, CHR bank 23 idx 2, room 00 ...
    .byte $A1,$A1,$00,$80,$80,$06,$00,$00; 827C map 4D: header bank 21 idx 2, CHR bank 21 idx 2, room 00 ...
    .byte $E3,$E3,$00,$80,$80,$06,$00,$00; 8284 map 4E: header bank 23 idx 3, CHR bank 23 idx 3, room 00 ...
    .byte $24,$24,$00,$80,$80,$06,$00,$00; 828C map 4F: header bank 24 idx 0, CHR bank 24 idx 0, room 00 ...
    .byte $64,$64,$00,$80,$80,$06,$00,$00; 8294 map 50: header bank 24 idx 1, CHR bank 24 idx 1, room 00 ...
    .byte $A4,$A4,$00,$80,$80,$06,$00,$00; 829C map 51: header bank 24 idx 2, CHR bank 24 idx 2, room 00 ...
    .byte $E4,$E4,$00,$80,$80,$06,$00,$00; 82A4 map 52: header bank 24 idx 3, CHR bank 24 idx 3, room 00 ...
    .byte $25,$25,$00,$80,$80,$06,$00,$00; 82AC map 53: header bank 25 idx 0, CHR bank 25 idx 0, room 00 ...
    .byte $65,$65,$00,$80,$80,$06,$00,$00; 82B4 map 54: header bank 25 idx 1, CHR bank 25 idx 1, room 00 ...
    .byte $A5,$A5,$00,$80,$80,$06,$00,$00; 82BC map 55: header bank 25 idx 2, CHR bank 25 idx 2, room 00 ...
    .byte $E5,$E5,$00,$80,$80,$06,$00,$00; 82C4 map 56: header bank 25 idx 3, CHR bank 25 idx 3, room 00 ...
    .byte $26,$26,$00,$80,$80,$06,$00,$00; 82CC map 57: header bank 26 idx 0, CHR bank 26 idx 0, room 00 ...
    .byte $66,$66,$00,$80,$80,$06,$00,$00; 82D4 map 58: header bank 26 idx 1, CHR bank 26 idx 1, room 00 ...
    .byte $A6,$A6,$00,$80,$80,$06,$00,$00; 82DC map 59: header bank 26 idx 2, CHR bank 26 idx 2, room 00 ...
    .byte $E6,$E6,$00,$80,$80,$06,$00,$00; 82E4 map 5A: header bank 26 idx 3, CHR bank 26 idx 3, room 00 ...
    .byte $27,$67,$00,$80,$80,$06,$00,$00; 82EC map 5B: header bank 27 idx 0, CHR bank 27 idx 1, room 00 ...
    .byte $27,$67,$01,$80,$80,$06,$00,$00; 82F4 map 5C: header bank 27 idx 0, CHR bank 27 idx 1, room 01 ...
    .byte $27,$67,$02,$80,$80,$06,$00,$00; 82FC map 5D: header bank 27 idx 0, CHR bank 27 idx 1, room 02 ...
    .byte $27,$67,$03,$80,$80,$06,$00,$00; 8304 map 5E: header bank 27 idx 0, CHR bank 27 idx 1, room 03 ...
    .byte $27,$67,$04,$80,$80,$06,$00,$00; 830C map 5F: header bank 27 idx 0, CHR bank 27 idx 1, room 04 ...
    .byte $27,$67,$05,$80,$80,$06,$00,$00; 8314 map 60: header bank 27 idx 0, CHR bank 27 idx 1, room 05 ...
    .byte $A7,$E7,$00,$80,$80,$06,$00,$00; 831C map 61: header bank 27 idx 2, CHR bank 27 idx 3, room 00 ...
    .byte $A7,$E7,$01,$80,$80,$06,$00,$00; 8324 map 62: header bank 27 idx 2, CHR bank 27 idx 3, room 01 ...
    .byte $A7,$E7,$02,$80,$80,$06,$00,$00; 832C map 63: header bank 27 idx 2, CHR bank 27 idx 3, room 02 ...
    .byte $A7,$E7,$03,$80,$80,$06,$00,$00; 8334 map 64: header bank 27 idx 2, CHR bank 27 idx 3, room 03 ...
    .byte $A7,$E7,$04,$80,$80,$06,$00,$00; 833C map 65: header bank 27 idx 2, CHR bank 27 idx 3, room 04 ...
    .byte $A7,$E7,$05,$80,$80,$06,$00,$00; 8344 map 66: header bank 27 idx 2, CHR bank 27 idx 3, room 05 ...
    .byte $28,$68,$00,$80,$80,$06,$00,$00; 834C map 67: header bank 28 idx 0, CHR bank 28 idx 1, room 00 ...
    .byte $28,$68,$01,$80,$80,$06,$00,$00; 8354 map 68: header bank 28 idx 0, CHR bank 28 idx 1, room 01 ...
    .byte $28,$68,$02,$80,$80,$06,$00,$00; 835C map 69: header bank 28 idx 0, CHR bank 28 idx 1, room 02 ...
    .byte $28,$68,$03,$80,$80,$06,$00,$00; 8364 map 6A: header bank 28 idx 0, CHR bank 28 idx 1, room 03 ...
    .byte $A8,$E8,$00,$80,$80,$06,$00,$00; 836C map 6B: header bank 28 idx 2, CHR bank 28 idx 3, room 00 ...
    .byte $A8,$E8,$01,$80,$80,$06,$00,$00; 8374 map 6C: header bank 28 idx 2, CHR bank 28 idx 3, room 01 ...
    .byte $A8,$E8,$02,$80,$80,$06,$00,$00; 837C map 6D: header bank 28 idx 2, CHR bank 28 idx 3, room 02 ...
    .byte $29,$69,$00,$80,$80,$06,$00,$00; 8384 map 6E: header bank 29 idx 0, CHR bank 29 idx 1, room 00 ...
    .byte $29,$69,$01,$80,$80,$06,$00,$00; 838C map 6F: header bank 29 idx 0, CHR bank 29 idx 1, room 01 ...
    .byte $29,$69,$02,$80,$80,$06,$00,$00; 8394 map 70: header bank 29 idx 0, CHR bank 29 idx 1, room 02 ...
    .byte $29,$69,$03,$80,$80,$06,$00,$00; 839C map 71: header bank 29 idx 0, CHR bank 29 idx 1, room 03 ...
    .byte $29,$69,$04,$80,$80,$06,$00,$00; 83A4 map 72: header bank 29 idx 0, CHR bank 29 idx 1, room 04 ...
    .byte $29,$69,$05,$80,$80,$06,$00,$00; 83AC map 73: header bank 29 idx 0, CHR bank 29 idx 1, room 05 ...
    .byte $A9,$E9,$00,$80,$80,$06,$00,$00; 83B4 map 74: header bank 29 idx 2, CHR bank 29 idx 3, room 00 ...
    .byte $A9,$E9,$01,$80,$80,$06,$00,$00; 83BC map 75: header bank 29 idx 2, CHR bank 29 idx 3, room 01 ...
    .byte $2A,$6A,$00,$80,$80,$06,$00,$00; 83C4 map 76: header bank 2A idx 0, CHR bank 2A idx 1, room 00 ...
    .byte $2A,$6A,$01,$80,$80,$06,$00,$00; 83CC map 77: header bank 2A idx 0, CHR bank 2A idx 1, room 01 ...
    .byte $2A,$6A,$02,$80,$80,$06,$00,$00; 83D4 map 78: header bank 2A idx 0, CHR bank 2A idx 1, room 02 ...
    .byte $AA,$EA,$00,$80,$80,$06,$00,$00; 83DC map 79: header bank 2A idx 2, CHR bank 2A idx 3, room 00 ...
    .byte $AA,$EA,$01,$80,$80,$06,$00,$00; 83E4 map 7A: header bank 2A idx 2, CHR bank 2A idx 3, room 01 ...
    .byte $AA,$EA,$02,$80,$80,$06,$00,$00; 83EC map 7B: header bank 2A idx 2, CHR bank 2A idx 3, room 02 ...
    .byte $AA,$EA,$03,$80,$80,$06,$00,$00; 83F4 map 7C: header bank 2A idx 2, CHR bank 2A idx 3, room 03 ...
    .byte $AA,$EA,$04,$80,$80,$06,$00,$00; 83FC map 7D: header bank 2A idx 2, CHR bank 2A idx 3, room 04 ...
    .byte $2B,$6B,$00,$80,$80,$06,$00,$00; 8404 map 7E: header bank 2B idx 0, CHR bank 2B idx 1, room 00 ...
    .byte $2B,$6B,$01,$80,$80,$06,$00,$00; 840C map 7F: header bank 2B idx 0, CHR bank 2B idx 1, room 01 ...
    .byte $2B,$6B,$02,$80,$80,$06,$00,$00; 8414 map 80: header bank 2B idx 0, CHR bank 2B idx 1, room 02 ...
    .byte $2B,$6B,$03,$80,$80,$06,$00,$00; 841C map 81: header bank 2B idx 0, CHR bank 2B idx 1, room 03 ...
    .byte $AB,$EB,$00,$80,$80,$06,$00,$00; 8424 map 82: header bank 2B idx 2, CHR bank 2B idx 3, room 00 ...
    .byte $AB,$EB,$01,$80,$80,$06,$00,$00; 842C map 83: header bank 2B idx 2, CHR bank 2B idx 3, room 01 ...
    .byte $AB,$EB,$02,$80,$80,$06,$00,$00; 8434 map 84: header bank 2B idx 2, CHR bank 2B idx 3, room 02 ...
    .byte $AB,$EB,$03,$80,$80,$06,$00,$00; 843C map 85: header bank 2B idx 2, CHR bank 2B idx 3, room 03 ...
    .byte $2C,$E1,$00,$80,$80,$06,$00,$00; 8444 map 86: header bank 2C idx 0, CHR bank 21 idx 3, room 00 ...
    .byte $2C,$E1,$01,$80,$80,$06,$00,$00; 844C map 87: header bank 2C idx 0, CHR bank 21 idx 3, room 01 ...
    .byte $6C,$AC,$00,$80,$80,$06,$00,$00; 8454 map 88: header bank 2C idx 1, CHR bank 2C idx 2, room 00 ...
    .byte $6C,$AC,$01,$80,$80,$06,$00,$00; 845C map 89: header bank 2C idx 1, CHR bank 2C idx 2, room 01 ...
    .byte $6C,$AC,$02,$80,$80,$06,$00,$00; 8464 map 8A: header bank 2C idx 1, CHR bank 2C idx 2, room 02 ...
    .byte $6C,$AC,$03,$80,$80,$06,$00,$00; 846C map 8B: header bank 2C idx 1, CHR bank 2C idx 2, room 03 ...
    .byte $6C,$AC,$04,$80,$80,$06,$00,$00; 8474 map 8C: header bank 2C idx 1, CHR bank 2C idx 2, room 04 ...
    .byte $EC,$2D,$00,$80,$80,$06,$00,$00; 847C map 8D: header bank 2C idx 3, CHR bank 2D idx 0, room 00 ...
    .byte $EC,$2D,$01,$80,$80,$06,$00,$00; 8484 map 8E: header bank 2C idx 3, CHR bank 2D idx 0, room 01 ...
    .byte $EC,$2D,$02,$80,$80,$06,$00,$00; 848C map 8F: header bank 2C idx 3, CHR bank 2D idx 0, room 02 ...
    .byte $EC,$2D,$03,$80,$80,$06,$00,$00; 8494 map 90: header bank 2C idx 3, CHR bank 2D idx 0, room 03 ...
    .byte $6D,$AD,$00,$80,$80,$06,$00,$00; 849C map 91: header bank 2D idx 1, CHR bank 2D idx 2, room 00 ...
    .byte $6D,$AD,$01,$80,$80,$06,$00,$00; 84A4 map 92: header bank 2D idx 1, CHR bank 2D idx 2, room 01 ...
    .byte $6D,$AD,$02,$80,$80,$06,$00,$00; 84AC map 93: header bank 2D idx 1, CHR bank 2D idx 2, room 02 ...
    .byte $6D,$AD,$03,$80,$80,$06,$00,$00; 84B4 map 94: header bank 2D idx 1, CHR bank 2D idx 2, room 03 ...
    .byte $6D,$AD,$04,$80,$80,$06,$00,$00; 84BC map 95: header bank 2D idx 1, CHR bank 2D idx 2, room 04 ...
    .byte $6D,$AD,$05,$80,$80,$06,$00,$00; 84C4 map 96: header bank 2D idx 1, CHR bank 2D idx 2, room 05 ...
    .byte $6D,$AD,$06,$80,$80,$06,$00,$00; 84CC map 97: header bank 2D idx 1, CHR bank 2D idx 2, room 06 ...
    .byte $ED,$2E,$00,$80,$80,$06,$00,$00; 84D4 map 98: header bank 2D idx 3, CHR bank 2E idx 0, room 00 ...
    .byte $ED,$2E,$01,$80,$80,$06,$00,$00; 84DC map 99: header bank 2D idx 3, CHR bank 2E idx 0, room 01 ...
    .byte $ED,$2E,$02,$80,$80,$06,$00,$00; 84E4 map 9A: header bank 2D idx 3, CHR bank 2E idx 0, room 02 ...
    .byte $ED,$2E,$03,$80,$80,$06,$00,$00; 84EC map 9B: header bank 2D idx 3, CHR bank 2E idx 0, room 03 ...
    .byte $ED,$2E,$04,$80,$80,$06,$00,$00; 84F4 map 9C: header bank 2D idx 3, CHR bank 2E idx 0, room 04 ...
    .byte $ED,$2E,$05,$80,$80,$06,$00,$00; 84FC map 9D: header bank 2D idx 3, CHR bank 2E idx 0, room 05 ...
    .byte $6E,$AE,$00,$80,$80,$06,$00,$00; 8504 map 9E: header bank 2E idx 1, CHR bank 2E idx 2, room 00 ...
    .byte $6E,$AE,$01,$80,$80,$06,$00,$00; 850C map 9F: header bank 2E idx 1, CHR bank 2E idx 2, room 01 ...
    .byte $6E,$AE,$02,$80,$80,$06,$00,$00; 8514 map A0: header bank 2E idx 1, CHR bank 2E idx 2, room 02 ...
    .byte $6E,$AE,$03,$80,$80,$06,$00,$00; 851C map A1: header bank 2E idx 1, CHR bank 2E idx 2, room 03 ...
    .byte $6E,$AE,$04,$80,$80,$06,$00,$00; 8524 map A2: header bank 2E idx 1, CHR bank 2E idx 2, room 04 ...
    .byte $6E,$AE,$05,$80,$80,$06,$00,$00; 852C map A3: header bank 2E idx 1, CHR bank 2E idx 2, room 05 ...
    .byte $EE,$EE,$00,$80,$80,$06,$00,$00; 8534 map A4: header bank 2E idx 3, CHR bank 2E idx 3, room 00 ...
    .byte $2F,$2F,$00,$80,$80,$06,$00,$00; 853C map A5: header bank 2F idx 0, CHR bank 2F idx 0, room 00 ...
MapObjectLists:
    .word MapObjects_00, MapObjects_01, MapObjects_02, MapObjects_03; 8544
    .word MapObjects_04, MapObjects_05, MapObjects_06, MapObjects_07; 854C
    .word MapObjects_08, MapObjects_09, MapObjects_0A, MapObjects_0B; 8554
    .word MapObjects_0C, MapObjects_0D, MapObjects_0E, MapObjects_0F; 855C
    .word MapObjects_10, MapObjects_11, MapObjects_12, MapObjects_13; 8564
    .word MapObjects_14, MapObjects_15, MapObjects_16, MapObjects_17; 856C
    .word MapObjects_18, MapObjects_19, MapObjects_1A, MapObjects_1B; 8574
    .word MapObjects_1C, MapObjects_1D, MapObjects_1E, MapObjects_1F; 857C
    .word MapObjects_20, MapObjects_21, MapObjects_22, MapObjects_23; 8584
    .word MapObjects_24, MapObjects_25, MapObjects_26, MapObjects_27; 858C
    .word MapObjects_28, MapObjects_29, MapObjects_2A, MapObjects_2B; 8594
    .word MapObjects_2C, MapObjects_2D, MapObjects_2E, MapObjects_2F; 859C
    .word MapObjects_30, MapObjects_31, MapObjects_32, MapObjects_33; 85A4
    .word MapObjects_34, MapObjects_35, MapObjects_36, MapObjects_37; 85AC
    .word MapObjects_38, MapObjects_39, MapObjects_3A, MapObjects_3B; 85B4
    .word MapObjects_3C, MapObjects_3D, MapObjects_3E, MapObjects_3F; 85BC
    .word MapObjects_40, MapObjects_41, MapObjects_42, MapObjects_43; 85C4
    .word MapObjects_44, MapObjects_45, MapObjects_46, MapObjects_47; 85CC
    .word MapObjects_48, MapObjects_49, MapObjects_4A, MapObjects_4B; 85D4
    .word MapObjects_4C, MapObjects_4D, MapObjects_4E, MapObjects_4F; 85DC
    .word MapObjects_50, MapObjects_51, MapObjects_52, MapObjects_53; 85E4
    .word MapObjects_54, MapObjects_55, MapObjects_56, MapObjects_57; 85EC
    .word MapObjects_58, MapObjects_59, MapObjects_5A, MapObjects_5B; 85F4
    .word MapObjects_5C, MapObjects_5D, MapObjects_5E, MapObjects_5F; 85FC
    .word MapObjects_60, MapObjects_61, MapObjects_62, MapObjects_63; 8604
    .word MapObjects_64, MapObjects_65, MapObjects_66, MapObjects_67; 860C
    .word MapObjects_68, MapObjects_69, MapObjects_6A, MapObjects_6B; 8614
    .word MapObjects_6C, MapObjects_6D, MapObjects_6E, MapObjects_6F; 861C
    .word MapObjects_70, MapObjects_71, MapObjects_72, MapObjects_73; 8624
    .word MapObjects_74, MapObjects_75, MapObjects_76, MapObjects_77; 862C
    .word MapObjects_78, MapObjects_79, MapObjects_7A, MapObjects_7B; 8634
    .word MapObjects_7C, MapObjects_7D, MapObjects_7E, MapObjects_7F; 863C
    .word MapObjects_80, MapObjects_81, MapObjects_82, MapObjects_83; 8644
    .word MapObjects_84, MapObjects_85, MapObjects_86, MapObjects_87; 864C
    .word MapObjects_88, MapObjects_89, MapObjects_8A, MapObjects_8B; 8654
    .word MapObjects_8C, MapObjects_8D, MapObjects_8E, MapObjects_8F; 865C
    .word MapObjects_90, MapObjects_91, MapObjects_92, MapObjects_93; 8664
    .word MapObjects_94, MapObjects_95, MapObjects_96, MapObjects_97; 866C
    .word MapObjects_98, MapObjects_99, MapObjects_9A, MapObjects_9B; 8674
    .word MapObjects_9C, MapObjects_9D, MapObjects_9E, MapObjects_9F; 867C
    .word MapObjects_A0, MapObjects_A1, MapObjects_A2, MapObjectLists_A3+1      ; 8684
    .word MapObjects_A4, MapObjects_A5                              ; 868C
    .byte $0A,$A7,$0B,$A7,$0C,$A7,$0D,$A7,$0E,$A7,$0F,$A7,$10,$A7,$11,$A7; 8690
    .byte $12,$A7,$13,$A7,$14,$A7,$15,$A7,$16,$A7,$17,$A7,$18,$A7,$19,$A7; 86A0
    .byte $1A,$A7,$1B,$A7,$1C,$A7,$1D,$A7,$1E,$A7,$1F,$A7,$20,$A7,$21,$A7; 86B0
MapObjects_00:
    .byte $90,$32,$50,$83,$00,$00,$60,$F9,$60,$06; 86C0 object 0: door, directions 9 -> map 32
    .byte $90,$34,$50,$A9,$01,$E8,$60,$F6,$40,$07; 86CA object 1: door, directions 9 -> map 34
    .byte $F0,$29,$70,$E9,$02,$00,$00,$0A,$F0,$07; 86D4 object 2: door -> map 29
    .byte $F0,$29,$70,$E9,$02,$00,$10,$0A,$F0,$07; 86DE object 3: door -> map 29
    .byte $F0,$2A,$20,$E9,$02,$00,$20,$0B,$60,$07; 86E8 object 4: door -> map 2A
    .byte $F0,$29,$70,$E9,$02,$00,$10,$0A,$E0,$07; 86F2 object 5: door -> map 29
    .byte $F0,$29,$70,$E9,$02,$00,$00,$0A,$E0,$07; 86FC object 6: door -> map 29
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00; 8706 object 7: door, directions 0 -> map 00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00; 8710 object 8: door, directions 0 -> map 00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00; 871A object 9: door, directions 0 -> map 00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00; 8724 object 10: door, directions 0 -> map 00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00; 872E object 11: door, directions 0 -> map 00
    .byte $F0,$2B,$30,$E9,$00,$00,$70,$0D,$20,$09; 8738 object 12: door -> map 2B
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00; 8742 object 13: door, directions 0 -> map 00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00; 874C object 14: door, directions 0 -> map 00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00; 8756 object 15: door, directions 0 -> map 00
    .byte $F0,$2C,$70,$C9,$00,$00,$70,$0D,$D0,$08; 8760 object 16: door -> map 2C
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00; 876A object 17: door, directions 0 -> map 00
    .byte $F0,$2D,$80,$D9,$0B,$00,$D0,$0B,$50,$0A; 8774 object 18: door -> map 2D
    .byte $F0,$2D,$30,$76,$09,$00,$A0,$0B,$80,$0A; 877E object 19: door -> map 2D
    .byte $F0,$2E,$E0,$7C,$01,$06,$20,$09,$B0,$09; 8788 object 20: door -> map 2E
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00; 8792 object 21: door, directions 0 -> map 00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00; 879C object 22: door, directions 0 -> map 00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00; 87A6 object 23: door, directions 0 -> map 00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00; 87B0 object 24: door, directions 0 -> map 00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00; 87BA object 25: door, directions 0 -> map 00
    .byte $F0,$34,$20,$26,$00,$00,$50,$07,$40,$08; 87C4 object 26: door -> map 34
    .byte $F0,$35,$E0,$8C,$03,$00,$50,$05,$40,$08; 87CE object 27: door -> map 35
    .byte $F0,$13,$F0,$8A,$03,$00,$A0,$05,$00,$08; 87D8 object 28: door -> map 13
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00; 87E2 object 29: door, directions 0 -> map 00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00; 87EC object 30: door, directions 0 -> map 00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00; 87F6 object 31: door, directions 0 -> map 00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00; 8800 object 32: door, directions 0 -> map 00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00; 880A object 33: door, directions 0 -> map 00
    .byte $F0,$3A,$E0,$AC,$02,$00,$A0,$05,$50,$0C; 8814 object 34: door -> map 3A
    .byte $F0,$3A,$E0,$AC,$02,$00,$B0,$05,$50,$0C; 881E object 35: door -> map 3A
    .byte $F0,$3A,$E0,$AC,$02,$00,$A0,$05,$60,$0C; 8828 object 36: door -> map 3A
    .byte $F0,$3A,$E0,$AC,$02,$00,$B0,$05,$60,$0C; 8832 object 37: door -> map 3A
    .byte $F0,$3B,$10,$B3,$02,$00,$D0,$03,$70,$0B; 883C object 38: door -> map 3B
    .byte $F0,$3B,$80,$D9,$02,$80,$F0,$03,$70,$0B; 8846 object 39: door -> map 3B
    .byte $90,$3E,$80,$E9,$02,$00,$40,$04,$10,$09,$60,$3E,$70,$26,$00,$F0; 8850
    .byte $40,$04,$10,$09,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00; 8860
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$F0,$40,$20,$E9,$02,$00,$C0,$03; 8870
    .byte $00,$08,$F0,$56,$80,$D9,$00,$00,$A0,$06,$A0,$0B,$F0,$41,$70,$E9; 8880
    .byte $03,$00,$20,$09,$60,$0C,$F0,$41,$70,$E9,$03,$00,$30,$09,$60,$0C; 8890
    .byte $F0,$41,$70,$E9,$03,$00,$20,$09,$50,$0C,$F0,$41,$70,$E9,$03,$00; 88A0
    .byte $30,$09,$50,$0C,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$F0,$50; 88B0
    .byte $C0,$D9,$03,$00,$E0,$00,$B0,$05,$F0,$43,$70,$E9,$00,$00,$50,$08; 88C0
    .byte $C0,$05,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00; 88D0
    .byte $00,$00,$00,$00,$00,$00,$F0,$44,$80,$16,$00,$00,$B0,$08,$80,$05; 88E0
    .res 40, $00                                                    ; 88F0
    .byte $F0,$45,$50,$E9,$04,$00,$A0,$08,$20,$05,$F0,$45,$50,$E9,$04,$00; 8918
    .byte $A0,$08,$30,$05,$F0,$45,$A0,$16,$01,$00,$30,$08,$20,$04,$00,$00; 8928
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$90,$47,$80,$E9,$02,$00,$90,$06; 8938
    .byte $80,$04,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00; 8948
    .byte $00,$00,$00,$00,$00,$00,$F0,$5A,$30,$A9,$00,$00,$A0,$06,$A0,$02; 8958
    .byte $F0,$49,$70,$99,$0A,$0E,$C0,$06,$90,$02,$F0,$49,$70,$76,$01,$01; 8968
    .byte $B0,$06,$B0,$01,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00; 8978
    .res 28, $00                                                    ; 8988
    .byte $F0,$4A,$70,$D9,$02,$00,$B0,$06,$F0,$01,$00,$00,$00,$00,$00,$00; 89A4
    .byte $00,$00,$00,$00,$60,$47,$60,$16,$00,$00,$90,$06,$80,$04,$FF; 89B4
MapObjects_01:
    .byte $90,$07,$60,$73,$00,$00,$40,$FF,$10,$00; 89C3 object 0: door, directions 9 -> map 07
    .byte $90,$02,$80,$C9,$02,$00,$60,$00,$40,$00; 89CD object 1: door, directions 9 -> map 02
    .byte $90,$02,$80,$E9,$02,$00,$30,$00,$10,$00; 89D7 object 2: door, directions 9 -> map 02
    .byte $90,$02,$80,$E9,$02,$00,$50,$00,$10,$00; 89E1 object 3: door, directions 9 -> map 02
    .byte $03,$00,$00,$00,$00,$00,$04,$00,$00,$37; 89EB object 4: talk, directions 0
    .byte $03,$00,$00,$00,$00,$00,$05,$00,$00,$36; 89F5 object 5: talk, directions 0
    .byte $03,$00,$00,$00,$00,$00,$03,$00,$0E,$04; 89FF object 6: talk, directions 0
    .byte $FF                       ; 8A09 end of objects
MapObjects_02:
    .byte $60,$01,$40,$16,$00,$00,$70,$00,$C0,$02; 8A0A object 0: door, directions 6 -> map 01
    .byte $60,$01,$60,$46,$00,$00,$80,$00,$C0,$02; 8A14 object 1: door, directions 6 -> map 01
    .byte $60,$01,$40,$16,$00,$00,$90,$00,$C0,$02; 8A1E object 2: door, directions 6 -> map 01
    .byte $90,$03,$70,$E9,$04,$00,$80,$00,$40,$00; 8A28 object 3: door, directions 9 -> map 03
    .byte $FF                       ; 8A32 end of objects
MapObjects_03:
    .byte $60,$02,$80,$56,$00,$00,$60,$00,$C0,$02; 8A33 object 0: door, directions 6 -> map 02
    .byte $60,$02,$80,$56,$00,$00,$70,$00,$C0,$02; 8A3D object 1: door, directions 6 -> map 02
    .byte $60,$02,$80,$56,$00,$00,$80,$00,$C0,$02; 8A47 object 2: door, directions 6 -> map 02
    .byte $60,$04,$80,$76,$00,$87,$70,$00,$60,$00; 8A51 object 3: door, directions 6 -> map 04
    .byte $03,$00,$00,$00,$00,$00,$02,$00,$0E,$02; 8A5B object 4: talk, directions 0
    .byte $FF                       ; 8A65 end of objects
MapObjects_04:
    .byte $90,$03,$70,$69,$00,$00,$00,$01,$E0,$00; 8A66 object 0: door, directions 9 -> map 03
    .byte $90,$05,$70,$E9,$01,$00,$F0,$00,$00,$00; 8A70 object 1: door, directions 9 -> map 05
    .byte $90,$05,$70,$E9,$01,$00,$00,$01,$00,$00; 8A7A object 2: door, directions 9 -> map 05
    .byte $90,$05,$70,$E9,$01,$00,$10,$01,$00,$00; 8A84 object 3: door, directions 9 -> map 05
    .byte $03,$00,$00,$00,$00,$00,$03,$00,$0E,$03; 8A8E object 4: talk, directions 0
    .byte $0F,$00,$00,$00,$00,$00,$05,$01,$0E,$00; 8A98 object 5: pickup, directions 0 item 01
    .byte $0F,$00,$00,$00,$00,$00,$06,$02,$0E,$00; 8AA2 object 6: pickup, directions 0 item 02
    .byte $FF                       ; 8AAC end of objects
MapObjects_05:
    .byte $60,$06,$70,$69,$00,$00,$70,$FF,$D0,$01; 8AAD object 0: door, directions 6 -> map 06
    .byte $60,$0E,$70,$45,$00,$00,$70,$FF,$D0,$01; 8AB7 object 1: door, directions 6 -> map 0E
    .byte $60,$0D,$80,$16,$00,$80,$60,$FF,$D0,$01; 8AC1 object 2: door, directions 6 -> map 0D
    .byte $60,$04,$80,$16,$00,$80,$60,$00,$D0,$01; 8ACB object 3: door, directions 6 -> map 04
    .byte $60,$04,$80,$16,$00,$80,$70,$00,$D0,$01; 8AD5 object 4: door, directions 6 -> map 04
    .byte $60,$04,$80,$16,$00,$80,$80,$00,$D0,$01; 8ADF object 5: door, directions 6 -> map 04
    .byte $FF                       ; 8AE9 end of objects
MapObjects_06:
    .byte $60,$04,$80,$16,$00,$80,$60,$00,$D0,$01; 8AEA object 0: door, directions 6 -> map 04
    .byte $60,$04,$80,$16,$00,$80,$70,$00,$D0,$01; 8AF4 object 1: door, directions 6 -> map 04
    .byte $60,$04,$80,$16,$00,$80,$80,$00,$D0,$01; 8AFE object 2: door, directions 6 -> map 04
    .byte $FF                       ; 8B08 end of objects
MapObjects_07:
    .byte $90,$07,$80,$E9,$00,$00,$50,$FF,$70,$00; 8B09 object 0: door, directions 9 -> map 07
    .byte $60,$07,$80,$26,$00,$00,$50,$FF,$70,$00; 8B13 object 1: door, directions 6 -> map 07
    .byte $60,$08,$80,$56,$00,$00,$50,$FF,$70,$00; 8B1D object 2: door, directions 6 -> map 08
    .byte $03,$00,$00,$00,$00,$00,$05,$00,$00,$53; 8B27 object 3: talk, directions 0
    .byte $03,$00,$00,$00,$00,$00,$07,$00,$00,$54; 8B31 object 4: talk, directions 0
    .byte $03,$00,$00,$00,$00,$00,$08,$00,$00,$55; 8B3B object 5: talk, directions 0
    .byte $FF                       ; 8B45 end of objects
MapObjects_08:
    .byte $90,$4C,$70,$93,$00,$00,$80,$FF,$50,$00; 8B46 object 0: door, directions 9 -> map 4C
    .byte $C0,$09,$F0,$5C,$01,$00,$00,$00,$90,$00; 8B50 object 1: door, directions C -> map 09
    .byte $C0,$09,$F0,$5C,$01,$00,$00,$00,$A0,$00; 8B5A object 2: door, directions C -> map 09
    .byte $C0,$09,$F0,$5C,$01,$00,$00,$00,$B0,$00; 8B64 object 3: door, directions C -> map 09
    .byte $30,$18,$00,$A3,$01,$00,$F0,$01,$B0,$00; 8B6E object 4: door, directions 3 -> map 18
    .byte $30,$18,$00,$A3,$01,$00,$F0,$01,$C0,$00; 8B78 object 5: door, directions 3 -> map 18
    .byte $03,$00,$00,$00,$00,$00,$05,$00,$00,$62; 8B82 object 6: talk, directions 0
    .byte $03,$00,$00,$00,$00,$00,$07,$00,$00,$63; 8B8C object 7: talk, directions 0
    .byte $03,$00,$00,$00,$00,$00,$06,$00,$00,$64; 8B96 object 8: talk, directions 0
    .byte $FF                       ; 8BA0 end of objects
MapObjects_09:
    .byte $90,$19,$80,$D9,$00,$00,$C0,$FF,$30,$00; 8BA1 object 0: door, directions 9 -> map 19
    .byte $30,$08,$00,$A3,$00,$00,$F0,$01,$40,$00; 8BAB object 1: door, directions 3 -> map 08
    .byte $30,$08,$00,$A3,$00,$00,$F0,$01,$50,$00; 8BB5 object 2: door, directions 3 -> map 08
    .byte $30,$08,$00,$A3,$00,$00,$F0,$01,$60,$00; 8BBF object 3: door, directions 3 -> map 08
    .byte $90,$19,$80,$D9,$00,$00,$C0,$00,$30,$00; 8BC9 object 4: door, directions 9 -> map 19
    .byte $90,$5B,$80,$E9,$00,$00,$60,$00,$70,$00; 8BD3 object 5: door, directions 9 -> map 5B
    .byte $90,$5C,$D0,$D9,$00,$00,$60,$01,$60,$00; 8BDD object 6: door, directions 9 -> map 5C
    .byte $90,$5D,$80,$C9,$00,$00,$70,$00,$30,$01; 8BE7 object 7: door, directions 9 -> map 5D
    .byte $90,$5E,$70,$C9,$00,$00,$90,$00,$30,$01; 8BF1 object 8: door, directions 9 -> map 5E
    .byte $90,$5F,$70,$C9,$00,$00,$B0,$00,$30,$01; 8BFB object 9: door, directions 9 -> map 5F
    .byte $03,$00,$00,$00,$00,$00,$02,$00,$00,$65; 8C05 object 10: talk, directions 0
    .byte $03,$00,$00,$00,$00,$00,$02,$00,$00,$66; 8C0F object 11: talk, directions 0
    .byte $03,$00,$00,$00,$00,$00,$03,$00,$00,$67; 8C19 object 12: talk, directions 0
    .byte $03,$00,$00,$00,$00,$00,$03,$00,$00,$68; 8C23 object 13: talk, directions 0
    .byte $03,$00,$00,$00,$00,$00,$04,$00,$00,$69; 8C2D object 14: talk, directions 0
    .byte $03,$00,$00,$00,$00,$00,$FF,$00,$00,$00; 8C37 object 15: talk, directions 0
    .byte $FF                       ; 8C41 end of objects
MapObjects_0A:
    .byte $30,$5C,$20,$63,$00,$00,$E0,$FF,$60,$00; 8C42 object 0: door, directions 3 -> map 5C
    .byte $FF                       ; 8C4C end of objects
MapObjects_0B:
    .byte $30,$0B,$70,$76,$07,$00,$E0,$FF,$60,$00; 8C4D object 0: door, directions 3 -> map 0B
    .byte $F0,$0C,$30,$46,$00,$00,$E0,$00,$60,$00; 8C57 object 1: door -> map 0C
    .byte $FF                       ; 8C61 end of objects
MapObjects_0C:
    .byte $90,$0B,$D0,$6C,$00,$00,$30,$00,$40,$00; 8C62 object 0: door, directions 9 -> map 0B
    .byte $90,$0D,$80,$76,$00,$87,$70,$06,$20,$00; 8C6C object 1: door, directions 9 -> map 0D
    .byte $0F,$00,$00,$00,$00,$00,$06,$03,$0E,$00; 8C76 object 2: pickup, directions 0 item 03
    .byte $FF                       ; 8C80 end of objects
MapObjects_0D:
    .byte $90,$0C,$80,$36,$05,$F0,$00,$01,$E0,$00; 8C81 object 0: door, directions 9 -> map 0C
    .byte $90,$05,$70,$E9,$01,$00,$F0,$00,$00,$00; 8C8B object 1: door, directions 9 -> map 05
    .byte $90,$05,$70,$E9,$01,$00,$00,$01,$00,$00; 8C95 object 2: door, directions 9 -> map 05
    .byte $90,$05,$70,$E9,$01,$00,$10,$01,$00,$00; 8C9F object 3: door, directions 9 -> map 05
    .byte $FF                       ; 8CA9 end of objects
MapObjects_0E:
    .byte $60,$4D,$F0,$F8,$00,$00,$70,$FF,$D0,$01; 8CAA object 0: door, directions 6 -> map 4D
    .byte $FF                       ; 8CB4 end of objects
MapObjects_0F:
    .byte $90,$4E,$70,$E9,$00,$00,$60,$00,$30,$00; 8CB5 object 0: door, directions 9 -> map 4E
    .byte $60,$10,$90,$16,$03,$00,$80,$00,$D0,$01; 8CBF object 1: door, directions 6 -> map 10
    .byte $60,$10,$A0,$16,$03,$00,$90,$00,$D0,$01; 8CC9 object 2: door, directions 6 -> map 10
    .byte $60,$10,$B0,$16,$03,$00,$A0,$00,$D0,$01; 8CD3 object 3: door, directions 6 -> map 10
    .byte $FF                       ; 8CDD end of objects
MapObjects_10:
    .byte $90,$0F,$80,$E9,$01,$00,$90,$03,$00,$00; 8CDE object 0: door, directions 9 -> map 0F
    .byte $90,$0F,$90,$E9,$01,$00,$A0,$03,$00,$00; 8CE8 object 1: door, directions 9 -> map 0F
    .byte $90,$0F,$A0,$E9,$01,$00,$B0,$03,$00,$00; 8CF2 object 2: door, directions 9 -> map 0F
    .byte $C0,$11,$F0,$7C,$01,$0D,$00,$00,$80,$01; 8CFC object 3: door, directions C -> map 11
    .byte $C0,$11,$F0,$7C,$01,$0D,$00,$00,$90,$01; 8D06 object 4: door, directions C -> map 11
    .byte $C0,$11,$F0,$7C,$01,$03,$00,$00,$60,$00; 8D10 object 5: door, directions C -> map 11
    .byte $0F,$00,$00,$00,$00,$00,$02,$04,$0E,$00; 8D1A object 6: pickup, directions 0 item 04
    .byte $0F,$00,$00,$00,$00,$00,$03,$05,$0E,$00; 8D24 object 7: pickup, directions 0 item 05
    .byte $0F,$00,$00,$00,$00,$00,$04,$06,$0E,$00; 8D2E object 8: pickup, directions 0 item 06
    .byte $FF                       ; 8D38 end of objects
MapObjects_11:
    .byte $30,$10,$00,$93,$04,$00,$F0,$01,$30,$01; 8D39 object 0: door, directions 3 -> map 10
    .byte $30,$10,$00,$93,$04,$00,$F0,$01,$40,$01; 8D43 object 1: door, directions 3 -> map 10
    .byte $30,$10,$00,$93,$04,$00,$F0,$01,$50,$01; 8D4D object 2: door, directions 3 -> map 10
    .byte $C0,$12,$F0,$CC,$07,$00,$00,$00,$30,$01; 8D57 object 3: door, directions C -> map 12
    .byte $C0,$12,$F0,$CC,$07,$00,$00,$00,$40,$01; 8D61 object 4: door, directions C -> map 12
    .byte $30,$10,$00,$63,$00,$00,$F0,$01,$A0,$00; 8D6B object 5: door, directions 3 -> map 10
    .byte $90,$61,$80,$E9,$00,$00,$10,$01,$90,$00; 8D75 object 6: door, directions 9 -> map 61
    .byte $90,$62,$70,$C9,$00,$00,$E0,$00,$10,$01; 8D7F object 7: door, directions 9 -> map 62
    .byte $90,$63,$80,$C9,$00,$00,$E0,$00,$50,$01; 8D89 object 8: door, directions 9 -> map 63
    .byte $90,$64,$70,$C9,$00,$00,$50,$00,$70,$01; 8D93 object 9: door, directions 9 -> map 64
    .byte $90,$65,$80,$C9,$00,$00,$50,$01,$80,$01; 8D9D object 10: door, directions 9 -> map 65
    .byte $0F,$00,$00,$00,$00,$00,$07,$07,$0E,$00; 8DA7 object 11: pickup, directions 0 item 07
    .byte $FF                       ; 8DB1 end of objects
MapObjects_12:
    .byte $30,$11,$00,$73,$00,$0C,$F0,$01,$90,$03; 8DB2 object 0: door, directions 3 -> map 11
    .byte $30,$11,$00,$73,$00,$0D,$F0,$01,$A0,$03; 8DBC object 1: door, directions 3 -> map 11
    .byte $30,$52,$00,$83,$00,$00,$F0,$01,$40,$00; 8DC6 object 2: door, directions 3 -> map 52
    .byte $30,$52,$00,$83,$00,$00,$F0,$01,$50,$00; 8DD0 object 3: door, directions 3 -> map 52
    .byte $C0,$13,$F0,$8C,$03,$00,$00,$00,$D0,$01; 8DDA object 4: door, directions C -> map 13
    .byte $30,$13,$00,$83,$00,$00,$F0,$01,$20,$03; 8DE4 object 5: door, directions 3 -> map 13
    .byte $C0,$50,$F0,$8C,$03,$00,$00,$00,$60,$03; 8DEE object 6: door, directions C -> map 50
    .byte $30,$50,$00,$83,$00,$00,$F0,$01,$A0,$01; 8DF8 object 7: door, directions 3 -> map 50
    .byte $30,$51,$00,$83,$00,$00,$F0,$01,$00,$02; 8E02 object 8: door, directions 3 -> map 51
    .byte $FF                       ; 8E0C end of objects
MapObjects_13:
    .byte $30,$00,$80,$76,$85,$22,$F0,$03,$80,$00; 8E0D object 0: door, directions 3 -> map 00
    .byte $C0,$35,$80,$16,$01,$00,$00,$00,$80,$00; 8E17 object 1: door, directions C -> map 35
    .byte $FF                       ; 8E21 end of objects
MapObjects_14:
    .byte $90,$15,$70,$E9,$01,$00,$F0,$00,$00,$00; 8E22 object 0: door, directions 9 -> map 15
    .byte $90,$15,$70,$E9,$01,$00,$00,$01,$00,$00; 8E2C object 1: door, directions 9 -> map 15
    .byte $C0,$52,$F0,$8C,$03,$00,$00,$00,$40,$01; 8E36 object 2: door, directions C -> map 52
    .byte $C0,$52,$F0,$8C,$03,$00,$00,$00,$50,$01; 8E40 object 3: door, directions C -> map 52
    .byte $90,$67,$70,$C9,$00,$00,$C0,$00,$B0,$00; 8E4A object 4: door, directions 9 -> map 67
    .byte $90,$68,$80,$D9,$00,$00,$50,$00,$E0,$00; 8E54 object 5: door, directions 9 -> map 68
    .byte $90,$69,$80,$C9,$00,$00,$90,$01,$E0,$00; 8E5E object 6: door, directions 9 -> map 69
    .byte $90,$6A,$40,$D9,$00,$00,$40,$00,$30,$01; 8E68 object 7: door, directions 9 -> map 6A
    .byte $FF                       ; 8E72 end of objects
MapObjects_15:
    .byte $90,$16,$80,$E9,$01,$00,$70,$FF,$40,$00; 8E73 object 0: door, directions 9 -> map 16
    .byte $60,$14,$80,$16,$00,$80,$60,$00,$D0,$01; 8E7D object 1: door, directions 6 -> map 14
    .byte $60,$14,$80,$16,$00,$80,$70,$00,$D0,$01; 8E87 object 2: door, directions 6 -> map 14
    .byte $60,$14,$80,$16,$00,$80,$80,$00,$D0,$01; 8E91 object 3: door, directions 6 -> map 14
    .byte $90,$16,$80,$E9,$01,$00,$70,$00,$40,$00; 8E9B object 4: door, directions 9 -> map 16
    .byte $30,$1A,$00,$B3,$07,$00,$F0,$00,$50,$00; 8EA5 object 5: door, directions 3 -> map 1A
    .byte $FF                       ; 8EAF end of objects
MapObjects_16:
    .byte $60,$15,$70,$56,$00,$00,$80,$00,$D0,$01; 8EB0 object 0: door, directions 6 -> map 15
    .byte $90,$6B,$70,$C9,$00,$00,$80,$00,$10,$00; 8EBA object 1: door, directions 9 -> map 6B
    .byte $C0,$6C,$F0,$7C,$00,$00,$00,$00,$40,$00; 8EC4 object 2: door, directions C -> map 6C
    .byte $90,$6D,$80,$D9,$00,$00,$E0,$00,$20,$00; 8ECE object 3: door, directions 9 -> map 6D
    .byte $FF                       ; 8ED8 end of objects
MapObjects_17:
    .byte $90,$18,$60,$26,$00,$00,$10,$00,$10,$00; 8ED9 object 0: door, directions 9 -> map 18
    .byte $0F,$00,$00,$00,$00,$00,$03,$08,$0E,$00; 8EE3 object 1: pickup, directions 0 item 08
    .byte $0F,$00,$00,$00,$00,$00,$04,$09,$0E,$00; 8EED object 2: pickup, directions 0 item 09
    .byte $0F,$00,$00,$00,$00,$00,$05,$0A,$0E,$00; 8EF7 object 3: pickup, directions 0 item 0A
    .byte $FF                       ; 8F01 end of objects
MapObjects_18:
    .byte $90,$17,$10,$26,$00,$00,$60,$00,$20,$00; 8F02 object 0: door, directions 9 -> map 17
    .byte $C0,$08,$F0,$CC,$01,$00,$00,$00,$90,$01; 8F0C object 1: door, directions C -> map 08
    .byte $FF                       ; 8F16 end of objects
MapObjects_19:
    .byte $60,$19,$70,$63,$0A,$00,$80,$FF,$D0,$00; 8F17 object 0: door, directions 6 -> map 19
    .byte $60,$19,$90,$49,$00,$00,$80,$FF,$D0,$00; 8F21 object 1: door, directions 6 -> map 19
    .byte $60,$12,$80,$4C,$00,$40,$80,$FF,$D0,$00; 8F2B object 2: door, directions 6 -> map 12
    .byte $60,$09,$80,$36,$00,$40,$80,$00,$D0,$00; 8F35 object 3: door, directions 6 -> map 09
    .byte $90,$19,$C0,$7C,$02,$03,$C0,$00,$20,$00; 8F3F object 4: door, directions 9 -> map 19
    .byte $30,$19,$C0,$26,$00,$00,$D0,$00,$80,$02; 8F49 object 5: door, directions 3 -> map 19
    .byte $90,$19,$20,$7C,$04,$03,$30,$00,$00,$02; 8F53 object 6: door, directions 9 -> map 19
    .byte $30,$19,$30,$76,$01,$0A,$30,$00,$60,$04; 8F5D object 7: door, directions 3 -> map 19
    .byte $90,$19,$70,$7C,$06,$03,$80,$00,$E0,$03; 8F67 object 8: door, directions 9 -> map 19
    .byte $30,$19,$80,$76,$03,$0A,$80,$00,$40,$06; 8F71 object 9: door, directions 3 -> map 19
    .byte $90,$19,$70,$7C,$08,$02,$80,$00,$C0,$05; 8F7B object 10: door, directions 9 -> map 19
    .byte $30,$19,$80,$76,$05,$0A,$80,$00,$10,$08; 8F85 object 11: door, directions 3 -> map 19
    .byte $60,$19,$80,$76,$05,$0A,$80,$00,$10,$08; 8F8F object 12: door, directions 6 -> map 19
    .byte $90,$19,$80,$76,$05,$0A,$80,$00,$10,$08; 8F99 object 13: door, directions 9 -> map 19
    .byte $C0,$19,$80,$76,$05,$0A,$80,$00,$10,$08; 8FA3 object 14: door, directions C -> map 19
    .byte $FF                       ; 8FAD end of objects
MapObjects_1A:
    .byte $C0,$15,$F0,$5C,$00,$00,$00,$00,$40,$07; 8FAE object 0: door, directions C -> map 15
    .byte $90,$1B,$C0,$BC,$00,$00,$70,$00,$00,$00; 8FB8 object 1: door, directions 9 -> map 1B
    .byte $03,$00,$00,$00,$00,$00,$03,$00,$03,$E0; 8FC2 object 2: talk, directions 0
    .byte $FF                       ; 8FCC end of objects
MapObjects_1B:
    .byte $90,$1D,$70,$79,$00,$07,$60,$FF,$40,$00; 8FCD object 0: door, directions 9 -> map 1D
    .byte $90,$1C,$30,$46,$00,$00,$D0,$FF,$20,$00; 8FD7 object 1: door, directions 9 -> map 1C
    .byte $30,$1A,$70,$16,$00,$00,$D0,$00,$B0,$00; 8FE1 object 2: door, directions 3 -> map 1A
    .byte $60,$1A,$70,$16,$00,$00,$D0,$00,$B0,$00; 8FEB object 3: door, directions 6 -> map 1A
    .byte $90,$1A,$70,$16,$00,$00,$D0,$00,$B0,$00; 8FF5 object 4: door, directions 9 -> map 1A
    .byte $C0,$1A,$70,$16,$00,$00,$D0,$00,$B0,$00; 8FFF object 5: door, directions C -> map 1A
    .byte $90,$1D,$70,$79,$00,$07,$60,$00,$40,$00; 9009 object 6: door, directions 9 -> map 1D
    .byte $90,$1C,$30,$46,$00,$00,$D0,$00,$20,$00; 9013 object 7: door, directions 9 -> map 1C
    .byte $60,$29,$70,$16,$00,$00,$50,$00,$E0,$00; 901D object 8: door, directions 6 -> map 29
    .byte $60,$29,$70,$16,$00,$00,$60,$00,$E0,$00; 9027 object 9: door, directions 6 -> map 29
    .byte $60,$29,$70,$16,$00,$00,$70,$00,$E0,$00; 9031 object 10: door, directions 6 -> map 29
    .byte $FF                       ; 903B end of objects
MapObjects_1C:
    .byte $90,$1C,$B0,$26,$00,$00,$30,$FF,$30,$00; 903C object 0: door, directions 9 -> map 1C
    .byte $90,$1C,$30,$56,$00,$00,$30,$FF,$30,$00; 9046 object 1: door, directions 9 -> map 1C
    .byte $90,$1D,$30,$76,$01,$0B,$B0,$FF,$20,$00; 9050 object 2: door, directions 9 -> map 1D
    .byte $90,$1B,$D0,$26,$00,$00,$30,$FF,$30,$00; 905A object 3: door, directions 9 -> map 1B
    .byte $FF                       ; 9064 end of objects
MapObjects_1D:
    .byte $90,$1C,$B0,$26,$00,$00,$30,$FF,$00,$02; 9065 object 0: door, directions 9 -> map 1C
    .byte $60,$1B,$60,$56,$00,$00,$70,$00,$E0,$00; 906F object 1: door, directions 6 -> map 1B
    .byte $60,$1B,$60,$56,$00,$00,$80,$00,$E0,$00; 9079 object 2: door, directions 6 -> map 1B
    .byte $90,$1C,$B0,$26,$00,$00,$30,$00,$00,$02; 9083 object 3: door, directions 9 -> map 1C
    .byte $90,$1D,$70,$36,$00,$00,$70,$00,$00,$02; 908D object 4: door, directions 9 -> map 1D
    .byte $90,$1D,$80,$36,$00,$00,$80,$00,$00,$02; 9097 object 5: door, directions 9 -> map 1D
    .byte $90,$1D,$70,$76,$01,$0B,$70,$00,$20,$00; 90A1 object 6: door, directions 9 -> map 1D
    .byte $90,$1D,$80,$76,$01,$0B,$80,$00,$20,$00; 90AB object 7: door, directions 9 -> map 1D
    .byte $90,$1E,$80,$79,$00,$A7,$C0,$00,$40,$02; 90B5 object 8: door, directions 9 -> map 1E
    .byte $FF                       ; 90BF end of objects
MapObjects_1E:
    .byte $60,$1D,$C0,$76,$02,$00,$20,$01,$E0,$00; 90C0 object 0: door, directions 6 -> map 1D
    .byte $90,$1F,$80,$79,$01,$07,$E0,$00,$B0,$00; 90CA object 1: door, directions 9 -> map 1F
    .byte $03,$00,$00,$00,$00,$00,$03,$00,$04,$36; 90D4 object 2: talk, directions 0
    .byte $03,$00,$00,$00,$00,$00,$03,$00,$04,$37; 90DE object 3: talk, directions 0
    .byte $03,$00,$00,$00,$00,$00,$04,$00,$04,$38; 90E8 object 4: talk, directions 0
    .byte $03,$00,$00,$00,$00,$00,$04,$00,$04,$39; 90F2 object 5: talk, directions 0
    .byte $03,$00,$00,$00,$00,$00,$05,$00,$04,$3A; 90FC object 6: talk, directions 0
    .byte $03,$00,$00,$00,$00,$00,$05,$00,$04,$3B; 9106 object 7: talk, directions 0
    .byte $FF                       ; 9110 end of objects
MapObjects_1F:
    .byte $60,$1E,$80,$86,$00,$63,$80,$01,$F0,$00; 9111 object 0: door, directions 6 -> map 1E
    .byte $90,$20,$80,$79,$00,$A7,$80,$01,$A0,$00; 911B object 1: door, directions 9 -> map 20
    .byte $FF                       ; 9125 end of objects
MapObjects_20:
    .byte $60,$1F,$80,$76,$01,$03,$20,$01,$E0,$00; 9126 object 0: door, directions 6 -> map 1F
    .byte $90,$21,$80,$79,$00,$54,$E0,$00,$A0,$00; 9130 object 1: door, directions 9 -> map 21
    .byte $FF                       ; 913A end of objects
    .byte $60,$20,$80,$76,$00,$63,$D0,$00,$B0,$00,$90,$22,$A0,$99,$01,$07; 913B
    .byte $A0,$00,$60,$00,$03,$00,$00,$00,$00,$00,$05,$00,$04,$51,$03,$00; 914B
    .byte $00,$00,$00,$00,$05,$00,$04,$52,$03,$00,$00,$00,$00,$00,$04,$00; 915B
    .byte $04,$53,$03,$00,$00,$00,$00,$00,$04,$00,$04,$54,$FF,$60,$21,$30; 916B
    .byte $36,$00,$73,$A0,$01,$00,$01,$90,$23,$E0,$79,$00,$C7,$50,$01,$C0; 917B
    .byte $00,$FF                                                   ; 918B
MapObjects_23:
    .byte $60,$22,$80,$96,$00,$D4,$A0,$01,$E0,$00; 918D object 0: door, directions 6 -> map 22
    .byte $90,$24,$E0,$A9,$00,$C7,$50,$01,$B0,$00; 9197 object 1: door, directions 9 -> map 24
    .byte $FF                       ; 91A1 end of objects
MapObjects_24:
    .byte $90,$27,$60,$79,$00,$05,$F0,$FF,$20,$00; 91A2 object 0: door, directions 9 -> map 27
    .byte $60,$23,$90,$86,$00,$C3,$A0,$01,$10,$01; 91AC object 1: door, directions 6 -> map 23
    .byte $90,$25,$70,$99,$00,$C7,$50,$01,$D0,$00; 91B6 object 2: door, directions 9 -> map 25
    .byte $90,$25,$40,$36,$00,$01,$A0,$00,$40,$00; 91C0 object 3: door, directions 9 -> map 25
    .byte $FF                       ; 91CA end of objects
MapObjects_25:
    .byte $60,$24,$90,$86,$00,$C5,$30,$01,$00,$01; 91CB object 0: door, directions 6 -> map 24
    .byte $90,$24,$A0,$56,$00,$00,$40,$00,$40,$00; 91D5 object 1: door, directions 9 -> map 24
    .byte $90,$26,$B0,$A9,$00,$B7,$50,$01,$C0,$00; 91DF object 2: door, directions 9 -> map 26
    .byte $FF                       ; 91E9 end of objects
MapObjects_26:
    .byte $90,$27,$80,$79,$00,$05,$F0,$FF,$20,$00; 91EA object 0: door, directions 9 -> map 27
    .byte $90,$28,$10,$46,$00,$74,$F0,$FF,$20,$00; 91F4 object 1: door, directions 9 -> map 28
    .byte $60,$25,$80,$96,$00,$D3,$60,$01,$10,$01; 91FE object 2: door, directions 6 -> map 25
    .byte $30,$27,$80,$79,$01,$00,$F0,$00,$50,$00; 9208 object 3: door, directions 3 -> map 27
    .byte $FF                       ; 9212 end of objects
MapObjects_27:
    .byte $60,$17,$10,$73,$03,$0E,$70,$FF,$C0,$00; 9213 object 0: door, directions 6 -> map 17
    .byte $60,$4F,$70,$A3,$00,$F0,$70,$FF,$C0,$00; 921D object 1: door, directions 6 -> map 4F
    .byte $60,$26,$80,$5C,$00,$70,$80,$00,$70,$01; 9227 object 2: door, directions 6 -> map 26
    .byte $90,$28,$A0,$76,$00,$70,$10,$00,$40,$00; 9231 object 3: door, directions 9 -> map 28
    .byte $FF                       ; 923B end of objects
MapObjects_28:
    .byte $60,$27,$10,$46,$00,$00,$F0,$FF,$70,$01; 923C object 0: door, directions 6 -> map 27
    .byte $90,$27,$10,$36,$00,$00,$10,$01,$60,$00; 9246 object 1: door, directions 9 -> map 27
    .byte $60,$27,$10,$16,$00,$00,$00,$01,$70,$01; 9250 object 2: door, directions 6 -> map 27
    .byte $FF                       ; 925A end of objects
MapObjects_29:
    .byte $60,$00,$80,$76,$89,$91,$50,$FF,$C0,$02; 925B object 0: door, directions 6 -> map 00
    .byte $90,$1B,$50,$E9,$00,$00,$50,$00,$00,$00; 9265 object 1: door, directions 9 -> map 1B
    .byte $90,$1B,$60,$E9,$00,$00,$60,$00,$00,$00; 926F object 2: door, directions 9 -> map 1B
    .byte $90,$1B,$60,$E9,$00,$00,$70,$00,$00,$00; 9279 object 3: door, directions 9 -> map 1B
    .byte $90,$1B,$60,$E9,$00,$00,$80,$00,$00,$00; 9283 object 4: door, directions 9 -> map 1B
    .byte $90,$1B,$70,$E9,$00,$00,$90,$00,$00,$00; 928D object 5: door, directions 9 -> map 1B
    .byte $60,$00,$80,$76,$89,$91,$50,$00,$C0,$02; 9297 object 6: door, directions 6 -> map 00
    .byte $60,$00,$80,$76,$89,$91,$60,$00,$C0,$02; 92A1 object 7: door, directions 6 -> map 00
    .byte $60,$00,$80,$76,$89,$91,$70,$00,$C0,$02; 92AB object 8: door, directions 6 -> map 00
    .byte $60,$00,$80,$76,$89,$91,$80,$00,$C0,$02; 92B5 object 9: door, directions 6 -> map 00
    .byte $60,$00,$80,$76,$89,$91,$90,$00,$C0,$02; 92BF object 10: door, directions 6 -> map 00
    .byte $60,$00,$80,$76,$89,$91,$A0,$00,$C0,$02; 92C9 object 11: door, directions 6 -> map 00
    .byte $FF                       ; 92D3 end of objects
MapObjects_2A:
    .byte $90,$73,$80,$C9,$00,$00,$30,$FF,$60,$02; 92D4 object 0: door, directions 9 -> map 73
    .byte $60,$00,$80,$76,$7A,$A7,$20,$00,$C0,$02; 92DE object 1: door, directions 6 -> map 00
    .byte $60,$00,$80,$76,$7A,$A7,$30,$00,$C0,$02; 92E8 object 2: door, directions 6 -> map 00
    .byte $90,$6E,$40,$D9,$00,$00,$50,$00,$D0,$00; 92F2 object 3: door, directions 9 -> map 6E
    .byte $90,$6F,$80,$C9,$00,$00,$20,$00,$90,$00; 92FC object 4: door, directions 9 -> map 6F
    .byte $90,$70,$70,$C9,$00,$00,$70,$00,$90,$00; 9306 object 5: door, directions 9 -> map 70
    .byte $90,$71,$70,$C9,$00,$00,$C0,$00,$90,$00; 9310 object 6: door, directions 9 -> map 71
    .byte $90,$72,$80,$D9,$00,$00,$C0,$00,$00,$01; 931A object 7: door, directions 9 -> map 72
    .byte $90,$73,$80,$C9,$00,$00,$30,$00,$60,$02; 9324 object 8: door, directions 9 -> map 73
    .byte $03,$00,$00,$00,$00,$00,$03,$00,$05,$7C; 932E object 9: talk, directions 0
    .byte $03,$00,$00,$00,$00,$00,$03,$00,$05,$7D; 9338 object 10: talk, directions 0
    .byte $03,$00,$00,$00,$00,$00,$04,$00,$05,$7E; 9342 object 11: talk, directions 0
    .byte $03,$00,$00,$00,$00,$00,$04,$00,$05,$7F; 934C object 12: talk, directions 0
    .byte $03,$00,$00,$00,$00,$00,$04,$00,$05,$80; 9356 object 13: talk, directions 0
    .byte $03,$00,$00,$00,$00,$00,$04,$00,$05,$81; 9360 object 14: talk, directions 0
    .byte $03,$00,$00,$00,$00,$00,$05,$00,$05,$82; 936A object 15: talk, directions 0
    .byte $03,$00,$00,$00,$00,$00,$06,$00,$05,$83; 9374 object 16: talk, directions 0
    .byte $03,$00,$00,$00,$00,$00,$06,$00,$05,$84; 937E object 17: talk, directions 0
    .byte $03,$00,$00,$00,$00,$00,$07,$00,$05,$85; 9388 object 18: talk, directions 0
    .byte $03,$00,$00,$00,$00,$00,$08,$00,$05,$87; 9392 object 19: talk, directions 0
    .byte $03,$00,$00,$00,$00,$00,$09,$00,$05,$88; 939C object 20: talk, directions 0
    .byte $03,$00,$00,$00,$00,$00,$0A,$00,$05,$89; 93A6 object 21: talk, directions 0
    .byte $03,$00,$00,$00,$00,$00,$0A,$00,$05,$8A; 93B0 object 22: talk, directions 0
    .byte $03,$00,$00,$00,$00,$00,$0B,$00,$05,$8B; 93BA object 23: talk, directions 0
    .byte $FF                       ; 93C4 end of objects
MapObjects_2B:
    .byte $60,$00,$80,$76,$9C,$F5,$30,$00,$E0,$00; 93C5 object 0: door, directions 6 -> map 00
    .byte $90,$74,$80,$BA,$00,$00,$30,$00,$A0,$00; 93CF object 1: door, directions 9 -> map 74
    .byte $90,$75,$70,$D9,$00,$00,$B0,$00,$80,$00; 93D9 object 2: door, directions 9 -> map 75
    .byte $FF                       ; 93E3 end of objects
MapObjects_2C:
    .byte $60,$00,$80,$66,$9C,$F1,$70,$00,$C0,$00; 93E4 object 0: door, directions 6 -> map 00
    .byte $60,$00,$80,$66,$9C,$F1,$80,$00,$C0,$00; 93EE object 1: door, directions 6 -> map 00
    .byte $FF                       ; 93F8 end of objects
MapObjects_2D:
    .byte $60,$00,$80,$76,$AB,$59,$80,$02,$B0,$03; 93F9 object 0: door, directions 6 -> map 00
    .byte $90,$00,$80,$76,$AB,$2C,$30,$00,$30,$03; 9403 object 1: door, directions 9 -> map 00
    .byte $60,$00,$80,$76,$AB,$59,$90,$02,$B0,$03; 940D object 2: door, directions 6 -> map 00
    .byte $60,$00,$80,$76,$AB,$59,$70,$02,$B0,$03; 9417 object 3: door, directions 6 -> map 00
    .byte $90,$2D,$80,$46,$01,$00,$20,$00,$A0,$01; 9421 object 4: door, directions 9 -> map 2D
    .byte $90,$2D,$20,$76,$03,$05,$80,$01,$30,$00; 942B object 5: door, directions 9 -> map 2D
    .byte $90,$2D,$30,$46,$00,$00,$30,$02,$20,$01; 9435 object 6: door, directions 9 -> map 2D
    .byte $90,$2D,$80,$76,$01,$BC,$30,$00,$30,$00; 943F object 7: door, directions 9 -> map 2D
    .byte $FF                       ; 9449 end of objects
MapObjects_2E:
    .byte $90,$78,$70,$D9,$00,$00,$50,$FF,$60,$01; 944A object 0: door, directions 9 -> map 78
    .byte $C0,$2F,$D0,$16,$02,$00,$00,$FF,$10,$01; 9454 object 1: door, directions C -> map 2F
    .byte $30,$00,$80,$66,$A8,$A0,$F0,$01,$E0,$00; 945E object 2: door, directions 3 -> map 00
    .byte $30,$00,$80,$66,$A8,$A0,$F0,$01,$D0,$00; 9468 object 3: door, directions 3 -> map 00
    .byte $60,$2F,$D0,$16,$02,$00,$30,$01,$D0,$01; 9472 object 4: door, directions 6 -> map 2F
    .byte $90,$76,$80,$D9,$00,$00,$E0,$00,$50,$00; 947C object 5: door, directions 9 -> map 76
    .byte $90,$77,$30,$B9,$00,$00,$90,$01,$A0,$00; 9486 object 6: door, directions 9 -> map 77
    .byte $90,$78,$70,$D9,$00,$00,$A0,$01,$30,$01; 9490 object 7: door, directions 9 -> map 78
    .byte $03,$00,$00,$00,$00,$00,$05,$00,$05,$CC; 949A object 8: talk, directions 0
    .byte $03,$00,$00,$00,$00,$00,$05,$00,$05,$CD; 94A4 object 9: talk, directions 0
    .byte $03,$00,$00,$00,$00,$00,$07,$00,$05,$CE; 94AE object 10: talk, directions 0
    .byte $03,$00,$00,$00,$00,$00,$07,$00,$05,$CF; 94B8 object 11: talk, directions 0
    .byte $03,$00,$00,$00,$00,$00,$07,$00,$05,$D0; 94C2 object 12: talk, directions 0
    .byte $03,$00,$00,$00,$00,$00,$07,$00,$05,$D1; 94CC object 13: talk, directions 0
    .byte $03,$00,$00,$00,$00,$00,$06,$00,$05,$D2; 94D6 object 14: talk, directions 0
    .byte $03,$00,$00,$00,$00,$00,$08,$00,$05,$D2; 94E0 object 15: talk, directions 0
    .byte $FF                       ; 94EA end of objects
MapObjects_2F:
    .byte $30,$30,$70,$BC,$01,$80,$F0,$FF,$40,$00; 94EB object 0: door, directions 3 -> map 30
    .byte $90,$2E,$80,$D9,$00,$BE,$D0,$02,$00,$00; 94F5 object 1: door, directions 9 -> map 2E
    .byte $90,$2E,$80,$D9,$00,$BE,$C0,$02,$00,$00; 94FF object 2: door, directions 9 -> map 2E
    .byte $FF                       ; 9509 end of objects
MapObjects_30:
    .byte $90,$7D,$70,$C9,$00,$00,$80,$F3,$40,$00; 950A object 0: door, directions 9 -> map 7D
    .byte $90,$2F,$80,$16,$00,$F0,$30,$03,$B0,$00; 9514 object 1: door, directions 9 -> map 2F
    .byte $90,$2F,$80,$16,$01,$00,$40,$03,$B0,$00; 951E object 2: door, directions 9 -> map 2F
    .byte $F0,$31,$10,$E9,$04,$00,$00,$00,$A0,$00; 9528 object 3: door -> map 31
    .byte $F0,$31,$20,$E9,$04,$00,$00,$00,$B0,$00; 9532 object 4: door -> map 31
    .byte $F0,$31,$30,$E9,$04,$00,$00,$00,$C0,$00; 953C object 5: door -> map 31
    .byte $90,$79,$80,$C9,$00,$00,$C0,$00,$80,$00; 9546 object 6: door, directions 9 -> map 79
    .byte $90,$7A,$80,$C9,$00,$00,$60,$01,$80,$00; 9550 object 7: door, directions 9 -> map 7A
    .byte $90,$7B,$70,$C9,$00,$00,$C0,$03,$80,$00; 955A object 8: door, directions 9 -> map 7B
    .byte $90,$7C,$70,$C9,$00,$00,$90,$02,$80,$00; 9564 object 9: door, directions 9 -> map 7C
    .byte $90,$7D,$70,$C9,$00,$00,$40,$02,$80,$00; 956E object 10: door, directions 9 -> map 7D
    .byte $03,$00,$00,$00,$00,$00,$03,$00,$05,$D2; 9578 object 11: talk, directions 0
    .byte $03,$00,$00,$00,$00,$00,$04,$00,$05,$D2; 9582 object 12: talk, directions 0
    .byte $FF                       ; 958C end of objects
MapObjects_31:
    .byte $90,$7D,$80,$8C,$00,$00,$80,$F3,$40,$00; 958D object 0: door, directions 9 -> map 7D
    .byte $90,$00,$80,$7C,$98,$9D,$80,$F3,$40,$00; 9597 object 1: door, directions 9 -> map 00
    .byte $60,$30,$10,$A3,$00,$00,$10,$00,$A0,$04; 95A1 object 2: door, directions 6 -> map 30
    .byte $60,$30,$10,$B3,$00,$00,$20,$00,$A0,$04; 95AB object 3: door, directions 6 -> map 30
    .byte $60,$30,$10,$C3,$00,$00,$30,$00,$A0,$04; 95B5 object 4: door, directions 6 -> map 30
    .byte $0F,$00,$00,$00,$00,$00,$07,$0B,$0E,$00; 95BF object 5: pickup, directions 0 item 0B
    .byte $FF                       ; 95C9 end of objects
MapObjects_32:
    .byte $90,$00,$80,$78,$97,$00,$30,$FF,$10,$00; 95CA object 0: door, directions 9 -> map 00
    .byte $30,$33,$60,$96,$00,$00,$D0,$00,$30,$00; 95D4 object 1: door, directions 3 -> map 33
    .byte $03,$00,$00,$00,$00,$00,$03,$00,$06,$3E; 95DE object 2: talk, directions 0
    .byte $03,$00,$00,$00,$00,$00,$07,$00,$06,$40; 95E8 object 3: talk, directions 0
    .byte $03,$00,$00,$00,$00,$00,$07,$00,$06,$41; 95F2 object 4: talk, directions 0
    .byte $FF                       ; 95FC end of objects
MapObjects_33:
    .byte $90,$49,$80,$79,$05,$07,$30,$FF,$20,$00; 95FD object 0: door, directions 9 -> map 49
    .byte $90,$32,$C0,$3C,$00,$00,$60,$00,$90,$00; 9607 object 1: door, directions 9 -> map 32
    .byte $03,$00,$00,$00,$00,$00,$05,$00,$06,$3B; 9611 object 2: talk, directions 0
    .byte $03,$00,$00,$00,$00,$00,$05,$00,$06,$3C; 961B object 3: talk, directions 0
    .byte $FF                       ; 9625 end of objects
MapObjects_34:
    .byte $90,$00,$80,$76,$86,$D6,$20,$00,$00,$00; 9626 object 0: door, directions 9 -> map 00
    .byte $60,$00,$80,$76,$86,$D6,$A0,$00,$D0,$01; 9630 object 1: door, directions 6 -> map 00
    .byte $90,$7F,$50,$B9,$00,$00,$80,$02,$10,$01; 963A object 2: door, directions 9 -> map 7F
    .byte $90,$7E,$70,$A9,$00,$00,$30,$02,$D0,$00; 9644 object 3: door, directions 9 -> map 7E
    .byte $90,$80,$70,$C9,$00,$00,$90,$01,$A0,$00; 964E object 4: door, directions 9 -> map 80
    .byte $90,$81,$80,$C9,$00,$00,$50,$02,$90,$00; 9658 object 5: door, directions 9 -> map 81
    .byte $03,$00,$00,$00,$00,$00,$07,$00,$06,$8E; 9662 object 6: talk, directions 0
    .byte $03,$00,$00,$00,$00,$00,$09,$00,$06,$90; 966C object 7: talk, directions 0
    .byte $0F,$00,$00,$00,$00,$00,$0B,$0C,$0E,$00; 9676 object 8: pickup, directions 0 item 0C
    .byte $0F,$00,$00,$00,$00,$00,$0C,$0D,$0E,$00; 9680 object 9: pickup, directions 0 item 0D
    .byte $FF                       ; 968A end of objects
MapObjects_35:
    .byte $90,$53,$60,$83,$00,$00,$60,$F1,$00,$00; 968B object 0: door, directions 9 -> map 53
    .byte $90,$36,$90,$8C,$00,$00,$60,$F1,$00,$00; 9695 object 1: door, directions 9 -> map 36
    .byte $90,$36,$A0,$AC,$00,$00,$60,$F1,$00,$00; 969F object 2: door, directions 9 -> map 36
    .byte $90,$13,$20,$83,$00,$00,$80,$01,$00,$00; 96A9 object 3: door, directions 9 -> map 13
    .byte $90,$13,$20,$83,$00,$00,$90,$01,$00,$00; 96B3 object 4: door, directions 9 -> map 13
    .byte $30,$00,$80,$76,$84,$D6,$F0,$01,$80,$01; 96BD object 5: door, directions 3 -> map 00
    .byte $30,$00,$80,$76,$84,$D6,$F0,$01,$70,$01; 96C7 object 6: door, directions 3 -> map 00
    .byte $03,$00,$00,$00,$00,$00,$07,$00,$06,$A7; 96D1 object 7: talk, directions 0
    .byte $03,$00,$00,$00,$00,$00,$08,$00,$06,$A8; 96DB object 8: talk, directions 0
    .byte $03,$00,$00,$00,$00,$00,$08,$00,$06,$A9; 96E5 object 9: talk, directions 0
    .byte $03,$00,$00,$00,$00,$00,$08,$00,$06,$AA; 96EF object 10: talk, directions 0
    .byte $FF                       ; 96F9 end of objects
MapObjects_36:
    .byte $90,$37,$80,$E9,$02,$70,$70,$FF,$10,$00; 96FA object 0: door, directions 9 -> map 37
    .byte $90,$35,$30,$63,$00,$00,$70,$FF,$10,$00; 9704 object 1: door, directions 9 -> map 35
    .byte $60,$85,$50,$93,$00,$00,$70,$FF,$C0,$02; 970E object 2: door, directions 6 -> map 85
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00; 9718 object 3: door, directions 0 -> map 00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00; 9722 object 4: door, directions 0 -> map 00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00; 972C object 5: door, directions 0 -> map 00
    .byte $90,$37,$80,$E9,$02,$70,$30,$00,$30,$00; 9736 object 6: door, directions 9 -> map 37
    .byte $FF                       ; 9740 end of objects
MapObjects_37:
    .byte $60,$36,$30,$46,$00,$00,$F0,$00,$D0,$01; 9741 object 0: door, directions 6 -> map 36
    .byte $60,$36,$30,$46,$00,$00,$00,$01,$D0,$01; 974B object 1: door, directions 6 -> map 36
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00; 9755 object 2: door, directions 0 -> map 00
    .byte $F0,$54,$40,$E9,$00,$00,$00,$00,$00,$01; 975F object 3: door -> map 54
    .byte $90,$82,$70,$E9,$00,$00,$50,$00,$20,$00; 9769 object 4: door, directions 9 -> map 82
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00; 9773 object 5: door, directions 0 -> map 00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00; 977D object 6: door, directions 0 -> map 00
    .byte $F0,$83,$70,$E9,$00,$00,$F0,$01,$10,$01; 9787 object 7: door -> map 83
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00; 9791 object 8: door, directions 0 -> map 00
    .byte $90,$84,$70,$E9,$00,$00,$D0,$00,$20,$00; 979B object 9: door, directions 9 -> map 84
    .byte $90,$85,$70,$E9,$00,$00,$F0,$00,$00,$01; 97A5 object 10: door, directions 9 -> map 85
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00; 97AF object 11: door, directions 0 -> map 00
    .byte $FF                       ; 97B9 end of objects
MapObjects_38:
    .byte $30,$39,$50,$D9,$02,$00,$F0,$01,$80,$02; 97BA object 0: door, directions 3 -> map 39
    .byte $30,$39,$60,$D9,$02,$00,$F0,$01,$90,$02; 97C4 object 1: door, directions 3 -> map 39
    .byte $30,$39,$70,$D9,$02,$00,$F0,$01,$A0,$02; 97CE object 2: door, directions 3 -> map 39
    .byte $30,$39,$80,$D9,$02,$00,$F0,$01,$B0,$02; 97D8 object 3: door, directions 3 -> map 39
    .byte $90,$86,$70,$C9,$00,$00,$90,$00,$40,$02; 97E2 object 4: door, directions 9 -> map 86
    .byte $30,$87,$30,$A3,$00,$00,$60,$01,$50,$02; 97EC object 5: door, directions 3 -> map 87
    .byte $90,$87,$B0,$A9,$00,$00,$A0,$01,$60,$02; 97F6 object 6: door, directions 9 -> map 87
    .byte $03,$00,$00,$00,$00,$00,$04,$00,$07,$61; 9800 object 7: talk, directions 0
    .byte $03,$00,$00,$00,$00,$00,$04,$00,$07,$62; 980A object 8: talk, directions 0
    .byte $03,$00,$00,$00,$00,$00,$05,$00,$07,$63; 9814 object 9: talk, directions 0
    .byte $03,$00,$00,$00,$00,$00,$05,$00,$07,$65; 981E object 10: talk, directions 0
    .byte $03,$00,$00,$00,$00,$00,$05,$00,$07,$66; 9828 object 11: talk, directions 0
    .byte $03,$00,$00,$00,$00,$00,$05,$00,$07,$67; 9832 object 12: talk, directions 0
    .byte $03,$00,$00,$00,$00,$00,$06,$00,$07,$69; 983C object 13: talk, directions 0
    .byte $FF                       ; 9846 end of objects
MapObjects_39:
    .byte $60,$38,$E0,$AC,$05,$00,$50,$00,$C0,$02; 9847 object 0: door, directions 6 -> map 38
    .byte $60,$38,$E0,$BC,$05,$00,$60,$00,$C0,$02; 9851 object 1: door, directions 6 -> map 38
    .byte $60,$38,$E0,$CC,$05,$00,$70,$00,$C0,$02; 985B object 2: door, directions 6 -> map 38
    .byte $60,$38,$E0,$DC,$05,$00,$80,$00,$C0,$02; 9865 object 3: door, directions 6 -> map 38
    .byte $FF                       ; 986F end of objects
MapObjects_3A:
    .byte $30,$00,$80,$86,$C5,$2B,$F0,$00,$80,$02; 9870 object 0: door, directions 3 -> map 00
    .byte $90,$88,$80,$C9,$00,$00,$20,$00,$50,$00; 987A object 1: door, directions 9 -> map 88
    .byte $90,$89,$70,$C9,$00,$00,$B0,$00,$80,$00; 9884 object 2: door, directions 9 -> map 89
    .byte $90,$8A,$70,$C9,$00,$00,$30,$00,$C0,$00; 988E object 3: door, directions 9 -> map 8A
    .byte $90,$8B,$80,$C9,$00,$00,$E0,$00,$D0,$00; 9898 object 4: door, directions 9 -> map 8B
    .byte $90,$8C,$50,$D9,$00,$00,$D0,$00,$30,$00; 98A2 object 5: door, directions 9 -> map 8C
    .byte $03,$00,$00,$00,$00,$00,$06,$00,$07,$E2; 98AC object 6: talk, directions 0
    .byte $03,$00,$00,$00,$00,$00,$07,$00,$07,$E4; 98B6 object 7: talk, directions 0
    .byte $03,$00,$00,$00,$00,$00,$07,$00,$07,$E5; 98C0 object 8: talk, directions 0
    .byte $03,$00,$00,$00,$00,$00,$07,$00,$07,$E6; 98CA object 9: talk, directions 0
    .byte $03,$00,$00,$00,$00,$00,$08,$00,$07,$E7; 98D4 object 10: talk, directions 0
    .byte $03,$00,$00,$00,$00,$00,$08,$00,$07,$E8; 98DE object 11: talk, directions 0
    .byte $FF                       ; 98E8 end of objects
MapObjects_3B:
    .byte $90,$3C,$30,$96,$04,$00,$40,$00,$90,$01; 98E9 object 0: door, directions 9 -> map 3C
    .byte $C0,$00,$80,$76,$B3,$5C,$00,$00,$A0,$01; 98F3 object 1: door, directions C -> map 00
    .byte $60,$00,$80,$76,$B3,$7C,$00,$01,$D0,$01; 98FD object 2: door, directions 6 -> map 00
    .byte $90,$3C,$30,$E9,$04,$00,$F0,$0F,$F0,$0F; 9907 object 3: door, directions 9 -> map 3C
    .byte $90,$8D,$20,$D9,$00,$00,$C0,$00,$90,$00; 9911 object 4: door, directions 9 -> map 8D
    .byte $90,$8E,$A0,$89,$00,$00,$D0,$00,$50,$01; 991B object 5: door, directions 9 -> map 8E
    .byte $90,$8F,$80,$A9,$00,$00,$00,$00,$00,$00; 9925 object 6: door, directions 9 -> map 8F
    .byte $90,$90,$80,$C9,$00,$00,$40,$01,$30,$01; 992F object 7: door, directions 9 -> map 90
    .byte $03,$00,$00,$00,$00,$00,$07,$00,$08,$1A; 9939 object 8: talk, directions 0
    .byte $03,$00,$00,$00,$00,$00,$07,$00,$08,$1B; 9943 object 9: talk, directions 0
    .byte $03,$00,$00,$00,$00,$00,$08,$00,$08,$19; 994D object 10: talk, directions 0
    .byte $FF                       ; 9957 end of objects
MapObjects_3C:
    .byte $60,$3B,$40,$A6,$02,$00,$30,$00,$C0,$02; 9958 object 0: door, directions 6 -> map 3B
    .byte $90,$3D,$60,$E9,$00,$00,$60,$00,$30,$00; 9962 object 1: door, directions 9 -> map 3D
    .byte $90,$3D,$60,$E9,$00,$00,$70,$00,$30,$00; 996C object 2: door, directions 9 -> map 3D
    .byte $90,$3C,$50,$96,$01,$00,$70,$00,$40,$01; 9976 object 3: door, directions 9 -> map 3C
    .byte $90,$3C,$70,$76,$00,$0E,$50,$01,$80,$00; 9980 object 4: door, directions 9 -> map 3C
    .byte $90,$3C,$60,$C9,$05,$00,$30,$00,$40,$01; 998A object 5: door, directions 9 -> map 3C
    .byte $60,$3C,$30,$76,$00,$0E,$60,$01,$B0,$02; 9994 object 6: door, directions 6 -> map 3C
    .byte $90,$3C,$60,$79,$00,$03,$60,$01,$10,$00; 999E object 7: door, directions 9 -> map 3C
    .byte $60,$3C,$60,$26,$01,$00,$60,$00,$B0,$00; 99A8 object 8: door, directions 6 -> map 3C
    .byte $FF                       ; 99B2 end of objects
MapObjects_3D:
    .byte $60,$3C,$70,$46,$00,$00,$60,$00,$E0,$00; 99B3 object 0: door, directions 6 -> map 3C
    .byte $FF                       ; 99BD end of objects
MapObjects_3E:
    .byte $60,$3F,$40,$73,$00,$00,$80,$FF,$D0,$01; 99BE object 0: door, directions 6 -> map 3F
    .byte $60,$00,$80,$76,$93,$C4,$80,$00,$D0,$01; 99C8 object 1: door, directions 6 -> map 00
    .byte $90,$00,$80,$79,$93,$C2,$60,$01,$10,$00; 99D2 object 2: door, directions 9 -> map 00
    .byte $90,$91,$70,$C9,$00,$00,$70,$00,$40,$00; 99DC object 3: door, directions 9 -> map 91
    .byte $90,$92,$80,$C9,$00,$00,$A0,$00,$D0,$00; 99E6 object 4: door, directions 9 -> map 92
    .byte $90,$93,$70,$C9,$00,$00,$C0,$00,$D0,$00; 99F0 object 5: door, directions 9 -> map 93
    .byte $90,$94,$70,$C9,$00,$00,$E0,$00,$D0,$00; 99FA object 6: door, directions 9 -> map 94
    .byte $90,$95,$80,$E9,$00,$00,$D0,$00,$20,$01; 9A04 object 7: door, directions 9 -> map 95
    .byte $90,$96,$80,$C9,$00,$00,$B0,$01,$30,$01; 9A0E object 8: door, directions 9 -> map 96
    .byte $90,$97,$90,$E9,$00,$00,$D0,$00,$80,$01; 9A18 object 9: door, directions 9 -> map 97
    .byte $03,$00,$00,$00,$00,$00,$07,$00,$08,$91; 9A22 object 10: talk, directions 0
    .byte $03,$00,$00,$00,$00,$00,$07,$00,$08,$92; 9A2C object 11: talk, directions 0
    .byte $03,$00,$00,$00,$00,$00,$07,$00,$08,$93; 9A36 object 12: talk, directions 0
    .byte $03,$00,$00,$00,$00,$00,$07,$00,$08,$94; 9A40 object 13: talk, directions 0
    .byte $03,$00,$00,$00,$00,$00,$03,$00,$08,$95; 9A4A object 14: talk, directions 0
    .byte $03,$00,$00,$00,$00,$00,$03,$00,$08,$96; 9A54 object 15: talk, directions 0
    .byte $03,$00,$00,$00,$00,$00,$03,$00,$08,$97; 9A5E object 16: talk, directions 0
    .byte $03,$00,$00,$00,$00,$00,$03,$00,$08,$98; 9A68 object 17: talk, directions 0
    .byte $03,$00,$00,$00,$00,$00,$03,$00,$08,$99; 9A72 object 18: talk, directions 0
    .byte $03,$00,$00,$00,$00,$00,$03,$00,$08,$9A; 9A7C object 19: talk, directions 0
    .byte $03,$00,$00,$00,$00,$00,$04,$00,$08,$9B; 9A86 object 20: talk, directions 0
    .byte $03,$00,$00,$00,$00,$00,$04,$00,$08,$9C; 9A90 object 21: talk, directions 0
    .byte $03,$00,$00,$00,$00,$00,$04,$00,$08,$9D; 9A9A object 22: talk, directions 0
    .byte $03,$00,$00,$00,$00,$00,$04,$00,$08,$9E; 9AA4 object 23: talk, directions 0
    .byte $03,$00,$00,$00,$00,$00,$FF,$00,$00,$00; 9AAE object 24: talk, directions 0
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00; 9AB8 object 25: door, directions 0 -> map 00
    .byte $FF                       ; 9AC2 end of objects
MapObjects_3F:
    .byte $60,$4A,$70,$73,$02,$00,$80,$FF,$D0,$01; 9AC3 object 0: door, directions 6 -> map 4A
    .byte $FF                       ; 9ACD end of objects
MapObjects_40:
    .byte $60,$9C,$80,$42,$00,$00,$60,$FF,$60,$02; 9ACE object 0: door, directions 6 -> map 9C
    .byte $60,$55,$80,$4C,$00,$E0,$60,$FF,$60,$02; 9AD8 object 1: door, directions 6 -> map 55
    .byte $60,$00,$80,$76,$83,$42,$20,$00,$C0,$02; 9AE2 object 2: door, directions 6 -> map 00
    .byte $60,$00,$80,$76,$83,$42,$30,$00,$C0,$02; 9AEC object 3: door, directions 6 -> map 00
    .byte $90,$98,$80,$C9,$00,$00,$90,$00,$A0,$02; 9AF6 object 4: door, directions 9 -> map 98
    .byte $90,$99,$70,$C9,$00,$00,$20,$00,$70,$02; 9B00 object 5: door, directions 9 -> map 99
    .byte $90,$9A,$80,$C9,$00,$00,$B0,$00,$40,$02; 9B0A object 6: door, directions 9 -> map 9A
    .byte $90,$9B,$70,$C9,$00,$00,$C0,$00,$40,$01; 9B14 object 7: door, directions 9 -> map 9B
    .byte $90,$9C,$80,$36,$00,$00,$10,$00,$E0,$01; 9B1E object 8: door, directions 9 -> map 9C
    .byte $60,$9C,$60,$B9,$00,$00,$10,$00,$A0,$01; 9B28 object 9: door, directions 6 -> map 9C
    .byte $90,$9D,$70,$C9,$00,$00,$60,$00,$10,$00; 9B32 object 10: door, directions 9 -> map 9D
    .byte $90,$9D,$70,$C9,$00,$00,$60,$00,$10,$00; 9B3C object 11: door, directions 9 -> map 9D
    .byte $03,$00,$00,$00,$00,$00,$06,$00,$08,$AB; 9B46 object 12: talk, directions 0
    .byte $03,$00,$00,$00,$00,$00,$06,$00,$08,$AE; 9B50 object 13: talk, directions 0
    .byte $03,$00,$00,$00,$00,$00,$06,$00,$08,$AF; 9B5A object 14: talk, directions 0
    .byte $03,$00,$00,$00,$00,$00,$07,$00,$08,$B0; 9B64 object 15: talk, directions 0
    .byte $03,$00,$00,$00,$00,$00,$07,$00,$08,$B1; 9B6E object 16: talk, directions 0
    .byte $03,$00,$00,$00,$00,$00,$07,$00,$08,$B2; 9B78 object 17: talk, directions 0
    .byte $FF                       ; 9B82 end of objects
    .byte $60,$42,$70,$76,$0F,$00,$60,$FF,$B0,$03,$60,$4D,$80,$76,$00,$00; 9B83
    .byte $60,$FF,$B0,$03,$60,$00,$80,$76,$C8,$AC,$60,$00,$B0,$03,$60,$00; 9B93
    .byte $80,$76,$C8,$AC,$70,$00,$B0,$03,$60,$00,$80,$76,$C8,$AC,$80,$00; 9BA3
    .byte $B0,$03,$60,$00,$80,$76,$C8,$AC,$90,$00,$B0,$03,$FF       ; 9BB3
MapObjects_42:
    .byte $C0,$57,$10,$99,$00,$00,$00,$FF,$50,$02; 9BC0 object 0: door, directions C -> map 57
    .byte $90,$57,$10,$99,$00,$00,$80,$01,$10,$02; 9BCA object 1: door, directions 9 -> map 57
    .byte $90,$42,$80,$A9,$09,$00,$70,$00,$00,$02; 9BD4 object 2: door, directions 9 -> map 42
    .byte $90,$42,$70,$C9,$04,$00,$70,$02,$20,$00; 9BDE object 3: door, directions 9 -> map 42
    .byte $60,$42,$70,$36,$08,$00,$80,$01,$90,$02; 9BE8 object 4: door, directions 6 -> map 42
    .byte $60,$42,$70,$36,$02,$00,$70,$00,$C0,$01; 9BF2 object 5: door, directions 6 -> map 42
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00; 9BFC object 6: door, directions 0 -> map 00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00; 9C06 object 7: door, directions 0 -> map 00
    .byte $FF                       ; 9C10 end of objects
MapObjects_43:
    .byte $60,$00,$80,$76,$57,$DB,$60,$00,$E0,$00; 9C11 object 0: door, directions 6 -> map 00
    .byte $60,$00,$80,$76,$57,$DB,$70,$00,$E0,$00; 9C1B object 1: door, directions 6 -> map 00
    .byte $60,$00,$80,$76,$57,$DB,$80,$00,$E0,$00; 9C25 object 2: door, directions 6 -> map 00
    .byte $90,$58,$70,$C9,$00,$00,$70,$01,$70,$00; 9C2F object 3: door, directions 9 -> map 58
    .byte $90,$44,$80,$E9,$01,$00,$40,$01,$00,$00; 9C39 object 4: door, directions 9 -> map 44
    .byte $90,$44,$80,$E9,$01,$00,$90,$00,$00,$00; 9C43 object 5: door, directions 9 -> map 44
    .byte $FF                       ; 9C4D end of objects
MapObjects_44:
    .byte $90,$00,$80,$79,$58,$35,$80,$FF,$00,$00; 9C4E object 0: door, directions 9 -> map 00
    .byte $90,$44,$80,$E9,$01,$00,$80,$FF,$00,$00; 9C58 object 1: door, directions 9 -> map 44
    .byte $60,$43,$80,$16,$00,$C0,$80,$00,$D0,$01; 9C62 object 2: door, directions 6 -> map 43
    .byte $FF                       ; 9C6C end of objects
MapObjects_45:
    .byte $60,$00,$80,$76,$58,$22,$50,$00,$C0,$02; 9C6D object 0: door, directions 6 -> map 00
    .byte $60,$00,$80,$76,$58,$22,$60,$00,$C0,$02; 9C77 object 1: door, directions 6 -> map 00
    .byte $90,$00,$80,$76,$47,$B0,$70,$00,$40,$00; 9C81 object 2: door, directions 9 -> map 00
    .byte $90,$00,$80,$76,$47,$B0,$A0,$01,$00,$00; 9C8B object 3: door, directions 9 -> map 00
    .byte $90,$46,$E0,$7C,$00,$05,$A0,$01,$90,$00; 9C95 object 4: door, directions 9 -> map 46
    .byte $F0,$46,$10,$16,$00,$00,$90,$01,$50,$00; 9C9F object 5: door -> map 46
    .byte $60,$44,$80,$16,$00,$00,$50,$00,$C0,$02; 9CA9 object 6: door, directions 6 -> map 44
    .byte $60,$44,$80,$16,$00,$00,$60,$00,$C0,$02; 9CB3 object 7: door, directions 6 -> map 44
    .byte $90,$59,$80,$C9,$00,$00,$80,$01,$30,$02; 9CBD object 8: door, directions 9 -> map 59
    .byte $FF                       ; 9CC7 end of objects
MapObjects_46:
    .byte $90,$59,$80,$46,$00,$00,$E0,$FF,$60,$02; 9CC8 object 0: door, directions 9 -> map 59
    .byte $F0,$45,$A0,$76,$01,$03,$F0,$00,$C0,$00; 9CD2 object 1: door -> map 45
    .byte $90,$45,$80,$5C,$01,$00,$10,$00,$00,$00; 9CDC object 2: door, directions 9 -> map 45
    .byte $FF                       ; 9CE6 end of objects
MapObjects_47:
    .byte $90,$9F,$70,$83,$00,$00,$10,$F1,$60,$00; 9CE7 object 0: door, directions 9 -> map 9F
    .byte $90,$48,$80,$79,$01,$07,$50,$00,$00,$00; 9CF1 object 1: door, directions 9 -> map 48
    .byte $90,$00,$80,$79,$46,$14,$60,$00,$00,$00; 9CFB object 2: door, directions 9 -> map 00
    .byte $60,$00,$80,$76,$46,$16,$80,$00,$C0,$02; 9D05 object 3: door, directions 6 -> map 00
    .byte $60,$00,$80,$76,$46,$16,$70,$00,$C0,$02; 9D0F object 4: door, directions 6 -> map 00
    .byte $90,$9E,$70,$D9,$00,$00,$B0,$00,$F0,$00; 9D19 object 5: door, directions 9 -> map 9E
    .byte $90,$9F,$70,$C9,$00,$00,$D0,$00,$A0,$01; 9D23 object 6: door, directions 9 -> map 9F
    .byte $90,$A0,$80,$C9,$00,$00,$20,$00,$60,$01; 9D2D object 7: door, directions 9 -> map A0
    .byte $90,$A1,$70,$C9,$00,$00,$30,$00,$80,$02; 9D37 object 8: door, directions 9 -> map A1
    .byte $90,$A2,$80,$C9,$00,$00,$40,$00,$E0,$01; 9D41 object 9: door, directions 9 -> map A2
    .byte $90,$A3,$80,$A9,$00,$00,$D0,$00,$40,$02; 9D4B object 10: door, directions 9 -> map A3
    .byte $03,$00,$00,$00,$00,$00,$03,$00,$0C,$6D; 9D55 object 11: talk, directions 0
    .byte $03,$00,$00,$00,$00,$00,$03,$00,$0C,$6C; 9D5F object 12: talk, directions 0
    .byte $03,$00,$00,$00,$00,$00,$04,$00,$0C,$73; 9D69 object 13: talk, directions 0
    .byte $0F,$00,$00,$00,$00,$00,$05,$0E,$0E,$00; 9D73 object 14: pickup, directions 0 item 0E
    .byte $0F,$00,$00,$00,$00,$00,$06,$0F,$0E,$00; 9D7D object 15: pickup, directions 0 item 0F
    .byte $FF                       ; 9D87 end of objects
    .res 19, $30                                                    ; 9D88
    .byte $FF                                                       ; 9D9B
MapObjects_48:
    .byte $90,$5A,$C0,$36,$00,$00,$80,$F2,$B0,$00; 9D9C object 0: door, directions 9 -> map 5A
    .byte $C0,$48,$F0,$7C,$03,$00,$00,$00,$70,$00; 9DA6 object 1: door, directions C -> map 48
    .byte $C0,$48,$F0,$8C,$03,$00,$00,$00,$80,$00; 9DB0 object 2: door, directions C -> map 48
    .byte $30,$48,$00,$73,$00,$00,$F0,$01,$60,$01; 9DBA object 3: door, directions 3 -> map 48
    .byte $30,$48,$00,$73,$00,$01,$F0,$01,$70,$01; 9DC4 object 4: door, directions 3 -> map 48
    .byte $90,$48,$70,$E9,$02,$00,$70,$01,$00,$00; 9DCE object 5: door, directions 9 -> map 48
    .byte $90,$48,$80,$E9,$02,$00,$80,$01,$00,$00; 9DD8 object 6: door, directions 9 -> map 48
    .byte $60,$48,$80,$16,$00,$F0,$70,$00,$D0,$01; 9DE2 object 7: door, directions 6 -> map 48
    .byte $60,$48,$80,$16,$01,$00,$80,$00,$D0,$01; 9DEC object 8: door, directions 6 -> map 48
    .byte $FF                       ; 9DF6 end of objects
MapObjects_49:
    .byte $90,$33,$80,$76,$01,$00,$70,$FF,$50,$00; 9DF7 object 0: door, directions 9 -> map 33
    .byte $90,$00,$80,$76,$16,$36,$70,$FF,$50,$00; 9E01 object 1: door, directions 9 -> map 00
    .byte $90,$4A,$80,$76,$02,$00,$70,$FF,$50,$00; 9E0B object 2: door, directions 9 -> map 4A
    .byte $60,$00,$80,$76,$26,$45,$70,$00,$E0,$0A; 9E15 object 3: door, directions 6 -> map 00
    .byte $90,$00,$80,$76,$16,$36,$70,$00,$60,$01; 9E1F object 4: door, directions 9 -> map 00
    .byte $90,$49,$80,$E9,$0A,$20,$70,$00,$00,$00; 9E29 object 5: door, directions 9 -> map 49
    .byte $90,$49,$80,$E9,$0A,$20,$70,$02,$00,$00; 9E33 object 6: door, directions 9 -> map 49
    .byte $60,$49,$70,$16,$00,$00,$A0,$01,$B0,$03; 9E3D object 7: door, directions 6 -> map 49
    .byte $C0,$49,$F0,$7C,$02,$09,$00,$00,$50,$00; 9E47 object 8: door, directions C -> map 49
    .byte $30,$49,$00,$53,$00,$00,$F0,$02,$00,$01; 9E51 object 9: door, directions 3 -> map 49
    .byte $C0,$49,$F0,$7C,$02,$02,$00,$00,$40,$01; 9E5B object 10: door, directions C -> map 49
    .byte $30,$49,$00,$73,$00,$0D,$F0,$02,$90,$00; 9E65 object 11: door, directions 3 -> map 49
    .byte $03,$00,$00,$00,$00,$00,$02,$00,$0E,$41; 9E6F object 12: talk, directions 0
    .byte $03,$00,$00,$00,$00,$00,$06,$00,$0E,$40; 9E79 object 13: talk, directions 0
    .byte $FF                       ; 9E83 end of objects
MapObjects_4A:
    .byte $60,$3E,$80,$E9,$02,$00,$80,$FF,$D0,$00; 9E84 object 0: door, directions 6 -> map 3E
    .byte $60,$49,$70,$69,$01,$00,$80,$FF,$D0,$00; 9E8E object 1: door, directions 6 -> map 49
    .byte $60,$A4,$80,$73,$00,$00,$80,$FF,$D0,$00; 9E98 object 2: door, directions 6 -> map A4
    .byte $90,$4B,$70,$E9,$01,$00,$70,$FF,$00,$00; 9EA2 object 3: door, directions 9 -> map 4B
    .byte $60,$00,$80,$76,$16,$3A,$70,$00,$C0,$02; 9EAC object 4: door, directions 6 -> map 00
    .byte $60,$00,$80,$76,$16,$3A,$80,$00,$C0,$02; 9EB6 object 5: door, directions 6 -> map 00
    .byte $90,$4B,$70,$E9,$01,$00,$70,$00,$00,$00; 9EC0 object 6: door, directions 9 -> map 4B
    .byte $90,$4B,$80,$E9,$01,$00,$80,$00,$00,$00; 9ECA object 7: door, directions 9 -> map 4B
    .byte $FF                       ; 9ED4 end of objects
MapObjects_4B:
    .byte $90,$51,$70,$89,$00,$00,$70,$FF,$00,$00; 9ED5 object 0: door, directions 9 -> map 51
    .byte $FF                       ; 9EDF end of objects
MapObjects_4C:
    .byte $90,$4C,$80,$E9,$00,$00,$50,$FF,$70,$00; 9EE0 object 0: door, directions 9 -> map 4C
    .byte $60,$4C,$80,$26,$00,$00,$50,$FF,$70,$00; 9EEA object 1: door, directions 6 -> map 4C
    .byte $60,$0B,$70,$73,$07,$00,$50,$FF,$70,$00; 9EF4 object 2: door, directions 6 -> map 0B
    .byte $03,$00,$00,$00,$00,$00,$05,$00,$00,$E3; 9EFE object 3: talk, directions 0
    .byte $FF                       ; 9F08 end of objects
MapObjects_4D:
    .byte $60,$4E,$70,$73,$00,$00,$50,$FF,$70,$00; 9F09 object 0: door, directions 6 -> map 4E
    .byte $60,$88,$30,$56,$00,$00,$50,$FF,$70,$00; 9F13 object 1: door, directions 6 -> map 88
    .byte $FF                       ; 9F1D end of objects
MapObjects_4E:
    .byte $60,$0F,$60,$46,$00,$00,$70,$00,$E0,$00; 9F1E object 0: door, directions 6 -> map 0F
    .byte $FF                       ; 9F28 end of objects
MapObjects_4F:
    .byte $60,$23,$F0,$86,$00,$63,$A0,$01,$10,$01; 9F29 object 0: door, directions 6 -> map 23
    .byte $90,$25,$70,$99,$00,$C7,$50,$01,$D0,$00; 9F33 object 1: door, directions 9 -> map 25
    .byte $FF                       ; 9F3D end of objects
MapObjects_50:
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00; 9F3E object 0: door, directions 0 -> map 00
    .byte $60,$00,$80,$76,$50,$6A,$C0,$01,$D0,$01; 9F48 object 1: door, directions 6 -> map 00
    .byte $FF                       ; 9F52 end of objects
MapObjects_51:
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00; 9F53 object 0: door, directions 0 -> map 00
    .byte $C0,$00,$70,$86,$EB,$D2,$00,$00,$80,$00; 9F5D object 1: door, directions C -> map 00
    .byte $FF                       ; 9F67 end of objects
MapObjects_52:
    .byte $30,$14,$00,$73,$00,$0D,$F0,$03,$80,$00; 9F68 object 0: door, directions 3 -> map 14
    .byte $C0,$12,$F0,$4C,$01,$00,$00,$00,$80,$00; 9F72 object 1: door, directions C -> map 12
    .byte $FF                       ; 9F7C end of objects
MapObjects_53:
    .byte $30,$35,$40,$6C,$00,$00,$00,$FF,$70,$01; 9F7D object 0: door, directions 3 -> map 35
    .byte $FF                       ; 9F87 end of objects
MapObjects_54:
    .byte $60,$38,$80,$89,$00,$74,$70,$FF,$E0,$00; 9F88 object 0: door, directions 6 -> map 38
    .byte $60,$37,$10,$83,$00,$08,$40,$00,$E0,$00; 9F92 object 1: door, directions 6 -> map 37
    .byte $FF                       ; 9F9C end of objects
MapObjects_55:
    .byte $60,$00,$80,$4C,$82,$60,$70,$FF,$E0,$00; 9F9D object 0: door, directions 6 -> map 00
    .byte $FF                       ; 9FA7 end of objects
MapObjects_56:
    .byte $60,$00,$A0,$56,$C6,$02,$80,$00,$D0,$00; 9FA8 object 0: door, directions 6 -> map 00
    .byte $FF                       ; 9FB2 end of objects
MapObjects_57:
    .byte $30,$42,$80,$46,$09,$00,$F0,$FF,$D0,$00; 9FB3 object 0: door, directions 3 -> map 42
    .byte $30,$41,$70,$E9,$00,$00,$F0,$FF,$D0,$00; 9FBD object 1: door, directions 3 -> map 41
    .byte $60,$42,$80,$46,$09,$00,$10,$00,$A0,$00; 9FC7 object 2: door, directions 6 -> map 42
    .byte $FF                       ; 9FD1 end of objects
MapObjects_58:
    .byte $60,$43,$80,$86,$00,$F0,$70,$00,$C0,$00; 9FD2 object 0: door, directions 6 -> map 43
    .byte $03,$00,$00,$00,$00,$00,$01,$00,$0C,$23; 9FDC object 1: talk, directions 0
    .byte $03,$00,$00,$00,$00,$00,$01,$00,$0C,$24; 9FE6 object 2: talk, directions 0
    .byte $03,$00,$00,$00,$00,$00,$01,$00,$0C,$25; 9FF0 object 3: talk, directions 0
    .byte $FF                       ; 9FFA end of objects
MapObjects_59:
    .byte $60,$45,$80,$66,$05,$00,$80,$00,$C0,$00; 9FFB object 0: door, directions 6 -> map 45
    .byte $FF                       ; A005 end of objects
MapObjects_5A:
    .byte $60,$00,$80,$76,$26,$26,$30,$00,$D0,$00; A006 object 0: door, directions 6 -> map 00
    .byte $FF                       ; A010 end of objects
MapObjects_5B:
    .byte $60,$09,$60,$76,$00,$01,$80,$00,$E0,$00; A011 object 0: door, directions 6 -> map 09
    .byte $FF                       ; A01B end of objects
MapObjects_5C:
    .byte $90,$0A,$70,$96,$00,$00,$40,$FF,$E0,$04; A01C object 0: door, directions 9 -> map 0A
    .byte $90,$60,$70,$46,$00,$00,$20,$FF,$10,$01; A026 object 1: door, directions 9 -> map 60
    .byte $60,$09,$80,$76,$00,$E0,$D0,$00,$C0,$01; A030 object 2: door, directions 6 -> map 09
    .byte $90,$60,$40,$36,$00,$00,$20,$00,$10,$01; A03A object 3: door, directions 9 -> map 60
    .byte $03,$00,$00,$00,$00,$00,$02,$00,$00,$6F; A044 object 4: talk, directions 0
    .byte $03,$00,$00,$00,$00,$00,$05,$00,$00,$73; A04E object 5: talk, directions 0
    .byte $03,$00,$00,$00,$00,$00,$03,$00,$0E,$06; A058 object 6: talk, directions 0
    .byte $03,$00,$00,$00,$00,$00,$01,$00,$0E,$07; A062 object 7: talk, directions 0
    .byte $91,$00,$0E,$46,$47,$00,$D0,$00,$70,$01; A06C object 8: shop, directions 9 kind 00
    .byte $FF                       ; A076 end of objects
MapObjects_5D:
    .byte $60,$09,$70,$86,$00,$0C,$80,$00,$A0,$02; A077 object 0: door, directions 6 -> map 09
    .byte $91,$03,$0E,$4A,$47,$00,$80,$00,$40,$02; A081 object 1: shop, directions 9 kind 03
    .byte $FF                       ; A08B end of objects
MapObjects_5E:
    .byte $60,$09,$80,$86,$00,$1C,$70,$00,$90,$03; A08C object 0: door, directions 6 -> map 09
    .byte $91,$02,$0E,$49,$47,$00,$70,$00,$30,$03; A096 object 1: shop, directions 9 kind 02
    .byte $FF                       ; A0A0 end of objects
MapObjects_5F:
    .byte $60,$09,$80,$86,$00,$3C,$70,$00,$80,$04; A0A1 object 0: door, directions 6 -> map 09
    .byte $91,$01,$0E,$48,$47,$00,$70,$00,$30,$04; A0AB object 1: shop, directions 9 kind 01
    .byte $FF                       ; A0B5 end of objects
MapObjects_60:
    .byte $90,$5C,$20,$26,$00,$00,$40,$00,$E0,$04; A0B6 object 0: door, directions 9 -> map 5C
    .byte $FF                       ; A0C0 end of objects
MapObjects_61:
    .byte $90,$66,$40,$26,$00,$00,$40,$FF,$10,$00; A0C1 object 0: door, directions 9 -> map 66
    .byte $60,$11,$80,$76,$00,$93,$80,$00,$E0,$00; A0CB object 1: door, directions 6 -> map 11
    .byte $90,$66,$40,$26,$00,$00,$40,$00,$10,$00; A0D5 object 2: door, directions 9 -> map 66
    .byte $FF                       ; A0DF end of objects
MapObjects_62:
    .byte $60,$11,$80,$76,$00,$6B,$70,$00,$B0,$01; A0E0 object 0: door, directions 6 -> map 11
    .byte $91,$02,$0E,$49,$47,$00,$70,$00,$50,$01; A0EA object 1: shop, directions 9 kind 02
    .byte $FF                       ; A0F4 end of objects
MapObjects_63:
    .byte $60,$11,$80,$76,$02,$60,$80,$00,$A0,$02; A0F5 object 0: door, directions 6 -> map 11
    .byte $91,$03,$0E,$4A,$47,$00,$80,$00,$30,$02; A0FF object 1: shop, directions 9 kind 03
    .byte $FF                       ; A109 end of objects
MapObjects_64:
    .byte $60,$11,$50,$96,$02,$00,$70,$00,$90,$03; A10A object 0: door, directions 6 -> map 11
    .byte $91,$01,$0E,$48,$47,$00,$70,$00,$40,$03; A114 object 1: shop, directions 9 kind 01
    .byte $FF                       ; A11E end of objects
MapObjects_65:
    .byte $60,$11,$80,$A6,$02,$D0,$80,$00,$80,$04; A11F object 0: door, directions 6 -> map 11
    .byte $92,$00,$00,$00,$00,$00,$80,$00,$20,$04; A129 object 1: inn, directions 9
    .byte $91,$00,$0E,$46,$47,$00,$C0,$00,$20,$04; A133 object 2: shop, directions 9 kind 00
    .byte $FF                       ; A13D end of objects
MapObjects_66:
    .byte $90,$61,$40,$16,$00,$00,$40,$00,$D0,$04; A13E object 0: door, directions 9 -> map 61
    .byte $FF                       ; A148 end of objects
MapObjects_67:
    .byte $60,$14,$80,$76,$00,$45,$70,$00,$C0,$00; A149 object 0: door, directions 6 -> map 14
    .byte $91,$02,$0E,$49,$47,$00,$70,$00,$60,$00; A153 object 1: shop, directions 9 kind 02
    .byte $FF                       ; A15D end of objects
MapObjects_68:
    .byte $60,$14,$50,$76,$00,$08,$80,$00,$C0,$01; A15E object 0: door, directions 6 -> map 14
    .byte $03,$00,$00,$00,$00,$00,$04,$00,$0E,$0E; A168 object 1: talk, directions 0
    .byte $FF                       ; A172 end of objects
MapObjects_69:
    .byte $60,$14,$90,$76,$01,$08,$80,$00,$A0,$02; A173 object 0: door, directions 6 -> map 14
    .byte $92,$00,$00,$00,$00,$00,$80,$00,$40,$02; A17D object 1: inn, directions 9
    .byte $91,$00,$0E,$46,$47,$00,$C0,$00,$40,$02; A187 object 2: shop, directions 9 kind 00
    .byte $FF                       ; A191 end of objects
MapObjects_6A:
    .byte $60,$14,$40,$76,$00,$0D,$40,$00,$A0,$03; A192 object 0: door, directions 6 -> map 14
    .byte $FF                       ; A19C end of objects
MapObjects_6B:
    .byte $60,$6D,$80,$76,$00,$00,$70,$FF,$C0,$00; A19D object 0: door, directions 6 -> map 6D
    .byte $60,$27,$80,$76,$00,$04,$70,$FF,$C0,$00; A1A7 object 1: door, directions 6 -> map 27
    .byte $60,$16,$80,$16,$00,$00,$70,$00,$C0,$00; A1B1 object 2: door, directions 6 -> map 16
    .byte $FF                       ; A1BB end of objects
MapObjects_6C:
    .byte $60,$6B,$80,$76,$00,$00,$70,$FF,$C0,$00; A1BC object 0: door, directions 6 -> map 6B
    .byte $30,$16,$00,$43,$00,$00,$F0,$00,$60,$01; A1C6 object 1: door, directions 3 -> map 16
    .byte $FF                       ; A1D0 end of objects
MapObjects_6D:
    .byte $60,$16,$E0,$26,$00,$00,$80,$00,$B0,$02; A1D1 object 0: door, directions 6 -> map 16
    .byte $FF                       ; A1DB end of objects
MapObjects_6E:
    .byte $60,$2A,$50,$96,$00,$05,$40,$00,$D0,$00; A1DC object 0: door, directions 6 -> map 2A
    .byte $03,$00,$00,$00,$00,$00,$05,$00,$05,$8C; A1E6 object 1: talk, directions 0
    .byte $FF                       ; A1F0 end of objects
MapObjects_6F:
    .byte $60,$2A,$20,$A6,$00,$00,$80,$00,$B0,$01; A1F1 object 0: door, directions 6 -> map 2A
    .byte $91,$03,$0E,$4A,$47,$00,$80,$00,$50,$01; A1FB object 1: shop, directions 9 kind 03
    .byte $FF                       ; A205 end of objects
MapObjects_70:
    .byte $60,$2A,$70,$A6,$00,$00,$70,$00,$A0,$02; A206 object 0: door, directions 6 -> map 2A
    .byte $91,$02,$0E,$49,$47,$00,$70,$00,$40,$02; A210 object 1: shop, directions 9 kind 02
    .byte $FF                       ; A21A end of objects
MapObjects_71:
    .byte $60,$2A,$C0,$A6,$00,$00,$70,$00,$90,$03; A21B object 0: door, directions 6 -> map 2A
    .byte $91,$01,$0E,$48,$47,$00,$70,$00,$40,$03; A225 object 1: shop, directions 9 kind 01
    .byte $FF                       ; A22F end of objects
MapObjects_72:
    .byte $60,$2A,$C0,$36,$00,$0E,$80,$00,$90,$04; A230 object 0: door, directions 6 -> map 2A
    .byte $FF                       ; A23A end of objects
MapObjects_73:
    .byte $60,$2A,$30,$96,$02,$00,$80,$00,$70,$05; A23B object 0: door, directions 6 -> map 2A
    .byte $92,$00,$00,$00,$00,$00,$80,$00,$10,$05; A245 object 1: inn, directions 9
    .byte $91,$00,$0E,$46,$47,$00,$C0,$00,$10,$05; A24F object 2: shop, directions 9 kind 00
    .byte $FF                       ; A259 end of objects
MapObjects_74:
    .byte $30,$2B,$30,$B6,$00,$00,$80,$00,$B0,$00; A25A object 0: door, directions 3 -> map 2B
    .byte $03,$00,$00,$00,$00,$00,$06,$00,$05,$8E; A264 object 1: talk, directions 0
    .byte $03,$00,$00,$00,$00,$00,$06,$00,$05,$8F; A26E object 2: talk, directions 0
    .byte $03,$00,$00,$00,$00,$00,$06,$00,$05,$90; A278 object 3: talk, directions 0
    .byte $FF                       ; A282 end of objects
MapObjects_75:
    .byte $60,$2B,$B0,$96,$00,$00,$70,$00,$C0,$01; A283 object 0: door, directions 6 -> map 2B
    .byte $03,$00,$00,$00,$00,$00,$05,$00,$05,$A9; A28D object 1: talk, directions 0
    .byte $03,$00,$00,$00,$00,$00,$05,$00,$05,$AA; A297 object 2: talk, directions 0
    .byte $FF                       ; A2A1 end of objects
MapObjects_76:
    .byte $60,$2E,$80,$66,$00,$60,$80,$00,$D0,$00; A2A2 object 0: door, directions 6 -> map 2E
    .byte $03,$00,$00,$00,$00,$00,$02,$00,$05,$FD; A2AC object 1: talk, directions 0
    .byte $FF                       ; A2B6 end of objects
MapObjects_77:
    .byte $60,$2E,$A0,$76,$00,$F4,$30,$00,$A0,$01; A2B7 object 0: door, directions 6 -> map 2E
    .byte $03,$00,$00,$00,$00,$00,$03,$00,$05,$FE; A2C1 object 1: talk, directions 0
    .byte $FF                       ; A2CB end of objects
MapObjects_78:
    .byte $60,$2E,$50,$89,$03,$00,$70,$FF,$B0,$02; A2CC object 0: door, directions 6 -> map 2E
    .byte $60,$2E,$A0,$76,$01,$0D,$70,$00,$B0,$02; A2D6 object 1: door, directions 6 -> map 2E
    .byte $FF                       ; A2E0 end of objects
MapObjects_79:
    .byte $60,$30,$80,$96,$00,$40,$80,$00,$C0,$00; A2E1 object 0: door, directions 6 -> map 30
    .byte $92,$00,$00,$00,$00,$00,$80,$00,$60,$00; A2EB object 1: inn, directions 9
    .byte $91,$00,$0E,$46,$47,$00,$C0,$00,$60,$00; A2F5 object 2: shop, directions 9 kind 00
    .byte $FF                       ; A2FF end of objects
MapObjects_7A:
    .byte $60,$30,$80,$96,$00,$E0,$80,$00,$B0,$01; A300 object 0: door, directions 6 -> map 30
    .byte $91,$03,$0E,$4A,$47,$00,$80,$00,$50,$01; A30A object 1: shop, directions 9 kind 03
    .byte $FF                       ; A314 end of objects
MapObjects_7B:
    .byte $60,$30,$C0,$96,$03,$00,$70,$00,$A0,$02; A315 object 0: door, directions 6 -> map 30
    .byte $91,$01,$0E,$48,$47,$00,$70,$00,$50,$02; A31F object 1: shop, directions 9 kind 01
    .byte $FF                       ; A329 end of objects
MapObjects_7C:
    .byte $60,$30,$80,$96,$02,$10,$70,$00,$90,$03; A32A object 0: door, directions 6 -> map 30
    .byte $91,$02,$0E,$49,$47,$00,$70,$00,$30,$03; A334 object 1: shop, directions 9 kind 02
    .byte $FF                       ; A33E end of objects
MapObjects_7D:
    .byte $60,$30,$80,$96,$01,$C0,$70,$FF,$80,$04; A33F object 0: door, directions 6 -> map 30
    .byte $60,$30,$80,$96,$01,$C0,$70,$00,$80,$04; A349 object 1: door, directions 6 -> map 30
    .byte $FF                       ; A353 end of objects
MapObjects_7E:
    .byte $60,$34,$80,$86,$01,$B6,$70,$00,$B0,$00; A354 object 0: door, directions 6 -> map 34
    .byte $03,$00,$00,$00,$00,$00,$01,$00,$06,$93; A35E object 1: talk, directions 0
    .byte $91,$03,$00,$84,$85,$00,$70,$00,$90,$00; A368 object 2: shop, directions 9 kind 03
    .byte $FF                       ; A372 end of objects
MapObjects_7F:
    .byte $60,$34,$80,$76,$02,$0B,$50,$00,$B0,$01; A373 object 0: door, directions 6 -> map 34
    .byte $91,$02,$0E,$49,$47,$00,$80,$00,$90,$01; A37D object 1: shop, directions 9 kind 02
    .byte $FF                       ; A387 end of objects
MapObjects_80:
    .byte $60,$34,$80,$76,$01,$14,$70,$00,$A0,$02; A388 object 0: door, directions 6 -> map 34
    .byte $03,$00,$00,$00,$00,$00,$02,$00,$06,$8F; A392 object 1: talk, directions 0
    .byte $91,$01,$0E,$48,$47,$00,$70,$00,$50,$02; A39C object 2: shop, directions 9 kind 01
    .byte $FF                       ; A3A6 end of objects
MapObjects_81:
    .byte $60,$34,$80,$76,$01,$D3,$80,$00,$90,$03; A3A7 object 0: door, directions 6 -> map 34
    .byte $03,$00,$00,$00,$00,$00,$03,$00,$06,$91; A3B1 object 1: talk, directions 0
    .byte $92,$00,$00,$00,$00,$00,$80,$00,$30,$03; A3BB object 2: inn, directions 9
    .byte $91,$00,$0E,$46,$47,$00,$C0,$00,$30,$03; A3C5 object 3: shop, directions 9 kind 00
    .byte $FF                       ; A3CF end of objects
MapObjects_82:
    .byte $60,$37,$50,$36,$00,$00,$70,$00,$E0,$00; A3D0 object 0: door, directions 6 -> map 37
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00; A3DA object 1: door, directions 0 -> map 00
    .byte $FF                       ; A3E4 end of objects
MapObjects_83:
    .byte $60,$37,$E0,$7A,$01,$0A,$70,$00,$D0,$01; A3E5 object 0: door, directions 6 -> map 37
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00; A3EF object 1: door, directions 0 -> map 00
    .byte $FF                       ; A3F9 end of objects
MapObjects_84:
    .byte $60,$37,$80,$36,$00,$50,$70,$00,$C0,$02; A3FA object 0: door, directions 6 -> map 37
    .byte $60,$37,$80,$36,$00,$50,$80,$00,$C0,$02; A404 object 1: door, directions 6 -> map 37
    .byte $00,$00,$00,$00,$00,$00,$02,$00,$07,$14; A40E object 2: door, directions 0 -> map 00
    .byte $03,$00,$00,$00,$00,$00,$03,$00,$07,$15; A418 object 3: talk, directions 0
    .byte $FF                       ; A422 end of objects
MapObjects_85:
    .byte $60,$37,$80,$76,$00,$7A,$70,$00,$B0,$03; A423 object 0: door, directions 6 -> map 37
    .byte $60,$37,$80,$76,$00,$7A,$80,$00,$B0,$03; A42D object 1: door, directions 6 -> map 37
    .byte $FF                       ; A437 end of objects
MapObjects_86:
    .byte $60,$00,$80,$76,$A5,$8B,$70,$FF,$C0,$00; A438 object 0: door, directions 6 -> map 00
    .byte $60,$38,$80,$75,$04,$10,$70,$00,$C0,$00; A442 object 1: door, directions 6 -> map 38
    .byte $FF                       ; A44C end of objects
MapObjects_87:
    .byte $60,$38,$B0,$96,$04,$F0,$B0,$00,$C0,$01; A44D object 0: door, directions 6 -> map 38
    .byte $C0,$38,$80,$7C,$04,$D0,$20,$00,$90,$01; A457 object 1: door, directions C -> map 38
    .byte $FF                       ; A461 end of objects
MapObjects_88:
    .byte $60,$3A,$20,$66,$00,$00,$80,$00,$C0,$00; A462 object 0: door, directions 6 -> map 3A
    .byte $92,$00,$00,$00,$00,$00,$80,$00,$60,$00; A46C object 1: inn, directions 9
    .byte $91,$00,$0E,$46,$47,$00,$C0,$00,$60,$00; A476 object 2: shop, directions 9 kind 00
    .byte $FF                       ; A480 end of objects
MapObjects_89:
    .byte $60,$3A,$B0,$76,$00,$02,$70,$00,$B0,$01; A481 object 0: door, directions 6 -> map 3A
    .byte $91,$02,$0E,$49,$47,$00,$70,$00,$50,$01; A48B object 1: shop, directions 9 kind 02
    .byte $FF                       ; A495 end of objects
MapObjects_8A:
    .byte $60,$3A,$30,$76,$00,$06,$70,$00,$A0,$02; A496 object 0: door, directions 6 -> map 3A
    .byte $91,$01,$0E,$48,$47,$00,$70,$00,$40,$02; A4A0 object 1: shop, directions 9 kind 01
    .byte $FF                       ; A4AA end of objects
MapObjects_8B:
    .byte $60,$3A,$E0,$76,$00,$07,$80,$00,$90,$03; A4AB object 0: door, directions 6 -> map 3A
    .byte $91,$03,$0E,$4A,$47,$00,$80,$00,$30,$03; A4B5 object 1: shop, directions 9 kind 03
    .byte $FF                       ; A4BF end of objects
MapObjects_8C:
    .byte $60,$3A,$D0,$46,$00,$00,$50,$FF,$90,$04; A4C0 object 0: door, directions 6 -> map 3A
    .byte $60,$3A,$D0,$46,$00,$00,$50,$00,$90,$04; A4CA object 1: door, directions 6 -> map 3A
    .byte $03,$00,$00,$00,$00,$00,$03,$00,$07,$EC; A4D4 object 2: talk, directions 0
    .byte $03,$00,$00,$00,$00,$00,$04,$00,$07,$ED; A4DE object 3: talk, directions 0
    .byte $FF                       ; A4E8 end of objects
MapObjects_8D:
    .byte $60,$3B,$80,$76,$00,$43,$20,$00,$D0,$00; A4E9 object 0: door, directions 6 -> map 3B
    .byte $FF                       ; A4F3 end of objects
MapObjects_8E:
    .byte $60,$3B,$80,$76,$02,$50,$A0,$00,$A0,$01; A4F4 object 0: door, directions 6 -> map 3B
    .byte $FF                       ; A4FE end of objects
    .byte $F0,$3B,$80,$76,$01,$0A,$80,$00,$80,$02,$FF               ; A4FF
MapObjects_90:
    .byte $60,$3B,$80,$76,$00,$CD,$80,$00,$90,$03; A50A object 0: door, directions 6 -> map 3B
    .byte $92,$00,$00,$00,$00,$00,$80,$00,$30,$03; A514 object 1: inn, directions 9
    .byte $91,$00,$0E,$46,$47,$00,$C0,$00,$30,$03; A51E object 2: shop, directions 9 kind 00
    .byte $FF                       ; A528 end of objects
MapObjects_91:
    .byte $60,$3E,$70,$56,$00,$00,$70,$00,$D0,$00; A529 object 0: door, directions 6 -> map 3E
    .byte $FF                       ; A533 end of objects
MapObjects_92:
    .byte $60,$3E,$80,$76,$00,$27,$80,$00,$B0,$01; A534 object 0: door, directions 6 -> map 3E
    .byte $91,$03,$0A,$B9,$BA,$00,$80,$00,$50,$01; A53E object 1: shop, directions 9 kind 03
    .byte $FF                       ; A548 end of objects
MapObjects_93:
    .byte $60,$3E,$80,$76,$00,$47,$70,$00,$A0,$02; A549 object 0: door, directions 6 -> map 3E
    .byte $91,$02,$0A,$B7,$B8,$00,$70,$00,$40,$02; A553 object 1: shop, directions 9 kind 02
    .byte $FF                       ; A55D end of objects
MapObjects_94:
    .byte $60,$3E,$80,$76,$00,$67,$70,$00,$90,$03; A55E object 0: door, directions 6 -> map 3E
    .byte $91,$01,$0A,$B5,$B6,$00,$70,$00,$30,$03; A568 object 1: shop, directions 9 kind 01
    .byte $FF                       ; A572 end of objects
MapObjects_95:
    .byte $60,$3E,$80,$76,$00,$5C,$80,$00,$A0,$04; A573 object 0: door, directions 6 -> map 3E
    .byte $FF                       ; A57D end of objects
MapObjects_96:
    .byte $60,$3E,$B0,$76,$01,$0D,$80,$00,$70,$05; A57E object 0: door, directions 6 -> map 3E
    .byte $92,$00,$00,$00,$00,$00,$80,$00,$10,$05; A588 object 1: inn, directions 9
    .byte $91,$00,$0A,$B3,$B4,$00,$C0,$00,$10,$05; A592 object 2: shop, directions 9 kind 00
    .byte $FF                       ; A59C end of objects
MapObjects_97:
    .byte $60,$3E,$80,$A6,$02,$50,$90,$00,$80,$06; A59D object 0: door, directions 6 -> map 3E
    .byte $FF                       ; A5A7 end of objects
MapObjects_98:
    .byte $60,$40,$90,$D6,$02,$00,$80,$00,$C0,$00; A5A8 object 0: door, directions 6 -> map 40
    .byte $92,$00,$00,$00,$00,$00,$80,$00,$60,$00; A5B2 object 1: inn, directions 9
    .byte $91,$00,$0E,$46,$47,$00,$C0,$00,$60,$00; A5BC object 2: shop, directions 9 kind 00
    .byte $FF                       ; A5C6 end of objects
MapObjects_99:
    .byte $60,$40,$20,$A6,$02,$00,$70,$00,$B0,$01; A5C7 object 0: door, directions 6 -> map 40
    .byte $91,$02,$0E,$49,$47,$00,$70,$00,$50,$01; A5D1 object 1: shop, directions 9 kind 02
    .byte $FF                       ; A5DB end of objects
MapObjects_9A:
    .byte $60,$40,$B0,$76,$02,$00,$80,$00,$A0,$02; A5DC object 0: door, directions 6 -> map 40
    .byte $91,$03,$0E,$4A,$47,$00,$80,$00,$40,$02; A5E6 object 1: shop, directions 9 kind 03
    .byte $FF                       ; A5F0 end of objects
MapObjects_9B:
    .byte $60,$40,$C0,$76,$00,$0E,$70,$00,$90,$03; A5F1 object 0: door, directions 6 -> map 40
    .byte $91,$01,$0E,$48,$47,$00,$70,$00,$40,$03; A5FB object 1: shop, directions 9 kind 01
    .byte $FF                       ; A605 end of objects
MapObjects_9C:
    .byte $90,$40,$10,$76,$01,$09,$30,$FF,$F0,$03; A606 object 0: door, directions 9 -> map 40
    .byte $60,$40,$10,$69,$01,$04,$30,$FF,$90,$04; A610 object 1: door, directions 6 -> map 40
    .byte $60,$40,$10,$79,$01,$03,$60,$00,$A0,$04; A61A object 2: door, directions 6 -> map 40
    .byte $90,$40,$10,$76,$01,$09,$80,$00,$F0,$03; A624 object 3: door, directions 9 -> map 40
    .byte $FF                       ; A62E end of objects
MapObjects_9D:
    .byte $60,$40,$60,$26,$00,$00,$70,$00,$70,$05; A62F object 0: door, directions 6 -> map 40
    .byte $60,$40,$60,$26,$00,$00,$80,$00,$70,$05; A639 object 1: door, directions 6 -> map 40
    .byte $FF                       ; A643 end of objects
MapObjects_9E:
    .byte $60,$47,$B0,$86,$00,$08,$70,$00,$D0,$00; A644 object 0: door, directions 6 -> map 47
    .byte $03,$00,$00,$00,$00,$00,$03,$00,$0A,$88; A64E object 1: talk, directions 0
    .byte $03,$00,$00,$00,$00,$00,$03,$00,$0A,$89; A658 object 2: talk, directions 0
    .byte $FF                       ; A662 end of objects
MapObjects_9F:
    .byte $60,$47,$D0,$76,$01,$05,$70,$00,$B0,$01; A663 object 0: door, directions 6 -> map 47
    .byte $91,$01,$0E,$48,$47,$00,$70,$00,$50,$01; A66D object 1: shop, directions 9 kind 01
    .byte $FF                       ; A677 end of objects
MapObjects_A0:
    .byte $60,$47,$20,$76,$01,$01,$80,$00,$A0,$02; A678 object 0: door, directions 6 -> map 47
    .byte $91,$03,$0E,$4A,$47,$00,$80,$00,$40,$02; A682 object 1: shop, directions 9 kind 03
    .byte $FF                       ; A68C end of objects
MapObjects_A1:
    .byte $60,$47,$30,$B6,$02,$00,$70,$00,$90,$03; A68D object 0: door, directions 6 -> map 47
    .byte $91,$02,$0E,$49,$47,$00,$70,$00,$30,$03; A697 object 1: shop, directions 9 kind 02
    .byte $FF                       ; A6A1 end of objects
MapObjects_A2:
    .byte $60,$47,$40,$76,$01,$09,$80,$00,$80,$04; A6A2 object 0: door, directions 6 -> map 47
    .byte $92,$00,$00,$00,$00,$00,$80,$00,$20,$04; A6AC object 1: inn, directions 9
    .byte $91,$00,$0E,$46,$47,$00,$C0,$00,$20,$04; A6B6 object 2: shop, directions 9 kind 00
MapObjectLists_A3:
    .byte $03,$00,$00,$00,$00,$00,$04,$00,$0C,$71; A6C0 object 3: talk, directions 0
    .byte $FF                       ; A6CA end of objects
    .byte $60,$47,$D0,$86,$01,$0E,$80,$00,$80,$05,$03,$00,$00,$00,$00,$00; A6CB
    .byte $01,$00,$0C,$6E,$03,$00,$00,$00,$00,$00,$02,$00,$0E,$39,$FF; A6DB
MapObjects_A4:
    .byte $60,$4A,$70,$66,$02,$00,$C0,$FF,$60,$05; A6EA object 0: door, directions 6 -> map 4A
    .byte $FF                       ; A6F4 end of objects
MapObjects_A5:
    .byte $90,$59,$80,$C9,$00,$00,$E0,$00,$60,$02; A6F5 object 0: door, directions 9 -> map 59
    .byte $90,$01,$80,$79,$01,$00,$E0,$00,$A0,$00; A6FF object 1: door, directions 9 -> map 01
    .byte $FF                       ; A709 end of objects
    .res 27, $FF                                                    ; A70A
D8004_B01_00:
    .word Screen_7_obj, Screen_7_bg, Screen_7_nam, D8004_B01_00_03                                ; A725
    .word Screen_8_bg, Screen_8_bg, Screen_8_nam, D8004_B01_00_07                                ; A72D
    .word Screen_9_bg, Screen_9_bg, Screen_9_nam, D8004_B01_00_0B                                ; A735
    .word Screen_10_bg, Screen_10_bg, Screen_10_nam, D8004_B01_00_0F                                ; A73D
    .word Screen_11_bg, Screen_11_bg, Screen_11_nam, D8004_B01_00_13                                ; A745
Screen_7_obj:
    .incbin "gfx/screens/7_obj.chr"         ; A74D-B37C (3120 bytes)
Screen_7_bg:
    .incbin "gfx/screens/7_bg.chr"          ; B37D-BCEC (2416 bytes)
Screen_7_nam:
    .incbin "gfx/screens/7.nam"             ; BCED-C0EC (1024 bytes)
D8004_B01_00_03:
    .byte $0E,$20,$1B,$2C,$0E,$0B,$1B,$2C,$0E,$20,$10,$00,$0E,$20,$10,$00; C0ED
    .byte $0F,$10,$30,$0F,$0F,$10,$30,$0F,$0F,$31,$10,$0F,$0F,$10,$30,$0F; C0FD
Screen_8_bg:
    .incbin "gfx/screens/8_bg.chr"          ; C10D-C3BC (688 bytes)
Screen_8_nam:
    .incbin "gfx/screens/8.nam"             ; C3BD-C7BC (1024 bytes)
D8004_B01_00_07:
    .byte $0F,$30,$00,$02,$0F,$30,$29,$02,$0F,$0F,$0F,$0F,$0F,$0F,$0F,$0F; C7BD
    .byte $0F,$17,$30,$36,$0F,$17,$30,$36,$0F,$17,$30,$36,$0F,$17,$30,$36; C7CD
Screen_9_bg:
    .incbin "gfx/screens/9_bg.chr"          ; C7DD-C87C (160 bytes)
Screen_9_nam:
    .incbin "gfx/screens/9.nam"             ; C87D-CC7C (1024 bytes)
D8004_B01_00_0B:
    .byte $0F,$30,$00,$02,$0F,$30,$29,$02,$0F,$0F,$0F,$0F,$0F,$0F,$0F,$0F; CC7D
    .byte $0F,$17,$30,$36,$0F,$17,$30,$36,$0F,$17,$30,$36,$0F,$17,$30,$36; CC8D
Screen_10_bg:
    .incbin "gfx/screens/10_bg.chr"         ; CC9D-CDBC (288 bytes)
Screen_10_nam:
    .incbin "gfx/screens/10.nam"            ; CDBD-D1BC (1024 bytes)
D8004_B01_00_0F:
    .byte $0F,$30,$10,$11,$0F,$30,$29,$11,$0F,$0F,$0F,$0F,$0F,$0F,$0F,$0F; D1BD
    .byte $0F,$17,$30,$36,$0F,$17,$30,$36,$0F,$17,$30,$36,$0F,$17,$30,$36; D1CD
Screen_11_bg:
    .incbin "gfx/screens/11_bg.chr"         ; D1DD-D37C (416 bytes)
Screen_11_nam:
    .incbin "gfx/screens/11.nam"            ; D37D-D77C (1024 bytes)
D8004_B01_00_13:
    .byte $0F,$30,$00,$02,$0F,$30,$29,$02,$0F,$0F,$0F,$0F,$0F,$0F,$0F,$0F; D77D
    .byte $0F,$17,$30,$36,$0F,$17,$30,$36,$0F,$17,$30,$36,$0F,$17,$30,$36; D78D
; 65 words: 0 -> D81F (FF)
AnimScriptPtrs:
    .word AnimScript_00, AnimScript_01, AnimScript_01, AnimScript_01; D79D
    .word AnimScript_01, AnimScript_01, AnimScript_01, AnimScript_01; D7A5
    .word AnimScript_01, AnimScript_01, AnimScript_01, AnimScript_01; D7AD
    .word AnimScript_01, AnimScript_01, AnimScript_01, AnimScript_01; D7B5
    .word AnimScript_01, AnimScript_01, AnimScript_01, AnimScript_01; D7BD
    .word AnimScript_01, AnimScript_01, AnimScript_01, AnimScript_01; D7C5
    .word AnimScript_01, AnimScript_01, AnimScript_01, AnimScript_01; D7CD
    .word AnimScript_01, AnimScript_01, AnimScript_01, AnimScript_01; D7D5
    .word AnimScript_01, AnimScript_01, AnimScript_01, AnimScript_01; D7DD
    .word AnimScript_01, AnimScript_01, AnimScript_01, AnimScript_01; D7E5
    .word AnimScript_01, AnimScript_01, AnimScript_01, AnimScript_01; D7ED
    .word AnimScript_01, AnimScript_01, AnimScript_01, AnimScript_01; D7F5
    .word AnimScript_01, AnimScript_01, AnimScript_01, AnimScript_01; D7FD
    .word AnimScript_01, AnimScript_01, AnimScript_01, AnimScript_01; D805
    .word AnimScript_01, AnimScript_01, AnimScript_01, AnimScript_01; D80D
    .word AnimScript_01, AnimScript_01, AnimScript_01, AnimScript_01; D815
    .word AnimScript_01                                             ; D81D
AnimScript_00:
    .byte $FF                       ; D81F end
AnimScript_01:
    .byte $01,$00,$00,$00           ; D820 anim op 1
    .byte $07,$FF                   ; D824 anim op 7
    .byte $02,$02                   ; D826 anim op 2
    .byte $03                       ; D828 anim op 3
    .byte $02,$01                   ; D829 anim op 2
    .byte $01,$01,$00,$00           ; D82B anim op 1
    .byte $02,$03                   ; D82F anim op 2
    .byte $03                       ; D831 anim op 3
    .byte $02,$01                   ; D832 anim op 2
    .byte $01,$02,$00,$00           ; D834 anim op 1
    .byte $02,$03                   ; D838 anim op 2
    .byte $03                       ; D83A anim op 3
    .byte $02,$01                   ; D83B anim op 2
    .byte $FF                       ; D83D end
    .byte $FF,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00; D83E
    .res 162, $00                                                   ; D84E
    .byte $10,$15,$19,$08,$21,$01,$03,$15,$12,$05,$03,$12,$15,$21,$20,$09; D8F0
    .byte $14,$07,$03,$12,$15,$21,$20,$09,$14,$07,$00,$00,$00,$00,$00,$00; D900
    .res 3312, $00                                                  ; D910
MapObjects_22:
    .byte $60,$21,$30,$36,$00,$73,$A0,$01,$00,$01; E600 object 0: door, directions 6 -> map 21
    .byte $90,$23,$E0,$79,$00,$C7,$50,$01,$C0,$00; E60A object 1: door, directions 9 -> map 23
    .byte $91,$00,$0A,$8E,$8F,$00,$C0,$01,$E0,$00; E614 object 2: shop, directions 9 kind 00
    .byte $03,$00,$00,$00,$00,$00,$01,$00,$0A,$90; E61E object 3: talk, directions 0
    .byte $03,$00,$00,$00,$00,$00,$01,$00,$0A,$91; E628 object 4: talk, directions 0
    .byte $FF                       ; E632 end of objects
    .byte $FF                                                       ; E633
MapObjects_21:
    .byte $60,$20,$80,$76,$00,$63,$D0,$00,$B0,$00; E634 object 0: door, directions 6 -> map 20
    .byte $90,$22,$A0,$99,$01,$07,$A0,$00,$60,$00; E63E object 1: door, directions 9 -> map 22
    .byte $03,$00,$00,$00,$00,$00,$05,$00,$04,$51; E648 object 2: talk, directions 0
    .byte $03,$00,$00,$00,$00,$00,$05,$00,$04,$52; E652 object 3: talk, directions 0
    .byte $03,$00,$00,$00,$00,$00,$04,$00,$04,$53; E65C object 4: talk, directions 0
    .byte $03,$00,$00,$00,$00,$00,$04,$00,$04,$54; E666 object 5: talk, directions 0
    .byte $91,$03,$0A,$92,$93,$00,$10,$00,$10,$01; E670 object 6: shop, directions 9 kind 03
    .byte $91,$02,$0A,$94,$95,$00,$50,$01,$30,$01; E67A object 7: shop, directions 9 kind 02
    .byte $FF                       ; E684 end of objects
    .byte $FF,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00; E685
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00               ; E695
MapObjects_8F:
    .byte $F0,$41,$30,$99,$03,$00,$80,$00,$80,$02; E6A0 object 0: door -> map 41
    .byte $03,$00,$00,$00,$00,$00,$07,$00,$0A,$B0; E6AA object 1: talk, directions 0
    .byte $FF                       ; E6B4 end of objects
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00               ; E6B5
MapObjects_41:
    .byte $60,$42,$70,$76,$0F,$00,$60,$FF,$B0,$03; E6C0 object 0: door, directions 6 -> map 42
    .byte $60,$4D,$80,$76,$00,$00,$60,$FF,$B0,$03; E6CA object 1: door, directions 6 -> map 4D
    .byte $60,$00,$80,$76,$C8,$AC,$60,$00,$B0,$03; E6D4 object 2: door, directions 6 -> map 00
    .byte $60,$00,$80,$76,$C8,$AC,$70,$00,$B0,$03; E6DE object 3: door, directions 6 -> map 00
    .byte $60,$00,$80,$76,$C8,$AC,$80,$00,$B0,$03; E6E8 object 4: door, directions 6 -> map 00
    .byte $60,$00,$80,$76,$C8,$AC,$90,$00,$B0,$03; E6F2 object 5: door, directions 6 -> map 00
    .byte $F0,$8F,$80,$A9,$C8,$00,$30,$00,$70,$03; E6FC object 6: door -> map 8F
    .byte $FF                       ; E706 end of objects
    .res 57, $00                                                    ; E707
    .byte $10,$15,$19,$08,$21,$01,$03,$15,$12,$05,$03,$12,$15,$21,$20,$09; E740
    .byte $14,$07,$03,$12,$15,$21,$20,$09,$14,$07,$00,$00,$00,$00,$00,$00; E750
    .res 2464, $00                                                  ; E760
; copied to 0500 by the animated-tile loaders
AnimTileData:
    .word AnimTileData_00, $FFFF                                                ; F100
    .byte $40                                                       ; F104
AnimTileData_00:
    .word AnimTiles_F113, AnimTiles_F113, AnimTiles_F213, AnimTiles_F313                                ; F105
    .word AnimTiles_F413, AnimTiles_F513, AnimTiles_F613                                       ; F10D
AnimTiles_F113:
    .incbin "gfx/anim_tiles/F113.chr"       ; F113-F212 (256 bytes) animated map tiles, 16 per step
AnimTiles_F213:
    .incbin "gfx/anim_tiles/F213.chr"       ; F213-F312 (256 bytes) animated map tiles, 16 per step
AnimTiles_F313:
    .incbin "gfx/anim_tiles/F313.chr"       ; F313-F412 (256 bytes) animated map tiles, 16 per step
AnimTiles_F413:
    .incbin "gfx/anim_tiles/F413.chr"       ; F413-F512 (256 bytes) animated map tiles, 16 per step
AnimTiles_F513:
    .incbin "gfx/anim_tiles/F513.chr"       ; F513-F612 (256 bytes) animated map tiles, 16 per step
AnimTiles_F613:
    .incbin "gfx/anim_tiles/F613.chr"       ; F613-F712 (256 bytes) animated map tiles, 16 per step
    .byte $FF,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00; F713
    .res 221, $00                                                   ; F723
; run at WRAM 6800: CHR + nametables
UploadMap:
; copied to $6800 and run there
.scope
.org $6800
    lda  $80                        ; F800 (RAM 6800)
    sta  M163_PRGHI                 ; F802 (RAM 6802)
    lda  $50                        ; F805 (RAM 6805)
    sta  M163_PRGLO                 ; F807 (RAM 6807)
    jsr  R6B5C                      ; F80A (RAM 680A)
    jsr  R682C                      ; F80D (RAM 680D)
    jsr  R68DB                      ; F810 (RAM 6810)
    jsr  R69FD                      ; F813 (RAM 6813)
    lda  PPUSTATUS                  ; F816 (RAM 6816)
    lda  #$00                       ; F819 (RAM 6819)
    sta  PPUADDR                    ; F81B (RAM 681B)
    sta  PPUADDR                    ; F81E (RAM 681E)
    lda  zp_cur_bank                ; F821 (RAM 6821)
    sta  M163_PRGLO                 ; F823 (RAM 6823)
    lda  #$00                       ; F826 (RAM 6826)
    sta  M163_PRGHI                 ; F828 (RAM 6828)
    rts                             ; F82B (RAM 682B)

R682C:
    lda  #$00                       ; F82C (RAM 682C)
    sta  PPUADDR                    ; F82E (RAM 682E)
    sta  PPUADDR                    ; F831 (RAM 6831)
    ldx  #$00                       ; F834 (RAM 6834)
    lda  $0775                      ; F836 (RAM 6836)
    cmp  #$02                       ; F839 (RAM 6839)
    bcc  R6841                      ; F83B (RAM 683B)
    lda  zp_map_screen              ; F83D (RAM 683D)
    asl  a                          ; F83F (RAM 683F)
    tax                             ; F840 (RAM 6840)
R6841:
    lda  $07E6,x                    ; F841 (RAM 6841)
    sta  $02                        ; F844 (RAM 6844)
    inx                             ; F846 (RAM 6846)
    lda  $07E6,x                    ; F847 (RAM 6847)
    sta  $03                        ; F84A (RAM 684A)
    lda  $0775                      ; F84C (RAM 684C)
    cmp  #$02                       ; F84F (RAM 684F)
    bcc  R687B                      ; F851 (RAM 6851)
    lda  $81                        ; F853 (RAM 6853)
    sta  M163_PRGHI                 ; F855 (RAM 6855)
    lda  $51                        ; F858 (RAM 6858)
    sta  M163_PRGLO                 ; F85A (RAM 685A)
    ldx  #$10                       ; F85D (RAM 685D)
    ldy  #$00                       ; F85F (RAM 685F)
R6861:
    lda  ($02),y                    ; F861 (RAM 6861)
    sta  PPUDATA                    ; F863 (RAM 6863)
    iny                             ; F866 (RAM 6866)
    bne  R6861                      ; F867 (RAM 6867)
    inc  $03                        ; F869 (RAM 6869)
    dex                             ; F86B (RAM 686B)
    bne  R6861                      ; F86C (RAM 686C)
    lda  $80                        ; F86E (RAM 686E)
    sta  M163_PRGHI                 ; F870 (RAM 6870)
    lda  $50                        ; F873 (RAM 6873)
    sta  M163_PRGLO                 ; F875 (RAM 6875)
    clc                             ; F878 (RAM 6878)
    bcc  R688C                      ; F879 (RAM 6879)
R687B:
    ldx  #$10                       ; F87B (RAM 687B)
    ldy  #$00                       ; F87D (RAM 687D)
R687F:
    lda  ($02),y                    ; F87F (RAM 687F)
    sta  PPUDATA                    ; F881 (RAM 6881)
    iny                             ; F884 (RAM 6884)
    bne  R687F                      ; F885 (RAM 6885)
    inc  $03                        ; F887 (RAM 6887)
    dex                             ; F889 (RAM 6889)
    bne  R687F                      ; F88A (RAM 688A)
R688C:
    lda  #$10                       ; F88C (RAM 688C)
    sta  PPUADDR                    ; F88E (RAM 688E)
    lda  #$00                       ; F891 (RAM 6891)
    sta  PPUADDR                    ; F893 (RAM 6893)
    ldx  #$00                       ; F896 (RAM 6896)
    lda  $077C,x                    ; F898 (RAM 6898)
    sta  $02                        ; F89B (RAM 689B)
    inx                             ; F89D (RAM 689D)
    lda  $077C,x                    ; F89E (RAM 689E)
    sta  $03                        ; F8A1 (RAM 68A1)
    ldx  #$10                       ; F8A3 (RAM 68A3)
    ldy  #$00                       ; F8A5 (RAM 68A5)
R68A7:
    lda  ($02),y                    ; F8A7 (RAM 68A7)
    sta  PPUDATA                    ; F8A9 (RAM 68A9)
    iny                             ; F8AC (RAM 68AC)
    bne  R68A7                      ; F8AD (RAM 68AD)
    inc  $03                        ; F8AF (RAM 68AF)
    dex                             ; F8B1 (RAM 68B1)
    bne  R68A7                      ; F8B2 (RAM 68B2)
    lda  zp_world_map               ; F8B4 (RAM 68B4)
    bne  R68D3                      ; F8B6 (RAM 68B6)
    lda  $7F                        ; F8B8 (RAM 68B8)
    bne  R68D3                      ; F8BA (RAM 68BA)
    lda  #$0A                       ; F8BC (RAM 68BC)
    sta  PPUADDR                    ; F8BE (RAM 68BE)
    lda  #$60                       ; F8C1 (RAM 68C1)
    sta  PPUADDR                    ; F8C3 (RAM 68C3)
    ldx  #$00                       ; F8C6 (RAM 68C6)
R68C8:
    lda  R6B71,x                    ; F8C8 (RAM 68C8)
    sta  PPUDATA                    ; F8CB (RAM 68CB)
    inx                             ; F8CE (RAM 68CE)
    cpx  #$A0                       ; F8CF (RAM 68CF)
    bne  R68C8                      ; F8D1 (RAM 68D1)
R68D3:
    lda  #$00                       ; F8D3 (RAM 68D3)
    sta  $7F                        ; F8D5 (RAM 68D5)
    jsr  R69F1                      ; F8D7 (RAM 68D7)
    rts                             ; F8DA (RAM 68DA)

R68DB:
    lda  zp_map_screen              ; F8DB (RAM 68DB)
    asl  a                          ; F8DD (RAM 68DD)
    tax                             ; F8DE (RAM 68DE)
    lda  $0780,x                    ; F8DF (RAM 68DF)
    sta  $02                        ; F8E2 (RAM 68E2)
    inx                             ; F8E4 (RAM 68E4)
    lda  $0780,x                    ; F8E5 (RAM 68E5)
    sta  $03                        ; F8E8 (RAM 68E8)
    inx                             ; F8EA (RAM 68EA)
    lda  $0780,x                    ; F8EB (RAM 68EB)
    sta  $04                        ; F8EE (RAM 68EE)
    inx                             ; F8F0 (RAM 68F0)
    lda  $0780,x                    ; F8F1 (RAM 68F1)
    sta  $05                        ; F8F4 (RAM 68F4)
    lda  $1C                        ; F8F6 (RAM 68F6)
    and  #$01                       ; F8F8 (RAM 68F8)
    bne  R6900                      ; F8FA (RAM 68FA)
    lda  #$20                       ; F8FC (RAM 68FC)
    bne  R6902                      ; F8FE (RAM 68FE)
R6900:
    lda  #$24                       ; F900 (RAM 6900)
R6902:
    sta  PPUADDR                    ; F902 (RAM 6902)
    lda  #$00                       ; F905 (RAM 6905)
    sta  PPUADDR                    ; F907 (RAM 6907)
    jsr  R6CE5                      ; F90A (RAM 690A)
    ldx  #$04                       ; F90D (RAM 690D)
    ldy  #$00                       ; F90F (RAM 690F)
R6911:
    lda  ($02),y                    ; F911 (RAM 6911)
    sta  PPUDATA                    ; F913 (RAM 6913)
    iny                             ; F916 (RAM 6916)
    bne  R6911                      ; F917 (RAM 6917)
    inc  $03                        ; F919 (RAM 6919)
    dex                             ; F91B (RAM 691B)
    bne  R6911                      ; F91C (RAM 691C)
    lda  $1D                        ; F91E (RAM 691E)
    beq  R694A                      ; F920 (RAM 6920)
    lda  $1C                        ; F922 (RAM 6922)
    and  #$01                       ; F924 (RAM 6924)
    bne  R692C                      ; F926 (RAM 6926)
    lda  #$24                       ; F928 (RAM 6928)
    bne  R692E                      ; F92A (RAM 692A)
R692C:
    lda  #$20                       ; F92C (RAM 692C)
R692E:
    sta  PPUADDR                    ; F92E (RAM 692E)
    lda  #$00                       ; F931 (RAM 6931)
    sta  PPUADDR                    ; F933 (RAM 6933)
    jsr  R6D2F                      ; F936 (RAM 6936)
    ldx  #$04                       ; F939 (RAM 6939)
    ldy  #$00                       ; F93B (RAM 693B)
R693D:
    lda  ($04),y                    ; F93D (RAM 693D)
    sta  PPUDATA                    ; F93F (RAM 693F)
    iny                             ; F942 (RAM 6942)
    bne  R693D                      ; F943 (RAM 6943)
    inc  $05                        ; F945 (RAM 6945)
    dex                             ; F947 (RAM 6947)
    bne  R693D                      ; F948 (RAM 6948)
R694A:
    lda  $1E                        ; F94A (RAM 694A)
    lsr  a                          ; F94C (RAM 694C)
    lsr  a                          ; F94D (RAM 694D)
    lsr  a                          ; F94E (RAM 694E)
    sta  $07                        ; F94F (RAM 694F)
    bne  R695A                      ; F951 (RAM 6951)
    jsr  R6D71                      ; F953 (RAM 6953)
    jsr  R69F1                      ; F956 (RAM 6956)
    rts                             ; F959 (RAM 6959)

R695A:
    lda  zp_map_screen              ; F95A (RAM 695A)
    clc                             ; F95C (RAM 695C)
    adc  $00                        ; F95D (RAM 695D)
    asl  a                          ; F95F (RAM 695F)
    tax                             ; F960 (RAM 6960)
    lda  $0780,x                    ; F961 (RAM 6961)
    sta  $02                        ; F964 (RAM 6964)
    inx                             ; F966 (RAM 6966)
    lda  $0780,x                    ; F967 (RAM 6967)
    sta  $03                        ; F96A (RAM 696A)
    inx                             ; F96C (RAM 696C)
    lda  $0780,x                    ; F96D (RAM 696D)
    sta  $04                        ; F970 (RAM 6970)
    inx                             ; F972 (RAM 6972)
    lda  $0780,x                    ; F973 (RAM 6973)
    sta  $05                        ; F976 (RAM 6976)
    lda  $1C                        ; F978 (RAM 6978)
    and  #$01                       ; F97A (RAM 697A)
    bne  R6982                      ; F97C (RAM 697C)
    lda  #$20                       ; F97E (RAM 697E)
    bne  R6984                      ; F980 (RAM 6980)
R6982:
    lda  #$24                       ; F982 (RAM 6982)
R6984:
    sta  PPUADDR                    ; F984 (RAM 6984)
    lda  #$00                       ; F987 (RAM 6987)
    sta  PPUADDR                    ; F989 (RAM 6989)
    jsr  R6D44                      ; F98C (RAM 698C)
    ldx  $07                        ; F98F (RAM 698F)
    ldy  #$00                       ; F991 (RAM 6991)
R6993:
    lda  ($02),y                    ; F993 (RAM 6993)
    sta  PPUDATA                    ; F995 (RAM 6995)
    iny                             ; F998 (RAM 6998)
    cpy  #$20                       ; F999 (RAM 6999)
    bne  R6993                      ; F99B (RAM 699B)
    lda  $02                        ; F99D (RAM 699D)
    clc                             ; F99F (RAM 699F)
    adc  #$20                       ; F9A0 (RAM 69A0)
    sta  $02                        ; F9A2 (RAM 69A2)
    lda  $03                        ; F9A4 (RAM 69A4)
    adc  #$00                       ; F9A6 (RAM 69A6)
    sta  $03                        ; F9A8 (RAM 69A8)
    ldy  #$00                       ; F9AA (RAM 69AA)
    dex                             ; F9AC (RAM 69AC)
    bne  R6993                      ; F9AD (RAM 69AD)
    lda  $1D                        ; F9AF (RAM 69AF)
    beq  R69EA                      ; F9B1 (RAM 69B1)
    lda  $1C                        ; F9B3 (RAM 69B3)
    and  #$01                       ; F9B5 (RAM 69B5)
    bne  R69BD                      ; F9B7 (RAM 69B7)
    lda  #$24                       ; F9B9 (RAM 69B9)
    bne  R69BF                      ; F9BB (RAM 69BB)
R69BD:
    lda  #$20                       ; F9BD (RAM 69BD)
R69BF:
    sta  PPUADDR                    ; F9BF (RAM 69BF)
    lda  #$00                       ; F9C2 (RAM 69C2)
    sta  PPUADDR                    ; F9C4 (RAM 69C4)
    jsr  R6D59                      ; F9C7 (RAM 69C7)
    ldx  $07                        ; F9CA (RAM 69CA)
    ldy  #$00                       ; F9CC (RAM 69CC)
R69CE:
    lda  ($04),y                    ; F9CE (RAM 69CE)
    sta  PPUDATA                    ; F9D0 (RAM 69D0)
    iny                             ; F9D3 (RAM 69D3)
    cpy  #$20                       ; F9D4 (RAM 69D4)
    bne  R69CE                      ; F9D6 (RAM 69D6)
    lda  $04                        ; F9D8 (RAM 69D8)
    clc                             ; F9DA (RAM 69DA)
    adc  #$20                       ; F9DB (RAM 69DB)
    sta  $04                        ; F9DD (RAM 69DD)
    lda  $05                        ; F9DF (RAM 69DF)
    adc  #$00                       ; F9E1 (RAM 69E1)
    sta  $05                        ; F9E3 (RAM 69E3)
    ldy  #$00                       ; F9E5 (RAM 69E5)
    dex                             ; F9E7 (RAM 69E7)
    bne  R69CE                      ; F9E8 (RAM 69E8)
R69EA:
    jsr  R6D71                      ; F9EA (RAM 69EA)
    jsr  R69F1                      ; F9ED (RAM 69ED)
    rts                             ; F9F0 (RAM 69F0)

R69F1:
    lda  PPUSTATUS                  ; F9F1 (RAM 69F1)
    lda  #$00                       ; F9F4 (RAM 69F4)
    sta  PPUADDR                    ; F9F6 (RAM 69F6)
    sta  PPUADDR                    ; F9F9 (RAM 69F9)
    rts                             ; F9FC (RAM 69FC)

R69FD:
    lda  zp_map_screen              ; F9FD (RAM 69FD)
    asl  a                          ; F9FF (RAM 69FF)
    tax                             ; FA00 (RAM 6A00)
    lda  $07A8,x                    ; FA01 (RAM 6A01)
    sta  $02                        ; FA04 (RAM 6A04)
    inx                             ; FA06 (RAM 6A06)
    lda  $07A8,x                    ; FA07 (RAM 6A07)
    sta  $03                        ; FA0A (RAM 6A0A)
    inx                             ; FA0C (RAM 6A0C)
    lda  $07A8,x                    ; FA0D (RAM 6A0D)
    sta  $04                        ; FA10 (RAM 6A10)
    inx                             ; FA12 (RAM 6A12)
    lda  $07A8,x                    ; FA13 (RAM 6A13)
    sta  $05                        ; FA16 (RAM 6A16)
    jsr  R6C11                      ; FA18 (RAM 6A18)
    lda  $1C                        ; FA1B (RAM 6A1B)
    and  #$01                       ; FA1D (RAM 6A1D)
    bne  R6A25                      ; FA1F (RAM 6A1F)
    lda  #$23                       ; FA21 (RAM 6A21)
    bne  R6A27                      ; FA23 (RAM 6A23)
R6A25:
    lda  #$27                       ; FA25 (RAM 6A25)
R6A27:
    sta  PPUADDR                    ; FA27 (RAM 6A27)
    lda  #$C0                       ; FA2A (RAM 6A2A)
    sta  PPUADDR                    ; FA2C (RAM 6A2C)
    ldx  #$40                       ; FA2F (RAM 6A2F)
    ldy  #$00                       ; FA31 (RAM 6A31)
R6A33:
    lda  ($02),y                    ; FA33 (RAM 6A33)
    sta  PPUDATA                    ; FA35 (RAM 6A35)
    iny                             ; FA38 (RAM 6A38)
    dex                             ; FA39 (RAM 6A39)
    bne  R6A33                      ; FA3A (RAM 6A3A)
    lda  $1D                        ; FA3C (RAM 6A3C)
    beq  R6A61                      ; FA3E (RAM 6A3E)
    lda  $1C                        ; FA40 (RAM 6A40)
    and  #$01                       ; FA42 (RAM 6A42)
    bne  R6A4A                      ; FA44 (RAM 6A44)
    lda  #$27                       ; FA46 (RAM 6A46)
    bne  R6A4C                      ; FA48 (RAM 6A48)
R6A4A:
    lda  #$23                       ; FA4A (RAM 6A4A)
R6A4C:
    sta  PPUADDR                    ; FA4C (RAM 6A4C)
    lda  #$C0                       ; FA4F (RAM 6A4F)
    sta  PPUADDR                    ; FA51 (RAM 6A51)
    ldx  #$40                       ; FA54 (RAM 6A54)
    ldy  #$00                       ; FA56 (RAM 6A56)
R6A58:
    lda  ($04),y                    ; FA58 (RAM 6A58)
    sta  PPUDATA                    ; FA5A (RAM 6A5A)
    iny                             ; FA5D (RAM 6A5D)
    dex                             ; FA5E (RAM 6A5E)
    bne  R6A58                      ; FA5F (RAM 6A5F)
R6A61:
    lda  $1E                        ; FA61 (RAM 6A61)
    bne  R6A69                      ; FA63 (RAM 6A63)
    jsr  R69F1                      ; FA65 (RAM 6A65)
    rts                             ; FA68 (RAM 6A68)

R6A69:
    lsr  a                          ; FA69 (RAM 6A69)
    lsr  a                          ; FA6A (RAM 6A6A)
    lsr  a                          ; FA6B (RAM 6A6B)
    lsr  a                          ; FA6C (RAM 6A6C)
    lsr  a                          ; FA6D (RAM 6A6D)
    sta  $06                        ; FA6E (RAM 6A6E)
    bcc  R6A76                      ; FA70 (RAM 6A70)
    lda  #$FF                       ; FA72 (RAM 6A72)
    bne  R6A78                      ; FA74 (RAM 6A74)
R6A76:
    lda  #$00                       ; FA76 (RAM 6A76)
R6A78:
    sta  $11                        ; FA78 (RAM 6A78)
    lda  $06                        ; FA7A (RAM 6A7A)
    asl  a                          ; FA7C (RAM 6A7C)
    asl  a                          ; FA7D (RAM 6A7D)
    asl  a                          ; FA7E (RAM 6A7E)
    sta  $06                        ; FA7F (RAM 6A7F)
    lda  zp_map_screen              ; FA81 (RAM 6A81)
    asl  a                          ; FA83 (RAM 6A83)
    tax                             ; FA84 (RAM 6A84)
    lda  $07A8,x                    ; FA85 (RAM 6A85)
    sta  $02                        ; FA88 (RAM 6A88)
    inx                             ; FA8A (RAM 6A8A)
    lda  $07A8,x                    ; FA8B (RAM 6A8B)
    sta  $03                        ; FA8E (RAM 6A8E)
    lda  zp_map_screen              ; FA90 (RAM 6A90)
    clc                             ; FA92 (RAM 6A92)
    adc  $00                        ; FA93 (RAM 6A93)
    asl  a                          ; FA95 (RAM 6A95)
    tax                             ; FA96 (RAM 6A96)
    lda  $07A8,x                    ; FA97 (RAM 6A97)
    sta  $04                        ; FA9A (RAM 6A9A)
    inx                             ; FA9C (RAM 6A9C)
    lda  $07A8,x                    ; FA9D (RAM 6A9D)
    sta  $05                        ; FAA0 (RAM 6AA0)
    jsr  R6C47                      ; FAA2 (RAM 6AA2)
    lda  $1C                        ; FAA5 (RAM 6AA5)
    and  #$01                       ; FAA7 (RAM 6AA7)
    bne  R6AAF                      ; FAA9 (RAM 6AA9)
    lda  #$23                       ; FAAB (RAM 6AAB)
    bne  R6AB1                      ; FAAD (RAM 6AAD)
R6AAF:
    lda  #$27                       ; FAAF (RAM 6AAF)
R6AB1:
    sta  $07                        ; FAB1 (RAM 6AB1)
    lda  $07                        ; FAB3 (RAM 6AB3)
    sta  PPUADDR                    ; FAB5 (RAM 6AB5)
    lda  #$C0                       ; FAB8 (RAM 6AB8)
    sta  PPUADDR                    ; FABA (RAM 6ABA)
    ldy  #$00                       ; FABD (RAM 6ABD)
    lda  $06                        ; FABF (RAM 6ABF)
    beq  R6ACE                      ; FAC1 (RAM 6AC1)
    ldx  $06                        ; FAC3 (RAM 6AC3)
R6AC5:
    lda  ($04),y                    ; FAC5 (RAM 6AC5)
    sta  PPUDATA                    ; FAC7 (RAM 6AC7)
    iny                             ; FACA (RAM 6ACA)
    dex                             ; FACB (RAM 6ACB)
    bne  R6AC5                      ; FACC (RAM 6ACC)
R6ACE:
    lda  $11                        ; FACE (RAM 6ACE)
    beq  R6AE7                      ; FAD0 (RAM 6AD0)
    ldx  #$08                       ; FAD2 (RAM 6AD2)
R6AD4:
    lda  ($02),y                    ; FAD4 (RAM 6AD4)
    and  #$F0                       ; FAD6 (RAM 6AD6)
    sta  $08                        ; FAD8 (RAM 6AD8)
    lda  ($04),y                    ; FADA (RAM 6ADA)
    and  #$0F                       ; FADC (RAM 6ADC)
    ora  $08                        ; FADE (RAM 6ADE)
    sta  PPUDATA                    ; FAE0 (RAM 6AE0)
    iny                             ; FAE3 (RAM 6AE3)
    dex                             ; FAE4 (RAM 6AE4)
    bne  R6AD4                      ; FAE5 (RAM 6AE5)
R6AE7:
    lda  $1D                        ; FAE7 (RAM 6AE7)
    beq  R6B58                      ; FAE9 (RAM 6AE9)
    lda  zp_map_screen              ; FAEB (RAM 6AEB)
    clc                             ; FAED (RAM 6AED)
    adc  #$01                       ; FAEE (RAM 6AEE)
    asl  a                          ; FAF0 (RAM 6AF0)
    tax                             ; FAF1 (RAM 6AF1)
    lda  $07A8,x                    ; FAF2 (RAM 6AF2)
    sta  $02                        ; FAF5 (RAM 6AF5)
    inx                             ; FAF7 (RAM 6AF7)
    lda  $07A8,x                    ; FAF8 (RAM 6AF8)
    sta  $03                        ; FAFB (RAM 6AFB)
    lda  zp_map_screen              ; FAFD (RAM 6AFD)
    clc                             ; FAFF (RAM 6AFF)
    adc  #$01                       ; FB00 (RAM 6B00)
    adc  $00                        ; FB02 (RAM 6B02)
    asl  a                          ; FB04 (RAM 6B04)
    tax                             ; FB05 (RAM 6B05)
    lda  $07A8,x                    ; FB06 (RAM 6B06)
    sta  $04                        ; FB09 (RAM 6B09)
    inx                             ; FB0B (RAM 6B0B)
    lda  $07A8,x                    ; FB0C (RAM 6B0C)
    sta  $05                        ; FB0F (RAM 6B0F)
    jsr  R6C7D                      ; FB11 (RAM 6B11)
    lda  $1C                        ; FB14 (RAM 6B14)
    and  #$01                       ; FB16 (RAM 6B16)
    bne  R6B1E                      ; FB18 (RAM 6B18)
    lda  #$27                       ; FB1A (RAM 6B1A)
    bne  R6B20                      ; FB1C (RAM 6B1C)
R6B1E:
    lda  #$23                       ; FB1E (RAM 6B1E)
R6B20:
    sta  $07                        ; FB20 (RAM 6B20)
    lda  $07                        ; FB22 (RAM 6B22)
    sta  PPUADDR                    ; FB24 (RAM 6B24)
    lda  #$C0                       ; FB27 (RAM 6B27)
    sta  PPUADDR                    ; FB29 (RAM 6B29)
    ldy  #$00                       ; FB2C (RAM 6B2C)
    lda  $06                        ; FB2E (RAM 6B2E)
    beq  R6B3F                      ; FB30 (RAM 6B30)
    ldx  $06                        ; FB32 (RAM 6B32)
    ldy  #$00                       ; FB34 (RAM 6B34)
R6B36:
    lda  ($04),y                    ; FB36 (RAM 6B36)
    sta  PPUDATA                    ; FB38 (RAM 6B38)
    iny                             ; FB3B (RAM 6B3B)
    dex                             ; FB3C (RAM 6B3C)
    bne  R6B36                      ; FB3D (RAM 6B3D)
R6B3F:
    lda  $11                        ; FB3F (RAM 6B3F)
    beq  R6B58                      ; FB41 (RAM 6B41)
    ldx  #$08                       ; FB43 (RAM 6B43)
R6B45:
    lda  ($02),y                    ; FB45 (RAM 6B45)
    and  #$F0                       ; FB47 (RAM 6B47)
    sta  $08                        ; FB49 (RAM 6B49)
    lda  ($04),y                    ; FB4B (RAM 6B4B)
    and  #$0F                       ; FB4D (RAM 6B4D)
    ora  $08                        ; FB4F (RAM 6B4F)
    sta  PPUDATA                    ; FB51 (RAM 6B51)
    iny                             ; FB54 (RAM 6B54)
    dex                             ; FB55 (RAM 6B55)
    bne  R6B45                      ; FB56 (RAM 6B56)
R6B58:
    jsr  R69F1                      ; FB58 (RAM 6B58)
    rts                             ; FB5B (RAM 6B5B)

R6B5C:
    lda  #$3F                       ; FB5C (RAM 6B5C)
    sta  PPUADDR                    ; FB5E (RAM 6B5E)
    lda  #$00                       ; FB61 (RAM 6B61)
    sta  PPUADDR                    ; FB63 (RAM 6B63)
    ldx  #$20                       ; FB66 (RAM 6B66)
R6B68:
    lda  #$0E                       ; FB68 (RAM 6B68)
    sta  PPUDATA                    ; FB6A (RAM 6B6A)
    dex                             ; FB6D (RAM 6B6D)
    bne  R6B68                      ; FB6E (RAM 6B6E)
    rts                             ; FB70 (RAM 6B70)

R6B71:
    .incbin "gfx/window_tiles.chr"          ; FB71-FC10 (160 bytes) window tiles A6-AF, copied over CHR 0A60 (all but the world map)
R6C11:
    lda  zp_world_map               ; FC11 (RAM 6C11)
    beq  R6C46                      ; FC13 (RAM 6C13)
    lda  zp_map_screen              ; FC15 (RAM 6C15)
    sta  $09                        ; FC17 (RAM 6C17)
    jsr  R6CC3                      ; FC19 (RAM 6C19)
    ldy  #$00                       ; FC1C (RAM 6C1C)
    lda  ($D6),y                    ; FC1E (RAM 6C1E)
    sta  $02                        ; FC20 (RAM 6C20)
    iny                             ; FC22 (RAM 6C22)
    lda  ($D6),y                    ; FC23 (RAM 6C23)
    sta  $03                        ; FC25 (RAM 6C25)
    lda  zp_map_screen              ; FC27 (RAM 6C27)
    clc                             ; FC29 (RAM 6C29)
    adc  #$01                       ; FC2A (RAM 6C2A)
    and  #$0F                       ; FC2C (RAM 6C2C)
    sta  $09                        ; FC2E (RAM 6C2E)
    lda  zp_map_screen              ; FC30 (RAM 6C30)
    and  #$F0                       ; FC32 (RAM 6C32)
    ora  $09                        ; FC34 (RAM 6C34)
    sta  $09                        ; FC36 (RAM 6C36)
    jsr  R6CC3                      ; FC38 (RAM 6C38)
    ldy  #$00                       ; FC3B (RAM 6C3B)
    lda  ($D6),y                    ; FC3D (RAM 6C3D)
    sta  $04                        ; FC3F (RAM 6C3F)
    iny                             ; FC41 (RAM 6C41)
    lda  ($D6),y                    ; FC42 (RAM 6C42)
    sta  $05                        ; FC44 (RAM 6C44)
R6C46:
    rts                             ; FC46 (RAM 6C46)

R6C47:
    lda  zp_world_map               ; FC47 (RAM 6C47)
    beq  R6C7C                      ; FC49 (RAM 6C49)
    lda  zp_map_screen              ; FC4B (RAM 6C4B)
    sta  $09                        ; FC4D (RAM 6C4D)
    jsr  R6CC3                      ; FC4F (RAM 6C4F)
    ldy  #$00                       ; FC52 (RAM 6C52)
    lda  ($D6),y                    ; FC54 (RAM 6C54)
    sta  $02                        ; FC56 (RAM 6C56)
    iny                             ; FC58 (RAM 6C58)
    lda  ($D6),y                    ; FC59 (RAM 6C59)
    sta  $03                        ; FC5B (RAM 6C5B)
    lda  zp_map_screen              ; FC5D (RAM 6C5D)
    clc                             ; FC5F (RAM 6C5F)
    adc  $00                        ; FC60 (RAM 6C60)
    and  #$F0                       ; FC62 (RAM 6C62)
    sta  $09                        ; FC64 (RAM 6C64)
    lda  zp_map_screen              ; FC66 (RAM 6C66)
    and  #$0F                       ; FC68 (RAM 6C68)
    ora  $09                        ; FC6A (RAM 6C6A)
    sta  $09                        ; FC6C (RAM 6C6C)
    jsr  R6CC3                      ; FC6E (RAM 6C6E)
    ldy  #$00                       ; FC71 (RAM 6C71)
    lda  ($D6),y                    ; FC73 (RAM 6C73)
    sta  $04                        ; FC75 (RAM 6C75)
    iny                             ; FC77 (RAM 6C77)
    lda  ($D6),y                    ; FC78 (RAM 6C78)
    sta  $05                        ; FC7A (RAM 6C7A)
R6C7C:
    rts                             ; FC7C (RAM 6C7C)

R6C7D:
    lda  zp_world_map               ; FC7D (RAM 6C7D)
    beq  R6CC2                      ; FC7F (RAM 6C7F)
    lda  zp_map_screen              ; FC81 (RAM 6C81)
    clc                             ; FC83 (RAM 6C83)
    adc  #$01                       ; FC84 (RAM 6C84)
    and  #$0F                       ; FC86 (RAM 6C86)
    sta  $09                        ; FC88 (RAM 6C88)
    lda  zp_map_screen              ; FC8A (RAM 6C8A)
    and  #$F0                       ; FC8C (RAM 6C8C)
    ora  $09                        ; FC8E (RAM 6C8E)
    sta  $09                        ; FC90 (RAM 6C90)
    jsr  R6CC3                      ; FC92 (RAM 6C92)
    ldy  #$00                       ; FC95 (RAM 6C95)
    lda  ($D6),y                    ; FC97 (RAM 6C97)
    sta  $02                        ; FC99 (RAM 6C99)
    iny                             ; FC9B (RAM 6C9B)
    lda  ($D6),y                    ; FC9C (RAM 6C9C)
    sta  $03                        ; FC9E (RAM 6C9E)
    lda  zp_map_screen              ; FCA0 (RAM 6CA0)
    clc                             ; FCA2 (RAM 6CA2)
    adc  $00                        ; FCA3 (RAM 6CA3)
    and  #$F0                       ; FCA5 (RAM 6CA5)
    sta  $09                        ; FCA7 (RAM 6CA7)
    lda  zp_map_screen              ; FCA9 (RAM 6CA9)
    clc                             ; FCAB (RAM 6CAB)
    adc  #$01                       ; FCAC (RAM 6CAC)
    and  #$0F                       ; FCAE (RAM 6CAE)
    ora  $09                        ; FCB0 (RAM 6CB0)
    sta  $09                        ; FCB2 (RAM 6CB2)
    jsr  R6CC3                      ; FCB4 (RAM 6CB4)
    ldy  #$00                       ; FCB7 (RAM 6CB7)
    lda  ($D6),y                    ; FCB9 (RAM 6CB9)
    sta  $04                        ; FCBB (RAM 6CBB)
    iny                             ; FCBD (RAM 6CBD)
    lda  ($D6),y                    ; FCBE (RAM 6CBE)
    sta  $05                        ; FCC0 (RAM 6CC0)
R6CC2:
    rts                             ; FCC2 (RAM 6CC2)

R6CC3:
    ldx  #$00                       ; FCC3 (RAM 6CC3)
    lda  $07A8,x                    ; FCC5 (RAM 6CC5)
    sta  $D6                        ; FCC8 (RAM 6CC8)
    inx                             ; FCCA (RAM 6CCA)
    lda  $07A8,x                    ; FCCB (RAM 6CCB)
    sta  $D7                        ; FCCE (RAM 6CCE)
    lda  #$00                       ; FCD0 (RAM 6CD0)
    sta  $0A                        ; FCD2 (RAM 6CD2)
    lda  $09                        ; FCD4 (RAM 6CD4)
    asl  a                          ; FCD6 (RAM 6CD6)
    rol  $0A                        ; FCD7 (RAM 6CD7)
    clc                             ; FCD9 (RAM 6CD9)
    adc  $D6                        ; FCDA (RAM 6CDA)
    sta  $D6                        ; FCDC (RAM 6CDC)
    lda  $D7                        ; FCDE (RAM 6CDE)
    adc  $0A                        ; FCE0 (RAM 6CE0)
    sta  $D7                        ; FCE2 (RAM 6CE2)
    rts                             ; FCE4 (RAM 6CE4)

R6CE5:
    lda  zp_map_screen              ; FCE5 (RAM 6CE5)
    sta  $09                        ; FCE7 (RAM 6CE7)
R6CE9:
    lda  zp_world_map               ; FCE9 (RAM 6CE9)
    beq  R6D0B                      ; FCEB (RAM 6CEB)
    ldy  #$37                       ; FCED (RAM 6CED)
    lda  $09                        ; FCEF (RAM 6CEF)
R6CF1:
    cmp  #$20                       ; FCF1 (RAM 6CF1)
    bcc  R6CFB                      ; FCF3 (RAM 6CF3)
    sec                             ; FCF5 (RAM 6CF5)
    sbc  #$20                       ; FCF6 (RAM 6CF6)
    iny                             ; FCF8 (RAM 6CF8)
    bne  R6CF1                      ; FCF9 (RAM 6CF9)
R6CFB:
    sty  M163_PRGLO                 ; FCFB (RAM 6CFB)
    asl  a                          ; FCFE (RAM 6CFE)
    tax                             ; FCFF (RAM 6CFF)
    lda  $8000,x                    ; FD00 (RAM 6D00)
    sta  $02                        ; FD03 (RAM 6D03)
    inx                             ; FD05 (RAM 6D05)
    lda  $8000,x                    ; FD06 (RAM 6D06)
    sta  $03                        ; FD09 (RAM 6D09)
R6D0B:
    rts                             ; FD0B (RAM 6D0B)

R6D0C:
    lda  zp_world_map               ; FD0C (RAM 6D0C)
    beq  R6D2E                      ; FD0E (RAM 6D0E)
    ldy  #$37                       ; FD10 (RAM 6D10)
    lda  $09                        ; FD12 (RAM 6D12)
R6D14:
    cmp  #$20                       ; FD14 (RAM 6D14)
    bcc  R6D1E                      ; FD16 (RAM 6D16)
    sec                             ; FD18 (RAM 6D18)
    sbc  #$20                       ; FD19 (RAM 6D19)
    iny                             ; FD1B (RAM 6D1B)
    bne  R6D14                      ; FD1C (RAM 6D1C)
R6D1E:
    sty  M163_PRGLO                 ; FD1E (RAM 6D1E)
    asl  a                          ; FD21 (RAM 6D21)
    tax                             ; FD22 (RAM 6D22)
    lda  $8000,x                    ; FD23 (RAM 6D23)
    sta  $04                        ; FD26 (RAM 6D26)
    inx                             ; FD28 (RAM 6D28)
    lda  $8000,x                    ; FD29 (RAM 6D29)
    sta  $05                        ; FD2C (RAM 6D2C)
R6D2E:
    rts                             ; FD2E (RAM 6D2E)

R6D2F:
    lda  zp_map_screen              ; FD2F (RAM 6D2F)
    clc                             ; FD31 (RAM 6D31)
    adc  #$01                       ; FD32 (RAM 6D32)
    and  #$0F                       ; FD34 (RAM 6D34)
    sta  $09                        ; FD36 (RAM 6D36)
    lda  zp_map_screen              ; FD38 (RAM 6D38)
    and  #$F0                       ; FD3A (RAM 6D3A)
    ora  $09                        ; FD3C (RAM 6D3C)
    sta  $09                        ; FD3E (RAM 6D3E)
    jsr  R6D0C                      ; FD40 (RAM 6D40)
    rts                             ; FD43 (RAM 6D43)

R6D44:
    lda  zp_map_screen              ; FD44 (RAM 6D44)
    clc                             ; FD46 (RAM 6D46)
    adc  $00                        ; FD47 (RAM 6D47)
    and  #$F0                       ; FD49 (RAM 6D49)
    sta  $09                        ; FD4B (RAM 6D4B)
    lda  zp_map_screen              ; FD4D (RAM 6D4D)
    and  #$0F                       ; FD4F (RAM 6D4F)
    ora  $09                        ; FD51 (RAM 6D51)
    sta  $09                        ; FD53 (RAM 6D53)
    jsr  R6CE9                      ; FD55 (RAM 6D55)
    rts                             ; FD58 (RAM 6D58)

R6D59:
    lda  zp_map_screen              ; FD59 (RAM 6D59)
    clc                             ; FD5B (RAM 6D5B)
    adc  $00                        ; FD5C (RAM 6D5C)
    and  #$F0                       ; FD5E (RAM 6D5E)
    sta  $09                        ; FD60 (RAM 6D60)
    lda  zp_map_screen              ; FD62 (RAM 6D62)
    clc                             ; FD64 (RAM 6D64)
    adc  #$01                       ; FD65 (RAM 6D65)
    and  #$0F                       ; FD67 (RAM 6D67)
    ora  $09                        ; FD69 (RAM 6D69)
    sta  $09                        ; FD6B (RAM 6D6B)
    jsr  R6D0C                      ; FD6D (RAM 6D6D)
    rts                             ; FD70 (RAM 6D70)

R6D71:
    lda  $50                        ; FD71 (RAM 6D71)
    sta  M163_PRGLO                 ; FD73 (RAM 6D73)
    rts                             ; FD76 (RAM 6D76)

.reloc
.endscope

    .byte $FF,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00; FD77
; free space: $FD87-$FFAF (553 bytes of $00, the linker fills up to the fixed tail)

; ---- fixed from $FFB0 on (segment BANK01_FIXED, placed by src/ff7.cfg): reset code, boot stub, vectors
.segment "BANK01_FIXED"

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
