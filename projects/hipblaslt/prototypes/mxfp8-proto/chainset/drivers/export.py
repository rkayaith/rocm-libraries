# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Stream only reviewable task specs, drivers and accepted run/validation evidence."""
from pathlib import Path
import json,subprocess,sys
W=Path(__file__).resolve().parents[1];files=[]
for name in ['README.md','RESULTS.md','results.json','STATUS.md']:
 if (W/name).exists():files.append(name)
for base in ['specs','drivers','results']:
 for p in (W/base).rglob('*'):
  if p.is_symlink() or not p.is_file() or '__pycache__' in p.parts or 'cap' in p.relative_to(W).parts:continue
  if p.suffix not in ['.py','.json','.jsonl','.md','.sh','.log']:continue
  if p.name.startswith('owned-') or p.name=='full-ci-file-manifest.json':continue
  if '-discard' in p.name:continue
  files.append(str(p.relative_to(W)))
subprocess.run(['tar','cf','-','-C',str(W),*sorted(set(files))],check=True)
