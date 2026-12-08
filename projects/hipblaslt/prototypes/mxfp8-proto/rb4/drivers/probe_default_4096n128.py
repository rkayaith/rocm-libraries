# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
from pathlib import Path
import json,hashlib,sys,subprocess as sp
W=Path(__file__).resolve().parents[1];shape='128_1280_4096';C='rkayaith-aiter-custom-hipblaslt-image-proto-fullci-rb4'
p=W/'drivers/batch.py';exec(compile(p.read_text().split('for r in rows:')[0],str(p),'exec'));r=next(r for r in rows if r['shape']==shape);v=next(v for v in r['variants'] if v['label']=='raw_rolled_generic');src=W/'probes'/f'{shape}-default-generic.s';spec=v['spec'].replace('kernels/'+shape+'-raw_rolled_generic.s','probes/'+src.name).replace('raw_rolled_generic=','probe_default=')
# No timing: one default-parent full correctness/guard probe decides whether
# the already measured fallback rows have a per-shape justification.
wait_idle();ret,ss=invoke(['python','patches/rt.py','check','results/cap/hipbmm-'+shape,'--out','results/probe-default-4096n128.json','--v',spec],dict(ASMLAB_T=128,ASMLAB_H1=1280,ASMLAB_H2=4096,RT_XROT=1,RT_SLOTS=4,RT_REPEAT=20,RT_STRESS=300,RT_GUARD='X,SX,W,SW:0',RT_BUS='75'),'results/probe-default-4096n128.log')
record=dict(returncode=ret,source_sha256=hashlib.sha256(src.read_bytes()).hexdigest(),probe='default-settings parent guarded generic-prologue row, strict correctness with unmapped tail guards',timed=False)
if ret==0:
 d=json.loads((W/'results/probe-default-4096n128.json').read_text());record['passed']=all(q['ok'] and q['deterministic'] and q['stress_mismatches']==0 for q in d['check'].values())
else:record['passed']=False
(W/'results/default-probe-4096n128-decision.json').write_text(json.dumps(record,indent=2)+'\n');print('DEFAULT_PROBE',record,flush=True)
