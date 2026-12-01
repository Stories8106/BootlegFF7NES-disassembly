"""rename.py OLD NEW [--bank BB] [--comment TEXT] [--dry-run]   rename a label in src/ and labels.csv together

src/ is the hand-edited source, while the analysis tools (dis.py, xref.py, ...) read their names from labels.csv;
this keeps the two in step. OLD is a code/data label of a bank file ("OLD:") or a name in src/ram.inc ("OLD = ...").
  - every whole-word use in src/*.asm and src/*.inc is replaced, comments included
  - a label defined in several banks (copies share a name; SubXXXX numbers repeat across banks) needs --bank, or
    --bank all for every bank; a bank's exported label is also renamed in the files that import it
  - labels.csv: rows named OLD (in that bank) are renamed; when there is none a row is added, bank and address
    taken from the label's place in src/ (the address comment of the line after it; ram.inc: bank *)
NEW must be a ca65 identifier not used yet in the files that change (each bank's labels are its own). Run `make` after: the ROM must still match."""
import sys,os,re,csv,glob,argparse
ROOT=os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
SRC=os.path.join(ROOT,'src');CSV=os.path.join(ROOT,'labels.csv')
IDENT=re.compile(r'^[A-Za-z_][A-Za-z0-9_]*$')
RESERVED={'a','x','y','s','z'}

def word(n):return re.compile(r'(?<![A-Za-z0-9_@.])%s(?![A-Za-z0-9_])'%re.escape(n))

def files():return sorted(glob.glob(SRC+'/*.asm')+glob.glob(SRC+'/*.inc'))

def bank_of(fn):
    m=re.match(r'bank_([0-9A-F]{2})\.asm$',os.path.basename(fn));return int(m.group(1),16) if m else None

def main():
    ap=argparse.ArgumentParser(description=__doc__,formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument('old');ap.add_argument('new');ap.add_argument('--bank');ap.add_argument('--comment')
    ap.add_argument('--dry-run',action='store_true');o=ap.parse_args()
    old,new=o.old,o.new
    if not IDENT.match(new) or new.lower() in RESERVED:sys.exit('%s: not a usable ca65 identifier'%new)
    text={f:open(f).read() for f in files()}
    W=word(old);Wn=word(new)
    ram=os.path.join(SRC,'ram.inc')
    rdef=re.search(r'^%s\s*=\s*\$([0-9A-F]+)'%re.escape(old),text.get(ram,''),re.M)
    defs={f:t for f,t in text.items() if bank_of(f) is not None and re.search(r'^%s:'%re.escape(old),t,re.M)}
    if rdef:
        change=list(text);where=[('*',rdef.group(1).rjust(4,'0'))]
    elif defs:
        if len(defs)>1 and not o.bank:
            sys.exit('%s is defined in banks %s: pass --bank BB (or --bank all)'%(old,' '.join('%02X'%bank_of(f) for f in defs)))
        if o.bank and o.bank!='all':
            b=int(o.bank,16);defs={f:t for f,t in defs.items() if bank_of(f)==b}
            if not defs:sys.exit('%s is not defined in bank %02X'%(old,b))
        change=set(defs);exp=re.compile(r'^\.export\b.*%s'%W.pattern,re.M);imp=re.compile(r'^\.import\b.*%s'%W.pattern,re.M)
        if any(exp.search(t) for t in defs.values()):change|={f for f,t in text.items() if imp.search(t)}
        where=[]
        for f,t in defs.items():
            lines=t.split('\n');i=next(k for k,l in enumerate(lines) if l.startswith(old+':'))
            a=next((m.group(1) for l in lines[i+1:i+6] for m in [re.search(r';\s*([0-9A-F]{4})\b',l)] if m),None)
            where.append(('%X'%bank_of(f),a))
        change=sorted(change)
    else:sys.exit('%s: no label "%s:" in a bank file and no "%s = ..." in src/ram.inc'%(old,old,old))
    clash=[os.path.basename(f) for f in change if Wn.search(text[f])]   # labels are per file (bank) unless exported
    if clash:sys.exit('%s is already used in %s'%(new,' '.join(clash)))
    n=0
    for f in change:
        t,k=W.subn(new,text[f])
        if k:
            n+=k;print('%-14s %d'%(os.path.basename(f),k))
            if not o.dry_run:open(f,'w').write(t)
    lines=open(CSV).read().split('\n');hit=0;banks={b for b,_ in where}   # only changed rows are rewritten
    def row(r):
        import io;f=io.StringIO();csv.writer(f,lineterminator='').writerow(r);return f.getvalue()
    for i,l in enumerate(lines[1:],1):
        r=next(csv.reader([l]),[])
        if len(r)>=3 and r[2]==old and (r[0] in banks or r[0]=='*' or not o.bank or o.bank=='all'):
            r[2]=new;hit+=1
            if o.comment:r[3:]=[o.comment]
            lines[i]=row(r)
    if not hit:
        if lines and lines[-1]=='':lines.pop()
        for b,a in where:
            if a is None:print('warning: no address found for %s in bank %s; labels.csv not updated there'%(old,b));continue
            lines.append(row([b,a,new,o.comment or '']))
        lines.append('')
    if not o.dry_run:open(CSV,'w').write('\n'.join(lines))
    print('%s%s -> %s: %d uses in %d files; labels.csv %s'%('(dry run) ' if o.dry_run else '',old,new,n,len(change),
          '%d row(s) renamed'%hit if hit else 'added '+', '.join('%s:%s'%w for w in where)))

if __name__=='__main__':main()
