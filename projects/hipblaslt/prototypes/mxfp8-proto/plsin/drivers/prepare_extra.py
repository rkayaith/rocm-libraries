# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Screen output cache policies and wave priority on the PLSIN1 final parent."""
from pathlib import Path
import json,hashlib,re,difflib,sys
w=Path('/workspace');sys.path.insert(0,str(w/'patches'));import hazscan
sha=lambda p:hashlib.sha256(p.read_bytes()).hexdigest()
sh='8192_6144_25600';parent=w/f'kernels/{sh}-k_loop_unroll4.s';original=parent.read_text()
r=next(x for x in json.loads((w/'specs/manifest.json').read_text()) if x['shape']==sh);r['id']='plsin-extra';r['reference_labels']=[];r['variants']=r['variants'][:1]+[next(v for v in r['variants'] if v['label']=='k_loop_unroll4')];r['path_rows']=[q for q in r['path_rows'] if q['label'] in ['prod','k_loop_unroll4']]
lineage=[];audits=[]
def emit(label,t,description):
 p=w/f'kernels/{sh}-{label}.s';raw=p.with_name(p.stem+'-before-hazards.s');raw.write_text(t);initial=hazscan.scan(raw);fix=hazscan.fix(raw,p) if initial['sites'] else None
 if not fix:p.write_text(t)
 assert not hazscan.scan(p)['sites']
 diff=p.with_suffix('.diff');diff.write_text(''.join(difflib.unified_diff(original.splitlines(True),p.read_text().splitlines(True),fromfile=str(parent.relative_to(w)),tofile=str(p.relative_to(w)))))
 rec=dict(shape=sh,label=label,parent=str(parent.relative_to(w)),parent_sha256=sha(parent),output=str(p.relative_to(w)),output_sha256=sha(p),diff=str(diff.relative_to(w)),description=description,generator_commit='0dc576dd7fcbe34f99044e09748805557abd2e05',settings='PostLoopStoreInNll=1',config=f'specs/{sh}-lean-config.json')
 lineage.append(rec);audits.append(dict(label=label,initial=initial['counts'],padding=fix,remaining=0));r['variants'].append(dict(label=label,spec=f'{label}=plain:/workspace/{p.relative_to(w)}:3200:8196:block=256,info0=0,nosk=1',sha256=sha(p)));r['path_rows'].append(dict(label=label,description=description,produced_by='hand-patched assembly',kernel_path=str(p.relative_to(w))))
for label,flags in [('output_nt','nt'),('output_sc1','sc1'),('output_sc1nt','sc1 nt')]:
 ls=[];count=0
 for l in original.splitlines(True):
  if l.startswith('buffer_store') and 'sgprSrdD' in l:
   code,sep,comment=l.partition('//');code=re.sub(r'\b(?:sc0|sc1|nt)\b','',code);l=code.rstrip()+' '+flags+' '+sep+comment;count+=1
  ls.append(l)
 emit(label,''.join(ls),f'Output cache policy {flags}; alter only store flags in every PLSIN1 output path ({count} static stores)')
for level in [1,2]:
 a=original.index('label_LoopBeginL:');b=original.index('label_SkipMainloop:');ls=[];high=False
 for l in original[a:b].splitlines(True):
  if l.startswith('v_mfma_scale') and not high:ls.append(f's_setprio {level} // plsin: prioritize compute after memory issue\n');high=True
  if high and (l.startswith('/* partition=') or l.startswith('s_barrier')):ls.append('s_setprio 0 // plsin: reset at partition/barrier\n');high=False
  ls.append(l)
 ls.append('s_setprio 0 // plsin: restore priority at loop exit\n')
 # Branches can bypass a trailing reset: the shared exit restores priority too.
 emit('mfma_priority'+str(level),original[:a]+''.join(ls)+original[b:].replace('label_SkipMainloop:','label_SkipMainloop:\ns_setprio 0 // plsin: restore priority on all main-loop exits',1),f'Prioritize main-loop MFMA at level {level}; reset at memory/partition barriers and loop exits')
# The fused last K tile has no following LDS overwrite: previous NGLL availability barrier remains intact.
a=original.index('/* NLL_C1_FUSED start */');b=original.index('/* NLL_C1_FUSED end */',a);region=original[a:b];assert not re.search(r'^(?:buffer_load|ds_write)',region,re.M)
nb=sum(l.startswith('s_barrier') for l in region.splitlines());assert nb==3,nb
region=''.join(l for l in region.splitlines(True) if not l.startswith('s_barrier'))
emit('nll_barriers',original[:a]+region+original[b:],f'Remove {nb} LDS reuse barriers from fused final K tile; retain every LDS read completion wait and preceding NGLL availability barrier')
(w/'specs/extra-manifest.json').write_text(json.dumps([r],indent=2)+'\n');(w/'specs/extra-lineage.json').write_text(json.dumps(lineage,indent=2)+'\n');(w/'results/extra-static.json').write_text(json.dumps(audits,indent=2)+'\n');print('EXTRA_PREPARED',len(lineage))
