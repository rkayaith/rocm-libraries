# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Count resolved instructions in the repeated K body; retain ranges to audit normalization."""
from pathlib import Path
import sys,json,re,collections,statistics as st
sys.path.insert(0,'patches');import hazscan
w=Path('/workspace');d=w/'kernels/disassembly';rows=[]
def counts(xs,div=1):
 c=collections.Counter(x['op'] for x in xs)
 ret=dict(instructions=len(xs)/div,mfma=sum(v for k,v in c.items() if k.startswith('v_mfma'))/div,waitcnt=c['s_waitcnt']/div,barriers=c['s_barrier']/div,buffer_load=sum(v for k,v in c.items() if k.startswith('buffer_load'))/div,lds_read=sum(v for k,v in c.items() if k.startswith('ds_read'))/div,lds_write=sum(v for k,v in c.items() if k.startswith('ds_write'))/div)
 ret['lds_read_bytes_per_lane']=sum((int(m.group(1))//8)*(2 if 'read2' in x['op'] else 1) for x in xs if x['op'].startswith('ds_read') and (m:=re.search(r'_[biu](\d+)' ,x['op'])))/div
 ret['full_lgkm_waits']=sum('lgkmcnt(0)' in x['text'] for x in xs if x['op']=='s_waitcnt')/div
 ret['full_vmem_waits']=sum('vmcnt(0)' in x['text'] for x in xs if x['op']=='s_waitcnt')/div
 ret['partial_lgkm_waits']=sum('lgkmcnt(' in x['text'] and 'lgkmcnt(0)' not in x['text'] for x in xs if x['op']=='s_waitcnt')/div
 ret['opcode_counts']={k:v/div for k,v in c.items()};return ret
for name in ['four_wave_final','mfma_lds_interleave','coalesced_lds_reuse','cross_tile_lds_prefetch','k_loop_unroll4','eight_vgpr','four_full_unroll','FlyDSL']:
 p=d/(name+'.disasm');ins,labels=hazscan.parse(p.read_text())
 if name=='FlyDSL':
  mf=[i for i,x in enumerate(ins) if x['op'].startswith('v_mfma')];assert len(mf)==32*48,len(mf)
  # Interior tiles avoid initial prefetch and epilogue; each tile does exactly 32 scaled MFMAs per wave.
  blocks=[ins[mf[t*32]:mf[(t+1)*32]] for t in range(1,47)]
  vals=[counts(x) for x in blocks];keys=[k for k in vals[0] if k!='opcode_counts']
  ret=dict(name=name,region='46 interior unrolled DU128 tiles, first MFMA through before next tile first MFMA',tile_count=46,per_k_tile={k:st.mean(v[k] for v in vals) for k in keys},per_k_tile_ranges={k:[min(v[k] for v in vals),max(v[k] for v in vals)] for k in keys},whole_kernel=counts(ins))
 else:
  lo=labels['label_LoopBeginL'];hi=labels['label_SkipMainloop'];xs=[x for x in ins if lo<=x['addr']<hi];mf=sum(x['op'].startswith('v_mfma') for x in xs);expected=64 if name in ['four_wave_final','four_full_unroll'] else 32;copies=46 if name=='four_full_unroll' else (4 if name in ['k_loop_unroll4','four_wave_final','eight_vgpr'] else 2);assert mf==expected*copies,(name,mf)
  ret=dict(name=name,region=f'label_LoopBeginL to label_SkipMainloop, {copies} DU128 copies',addresses=[lo,hi],tile_count=copies,per_k_tile=counts(xs,copies),whole_kernel=counts(ins))
 rows.append(ret)
(w/'results/static-tiles.json').write_text(json.dumps(rows,indent=2)+'\n');print('STATIC_TILES',[(r['name'],r['per_k_tile']['mfma'],r['per_k_tile']['instructions']) for r in rows])
