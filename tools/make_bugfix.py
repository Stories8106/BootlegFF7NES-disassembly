"""make_bugfix.py   rom/ff7_demake.nes -> rom/ff7_demake_fixed.nes + patches/ff7_demake_fixes.ips
Every edit states the bytes it expects to replace, so a different ROM revision is refused."""
import os,sys,subprocess
from rom import DATA,ROOT,BSZ
d=bytearray(DATA)
def put(b,a,old,new):
    o=16+b*BSZ+a-0x8000;old=bytes.fromhex(old);new=bytes.fromhex(new)
    assert len(old)==len(new),(hex(a),len(old),len(new)); assert DATA[o:o+len(old)]==old,('unexpected bytes',b,hex(a),DATA[o:o+len(old)].hex(' '))
    d[o:o+len(new)]=new
# Helper code goes into 04:E9BB, a level-up routine whose result the game already discards (its store is NOPed out).
LV,SP,MT,WP=0xE9BC,0xE9C9,0xE9D3,0xE9D9                 # helper addresses
le=lambda a:'%02x%02x'%(a&255,a>>8)
o=16+4*BSZ+0xE9BB-0x8000;dead=DATA[o:o+42].hex()
code='60'+'0a8d0004a9002a8d0104a90060'+'ad246f38e9018d000460'+'ee2b6f4c7cdd'+'9002a9ff8d256f60'
put(4,0xE9BB,dead,code+'ea'*(42-len(code)//2))
# 1. level*2 keeps its 9th bit (enemies at level 128+)
for a in(0xD186,0xD9EE,0xDC0F,0xE360): put(4,a,'0a8d0004a9008d0104','20'+le(LV)+'ea'*6)
# 2. enemy spell element = (spell-1)/9 + 2; party spell element = materia + 1 (1 is physical)
put(4,0xD9A1,'ad246f8d0004','20'+le(SP)+'eaeaea')
put(4,0xE311,'207cdd','20'+le(MT))
# 3. weapon power stops at 255 instead of wrapping (battle, menu, menu level-up)
put(4,0x9DC7,'ad256f186d276f8d256f88d0f3','ad256f186d276f20'+le(WP)+'88d0f6')
put(0xE,0xE600,'00'*8,'9002a9ff8d256f60')
put(0xE,0x9554,'ad256f186d276f8d256f88d0f3','ad256f186d276f2000e688d0f6')
put(0xE,0xDADC,'8d256f','2000e6')
# 4. Phoenix uses the revived character's own max HP
put(4,0xE52F,'eaeaeaeaea2090ffeaea','aec06fbd3c60aa2093ff')
# 5. equipment drop tier averages the party, not the first <enemy count> members
put(4,0xEB61,'4f6f','3b60');put(4,0xEB66,'4f6f','3b60')
# 6. spells 50 and 52 start at their max PP (04:E9E6 and 02:97BD; 00:946D already has 7 and 5)
for b,t in((4,0xE9E6),(2,0x97BD)): put(b,t+49,'0a','07');put(b,t+51,'07','05')
# 7. world areas with min/max swapped, and 67's nibble-swapped 07 -> 70
for a in(0x17,0x27,0x37): put(4,0xEF3F+a*2,'aa7a','7aaa')
put(4,0xEF3F+0x67*2,'7007','7070')
# 8. event 17 gets its FF back: the code over it moves up one byte, ending LDA / CMP #1 / RTS (carry = nonzero) to fit
put(0,0xD0AC,'a489c0229010c0269013c029f00fc02ff00bc053b007b90fe2f0023860','ffa489c0229010c0269012c029f00ec02ff00ac053b006b90fe2c90160')
put(0,0xE200,'4cacd0','4cadd0')
# 9. script CD gets its FF back: the op 04 handler moves up one byte, into the spare 00 at BFA7
put(0,0xBF93,'a5a8c9a7d00ba5a7c908d005a9162026fc4c538a00','ffa5a8c9a7d00ba5a7c908d005a9162026fc4c538a')
put(0,0x8921,'93bf','94bf')
# 10. the ending shows the 9 messages that exist, not 12
put(0,0xCC4A,'290da50c','290da509')
# 11. battle scratch moves from 7000-7007 (inside save copy 1) to unused 7FE0-7FE7
for a,op,n in((0xF000,'8d',0),(0xF003,'8e',1),(0xF01D,'8d',7),(0xF038,'8d',6),(0xF04D,'8d',4),(0xF052,'8d',5),(0xF055,'8d',3),(0xF064,'ad',4),(0xF06A,'ad',5),(0xF07D,'ad',3),(0xF083,'8d',3),
 (0xF086,'cd',6),(0xF09A,'ad',5),(0xF0A0,'8d',5),(0xF0A7,'ee',4),(0xF0C3,'ae',7),(0xF0CA,'ad',0),(0xF0CD,'ae',1),(0xF128,'8d',0),(0xF12B,'8e',1),(0xF12E,'8c',2),(0xF145,'8d',5),(0xF159,'ad',5),
 (0xF16C,'ad',5),(0xF172,'8d',5),(0xF196,'ad',0),(0xF199,'ae',1),(0xF19C,'ac',2)): put(9,a,op+'%02x70'%n,op+'e%x7f'%n)
for b,a,op in((4,0xFF98,'8d'),(4,0xFFA7,'6d'),(0xE,0xFF95,'8d'),(0xE,0xFFA4,'6d')): put(b,a,op+'0070',op+'e07f')
# 12. Continue loads the animated tiles of every map from bank 1, as doors do (0F holds dialogue text)
put(0,0xF573,'a90f','a901')
# 13, 14 (changelog). chest messages name the item the chest gives (set 14 in 0D; two strings go into unused '0' padding, their pointers follow)
H=lambda t:t.encode().hex()
put(0xD,0xFB66,H('Got HiPotion.'),H('Got Low-Mega.'))
put(0xD,0xF9E9,'30'*15,H('Got Hi-Potion.')+'0a');put(0xD,0xF393,'30'*16,H('Got Hero Drink.')+'0a')
for i in(84,88,92): put(0xD,0xF078+2*i,'41fb','e9f9')
put(0xD,0xF078+2*95,'93fb','93f3')
# 15. Hairpin gets Red XIII's weapon icon; 16. spelling in Hero Drink's description
put(6,0x94AB,'94','84')
put(6,0xA42B,H('Temporarilly '),H('Temporarily  '))
# 17. Water and Wind's Cure3 (1500 HP, 5 casts) is Light's Cure4
for a in(0x9730,0x97D5): put(6,a+2,H('Cure3'),H('Cure4'))
# 18. helmet 31 Arcane: 12/15/15/12, just above Spark; the other three level 80 helmets lead their class (user's choice)
put(5,0xCA0C,'00000000000003','00000c0f0f0c03')
# 19. the Battery costs the 100 gil the seller asks for (both purchase scripts), and Cloud buys one
put(0,0xB602,'2c01','6400');put(2,0xB89D,'2c01','6400')
put(0xF,0xC1D2,H("@1All right,I'll takethem.")+'0a',H("@1All right,I'll takeit.")+'0a0a0a')
# 20. the drop-only Mail helmet 11 (12/14/14/12) shared the name Blaze with shop helmet 17 (5/7/7/5); now Ember (user's choice)
put(6,0x83FA,H('Blaze'),H('Ember'))
# 21. X-Potion and X-Mega sold for less than Hi-Potion and Hi-Mega: now 50 and 100 (user's choice)
put(0xE,0x9DAD,'14','32');put(0xE,0x9DB0,'32','64')
# 22. sound: vibrato that dips below (or rises above) a note at the 64-note boundary used the wrong half of the period
# table (C#7 with vibrato went silent ~3 frames in 8). New note-index helper in free bank-3 space (FF45-FF7F is all 00,
# nothing points there): index = 6FE0 + (6E54 & 3F) + d, d = (A - 6E54) = -1/0/+1 from the vibrato carry; below 00 holds 00.
put(3,0xFF50,'00'*27,'38fd546e48bd546e293f187de06fa868f0083002c860881001c860')
put(3,0xAB2D,'202cff','2050ff');put(3,0xAC53,'202cff','2050ff')
# 23. world map edges: near the left/top edge the camera scroll has wrapped, so the player's map position (screen + scroll)
# reads +4096 in x / +3840 in y while actors (parked vehicles) keep plain positions: op 10 (talk/board) and op 01 never
# match there, so a vehicle left within 8 cells of those edges can't be boarded again. PlayerXIs9E / PlayerYIsA0 (and the
# bank 2 copies) now wrap the player's high byte first: x & 0F, y - 0F when >= 0F. Other maps are far smaller, so they
# never see a high byte that large. Helpers: 00:FF97 ('0' padding after event 66, then 00 fill) and 02:FF70 (00 fill).
HX='651929 0fc59f60'.replace(' ','');HY=lambda c:'651bc90f9002e90fc5%s60'%c
put(0,0xFF97,'30'*9+'00'*9,HX+HY('a1'));put(0,0x8EF7,'ad05036519c59f','ad05032097ffea');put(0,0x8F12,'ad0703651bc5a1','ad0703209effea')
put(2,0xFF70,'00'*18,HX+HY('a1'));put(2,0x9247,'ad05036519c59f','ad05032070ffea');put(2,0x9262,'ad0703651bc5a1','ad07032077ffea')
# 24. sound: a song's start clears the envelope slots 6EB3/6EB6,x (pulse 1, pulse 2, noise) to 0000; the pulse slots get a
# pointer from their first INSTR, the noise slot only from a drum note (AAF1), yet EnvelopeStep and ChannelVolume run on
# them anyway, so they read zero page ($01/$02 for the noise at every song start and loop; $0F for pulse 1 all through
# song 1): main-program temporaries, different from moment to moment. A null slot now reads 16 zero bytes instead
# (DDC0, inside the 151 unused 00 bytes after song 5, DD48-DDDE, nothing points there): no envelope, volume 0, which is
# what those temporaries gave nearly always. Helper at DD48 loads the slot pointer into C7/C8 or the zero table.
ZT=0xDDC0
put(3,0xDD48,'00'*22,'bdb66ef00885c8bdb36e85c760a9%02x85c8a9%02x85c760'%(ZT>>8,ZT&255))
put(3,0xA942,'bdb36e85c7bdb66e85c8','2048dd4c4ca9'+'eaeaeaea')
put(3,0xAA1B,'bdb36e85c7bdb66e85c8','2048dd4c25aa'+'eaeaeaea')
# 25. Bone Village: after a failed dig the foreman asks again (script E8); its second answer ran CLEAR_FLAG D2 / SET_FLAG D1,
# leaving D1 set and D2 clear, where neither the dig (EC, needs D2) nor E8 (needs D1 clear) runs again: the Lunar Harp is
# lost. E5's same answer and E6 (the first answer) set both; now this one does too.
put(0,0xC769,'07d2','06d2')
if __name__=='__main__':
    src=os.path.join(ROOT,'rom/ff7_demake.nes');out=os.path.join(ROOT,'rom/ff7_demake_fixed.nes');ips=os.path.join(ROOT,'patches/ff7_demake_fixes.ips')
    os.makedirs(os.path.dirname(ips),exist_ok=True);open(out,'wb').write(d)
    subprocess.run([sys.executable,os.path.join(ROOT,'../../tools/mkips.py'),src,out,ips],check=True)
    print(sum(a!=b for a,b in zip(DATA,d)),'bytes changed,',os.path.getsize(ips),'byte patch')
