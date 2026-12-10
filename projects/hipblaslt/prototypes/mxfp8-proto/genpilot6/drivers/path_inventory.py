# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Count an explicitly selected exact-launch CFG path; this is not a hardware trace."""
from pathlib import Path
import re,json,collections,hashlib
W=Path('/workspace')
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
   if any(t in target for t in ('Fallback','Reject','Ordinary','GenericFinal','GenericStoreSetup')):take=False
   elif target.startswith('label_NoBranch') or target=='label_StaticGrid_CloseDone':take=True
   else:raise AssertionError(('unclassified exact-launch conditional',p,pc,s))
   decisions.append(dict(line=pc,target=target,taken=take))
   if take:pc=labels[target]
  if op=='s_setpc_b64':
   assert long_target,(pc,s)
   pc=labels[long_target];long_target=None
 counts=collections.Counter(s.split()[0] for _,s in seen)
 return dict(path=str(p.relative_to(W)),sha256=hashlib.sha256(p.read_bytes()).hexdigest(),kind=kind,instructions=len(seen),branches=sum(n for op,n in counts.items() if op.startswith('s_cbranch') or op in ('s_branch','s_setpc_b64')),mfmas=sum(n for op,n in counts.items() if op.startswith('v_mfma')),global_loads=sum(n for op,n in counts.items() if op.startswith('buffer_load')),lds_reads=sum(n for op,n in counts.items() if op.startswith('ds_read')),stores=sum(n for op,n in counts.items() if op.startswith('buffer_store')),sgpr_count=int(re.search(r'\.sgpr_count:\s*(\d+)',p.read_text())[1]),vgpr_count=int(re.search(r'\.vgpr_count:\s*(\d+)',p.read_text())[1]),lds_bytes=int(re.search(r'\.group_segment_fixed_size:\s*(\d+)',p.read_text())[1]),opcounts=counts,conditional_decisions=decisions,executed_lines=[n for n,_ in seen])
a=[inspect(W/'kernels/epilogue_trim_final-plsin1.s','generated'),inspect(W/'reference-ready2/32_1280_4096-epilogue_trim_final.s','READY2')]
assert all(q['mfmas']==20 for q in a),[(q['kind'],q['mfmas']) for q in a]
(W/'results/path-inventory.json').write_text(json.dumps(dict(method='Static expected path for alpha1/beta0, null optional pointers and the accepted exact launch; explicit branch assumptions, not hardware tracing.',kernels=a),indent=2)+'\n')
print('PATH_INVENTORY',[(q['kind'],q['instructions'],q['branches'],q['mfmas']) for q in a],flush=True)
