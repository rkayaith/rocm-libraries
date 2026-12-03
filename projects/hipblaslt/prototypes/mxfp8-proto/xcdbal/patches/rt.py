"""big8k runner (from n512c rt.py): kernels bridged onto a fresh production capture vs FlyDSL on the SAME buffers.
PyTorch Y[512,25600] = X[512,6144] @ W[25600,6144].T; hipBLASLt descriptor M=25600 (A = weights), N=512 (B = tokens), K=6144.

FlyDSL (n2048b binding): the real AITER call reads the same X bytes and the same preshuffled W slot tensors as the
hipBLASLt-side variants (asserted byte-equal to its own fixture), with its own 32x32 weight-scale / 1x32 activation-scale
tensors (FlyDSL's scale formats). --flyk LABEL=KERNELNAME adds FlyDSL calls with an explicit kernelName (run_bmm_a8w8_mxfp8,
the same path the tuned call takes) on the same buffers. --no-real drops the tuned FlyDSL call.

Adapted from round5/close512/chain_replay.py. Kernels are launched with the kernarg of a fresh MI350X
production hipb_mm capture rewritten by round7/remeasure/patches/launch_bridge.py (metadata-name
mapping, numWG and WGM word patched), so no TensileLite solution record is needed.

usage: rt.py {check,time,once} CAPDIR --out F [--v LABEL=LAYOUT:CODE.s:GRID:WGMWORD ...]
             [--fly LABEL=FLYCAPDIR ...] [--negative] [--quick] [--no-real] [--iters N]
LAYOUT p = shuffle_weight(16,16) weights (DTV kernels), plain = row-major. WGMWORD: kernarg word 8
(WGM | WGMXCC << 16 | CU count << 22). --fly replays a FlyDSL capture with its own captured inputs and
72 rotating weight copies. The real FlyDSL call (tuned t48x64x256_w1x4_nb5_sk1_bd2_xcd) is always
added in check/time unless --no-real. Telemetry: sysfs power/clock of PCI 0000:88:00.0 (GPU 4) at 5 Hz.
"""
import os, sys, json, time, threading, argparse
from pathlib import Path
import torch
sys.path.insert(0, str(Path(__file__).resolve().parent))
import fixture, lab, replay
from launch_bridge import adapt
from aiter.ops.shuffle import shuffle_weight

p = argparse.ArgumentParser()
p.add_argument('mode', choices=['check', 'time', 'once', 'dump', 'tstamp', 'ptime', 'stress', 'xstamp', 'sstress'])
p.add_argument('cap'); p.add_argument('--out', required=True)
p.add_argument('--v', action='append', default=[]); p.add_argument('--fly', action='append', default=[])
p.add_argument('--flyk', action='append', default=[]); p.add_argument('--num', type=int, default=30)
p.add_argument('--negative', action='store_true'); p.add_argument('--quick', action='store_true')
p.add_argument('--no-real', action='store_true'); p.add_argument('--iters', type=int, default=12)
p.add_argument('--bus', default=os.environ.get('RT_BUS', '88'))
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
        while not self.stop.is_set(): self.sample(); self.stop.wait(float(os.environ.get('RT_MON_DT', 0.2)))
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
cap = lab.Capture(a.cap); assert tuple(cap.roles['Y']['shape']) == (fixture.T, fixture.H2)
cap.ref = ref; cap.golden = realhip[0](); torch.cuda.synchronize()
ns = 4 if a.mode == 'check' else int(os.environ.get('RT_SLOTS', 8))
plain = [{'W': r['W'].view(torch.uint8).clone(), 'SW': r['SW'].view(torch.uint8).clone()} for _ in range(ns)]
pre = [{'W': shuffle_weight(w, (16, 16)).view(torch.uint8).clone(), 'SW': plain[i]['SW']} for i in range(ns)]
XROT = bool(os.environ.get('RT_XROT'))   # big16k: every slot also has its own activation + activation-scale copy
if XROT:
    for i in range(ns):
        xs = {'X': r['X'].view(torch.uint8).clone(), 'SX': r['SX'].view(torch.uint8).clone()}
        plain[i].update(xs); pre[i].update(xs)
functions, validators = {}, {}
record = {'shape': [fixture.T, fixture.H2, fixture.H1], 'mode': a.mode, 'slots': ns, 'argv': sys.argv, 'check': {}, 'variants': {}}
def assert_check(out, reference):
    res = fixture.strict_check(out, reference); assert res['ok'], res
for spec in a.v:
    if os.environ.get('RT_DEBUG_PROD'):
        pv = lab.Variant('prod', cap, None, nslots=1); pv.launch(0); torch.cuda.synchronize(); print('DBG prod ok', flush=True)
    label, rest = spec.split('=', 1); layout, code, grid, word = rest.split(':')
    # kernel info0 = GSU | StaggerU << 16: the production SK capture carries 0; these non-SK kernels need GSU = 1
    # (GSU != 1 skips the epilogue argument loads and takes the GSU workspace paths).
    if code == 'prod':   # the captured production launch itself (code object and kernarg as captured)
        c, code, c.reconstructed_launch = cap, None, None
    else:
        c = adapt(cap, code, {'block': [256, 1, 1], 'grid': [int(grid), 1, 1],
                              'args': {'numWG': int(grid), 'kernel info1': int(word, 0), 'kernel info0': int(os.environ.get('RT_INFO0', '0'), 0),
                                       **({} if os.environ.get('RT_NOSK') else {'skGrid': int(grid), 'skTiles': int(grid)})}})
    c.ref, c.golden = cap.ref, cap.golden
    v = lab.Variant(label, c, code, nslots=1)
    v.shared = {} if XROT else {'X': r['X'].view(torch.uint8), 'SX': r['SX'].view(torch.uint8)}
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
    # every timed call reads its own weight slot: distinct W/SW pointers in the kernargs of all slots (n2048b check)
    import struct as _st
    _y = torch.empty(v.y['nbytes'], dtype=torch.uint8, device='cuda'); _wp = set(); _sp = set()
    for _i in range(len(v.slots)):
        _ka = v.kernarg(_i, _y, {})
        for off, kind, key, _d in c.words:
            if key == 'W': _wp.add(_st.unpack_from('<Q', _ka, off)[0])
            if key == 'SW': _sp.add(_st.unpack_from('<Q', _ka, off)[0])
    _xp = set()
    for _i in range(len(v.slots)):
        _ka = v.kernarg(_i, _y, {})
        for off, kind, key, _d in c.words:
            if key == 'X': _xp.add(_st.unpack_from('<Q', _ka, off)[0])
    record.setdefault('slot_check', {})[label] = {'slots': len(v.slots), 'distinct_W_ptrs': len(_wp), 'distinct_SW_ptrs': len(_sp), 'distinct_X_ptrs': len(_xp),
        'W_bytes_per_slot': int(v.slots[0]['W'].numel()),
        'rotation_MiB': len(v.slots) * sum(v.slots[0][k].numel() for k in v.slots[0]) / 2**20 + sum(t.numel() for t in v.shared.values()) / 2**20}
    del _y
    if a.mode == 'dump':  # diagnostic: one launch, raw Y bytes to OUT.LABEL.bin
        y = v.launch(0); torch.cuda.synchronize()
        Path(f'{a.out}.{label}.bin').write_bytes(y.contiguous().view(torch.uint8).cpu().numpy().tobytes()); print('dumped', label, flush=True)
        continue
    if a.mode in ('once', 'tstamp', 'stress', 'xstamp', 'sstress'):
        functions[label] = v.calls(); continue
    if label.startswith('dg'):   # diagnostic variant (wrong output by construction): timed without validation
        functions[label] = v.calls(); validators[label] = lambda out: None; record['check'][label] = 'diagnostic'; continue
    chk = replay.check_variant(v, ref, cap.golden, int(os.environ.get('RT_REPEAT', 20))); record['check'][label] = chk; print(label, chk, flush=True)
    if os.environ.get('RT_STRESS'):   # bitwise stress: N launches cycling over the slots, each compared to the production capture
        g16 = cap.golden.contiguous().view(torch.int16); bad = 0
        for k_ in range(int(os.environ['RT_STRESS'])):
            o_ = v.launch(k_ % len(v.slots)); bad += int(not torch.equal(o_.contiguous().view(torch.int16), g16)); del o_
        chk['stress_launches'] = int(os.environ['RT_STRESS']); chk['stress_mismatches'] = bad; print(label, 'stress', bad, 'mismatches', flush=True)
    if chk['ok'] and chk['deterministic']:
        functions[label] = v.calls(); validators[label] = lambda out: assert_check(out, ref)
for spec in a.fly:
    label, d = spec.split('=', 1); d, *fcode = d.split(':'); fc = lab.Capture(d)
    v = lab.Variant(label, fc, fcode[0] if fcode else None, neg='scale' if a.negative else None, nslots=ns)
    record['variants'][label] = v.info()
    if a.mode in ('once', 'tstamp'):
        functions[label] = v.calls(); continue
    fref = torch.load(Path(d) / 'ref.pt').cuda(); fgold = torch.load(Path(d) / 'out.pt').cuda()
    chk = replay.check_variant(v, fref, fgold, 20); record['check'][label] = chk; print(label, chk, flush=True)
    if chk['ok'] and chk['deterministic']:
        functions[label] = v.calls(); validators[label] = (lambda fr: (lambda out: assert_check(out, fr)))(fref)
if (not a.no_real or a.flyk) and a.mode in ('time', 'once', 'check', 'ptime'):
    from aiter.ops.flydsl.batched_gemm_a8w8 import run_bmm_a8w8_mxfp8
    from vllm.model_executor.kernels.linear.mxfp8 import rocm_block32_gemm as rb
    fcalls, froles, fref, finfo = fixture.build('flydsl', 'probe', ns)
    f0 = froles(0); X = r['X'].view(torch.uint8)
    same_x = torch.equal(f0['X'].view(torch.uint8), X)
    same_w = all(torch.equal(froles(i)['W'].contiguous().view(torch.uint8).flatten(), pre[i]['W'].flatten()) for i in range(ns))
    record['flydsl_binding'] = {'same_X_bytes': same_x, 'same_W_bytes': same_w}
    assert same_x and same_w, record['flydsl_binding']
    xq = X.view(f0['X'].dtype).view(f0['X'].shape); fxs = f0['SX']
    xq0, fxs0 = xq, fxs
    fxs_slots = [fxs.clone() for _ in range(ns)] if XROT else None
    e8 = torch.float8_e8m0fnu
    def mk(i, name):
        wt = pre[i]['W'].view(froles(i)['W'].dtype).view(froles(i)['W'].shape); ws = froles(i)['SW']
        if a.negative: ws = torch.roll(ws.contiguous().view(torch.uint8), 1).view(ws.dtype).view(ws.shape)
        xq, fxs = xq0, fxs0
        if XROT:
            xq = pre[i]['X'].view(f0['X'].dtype).view(f0['X'].shape); fxs = fxs_slots[i]
        m, k = xq.shape; n = wt.shape[0]
        def call():
            out = torch.empty((fixture.T, fixture.H2), dtype=torch.bfloat16, device='cuda')
            if name is None:
                rb._aiter_gemm(xq, fxs, wt, ws, out)
            elif name.startswith('flydsl_mxfp8_8w_') or name.startswith('flydsl_mxpsh_'):
                from aiter.ops.flydsl.mxscale_preshuffle_kernels import run_gemm_a8w8_mxfp8_gfx950
                run_gemm_a8w8_mxfp8_gfx950(xq, wt, fxs, ws, out, kernel_name=name)
            else:
                run_bmm_a8w8_mxfp8(xq.view(m, 1, k), wt.view(1, n, k), fxs.view(e8).view(m, 1, fxs.shape[-1]),
                                   ws.view(e8).view(1, *ws.shape), out.view(m, 1, n), kernel_name=name, x_scale_transposed=False)
            return out
        return call
    specs = ([] if a.no_real else [('flydsl', None)]) + [tuple(x.split('=', 1)) for x in a.flyk]
    for label, name in specs:
        if name is not None and name.startswith('8w_'): name = 'flydsl_mxfp8_8w_256x256x128_F8_F8_B16_' + name[3:]
        elif name is not None and not name.startswith('flydsl_'): name = 'flydsl_bmm_mxfp8_mfma_' + name
        try:
            fly = [mk(i, name) for i in range(ns)]
            fo = fly[0](); torch.cuda.synchronize(); fchk = fixture.strict_check(fo, fref)
            fchk['equal_to_unbound_fixture'] = bool(torch.equal(fo, fcalls[0]()))
            if a.mode == 'check':
                outs = [fly[0]() for _ in range(20)]; torch.cuda.synchronize()
                fchk['deterministic'] = all(torch.equal(o, outs[0]) for o in outs)
        except Exception as ex:
            fchk = {'ok': False, 'error': repr(ex)[:300]}
        fchk['kernel_name'] = name
        record.setdefault('slot_check', {})[label] = {'slots': ns, 'distinct_W_ptrs': len({pre[i]['W'].data_ptr() for i in range(ns)}),
            'distinct_X_ptrs': len({(pre[i]['X'] if XROT else X).data_ptr() for i in range(ns)}),
            'distinct_SW_ptrs': len({froles(i)['SW'].data_ptr() for i in range(ns)})}
        record['check'][label] = fchk; print(label, fchk, flush=True)
        if fchk['ok'] or a.mode == 'once':
            functions[label] = fly; validators[label] = lambda out: assert_check(out, fref)
    record['flydsl_fixture'] = finfo; del fcalls
if a.mode == 'tstamp':   # tstamp.py records, graph of back-to-back launches (as the graph timer)
    import statistics
    q = lambda xs, f: sorted(xs)[min(len(xs) - 1, int(f * len(xs)))]
    res = {}
    for label, fs in functions.items():
        for f in fs[:4]: f()
        torch.cuda.synchronize()
        g = torch.cuda.CUDAGraph()
        with torch.cuda.graph(g):
            outs = [fs[i % len(fs)]() for i in range(a.iters)]
        g.replay(); g.replay(); torch.cuda.synchronize()
        runs, first, last = [], [], []
        for o in outs[4:]:
            b = o.contiguous().view(torch.uint8).view(fixture.T, fixture.H2 * 2).cpu()
            recs = []
            for t1 in range(11):
                for t0 in range(18):
                    for w in range(4):
                        r = b[t1 * 48, t0 * 128 + 32 * w: t0 * 128 + 32 * w + 32].contiguous().view(torch.int32).long() & 0xffffffff
                        recs.append(dict(t1=t1, t0=t0, w=w, st=int(r[0] | (r[1] << 32)), en=int(r[2] | (r[3] << 32)),
                                         hw=int(r[4]), xcc=int(r[5]) & 15, p0=int(r[6]), p1=int(r[7])))
            t0_ = min(r['st'] for r in recs); first.append(t0_); last.append(max(r['en'] for r in recs))
            for r in recs:
                r['st'] = (r['st'] - t0_) * 10; r['en'] = (r['en'] - t0_) * 10
                r['p0'] = ((r['p0'] - (t0_ & 0xffffffff)) % (1 << 32)) * 10 if r['p0'] else None
                r['p1'] = ((r['p1'] - (t0_ & 0xffffffff)) % (1 << 32)) * 10 if r['p1'] else None
            runs.append(recs)
        med = lambda f: statistics.median(f(rs) for rs in runs)
        life = lambda rs: [r['en'] - r['st'] for r in rs]
        out = dict(n=len(runs), start_max=med(lambda rs: max(r['st'] for r in rs)), start_p50=med(lambda rs: q([r['st'] for r in rs], .5)),
                   start_p90=med(lambda rs: q([r['st'] for r in rs], .9)),
                   life_p10=med(lambda rs: q(life(rs), .1)), life_p50=med(lambda rs: q(life(rs), .5)), life_max=med(lambda rs: max(life(rs))),
                   end_p50=med(lambda rs: q([r['en'] for r in rs], .5)), end_p90=med(lambda rs: q([r['en'] for r in rs], .9)),
                   end_max=med(lambda rs: max(r['en'] for r in rs)),
                   period=statistics.median((b_ - a_) * 10 for a_, b_ in zip(first, first[1:])),
                   gap_lastend_to_nextstart=statistics.median((b_ - a_) * 10 for a_, b_ in zip(last, first[1:])))
        if runs[0][0]['p0'] is not None:
            out.update(first_mfma_p50=med(lambda rs: q([r['p0'] for r in rs], .5)), last_mfma_p50=med(lambda rs: q([r['p1'] for r in rs], .5)),
                       last_mfma_max=med(lambda rs: max(r['p1'] for r in rs)))
        # slowest workgroups: which tiles end last (median rank over runs)
        endrank = {}
        for rs in runs:
            for r in rs:
                endrank.setdefault((r['t1'], r['t0']), []).append(r['en'])
        out['latest_tiles'] = sorted(((statistics.median(v), k) for k, v in endrank.items()), reverse=True)[:8]
        out['run0'] = runs[0]
        res[label] = out; print('TSTAMP', label, json.dumps({k: v for k, v in out.items() if k != 'run0'}), flush=True)
    record['tstamp'] = res
    Path(a.out).write_text(json.dumps(record, indent=2, default=str)); sys.exit(0)
if a.mode == 'stress':   # race hunt: --iters launches per variant rotating over the slots, each bitwise vs the production output
    pass
if a.mode == 'xstamp':   # xcdbal: TS=1 kernels (emit8 TS): per-wave start/end realtime + shader-clock records, sustained replay (RT_PT_SEC s)
    import statistics
    os.environ['RT_MON_DT'] = '0.05'; sec = float(os.environ.get('RT_PT_SEC', 3))
    T_, M_ = fixture.T, fixture.H2; NTN, MTN = T_ // 256, M_ // 256
    def decode(o):
        b = o.contiguous().view(torch.uint8).view(T_, 2 * M_)[::128].reshape(2 * NTN, MTN, 4, 128)[..., :64].contiguous().view(torch.int32).cpu().long() & 0xffffffff
        b = b.reshape(-1, 16); b = b[b[:, 8] == 0x58434442]
        st = b[:, 0] | (b[:, 1] << 32); en = b[:, 2] | (b[:, 3] << 32); cs = b[:, 4] | (b[:, 5] << 32); ce = b[:, 6] | (b[:, 7] << 32)
        return dict(wg=b[:, 9], xcc=b[:, 10] & 15, hw=b[:, 11], st=st, en=en, cs=cs, ce=ce, tiles=b[:, 12], steals=b[:, 13])
    res = {}
    with Monitor(a.bus) as mon:
        for label, fs in functions.items():
            for f in fs[:2]: f()
            torch.cuda.synchronize(); g = torch.cuda.CUDAGraph()
            with torch.cuda.graph(g):
                outs = [fs[i % len(fs)]() for i in range(a.iters)]
            g.replay(); torch.cuda.synchronize(); t0 = time.time(); n = 0
            while time.time() - t0 < sec:
                g.replay(); n += 1
                if n % 4 == 0: torch.cuda.synchronize()
            torch.cuda.synchronize(); t1 = time.time()
            smp = [r for r in mon.samples if t0 + (t1 - t0) / 3 <= r['t'] <= t1]
            md = lambda k, s=1.0: statistics.median(r[k] / s for r in smp if r.get(k) is not None)
            runs = []
            for o in outs[2:]:
                d = decode(o); t0_ = int(d['st'].min()); kend = int(d['en'].max())
                px = {}
                for x in range(8):
                    m_ = d['xcc'] == x
                    if not bool(m_.any()): continue
                    dr = (d['en'][m_] - d['st'][m_]).double(); dc = (d['ce'][m_] - d['cs'][m_]).double()
                    px[x] = dict(n=int(m_.sum()), end_max_us=(int(d['en'][m_].max()) - t0_) / 100, end_med_us=float((d['en'][m_] - t0_).double().median()) / 100,
                                 start_max_us=(int(d['st'][m_].max()) - t0_) / 100, mhz=float((dc / dr).median()) * 100)
                gm = []
                for g_ in range(8):
                    m_ = (d['wg'] & 7) == g_
                    gm.append(round(float(((d['ce'][m_] - d['cs'][m_]).double() / (d['en'][m_] - d['st'][m_]).double()).median()) * 100) if bool(m_.any()) else None)
                px['grp_mhz'] = gm; px['xcc_mhz'] = [round(px[x]['mhz']) if x in px else None for x in range(8)]
                px['xcc_end'] = [round(px[x]['end_max_us'], 1) if x in px else None for x in range(8)]
                e0 = ((d['en'] - t0_).double() / 100)
                px['wg_end'] = dict(min=float(e0.min()), p10=float(e0.quantile(.1)), mean=float(e0.mean()), p90=float(e0.quantile(.9)), max=float(e0.max()))
                px['xcc_tiles'] = [round(float(d['tiles'][d['xcc'] == x].double().mean()) / 1, 2) if bool((d['xcc'] == x).any()) else None for x in range(8)]
                px['xcc_steals'] = [int(d['steals'][d['xcc'] == x].sum()) for x in range(8)]
                px['offs'] = sorted(set(int((x_ - (w_ & 7)) % 8) for w_, x_ in zip(d['wg'], d['xcc'])))
                runs.append(dict(span_us=(kend - t0_) / 100, nrec=int(d['wg'].numel()), xcd=px, wg_xcc_match=float(((d['wg'] & 7) == d['xcc']).double().mean()), wgmap=sorted(set((int(w_) & 7, int(x_)) for w_, x_ in zip(d['wg'], d['xcc']))),
                             wg_end_us=sorted(((int(w_), int(x_), (int(e_) - t0_) / 100) for w_, x_, e_ in zip(d['wg'], d['xcc'], d['en'])), key=lambda r: r[2])[-40:]))
            agg = {'span_us': statistics.median(r['span_us'] for r in runs), 'nrec': runs[0]['nrec'], 'wg_xcc_match': min(r['wg_xcc_match'] for r in runs), 'launches_per_s': n * a.iters / (t1 - t0),
                   'power_w': md('power_uw', 1e6), 'sclk_mhz': md('sclk_hz', 1e6)}
            for x in range(8):
                agg[f'x{x}'] = {k: statistics.median(r['xcd'][x][k] for r in runs if x in r['xcd']) for k in ('end_max_us', 'end_med_us', 'start_max_us', 'mhz')}
            agg['per_launch'] = [(r['xcd']['offs'], r['xcd']['xcc_mhz'], r['xcd']['grp_mhz'], r['xcd']['xcc_end'], r['span_us'], r['xcd']['wg_end'], r['xcd']['xcc_tiles'], r['xcd']['xcc_steals']) for r in runs]
            res[label] = dict(agg=agg, runs=runs)
            agg['wgmaps'] = sorted(set(str(r['wgmap']) for r in runs))
            print('XSTAMP', label, json.dumps(agg), flush=True)
    record['xstamp'] = res
    Path(a.out).write_text(json.dumps(record, indent=2, default=str)); sys.exit(0)
if a.mode == 'sstress':   # xcdbal: sustained (capped) graph replay for RT_PT_SEC s; every 4th replay all outputs compared bitwise with production
    # (labels ts*: TS kernels, the 64-byte stamp of each wave masked; their steal counts are decoded from the same outputs)
    T_, M_ = fixture.T, fixture.H2; NTN, MTN = T_ // 256, M_ // 256; sec = float(os.environ.get('RT_PT_SEC', 10))
    gold = cap.golden.contiguous().view(torch.uint8).view(T_, 2 * M_)
    mask = torch.ones(T_, 2 * M_, dtype=torch.bool, device='cuda')
    mv = mask[::128].view(2 * NTN, MTN, 4, 128); mv[..., :64] = False   # half pieces stamp at token row 128 of their tile
    for label, fs in functions.items():
        for f in fs[:2]: f()
        torch.cuda.synchronize(); g = torch.cuda.CUDAGraph()
        with torch.cuda.graph(g):
            outs = [fs[i % len(fs)]() for i in range(a.iters)]
        t0 = time.time(); n = 0; bad = 0; cmp = 0; steals = 0; stl = []
        while time.time() - t0 < sec:
            g.replay(); n += 1
            if n % 4 == 0:
                torch.cuda.synchronize()
                for o in outs:
                    y = o.contiguous().view(torch.uint8).view(T_, 2 * M_)
                    eq = bool(torch.equal(y[mask], gold[mask])) if label.startswith('ts') else bool(torch.equal(y, gold))
                    bad += int(not eq); cmp += 1
                    if label.startswith('ts'):
                        b_ = y[::128].reshape(2 * NTN, MTN, 4, 128)[..., :64].contiguous().view(torch.int32).reshape(-1, 16)
                        b_ = b_[b_[:, 8] == 0x58434442]; stl.append(int(b_[:, 13].sum()))
        torch.cuda.synchronize()
        record.setdefault('sstress', {})[label] = dict(replays=n, launches=n * a.iters, compared=cmp, mismatches=bad, seconds=time.time() - t0,
                                                       steals_per_launch=(sorted(stl)[len(stl) // 2] if stl else None), launches_with_steals=sum(1 for x in stl if x))
        print('SSTRESS', label, json.dumps(record['sstress'][label]), flush=True)
    Path(a.out).write_text(json.dumps(record, indent=2)); sys.exit(0)
if a.mode == 'stress':
    gold = cap.golden.contiguous().view(torch.int16)
    for label, fs in functions.items():
        bad = []
        # bigstore: reference = the variant's own first output when it is not bitwise equal to production (e.g. reversed K order)
        ref_ = fs[0]().contiguous().view(torch.int16).clone(); torch.cuda.synchronize(); eqprod = torch.equal(ref_, gold)
        for i in range(a.iters):
            o = fs[i % len(fs)]()
            if not torch.equal(o.contiguous().view(torch.int16), ref_): bad.append(i)
        torch.cuda.synchronize()
        record.setdefault('stress', {})[label] = {'launches': a.iters, 'mismatches': len(bad), 'first': bad[:10], 'reference_equals_production': eqprod}
        print('STRESS', label, a.iters, 'mismatches', len(bad), bad[:10], flush=True)
    Path(a.out).write_text(json.dumps(record, indent=2)); sys.exit(0)
if a.mode in ('once', 'dump'):
    for label, fs in functions.items():
        for i in range(a.iters): fs[i % len(fs)]()
        torch.cuda.synchronize(); print('once', label, a.iters, flush=True)
    Path(a.out).write_text(json.dumps(record, indent=2)); sys.exit(0)
if os.environ.get('RT_ORDER'):   # bigload (from retime48): explicit variant order; prod must be followed by a sacrificial variant in every pass
    order = os.environ['RT_ORDER'].split(',')
    record['order_dropped'] = [k for k in order if k not in functions and not str(k).startswith(('prod', 'sac'))]   # FlyDSL configs rejected by FlyDSL
    order = [k for k in order if k in functions]
    assert set(order) == set(functions), (order, list(functions), record['check'])
    functions = {k: functions[k] for k in order}
    record['order'] = order
    record['pass_orders'] = [order if i % 2 == 0 else order[::-1] for i in range(int(os.environ.get('RT_PASSES', 4)))]
    for order_ in record['pass_orders']:
        i = order_.index('prod')
        assert i + 1 == len(order_) or order_[i + 1].startswith('sac'), order_
if a.mode == 'time' and len(functions) > 1:
    with Monitor(a.bus) as mon:
        raw = replay.graph_timer(functions, validators, 10 if a.quick else a.num, int(os.environ.get('RT_PASSES', 4)))
    record['timing'] = replay.summarize(raw); record['raw'] = raw; record['telemetry'] = mon.summary()
    record['telemetry_samples'] = mon.samples
    print({k: round(v['median_us'], 3) for k, v in record['timing'].items()}, flush=True)
    print('telemetry', json.dumps(record['telemetry']), flush=True)
    print('slots', json.dumps(record.get('slot_check')), flush=True)
if a.mode == 'ptime':
    # sustained per-variant power/clock: each variant's graph replayed back to back for RT_PT_SEC seconds
    # (forward then reverse order); us per call from events, power/clock medians over the last 2/3 of the window.
    import statistics
    sec = float(os.environ.get('RT_PT_SEC', 3)); os.environ['RT_MON_DT'] = '0.05'
    graphs = {}
    for name, calls in functions.items():
        for c_ in calls: validators[name](c_())
        torch.cuda.synchronize(); g = torch.cuda.CUDAGraph()
        with torch.cuda.graph(g):
            outs = [c_() for _ in range(2) for c_ in calls]
        g.replay(); torch.cuda.synchronize()
        for o in outs: validators[name](o)
        graphs[name] = (g, 2 * len(calls))
    res = {}
    with Monitor(a.bus) as mon:
        for pas, order in enumerate([list(graphs), list(graphs)[::-1]]):
            for name in order:
                g, ncall = graphs[name]; per = []
                t0 = time.time()
                while time.time() - t0 < sec:
                    s_, e_ = torch.cuda.Event(enable_timing=True), torch.cuda.Event(enable_timing=True)
                    s_.record()
                    for _ in range(5): g.replay()
                    e_.record(); e_.synchronize(); per.append((time.time(), s_.elapsed_time(e_) * 1000 / (5 * ncall)))
                t1 = time.time(); tw = t0 + (t1 - t0) / 3
                us = statistics.median(v for t, v in per if t >= tw)
                smp = [r for r in mon.samples if tw <= r['t'] <= t1]
                md = lambda k, s=1.0: statistics.median(r[k] / s for r in smp if r.get(k) is not None)
                r_ = dict(us=us, power_w=md('power_uw', 1e6), sclk_mhz=md('sclk_hz', 1e6), n=len(smp))
                r_['energy_mj_per_call'] = r_['power_w'] * us * 1e-3
                res.setdefault(name, []).append(r_)
                print('PTIME', pas, name, json.dumps({k: round(v, 3) for k, v in r_.items()}), flush=True)
    record['ptime'] = res
Path(a.out).write_text(json.dumps(record, indent=2))
