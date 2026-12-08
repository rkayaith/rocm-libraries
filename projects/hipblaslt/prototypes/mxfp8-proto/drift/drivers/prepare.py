# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
from pathlib import Path
import json,shutil,hashlib,difflib
W=Path(__file__).resolve().parents[1];B=W.parent;G=B/'branchgen'
for p in ['patches','asmlab']:
 shutil.copytree(B/'mi355prep'/p,W/p,dirs_exist_ok=True,ignore=shutil.ignore_patterns('__pycache__','*.so','*.o'))
for n in ['full-ci-file-manifest.json','full-ci-download-checksums.json','python-packages.json','aiter-source-reference.json','aiter-source-reference-hashes.json']:
 shutil.copy(B/'mi355prep/specs'/n,W/'specs'/n)
for n in ['install_environment.py','audit_source.py']:
 shutil.copy(B/'mi355prep/drivers'/n,W/'drivers'/n)
d=json.loads((G/'results.json').read_text()); bd={r['id']:r for r in json.loads((G/'results/branch-defaults/generation.json').read_text())}; shapes=[]; rejected=[]
for s in d['shapes']:
 task=s['task']; ms=json.loads((B/task/('specs/manifest.json' if task in ['mi355prep','s4large2'] else 'specs/chain-manifest.json')).read_text()); sr=next(r for r in ms if (r['M'],r['N'],r['K'])==(s['M'],s['N'],s['K']));z={k:sr[k] for k in ['shape','M','N','K','slots']};z['id']='drift-'+sr['shape'];z['variants']=[dict(label='prod',spec='prod=plain:prod:0:0',kind='shipped library')];z['rows']=[]
 for r in s['rows']:
  if not r.get('generated'):continue
  g=r['generation']; ident=r['id'];orig=next(v for v in sr['variants'] if v['label']==r['label']); label='timed_'+r['label'];parts=orig['spec'].split('=',1)[1].split(':');src=G/r['timed_source'];dst=W/'kernels/timed'/src.name;dst.parent.mkdir(parents=True,exist_ok=True);shutil.copy(src,dst)
  if parts[1]=='prod':
   if len(parts)>4 and 'cap=' in parts[4]:
    parts[4]=parts[4].replace('cap=/prototypes/','cap=/frozen-prototypes/')
   else:parts+=['cap=/frozen-'+task+'/hipbmm-'+sr['shape']]
  else:parts[1]='/workspace/'+str(dst.relative_to(W));parts=[p.replace('cap=/prototypes/','cap=/frozen-prototypes/') for p in parts]
  v=dict(label=label,spec=label+'='+':'.join(parts),kind='original timed generated kernel',sha256=hashlib.sha256(dst.read_bytes()).hexdigest(),source=str(dst.relative_to(W)))
  z['variants'].append(v);row=dict(id=ident,label=r['label'],description=r.get('description'),timed_label=label,timed_source=v['source'],timed_sha256=v['sha256'],original_kernel_url=r['timed_kernel_url'],generator_revision=d['generator_revision'],original_source_spec=orig['spec'])
  if not g.get('valid'):
   row['blocked']=g.get('reject_reason') or 'generator rejected exact configuration';rejected.append(dict(shape=sr['shape'],**row));z['rows'].append(row);continue
  for mode,gen in [('branch_default',bd[ident]),('plsin0',g)]:
   gen=gen if (G/gen['branch_source']).exists() else g
   src=G/gen['branch_source'];dst=W/'kernels'/mode/ident/'kernel.s';dst.parent.mkdir(parents=True,exist_ok=True);shutil.copy(src,dst);shutil.copy(G/gen['branch_state'],dst.with_name('state.json'));shutil.copy(G/gen['exact_config'],dst.with_name('config.json'))
   diff=''.join(difflib.unified_diff((G/r['timed_source']).read_text().splitlines(True),src.read_text().splitlines(True),fromfile=r['timed_source'],tofile=gen['branch_source']));dst.with_name('parent.diff').write_text(diff)
   ps=list(parts);ps[1]='/workspace/'+str(dst.relative_to(W));lab=mode+'_'+r['label']
   # Preserve captured launch arguments when swapping capture-backed code objects.
   if orig['spec'].split('=',1)[1].split(':')[1]=='prod':
    ps[2:4]=['0','0']; ps[4]=(ps[4]+',asis=1') if len(ps)>4 else 'asis=1'
   z['variants'].append(dict(label=lab,spec=lab+'='+':'.join(ps),kind='generated (TensileLite)',sha256=hashlib.sha256(dst.read_bytes()).hexdigest(),source=str(dst.relative_to(W)),parent_sha256=row['timed_sha256'],diff=str(dst.with_name('parent.diff').relative_to(W))))
   row[mode+'_label']=lab;row[mode+'_source']=str(dst.relative_to(W));row[mode+'_sha256']=hashlib.sha256(dst.read_bytes()).hexdigest()
  z['rows'].append(row)
 shapes.append(z)
shapes.sort(key=lambda s:(s['N']>=8192,s['M']*s['N']*s['K']))
(W/'specs/manifest.json').write_text(json.dumps(shapes,indent=2)+'\n');(W/'specs/rejected.json').write_text(json.dumps(rejected,indent=2)+'\n')
print(len(shapes),'shapes',sum(len(s['rows']) for s in shapes),'rows',len(rejected),'rejected')
