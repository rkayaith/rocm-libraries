# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Move untouched tables after GPU 6 controls and a GPU 5 table boundary."""
import json
import os
from pathlib import Path
import shutil
import signal
import subprocess as sp
import time

W = Path(__file__).resolve().parents[1]
roots = {g: W.parent / ('chaincap-b' + ('-g' + str(g) if g != 6 else '')) for g in (4, 5, 6)}
containers = {g: 'rkayaith-aiter-custom-hipblaslt-image-proto-r7-' + roots[g].name for g in roots}
transfer = ['bigstore-xe-fwd', 'bigstore-xi-fwd', 'xcdbal-o5-1']

def alive(pid):
    return Path('/proc/' + str(pid)).exists()

def disk():
    free = shutil.disk_usage('/').free
    print('REBALANCE_DISK_GiB', round(free / 2**30, 2), flush=True)
    if free < 100 * 2**30:
        raise RuntimeError('PAUSE_DISK below 100 GiB')

def check_untouched():
    for name in transfer:
        for root in roots.values():
            assert not list((root / 'results').glob(name + '-*')), ('table already started', name, root)

if __name__ == '__main__':
    old = {g: int((roots[g] / 'results/orchestrator.pid').read_text()) for g in roots}
    while alive(old[6]):
        disk()
        print('REBALANCE_WAIT_GPU6_CONTROLS', flush=True)
        time.sleep(30)
    assert 'ALL_CONTROLS_DONE' in (roots[6] / 'results/batch.log').read_text().splitlines()[-3:]
    check_untouched()
    assert alive(old[5]), 'GPU 5 finished before rebalance'
    lines = (roots[5] / 'results/batch.log').read_text().splitlines()
    tag = next(line.split()[1] for line in reversed(lines) if line.startswith('START '))
    boundary = tag.rsplit('-', 1)[0] + '-3'
    print('REBALANCE_WAIT_BOUNDARY', boundary, flush=True)
    gf = roots[5] / 'results/idle' / (boundary + '-gate.json')
    while not (gf.exists() and json.loads(gf.read_text()).get('pass_')):
        disk()
        assert alive(old[5]), 'GPU 5 stopped before boundary'
        time.sleep(2)
    check_untouched()
    disk()
    # Verify ownership of both host processes; stopping our container catches any
    # next invocation launched between the passed boundary and this reload.
    assert Path(f'/proc/{old[5]}/cwd').resolve() == roots[5]
    assert b'patches/bench.py' in Path(f'/proc/{old[5]}/cmdline').read_bytes()
    children = [int(x) for x in sp.check_output(['ps', '-o', 'pid=', '--ppid', str(old[5])], text=True).split()]
    for pid in children:
        assert Path(f'/proc/{pid}/cwd').resolve() == roots[5]
        assert b'python3\x00patches/bench.py' in Path(f'/proc/{pid}/cmdline').read_bytes()
        os.kill(pid, signal.SIGTERM)
    os.kill(old[5], signal.SIGTERM)
    sp.run(['docker', 'stop', containers[5]], check=True)
    check_untouched()
    for root in roots.values():
        mp = root / 'specs/manifest.json'
        jobs = json.loads(mp.read_text())
        for j in jobs:
            if j['id'] in transfer:
                assert j['gpu'] == 5
                j['gpu'] = 6
        mp.write_text(json.dumps(jobs, indent=2) + '\n')
        ap = root / 'specs/gpu-assignment.json'
        assignment = json.loads(ap.read_text())
        for row in assignment:
            if row['batch'] in transfer:
                row.update(gpu=6, bdf='0000:e8:00.0')
        ap.write_text(json.dumps(assignment, indent=2) + '\n')
    disk()
    sp.run(['docker', 'start', containers[5]], check=True)
    new = {}
    for g in (5, 6):
        disk()
        env = dict(os.environ, CHAINCAP_GPU=str(g))
        with (roots[g] / 'results/batch.log').open('a') as log:
            p = sp.Popen(['bash', '-c', 'python3 patches/bench.py && python3 patches/controls.py'], cwd=roots[g], env=env, stdout=log, stderr=sp.STDOUT, start_new_session=True)
        new[g] = p.pid
        (roots[g] / 'results/orchestrator.pid').write_text(str(p.pid) + '\n')
    record = dict(t=time.time(), transferred=transfer, from_gpu=5, to_gpu=6, completed_boundary=boundary, old_pids=old, new_pids=new, gpu6_controls_completed_before_transfer=True)
    (W / 'results/rebalance.json').write_text(json.dumps(record, indent=2) + '\n')
    print('REBALANCE_DONE', json.dumps(record), flush=True)
