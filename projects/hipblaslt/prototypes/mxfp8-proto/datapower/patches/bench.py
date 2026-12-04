# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Host-side gated paired timing on GPU 4 (from retime48 bench.py): every run times all data recipes of one shape.

usage: bench.py TAG SHAPE [SHAPE...]   (env: DP_RUNS=1,2,3 DP_DATA=... DP_NUM=30 DP_MODE=time|ptime DP_XMODE=full|both)
Per run r: core order rot(['prod','ours','fbest','flydsl'], r-1), recipes rotated by 2(r-1); variant-major order
(each kernel's recipes adjacent); production is wrapped as sac@d0, prod@d0, sac@d1, prod@d1, ..., prod@dn, sacE@dn
so the variant after every production launch is a sacrificial copy of our kernel in both pass directions.
Gate (relaxed, coordinator 2026-12-03): GFX busy 0 % and VRAM < 400 MB before/after, no foreign VRAM, no foreign
GFX-time growth while sampling every 2 s, tuned FlyDSL on the probe recipe within 2 % of the previous paired median.
"""
import json, os, subprocess as sp, time, sys, statistics
from pathlib import Path
W = Path(__file__).resolve().parents[1]; os.chdir(W)
C = 'rkayaith-aiter-custom-hipblaslt-image-proto-r7-datapower'
B = Path('/sys/bus/pci/devices/0000:88:00.0')
tag, shapes = sys.argv[1], sys.argv[2:]
rows = {r['shape']: r for r in json.loads((W / 'specs/manifest.json').read_text())}
RUNS = [int(x) for x in os.environ.get('DP_RUNS', '1,2,3').split(',')]
MODE = os.environ.get('DP_MODE', 'time')
XMODE = os.environ.get('DP_XMODE', 'full')
(W / 'results/idle').mkdir(parents=True, exist_ok=True)
OWN = set()


def snapshot():
    d = json.loads(sp.run(['amd-smi', 'process', '-g', '4', '--json'], capture_output=True, text=True, check=True).stdout)
    try: OWN.update(int(x) for x in sp.run(['docker', 'top', C, '-eo', 'pid'], capture_output=True, text=True, check=True).stdout.split()[1:])
    except Exception: pass
    out = []
    for g in d:
        for r in g.get('process_list', []):
            p = r.get('process_info')
            if isinstance(p, dict):
                out.append(dict(pid=p['pid'], ours=p['pid'] in OWN, vram=p['memory_usage']['vram_mem']['value'], gfx_ns=p['usage']['gfx']['value']))
    return dict(t=time.time(), busy=int((B / 'gpu_busy_percent').read_text()), vram=int((B / 'mem_info_vram_used').read_text()), procs=out)


def idle(s): return s['busy'] == 0 and s['vram'] < 400000000 and all(p['vram'] == 0 for p in s['procs'] if not p['ours'])


def checkgate(ss):
    foreign = {}; vmax = 0
    for s in ss:
        for p in s['procs']:
            if p['ours']: continue
            vmax = max(vmax, p['vram']); foreign.setdefault(p['pid'], []).append(p['gfx_ns'])
    growth = max([max(v) - min(v) for v in foreign.values()] or [0])
    return dict(samples=len(ss), foreign_pids=len(foreign), foreign_vram_max=vmax, foreign_gfx_ns_growth=growth,
                pass_=idle(ss[0]) and idle(ss[-1]) and vmax == 0 and growth == 0)


for sh in shapes:
    r = rows[sh]; recipes = (os.environ.get('DP_DATA') or r.get('recipes') or 'probe').split(',')
    prev = []
    for run in RUNS:
        k = run - 1
        core = ['prod', 'ours', 'fbest', 'flydsl']; core = core[k % 4:] + core[:k % 4]
        rec = recipes[(2 * k) % len(recipes):] + recipes[:(2 * k) % len(recipes)]
        xms = [''] if XMODE == 'full' else ['#sx'] if XMODE == 'shared' else ['', '#sx']
        order = []
        for base in core:
            for xm in xms:
                if base == 'prod':
                    for d in rec: order += [f'sac{xm}@{d}', f'prod{xm}@{d}']
                    order.append(f'sacE{xm}@{rec[-1]}')
                else:
                    order += [f'{base}{xm}@{d}' for d in rec]
        if not r.get('fly_best_config'): order = [o for o in order if not o.startswith('fbest')]
        rt = f'{tag}-r{run}-{sh}'; out = W / f'results/{rt}.json'; gatefile = W / f'results/idle/{rt}-gate.json'
        if out.exists() and gatefile.exists() and json.loads(gatefile.read_text()).get('pass_'):
            print('RESUME', rt, flush=True); continue
        rest = r['ours_spec'].split('=', 1)[1]
        args = ['--v', 'prod=plain:prod:0:0', '--v', 'sac=' + rest, '--v', 'sacE=' + rest, '--v', r['ours_spec'], '--num', os.environ.get('DP_NUM', str(r.get('num', 30)))]
        if r.get('fly_best_config'): args += ['--flyk', 'fbest=' + r['fly_best_config']]
        for attempt in range(1, 5):
            before = snapshot()
            if not idle(before):
                print('WAIT idle', rt, before['busy'], before['vram'], flush=True); time.sleep(20); continue
            cmd = ['docker', 'exec', '-e', f"RT_SLOTS={r['slots']}", '-e', 'RT_PASSES=4', '-e', 'RT_BUS=88', '-e', f'DP_XMODE={XMODE}',
                   '-e', 'DP_DATA=' + ','.join(rec), '-e', 'DP_ORDER=' + ','.join(order), '-e', f"RT_PT_SEC={os.environ.get('RT_PT_SEC', '3')}",
                   C, 'bash', '/workspace/patches/in.sh', sh, MODE, f'results/{rt}.json'] + args
            ss = [before]
            with open(W / f'results/{rt}-attempt{attempt}.log', 'w') as log:
                log.write(' '.join(cmd) + '\n'); log.flush()
                proc = sp.Popen(cmd, stdout=log, stderr=sp.STDOUT)
                while proc.poll() is None: ss.append(snapshot()); time.sleep(2)
            time.sleep(4)
            for _ in range(30):   # large runs free tens of GB after exit; wait for the VRAM baseline before the after-snapshot
                if int((B / 'mem_info_vram_used').read_text()) < 400000000 and int((B / 'gpu_busy_percent').read_text()) == 0: break
                time.sleep(2)
            ss.append(snapshot()); g = checkgate(ss); g['returncode'] = proc.returncode
            (W / f'results/idle/{rt}-attempt{attempt}.jsonl').write_text(''.join(json.dumps(s) + '\n' for s in ss))
            try:
                rr = json.loads(out.read_text())
                g['checks_ok'] = all(isinstance(rr['check'].get(n), dict) and rr['check'][n].get('ok') for n in order)
                g['pass_'] &= proc.returncode == 0 and g['checks_ok']
                if MODE == 'ptime':
                    pt = rr['ptime']['flydsl@probe']; ft = sum(x['us'] for x in pt) / len(pt)
                    prior = statistics.median(prev) if prev else None
                    g['flydsl_probe_us'] = ft; g['previous_paired_median'] = prior
                    g['flydsl_drift'] = abs(ft / prior - 1) if prior else 0
                    g['pass_'] &= g['flydsl_drift'] <= .02 and set(rr['ptime']) == set(order)
                if MODE == 'time':
                    ft = rr['timing']['flydsl@probe']['median_us'] if 'flydsl@probe' in rr['timing'] else None
                    prior = statistics.median(prev) if prev else None
                    g['flydsl_probe_us'] = ft; g['previous_paired_median'] = prior
                    g['flydsl_drift'] = abs(ft / prior - 1) if (prior and ft) else 0
                    g['pass_'] &= g['flydsl_drift'] <= .02 and set(rr['timing']) == set(order)
            except Exception as ex:
                g['pass_'] = False; g['error'] = repr(ex)
            gatefile.write_text(json.dumps(g, indent=2) + '\n')
            if g['pass_']:
                prev.append(g['flydsl_probe_us'])
                print('PASS', rt, 'attempt', attempt, json.dumps({k: v for k, v in g.items() if k != 'pass_'}), flush=True); break
            print('DISCARD', rt, json.dumps(g), flush=True)
            if out.exists(): out.rename(W / f'results/discard-{rt}-attempt{attempt}.json')
        else:
            print('FAILED', rt, flush=True)
print('DONE', tag, shapes, flush=True)
