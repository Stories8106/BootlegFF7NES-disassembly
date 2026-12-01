"""Pure-Python model of the bank 04 battle rules. Written from the disassembly; checked by check_battle.py."""
import os
FIXED="fixed" in os.environ.get("FF7_ROM","")                        # rules as changed by make_bugfix.py
class Rng:                                        # 04:8006  seed15 *= 899; result = seed*n >> 15
    def __init__(s,seed): s.s=seed&0xFFFF
    def __call__(s,n): s.s=s.s*899&0x7FFF; return s.s*n>>15
u16=lambda v:v&0xFFFF
def stat(base,lv): return u16(u16(base*lv//50+(lv>=100))+5)           # AE3A
def max_hp(base,lv): return u16(stat(base,lv)+lv+5)                   # C8F3
def vary(v,rng): return u16(v)*(rng(39)+0xD9)//255                    # D3C5
def core(lv,power,atk,dfn):                                           # shared by D14E, D977, DBD3, E2F5
    v=lv*2 if FIXED else lv*2&0xFF                                                       # ASL drops the top bit: level 128+ wraps
    v=v//5+2
    v=u16(v*u16(power))*u16(atk)
    if dfn: v//=dfn                                                   # 831E leaves the dividend alone if 0
    return u16(v//50+2)
def damage(lv,power,atk,dfn,elem,imm,weak,rng):                       # imm=(lo,hi) nibbles, weak = low nibble
    if rng(16)==0 or elem in imm: return 0                            # 1/16 miss
    v=core(lv,power,atk,dfn)
    if elem==weak: v=u16(v*2)
    v=u16(vary(v,rng))
    if rng(16)==0: v=u16(v*2)                                         # 1/16 critical
    return v
enemy_elem=lambda spell:(spell-FIXED)//9+2                                    # D9A7
def enemy_action(rng):                                                # C9CC: (command, roll)
    r=rng(100); k=0 if r>=45 else 1 if r>=30 else 2 if r>=15 else 3
    return int(k>0),k
def flee(level,avg,rng):                                              # DF11, random battles only
    d=level-avg
    if d>=0:
        c=min(100,50+5*d)
        return True if c==100 else c>=rng(100)
    return [50,50,50,45,40,35,30,30,30,30,30][min(10,-d)]>=rng(100)
def turn_order(sp):                                                   # CA51 selection sort, fastest first; sp = 9 speeds
    o=list(range(9))
    for i in range(8):
        k=i
        for j in range(i+1,9):
            if sp[o[j]]>sp[o[k]]: k=j
        o[i],o[k]=o[k],o[i]
    return o
AHEAD=[200,180,150,120,90,70,55,40,20,10,0]                      # E7DD, by party level lead (10+ = nothing)
BEHIND=[200,220,260,300,300,300,340,376,376,424,776]              # E7F3, by enemy level lead
def exp_total(pavg,eavg,ne,rng):                                  # E796: gil = total//5, each member total//party size
    d=pavg-eavg
    if d>=10: return 0
    return u16(vary(AHEAD[d] if d>=0 else BEHIND[min(10,-d)],rng))*ne
def level_up(l,v,need):                                           # E8C4
    while l<100 and v>=need(l): v-=need(l); l+=1
    return l,v
def rand_living(alive,rng):                                       # CA1D / E01E: random index, then next living; no roll if alone
    return 0 if len(alive)<2 else next_living(alive,rng(len(alive)))
def next_living(alive,k):                                         # D8DE / DE14
    while not alive[k]: k=k+1 if k+1<len(alive) else 0
    return k
def pick_spell(mv,rng):                                           # D852: no roll with 0-1 spells
    n=mv.index(0) if 0 in mv else 3
    return mv[rng(n)] if n>=2 else mv[0]
def override(m,area,lo,E,b4):                                     # FB40: replaces the enemies rolled by EDC2
    t=lambda a:b4[a-0x8000]; first=E[0]
    if m==0x2D: return [t(0xF927+((e&1)|(first&3)<<1|0x10)) for e in E]
    if m: return E
    if area in (0xAB,0xBA,0xBB,0xC9): v=t(0xFFB6+t(0xF8F1+(first&15))+5)
    elif 0x8B<=area<0x8F or lo==0x2C: v=t(0xFF84+(first&7))
    elif lo==0x29: v=t(0xFFB6+t(0xF8F1+(first&15)))
    else: return E
    y=v*2+(first&1)
    return [t(0xF927+(y^(i&1))) for i in reversed(range(len(E)))]
