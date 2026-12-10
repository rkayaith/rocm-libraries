# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Start the hand-only costs after this task's final batch completes naturally."""
from pathlib import Path
import json,subprocess as sp,time,sys
W=Path(__file__).resolve().parents[1];pid=int(sys.argv[1]);proc=Path('/proc')/str(pid)
if proc.exists():assert b'round2-resumed-final-complete.json' in (proc/'cmdline').read_bytes()
while proc.exists() and b'round2-resumed-final-complete.json' in (proc/'cmdline').read_bytes():time.sleep(5)
for i in [1,2,3]:assert json.loads((W/f'results/round2-resumed-final-complete-long-r{i}-gate.json').read_text())['pass_']
raise SystemExit(sp.call(['python3','drivers/batch.py','specs/round2-hand-remaining-costs.json'],cwd=W))
