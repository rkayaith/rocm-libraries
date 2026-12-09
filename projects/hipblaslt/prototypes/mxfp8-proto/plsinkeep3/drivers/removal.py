# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Keep removed-step controls as built audit variants in final complete paired sets."""
from pathlib import Path
import json,re,hashlib,copy
import native
W=native.W
sha=lambda p:hashlib.sha256(p.read_bytes()).hexdigest()
def append_variant(r,label,parent,file):
 v=next(v for v in r['variants'] if v['label']==parent);q=dict(v,label=label,spec=label+'='+v['spec'].split('=',1)[1].replace(v['spec'].split(':')[1],'/workspace/'+str(file.relative_to(W))),sha256=sha(file))
 q['audit_parent']=next(q['kernel_path'] for q in r['path_rows'] if q['label']==parent);r['variants'].append(q)
def n512():
 # Recreate both removed features from their frozen rows, with native preservation
 # and the accepted removal of trim applied to all descendants.
 r=copy.deepcopy(json.loads((W/'specs/n512-manifest.json').read_text())[0]);r['variants']=[v for v in r['variants'] if not v['label'].startswith('audit_')]
 d=W/'kernels/audit';d.mkdir(exist_ok=True)
 s=native.align512(native.spread512((W/'inputs/original-kernels/512_5120_1152-b512_c13.s').read_text()));assert s==(W/'kernels/512_5120_1152-decoupled_barriers.s').read_text();f=d/'512-plr-reapply.s';f.write_text(s);append_variant(r,'audit_plr','decoupled_barriers',f)
 s=native.align512(native.spread512((W/'inputs/original-kernels/512_5120_1152-b512_c18.s').read_text()));old=(W/'inputs/original-kernels/512_5120_1152-b512_c14.s').read_text();a=old.index('label_R512_Lean:');b=old.index('s_endpgm',a)+len('s_endpgm');body=re.sub(r'(^buffer_store[^\n]+)',r'\1 nt',old[a:b],flags=re.M)
 a=s.index('/* n512c lean store: addresses under');b=s.index('s_branch label_N512_Lean',a)+len('s_branch label_N512_Lean');s=s[:a]+'s_branch label_R512_Lean'+s[b:];a=s.index('label_N512_Lean:');b=s.index('s_endpgm',a)+len('s_endpgm');s=s[:a]+s[b:];a=s.index('label_R512_Lean:');b=s.index('s_endpgm',a)+len('s_endpgm');s=s[:a]+body+s[b:]
 norm=lambda s:'\n'.join(re.sub(r'//.*$','',l).rstrip() for l in s.splitlines());assert norm(s)==norm((W/'kernels/512_5120_1152-b512_c17.s').read_text());f=d/'512-aligned-reapply.s';f.write_text(s);append_variant(r,'audit_aligned','b512_c17',f);r['id']='plsinkeep3-complete512';(W/'specs/n512-manifest.json').write_text(json.dumps([r],indent=2)+'\n')
def n2048():
 r=copy.deepcopy(json.loads((W/'specs/n2048-manifest.json').read_text())[0]);assert not any(v['label'].startswith('audit_') for v in r['variants'])
 # The pilot measured only a width reduction in lean, and a one-MFMA offset
 # beyond the already broad native spread. Later sources use neither change.
 decisions=json.loads((W/'specs/final-decisions.json').read_text())['2048'];remove=set(decisions['remove'])
 for n in remove:
  v=next(v for v in r['variants'] if v['label']==n);v['label']='audit_'+n;v['spec']=v['label']+'='+v['spec'].split('=',1)[1]
 r['path_rows']=[q for q in r['path_rows'] if q['label'] not in remove]
 # PLR reapplication is exactly the baseline's already preserved operand sets.
 d=W/'kernels/audit';d.mkdir(exist_ok=True);f=d/'2048-plr-reapply.s';f.write_bytes((W/'kernels/2048_5120_1152-decoupled_barriers.s').read_bytes());append_variant(r,'audit_plr','decoupled_barriers',f)
 # Build the old direct-entry row with the fused arm and clipped generic fallback.
 import preserve2048 as p
 src=(W/'inputs/original-kernels/2048_5120_1152-n2048b-final1_d.s').read_text();s=p.from_generated(src,False,True);s=s.replace('label_SkipToEnd:\n','label_SkipToEnd:\ns_mov_b32 s10, 0\ns_branch label_Summation_End_26\n',1);s=re.sub(r'\.amdhsa_next_free_sgpr \d+','.amdhsa_next_free_sgpr 102',s);s=re.sub(r'\.sgpr_count: +\d+','.sgpr_count:                 102',s);f=d/'2048-direct-reapply.s';f.write_text(s);append_variant(r,'audit_direct','n2048b-original-chain_Px4',f)
 for q in r['path_rows']:
  if q['label']=='n2048b-original-chain_Px4':q['description']='wide-output-store: paired 16-byte lane stores with register lane swaps and a direct scalar address map; preserve generated terminal MFMA/read/store order'
 r['id']='plsinkeep3-complete2048';r['sustained_required']=True;(W/'specs/n2048-manifest.json').write_text(json.dumps([r],indent=2)+'\n')
if __name__=='__main__':
 import sys
 (n512 if sys.argv[1]=='512' else n2048)()

def extra512():
 r=json.loads((W/'specs/n512-manifest.json').read_text())[0]
 r['variants']=[v for v in r['variants'] if v['label'] not in ['audit_trim','audit_compact']]
 d=W/'kernels/audit'
 f=d/'512-trim-reapply.s';f.write_bytes((W/'kernels/512_5120_1152-b512_c16.s').read_bytes());append_variant(r,'audit_trim','b512_c14',f)
 s=(W/'kernels/512_5120_1152-cont512_w5c.s').read_text();old=(W/'inputs/original-kernels/512_5120_1152-b512_c14.s').read_text();a=old.index('label_R512_Lean:');b=old.index('s_endpgm',a)+len('s_endpgm');body=re.sub(r'(^buffer_store[^\n]+)',r'\1 nt',old[a:b],flags=re.M)
 a=s.index('/* n512c lean store: addresses under');b=s.index('s_branch label_N512_Lean',a)+len('s_branch label_N512_Lean');s=s[:a]+'s_branch label_R512_Lean'+s[b:];a=s.index('label_N512_Lean:');b=s.index('s_endpgm',a)+len('s_endpgm');s=s[:a]+s[b:];a=s.index('label_R512_Lean:');b=s.index('s_endpgm',a)+len('s_endpgm');s=s[:a]+body+s[b:]
 f=d/'512-compact-reapply.s';f.write_text(s);append_variant(r,'audit_compact','cont512_w5',f);r['variants'][-1]['spec']=r['variants'][-1]['spec'].replace('=p:', '=pc:')
 r['bitwise_pairs']=['audit_plr=decoupled_barriers','audit_aligned=b512_c17','audit_trim=b512_c14','audit_compact=cont512_w5'];r['id']='plsinkeep3-complete512v2'
 (W/'specs/n512-manifest.json').write_text(json.dumps([r],indent=2)+'\n');(W/'specs/final512-audit-manifest.json').write_text(json.dumps([r],indent=2)+'\n')
