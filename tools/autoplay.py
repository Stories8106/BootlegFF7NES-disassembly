"""autoplay.py [--emu nestopia|ours] [--route 02,03,...] [--frames N] [--log F]   Ph6: play the game from power-on with a bot that only
reads RAM and presses buttons, so the same run works in Nestopia (independent) and in tools/emu (code coverage).
Each tick: in battle (bank 04) press A (Fight); otherwise walk one 16x16 cell along a shortest path (static collision,
check_doors.ok) to the door on this map that leads to the next map of the route; if a step does not move the player,
press A (dialogue, cutscenes, talk) and remember the cell as blocked for a while.
Player cell = (actor0 x + scroll x) / 16, (actor0 y + scroll y) / 16  (actor page 0300 bytes 4 and 6; scroll $18/$19, $1A/$1B).
Everything seen is logged: maps entered, flags set and cleared, battles (enemy ids 6F50, result), script pointers ($A7) at
each frame, screenshots at map changes (out/play/)."""
import sys,os,collections,argparse,json
T_=os.path.dirname(os.path.abspath(__file__));sys.path.insert(0,T_);os.chdir(os.path.dirname(T_))
import decode_maps as M, check_doors as CD, map_overlay as V
NAMES={'A':0x01,'B':0x02,'sel':0x04,'start':0x08,'up':0x10,'down':0x20,'left':0x40,'right':0x80}
class Nst:
    """Nestopia; every 300 frames keeps a state in out dir crash.bin plus the keys pressed since (crash.keys), so a core crash can be replayed"""
    def __init__(s,rom,out='out/play'):
        from nestopia import Nestopia
        s.n=Nestopia(rom);s.R=s.n.ram;s.W=s.n.wram;s.k=0;s.out=out;s.keylog=[]
    def frame(s,k=()):
        if s.k%300==0:
            open(s.out+'/crash.bin','wb').write(bytes(s.n.save()));s.keylog=[]
            s.kf=open(s.out+'/crash.keys','w')
        s.kf.write(' '.join(k)+'\n');s.kf.flush();s.k+=1
        s.n.frame(1,list(k))
    def shot(s,f): s.n.shot(f)
class Ours:
    def __init__(s,rom):
        import importlib.util as u
        sp=u.spec_from_file_location('nesemu','tools/emu/__main__.py');m=u.module_from_spec(sp);sp.loader.exec_module(m);s.n=m.NES();s.R=s.n.ram;s.W=s.n.wram
    def frame(s,k=()): s.n.keys=sum(NAMES[x] for x in k);s.n.frame()
    def shot(s,f): s.n.shot(f)
DIRS={'up':(0,-1),'down':(0,1),'left':(-1,0),'right':(1,0)}
FACE={8:'up',5:'down',0xB:'left',2:'right'}                # op 01 facing nibble = 00:F2BD[pose $0301] (checked in Nestopia on map 1E:
                                                             # up 8, down 5, left B, right 2; F any). Was read as joypad bits, so
                                                             # 47 down/left/right triggers were never faced
import decode_scripts as DS
from rom import bank
# per-map handlers, run every field frame: bank 0 MapHandler 00:9BEB (tables 9C11 maps < 80, 9D11 maps 80+; LDA #id + JSR 9F7D|889C
# script, 9F81|88C7 event) and bank 2 02:A2FE (tables A326 / A426; JSR A4B6 script, A4BA event, bank 2 script tables)
HANDLERS={0:((0x9C11,0x9D11),(0x9F7D,0x889C),(0x9F81,0x88C7)),2:((0xA326,0xA426),(0xA4B6,),(0xA4BA,))}
BK={b:bank(b) for b in HANDLERS};HT={};HS={}
for b,(tabs,_,_) in HANDLERS.items():
    d=BK[b];HT[b]=[d[t-0x8000+2*i]|d[t-0x7FFF+2*i]<<8 for t in tabs for i in range(0x80)];HS[b]=sorted(set(HT[b]))
B0=BK[0];B5=bank(5)
import decode_scripts as DS
SCR={(b,k,i):p for b in (0,2) for k,i,p in DS.entries(b)}
def handler_scripts(m):
    """(bank, kind, id) for every script / event the map's per-frame handlers run (kind 0 ids 00-7F, 1 ids 80-FF, 2 event)"""
    out=[]
    for b,(tabs,scr,evt) in HANDLERS.items():
        a=HT[b][m&0xFF];e=min([h for h in HS[b] if h>a]+[a+0x200]);d=BK[b][a-0x8000:e-0x8000]
        for i in range(len(d)-4):
            if d[i]==0xA9 and d[i+2]==0x20:
                t=d[i+3]|d[i+4]<<8
                if t in scr: out.append((b,1 if d[i+1]>=0x80 else 0,d[i+1]&0x7F))
                elif t in evt: out.append((b,2,d[i+1]))
    return out
STAIRS={}
def stairs(m):
    """doors of map m that lead to map m itself (the pillar, map 19: stairs between floors): {door cell: {direction: arrival
    cell}}. The record's high nibble is the joypad directions that work (8 up 4 down 2 left 1 right, F any)"""
    if m not in STAIRS:
        out={}
        for k,t,x,y,i,r in CD.TH[m]:
            if k!='D' or r[1]!=m or not CD.inmap(m,x,y): continue
            a=CD.arrive(r);nib=r[0]>>4
            for d,bit in (('up',8),('down',4),('left',2),('right',1)):
                if nib==0xF or nib&bit: out.setdefault((x>>4,y>>4),{}).setdefault(d,a[1:])
        STAIRS[m]=out
    return STAIRS[m]
EXITS={}
def exits(m):
    """{cell: directions} doors of map m to other maps, by the directions they accept (stepping on one there leaves the map:
    map 00's Midgar exit sits on the straight line from its arrival to Kalm)"""
    if m not in EXITS:
        out={}
        for k,t,x,y,i,r in CD.TH.get(m,()):
            if k!='D' or r[1]==m or not CD.inmap(m,x,y): continue
            nib=r[0]>>4
            out.setdefault((x>>4,y>>4),set()).update(d for d,bit in (('up',8),('down',4),('left',2),('right',1)) if nib==0xF or nib&bit)
        EXITS[m]=out
    return EXITS[m]
OKC={}
def passable(m,ride=0):
    """set of walkable cells of map m for vehicle ride (CD.ok, computed once: it was a quarter of the bot's time)"""
    if (m,ride) not in OKC:
        w,h=CD.size(m);y0=CD.oy(m)
        OKC[(m,ride)]={(x,y) for x in range(w) for y in range(y0,y0+h) if CD.ok(m,x,y,ride)}
    return OKC[(m,ride)]
def triggers(m,flags):
    """(name, facing, cells) for every op 01 position trigger the map handlers can reach with these flags (REQUIRE ops before it)"""
    out=[];TRAP[(m,bytes(flags))]=[]
    for b,k,i in handler_scripts(m):
        p=SCR.get((b,k,i))
        if p is None: continue
        ins,_=DS.run(b,p)
        for a,op,g in ins:
            if op in(2,3):
                f=g[0]-1;v=flags[f>>3]>>(f&7)&1
                if v!=(op==2): break
            if op==1:
                x=g[1]<<8|g[2];y=g[3]<<8|g[4];nx,ny=g[5]>>4,g[5]&15
                if g[1]==0xFF or g[3]==0xFF: break
                cells=[((x>>4)+u,(y>>4)+v) for u in range(nx+1) for v in range(ny+1)]
                if any(o==0x13 and g2[1] for _,o,g2 in ins):         # BATTLE with $060F set: the enemy takes no damage, so the party
                    ride=[g2[0] for _,o,g2 in ins if o==0x38][:1]    # can only die (map 00's marsh, script A0, on foot: op 38 00 =
                    TRAP.setdefault((m,bytes(flags)),[]).append((ride[0] if ride else None,cells))   # $6022 vehicle 0). Never a goal,
                    break                                            # and its cells are kept out of every path
                out.append(('%s%s%02X'%('' if b==0 else '02:','E' if k==2 else '',i+(0x80 if k==1 else 0)),FACE.get(g[0]&15),cells))
                if any(o==0x1E for _,o,_ in ins): USE.add(out[-1][0])   # op 1E: 'use a key item here' (map 1A's Battery at the wire)
                break
    fl=lambda f:flags[(f-1)>>3]>>((f-1)&7)&1
    if m==0x43 and fl(0xD1) and not fl(0xE2):                       # Bone Village dig: native code 00:9E43 (not a script) marks
        T=bank(0)[0x9F09-0x8000:0x9F09-0x8000+75]                    # a spot when A is pressed standing exactly on it (100 gil,
        for j in range(15):                                          # max 5; table 9F09: flag, x16, y16); script EC (the foreman)
            f,x,y=T[5*j],T[5*j+1]<<8|T[5*j+2],T[5*j+3]<<8|T[5*j+4]  # then digs, and only spot DE (23,11) holds the Lunar Harp
            if not fl(f): out.append(('DIG%02X'%f,None,[(x>>4,y>>4)]))
    return out
USE=set();TRAP={}
PEND={}
def grind_near(B,d=None):
    """--grind MAP:X,Y: within 3 cells of X,Y (d=3), or, until it has once stood on X,Y, on it (d=0: on-foot triggers there)"""
    if len(GRIND)<2: return True
    m=max(abs(a-b) for a,b in zip(B.cell(),GRIND[1]))
    if m==0: B.greached=True
    return m<=(d if d is not None else 3 if getattr(B,'greached',False) else 0)
ANSWERS={}                                                           # --answers: yes/no op address -> 0 first / 1 second answer
GRIND=[]                                                             # --grind: [map], random battles kept on there (with --boost)
SIDE=set()                                                           # --side: side-quest goals in place of the story maps
def pending_maps(flags):
    """maps with a story event waiting: one of their handler scripts passes its flag tests (ops 02/03) with these flags
    and sets (op 06) a flag that is still clear. Cached per flag state"""
    k=bytes(flags)
    if k in PEND: return PEND[k]
    fl=lambda f:flags[(f-1)>>3]>>((f-1)&7)&1;out=set()
    for m in CD.TH:
        try: hs=handler_scripts(m)
        except Exception: continue
        for b,kk,i in hs:
            p=SCR.get((b,kk,i))
            if p is None: continue
            try: ins,_=DS.run(b,p)
            except Exception: continue
            for a,op,g in ins:
                if op in (2,3) and fl(g[0])!=(op==2): break
                if op==6 and not fl(g[0]): out.add(m);break
            if m in out: break
    if fl(0xD1) and not fl(0xE2): out.add(0x43)
    if fl(0xE2) and not fl(0xE3) and not fl(0xE4): out.add(0x44)   # harp found: the Sleeping Forest's north edge (script EE, door 0)
                                                                 # is the only way to map 45's side of the world map (patched run
                                                                 # walked map 00 at 45 from the south for 260k frames)
    if fl(0xE6) and not fl(0xE8): out.add(0x46)                   # map 45's north half (its world-map exit, toward 47) is reached
                                                                 # only through 46 (door 1,0 lands at 45's 24,5)                   # Bone Village dig open: native code, not a script (patched run
                                                                 # wandered 3B's towns 270k frames with 5 wrong spots marked)
    PEND[k]=out;return out
DOORG={}
def story_dist(goals):
    """door hops from every map to the nearest map in goals (static door graph, script-only doors included)"""
    k=frozenset(goals)
    if k in DOORG: return DOORG[k]
    rev=collections.defaultdict(set)
    for m in CD.TH:
        for e in CD.TH[m]:
            if e[0]=='D' and e[5][1]!=m: rev[e[5][1]].add(m)
    dist={g:0 for g in goals};q=collections.deque(goals)
    while q:
        x=q.popleft()
        for y in rev[x]:
            if y not in dist: dist[y]=dist[x]+1;q.append(y)
    DOORG[k]=dist;return dist
MP0={m:CD.MP[m].world for m in CD.MP}
def traps(m,flags,ride):
    """cells of map m that start an unwinnable battle with these flags and vehicle ($6022)"""
    if (m,bytes(flags)) not in TRAP: TRAP[(m,bytes(flags))]=[];triggers(m,flags)
    return {c for r,cs in TRAP[(m,bytes(flags))] for c in cs if r is None or r==ride}
import decode_objects as OB
YN0,YN2=bank(0),bank(2);GATES=(0x01,0x02,0x03,0x0D,0x10)     # script ops that test and wait: position, flag set/clear, A, facing
OBJ=OB.maps()
def services(m):
    """[(kind, cell)] item shops ('shop', record type 1 kind 0) and inns (type 2) on map m; position = bytes 6-9 (x16, y16)"""
    out=[]
    for r in (OB.recs(OBJ[m]) if m<len(OBJ) and OBJ[m] else []):
        t=r[0]&15
        if t==2 or t==1 and r[1]==0: out.append(('inn' if t==2 else 'shop',((r[6]|r[7]<<8)>>4,(r[8]|r[9]<<8)>>4)))
    return out
DOORS=collections.defaultdict(set)                         # walkable door graph (doors inside the map's area)
for _m in CD.TH:
    for _k,_t,_x,_y,_i,_r in CD.TH[_m]:
        if _k=='D' and _r[1]!=_m and CD.inmap(_m,_x,_y): DOORS[_m].add(_r[1])
def route_to_service(m,kinds=('shop','inn')):
    """first door hop on the shortest door route from map m to a map with a service of one of these kinds, or None"""
    q=collections.deque([m]);prev={m:None}
    while q:
        c=q.popleft()
        if c!=m and any(k in kinds for k,_ in services(c)):
            while prev[c]!=m: c=prev[c]
            return c
        for d in DOORS[c]:
            if d not in prev: prev[d]=c;q.append(d)
    return None
import random
RNG=random.Random(7)                                        # trigger order: shuffled, so 'one car up / one car down' pairs random-walk
class GameOver(Exception): pass
class Bot:
    def __init__(s,E,route,logf,resume=False):
        s.E=E;s.R=E.R;s.W=E.W;s.route=list(route);s.f=0;s.log=open(logf,'a' if resume else 'w');s.blocked={};s.events=[];s.scripts=collections.Counter()
        s.last_map=None;s.no_enc=False;s.flags=bytes(32);s.seen=collections.Counter();s.lastvis={};s.arrlast={};s.stood={};s.ban_arr=set();s.dead=set();s.deadly=set();s.rides=set();s.cause=None;s.answers={};s.mapvis=collections.Counter();s.goal_map=None;s.auto=not route;s.serviced=set();s.momentum=None;s.last_trig=None;s.lastcell=None;s.flee_next=0;s.ban=set();s.goal_since=0;s.goal_key=None;s.ingame=False;s.bheal_next=0;s.battle0=0;s.states=[];s.deaths={};s.need_heal=False;s.quiet=0;s.tried={};s.visited={};s.inbattle=False;s.stuck=0;s.avoid={};os.makedirs(os.path.dirname(logf) or '.',exist_ok=True)
    def say(s,*a):
        s.quiet=s.f;t='%6d '%s.f+' '.join(str(x) for x in a);print(t,flush=True);s.log.write(t+'\n')
    def frames(s,n,k=()):
        for _ in range(n):
            s.E.frame(k);s.f+=1;s.watch()
            if s.no_enc and not GRIND and s.W[0x2C]<0x40 and s.R[0x4F]!=4: s.W[0x2C]=0x7F   # --boost: the step countdown never runs out (00:87D0,
                                                                 # DE37: a random battle at 0 or below), scripted battles still happen
            if s.no_enc and s.R[0x4F]==4 and not s.R[0x60F] and s.f%(30 if s.R[0x89]!=0x54 and not GRIND else 1)==0:   # --boost: HP topped up in battle (map 54, Dio's Keystone:
                W=s.W                                            # Cloud alone at level 41 against level-112 arena monsters,
                for j in range(min(W[0x3B],3)):                  # lost 40+ times in a row; Potions came too late)
                    c=W[0x3C+j];h,mh=s.hp(c)
                    if s.R[0x89]==0x54 and W[0x43+c]<41:          # the arena's monsters (2430 HP in battle) heal ~500 every few turns:
                        W[0x43+c]=41;s.say('boost: char %d raised to level 41 for the map 54 arena (the level the unpatched run won at)'%c)   # level 12 did ~70 a turn
                    if mh<999: W[0xC1+c]=999&255;W[0xC8+c]=999>>8;mh=999   # a level-up recomputes max HP below the boost's 999 (patched run:
                                                                    # Cloud reached map 54 at level 12, 444 max HP, 30M frames early; 120 wipes)
                    if h<mh//2 or s.R[0x89]==0x54 and h<mh*3//4: W[0x4A+c]=mh&255;W[0x51+c]=mh>>8   # the fallen too (last boss, enemy 33: ~22k HP, 70-80 a hit at
                                                                    # levels 21-42; with members left dead the party wiped at 320k frames)
            if s.R[0x89]: s.ingame=True
            elif s.over(): raise GameOver   # stop pressing at once: the rest of a step's keys would start a New Game on the title
    def over(s): return s.R[0x89]==0 and s.ingame and bool(s.states) and not any(s.W[0:32])   # map 00 (also the world map) with every story flag gone
    def watch(s):
        R=s.R;W=s.W
        if R[0x4F] in (0,2):
            a=R[0xA7]|R[0xA8]<<8
            if a>=0x8000: s.scripts[(R[0x4F],a)]+=1
        fl=bytes(W[0:32])
        if fl!=s.flags:
            for i in range(256):
                o=s.flags[i>>3]>>(i&7)&1;n=fl[i>>3]>>(i&7)&1
                if o!=n: s.say('flag %02X %s'%(i+1,'set' if n else 'cleared'));s.events.append(('flag',i+1,n,R[0x89]))
            s.flags=fl
        b=R[0x4F]==4
        if b and not s.inbattle:
            s.inbattle=True;s.battle0=s.f
        if s.inbattle and R[0x4F]==4 and s.f-s.battle0==60:
            en=[W[0xF50+j] for j in range(W[0xF4F])] if W[0xF4F]<7 else []
            s.say('battle on map %02X: enemies %s random %s'%(R[0x89],en,R[0x7E]));s.events.append(('battle',R[0x89],en,R[0x7E]))
        if s.inbattle and not b and R[0x4F] in (0,2):
            s.inbattle=False;s.need_heal=True;s.won_at=s.f if all(W[0x4A+W[0x3C+k]]|W[0x51+W[0x3C+k]]<<8 for k in range(min(W[0x3B],3))) else None;s.goal_since+=s.f-s.battle0;s.say('battle over after %d frames, party HP %s'%(s.f-s.battle0,[W[0x4A+c]|W[0x51+c]<<8 for c in range(7)]))
        if R[0x4F] in (0,2) and R[0x89]==s.last_map:          # moved more than 2 cells at once on the same map (a train car, a
            c=s.cell()                                           # redraw): a new place, so its triggers may be tried again
            landed=any(c in v.values() for v in stairs(R[0x89]).values())   # a stair door of this map: ordinary walking
            if s.lastcell and abs(c[0]-s.lastcell[0])+abs(c[1]-s.lastcell[1])>2 and not landed and s.f-getattr(s,'entered',-99)>30:
                                                                 # (not the arrival settling in two jumps right after a map change: that
                                                                 # wiped the new map's tried triggers, so map 1D's E03 back down the
                                                                 # stairwell was retried on every arrival)
                k=(R[0x89],s.flags);s.tele=getattr(s,'tele',collections.Counter());s.tele[k+(s.last_trig,)]+=1
                if s.tele[k+(s.last_trig,)]<=3: s.say('  moved %s -> %s at once (after trigger %s)'%(s.lastcell,c,s.last_trig))
                tk=k+(s.last_trig,)
                if getattr(s,'talking',False) and s.tele[tk]<=150: pass   # moved by a person's script while talking: they were talked to,
                                                                     # so trying everyone again would loop (map 21's actor 3, 150x)
                elif s.tele[k+(s.last_trig,)]<=150:                    # the train needs up to 10 (one car each), the Shinra HQ stairwell
                                                                     # (map 1C, scripts 42 up / 40 down, floor $6021) 59 floors, two
                                                                     # jumps each (via (8,8)); more is a loop, like
                    s.visited.pop(k,None);s.tried.pop(k,None);s.momentum=s.last_trig;s.tele_at=(s.f,k,s.last_trig)   # map 0B's bottom row that puts you back up the
                elif tk not in getattr(s,'tele_left',set()):          # stairs, or Aeris's house at night ('Where are you going so late?');
                    s.tele_left=getattr(s,'tele_left',set());s.tele_left.add(tk)   # once past 150 even when each jump follows a talk (patched run, map 66)
                    s.momentum=None;s.say('trigger %s keeps moving the player with no story change: leaving it, and walking around its cells'%s.last_trig)
                    s.avoid=getattr(s,'avoid',{});s.avoid.setdefault(k,set()).update(c for t in triggers(R[0x89],s.flags) if t[0]==s.last_trig for c in t[2])
            s.lastcell=c;s.stood.setdefault((R[0x89],s.flags),set()).add(c)
        if R[0x89]!=s.last_map and R[0x4F] in (0,2):
            for ta in getattr(s,'trig_at',[]) or []:
              if s.f-ta[0]<600 and ta[1][0]==s.last_map:           # a trigger/talk that led to another map soon after (map 35's tram,
                s.rides.add(ta[1]+(ta[2],))                          # D6): never tried again with these flags, like a door taken;
                s.momentum=None                                      # 'visited' is wiped in the tram car (no door there), and the
                                                                     # bot rode the tram 300+ times and never left
            s.trig_at=[]
            if s.seen[(R[0x89],s.flags)]%20==19:                    # 20th entry with the same flags: forget the doors given up 'for now'
                s.ban={b for b in s.ban if b[0]!=R[0x89]};s.ban_arr={b for b in s.ban_arr if b[0]!=R[0x89]}   # (they were lifted only when
                                                                 # every door failed; map 41's exit stayed banned while 41 <-> 8F worked)
            if MP0.get(R[0x89]): s.tried.pop((R[0x89],bytes(s.flags)),None)   # back on the world map: board the parked vehicles again (on foot
                                                                 # by the map 50 door, an island, the Tiny Bronco was 'tried' and the
                                                                 # bot walked 00 <-> 50 840 times)
            wk=(s.last_map,R[0x89],s.flags)                      # onto the world map from a place not come from with these flags
            if MP0.get(R[0x89]) and wk not in getattr(s,'wm_from',set()):   # (map 44's north edge lands by map 45): what was given up
                s.wm_from=getattr(s,'wm_from',set())|{wk}            # on from elsewhere may be reachable from here
                s.noreach={x for x in getattr(s,'noreach',()) if x[1]!=s.flags};s.gaveup=collections.Counter({k:n for k,n in getattr(s,'gaveup',{}).items() if k[1]!=s.flags})
            s.serviced=set();s.entered=s.f;s.say('map %02X'%R[0x89]);s.events.append(('map',R[0x89]));s.last_map=R[0x89];s.seen[(R[0x89],s.flags)]+=1;s.mapvis[R[0x89]]+=1;s.side_n=getattr(s,'side_n',collections.Counter());s.side_n[R[0x89]]+=1;s.lastvis[(R[0x89],s.flags)]=s.f
            s.tele=collections.Counter({k:n for k,n in getattr(s,'tele',{}).items() if k[0]!=R[0x89]})   # a new visit: climbs start over
            if R[0x89]==s.goal_map and getattr(s,'goal_arr',None): s.arrlast[(R[0x89],s.goal_arr,s.flags)]=s.f
    def meta(s):
        h=lambda b:b.hex()
        return dict(f=s.f,seen=[[m,h(f),n] for (m,f),n in s.seen.items()],lastvis=[[m,h(f),n] for (m,f),n in s.lastvis.items()],
                    arrlast=[[m,list(a) if a else None,h(f),n] for (m,a,f),n in s.arrlast.items()],
                    stood=[[m,sorted(c)] for (m,f),c in s.stood.items() if f==s.flags],mapvis=list(s.mapvis.items()),ban=[[a,b,h(f)] for a,b,f in s.ban],
                    events=s.events,scripts=[[b,a,n] for (b,a),n in s.scripts.items()],states=s.states,deaths=s.deaths,ingame=s.ingame,deadly=[[k,m,i,h(f)] for k,m,i,f in s.deadly],gaveup=[[m,h(f),n] for (m,f),n in getattr(s,'gaveup',{}).items()])
    def unmeta(s,d):
        u=bytes.fromhex;s.f=d['f'];s.seen=collections.Counter({(m,u(f)):n for m,f,n in d['seen']});s.mapvis=collections.Counter({int(m):n for m,n in d['mapvis']})
        s.lastvis={(m,u(f)):n for m,f,n in d.get('lastvis',[])};s.arrlast={(m,tuple(a) if a else None,u(f)):n for m,a,f,n in d.get('arrlast',[])}
        s.stood={(m,bytes(s.W[0:32])):{tuple(c) for c in cs} for m,cs in d.get('stood',[])}   # cells stood on, current flags only
        s.ban={(a,b,u(f)) for a,b,f in d['ban']};s.events=[tuple(e) for e in d['events']];s.scripts=collections.Counter({(b,a):n for b,a,n in d['scripts']})
        s.states=d['states'];s.deaths=d['deaths'];s.deadly={(k,m,i,u(f)) for k,m,i,f in d.get('deadly',[])};s.ingame=d['ingame'];s.gaveup=collections.Counter({(m,u(f)):n for m,f,n in d.get('gaveup',[])});s.flags=bytes(s.W[0:32]);s.last_map=s.R[0x89];s.quiet=s.f
    def apos(s,i):
        """actor i's whole-map pixel position. The player (actor 0) is stored on screen, so add the 16-bit scroll as
        00:DC1E and 00:8EEF do; the other actors are stored in whole-map pixels already (op 10, 00:8C63, compares them
        unchanged), so adding the scroll put them off the map whenever the camera had moved (map 6D: +480)"""
        R=s.R;b=0x300+10*i;x,y=R[b+4]|R[b+5]<<8,R[b+6]|R[b+7]<<8
        if i: return x,y
        return (x+(R[0x18]|R[0x19]<<8))&0xFFFF,(y+(R[0x1A]|R[0x1B]<<8))&0xFFFF
    def cell(s):
        x,y=s.apos(0);c=(x>>4,y>>4)
        return (c[0]%256,c[1]%240) if MP0.get(s.R[0x89]) else c   # the world map wraps: at its bottom edge the player read as row 240,
                                                                     # a cell the path search never reaches (Bronco stuck at (127, 240))
    def npcs(s):
        out=[];m=s.R[0x89]
        for i in range(1,25):
            if s.R[0x300+10*i]==0xFF: break
            x,y=s.apos(i)
            if CD.inmap(m,x,y): out.append((i,(x>>4,y>>4)))
        return out
    def gil(s): W=s.W;return W[0x2E]|W[0x2F]<<8|W[0x30]<<16
    def service(s):
        """once per map visit: buy Potions at an item shop while fewer than 6 (and gil allows), rest at an inn when someone is
        under 70% HP. Stand one cell below the counter, face up, press A until gil changes (as check_state_events shop)"""
        m=s.R[0x89];W=s.W
        for kind,c in services(m):
            if (m,kind) in s.serviced: continue
            hurt=any(s.hp(W[0x3C+k])[0]*10<s.hp(W[0x3C+k])[1]*7 for k in range(min(W[0x3B],3)))
            if kind=='shop' and not (W[0xCF]<6 and s.gil()>=100): continue
            if kind=='inn' and not (hurt and s.gil()>=100): continue
            s.serviced.add((m,kind));spot=(c[0],c[1]+1);s.say('%s at %s: gil %d, Potions %d, HP %s'%(kind,c,s.gil(),W[0xCF],[s.hp(W[0x3C+k])[0] for k in range(min(W[0x3B],3))]))
            for k in range(60):
                if s.R[0x4F] not in (0,2) or s.R[0x89]!=m: return True
                me=s.cell()
                if me==spot: break
                p=s.path(me,[spot])
                if not p: s.say('  no path to the counter');return True
                s.walk(p[0])
            else: return True
            s.frames(20,['up']);s.frames(20)
            for n in range(6 if kind=='shop' else 1):
                g0=s.gil()
                for t in range(20):
                    s.frames(8,['A']);s.frames(60)
                    if s.gil()!=g0: break
                if s.gil()==g0 or kind=='shop' and (W[0xCF]>=6 or s.gil()<100): break
            for t in range(8): s.frames(8,['B']);s.frames(40)
            s.say('  done: gil %d, Potions %d, HP %s'%(s.gil(),W[0xCF],[s.hp(W[0x3C+k])[0] for k in range(min(W[0x3B],3))]))
            s.need_heal=True;return True
        return False
    def visit(s):
        """go to the next position trigger of this map's handler scripts not yet tried with these flags; face; press A"""
        key=(s.R[0x89],bytes(s.flags));done=s.visited.setdefault(key,set());me0=s.cell();todo=[t for t in triggers(key[0],s.flags) if t[0] not in done and key+(('S',t[0]),) not in s.rides and ('S',key[0],t[0],key[1]) not in s.deadly and (MP0.get(key[0]) or s.path(me0,t[2]) is not None)];RNG.shuffle(todo)   # unreachable from
                                                                     # here: skipped, not marked done (map 40's D1 sits in a walled corner
                                                                     # reached only through house 9C's back door; marked done from outside,
                                                                     # it was never tried once the bot stood there)
        todo.sort(key=lambda t:(t[0]!=s.momentum,t[0]!='DIGDE'))     # the Lunar Harp spot before the shuffled others (5 marks)
        if not todo: return s.talk()
        sc,face,cells=todo[0];s.last_trig=sc;s.cause=('S',key[0],sc,key[1]);s.trig_at=getattr(s,'trig_at',[])+([] if MP0.get(key[0]) else [(s.f,key,('S',sc))]);s.say('trigger: script %s at %s facing %s'%(sc,cells,face))   # (trig_at not on the world map: boarding the Bronco, then a town soon after, banned the boat)
        p0=s.path(s.cell(),cells)
        for k in range(max(80,len(p0 or ())+40)):              # long walks: map 1A's wire is a 115-step climb
            if s.R[0x4F] not in (0,2) or s.R[0x89]!=key[0] or bytes(s.flags)!=key[1]:
                s.say('  left: mode %02X map %02X flags changed %s'%(s.R[0x4F],s.R[0x89],bytes(s.flags)!=key[1]));return True
            me=s.cell()
            if me in cells:
                done.add(sc)
                if face: s.frames(4,[face])
                s.frames(10);q0=s.R[0xA7]|s.R[0xA8]<<8;s.yn=None;s.press_a(1)
                if (s.R[0xA7]|s.R[0xA8]<<8)!=q0: s.finish(q0,key[0])
                else: s.press_a(1)
                if s.yn is not None and s.yn%2==0 and bytes(s.flags)==key[1] and s.R[0x89]==key[0] and s.R[0x4F] in (0,2):
                    done.discard(sc)                             # first yes/no answer changed nothing: step off and come back for
                    c0=s.cell()                                  # the second (map 4A's FD: 'Just a minute.' / 'I'm ready!', only
                    for dx,dy in DIRS.values():                  # the second goes down to Sephiroth, map 4B)
                        n=(c0[0]+dx,c0[1]+dy)
                        if n not in cells and CD.ok(key[0],*n): s.walk(n);break
                if sc in USE and s.W[0x23A]:                     # use the first key item from the field menu: Start, Item, A, Key tab,
                    s.say('  using a key item here (op 1E)');s.menu('S D A R A A')   # A, A (worked out in Nestopia on map 1A)
                    for t in range(6):
                        if s.R[0x4F]==0: break
                        s.tap('B',40)
                return True
            p=s.path(me,cells)
            if not p: s.say('  no path from %s'%(me,));done.add(sc);return True
            s.walk(p[0])
        done.add(sc);s.say('  gave up at %s'%(s.cell(),));return True
    def flag(s,f): return (s.W[(f-1)>>3]>>((f-1)&7))&1                    # story flags are 1-based bits from 6000
    def known_bug(s,m,i):
        """talking to this actor runs a known bug of the original ROM: skip it so the session can go on.
        Map 61 actor 2 (Aeris's mother) with flag 2C set and 49 clear runs event 17: all gil taken, then the script runs off its
        table and the game soft-locks (REVERSE.md, fix 8). The Ph6 run walked into it in normal play (gil 34953 -> 0)"""
        return m==0x61 and i==2 and s.flag(0x2C) and not s.flag(0x49)
    def talk(s):
        """walk next to the next live actor not yet tried since the last flag change, face it, press A"""
        s.talking=True
        try: return s._talk()
        finally: s.talking=False                                # (a person who moves the player, map 21's actor 3, is not a new place)
    def board(s,i,c,key):
        """world map: a parked vehicle (actor i at c) is boarded by A while facing it (E0D/E0E/E0F: op 10 + op 37), but it
        is not solid and any press moves a whole cell, so the player can't turn on the spot: walk to the cell two away,
        step toward it, press A"""
        okc=passable(0,s.W[0x22])
        dcell={(x>>4,y>>4) for k,t,x,y,j,r in CD.TH[key[0]] if k=='D'}   # never line up on a door: Bronco parked east of map 3A's
        for d in ('right','down','left','up'):                    # town (90..91,197..198), the step-right approach walked into it                    # only facing right or down works (tested in Nestopia: stepping
            dx,dy=DIRS[d]                                        # up or left next to the buggy and pressing A does nothing)
            a=(c[0]-dx,c[1]-dy);pre=(c[0]-2*dx,c[1]-2*dy)
            if a not in okc or pre not in okc or a in dcell or pre in dcell: continue
            for k in range(300):
                if s.cell()==pre or s.R[0x89]!=key[0] or s.R[0x4F] not in (0,2): break
                p=s.path(s.cell(),[pre])
                if not p: break
                s.walk(p[0])
            if s.cell()!=pre: continue
            s.walk(a)
            for w in range(30):                                  # walk() returns as soon as the cell number changes, which for a
                x,y=s.apos(0)                                    # step left or up is when the step starts (pixels round down): A
                if x%16==0 and y%16==0: break                    # mid-step did nothing. That, not the game, was why only facing
                s.frames(1)                                      # right or down seemed to work
            s.frames(4);s.tap('A',60)
            s.say('  boarding vehicle actor %d at %s from %s: $6022 now %d'%(i,c,a,s.W[0x22]));return True
        s.say('  cannot line up with vehicle actor %d at %s'%(i,c));return True
    def _talk(s):
        key=(s.R[0x89],bytes(s.flags));tried=s.tried.setdefault(key,set());me0=s.cell();todo=[(i,c) for i,c in s.npcs() if i not in tried and key+(('T',i),) not in s.rides and not s.known_bug(key[0],i) and ('T',key[0],i,key[1]) not in s.deadly and (MP0.get(key[0]) or s.path(me0,[(c[0]+dx,c[1]+dy) for dx,dy in DIRS.values()]) is not None)]
        if MP0.get(key[0]) and s.W[0x22]: return False              # already riding: another vehicle can't be boarded from this one
        if not todo: return False
        i,c=todo[0];tried.add(i);s.cause=('T',key[0],i,key[1]);s.trig_at=getattr(s,'trig_at',[])+([] if MP0.get(key[0]) else [(s.f,key,('T',i))]);s.say('talk to actor %d at %s'%(i,c));best=1<<30;stale=0;been={s.cell()};tries=0
        if MP0.get(key[0]): return s.board(i,c,key)
        p0=s.path(s.cell(),[(c[0]+dx,c[1]+dy) for dx,dy in DIRS.values()])
        for k in range(max(40,len(p0 or ())+30)):              # long walks (map 22: 50+ steps across the floor)
            if s.R[0x4F] not in (0,2) or s.R[0x89]!=key[0]: return True
            if bytes(s.W[0:32])!=key[1]: return True             # a flag changed on the way (a trigger ran): start over
            me=s.cell();_,c=[x for x in s.npcs() if x[0]==i][0] if any(x[0]==i for x in s.npcs()) else (i,c)
            adj=[(c[0]+dx,c[1]+dy) for dx,dy in DIRS.values() if CD.ok(key[0],c[0]+dx,c[1]+dy)]
            if me in adj:
                for w in range(40):                             # a walking person: wait until they stand exactly on a cell
                    x,y=s.apos(i)                               # (op 10 compares pixels, 16 px from the player)
                    if x%16==0 and y%16==0: break
                    s.frames(2)
                c=(x>>4,y>>4)
                if abs(me[0]-c[0])+abs(me[1]-c[1])!=1: continue
                d=[k2 for k2,(dx,dy) in DIRS.items() if (me[0]+dx,me[1]+dy)==c][0]
                for w in range(30):                             # the player too: a step up or left changes the cell number as it
                    x0,y0=s.apos(0)                             # starts, and A mid-step did nothing (map A3: Andy's snowboard,
                    if x0%16==0 and y0%16==0: break             # flag E9, reached from below, never given)
                    s.frames(1)
                s.frames(4,[d]);s.frames(10);q0=s.R[0xA7]|s.R[0xA8]<<8;s.press_a(1)
                if (s.R[0xA7]|s.R[0xA8]<<8)!=q0 or s.R[0x4F] not in (0,2) or bytes(s.W[0:32])!=key[1] or tries>=3:   # (a switch only flips a flag)
                    s.yn=None;s.finish(q0,key[0])
                    if s.yn==0 and bytes(s.flags)==key[1]: tried.discard(i)   # first yes/no answer changed nothing: come back
                    return True                                 # for the other one (Domino's password on 62F is the second)
                tries+=1;continue                               # nothing started: the person walked off the cell (op 10 checks
                                                                # the exact position; map 1E's wandering guard): go round again
            p=s.path(me,adj)
            if not p: s.say('  no path to actor %d from %s'%(i,me));return True
            best=min(best,len(p))
            s.walk(p[0])
            if s.cell() in been:                                # no new cell for 6 steps: blocked, or a trigger keeps pushing the
                stale+=1                                        # player back (map 66, 'I shouldn't disturb them'); people who wander
                if stale>=6: s.say('  cannot reach actor %d (no closer than %d steps)'%(i,best));return True   # (map 1E actor 6)
            else: stale=0;been.add(s.cell())                    # change the path length but the walk keeps reaching new cells
        s.say('  ran out of steps for actor %d at %s'%(i,s.cell()));return True
    def tap(s,k,w=20): s.frames(6,[k]);s.frames(w)
    def textbox(s):
        """a text box is on screen: its side borders, three rows running (Nestopia frame cells, screen_text.py). The script pointer can't tell: at rest it sits after
        whichever test failed"""
        if not isinstance(s.E,Nst): return False
        import screen_text as ST
        run=0
        for r in range(30):                                      # border rows: column 2 = one byte repeated, column 29 = the
            l,rt=ST.cell(s.E.n,r,2),ST.cell(s.E.n,r,29)         # same byte mirrored (0F/F0 on map 22, 6F/F6 on map 1E: the
            ok=bool(l and rt) and len(set(l))==1 and l[0] not in (0,0xFF) and rt==bytes([int('{:08b}'.format(l[0])[::-1],2)]*8)
            run=run+1 if ok else 0                               # cells depend on the palette), 3 rows running
            if run>=3: return True
        return False
    def finish(s,q0,m,n=80):
        """press A while a text box is open, until none has shown for 30 frames (the script that just started is over). Map 1E's
        guard talks for 8 slow pages; map 22's switches flip a flag after their text, and pressing on flipped them back"""
        quiet=0
        for k in range(n):
            if s.R[0x89]!=m or s.R[0x4F] not in (0,2): return   # a menu or battle: step1 handles those (map 22's actor 1 opens mode 0E)
            if s.textbox(): quiet=0;s.press_a(1)
            else:
                quiet+=1
                if quiet>=3: return
                s.frames(10)
    def press_a(s,n):
        """press A n times; at a yes/no choice (op 23 YESNO_GOTO / 1A YESNO_CONTINUE at the script pointer $A7) take the first
        answer on even visits and the second (B) on odd ones, counted per map, pointer and flags. Map 1E's guard only gives
        the 62F Card for the second answer ('....', not 'Where's Aeris?')"""
        for k in range(n):
            q=s.R[0xA7]|s.R[0xA8]<<8
            if q>=0x8000 and (YN0[q-0x8000] in (0x1A,0x23) or YN2[q-0x8000] in (0x1A,0x23)):
                key=(s.R[0x89],q,bytes(s.flags))
                if getattr(s,'yn_at',None)!=key:                # counted once per arrival: the box (00:FD4C) blocks with the
                    s.yn_at=key;s.answers[key]=s.answers.get(key,-1)+1   # pointer on the op, and an A before it takes input
                    if s.arena(q): s.answers[key]|=1                # 'Enter' leads only to battles: always decline
                    if q==0xC760 and s.R[0x89]==0x43: s.answers[key]&=~1   # Bone Village foreman E8: 'Lunar Harp' (second) clears D2 and
                                                                    # sets D1, and then neither the dig (EC needs D2) nor E8 (needs D1
                                                                    # clear) runs again: the harp is lost (patched run, 5.535M)
                    if q in ANSWERS: s.answers[key]=(s.answers[key]&~1)|ANSWERS[q]
                    if s.answers[key]%2: s.say('  yes/no at %04X: second answer'%q)   # used to count as a visit (map 75's
                s.yn=s.answers[key]                             # Lure was always refused)
                for w in range(60):                             # the option loop (03:9BB3) keeps its cursor in $0D: 06/08 first,
                    if s.R[0x0D] in (6,7,8,9): break            # 07/09 second (Up/Down flip bit 0); A takes the cursor's answer,
                    s.frames(2)                                 # B always the second. Wait for the loop, then A or B: Down
                s.tap('B' if s.yn%2 else 'A',40);continue       # presses before it ran (or two of them) gave the wrong answer
            else: s.yn_at=None
            s.tap('A',40)
    def arena(s,q):
        """the first answer of the YESNO_CONTINUE at q runs BATTLE ops and sets no flag before the script ends (map 54's battle
        arena: ten fights for a prize, script BD). Losing there reloads from before it, so entering again and again cost
        millions of frames"""
        b=0 if YN0[q-0x8000]==0x1A else 2 if YN2[q-0x8000]==0x1A else None
        if b is None: return False
        try: ins,_=DS.run(b,q)
        except Exception: return False
        ops=[o for _,o,_ in ins[1:]]
        return 0x13 in ops and 0x06 not in ops
    def menu(s,seq):
        for k in seq.split(): s.frames(8,[{'A':'A','B':'B','D':'down','R':'right','S':'start'}[k]]);s.frames(60)
    def hp(s,c): W=s.W;return W[0x4A+c]|W[0x51+c]<<8,W[0xC1+c]|W[0xC8+c]<<8
    MENU_CELLS={(23,4):'4163777f6b636300',(25,4):'3c18181818183c00',(27,4):'7e6363677c6e6700',(21,2):'7f7f7f7f3e06193f',(21,3):'e0e0e8d84000f0fe'}   # 'M' 'I' 'R' of Magic/Item/Run + the hand cursor on Fight (a member's turn)
    def cursor_to(s,y):
        """battle command menu: press up until the cursor is on the row whose sprite y ($AC) is y: A0 Fight, B0 Magic, C0 Item,
        D0 Run (the menu wraps). Checked after every press: the first press after B is often swallowed, and the hand blinks, so
        the screen cannot be used"""
        for i in range(6):
            if s.R[0xAC]==y: return True
            s.tap('up',40)
        return s.R[0xAC]==y
    def menu_open(s):
        """battle command menu on screen (Nestopia only: reads the frame's 8x8 cells, see screen_text.py)"""
        if not isinstance(s.E,Nst): return False
        import screen_text as ST
        return all((ST.cell(s.E.n,r,c) or b'').hex()==h for (r,c),h in s.MENU_CELLS.items())
    def immune(s,e):
        """elements enemy e is immune to: byte 12 of its 05:C234 record, one element per nibble (physical = 1)"""
        r=B5[0xC234-0x8000+14*(e-1)+12];return {r&15,r>>4}-{0}
    def cast(s):
        """every living enemy immune to physical (map 54's enemy 34 has 6808 HP and immunity 1/2: Fight never hurts it):
        the member whose turn it is ($6F1E) casts their materia's first spell (Magic, A, A, A) if its element is not
        blocked and it has PP; otherwise the usual Fight"""
        W=s.W;n=W[0xF4F] if W[0xF4F]<7 else 0
        live=[W[0xF50+j] for j in range(n) if W[0xF5C+j]|W[0xF62+j]<<8]
        if not live or not all(1 in s.immune(e) for e in live): return False
        c=W[0x3C+W[0xF1E]] if W[0xF1E]<3 else None;m=W[0x7B+c] if c is not None and c<7 else 0
        if not m or any(m in s.immune(e) for e in live): return False
        known=[i for i in range((m-1)*9,m*9) if W[0x37D+i]]     # the list: the materia's known spells in order
        if s.no_enc:                                            # --boost: PP refilled from the spell table (05:E3E0 byte 2) like
            for i in known:                                     # the Potions; Cait Sith's 29 casts leave enemy 34 at 3242 HP
                if not W[0x43A+i]: W[0x43A+i]=B5[0xE3E0-0x8000+5*i+2]
        use=[k for k,i in enumerate(known) if W[0x43A+i]]        # first one with PP left ($643A uses left)
        if not use: return False
        s.cursor_to(0xB0);s.frames(8,['A']);s.frames(60)
        for k in range(use[0]//2): s.frames(8,['down']);s.frames(30)   # two columns, filled row by row (Ice Hail / Ice2 Hail2):
        if use[0]%2: s.frames(8,['right']);s.frames(30)                  # Down = next row, Right = second column
        for k in 'AA': s.frames(8,['A']);s.frames(60)
        if getattr(s,'cast_said',None)!=s.battle0: s.cast_said=s.battle0;s.say('magic: enemies %s are immune to physical attacks; char %d casts with materia %d'%(live,c,m))
        return True
    def need_bheal(s):
        W=s.W
        if s.R[0x60F]: return False                             # $060F: the enemy can't be hurt, healing only drags it out
        return (W[0xCF] or W[0xD0]) and any(0<s.hp(W[0x3C+k])[0]*5<s.hp(W[0x3C+k])[1]*2 for k in range(min(W[0x3B],3)))
    def bheal(s):
        """in battle, with the command menu open: Potion (or Hi-Potion) on the first living active member below 40% HP: cursor to Item, A A, Down x slot, A
        (A presses 100 frames apart; worked out in Nestopia)"""
        W=s.W
        for k in range(min(W[0x3B],3)):
            c=W[0x3C+k];h,mh=s.hp(c)
            if mh and 0<h and h*5<mh*2:
                it=0 if W[0xCF] else 1 if W[0xD0] else None
                if it is None: return False
                n=W[0xCF+it];s.bheal_next=s.f+400
                s.cursor_to(0xC0)                               # Item (the menu keeps each member's last command)
                for key in ['A','A']+['D']*it+['A']+['D']*k+['A']:
                    s.frames(8,[{'A':'A','B':'B','D':'down'}[key]]);s.frames(100 if key=='A' else 50)
                s.say('battle heal: %s on slot %d (char %d) HP %d/%d, count %d -> %d'%(('Potion','Hi-Potion')[it],k,c,h,mh,n,W[0xCF+it]));return True
        return False
    def heal(s):
        """field menu Potion (item 1, W 60CF) on every active member below half HP: S D A A A A, Right x slot, A, then B out
        (worked out in Nestopia from a town save)"""
        W=s.W
        for k in range(min(W[0x3B],4)):
            c=W[0x3C+k];h,mh=s.hp(c)
            if mh and 0<h and h*2<mh and (W[0xCF] or W[0xD0]):           # under half
                it=0 if W[0xCF] else 1;n=W[0xCF+it];s.menu('S D A A A'+' D'*it+' A'+' R'*k+' A B B B B B B')
                s.say('heal: %s on slot %d (char %d) HP %d/%d -> %d, count %d -> %d'%(('Potion','Hi-Potion')[it],k,c,h,mh,s.hp(c)[0],n,W[0xCF+it]))
                if W[0xCF+it]==n:                                     # menu did not open (a scene was running): try again soon
                    s.heal_tries=getattr(s,'heal_tries',0)+1
                    if s.heal_tries<=3: s.need_heal=True
                    return
                s.heal_tries=0
    def doors(s):
        """auto mode: door cells to the reachable map least entered with the current flags (then least entered overall)"""
        m=s.R[0x89];by=collections.defaultdict(list);arr={}
        for k,t,x,y,i,r in CD.TH[m]:
            if k=='D' and r[1]!=m and CD.inmap(m,x,y): by[r[1]].append((x>>4,y>>4));arr[(x>>4,y>>4)]=CD.arrive(r)
        me=s.cell();best=None
        if getattr(s,'fl_key',None)!=s.flags: s.fl_key=s.flags;s.fl_since=s.f;s.relax=s.f
        if s.f-s.relax>150000:                                       # 150k frames with no new flag: every give-up with these flags
            s.relax=s.f;s.noreach={x for x in getattr(s,'noreach',()) if x[1]!=s.flags}   # gets another try (patched run: map 43
            s.gaveup=collections.Counter({k:n for k,n in getattr(s,'gaveup',{}).items() if k[1]!=s.flags})   # given up on once by
            s.say('no new flag for %d frames: trying the maps given up on again'%(s.f-s.fl_since))   # boat at 5.03M, stalled 400k frames)
        if s.goal_map is not None and s.f-s.goal_since>6000 and s.goal_key==(m,s.flags):
            s.ban_arr.add((m,s.goal_map,getattr(s,'goal_arr',None),s.flags))   # that landing only: another door to the same map may work
            if all((m,s.goal_map,arr[c],s.flags) in s.ban_arr for c in by.get(s.goal_map,())): s.ban.add((m,s.goal_map,s.flags))   # (map 25's west
            if getattr(s,'goal_best',None)==1 and s.cell() in [n for c in by.get(s.goal_map,()) for n in ((c[0],c[1]+1),(c[0],c[1]-1),(c[0]+1,c[1]),(c[0]-1,c[1]))]:
                me1=s.cell()                                         # stood next to the door cell and it never opened: that cell is
                for c in by.get(s.goal_map,()):                      # entered only by a script (map 3C's door up to 3D); the reset
                    if abs(c[0]-me1[0])+abs(c[1]-me1[1])==1: s.dead.add((m,c,s.flags))   # below keeps it banned. Per cell, not per
                                                       # landing: map 41's exit is 4 cells wide, 2 of them wall, and banning the
                                                       # landing after the bot tried a wall cell shut the town (41 <-> 8F, 600 times)
            if MP0.get(m) and not s.mapvis[s.goal_map]: s.noreach=getattr(s,'noreach',set())|{(s.goal_map,s.flags,s.W[0x22])}   # never entered:
                # don't retry with these flags + vehicle (maps 47/49/5A/45/29 ate ~50k world-map frames per lap, bans kept lifting)
            s.gaveup=getattr(s,'gaveup',collections.Counter());s.gaveup[(s.goal_map,s.flags)]+=1   # twice with these flags: not a story goal
            s.say('giving up on map %02X from map %02X for now (at %s, best distance %s)'%(s.goal_map,m,s.cell(),getattr(s,'goal_best',None)));s.goal_map=None   # stairs are behind the keycard doors)
        dc=getattr(s,'dcache',None);dk=(m,s.flags,s.goal_map,s.W[0x22])
        if MP0.get(m) and dc and dc[0]==dk and s.f-dc[1]<400: return dc[2]   # world map: the door choice is a search of the whole
                                                                     # sea (56k cells); redone every step it held the bot to 140 fps
        W=s.W;hurt=any(0<s.hp(W[0x3C+k])[0]*2<s.hp(W[0x3C+k])[1] for k in range(min(W[0x3B],3)))
        kinds=(('shop',) if W[0xCF]<2 else ())+(('inn',) if hurt and not (W[0xCF] or W[0xD0]) else ())   # only what would help
        here={k for k,_ in services(m)}
        hop=route_to_service(m,kinds) if s.gil()>=100 and kinds and not here&set(kinds) else None
        if hop in by and (m,hop,s.flags) not in s.ban:                # low on supplies: shortest door route to a shop / inn
            if s.goal_map!=hop: s.say('supplies: heading for map %02X toward a shop/inn'%hop)
            by={hop:by[hop]}
        if GRIND: P={GRIND[0]}                                       # grind run: off the map, head back to it
        elif SIDE:                                                   # side-quest run: the --side maps, each until entered 3 times
            sn=getattr(s,'side_n',{});P={x for x in SIDE if sn.get(x,0)<3 and getattr(s,'gaveup',{}).get((x,s.flags),0)<2}
        else: P={x for x in pending_maps(s.flags) if s.seen[(x,s.flags)]<(1 if x in (0x44,0x46) else 3) and getattr(s,'gaveup',{}).get((x,s.flags),0)<2}   # (map 29: its
                                                                 # door script pushes back until flag 78; patched run, 1B <-> 1C for 1.3M frames)   # story first: maps with an event waiting (entered
        sd=story_dist(P) if P else {}                                    # under 3 times with these flags), nearest by door hops
        allc={c for cs in by.values() for c in cs};D1=s.path1(me,allc,True,True);D2=None   # one search for every door,
        for d,cs0 in by.items():                                     # the same without people only if one isn't reached
            if (m,d,s.flags) in s.ban or (d,s.flags,s.W[0x22]) in getattr(s,'noreach',()): continue
            for a in sorted({arr[c] for c in cs0},key=str):          # doors to one map that land in different places are separate
                if (m,d,a,s.flags) in s.ban_arr: continue
                cs=[c for c in cs0 if arr[c]==a and (m,c,s.flags) not in s.dead]
                okc=passable(m,s.W[0x22] if MP0.get(m) else 0);cs=[c for c in cs if c in okc] or cs   # walkable door cells first
                if not cs: continue                     # choices (map 24's two stairs up to 25: only the west one
                L=[D1[c] for c in cs if c in D1]                     # reaches the 68F keycard's scientist)
                if not L:
                    if D2 is None: D2=s.path1(me,allc,False,True)
                    L=[D2[c] for c in cs if c in D2]
                if not L: continue
                p=range(min(L))
                been=bool(a) and any(abs(x-a[1])+abs(y-a[2])<=2 for x,y in s.stood.get((d,s.flags),()))   # stood near the landing
                sc=(sd.get(d,99)+(0 if MP0.get(d) else s.seen[(d,s.flags)]//25),s.seen[(d,s.flags)]>0,   # every 25 entries with these flags count one hop more: script-only
                    # doors make a dead end look nearest (map 27 -> 17; patched run went 26 <-> 27 <-> 28 for 230k frames)
                    # (not world maps: every trip passes through them; 3E's towns won over map 00 -> 43)
                    been,s.lastvis.get((d,s.flags),-1),s.arrlast.get((d,a,s.flags),-1),s.mapvis[d],d!=s.goal_map,len(p))
                if best is None or sc<best[0]: best=(sc,d,cs,a)     # new maps and landings first, then the one entered longest ago with these flags
                                                       # (counts got stuck: after 12.5M frames of the wire without the Battery, map 15
                                                       # had 798 entries and the shops won forever), then the landing used longest ago
        if best: s.goal_arr=best[3]
        if best and (best[1]!=s.goal_map or s.goal_key!=(m,s.flags)):
            s.goal_map=best[1];s.goal_since=s.f;s.goal_key=(m,s.flags);s.goal_best=best[0][-1];s.say('heading for map %02X %s'%(best[1],best[0][:3]))
        elif best and best[0][-1]<getattr(s,'goal_best',1<<30):          # closer than ever to the goal door: restart the give-up clock
            s.goal_best=best[0][-1];s.goal_since=s.f                     # (long climbs like map 0B's 140-row stairway)
        if not best and (any((m,d,s.flags) in s.ban for d in by) or any(b[0]==m for b in s.ban_arr)):
            s.ban={b for b in s.ban if b[0]!=m};s.ban_arr={b for b in s.ban_arr if b[0]!=m};s.say('every door of map %02X given up on: pressing A facing each way, then trying them all again'%m)
            for d in (() if MP0.get(m) and s.W[0x22] and min(s.cell())<8 else ('down','right','up','left')):   # (not riding by the edge: see walk)
                                                                     # a scene may wait for A while facing a given way (map 6D,
                s.frames(4,[d]);s.frames(10);s.tap('A',40);s.tap('A',40);s.tap('A',40)   # Scotch: REQUIRE_A_BUTTON, REQUIRE_FACING 05)
        s.dcache=((m,s.flags,s.goal_map,s.W[0x22]),s.f,best[2] if best else [])
        return best[2] if best else []
    def target(s):
        m=s.R[0x89]
        if len(GRIND)>1 and m==GRIND[0] and not grind_near(s): return [GRIND[1]]   # --grind MAP:X,Y: walk to that cell first
        if s.auto: return s.doors()
        if not s.route: return None
        if m==s.route[0]: s.route.pop(0)
        if not s.route: return None
        nxt=s.route[0]
        ds=[(x>>4,y>>4) for k,t,x,y,i,r in CD.TH[m] if k=='D' and r[1]==nxt and CD.inmap(m,x,y)]
        return ds
    def path(s,start,goals,soft=True):
        """shortest cell path over static collision, avoiding cells a step recently failed on (people); if that finds
        nothing, the same without them (walking into someone presses A, which may start their scene)"""
        p=s.path1(start,goals,True)
        return p if p is not None or not soft else s.path1(start,goals,False)
    def path1(s,start,goals,avoid,every=False):
        """BFS over cells. prev[cell] = (cell before, door stepped on or None). A door of this map to itself (stairs(m)),
        stepped on in a direction it accepts, lands at its arrival cell; the returned step is then the door cell. The start
        may be such a door (the pillar lands you on the next stair up), so doors are entered even when already seen.
        every: search the whole map once and return {goal cell: steps} for every goal reached (doors(): the world map has
        ~60 door groups, and one search per group took minutes per step)"""
        m=s.R[0x89];G=set(goals);q=collections.deque([start]);prev={start:None}
        occ={c for i,c in s.npcs()} if avoid else set()             # people and chests are solid (map 17's chests sit in the walkways)
        trap=traps(m,s.flags,s.W[0x22])                             # unwinnable battle cells: solid even on the second pass
        ex=exits(m);ride=s.W[0x22] if MP0.get(m) else 0               # world map: tiles passable for the current vehicle
        tp=stairs(m);found={};okc=passable(m,ride)
        boat=bool(MP0.get(m)) and ride in (2,4);foot=passable(m,0) if boat else None
        bad=(occ|{n for (mm,n),t in s.blocked.items() if mm==m and t>s.f}|set(s.avoid.get((m,s.flags),()))) if avoid else set()
        while q:
            c=q.popleft()
            if c in G and every:
                k=0;x=c
                while prev[x] is not None: x=prev[x][0];k+=1
                found[c]=k
                if c!=start: continue                                # a door: the walk ends there, so never search past it (but
                                                                     # the start may be the door just arrived through: map 13)
            elif c in G:
                out=[]
                while prev[c] is not None: p,via=prev[c];out.append(via or c);c=p
                return out[::-1]
            for d,(dx,dy) in DIRS.items():
                n=(c[0]+dx,c[1]+dy)
                if ride is not None and MP0.get(m): n=(n[0]%256,n[1]%240)   # the world map wraps (CD.ok wraps too): unwrapped, a
                a=tp[n].get(d) if n in tp else None                  # door that can't be reached searched an endless plane
                if a and n not in G:
                    if a not in prev: prev[a]=(c,n);q.append(a)
                    continue
                if n in prev: continue
                if boat:                                             # boat / Tiny Bronco ($6022 2 or 4: water only, doors refused while
                    if n in G: ok=c in foot                          # riding, 00:E1EC): it may step onto land, where walk()'s A gets off
                    elif n in okc: ok=c in okc                       # (E00 / E0C); from land only on foot. The door 1 cell from the sea
                    else: ok=n in foot                               # (map 2E) was 'reached' afloat and never entered
                    if not ok or n in bad or n in trap or n not in G and n in ex and d in ex[n]: continue
                elif n not in G and (n not in okc or n in bad or n in ex and d in ex[n]) or n in trap: continue
                prev[n]=(c,None);q.append(n)
        return found if every else None
    def step(s):
        f0=s.f;r=s.step1()
        if s.f-f0<5: (s.press_a(1) if s.textbox() else s.frames(30))   # nothing moved the game on: a text box is probably waiting
        return r
    def step1(s):
        R=s.R
        if R[0x4F]==4:
            if s.f>s.bheal_next and s.need_bheal() and s.menu_open() and s.bheal(): return
            W=s.W;low=any(0<s.hp(W[0x3C+k])[0]*20<s.hp(W[0x3C+k])[1]*7 for k in range(min(W[0x3B],3)))   # someone under 35%: fight otherwise, for EXP
            if R[0x7E] and (s.f-s.battle0>8000 or low) and s.f>s.flee_next and s.menu_open():   # long random battle, or low HP and nothing to heal: Run (D D D A)
                s.flee_next=s.f+300;s.say('run from battle after %d frames%s'%(s.f-s.battle0,' (low HP)' if low else ''))
                s.cursor_to(0xD0);s.frames(8,['A']);s.frames(50)
                return
            if s.menu_open() and s.cast(): return
            s.btaps=getattr(s,'btaps',0)+1
            if s.f-s.battle0>1500 and s.btaps%12==0:                # long battle: back out of a submenu where A does nothing (Barret's
                s.tap('B',40);s.cursor_to(0xA0)                     # empty 'None' Magic list) and put the cursor back on Fight
            if R[0xAC] in (0xB0,0xC0,0xD0): s.cursor_to(0xA0)       # command menu on Magic / Item / Run (left there from an earlier
            s.tap('A',14);return                                    # turn): Fight. Submenus and targets use other $AC values
        if R[0x4F] not in (0,2):                                 # a screen the bot does not drive (map 63's magic level-up shop
            if getattr(s,'odd',None)!=R[0x4F]: s.odd=R[0x4F];s.odd_since=s.f   # opened by A at the counter, mode 0E): wait,
            if s.f-s.odd_since>300: s.say('  mode %02X for %d frames: B'%(R[0x4F],s.f-s.odd_since));s.tap('B',40);s.odd_since=s.f   # then back out with B
            s.frames(10);return
        s.odd=None
        if s.no_enc and (s.W[0xCF]<20 or s.W[0xD0]<20): s.W[0xCF]=max(s.W[0xCF],99);s.W[0xD0]=max(s.W[0xD0],99)   # --boost: Potions kept
        if s.need_heal: s.need_heal=False;s.frames(30);s.heal();return                                                  # up (no shop trips)
        if s.textbox() and getattr(s,'tb_run',0)<200:            # a scene still talking after finish() gave up on it (map 40's actor 7
            s.tb_run=getattr(s,'tb_run',0)+1;s.press_a(1);return  # pauses between pages): the failed steps it caused counted as stuck,
        s.tb_run=0                                               # and stuck wiped the tried people, so they were talked to forever
        goals=s.target()
        if goals is None: s.tap('A',30);return 'done'
        if s.auto:
            if s.service(): return
            f0=s.f;st=s.stuck;v=s.visit();s.goal_since+=s.f-f0;s.stuck=st   # time and blocked steps spent on triggers and people do not
            if v: return                                         # count against the door goal (map 66: two talks used up its whole
                                                                 # budget, and their blocked steps reset what had been tried)
                                                                 # untried triggers and people first: scripts drive the story
            if not goals:
                k=(R[0x89],s.flags);s.visited.pop(k,None);s.tried.pop(k,None);s.momentum=s.last_trig   # and that trigger goes first next time
                if s.textbox(): s.press_a(1);return
                c0=s.cell();nb=[(c0[0]+dx,c0[1]+dy) for dx,dy in DIRS.values() if CD.ok(R[0x89],c0[0]+dx,c0[1]+dy)]
                (s.walk(RNG.choice(nb)) if nb else s.tap('A',30));return   # nothing to head for: wander (map 48, the Great Glacier:
                                                                 # its doors only wrap to itself; ~50k frames of walking and the party
                                                                 # collapses and wakes at Holzoff's, map 5A; pressing A in place never did)
        elif not goals:                                          # next map not reachable by a door yet: a script must open it
            if not s.visit(): k=(R[0x89],s.flags);s.visited.pop(k,None);s.tried.pop(k,None);s.tap('A',30)
            return
        if 3<=s.stuck<8:                                         # can't move: first press A to finish any text (map 1E's guard
            (s.press_a(2) if s.textbox() else s.frames(20));s.stuck+=1;return                       # talks for 8 pages, and the walk failures reset everything)
        if s.stuck>=8:
            s.stuck=0
            if not s.visit(): k=(R[0x89],s.flags);s.visited.pop(k,None);s.tried.pop(k,None)
            return
        c=s.cell()
        if c in goals:                                           # standing on the door (arrived through it): step off, then back on,
            for d,(dx,dy) in DIRS.items():                       # which also faces it the way the door checks
                n=(c[0]+dx,c[1]+dy)
                if CD.ok(s.R[0x89],*n) and n not in goals: s.walk(n);s.walk(c) if s.cell()==n else None;return
        gk=(R[0x89],tuple(sorted(goals)),s.W[0x22]);pl=getattr(s,'plan',None)
        if MP0.get(R[0x89]) and pl and pl[0]==gk and pl[2]==c and pl[1]: p=pl[1]   # world map: follow the planned route while each
        else: p=s.path(c,goals)                                                  # step lands where expected
        if not p: s.plan=None;s.tap('A',30);s.stuck+=1;return
        s.walk(p[0]);s.plan=(gk,p[1:],p[0])
    def walk(s,n):
        R=s.R;c=s.cell();m=R[0x89];w=(lambda v:(v[0]%256,v[1]%240)) if MP0.get(m) else (lambda v:v)
        d=[k for k,(dx,dy) in DIRS.items() if w((c[0]+dx,c[1]+dy))==w(n)][0]
        for t in range(2):                                   # a text box (e.g. 'The gate is locked!') eats the first try
            for i in range(24):
                s.frames(1,[d])
                if s.cell()!=c or R[0x89]!=m: break
            if s.cell()!=c or R[0x89]!=m or t: break
            if s.textbox(): s.press_a(1)                     # A only with a box up (press_a: yes/no rules, the arena declined):
                                                             # A into a person blocking the way talked to them (map 54's arena
                                                             # man: yes, then Cloud-alone fights, 30+ game overs)
            elif MP0.get(m) and s.W[0x22] in (2,4) and n not in passable(m,s.W[0x22]) and n[0]>=8 and n[1]>=8: s.tap('A',40)   # afloat, toward land:
                                                             # A gets off (E00 / E0C); without it every town was given up 2-10 away.
                                                             # Never within 8 cells of the left/top edge: there the camera has wrapped,
                                                             # the player's x is stored +4096 but the parked vehicle's isn't, and the
                                                             # boarding check (op 10) never matches again (stranded by map 50's island)
            elif MP0.get(m) and s.W[0x22] in (1,3) and n in {(x>>4,y>>4) for k,_,x,y,_,r in CD.TH[m] if k=='D'}: s.tap('A',40)
                                                             # on the buggy / a chocobo, refused at a town door (00:E1EC): A gets off
            else: s.frames(10)
        if s.cell()==c and R[0x89]==m:
            s.blocked[(m,n)]=s.f+600;s.stuck+=1
            if s.textbox(): s.press_a(1)
        else: s.stuck=0
if __name__=='__main__':
    ap=argparse.ArgumentParser();ap.add_argument('--emu',default='nestopia');ap.add_argument('--route',default='');ap.add_argument('--frames',type=int,default=30000)
    ap.add_argument('--resume',help='Nestopia state file written at a map entry');ap.add_argument('--log',default='out/play/log.txt');ap.add_argument('--boost',action='store_true',help='story-coverage run: after --resume, give all 7 characters the +200 permanent attack/defense/magic bonuses (the game cap), 999 max HP, full HP, 99 Potions and Hi-Potions (levels untouched, except a level-41 floor for the map 54 arena) and forget states from before');ap.add_argument('--jitter',type=int,default=0,help='after --resume, idle this many frames first (a restart after a core crash must not replay into it)');ap.add_argument('--answers',default='',help='yes/no ops to answer one way: ADDR=0 (first) or ADDR=1 (second), hex addresses, comma-separated');ap.add_argument('--grind',default='',help='with --boost and --resume: keep random battles on, walk a small square on this map (hex; MAP:X,Y walks to that cell first) and fight what comes');ap.add_argument('--side',default='',help='side-quest run: these maps (hex, comma-separated) are the goals instead of the story, each until entered 3 times; stops when all are');ap.add_argument('--rom',default=os.environ.get('FF7_ROM','rom/ff7_demake.nes'));o=ap.parse_args()
    SIDE.update(int(x,16) for x in o.side.split(',') if x);ANSWERS.update({int(a,16):int(v) for a,v in (x.split('=') for x in o.answers.split(',') if x)});GRIND[:]=[int(o.grind.split(':')[0],16)]+([tuple(int(x) for x in o.grind.split(':')[1].split(','))] if ':' in o.grind else []) if o.grind else []
    OUT=os.path.dirname(o.log) or '.';os.makedirs(OUT,exist_ok=True);lm=None
    E=Nst(o.rom,OUT) if o.emu=='nestopia' else Ours(o.rom);B=Bot(E,[int(x,16) for x in o.route.split(',') if x],o.log,bool(o.resume))
    if o.resume:
        if o.resume=='latest':
            import glob;c=[f for f in glob.glob(OUT+'/state_*.bin') if os.path.exists(f[:-4]+'.json')];o.resume=max(c,key=lambda f:int(f.split('_')[-1][:-4]))
        B.E.n.load(open(o.resume,'rb').read());B.unmeta(json.load(open(o.resume[:-4]+'.json')));lm=B.R[0x89];B.say('resumed from %s, idling %d frames'%(o.resume,o.jitter));B.frames(max(o.jitter,1))
        if o.boost:                                                       # WRAM 6000+: save_format.FIELDS
            W=B.W
            for c in range(7):
                for a in (0x9E,0xA5,0xAC,0xB3): W[a+c]=200                    # bonus attack, defense, magic attack, magic defense
                W[0xC1+c]=999&255;W[0xC8+c]=999>>8;W[0x4A+c]=999&255;W[0x51+c]=999>>8
            W[0xCF]=W[0xD0]=99;B.no_enc=True
            if B.deadly or B.deaths: B.say('boost: forgetting %d deadly triggers/people and %d deaths from the unboosted party'%(len(B.deadly),sum(B.deaths.values())))
            B.deadly=set();B.deaths={}                                        # what killed the weak party is no threat now (patched run: map 0D)
            free=sorted([i for i in range(7) if W[0x368+i]&0x80 and W[0x368+i]&0x7F],key=lambda i:(i==0,-(W[0x368+i]&0x7F)))   # owned, not equipped
            act=[W[0x3C+k] for k in range(min(W[0x3B],3))];eq=[]
            for c in act+[c for c in range(7) if c not in act]:   # empty materia slots refilled, the active party first, best level
                if not W[0x7B+c] and free:                         # first, Fire last (the last boss, enemy 33, ignores it). By 48M
                    i=free.pop(0);W[0x7B+c]=i+1;W[0x368+i]&=0x7F;eq.append((c,i+1))   # every slot was empty and Fight can't hurt it
            if eq: B.say('boost: materia equipped (char, materia): %s'%eq)
            if not any(os.path.dirname(x)==OUT for x in B.states):       # first boosted start: earlier states are not boosted
                B.states=[];st=OUT+'/state_%02X_%d.bin'%(B.R[0x89],B.f);open(st,'wb').write(bytes(B.E.n.save()));B.states.append(st);json.dump(B.meta(),open(st[:-4]+'.json','w'))
            B.say('boost: +200 attack/defense/magic bonuses, 999 max HP, 99 Potions and Hi-Potions for all, no random battles, PP refilled (story-coverage run)')
    else:
      for f in range(1400): B.frames(1,['start'] if 300<=f<306 or 780<=f<786 else ['A'] if f>=400 and (f-400)%60<5 and f<1180 else [])
    while B.f<o.frames:
        if SIDE and all(getattr(B,'side_n',{}).get(x,0)>=3 for x in SIDE): B.say('side maps all entered 3 times: %s'%' '.join('%02X'%x for x in sorted(SIDE)));break
        if len(GRIND)>1 and B.R[0x89]==GRIND[0] and B.W[0x22]!=1 and B.R[0x4F] in (0,2) and not B.inbattle and grind_near(B,3) and not grind_near(B):
            c=B.cell();g=GRIND[1];q=collections.deque([c]);prev={c:None}   # the last few cells by a search of walkable
            while q:                                                 # cells nearby (the bot's path search on the world map failed
                v=q.popleft()                                        # there and its A press got back on the chocobo)
                if v==g: break
                for dx,dy in DIRS.values():
                    n=(v[0]+dx,v[1]+dy)
                    if n not in prev and max(abs(n[0]-g[0]),abs(n[1]-g[1]))<=6 and CD.ok(0,*n): prev[n]=v;q.append(n)
            if g in prev and g!=c:
                n=g
                while prev[n]!=c: n=prev[n]
                B.walk(n);continue
        if GRIND and B.R[0x89]==GRIND[0]==0 and B.W[0x22]==1 and B.R[0x4F] in (0,2) and not B.inbattle and grind_near(B,3):   # on a chocobo: no
            B.tap('A',30);continue                                   # random battles and no on-foot scripts (A0): get off with A
        if GRIND and B.cell()!=getattr(B,'gcell',None): B.gcell=B.cell();B.gsince=B.f   # the square stopped moving the
        if GRIND and B.R[0x89]==GRIND[0] and B.R[0x4F] in (0,2) and not B.inbattle and B.f-getattr(B,'gsince',B.f)<64 and grind_near(B):   # party (a message,
                                                                     # a wall all round: map 4F): the normal bot steps until it moves
            if B.W[0x2C]>2: B.W[0x2C]=2                                     # the step countdown: a battle a step or two away
            B.frames(8,[('up','right','down','left')[B.f//8%4]]);r=None
        else:
          try: r=B.step()
          except GameOver: r=None
        if B.R[0x89]!=lm and B.R[0x4F] in (0,2):
            lm=B.R[0x89];B.E.shot(OUT+'/map_%02X_%d.png'%(lm,B.f))
            if lm==0x51: B.end_scene=B.f                                     # map 51: the epilogue after the last battles
            if o.emu=='nestopia' and lm: st=OUT+'/state_%02X_%d.bin'%(lm,B.f);open(st,'wb').write(bytes(B.E.n.save()));B.states.append(st);json.dump(B.meta(),open(st[:-4]+'.json','w'))
        if getattr(B,'won_at',None) and B.R[0x4F] in (0,2) and B.f-B.won_at>200 and not B.need_heal and o.emu=='nestopia':
            B.won_at=None;st=OUT+'/state_%02X_%d.bin'%(B.R[0x89],B.f);open(st,'wb').write(bytes(B.E.n.save()));B.states.append(st);json.dump(B.meta(),open(st[:-4]+'.json','w'))
            B.say('saved after a won battle (keeps the EXP if the party dies later)')   # a reload then never loses more than one fight's EXP
        if B.R[0x89]: B.ingame=True
        if B.over() and getattr(B,'end_scene',None) and B.f-B.end_scene<30000:   # the epilogue ('Century after century, the world
            B.E.shot(OUT+'/ending_%d.png'%B.f);B.say('ENDING reached: epilogue on map 51, then back to the title (all flags cleared)')   # heals') ends
            B.events.append(('ending',0x51));st=OUT+'/ending_%d.bin'%B.f;open(st,'wb').write(bytes(B.E.n.save()));json.dump(B.meta(),open(st[:-4]+'.json','w'));break   # on the title: stop
        if B.over():                                                          # game over: reload
            ok=[x for x in B.states if B.deaths.get(x,0)<3];st=ok[-1] if ok else min(B.states[::-1],key=lambda x:B.deaths.get(x,0))   # latest state with < 3 deaths
            B.deaths[st]=B.deaths.get(st,0)+1;B.say('GAME OVER: reload %s (try %d)'%(st,B.deaths[st]));B.deadly.add(B.cause) if B.cause else None;B.say('  last talk/trigger before it, now avoided with these flags: %s'%(B.cause[:3],)) if B.cause else None;B.cause=None;   # (map 54's actor 1: Cloud-alone fights after the Keystone, lost 30+ times while the story waited at the tram, map 36)
            B.events.append(('gameover',lm))
            B.E.n.load(open(st,'rb').read());B.frames(1+37*B.deaths[st]);B.flags=bytes(B.W[0:32]);lm=B.R[0x89];B.last_map=lm;B.inbattle=False;B.visited={};B.tried={};B.blocked={};B.ban=set();B.ban_arr=set();B.goal_map=None;continue   # forget what was tried: the reloaded scene has to be played again
        if B.f-B.quiet>3000: B.say('status: mode %02X map %02X cell %s'%(B.R[0x4F],B.R[0x89],B.cell())+(' party HP %s enemy HP %s 060F %d'%([B.hp(B.W[0x3C+k])[0] for k in range(min(B.W[0x3B],3))],[B.W[0xF68+j]|B.W[0xF6E+j]<<8 for j in range(min(B.W[0xF4F],6))],B.R[0x60F]) if B.R[0x4F]==4 else ''));B.E.shot(OUT+'/quiet_%d.png'%B.f)
        if r=='done': B.say('route done');break
    B.E.shot(OUT+'/end.png')
    json.dump(dict(events=B.events,scripts=[[b,a,n] for (b,a),n in B.scripts.items()],frames=B.f),open(o.log.replace('.txt','.json'),'w'))
    json.dump(B.meta(),open(OUT+'/last.json','w'))
    if o.emu=='ours':
        cov=sorted(B.E.n.cover);json.dump([[b,a] for b,a in cov],open(OUT+'/coverage.json','w'))
        B.say('code coverage: %d instruction addresses in banks %s'%(len(cov),' '.join('%02X'%b for b in sorted({b for b,_ in cov}))))
    B.say('stopped at frame %d on map %02X cell %s'%(B.f,B.R[0x89],B.cell()))
