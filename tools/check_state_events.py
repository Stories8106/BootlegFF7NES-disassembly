"""Sections for check_state.py (Ph5): the game's own screens read with screen_text.py, and the bytes each action changes.
Every section starts from a save made by late_game.make, booted in Nestopia through Continue (Game). Button timing:
8-frame presses, 60 frames apart (shorter presses are missed while a menu redraws)."""
import sys,os
import late_game as L, save_format as S, decode_maps as M, decode_battle as T, screen_text as ST
from rom import bank
F=S.FIELDS;b0=bank(0);EQ=[T.w5(T.P['equip']+2*k) for k in range(4)]
class Game:
    def __init__(s,sav): s.r=L.Run(sav);s.n=s.r.n;s.W=s.r.W;s.R=s.r.R
    def tap(s,k,w=60): s.r.go(8,[k]);s.r.go(w)
    def keys(s,seq,w=60):
        for k in seq.split(): s.tap({'A':'A','B':'B','U':'up','D':'down','L':'left','R':'right','S':'start'}[k],w)
    def hold(s,k,f): s.r.go(f,[k])
    def mem(s): return bytes(s.W[:0x500])
    def nums(s): return ST.numbers(ST.frame(s.n))
    def gil(s): return s.W[0x2E]|s.W[0x2F]<<8|s.W[0x30]<<16
def save_at(m,px,py,facing,edit=None,**kw):
    Q=M.Map(m);sx=max(0,min(px-120,Q.w*256-256));sy=max(0,min(py-120,Q.ht*240-240))
    sav=L.make(m,px-sx&255,py-sy&255,(sy//240)*Q.w+sx//256,sx%256,sy%240,facing=facing,**kw)
    if edit:
        for s in range(3):
            b,i=S.read(sav,s);b=bytearray(b);edit(b);S.write(sav,s,b,i)
    return sav
def town(edit=None,**kw):
    """item shop map 79, standing below the counter"""
    kw.setdefault('party',(0,1,2));kw.setdefault('level',30);kw.setdefault('hp',500);return save_at(0x79,192,112,4,edit,**kw)
def put(b,f,v): S.put(b,f,v)
def u16s(v): return [x&255 for x in v],[x>>8 for x in v]
def menu_stats(b,c):
    """Str Vit Int Spr Agl as the Status screen shows them: base*level/50 (+1 from level 100) + 10 (0E:AFEE; battle's 04:AE7E
    adds 5, so the screen shows each stat 5 higher than battle uses) + worn equipment bonuses + permanent bonus"""
    lv=b[0x43+c];base=T.stats(c+1);out=[]
    for k,(n,bf) in enumerate((('atk','bonus_attack'),('dfn','bonus_defense'),('mat','bonus_magic_attack'),('mdf','bonus_magic_defense'),('spd','bonus_speed'))):
        v=base[n]*lv//50+(lv>=100)+10
        for sl,f in enumerate(('helmet','armor','arm','accessory')):
            i=b[F[f][0]-0x6000+c]
            if i: v+=T.B5[EQ[sl]-0x8000+7*(i-1)+1+k]
        out.append(v+b[F[bf][0]-0x6000+c])
    return out
WEAP=(16,32,48,59,73,86,100);MAT=[1,2,3,6,4,5,7]           # what late_game.make equips
ALL=['display','potion','herodrink','equip','party','shop','walk','battle','magic','chest','script','save']

def run(say,ok,diff,show,g,u24,only=None):
    def check(name,before,after,allowed,extra=()):
        D=diff(before,after,0x6000,0x6479)
        say('  %s changed: %s'%(name,show(D) or 'nothing'))
        ok(set(D)<=set(allowed),'%s touches only %s'%(name,', '.join(sorted(allowed))),set(D)-set(allowed))
        for cond,what,x in extra: ok(cond,'%s: %s'%(name,what),x)
        return D
    hp=lambda m,c:g(m,'hp_lo',c)|g(m,'hp_hi',c)<<8;mhp=lambda m,c:g(m,'maxhp_lo',c)|g(m,'maxhp_hi',c)<<8
    ex=lambda m,c:g(m,'exp_lo',c)|g(m,'exp_mid',c)<<8|g(m,'exp_hi',c)<<16

    def display():
        say('== display: numbers the menus show, read off the Nestopia frame (screen_text.py), against the saved bytes')
        LV=[31,42,53,24,35,46,57];HP=[101,202,303,404,505,606,707];MHP=[511,622,733,844,955,666,777];EXP=[1234,2345,3456,456,567,678,789]
        WL=[11,12,13,14,15,16,17];ML=[3,5,7,2,4,6,8]
        def edit(b):
            put(b,'level',LV);lo,hi=u16s(HP);put(b,'hp_lo',lo);put(b,'hp_hi',hi);lo,hi=u16s(MHP);put(b,'maxhp_lo',lo);put(b,'maxhp_hi',hi)
            put(b,'exp_lo',[e&255 for e in EXP]);put(b,'exp_mid',[e>>8&255 for e in EXP]);put(b,'exp_hi',[e>>16 for e in EXP])
            for c,w in enumerate(WEAP): b[F['weapons'][0]-0x6000+w-1]=WL[c]
            put(b,'materia_level',ML);put(b,'items',list(range(1,18)))
            for k,f in enumerate(('bonus_attack','bonus_defense','bonus_magic_attack','bonus_magic_defense','bonus_speed')): put(b,f,[(3*c+k)%11 for c in range(7)])
            put(b,'helmet',[8,0,0,0,0,0,0]);put(b,'arm',[0,20,0,0,0,0,0])
            for c,m in enumerate(MAT[:3]):
                s=(m-1)*9;b[F['spell_level'][0]-0x6000+s]=c+2;b[F['spell_pp'][0]-0x6000+s]=c+1
        sav=town(edit,gil=1234567)
        G=Game(sav);m=G.mem();G.tap('start')
        N=G.nums();want=[]
        for k,c in enumerate((0,1,2)): want+=[(6+6*k,8,'%03d'%LV[c]),(7+6*k,8,'%04d'%HP[c]),(7+6*k,13,'%04d'%MHP[c])]
        want.append((26,8,'1234567'))
        ok(N==want,'main menu: level, HP, max HP of the three active members and gil',N if N!=want else '')
        G.keys('A A')
        for c in (0,1,2):
            N={(r,col):t for r,col,t in G.nums()};p,_,_,gr=T.weapon(WEAP[c])
            exp={(12,7):'%03d'%LV[c],(13,7):'%04d'%HP[c],(13,12):'%04d'%MHP[c],(20,8):'%06d'%EXP[c],(20,15):'%06d'%T.exp_next(LV[c]),
                 (25,13):'%02d'%WL[c],(25,25):'%d'%min(255,p+(WL[c]-1)*gr),(27,13):'%02d'%ML[c]}
            bad={q:(v,N.get(q)) for q,v in exp.items() if N.get(q)!=v}
            ok(not bad,'Status %s: level, HP, max HP, exp, exp to next level (05 table), weapon level and power at that level, materia level'%S.NAMES[c],bad if bad else '')
            st=menu_stats(m,c);got=[int(N.get((r,25),'-1')) for r in (6,9,12,15,18)]
            ok(st==got,'Status %s: Str Vit Int Spr Agl = base*level/50 + 10 + worn equipment + permanent bonuses'%S.NAMES[c],'want %s got %s'%(st,got) if st!=got else '')
            G.tap('right')
        G=Game(sav);G.keys('S D D A A')
        N={(r,col):t for r,col,t in G.nums() if r>=20};sp=T.spell((MAT[0]-1)*9+1)
        exp={(21,6):'02',(21,21):'%03d'%(sp['power']+(2-1)*sp['growth']),(25,14):'01',(25,17):'%02d'%sp['maxpp']}
        bad={q:(v,N.get(q)) for q,v in exp.items() if N.get(q)!=v}
        ok(not bad,'Magic, Cloud first spell: spell level, power at that level, PP left / max PP',bad if bad else '')
        G=Game(sav);G.keys('S D A A');seen=[];last=None
        for k in range(8):
            pg=[int(t) for r,c,t in G.nums() if 6<=r<=19 and c>20]
            if pg!=last: seen+=pg;last=pg
            if len(seen)>=17: break
            G.tap('right')
        ok(seen==list(range(1,18)),'Item screen: counts of items 1-17 in order',seen)

    def potion():
        say('== menu: Potion on Cloud, then (Right) on Barret')
        G=Game(town(lambda b:(put(b,'items',[3]*17),put(b,'hp_lo',[100]*7),put(b,'hp_hi',[0]*7))));a=G.mem()
        G.keys('S D A A A A A');b=G.mem();G.keys('R A');c=G.mem()
        check('Potion on Cloud',a,b,{'items','hp_lo','hp_hi'},[(g(b,'items')==g(a,'items')-1,'Potion count -1',''),(hp(b,0)==min(mhp(a,0),100+500),'HP 100 -> min(max HP, 600)',hp(b,0))])
        check('Potion on Barret',b,c,{'items','hp_lo','hp_hi'},[(g(c,'items')==g(b,'items')-1,'Potion count -1',''),(hp(c,1)==min(mhp(b,1),600),'Barret HP 100 -> min(max HP, 600)',hp(c,1))])

    def herodrink():
        say('== menu: Hero Drink (item 12) on Cloud')
        G=Game(town(lambda b:put(b,'items',[3]*17)));a=G.mem();G.keys('S D A A A');G.keys('R D D D D D A A A',100);b=G.mem()   # the list redraws its help text slowly: 100 frames per press
        k=g(a,'items',11)-g(b,'items',11)                                  # uses (a press can land twice)
        check('Hero Drink',a,b,{'items','bonus_hp','maxhp_lo','maxhp_hi','hp_lo','hp_hi'},[(k>=1,'Hero Drink count -%d'%k,''),
            (g(b,'bonus_hp')==g(a,'bonus_hp')+k,'bonus_hp +1 per use (permanent; battle counts it as 5 max HP)',g(b,'bonus_hp')),(mhp(b,0)==mhp(a,0)+250*k,'max HP +250 per use for now (0E:A8B2)',mhp(b,0))])

    def equip():
        say('== menu: Equip a helmet on Cloud (first one the list offers)')
        def ed(b):
            for f,n in (('helmets',55),('armors',128),('arms',105),('accessories',58)): put(b,f,[2]*n)
        G=Game(town(ed));a=G.mem();G.keys('S D D D A A A D A');b=G.mem();h=g(b,'helmet')
        bon=T.B5[EQ[0]-0x8000+7*(h-1)] if h else 0
        check('Equip helmet',a,b,{'helmet','helmets','maxhp_lo','maxhp_hi','hp_lo','hp_hi'},[(h!=0,'Cloud now wears helmet %d'%h,''),
            (h and g(b,'helmets',h-1)==g(a,'helmets',h-1)-1,'that helmet count -1',''),(mhp(b,0)==mhp(a,0)+bon,'max HP + its HP bonus %d (0E:C625)'%bon,mhp(b,0))])

    def party():
        say('== menu: Party, swap the first two members')
        G=Game(town());a=G.mem();G.keys('S D D D D A A D A');b=G.mem()
        check('Party swap',a,b,{'party'},[(g(b,'party',0)==g(a,'party',1) and g(b,'party',1)==g(a,'party',0),'603C/603D swapped','')])

    def shop():
        say('== shop: buy one Potion (map 79)')
        G=Game(town(lambda b:put(b,'items',[3]*17),gil=5000));a=G.mem();G.hold('up',30);G.r.go(30)
        for k in range(20):                                        # talk, Buy, Potion (first), confirm: A until gil changes
            G.tap('A')
            if G.gil()!=u24(a,'gil'): break
        G.r.go(60);b=G.mem();import decode_shops as SH;pr=SH.item_price(1)
        check('buy a Potion',a,b,{'items','gil','encounter_steps'},[(g(b,'items')==g(a,'items')+1,'Potion count +1',''),(u24(a,'gil')-u24(b,'gil')==pr,'gil - %d (05 price table)'%pr,u24(a,'gil')-u24(b,'gil'))])

    def walkf(G,limit):
        log=[];prev=(G.W[0x2C],G.W[0x2D]);dirs=('right','down','left','up');f=0
        while G.R[0x4F]!=4 and f<limit:
            G.r.go(1,[dirs[f//160%4]]);f+=1;cur=(G.W[0x2C],G.W[0x2D])
            if cur!=prev: log.append((f,)+cur);prev=cur
        return log,f
    def walk():
        say('== world map: random-encounter countdown')
        G=Game(L.make(0,0x30,0x40,0x37,level=50,party=(0,1,2)));a=G.mem();log,f=walkf(G,1500);b=G.mem()
        say('  countdown changes (frame, 602C, 602D): %s'%log[:10])
        arm=[x for x in log if x[2]==0xFF][:1];start=arm[0][1] if arm else None;tab=list(b0[0xDE58-0x8000:0xDE60-0x8000])
        dec=[log[i][1]-log[i+1][1] for i in range(len(log)-1) if log[i+1][2]==0xFF and log[i][2]==0xFF]
        check('walking',a,b,{'encounter_steps','encounter_armed'},[(start in tab,'armed (602D = FF) with a value from 00:DE58 %s'%tab,start),
            (dec and all(d==1 for d in dec),'then 1 less per step',dec[:20])])
        G=Game(L.make(0,0x30,0x40,0x37,level=50,party=(0,1,2)));G.W[0x2C]=3;G.W[0x2D]=0xFF;log,f=walkf(G,2000)
        ok(G.R[0x4F]==4 and log and log[-1][1]==0,'countdown set to 3 by hand: a battle starts when it reaches 0',log)
    def battle_from(G,first=''):
        G.r.go(320);a=G.mem()
        if first: G.keys(first,50)
        for k in range(400):
            G.tap('A',20)
            if G.R[0x4F]!=4: break
        G.r.go(300);return a,G.mem()
    BATTLE={'gil','exp_lo','exp_mid','exp_hi','level','hp_lo','hp_hi','maxhp_lo','maxhp_hi','items','helmets','armors','arms','accessories',
            'weapons','weapon_use_lo','weapon_use_hi','encounter_steps','encounter_armed'}
    def rewards(a,b):
        gain=[ex(b,c)-ex(a,c) for c in range(3)];gg=u24(b,'gil')-u24(a,'gil');lvup=[g(b,'level',c)!=g(a,'level',c) for c in range(3)]
        tot=[t for t in range(5*gg,5*gg+5) if all(lvup[c] or gain[c]==t//3 for c in range(3))]
        ok(gg>0 and tot!=[],'exp and gil: each member gets total//3, gil = total//5 (04:E796)','exp %s gil %d'%(gain,gg))
    def battle():
        say('== random battle, everyone Fights')
        G=Game(L.make(0,0x30,0x40,0x37,level=50,party=(0,1,2)));G.W[0x2C]=1;G.W[0x2D]=0xFF;walkf(G,2000)
        a,b=battle_from(G);D=check('battle (Fight)',a,b,BATTLE);rewards(a,b)
        wu=D.get('weapon_use_lo',[])+D.get('weapon_use_hi',[]);used={WEAP[c]-1 for c in range(3)}
        ok(wu and {i for i,_,_ in wu}<=used,'weapon use counters move only for the three equipped weapons %s'%sorted(used),wu)
        h=D.get('hp_lo',[])+D.get('hp_hi',[]);ok({i for i,_,_ in h}<={0,1,2},'HP changes only for the active members',h)
    def magic():
        say('== random battle, Cloud casts his first spell once (B D A A A), then everyone Fights')
        G=Game(L.make(0,0x30,0x40,0x37,level=50,party=(0,1,2)));G.W[0x2C]=1;G.W[0x2D]=0xFF
        G.W[F['materia_level'][0]-0x6000+MAT[0]-1]=3                       # make() gives level 9, which gains no more exp
        walkf(G,2000);a,b=battle_from(G,'B D A A A');s=(MAT[0]-1)*9
        D=check('battle (Magic)',a,b,BATTLE|{'spell_pp','spell_use_lo','spell_use_hi','materia_exp_lo','materia_exp_hi','materia_level','spell_level'},
            [(g(b,'spell_pp',s)==g(a,'spell_pp',s)-1,'spell %d PP -1'%(s+1),g(b,'spell_pp',s)),(g(b,'spell_use_lo',s)==g(a,'spell_use_lo',s)+1,'spell %d use count +1'%(s+1),g(b,'spell_use_lo',s)),
             (g(b,'materia_exp_lo',MAT[0]-1)==g(a,'materia_exp_lo',MAT[0]-1)+1 or g(b,'materia_level',MAT[0]-1)!=g(a,'materia_level',MAT[0]-1),'materia %d exp +1 per cast (04:E2B8)'%MAT[0],'')])
        rewards(a,b)
    def chest():
        import decode_objects as O
        m,r=[(m,r) for m,p in enumerate(O.maps()) for r in (O.recs(p) if p else []) if r[0]&15==15][0]
        say('== chest: first chest record (map %02X), opened from below'%m)
        Q=M.Map(m);A=[bytearray(x) for x in Q.npcs()];c=A[r[6]];cx,cy=c[4]|c[5]<<8,c[6]|c[7]<<8
        def ed(b):
            for i,x in enumerate(A):
                if i: b[0x500+10*i:0x50A+10*i]=x
            b[0x500+10*len(A):0x600]=b'\xFF'*(0x100-10*len(A));put(b,'items',[5]*17);put(b,'chests',[0]*10)
        G=Game(save_at(m,cx,cy+16,4,ed,party=(0,1,2),level=50));a=G.mem();G.hold('up',12);G.r.go(20)
        for k in range(30):
            G.tap('A',40)
            if G.mem()[0x31:0x3B]!=a[0x31:0x3B]: break
        G.r.go(200);b=G.mem();bits=diff(a,b,0x6031,0x603B).get('chests',[])
        check('chest',a,b,{'chests','items','helmets','armors','arms','accessories','weapons','gil','encounter_steps','encounter_armed'},
            [(len(bits)==1,'one chest bit set',bits)])
    def script():
        say('== story script: buy the Battery (repeat offer, script 00:84, map 67)')
        clear=(0x4C,0x4D,0x4E,0x4F,0x50);A=M.Map(0x67).npcs()
        def ed(b):
            for k,x in enumerate(A):
                if k: b[0x500+10*k:0x50A+10*k]=x
            b[0x500+10*len(A):0x600]=b'\xFF'*(0x100-10*len(A));put(b,'key_items',[0,0])
        G=Game(save_at(0x67,0x70,0x60,4,ed,clear=clear,gil=1000,party=(0,1,2),level=50));a=G.mem();G.hold('up',40)
        for k in range(40):
            G.tap('A',56)
            if G.gil()!=1000: break
        G.r.go(200);b=G.mem()
        check('Battery',a,b,{'gil','key_items','flags','encounter_steps'},[(u24(a,'gil')-u24(b,'gil')==300,'gil - 300',u24(b,'gil')),(g(b,'key_items')&1,'key item 12 (bit 0) given','')])
    def save():
        say('== menu Save: three copies of the live state')
        G=Game(town(gil=4321));G.keys('S D D D D D A A');G.r.go(120);live=G.mem();sv=bytes(G.W[:0x2000]);p3=bytes(G.R[0x300:0x400])
        ok(all(S.valid(sv,q) for q in range(3)),'three valid copies (checksum and AA 55 A5 5A)')
        bd=S.read(sv,0)[0];ok(bytes(bd[:0x479])==live[:0x479],'copy = live 6000-6478')
        nd=sum(x!=y for x,y in zip(bd[0x500:],p3));ok(nd==0,'copy = live actor page 0300',nd)
    for name in only or ALL: locals()[name]()
