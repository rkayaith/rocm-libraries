from pathlib import Path
import json,re,hashlib,shutil,math
W=Path(__file__).resolve().parent; S=W.parent/'casefix'
families=[
(5,6,'Tile shape and work split','Applicable chain steps on the one-wave tuned tile'),
(5,17,'Load timing','Weight K tiles before the kernel-argument wait'),
(5,19,'Output stores and epilogue',"FlyDSL LDS-staged output store"),
(5,16,'Weight-load cache hints','Other weight-load cache policies'),
(6,17,'Tile shape and work split','Four waves on four SIMDs'),
(6,18,'Load timing','Weight K tiles 1–2 behind activation tile 0'),
(6,19,'Output stores and epilogue','FlyDSL LDS-staged whole-row output store'),
(6,20,'Weight-load cache hints','Other weight-load cache policies'),
(7,8,'Split-K reduction alternatives','Asymmetric splits with polling consumers'),
(7,15,'Split-K reduction alternatives','Idle-CU helper workgroups prefetch weight tiles into L2'),
(8,12,'Load timing','Activation lookahead 3, 4, 6 or 7 K tiles'),
(8,13,'Load timing','Weight lookahead 1 or 3 K tiles'),
(8,10,'Load timing',"FlyDSL weight-load order"),
(8,15,'Barriers per K tile','One barrier per two K tiles'),
(8,9,'XCD tile maps',"FlyDSL _xcd tile map on final structure"),
(8,17,'Output stores and epilogue','Drop nop padding or compute epilogue addresses in final K iteration'),
]
text=(S/'RESULTS.md').read_text(); sections=re.split(r'## .* Case Study\n',text)[1:]
manifest=json.loads((S/'specs/chain-manifest.json').read_text()); shapes={r['case']:r for r in manifest if r['M']!=8192}
for n in ['specs','patches','results','kernels/exact','drivers']: (W/n).mkdir(parents=True,exist_ok=True)
shutil.copytree(S/'patches',W/'patches',dirs_exist_ok=True,ignore=shutil.ignore_patterns('__pycache__'))
shutil.copytree(S/'asmlab',W/'asmlab',dirs_exist_ok=True,ignore=shutil.ignore_patterns('__pycache__','*.so','*.o'))
rows={};ff=[];missing=[];ledger=[]
for case,quote,group,tried in families:
 src=shapes[case]; lookup={v['label']:v for v in src['variants']}
 pattern=rf'- Quote {quote}: `([^`]+)` [0-9.]+ µs, paired Δ vs `([^`]+)`'
 pairs=list(dict.fromkeys(re.findall(pattern,sections[case])))
 assert pairs,(case,quote)
 f=dict(case=case,quote=quote,group=group,tried=tried,M=src['M'],N=src['N'],K=src['K'],pairs=pairs)
 if case==8 and quote==12:
  f['report_tried']=f['tried'];f['tried']='Activation lookahead 3, 4, 5 or 6 K tiles versus 7 (original Quote 12 pairing)';f['exception']='Report prose says 3/4/6/7 versus 5, but authoritative casefix Quote 12 pairs s23o/s24o/s25o/s26o against s27o. Exact original pairs retained without substitution.'
 if case==8 and quote==13:
  f['exception']='Quote 13 pairs P1/A7 s17f against P2/A5 s25f, changing activation lookahead as well as weight lookahead. P3/A5 s37f versus P2/A5 s25f isolates weight lookahead. Original pairs retained.'
 ff.append(f)
 row=rows.setdefault(case,{**src,'id':'investigated-'+src['shape'],'variants':[dict(label='prod',spec='prod=plain:prod:0:0',kind='shipped library')]})
 for pair in pairs:
  for label in pair:
   v=lookup[label].copy(); assert not v.get('not_remeasured'),v
   if any(t['label']==label for t in row['variants']):continue
   spec=v['spec']; code=spec.split('=',1)[1].split(':')[1]
   if code=='prod':row['variants'].append(v);continue
   p=Path(code.replace('/workspace',str(S)).replace('/prototypes',str(W.parents[1])))
   if not p.exists():missing.append(dict(family=f,label=label,path=str(p)));continue
   h=hashlib.sha256(p.read_bytes()).hexdigest(); assert h==v['sha256'],(p,h,v['sha256'])
   dest=W/'kernels/exact'/f'{src["shape"]}-{label}.s';shutil.copyfile(p,dest)
   v['original_spec']=spec;v['spec']=spec.replace(code,'/workspace/'+str(dest.relative_to(W)))
   # ABI reference captures are immutable historical data, transferred into own prototypes mount.
   row['variants'].append(v);ledger.append(dict(label=label,shape=src['shape'],source=str(p),original_spec=spec,sha256=h,file=str(dest.relative_to(W))))
for case,r in rows.items():
 r['slots']=max(r['slots'],math.ceil(400*2**20/(r['M']*r['K']+r['N']*r['K']+(r['M']+r['N'])*r['K']/32)))
 r['sustained_required']=False
# Prune incomplete family rows only when exact source truly absent; never swap in replacement kernels.
(W/'specs/families.json').write_text(json.dumps(ff,indent=2)+'\n')
(W/'specs/investigated-manifest.json').write_text(json.dumps(list(rows.values()),indent=2)+'\n')
(W/'specs/exact-source-ledger.json').write_text(json.dumps(ledger,indent=2)+'\n')
(W/'specs/missing.json').write_text(json.dumps(missing,indent=2)+'\n')
print('Families',len(ff),'variants',[(r['shape'],len(r['variants'])) for r in rows.values()],'missing',missing)
