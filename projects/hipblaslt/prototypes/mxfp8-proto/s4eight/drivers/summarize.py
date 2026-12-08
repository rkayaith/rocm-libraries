# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Build chainset summaries from accepted per-order medians, never subtract aggregate medians."""
from pathlib import Path
import json,statistics as st,hashlib,sys
w=Path(__file__).resolve().parents[1];commit=sys.argv[1];prefix=f'https://github.com/rkayaith/rocm-libraries/blob/{commit}/projects/hipblaslt/prototypes/mxfp8-proto/s4eight/'
sets=[]
for manifest in ['manifest.json','followup-valid-manifest.json','evidence-manifest.json','transport-manifest.json','overlap-manifest.json','quarter-manifest.json']:
 for r in json.loads((w/'specs'/manifest).read_text()):
  ds=[];files=[]
  for p in sorted((w/'results').glob(r['id']+'-long-r?.json')):
   gate=p.with_name(p.stem+'-gate.json');g=json.loads(gate.read_text());assert g['pass_'],(p,g)
   ds.append(json.loads(p.read_text()));files.append(str(p.relative_to(w)))
  assert len(ds) in (3,6),(r['id'],len(ds))
  spread=max(abs(d['timing']['sacL']['median_us']-d['timing']['sacR']['median_us']) for d in ds);assert len(ds)==6 or spread<=1
  
  for mode in ['tail','head','negative']:
   vd=json.loads((w/'results/validation'/f"{r['id']}-{mode}.json").read_text());assert vd.get('validation_pass'),(r['id'],mode)
  assert all(d['slot_check']['four_final']['rotation_MiB']>=400 for d in ds)
  labels=[v['label'] for v in r['variants']];rows=[];prior=None;desc={v['label']:v for v in r.get('path_rows',[])}
  for v in r['variants']:
   label=v['label'];times=[d['timing'][label]['median_us'] for d in ds];deltas=[d['timing'][label]['median_us']-d['timing']['flydsl']['median_us'] for d in ds];path=('kernels/default-'+r['shape']+'.disasm') if label=='prod' else v['spec'].split(':')[1].removeprefix('/workspace/')
   assert (w/path).exists(),path
   if v.get('sha256'):assert hashlib.sha256((w/path).read_bytes()).hexdigest()==v['sha256']
   prev=[d['timing'][label]['median_us']-d['timing'][prior]['median_us'] for d in ds] if prior else None
   
   if desc.get(label,{}).get('description')==label:desc[label]['description']={'quarter_lean':'Generated four-wave MT128×128×128 (lean)','quarter_alpha':'Alpha=1','quarter_partial':'Partial LDS waits','quarter_coalesced':'Coalesced LDS reuse'}.get(label,label)
   rows.append(dict(label=label,description=desc.get(label,{}).get('description',{'prod':'hipBLASLt default (`hipb_mm`)','w4x2_base':'Generated eight-wave 4×2 tile','w4x2_lean':'4×2 lean epilogue','w4x2_alpha':'4×2 alpha=1','four_final':'Retained four-wave final','eight_vgpr':'Eight-wave VGPR accumulators','four_full_unroll':'Fully unroll the K loop','four_b_register':'Stage B through registers','four_b_register_overlap':'Overlap B LDS writes with MFMA','four_dma_spread':'Spread B DMA issue','four_dma_early':'Earlier B DMA issue','four_single_buffer':'True single LDS buffer','quarter_lean':'Generated four-wave MT128×128×128 (lean)','quarter_alpha':'Alpha=1','quarter_partial':'Partial LDS waits','quarter_coalesced':'Coalesced LDS reuse'}.get(label,label)),produced_by='generated (TensileLite)' if label=='prod' or label.endswith('_base') or label=='eight_base' or label=='quarter_lean' else 'hand-patched assembly',median_us=st.median(times),absolute_range_us=[min(times),max(times)],paired_delta_vs_flydsl_us=st.median(deltas),paired_delta_range_vs_flydsl_us=[min(deltas),max(deltas)],paired_delta_spread_vs_flydsl_us=max(deltas)-min(deltas),paired_delta_vs_previous_us=st.median(prev) if prev else None,paired_delta_spread_vs_previous_us=max(prev)-min(prev) if prev else None,source=path,sha256=v.get('sha256'),kernel_url=prefix+path,launch_spec=v['spec'],sustained_power_w=st.median(t['power_w'] for d in ds for t in d['ptime'][label]),sustained_sclk_mhz=st.median(t['sclk_mhz'] for d in ds for t in d['ptime'][label])))
   prior=label
  sets.append(dict(id=r['id'],M=r['M'],N=r['N'],K=r['K'],orders=len(ds),source_manifest=prefix+'specs/'+manifest,accepted_run_urls=[prefix+p for p in files],rows=rows,requested_path=[v['label'] for v in r.get('path_rows',[])],flydsl_median_us=st.median(d['timing']['flydsl']['median_us'] for d in ds),flydsl_range_us=[min(d['timing']['flydsl']['median_us'] for d in ds),max(d['timing']['flydsl']['median_us'] for d in ds)],sacrificial_max_spread_us=spread,noise_max_paired_delta_spread_us=max(v['paired_delta_spread_vs_flydsl_us'] for v in rows),rotation_bytes=round(ds[0]['slot_check']['four_final']['rotation_MiB']*2**20),slots=r['slots'],validation_urls=[prefix+'results/validation/'+r['id']+'-'+mode+'.json' for mode in ['tail','head','negative']]))
main=[]
for setid in ['s4eight-quarter','s4eight-small']:
 r=next(r for r in sets if r['id']==setid);candidates=[v for v in r['rows'] if v['label']!='prod'];best=min(candidates,key=lambda v:v['paired_delta_vs_flydsl_us']);rows=[next(v for v in r['rows'] if v['label']=='prod')];baseline=next(v for v in r['rows'] if v['label']=='four_final');rows.append(baseline)
 if best['label']!='four_final':rows.append(best)
 ds=[json.loads((w/u.removeprefix(prefix)).read_text()) for u in r['accepted_run_urls']]
 prev=None
 for v in rows:
  v=v.copy()
  if prev:
   delta=[d['timing'][v['label']]['median_us']-d['timing'][prev]['median_us'] for d in ds];v['paired_delta_vs_previous_us']=st.median(delta);v['paired_delta_spread_vs_previous_us']=max(delta)-min(delta)
  else:v['paired_delta_vs_previous_us']=None;v['paired_delta_spread_vs_previous_us']=None
  prev=v['label']
  if 'outrows' not in locals():outrows=[]
  outrows.append(v)
 main.append(dict(M=r['M'],N=r['N'],K=r['K'],run_set=r['id'],rows=outrows,final_label=best['label'],tuned_label=None,flydsl_median_us=r['flydsl_median_us'],noise_max_paired_delta_spread_us=r['noise_max_paired_delta_spread_us']));del outrows
out=dict(status='DONE',format='chainset',kernel_commit=commit,physical_gpu=6,bdf='0000:e5:00.0',generator_revision='0dc576dd7fc',generator_branch='users/liu-yiqian/subtile-lsu-odd-wavetile',dimensions='hipBLASLt M=weight rows, N=tokens, K=reduction; PyTorch Y[N,M] = X[N,K] @ W[M,K].T',shapes=main,experiment_sets=sets,profile_summary_url=prefix+'results/profile-summary.json',trace_occupancy_url=prefix+'results/trace-occupancy.json',exception='Measured explanation of remaining gap; counter SDK exposes only three SQ wait classes; detailed reasons use one-CU ATT. Nominal generated single-buffer variants rejected and never timed.')
(w/'results.json').write_text(json.dumps(out,indent=2)+'\n');print([(s['M'],s['N'],s['K'],s['final_label']) for s in main])
