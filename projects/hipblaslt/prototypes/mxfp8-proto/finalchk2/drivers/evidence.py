# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Run bounded diagnostics through the same ownership/deadline/activity gates."""
from pathlib import Path
import json,sys,os,hashlib
W=Path(__file__).resolve().parents[1]
# Reuse the audited host-side supervisor definitions without entering its batch.
exec((W/'drivers/batch.py').read_text().split('\nfor r in rows:')[0])
r=rows[0];env=dict(RT_SCOPE='finalchk2',ASMLAB_T=r['N'],ASMLAB_H1=r['K'],ASMLAB_H2=r['M'],RT_XROT=1,RT_SLOTS=r['slots'],RT_BUS=BUS,RT_REPEAT=20,RT_STRESS=int(os.environ.get('EVIDENCE_STRESS',300)),HSA_COREDUMP_PATTERN='/venv/evidence-cores/gpucore.%p.gpu')
cap='results/cap/hipbmm-'+r['shape'];specs=sum((['--v',v['spec']] for v in r['variants']),[])
mode=os.environ.get('EVIDENCE_MODE','check');out=os.environ.get('EVIDENCE_OUT','results/evidence.json')
if os.environ.get('EVIDENCE_PAIRS'):env['RT_BITWISE_BASE']=os.environ['EVIDENCE_PAIRS']
if mode=='dump':env.update(RT_REPEAT=1,RT_STRESS=0,RT_SLOTS=4)
before=wait_idle();ret,ss=invoke(['python','patches/rt.py',mode,cap,'--out',out,*specs],env,out.removesuffix('.json')+'.log');after=wait_idle()
foreign={};vmax=0
for snap in [before,*ss,after]:
 for p in snap['procs']:
  if not p['ours']:vmax=max(vmax,p['vram']);foreign.setdefault(p['pid'],[]).append(p['gfx_ns'])
growth=max([max(v)-min(v) for v in foreign.values()] or [0]);gate=dict(returncode=ret,foreign_vram_max=vmax,foreign_gfx_ns_growth=growth,pass_=ret==0 and vmax==0 and growth==0)
(W/out.replace('.json','-gate.json')).write_text(json.dumps(gate,indent=2)+'\n');assert gate['pass_'],gate
if mode=='check':
 d=json.loads((W/out).read_text());assert all(q['ok'] and q['deterministic'] and q.get('stress_mismatches')==0 for q in d['check'].values()),[(n,q) for n,q in d['check'].items() if not q['ok']]
print('EVIDENCE_DONE',out)
