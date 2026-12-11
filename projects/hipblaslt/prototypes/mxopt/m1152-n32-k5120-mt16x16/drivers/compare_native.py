# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Compare native instruction streams in each independently generated hot block."""
from pathlib import Path
import json,difflib,re,sys
from hazscan import disassemble,parse
W=Path(__file__).resolve().parents[1];out=[]
for M in [1152,1792]:
 sources=[W/'reference-hand'/f'32_5120_{M}-old_schedule.s',W/'span-trim'/str(M)/'copy_issue_order-plsin1.s']
 streams=[]
 for p in sources:
  s=p.read_text();ins,labels=parse(disassemble(p));lines=s.splitlines()
  ranges={}
  for name,start,end in [('early','label_Preload_Offset_Start:','v_mov_b32 v60, 1'),('loop','consume K tile 0','s_branch label_Summation_End_0'),('store','label_Summation_End_0:','s_endpgm')]:
   a=s.index(start);b=s.index(end,a)+len(end);lo=s[:a].count('\n')+1;hi=s[:b].count('\n')+1
   # Branch addresses differ with generic code retained; retain operation and operands only.
   ranges[name]=[re.sub(r's_cbranch_scc([01]) .*',r's_cbranch_scc\1 TARGET',x['text']) for x in ins if x['line'] and lo<=x['line']<=hi]
  streams.append(ranges)
 record=dict(M=M,blocks={})
 for name in streams[0]:
  a,b=[x[name] for x in streams];diff=''.join(difflib.unified_diff([x+'\n' for x in a],[x+'\n' for x in b],fromfile='hand',tofile='generated'))
  (W/'evidence'/f'native-{M}-{name}.diff').write_text(diff);record['blocks'][name]=dict(hand_instructions=len(a),generated_instructions=len(b),identical=a==b,diff=f'native-{M}-{name}.diff')
 out.append(record)
(W/'evidence/native-comparison.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
