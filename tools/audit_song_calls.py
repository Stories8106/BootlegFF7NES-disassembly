"""audit_song_calls.py   every call into the sound driver's play-song entry (FC26 and its wrappers) with the value loaded just before"""
import sys
sys.path.append('tools')
from rom import DATA,BSZ
W={0:(0xFC26,0xF2AB),2:(0xFC26,0xE9F3),4:(0xFC26,0xF241),0xE:(0xFC26,0xDE05)}
for b in range(64):
    t=W.get(b,(0xFC26,));P=DATA[16+b*BSZ:16+(b+1)*BSZ]
    for i in range(3,len(P)-2):
        if P[i]==0x20 and (P[i+1]|P[i+2]<<8) in t and 0x8000+i not in (0xFC2D,):
            pre=P[i-5:i];v=('#%02X'%P[i-1]) if P[i-2]==0xA9 else 'A from: '+pre.hex(' ')
            print('%02X:%04X calls %04X  A=%s'%(b,0x8000+i,P[i+1]|P[i+2]<<8,v))
