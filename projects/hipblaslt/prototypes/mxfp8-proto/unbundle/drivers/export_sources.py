# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Freeze the exact timed sources and selected code-object disassemblies."""
from pathlib import Path
import json,hashlib,subprocess as sp,shutil,difflib,sys
W=Path(__file__).resolve().parents[1];sys.path.insert(0,str(W/'patches'));import hazscan
rows=sum((json.loads((W/'drivers'/n).read_text()) for n in ['manifest.json','smaller-manifest.json','s4-manifest.json']),[])
D=W/'kernels/timed';D.mkdir(parents=True,exist_ok=True);ledger=[];allrows=[]
sha=lambda p:hashlib.sha256(p.read_bytes()).hexdigest()
for r in rows:
 files=[p for phase in ['long','std'] for i in range(1,7) if (p:=W/'results'/f'{r["id"]}-{phase}-r{i}.json').exists()]
 files=[p for p in files if p.with_name(p.stem+'-gate.json').exists() and json.loads(p.with_name(p.stem+'-gate.json').read_text()).get('pass_')]
 if not files:continue
 d=json.loads(files[0].read_text());prev=None
 for v,q in zip(r['variants'],r['path_rows']):
  label=v['label'];info=d['variants'][label];code=Path(info['hsaco']);assert code.exists() and sha(code)==info['hsaco_sha256']
  if v.get('sha256'):
   source=Path(v['spec'].split(':')[1]);assert sha(source)==v['sha256'];dst=D/(v['sha256']+'.s');shutil.copyfile(source,dst)
  else:
   dst=D/(r['shape']+'-'+label+'.disasm');bounds=hazscan.sym_range(code,info['kernel']);assert bounds
   dis=sp.check_output(['/opt/rocm/llvm/bin/llvm-objdump','-d','--mcpu=gfx950',*bounds,str(code)],text=True)
   # Remove the task's local path from the objdump file banner.
   dst.write_text('Selected function: '+info['kernel']+'\n'+dis.replace(str(code),code.name));assert len(dis)>1000
  rec=dict(shape=r['shape'],label=label,path=str(dst.relative_to(W)),source_sha256=v.get('sha256'),artifact_sha256=sha(dst),hsaco_sha256=info['hsaco_sha256'],kernel_name=info['kernel'],grid=info['grid'],launch_spec=v['spec'],original_source=info.get('source'),produced_by=q.get('original_produced_by',v.get('kind')))
  if prev:
   pp=W/prev['path'];patch=D/f'{r["shape"]}-{label}.diff';patch.write_text(''.join(difflib.unified_diff(pp.read_text().splitlines(True),dst.read_text().splitlines(True),fromfile=prev['path'],tofile=rec['path'])));rec.update(parent_sha256=prev.get('source_sha256') or prev['artifact_sha256'],parent_path=prev['path'],diff=str(patch.relative_to(W)),diff_kind='source-to-source' if pp.suffix==dst.suffix=='.s' else 'disassembly/source representation transition')
  ledger.append(rec);prev=rec
 allrows.append(r)
(W/'evidence/timed-sources.json').write_text(json.dumps(ledger,indent=2)+'\n');(W/'drivers/all-manifest.json').write_text(json.dumps(allrows,indent=2)+'\n');print('EXPORTED',len(allrows),len(ledger))
