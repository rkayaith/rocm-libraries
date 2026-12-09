# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Construct changed executable chains; all input bytes are frozen with their origins."""
from pathlib import Path
import json,hashlib,shutil,difflib,re,sys
W=Path(__file__).resolve().parents[1];R=W.parent
sha=lambda p:hashlib.sha256(p.read_bytes()).hexdigest()
for d in ['specs','kernels','inputs','results']:(W/d).mkdir(exist_ok=True)
changes=[];lineage=[];chains=[]
def load(name,manifest,shape):
 old=R/name;r=next(r for r in json.loads((old/'specs'/manifest).read_text()) if r['shape']==shape)
 result=next(r for r in json.loads((old/'results.json').read_text())['shapes'] if r['shape']==shape)
 desc={x['label']:x for x in result['rows']};out=dict(shape=shape,M=r['M'],N=r['N'],K=r['K'],id='chainfix-'+shape,slots=r['slots'],sustained_required=r.get('sustained_required',False),variants=[],path_rows=[],final=r['final'],tuned_label=r.get('tuned_label', next((v['label'] for v in r['variants'] if 'tuned' in v['label']),None)),source_commit=json.loads((old/'results.json').read_text())['kernel_commit'])
 for v in r['variants']:
  if v['label'] not in desc:continue
  q=desc[v['label']];label=v['label'];v=dict(v)
  if label=='prod':
   p=old/(q.get('kernel_path') or q.get('committed_kernel_path') or q['kernel_url'].split('/'+name+'/',1)[1]);dst=W/'kernels'/f'{shape}-prod.disasm';dst.write_bytes(p.read_bytes());v.update(spec='prod=plain:prod:0:0',sha256=sha(dst))
  else:
   p=old/v['spec'].split(':')[1].removeprefix('/workspace/');dst=W/'kernels'/f'{shape}-{label}.s';dst.write_bytes(p.read_bytes());v['spec']=v['spec'].replace('/workspace/'+str(p.relative_to(old)),'/workspace/'+str(dst.relative_to(W)));v['sha256']=sha(dst)
  frozen=W/'inputs'/dst.name;frozen.write_bytes(dst.read_bytes())
  out['variants'].append(v);out['path_rows'].append(dict(label=label,description=q['description'],produced_by=q['produced_by'],kernel_path=str(dst.relative_to(W))))
  lineage.append(dict(shape=shape,label=label,origin_commit=out['source_commit'],origin_path=str(p.relative_to(old)),origin_sha256=sha(p),frozen_path=str(frozen.relative_to(W))))
 return out

def drop(r,label,reason,child=None):
 assert any(v['label']==label for v in r['variants']),label
 r['variants']=[v for v in r['variants'] if v['label']!=label];r['path_rows']=[v for v in r['path_rows'] if v['label']!=label];changes.append(dict(shape=r['shape'],removed=label,folded_into=child,reason=reason))

def describe(r,label,text):next(q for q in r['path_rows'] if q['label']==label)['description']=text

def path(r,label):return W/next(q for q in r['path_rows'] if q['label']==label)['kernel_path']

large=load('plsin','final-manifest.json','8192_6144_25600')
drop(large,'coalesced_lds_reuse','Coalesced staging supplies the contiguous cross-tile LDS refill layout; keep the complete child and measure it directly from MFMA/LDS interleave.','cross_tile_lds_prefetch')
describe(large,'cross_tile_lds_prefetch','cross-tile-lds-prefetch: coalesced LDS staging and prefetch across the tile boundary in one step')
drop(large,'output_sc1nt_nll_barriers','One-off final-tile reuse barrier removal has no later dependent and its prior -0.709 us is below 5.703 us spread; restore the preceding sc1/nt store kernel.')
large['final']='output_sc1nt';chains.append(large)
for m in [1152,1792]:
 r=load('rb1b','manifest.json',f'32_5120_{m}');prefix='initm32' if m==1152 else 'inits1792'
 drop(r,'early_partial_only','Early partial writes are integral to the existing parallel peer reload: publishing before the arrival atomic makes every peer available to the last arriver. Keep the complete parallel child. ',prefix+'_early')
 describe(r,prefix+'_early','parallel-reload: publish partials before arrival and load all four peers together')
 drop(r,'fixed_schedule_generic','Fixed five-tile body exists only to enable closed-form setup; keep the specialized child.','specialized_stock_reduce')
 describe(r,'specialized_stock_reduce','specialized-prologue: fixed five-K-tile schedule with closed-form tile/split setup')
 if m==1152:
  drop(r,'padded_tile_map','Padding 36 row tiles to 40 supplies the XCD map used by device-scope partial communication. Keep the complete child, grid 160.','partial_store_scope')
  describe(r,'partial_store_scope','partial-store-scope: pad the XCD tile map to grid 160 and use plain partial stores with device-scope arrival')
  drop(r,'compact_lds','Packed LDS stages supply the 5-way split child, which uses four K tiles per split; keep the complete child.','s5_s5ds')
  describe(r,'s5_s5ds','five-way-split-k: compact LDS, four K tiles per split, five partials and grid 200')
 else:
  describe(r,'m1792_dtv4','preshuffle-to-registers: weights fetched directly into four register buffers')
  # Final store hint does not need packed LDS or padded mapping: apply only its partial-store nt flags to scale-preload.
  source=path(r,'scale_panels').read_text();final=path(r,'nt1792_p-alt');lines=source.splitlines(True);count=0
  for i,l in enumerate(lines):
   if l.startswith('buffer_store_dwordx4') and 's[56:59]' in l:
    code,sep,comment=l.partition('//');assert not re.search(r'\bnt\b',code);lines[i]=code.rstrip()+' nt '+sep+comment+('\n' if not sep else '');count+=1
  assert count==4,count;final.write_text(''.join(lines))
  drop(r,'compact_lds','Packed LDS only enabled the now-removed padded-grid mapping. The output hint changes four partial-store flags and needs neither. ')
  drop(r,'nt1792_final','56 row tiles already fill seven 8-tile groups; grid stays 224. Rebuild output hint on scale-preload, retaining its exact unpadded mapping and original LDS pitch. ')
  describe(r,'nt1792_p-alt','output-store-hint: non-temporal partial stores on the original unpadded grid and LDS pitch')
 chains.append(r)

for r in chains:
 prev=None
 for v,q in zip(r['variants'],r['path_rows']):
  p=W/q['kernel_path'];v['sha256']=sha(p)
  lr=next(x for x in lineage if x['shape']==r['shape'] and x['label']==v['label']);lr.update(output=q['kernel_path'],output_sha256=sha(p),generator_commit='0dc576dd7fcbe34f99044e09748805557abd2e05',settings='PostLoopStoreInNll=1; generated branch defaults')
  if prev:
   d=p.with_suffix('.diff');d.write_text(''.join(difflib.unified_diff(prev.read_text().splitlines(True),p.read_text().splitlines(True),fromfile=str(prev.relative_to(W)),tofile=str(p.relative_to(W)))));lr.update(parent=str(prev.relative_to(W)),parent_sha256=sha(prev),diff=str(d.relative_to(W)))
  prev=p
(W/'specs/manifest.json').write_text(json.dumps(chains,indent=2)+'\n');(W/'specs/lineage.json').write_text(json.dumps(lineage,indent=2)+'\n');(W/'specs/changes.json').write_text(json.dumps(changes,indent=2)+'\n')
(W/'specs/gpu6.json').write_text(json.dumps(chains[:1],indent=2)+'\n');(W/'specs/gpu0.json').write_text(json.dumps(chains[1:],indent=2)+'\n')
print('PREPARED',[(r['shape'],len(r['variants'])) for r in chains])
