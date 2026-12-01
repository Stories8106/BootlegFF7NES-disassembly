"""check_rare_enemies.py [N]   the three enemy kinds the patched playthroughs never met (0x22, 0x32, 0x47), fought on
the fixed ROM in Nestopia. Enemy ids are 6F50+ (6F56+ holds their levels).
  0x32: N walks from edited saves (late_game.make, level 40) on random cells of world areas 75/85/86, between the doors of
        maps 13 and 34, where the original run met it (out/play_boost 37.56M frames)
  0x47: N walks from edited saves in area 95 (groups 35/36; the original met it there at 37.47M)
  STATE=file: N walks from a playthrough's Nestopia state instead (real flags, levels, party; FORCE=1 shortens the
        encounter countdown as autoplay --grind does), e.g. out/play_grind/state_34_3940540_00_104_130/crash.bin
        (patched run, area 86) or out/play_boost/state_00_37473087.bin (original run, area 95)
(0x22 is a scripted fight, not tested here: the map 54 prize arena, out/play_choice/arena_BD, fights and wins it.)
Each walk: idle a random number of frames, step in a small square until a battle starts, record the enemy list, then
hold A until the battle ends and report whether it was won. FF7_ROM picks the ROM (default the fixed one)."""
import sys,os,random
T=os.path.dirname(os.path.abspath(__file__));sys.path.insert(0,T);os.chdir(os.path.dirname(T))
os.environ.setdefault('FF7_ROM','rom/ff7_demake_fixed.nes')
from multiprocessing import Pool
import late_game as L, check_areas as A
FORCE=os.environ.get('FORCE')=='1'
LEVEL=int(os.environ.get('LEVEL','40'))                  # party level of the edited saves
def place(x,y,clear=(),level=99):
    px,py=(x*16-0x80)%4096,(y*16-0x70)%3840                    # camera: the player cell at sprite (80,70)
    return L.make(0,0x80,0x70,(py//240)*16+px//256,px%256,py%240,clear=clear,level=level)
def fight(r,limit=30000):
    """battle running: hold A until the field comes back; won = some active member has HP"""
    for f in range(limit):
        r.go(1,['A'] if f%8<2 else [])
        if r.R[0x4F]!=4: break
    W=r.W;return r.R[0x4F]!=4 and any(W[0x4A+W[0x3C+k]]|W[0x51+W[0x3C+k]]<<8 for k in range(min(W[0x3B],3)))
class St(L.Run):
    """a Nestopia state from a playthrough (real flags, levels, party) instead of an edited save"""
    def __init__(s,fn):
        from nestopia import Nestopia
        s.n=n=Nestopia(L.ROM);n.load(open(fn,'rb').read());s.W,s.R=n.wram,n.ram;s.f=0
def walk_state(a):
    fn,seed=a;r=St(fn);r.go(1+seed)
    for i in range(1500):
        if FORCE and r.W[0x2C]>2: r.W[0x2C]=2                # FORCE=1: encounter countdown short (as autoplay --grind)
        r.go(16,[('right','down','left','up')[(i//3)%4] if i%2==0 else ('left','up','right','down')[(i//3)%4]])
        if r.R[0x4F]==4:
            r.go(30);en=[r.w(0x6F50+j) for j in range(r.w(0x6F4F))];return a,'%02X'%r.R[0x17],en,fight(r)
    return a,'%02X'%r.R[0x17],None,None
def walk(a):
    x,y,seed=a;r=L.Run(place(x,y,level=LEVEL));r.go(5+seed)                 # idle: the random numbers run every frame
    for i in range(300):
        r.go(16,[('right','down','left','up')[(i//3)%4] if i%2==0 else ('left','up','right','down')[(i//3)%4]])
        if r.R[0x4F]==4:
            r.go(30);en=[r.w(0x6F50+j) for j in range(r.w(0x6F4F))];return a,'%02X'%r.R[0x17],en,fight(r)
    return a,'%02X'%r.R[0x17],None,None
if __name__=='__main__':
    N=int(sys.argv[1]) if len(sys.argv)>1 else 40;rnd=random.Random(1);R=A.regions(0)
    cells=lambda areas:[q for q in R if A.area(*q) in areas]
    near=lambda:[(*q,rnd.randrange(600)) for q in rnd.choices(cells({0x75,0x85,0x86}),k=N)]   # between the doors of maps 13 and 34,
    jobs={0x32:near(),0x47:[(*q,rnd.randrange(600)) for q in rnd.choices(cells({0x95}),k=N)]}                                     # where the original run met both (37.47M-37.56M frames)
    if os.environ.get('STATE'):                                        # STATE=file: N walks from that playthrough state
        J=[(os.environ['STATE'],rnd.randrange(2000)) for _ in range(N)]
        with Pool(8,maxtasksperchild=1) as p: res=list(p.imap(walk_state,J))
        import collections;c=collections.Counter(tuple(sorted(set(x[2]))) for x in res if x[2])
        print('%d battles in %d walks, areas %s, all won: %s'%(sum(1 for x in res if x[2]),N,sorted({x[1] for x in res}),all(x[3] for x in res if x[2])))
        for k,v in c.most_common(): print('   %3d  %s'%(v,' '.join('%02X'%e for e in k)))
        sys.exit()
    with Pool(8,maxtasksperchild=1) as p:
        for e,J in jobs.items():
            res=list(p.imap(walk,J));hit=[x for x in res if x[2] and e in x[2]]
            print('enemy %02X: %d battles in %d walks, %d with it, all won: %s'%(e,sum(1 for x in res if x[2]),len(J),len(hit),all(x[3] for x in res if x[2])))
            print('   met:',' '.join('%02Xx%d'%kv for kv in sorted(__import__('collections').Counter(v for x in res if x[2] for v in set(x[2])).items())))
            for x in hit[:3]: print('   cell',x[0][:2],'area',x[1],'enemies',['%02X'%v for v in x[2]],'won',x[3])
