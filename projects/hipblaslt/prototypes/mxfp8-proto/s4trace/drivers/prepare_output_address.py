# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Simplify natural-layout output LDS addressing with exact fixed-shape XOR increments.

Each output thread has token0 in0..15 and chunk in0..31. For token=token0+16*j, the token field and swizzle change by XOR mask8192*j | (((j&1)*16 XOR2*j)*16). Compute the j0 address once, then one v_xor replaces eight VALU address instructions for each of sixteen output vectors. Every LDS byte address and global store remains exactly equal. This is an arithmetic reduction beyond the FlyDSL-derived schedule changes.
"""
from pathlib import Path
import json,re,hashlib,difflib,subprocess as sp
w=Path(__file__).resolve().parents[1];r=json.loads((w/'specs/final-manifest.json').read_text())[0];vm={v['label']:v for v in r['variants']};r=dict(r,id='s4trace-output-address');r['variants']=[v for v in r['variants'] if v['label'] in ['prod','lds_output','output_nt_natural','four_final']]
# Exhaustively establish equality for every thread, vector and swizzled word before assembly.
for serial in range(512):
 token0=serial>>5;chunk=serial&31;base=token0*512+(chunk^((token0^(token0>>3))&31))*16
 for j in range(16):
  token=token0+16*j;old=token*512+(chunk^((token^(token>>3))&31))*16;mask=8192*j|(((j&1)*16^(2*j))*16);assert base^mask==old
for name,label,parentlabel in [('output-address','output_address','lds_output'),('output-address-nt','output_address_nt','output_nt_natural')]:
 parent=vm[parentlabel];p=w/parent['spec'].split(':')[1].removeprefix('/workspace/');t=p.read_text();a=t.index('v_and_b32 v1, 31, v0',t.index('// s4trace shape-specialized LDS output'));b=t.index('s_endpgm',a);q=t[a:b]
 pat=r'v_add_u32 v4, (\d+), v2\nv_lshrrev_b32 v5, 3, v4\nv_xor_b32 v5, v4, v5\nv_and_b32 v5, 31, v5\nv_xor_b32 v5, v1, v5\nv_lshlrev_b32 v5, 4, v5\nv_lshlrev_b32 v4, 9, v4\nv_or_b32 v5, v5, v4\n'
 matches=list(re.finditer(pat,q));assert len(matches)==16
 first=matches[0][0]+'v_mov_b32 v11, v5 // invariant output LDS address for token0\n'
 def rep(m):
  j=int(m[1])//16;mask=8192*j|(((j&1)*16^(2*j))*16);return f'v_xor_b32 v5, {mask}, v11 // exact fixed output address j={j}\n'
 q=q[:matches[0].start()]+first+re.sub(pat,rep,q[matches[0].start():]);s=t[:a]+q+t[b:];src=w/'kernels'/f'{name}.s';dst=w/'kernels'/f'{name}-fixed.s';src.write_text(s);src.with_suffix('.diff').write_text(''.join(difflib.unified_diff(t.splitlines(True),s.splitlines(True),fromfile=str(p.relative_to(w)),tofile=str(src.relative_to(w)))))
 (w/'specs'/f'{name}-lineage.json').write_text(json.dumps(dict(parent=str(p.relative_to(w)),parent_sha256=parent['sha256'],output=str(src.relative_to(w)),output_sha256=hashlib.sha256(src.read_bytes()).hexdigest(),description=__doc__,exhaustive_address_checks=512*16),indent=2)+'\n')
 sp.run(['python','patches/hazscan.py','fix',str(src),str(dst)],check=True);sp.run(['python','patches/hazscan.py','scan',str(dst),'--json',f'specs/{name}-hazards.json'],check=True);sp.run(['clang','-x','assembler','-target','amdgcn-amd-amdhsa','-mcpu=gfx950','-mcode-object-version=4','-c',str(dst),'-o',f'results/build/{name}.o'],check=True);dst.with_suffix('.diff').write_text(''.join(difflib.unified_diff(src.read_text().splitlines(True),dst.read_text().splitlines(True),fromfile=str(src.relative_to(w)),tofile=str(dst.relative_to(w)))))
 r['variants'].insert(-1,dict(label=label,spec=f'{label}=plain:/workspace/kernels/{dst.name}:3200:8196:block=512,info0=0,nosk=1',sha256=hashlib.sha256(dst.read_bytes()).hexdigest()))
r['path_rows']=[dict(label=v['label'],description='hipBLASLt default (`hipb_mm`)' if v['label']=='prod' else v['label'].replace('_',' '),produced_by='generated (TensileLite)' if v['label']=='prod' else 'hand-patched assembly') for v in r['variants']];r.pop('final',None);(w/'specs/output-address-manifest.json').write_text(json.dumps([r],indent=2)+'\n');print('OUTPUT_ADDRESS_PREPARED')
