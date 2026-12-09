# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
from pathlib import Path
import json,hashlib,copy,difflib,subprocess as sp,sys,re
from project import through_lds,regschedule
W=Path(__file__).resolve().parents[1];B=W/"inputs"
sha=lambda p:hashlib.sha256(p.read_bytes()).hexdigest()
chains=[];audit=[];new=[]
def load(task,shape):
 P=B/task;res=json.loads((P/'results.json').read_text());rr=next(r for r in res['shapes'] if r['shape']==shape)
 fn='current-manifest.json' if task=='chainfix' else 'manifest.json'
 r=copy.deepcopy(next(r for r in json.loads((P/'specs'/fn).read_text()) if r['shape']==shape))
 desc={q['label']:q for q in rr['rows']};r['path_rows']=[q for q in r['path_rows'] if q['label'] in desc]
 labels={q['label'] for q in r['path_rows']};r['variants']=[v for v in r['variants'] if v['label'] in labels or v['label'] in ['lookahead_only','entry_only']]
 r['id']='sepopt-'+shape;r['source_commit']=res['kernel_commit'];r['source_task']=task;r['sustained_required']=shape=='8192_6144_25600';r['orders']=6 if r['sustained_required'] else 3
 for q in r['path_rows']:
  q['description']=desc[q['label']]['description'];q['produced_by']=desc[q['label']]['produced_by']
 for v in r['variants']:
  q=next((q for q in r['path_rows'] if q['label']==v['label']),None)
  rel=(q['kernel_path'] if v['label']=='prod' else v['spec'].split(':')[1].removeprefix('/workspace/'))
  src=P/rel;dst=W/'kernels'/f'{shape}-{v["label"]}{".disasm" if v["label"]=="prod" else ".s"}';shutil_copy(src,dst)
  v['sha256']=sha(dst)
  if q:q['kernel_path']=str(dst.relative_to(W))
  if v['label']!='prod':parts=v['spec'].split(':');parts[1]='/workspace/'+str(dst.relative_to(W));v['spec']=':'.join(parts)
  audit.append(dict(shape=shape,label=v['label'],source_task=task,source_commit=res['kernel_commit'],source_path=rel,source_sha256=sha(src),output_path=str(dst.relative_to(W))))
 r['final_source_sha256']=next(v['sha256'] for v in r['variants'] if v['label']==r['final']);chains.append(r);return r

def shutil_copy(src,dst):dst.parent.mkdir(parents=True,exist_ok=True);dst.write_bytes(src.read_bytes())
def source(r,label):return W/next(q for q in r['path_rows'] if q['label']==label)['kernel_path']
def put(r,label,text,before,template,desc,origin=None):
 p=W/'kernels'/f'{r["shape"]}-{label}.s';p.write_text(text);v=copy.deepcopy(next(v for v in r['variants'] if v['label']==template));parts=v['spec'].split(':');parts[0]=label+'='+parts[0].split('=')[1];parts[1]='/workspace/'+str(p.relative_to(W));v.update(label=label,spec=':'.join(parts),sha256=sha(p));r['variants'].append(v)
 i=next(i for i,q in enumerate(r['path_rows']) if q['label']==before);parent=r['path_rows'][i-1]['label'];q=dict(label=label,description=desc,produced_by='hand-patched assembly',kernel_path=str(p.relative_to(W)));r['path_rows'].insert(i,q)
 diff=p.with_suffix('.diff');diff.write_text(''.join(difflib.unified_diff(source(r,parent).read_text().splitlines(True),text.splitlines(True),fromfile=parent,tofile=label)))
 new.append(dict(shape=r['shape'],label=label,parent_label=parent,parent_sha256=sha(source(r,parent)),output_sha256=sha(p),path=str(p.relative_to(W)),diff=str(diff.relative_to(W)),origin=origin))

# Begin the six sustained large-shape orders as early as possible.
r=load('chainfix','8192_6144_25600');p=B/'plsin/kernels/8192_6144_25600-coalesced_lds_reuse.s'
put(r,'coalesced_lds_reuse',p.read_text(),'cross_tile_lds_prefetch','cross_tile_lds_prefetch','coalesced-lds-reuse: current-tile activation LDS reads precede overwrite; two reuse barriers become one, retaining the next-tile availability barrier',str(p))
next(q for q in r['path_rows'] if q['label']=='cross_tile_lds_prefetch')['description']='cross-tile-lds-prefetch: next-tile LDS read prefetch over the tile boundary; coalesced LDS reuse already present'
for m in [1152,1792]:
 r=load('chainfix',f'32_5120_{m}');p=B/'rb1b/kernels'/f'{m}-fixed_schedule_generic-port-hz.s'
 put(r,'k_loop_unroll_full',p.read_text(),'specialized_stock_reduce','specialized_stock_reduce','k-loop-unroll4 (full form): five split K tiles in straight-line bodies with exact waits; existing generic prologue and reduction epilogue retained',str(p))
 next(q for q in r['path_rows'] if q['label']=='specialized_stock_reduce')['description']='specialized-prologue: closed-form tile/split setup; five-tile straight-line body already present'
for m in [4096,8192]:
 r=load('split5998',f'32_1280_{m}');parent=source(r,'kernarg_loads').read_text();a=parent.index('/* ===== s5120 fast path: ')+len('/* ===== s5120 fast path: ');b=parent.index(' ===== */',a);opts=dict(x.split('=',1) for x in parent[a:b].split());opts.pop('du',None);opts.update(m=str(m),k='1280',pre='0',pa='0')
 tmp=W/'results'/f'{r["shape"]}-preload-seed.s';sp.run([sys.executable,str(W/'drivers/fast.py'),str(source(r,'tuned')),str(tmp),*[k+'='+v for k,v in opts.items()]],check=True)
 text=through_lds(regschedule(tmp.read_text(),ring_weights=True),m,32,1280)
 put(r,'specialized_preload_entry',text,'kernarg_loads','kernarg_loads','specialized-prologue (preload entry): re-emit closed-form guarded setup at the hardware kernel-argument preload entry; all weight loads remain after the argument wait')
 next(q for q in r['path_rows'] if q['label']=='kernarg_loads')['description']='kernarg-preload-loads: move the first three weight K tiles before the kernel-argument wait; preload-entry specialization already present'
 if m==4096:
  v=next(v for v in r['variants'] if v['label']=='lookahead_only');p=W/v['spec'].split(':')[1].removeprefix('/workspace/');q=dict(label='lookahead_only',description='prefetch-lookahead: three-tile register window with three early weight tiles and original entry order',produced_by='hand-patched assembly',kernel_path=str(p.relative_to(W)));i=next(i for i,q in enumerate(r['path_rows']) if q['label']=='entry_window');r['path_rows'].insert(i,q)
  next(q for q in r['path_rows'] if q['label']=='entry_window')['description']='entry-fill: two early weight tiles and final activation/weight entry order; three-tile register window already present'
 r.pop('entry_split_decision',None)
r=load('split5998','2048_5120_1152')
parent=source(r,'n2048b-original-chain_Pdtv');fallback=W/'results/lean-fallback.s';lean=W/'results/lean-branch.s'
sp.run([sys.executable,str(W/'drivers/patch_lean_fallback.py'),str(parent),str(fallback),'t128'],check=True)
sp.run([sys.executable,str(W/'drivers/patch_lean_branch.py'),str(fallback),str(lean)],check=True)
put(r,'lean_epilogue',lean.read_text(),'n2048b-original-chain_Px4','n2048b-original-chain_Px4','lean-epilogue: direct BF16 accumulator conversion and two 8-byte stores per lane/subtile; retain original guarded fallback and fused NLL eligibility')
next(q for q in r['path_rows'] if q['label']=='n2048b-original-chain_Px4')['description']='wide-output-store: pair two 16-row subtiles with lane swaps, six 16-byte stores per lane; lean conversion already present'
for r in chains:
 required={q['label'] for q in r['path_rows']};r['variants']=[v for v in r['variants'] if v['label'] in required]
 assert next(v['sha256'] for v in r['variants'] if v['label']==r['final'])==r['final_source_sha256']
(W/'specs/manifest.json').write_text(json.dumps(chains,indent=2)+'\n');(W/'specs/new-lineage.json').write_text(json.dumps(new,indent=2)+'\n');(W/'input-audit.json').write_text(json.dumps(audit,indent=2)+'\n')
print('PREPARED',[(r['shape'],len(r['path_rows'])) for r in chains])
