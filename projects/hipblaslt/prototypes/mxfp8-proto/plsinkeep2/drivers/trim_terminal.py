# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Measure only redundant final-operand waits beyond preserved fused NLL."""
from pathlib import Path
import re,json,hashlib,difflib
W=Path(__file__).resolve().parents[1];rs=json.loads((W/'specs/manifest.json').read_text());r=next(r for r in rs if r['M']==25600)
# Direct entry showed no gain after the entry guard was preserved. Keep a built
# paired removal probe; remove it from the actual chain.
v=next(v for v in r['variants'] if v['label']=='n25600_spro');v.update(diagnostic_only=True,kernel_path='kernels/'+r['shape']+'-n25600_spro.s',compared_to='specialized_guarded_epilogue');v['label']='probe_direct_entry';v['spec']=v['spec'].replace('n25600_spro=','probe_direct_entry=',1)
r['path_rows']=[q for q in r['path_rows'] if q['label']!='n25600_spro']
# New final derives from the preceding real row, without the redundant direct entry.
parent='specialized_guarded_epilogue';p=W/'kernels'/f'{r["shape"]}-{parent}.s';s=p.read_text();a=s.index('label_KEEP_SpecializedEligible:');b=s.index('label_KEEP_Generic_DTV:',a);body=s[a:b]
# Operand reads, last activation barrier and own-wave weight waits are already
# retired before the final launch guard; the generated LR/GR waits and input
# barriers are redundant. Keep every LDS output-staging wait/barrier and store.
cut=body.index('/* D SRD:');front=body[:cut];tail=body[cut:]
front,n=re.subn(r'^s_waitcnt (?:lgkmcnt|vmcnt)\(0\)[^\n]*\n','',front,flags=re.M);assert n==4,n
front,m=re.subn(r'^s_barrier[^\n]*\n','',front,flags=re.M);assert m==3,m
front,k=re.subn(r'^s_nop 1[^\n]*alpha >= numSgprPreload[^\n]*\n','',front,flags=re.M);assert k==1,k
s=s[:a]+front+tail+s[b:];out=W/'kernels'/f'{r["shape"]}-terminal_wait_trim.s';out.write_text(s);out.with_suffix('.diff').write_text(''.join(difflib.unified_diff(p.read_text().splitlines(True),s.splitlines(True),fromfile=str(p.relative_to(W)),tofile=str(out.relative_to(W)))))
source=next(v for v in r['variants'] if v['label']==parent);new=dict(source,label='terminal_wait_trim',spec=source['spec'].replace(parent+'=','terminal_wait_trim=',1).replace(str(p).replace(str(W),'/workspace'),str(out).replace(str(W),'/workspace')),sha256=hashlib.sha256(s.encode()).hexdigest())
r['variants']=[x for x in r['variants'] if x['label']!='probe_load_spread'];idx=next(i for i,x in enumerate(r['variants']) if x.get('diagnostic_only'));r['variants'].insert(idx,new)
r['variants'].append(dict(new,label='probe_load_spread',spec=new['spec'].replace('terminal_wait_trim=','probe_load_spread=',1),diagnostic_only=True,kernel_path=str(out.relative_to(W)),compared_to='terminal_wait_trim'))
r['path_rows'].append(dict(label='terminal_wait_trim',description='epilogue-trim: remove already-retired final operand waits and three redundant input barriers; preserve fused BF16 conversion and all LDS output-store synchronization',produced_by='hand-patched assembly',kernel_path=str(out.relative_to(W))))
r['final']='terminal_wait_trim';r['id']='plsinkeep2-complete-32_6144_25600'
(W/'specs/manifest.json').write_text(json.dumps(rs,indent=2)+'\n');print('TERMINAL_WAIT_TRIM',n,m,k)
