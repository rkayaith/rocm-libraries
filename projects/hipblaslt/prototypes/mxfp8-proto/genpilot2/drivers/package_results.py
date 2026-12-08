# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
from pathlib import Path
import json,hashlib,shutil,subprocess as sp,re
B=Path(__file__).resolve().parents[1]; C=B/'checkout'; E=B/'evidence'
def git(*a):return sp.check_output(['git',*a],cwd=C,text=True).strip()
assert git('rev-parse','--show-toplevel')==str(C)
P=C/'projects/hipblaslt/prototypes/mxfp8-proto/genpilot2';P.mkdir(parents=True,exist_ok=True)
for directory in ['kernels','results','specs','patches','asmlab/scripts']:
 for p in (E/directory).rglob('*'):
  if not p.is_file() or p.is_symlink() or '__pycache__' in p.parts:continue
  if p.suffix not in {'.s','.diff','.json','.jsonl','.log','.txt','.disasm','.py','.sh','.yaml','.csv'}:continue
  q=P/p.relative_to(E);q.parent.mkdir(parents=True,exist_ok=True);shutil.copyfile(p,q)
for p in (B/'reference').glob('*.s'):
 q=P/'reference'/p.name;q.parent.mkdir(parents=True,exist_ok=True);shutil.copyfile(p,q)
for n in ['start.sh','sync_generator.sh','generate.py','prepare_run.py','batch.py','static.py','disassemble_defaults.py','smoke.py','package_results.py']:
 q=P/'drivers'/n;q.parent.mkdir(exist_ok=True);shutil.copyfile(B/'drivers'/n,q)
for n in ['STATUS.md','RESOURCES.md']:shutil.copyfile(B/n,P/n)
source=git('rev-parse','HEAD');changes=git('diff','--name-only','0e04af33f9',source).splitlines();diff=git('diff','--binary','0e04af33f9',source)
(P/'source-changes.patch').write_text(diff+'\n')
inv=json.loads((E/'results/generator-source-inventory.json').read_text());mismatch=[p for p,h in inv.items() if not (C/p).exists() or hashlib.sha256((C/p).read_bytes()).hexdigest()!=h];assert not mismatch,mismatch
commits=[]
for line in git('log','-5','--format=%H %s').splitlines():
 sha,msg=line.split(' ',1);patch=git('show','--format=','--unified=0',sha);ranges=[];file=None
 for l in patch.splitlines():
  if l.startswith('+++ b/'):file=l[6:]
  elif l.startswith('@@') and file:
   m=re.search(r'\+(\d+)(?:,(\d+))?',l);ranges.append(dict(file=file,start=int(m[1]),count=int(m[2] or 1)))
 commits.append(dict(commit=sha,message=msg,changed_ranges=ranges))
 (P/'source-commits').mkdir(exist_ok=True);(P/'source-commits'/f'{sha[:10]}.patch').write_text(git('show','--format=fuller',sha)+'\n')
provenance=dict(source_commit=source,source_remote='https://github.com/rkayaith/rocm-libraries.git',merged_generator='0dc576dd7fcbe34f99044e09748805557abd2e05',remote_base_before_rebase='0e04af33f9',working_tree_diff=git('diff','HEAD','--','projects/hipblaslt/tensilelite'),generator_python_inventory_count=len(inv),generator_python_inventory_mismatches=mismatch,untracked_generator=git('ls-files','--others','--exclude-standard','--','projects/hipblaslt/tensilelite/tensilelite').splitlines(),archive_exclusions=['__pycache__','*.so'],generator_tar_sha256=hashlib.sha256((B/'generator.tar.gz').read_bytes()).hexdigest(),commits=commits,container_stopped=True,container_status='exited',root_available_bytes=380511858688)
(P/'source-provenance.json').write_text(json.dumps(provenance,indent=2)+'\n');(B/'provenance.json').write_text(json.dumps(provenance,indent=2)+'\n')
print(P)
