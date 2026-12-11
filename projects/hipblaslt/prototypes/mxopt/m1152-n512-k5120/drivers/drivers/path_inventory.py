# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Static exact-launch paths for raw workgroup0; explicit branch assumptions."""
from pathlib import Path
import re,json,hashlib,collections
W=Path(__file__).resolve().parents[1]
def inspect(p):
 lines=p.read_text().splitlines();labels={l.split(':')[0].strip():i for i,l in enumerate(lines) if re.match(r'^[A-Za-z_][\w]*:',l)};pc=labels['label_common_kernel_entry'];seen=[];decisions=[]
 while True:
  assert len(seen)<20000,(p,pc)
  raw=lines[pc];s=raw.split('//')[0].strip();pc+=1
  if not re.match(r'^(s_|v_|buffer_|ds_)',s):continue
  seen.append((pc,s));op=s.split()[0]
  if op=='s_endpgm':break
  if op=='s_branch':pc=labels[s.split()[1]]
  if op.startswith('s_cbranch'):
   target=s.split()[1]
   if any(t in target for t in ('Reject','Fallback','Native','Exit','MapTail','XccTail')):take=False
   elif 'XcdValid' in target:take=True
   elif 'R512_PreSkip' in target:take=False
   elif 'label_NoBranch' in target or target=='label_GSU_1':take=True
   else:raise AssertionError(('unclassified',p.name,pc,s))
   decisions.append(dict(line=pc,target=target,taken=take))
   if take:pc=labels[target]
  assert op!='s_setpc_b64',('computed branch in selected path',p.name,pc)
 counts=collections.Counter(s.split()[0] for _,s in seen)
 out=dict(path=str(p.relative_to(W)),sha256=hashlib.sha256(p.read_bytes()).hexdigest(),instructions=len(seen),mfmas=sum(n for op,n in counts.items() if op.startswith('v_mfma')),global_loads=sum(n for op,n in counts.items() if op.startswith('buffer_load')),lds_reads=sum(n for op,n in counts.items() if op.startswith('ds_read')),stores=sum(n for op,n in counts.items() if op.startswith('buffer_store')),opcounts=counts,conditional_decisions=decisions,executed_lines=[n for n,_ in seen])
 for field,pattern in [('sgprs',r'\.sgpr_count:\s*(\d+)'),('vgprs',r'\.vgpr_count:\s*(\d+)'),('lds_bytes',r'\.group_segment_fixed_size:\s*(\d+)')]:out[field]=int(re.search(pattern,p.read_text())[1])
 out['next_free_vgpr']=int(re.search(r'\.amdhsa_next_free_vgpr\s+(\d+)',p.read_text())[1])
 (W/'evidence'/f'{p.stem}-selected.txt').write_text('\n'.join(lines[n-1] for n,_ in seen)+'\n');return out
p=inspect(W/'evidence/setup-plsin1.s');h=inspect(W/'hand/512-pipeline_final_compact_old_schedule.s');assert p['mfmas']==h['mfmas']==120,(p['mfmas'],h['mfmas'])
(W/'evidence/path-inventory.json').write_text(json.dumps(dict(method='Static selected exact-launch workgroup0 path after the shared argument preamble; alpha1/beta0/null optionals, mapped WG0=WG1=0. Explicit branch assumptions; no hardware trace.',generated=p,hand=h,instruction_delta=p['instructions']-h['instructions'],opcount_delta={k:p['opcounts'].get(k,0)-h['opcounts'].get(k,0) for k in sorted(p['opcounts'].keys()|h['opcounts'].keys())}),indent=2)+'\n')
print('SELECTED',p['instructions'],h['instructions'],p['instructions']-h['instructions'])
