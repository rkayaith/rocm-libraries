# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Export source/evidence, excluding captures, compiled objects, archives and caches."""
from pathlib import Path
import shutil
W=Path(__file__).resolve().parents[1];D=Path('rocm-consolidate-prototype/projects/hipblaslt/prototypes/mxfp8-proto/mi355gen');D.mkdir(parents=True,exist_ok=True)
def ignore(directory,names):
 return [n for n in names if n in ['__pycache__','cap','cache','build','co'] or n.endswith(('.pyc','.so','.o','.hsaco','.co','.bin','.pt','.whl','.gz','.tar'))]
for name in ['RESULTS.md','results.json','PORTS.md','STATUS.md','RESOURCES.md']:
 if (W/name).exists():shutil.copy2(W/name,D/name)
for name in ['drivers','specs','kernels','transfer/prototypes','patches','asmlab']:
 if (W/name).exists():shutil.copytree(W/name,D/name,dirs_exist_ok=True,ignore=ignore)
# Only task evidence, never source-host transient command logs or SSH banners.
selected=['generation.json','generation.log','generation-odd-final.log','generation-gr8.log','probe-generated-gate.json','probe-generated-gate-samples.jsonl','source-preflight.json','full-ci-install-audit.json','aiter-source-check.json','torch-smoke.json','aiter-smoke.json','exact-python-install.json','container-audit.json','flydsl-config-rows.json','final-stop-audit.json','gpu-static.json','required-capture-transfer.json','source-hazards.log','owned-parent-stop.json','batch.log']
(D/'results').mkdir(exist_ok=True)
for p in (W/'results').glob('*'):
 if p.is_file() and p.suffix in ['.json','.jsonl','.log'] and (p.name in selected or p.name.startswith(('n32chain-','mi355gen-largen-','m1152n','m1792n','m4096n','m5120n','m8192n'))):shutil.copy2(p,D/'results'/p.name)
if (W/'results/validation').exists():shutil.copytree(W/'results/validation',D/'results/validation',dirs_exist_ok=True,ignore=ignore)
print(D)
