# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
import sys,json
sys.argv=['batch','specs/empty.json']
import batch
for r in json.loads((batch.W/'specs/frozen-manifest.json').read_text()):
 label='tuned' if r['N']==32 and r['K']==1280 else 'base';v=next(v for v in r['variants'] if v['label']==label)
 parts=v['spec'].split(':');parts[0]='old=plain';parts[1]='/workspace/'+v['frozen_path'];spec1=':'.join(parts)+',arg.alpha=0x40000000'
 parts[0]='gen=plain';parts[1]=f'/workspace/kernels/generated/m{r["M"]}n{r["N"]}k{r["K"]}-miav1/kernel.s';spec2=':'.join(parts)+',arg.alpha=0x40000000'
 env=dict(ASMLAB_T=r['N'],ASMLAB_H1=r['K'],ASMLAB_H2=r['M'],RT_XROT=1,RT_SLOTS=4,RT_REPEAT=20,RT_STRESS=300,RT_BUS='95',RT_BITWISE_BASE='gen=old')
 batch.wait_idle();out='results/validation/'+r['shape']+'-native-alpha2.json';ret,_=batch.invoke(['python','drivers/fallback_rt.py','check','results/cap/hipbmm-'+r['shape'],'--no-real','--out',out,'--v',spec1,'--v',spec2],env,out.replace('.json','.log'));print(r['shape'],ret,flush=True)
