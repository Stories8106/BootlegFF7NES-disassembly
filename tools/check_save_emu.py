"""Continue from a save file in tools/emu: check_save_emu.py FILE.sav"""
import sys;sys.path.append('tools')
import importlib.util as u
import save_format as S
sp=u.spec_from_file_location('nesemu','tools/emu/__main__.py');m=u.module_from_spec(sp);sp.loader.exec_module(m);n=m.NES()
d=bytearray(open(sys.argv[1],'rb').read())
for f in range(900):
    if f==30:
        for i,x in enumerate(d): n.wram[i]=x
    n.keys=32 if 250<=f<256 else 8 if 300<=f<306 else 0
    n.frame()
b,i=S.read(d,[S.valid(d,s) for s in range(3)].index(True))
bad=[f for f,(a,c,_) in S.FIELDS.items() if f not in('scratch','unused') and list(n.wram[a-0x6000:a-0x6000+c])!=S.get(b,f)]
print('fields that differ after Continue:',bad,'| map',n.ram[0x89]==i[5],'| copies valid',[S.valid(n.wram,s) for s in range(3)])
