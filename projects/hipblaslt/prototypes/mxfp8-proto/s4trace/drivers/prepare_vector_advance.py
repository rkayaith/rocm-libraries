# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Advance fixed-shape global offsets in VGPRs instead of per-tile SRD base/carry updates.

For M=25600 N=8192 K=6144 only, all 46 main tiles are full and every operand offset is below 2^32. A/B move v1/v6 by128 per tile; native scale addresses move v125/v126 by256 at the 23 two-tile epochs. Preserve absolute global addresses, loads and all waits. At the final-two-tile entry reconcile each changed descriptor and vector offset by5888 bytes, including native scale num_records, so the inherited tail sees exactly its original state. Head/tail unmapped guards validate bounds.
"""
from pathlib import Path
import json,re,hashlib,difflib,subprocess as sp,os
w=Path(__file__).resolve().parents[1]
def patch(t,roles):
 a=t.index('label_LoopBeginL:');b=t.index('label_SkipMainloop:');q=t[a:b];fix=[];init=[];counts={}
 for role in roles:
  scalar,vector,inc={'A':('sgprSrdA','v1',128),'B':('sgprSrdB','v6',128),'SA':('sgprSrdMXSA','v125',256),'SB':('sgprSrdMXSB','v126',256)}[role]
  pattern=r'^s_add_u32 s\['+scalar+r'\], s\['+scalar+r'\], '+str(inc)+r'[^\n]*\n' +r's_addc_u32 s\['+scalar+r'\+1\], s\['+scalar+r'\+1\], 0[^\n]*\n'
  if role in ['SA','SB']:pattern+=r's_sub_u32 s\['+scalar+r'\+2\], s\['+scalar+r'\+2\], '+str(inc)+r'[^\n]*\n'
  q,n=re.subn(pattern,f'v_add_u32 {vector}, {inc}, {vector} // fixed-shape global offset advance\n',q,flags=re.M);assert n==(6 if role in ['A','B'] else 3),(role,n);counts[role]=n
  fix += [f's_add_u32 s[{scalar}], s[{scalar}], 5888',f's_addc_u32 s[{scalar}+1], s[{scalar}+1], 0',f'v_add_u32 {vector}, -5888, {vector}']
  if role in ['SA','SB']:fix.append(f's_sub_u32 s[{scalar}+2], s[{scalar}+2], 5888')
  else:
   init.append(f's_add_u32 s[{scalar}+2], s[{scalar}+2], 5888 // extend fixed-shape vaddr bound for all main tiles')
   fix.append(f's_sub_u32 s[{scalar}+2], s[{scalar}+2], 5888 // restore original tile-relative bound')
 return t[:a]+'\n'.join(init)+'\n'+q+t[b:].replace('label_SkipMainloop:','label_SkipMainloop:\n'+'\n'.join(fix)+'\n',1),counts
if __name__=='__main__':
 parent=w/'kernels'/os.environ.get('VECTOR_PARENT','output-permlane-pipeline-fixed.s');t=parent.read_text();r=json.loads((w/'specs/output-permlane-manifest.json').read_text())[0];r['id']='s4trace-vector-advance';r['variants']=[v for v in r['variants'] if v['label'] in ['prod','static_a_ring_phase','output_permlane_pipeline','four_final']]
 for name,roles in [('vector-operands',['A','B']),('vector-scales',['SA','SB']),('vector-all',['A','B','SA','SB'])]:
  s,counts=patch(t,roles);src=w/'kernels'/(name+'.s');dst=w/'kernels'/(name+'-fixed.s');src.write_text(s);src.with_suffix('.diff').write_text(''.join(difflib.unified_diff(t.splitlines(True),s.splitlines(True),fromfile=str(parent.relative_to(w)),tofile=str(src.relative_to(w)))))
  (w/'specs'/(name+'-lineage.json')).write_text(json.dumps(dict(parent=str(parent.relative_to(w)),parent_sha256=hashlib.sha256(parent.read_bytes()).hexdigest(),output=str(src.relative_to(w)),output_sha256=hashlib.sha256(src.read_bytes()).hexdigest(),description=__doc__,roles=roles,static_counts=counts),indent=2)+'\n')
  sp.run(['python','patches/hazscan.py','fix',str(src),str(dst)],check=True);sp.run(['python','patches/hazscan.py','scan',str(dst),'--json','specs/'+name+'-hazards.json'],check=True);sp.run(['clang','-x','assembler','-target','amdgcn-amd-amdhsa','-mcpu=gfx950','-mcode-object-version=4','-c',str(dst),'-o','results/build/'+name+'.o'],check=True);dst.with_suffix('.diff').write_text(''.join(difflib.unified_diff(src.read_text().splitlines(True),dst.read_text().splitlines(True),fromfile=str(src.relative_to(w)),tofile=str(dst.relative_to(w)))))
  r['variants'].insert(-1,dict(label=name.replace('-','_'),spec=f'{name.replace("-","_")}=plain:/workspace/kernels/{dst.name}:3200:8196:block=512,info0=0,nosk=1',sha256=hashlib.sha256(dst.read_bytes()).hexdigest()))
 r['path_rows']=[dict(label=v['label'],description='hipBLASLt default (`hipb_mm`)' if v['label']=='prod' else v['label'].replace('_',' '),produced_by='generated (TensileLite)' if v['label']=='prod' else 'hand-patched assembly') for v in r['variants']];(w/'specs/vector-advance-manifest.json').write_text(json.dumps([r],indent=2)+'\n');print('VECTOR_ADVANCE_PREPARED')
