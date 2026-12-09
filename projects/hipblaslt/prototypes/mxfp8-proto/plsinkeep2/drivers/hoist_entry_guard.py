# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Prefetch exact eligibility operands while entry weights are issued."""
from pathlib import Path
import re,json,hashlib
W=Path(__file__).resolve().parents[1];rs=json.loads((W/'specs/manifest.json').read_text());r=next(r for r in rs if r['M']==25600)
r['variants']=[v for v in r['variants'] if v['label']!='probe_load_spread']
v=next(v for v in r['variants'] if v['label']=='plain_output_store');v.update(label='probe_plain_output_store',spec=v['spec'].replace('plain_output_store=','probe_plain_output_store=',1),diagnostic_only=True,kernel_path='kernels/'+r['shape']+'-plain_output_store.s',compared_to='specialized_guarded_epilogue')
r['path_rows']=[q for q in r['path_rows'] if q['label']!='plain_output_store']
for name in ['specialized_guarded_epilogue','n25600_spro','terminal_wait_trim','plain_output_store']:
 p=W/'kernels'/f'{r["shape"]}-{name}.s';s=p.read_text();a=s.index('/* PLSKEEP exact specialized-entry guard;');b=s.index('/* s25600b specialized prologue:',a);guard=s[a:b]
 loads='s_load_dwordx8 s[76:83], s[sgprKernArgAddress:sgprKernArgAddress+1], 160\ns_load_dword s84, s[sgprKernArgAddress:sgprKernArgAddress+1], 208\n';assert guard.count(loads)==1
 guard=guard.replace(loads+'s_waitcnt lgkmcnt(0)\n','');s=s[:a]+guard+s[b:];marker='/* s25600b early weights:';a=s.index(marker)
 s=s[:a]+'/* PLSKEEP prefetch exact eligibility pointer/activation fields while early weights issue */\n'+loads+s[a:];p.write_text(s)
 for v in r['variants']:
  if str(p).replace(str(W),'/workspace') in v['spec']:v['sha256']=hashlib.sha256(s.encode()).hexdigest()
r['final']='specialized_guarded_epilogue';r['id']='plsinkeep2-preserved-32_6144_25600'
source=next(v for v in r['variants'] if v['label']==r['final']);r['variants'].append(dict(source,label='probe_load_spread',spec=source['spec'].replace(r['final']+'=','probe_load_spread=',1),diagnostic_only=True,kernel_path='kernels/'+r['shape']+'-'+r['final']+'.s',compared_to=r['final']))
(W/'specs/manifest.json').write_text(json.dumps(rs,indent=2)+'\n');print('ENTRY_GUARD_PREFETCH_PRESERVED')
