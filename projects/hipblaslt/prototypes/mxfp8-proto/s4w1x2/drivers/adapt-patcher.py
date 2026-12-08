# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
from pathlib import Path
p=Path(__file__).parent/'patch-dtv.py';s=p.read_text()
s=s.replace('all("v18, v68" in l for l in mfma)','all("v26, v76" in l for l in mfma)')
a=s.index('def mf(t, buf=0):');b=s.index('\n\nissued =',a)
s=s[:a]+'''def mf(t, buf=0):
    o=[]
    for j in range(4):
        half=(j//2) != NEG; ar=ABUF+16*t+8*half
        br=(212 if buf else 36)+8*j
        sa,sb=(244,245) if buf else (18,68)
        ac='0:3' if j%2==0 else '4:7'
        o.append(f'v_mfma_scale_f32_16x16x128_f8f6f4 acc[{ac}], v[{ar}:{ar+7}], v[{br}:{br+7}], acc[{ac}], v{sa}, v{sb} op_sel:[0,{j%2}] op_sel_hi:[{j//2},{j//2}] cbsz:0 blgp:0')
    return o
''' +s[b:]
s=s.replace('((2, 8), (3, 10), (4, 13), (5, 16))','((2, 15), (3, 17), (4, 21), (5, 24))')
s=s.replace('bs.append(l)','bs.append(l.replace(", s13 offen", ", s56 offen"))')
s=s.replace('f"s_cmp_eq_u32 s[sgprLoopCounterL], {NT}"','"s_mov_b32 s56, s13 // generated B soffset", f"s_cmp_eq_u32 s[sgprLoopCounterL], {NT}"')
s=s.replace('l.startswith("s_mul_i32 s56, 0x10, s[sgprStrideB1J]")','l.startswith("s_mul_i32 s13, 0x10, s[sgprStrideB1J]")')
s=s.replace('l.startswith("v_xor_b32 v17, v16, v17")','"B: flip xor mask" in l')
# Limit seg at end of LR offset (new v18 XOR expression).
s=s.replace('"B: flip xor mask" in l','l.startswith("v_xor_b32 v18, v17, v18")')
s=s.replace('seg = [l for l in L[g0:r1 + 1] if l.strip() and not l.startswith("//")]','seg = [re.sub(r"\\bs14\\b", "s57", re.sub(r"\\bs13\\b", "s56", l)) for l in L[g0:r1 + 1] if l.strip() and not l.startswith("//")]')
p.write_text(s)
