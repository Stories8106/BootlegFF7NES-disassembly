"""check_names.py [keys...]   both Mail helmets (ids 11, 17) in a late-game save; walk the field menu with the given
keys (A B Sel St U D L R, each tapped then 40 frames) and screenshot after each step to out/names_N.png. FF7_ROM picks the ROM."""
import sys
sys.path.append('tools')
import late_game as L, save_format as S, check_sprites as C
K=dict(A=1,B=2,Sel=4,St=8,U=0x10,D=0x20,L=0x40,R=0x80)
sav=L.make(0x1A,0x80,0x90)
for s in range(3):
    body,info=S.read(sav,s);h=S.get(body,'helmets');h[10]=1;h[16]=1;S.put(body,'helmets',h);S.write(sav,s,body,info)
n=C.boot(sav)
for i,k in enumerate(sys.argv[1:]):
    n.keys=K[k]
    for _ in range(6): n.frame()
    n.keys=0
    for _ in range(40): n.frame()
    n.shot('out/names_%d.png'%i)
print('helmets owned',[i+1 for i,c in enumerate(n.wram[0xE0:0xE0+55]) if c])
