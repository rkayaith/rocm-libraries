# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Host supervisor: two independent containers, one shape per GPU at a time."""
from pathlib import Path
import subprocess as sp, sys, json, os

W = Path(__file__).resolve().parents[1]
gpu = int(sys.argv[1]); assert gpu in [0, 2, 6, 7]
os.environ['SPECFIRST_GPU'] = str(gpu)
os.environ['SPECFIRST_DEADLINE'] = {0:'2026-12-09T04:30:00+00:00',2:'2026-12-09T08:10:00+00:00',6:'2026-12-09T05:30:00+00:00',7:'2026-12-09T05:30:00+00:00'}[gpu]
sp.run([sys.executable, str(W/'drivers/batch.py'), f'specs/gpu{gpu}-manifest.json'], cwd=W, check=True)
print('GPU_BATCH_COMPLETE', gpu, flush=True)
