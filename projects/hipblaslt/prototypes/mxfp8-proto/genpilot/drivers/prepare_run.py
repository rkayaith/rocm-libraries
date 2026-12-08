from pathlib import Path
import json,hashlib,difflib,copy
W=Path('/workspace');row=json.loads((W/'specs/reference-manifest.json').read_text());opts=json.loads((W/'results/generation.json').read_text());sha=lambda p:hashlib.sha256(p.read_bytes()).hexdigest();r=copy.deepcopy(row);r.update(id='genpilot-32_1280_4096',variants=[],path_rows=[]);lineage=[];prev=None
for i,(q,v) in enumerate(zip(row['path_rows'],row['variants'])):
 n=v['label'];vv=copy.deepcopy(v);qq=copy.deepcopy(q)
 if n=='prod':r['variants'].append(vv);continue
 p=W/'kernels'/f'{n}.s';assert p.exists();vv['spec']=vv['spec'].replace('/workspace/kernels/32_1280_4096-'+n+'.s','/workspace/kernels/'+n+'.s');vv['sha256']=sha(p);qq.update(produced_by='generated with cumulative GenHack flags' if i>1 else 'branch generation (all flags off)',kernel_path=str(p.relative_to(W)))
 r['variants'].append(vv);r['path_rows'].append(qq)
 d=p.with_suffix('.diff');d.write_text(''.join(difflib.unified_diff(prev.read_text().splitlines(True),p.read_text().splitlines(True),fromfile=str(prev.relative_to(W)),tofile=str(p.relative_to(W)))) if prev else '')
 lineage.append(dict(label=n,source_sha256=sha(p),parent=str(prev.relative_to(W)) if prev else None,parent_sha256=sha(prev) if prev else None,diff=str(d.relative_to(W)),flags=[] if n=='tuned' else next(x['cumulative_flags'] for x in opts if x['label']==n)));prev=p
# All assembly rows are included in the same paired set, using the exact rb4 source bytes.
for q,v in zip(row['path_rows'][1:],row['variants'][1:]):
 n=v['label'];p=W/'reference'/f'32_1280_4096-{n}.s';assert sha(p)==v['sha256'],n
 vv=copy.deepcopy(v);vv.update(label='asm_'+n,spec=v['spec'].replace(n+'=', 'asm_'+n+'=',1).replace('/workspace/kernels/','/workspace/reference/'));r['variants'].append(vv)
(W/'specs/manifest.json').write_text(json.dumps([r],indent=2)+'\n');(W/'specs/lineage.json').write_text(json.dumps(lineage,indent=2)+'\n');print('PREPARED_PAIRED',len(r['variants']))
