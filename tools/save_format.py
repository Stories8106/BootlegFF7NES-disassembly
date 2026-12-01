"""FF7 Demake save format.  save_format.py FILE.sav [--slot 1-3] [--set field=value ... --out NEW.sav]
Battery RAM 8 KB = 6000-7FFF. Three identical copies (Save writes all; Continue uses the first valid one)."""
import sys,argparse
A=[(0x6500,0x7000,0x7F00,0x7F30),(0x7300,0x7600,0x7F10,0x7F40),(0x7900,0x7C00,0x7F20,0x7F50)]   # 6000-62FF, 6300-64FF+0300 page, 16 info bytes, signature
NAMES='Cloud Barret Tifa Aeris RedXIII CaitSith Cid'.split()
# name: (first address, element count, meaning); per-character arrays are indexed by character id 0-6
FIELDS={'flags':(0x6000,32,'256 story flags, 1-based bits (00:D100)'),'stage_counter':(0x6020,1,'scene step counter used by map code'),'script_counter':(0x6021,1,'scene counter used by script ops 2F-31 and 3D'),
'vehicle':(0x6022,1,'travel mode; 1 pauses the encounter countdown, other values not identified'),'vehicle_pos':(0x6023,9,'3 x (facing,x tile,y tile) parked vehicles'),'encounter_steps':(0x602C,1,'steps until a random battle'),'encounter_armed':(0x602D,1,'FF = counter set'),
'gil':(0x602E,3,'24-bit'),'chests':(0x6031,10,'item pickups taken, 1-based bits (00:D14E)'),'party_count':(0x603B,1,''),'party':(0x603C,7,'character ids, first party_count are active'),
'level':(0x6043,7,''),'hp_lo':(0x604A,7,''),'hp_hi':(0x6051,7,''),'helmet':(0x6058,7,''),'armor':(0x605F,7,''),'arm':(0x6066,7,''),'accessory':(0x606D,7,''),'weapon':(0x6074,7,''),'materia':(0x607B,7,''),
'exp_lo':(0x6082,7,''),'exp_mid':(0x6089,7,''),'exp_hi':(0x6090,7,''),'bonus_hp':(0x6097,7,'+5 max HP each'),'bonus_attack':(0x609E,7,'permanent, max 200'),'bonus_defense':(0x60A5,7,'permanent, max 200'),'bonus_magic_attack':(0x60AC,7,'permanent, max 200'),'bonus_magic_defense':(0x60B3,7,'permanent, max 200'),'bonus_speed':(0x60BA,7,'permanent, max 200'),
'maxhp_lo':(0x60C1,7,''),'maxhp_hi':(0x60C8,7,''),'items':(0x60CF,17,'count of item id 1-17, max 99'),'helmets':(0x60E0,55,'counts by id'),'armors':(0x6117,128,'counts'),'arms':(0x6197,105,'counts'),'accessories':(0x6200,58,'counts'),
'key_items':(0x623A,2,'14 bits = item ids 12-1F (op 1B)'),'weapons':(0x623C,100,'by id: level 1-20, bit 7 = owned but not equipped, 0 = not owned'),'weapon_use_lo':(0x62A0,100,''),'weapon_use_hi':(0x6304,100,''),
'materia_level':(0x6368,7,''),'materia_exp_lo':(0x636F,7,''),'materia_exp_hi':(0x6376,7,''),'spell_level':(0x637D,63,''),'spell_use_lo':(0x63BC,63,''),'spell_use_hi':(0x63FB,63,''),'spell_pp':(0x643A,63,'uses left'),
'scratch':(0x6479,64,'menu attribute buffer, not game state'),'unused':(0x64B9,71,'no code reference found')}
INFO=['return_map','return_screen','return_scroll_x','return_scroll_y','return_ctrl','map','screen','scroll_x','scroll_y','ppuctrl','map_bank','map_bank2','door_mode']
def o(a): return a-0x6000
def checksum(d,s):
    a,b,i,_=A[s];t=0;c=0
    for x in list(d[o(a):o(a)+768])+list(d[o(b):o(b)+768]): t=t+x+c;c=t>>8;t&=255
    for x in d[o(i):o(i)+16]: t=(t+x+c)&255;c=0            # CPY #10 clears carry every pass, after the first add
    return t
def valid(d,s): q=o(A[s][3]);return d[q]==checksum(d,s) and bytes(d[q+1:q+5])==bytes((0xAA,0x55,0xA5,0x5A))
def read(d,s):
    a,b,i,_=A[s];return bytearray(d[o(a):o(a)+768])+bytearray(d[o(b):o(b)+768]),bytearray(d[o(i):o(i)+16])   # 6000-64FF + 0300 page, info
def write(d,s,body,info):
    a,b,i,q=A[s];d[o(a):o(a)+768]=body[:768];d[o(b):o(b)+768]=body[768:];d[o(i):o(i)+16]=info
    d[o(q):o(q)+5]=bytes((checksum(d,s),0xAA,0x55,0xA5,0x5A))
def get(body,f): a,n,_=FIELDS[f];return list(body[o(a):o(a)+n])
def put(body,f,v,k=None):
    a,n,_=FIELDS[f];v=[v] if isinstance(v,int) else v
    if f=='gil' and len(v)==1: v=[v[0]&255,v[0]>>8&255,v[0]>>16]
    if k is not None: body[o(a)+k]=v[0]
    else: assert len(v)<=n;body[o(a):o(a)+len(v)]=bytes(v)
if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('file');p.add_argument('--slot',type=int);p.add_argument('--set',nargs='*',default=[]);p.add_argument('--out');z=p.parse_args()
    d=bytearray(open(z.file,'rb').read());assert len(d)==8192,len(d);ok=[valid(d,s) for s in range(3)];print('copies valid:',ok)
    s=z.slot-1 if z.slot else ok.index(True) if True in ok else sys.exit('no valid copy');body,info=read(d,s)
    for f,(a,n,c) in FIELDS.items():
        if f in('scratch','unused'): continue
        v=get(body,f);print('%04X %-16s %s'%(a,f,v if n<20 else {k+1:x for k,x in enumerate(v) if x}))
    for n,x in zip(INFO,info): print('info %-16s %02X'%(n,x))
    if z.set:                                     # name=5  name[2]=5  name=1,2,3
        for e in z.set:
            f,v=e.split('=');k=int(f[f.index('[')+1:-1]) if '[' in f else None;put(body,f.split('[')[0],[int(x,0) for x in v.split(',')],k)
        for q in range(3): write(d,q,body,info)
        open(z.out,'wb').write(d);print('wrote',z.out)
