# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Full fixed-K unroll of generated PGR2; retain two LDS stages and stores."""
import re

def unroll(s,K):
    start=s.index('label_LoopBeginL:');end=s.index('label_SkipMainloop:',start)
    region=s[start:end]
    bodies=[]
    for c in [0,1]:
        a=region.index(f'/* MAINLOOP_C{c} start */');b=region.index(f'/* MAINLOOP_C{c} end */',a)+len(f'/* MAINLOOP_C{c} end */')
        body=region[a:b];assert not re.search(r'^\w+:',body,re.M),body
        bodies.append(body)
    count=K//256-2;assert count>0
    expanded=['label_LoopBeginL:',f'/* split5998: full {K//256}-tile unroll; generated PGR2 LDS stages and NGLL/NLL retained */']
    for t in range(count):
        expanded += [f'/* straight-line generated K tile {t} */',bodies[t%2],'s_sub_u32 s[sgprLoopCounterL], s[sgprLoopCounterL], 1']
    if count%2:expanded+=['s_branch label_ExitC0 // final odd tile uses generated C0 exit']
    else:expanded+=['s_branch label_SkipMainloop // final even tile uses generated C1 exit']
    return s[:start]+'\n'.join(expanded)+'\n'+s[end:]
