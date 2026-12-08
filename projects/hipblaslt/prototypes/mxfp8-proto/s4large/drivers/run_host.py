# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
from pathlib import Path
import subprocess as sp,json,sys
w=Path(__file__).resolve().parents[1];sys.path.insert(0,str(w/'drivers'));sys.argv=['batch','specs/manifest.json']
# Import batch only after CPU freeze has completed. Its own idle gates cover every capture, validation and timing.
assert 'LARGE_BUILD_DONE' in (w/'results/preparation.log').read_text()
c='rkayaith-aiter-custom-hipblaslt-image-proto-fullci-s4large'
sp.run(['docker','exec',c,'bash','-c','source patches/env.sh; python drivers/freeze.py'],check=True)
import batch
