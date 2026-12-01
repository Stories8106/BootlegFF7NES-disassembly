"""check_fixes_nestopia.py [12 13 19 15 21 ...]   fixes 12-21 in Nestopia, on the original and on the fixed ROM.
The homemade-emulator checks (check_chests, check_names, check_battery, check_sell) run unchanged on Nestopia: their
boot (check_sprites.boot: battery save, title, Continue) is swapped for one that loads the same save into Nestopia's
battery RAM and picks Continue (late_game.Run), behind an object with the homemade emulator's keys bitmask / frame() /
ram / wram / shot. Each check runs in its own process per ROM (FF7_ROM). Screenshots go to out/nfix_*.png.
  12  Continue on every map with animated tiles: tile buffer 0500 = the map's own animation data (bank 1), and a
      screenshot 260 frames in (the CHR-RAM steps the homemade check also reads aren't exposed by the core)
  13/14  open all 15 chests: item count change + a shot of the message (out/nfix_*_chest_NN.png)
  15/16/17/18/20  field menu screens (MENU_SCENES): Hero Drink's description, the Hairpin's icon, Red XIII's Wind spells
      (Cure4), Arcane's bonuses in the helmet list, Cloud's helmet list (Ember / Blaze); out/nfix_menus.png side by side
  arcane  helmet table row 31 as the ROM holds it
  19  buy the Battery: first offer and repeat offer, 1000 gil
  21  sell an X-Potion and an X-Mega at map 79's shop"""
import sys,os,subprocess,json
T=os.path.dirname(os.path.abspath(__file__));ROOT=os.path.dirname(T);sys.path.insert(0,T);os.chdir(ROOT)
BITS={1:'A',2:'B',4:'sel',8:'start',0x10:'up',0x20:'down',0x40:'left',0x80:'right'}
class N:
    """Nestopia behind the homemade emulator's interface"""
    def __init__(s,sav):
        import late_game as L
        s.r=L.Run(sav);s.n=s.r.n;s.ram=s.n.ram;s.wram=s.n.wram;s.keys=0
    def frame(s): s.n.frame(1,[v for b,v in BITS.items() if s.keys&b])
    def shot(s,f): s.n.shot(f.replace('out/','out/nfix_%s_'%TAG))
TAG='orig' if 'fixed' not in os.environ.get('FF7_ROM','') else 'fixed'
def patch_boot():
    import check_sprites as C
    C.boot=lambda sav:N(sav)

def water():
    import late_game as L, decode_maps as D
    from rom import bank
    b1=bank(1);b0=bank(0);out=[]
    for m in [m for m in range(D.NMAPS) if b0[0x6748+m]]:
        k=b0[0x6748+m];p=D.w(b1,D.w(b1,0xF100)+2*k)-0x8000;want=bytes(b1[p:p+256])
        n=N(L.make(m,0x80,0x80,D.Map(m).room))
        for f in range(260): n.frame()
        n.shot('out/wat_%02X.png'%m);out.append(['%02X'%m,n.ram[0x89]==m,bytes(n.ram[0x500:0x600])==want])
    return out
def chests():
    import check_chests as K
    return [['%02X'%m,r[7],K.run(m,r)] for m,r in K.chests()]
# menu scenes (fix, party, weapons, keys): one screenshot after the last key, out/nfix_<rom>_<name>.png; W = wait.
# Field menu: Start opens it; the first press after opening/entering a screen needs a wait before it registers.
MENU_SCENES=dict(
    herodrink=('16 Hero Drink description','023',None,'S W W D W A W A W R W D D D D D D W'),   # Item, page 2, 6th item
    hairpin=('15 Hairpin icon','402',69,'S W W D W D W D W A W W'),                      # Equip, Red XIII holding Hairpin
    arcane=('18 Arcane bonuses','402',None,'S W W D W D W D W A W W A W W A W D W'),     # Red XIII's helmet list, on Arcane
    cure4=('17 Cure4 name','402',None,'S W W D W D W A W W W'),                          # Magic, Red XIII's Wind spells
    ember=('20 Ember / Blaze','023',None,'S W W D W D W D W A W W A W W A W W D W'))     # Cloud's helmet list, on the first
def menus():
    import late_game as L, save_format as S
    shots=[]
    for name,(what,party,wpn,keys) in MENU_SCENES.items():
        w=[16,32,48,59,73,86,100]
        if wpn: w[4]=wpn
        sav=L.make(0x1A,0x80,0x90,party=tuple(int(c) for c in party),weapons=tuple(w))
        for s in range(3):     # helmets 11 (drop-only Mail, Ember after fix 20), 17 (shop Blaze), 31 (Arcane)
            body,info=S.read(sav,s);h=S.get(body,'helmets');h[10]=1;h[16]=1;h[30]=1;S.put(body,'helmets',h);S.write(sav,s,body,info)
        n=N(sav)
        for k in keys.split():
            n.keys={'W':0,'A':1,'B':2,'S':8,'U':0x10,'D':0x20,'L':0x40,'R':0x80}[k]
            for _ in range(6): n.frame()
            n.keys=0
            for _ in range(40): n.frame()
        n.shot('out/%s.png'%name);shots.append(name)
    return shots
def sheet(names,out):
    from PIL import Image,ImageDraw
    W,H=512,480;sh=Image.new('RGB',(2*W,len(names)*(H+16)),'white');d=ImageDraw.Draw(sh)
    for i,n in enumerate(names):
        for j,t in enumerate(('orig','fixed')):
            sh.paste(Image.open('out/nfix_%s_%s.png'%(t,n)).convert('RGB').resize((W,H),Image.NEAREST),(j*W,i*(H+16)+16));d.text((j*W+4,i*(H+16)+2),'%s %s'%(n,t),fill='black')
    sh.save(out)
def arcane():
    from rom import DATA,BSZ
    d=open(os.environ.get('FF7_ROM','rom/ff7_demake.nes'),'rb').read();o=16+5*BSZ+0xCA0C-0x8000
    return list(d[o:o+7])
def battery():
    import check_battery as B, io, contextlib
    out=[]
    for first in (1,0):
        f=io.StringIO()
        with contextlib.redirect_stdout(f): B.run('first' if first else 'again',1000,first)
        out.append(f.getvalue().strip())
    return out
def sell():
    import check_sell as X
    return [[name]+list(X.sell(item,'out/sell_%s.png'%name)) for item,name in ((4,'X-Potion'),(7,'X-Mega'))]
JOBS=dict(water=water,chests=chests,menus=menus,arcane=arcane,battery=battery,sell=sell)
if __name__=='__main__':
    if sys.argv[1:2]==['--job']:
        patch_boot();print(json.dumps(JOBS[sys.argv[2]]()));sys.exit()
    want=sys.argv[1:] or list(JOBS)
    for j in want:
        r={}
        for rom in ('rom/ff7_demake.nes','rom/ff7_demake_fixed.nes'):
            p=subprocess.run([sys.executable,__file__,'--job',j],env=dict(os.environ,FF7_ROM=rom),capture_output=True,text=True)
            if p.returncode: print(j,rom,'FAILED',p.stderr[-800:]);continue
            r[rom]=json.loads(p.stdout.strip().split('\n')[-1])
        print('==',j);[print('  %-26s %s'%(os.path.basename(k),v)) for k,v in r.items()]
        if j=='menus' and len(r)==2: sheet(list(MENU_SCENES),'out/nfix_menus.png');print('  original | fixed: out/nfix_menus.png')
        if j=='chests' and len(r)==2: sheet(['chest_%02d'%c for c in (7,4,8,12,15)],'out/nfix_chests.png');print('  changed messages, original | fixed: out/nfix_chests.png')
