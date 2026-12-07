# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Export reviewable task artifacts without captures, binaries or caches."""
from pathlib import Path
import shutil
W=Path(__file__).resolve().parents[1];D=Path('rocm-consolidate-prototype/projects/hipblaslt/prototypes/mxfp8-proto/mi355gen');D.mkdir(parents=True,exist_ok=True)
for name in ['RESULTS.md','results.json','PORTS.md','STATUS.md','RESOURCES.md']:
 shutil.copy2(W/name,D/name)
for name in ['drivers','specs','kernels/baselines']:
 shutil.copytree(W/name,D/name,dirs_exist_ok=True,ignore=shutil.ignore_patterns('__pycache__','*.pyc'))
print(D)
