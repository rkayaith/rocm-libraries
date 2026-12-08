# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Test direct bf16 conversion from FlyDSL-style VGPR accumulators on the output pipeline."""
from pathlib import Path
import re,json,hashlib,difflib,subprocess as sp
w=Path(__file__).resolve().parents[1];parent=w/'kernels/output-permlane-pipeline-fixed.s';t=parent.read_text();ls=[]
for l in t.splitlines(True):
 if l.startswith('v_accvgpr_write'):
  m=re.match(r'v_accvgpr_write(?:_b32)?\s+acc(\d+),\s*(.*)',l);assert m,l;l=f'v_mov_b32 v{128+int(m[1])}, {m[2]}\n'
 elif l.startswith('v_accvgpr_read_b32'):
  m=re.match(r'v_accvgpr_read_b32\s+(.+?),\s*acc(\d+)(.*)',l);assert m,l;l=f'v_mov_b32 {m[1]}, v{128+int(m[2])}{m[3]}\n'
 elif l.startswith('v_mfma'):l=re.sub(r'acc\[(\d+):(\d+)\]',lambda m:f'v[{128+int(m[1])}:{128+int(m[2])}]',l)
 l=re.sub(r'(\.amdhsa_accum_offset\s+)128',r'\g<1>256',l);l=re.sub(r'(\.vgpr_count:\s+)128',r'\g<1>256',l);ls.append(l)
vgpr=''.join(ls);a=vgpr.index('label_GW_B0_FD0_VW4_GSU1_NonEdge:');b=vgpr.index('label_GW_B0_FD0_VW4_GSU1_NonEdgeEnd:');lines=vgpr[a:b].splitlines(True);out=[];i=0;groups=0
while i<len(lines):
 if lines[i].startswith('v_mov_b32 v[vgprValuC+') and i+8<len(lines) and lines[i+8].startswith('v_cvt_pk_bf16_f32') and 'sba=0' in lines[i+8]:
  moves=lines[i:i+8];mapping={}
  for l in moves:
   m=re.match(r'v_mov_b32 (v\[vgprValuC\+\d+\]), (v\d+)',l);assert m,l;mapping[m[1]]=m[2]
  for l in lines[i+8:i+12]:
   assert l.startswith('v_cvt_pk_bf16_f32');out.append(re.sub(r'v\[vgprValuC\+\d+\]',lambda m:mapping[m[0]],l))
  groups+=1;i+=12;continue
 out.append(lines[i]);i+=1
assert groups==16,groups;direct=vgpr[:a]+''.join(out)+vgpr[b:]
r=json.loads((w/'specs/output-permlane-manifest.json').read_text())[0];r['id']='s4trace-output-vgpr';r['variants']=[v for v in r['variants'] if v['label'] in ['prod','static_a_ring_phase','output_permlane_pipeline','four_final']]
for name,s in [('output-vgpr',vgpr),('output-vgpr-direct',direct)]:
 src=w/'kernels'/(name+'.s');dst=w/'kernels'/(name+'-fixed.s');src.write_text(s);src.with_suffix('.diff').write_text(''.join(difflib.unified_diff(t.splitlines(True),s.splitlines(True),fromfile=str(parent.relative_to(w)),tofile=str(src.relative_to(w)))))
 (w/'specs'/(name+'-lineage.json')).write_text(json.dumps(dict(parent=str(parent.relative_to(w)),parent_sha256=hashlib.sha256(parent.read_bytes()).hexdigest(),output=str(src.relative_to(w)),output_sha256=hashlib.sha256(src.read_bytes()).hexdigest(),description=__doc__,direct=name.endswith('direct')),indent=2)+'\n')
 sp.run(['python','patches/hazscan.py','fix',str(src),str(dst)],check=True);sp.run(['python','patches/hazscan.py','scan',str(dst),'--json','specs/'+name+'-hazards.json'],check=True);sp.run(['clang','-x','assembler','-target','amdgcn-amd-amdhsa','-mcpu=gfx950','-mcode-object-version=4','-c',str(dst),'-o','results/build/'+name+'.o'],check=True);dst.with_suffix('.diff').write_text(''.join(difflib.unified_diff(src.read_text().splitlines(True),dst.read_text().splitlines(True),fromfile=str(src.relative_to(w)),tofile=str(dst.relative_to(w)))))
 r['variants'].insert(-1,dict(label=name.replace('-','_'),spec=f'{name.replace("-","_")}=plain:/workspace/kernels/{dst.name}:3200:8196:block=512,info0=0,nosk=1',sha256=hashlib.sha256(dst.read_bytes()).hexdigest()))
r['path_rows']=[dict(label=v['label'],description='hipBLASLt default (`hipb_mm`)' if v['label']=='prod' else v['label'].replace('_',' '),produced_by='generated (TensileLite)' if v['label']=='prod' else 'hand-patched assembly') for v in r['variants']];(w/'specs/output-vgpr-manifest.json').write_text(json.dumps([r],indent=2)+'\n');print('OUTPUT_VGPR_PREPARED')
