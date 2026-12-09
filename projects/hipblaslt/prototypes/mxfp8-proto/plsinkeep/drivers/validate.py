# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
from pathlib import Path
import sys,os,json,time
manifest_path=sys.argv[1] if len(sys.argv)>1 else 'specs/manifest.json'
sys.argv=['batch','specs/empty.json']
import batch
W=batch.W;rows=json.loads((W/manifest_path).read_text());diags=json.loads((W/'specs/diagnostics.json').read_text())
for r in rows:
 sh=r['shape'];cap='results/cap/hipbmm-'+sh;out='results/validation/'+sh+'-bitwise-fused.json'
 env=dict(ASMLAB_T=r['N'],ASMLAB_H1=r['K'],ASMLAB_H2=r['M'],RT_XROT=1,RT_SLOTS=r['slots'],RT_REPEAT=20,RT_STRESS=300,RT_BUS='95')
 batch.wait_idle()
 if batch.sp.run(['docker','exec',batch.C,'test','-d',cap+'/caps']).returncode:
  ret,ss=batch.invoke(['bash','patches/capture.sh',cap,'hipbmm'],env,'results/capture-'+sh+'.log');assert ret==0
 specs=sum((['--v',v['spec']] for v in r['variants']),[]);pairs=[]
 for v in r['variants']:
  if v['label']=='prod':continue
  parts=v['spec'].split(':');parts[0]='frozen_'+v['label']+'='+parts[0].split('=')[1];parts[1]='/workspace/'+v['frozen_path'];specs+=['--v',':'.join(parts)];pairs.append(v['label']+'=frozen_'+v['label'])
 for d in diags:
  if d['shape']==sh:specs+=['--v',d['spec']];pairs.append(d['diagnostic_label']+'='+d['label'])
 env['RT_BITWISE_BASE']=','.join(pairs);before=batch.wait_idle();ret,ss=batch.invoke(['python','patches/rt.py','check',cap,'--out',out,*specs],env,out.replace('.json','.log'));after=batch.wait_idle()
 assert ret==0,(sh,'see validation log')
 samples=[before,*ss,after];foreign={};vmax=0
 for s in samples:
  for p in s['procs']:
   if not p['ours']:vmax=max(vmax,p['vram']);foreign.setdefault(p['pid'],[]).append(p['gfx_ns'])
 growth=max([max(v)-min(v) for v in foreign.values()] or [0]);assert vmax==0 and growth==0
 data=json.loads((W/out).read_text());assert all(q['ok'] and q['deterministic'] and q.get('stress_mismatches')==0 for q in data['check'].values())
 assert all(data['check'][p.split('=')[0]]['bitwise_equal_frozen'] for p in pairs)
 (W/out.replace('.json','-gate.json')).write_text(json.dumps(dict(pass_=True,foreign_vram_max=vmax,foreign_gfx_ns_growth=growth,returncode=ret),indent=2)+'\n')
 print('BITWISE_FUSED_PASS',sh,flush=True)
