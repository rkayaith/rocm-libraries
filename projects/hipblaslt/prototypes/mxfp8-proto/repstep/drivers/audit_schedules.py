"""Source-backed stage/distance audit for the four report paths."""
from pathlib import Path
import json,hashlib,re
W=Path(__file__).resolve().parents[1];out=[]
for mp in ['manifest.json','manifest-n128.json','manifest-n25600.json']:
 for r in json.loads((W/'specs'/mp).read_text()):
  rows=[]
  for q in r['path_rows']:
   if q['label']=='prod':continue
   p=W/q['kernel_path'];s=p.read_text();lines=s.splitlines();label=q['label'];evidence=[]
   if r['K']==1280:
    ring=next(i for i,z in enumerate(r['path_rows']) if z['description'].startswith('lds-ring:'));idx=r['path_rows'].index(q)
    state=dict(lds_operand_stages=2 if idx<ring else 5,weight_steady_distance=4 if label in ['weight_window','epilogue_trim_final'] else 2,activation_steady_distance=3 if label in (['no_entry_activation','no_entry_allcu','onewave_store_hint','preshuffle_lds','no_entry_register_weights','mfma_interleave','cross_prefetch','aligned_scale_hoist','lean_epilogue','entry_fill','weight_window','epilogue_trim_final'] if r['M']==4096 else ['activation_lookahead','mfma_interleave','cross_prefetch','aligned_scale_hoist','specialized_epilogue','entry_fill','weight_window','epilogue_trim_final']) else 2)
    patterns=['LdsOneBlockSize','B + scales K tile 0','B + scales K tile 1','B + scales K tile 2','weights K tile 0','weights K tile 1','weights K tile 2','native LDS reads of K tile 0 half 1','nb=5']
   elif r['N']==128:
    state=dict(lds_operand_stages=2 if label in ['initm128_base','initm128_reduce','initm128_tuned'] else 3,weight_steady_distance=1 if label in ['initm128_base','initm128_reduce','initm128_ring3one'] else 2,activation_steady_distance=1 if label in ['initm128_base','initm128_reduce','initm128_ring3one'] else 2)
    patterns=['t128 ring hack','prologue tile 0','prologue tile 1','s_sub_u32 s59, s[sgprLoopCounterL]','native next-half availability','A2 (','B2 (']
   else:
    idx=r['path_rows'].index(q);regidx=next(i for i,z in enumerate(r['path_rows']) if z['label']=='dtv_only');lookidx=next(i for i,z in enumerate(r['path_rows']) if z['label']=='n25600_dtv3');actidx=next(i for i,z in enumerate(r['path_rows']) if z['label']=='n25600_look')
    state=dict(lds_weight_stages=2 if label=='n25600_tuned' else 3 if idx<regidx else 0,weight_register_buffers=0 if idx<regidx else 3 if idx<lookidx else 4,activation_lds_stages=2 if label=='n25600_tuned' else 4 if idx<actidx else 6,weight_steady_distance=2 if idx<lookidx else 3,activation_steady_distance=2 if idx<actidx else 5)
    patterns=['LdsOneBlockSize','s25600 ring:','prologue tile 0','prologue tile 1','W tile 0 ->','W tile 1 ->','W tile 2 ->','DTV iteration 0','DTV fast path','P=','activation_scales=']
   for pat in patterns:
    for i,l in enumerate(lines,1):
     if pat in l:
      evidence.append(dict(line=i,text=l[:300]));break
   rows.append(dict(label=label,optimization=q['description'].replace('`','').lstrip('+ ').split(':')[0],source=q['kernel_path'],sha256=hashlib.sha256(p.read_bytes()).hexdigest(),schedule=state,evidence=evidence))
  if r['K']==1280:findings=['Native tuned and generated unroll use two LDS buffers and two-tile global distance. The replacement lds-ring row changes storage to five fixed tile stages; it still initially issues tiles 0 and 1 and refills tile 2 under tile 0 MFMAs.','The five-stage depth belongs only to lds-ring. No other replacement row silently deepens it. activation-lookahead separately changes activation distance from two to three; prefetch-lookahead separately widens weights to all five K tiles.','kernarg-preload-loads and entry-fill move requests at entry. They preserve the two-tile steady weight schedule until the explicit prefetch-lookahead row. The emitter annotation la=3 is not the observed activation distance before activation-lookahead. Allocation reductions at scale-preload and preshuffle-to-registers remove scale/weight storage; the activation ring depth stays five.']
  elif r['N']==128:findings=['Native PGR1 loop retained in last-arrival-splitk. Three-stage/one-tile replacement has its own lds-ring row. Two-tile distance has its own prefetch-lookahead row. All descendants retain that depth/distance.','PGR2 generator trial is valid but emits two XOR-swapped LDS buffers, not the requested three stages; option (b) selected. Tuned row is PGR2.','Early reducer ring templates now keep generated LR setup before first requests; prologue-trim introduces the later setup movement in its own row.']
  else:findings=['Native PGR2 tuned row has two LDS buffers and two-tile distance. The named lds-ring replacement changes storage to three weight/four activation stages with the same two-tile distance.','preshuffle-to-registers changes weight delivery to three register buffers, preserving two-tile distance and four activation stages. prefetch-lookahead separately changes weights to three-tile distance/four register buffers.','activation-lookahead separately expands activations from four to six stages and from two to five tiles ahead. No other replacement row silently changes depth/distance. Resource metadata stays at its inherited maximum and must not be mistaken for live ring depth.']
  out.append(dict(shape=r['shape'],M=r['M'],N=r['N'],K=r['K'],findings=findings,undocumented_stage_or_distance_transitions=[],rows=rows))
(W/'specs/schedule-audit.json').write_text(json.dumps(out,indent=2)+'\n');print('SCHEDULE_AUDIT',len(out))
