"""dis.py <bank> <addr> [nbytes]   (hex bank 00-3F, hex addr, hex nbytes)"""
if __name__ != '__main__':
    # Name shadows stdlib 'dis' (argparse->inspect->dis): delegate on import.
    import sysconfig, os
    _p = os.path.join(sysconfig.get_path('stdlib'), 'dis.py')
    exec(compile(open(_p).read(), _p, 'exec'), globals())
else:
    import sys
    from rom import *; from instruction_set import *
    b,a=int(sys.argv[1],16),int(sys.argv[2],16); n=int(sys.argv[3],16) if len(sys.argv)>3 else 0x40
    buf=bank(b); end=min(a+n,0x10000)
    while a<end:
        l=label(b,a)
        if l: print('%s:  ; %s'%l)
        L,o,m,v=decode(buf,a-0x8000,a); t=label(b,v) if v is not None and m not in('imm',None) else None
        print('%02X:%04X  %-9s %s%s'%(b,a,buf[a-0x8000:a-0x8000+L].hex(' '),fmt(o,m,v),'  ; '+' '.join(t).strip() if t else ''))
        if o in('RTS','RTI','JMP'): print()
        a+=L
