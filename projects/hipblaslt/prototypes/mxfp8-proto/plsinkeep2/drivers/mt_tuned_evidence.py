# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
from pathlib import Path
import json,sys,os,re,hashlib
W=Path('/dev/shm/rkayaith-plsinkeep2-20261209/workspace');os.chdir(W);sys.argv=[str(W/'drivers/full.py'),'6'];src=(W/'drivers/full.py').read_text();exec(src[:src.index('for r in rows:')])
for r in rows:
 if r['M']==25600:continue
 v=next(v for v in r['variants'] if v['label']=='tuned');p=W/'kernels'/f'{r["shape"]}-tuned.s';s=p.read_text();diag=p.with_name(p.stem+'-diag.s')
 d,n=re.subn(r'^(label_DoPostLoopStore|label_NLL_C[01]_PlainNLL|label_NGLL_C[01]_PlainNGLL):[^\n]*\n',lambda m:m[0]+'s_trap 2 // tuned comparator eligible fused-store diagnostic\n',s,flags=re.M);assert n>=2;diag.write_text(d)
 dv=dict(v,label='diag_tuned',spec=v['spec'].replace('tuned=','diag_tuned=',1).replace('/workspace/kernels/'+p.name,'/workspace/kernels/'+diag.name));env=dict(ASMLAB_T=r['N'],ASMLAB_H1=r['K'],ASMLAB_H2=r['M'],RT_XROT=1,RT_SLOTS=4,RT_REPEAT=20,RT_STRESS=300,RT_BUS='e5',RT_BITWISE_BASE='tuned=diag_tuned',HSA_COREDUMP_PATTERN='/venv/casefix-cores/gpucore.%p.gpu');out='results/mt-tuned-fused-'+r['shape']+'.json'
 before=wait_idle();ret,ss=invoke(['python','patches/rt.py','check','results/cap/hipbmm-'+r['shape'],'--out',out,'--no-real','--v',v['spec'],'--v',dv['spec']],env,out.replace('.json','.log'));after=wait_idle();assert ret==0;ed=json.loads((W/out).read_text());assert ed['check']['tuned']['bitwise_equal_frozen'];assert all(c['ok'] and c['deterministic'] and c['stress_mismatches']==0 for c in ed['check'].values());(W/out.replace('.json','-gate.json')).write_text(json.dumps(dict(pass_=True,before=before,after=after,samples=ss,forbidden_generic_traps=n),indent=2)+'\n');print('MT_TUNED_FUSED_PASS',r['shape'])
