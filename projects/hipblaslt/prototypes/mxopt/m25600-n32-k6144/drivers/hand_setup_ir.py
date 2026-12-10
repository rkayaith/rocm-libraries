# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Optional hand counterfactual for unused store setup interleaved with final MFMAs."""
from pathlib import Path
import sys,json,hashlib
sys.path.insert(0,str(Path(__file__).resolve().parent))
from hand_cost_ir import W,decode,text_bytes
from paths import inspect

def main():
 src=W/'reference-hand/32_6144_25600-term_trim-dual.s';raw=src.read_text().splitlines(keepends=True);selected=set(inspect(src,'hand')['executed_lines'])
 mfmas=[i for i in sorted(selected) if raw[i-1].startswith('v_mfma')];first,last=mfmas[-8],mfmas[-1]
 flag=next(i for i in range(first-5,first) if raw[i-1].strip().startswith('s_mov_b32 s[sgprPostLoopFusedStore], 1'))
 folder=W/'hand-setup-ir';folder.mkdir(exist_ok=True);rs=[]
 for name in ['baseline','lean-unused-store-setup']:
  ns=[decode(line) for line in raw];omitted=[]
  if name!='baseline':
   for i in range(first,last+1):
    s=raw[i-1].strip()
    if s.startswith('s_'):ns[i-1].omitted=True;omitted.append(i)
   ns[flag-1].omitted=True;omitted.append(flag)
   assert len(set(omitted)&selected)==8,(omitted,selected)
  p=folder/(name+'.s');p.write_text(''.join(n.emit() for n in ns));b=text_bytes(p)
  if name=='baseline':assert b==text_bytes(src),'store-setup baseline changed .text'
  rs.append(dict(name=name,source_sha256=hashlib.sha256(p.read_bytes()).hexdigest(),text_sha256=hashlib.sha256(b).hexdigest(),omitted_lines=omitted,selected_instructions_removed=len(set(omitted)&selected)))
 (W/'evidence/round2-hand-setup-ir-records.json').write_text(json.dumps(dict(baseline_text_identical=True,variants=rs),indent=2)+'\n');print('HAND_SETUP_IR_PASS')
if __name__=='__main__':main()
