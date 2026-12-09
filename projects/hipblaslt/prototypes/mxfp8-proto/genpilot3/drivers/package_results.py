# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Package exact final text artifacts and source provenance from this checkout."""
from pathlib import Path
import json,hashlib,shutil,subprocess as sp,re
B=Path(__file__).resolve().parents[1];C=B/'checkout';E=B/'evidence';P=C/'projects/hipblaslt/prototypes/mxfp8-proto/genpilot3'
def git(*a):return sp.check_output(['git',*a],cwd=C,text=True).strip()
assert git('rev-parse','--show-toplevel')==str(C)
P.mkdir(parents=True,exist_ok=True)
suffixes={'.s','.diff','.json','.jsonl','.log','.txt','.disasm','.py','.sh','.yaml','.csv','.cpp','.hpp','.h','.map'}
for directory in ['kernels','results','specs','patches','asmlab']:
 for p in (E/directory).rglob('*'):
  if not p.is_file() or p.is_symlink() or '__pycache__' in p.parts or 'cap' in p.parts or 'build' in p.parts:continue
  if p.suffix not in suffixes:continue
  q=P/p.relative_to(E);q.parent.mkdir(parents=True,exist_ok=True);shutil.copyfile(p,q)
for p in (B/'reference').glob('*.s'):
 q=P/'reference'/p.name;q.parent.mkdir(parents=True,exist_ok=True);shutil.copyfile(p,q)
for p in (B/'drivers').glob('*'):
 if p.name not in ['start.sh','sync_generator.sh','generate.py','prepare_run.py','batch.py','static.py','disassemble_defaults.py','smoke.py','quick.py','inventory.py','package_results.py','write_report.py']:continue
 if p.suffix not in ['.py','.sh']:continue
 q=P/'drivers'/p.name;q.parent.mkdir(exist_ok=True);shutil.copyfile(p,q)
for n in ['STATUS.md','RESOURCES.md']:shutil.copyfile(B/n,P/n)
publication=git('rev-parse','HEAD');source='776bda97fdd2ec3fcab087bc6b143978ab8e077d';assert not git('diff',source,'HEAD','--','projects/hipblaslt/tensilelite');base='f46f77d0c1';src='projects/hipblaslt/tensilelite'
assert not git('diff','HEAD','--',src)
(P/'source-changes.patch').write_text(git('diff','--binary',base,source,'--',src)+'\n')
inv=json.loads((E/'results/generator-source-inventory.json').read_text());mismatch=[p for p,h in inv.items() if not (C/p).exists() or hashlib.sha256((C/p).read_bytes()).hexdigest()!=h];assert not mismatch,mismatch
local={str(p.relative_to(C)):hashlib.sha256(p.read_bytes()).hexdigest() for p in sorted((C/src/'tensilelite').rglob('*.py')) if '__pycache__' not in p.parts};assert local==inv
commits=[]
for line in reversed(git('log',base+'..'+source,'--format=%H %s','--',src).splitlines()):
 sha,msg=line.split(' ',1);assert msg.startswith('mxfp8 gen: '),msg
 patch=git('show','--format=','--unified=0',sha,'--',src);ranges=[];file=None
 for l in patch.splitlines():
  if l.startswith('+++ b/'):file=l[6:]
  elif l.startswith('@@') and file:
   m=re.search(r'\+(\d+)(?:,(\d+))?',l);ranges.append(dict(file=file,start=int(m[1]),count=int(m[2] or 1)))
 numstat=[l.split('\t') for l in git('show','--format=','--numstat',sha,'--',src).splitlines()]
 commits.append(dict(commit=sha,message=msg,changed_ranges=ranges,lines_added=sum(int(l[0]) for l in numstat),lines_removed=sum(int(l[1]) for l in numstat),files=[l[2] for l in numstat]))
 (P/'source-commits').mkdir(exist_ok=True);(P/'source-commits'/f'{sha[:10]}.patch').write_text(git('show','--format=fuller',sha,'--',src)+'\n')
assert len(commits)==17,len(commits)
for n in ['install_environment.py','audit_source.py']:
 p=E/'drivers'/n
 if p.exists():shutil.copyfile(p,P/'drivers'/n)
shutdown=json.loads((E/'results/shutdown.json').read_text()) if (E/'results/shutdown.json').exists() else None
provenance=dict(source_commit=source,publication_merge_commit=publication,source_remote='https://github.com/rkayaith/rocm-libraries.git',merged_generator='0dc576dd7fcbe34f99044e09748805557abd2e05',remote_base_before_rebase=base,working_tree_diff='',generator_python_inventory_count=len(inv),generator_python_inventory_mismatches=mismatch,untracked_generator=git('ls-files','--others','--exclude-standard','--',src+'/tensilelite').splitlines(),commits=commits,shutdown=shutdown)
(P/'source-provenance.json').write_text(json.dumps(provenance,indent=2)+'\n');(B/'provenance.json').write_text(json.dumps(provenance,indent=2)+'\n')
print(P)
