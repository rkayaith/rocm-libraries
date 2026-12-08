# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Hand schedule the inherited four-wave main loop, preserving its MFMA and DMA order."""
from pathlib import Path
import re,json,hashlib,difflib
w=Path(__file__).resolve().parents[1];out=w/'kernels';src=w/'kernels/8192_6144_25600-regen4_dtl_lean_alpha.s'
sha=lambda p:hashlib.sha256(p.read_bytes()).hexdigest()
lineage=[]
def emit(name,parent,text,description):
 p=out/('8192_6144_25600-'+name.replace('-','_')+'.s');p.write_text(text);d=out/('8192_6144_25600-'+name.replace('-','_')+'.diff');d.write_text(''.join(difflib.unified_diff(parent.read_text().splitlines(True),text.splitlines(True),fromfile=str(parent.relative_to(w)),tofile=str(p.relative_to(w)))))
 lineage.append(dict(label=name,parent=str(parent.relative_to(w)),parent_sha256=sha(parent),output=str(p.relative_to(w)),output_sha256=sha(p),diff=str(d.relative_to(w)),description=description));return p

def region(t):
 a=t.index('label_LoopBeginL:');b=t.index('label_SkipMainloop:');return t[:a],t[a:b].splitlines(),t[b:]
def regs(s):
 ret=set()
 for a,b,c in re.findall(r'v\[(\d+):(\d+)\]|\bv(\d+)\b',s):ret.update(range(int(a),int(b)+1) if a else [int(c)])
 return ret

def partial(t):
 pre,ls,post=region(t)
 # The 16 preloop (or preceding copy's partition3) reads precede every copy.
 a0=int(re.findall(r'ds_read_b128 v\[(\d+):\d+\].*SubtileA\[0, 0\].*read=0',pre)[-1]); b0=int(re.findall(r'ds_read_b128 v\[(\d+):\d+\].*SubtileB\[0, 0\].*read=0',pre)[-1]); q=[set(range(v,v+4)) for v in [*[a0+4*i for i in range(8)],*[b0+4*i for i in range(8)]]];res=[]
 for i,l in enumerate(ls):
  if 's_waitcnt lgkmcnt(' in l:
   # Preserve LDS completion before every workgroup reuse barrier. Other drains are replaced at consumers.
   if i+1<len(ls) and ls[i+1].startswith('s_barrier'):res.append(l);q=[]
   continue
  if l.startswith('ds_read'):
   q.append(regs(l.split(',')[0]))
  if l.startswith('v_mfma_scale'):
   # Ignore AGPR accumulator operands; all v operands are LDS-provided data/scales.
   needed=regs(l.split('//')[0]);hit=[j for j,x in enumerate(q) if x&needed]
   if hit:
    last=max(hit);n=min(15,len(q)-last-1)
    res.append(f's_waitcnt lgkmcnt({n}) // s4large2: wait only for this MFMA operands')
    q=q[len(q)-n:] if n else []
  res.append(l)
 return pre+'\n'.join(res)+'\n'+post

t=src.read_text();pre,ls,post=region(t)
# C0 scales cover both copies, and precede the remaining data reads to allow partial waits.
a=next(i for i,l in enumerate(ls) if l.startswith('ds_read_b128'))
b=next(i for i,l in enumerate(ls) if l.startswith('ds_read_b32'))
c=next(i for i in range(b,len(ls)) if ls[i].startswith('s_waitcnt'))
ls[a:c]=ls[b:c]+ls[a:b]
p=emit('mfma-lds-interleave',src,partial(pre+'\n'.join(ls)+'\n'+post),'Scales first; replace consumer drains with dependency-derived partial LDS waits, preserving every reuse barrier.')
# Every current-tile read now precedes the single reuse barrier per copy.
pre,ls,post=region(p.read_text());res=[]
for cp in range(2):
 a=next(i for i,l in enumerate(ls) if l==f'/* MAINLOOP_C{cp} start */');b=next(i for i,l in enumerate(ls) if l==f'/* MAINLOOP_C{cp} end */')
 chunk=ls[a:b+1]
 extra=[l for l in chunk if l.startswith('ds_read_b128') and re.search(r'SubtileA\[[567], 0\]',l)]
 assert len(extra)==6
 chunk=[l for l in chunk if l not in extra]
 idx=next(i for i,l in enumerate(chunk) if l.startswith('v_mfma_scale'))
 # Pull A5..7 reads into p0 after all the initial reads, before any overwrite.
 chunk[idx:idx]=extra
 # Remove first two barrier pairs; reinstall one immediately before the first DMA.
 barriers=[i for i,l in enumerate(chunk) if l.startswith('s_barrier')];assert len(barriers)==3
 rm=set()
 for i in barriers[:2]:
  assert chunk[i-1].startswith('s_waitcnt lgkmcnt(0)');rm.update([i-1,i])
 chunk=[l for i,l in enumerate(chunk) if i not in rm]
 idx=next(i for i,l in enumerate(chunk) if l.startswith('buffer_load'))
 chunk[idx:idx]=['s_waitcnt lgkmcnt(0) // s4large2: all old LDS reads before reuse','s_barrier // s4large2: single current-tile reuse barrier']
 ls[a:b+1]=chunk
p2=emit('coalesced-lds-reuse',p,partial(pre+'\n'.join(ls)+'\n'+post),'Pull all current A reads ahead of overwrite; merge two reuse barriers into one before first DMA, keeping the next-tile availability barrier.')
# Prefetch next A0..3 at p2, after their last use in p1, and move availability wait there.
pre,ls,post=region(p2.read_text())
for cp in range(2):
 a=next(i for i,l in enumerate(ls) if l==f'/* MAINLOOP_C{cp} start */');b=next(i for i,l in enumerate(ls) if l==f'/* MAINLOOP_C{cp} end */');chunk=ls[a:b+1]
 ix=next(i for i,l in enumerate(chunk) if 's_waitcnt vmcnt(15)' in l)
 assert chunk[ix+1].startswith('s_barrier')
 moved=chunk[ix:ix+2];moved[0]=moved[0].replace('vmcnt(15)','vmcnt(10)')+' // moved before p2: 8 A + 2 B current-tile DMAs issued'
 # LR offset swaps are no longer needed for current reads; move A swap and A0..3 next reads only.
 sa=next(i for i in range(ix+2,len(chunk)) if 'Emit code to swap A LR vgpr offsets' in chunk[i]); sb=next(i for i in range(sa+1,len(chunk)) if 'Emit code to swap B LR vgpr offsets' in chunk[i]); swap=[l for l in chunk[sa:sb] if l.startswith('v_xor_b32')]
 reads=[l for l in chunk[ix+2:] if l.startswith('ds_read_b128') and re.search(r'SubtileA\[[0123], 0\]',l)]
 assert len(swap)==2 and len(reads)==8
 removed=moved[1:]+swap+reads
 chunk=[l for i,l in enumerate(chunk) if i!=ix and l not in removed]
 idx=next(i for i,l in enumerate(chunk) if l=='/* partition=2 subIterK=0 */')+1
 chunk[idx:idx]=moved+swap
 # Spread next-A reads under the first eight p2 MFMAs; no added VGPRs.
 count=0;res=[];active=False
 for l in chunk:
  if l=='/* partition=2 subIterK=0 */':active=True
  res.append(l)
  if active and l.startswith('v_mfma_scale') and count<8:res.append(reads[count]);count+=1
 assert count==8
 ls[a:b+1]=res
p3=emit('cross-tile-lds-prefetch',p2,partial(pre+'\n'.join(ls)+'\n'+post),'Move next-tile availability barrier to p2 with exact vmcnt(10); overlap next A0..3 LDS reads with p2 MFMAs, without overwriting live registers.')
(w/'specs/source-lineage-port.json').write_text(json.dumps(lineage,indent=2)+'\n')
print([(x['label'],x['output_sha256']) for x in lineage])
# Four-copy unroll for the invocation contract: K6144/DU128 = 48, no StreamK.
# 46 main tiles = 2 modulo 4, so only the first pair can reach counter==2.
t=p3.read_text();pre,ls,post=region(t);body=ls[1:];assert ls[0]=='label_LoopBeginL:'
# The odd-copy exit is a long branch in the branch-default parent.
a=next(i for i,l in enumerate(body) if 'counterL == 2? (copy 0 exit)' in l)
if body[a+1].startswith('s_cbranch_scc0 label_NoBranch'):
 target=body[a+1].split()[1]; b=body.index(target+':',a+1); del body[a:b+1]
else:
 body=[l for l in body if 'counterL == 2? (copy 0 exit)' not in l and 'copy 0 exit →' not in l]
assert body[-1].startswith('s_cbranch_scc0 label_LoopBeginL')
first=body[:-1]+['s_cbranch_scc1 label_SkipMainloop // K6144 no-StreamK: last two main tiles']
second=[l for l in body[:-1] if 'counterL == 2? (copy 1 exit)' not in l]+['s_branch label_LoopBeginL // four-copy main loop']
# Branch-default fused-store control adds local labels; clone them with unique names.
local_labels=[l[:-1] for l in second if re.fullmatch(r'label_\w+:',l)]
for name in local_labels:
 second=[re.sub(r'\b'+re.escape(name)+r'\b',name+'_plsin_copy2',l) for l in second]
p4=emit('k-loop-unroll4',p3,pre+'label_LoopBeginL:\n'+'\n'.join(first+second)+'\n'+post,'Four-copy main loop; remove impossible odd-copy exits and second-pair counter check for K6144/DU128=48, nosk=1.')
(w/'specs/source-lineage-port.json').write_text(json.dumps(lineage,indent=2)+'\n')
