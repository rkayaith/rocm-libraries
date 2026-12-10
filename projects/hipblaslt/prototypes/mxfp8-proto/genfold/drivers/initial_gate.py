# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Read activity only after a grant exists; reject foreign allocations before container creation."""
from pathlib import Path
import json, shutil, subprocess, sys
from grant import require
GPU = int(sys.argv[1])
require(GPU)
assert shutil.disk_usage('/').free >= 50 * 2**30
bus = {4:'85', 5:'95'}[GPU]
b = Path(f'/sys/bus/pci/devices/0000:{bus}:00.0')
assert int((b/'gpu_busy_percent').read_text()) == 0
assert int((b/'mem_info_vram_used').read_text()) < 400000000
p = json.loads(subprocess.check_output(['amd-smi','process','-g',str(GPU),'--json']))
for g in p:
    for r in g.get('process_list', []):
        q = r.get('process_info')
        if isinstance(q, dict):
            assert q['memory_usage']['vram_mem']['value'] == 0
print('INITIAL_GATE_PASS', GPU)
