"""src_pointers.py: which ROM bytes are halves of pointers, for make_src.py to write as <Label / >Label / .word Label.

Facts come from tools/src_pointers.json, merged from tools/ptrtrace.py runs (the game played in tools/emu with every
value's ROM origin tracked):
    python3 tools/src_pointers.py merge OUT1.json [OUT2.json ...]    -> rewrites tools/src_pointers.json
    python3 tools/src_pointers.py                                     -> summary
A pair is dropped when
  - the same two bytes were used to reach several banks: a generic 'start of whichever bank is mapped' address ($8000
    in the far-read stubs, the graphics uploaders); those stay plain numbers
  - the two ROM bytes do not hold the address (the pair was only seen after arithmetic)
Inferred pairs: when only one half had a ROM origin (the other was computed, e.g. table base + index), the byte next to
it in data (not code) is taken as the other half if the two hold an address at most $400 below the one used.
Static pairs (src_data.py: music offsets, map header fields, ...) are added by make_src.py."""
import sys,os,json,collections
sys.path.insert(0,os.path.dirname(os.path.abspath(__file__)))
from rom import bank,ROOT
FN=os.path.join(ROOT,'tools','src_pointers.json')

def load():
    return json.load(open(FN)) if os.path.exists(FN) else {'pairs':[],'generic':[]}

def roles(static=()):
    """static: [(bank, lo addr, hi addr, target bank, target, delta, base or None)]
    -> (R, inc): R[bank][addr] = [(half 'lo'/'hi', target bank, target, delta, count, base)] most used first (static
    and traced before inferred); the bytes hold target+delta, or target-base when base is set (an offset from base,
    same bank). inc[bank] = set of target addresses (they need labels)"""
    d=load();R=collections.defaultdict(lambda:collections.defaultdict(list));inc=collections.defaultdict(set)
    have=set()
    def add(lb,la,hb,ha,dl,tb,t,c,base=None):
        if (lb,la,hb,ha) in have:return
        have.add((lb,la,hb,ha))
        R[lb][la].append(('lo',tb,t,dl,c,base));R[hb][ha].append(('hi',tb,t,dl,c,base));inc[tb].add(t)
        if base is not None:inc[lb].add(base)
    for b,la,ha,tb,t,dl,base in static:add(b,la,b,ha,dl,tb,t,1<<30,base)
    for x in d['pairs']:add(*x)
    for x in d.get('inferred',[]):add(*x[:7],0)
    for b in R:
        for a in R[b]:R[b][a].sort(key=lambda x:-x[4])
    return R,inc

def merge(files):
    F=collections.Counter()
    for f in files:
        d=json.load(open(f))
        for x in d['full']:
            k=list(x[:7])
            if d.get('v',1)<2 and k[4]==-1:k[6]=k[6]-1&0xFFFF       # v1 stored pointer+2 for RTS-style pairs
            F[tuple(k)]+=x[7]
    by=collections.defaultdict(collections.Counter)
    for k,c in F.items():by[k[:5]][k[5:]]+=c
    pairs=[];generic=[];bad=[];inferred=[]
    for (lb,la,hb,ha,dl),T in sorted(by.items()):
        if len(T)>1:generic.append([lb,la,hb,ha,dl,sorted(tb for tb,_ in T)]);continue
        (tb,t),c=next(iter(T.items()))
        v=bank(lb)[la-0x8000]|bank(hb)[ha-0x8000]<<8
        if v!=(t+dl)&0xFFFF or t<0x8000:bad.append([lb,la,hb,ha,dl,tb,t]);continue
        pairs.append([lb,la,hb,ha,dl,tb,t,c])
    # one half traced, the other computed: the neighbouring data byte, if the two make an address just below the one used
    import trace_code as T
    code=T.classify();known={(x[0],x[1]) for x in pairs}|{(x[2],x[3]) for x in pairs};seen=set()
    for f in files:
        for (lo,hi,dl,pb,pc),(sb,p),c in json.load(open(f))['partial']:
            if dl!=0:continue
            kb,ka=lo or hi;la,ha=(ka,ka+1) if lo else (ka-1,ka)
            if not 0x8000<=la<ha<=0xFFFF or (kb,la) in known or (kb,ha) in known or (kb,la,ha) in seen:continue
            if code[kb].code[la] or code[kb].code[ha]:continue
            w=bank(kb)[la-0x8000]|bank(kb)[ha-0x8000]<<8
            if w>=0x8000 and 0<=p-w<0x400:inferred.append([kb,la,kb,ha,0,sb,w]);seen.add((kb,la,ha))
    json.dump({'pairs':pairs,'inferred':sorted(inferred),'generic':generic,'bad':bad},open(FN,'w'),indent=0)
    print('%d pairs, %d inferred from one traced half, %d generic (several banks), %d dropped (bytes do not hold the address)'%(len(pairs),len(inferred),len(generic),len(bad)))

if __name__=='__main__':
    if len(sys.argv)>2 and sys.argv[1]=='merge':merge(sys.argv[2:])
    else:
        d=load();R,inc=roles()
        print('%d pairs; pointer bytes per bank: %s'%(len(d['pairs']),' '.join('%02X:%d'%(b,len(R[b])) for b in sorted(R))))
