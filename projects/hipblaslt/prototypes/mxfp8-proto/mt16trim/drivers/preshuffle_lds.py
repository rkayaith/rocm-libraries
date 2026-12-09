# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""AIHPBLAS-5998 COL16_4R16 weights retain two-stage direct-to-LDS loads."""
import re
from dtv import dtv

def preshuffle_lds(ring_source):
    s=dtv(ring_source)
    s=s.replace('// mt16chain preshuffle-to-registers: AIHPBLAS-5998 layout, two weight buffers', '// mt16trim AIHPBLAS-5998-preshuffle: COL16_4R16 weights through two LDS stages')
    start=s.index('// mt16trim AIHPBLAS-5998-preshuffle:')
    end=s.index('/* PRELOOP start */',start)
    region=s[start:end]
    region=region.replace('v_lshlrev_b32 v1, 4, v0','v_lshlrev_b32 v1, 4, v0\nv_mov_b32 v61, v1',1)
    # The DTL buffer immediate also contributes to the LDS destination; m0 covers only the four-load group.
    # DTL writes exactly the bytes that DTV places in each lane's 64 weight registers.
    for t in range(5):
        pos=region.index(f'// W{t} preshuffled ->')
        block_end=region.index('s_addc_u32 s61, s61, 0\n',pos)
        for _ in range(3):block_end=region.index('s_addc_u32 s61, s61, 0\n',block_end+1)
        block_end+=len('s_addc_u32 s61, s61, 0\n')
        block=region[pos:block_end]
        loads=list(re.finditer(r'^buffer_load_dwordx4 .*$',block,re.M));assert len(loads)==16
        for i,match in reversed(list(enumerate(loads))):
            line=re.sub(r'v\[\d+:\d+\], ','',match[0],count=1)+' lds'
            block=block[:match.start()]+f's_mov_b32 m0, {(t%2)*34816+(i//4)*4096}\n'+line+block[match.end():]
        region=region[:pos]+block+region[block_end:]
        pos=region.index(f'// consume K tile {t}\n')
        barrier=region.index('s_barrier\n',pos)+len('s_barrier\n')
        reads=''.join(f'ds_read_b128 v[{64+i*4}:{67+i*4}], v61 offset:{(t%2)*34816+i*1024}\n' for i in range(16))
        region=region[:barrier]+reads+region[barrier:]
    # No weight register ring: every iteration reads weights from its LDS stage into the same operand registers.
    for t in [1,3]:
        a=region.index(f'// consume K tile {t}\n');b=region.index(f'// consume K tile {t+1}\n') if t<4 else len(region)
        body=region[a:b]
        body=re.sub(r'(v_mfma_scale_.*?, )v\[(\d+):(\d+)\]',lambda m:m[1]+f'v[{int(m[2])-64}:{int(m[3])-64}]',body)
        region=region[:a]+body+region[b:]
    s=s[:start]+region+s[end:]
    # The retained activation register bank ends at v255, exactly as in DTV. Only weights move through LDS.
    return s
