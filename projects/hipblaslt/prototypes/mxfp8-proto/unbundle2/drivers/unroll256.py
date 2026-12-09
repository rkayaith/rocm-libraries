# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
from pathlib import Path
import re

def emit(p,dst):
 s=p.read_text();start=s.index('s_mov_b32 s89, 0',s.index('/* ===== s25600 ring:'));end=s.index('/* ===== end s25600 ring ===== */',start)
 # Retain branch-to-SkipToEnd after final MFMA, but give fixed and generic paths separate joins.
 main=s[s.index('label_R_Main:',start)+len('label_R_Main:\n'):s.index('label_R_D2:',start)];main=main[:main.index('s_sub_u32 s94, s94, 1')]
 d2=s[s.index('label_R_D2:',start)+len('label_R_D2:\n'):s.index('label_R_D1:',start)]
 d1=s[s.index('label_R_D1:',start)+len('label_R_D1:\n'):end]
 # The original terminal branch is retained only after the complete fixed body.
 d1=re.sub(r'^s_branch label_SkipToEnd[^\n]*\n','',d1,flags=re.M)
 out=[]
 for t,z in enumerate([main]*22+[d2,d1]):
  z=re.sub(r'^s_add_u32 s8[89], s8[89], 49152[^\n]*\ns_cmp_eq_u32 s8[89], 147456\ns_cselect_b32 s8[89], 0, s8[89]\n','',z,flags=re.M)
  z=re.sub(r'\bs89\b',str(t%3*49152),z);z=re.sub(r'\bs88\b',str((t+2)%3*49152),z)
  z=re.sub(r's_add_u32 (s\d+|m0), (\d+), (\d+)',lambda m:f's_mov_b32 {m[1]}, {int(m[2])+int(m[3])}',z)
  out.append(f'/* unbundle2: constant preshuffled LDS K tile {t} */\n'+z)
 fast='s_cmp_eq_u32 s[sgprLoopCounterL], 24\ns_cbranch_scc0 label_UNB256_Rolled\n'+''.join(out)+'s_branch label_SkipToEnd\nlabel_UNB256_Rolled:\n'
 dst.write_text(s[:start]+fast+s[start:])
