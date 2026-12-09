# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Count the exact serial-versus-ring instruction schedule and resources."""
from pathlib import Path
import json,re,hashlib
from project import fastsplit
W=Path(__file__).resolve().parents[1];out=[]
for r in json.loads((W/'specs/manifest.json').read_text())+json.loads((W/'specs/small-manifest.json').read_text()):
 d=dict(shape=r['shape'],K_tiles=r['K']//256,schedules={})
 for n in ['fixed_rolled','specialized','unroll','generic_ring','ring_step']:
  s=(W/'kernels'/f'{r["shape"]}-{n}.s').read_text();p,f,a=fastsplit(s)
  begin=re.search(r'/\* (?:weights|B \+ scales|activations) K tile',f).start();end=f.index('s_nop 7\n',begin);body=f[begin:end];mult=r['K']//256 if n in ['fixed_rolled','specialized'] else 1
  loads=re.findall(r'^/\* (?:weights|B \+ scales|activations) K tile (\d+)',body,re.M)
  barriers=len(re.findall(r'^s_barrier',body,re.M))*mult+(r['K']//256 if 'label_UNB_KLoop' in f else 0)
  waits=re.findall(r'^s_waitcnt vmcnt\((\d+)\).*',body,re.M)
  d['schedules'][n]=dict(source_sha256=hashlib.sha256(s.encode()).hexdigest(),descriptor_lds_bytes=int(re.search(r'\.amdhsa_group_segment_fixed_size (\d+)',s)[1]),descriptor_vgprs=int(re.search(r'\.amdhsa_next_free_vgpr (\d+)',s)[1]),dynamic_operand_barriers=barriers,dynamic_full_vmcnt_waits=waits.count('0')*mult,static_vmcnt_waits=waits,operand_issue_order=loads,rolled='label_UNB_KLoop' in f)
 out.append(d)
(W/'specs/schedule-audit.json').write_text(json.dumps(out,indent=2)+'\n')
print('SCHEDULE_AUDIT',len(out))
