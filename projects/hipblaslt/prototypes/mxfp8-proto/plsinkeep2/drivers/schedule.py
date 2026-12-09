# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Rebase replacement loops on PLR, dependency-safe SPREAD and aligned scale reads."""
from pathlib import Path
import re,json,hashlib,difflib
W=Path(__file__).resolve().parents[1]
sha=lambda s:hashlib.sha256(s.encode()).hexdigest()
def atoms(s):
    # Keep each m0 setup with its load, and every SRD advance after its last load.
    ls=s.splitlines(True);out=[];p=[]
    for l in ls:
        p.append(l)
        if l.startswith('buffer_load'):out.append(''.join(p));p=[]
    if p:
        if out:out[-1]+=''.join(p)
        else:out=[''.join(p)]
    return out

def spread(s,first,last,refill_start,refill_end):
    a=s.index(refill_start);b=s.index(refill_end,a)
    block=s[a:b];aa=atoms(block);n=sum(x.count('buffer_load') for x in aa)
    if not n:return s
    # Ordered GR atoms spread across all eight MFMA slots. The current operands
    # and refill operands are disjoint: freed LDS stage / older VGPR buffer.
    ss=s[:a]+s[b:];mf=list(re.finditer(r'^v_mfma_scale[^\n]*\n',ss,re.M));assert len(mf)>=8
    mf=mf[:8];buckets=[[] for _ in range(8)]
    for i,x in enumerate(aa):buckets[min(7,i*8//len(aa))].append(x)
    # The original own-wave waits included every younger refill. Subtract the
    # GR atoms not yet issued at that wait's position; preserve oldest loads.
    for j,m in reversed(list(enumerate(mf))):ss=ss[:m.start()]+'/* PLSKEEP native SPREAD slot '+str(j)+' */\n'+''.join(buckets[j])+ss[m.start():]
    # Only DEC (and split-half) waits appear inside replacement tile bodies.
    pos=[m.start() for m in re.finditer(r'^buffer_load[^\n]*',ss,re.M)]
    original_before=sum(l.startswith('buffer_load') for l in s[:s.index('v_mfma_scale')].splitlines())
    def adjust(m):
        p=m.start();issued=sum(x<p for x in pos);delta=original_before-issued
        return m[0].replace('vmcnt('+m[1]+')','vmcnt('+str(max(0,int(m[1])-delta))+')')
    ss=re.sub(r's_waitcnt vmcnt\((\d+)\)[^\n]*(?:dec:|A K-half 1)[^\n]*',adjust,ss)
    return ss

def m256(s):
    # Compact panels keep the same four-byte scale group, now read aligned.
    if 'ds_read_u8 v92, v86' in s:
        s=re.sub(r'v_add_u32 v86, (s\d+), v86',lambda m:'v_lshlrev_b32 v85, 3, v86 // aligned scale byte selector\nv_mov_b32 v86, '+m[1],s)
        # SBV needs v85=lane*4, so use v95 for selector (panel load temporary dead).
        s=s.replace('v_lshlrev_b32 v85, 3, v86 // aligned scale byte selector','v_lshlrev_b32 v95, 3, v86 // aligned scale byte selector')
        s=s.replace('ds_read_u8 v92, v86','ds_read_b32 v92, v86').replace('ds_read_u8 v93, v86','ds_read_b32 v93, v86')
        s=s.replace('v_mul_u32_u24 v92, 0x101, v92','v_lshrrev_b32 v92, v95, v92\nv_and_b32 v92, 255, v92\nv_mul_u32_u24 v92, 0x101, v92').replace('v_mul_u32_u24 v93, 0x101, v93','v_lshrrev_b32 v93, v95, v93\nv_and_b32 v93, 255, v93\nv_mul_u32_u24 v93, 0x101, v93')
    # Rewrite main ring refill, retaining its original two K-half LR banks.
    if 'label_R_Main:' in s:
        a=s.index('label_R_Main:');b=s.index('label_R_D2:',a);blk=s[a:b]
        if '/* refill the freed stage' in blk:
            blk=spread(blk,0,0,'/* refill the freed stage','v_add_u32 v86,');s=s[:a]+blk+s[b:]
    # Unrolled LDS tiles have identical source dependencies to the rolled ring.
    starts=list(re.finditer(r'/\* unbundle2: constant preshuffled LDS K tile \d+ \*/',s))
    for mm in reversed(starts):
        a=mm.start();b=next((x.start() for x in starts if x.start()>a),s.index('label_UNB256_Rolled:',a))
        blk=s[a:b]
        if '/* refill the freed stage' in blk:
            blk=spread(blk,0,0,'/* refill the freed stage','v_add_u32 v86,');s=s[:a]+blk+s[b:]
    # Direct-register refill blocks are spread across all MFMA slots.
    starts=list(re.finditer(r'/\* DTV iteration \d+[^\n]*\*/',s))
    for ii,mm in reversed(list(enumerate(starts))):
        a=mm.start();b=starts[ii+1].start() if ii+1<len(starts) else s.index('/* ===== end DTV fast path',a)
        blk=s[a:b]
        if '/* DTV tile ' in blk:
            # Canonicalize old ILV row before applying the common native placement.
            tail=re.search(r'(?m)^buffer_load[^\n]*DTV A \(interleaved\)',blk)
            if tail:
                ta=tail.start();tb=blk.index('v_mfma_scale',ta)
                late=blk[ta:tb];blk=blk[:ta]+blk[tb:]
                end=blk.index('v_add_u32 v88,');blk=blk[:end]+late+blk[end:]
            blk=spread(blk,0,0,'/* DTV tile ','v_add_u32 v88,');s=s[:a]+blk+s[b:]
    return s

def mt16(s):
    marker='// consume K tile '
    if marker not in s:return s
    start=s.index(marker);end=s.index('label_MT16_DTVUnsupported:',start)
    region=s[start:end];chunks=re.split(r'(?=// consume K tile \d+\n)',region);out=[]
    for c in chunks:
        if not c.startswith(marker):out.append(c);continue
        mf=list(re.finditer(r'^v_mfma_scale[^\n]*\n',c,re.M));assert len(mf)==8
        ds=list(re.finditer(r'^ds_read_b128[^\n]*\n',c,re.M));groups=[[] for _ in range(8)]
        for d in ds:
            vr=int(re.search(r'v\[(\d+)',d[0])[1]);g=(vr-192)//8 if vr>=192 else (vr-64)//8;groups[g].append(d[0])
        # Scale readers already use lane*4 plus multiples of256 and exact byte
        # permutations. Preserve them, then launch the two local-read banks.
        first=mf[0].start();prefix=c[:first]
        prefix=re.sub(r'^ds_read_b128[^\n]*\n','',prefix,flags=re.M)
        # Future activation/scale loads are independent GR atoms into freed LDS.
        bi=prefix.find('// B');bs=''
        if bi>=0:bs=prefix[bi:];prefix=prefix[:bi]
        # Original whole-tile wait now applies just to aligned scale groups.
        prefix+='/* PLSKEEP PLR: separate K128 operand banks, one group ahead */\n'+''.join(groups[0]+groups[1])
        after=c[mf[-1].end():];wi=after.find('// W');ws=''
        if wi>=0:
            ws=after[wi:];stop=ws.find('s_branch label_Summation_End_0')
            if stop>=0:after=after[:wi]+ws[stop:];ws=ws[:stop]
            else:after=after[:wi]
        ba=atoms(bs) if bs else [];wa=atoms(ws) if ws else []
        bb=[[] for _ in range(8)]
        for i,x in enumerate(ba):bb[min(7,i*8//len(ba))].append(x)
        # Weight refill can alias the consumed DTV bank. Preserve source WAR:
        # two loads / K128 group are issued after its MFMA and sixteen cycles.
        ww=[[] for _ in range(8)]
        for i,x in enumerate(wa):ww[min(7,i//2)].append(x)
        result=prefix
        for i,m in enumerate(mf):
            result+=''.join(bb[i])+f's_waitcnt lgkmcnt({len(groups[i+1]) if i<7 else 0}) // PLR group {i} ready\n'+m[0]
            if i+2<8:result+=''.join(groups[i+2])
            if ww[i]:result+='s_nop 7\ns_nop 7 // source WAR before same-bank refill\n'+''.join(ww[i])
        out.append(result+'s_nop 7\ns_nop 7 // source WAR before next local reads\n'+after)
    return s[:start]+''.join(out)+s[end:]

rows=json.loads((W/'specs/manifest.json').read_text())
for r in json.loads((W.parent/'mt16trim/specs/manifest.json').read_text()):
    wanted=['prod','tuned']+[q['label'] for q in r['path_rows']];r['variants']=[v for v in r['variants'] if v['label'] in wanted]
    r['path_rows']=[dict(label='prod',description='hipBLASLt default (`hipb_mm`)',produced_by='generated (shipped hipBLASLt)',kernel_path=f'kernels/{r["shape"]}-prod.s'),dict(label='tuned',description='tuned-kernels: original generated comparator',produced_by='generated (TensileLite)',kernel_path=f'kernels/{r["shape"]}-tuned.s')]+r['path_rows'];r['id']='plsinkeep2-'+r['shape']
    for v,q in zip(r['variants'],r['path_rows']):
        p=W.parent/'mt16trim'/q['kernel_path']
        if p.exists():
            s=p.read_text();(W/'inputs'/p.name).write_text(s);(W/q['kernel_path']).write_text(s)
    rows.insert(0,r)
audit=[]
for r in rows:
    for v,q in zip(r['variants'],r['path_rows']):
        p=W/q['kernel_path']
        if v['label']=='prod':continue
        src=p.read_text();s=m256(src) if r['M']==25600 else mt16(src);p.write_text(s);v['sha256']=sha(s)
        p.with_suffix('.schedule.diff').write_text(''.join(difflib.unified_diff(src.splitlines(True),s.splitlines(True),fromfile='fused-only/'+p.name,tofile='kernels/'+p.name)))
        audit.append(dict(shape=r['shape'],label=v['label'],parent_sha256=sha(src),sha256=sha(s),PLR='two K128 read banks / one group ahead',native_SPREAD_slots=s.count('PLSKEEP native SPREAD slot'),aligned_scale_reads=True))
# Old load-spread row merely recovered a native GR placement already preserved.
r=next(r for r in rows if r['M']==25600)
r['variants']=[v for v in r['variants'] if v['label']!='n25600_spread'];r['path_rows']=[q for q in r['path_rows'] if q['label']!='n25600_spread'];r['final']='n25600_spro'
(W/'specs/manifest.json').write_text(json.dumps(rows,indent=2)+'\n');(W/'results/scheduling-static.json').write_text(json.dumps(audit,indent=2)+'\n')
print('SCHEDULING_PREPARED',len(audit))
