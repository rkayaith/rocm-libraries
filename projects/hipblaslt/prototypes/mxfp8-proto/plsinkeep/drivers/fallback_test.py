# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
from pathlib import Path
import sys,json
sys.argv=['batch','specs/empty.json']
import batch
W=batch.W
for r in json.loads((W/'specs/manifest.json').read_text()):
 sh=r['shape'];specs=[];pairs=[];baseline=r.get('tuned_label')
 variants=r['variants']
 if batch.os.environ.get('RT_OPTIONAL_SCALE'):
  variants=[v for v in variants if v['label']!='prod' and not v.get('historical_comparator') and '/* PLSKEEP eligibility:' in (W/v['spec'].split(':')[1].removeprefix('/workspace/')).read_text()]
  baseline=next(v['label'] for v in variants if v['label']=='ring_step' or v['label'].endswith('_ring_step'))
 for v in variants:
  if v['label']=='prod' or v.get('historical_comparator'):continue
  spec=v['spec'];spec+=',arg.alpha=0x40000000';specs+=['--v',spec]
  if v['label']!=baseline:pairs.append(v['label']+'='+baseline)
 env=dict(ASMLAB_T=r['N'],ASMLAB_H1=r['K'],ASMLAB_H2=r['M'],RT_XROT=1,RT_SLOTS=4,RT_REPEAT=20,RT_STRESS=300,RT_BUS='95',RT_BITWISE_BASE=','.join(pairs))
 out='results/validation/'+sh+('-optional-scale-fallback.json' if batch.os.environ.get('RT_OPTIONAL_SCALE') else '-alpha2-fallback.json')
 if batch.os.environ.get('RT_OPTIONAL_SCALE'):env['RT_OPTIONAL_SCALE']=batch.os.environ['RT_OPTIONAL_SCALE']
 batch.wait_idle()
 ret,ss=batch.invoke(['python','drivers/fallback_rt.py','check','results/cap/hipbmm-'+sh,'--no-real','--out',out,*specs],env,out.replace('.json','.log'));assert ret==0,(sh,'alpha2 fallback failed')
 data=json.loads((W/out).read_text());assert all(q['ok'] and q['deterministic'] and q.get('stress_mismatches')==0 for q in data['check'].values());print('ALPHA2_FALLBACK_PASS',sh,flush=True)
