# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Strict native generic-ABI and non-fused epilogue launch probes."""
from pathlib import Path
import sys,json
manifest,tag=sys.argv[1:3];modes=sys.argv[3:] or ['alpha0','alpha2','mapping2','scaleA','scaleB']
sys.argv=['batch','specs/empty.json'];import batch
W=batch.W;r=json.loads((W/manifest).read_text())[0]
for mode in modes:
 specs=[]
 for v in r['variants']:
  if v['label']=='prod' or v['label'].startswith('hand_') or mode in ('scaleA','scaleB') and v['label'].removesuffix('_off') in ('tuned','base','miarchvgpr_generated'):continue
  spec=v['spec']
  if mode=='alpha0':spec+=',arg.alpha=0x00000000'
  elif mode=='alpha2':spec+=',arg.alpha=0x40000000'
  elif mode=='mapping2':spec=spec.replace(':0x40010001:',':0x40010002:')
  specs+=['--v',spec]
 env=dict(ASMLAB_T=32,ASMLAB_H1=2048,ASMLAB_H2=5120,RT_XROT=1,RT_SLOTS=4,RT_REPEAT=20,RT_STRESS=300,RT_BUS='e5')
 if mode=='alpha0':env['RT_REFERENCE_FACTOR']=0
 if mode in ['scaleA','scaleB']:env['RT_OPTIONAL_SCALE']='scale'+mode[-1].lower()
 out='results/validation/'+tag+'-generic-'+mode+'.json';batch.wait_idle()
 runner='patches/rt.py' if mode=='mapping2' else 'drivers/fallback_rt.py'
 ret,ss=batch.invoke(['python',runner,'check','results/cap/hipbmm-32_2048_5120','--no-real','--out',out,*specs],env,out.replace('.json','.log'));assert ret==0,(mode,'fallback failed')
 d=json.loads((W/out).read_text());assert all(q['ok'] and q['deterministic'] and q.get('stress_mismatches')==0 for q in d['check'].values()),(mode,[(k,q) for k,q in d['check'].items() if not q['ok']]);print('FALLBACK_PASS',mode,flush=True)
