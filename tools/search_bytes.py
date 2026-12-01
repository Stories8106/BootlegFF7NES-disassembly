"""search_bytes.py <hex, ?? wildcard> [--context N] [--bank B]"""
import sys,re,argparse
from rom import *
p=argparse.ArgumentParser(); p.add_argument('hex',nargs='+'); p.add_argument('--context',type=int,default=8); p.add_argument('--bank'); a=p.parse_args()
h=''.join(a.hex).replace(' ',''); pat=b''.join(b'.' if h[i:i+2]=='??' else re.escape(bytes.fromhex(h[i:i+2])) for i in range(0,len(h),2))
for m in re.finditer(b'(?=('+pat+b'))',PRG,re.S):
    b,x=loc(m.start())
    if a.bank and int(a.bank,16)!=b: continue
    s=m.start(); print('%02X:%04X  %s [%s] %s'%(b,x,PRG[max(0,s-a.context):s].hex(),PRG[s:s+len(h)//2].hex(),PRG[s+len(h)//2:s+len(h)//2+a.context].hex()))
