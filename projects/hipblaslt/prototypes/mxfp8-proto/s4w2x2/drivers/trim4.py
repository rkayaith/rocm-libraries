# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Guard the generated single-GEMM preload path and issue remaining argument loads immediately."""
from pathlib import Path
import argparse
p=argparse.ArgumentParser();p.add_argument('src');p.add_argument('dst');a=p.parse_args()
s=Path(a.src).read_text();anchor='label_Preload_Offset_Start:\n';assert s.count(anchor)==1
body='''s_cmp_eq_u32 s2, 1 // prologue-trim: preloaded one GEMM, ordinary argument domain
s_cbranch_scc0 label_TR4_Generic
s_add_u32 s[sgprKernArgAddress], s[sgprKernArgAddress], 16
s_addc_u32 s[sgprKernArgAddress+1], s[sgprKernArgAddress+1], 0
s_load_dword s23, s[sgprKernArgAddress:sgprKernArgAddress+1], 28
s_load_dwordx16 s[24:39], s[sgprKernArgAddress:sgprKernArgAddress+1], 32
s_load_dwordx16 s[40:55], s[sgprKernArgAddress:sgprKernArgAddress+1], 96
s_mov_b32 s56, 1
s_mov_b32 s57, 0
s_mov_b32 s58, s3
s_mov_b64 s[16:17], s[6:7]
s_mov_b64 s[18:19], s[8:9]
s_mov_b64 s[20:21], s[10:11]
s_mov_b32 s22, s12
s_mov_b32 s[sgprWGM], s4
s_mov_b32 s59, s5
s_branch label_common_kernel_entry
label_TR4_Generic:
'''
Path(a.dst).write_text(s.replace(anchor,anchor+body))
