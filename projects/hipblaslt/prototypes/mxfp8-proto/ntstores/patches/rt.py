# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""n2048b runner: chain B kernels vs FlyDSL on the same buffers, M=1152 N=2048 K=5120.

PyTorch Y[2048,1152] = X[2048,5120] @ W[1152,5120].T; hipBLASLt descriptor M=1152 (A = weights), N=2048 (B = tokens),
K=5120. Adapted from round7/route512 rt.py and round6/n2048 chain_replay.py.

usage: rt.py {check,time,once,dump} --out F [--v LABEL=LAYOUT:CAPDIR:CODE ...] [--negative] [--quick] [--no-fly]
LAYOUT p = shuffle_weight(W, (16, 16)) weights (register-loaded kernels), plain = row-major. CODE '-' = captured code.

Every variant shares one X/SX allocation and one set of 72 rotating W/SW slots (>= 400 MiB). FlyDSL (tuned
t96x128x256_w1x4_nb3_sk1_bd2_xcd, real AITER call) reads the SAME X bytes and the SAME preshuffled W slot tensors
(asserted byte-equal to its own fixture), with its own 32x32-block weight scales and activation scales (FlyDSL's
scale formats differ from hipBLASLt's). Telemetry: sysfs power/clock of PCI RT_BUS (default e8 = GPU 6) at 5 Hz.
"""
import os, sys, json, time, threading, argparse
from pathlib import Path
import torch
sys.path.insert(0, str(Path(__file__).resolve().parent))
import fixture, lab, replay
from aiter.ops.shuffle import shuffle_weight

p = argparse.ArgumentParser()
p.add_argument('mode', choices=['check', 'time', 'once', 'dump'])
p.add_argument('--out', required=True)
p.add_argument('--v', action='append', default=[])
p.add_argument('--negative', action='store_true'); p.add_argument('--quick', action='store_true')
p.add_argument('--no-fly', action='store_true'); p.add_argument('--iters', type=int, default=12)
p.add_argument('--num', type=int, default=30)
p.add_argument('--kpart', type=int, default=0, help='dump: reference over the first KPART K tiles (256) only')
p.add_argument('--bus', default=os.environ.get('RT_BUS', 'e8'))
a = p.parse_args()


class Monitor:
    def __init__(self, bus):
        self.root = Path('/sys/bus/pci/devices') / f'0000:{bus}:00.0'; self.samples = []; self.stop = threading.Event()
    def sample(self):
        row = {'t': time.time()}
        try:
            hw = next((self.root / 'hwmon').glob('hwmon*'))
        except StopIteration:
            self.samples.append(row); return
        for k, f in (('power_uw', hw / 'power1_input'), ('cap_uw', hw / 'power1_cap'), ('sclk_hz', hw / 'freq1_input'),
                     ('mclk_hz', hw / 'freq2_input'), ('busy', self.root / 'gpu_busy_percent'), ('temp_mc', hw / 'temp1_input')):
            try: row[k] = int(f.read_text())
            except (OSError, ValueError): row[k] = None
        try: row['vram_b'] = int((self.root / 'mem_info_vram_used').read_text())
        except (OSError, ValueError): row['vram_b'] = None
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
                'mclk_mhz': st('mclk_hz', 1e6), 'busy_pct': st('busy'), 'temp_c': st('temp_mc', 1e3), 'vram_mb': st('vram_b', 2**20)}


fixture.setup_environment()
original = fixture.logical_inputs; saved = {}
def logical(data, backend):
    x, w, sw = original(data, 'flydsl'); saved.update(x=x, w=w, sw=sw); return x, w, sw
fixture.logical_inputs = logical  # 32x32-block weight scale exponents for every backend (probe)
realhip, roles, ref, info = fixture.build('hipbmm', 'probe', 1)
r = roles(0); w = saved['w']
golden = realhip[0](); torch.cuda.synchronize()
ns = 4 if a.mode == 'check' else 72
plain = [{'W': r['W'].view(torch.uint8).clone(), 'SW': r['SW'].view(torch.uint8).clone()} for _ in range(ns)]
pre = [{'W': shuffle_weight(w, (16, 16)).view(torch.uint8).clone(), 'SW': plain[i]['SW']} for i in range(ns)]
X = r['X'].view(torch.uint8); SX = r['SX'].view(torch.uint8)
functions, validators = {}, {}
record = {'shape': {'pytorch': [fixture.T, 1152, 5120], 'hipblaslt_MNK': [1152, fixture.T, 5120]}, 'mode': a.mode,
          'slots': ns, 'argv': sys.argv, 'check': {}, 'variants': {}}
def assert_check(out, reference):
    res = fixture.strict_check(out, reference); assert res['ok'], res
caps = {}
for spec in a.v:
    label, rest = spec.split('=', 1); layout, capdir, code, *grid = rest.split(':')
    if grid:   # per-variant launch grid (Stream-K): own Capture object with the grid replaced
        c = lab.Capture(capdir); c.meta = dict(c.meta, grid=[int(grid[0]), 1, 1])
    else:
        if capdir not in caps:
            caps[capdir] = lab.Capture(capdir)
        c = caps[capdir]
    c.ref, c.golden = ref, golden
    v = lab.Variant(label, c, None if code == '-' else code, nslots=1)
    v.shared = {'X': X, 'SX': SX}
    v.slots = [dict(s) for s in (pre if layout == 'p' else plain)]
    if a.negative:
        for s in v.slots: s['SW'] = torch.roll(s['SW'], 1)
    record['variants'][label] = dict(v.info(), layout=layout)
    # every timed call reads its own weight slot: distinct W/SW pointers in the kernargs of all slots
    import struct as _st
    _y = torch.empty(v.y['nbytes'], dtype=torch.uint8, device='cuda')
    _wp = set(); _sp = set()
    for _i in range(len(v.slots)):
        _ka = v.kernarg(_i, _y, {})
        for off, kind, key, _d in c.words:
            if key == 'W': _wp.add(_st.unpack_from('<Q', _ka, off)[0])
            if key == 'SW': _sp.add(_st.unpack_from('<Q', _ka, off)[0])
    record.setdefault('slot_check', {})[label] = {'slots': len(v.slots), 'distinct_W_ptrs': len(_wp), 'distinct_SW_ptrs': len(_sp),
        'W_bytes_per_slot': int(v.slots[0]['W'].numel()), 'rotation_MiB': len(v.slots) * (v.slots[0]['W'].numel() + v.slots[0]['SW'].numel()) / 2**20}
    del _y
    if a.mode == 'dump':
        y = v.launch(0); torch.cuda.synchronize()
        Path(f'{a.out}.{label}.bin').write_bytes(y.contiguous().view(torch.uint8).cpu().numpy().tobytes()); print('dumped', label, flush=True)
        Path(f'{a.out}.SW.bin').write_bytes(v.slots[0]['SW'].cpu().numpy().tobytes()); Path(f'{a.out}.SX.bin').write_bytes(SX.cpu().numpy().tobytes())
        rr = ref
        if a.kpart:
            from vllm.model_executor.layers.quantization.utils.mxfp8_utils import dequant_mxfp8_to_bf16, mxfp8_e4m3_quantize
            xq_, xs_ = mxfp8_e4m3_quantize(saved['x']); kp = 256 * a.kpart
            rr = dequant_mxfp8_to_bf16(xq_, xs_).float()[:, :kp] @ dequant_mxfp8_to_bf16(saved['w'], saved['sw']).float()[:, :kp].T
        e = (y.float() - rr).abs() / (rr.abs() + rr.pow(2).mean().sqrt() * 2**-3)   # [T, 1152]
        bad = (e > 2**-6) | ~torch.isfinite(y.float())
        bt = bad.view(fixture.T // 16, 16, 1152 // 16, 16).any(3).any(1)   # [token blocks, weight blocks]
        print('bad 16x16 blocks', int(bt.sum()), 'of', bt.numel(), 'relL2', float((y.float() - rr).norm() / rr.norm()), 'ynorm/rnorm', float(y.float().norm() / rr.norm()), flush=True)
        tb = bt.view(fixture.T // 16, 9, 8).any(0).int()  # weight tile x 16-row group
        print('bad (weight tile, 16-row group) any token:\n', tb.cpu().numpy(), flush=True)
        tt = torch.zeros(22, 9, dtype=torch.int32)
        bb = bad.cpu()
        for w1 in range(22):
            for w0 in range(9):
                tt[w1, w0] = int(bb[96 * w1:96 * w1 + 96, 128 * w0:128 * w0 + 128].any())
        Path(f'{a.out}.{label}.tiles.txt').write_text('\n'.join(''.join(str(int(x)) for x in row) for row in tt))
        kb = bt.any(1).int()
        print('bad token blocks (16):', kb.nonzero().flatten().tolist()[:40], flush=True)
        continue
    if a.mode == 'once':
        functions[label] = v.calls(); continue
    if label == 'final':
        golden = v.launch(0).clone()
    chk = replay.check_variant(v, ref, golden, 20); record['check'][label] = chk; print(label, chk, flush=True)
    if not a.negative:
        assert chk['ok'] and chk['deterministic'] and chk['bitwise_equal_capture'], (label, chk)
    else:
        assert not chk['ok'], (label, chk)
    if chk['ok'] and chk['deterministic']:
        functions[label] = v.calls(); validators[label] = lambda out: assert_check(out, ref)
    elif os.environ.get('RT_DIAG_NOCHECK'):
        functions[label] = v.calls(); validators[label] = lambda out: None
if not a.no_fly and a.mode in ('time', 'once', 'check'):
    from vllm.model_executor.kernels.linear.mxfp8 import rocm_block32_gemm as rb
    fcalls, froles, fref, finfo = fixture.build('flydsl', 'probe', ns)
    f0 = froles(0)
    same_x = torch.equal(f0['X'].view(torch.uint8), X)
    same_w = all(torch.equal(froles(i)['W'].contiguous().view(torch.uint8).flatten(), pre[i]['W'].flatten()) for i in range(ns))
    record['flydsl_binding'] = {'same_X_bytes': same_x, 'same_W_bytes': same_w}
    assert same_x and same_w, record['flydsl_binding']
    xq = X.view(f0['X'].dtype).view(f0['X'].shape); fxs = f0['SX']
    def mk(i):
        wt = pre[i]['W'].view(froles(i)['W'].dtype).view(froles(i)['W'].shape); ws = froles(i)['SW']
        def call():
            out = torch.empty((fixture.T, 1152), dtype=torch.bfloat16, device='cuda')
            rb._aiter_gemm(xq, fxs, wt, ws, out); return out
        return call
    fly = [mk(i) for i in range(ns)]
    record.setdefault('slot_check', {})['flydsl'] = {'slots': ns, 'distinct_W_ptrs': len({pre[i]['W'].data_ptr() for i in range(ns)}),
        'distinct_SW_ptrs': len({froles(i)['SW'].data_ptr() for i in range(ns)})}
    fo = fly[0](); torch.cuda.synchronize(); fchk = fixture.strict_check(fo, fref)
    fchk['equal_to_unbound_fixture'] = bool(torch.equal(fo, fcalls[0]()))
    record['check']['flydsl'] = fchk; record['flydsl_fixture'] = finfo; print('flydsl', fchk, record['flydsl_binding'], flush=True)
    del fcalls
    if fchk['ok']:
        functions['flydsl'] = fly; validators['flydsl'] = lambda out: assert_check(out, fref)
if a.mode in ('once', 'dump'):
    for label, fs in functions.items():
        for i in range(a.iters): fs[i % len(fs)]()
        torch.cuda.synchronize(); print('once', label, a.iters, flush=True)
    Path(a.out).write_text(json.dumps(record, indent=2)); sys.exit(0)
if a.mode == 'time' and len(functions) > 1:
    with Monitor(a.bus) as mon:
        raw = replay.graph_timer(functions, validators, 10 if a.quick else a.num, 2)
    record['timing'] = replay.summarize(raw); record['raw'] = raw; record['telemetry'] = mon.summary()
    record['telemetry_samples'] = mon.samples
    print({k: round(v['median_us'], 3) for k, v in record['timing'].items()}, flush=True)
    print('slots', json.dumps(record.get('slot_check')), flush=True)
    print('telemetry', json.dumps(record['telemetry']), flush=True)
Path(a.out).write_text(json.dumps(record, indent=2))
