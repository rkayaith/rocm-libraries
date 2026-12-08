# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Shape-specialized bank-swizzled LDS output repacking; original MFMA orientation.

For HIP M=25600 N=8192 K=6144, wave=(weight128,token64). Pack neighboring weight results into BF16 pairs in 128 KiB LDS, then read contiguous eight-weight vectors on natural token-major output threads. The swizzle XORs weight chunks with token XOR token>>3, preserving each four-word vector. Drain operand reads and synchronize before reuse, then drain all output LDS writes and synchronize before reads. Preserve the old epilogue text behind the specialized s_endpgm for source comparison.
"""
from pathlib import Path
import json,hashlib,difflib,subprocess as sp
w=Path(__file__).resolve().parents[1];p=w/'kernels/static-a-ring-phase-fixed.s';t=p.read_text();ls=['// s4trace shape-specialized LDS output transpose','s_setprio 0','s_waitcnt vmcnt(0) lgkmcnt(0)','s_barrier','s_mov_b64 exec, -1','v_and_b32 v1, 15, v0','v_lshrrev_b32 v2, 4, v0','v_and_b32 v2, 3, v2','v_lshrrev_b32 v3, 6, v0','v_and_b32 v4, 1, v3','v_lshrrev_b32 v3, 1, v3','v_lshlrev_b32 v3, 6, v3','v_add_u32 v1, v1, v3','v_lshlrev_b32 v4, 4, v4','v_lshrrev_b32 v5, 1, v2','v_or_b32 v4, v4, v5','v_and_b32 v2, 1, v2','v_lshlrev_b32 v2, 3, v2']
for T in range(4):
 ls += [f'v_add_u32 v5, {16*T}, v1','v_lshrrev_b32 v6, 3, v5','v_xor_b32 v6, v5, v6','v_and_b32 v6, 31, v6','v_xor_b32 v6, v4, v6','v_lshlrev_b32 v6, 4, v6','v_lshlrev_b32 v5, 9, v5','v_or_b32 v6, v6, v5',f'v_or_b32 v{30+T}, v6, v2']
for T in range(4):
 for W in range(8):
  g=4*(W+8*T)
  ls += [f'v_xor_b32 v7, {32*W}, v{30+T}']
  ls += [f'v_accvgpr_read_b32 v{20+i}, acc{g+i}' for i in range(4)]
  ls += ['v_cvt_pk_bf16_f32 v24, v20, v21','v_cvt_pk_bf16_f32 v25, v22, v23','ds_write_b64 v7, v[24:25]']
ls += ['s_waitcnt lgkmcnt(0)','s_barrier','s_mov_b64 s[64:65], s[48:49]','s_mov_b32 s66, BufferOOB','s_mov_b32 s67, Srd127_96','s_lshl_b32 s68, s2, 9','s_mul_i32 s69, s3, 13107200','s_add_u32 s68, s68, s69','s_add_u32 s64, s64, s68','s_addc_u32 s65, s65, 0','v_and_b32 v1, 31, v0','v_lshrrev_b32 v2, 5, v0','s_mov_b32 s70, 51200','v_mul_lo_u32 v8, s70, v2','v_lshlrev_b32 v3, 4, v1','v_add_u32 v8, v8, v3']
for j in range(16):
 ls += [f'v_add_u32 v4, {16*j}, v2','v_lshrrev_b32 v5, 3, v4','v_xor_b32 v5, v4, v5','v_and_b32 v5, 31, v5','v_xor_b32 v5, v1, v5','v_lshlrev_b32 v5, 4, v5','v_lshlrev_b32 v4, 9, v4','v_or_b32 v5, v5, v4','ds_read_b128 v[20:23], v5','s_waitcnt lgkmcnt(0)','buffer_store_dwordx4 v[20:23], v8, s[64:67], 0 offen sc1','v_add_u32 v8, 819200, v8']
ls += ['s_waitcnt vmcnt(0)','s_endpgm','// inherited epilogue retained below'];s=t.replace('label_Summation_End_6:\n','label_Summation_End_6:\n'+'\n'.join(ls)+'\n',1)
name='lds-output';src=w/'kernels'/f'{name}.s';dst=w/'kernels'/f'{name}-fixed.s';src.write_text(s);src.with_suffix('.diff').write_text(''.join(difflib.unified_diff(t.splitlines(True),s.splitlines(True),fromfile=str(p.relative_to(w)),tofile=str(src.relative_to(w)))))
(w/'specs'/f'{name}-lineage.json').write_text(json.dumps(dict(parent=str(p.relative_to(w)),parent_sha256=hashlib.sha256(p.read_bytes()).hexdigest(),output=str(src.relative_to(w)),output_sha256=hashlib.sha256(src.read_bytes()).hexdigest(),description=__doc__),indent=2)+'\n')
sp.run(['python','patches/hazscan.py','fix',str(src),str(dst)],check=True);sp.run(['python','patches/hazscan.py','scan',str(dst),'--json',f'specs/{name}-hazards.json'],check=True);sp.run(['clang','-x','assembler','-target','amdgcn-amd-amdhsa','-mcpu=gfx950','-mcode-object-version=4','-c',str(dst),'-o',f'results/build/{name}.o'],check=True);dst.with_suffix('.diff').write_text(''.join(difflib.unified_diff(src.read_text().splitlines(True),dst.read_text().splitlines(True),fromfile=str(src.relative_to(w)),tofile=str(dst.relative_to(w)))))
r=json.loads((w/'specs/output-permlane-manifest.json').read_text())[0];r['id']='s4trace-lds-output';r['variants']=[v for v in r['variants'] if v['label'] in ['prod','static_a_ring_phase','output_permlane_pipeline','four_final']];r['variants'].insert(-1,dict(label='lds_output',spec=f'lds_output=plain:/workspace/kernels/{dst.name}:3200:8196:block=512,info0=0,nosk=1',sha256=hashlib.sha256(dst.read_bytes()).hexdigest()));r['path_rows']=[dict(label=v['label'],description='hipBLASLt default (`hipb_mm`)' if v['label']=='prod' else v['label'].replace('_',' '),produced_by='generated (TensileLite)' if v['label']=='prod' else 'hand-patched assembly') for v in r['variants']];(w/'specs/lds-output-manifest.json').write_text(json.dumps([r],indent=2)+'\n');print('LDS_OUTPUT_PREPARED')
