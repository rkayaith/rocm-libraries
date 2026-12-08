# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Audit the task-built hipb extension's runtime dependencies without GPU work."""
from pathlib import Path
import ctypes,json,subprocess as sp,os
import torch
W=Path('/workspace');extension=Path('/venv/cache/aiter/module_hipbsolgemm.so');assert extension.exists();ctypes.CDLL(str(extension))
patterns=['libamdhip64','libhipblaslt','librocblas','libhsa-runtime64','libhiprtc','libhipblas.so']
maps=sorted({line.split()[-1] for line in Path('/proc/self/maps').read_text().splitlines() if any(x in line for x in patterns) and '/' in line.split()[-1]})
assert any('libhipblaslt' in p for p in maps);assert all(os.path.realpath(p).startswith('/opt/rocm/') for p in maps),maps
ldd=sp.check_output(['ldd',str(extension)],text=True);assert 'not found' not in ldd
(W/'results/runtime-mapping.json').write_text(json.dumps(dict(pass_=True,torch_version=torch.__version__,extension=str(extension),mapped_libraries=maps,resolved_paths={p:os.path.realpath(p) for p in maps},ldd=ldd),indent=2)+'\n');print('RUNTIME_MAPPING_PASS',len(maps),flush=True)
