# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
from pathlib import Path
import sys,json,time
sys.path.insert(0,str(Path(__file__).parent));import gate
w=gate.W
assert 'LARGE_BUILD_DONE' in (w/'results/preparation.log').read_text()
cap='results/cap/hipbmm-8192_6144_25600';env=dict(ASMLAB_T=8192,ASMLAB_H1=6144,ASMLAB_H2=25600,RT_BUS='e5')
cfg=json.loads((w/'specs/final-profile-manifest.json').read_text());(w/'specs/profile-manifest.json').write_text(json.dumps(cfg,indent=2)+'\n')
(w/'results/final-profiles').mkdir(exist_ok=True)
for target in [cfg['label'],'flydsl']:
 name='att-'+target
 before=gate.wait_idle();ret,ss=gate.invoke(['rocprofv3','--selected-regions','--kernel-rename','--att','--att-target-cu','1','--att-shader-engine-mask','1','--att-simd-select','15','--att-activity','8','--att-library-path','/opt/rocm/lib','-d',f'results/final-profiles/{name}-raw','--','python','drivers/profile_dispatch.py'],dict(env,PROFILE_TARGET=target,PROFILE_REPS=3,PROFILE_OUT=f'results/final-profiles/{name}.json'),f'results/final-profiles/{name}.log')
 time.sleep(3);after=gate.wait_idle();ss=[before,*ss,after];foreign={};vmax=0
 for s in ss:
  for p in s['procs']:
   if not p['ours']:vmax=max(vmax,p['vram']);foreign.setdefault(p['pid'],[]).append(p['gfx_ns'])
 growth=max([max(v)-min(v) for v in foreign.values()] or [0]);g=dict(returncode=ret,foreign_vram_max=vmax,foreign_gfx_ns_growth=growth,pass_=ret==0 and vmax==0 and growth==0)
 (w/f'results/final-profiles/{name}-gate.json').write_text(json.dumps(g,indent=2)+'\n');(w/f'results/final-profiles/{name}-gate.jsonl').write_text(''.join(json.dumps(s)+'\n' for s in ss));assert g['pass_'],(name,g);print('TRACE_DONE',target,flush=True)
print('ALL_TRACES_DONE',flush=True)
