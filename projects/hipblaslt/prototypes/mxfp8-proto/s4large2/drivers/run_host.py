# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
from pathlib import Path
import sys
w=Path(__file__).resolve().parents[1];sys.path.insert(0,str(w/'drivers'));sys.argv=['batch','specs/manifest.json']
assert 'LARGE_BUILD_DONE' in (w/'results/preparation.log').read_text()
import batch
