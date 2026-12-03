# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""tm.py TAG SHAPE SAC ORDER [rt.py args...]   (host side, physical GPU 6, relaxed gate)

Paired graph-timer run of rt.py (full rotation RT_XROT=1, 4 passes forward/reverse) with the round-8 timer rule:
sacrificial copies sacL/sacR of the validated spec SAC (label=spec, rt.py --v syntax) flank 'prod' in ORDER
(comma list; 'prod' is expanded to sacL,prod,sacR). Gate (round8/COORDINATOR relaxed gate): GPU 6 0% busy and baseline
VRAM before/after, foreign VRAM 0 and foreign GFX-time growth 0 during the run (sampled every 2 s), every check OK, FlyDSL
tuned within 2% of the previous accepted paired median for this shape (results/flyhist-SHAPE.json). Up to 4 attempts;
discarded runs are renamed discard-TAG-aN.json. Output results/TAG.json, gate results/idle/TAG-gate.json.
"""
import json, os, subprocess as sp, sys, time, statistics
from pathlib import Path
W = Path(__file__).resolve().parents[1]; os.chdir(W)
C = 'rkayaith-aiter-custom-hipblaslt-image-proto-r7-shortk2'
B = Path('/sys/bus/pci/devices/0000:e8:00.0')
tag, shape, sac, order = sys.argv[1:5]; rest = sys.argv[5:]
sac_spec = sac.split('=', 1)[1]
core = order.split(',')
order = []
for n in core:
    order.extend(['sacL', 'prod', 'sacR'] if n == 'prod' else [n])
args = ['--v', 'prod=plain:prod:0:0', '--v', 'sacL=' + sac_spec, '--v', 'sacR=' + sac_spec] + rest
(W / 'results/idle').mkdir(parents=True, exist_ok=True)
OWN = set()


def snapshot():
    d = json.loads(sp.run(['amd-smi', 'process', '-g', '6', '--json'], capture_output=True, text=True, check=True).stdout)
    OWN.update(int(x) for x in sp.run(['docker', 'top', C, '-eo', 'pid'], capture_output=True, text=True).stdout.split()[1:] if x.isdigit())
    procs = []
    for g in d:
        for r in g.get('process_list', []):
            p = r.get('process_info')
            if isinstance(p, dict):
                procs.append(dict(pid=p['pid'], ours=p['pid'] in OWN, vram=p['memory_usage']['vram_mem']['value'], gfx_ns=p['usage']['gfx']['value']))
    return dict(t=time.time(), busy=int((B / 'gpu_busy_percent').read_text()), vram=int((B / 'mem_info_vram_used').read_text()), procs=procs)


def idle(s):
    return s['busy'] == 0 and s['vram'] < 400000000 and all(p['vram'] == 0 for p in s['procs'] if not p['ours'])


hist_f = W / f'results/flyhist-{shape}.json'
hist = json.loads(hist_f.read_text()) if hist_f.exists() else []
out = W / f'results/{tag}.json'
for attempt in range(1, 5):
    before = snapshot()
    if not idle(before):
        print('WAIT idle', before['busy'], before['vram'], flush=True); time.sleep(15); continue
    cmd = ['docker', 'exec', '-e', 'RT_XROT=1', '-e', 'RT_PASSES=4', '-e', 'RT_BUS=e8', '-e', 'RT_ORDER=' + ','.join(order),
           C, 'bash', '/workspace/patches/in.sh', shape, 'time', f'results/{tag}.json'] + args
    ss = [before]
    with open(W / f'results/logs-{tag}-a{attempt}.log', 'w') as log:
        proc = sp.Popen(cmd, stdout=log, stderr=sp.STDOUT)
        while proc.poll() is None:
            ss.append(snapshot()); time.sleep(2)
    time.sleep(3); ss.append(snapshot())
    foreign = {}
    vmax = 0
    for s in ss:
        for p in s['procs']:
            if not p['ours']:
                vmax = max(vmax, p['vram']); foreign.setdefault(p['pid'], []).append(p['gfx_ns'])
    g = dict(attempt=attempt, samples=len(ss), foreign_pids=len(foreign), foreign_vram_max=vmax,
             foreign_gfx_ns_growth=max([max(v) - min(v) for v in foreign.values()] or [0]), idle_before=idle(ss[0]), idle_after=idle(ss[-1]),
             returncode=proc.returncode)
    g['pass_'] = g['idle_before'] and g['idle_after'] and vmax == 0 and g['foreign_gfx_ns_growth'] == 0 and proc.returncode == 0
    try:
        rr = json.loads(out.read_text())
        tm = rr['timing']; g['checks_ok'] = all(isinstance(c, dict) and c.get('ok') for k_, c in rr['check'].items() if c != 'diagnostic' and k_ not in rr.get('dropped', []))
        g['dropped'] = rr.get('dropped', []); g['all_timed'] = set(tm) == set(order) - set(g['dropped'])
        ft = tm['flydsl']['median_us'] if 'flydsl' in tm else None
        prior = statistics.median(hist) if hist else None
        g['flydsl_us'] = ft; g['previous_paired_median'] = prior; g['flydsl_drift'] = abs(ft / prior - 1) if (ft and prior) else 0
        g['telemetry'] = {k: rr['telemetry'][k]['median'] for k in ('power_w', 'sclk_mhz') if rr['telemetry'].get(k)}
        g['pass_'] = g['pass_'] and g['checks_ok'] and g['all_timed'] and g['flydsl_drift'] <= 0.02
    except Exception as ex:
        g['pass_'] = False; g['error'] = repr(ex)[:300]
    (W / f'results/idle/{tag}-a{attempt}.jsonl').write_text(''.join(json.dumps(s) + '\n' for s in ss))
    (W / f'results/idle/{tag}-gate.json').write_text(json.dumps(g, indent=2) + '\n')
    if g['pass_']:
        if g.get('flydsl_us'):
            hist.append(g['flydsl_us']); hist_f.write_text(json.dumps(hist))
        print('PASS', tag, {k: round(v['median_us'], 3) for k, v in rr['timing'].items()}, 'gate', {k: g.get(k) for k in ('foreign_pids', 'flydsl_drift', 'telemetry')}, flush=True)
        break
    print('DISCARD', tag, g, flush=True)
    if out.exists():
        out.rename(W / f'results/discard-{tag}-a{attempt}.json')
else:
    print('FAILED', tag, flush=True); sys.exit(1)
