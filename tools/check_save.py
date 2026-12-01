"""Save format against the game in Nestopia: menu Save, then Continue; field edits; damaged copies. FF7_ROM/NESTOPIA_CORE"""
import sys,os
sys.path.append('tools')
from nestopia import Nestopia
import save_format as S
ROM=os.environ.get('FF7_ROM','rom/ff7_demake.nes');n=Nestopia(ROM);W=n.wram;res=[]
def t(k,ok,x=''): res.append(ok);print('OK  ' if ok else 'DIFF',k,x)
def play(a,f1):
    for f in range(f1): n.frame(1,[k for s,k,l in a if s<=f<s+l])
boot0=n.save()
play([(300,'start',6),(780,'start',6)]+[(400+60*i,'A',5) for i in range(13)],1400)
live0=None
play([(5,'start',6)]+[(100+25*i,'down',4) for i in range(5)]+[(260,'A',5)],262)
before=bytes(W[0:0x500]);p3=bytes(n.ram[0x300:0x400]);play([(300,'A',5)],400)
n.shot('out/save.png');sav=bytearray(W[:0x2000])
t('three copies valid after menu Save',all(S.valid(sav,s) for s in range(3)))
b=[S.read(sav,s) for s in range(3)];t('copies identical (body)',b[0][0]==b[1][0]==b[2][0]);t('copies identical (info, 13 bytes)',b[0][1][:13]==b[1][1][:13]==b[2][1][:13])
t('body = 6000-64FF (menu attribute scratch 6479-64B8 aside)',bytes(b[0][0][:0x479])==before[:0x479]);t('then 0300 page',bytes(b[0][0][0x500:0x600])==p3 or sum(x!=y for x,y in zip(b[0][0][0x500:],p3))<8,sum(x!=y for x,y in zip(b[0][0][0x500:],p3)))
t('info map/screen',b[0][1][5]==n.ram[0x89] and b[0][1][6]==n.ram[0x17])
def boot(sv,keys):
    n.load(boot0)
    for i,x in enumerate(sv): W[i]=x
    play(keys,900)
C=[(270,'down',6),(300,'start',6)]
body,info=b[0];body=bytearray(body);edit={'gil':[0x15,0xCD,0x5B],'level':[99,50,50,50,50,50,50],'party_count':[3],'party':[2,0,5,1,3,4,6],'items':[7]*17,'hp_lo':[0x34]*7,'weapons':[0x93]+[0]*99}
for f,v in edit.items(): S.put(body,f,v)
sv=bytearray(sav)
for s in range(3): S.write(sv,s,body,info)
boot(sv,C);n.shot('out/cont.png')
t('Continue keeps every edited field',all(list(W[S.o(S.FIELDS[f][0]):S.o(S.FIELDS[f][0])+len(v)])==v for f,v in edit.items()));t('map restored',n.ram[0x89]==info[5],hex(n.ram[0x89]))
t('Continue rewrote all copies valid',all(S.valid(W[:0x2000],s) for s in range(3)))
for bad in((0,),(0,1),(1,2)):
    s2=bytearray(sv)
    for s in bad: s2[S.o(S.A[s][0])+0x2E]^=0x55
    boot(s2,C);ok=list(W[0x2E:0x31])==edit['gil'];t('damaged copies %s: good one used, all repaired'%(bad,),ok and all(S.valid(W[:0x2000],s) for s in range(3)))
s2=bytearray(sv)
for s in range(3): s2[S.o(S.A[s][0])+0x2E]^=0x55
boot(s2,C);t('all damaged: new game starts',list(W[0x2E:0x31])==[0,0,0] and W[0x43]==8)
import random
r=random.Random(5);k=0
for _ in range(12):                      # random contents: the game accepts our checksum only if it matches its own
    s2=bytearray(sv);bd=bytearray(body)
    for i in range(0x4B9,0x500): bd[i]=r.randrange(256)
    for i in list(range(0x479,0x4B9)): bd[i]=r.randrange(256)
    inf=bytearray(info);inf[13:]=bytes(r.randrange(256) for _ in range(3))
    S.write(s2,0,bd,inf)
    for s in (1,2): s2[S.o(S.A[s][3])+1]=0
    boot(s2,C);k+=list(W[0x2E:0x31])==edit['gil']
t('random contents accepted',k==12,k)
print(sum(res),'/',len(res))
open('out/test.sav','wb').write(sav)
