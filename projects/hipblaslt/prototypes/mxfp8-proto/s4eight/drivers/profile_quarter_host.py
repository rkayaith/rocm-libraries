# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
from pathlib import Path
import sys,json,statistics as st,time
sys.path.insert(0,str(Path(__file__).parent));import gate
w=gate.W
assert 'BATCH_DONE 1' in (w/'results/quarter-batch.log').read_text()
r=json.loads((w/'specs/quarter-manifest.json').read_text())[0];ds=[json.loads(p.read_text()) for p in sorted((w/'results').glob('s4eight-quarter-long-r?.json'))];best=min([v['label'] for v in r['variants'] if v['label'].startswith('quarter_')],key=lambda k:st.median(d['timing'][k]['median_us'] for d in ds));cfg=next(v for v in r['variants'] if v['label']==best)
(w/'specs/profile-manifest.json').write_text(json.dumps(cfg,indent=2)+'\n');groups=json.loads((w/'specs/counter-groups.json').read_text())
def launch(name,args,e):
 before=gate.wait_idle();ret,ss=gate.invoke(args,dict(ASMLAB_T=8192,ASMLAB_H1=6144,ASMLAB_H2=25600,RT_BUS='e5',PROFILE_MIN_W='1200',PROFILE_OUT=f'results/profiles/{name}.json',**e),f'results/profiles/{name}.log');time.sleep(3);after=gate.wait_idle();ss=[before,*ss,after];foreign={};vmax=0
 for s in ss:
  for p in s['procs']:
   if not p['ours']:vmax=max(vmax,p['vram']);foreign.setdefault(p['pid'],[]).append(p['gfx_ns'])
 growth=max([max(v)-min(v) for v in foreign.values()] or [0]);g=dict(returncode=ret,foreign_vram_max=vmax,foreign_gfx_ns_growth=growth,pass_=ret==0 and vmax==0 and growth==0)
 (w/f'results/profiles/{name}-gate.json').write_text(json.dumps(g,indent=2)+'\n');(w/f'results/profiles/{name}-gate.jsonl').write_text(''.join(json.dumps(s)+'\n' for s in ss));assert g['pass_'],(name,g)
for i in [0,1,6]:
 name=f'counters-g{i}-quarter'
 launch(name,['rocprofv3','--selected-regions','--kernel-rename','--kernel-trace','-f','csv','-d',f'results/profiles/{name}-raw','--pmc',*groups[i],'--','python','drivers/profile_dispatch.py'],{})
for target in [best]:
 name='att-'+target+'-quarter'
 launch(name,['rocprofv3','--selected-regions','--kernel-rename','--att','--att-target-cu','1','--att-shader-engine-mask','1','--att-simd-select','15','--att-activity','8','--att-library-path','/opt/rocm/lib','-d',f'results/profiles/{name}-raw','--','python','drivers/profile_dispatch.py'],dict(PROFILE_TARGET=target,PROFILE_REPS=3))
print('FINAL_PROFILES_DONE',best,flush=True)
