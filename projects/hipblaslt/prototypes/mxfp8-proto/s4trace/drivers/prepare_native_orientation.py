# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Test FlyDSL's native token-as-MFMA-A orientation, with a compatible LDS output transpose.

Swap both data/scale operands and their selectors in every useful MFMA, including inherited final tiles. The accumulator's four elements now span token rows rather than weight rows. Pack neighboring tokens in a column-major, bank-swizzled 128KiB LDS tile. Natural output threads read eight neighboring weight pairs and select the appropriate token halfwords into four BF16 dwords. Keep all compute loads, waits, barriers and register lifetimes unchanged. Fixed HIP M=25600 N=8192 K=6144 only.
"""
from pathlib import Path
import re,json,hashlib,difflib,subprocess as sp
w=Path(__file__).resolve().parents[1];p=w/'kernels/static-a-ring-phase-fixed.s';t=p.read_text()
def transpose(m):
 l=m[0];x=re.match(r'(v_mfma_scale\S+ acc\[\d+:\d+\], )(v\[\d+:\d+\]), (v\[\d+:\d+\]), (acc\[\d+:\d+\]), (v\d+), (v\d+)(.*)',l);assert x,l
 rest=re.sub(r'(op_sel(?:_hi)?:)\[(\d),(\d)\]',lambda n:n[1]+'['+n[3]+','+n[2]+']',x[7]);return x[1]+x[3]+', '+x[2]+', '+x[4]+', '+x[6]+', '+x[5]+rest
swapped=re.sub(r'^v_mfma_scale[^\n]+',transpose,t,flags=re.M)
ls=['// s4trace native-orientation LDS output transpose','s_setprio 0','s_waitcnt vmcnt(0) lgkmcnt(0)','s_barrier','s_mov_b64 exec, -1','v_and_b32 v1, 15, v0','v_lshrrev_b32 v2, 4, v0','v_and_b32 v2, 3, v2','v_lshrrev_b32 v3, 6, v0','v_and_b32 v4, 1, v3','v_lshrrev_b32 v3, 1, v3','v_lshlrev_b32 v3, 5, v3','v_lshlrev_b32 v2, 1, v2','v_add_u32 v2, v2, v3','v_lshlrev_b32 v4, 7, v4','v_add_u32 v1, v1, v4']
for T in range(4):
 for W in range(8):
  g=4*(W+8*T)
  ls += [f'v_add_u32 v5, {16*W}, v1',f'v_add_u32 v6, {8*T}, v2','v_and_b32 v7, 2, v6','v_lshlrev_b32 v7, 3, v7','v_xor_b32 v6, v6, v7','v_lshrrev_b32 v7, 3, v5','v_xor_b32 v7, v5, v7','v_and_b32 v7, 31, v7','v_xor_b32 v6, v6, v7','v_lshlrev_b32 v6, 2, v6','v_lshlrev_b32 v5, 9, v5','v_or_b32 v6, v6, v5']
  ls += [f'v_accvgpr_read_b32 v{20+i}, acc{g+i}' for i in range(4)]
  ls += ['v_cvt_pk_bf16_f32 v24, v20, v21','v_cvt_pk_bf16_f32 v25, v22, v23','ds_write_b32 v6, v24','v_xor_b32 v7, 4, v6','ds_write_b32 v7, v25']
ls += ['s_waitcnt lgkmcnt(0)','s_barrier','s_mov_b64 s[64:65], s[48:49]','s_mov_b32 s66, BufferOOB','s_mov_b32 s67, Srd127_96','s_lshl_b32 s68, s2, 9','s_mul_i32 s69, s3, 13107200','s_add_u32 s68, s68, s69','s_add_u32 s64, s64, s68','s_addc_u32 s65, s65, 0','v_and_b32 v1, 31, v0','v_lshrrev_b32 v2, 5, v0','s_mov_b32 s70, 51200','v_mul_lo_u32 v8, s70, v2','v_lshlrev_b32 v3, 4, v1','v_add_u32 v8, v8, v3','v_and_b32 v9, 1, v2','v_cmp_eq_u32 vcc, 0, v9','v_mov_b32 v9, 0x07060302','v_mov_b32 v10, 0x05040100','v_cndmask_b32 v9, v9, v10, vcc','v_lshlrev_b32 v3, 3, v1','v_lshrrev_b32 v2, 1, v2']
for j in range(16):
 ls += [f'v_add_u32 v4, {8*j}, v2','v_and_b32 v5, 2, v4','v_lshlrev_b32 v5, 3, v5','v_xor_b32 v4, v4, v5','v_xor_b32 v5, v3, v1','v_and_b32 v5, 31, v5','v_xor_b32 v4, v4, v5','v_lshlrev_b32 v4, 2, v4','v_lshlrev_b32 v5, 9, v3','v_or_b32 v4, v4, v5']
 for i in range(8):ls += [f'v_xor_b32 v5, {512*i+4*i}, v4',f'ds_read_b32 v{20+i}, v5']
 ls += ['s_waitcnt lgkmcnt(0)']+[f'v_perm_b32 v{28+i}, v{21+2*i}, v{20+2*i}, v9' for i in range(4)]+['buffer_store_dwordx4 v[28:31], v8, s[64:67], 0 offen sc1','v_add_u32 v8, 819200, v8']
ls += ['s_waitcnt vmcnt(0)','s_endpgm','// inherited output path below'];epi='\n'.join(ls)+'\n'
# Also keep original MFMA compute with compatible output repacking as an independent cost control.
s=swapped.replace('label_Summation_End_6:\n','label_Summation_End_6:\n'+epi,1)
name='native-token-orientation';src=w/'kernels'/f'{name}.s';dst=w/'kernels'/f'{name}-fixed.s';src.write_text(s);src.with_suffix('.diff').write_text(''.join(difflib.unified_diff(t.splitlines(True),s.splitlines(True),fromfile=str(p.relative_to(w)),tofile=str(src.relative_to(w)))))
(w/'specs'/f'{name}-lineage.json').write_text(json.dumps(dict(parent=str(p.relative_to(w)),parent_sha256=hashlib.sha256(p.read_bytes()).hexdigest(),output=str(src.relative_to(w)),output_sha256=hashlib.sha256(src.read_bytes()).hexdigest(),description=__doc__),indent=2)+'\n')
sp.run(['python','patches/hazscan.py','fix',str(src),str(dst)],check=True);sp.run(['python','patches/hazscan.py','scan',str(dst),'--json',f'specs/{name}-hazards.json'],check=True);sp.run(['clang','-x','assembler','-target','amdgcn-amd-amdhsa','-mcpu=gfx950','-mcode-object-version=4','-c',str(dst),'-o',f'results/build/{name}.o'],check=True);dst.with_suffix('.diff').write_text(''.join(difflib.unified_diff(src.read_text().splitlines(True),dst.read_text().splitlines(True),fromfile=str(src.relative_to(w)),tofile=str(dst.relative_to(w)))))
r=json.loads((w/'specs/lds-output-manifest.json').read_text())[0];r['id']='s4trace-native-orientation';r['variants'].insert(-1,dict(label='native_token_orientation',spec=f'native_token_orientation=plain:/workspace/kernels/{dst.name}:3200:8196:block=512,info0=0,nosk=1',sha256=hashlib.sha256(dst.read_bytes()).hexdigest()));r['path_rows']=[dict(label=v['label'],description='hipBLASLt default (`hipb_mm`)' if v['label']=='prod' else v['label'].replace('_',' '),produced_by='generated (TensileLite)' if v['label']=='prod' else 'hand-patched assembly') for v in r['variants']];(w/'specs/native-orientation-manifest.json').write_text(json.dumps([r],indent=2)+'\n');print('NATIVE_ORIENTATION_PREPARED')
