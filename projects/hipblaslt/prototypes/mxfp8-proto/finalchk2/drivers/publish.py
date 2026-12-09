# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Stage only task sources and current evidence into the task-owned Git checkout."""
from pathlib import Path
import json,shutil,sys
W=Path(__file__).resolve().parents[1];D=W/'checkout/projects/hipblaslt/prototypes/mxfp8-proto/finalchk2';D.mkdir(parents=True,exist_ok=True)
def cp(p):
 q=D/p.relative_to(W);q.parent.mkdir(parents=True,exist_ok=True);shutil.copyfile(p,q)
mode=sys.argv[1]
if mode=='sources':
 for n in ['batch.py','scan_manifest.py','hazscan.py','final_audit.py','native.py','preserve2048.py','compact_pipeline.py','epilogue_prefetch.py','epilogue_overlap.py','specialized_epilogue.py','rebuild.py','source_audit.py','render.py','summarize.py','start.sh','stop.py','install_environment.py','evidence.py','diagnostic.py','disassemble_defaults.py','publish.py']:
  cp(W/'drivers'/n)
 for sub in ['patches','asmlab']:
  for p in (W/sub).rglob('*'):
   if p.is_file() and p.suffix in ['.py','.sh','.cpp','.map']:cp(p)
 manifests=['additive-manifest.json','scale-manifest.json','epilogue-manifest.json','overlap-manifest.json','specialized-manifest.json','specialized-overlap-manifest.json','extended2048-manifest.json','complete-manifest.json']
 needed={W/'kernels/audit/512-compact-reapply.s'}
 for n in manifests:
  p=W/'specs'/n
  if not p.exists():continue
  cp(p)
  for r in json.loads(p.read_text()):
   for v in r['variants']:
    if v['label']=='prod':continue
    f=W/v['spec'].split(':')[1].removeprefix('/workspace/');needed.add(f)
    if v.get('audit_parent'):needed.add(W/v['audit_parent'])
 for p in list(needed):
  # Frozen parents support each recorded source difference.
  parent=W/'inputs/original-kernels'/p.name
  if parent.exists():needed.add(parent)
 for p in needed:
  cp(p)
  for f in p.parent.glob(p.stem+'*.diff'):cp(f)
 for n in ['n512-manifest.json','n2048-manifest.json','final512-manifest.json','final2048-manifest.json','previous512.json','previous2048.json','previous-source-audit.json','preserved-source-audit.json','legacy-capture-source.json','frozen-source-provenance.json','decisions.json','full-ci-file-manifest.json','python-packages.json','aiter-source-reference-hashes.json','aiter-source-reference.json','default-kernel-identity.json','diagnostic512.json','diagnostic2048.json','diagnostic512-audit.json','diagnostic2048-audit.json']:
  p=W/'specs'/n
  if p.exists():cp(p)
 for p in (W/'kernels/diagnostic').glob('*.s'):cp(p)
 for p in (W/'kernels/default').glob('*.disasm'):cp(p)
 cp(W/'input-audit.json')
else:
 for n in ['RESULTS.md','results.json','REPRODUCE.md','RESOURCES.md','STATUS.md']:cp(W/n)
 for p in (W/'results').rglob('*.json'):
  if 'cap' in p.relative_to(W/'results').parts or 'build' in p.relative_to(W/'results').parts or 'discard' in p.name or 'attempt' in p.name:continue
  # Current full-CI environment, accepted paired sets, validation and source checks.
  if p.name in ['static.json','runtime-static.json']:continue
  cp(p)
 for p in (W/'kernels/default').glob('*.disasm'):cp(p)
print('STAGED',mode,D)
