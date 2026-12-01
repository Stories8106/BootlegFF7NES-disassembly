"""check_doors.py   walk the whole game on foot (static collision, no NPCs, every script door usable): reached maps, doors/shops/pickups nobody can stand at, arrivals on blocked cells"""
import sys,collections
import decode_maps as M,decode_objects as O,map_overlay as V
from rom import bank
b0=bank(0);PASS=lambda v,mode=0:b0[0x7EF+5*v+mode]!=0
MP={m:M.Map(m) for m in range(M.NMAPS)};TH={m:V.things(m,MP[m]) for m in MP}
def size(m): q=MP[m];return (16,15) if q.count>=2 else (q.w*16,q.ht*15)
def oy(m): return 15*MP[m].room if MP[m].count>=2 else 0
def ok(m,x,y,mode=0):
    """walkable cell; mode = vehicle $6022 (00:87D4 TilePassable reads 87EF[5*kind+mode])"""
    w,h=size(m)
    if MP[m].world: x%=256;y%=240
    return 0<=x<w and oy(m)<=y<oy(m)+h and PASS(MP[m].kind(x,y),mode)
def arrive(r):
    m=r[1]
    if m>=M.NMAPS: return None
    q=MP[m];s=q.room if q.count>=2 else r[4];w=q.w
    sx=r[5]&0xF0;sy=(r[5]&15)<<4
    return m,((s%w)*256+sx+(r[2]&0xF0))>>4,((s//w)*240+sy+(r[3]&0xF0))>>4
def inmap(m,x,y): w,h=size(m);return 0<=x>>4<w and oy(m)<=y>>4<oy(m)+h
if __name__=='__main__':
    st=[(1,8,8)];seen=set();maps=set();bad=collections.OrderedDict();q=collections.deque()
    def enter(a,why):
        if a is None: bad[why]='no such map';return
        m,x,y=a
        if m not in maps:
            maps.add(m)
            for k,s,dx,dy,i,r in TH[m]:
                if k=='D' and not inmap(m,dx,dy): enter(arrive(r),'map %02X record %d (script door) -> %02X'%(m,i,r[1]))
        if not ok(m,x,y): bad[why]='arrives at %02X %d,%d kind %s'%(m,x,y,MP[m].kind(x,y) if inmap(m,x*16,y*16) else 'outside')
        if (m,x,y) not in seen: seen.add((m,x,y));q.append((m,x,y))
    # seed: every map whose actors start the player there is unknown; use all arrivals of doors from reached maps, start of the game = map 01
    for s in range(MP[1].w*MP[1].ht): enter((1,8,8+15*s),'start')
    if '--vehicles' in sys.argv:          # later continents need the buggy, Tiny Bronco or airship: take every world door
        maps.add(0)
        for k,t,dx,dy,i,r in TH[0]:
            if k=='D' and inmap(0,dx,dy): enter(arrive(r),'map 00 record %d -> %02X'%(i,r[1]))
            elif k=='D': enter(arrive(r),'map 00 record %d (script door) -> %02X'%(i,r[1]))
    door={m:{(x>>4,y>>4):(i,r) for k,s,x,y,i,r in TH[m] if k=='D' and inmap(m,x,y)} for m in MP}
    used=set()
    while q:
        m,x,y=q.popleft()
        if (x,y) in door[m]:
            i,r=door[m][x,y];used.add((m,i));enter(arrive(r),'map %02X record %d at %d,%d -> %02X'%(m,i,x,y,r[1]))
        for dx,dy in((1,0),(-1,0),(0,1),(0,-1)):
            a,b=x+dx,y+dy
            if MP[m].world: a%=256;b%=240
            if ok(m,a,b) and (m,a,b) not in seen: seen.add((m,a,b));q.append((m,a,b))
    print('maps reached on foot/script doors:',len(maps),'not:',' '.join('%02X'%m for m in MP if m not in maps))
    print('-- arrivals on blocked or outside cells');[print(' ',k,v) for k,v in bad.items()]
    print('-- walk-in doors never stood on')
    for m in MP:
        for (x,y),(i,r) in door[m].items():
            if m in maps and (m,i) not in used: print('  map %02X record %d cell %d,%d kind %d -> map %02X'%(m,i,x,y,MP[m].kind(x,y),r[1]))
    print('-- shops/inns/talk/pickup out of reach')
    for m in MP:
        if m not in maps: continue
        for k,s,x,y,i,r in TH[m]:
            if k=='D': continue
            if k[-1]=='?': print('  map %02X record %d %s: actor %d not in the initial list (%d actors)'%(m,i,k,r[6],len(MP[m].npcs())));continue
            c=(x>>4,y>>4);near=[(m,c[0],c[1])] if k in 'SI' else [(m,c[0]+a,c[1]+b) for a,b in((1,0),(-1,0),(0,1),(0,-1))]
            if not any(n in seen for n in near): print('  map %02X record %d %s at cell %d,%d %s'%(m,i,k,*c,r.hex(' ')))
