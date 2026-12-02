# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""close128 one-process chain timer (asm prototypes + FlyDSL), layout-aware.
dtv copy: adds SPEC prefix '~' = timing-only diagnostic (numerically wrong by construction; checked and
recorded, timed WITHOUT output validation). Otherwise identical to close128/patches/c128_chain.py.

Usage (in the container, cwd /workspace/layouts):
  python3 /workspace/close128/patches/c128_chain.py {check|time} SPEC... --out OUT.json [--quick] [--fly CAPDIR] [--real-fly]
SPEC: [!]LABEL=CAPDIR[:CODE][@LAYOUT][#gGRID]
  LAYOUT: plain (default; row-major W, expanded scales), p (COL16_4R16 W), c (compact SW[36,160]), pc
  #gGRID: launch with GRID workgroups instead of the captured grid (kernargs unchanged)
  leading '!': negative control, must FAIL the strict check (never timed)
All asm variants share one logical problem: the layouts fixture (per-row X exponents, per-32x32-block W
exponents; FP32 reference of the dequantized operands), 72 rotating W/SW slots (>= 400 MiB) in time mode.
FlyDSL is the replayed capture of the tuned launch (its own capture data/reference).
Timer: asmlab replay.graph_timer (2 traversals, 5 warmups, 30x5 replays, forward/reverse passes).
"""
import os, sys, json, copy, argparse
from pathlib import Path
import torch
import fixture, lab, replay
from aiter.ops.shuffle import shuffle_weight

p = argparse.ArgumentParser()
p.add_argument('mode', choices=['check', 'time'])
p.add_argument('specs', nargs='+')
p.add_argument('--out', required=True)
p.add_argument('--quick', action='store_true')
p.add_argument('--fly', default=None)
p.add_argument('--real-fly', action='store_true')
p.add_argument('--repeat', type=int, default=20)
a = p.parse_args()
fixture.setup_environment()
original = fixture.logical_inputs
saved = {}


def logical(data, backend):
    x, w, sw = original(data, 'flydsl'); saved.update(x=x, w=w, sw=sw); return x, w, sw


fixture.logical_inputs = logical
realhip, roles, ref, info = fixture.build('hipbmm', 'probe', 1)
r = roles(0); w = saved['w']; sw = saved['sw'][::32].contiguous(); assert sw.shape == (36, 160)
golden = realhip[0](); torch.cuda.synchronize()
ns = 72 if a.mode == 'time' else 4
plain = [{'W': r['W'].view(torch.uint8).clone(), 'SW': r['SW'].view(torch.uint8).clone()} for _ in range(ns)]
wpre = shuffle_weight(w, (16, 16)).view(torch.uint8)
pre = [{'W': wpre.clone(), 'SW': plain[i]['SW']} for i in range(ns)]
compact = [sw.view(torch.uint8).clone() for _ in range(ns)]
caps = {}
record = {'argv': sys.argv, 'shape': [fixture.T, 1152, 5120], 'mode': a.mode, 'slots': ns,
          'fixture': 'per-row X and per-32x32-block W scale exponent probe', 'check': {}, 'variants': {}}
functions, validators, failed = {}, {}, []


def assert_check(out, reference):
    rr = fixture.strict_check(out, reference)
    assert rr['ok'], rr


for spec in a.specs:
    diag = spec.startswith('~'); spec = spec.lstrip('~')
    neg = spec.startswith('!'); spec = spec.lstrip('!')
    label, rest = spec.split('=', 1)
    grid = None
    if '#g' in rest:
        rest, g = rest.split('#g'); grid = int(g)
    layout = 'plain'
    if '@' in rest:
        rest, layout = rest.split('@')
    d, code = (rest.split(':', 1) + [None])[:2]
    if d not in caps:
        caps[d] = lab.Capture(d)
        assert tuple(caps[d].roles['Y']['shape']) == (fixture.T, 1152)
    cap = caps[d]
    v = lab.Variant(label, cap, code, nslots=1)
    if grid:
        v.cap = copy.copy(cap); v.cap.meta = dict(cap.meta, grid=[grid, 1, 1])
    v.shared = {'X': r['X'].view(torch.uint8), 'SX': r['SX'].view(torch.uint8)}
    v.slots = [dict(s) for s in (pre if 'p' in layout and layout != 'plain' else plain)]
    if 'c' in layout and layout != 'plain':
        for i, s in enumerate(v.slots):
            s['SW'] = compact[i]
    if os.environ.get('C128_SD'):
        o = v.launch(0); torch.cuda.synchronize()
        t = o.as_strided((o.numel(),), (1,)).view(torch.int32)[:32 * 8704 // 4].cpu()
        torch.save(t, os.environ['C128_SD'] + f'/{label}.pt'); print(label, 'saved state dump', flush=True)
        continue
    if os.environ.get('C128_DUMP'):
        o = v.launch(0); torch.cuda.synchronize()
        t = o.as_strided((o.numel(),), (1,)).view(torch.int32)
        n = int(os.environ['C128_DUMP'])
        if os.environ.get('C128_DUMP3'):
            import collections; print(label, 'dump3', collections.Counter(hex(x & 0xffffffff) for x in t[:576].tolist()), flush=True)
            bad = [(i // 4, i % 4, hex(x & 0xffffffff)) for i, x in enumerate(t[:576].tolist()) if x & 0x7fffffff]
            print(label, 'bad', bad[:40], flush=True)
        for j in range(n): print(label, 'dump', j, [hex(x) for x in t[32*j:32*j+8].tolist()], flush=True)
        continue
    chk = replay.check_variant(v, ref, golden, a.repeat)
    chk['expect'] = 'FAIL' if neg else 'PASS'
    good = chk['ok'] and chk['deterministic']
    chk['as_expected'] = (not chk['ok']) if neg else good
    record['check'][label] = chk
    info = v.info(); info.update(layout=layout, grid=grid or cap.meta['grid'][0], negative=neg)
    record['variants'][label] = info
    print(label, 'NEG' if neg else '', 'OK' if chk['as_expected'] else 'UNEXPECTED',
          {k: chk.get(k) for k in ('ok', 'rel_l2', 'deterministic', 'bitwise_equal_capture', 'out_sha256')}, flush=True)
    if not chk['as_expected']:
        failed.append(label)
    if diag:
        record['check'][label]['diagnostic_untimed_validation'] = True
        functions[label] = v.calls(); validators[label] = lambda out: None
        continue
    if neg or not good:
        continue
    functions[label] = v.calls(); validators[label] = lambda out: assert_check(out, ref)

if a.fly:
    fc = lab.Capture(a.fly); fv = lab.Variant('fly', fc, None, None, ns)
    chk = replay.check_variant(fv, fc.ref, fc.golden, a.repeat); record['check']['fly'] = chk
    record['variants']['fly'] = fv.info(); print('fly', {k: chk.get(k) for k in ('ok', 'rel_l2', 'deterministic')}, flush=True)
    if chk['ok']:
        functions['fly'] = fv.calls(); validators['fly'] = (lambda rr: (lambda out: assert_check(out, rr)))(fc.ref)
if a.real_fly:
    fly, _, fref, finfo = fixture.build('flydsl', 'probe', ns)
    assert_check(fly[0](), fref); functions['flydsl-call'] = fly
    validators['flydsl-call'] = lambda out: assert_check(out, fref); record['flydsl_fixture'] = finfo
record['unexpected'] = failed
if a.mode == 'time' and len(functions) > 1:
    raw = replay.graph_timer(functions, validators, 10 if a.quick else 30, 2)
    record['timing'] = replay.summarize(raw); record['raw'] = raw
    for k, t in record['timing'].items():
        print(f"{k:14s} {t['median_us']:7.3f} us  spread {t['order_spread_pct']:.2f}%", flush=True)
Path(a.out).write_text(json.dumps(record, indent=2))
print('unexpected:', failed)
