# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Test write-through plus nontemporal output against identical plain/nt stores."""
from pathlib import Path
import json, hashlib, difflib, subprocess as sp
w=Path(__file__).resolve().parents[1]
r=json.loads((w/'specs/output-address-manifest.json').read_text())[0]
vm={v['label']:v for v in r['variants']}
parent=vm['output_address'];p=w/parent['spec'].split(':')[1].removeprefix('/workspace/')
t=p.read_text();a=t.index('// s4trace shape-specialized LDS output');b=t.index('s_endpgm',a)
q=t[a:b];assert q.count('buffer_store_dwordx4')==16
r=dict(r,id='s4trace-output-policy')
r['variants']=[vm[k] for k in ['prod','output_address','output_address_nt','four_final']]
for label,hint in [('output_address_sc1','sc1'),('output_address_sc1nt','sc1 nt')]:
 s=t[:a]+''.join(l.rstrip()+' '+hint+'\n' if l.startswith('buffer_store_dwordx4') else l for l in q.splitlines(True))+t[b:]
 raw=w/'kernels'/(label.replace('_','-')+'.s');dst=raw.with_name(raw.stem+'-fixed.s');raw.write_text(s)
 raw.with_suffix('.diff').write_text(''.join(difflib.unified_diff(t.splitlines(True),s.splitlines(True),fromfile=str(p.relative_to(w)),tofile=str(raw.relative_to(w)))))
 (w/'specs'/(label+'-lineage.json')).write_text(json.dumps(dict(parent=str(p.relative_to(w)),parent_sha256=parent['sha256'],output=str(raw.relative_to(w)),output_sha256=hashlib.sha256(raw.read_bytes()).hexdigest(),description=__doc__,store_hint=hint),indent=2)+'\n')
 sp.run(['python','patches/hazscan.py','fix',str(raw),str(dst)],check=True)
 sp.run(['python','patches/hazscan.py','scan',str(dst),'--json',f'specs/{label}-hazards.json'],check=True)
 sp.run(['clang','-x','assembler','-target','amdgcn-amd-amdhsa','-mcpu=gfx950','-mcode-object-version=4','-c',str(dst),'-o',f'results/build/{label}.o'],check=True)
 dst.with_suffix('.diff').write_text(''.join(difflib.unified_diff(raw.read_text().splitlines(True),dst.read_text().splitlines(True),fromfile=str(raw.relative_to(w)),tofile=str(dst.relative_to(w)))))
 r['variants'].insert(-1,dict(label=label,spec=f'{label}=plain:/workspace/kernels/{dst.name}:3200:8196:block=512,info0=0,nosk=1',sha256=hashlib.sha256(dst.read_bytes()).hexdigest()))
r.pop('final',None)
r['path_rows']=[dict(label=v['label'],description=v['label'].replace('_',' '),produced_by='generated (TensileLite)' if v['label']=='prod' else 'hand-patched assembly') for v in r['variants']]
(w/'specs/output-policy-manifest.json').write_text(json.dumps([r],indent=2)+'\n')
print('OUTPUT_POLICY_PREPARED')
