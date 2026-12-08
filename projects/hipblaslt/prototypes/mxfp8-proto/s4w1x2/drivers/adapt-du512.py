# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
from pathlib import Path
p=Path(__file__).parent/'fast.py';s=p.read_text()
s=s.replace("O = dict(waves=", "O = dict(du='256', waves=")
s=s.replace("NTK = KB // 256", "DU = int(O['du']); assert DU in (256,512)\nHALVES=DU//128\nNTK = KB // DU")
s=s.replace('STAGE = 8192 if (CS and SP) else 20480','STAGE = 32*DU if (CS and SP) else (20480 if DU==256 else 36864)\nBBASE=0x2000 if DU==256 else 0x4000')
s=s.replace('assert NT * STAGE + (0x2000 if STAGE == 8192 else 0)', 'assert NT * STAGE + (BBASE if CS and SP else 0)')
s=s.replace('assert 128 + 16 * NB <= 256','assert (128 if DU==256 else 256) + (16 if DU==256 else 32)*NB <= 512')
s=s.replace('ABUF, VOFF, VST = 128, 20, 21', 'ABUF, VOFF, VST = (128 if DU==256 else 256), 20, 21')
s=s.replace('B1, SA1, SB1 = 70, 102, 104','B1, SA1, SB1 = (70,102,104) if DU==256 else (100,170,174)\nSA0,SB0=(18,68) if DU==256 else (164,168)')
s=s.replace('ACC = 256','ACC = 256 if DU==256 else 384')
s=s.replace("'MT32x32x256' in '\\n'.join(L[:400])", "f'MT32x32x{DU}' in '\\n'.join(L[:400])")
s=s.replace('ROWS * NT * 256','ROWS * NT * DU').replace('16 * NT * 256','16 * NT * DU')
s=s.replace("issued.append((('A', t), 4))", "issued.append((('A', t), DU//64))")
s=s.replace('r = ABUF + 16 * (t % NB)','r = ABUF + (DU//16) * (t % NB)')
s=s.replace('r + 15}', 'r + DU//16-1}')
s=s.replace('for q in range(4)] + [\'s_add_u32 s88, s88, 4096\'', "for q in range(DU//64)] + [f's_add_u32 s88, s88, {16*DU}'")
s=s.replace("e('v_add_u32 v104, 0x2000, v104')", "e(f'v_add_u32 v104, {BBASE}, v104')")
s=s.replace("e('s_mov_b32 s94, 0x4000')", "e(f's_mov_b32 s94, {2*BBASE}')")
s=s.replace("e('v_add_u32 v16, 0x4800, v101 // MXSB LR offset')", "e(f'v_add_u32 v16, {2*BBASE+0x800}, v101 // MXSB LR offset')")
s=s.replace("e('s_add_u32 s66, s93, 0x2000 // LWB B (own role)')", "e(f's_add_u32 s66, s93, {BBASE} // LWB B (own role)')")
s=s.replace("e('s_add_u32 s65, s93, 0x4000 // LWB MXSA')", "e(f's_add_u32 s65, s93, {2*BBASE} // LWB MXSA')")
s=s.replace("e('s_add_u32 s64, s93, 0x4800 // LWB MXSB')", "e(f's_add_u32 s64, s93, {2*BBASE+0x800} // LWB MXSB')")
s=s.replace('f\'{0x2000 + 1024 * w}\'', "f'{BBASE + 1024 * w}'")
s=s.replace('for mo, off, so in ((0, 0, \'0\'), (3968, 128, \'0\'), (2048, 0, \'s56\'), (6016, 128, \'s56\')):', "for mo, off, so in [(3968*h+2048*tok,128*h,'0' if tok==0 else 's56') for tok in range(2) for h in range(HALVES)]:")
s=s.replace('0x2000 + 1024 * w + t * STAGE', 'BBASE + 1024 * w + t * STAGE')
s=s.replace("body += ['s_add_u32 s76, s76, 256'", "body += [f's_add_u32 s76, s76, {DU}'")
s=s.replace("body += ['s_add_u32 s80, s80, 256'", "body += [f's_add_u32 s80, s80, {DU}'")
s=s.replace("body += ['s_add_u32 s84, s84, 256'", "body += [f's_add_u32 s84, s84, {DU}'")
s=s.replace('31 * KB + 256','31 * KB + DU')
s=s.replace("sa, sb = (SA1, SB1) if buf else (18, 68)", "sa, sb = (SA1, SB1) if buf else (SA0, SB0)")
s=s.replace("sc.append(f'ds_read_b64 v[{sa}:{sa + 1}], v13 offset:{8 * t} // compact MXSA, K halves in bytes 0 and 4')", "sc.append(f'ds_read_b{DU//4} v[{sa}:{sa+HALVES-1}], v13 offset:{DU//32*t} // compact MXSA: one dword per 128-K slice')")
s=s.replace("sc.append(f'ds_read_b32 v{sa}, v3 offset:0 // MXSA')", "sc.extend(f'ds_read_b32 v{sa+i}, v3 offset:{256*i} // MXSA' for i in range(DU//256))")
s=s.replace("sc.append(f'ds_read_b32 v{sb}, v16 offset:{256 * t} // MXSB panel')", "sc.append(f'ds_read_b32 v{sb}, v16 offset:{DU*t} // MXSB panel') if DU==256 else sc.append(f'ds_read_b64 v[{sb}:{sb+1}], v16 offset:{DU*t} // MXSB panel')")
s=s.replace("sc.append(f'ds_read_b32 v{sb}, v4 offset:0 // MXSB')", "sc.extend(f'ds_read_b32 v{sb+i}, v4 offset:{256*i} // MXSB' for i in range(DU//256))")
s=s.replace('for j, off in enumerate((0, 2048, 4096, 6144)):', 'for j, off in enumerate(range(0,DU*32,2048)):')
a=s.index('def mf(t, buf):');b=s.index('\n\nWAITS =',a)
s=s[:a]+'''def mf(t, buf):
    bbase=B1 if buf else 36
    sa,sb=(SA1,SB1) if buf else (SA0,SB0)
    abase=ABUF+(DU//16)*(t%NB)
    o=[]
    for j in range(2*HALVES):
        h=j//2; ar=abase+8*h; br=bbase+8*j
        acc='0:3' if j%2==0 else '4:7'
        sr=sa+h if CS else sa+h//2
        aoshi=0 if CS else h%2
        bsreg=sb+h//2
        if VACC:
            dest='v[24:27]' if j%2==0 else 'v[28:31]'; c='0' if t==0 and h==0 else dest
        else: dest=f'acc[{acc}]';c=dest
        o.append(f'v_mfma_scale_f32_16x16x128_f8f6f4 {dest}, v[{ar}:{ar+7}], v[{br}:{br+7}], {c}, v{sr}, v{bsreg} op_sel:[0,{j%2}] op_sel_hi:[{aoshi},{h%2}] cbsz:0 blgp:0')
    return o
''' + s[b:]
s=s.replace('for kh in range(4):','for kh in range(2*HALVES):').replace('kh == 2 and LRP', 'kh == HALVES and LRP')
s=s.replace('out.extend(m[:2])','out.extend(m[:HALVES])').replace('out.extend(m[2:])','out.extend(m[HALVES:])')
s=s.replace("lds = int(O['lds'] or (0x2000 + NT * STAGE if STAGE == 8192 else NT * STAGE))", "lds = int(O['lds'] or (BBASE+NT*STAGE if CS and SP else NT*STAGE))")
s=s.replace("vg = int(O['vg'] or (256 if O['vacc'] == '1' else ACC + 8))", "vg = int(O['vg'] or (ACC if O['vacc'] == '1' else ACC + 8))")
p.write_text(s)
