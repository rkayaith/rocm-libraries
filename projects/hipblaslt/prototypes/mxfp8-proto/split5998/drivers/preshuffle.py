# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Change only global weight storage to COL16_4R16; keep LDS maps/read paths."""
import re
from project import fastsplit

def mapping(v,K,tmp):
    a,b,c,d=range(tmp,tmp+4)
    magic=(2**32+K-1)//K
    # All addresses are 16-byte aligned. This reciprocal is exact at every
    # relevant chunk for these finite shapes (checked exhaustively below).
    return f'''/* split5998: COL16_4R16 global offset, original LDS lane map */
v_mov_b32 v{d}, {magic}
v_mul_hi_u32 v{a}, v{d}, v{v}
v_mov_b32 v{d}, {K}
v_mul_lo_u32 v{b}, v{d}, v{a}
v_sub_u32 v{b}, v{v}, v{b}
v_lshrrev_b32 v{c}, 4, v{a}
v_mov_b32 v{d}, {16*K}
v_mul_lo_u32 v{c}, v{d}, v{c}
v_and_b32 v{d}, 15, v{a}
v_lshlrev_b32 v{d}, 4, v{d}
v_lshrrev_b32 v{b}, 4, v{b}
v_lshlrev_b32 v{b}, 8, v{b}
v_add3_u32 v{v}, v{c}, v{d}, v{b}
'''

def check_mapping(M,K):
    magic=(2**32+K-1)//K
    for raw in range(0,M*K,16):
        row=(raw*magic)>>32
        assert row==raw//K,(raw,row)
        kr=raw-row*K
        col=(row//16)*(16*K)+(row%16)*16+(kr//16)*256
        assert col//(16*K)==row//16
    return dict(M=M,K=K,chunks=M*K//16,reciprocal=magic,exact=True)

def preshuffle(s,M,N,K):
    if '/* regw: generated A DTL offsets' in s:
        before,f,after=fastsplit(s);begin=f.index('/* weights K tile ')
        f=f[:begin]+mapping(9,K,100)+mapping(20,K,100)+f[begin:]
        # The buffer immediate offsets add to both global and LDS addresses.
        # Subtract the extra global offset from m0 to retain the raw LDS map.
        pat=r'^(buffer_load_dwordx4 v(?:9|20), s\[88:91\], 0 offen offset:)128([^\n]*)$'
        f,n=re.subn(pat,r's_sub_u32 m0, m0, 1920 // keep generated LDS destination\n\g<1>2048\2',f,flags=re.M);assert n
        f=f.replace('s_add_u32 s88, s88, 256','s_add_u32 s88, s88, 4096')
        return before+f+after
    # The two generated global offsets differ by 8 raw rows. Extra scalar
    # row-group offsets are multiples of 16*K, unchanged by COL16_4R16.
    vs,tmp=([1,2],92) if N==512 else ([8,9],160)
    a=s.index('/* PRELOOP start */')+len('/* PRELOOP start */')
    s=s[:a]+'\n'+''.join(mapping(v,K,tmp) for v in vs)+s[a:]
    pat=r'^(buffer_load_dwordx4 v(?:'+ '|'.join(str(v) for v in vs) +r'), s\[sgprSrdA:sgprSrdA\+3\], (?:0|s\d+) offen offset:)128([^\n]*)$'
    s,n=re.subn(pat,r's_sub_u32 m0, m0, 1920 // keep generated LDS destination\n\g<1>2048\2',s,flags=re.M);assert n
    s=s.replace('s_add_u32 s[sgprSrdA], s[sgprSrdA], 256','s_add_u32 s[sgprSrdA], s[sgprSrdA], 4096')
    return s
