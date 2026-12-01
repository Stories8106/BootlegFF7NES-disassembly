"""make_reference.py -> docs/ITEM_REFERENCE.txt   every item, weapon, armor, materia and spell, read from the ROM (tables) plus hand-written places"""
import re,os,textwrap
import decode_battle as T, decode_shops as S, decode_objects as O
from rom import bank,ROOT
b0,b4=bank(0),bank(4);L=[];W=74
def say(s=''): L.append(s)
def para(s,ind=0): L.extend(textwrap.wrap(s,W,initial_indent=' '*ind,subsequent_indent=' '*ind))
def head(s): say();say();say(s);say('-'*len(s));say()
def clean(s): return re.sub(r'^(\{[0-9A-F]{2,4}\}|[{|}~])','',s).strip()
def fix(s): return s.replace('{87}',' Materia').strip()
IT=[fix(x) for x in T.names(8)];DS=[re.sub(r' +',' ',x.replace('toall','to all').replace('theAnc','the Anc').replace('__','').strip()) for x in T.names(9)]
CH=['Cloud','Barret','Tifa','Aeris','Red XIII','Cait Sith','Cid'];EL=['Fire','Water','Bolt','Wind','Earth','Light','Ice'];CL=['Plate','Mail','Leather','Cloth']
PLACE={0x04:'Mako Reactor (first mission)',0x0C:'Inside the plate (second mission)',0x10:'Sector 5, between church and slums',0x11:'Sector 5 slums',0x17:'Sewer under Wall Market',0x31:'Road below Junon',0x34:'Costa del Sol',0x47:'Icicle Inn'}
chests=[(r[7],m,b0[0x60D7+r[7]]) for m,p in enumerate(O.maps()) for r in (O.recs(p) if p else []) if r[0]&15==15];chests.sort()
START={1:10,10:5,8:5}
assert all(b4 is not None for _ in (0,))
NG=[b0[0x54F8+8*c:][:8] for c in range(7)]
say('FF7 Demake V1.40 - item, equipment, materia and spell reference')
say('='*len(L[0]));say()
para('Made from the game\'s own data. Names are spelled the way the game spells them. Section 9 lists the things that look like mistakes.')
head('1. HOW THINGS ARE FOUND')
para('Shops: every town sells the same stock. Selling pays a tenth of the buying price.');say()
para('Chests: there are only 15 (section 4).');say()
para('Drops: winning a battle has a 15% chance of a drop. Which enemy you fought doesn\'t matter. Over all won battles that works out to:')
say('    Item       8%     any of the 17 items, all equally likely')
say('    Weapon     4%     next unowned weapon for a random party member,')
say('                      if their level is high enough; otherwise nothing')
say('    Equipment  3%     random slot, then any piece whose drop level is')
say('                      at or below the party\'s average level')
para('(The bugfix patch corrects that average. In the original game it is often wrong.)')
head('2. ITEMS')
para('Columns: buying price, selling price. A dash means no shop sells it.');say()
for i in range(1,18):
    src=['drops']
    if i in S.ITEMS: src=['shops']+src
    k=[c for c,m,it in chests if it==i]
    if k: src.append('chest%s %s'%('s' if len(k)>1 else '',', '.join(map(str,k))))
    if i in START: src.append('start with %d'%START[i])
    say('%-11s %5s %4d  %s'%(IT[i],S.item_price(i) if i in S.ITEMS else '-',S.item_price(i,1),DS[i]));say(' '*24+'From: '+', '.join(src))
say();para('Smoke works in random battles only. Hero Drink adds 250 max HP at first; only 5 of it is permanent. The five "+" items add 1 for good, up to 200.')
head('3. KEY ITEMS')
KEY={18:('Wall Market: 300 gil (note)',''),19:('Chocobo Farm: 2000 gil',''),20:('Corel Prison: from Dyne',''),21:('Gold Saucer; again in Temple',''),22:('Story only (note below)',''),23:('Bone Village: 100 gil per dig',''),
24:('Shinra Tower: guard battle',''),25:('Shinra Tower: from an employee',''),26:('Shinra Tower: from the mayor',''),27:('Shinra Tower: from the mayor',''),28:('Shinra Tower: hidden switch',''),29:('Shinra Tower: Hojo\'s assistant',''),30:('Icicle Inn: from Andy',''),31:('Icicle Inn','')}
for i in range(18,32): say('%-15s %-29s %s'%(IT[i],DS[i],KEY[i][0]))
say();para('Battery: the bugfix patch charges 100 gil. Black Materia: you get it and lose it again within the same scene, so it never shows up in your key items. KeyStone: you hand over the first one, then get it back from Tseng. If you have less gil than the Battery costs, the game takes what you have and still gives you one.')
head('4. CHESTS')
for c,m,it in chests: say('%3d  %-36s %s'%(c,PLACE[m],IT[it]))
head('5. SHOPS')
TOWN=[('Sector 7 slums','items, equipment, weapon and spell upgrades'),('Sector 5 slums','the same, plus an inn'),('Wall Market','items, inn, weapon upgrades'),('Shinra Tower','items, weapon and spell upgrades'),('Kalm','everything, inn'),('Junon','everything, inn'),('Costa del Sol','everything, inn'),('Gongaga','everything, inn'),('Cosmo Canyon','items, inn'),('Nibelheim','everything, inn'),('Rocket Town','everything, inn'),('Icicle Inn','everything, inn')]
for a,b in TOWN: say('%-16s %s'%(a,b))
say();para('"Everything" is items, equipment and weapons, weapon upgrades and spell upgrades. Upgrades are free but need enough uses (sections 6 and 8). Every inn costs 100 gil.')
head('6. WEAPONS')
need=[T.use_need('wuse',1,l) for l in range(1,21)]
para('Power is shown at weapon level 1 and level 20 (the highest). "Drop" is the character level needed to find it. Weapons you can\'t buy have a dash.')
para('To upgrade from level 1 you need %d uses, then 5 more each time (%d for the last step, level 19 to 20).'%(need[0],need[18]));say()
for c,(a,z) in enumerate(T.WRANGE):
    say('%s  (armor: %s)'%(CH[c],', '.join(CL[k] for k in range(4) if T.rec('stat',c,14)[13]>>(7-k)&1)))
    say('  %-10s %5s %6s %6s %6s %5s'%('','Lv 1','Lv 20','Buy','Sell','Drop'))
    for i in range(a,z):
        p,l,g,_=T.weapon(i);say('  %-10s %5d %6d %6s %6d %5d%s'%(clean(T.names(5)[i]),p,min(255,p+19*g),S.equip_price(4,i) if i in S.STOCK[4] else '-',S.equip_price(4,i,1),l,'   starting weapon' if i==NG[c][5] else ''))
    say()
para('Without the bugfix patch, 11 of these wrap around to a tiny power at level 15 to 19 (see the patch changelog).')
head('7. EQUIPMENT')
para('Bonuses as the Equip screen shows them: HP, Strength, Vitality, Intelligence, Spirit, Agility. "Drop" is the party level it starts dropping at.');say()
B5=T.B5;EQ=[T.w5(T.P['equip']+2*k) for k in range(4)]
for c,n in enumerate(('Helmets','Armor','Arm guards','Accessories')):
    ids,th=T.drop(c);lv={};a=0
    for q,k in th:
        for i in ids[a:k]: lv[i]=q
        a=k
    N=T.names(c+1)
    for k in range(4):
        rows=[(i,B5[EQ[c]-0x8000+7*(i-1):][:7]) for i in range(1,len(N)) if B5[EQ[c]-0x8000+7*(i-1)+6]==k]
        if not rows: continue
        say('%s: %s'%(n,CL[k] if c<3 else 'anyone (Cloth)'));say('  %-9s %4s%4s%4s%4s%4s%4s %7s %6s %5s'%('','HP','Str','Vit','Int','Spr','Agl','Buy','Sell','Drop'))
        for i,r in rows: say('  %-9s %4d%4d%4d%4d%4d%4d %7s %6d %5d'%((clean(N[i]),)+tuple(r[:6])+(S.equip_price(c,i) if i in S.STOCK[c] else '-',S.equip_price(c,i,1),lv[i])))
        say()
head('8. MATERIA AND SPELLS')
para('There are seven materia, one per element. Each character joins with one:')
for c in range(7): say('    %-10s %-6s level %d'%(CH[c],EL[NG[c][6]-1],NG[c][7]))
say();mn=[T.mat_need(1,l) for l in range(1,9)]
para('Each cast gives a materia 1 point. Points needed for levels 2 to 9: %s. Each level teaches the next spell in its list.'%', '.join(map(str,mn)));say()
para('Spell levels go up to 20: %d uses each, then a free upgrade in a shop. Each level adds %d power.'%(T.use_need('suse',1,1),T.spell(1)['growth']));say()
para('"Attack" is the power figure used in the damage formula; "Heal" is the HP restored. "MP" is how many times a spell can be cast; each spell has its own.');say()
SN=T.names(7)
for m in range(7):
    say('%s'%EL[m]);say('  %-3s %-8s %-7s %-12s %6s %7s %4s'%('Lv','Spell','Kind','Target','Lv 1','Lv 20','MP'))
    for k in range(9):
        i=m*9+k+1;s=T.spell(i);al=s['flags']&1;h=s['flags']&2
        say('  %-3d %-8s %-7s %-12s %6d %7d %4d'%(k+1,clean(SN[i]),'Heal' if h else 'Attack',('all allies' if h else 'all enemies') if al else ('one ally' if h else 'one enemy'),s['power'],s['power']+19*s['growth'],s['maxpp']))
    say()
head('9. THINGS THAT LOOK LIKE MISTAKES')
Q=[('The Sector 5 slums chest says the wrong item','Chest 7 says "Got HiPotion." but gives a Low-Mega. (Seen in the emulator.) Fixed in the patch.'),
('Old item names in chest messages','Hi-Potion is called "MdPotion" (chests 4, 8, 12) and Hero Drink is called "HP+" (chest 15). Fixed in the patch.'),
('Hairpin has the wrong icon','Red XIII\'s Hairpin shows a scrap of another symbol instead of his weapon icon. (Seen in the emulator.) Fixed in the patch.'),
('Cure3 isn\'t one spell','Water and Wind\'s Cure3 heals 1500 and can be cast 5 times. Light\'s Cure3 heals 750 and can be cast 7 times, and its Cure4 is the same as the other Cure3. Cure2 also costs less in Light (10 MP instead of 7).'.replace('Cure2 also costs less in Light (10 MP instead of 7)','Light\'s Cure2 can be cast 10 times, Water and Wind\'s only 7')+' The patch renames Water and Wind\'s to Cure4.'),
('Arcane gives nothing','The Cloth helmet with the highest drop level (80) adds 0 to everything. Every other helmet adds something. (Seen in the emulator.) The patch makes it the best Cloth helmet: Vit 12, Int 15, Spr 15, Agl 12.'),
('Most rare equipment is weak','The pieces no shop sells nearly all share one low set of numbers per slot and class, so a drop at level 80 is often weaker than the best shop piece. This could be deliberate filler, so the patch leaves it.'),
('Battery price','The seller says 100G for one, then the game takes 300 and Cloud says "I\'ll take them". Only one is needed. The patch charges 100 and says "it".'),
('Typo','Hero Drink\'s description says "Temporarilly". Fixed in the patch.'),
('Two helmets called Blaze, two accessories called Flame','The Mail helmets are different: the drop at level 50 adds 12/14/14/12, the shop one 5/7/7/5. The patch renames the drop Ember. The two Flame accessories have the same bonuses and differ only in sell price and drop level, so they keep their names.'),
('X-Potion and X-Mega sell for less than the weaker Hi versions','20 and 50 gil, against 25 and 75. The patch makes them 50 and 100.')]
for k,(a,b) in enumerate(Q,1): para('%d. %s'%(k,a));para(b,3);say()
while L[-1]=='': L.pop()
if __name__=='__main__':
    bad=[l for l in L if len(l)>76]
    assert not bad,bad[:3]
    os.makedirs(os.path.join(ROOT,'docs'),exist_ok=True);open(os.path.join(ROOT,'docs/ITEM_REFERENCE.txt'),'w').write('\n'.join(L)+'\n');print(len(L),'lines')
