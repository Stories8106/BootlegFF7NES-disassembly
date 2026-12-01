"""decode_battle.py [--out DIR]   bank 05 battle tables + bank 04 random-encounter tables -> TSV files in out/."""
import os,argparse
from rom import *
import decode_menu_text as M
B5,B4=bank(5),bank(4)
w5=lambda a:B5[a-0x8000]|B5[a-0x7FFF]<<8
P={n:w5(a) for n,a in dict(form=0x8002,stat=0x8006,exp=0x8008,equip=0x800A,weap=0x800C,wuse=0x800E,spell=0x8010,
   suse=0x8012,mexp=0x8014,mlvl=0x8016,moves=0x8018,drop=0x801A).items()}
def rec(t,i,n): a=P[t]-0x8000+i*n; return list(B5[a:a+n])
le=lambda r,k:r[k]|r[k+1]<<8
def names(g): return [M.text(q)[0].strip() for q in M.table(g)]
def stats(cid):                                   # cid 1-based: 1-7 party, 8-99 enemies
    r=rec('stat',cid-1,14); d={n:le(r,2*i) for i,n in enumerate(('hp','atk','dfn','mat','mdf','spd'))}
    d.update(imm=(r[12]&15,r[12]>>4),weak=(r[13]&15,r[13]>>4)); return d
def spell(i): r=rec('spell',i-1,5); return dict(power=le(r,0),maxpp=r[2],flags=r[3],growth=r[4])
def exp_next(l): r=rec('exp',l,4); return r[0]<<16|r[2]|r[3]<<8   # AD8D reads bytes 2,3,0; byte 1 unused
def moves(e): return rec('moves',(e-8)&255,4)        # 8-bit: ids 1-7 wrap to a block at F37F
def use_need(t,i,l): a=P[t]-0x8000+(i-1)*40+(l-1)*2; return B5[a]|B5[a+1]<<8
def mat_need(i,l): a=P['mexp']-0x8000+(i-1)*16+(l-1)*2; return B5[a]|B5[a+1]<<8
def drop(cat):                                       # F10B: (item ids, [(min level, how many ids are in the pool)])
    ids,th=w5(P['drop']+4*cat)-0x8000,w5(P['drop']+4*cat+2)-0x8000
    t=[(B5[th],B5[th+1])];k=th+2
    while B5[k]: t.append((B5[k],B5[k+1]));k+=2
    return list(B5[ids:ids+t[-1][1]]),t
HEAL=[B4[0x26F4+2*i]|B4[0x26F5+2*i]<<8 for i in range(4)]; ETHER=list(B4[0x393B:0x393E])
WRANGE=[(B4[0x6D12+2*i],B4[0x6D13+2*i]) for i in range(7)]   # weapon ids per character, end exclusive
def weapon(i): return rec('weap',i-1,4)
def level_range(m,area=0):
    a=0xEE93+m*2 if m else 0xEF3F+area*2
    return B4[a-0x8000],B4[a-0x7FFF]
def group_range(m): return (0x0C,5) if m==8 else (B4[0xF940-0x8000+m*2],B4[0xF941-0x8000+m*2])
def triplet(i):
    r=B4[0xF13F-0x8000+i*3:][:3]; return list(r[:r.index(0)] if 0 in r else r)
if __name__=='__main__':
    ap=argparse.ArgumentParser();ap.add_argument('--out',default=os.path.join(ROOT,'out'));o=ap.parse_args()
    N=names(10);S=names(7);W=names(5)
    def tsv(f,hdr,rows):
        rows=list(rows);open(os.path.join(o.out,f),'w').write('\n'.join('\t'.join(map(str,r)) for r in [hdr]+rows)+'\n');print(f,len(rows))
    nm=lambda L,i:L[i] if i<len(L) else '?'
    n=(P['exp']-P['stat'])//14
    tsv('battle_stats.tsv','id name hp atk def matk mdef spd immune_lo immune_hi weak_lo weak_hi moves'.split(),
      ([i,nm(N,i)]+[stats(i)[k] for k in('hp','atk','dfn','mat','mdf','spd')]+list(stats(i)['imm'])+list(stats(i)['weak'])+
       [','.join(nm(S,x) for x in moves(i)[1:] if x)] for i in range(1,n+1)))
    tsv('battle_spells.tsv','id name power maxpp flags growth'.split(),([i,nm(S,i)]+list(spell(i).values()) for i in range(1,64)))
    tsv('battle_weapons.tsv','id name power level growth b3'.split(),([i,nm(W,i)]+weapon(i) for i in range(1,101)))
    def fm(i):
        r=rec('form',i,12);return [i,r[0],' '.join(nm(N,x) for x in r[1:4] if x),' '.join('%s:%d'%(nm(N,e),l) for e,l in zip(r[4:8],r[8:12]) if e)]
    tsv('battle_formations.tsv','id layout party enemies'.split(),map(fm,range((P['stat']-P['form'])//12)))
    tsv('battle_exp.tsv','level next'.split(),([l,exp_next(l)] for l in range(101)))
    tsv('battle_random.tsv','map lo hi bad groups'.split(),([m,*level_range(m),int(level_range(m)[1]<level_range(m)[0]),
      '; '.join(','.join(nm(N,e) for e in triplet(g)) for g in range(group_range(m)[0],sum(group_range(m))))] for m in range(1,0x56)))
    tsv('battle_world.tsv','area lo hi bad'.split(),([a,*level_range(0,a),int(level_range(0,a)[1]<level_range(0,a)[0])] for a in range(256)))
    I=names(8);U=['heal','ether','revive','escape','max hp+','atk+','def+','matk+','mdef+','spd+']
    tsv('battle_items.tsv','id name type all amount'.split(),((lambda b:[i,nm(I,i),U[b>>4],b>>3&1,HEAL[b&7] if b>>4==0 else ETHER[b&7] if b>>4==1 else ''])(B4[0x371C+i]) for i in range(1,18)))
    rows=[]
    for c in range(4):
        ids,th=drop(c);G=names(c+1);a=0
        for lv,k in th: rows+=[[c+1,lv,i,nm(G,i)] for i in ids[a:k]];a=k
    tsv('battle_drops.tsv','text_group from_level id name'.split(),rows)
