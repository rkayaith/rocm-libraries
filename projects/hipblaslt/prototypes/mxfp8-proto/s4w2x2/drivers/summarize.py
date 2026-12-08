# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Summarize accepted paired orders; never use unmatched or incomplete timing sets."""
from pathlib import Path
import json,statistics as st,sys
W=Path(__file__).resolve().parents[1]
ref=sys.argv[1] if len(sys.argv)>1 else 'rkayaith/mxfp8-proto'
url='https://github.com/rkayaith/rocm-libraries/blob/'+ref+'/projects/hipblaslt/prototypes/mxfp8-proto/s4w2x2/'
def sets(tag,phase):
 ds=[];fs=[]
 for p in sorted((W/'results').glob(f'{tag}-{phase}-r[1-6].json')):
  gp=p.with_name(p.stem+'-gate.json')
  if not gp.exists() or not json.loads(gp.read_text()).get('pass_'):continue
  d=json.loads(p.read_text());ds.append(d);fs.append(str(p.relative_to(W)))
 need=6 if any(abs(d['timing']['sacL']['median_us']-d['timing']['sacR']['median_us'])>1 for d in ds) else 3
 if len(ds)<need:return [],[]
 return ds,fs

def source(v,shape):
 p=v['spec'].split('=',1)[1].split(':')[1]
 if p=='prod':return 'kernels/default/'+shape+'.disasm'
 if p.startswith('/workspace/'):return p[len('/workspace/'):]
 if p.startswith('/prototypes/'):return 'transfer/prototypes/'+p[len('/prototypes/'):]
 raise ValueError(p)
def summarize(r,ds,fs):
 assert len(ds)>=3, r['id']
 for d in ds:
  assert d['slots']==r['slots']
  assert all(d['flydsl_binding'].values())
  assert all(x['ok'] and x['deterministic'] and x.get('repeat',x.get('repeats',20))==20 and x['stress_launches']==300 and x['stress_mismatches']==0 for x in d['check'].values())
  assert all(x['rotation_MiB']>=400 and all(x['distinct_'+k+'_ptrs']==r['slots'] for k in ['X','SX','W','SW']) for x in d['slot_check'].values())
  for v in r['variants']:
   if v.get('not_remeasured'):continue
   assert v['spec'] in d['argv']
   if v['label']!='prod':assert d['variants'][v['label']]['source_sha256']==v['sha256'],v['label']
 for mode in ['tail','head','negative']:
  proof=json.loads((W/'results/validation'/f"{r['id']}-{mode}.json").read_text())
  assert proof['validation_pass']
  for v in r['variants']:
   if v.get('not_remeasured'):continue
   assert v['spec'] in proof['argv']
   if v['label']!='prod':assert proof['variants'][v['label']]['source_sha256']==v['sha256']
 t={};ft=[d['timing']['flydsl']['median_us'] for d in ds]
 for v in r['variants']:
  if v.get('not_remeasured'):continue
  k=v['label'];ts=[d['timing'][k]['median_us'] for d in ds];df=[a-b for a,b in zip(ts,ft)];t[k]=dict(median_us=st.median(ts),us_by_order=ts,delta_flydsl_us=st.median(df),delta_flydsl_range_us=[min(df),max(df)],kernel=source(v,r['shape']),kernel_url=url+source(v,r['shape']),sha256=v.get('sha256'),spec=v['spec'])
 t['flydsl']=dict(median_us=st.median(ft),us_by_order=ft,kernel='vLLM config from clean AITER 78f416704fa989cc9db3765bcdccc10f89e8afb8, aiter.gemm_a8w8_blockscale_bpreshuffle normal dispatch; no explicit kernel override')
 chains={}
 old=[x['label'] for x in r['path_rows']]
 for name,path in [('retained',old),('four_wave',r.get('new_chain',[]))]:
  if not path:continue
  rows=[]
  for i,k in enumerate(path):
   if k not in t:raise ValueError(('missing chain row',k))
   diffs=[d['timing'][k]['median_us']-d['timing'][path[i-1]]['median_us'] for d in ds] if i else []
   rows.append(dict(label=k,**t[k],delta_previous_us=st.median(diffs) if diffs else None,delta_previous_range_us=[min(diffs),max(diffs)] if diffs else None))
  chains[name]=rows
 cmp=None
 if r.get('new_chain'):
  new=r['new_chain'][-1];old=r['final'];d=[x['timing'][new]['median_us']-x['timing'][old]['median_us'] for x in ds];cmp=dict(new_final=new,current_final=old,paired_delta_us=st.median(d),range_us=[min(d),max(d)],paired_range_width_us=max(d)-min(d),keep='one_wave' if st.median(d)>max(d)-min(d) else 'four_wave' if st.median(d)<-(max(d)-min(d)) else 'unresolved_within_noise')
 return dict(M=r['M'],N=r['N'],K=r['K'],slots=r['slots'],accepted_orders=len(ds),run_files=fs,rows=t,chains=chains,comparison=cmp,retained_final=r['final'],power_max_w=max(d['telemetry']['power_w']['max'] for d in ds),flydsl_range_us=[min(ft),max(ft)])
rs=json.loads((W/'specs/complete-manifest.json').read_text());out=dict(generator_parent='0dc576dd7fc',measurement_ref=ref,dimensions='hipBLASLt M=weight rows, N=tokens, K=reduction; PyTorch Y[N,M] = X[N,K] @ W[M,K].T',n32=[])
for r in rs:
 ds,fs=sets(r['id'],'std')
 if not ds:ds,fs=sets(r['id'],'long')
 if ds:out['n32'].append(summarize(r,ds,fs))
 else:
  pr=json.loads((W/'specs/n32-manifest.json').read_text());p=next(x for x in pr if x['M']==r['M']);ds,fs=sets(p['id'],'std');d=summarize(p,ds,fs) if ds else dict(M=r['M'],N=32,K=5120)
  d['complete_chain_status']='BLOCKED: root disk below mandatory 50 GiB floor; native full chain built but not yet fully validated/timed';out['n32'].append(d)
out['status']='DONE' if all('complete_chain_status' not in r for r in out['n32']) else 'BLOCKED'
(W/'results.json').write_text(json.dumps(out,indent=2)+'\n')
print(out['status'])
