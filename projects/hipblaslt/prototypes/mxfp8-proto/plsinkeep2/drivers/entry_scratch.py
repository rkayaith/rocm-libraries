# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Entry guards use scratch that does not alias the persistent weight SRD/offset."""
from pathlib import Path
import json,re,hashlib
W=Path('/workspace');rs=json.loads((W/'specs/manifest.json').read_text());r=next(r for r in rs if r['M']==25600)
for label in ['specialized_guarded_epilogue','n25600_spro']:
 p=W/'kernels'/f'{r["shape"]}-{label}.s';s=p.read_text();a=s.index('/* PLSKEEP exact specialized-entry guard;');b=s.index('/* s25600b specialized prologue:',a);q=s[a:b]
 q=q.replace('s[88:95]','s[76:83]').replace('s_load_dword s100,','s_load_dword s88,')
 for x in reversed(range(88,96)):q=re.sub(r'\bs'+str(x)+r'\b','s'+str(x-12),q)
 # s88 activation became76 in the previous mapping: load it in s84 instead.
 q=q.replace('s_load_dword s76,','s_load_dword s84,').replace('s_or_b32 s76, s76, s100','s_or_b32 s76, s76, s84')
 s=s[:a]+q+s[b:];p.write_text(s)
 for v in r['variants']:
  if v['label']==label or (label=='n25600_spro' and v['label']=='probe_load_spread'):v['sha256']=hashlib.sha256(s.encode()).hexdigest()
(W/'specs/manifest.json').write_text(json.dumps(rs,indent=2)+'\n');print('ENTRY_SCRATCH_FIXED')
