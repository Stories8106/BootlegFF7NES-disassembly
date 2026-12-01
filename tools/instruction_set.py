"""Official 6502 opcodes: OPS[op]=(mnemonic, mode). LEN[mode]=bytes."""
LEN=dict(imp=1,acc=1,imm=2,zp=2,zpx=2,zpy=2,izx=2,izy=2,rel=2,abs=3,abx=3,aby=3,ind=3)
T="""ADC imm69 zp65 zpx75 abs6D abx7D aby79 izx61 izy71
AND imm29 zp25 zpx35 abs2D abx3D aby39 izx21 izy31
ASL acc0A zp06 zpx16 abs0E abx1E
BCC rel90
BCS relB0
BEQ relF0
BIT zp24 abs2C
BMI rel30
BNE relD0
BPL rel10
BRK imp00
BVC rel50
BVS rel70
CLC imp18
CLD impD8
CLI imp58
CLV impB8
CMP immC9 zpC5 zpxD5 absCD abxDD abyD9 izxC1 izyD1
CPX immE0 zpE4 absEC
CPY immC0 zpC4 absCC
DEC zpC6 zpxD6 absCE abxDE
DEX impCA
DEY imp88
EOR imm49 zp45 zpx55 abs4D abx5D aby59 izx41 izy51
INC zpE6 zpxF6 absEE abxFE
INX impE8
INY impC8
JMP abs4C ind6C
JSR abs20
LDA immA9 zpA5 zpxB5 absAD abxBD abyB9 izxA1 izyB1
LDX immA2 zpA6 zpyB6 absAE abyBE
LDY immA0 zpA4 zpxB4 absAC abxBC
LSR acc4A zp46 zpx56 abs4E abx5E
NOP impEA
ORA imm09 zp05 zpx15 abs0D abx1D aby19 izx01 izy11
PHA imp48
PHP imp08
PLA imp68
PLP imp28
ROL acc2A zp26 zpx36 abs2E abx3E
ROR acc6A zp66 zpx76 abs6E abx7E
RTI imp40
RTS imp60
SBC immE9 zpE5 zpxF5 absED abxFD abyF9 izxE1 izyF1
SEC imp38
SED impF8
SEI imp78
STA zp85 zpx95 abs8D abx9D aby99 izx81 izy91
STX zp86 zpy96 abs8E
STY zp84 zpx94 abs8C
TAX impAA
TAY impA8
TSX impBA
TXA imp8A
TXS imp9A
TYA imp98"""
OPS={}
for l in T.splitlines():
    n,*m=l.split()
    for x in m: OPS[int(x[-2:],16)]=(n,x[:-2])
assert len(OPS)==151
def decode(buf,off,pc):
    """-> (length, mnemonic, mode, operand/target or None)"""
    op=buf[off]
    if op not in OPS: return 1,'.db',None,op
    n,m=OPS[op]; L=LEN[m]
    if off+L>len(buf): return 1,'.db',None,op
    v=None if L==1 else buf[off+1] if L==2 else buf[off+1]|buf[off+2]<<8
    if m=='rel': v=(pc+2+(v-256 if v>127 else v))&0xFFFF
    return L,n,m,v
FMT=dict(imp='',acc='A',imm='#$%02X',zp='$%02X',zpx='$%02X,X',zpy='$%02X,Y',izx='($%02X,X)',izy='($%02X),Y',rel='$%04X',abs='$%04X',abx='$%04X,X',aby='$%04X,Y',ind='($%04X)')
def fmt(n,m,v):
    if m is None: return '.db $%02X'%v
    return n+' '+(FMT[m]%v if v is not None else FMT[m])
