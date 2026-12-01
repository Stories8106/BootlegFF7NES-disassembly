"""src_macros.py: ca65 macros for the data make_src.py decodes one command per line (field scripts in banks 00/02,
music and sound effects in bank 03), written to src/macros.inc.

Each line's decoded name (the comment src_data.py gives it: REQUIRE_CLEAR, op_08, TEMPO, F#5, L8, ...) becomes a
macro when every use of that name, in every bank, starts with the same byte and has the same length; the macro
writes that byte and takes the rest as arguments. Names are made into identifiers: op_08 -> OP_08, F#5 -> Fs5,
VOL+ -> VOL_REL. Field-script ops with a list end in FF (or carry a count) and take the list in braces:
    MSG_LIST $00, {$01, $02}       ; = .byte $04, $00, $01, $02, $FF
Two ops take 16-bit map coordinates (high byte first in the data): POS_TRIGGER facing, x, y, cells and
PLACE_ACTOR actor, pose, x, y.
A line is written as a macro only if the macro's bytes are exactly the line's bytes and no byte in it is half of a
pointer (those stay .byte with label expressions), so the build stays byte-identical."""
import re,collections

SCRIPT_BANKS={0x00,0x02};MUSIC_BANKS={0x03}
# field-script ops with a variable length: op -> layout (b = byte, L = list up to the FF terminator, l = list
# without terminator, e = one byte after the terminator)
LISTS={0x04:'bL',0x34:'bL',0x0A:'L',0x3A:'bLe',0x2B:'bl'}
MUSIC_WORDS={0xCE:'bw',0xCF:'bw',0xDF:'bw',0xD1:'ww'}   # loops and calls: offsets from the song/effect header
WORDS={0x01:('POS_TRIGGER','facing, px, py, cells','facing, >(px), <(px), >(py), <(py), cells'),
       0x09:('PLACE_ACTOR','actor, pose, px, py','actor, pose, >(px), <(px), >(py), <(py)')}

def ident(tok):
    t=tok.replace('#','s').replace('+','_REL').replace('-','_')
    if tok.startswith('op_'):t='OP_'+tok[3:].upper()
    return t if re.match(r'^[A-Za-z_][A-Za-z0-9_]*$',t) else None

def reserved():
    return set('ADC AND ASL BCC BCS BEQ BIT BMI BNE BPL BRK BVC BVS CLC CLD CLI CLV CMP CPX CPY DEC DEX DEY EOR INC INX '
               'INY JMP JSR LDA LDX LDY LSR NOP ORA PHA PHP PLA PLP ROL ROR RTI RTS SBC SEC SED SEI STA STX STY TAX TAY '
               'TSX TXA TXS TYA A X Y S Z'.split())

NN=['A','As','B','C','Cs','D','Ds','E','F','Fs','G','Gs']
def note_name(i):return '%s%d'%(NN[i%12],(i+9)//12+1)      # index 0 = A1, as decode_music.nname
NOTE_RE=re.compile(r'^([A-G]#?\d+|note[0-9A-F]{2}\?|drum\d+)$')

# battle tables (banks 04, 05), one record per line: comment name -> (macro, [(field, kind, count)]); kinds: x hex byte,
# d decimal byte, w little-endian u16; count > 1 = a braced list. None as macro = a plain .word line of u16 values.
RECORD_BANKS={0x04,0x05,0x32,0x33,0x34}
RECORDS={
    'Formation':('FORMATION',[('layout','x',1),('party','d',3),('enemies','d',4),('levels','d',4)]),
    'Combatant':('COMBATANT',[('hp','w',1),('atk','w',1),('def','w',1),('matk','w',1),('mdef','w',1),('spd','w',1),
                              ('immune','x',1),('weak_class','x',1)]),
    'ExpNeed':('EXP_NEED',None),
    'Weapon':('WEAPON',[('power','d',1),('drop_level','d',1),('growth','d',1),('b3','d',1)]),
    'Spell':('SPELL',[('power','w',1),('max_pp','d',1),('flags','x',1),('growth','d',1)]),
    'EnemyMoves':('ENEMY_MOVES',[('power','d',1),('spell1','d',1),('spell2','d',1),('spell3','d',1)]),
    'PartyAsEnemyMoves':('ENEMY_MOVES',[('power','d',1),('spell1','d',1),('spell2','d',1),('spell3','d',1)]),
    'MapLevelRange':('LEVEL_RANGE',[('lo','d',1),('hi','d',1)]),
    'WorldAreaLevelRange':('LEVEL_RANGE',[('lo','d',1),('hi','d',1)]),
    'MapGroups':('MAP_GROUPS',[('first','d',1),('count','d',1)]),
    'GroupTriplet':('ENEMY_GROUP',[('enemy1','d',1),('enemy2','d',1),('enemy3','d',1)]),
    'EnemyGfx':('ENEMY_GFX',[('rows','d',1),('cols','d',1),('tiles','d',1),('chr_ofs','x',1),('attr_ofs','x',1),
                             ('pal_ofs','x',1),('map_ofs','x',1)]),
    'WeaponUses':(None,None),'SpellUses':(None,None),'MateriaExp':(None,None),
}
REC_COMMENT={'FORMATION':'layout, {3 party ids + 1}, {4 enemy ids}, {4 levels}',
             'COMBATANT':'hp, atk, def, matk, mdef, spd (u16), immunity nibbles, weakness (low) / armor class mask (high)',
             'EXP_NEED':'exp needed for the next level (24-bit; stored hi, unused, lo, mid), unused byte',
             'WEAPON':'power, level needed to drop, growth per level, byte 3 (copied to 6F28, never read)',
             'SPELL':'power (u16), max PP, flags (bit 0 all, bit 1 heal), growth',
             'ENEMY_GFX':'enemy / battle animation graphics record: rows, cols (8x8 tiles), tile count, offsets of tiles, attributes, palette, tile map',
             'ENEMY_MOVES':'physical power, 3 spells','LEVEL_RANGE':'enemy level range (lo, hi)',
             'MAP_GROUPS':'first enemy group, number of groups','ENEMY_GROUP':'3 enemy ids'}

def record_line(tok,bs):
    """battle table record -> (macro name or None, macro call/line) or None"""
    if tok not in RECORDS:return None
    nm,lay=RECORDS[tok]
    if nm is None:
        if len(bs)%2:return None
        return None,'.word '+', '.join(str(bs[i]|bs[i+1]<<8) for i in range(0,len(bs),2))
    if nm=='EXP_NEED':
        if len(bs)!=4:return None
        return nm,'%s %d, $%02X'%(nm,bs[0]<<16|bs[3]<<8|bs[2],bs[1])
    k=0;args=[]
    for f,t,n in lay:
        v=[]
        for _ in range(n):
            if t=='w':v.append(str(bs[k]|bs[k+1]<<8));k+=2
            else:v.append('$%02X'%bs[k] if t=='x' else str(bs[k]));k+=1
        args.append(v[0] if n==1 else '{%s}'%', '.join(v))
    if k!=len(bs):return None
    return nm,nm+' '+', '.join(args)

def record_macro(nm):
    if nm=='EXP_NEED':return ['.macro EXP_NEED value, unused','    .byte ^(value), unused, <(value), >(value)','.endmacro']
    lay=next(l for n,l in RECORDS.values() if n==nm)
    body=[]
    for f,t,n in lay:body.append('    .word %s'%f if t=='w' else '    .byte %s'%f)
    return ['; '+REC_COMMENT[nm],'.macro %s %s'%(nm,', '.join(f for f,t,n in lay))]+body+['.endmacro']

class Macros:
    def __init__(s,GENS):
        """collect every decoded line of the script and music banks"""
        cnt=collections.defaultdict(collections.Counter)
        for b,G in GENS.items():
            if b not in SCRIPT_BANKS|MUSIC_BANKS:continue
            for a,(n,kind,c) in G.items.items():
                if kind=='text' or not c:continue
                bs=bytes(G.buf[a-0x8000:a-0x8000+n]);nm=s.base(b,bs,c)
                if not nm:continue
                if nm in('NOTE','DRUM') or b in SCRIPT_BANKS and bs[0] in LISTS:cnt[nm][(bs[0] if nm not in('NOTE','DRUM') else 0,'var')]+=1
                else:cnt[nm][(bs[0],n)]+=1
                s_kind='script' if b in SCRIPT_BANKS else 'music'
                cnt[nm]['kind:'+s_kind]+=0
        # one name per (opcode, length); an opcode with several lengths (VIBRATO has 4 or 5 arguments by channel)
        # gets NAME for the commonest and NAME_<arguments> for the others
        s.alias={};s.use={};s.kind={}
        for nm,C in cnt.items():
            kind=[k[5:] for k in C if isinstance(k,str)][0];U=[k for k in C if not isinstance(k,str)]
            if len({op for op,n in U})!=1 or nm.upper() in reserved():continue
            top=max(U,key=lambda k:C[k])
            for op,n in U:
                f=nm if (op,n)==top else '%s_%d'%(nm,n-1)
                s.alias[(nm,op,n)]=f;s.use[f]=(op,n);s.kind[f]=kind
        s.used=set()
    def base(s,b,bs,c):
        tok=c.split()[0]
        if b in SCRIPT_BANKS and bs[0] in WORDS:return WORDS[bs[0]][0]
        if b in MUSIC_BANKS and NOTE_RE.match(tok) and 0x40<=bs[0]<=0xBF and len(bs)==1+(bs[0]>>7):
            return 'DRUM' if tok.startswith('drum') else 'NOTE'
        if b in SCRIPT_BANKS and tok.startswith('op_'):
            import decode_scripts as DS,src_names as SN
            n=DS.NAME.get(bs[0]) or SN.SCRIPT_OPS.get(bs[0])
            if n:tok=n
        nm=ident(tok)
        if nm in ('END','CALL') and b in SCRIPT_BANKS:nm={'END':'END_SCRIPT','CALL':'CALL_SCRIPT'}[nm]
        if b in MUSIC_BANKS and nm and re.match(r'^E[45]$',nm):nm='CMD_'+nm      # commands E4/E5, not the notes
        return nm
    def line(s,b,bs,c,wexpr=None,roles=()):
        """-> (macro call, comment) for these bytes, or None. wexpr(k): label expression for the pointer in bytes k, k+1
        (or None); roles: offsets of bytes that are pointer halves (they must all sit in such a pair)"""
        if b in RECORD_BANKS:
            if roles or not c:return None
            r=record_line(c.split()[0],bs)
            if not r:return None
            if r[0]:s.used.add(r[0]);s.kind[r[0]]='record';s.use[r[0]]=(0,0)
            return r[1],c
        if roles and not (b in MUSIC_BANKS and bs[0] in MUSIC_WORDS):return None
        if b not in SCRIPT_BANKS|MUSIC_BANKS or not c:return None
        nm=s.base(b,bs,c);op=bs[0];h=lambda x:'$%02X'%x
        if nm in('NOTE','DRUM'):
            k=(0,'var')
            if (nm,)+k not in s.alias:return None
            i=op-0x40;arg=note_name(i) if nm=='NOTE' else str(i)
            s.used.add(nm);tok=c.split()[0]
            return '%s %s%s'%(nm,arg,', $%02X'%bs[1] if op&0x80 else ''),(tok.replace('#','s') if nm=='NOTE' and tok.replace('#','s')!=arg else '')
        k=(op,'var') if b in SCRIPT_BANKS and op in LISTS else (op,len(bs))
        nm=s.alias.get((nm,)+k)
        if not nm:return None
        if b in MUSIC_BANKS and op in MUSIC_WORDS:
            lay=MUSIC_WORDS[op];args=[];k=1;cov=set()
            for f in lay:
                if f=='b':args.append(h(bs[k]));k+=1
                else:
                    e=wexpr(k) if wexpr and k in roles else None
                    if k in roles and not e:return None
                    args.append(e or '$%04X'%(bs[k]|bs[k+1]<<8));cov|={k,k+1};k+=2
            if k!=len(bs) or not set(roles)<=cov:return None
        elif b in SCRIPT_BANKS and op in WORDS:
            if len(bs)!=7:return None
            if op==0x01:args=[h(bs[1]),'$%04X'%(bs[2]<<8|bs[3]),'$%04X'%(bs[4]<<8|bs[5]),h(bs[6])]
            else:args=[h(bs[1]),h(bs[2]),'$%04X'%(bs[3]<<8|bs[4]),'$%04X'%(bs[5]<<8|bs[6])]
        elif b in SCRIPT_BANKS and op in LISTS:
            lay=LISTS[op];r=list(bs[1:]);args=[]
            for f in lay:
                if f=='b':
                    if not r:return None
                    args.append(h(r.pop(0)))
                elif f=='L':
                    if 0xFF not in r:return None
                    k=r.index(0xFF);args.append('{%s}'%', '.join(h(x) for x in r[:k]));r=r[k+1:]
                elif f=='l':args.append('{%s}'%', '.join(h(x) for x in r));r=[]
                elif f=='e':
                    if len(r)!=1:return None
                    args.append(h(r.pop(0)))
            if r:return None
            if op==0x2B and bs[1]!=len(bs)-2:return None
        else:args=[h(x) for x in bs[1:]]
        s.used.add(nm)
        return nm+(' '+', '.join(args) if args else ''),''
    def inc(s):
        """src/macros.inc"""
        out=['; macros for field scripts (banks 00, 02) and music/sound commands (bank 03); first written by tools/src_macros.py',
             '.ifndef MACROS_INC','MACROS_INC = 1','']
        if 'NOTE' in s.used:
            out+=['; music notes: NOTE name[, extra]; the name is the note byte as stored (byte $40 + index, index 0 = A1),',
                  '; before the track\'s TRANSPOSE (the line comment gives the pitch heard when it differs; the triangle',
                  '; channel sounds an octave lower). Bytes $80-$BF (index 64+) are followed by one more byte.']
            out+=['%-5s = $%02X'%(note_name(i),0x40+i) for i in range(128)]
            out+=['.macro NOTE n, extra','    .byte n','    .ifnblank extra','    .byte extra','    .endif','.endmacro']
        if 'DRUM' in s.used:
            out+=['; noise channel: DRUM n[, extra] = byte $40 + n (n 64+ is followed by one more byte)','.macro DRUM n, extra',
                  '    .byte $40 + n','    .ifnblank extra','    .byte extra','    .endif','.endmacro']
        for nm in sorted(n for n in s.used if s.kind.get(n)=='record'):out+=record_macro(nm)
        for nm in sorted(s.used-{'NOTE','DRUM'},key=lambda n:(s.kind[n],s.use[n][0],n)):
            if s.kind[nm]=='record':continue
            op,n=s.use[nm]
            if s.kind[nm]=='music' and op in MUSIC_WORDS:
                lay=MUSIC_WORDS[op];par=['p%d'%(i+1) for i in range(len(lay))]
                body=', '.join(p if f=='b' else '<(%s), >(%s)'%(p,p) for f,p in zip(lay,par))
                out+=['.macro %s %s'%(nm,', '.join(par)),'    .byte $%02X, %s'%(op,body),'.endmacro']
            elif s.kind[nm]=='script' and op in WORDS:
                _,par,body=WORDS[op]
                out+=['.macro %s %s'%(nm,par),'    .byte $%02X, %s'%(op,body),'.endmacro']
            elif s.kind[nm]=='script' and op in LISTS:
                lay=LISTS[op];par=[];body=['    .byte $%02X'%op];i=0
                for f in lay:
                    i+=1;p='p%d'%i if f in 'be' else 'list'
                    par.append(p)
                    if f in 'be':body.append('    .byte %s'%p)
                    else:
                        body+=['    .ifnblank %s'%p,'    .byte %s'%p,'    .endif']
                        if f=='L':body.append('    .byte $FF')
                out+=['.macro %s %s'%(nm,', '.join(par))]+body+['.endmacro']
            else:
                par=['p%d'%i for i in range(1,n)]
                out+=['.macro %s%s'%(nm,' '+', '.join(par) if par else ''),'    .byte $%02X%s'%(op,''.join(', '+p for p in par)),'.endmacro']
        return '\n'.join(out+['','.endif',''])
