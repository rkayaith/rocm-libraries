# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Spread B direct-to-LDS issue sites across MFMA instructions after the reuse barrier."""
from pathlib import Path
import re,json,hashlib,difflib
w=Path(__file__).resolve().parents[1];p=w/'kernels/four-wave-final.s';t=p.read_text();a=t.index('label_LoopBeginL:');b=t.index('label_SkipMainloop:');original=t[a:b];lineage=[]
for name,aggressive in [('four-dma-spread',False),('four-dma-early',True)]:
 def patch(m):
  ls=m[0].splitlines();remove=set();blocks=[]
  for i,l in enumerate(ls):
   if l.startswith('buffer_load_dwordx4') and ('v6, ' in l or ('v1, ' in l and re.search('s7[345] offen',l))):
    j=i-1
    while not ls[j].startswith('s_add_u32 m0,'):j-=1
    setup=ls[j];remove.update([j,i]);remove.update(k for k in range(j+1,i) if ls[k].startswith('s_nop'))
    blocks.append((setup,l))
  assert len(blocks)==11
  rest=[l for i,l in enumerate(ls) if i not in remove];mf=0;result=[]
  placements=({13:(0,'both'),14:(1,'both'),15:(2,'both')} if aggressive else {16+2*i:(i,'setup') for i in range(3)})
  if aggressive:
   for i in range(8):placements[16+2*i]=(i+3,'setup');placements[17+2*i]=(i+3,'load')
  else:
   for i in range(3):placements[17+2*i]=(i,'load')
   for i in range(8):placements[22+2*i]=(i+3,'setup');placements[23+2*i]=(i+3,'load')
  for l in rest:
   if l.startswith('s_waitcnt vmcnt(10)'):l='s_waitcnt vmcnt(%d) // same preceding tile complete; %d newer A/B DMAs issued'%(16 if aggressive else 13,16 if aggressive else 13)
   if l.startswith('v_mfma_scale'):
    if mf in placements:
     idx,kind=placements[mf]
     if kind in ('setup','both'):result.append(blocks[idx][0])
     if kind=='both':result.extend(['s_nop 0 // hazscan: m0-ldsdma',blocks[idx][1]])
     if kind=='load':result.append(blocks[idx][1])
    mf+=1
   result.append(l)
  assert mf==64
  out='\n'.join(result)+'\n';assert re.findall(r'^v_mfma.*$',m[0],re.M)==re.findall(r'^v_mfma.*$',out,re.M)
  assert re.findall(r'^buffer_load.*$',m[0],re.M)==re.findall(r'^buffer_load.*$',out,re.M)
  return out
 region=re.sub(r'/\* MAINLOOP_C[01] start \*/.*?/\* MAINLOOP_C[01] end \*/\n',patch,original,flags=re.S)
 q=w/'kernels'/f'{name}.s';q.write_text(t[:a]+region+t[b:]);q.with_suffix('.diff').write_text(''.join(difflib.unified_diff(t.splitlines(True),q.read_text().splitlines(True),fromfile=str(p.relative_to(w)),tofile=str(q.relative_to(w)))))
 lineage.append(dict(label=name,parent=str(p.relative_to(w)),parent_sha256=hashlib.sha256(p.read_bytes()).hexdigest(),output=str(q.relative_to(w)),output_sha256=hashlib.sha256(q.read_bytes()).hexdigest(),diff=str(q.with_suffix('.diff').relative_to(w)),description='Move A5-A7 and B0-B7 issue sites earlier, with MFMA between m0 setup and DMA; preserve MFMA/DMA order, register/LDS resources and reuse barriers; availability vmcnt tracks all newer DMAs.'))
(w/'specs/dma-spread-lineage.json').write_text(json.dumps(lineage,indent=2)+'\n')
print('DMA_SPREAD_PREPARED')
