"""src_data.py: the data layouts make_src.py writes as structured source instead of plain bytes.

annotate() -> {bank: Data} with
  words[addr]  = (count, name or None)          pointer tables, written as .word with labels
  items[addr]  = (length, kind, comment)        kind 'script' (one op per line) or 'text' (string literal)
  names[addr]  = label name                     for table targets (scripts, strings)
  ptrs         = [(lo addr, hi addr, target bank, target, delta, base)]   pointers inside items (make_src writes
                 <Label / >Label); base set: the bytes are an offset from base (music: from the song header)
Sources: decode_scripts.py (field scripts and their three tables per bank), decode_dialogue.py (16 dialogue sets),
decode_menu_text.py (bank 06 menu text)."""
import sys,os,collections
sys.path.insert(0,os.path.dirname(os.path.abspath(__file__)))
from rom import bank,NB
import decode_scripts as S
import decode_dialogue as D
import decode_menu_text as M

class Data:
    def __init__(s):s.words={};s.items={};s.names={};s.ptrs=[]
    def item(s,a,n,kind,c):
        if n<=0:return
        for x in range(a,a+n):
            if x in s.cover:return False
        s.items[a]=(n,kind,c)
        for x in range(a,a+n):s.cover.add(x)
        return True

def annotate(code=None):
    """code: {bank: Bank} from trace_code.classify(), so data never claims bytes the tracer called code"""
    out=collections.defaultdict(Data)
    for d in out.values():pass
    def get(b):
        d=out[b]
        if not hasattr(d,'cover'):d.cover=set()
        return d
    iscode=lambda b,a:code is not None and code[b].code[a]
    # field scripts
    for b in (0,2):
        d=get(b);buf=bank(b);T=S.TABS[b]
        for k,t in enumerate(T):
            if k<2:n=(T[k+1]-t)//2
            else:
                n=0;lim=0x10000
                while t+2*n<lim and n<256 and not(b==0 and n>=0x68):
                    p=S.rd(buf,t+2*n)
                    if p>t:lim=min(lim,p)
                    n+=1
            d.words[t]=(n,('ScriptTableA','ScriptTableB','EventTable')[k])
        for k,i,p in S.entries(b):
            if iscode(b,p):continue
            nm=('Event_%02X'%i) if k==2 else 'Script_%02X'%(i+(0x80 if k==1 else 0))
            d.names.setdefault(p,nm)
            ins,bad=S.run(b,p)
            for a,op,g in ins:
                if iscode(b,a):break
                txt=S.NAME.get(op,'END' if op==0xFF else 'op_%02X'%op)
                if not d.item(a,1+len(g),'script','%s %s'%(txt,g.hex(' ')) if g else txt):break
    # dialogue: bank:8000 group tables, per-set string tables, strings
    seen=set()
    for n in range(16):
        b,t,ptrs=D.table(n);d=get(b);buf=bank(b)
        g=D.SETS[n][1]
        seen.add((b,g))
        d.words[t]=(len(ptrs),'MsgTable_%X'%n)
        for i,p in enumerate(ptrs):
            if p is None or iscode(b,p):continue
            L=D.layout(b,p);end=L['end']
            d.names.setdefault(p,'Msg_%X_%02X'%(n,i))
            d.item(p,end-p,'text','')
    for b,g in seen:
        get(b).words.setdefault(0x8000+2*g,(1,None))
    # menu text (bank 06)
    d=get(6);G=M.groups()
    d.words[0x8000]=(len(G),'MenuGroups')
    for gi,t in enumerate(G):
        tb=M.table(gi);d.words[t]=(len(tb),'MenuTable_%X'%gi)
        for i,p in enumerate(tb):
            s,end=M.text(p)
            d.names.setdefault(p,'Menu_%X_%02X'%(gi,i))
            d.item(p,end-p,'text','')
    for b in range(NB):get(b).words.setdefault(0xFFFA,(3,'Vectors'))   # NMI, reset, IRQ (bank 00's point into its code)
    battle(get,iscode)
    enemies(get)
    objects(get)
    music(get(3),iscode)
    maps(get,iscode)
    return out

def records(d,a,n,size,name,first=0):
    d.names.setdefault(a,name+'s')
    for i in range(n):d.item(a+i*size,size,'bytes','%s %d'%(name,i+first))

def battle(get,iscode):
    import decode_battle as DB
    P=DB.P;d=get(5)
    d.words[0x8000]=(15,'Bank05Tables')
    records(d,P['form'],41,12,'Formation')
    records(d,P['stat'],99,14,'Combatant',1)
    records(d,P['exp'],101,4,'ExpNeed')
    records(d,P['weap'],100,4,'Weapon',1)
    records(d,P['wuse'],100,40,'WeaponUses',1)
    records(d,P['spell'],63,5,'Spell',1)
    records(d,P['suse'],63,40,'SpellUses',1)
    records(d,P['mexp'],7,16,'MateriaExp',1)
    records(d,P['moves'],92,4,'EnemyMoves',8)
    records(d,0xF37F,7,4,'PartyAsEnemyMoves',1)
    e=get(4)
    records(e,0xEE93,166,2,'MapLevelRange')
    records(e,0xEF3F,256,2,'WorldAreaLevelRange')
    records(e,0xF940,166,2,'MapGroups')
    n=max(DB.B4[0xF940-0x8000+2*m]+DB.B4[0xF941-0x8000+2*m] for m in range(166))
    n=max(n,0x0C+5)
    records(e,0xF13F,n,3,'GroupTriplet')

def enemy_records(b,n,ids=None):
    """graphics records (enemies: bank 34 ids < 35h, 33 id - 35h; battle animations: bank 32 ids < 32h, 35 id - 5 for
    the rest, 04:A02A) -> [(index, address, header)] for the entries that hold a plausible record"""
    d=bank(b);w=lambda a:d[a-0x8000]|d[a-0x7FFF]<<8;out=[]
    for i in (ids if ids is not None else range(n)):
        p=w(0x8000+2*i)
        if not 0x8000+2*n<=p<0xFF00:continue
        r=d[p-0x8000:p-0x8000+7]
        if 1<=r[0]<=16 and 1<=r[1]<=16 and r[2] and r[3]>=7 and p+r[3]+16*r[2]<=0xFFB0:out.append((i,p,r))
    return out

# (bank, table entries, entries that are graphics records, label: index -> name, file prefix)
GFX_RECORDS=((0x34,0x35,range(0x35),lambda i:'EnemyGfx_%02X'%i,'enemies'),
             (0x33,47,range(47),lambda i:'EnemyGfx_%02X'%(i+0x35),'enemies'),
             (0x32,50,range(50),lambda i:'AnimGfx_%02X'%i,'anims'),
             (0x35,72,range(45,60),lambda i:'AnimGfx_%02X'%(i+5),'anims'))
def gfx_records():
    for b,n,ids,name,path in GFX_RECORDS:
        for i,p,r in enemy_records(b,n,ids):yield b,n,i,p,r,name(i),path

def enemies(get):
    """records of 8x8-tile pictures (enemies, battle animations): header (ENEMY_GFX macro; the animation records have 2
    more bytes), the tile map in rows (animation records: several frames), attributes, palette; the tiles are a file"""
    for b,n,i,p,r,name,path in gfx_records():
        rows,cols,nt_,ch,at,pa,nt=r
        d=get(b);d.words.setdefault(0x8000,(n,'GfxRecordTable' if b==0x35 else 'EnemyGfxTable' if b!=0x32 else 'AnimGfxTable'))
        d.names.setdefault(p,name)
        if not 7<=nt<=at<=pa<=ch:continue
        d.item(p,7,'bytes','EnemyGfx')
        if nt>7:d.item(p+7,nt-7,'bytes','header (animation)')
        for y in range((at-nt)//cols):d.item(p+nt+y*cols,cols,'bytes','tile map row %d'%y)
        if (at-nt)%cols:d.item(p+nt+(at-nt)//cols*cols,(at-nt)%cols,'bytes','tile map')
        d.item(p+at,pa-at,'bytes','attributes')
        d.item(p+pa,ch-pa,'bytes','palette')

OBJ_TYPES={0:'door',1:'shop',2:'inn',3:'talk',0xF:'pickup'}
def objects(get):
    """bank 01: map object lists (w[8000] -> 166 pointers by map -> 10-byte records, FF ends; 00:D97A) and the battle
    animation scripts (w[8006] -> 65 pointers; ops 1-7 with their lengths, 0 or FF ends; 04:A0BC)"""
    d=get(1);buf=bank(1);w=lambda a:buf[a-0x8000]|buf[a-0x7FFF]<<8
    d.words[0x8000]=(1,'MapObjectListsPtr');t=w(0x8000);d.words[t]=(0xA6,'MapObjectLists')
    for m in range(0xA6):
        p=w(t+2*m)
        if not 0x8000<=p<0xF800:continue
        d.names.setdefault(p,'MapObjects_%02X'%m);k=0
        while p<0xF800 and buf[p-0x8000]!=0xFF and k<40:
            r=buf[p-0x8000:p-0x7FF6];ty=r[0]&15
            c='object %d: %s'%(k,OBJ_TYPES.get(ty,'type %X'%ty))+(', directions %X'%(r[0]>>4) if r[0]>>4!=0xF else '')
            if ty==0:c+=' -> map %02X'%r[1]
            elif ty==1:c+=' kind %02X'%r[1]
            elif ty==0xF:c+=' item %02X'%r[7]
            if not d.item(p,10,'bytes',c):break
            p+=10;k+=1
        if p<0xF800 and buf[p-0x8000]==0xFF:d.item(p,1,'bytes','end of objects')
    L={1:4,2:2,3:1,4:4,5:5,6:5,7:2}
    t=w(0x8006);d.words.setdefault(t,(65,'AnimScriptPtrs'))
    for i in range(65):
        p=w(t+2*i);d.names.setdefault(p,'AnimScript_%02X'%i)
        while True:
            op=buf[p-0x8000]
            if op in(0,0xFF):d.item(p,1,'bytes','end');break
            if op not in L or not d.item(p,L[op],'bytes','anim op %d'%op):break
            p+=L[op]

def music(d,iscode):
    import decode_music as MU
    B=MU.B
    for sfx,tab,n,nm in ((False,MU.SONGS,MU.NSONG,'Song'),(True,MU.SFX,MU.NSFX,'Sfx')):
        d.words[tab]=(n,nm+'Table')
        for i in range(n):
            h,T=MU.header(i,sfx)
            d.names.setdefault(h,'%s_%02X'%(nm,i))
            y=1+(2 if B(h+1)&0x80 else 0)
            while B(h+y)<0x80:d.ptrs.append((h+y+1,h+y+2,3,h+(B(h+y+1)|B(h+y+2)<<8)&0xFFFF,0,h));y+=3
            y=1+(2 if B(h+1)&0x80 else 0)+3*len(T)+1
            d.item(h,y,'bytes','%s %d header: %s'%(nm.lower(),i,', '.join('ch%d +%04X'%(c,a-h) for c,a in T)))
            for c,a in T:
                d.names.setdefault(a,'%s_%02X_ch%d'%(nm,i,c))
                for st,L in MU.reach(h,c,a):
                    d.names.setdefault(st,'%s_%02X_%04X'%(nm,i,st))
                    for k,(x,t,kind) in enumerate(L):
                        if iscode(3,x):break
                        if kind=='op':                  # jumps: 16-bit offsets from the header
                            for o in ((2,) if B(x) in(0xCE,0xCF,0xDF) else (1,3) if B(x)==0xD1 else ()):
                                d.ptrs.append((x+o,x+o+1,3,h+(B(x+o)|B(x+o+1)<<8)&0xFFFF,0,h))
                        if k+1<len(L):ln=L[k+1][0]-x
                        else:
                            b=B(x)
                            if kind in('len','bad'):ln=1
                            elif kind=='note':ln=2 if (c<4 and b&0x80) else 1
                            else:
                                nm2,n0,n3=MU.OPS[b];ln=1+(n3 if c>=3 else n0)
                                if c>=4 and 0xE0<=b<=0xE3:ln=2
                        if ln<1 or ln>6:break
                        d.item(x,ln,'bytes',t)

def maps(get,iscode):
    import decode_maps as DM
    b1=get(1)
    b1.words[0x8002]=(1,'MapRecordsPtr')
    T=DM.T
    b1.names[T]='MapRecords'
    for m in range(DM.NMAPS):
        r=DM.rec(m)
        b1.item(T+8*m,8,'bytes','map %02X: header bank %02X idx %d, CHR bank %02X idx %d, room %02X ...'%(m,r[0]&0x3F,r[0]>>6,r[1]&0x3F,r[1]>>6,r[2]))
    seenhdr=set()
    for m in range(DM.NMAPS):
        try:Q=DM.Map(m)
        except Exception:continue
        d=get(Q.bank);q=Q.hdr
        d.words.setdefault(0x8000,(4,'MapHeaders'))
        if (Q.bank,q) in seenhdr:continue
        seenhdr.add((Q.bank,q))
        d.names.setdefault(q,'MapHeader_%02X'%m)
        h=Q.h
        for o,tb in ((8,0x3F if Q.world else Q.bank),(10,Q.bank),(12,Q.bank)):   # collision (bank 3F on the world map), actors, CHR
            v=h[o]|h[o+1]<<8
            if v>=0x8000:
                d.ptrs.append((q+o,q+o+1,tb,v,0,None))
                if o<12:get(tb).names.setdefault(v,('MapColl_%02X' if o==8 else 'MapActors_%02X')%m)
        d.item(q,14,'bytes','map %02X header: %dx%d screens, %d palettes/CHR sets%s, collision %04X, actors %04X, CHR %04X'%(m,h[0],h[1],h[5],', world' if Q.world else '',Q.coll,Q.actors,Q.chr1))
        n=h[0]*h[1];a=q+14
        if Q.world:                                 # world map: nametables are in banks 37-3E (32 pointers at 8000 in each),
            a+=2*n                                  # its header's nametable words stay raw; the attribute word points to
            d.words.setdefault(a,(n,None))          # 256 pointers (one per screen)
            for k,p in enumerate(Q.at):d.words.setdefault(p,(256,'WorldAttrTable'))
            a+=2*n;d.words.setdefault(a,(1,None));a+=2;d.words.setdefault(a,(h[5],None));a+=2*h[5]
            if h[5]<2:d.words.setdefault(a,(h[5],None))
            for wb in range(0x37,0x3F):get(wb).words.setdefault(0x8000,(32,'WorldNT%02X'%(wb-0x37)))
            continue
        d.words.setdefault(a,(n,None));a+=2*n
        d.words.setdefault(a,(n,None));a+=2*n
        d.words.setdefault(a,(1,None));a+=2
        d.words.setdefault(a,(h[5],None));a+=2*h[5]
        if h[5]<2:d.words.setdefault(a,(h[5],None))
        for k,p in enumerate(Q.nt):d.names.setdefault(p,'MapNT_%02X_%d'%(m,k))
        for k,p in enumerate(Q.at):d.names.setdefault(p,'MapAttr_%02X_%d'%(m,k))
        d.names.setdefault(Q.objpal,'MapObjPal_%02X'%m)
        for k,p in enumerate(Q.bgpal):d.names.setdefault(p,'MapPal_%02X_%d'%(m,k))
        for k,p in enumerate(Q.chr):get(chr_bank(Q)).names.setdefault(p,'MapCHR_%02X_%d'%(m,k))

def chr_bank(Q):
    import decode_maps as DM
    r=DM.rec(Q.id)
    return (r[1]&0x3F) if Q.count>=2 else Q.bank

if __name__=='__main__':
    A=annotate()
    for b,d in sorted(A.items()):
        print('%02X words %d  items %d (%d bytes)  names %d'%(b,len(d.words),len(d.items),sum(n for n,_,_ in d.items.values()),len(d.names)))
