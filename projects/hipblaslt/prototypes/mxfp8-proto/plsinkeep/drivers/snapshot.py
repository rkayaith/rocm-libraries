# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Snapshot one validated shape before mutable manifests advance."""
from pathlib import Path
import json,sys,shutil
W=Path(__file__).resolve().parents[1];sh=sys.argv[1]
for src,dst in [('specs/manifest.json',f'specs/completed-{sh}-final.json'),('specs/diagnostics.json',f'specs/completed-{sh}-diagnostics.json'),('results/runtime-static.json',f'results/completed-{sh}-runtime-static.json'),('results/final-source-audit.json',f'results/completed-{sh}-final-source-audit.json'),('results/preservation-audit.json',f'results/completed-{sh}-preservation-audit.json'),('results/static.json',f'results/completed-{sh}-static.json')]:
 shutil.copy2(W/src,W/dst)
print('SNAPSHOT',sh)
