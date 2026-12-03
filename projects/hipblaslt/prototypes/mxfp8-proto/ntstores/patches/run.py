# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Host-side GPU6 relaxed gate, telemetry, paired timing and FlyDSL drift check.

Usage: python3 run.py SHAPE TAG. Never schedules a second timing workload.
"""
import json
import os
import subprocess
import sys
import threading
import time
from pathlib import Path

shape, tag = sys.argv[1:]
root = Path(__file__).resolve().parents[1]
container = os.environ['NTSTORES_CONTAINER']
c = json.loads(subprocess.check_output(['docker','inspect',container]))[0]
assert c['Name'] == '/' + container
assert c['Config']['Labels']['task_root'] == str(root)
assert c['Config']['Labels']['task'] == 'round7/ntstores'
assert any(m['Source'] == str(root) and m['Destination'] == '/workspace' for m in c['Mounts'])
cid = c['Id']
pci = Path('/sys/bus/pci/devices/0000:e8:00.0')
hw = next((pci/'hwmon').glob('hwmon*'))
samples = []
errors = []
stop = threading.Event()


def state():
    row = dict(utc=time.time())
    for key, path in dict(busy=pci/'gpu_busy_percent',vram=pci/'mem_info_vram_used',power_uw=hw/'power1_input',cap_uw=hw/'power1_cap',sclk_hz=hw/'freq1_input',mclk_hz=hw/'freq2_input').items():
        row[key] = int(path.read_text())
    data = json.loads(subprocess.check_output(['amd-smi','process','-g','6','--json'],text=True))
    row['processes'] = []
    for gpu in data:
        for process in gpu.get('process_list',[]):
            p = process.get('process_info')
            if not isinstance(p,dict):
                continue
            pid = p['pid']
            try:
                owned = cid in Path(f'/proc/{pid}/cgroup').read_text()
            except OSError:
                # Resolve vanished processes from an earlier recorded sample.
                old = [r for s in samples for r in s['processes'] if r['pid'] == pid]
                owned = old[-1]['owned'] if old else False
            row['processes'].append(dict(pid=pid,owned=owned,vram=p['memory_usage']['vram_mem']['value'],gfx_ns=p['usage']['gfx']['value']))
    samples.append(row)
    return row


def idle(row):
    assert row['busy'] == 0 and row['vram'] < 400_000_000, row
    assert all(p['vram'] == 0 for p in row['processes']), row
    assert row['cap_uw'] == 1_000_000_000, row


def sample():
    while not stop.wait(2):
        try:
            state()
        except Exception as e:
            errors.append(str(e))


idle(state())
thread = threading.Thread(target=sample)
thread.start()
try:
    with (root/'results'/f'{tag}.log').open('w') as log:
        result = subprocess.run(['timeout','-s','KILL','900','docker','exec',container,'bash','patches/case.sh',shape,'time',tag],stdout=log,stderr=subprocess.STDOUT)
finally:
    stop.set()
    thread.join()
for attempt in range(10):
    after = state()
    if after['busy'] == 0 and after['vram'] < 400_000_000:
        break
    time.sleep(1)
idle(after)
first, last, vmax = {}, {}, 0
for s in samples:
    for p in s['processes']:
        if p['owned']:
            continue
        vmax = max(vmax,p['vram'])
        first.setdefault(p['pid'],p['gfx_ns'])
        last[p['pid']] = p['gfx_ns']
growth = max([last[p]-first[p] for p in first] or [0])
ok = result.returncode == 0 and vmax == 0 and growth == 0 and not errors
data = json.loads((root/'results'/f'{tag}.json').read_text()) if result.returncode == 0 else {}
timing = data.get('timing',data.get('summary',{}))
fly = timing.get('flydsl',{}).get('median_us')
previous = root/'results'/f'{shape}-previous-fly.json'
drift = None
if fly is not None and previous.exists():
    prev = json.loads(previous.read_text())['median_us']
    drift = abs(fly/prev-1)
    ok = ok and drift <= .02
gate = dict(ok=ok,returncode=result.returncode,foreign_vram_max=vmax,foreign_gfx_ns_growth=growth,errors=errors,flydsl_us=fly,flydsl_drift=drift,samples=samples)
(root/'results'/'idle'/f'{tag}-gate.json').write_text(json.dumps(gate,indent=2)+'\n')
print('GATE',tag,'PASS' if ok else 'FAIL','foreign_vram',vmax,'foreign_gfx_growth',growth,'fly_drift',drift,flush=True)
print('PAIRED',shape,{k:round(v['median_us'],3) for k,v in timing.items()},flush=True)
assert ok, gate
if fly is not None:
    previous.write_text(json.dumps(dict(median_us=fly,tag=tag))+'\n')
