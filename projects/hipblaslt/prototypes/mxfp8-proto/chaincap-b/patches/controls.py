# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""After timings finish, verify the strict-check sentinel per shape and pilot FlyDSL determinism."""
import json, os, shutil, subprocess as sp, time
from pathlib import Path

W = Path(__file__).resolve().parents[1]
os.chdir(W)
from activity import C, GPU, BUS, snapshot, idle, gate
jobs = json.loads((W / 'specs/manifest.json').read_text())
selected = {}
for j in jobs:
    key = j['shape']
    vs = [v for v in j['variants'] if v['label'] != 'prod' and not v.get('unavailable')]
    selected.setdefault(key, (j, vs[0]))

def run(tag, j, variants, negative=False, fly=False, binding='full', historical_slots=False):
    out = W / 'results' / (tag + '.json')
    gf = W / 'results/idle' / (tag + '-gate.json')
    if out.exists() and gf.exists() and json.loads(gf.read_text()).get('pass_'):
        print('RESUME_CONTROL', tag, flush=True)
        return json.loads(out.read_text())
    for attempt in range(1, 31):
        free = shutil.disk_usage('/').free
        print('DISK_CONTROL', tag, free, flush=True)
        if free < 100 * 2**30:
            raise RuntimeError('PAUSE_DISK below 100 GiB')
        before = snapshot()
        if not idle(before):
            time.sleep(5)
            continue
        cmd = ['docker', 'exec', '-e', 'CHAINCAP_GPU='+str(GPU), '-e', 'RT_XROT=' + ('1' if binding == 'full' else ''), '-e', 'RT_BUS='+BUS, '-e', 'HIP_VISIBLE_DEVICES=0', C,
               'bash', '-c', 'cd /workspace; source asmlab/scripts/env.sh; python3 patches/rt.py "$@"',
               'controls', 'check', j['cap_copy'], '--out', 'results/' + tag + '.json']
        # Shape variables are set explicitly on docker exec, before the command.
        cmd[2:2] = sum((['-e', k + '=' + str(v)] for k, v in
                         [('ASMLAB_T', j['N']), ('ASMLAB_H1', j['K']), ('ASMLAB_H2', j['M'])]), [])
        if historical_slots:
            cmd[2:2] = ['-e', 'RT_SLOTS=' + str(j['slots'])]
        if negative:
            cmd.append('--negative')
        if not fly:
            cmd.append('--no-real')
        for v in variants:
            cmd.extend(['--v', v['spec']])
        if fly:
            for f in j['fly']:
                cmd.extend(['--flyk', f])
        ss = [before]
        with (W / 'results' / (tag + '.log')).open('w') as log:
            p = sp.Popen(cmd, stdout=log, stderr=sp.STDOUT)
            with (W / 'results/own-pids.jsonl').open('a') as f:
                f.write(json.dumps(dict(tag=tag, pid=p.pid, cmd=cmd, t=time.time())) + '\n')
            while p.poll() is None:
                ss.append(snapshot())
                time.sleep(2)
        for _ in range(20):
            time.sleep(2)
            ss.append(snapshot())
            if idle(ss[-1]):
                break
        g = gate(ss)
        g['returncode'] = p.returncode
        if p.returncode:
            gf.write_text(json.dumps(g, indent=2) + '\n')
            raise RuntimeError('control runner failed: ' + tag)
        d = json.loads(out.read_text())
        checks = list(d['check'].values())
        g['control_expected_pass'] = all(not c['ok'] for c in checks) if negative else all(
            c['ok'] and c.get('deterministic') for c in checks)
        g['pass_'] &= g['control_expected_pass']
        gf.write_text(json.dumps(g, indent=2) + '\n')
        if g['pass_']:
            print('PASS_CONTROL', tag, flush=True)
            return d
        print('DISCARD_CONTROL', tag, g, flush=True)
    raise RuntimeError('control activity gate never cleared: ' + tag)

if __name__ == '__main__':
    for shape, (j, v) in selected.items():
        if j.get('gpu',6)!=GPU: continue
        run('negative-' + shape, j, [v], negative=True)
    j = jobs[0]
    if GPU==6: run('pilot-determinism', j, j['variants'], fly=True)
    print('ALL_CONTROLS_DONE', flush=True)
