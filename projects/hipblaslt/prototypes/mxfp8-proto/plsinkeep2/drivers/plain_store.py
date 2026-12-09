# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
from pathlib import Path
import re,json,hashlib
W=Path(__file__).resolve().parents[1];rs=json.loads((W/'specs/manifest.json').read_text());r=next(r for r in rs if r['M']==25600)
# Neither wait trim nor direct entry adds a reproducible gain. Keep both probes.
v=next(v for v in r['variants'] if v['label']=='terminal_wait_trim');v.update(label='probe_terminal_wait_trim',spec=v['spec'].replace('terminal_wait_trim=','probe_terminal_wait_trim=',1),diagnostic_only=True,kernel_path='kernels/'+r['shape']+'-terminal_wait_trim.s',compared_to='specialized_guarded_epilogue')
r['path_rows']=[q for q in r['path_rows'] if q['label']!='terminal_wait_trim'];r['variants']=[v for v in r['variants'] if v['label']!='probe_load_spread']
parent='specialized_guarded_epilogue';p=W/'kernels'/f'{r["shape"]}-{parent}.s';s=p.read_text();a=s.index('label_KEEP_SpecializedEligible:');b=s.index('label_KEEP_Generic_DTV:',a);body=s[a:b]
body,n=re.subn(r'^(buffer_store_dwordx4[^\n]*) nt$',r'\1',body,flags=re.M);assert n==2,n
s=s[:a]+body+s[b:];out=W/'kernels'/f'{r["shape"]}-plain_output_store.s';out.write_text(s)
source=next(v for v in r['variants'] if v['label']==parent);new=dict(source,label='plain_output_store',spec=source['spec'].replace(parent+'=','plain_output_store=',1).replace(str(p).replace(str(W),'/workspace'),str(out).replace(str(W),'/workspace')),sha256=hashlib.sha256(s.encode()).hexdigest())
idx=next(i for i,v in enumerate(r['variants']) if v.get('diagnostic_only'));r['variants'].insert(idx,new);r['variants'].append(dict(new,label='probe_load_spread',spec=new['spec'].replace('plain_output_store=','probe_load_spread=',1),diagnostic_only=True,kernel_path=str(out.relative_to(W)),compared_to='plain_output_store'))
r['path_rows'].append(dict(label='plain_output_store',description='output-store-hint: ordinary cache policy for the two fused BF16 stores after whole-line LDS remap',produced_by='hand-patched assembly',kernel_path=str(out.relative_to(W))));r['final']='plain_output_store';r['id']='plsinkeep2-accepted-32_6144_25600'
(W/'specs/manifest.json').write_text(json.dumps(rs,indent=2)+'\n');print('PLAIN_OUTPUT_STORE',n)
