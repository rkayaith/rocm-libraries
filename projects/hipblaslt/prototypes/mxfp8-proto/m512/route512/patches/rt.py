"""route512 runner: chain B kernels (bridged onto a fresh production capture) vs FlyDSL, M=1152 N=512 K=5120.

Adapted from round5/close512/chain_replay.py. Kernels are launched with the kernarg of a fresh MI350X
production hipb_mm capture rewritten by round7/remeasure/patches/launch_bridge.py (metadata-name
mapping, numWG and WGM word patched), so no TensileLite solution record is needed.

usage: rt.py {check,time,once} CAPDIR --out F [--v LABEL=LAYOUT:CODE.s:GRID:WGMWORD ...]
             [--fly LABEL=FLYCAPDIR ...] [--negative] [--quick] [--no-real] [--iters N]
LAYOUT p = shuffle_weight(16,16) weights (DTV kernels), plain = row-major. WGMWORD: kernarg word 8
(WGM | WGMXCC << 16 | CU count << 22). --fly replays a FlyDSL capture with its own captured inputs and
72 rotating weight copies. The real FlyDSL call (tuned t48x64x256_w1x4_nb5_sk1_bd2_xcd) is always
added in check/time unless --no-real. Telemetry: sysfs power/clock of PCI 0000:78:00.0 (GPU 3) at 5 Hz.
"""
import os, sys, json, time, threading, argparse
from pathlib import Path
import torch
sys.path.insert(0, str(Path(__file__).resolve().parent))
import fixture, lab, replay
from launch_bridge import adapt
from aiter.ops.shuffle import shuffle_weight

p = argparse.ArgumentParser()
p.add_argument('mode', choices=['check', 'time', 'once', 'dump'])
p.add_argument('cap'); p.add_argument('--out', required=True)
p.add_argument('--v', action='append', default=[]); p.add_argument('--fly', action='append', default=[])
p.add_argument('--negative', action='store_true'); p.add_argument('--quick', action='store_true')
p.add_argument('--no-real', action='store_true'); p.add_argument('--iters', type=int, default=12)
p.add_argument('--bus', default=os.environ.get('RT_BUS', '78'))
a = p.parse_args()


class Monitor:
    def __init__(self, bus):
        self.root = Path('/sys/bus/pci/devices') / f'0000:{bus}:00.0'; self.samples = []; self.stop = threading.Event()
    def sample(self):
        hw = next((self.root / 'hwmon').glob('hwmon*')); row = {'t': time.time()}
        for k, f in (('power_uw', hw / 'power1_input'), ('cap_uw', hw / 'power1_cap'), ('sclk_hz', hw / 'freq1_input'),
                     ('mclk_hz', hw / 'freq2_input'), ('busy', self.root / 'gpu_busy_percent'), ('temp_mc', hw / 'temp1_input')):
            try: row[k] = int(f.read_text())
            except (OSError, ValueError): row[k] = None
        self.samples.append(row)
    def run(self):
        while not self.stop.is_set(): self.sample(); self.stop.wait(0.2)
    def __enter__(self): self.th = threading.Thread(target=self.run, daemon=True); self.th.start(); return self
    def __exit__(self, *x): self.stop.set(); self.th.join()
    def summary(self):
        def st(k, s=1.0):
            v = sorted(r[k] / s for r in self.samples if r.get(k) is not None)
            return {'n': len(v), 'min': v[0], 'median': v[len(v) // 2], 'max': v[-1]} if v else None
        return {'power_w': st('power_uw', 1e6), 'cap_w': st('cap_uw', 1e6), 'sclk_mhz': st('sclk_hz', 1e6),
                'mclk_mhz': st('mclk_hz', 1e6), 'busy_pct': st('busy'), 'temp_c': st('temp_mc', 1e3)}


fixture.setup_environment()
original = fixture.logical_inputs; saved = {}
def logical(data, backend):
    x, w, sw = original(data, 'flydsl'); saved.update(x=x, w=w, sw=sw); return x, w, sw
fixture.logical_inputs = logical  # 32x32-block weight scale exponents for every backend (close512 probe)
realhip, roles, ref, info = fixture.build('hipbmm', 'probe', 1)
r = roles(0); w = saved['w']
cap = lab.Capture(a.cap); assert tuple(cap.roles['Y']['shape']) == (fixture.T, 1152)
cap.ref = ref; cap.golden = realhip[0](); torch.cuda.synchronize()
ns = 4 if a.mode == 'check' else 72
plain = [{'W': r['W'].view(torch.uint8).clone(), 'SW': r['SW'].view(torch.uint8).clone()} for _ in range(ns)]
pre = [{'W': shuffle_weight(w, (16, 16)).view(torch.uint8).clone(), 'SW': plain[i]['SW']} for i in range(ns)]
functions, validators = {}, {}
record = {'shape': [fixture.T, 1152, 5120], 'mode': a.mode, 'slots': ns, 'argv': sys.argv, 'check': {}, 'variants': {}}
def assert_check(out, reference):
    res = fixture.strict_check(out, reference); assert res['ok'], res
for spec in a.v:
    if os.environ.get('RT_DEBUG_PROD'):
        pv = lab.Variant('prod', cap, None, nslots=1); pv.launch(0); torch.cuda.synchronize(); print('DBG prod ok', flush=True)
    label, rest = spec.split('=', 1); layout, code, grid, word = rest.split(':')
    # kernel info0 = GSU | StaggerU << 16: the production SK capture carries 0; these non-SK kernels need GSU = 1
    # (GSU != 1 skips the epilogue argument loads and takes the GSU workspace paths).
    c = adapt(cap, code, {'block': [256, 1, 1], 'grid': [int(grid), 1, 1],
                          'args': {'numWG': int(grid), 'kernel info1': int(word, 0), 'kernel info0': int(os.environ.get('RT_INFO0', '1'), 0)}})
    c.ref, c.golden = cap.ref, cap.golden
    v = lab.Variant(label, c, code, nslots=1)
    v.shared = {'X': r['X'].view(torch.uint8), 'SX': r['SX'].view(torch.uint8)}
    v.slots = [dict(s) for s in (pre if layout == 'p' else plain)]
    if a.negative:
        for s in v.slots: s['SW'] = torch.roll(s['SW'], 1)
    if os.environ.get('RT_DEBUG'):
        for k, t in {**v.shared, **v.slots[0]}.items():
            print('DBG', k, hex(t.data_ptr()), tuple(t.shape), t.stride(), t.is_contiguous(), t.numel() * t.element_size(), cap.roles[k]['nbytes'], cap.roles[k]['shape'], flush=True)
        y = torch.empty(v.y['nbytes'], dtype=torch.uint8, device='cuda'); ka = v.kernarg(0, y, {})
        print('DBG Y', hex(y.data_ptr()), 'ka', ka.hex(), 'meta', {k: c.meta[k] for k in ('grid', 'block', 'shmem', 'api', 'flags', 'kernarg_size')}, v.hsaco, flush=True)
        print('DBG v.cap is c', v.cap is c, v.cap.meta['grid'], len(v.template), flush=True)
        v.launch(0); torch.cuda.synchronize(); print('DBG launch ok', flush=True)
    record['variants'][label] = dict(v.info(), layout=layout, grid=int(grid), wgm_word=hex(int(word, 0)),
                                     reconstructed=c.reconstructed_launch)
    if a.mode == 'dump':  # diagnostic: one launch, raw Y bytes to OUT.LABEL.bin
        y = v.launch(0); torch.cuda.synchronize()
        Path(f'{a.out}.{label}.bin').write_bytes(y.contiguous().view(torch.uint8).cpu().numpy().tobytes()); print('dumped', label, flush=True)
        continue
    if a.mode == 'once':
        functions[label] = v.calls(); continue
    chk = replay.check_variant(v, ref, cap.golden, 20); record['check'][label] = chk; print(label, chk, flush=True)
    if chk['ok'] and chk['deterministic']:
        functions[label] = v.calls(); validators[label] = lambda out: assert_check(out, ref)
for spec in a.fly:
    label, d = spec.split('=', 1); fc = lab.Capture(d)
    v = lab.Variant(label, fc, None, neg='scale' if a.negative else None, nslots=ns)
    record['variants'][label] = v.info()
    if a.mode == 'once':
        functions[label] = v.calls(); continue
    fref = torch.load(Path(d) / 'ref.pt').cuda(); fgold = torch.load(Path(d) / 'out.pt').cuda()
    chk = replay.check_variant(v, fref, fgold, 20); record['check'][label] = chk; print(label, chk, flush=True)
    if chk['ok'] and chk['deterministic']:
        functions[label] = v.calls(); validators[label] = (lambda fr: (lambda out: assert_check(out, fr)))(fref)
if a.mode in ('once', 'dump'):
    for label, fs in functions.items():
        for i in range(a.iters): fs[i % len(fs)]()
        torch.cuda.synchronize(); print('once', label, a.iters, flush=True)
    Path(a.out).write_text(json.dumps(record, indent=2)); sys.exit(0)
if not a.no_real:
    fly, _, fref, finfo = fixture.build('flydsl', 'probe', ns)
    assert_check(fly[0](), fref); functions['flydsl'] = fly; validators['flydsl'] = lambda out: assert_check(out, fref)
    record['flydsl_fixture'] = finfo
if a.mode == 'time' and len(functions) > 1:
    with Monitor(a.bus) as mon:
        raw = replay.graph_timer(functions, validators, 10 if a.quick else 30, 2)
    record['timing'] = replay.summarize(raw); record['raw'] = raw; record['telemetry'] = mon.summary()
    record['telemetry_samples'] = mon.samples
    print({k: round(v['median_us'], 3) for k, v in record['timing'].items()}, flush=True)
    print('telemetry', json.dumps(record['telemetry']), flush=True)
Path(a.out).write_text(json.dumps(record, indent=2))
