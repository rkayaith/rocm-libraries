# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Port dependency waits, merged reuse, next-tile prefetch and four-copy unroll to 2x4."""
from pathlib import Path
import re,json,hashlib,difflib
w=Path(__file__).resolve().parents[1];out=w/'kernels';src=out/'inherited-eight/w2x4-alpha.s';lineage=[]
sha=lambda p:hashlib.sha256(p.read_bytes()).hexdigest()
def emit(name,parent,t,description):
 p=out/(name+'.s');p.write_text(t);d=p.with_suffix('.diff');d.write_text(''.join(difflib.unified_diff(parent.read_text().splitlines(True),t.splitlines(True),fromfile=str(parent.relative_to(w)),tofile=str(p.relative_to(w)))));lineage.append(dict(label=name,parent=str(parent.relative_to(w)),parent_sha256=sha(parent),output=str(p.relative_to(w)),output_sha256=sha(p),diff=str(d.relative_to(w)),description=description));return p

def region(t):
 a=t.index('label_LoopBeginL:');b=t.index('label_SkipMainloop:');return t[:a],t[a:b].splitlines(),t[b:]
def regs(s):
 ret=set()
 for a,b,c in re.findall(r'v\[(\d+):(\d+)\]|\bv(\d+)\b',s):ret.update(range(int(a),int(b)+1) if a else [int(c)])
 return ret

def partial(t):
 pre,ls,post=region(t);q=[set(range(v,v+4)) for v in [20,24,28,32,36,40,44,48,84,88,92,96]];res=[]
 for l in ls:
  if 's_waitcnt lgkmcnt(' in l:continue
  if l.startswith('s_barrier') and q:
   res.append('s_waitcnt lgkmcnt(0) // s4eight: drain old reads before workgroup barrier');q=[]
  if l.startswith('ds_read'):q.append(regs(l.split(',')[0]))
  if l.startswith('v_mfma_scale'):
   needed=regs(l.split('//')[0]);hit=[j for j,x in enumerate(q) if x&needed]
   if hit:
    n=min(15,len(q)-max(hit)-1);res.append(f's_waitcnt lgkmcnt({n}) // s4eight: wait for this MFMA operands');q=q[len(q)-n:] if n else []
  res.append(l)
 return pre+'\n'.join(res)+'\n'+post
pre,ls,post=region(src.read_text())
a=next(i for i,l in enumerate(ls) if l.startswith('ds_read_b128'));b=next(i for i,l in enumerate(ls) if l.startswith('ds_read_b32'));c=next(i for i in range(b,len(ls)) if ls[i].startswith('s_waitcnt'))
ls[a:c]=ls[b:c]+ls[a:b]
p=emit('mfma-lds-interleave',src,partial(pre+'\n'.join(ls)+'\n'+post),'Scales first; MFMA dependency-derived partial waits, all LDS reads drained before reuse barriers.')
pre,ls,post=region(p.read_text())
for cp in range(2):
 a=ls.index(f'/* MAINLOOP_C{cp} start */');b=ls.index(f'/* MAINLOOP_C{cp} end */');chunk=ls[a:b+1]
 extra=[l for l in chunk if l.startswith('ds_read_b128') and re.search(r'v\[(68|72|76|80):',l)];assert len(extra)==4
 chunk=[l for l in chunk if l not in extra];idx=next(i for i,l in enumerate(chunk) if l.startswith('v_mfma_scale'));chunk[idx:idx]=extra
 bars=[i for i,l in enumerate(chunk) if l.startswith('s_barrier')];assert len(bars)==3
 # Old dependency waits can be regenerated after all movement; remove first two reuse barriers.
 rm=set(bars[:2]);chunk=[l for i,l in enumerate(chunk) if i not in rm and 's_waitcnt lgkmcnt(' not in l]
 idx=next(i for i,l in enumerate(chunk) if l.startswith('buffer_load'));chunk[idx:idx]=['s_waitcnt lgkmcnt(0)','s_barrier // s4eight: single reuse barrier before first DMA']
 ls[a:b+1]=chunk
p2=emit('coalesced-lds-reuse',p,partial(pre+'\n'.join(ls)+'\n'+post),'Pull A6/A7 reads before first overwrite; merge two reuse barriers, retain availability barrier.')
pre,ls,post=region(p2.read_text())
for cp in range(2):
 a=ls.index(f'/* MAINLOOP_C{cp} start */');b=ls.index(f'/* MAINLOOP_C{cp} end */');chunk=ls[a:b+1];ix=next(i for i,l in enumerate(chunk) if re.search(r's_waitcnt vmcnt\([89]\)',l));assert chunk[ix+1].startswith('s_barrier')
 moved=[re.sub(r'vmcnt\([89]\)','vmcnt(6)',chunk[ix])+' // p2: four A plus two B newer DMAs',chunk[ix+1]]
 swaps=[l for l in chunk[ix+2:] if l.startswith('v_xor_b32 v2,') or l.startswith('v_xor_b32 v4,')]
 reads=[l for l in chunk[ix+2:] if l.startswith('ds_read_b128') and re.search(r'v\[(20|24|28|32|36|40|44|48):',l)];assert len(swaps)==2 and len(reads)==8
 chunk=[l for i,l in enumerate(chunk) if i not in [ix,ix+1] and l not in swaps+reads];idx=chunk.index('/* partition=2 subIterK=0 */')+1;chunk[idx:idx]=moved+swaps
 active=False;count=0;res=[]
 for l in chunk:
  if l=='/* partition=2 subIterK=0 */':active=True
  res.append(l)
  if active and l.startswith('v_mfma_scale') and count<8:res.append(reads[count]);count+=1
 assert count==8;ls[a:b+1]=res
p3=emit('cross-tile-lds-prefetch',p2,partial(pre+'\n'.join(ls)+'\n'+post),'Wait vmcnt(6) at p2 for every preceding next-tile DMA; A0-A3 reads overlap p2 MFMA after last use in p1, no added registers.')
pre,ls,post=region(p3.read_text());body=ls[1:];assert ls[0]=='label_LoopBeginL:'
body=[l for l in body if 'counterL == 2? (copy 0 exit)' not in l and 'copy 0 exit →' not in l];assert body[-1].startswith('s_cbranch_scc0 label_LoopBeginL')
first=body[:-1]+['s_cbranch_scc1 label_SkipMainloop // K6144: last two main tiles'];second=[l for l in body[:-1] if 'counterL == 2? (copy 1 exit)' not in l]+['s_branch label_LoopBeginL // four-copy main loop']
p4=emit('k-loop-unroll4',p3,pre+'label_LoopBeginL:\n'+'\n'.join(first+second)+'\n'+post,'Four-copy unroll specialized K6144/DU128=48, nosk=1, preserving final two-copy path.')
(w/'specs/source-lineage-port.json').write_text(json.dumps(lineage,indent=2)+'\n')
for x in lineage:
 t=(w/x['output']).read_text();lo=t.index('label_LoopBeginL:');hi=t.index('label_SkipMainloop:');s=t[lo:hi];print(x['label'],len(re.findall('^s_barrier',s,re.M)),len(re.findall('lgkmcnt\\(0\\)',s)))
