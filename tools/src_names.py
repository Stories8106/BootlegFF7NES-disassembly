"""src_names.py: label names for src/ beyond labels.csv, applied by make_src.py.

Rules, in order (a name from labels.csv always wins; only automatic Lxxxx/Dxxxx names are replaced):
  1. entries of known jump tables are named after the table: script opcodes ScrOpXX_Name (00:8919, 02:8C69),
     per-map code MapField_XX / MapField2_XX / MapArrive_XX (a target shared by 4+ maps is ...Default),
     music track commands TrackCmdXX, battle animation ops AnimOpX
  2. other JSR targets: SubXXXX
  2b. copies: the program banks repeat routines (bank 02 much of 00, 0E much of 04, WaitNMI everywhere); a routine
     whose first instructions match a named one in another program bank (ROM operands ignored, RAM ones compared, at least 4
     instructions, one name for them, unique in its bank) gets the same name
  1b. music loop points and loop exits: <Song>_loopN / <Song>_breakN
  2c. far-call veneers in the FC00 page (LDA #n / STA $5000, continued at the same address in bank n, which JSRs the
     real routine): Far_<routine name>
  3. local labels: a code label that is only branched or JMPed to from between the two normal labels around it
     becomes a ca65 cheap local (@loop: only reached from below, @done: an RTS, @skip: otherwise; numbered when a
     routine has several). The surrounding labels are what scope it, so the choice is iterated until it is stable.
  4. RAM: tools/save_format.py FIELDS name the WRAM save fields; an address inside a field array is written name+i
     (see RAMSIZE), so pointer and index arithmetic stays readable."""
import re,bisect,collections
import trace_code as T
from instruction_set import OPS

# opcode names that tools/decode_scripts.py NAME lacks, from REVERSE.md (Field scripts)
SCRIPT_OPS={0x01:'POS_TRIGGER',0x09:'PLACE_ACTOR',0x0A:'HIDE_ACTORS',0x0B:'WAIT',0x0C:'MOVE',0x14:'WALK_AS_PLAYER',0x1B:'GIVE_KEY_ITEM',
            0x1E:'USE_KEY_ITEM_HERE',0x25:'REQUIRE_ITEM',0x27:'WALK_TO_CELL',0x2C:'REQUIRE_COUNTER',0x2D:'INC_COUNTER',0x2E:'DEC_COUNTER',
            0x33:'IF_CLEAR_RUN',0x37:'SET_VEHICLE',0x38:'REQUIRE_VEHICLE',0x39:'PARK_VEHICLE'}

def camel(s):return ''.join(w.capitalize() for w in s.split('_'))

def script_op(i):
    import decode_scripts as DS
    n=DS.NAME.get(i) or SCRIPT_OPS.get(i)
    return 'ScrOp%02X'%i+('_'+camel(n) if n else '')

# (bank, table address): (first index, naming function(index) or prefix for shared per-map targets)
TABLE_NAMES={
    (0x00,0x8919):(0,script_op),(0x02,0x8C69):(0,script_op),
    (0x00,0x9C11):(0,'MapField'),(0x00,0x9D11):(0x80,'MapField'),
    (0x02,0xA326):(0,'MapField2'),(0x02,0xA426):(0x80,'MapField2'),
    (0x02,0xA16B):(0,'MapArrive'),(0x02,0xA26B):(0x80,'MapArrive'),
    (0x03,0xA3ED):(0xC0,lambda i:'TrackCmd%02X'%i),
    (0x04,0xA0EF):(0,lambda i:'AnimOp%X'%i),
}
AUTO=re.compile(r'^[LD][0-9A-F]{4}$')

def ram_fields():
    """-> {address: (name, comment, size)} from save_format.FIELDS"""
    import save_format as SF
    ren={'flags':'story_flags','chests':'chest_flags','party':'party_ids','level':'char_level','hp_lo':'char_hp_lo',
         'hp_hi':'char_hp_hi','maxhp_lo':'char_maxhp_lo','maxhp_hi':'char_maxhp_hi','scratch':'menu_scratch'}
    out={}
    for n,(a,k,c) in SF.FIELDS.items():
        if n=='unused':continue
        out[a]=(ren.get(n,n),c,k)
    return out

def add_ram(ram):
    """add save fields to ram {address: (name, comment)} where nothing is named yet -> RAMSIZE {address: size}"""
    size={};taken={n for n,_ in ram.values()}
    for a,(n,c,k) in ram_fields().items():
        if a not in ram:
            if n in taken:n='w_'+n
            ram[a]=(n,c);taken.add(n)
        if k>1:size[a]=k
    return size

def ram_expr(ram,size,v):
    """name or name+i for RAM address v, else None"""
    if v in ram:return ram[v][0]
    for a,k in size.items():
        if a<v<a+k and a in ram:return '%s+%d'%(ram[a][0],v-a)
    return None

def refs_by_target(G):
    """{target: set of (source address, kind)} for code outside RAM blocks; kind br/jmp/jsr/data"""
    R=collections.defaultdict(set)
    for a in G.emit:
        if a in G.B.rpc:continue
        L,n,m,v=T.decode(G.buf,a)
        if G.buf[a-0x8000] not in OPS or v is None:continue
        if m=='rel':R[(a+2+((G.buf[a-0x7FFF]^0x80)-0x80))&0xFFFF].add((a,'br'))
        elif n=='JMP' and m=='abs':R[v].add((a,'jmp'))
        elif n=='JSR':R[v].add((a,'jsr'))
        elif m in('abs','abx','aby','ind'):R[v].add((a,'data'))
    return R

def signature(G,a,n=10):
    out=[]
    while len(out)<n and a in G.emit:
        L,nm,m,v=T.decode(G.buf,a)
        out.append((nm,m,None if m=='rel' or m in('abs','abx','aby','ind') and v>=0x8000 else v))   # ROM operands differ
        if nm in('RTS','RTI','JMP'):break
        a+=L
    return tuple(out)

def copy_names(GENS,own):
    """{bank: {addr: name}} for unnamed routines in the program banks that copy a named routine of another program
    bank (one name for that signature everywhere, unique in its bank)"""
    from make_src import PROGRAM
    res=collections.defaultdict(dict);src=collections.defaultdict(set)
    for ob in PROGRAM:
        O=GENS[ob]
        for a,(n,_) in own.get(ob,{}).items():
            if a in O.emit and a not in O.B.rpc and not n.startswith(('BootStub','Vectors')):
                sg=signature(O,a)
                if len(sg)>=4:src[sg].add(re.sub(r'_b[0-9A-F]{2}$','',n))
    for b in PROGRAM:
        G=GENS[b];allsig=collections.Counter(signature(G,a) for a in G.lab if a in G.emit)
        for a,n in G.lab.items():
            if not AUTO.match(n) or a not in G.emit or a in G.B.rpc:continue
            sg=signature(G,a)
            if len(src.get(sg,()))==1 and allsig[sg]==1:res[b][a]=next(iter(src[sg]))
    return res

def apply(G,own,inc,copies={}):
    """rename G.lab in place (before cross-bank names are settled)"""
    b=G.b;used=collections.Counter(G.lab.values())
    def put(a,n):
        if a not in G.lab or not AUTO.match(G.lab[a]) or a in own:return
        if used[n]:n='%s_%04X'%(n,a)
        old=G.lab[a];used[old]-=1;G.lab[a]=n;used[n]+=1
        for x,(bn,k) in list(G.base.items()):
            if bn==old:G.base[x]=(n,k)
    # 1. tables
    for (tb,ta),(first,nm) in TABLE_NAMES.items():
        if tb!=b or ta not in G.wstart:continue
        cnt,kind,_=G.wstart[ta]
        by=collections.defaultdict(list)
        for i,t in enumerate(T.table_targets(b,ta,cnt,kind)):by[t].append(first+i)
        for t,ix in sorted(by.items()):
            if callable(nm):put(t,nm(ix[0]))
            else:put(t,nm+('Default' if len(ix)>=4 else '_%02X'%ix[0]))
    for a,n in copies.items():put(a,n)
    # music: loop points and loop exits after their song/effect (bank 03 LOOP_A/LOOP_B/LOOP_BREAK offsets)
    k=collections.Counter()
    for a,(n,kind,c) in sorted(G.items.items()):
        if not c or c.split()[0] not in('LOOP_A','LOOP_B','LOOP_BREAK') or a+2 not in G.roles:continue
        h,tb,t,dl,cnt,base=G.roles[a+2][0]
        if tb!=b or base is None or base not in G.lab or t in G.base:continue
        if t in G.lab and AUTO.match(G.lab[t]):
            w='break' if c.startswith('LOOP_BREAK') else 'loop'
            k[(base,w)]+=1;put(t,'%s_%s%d'%(G.lab[base],w,k[(base,w)]))
    R=refs_by_target(G);G.refsrc=R
    tabt=set()
    for a,(n,k,nm) in G.wstart.items():tabt|=set(T.table_targets(b,a,n,k))
    # 2. subroutines
    for t,S in R.items():
        if any(k=='jsr' for _,k in S) and t in G.emit:put(t,'Sub%04X'%t)
    # 3. locals
    cand={a for a,n in G.lab.items() if re.match(r'^L[0-9A-F]{4}$',n) and a not in own and a in G.emit and a not in G.B.rpc
          and a not in inc and a not in tabt and a!=G.tail and R.get(a) and all(k in('br','jmp') for _,k in R[a])
          and not any(x==n for x,_ in G.base.values()) and a not in G.roles}
    while True:
        major=sorted(set(G.lab)-cand)
        reg=lambda x:major[bisect.bisect_right(major,x)-1] if major and x>=major[0] else None
        drop={c for c in cand if len({reg(src) for src,_ in R[c]}|{reg(c)})>1 or reg(c) is None}
        if not drop:break
        cand-=drop
    groups=collections.defaultdict(list)
    for c in sorted(cand):groups[reg(c)].append(c)
    for r,cs in groups.items():
        seen=collections.Counter()
        for c in cs:
            if all(src>c for src,_ in R[c]):k='loop'
            elif G.buf[c-0x8000]==0x60:k='done'
            else:k='skip'
            seen[k]+=1;G.lab[c]='@%s%s'%(k,'' if seen[k]==1 else seen[k])
    return len(cand)

def far_names(GENS):
    """after apply(): name the far-call page entries after the routine bank n's matching bytes call"""
    from make_src import PROGRAM
    k=0
    for b in sorted(PROGRAM):
        G=GENS[b];used=collections.Counter(G.lab.values())
        for a in sorted(x for x in G.lab if 0xFC00<=x<0xFF00):
            if not re.match(r'^(Sub|L)[0-9A-F]{4}$',G.lab[a]):continue
            q=a+(G.buf[a-0x8000]==0x48)                  # PHA first when A is an argument
            if G.buf[q-0x8000:q-0x8000+3]!=bytes((0xA9,G.buf[q-0x7FFF],0x8D)) or G.buf[q-0x7FFD:q-0x7FFB]!=bytes((0x00,0x50)):continue
            n=G.buf[q-0x7FFF]
            if n==b or n not in GENS:continue
            O=GENS[n];x=q+5
            while x<a+0x30 and O.buf[x-0x8000]!=0x20:x+=1
            if O.buf[x-0x8000]!=0x20:continue
            t=O.buf[x-0x7FFF]|O.buf[x-0x7FFE]<<8;tn=O.sym(t)
            if tn.startswith('$') or '+' in tn:continue
            nm='Far_'+re.sub(r'_B[0-9A-F]{2}$','',tn)
            if used[nm]:nm+='_%04X'%a
            old=G.lab[a];G.lab[a]=nm;used[nm]+=1;k+=1
            for y,(bn,o) in list(G.base.items()):
                if bn==old:G.base[y]=(nm,o)
    return k
