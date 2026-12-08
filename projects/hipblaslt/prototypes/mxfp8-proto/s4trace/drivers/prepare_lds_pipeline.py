# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Pipeline all sixteen contiguous output LDS reads before their stores.

Retain the bank-swizzled LDS transpose and exact output layout. Each read owns four distinct registers v20-v83; issue all16 reads, then use exact lgkmcnt15..0 readiness before each vector store, preserving store order/addresses. Independent plain/nt store policies test transport on the new output layout.
"""
from pathlib import Path
import json,hashlib,difflib,subprocess as sp
w=Path(__file__).resolve().parents[1];p=w/'kernels/lds-output-fixed.s';t=p.read_text();a=t.index('v_and_b32 v1, 31, v0',t.index('// s4trace shape-specialized LDS output'));b=t.index('s_endpgm',a)
q=t[a:b];lines=q.splitlines(True);pre=[];stores=[];n=0
for l in lines:
 if l.startswith('ds_read_b128 v[20:23]'):
  pre.append(l.replace('v[20:23]',f'v[{20+4*n}:{23+4*n}]'));stores.extend([f's_waitcnt lgkmcnt({15-n}) // exact output read readiness\n',f'buffer_store_dwordx4 v[{20+4*n}:{23+4*n}], v8, s[64:67], 0 offen sc1\n','v_add_u32 v8, 819200, v8\n']);n+=1
 elif l.startswith(('s_waitcnt lgkmcnt(0)','buffer_store_dwordx4','v_add_u32 v8, 819200')):continue
 elif l.startswith('s_waitcnt vmcnt(0)'):continue
 else:pre.append(l)
assert n==16;s=t[:a]+''.join(pre+stores)+ 's_waitcnt vmcnt(0)\n'+t[b:]
r=json.loads((w/'specs/lds-output-manifest.json').read_text())[0];r['id']='s4trace-lds-pipeline'
for name,out in [('lds-output-pipeline',s),('lds-output-plain',t.replace('0 offen sc1\n','0 offen\n')),('lds-output-nt',t.replace('0 offen sc1\n','0 offen nt\n'))]:
 src=w/'kernels'/f'{name}.s';dst=w/'kernels'/f'{name}-fixed.s';src.write_text(out);src.with_suffix('.diff').write_text(''.join(difflib.unified_diff(t.splitlines(True),out.splitlines(True),fromfile=str(p.relative_to(w)),tofile=str(src.relative_to(w)))))
 (w/'specs'/f'{name}-lineage.json').write_text(json.dumps(dict(parent=str(p.relative_to(w)),parent_sha256=hashlib.sha256(p.read_bytes()).hexdigest(),output=str(src.relative_to(w)),output_sha256=hashlib.sha256(src.read_bytes()).hexdigest(),description=__doc__),indent=2)+'\n')
 sp.run(['python','patches/hazscan.py','fix',str(src),str(dst)],check=True);sp.run(['python','patches/hazscan.py','scan',str(dst),'--json',f'specs/{name}-hazards.json'],check=True);sp.run(['clang','-x','assembler','-target','amdgcn-amd-amdhsa','-mcpu=gfx950','-mcode-object-version=4','-c',str(dst),'-o',f'results/build/{name}.o'],check=True);dst.with_suffix('.diff').write_text(''.join(difflib.unified_diff(src.read_text().splitlines(True),dst.read_text().splitlines(True),fromfile=str(src.relative_to(w)),tofile=str(dst.relative_to(w)))))
 label=name.replace('-','_');r['variants'].insert(-1,dict(label=label,spec=f'{label}=plain:/workspace/kernels/{dst.name}:3200:8196:block=512,info0=0,nosk=1',sha256=hashlib.sha256(dst.read_bytes()).hexdigest()))
r['path_rows']=[dict(label=v['label'],description='hipBLASLt default (`hipb_mm`)' if v['label']=='prod' else v['label'].replace('_',' '),produced_by='generated (TensileLite)' if v['label']=='prod' else 'hand-patched assembly') for v in r['variants']];(w/'specs/lds-pipeline-manifest.json').write_text(json.dumps([r],indent=2)+'\n');print('LDS_PIPELINE_PREPARED')
