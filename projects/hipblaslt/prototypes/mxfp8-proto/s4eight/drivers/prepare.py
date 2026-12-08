# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
from pathlib import Path
import sys,json,hashlib,difflib,subprocess as sp
w=Path('/workspace');sys.path.insert(0,'patches');import hazscan
sha=lambda p:hashlib.sha256(p.read_bytes()).hexdigest()
a=json.loads((w/'specs/generator-source-audit.json').read_text());diff=[n for n,h in a['files'].items() if not (w/'generator'/n).is_file() or sha(w/'generator'/n)!=h];assert not diff,diff
(w/'results/generator-source-audit.json').write_text(json.dumps(dict(revision=a['commit'],differences=diff,checked_files=len(a['files'])),indent=2)+'\n')
lin=json.loads((w/'specs/source-lineage-port.json').read_text());haz=[]
def freeze(p):
 raw=p.with_suffix('.raw.s');raw.write_bytes(p.read_bytes());fix=hazscan.fix(raw,p);assert fix['remaining']==0;scan=hazscan.scan(p);scan['vmcnt_ordering_hits']=hazscan.vmscan(p);assert not scan['sites'] and not scan['vmcnt_ordering_hits'];haz.append(dict(source=str(p.relative_to(w)),sha256=sha(p),audit=scan));return raw,fix
for x in lin:
 p=w/x['output'];raw,fix=freeze(p);parent=w/x['parent'];x.update(raw_sha256=sha(raw),output_sha256=sha(p),parent_sha256=sha(parent),hazard_fix=fix);(w/x['diff']).write_text(''.join(difflib.unified_diff(parent.read_text().splitlines(True),p.read_text().splitlines(True),fromfile=x['parent'],tofile=x['output'])))
for waves in ['2x4','4x2']:
 for stage in ['base','lean']:
  cmd=[sys.executable,'drivers/generate_largen.py','--name',f'w{waves}-{stage}','--waves',waves,'--directory','small','--override','DirectToLds=1']
  if stage=='lean':cmd+=['--lean']
  sp.run(cmd,check=True)
  p=w/f'kernels/small/generated/w{waves}-{stage}.s';raw=p.with_suffix('.betapad.s');raw.write_text(p.read_text().replace('.set sgprSkPartialIdx, sgprBeta+0','.set sgprSkPartialIdx, sgprBetapad+0') if stage=='lean' else p.read_text());q=p.with_name(p.stem+'-fixed.s');fix=hazscan.fix(raw,q);assert fix['remaining']==0
  lin.append(dict(label=f'small_{waves}_{stage}',parent=str(p.relative_to(w)),parent_sha256=sha(p),output=str(q.relative_to(w)),output_sha256=sha(q),description='Independent combined-branch emission; lean optional epilogue specialization, allocated betapad alias and justified hazard padding',hazard_fix=fix))
 q=w/f'kernels/small/generated/w{waves}-alpha.s';parent=q.with_name(f'w{waves}-lean-fixed.s');sp.run([sys.executable,'patches/generated_source_patch.py',str(parent),str(q),'--alpha-one'],check=True);lin.append(dict(label=f'small_{waves}_alpha',parent=str(parent.relative_to(w)),parent_sha256=sha(parent),output=str(q.relative_to(w)),output_sha256=sha(q),description='alpha=1 removes packed identity multiplies'))
for x in lin:
 p=w/x['output'];parent=w/x['parent'];d=p.with_suffix('.diff');d.write_text(''.join(difflib.unified_diff(parent.read_text().splitlines(True),p.read_text().splitlines(True),fromfile=x['parent'],tofile=x['output'])));x['diff']=str(d.relative_to(w))
rows=[]
def variant(label,path,grid,word,block=512):
 p=w/path;scan=hazscan.scan(p);scan['vmcnt_ordering_hits']=hazscan.vmscan(p);assert not scan['sites'] and not scan['vmcnt_ordering_hits'],(p,scan)
 return dict(label=label,spec=f'{label}=plain:/workspace/{path}:{grid}:{word}:block={block},info0=0,nosk=1',sha256=sha(p))
for tag,m,n,k,slots,grid,word in [('large',25600,8192,6144,3,3200,8196),('small',5120,16384,2048,10,256,8200)]:
 vs=[dict(label='prod',spec='prod=plain:prod:0:0')];path=[]
 if tag=='large':
  for label,p in [('eight_base','kernels/inherited-eight/w2x4-base-fixed.s'),('eight_lean','kernels/inherited-eight/w2x4-lean-fixed.s'),('eight_alpha','kernels/inherited-eight/w2x4-alpha.s')]:
   vs.append(variant(label,p,grid,word));path.append(dict(label=label,description={'eight_base':'Tuned: generated eight-wave 2×4 MT256×256×128','eight_lean':'lean-epilogue','eight_alpha':'epilogue-trim: alpha=1'}[label],produced_by='generated (TensileLite)' if label=='eight_base' else 'hand-patched assembly'))
  for x in lin[:4]:
   label=x['label'].replace('-','_');vs.append(variant(label,x['output'],grid,word));path.append(dict(label=label,description=x['label'],produced_by='hand-patched assembly'))
  vs.append(variant('four_final','kernels/four-wave-final.s',grid,word,256));final='k_loop_unroll4'
 else:
  for waves in ['2x4','4x2']:
   for label,stage in [('base','base-fixed'),('lean','lean-fixed'),('alpha','alpha')]:vs.append(variant(f'w{waves}_{label}',f'kernels/small/generated/w{waves}-{stage}.s',grid,word))
  p='transfer/prototypes/round8/casefix/kernels/largen2/generated/regen4-dtl-lean-alpha.s';vs.append(variant('four_final',p,grid,word,256));final='w2x4_alpha'
  for label,desc in [('w2x4_base','Tuned: generated eight-wave 2×4 MT256×256×128'),('w2x4_lean','lean-epilogue'),('w2x4_alpha','epilogue-trim: alpha=1')]:path.append(dict(label=label,description=desc,produced_by='generated (TensileLite)' if label.endswith('base') else 'hand-patched assembly'))
 rows.append(dict(id=f's4eight-{tag}',shape=f'{n}_{k}_{m}',M=m,N=n,K=k,slots=slots,sustained_required=True,variants=vs,path_rows=[dict(label='prod',description='hipBLASLt default (`hipb_mm`)',produced_by='generated (TensileLite)'),*path],final=final))
(w/'specs/manifest.json').write_text(json.dumps(rows,indent=2)+'\n');(w/'specs/source-lineage.json').write_text(json.dumps(lin,indent=2)+'\n');(w/'specs/full-hazard-audit.json').write_text(json.dumps(haz,indent=2)+'\n');print('S4EIGHT_PREPARED',flush=True)
