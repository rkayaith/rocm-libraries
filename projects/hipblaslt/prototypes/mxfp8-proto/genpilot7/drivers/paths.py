# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Count an explicitly selected exact-launch CFG path; this is not a hardware trace."""
from pathlib import Path
import re,json,collections,hashlib
W=Path(__file__).resolve().parents[1]
def inspect(p,kind):
 lines=p.read_text().splitlines();labels={l.split(':')[0].strip():i for i,l in enumerate(lines) if re.match(r'^[A-Za-z_][\w]*:',l)}
 pc=labels['label_Preload_Offset_Start'];seen=[];decisions=[];long_target=None
 while True:
  assert len(seen)<20000,'unexpected loop'
  raw=lines[pc];s=raw.split('//')[0].strip();pc+=1
  if not re.match(r'^(s_|v_|buffer_|ds_)',s):continue
  seen.append((pc,s));op=s.split()[0]
  if op=='s_endpgm':break
  if op=='s_add_i32' and ', label_' in s:long_target=s.split(',')[1].strip()
  if op=='s_branch':pc=labels[s.split()[1]]
  if op.startswith('s_cbranch'):
   target=s.split()[1]
   if target.startswith(('label_SKAlphaCheck','label_RegularSrdInitialization','label_StridedBatchedGemmLoad','label_PLSIN_coordsValid')):
    take=True
   elif target in ('label_Bypass_ArgType3_to_ArgType0_Instance2','label_Preload_HBMArgs','label_Preload_LoadArgsEnd','label_SkipPreloopGR') or target.startswith(('label_LoadExternal','label_Mxfp8ExternalOptionalPointers','label_To_Activation_')):
    take=False
   elif any(t in target for t in ('Fallback','Reject','Ordinary','GenericFinal','GenericStoreSetup','specfirst_invalid')):take=False
   elif target.startswith('label_Load_Bias'):
    # Captured null-bias launch retains f32 BiasType=0: skip other types.
    take=False
   elif target.startswith('label_NoBranch') or target=='label_StaticGrid_CloseDone':take=True
   else:raise AssertionError(('unclassified exact-launch conditional',p,pc,s))
   decisions.append(dict(line=pc,target=target,taken=take))
   if take:pc=labels[target]
  if op=='s_setpc_b64':
   assert long_target,(pc,s)
   pc=labels[long_target];long_target=None
 counts=collections.Counter(s.split()[0] for _,s in seen)
 return dict(path=str(p.relative_to(W)),sha256=hashlib.sha256(p.read_bytes()).hexdigest(),kind=kind,instructions=len(seen),branches=sum(n for op,n in counts.items() if op.startswith('s_cbranch') or op in ('s_branch','s_setpc_b64')),mfmas=sum(n for op,n in counts.items() if op.startswith('v_mfma')),global_loads=sum(n for op,n in counts.items() if op.startswith('buffer_load')),lds_reads=sum(n for op,n in counts.items() if op.startswith('ds_read')),stores=sum(n for op,n in counts.items() if op.startswith('buffer_store')),sgpr_count=int(re.search(r'\.sgpr_count:\s*(\d+)',p.read_text())[1]),vgpr_count=int(re.search(r'\.vgpr_count:\s*(\d+)',p.read_text())[1]),lds_bytes=int(re.search(r'\.group_segment_fixed_size:\s*(\d+)',p.read_text())[1]),opcounts=counts,conditional_decisions=decisions,executed_lines=[n for n,_ in seen])

if __name__=='__main__':
 import sys,difflib
 tag=sys.argv[1] if len(sys.argv)>1 else 'chain1'
 (W/'evidence').mkdir(exist_ok=True);chain=json.loads((W/'specs/chain.json').read_text());out=[]
 for q in chain:
  paths=[]
  for kind,stem in [('generated',f"{tag}-kernels/{q['label']}-plsin1.s"),('hand',f"reference-hand/128_1280_4096-{q['hand_label']}.s")]:
   try:
    a=inspect(W/stem,kind);lines=(W/stem).read_text().splitlines();a['text']=[lines[i-1] for i in a['executed_lines']];paths.append(a);print(q['label'],kind,a['instructions'],a['branches'],a['lds_bytes'],flush=True)
   except Exception as e: print(q['label'],kind,repr(e))
  if len(paths)==2:
   (W/'evidence'/f"{tag}-{q['label']}-path.diff").write_text(''.join(difflib.unified_diff([s+'\n' for s in paths[1]['text']],[s+'\n' for s in paths[0]['text']],fromfile='hand',tofile='generated')))
  out.append(dict(label=q['label'],paths=paths))
 (W/'results'/f'{tag}-paths.json').write_text(json.dumps(out,indent=2)+'\n')
