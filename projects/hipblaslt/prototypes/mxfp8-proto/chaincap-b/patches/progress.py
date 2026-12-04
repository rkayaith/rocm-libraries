# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Read-only batch progress and disk check; never launches GPU work."""
import argparse
import json
import shutil
from pathlib import Path

W = Path(__file__).resolve().parents[1]
p = argparse.ArgumentParser()
p.add_argument('--pid', type=int)
a = p.parse_args()
pid_file = W / 'results/orchestrator.pid'
pid = a.pid or (int(pid_file.read_text()) if pid_file.exists() else 687772)
accepted = tables = 0
for j in json.loads((W / 'specs/manifest.json').read_text()):
    for binding in j['bindings']:
        count = 0
        for i in (1, 2, 3):
            tag = f'{j["id"]}-{binding}-{i}'
            out, gate = W / 'results' / (tag + '.json'), W / 'results/idle' / (tag + '-gate.json')
            if not out.exists() or not gate.exists():
                continue
            try:
                d, g = json.loads(out.read_text()), json.loads(gate.read_text())
                if g.get('pass_') and all(v['source'] == 'prod' or d['variants'][v['label']].get('source_sha256') == v['actual_sha256'] for v in j['variants']):
                    count += 1
            except (json.JSONDecodeError, KeyError):
                pass  # A running output is not accepted evidence.
        accepted += count
        tables += count == 3
log = (W / 'results/batch.log').read_text()
starts = [x for x in log.splitlines() if x.startswith(('START ', 'DISK_CONTROL '))]
print('CHAINMON ' + json.dumps(dict(accepted=accepted, tables=tables, phase=starts[-1] if starts else '',
                                  free_GiB=round(shutil.disk_usage('/').free / 2**30, 2),
                                  running=Path(f'/proc/{pid}').exists(), controls_done='ALL_CONTROLS_DONE' in log)))
