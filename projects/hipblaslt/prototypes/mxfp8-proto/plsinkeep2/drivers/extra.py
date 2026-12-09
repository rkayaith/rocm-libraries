# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Current/frozen math parity and ineligible generic-epilogue diagnostics."""
from pathlib import Path
import json,sys,os,hashlib
W=Path('/dev/shm/rkayaith-plsinkeep2-20261209/workspace');os.chdir(W);sys.argv=[str(W/'drivers/full.py'),'6'];src=(W/'drivers/full.py').read_text();exec(src[:src.index('for r in rows:')])
mode=os.environ['EXTRA_MODE']
for r in rows:
 if mode=='mt-parity' and r['M']==25600:continue
 if mode in ['alpha2','relu','remap'] and r['M']!=25600:continue
 env=dict(ASMLAB_T=r['N'],ASMLAB_H1=r['K'],ASMLAB_H2=r['M'],RT_XROT=1,RT_SLOTS=4,RT_REPEAT=20,RT_STRESS=300,RT_BUS='e5',HSA_COREDUMP_PATTERN='/venv/casefix-cores/gpucore.%p.gpu')
 variants=[];pairs=[]
 if mode=='remap':
  variants=[dict(label='srvw2',spec='srvw2=plain:/workspace/kernels/srvw2-generated.s:200:0:asis=1'),dict(label='srvw4',spec='srvw4=plain:/workspace/kernels/srvw4-generated.s:200:0:asis=1')]
 else:
  for v,q in zip(r['variants'],r['path_rows']):
   if v['label']=='prod':continue
   variants.append(v)
   if mode=='mt-parity':
    old=W/'inputs'/Path(q['kernel_path']).name
    o=dict(v,label='frozen_'+v['label'],spec=v['spec'].replace(v['label']+'=','frozen_'+v['label']+'=',1).replace('/workspace/'+q['kernel_path'],str(old).replace(str(W),'/workspace')));variants.append(o);pairs.append(v['label']+'='+o['label'])
   else:
    patch='128/0x40000000' if mode=='alpha2' else '224/5'
    if 'p32=' in v['spec']:patch=v['spec'].split('p32=',1)[1].split(',')[0]+'+'+patch
    v=dict(v,spec=v['spec'].split(':asis=')[0]+':asis=1,asisgrid=1,block=256,p32='+patch)
    variants[-1]=v
 if pairs:env['RT_BITWISE_BASE']=','.join(pairs)
 runner='patches/rt.py'
 if mode in ['alpha2','relu']:
  s=(W/'patches/rt.py').read_text();s=s.replace("cap.ref = ref; cap.golden = realhip[0](); torch.cuda.synchronize()", "ref = "+('ref * 2' if mode=='alpha2' else 'ref.relu()')+"\ncap.ref = ref; cap.golden = realhip[0](); torch.cuda.synchronize()\ncap.golden = "+('cap.golden * 2' if mode=='alpha2' else 'cap.golden.relu()'))
  runner='patches/rt-'+mode+'.py';(W/runner).write_text(s)
 args=sum((['--v',v['spec']] for v in variants),[]);out='results/extra-'+mode+'-'+r['shape']+'.json'
 before=wait_idle();ret,ss=invoke(['python',runner,'check','results/cap/hipbmm-'+r['shape'],'--out',out,'--no-real',*args],env,out.replace('.json','.log'));after=wait_idle()
 assert ret==0,(mode,r['shape'],ret)
 d=json.loads((W/out).read_text());assert all(v['ok'] and v['deterministic'] and v['stress_mismatches']==0 for v in d['check'].values()),(mode,r['shape'])
 if pairs:assert all(d['check'][v['label']]['bitwise_equal_frozen'] for v in r['variants'] if v['label']!='prod')
 (W/out.replace('.json','-gate.json')).write_text(json.dumps(dict(pass_=True,before=before,after=after,samples=ss),indent=2)+'\n');print('EXTRA_DONE',mode,r['shape'],flush=True)
