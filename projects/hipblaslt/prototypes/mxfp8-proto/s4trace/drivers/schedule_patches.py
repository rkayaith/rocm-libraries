# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Construct single-technique schedule patches; preserve transport and MFMA order.

Only the specialized main loop changes; prologue and final two-tile paths remain inherited. All LDS reads preserve their relative order. Each partition's operand overwrite lifetime is checked explicitly for MFMA burst formation.
"""
from pathlib import Path
import hashlib,json,difflib,re
w=Path(__file__).resolve().parents[1];k=w/'kernels';lineage=[]
sha=lambda p:hashlib.sha256(p.read_bytes()).hexdigest()
def emit(name,parent,text,desc):
 p=k/(name+'.s');p.write_text(text);p.with_suffix('.diff').write_text(''.join(difflib.unified_diff(parent.read_text().splitlines(True),text.splitlines(True),fromfile=str(parent.relative_to(w)),tofile=str(p.relative_to(w)))))
 lineage.append(dict(name=name,parent=str(parent.relative_to(w)),parent_sha256=sha(parent),output=str(p.relative_to(w)),output_sha256=sha(p),diff=str(p.with_suffix('.diff').relative_to(w)),description=desc));return p

def chunks(text):
 lo=text.index('label_LoopBeginL:');hi=text.index('label_SkipMainloop:');mid=text[lo:hi];parts=re.split(r'(/\* partition=\d subIterK=0 \*/)',mid);return text[:lo],parts,text[hi:]
def transform(parent,fn):
 pre,parts,post=chunks(parent.read_text())
 for j in range(1,len(parts),2):parts[j+1]=fn(int(re.search(r'partition=(\d)',parts[j]).group(1)),parts[j+1])
 return pre+''.join(parts)+post
base=k/'k-loop-unroll4.s'
def priority(n,body):
 lines=body.splitlines(True);ix=[i for i,l in enumerate(lines) if l.startswith('v_mfma_scale')];assert len(ix)==8
 lines[ix[-1]]+='s_setprio 0 // s4trace: restore ordinary issue priority\n';lines[ix[0]]='s_setprio 1 // s4trace: prioritize current MFMA partition\n'+lines[ix[0]];return ''.join(lines)
p=emit('mfma-priority',base,transform(base,priority),'Use FlyDSL priority 1 during each eight-MFMA partition, restore 0 afterward. At this step existing interleaved transport also shares the partition priority; next row forms separate MFMA bursts.')
def burst(n,body):
 lines=body.splitlines(True);ix=[i for i,l in enumerate(lines) if l.startswith('v_mfma_scale')];a,b=ix[0],ix[-1]
 # priority wrapper occurs just before first MFMA; all transport inside the partition moves before it.
 while a>0 and lines[a-1].startswith('s_setprio 1'):a-=1
 selected=lines[a:b+2];assert selected[-1].startswith('s_setprio 0')
 mf=[l for l in selected if l.startswith('v_mfma_scale')];other=[l for l in selected if not l.startswith(('v_mfma_scale','s_setprio'))]
 # Current partition reads only current A/B ranges; prefetch writes are retired operand ranges.
 dst={int(m.group(1)) for l in other if l.startswith('ds_read_b128') for m in [re.search(r'v\[(\d+):',l)] if m}
 used=set()
 for l in mf:
  for a_,b_ in re.findall(r'v\[(\d+):(\d+)\]',l):used.update(range(int(a_),int(b_)+1))
 assert all(not (set(range(a_,a_+4))&used) for a_ in dst),(n,dst,used)
 return ''.join(lines[:a]+other+['s_setprio 1 // s4trace: contiguous eight-MFMA burst\n']+mf+['s_setprio 0 // s4trace: transport priority\n']+lines[b+2:])
p2=emit('mfma-bursts',p,transform(p,burst),'Move each partition interleaved scalar/DMA/prefetch sequence before its eight contiguous MFMAs; preserve DMA, LDS-read and accumulator update order. Read destinations in the moved sequence do not overlap any operand of the current partition.')
def burst_tail(n,body):
 lines=body.splitlines(True);ix=[i for i,l in enumerate(lines) if l.startswith('v_mfma_scale')];a,b=ix[0],ix[-1]
 # priority wrapper occurs just before first MFMA; all transport inside the partition moves before it.
 while a>0 and lines[a-1].startswith('s_setprio 1'):a-=1
 selected=lines[a:b+2];assert selected[-1].startswith('s_setprio 0')
 mf=[l for l in selected if l.startswith('v_mfma_scale')];other=[l for l in selected if not l.startswith(('v_mfma_scale','s_setprio'))]
 # Current partition reads only current A/B ranges; prefetch writes are retired operand ranges.
 dst={int(m.group(1)) for l in other if l.startswith('ds_read_b128') for m in [re.search(r'v\[(\d+):',l)] if m}
 used=set()
 for l in mf:
  for a_,b_ in re.findall(r'v\[(\d+):(\d+)\]',l):used.update(range(int(a_),int(b_)+1))
 assert all(not (set(range(a_,a_+4))&used) for a_ in dst),(n,dst,used)
 return ''.join(lines[:a]+['s_setprio 1 // s4trace: contiguous eight-MFMA burst\n']+mf+['s_setprio 0 // s4trace: transport priority\n']+other+lines[b+2:])
p3=emit('mfma-burst-tail',p,transform(p,burst_tail),'Keep current operand reads and availability waits before each eight-MFMA priority burst; move interleaved transport to the end of the partition, following FlyDSL compute-then-issue phase order. Preserve MFMA/DMA/LDS read order and operand lifetimes.')
for child in [p,p2,p3]:
 pre,a,post=chunks(base.read_text());_,b,_=chunks(child.read_text());asm=lambda ps,prefix:[l.split('//')[0].strip() for l in ''.join(ps).splitlines() if l.startswith(prefix)]
 for prefix in ['v_mfma_scale','buffer_load','ds_read']:
  assert asm(a,prefix)==asm(b,prefix),(child,prefix)
 assert child.read_text().split('label_LoopBeginL:')[0]==base.read_text().split('label_LoopBeginL:')[0]
(w/'specs/schedule-lineage.json').write_text(json.dumps(lineage,indent=2)+'\n');print(json.dumps(lineage,indent=2))
