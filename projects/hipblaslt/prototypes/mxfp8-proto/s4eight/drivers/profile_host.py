# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
from pathlib import Path
import sys,json,time,subprocess as sp
sys.path.insert(0,str(Path(__file__).parent));import gate
w=gate.W
assert 'BATCH_DONE 2' in (w/'results/batch.log').read_text()
r=json.loads((w/'specs/manifest.json').read_text())[0];ds=[json.loads(p.read_text()) for p in sorted((w/'results').glob('s4eight-large-long-r?.json'))];assert len(ds)>=3
import statistics as st
best=min([v['label'] for v in r['variants'] if v['label']!='prod'],key=lambda k:st.median(d['timing'][k]['median_us'] for d in ds));v=next(v for v in r['variants'] if v['label']==best);(w/'specs/profile-manifest.json').write_text(json.dumps(v,indent=2)+'\n')
groups=[['SQ_VALU_MFMA_BUSY_CYCLES','SQ_WAVE_CYCLES','GRBM_GUI_ACTIVE','SQ_WAVES','SIMD_NUM','CU_NUM'],['SQ_WAIT_ANY','SQ_WAIT_INST_ANY','SQ_WAIT_INST_LDS','SQ_WAVE_CYCLES','GRBM_GUI_ACTIVE'],['SQ_LDS_BANK_CONFLICT','SQ_LDS_UNALIGNED_STALL','SQ_LDS_IDX_ACTIVE','GRBM_GUI_ACTIVE'],['VALUBusy','SALUBusy','GRBM_GUI_ACTIVE'],['MeanOccupancyPerCU','MeanOccupancyPerActiveCU','SQ_WAVES','SQ_WAVE_CYCLES','GRBM_GUI_ACTIVE'],['SQ_ACTIVE_INST_VMEM','SQ_ACTIVE_INST_LDS','SQ_ACTIVE_INST_SCA','SQ_ACTIVE_INST_MISC','GRBM_GUI_ACTIVE'],['MfmaUtil','MeanOccupancyPerCU','SQ_WAVE_CYCLES','SQ_WAVES','GRBM_GUI_ACTIVE']]
(w/'results/profiles').mkdir(exist_ok=True);(w/'specs/counter-groups.json').write_text(json.dumps(groups,indent=2)+'\n')
def launch(name,args,e):
 before=gate.wait_idle();ret,ss=gate.invoke(args,dict(ASMLAB_T=8192,ASMLAB_H1=6144,ASMLAB_H2=25600,RT_BUS='e5',PROFILE_OUT=f'results/profiles/{name}.json',**e),f'results/profiles/{name}.log');time.sleep(3);after=gate.wait_idle();ss=[before,*ss,after];foreign={};vmax=0
 for s in ss:
  for p in s['procs']:
   if not p['ours']:vmax=max(vmax,p['vram']);foreign.setdefault(p['pid'],[]).append(p['gfx_ns'])
 growth=max([max(v)-min(v) for v in foreign.values()] or [0]);g=dict(returncode=ret,foreign_vram_max=vmax,foreign_gfx_ns_growth=growth,pass_=ret==0 and vmax==0 and growth==0)
 (w/f'results/profiles/{name}-gate.json').write_text(json.dumps(g,indent=2)+'\n');(w/f'results/profiles/{name}-gate.jsonl').write_text(''.join(json.dumps(s)+'\n' for s in ss));assert g['pass_'],(name,g);print('PROFILE_DONE',name,flush=True)
for i,cs in enumerate(groups):
 name=f'counters-g{i}';p=w/f'results/profiles/{name}-gate.json'
 if p.exists() and json.loads(p.read_text())['pass_']:continue
 launch(name,['rocprofv3','--selected-regions','--kernel-rename','--kernel-trace','-f','csv','-d',f'results/profiles/{name}-raw','--pmc',*cs,'--','python','drivers/profile_dispatch.py'],{})
for target in [best,'flydsl']:
 name='att-'+target;p=w/f'results/profiles/{name}-gate.json'
 if p.exists() and json.loads(p.read_text())['pass_']:continue
 launch(name,['rocprofv3','--selected-regions','--kernel-rename','--att','--att-target-cu','1','--att-shader-engine-mask','1','--att-simd-select','15','--att-activity','8','--att-library-path','/opt/rocm/lib','-d',f'results/profiles/{name}-raw','--','python','drivers/profile_dispatch.py'],dict(PROFILE_TARGET=target,PROFILE_REPS=3))
print('ALL_PROFILES_DONE',best,flush=True)
