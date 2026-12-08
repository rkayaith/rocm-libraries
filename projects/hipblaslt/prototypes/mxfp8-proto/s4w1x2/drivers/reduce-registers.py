# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
from pathlib import Path
p=Path(__file__).parent/'fast.py';s=p.read_text()
s=s.replace("assert (128 if DU==256 else 256) + (16 if DU==256 else 32)*NB <= 512", "assert 128 + (DU//16)*NB <= 256")
s=s.replace("ABUF, VOFF, VST = (128 if DU==256 else 256), 20, 21", "ABUF, VOFF, VST = 128, 20, 21")
s=s.replace('B1, SA1, SB1 = (70,102,104) if DU==256 else (100,170,174)','B1, SA1, SB1 = 70,102,104').replace('SA0,SB0=(18,68) if DU==256 else (164,168)','SA0,SB0=18,68').replace('ACC = 256 if DU==256 else 384','ACC = 256')
a=s.index('def lr(t, buf):');b=s.index('\n\ndef lwait',a)
s=s[:a]+'''def lr(u, buf):
    t,h=divmod(u,DU//256)
    b0=B1 if buf else 36
    sa,sb=(SA1,SB1) if buf else (SA0,SB0)
    o=[f'v_add_u32 v1, {t*STAGE+8192*h}, v8',f'v_add_u32 v2, {t*STAGE+8192*h}, v10']
    if not CS:o.append(f'v_add_u32 v3, {t*STAGE}, v13')
    if not SP:o.append(f'v_add_u32 v4, {t*STAGE}, v16')
    sc=[]
    if CS:sc.append(f'ds_read_b64 v[{sa}:{sa+1}], v13 offset:{t*DU//32+8*h} // compact MXSA: 256-K operand half')
    else:sc.append(f'ds_read_b32 v{sa}, v3 offset:{256*h} // MXSA')
    if SP:sc.append(f'ds_read_b32 v{sb}, v16 offset:{t*DU+256*h} // MXSB panel')
    else:sc.append(f'ds_read_b32 v{sb}, v4 offset:{256*h} // MXSB')
    if LGP:o+=sc;LQ.extend([(u,'S')]*len(sc))
    for j,off in enumerate((0,2048,4096,6144)):
        o +=[f'ds_read_b128 v[{b0+8*j}:{b0+8*j+3}], v1 offset:{off}',f'ds_read_b128 v[{b0+8*j+4}:{b0+8*j+7}], v2 offset:{off}']
        LQ.extend([(u,j)]*2)
    if not LGP:o+=sc;LQ.extend([(u,'S')]*len(sc))
    return o
''' +s[b:]
a=s.index('def mf(t, buf):');b=s.index('\n\nWAITS =',a)
s=s[:a]+'''def mf(u, buf):
    t,h=divmod(u,DU//256)
    bbase=B1 if buf else 36
    sa,sb=(SA1,SB1) if buf else (SA0,SB0)
    abase=ABUF+(DU//16)*(t%NB)+16*h
    o=[]
    for j in range(4):
        kh=j//2; ar=abase+8*kh; br=bbase+8*j
        acc='0:3' if j%2==0 else '4:7'
        sr=sa+kh if CS else sa
        aoshi=0 if CS else kh
        if VACC:
            dest='v[24:27]' if j%2==0 else 'v[28:31]'; c='0' if u==0 and kh==0 else dest
        else: dest=f'acc[{acc}]';c=dest
        o.append(f'v_mfma_scale_f32_16x16x128_f8f6f4 {dest}, v[{ar}:{ar+7}], v[{br}:{br+7}], {c}, v{sr}, v{sb} op_sel:[0,{j%2}] op_sel_hi:[{aoshi},{kh}] cbsz:0 blgp:0')
    return o
''' +s[b:]
a=s.index('def step(t):');b=s.index('\n\nif O[\'stamp\']',a)
s=s[:a]+'''def step(u):
    t,h=divmod(u,DU//256)
    if h:return lr(u,u%2)
    n=t+LA;due=n<NT and n not in DONE_A
    if due:DONE_A.add(n)
    a=wdtv(n) if due and O['aw']=='pre' else []
    if RAMP:nbs=[x for x in range(NT) if x not in done_b][:RAMP[t+1] if t+1<len(RAMP) else 0]
    else:nbs=[t+LB] if t+LB<NT and t+LB not in done_b else []
    done_b.update(nbs)
    bb=[x for z in nbs for x in bs(z)] if O['bo']=='pre' else []
    w=waitlr(t)
    b=wdtv(n) if due and O['aw']=='post' else []
    b2=[x for z in nbs for x in bs(z)] if O['bo']=='post' else []
    return a+bb+w+b+b2+lr(u,u%2)
''' +s[b:]
s=s.replace('for t in range(NT):\n    nxt = t + 1 < NT','for t in range(NT*(DU//256)):\n    nxt = t + 1 < NT*(DU//256)')
s=s.replace('for kh in range(2*HALVES):','for kh in range(4):').replace('kh == HALVES and LRP','kh == 2 and LRP').replace('out.extend(m[:HALVES])','out.extend(m[:2])').replace('out.extend(m[HALVES:])','out.extend(m[2:])')
p.write_text(s)
