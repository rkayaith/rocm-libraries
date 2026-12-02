# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Run the original layout fixture at T=128 with the asmlab modules on PYTHONPATH."""
from pathlib import Path
import runpy
import fixture
fixture.T = 128
repo = Path(__file__).resolve().parents[5]
runpy.run_path(str(repo / 'projects/hipblaslt/tensilelite/prototypes/mxfp8-t128/layout_replay.py'), run_name='__main__')
