from pathlib import Path
import json,re,copy,hashlib,subprocess
W=Path(__file__).resolve().parents[1]; B=W.parent; C=B/'casefix'; P=B.parent
read=lambda p:json.loads(p.read_text())
families=[
(1,18,'Tile shape and work split','Five-way split K with the last-arrival reduction (instead of data-flag exchange)',None),
(2,10,'Tile shape and work split','MT64x64 instead of MT64x48 after xcd-grouping',None),
(3,19,'Tile shape and work split','Stream-K spreading the 198 tiles over all 256 CUs',None),
(4,4,'Tile shape and work split','Five-way split K (280 workgroups)',None),
(1,7,'Split-K reduction alternatives','Plain partial stores on the generic split-K path',['initm128_plainpartials']),
(1,10,'Split-K reduction alternatives','Distributed reduction with a counter barrier',None),
(1,16,'Split-K reduction alternatives','One workgroup-level arrival counter instead of per-wave signals',None),
(1,19,'Split-K reduction alternatives','A designated reducer workgroup polling the counter',None),
(0,8,'AIHPBLAS-5999-compact-scales early in the chain','Compact scales at the preshuffle step',['initm32_pc']),
(1,8,'AIHPBLAS-5999-compact-scales early in the chain','Compact scales at the preshuffle step',None),
(2,4,'AIHPBLAS-5999-compact-scales early in the chain','Compact scales at the preshuffle step (split-K chain)',['initm512_pc']),
(4,3,'AIHPBLAS-5999-compact-scales early in the chain','Compact scales at the preshuffle step',None),
(2,4,'preshuffle-to-registers on a split-K tile','Preshuffled weights straight to registers on the MT128x64x128 3-way split-K tile',['initm512_dtv']),
(2,28,'Load timing','Four-stage activation ring on the generated K loop',None),
(2,36,'Load timing','Weights 4–6 K tiles ahead instead of 3',None),
(2,37,'Load timing','Filling only part of the 10-stage ring before the loop, catching up inside it',None),
(2,33,'Load timing','Activation and scale loads issued earlier at entry',None),
(2,35,'Load timing','load-spread at 5–8 ring stages',None),
(2,11,'Load timing','Second weight tile moved after the activation fill',['exp_rotgap_a6_2242cb','exp_rotgap_a7_2242cb','exp_rotgap_a8_2242cb']),
(1,3,'Output stores and epilogue','Non-temporal output stores with plain partials (at the wide-output-store row)',None),
(1,14,'Output stores and epilogue','Further epilogue changes near the end of the chain',['m128c_wd','exp_m128c_a1_f5781f','exp_m128c_ed_f5781f','exp_m128c_of_f5781f','exp_m128c_pp_f5781f','exp_m128c_pp3_f5781f']),
(1,22,'Weight-load cache hints','Weight loads without the non-temporal hint',None),
]
chains=read(C/'specs/chain-manifest.json'); vm={r['case']:{v['label']:v for v in r['variants']} for r in chains}
quotes={};ci=None
for ln in (C/'RESULTS.md').read_text().splitlines():
 m=re.match(r'## M=(\d+) N=(\d+) K=(\d+) Case Study',ln)
 if m:ci=next(r['case'] for r in chains if (r['M'],r['N'],r['K'])==tuple(map(int,m.groups())))
 m=re.match(r'- Quote (\d+): `([^`]+)` .*paired Δ vs `([^`]+)`',ln)
 if m:quotes.setdefault((ci,int(m[1])),[]).append((m[2],m[3]))
rows={};fs=[];missing=[];ledger={}
repo=W/'repo';assert subprocess.check_output(['git','-C',str(repo),'rev-parse','--show-toplevel'],text=True).strip()==str(repo)
parent=subprocess.check_output(['git','-C',str(repo),'rev-parse','HEAD'],text=True).strip()
for idx,(ci,qi,section,tried,only) in enumerate(families):
 pairs=[p for p in quotes[ci,qi] if only is None or p[0] in only]
 assert pairs
 shape=next(r for r in chains if r['case']==ci)
 f=dict(id=f'family{idx+1:02}',case=ci,quote=qi,section=section,tried=tried,M=shape['M'],N=shape['N'],K=shape['K'],pairs=[],missing=[])
 for a,b in pairs:
  for n in [a,b]:
   if n in ledger:continue
   v=copy.deepcopy(vm[ci][n]);code=v['spec'].split(':')[1]
   if code=='prod':ledger[n]=v;continue
   src=P/code.removeprefix('/prototypes/') if code.startswith('/prototypes/') else C/code.removeprefix('/workspace/')
   if src.exists():data=src.read_bytes()
   else:
    candidates=list((repo/'projects/hipblaslt/prototypes/mxfp8-proto').glob('**/'+src.name))+list((repo/'projects/hipblaslt/prototypes/mxfp8-proto').glob('**/'+v['sha256']+'.s'))
    candidates=[p for p in candidates if hashlib.sha256(p.read_bytes()).hexdigest()==v['sha256']]
    if not candidates:missing.append(dict(family=f['id'],label=n,source=str(src),sha256=v['sha256']));continue
    data=candidates[0].read_bytes()
   h=hashlib.sha256(data).hexdigest();assert h==v['sha256'],(n,h,v['sha256'])
   dest=W/'kernels'/f'{h[:16]}-{src.name}';dest.write_bytes(data)
   v['source_parent_commit']=parent;v['source_diff']='none; exact frozen casefix bytes';v['frozen_spec']=v['spec'];v['kernel_path']=str(dest.relative_to(W))
   v['spec']=v['spec'].replace(code,'/workspace/'+str(dest.relative_to(W))).replace('cap=results/cap/','cap=/workspace/results/cap/')
   ledger[n]=v
  if a in ledger and b in ledger:f['pairs'].append([a,b])
  else:f['missing'].append([a,b])
 if f['pairs']:
  r=rows.setdefault(ci,copy.deepcopy({k:shape[k] for k in ['M','N','K','shape','slots']}));r['id']='invretime-'+shape['shape'];r.setdefault('variants',[])
  for n in sum(f['pairs'],[]):
   if not any(v['label']==n for v in r['variants']):r['variants'].append(ledger[n])
 fs.append(f)
for r in rows.values():r['variants'].insert(0,dict(label='prod',spec='prod=plain:prod:0:0',kind='shipped library'))
for name,data in [('manifest',list(rows.values())),('families',fs),('missing',missing),('source-ledger',ledger)]:
 (W/'specs'/f'{name}.json').write_text(json.dumps(data,indent=2)+'\n')
print('families',len(fs),'shapes',[(r['shape'],len(r['variants'])) for r in rows.values()],'kernels',len(ledger),'missing',missing)
