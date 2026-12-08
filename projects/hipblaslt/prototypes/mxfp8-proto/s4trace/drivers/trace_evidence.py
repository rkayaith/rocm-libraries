# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
from pathlib import Path
import json,statistics as st,sys
primary=sys.argv[2] if len(sys.argv)>2 else 'k_loop_unroll4';w=Path(sys.argv[1]);d=w/'results'/(sys.argv[3] if len(sys.argv)>3 else 'tile-alignment');rs=json.loads((d/'tile-summary.json').read_text());out={};samples=[]
for target in [primary,'flydsl']:
 ds=[r for r in rs if r['target']==target];keys=set().union(*(r['classes'] for r in ds));out[target]=dict(traces=len(ds),wave_counts=[r['waves'] for r in ds],steady_tile_cycles=[r['steady_tile_cycles_median'] for r in ds],classes={k:dict(issue_gap=st.mean(r['classes'].get(k,{}).get('issue_gap_cycles_mean',0) for r in ds),decoder_stall=st.mean(r['classes'].get(k,{}).get('decoder_stall_cycles_mean',0) for r in ds)) for k in keys})
 p=sorted(d.glob(target+'-*-tiles.json'))[0];a=json.loads(p.read_text());waves=a['waves']
 first=waves[0]['tiles'][16];isa=[];previous=None
 for e in first['events']:
  if e.get('code_index')!=previous or not e['instruction'].startswith('s_barrier'):isa.append(e['instruction'])
  previous=e.get('code_index')
 (w/'kernels'/(target+'-Ktile16-ISA.txt')).write_text('\n'.join(isa)+'\n');(w/'results'/(target+'-Ktile16-events.json')).write_text(json.dumps(first,indent=2)+'\n')
 for simd in range(4):
  candidates=[q for q in waves if q['simd']==simd]
  for q in candidates[:2]:
   tile=q['tiles'][16];mf=[e for e in tile['events'] if e['instruction'].startswith('v_mfma_scale')];bars=[e for e in tile['events'] if e['instruction'].startswith('s_barrier')];dma=[e for e in tile['events'] if ' lds' in e['instruction'] and e['instruction'].startswith('buffer_load')];lds=[e for e in tile['events'] if e['instruction'].startswith('ds_read')]
   samples.append(dict(target=target,simd=simd,wave=q['file'],tile=16,K_start=2048,cycles=tile['cycles'],MFMA_partition_starts=[mf[i]['cycle'] for i in [0,8,16,24]],barriers=[dict(cycle=e['cycle'],stall=e['decoder_stall_cycles']) for e in bars],DMA_cycles=[e['cycle'] for e in dma],LDS_read_cycles=[e['cycle'] for e in lds]))
rank=[]
for k in out[primary]['classes']:
 a=out[primary]['classes'][k];b=out['flydsl']['classes'].get(k,dict(issue_gap=0,decoder_stall=0));rank.append(dict(instruction_class=k,issue_gap_difference=a['issue_gap']-b['issue_gap'],decoder_stall_difference=a['decoder_stall']-b['decoder_stall']))
rank.sort(key=lambda r:-r['decoder_stall_difference']);payload=dict(comparison=out,ranked_instruction_classes=rank,decoder_barrier_note='The decoder emits an issue event (type 11) and wait event (type 9) for the same barrier code_index. They are one ISA instruction; static tile ISA dumps omit the adjacent duplicate, and event/stall data retains both.',representative_all_SIMD_wave_pairs=samples,scope='Selected CU1/SE0 only. The normalized reference is first MFMA of each DU128 tile; later loads and LDS reads may prefetch a different K tile. Wave issue-gap and stall fields overlap across waves and cannot be added to predict whole-GPU time.')
(w/'results'/('final-trace-evidence.json' if len(sys.argv)>3 else 'trace-evidence.json')).write_text(json.dumps(payload,indent=2)+'\n');print(json.dumps(rank,indent=2))
