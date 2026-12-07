#!/bin/bash
# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
set -euo pipefail
cd /home/rkayaith/aiter-custom-hipblaslt-image/tmp/gap-prototype-20261201/round8/n32chain
container=rkayaith-aiter-custom-hipblaslt-image-proto-fullci-n32chain
python3 -c 'import shutil; assert shutil.disk_usage("/").free >= 100*2**30'
grep -q EXACT_ENV_READY results/resume-exact-python.log
docker exec "$container" bash -c 'source patches/env.sh; python drivers/source_check.py' > results/resume-source-check.log 2>&1
python3 drivers/batch.py specs/manifest.json > results/batch-resume.log 2>&1
python3 - <<'CHECK'
import shutil,time,json,subprocess
from pathlib import Path
b=Path('/sys/bus/pci/devices/0000:98:00.0')
while True:
 assert shutil.disk_usage('/').free >= 100*2**30
 d=json.loads(subprocess.check_output(['amd-smi','process','-g','5','--json']))
 if int((b/'gpu_busy_percent').read_text())==0 and int((b/'mem_info_vram_used').read_text())<400000000 and all(p['process_info']['memory_usage']['vram_mem']['value']==0 for g in d for p in g.get('process_list',[]) if isinstance(p.get('process_info'),dict)):break
 time.sleep(5)
Path('results/diagnostic-idle-gate.json').write_text(json.dumps({'root_free_bytes':shutil.disk_usage('/').free,'gpu5_idle':True,'processes':d},indent=2)+'\n')
CHECK
docker exec "$container" bash -c 'source patches/env.sh; python drivers/prove_guard.py; python drivers/disassemble_defaults.py' > results/diagnostics.log 2>&1
