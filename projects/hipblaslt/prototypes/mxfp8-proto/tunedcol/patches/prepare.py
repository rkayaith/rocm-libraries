# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Inventory exact-shape searches and bind read-only prior assets. Never copy inputs."""
import json, hashlib, re
from pathlib import Path
W=Path(__file__).resolve().parents[1];R=W.parent
rows=json.loads((R/'retime48b/specs/manifest.json').read_text())
fixed={r['shape']:r for r in json.loads((R/'r512fix/specs/hazard-finals.json').read_text())}
fixedhash={r['shape']:r['fixed_sha256'] for r in json.loads((R/'r512fix/results/hazard-final-summary.json').read_text())}
nt={r['shape']:r for r in json.loads((R/'nt2048/specs/finals.json').read_text())}
choices={}
def add(m,n,k,name,study,spec,revision):choices[f'{n}_{k}_{m}']=dict(tuned_name=name,tuned_study=study,tuned_spec='tuned='+spec,tuned_revision=revision,tuned_status='searched')
for m,n,code,grid,mt1,du,block in [(1152,32,'m32-du512/base.s',36,32,512,64),(1152,128,'reference/develop-tuned128.s',144,32,512,64),(1152,512,'reference/develop-tuned512.s',288,64,256,128)]:
 add(m,n,5120,f'MT32x{mt1}x{du} PGR2','round7/remeasure; report tuned-kernels',f'plain:/prototypes/round7/remeasure/kernels/{code}:{grid}:0x40010001:block={block},sk={m}/{n}/5120/32/{mt1}/{du}/1','ae3ce5dcf036731065ebb82fe25132bd26aeedd6')
add(1152,2048,5120,'MT128x96x256 PGR2','round6/n2048; round8/n2048b','plain:prod:0:0:cap=/prototypes/round7/n2048b/results/cap/f128du256','4bde1b48ce15ee30d800eac296811e8284071923')
add(4096,32,1280,'MT32x32x256 PGR2 NTA4','round7/s4096','plain:/prototypes/round7/s4096/k/d256p2n4.s:128:0x40010001:block=64,sk=4096/32/1280/32/32/256/1','e05930492f03fb7a8be41227ded98d2dc5f4adfb')
add(4096,128,1280,'MT32x64x256 PGR2 NTA4','round8/m4096n128','plain:/prototypes/round7/m4096n128/k/w2t64.s:256:0:block=128,sk=4096/128/1280/32/64/256/1','d60860a2fa4422f5a78beff0522371ba31eae4a1')
add(5120,32,2048,'MT32x32x512 PGR2 NTA4','round8/s5120','plain:prod:0:0:cap=/prototypes/round7/s5120/results/cap/t512n4p2','52959fb03bd9b25db2dd50f356833dbbbe72fdda')
add(25600,32,6144,'MT128x32x256 PGR2','round7/s25600; round8/s25600b','plain:/prototypes/round7/s25600b/k/gen-pgr2.s:200:0:asis=1','08de8c9b5d8fcaac7a572d864dfedbbc99f9c022')
add(25600,512,6144,'MT256x256x128 PGR2 WGM8','round8/l512','plain:/prototypes/round7/l512/kernels/sweep-MT256x256x128_MI16x16x1_MIWT8_8_PGR2_PLR0_WG32_8_1.s:200:0x2008:info0=1','dc59581e984eda6648e65e580cc0531503c75c3b')
add(1152,1,5120,'shipped VALU BM1 TN1 LANES_K16 (sel2)','round8/skinny shipped-alternative search','plain:/prototypes/round7/skinny/kernels/sk/sel2.s:288:0:asis=1,asisgrid=1,block=64,p32=92/288','e20e1a01de21200e6f926f13deddd8243dcd2d6c')
choices['1_5120_1152']['tuned_status']='shipped alternative searched'
for sh,study in [('128_6144_25600','l128'),('16384_2048_5120','big16k'),('8192_1280_8192','big8k')]:
 choices[sh]=dict(tuned_name='production default (best in recorded search)',tuned_study='round8/'+study,tuned_spec='tuned=plain:prod:0:0',tuned_revision='e20e1a01de21200e6f926f13deddd8243dcd2d6c',tuned_status='default best')
def assetpath(s):return R.parent/s.removeprefix('/prototypes/')
def identify(spec,sh):
 parts=spec.split('=',1)[1].split(':');code=parts[1]
 extras=dict(x.split('=',1) for x in parts[4].split(',')) if len(parts)>4 else {}
 if code=='prod':
  cap=assetpath(extras.get('cap',f'/prototypes/round7/retime48b/results/cap/hipbmm-{sh}'))
  meta=json.loads(next((cap/'caps').glob('*/meta.json')).read_text());co=list((cap/'co').glob('*.co'))
  return dict(file=str(cap),sha256=hashlib.sha256(co[0].read_bytes()).hexdigest(),name=meta['name'],capture_meta_sha256=hashlib.sha256(next((cap/'caps').glob('*/meta.json')).read_bytes()).hexdigest())
 p=assetpath(code);s=p.read_text();return dict(file=code,sha256=hashlib.sha256(p.read_bytes()).hexdigest(),name=re.search(r'^\.globl\s+(\S+)',s,re.M).group(1))
selected=[]
for i,r in enumerate(rows):
 sh=r['shape'];r.update(choices.get(sh,dict(tuned_status='not searched',tuned_name='not searched',tuned_study='no recorded exact-shape TensileLite search',tuned_spec=None)))
 if sh not in choices:continue
 r['ours_spec']=r['ours_spec'].replace(r['assembly'],f"/prototypes/round7/retime48b/{r['assembly']}")
 if sh in nt and sh in ['2048_5120_1152','512_2048_5120','512_1280_8192']:
  n=nt[sh];r['ours_spec']=n['selected_spec'].replace(n['source'],f"/prototypes/round7/nt2048/{n['source']}");r['assembly_sha256']=n['sha256'];r['source']='nt2048';r['source_revision']='ca601f2f6d0'
 if sh in fixed:
  f=fixed[sh];r['ours_spec']=f['spec'].split('=',1)[1].replace('kernels/hazard-finals/', '/prototypes/round7/r512fix/kernels/hazard-finals/');r['ours_spec']='ours='+r['ours_spec'];r['source']='r512fix';r['assembly_sha256']=fixedhash[sh]
 r['tuned_asset']=identify(r['tuned_spec'],sh);r['final_asset']=identify(r['ours_spec'],sh)
 assert r['final_asset']['sha256']==r['assembly_sha256'],(sh,r['final_asset'],r['assembly_sha256'])
 r['gpu']=[4,5,6][len(selected)%3];r['bus']={4:'88',5:'98',6:'e8'}[r['gpu']]
 selected.append(r)
(W/'specs').mkdir(exist_ok=True)
(W/'specs/manifest.json').write_text(json.dumps(selected,indent=2)+'\n')
(W/'specs/inventory.json').write_text(json.dumps(rows,indent=2)+'\n')
print('Selected',len(selected),'of',len(rows))
for r in selected:print(r['M'],r['N'],r['K'],r['tuned_name'],r['tuned_asset']['file'],r['tuned_asset']['sha256'])
