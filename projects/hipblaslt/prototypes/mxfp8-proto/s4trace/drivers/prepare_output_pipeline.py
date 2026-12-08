# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Overlap accumulator transfer/conversion with previously issued output writes.

The generated nonedge path copies 96/32 accumulators before any output in each batch. Defer each eight-accumulator transfer until its four bf16 conversions. Preserve the exact conversion/store order and addresses. Duplicate the original batch transfers at scalar-fallback entries so those unused-in-this-shape paths retain their values as well.
"""
from pathlib import Path
import json,hashlib,difflib,subprocess as sp,re
w=Path(__file__).resolve().parents[1]
for name,parentname in [('output-pipeline','static-a-ring-phase-fixed.s'),('output-permlane-pipeline','output-permlane-fixed.s')]:
 parent=w/'kernels'/parentname;t=parent.read_text();a=t.index('label_GW_B0_FD0_VW4_GSU1_NonEdge:');b=t.index('label_GW_B0_FD0_VW4_GSU1_NonEdgeEnd:');lines=t[a:b].splitlines(True);out=[];mapping={};batches=0;groups=0;i=0
 while i<len(lines):
  l=lines[i]
  if l.startswith('v_accvgpr_read_b32'):
   mapping={};batches+=1
   while i<len(lines) and lines[i].startswith('v_accvgpr_read_b32'):
    m=re.match(r'v_accvgpr_read_b32 v\[vgprValuC\+(\d+)\], acc(\d+)',lines[i]);assert m,lines[i];mapping[int(m[1])]=lines[i];i+=1
   continue
  if l.startswith('v_cvt_pk_bf16_f32') and 'sba=0' in l:
   block=lines[i:i+4];assert all(x.startswith('v_cvt_pk_bf16_f32') for x in block)
   offsets=[int(n) for x in block for n in re.findall(r'v\[vgprValuC\+(\d+)\]',x)];assert len(offsets)==8 and len(set(offsets))==8
   out.extend(mapping[n] for n in offsets);out.extend(block);groups+=1;i+=4;continue
  out.append(l)
  if l.startswith('label_subtile_scalar_fallback'):out.extend(mapping.values())
  i+=1
 assert batches==2 and groups==16,(batches,groups)
 s=t[:a]+''.join(out)+t[b:];src=w/'kernels'/(name+'.s');dst=w/'kernels'/(name+'-fixed.s');src.write_text(s);src.with_suffix('.diff').write_text(''.join(difflib.unified_diff(t.splitlines(True),s.splitlines(True),fromfile=str(parent.relative_to(w)),tofile=str(src.relative_to(w)))))
 (w/'specs'/(name+'-lineage.json')).write_text(json.dumps(dict(parent=str(parent.relative_to(w)),parent_sha256=hashlib.sha256(parent.read_bytes()).hexdigest(),output=str(src.relative_to(w)),output_sha256=hashlib.sha256(src.read_bytes()).hexdigest(),description=__doc__,groups=groups),indent=2)+'\n')
 sp.run(['python','patches/hazscan.py','fix',str(src),str(dst)],check=True);sp.run(['python','patches/hazscan.py','scan',str(dst),'--json','specs/'+name+'-hazards.json'],check=True);sp.run(['clang','-x','assembler','-target','amdgcn-amd-amdhsa','-mcpu=gfx950','-mcode-object-version=4','-c',str(dst),'-o','results/build/'+name+'.o'],check=True);dst.with_suffix('.diff').write_text(''.join(difflib.unified_diff(src.read_text().splitlines(True),dst.read_text().splitlines(True),fromfile=str(src.relative_to(w)),tofile=str(dst.relative_to(w)))))
 r=json.loads((w/'specs/output-permlane-manifest.json').read_text())[0];r['variants'].insert(-1,dict(label=name.replace('-','_'),spec=f'{name.replace("-","_")}=plain:/workspace/kernels/{dst.name}:3200:8196:block=512,info0=0,nosk=1',sha256=hashlib.sha256(dst.read_bytes()).hexdigest()));r['path_rows']=[dict(label=v['label'],description='hipBLASLt default (`hipb_mm`)' if v['label']=='prod' else v['label'].replace('_',' '),produced_by='generated (TensileLite)' if v['label']=='prod' else 'hand-patched assembly') for v in r['variants']];(w/'specs/output-permlane-manifest.json').write_text(json.dumps([r],indent=2)+'\n')
print('OUTPUT_PIPELINE_PREPARED')
