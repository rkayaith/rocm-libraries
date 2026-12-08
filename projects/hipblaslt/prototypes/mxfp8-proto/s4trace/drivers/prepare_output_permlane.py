# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Replace output LDS gathers with a register-only lane permutation network.

The existing gather maps lane groups [0,1,2,3] to [0,2,2,0]. Two self-swaps (XOR32 then XOR16) followed by restoring groups zero/two implement the exact same map. Keep the subsequent cross-register XOR32 swap and every output address/guard/conversion unchanged. Scratch v4-v7 is below the first nonedge accumulator staging register v20. Only the nonedge region is patched.
"""
from pathlib import Path
import json,hashlib,difflib,subprocess as sp,re
w=Path(__file__).resolve().parents[1];parent=w/'kernels/static-a-ring-phase-fixed.s';t=parent.read_text();a=t.index('label_GW_B0_FD0_VW4_GSU1_NonEdge:');b=t.index('label_GW_B0_FD0_VW4_GSU1_NonEdgeEnd:');q=t[a:b];assert '.set vgprValuC' not in q
pattern='\n'.join(f'ds_bpermute_b32 v{v}, v14, v{v}                      // perm dword {v-10}' for v in range(10,14));assert q.count(pattern)==16,q.count(pattern)
ls=[]
for v in range(10,14):ls.append(f'v_mov_b32 v{v-6}, v{v} // preserve original output lane')
for v in range(10,14):ls.append(f'v_permlane32_swap_b32 v{v}, v{v}')
for v in range(10,14):ls.append(f'v_permlane16_swap_b32 v{v}, v{v}')
ls+=['s_mov_b32 s62, 0x0000ffff','s_mov_b32 s63, 0xffff0000']
for v in range(10,14):ls.append(f'v_cndmask_b32 v{v}, v{v}, v{v-6}, s[62:63] // restore lane groups zero/two')
q=q.replace(pattern,'\n'.join(ls));q=q.replace('s_waitcnt lgkmcnt(0)                               // wait for ds_bpermute (lgkmcnt=0)','// register-only permutation: no LDS completion wait');out=t[:a]+q+t[b:];src=w/'kernels/output-permlane.s';dst=w/'kernels/output-permlane-fixed.s';src.write_text(out);src.with_suffix('.diff').write_text(''.join(difflib.unified_diff(t.splitlines(True),out.splitlines(True),fromfile=str(parent.relative_to(w)),tofile=str(src.relative_to(w)))))
(w/'specs/output-permlane-lineage.json').write_text(json.dumps(dict(parent=str(parent.relative_to(w)),parent_sha256=hashlib.sha256(parent.read_bytes()).hexdigest(),output=str(src.relative_to(w)),output_sha256=hashlib.sha256(src.read_bytes()).hexdigest(),description=__doc__,gathers=16),indent=2)+'\n')
sp.run(['python','patches/hazscan.py','fix',str(src),str(dst)],check=True);sp.run(['python','patches/hazscan.py','scan',str(dst),'--json','specs/output-permlane-hazards.json'],check=True);sp.run(['clang','-x','assembler','-target','amdgcn-amd-amdhsa','-mcpu=gfx950','-mcode-object-version=4','-c',str(dst),'-o','results/build/output-permlane.o'],check=True);dst.with_suffix('.diff').write_text(''.join(difflib.unified_diff(src.read_text().splitlines(True),dst.read_text().splitlines(True),fromfile=str(src.relative_to(w)),tofile=str(dst.relative_to(w)))))
r=json.loads((w/'specs/grouping-manifest.json').read_text())[0];r['id']='s4trace-output-permlane';r['variants']=[v for v in r['variants'] if v['label'] in ['prod','static_a_ring_phase','four_final']];r['variants'].insert(-1,dict(label='output_permlane',spec='output_permlane=plain:/workspace/kernels/output-permlane-fixed.s:3200:8196:block=512,info0=0,nosk=1',sha256=hashlib.sha256(dst.read_bytes()).hexdigest()));r['path_rows']=[dict(label=v['label'],description='hipBLASLt default (`hipb_mm`)' if v['label']=='prod' else v['label'].replace('_',' '),produced_by='generated (TensileLite)' if v['label']=='prod' else 'hand-patched assembly') for v in r['variants']];(w/'specs/output-permlane-manifest.json').write_text(json.dumps([r],indent=2)+'\n');print('OUTPUT_PERMLANE_PREPARED')
