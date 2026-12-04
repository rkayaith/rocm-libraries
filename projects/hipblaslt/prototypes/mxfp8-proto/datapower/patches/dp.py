# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""datapower runner (from retime48 rt.py): the same kernels timed on several input-data recipes in ONE paired run.

PyTorch Y[T,H2] = X[T,H1] @ W[H2,H1].T; hipBLASLt descriptor M=H2 (weights), N=T (tokens), K=H1 (ASMLAB_T/H1/H2).
For every data recipe d in DP_DATA (comma list) the runner builds its own inputs (activation X/SX quantized by the
production quantizer, weights W with 32x32-block UE8M0 scales, preshuffled copies for FlyDSL / DTV kernels), its own
FP32 reference and the production output; every variant LABEL becomes LABEL@d and reads recipe d's buffers. All
variants of one recipe read the same X and W bytes (asserted for FlyDSL, slot-pointer checks for the kernels).
Full rotation as coverage RT_XROT: every slot has its own X/SX copy. DP_XMODE=both additionally builds LABEL#sx@d
copies that read slot 0's X/SX for every slot (shared activations), for the rotation diagnostic; DP_XMODE=shared only those.

Recipes (data_stats in the output describe the resulting FP8 codes and scales):
  probe   : the standard harness recipe (asmlab fixture 'probe': randn*0.5 activations and randn*0.05 weights, every
            1x32 activation block and 32x32 weight block scaled by 2^U[-4,4]).
  llm     : RMSNorm-output-like activations: randn x per-token gain (lognormal s=0.3) x per-channel gain (lognormal
            s=0.5) with 0.5% outlier channels at 20-100x; weights randn*0.02 x per-row gain (lognormal s=0.25) x
            per-input-channel gain (lognormal s=0.3), 0.2% outlier input channels at 4-8x.
  swiglu  : down-projection-input-like activations: silu(a)*b (a, b ~ randn) with the llm gains - heavy tailed,
            many small values; llm weights.
  uniform : FP8 codes uniform over all non-NaN E4M3 codes for X and W (each 1x32 activation block carries one +-448
            code so the production quantizer keeps the codes), all scales 2^0.
  const   : X = W = 1.0 (one code everywhere, scales constant).
  zero    : X = W = 0 (output must be exactly 0).
  dsw     : llm activations; real weights: DeepSeek-V3 layer-0 dense MLP gate_proj and up_proj (FP8 E4M3, 128x128
            block scales; fetched by fetch_ds.py into /workspace/real), dequantized, rows gate then up (36864 x 7168),
            cropped to [H2, H1] and requantized to MXFP8 with 32x32-block scales.
Modes: stats, check (strict + determinism per recipe), time (graph timer, 4 alternating passes, per-variant
power/clock windows), ptime (sustained per-variant replay with power/clock/energy).
"""
import os, sys, json, time, threading, argparse, statistics, hashlib, copy, struct
from pathlib import Path
import torch
sys.path.insert(0, str(Path(__file__).resolve().parent))
import fixture, lab, replay
from launch_bridge import adapt
from aiter.ops.shuffle import shuffle_weight

p = argparse.ArgumentParser()
p.add_argument('mode', choices=['check', 'time', 'ptime', 'stats', 'once'])
p.add_argument('cap'); p.add_argument('--out', required=True)
p.add_argument('--v', action='append', default=[]); p.add_argument('--flyk', action='append', default=[])
p.add_argument('--num', type=int, default=30); p.add_argument('--no-real', action='store_true')
p.add_argument('--bus', default=os.environ.get('RT_BUS', '88')); p.add_argument('--iters', type=int, default=24)
a = p.parse_args()
RECIPES = os.environ.get('DP_DATA', 'probe').split(',')
XMODE = os.environ.get('DP_XMODE', 'full')   # full | shared | both


class Monitor:
    def __init__(self, bus):
        self.root = Path('/sys/bus/pci/devices') / f'0000:{bus}:00.0'; self.samples = []; self.stop = threading.Event()
    def sample(self):
        hw = next((self.root / 'hwmon').glob('hwmon*')); row = {'t': time.time()}
        for k, f in (('power_uw', hw / 'power1_input'), ('cap_uw', hw / 'power1_cap'), ('sclk_hz', hw / 'freq1_input'),
                     ('mclk_hz', hw / 'freq2_input'), ('busy', self.root / 'gpu_busy_percent'), ('temp_mc', hw / 'temp2_input')):
            try: row[k] = int(f.read_text())
            except (OSError, ValueError): row[k] = None
        self.samples.append(row)
    def run(self):
        while not self.stop.is_set(): self.sample(); self.stop.wait(float(os.environ.get('RT_MON_DT', 0.05)))
    def __enter__(self): self.th = threading.Thread(target=self.run, daemon=True); self.th.start(); return self
    def __exit__(self, *x): self.stop.set(); self.th.join()
    def window(self, t0, t1):
        smp = [r for r in self.samples if t0 <= r['t'] <= t1]
        def md(k, s=1.0):
            v = [r[k] / s for r in smp if r.get(k) is not None]
            return statistics.median(v) if v else None
        return dict(n=len(smp), power_w=md('power_uw', 1e6), sclk_mhz=md('sclk_hz', 1e6), temp_c=md('temp_mc', 1e3))
    def summary(self):
        def st(k, s=1.0):
            v = sorted(r[k] / s for r in self.samples if r.get(k) is not None)
            return {'n': len(v), 'min': v[0], 'median': v[len(v) // 2], 'max': v[-1]} if v else None
        return {'power_w': st('power_uw', 1e6), 'cap_w': st('cap_uw', 1e6), 'sclk_mhz': st('sclk_hz', 1e6),
                'mclk_mhz': st('mclk_hz', 1e6), 'busy_pct': st('busy'), 'temp_c': st('temp_mc', 1e3)}


# ------------------------------------------------------------------ data recipes
T, H1, H2 = fixture.T, fixture.H1, fixture.H2
original_logical = fixture.logical_inputs


def _lognormal(n, s, g):
    return torch.exp(torch.randn(n, device='cuda', generator=g) * s)


def _outliers(n, frac, lo, hi, g):
    gain = torch.ones(n, device='cuda')
    k = max(1, int(n * frac)); idx = torch.randperm(n, device='cuda', generator=g)[:k]
    gain[idx] = lo + (hi - lo) * torch.rand(k, device='cuda', generator=g)
    return gain


def _llm_weights(g):
    w = torch.randn(H2, H1, device='cuda', generator=g) * 0.02
    w *= _lognormal(H2, 0.25, g)[:, None]
    w *= (_lognormal(H1, 0.3, g) * _outliers(H1, 0.002, 4, 8, g))[None, :]
    return fixture._quant_blocks(w, 32)


def _uniform_codes(shape, g):
    c = torch.randint(0, 254, shape, device='cuda', generator=g, dtype=torch.int32)
    c = c + (c >= 0x7f).int()            # 0..253 -> 0..254 without 0x7f (NaN); 0xff (NaN) never drawn
    return c.to(torch.uint8)


def recipe_inputs(d):
    """(x BF16 [T,H1], wq E4M3 [H2,H1], ws UE8M0 [H2,H1/32] per-row expanded from 32x32 blocks)."""
    g = torch.Generator(device='cuda').manual_seed(4321)
    if d.startswith('mix-'):   # mix-XR-WR: activations of recipe XR, weights of recipe WR
        _, xr, wr = d.split('-')
        return (recipe_inputs(xr)[0], *recipe_inputs(wr)[1:])
    if d == 'probe':
        return original_logical('probe', 'flydsl')
    if d in ('llm', 'swiglu', 'dsw'):
        cg = _lognormal(H1, 0.5, g) * _outliers(H1, 0.005, 20, 100, g)
        tg = _lognormal(T, 0.3, g)
        if d != 'swiglu':
            x = torch.randn(T, H1, device='cuda', generator=g)
        else:
            a_ = torch.randn(T, H1, device='cuda', generator=g); b_ = torch.randn(T, H1, device='cuda', generator=g)
            x = torch.nn.functional.silu(a_) * b_
        x = (x * tg[:, None] * cg[None, :]).to(torch.bfloat16)
        wq, ws = _llm_weights(g) if d != 'dsw' else _ds_weights()
        return x, wq, ws
    if d == 'uniform':
        xc = _uniform_codes((T, H1), g)
        xc.view(T, H1 // 32, 32)[:, :, 0] = torch.where(torch.rand(T, H1 // 32, device='cuda', generator=g) < .5, 0x7e, 0xfe).to(torch.uint8)
        x = xc.view(torch.float8_e4m3fn).float().to(torch.bfloat16)   # every E4M3 value is exact in BF16
        wq = _uniform_codes((H2, H1), g).view(torch.float8_e4m3fn)
        ws = torch.full((H2, H1 // 32), 127, dtype=torch.uint8, device='cuda')
        return x, wq, ws
    if d in ('const', 'zero'):
        v = 1.0 if d == 'const' else 0.0
        x = torch.full((T, H1), v, dtype=torch.bfloat16, device='cuda')
        wq = torch.full((H2, H1), v, dtype=torch.float32, device='cuda').to(torch.float8_e4m3fn)
        ws = torch.full((H2, H1 // 32), 127, dtype=torch.uint8, device='cuda')
        return x, wq, ws
    raise ValueError(d)


def _ds_weights():
    R = Path('/workspace/real'); man = json.loads((R / 'manifest.json').read_text())['tensors']
    def load(n):
        t = man[n]; b = torch.frombuffer(bytearray((R / f'{n}.bin').read_bytes()), dtype=torch.uint8)
        dt = {'F8_E4M3': torch.float8_e4m3fn, 'F32': torch.float32, 'BF16': torch.bfloat16}[t['dtype']]
        return b.view(dt).view(*t['shape']).cuda()
    parts = []
    for p_ in ('gate', 'up'):
        w8 = load(f'model.layers.0.mlp.{p_}_proj.weight'); s = load(f'model.layers.0.mlp.{p_}_proj.weight_scale_inv').float()
        r_, c_ = w8.shape
        parts.append((w8.float().view(r_ // 128, 128, c_ // 128, 128) * s[:, None, :, None]).view(r_, c_))
    w = torch.cat(parts)
    assert w.shape[0] >= H2 and w.shape[1] >= H1, (w.shape, H2, H1)
    w = w[:H2, :H1].contiguous(); del parts
    return fixture._quant_blocks(w, 32)


def code_stats(b, row_len):
    """FP8 code statistics of a uint8 tensor (rows of row_len bytes along K); subsampled to <= 64 Mi codes."""
    b = b.reshape(-1, row_len)
    if b.numel() > 2**26: b = b[:: -(-b.numel() // 2**26)]
    b = b.to(torch.int32); mag = b & 0x7f
    pop = torch.zeros_like(b); ham = torch.zeros_like(b[:, 1:]); xo = b[:, 1:] ^ b[:, :-1]
    for i in range(8): pop += (b >> i) & 1; ham += (xo >> i) & 1
    return dict(zero=float((mag == 0).float().mean()), subnormal=float(((mag > 0) & (mag < 8)).float().mean()),
                exp_field_mean=float((mag >> 3).float().mean()), mean_popcount=float(pop.float().mean()),
                adjacent_K_toggle_bits=float(ham.float().mean()), distinct_codes=int(torch.unique(b).numel()))


def scale_stats(s):
    s = s.reshape(-1).to(torch.int32); u, c = torch.unique(s, return_counts=True); mo = int(u[c.argmax()])
    return dict(min=int(s.min()), max=int(s.max()), distinct=int(u.numel()), mode=mo,
                within_mode_pm1=float(((s - mo).abs() <= 1).float().mean()))


orig_strict = fixture.strict_check
ABSREF = {}   # id(ref) -> |X| @ |W|.T (FP32), for the accumulation-aware bound
def strict_check(out, ref):
    """zero recipe: exact zeros. Otherwise the harness strict check (rel L2 < 5e-3, every element within
    2^-7 |ref| + 2^-10 rms(ref)); if only that per-element bound fails, the accumulation-aware bound adds
    2^-12 (|X| @ |W|.T) per element (MFMA accumulation error with outlier channels, where an element's
    terms are much larger than its value). Both results are recorded."""
    if float(ref.abs().max()) == 0.0:
        ok = bool(torch.equal(out.float(), torch.zeros_like(out.float())))
        return {'ok': ok, 'rel_l2': 0.0, 'bad_elems': int((out.float() != 0).sum()), 'max_err_over_bound': 0.0, 'zero_recipe': True}
    res = orig_strict(out, ref)
    if res['ok'] or id(ref) not in ABSREF or not (res['rel_l2'] < 5e-3): return res
    o = out.float(); err = (o - ref).abs(); rms = ref.pow(2).mean().sqrt()
    bound = ref.abs() * 2.0**-7 + rms * 2.0**-10 + ABSREF[id(ref)] * 2.0**-12
    bad = int((err > bound).sum()); ok = bool(torch.isfinite(o).all().item() and bad == 0)
    return dict(res, ok=ok, harness_strict_ok=False, accum_bound_bad_elems=bad, accum_bound_max_err_over_bound=float((err / bound).max()))
fixture.strict_check = strict_check   # replay.check_variant looks it up at call time


def validator(rf):
    def val(out):
        res = strict_check(out, rf); assert res['ok'], res
    return val


# ------------------------------------------------------------------ build
fixture.setup_environment()
cap = lab.Capture(a.cap); assert tuple(cap.roles['Y']['shape']) == (T, H2)
ns = int(os.environ.get('RT_SLOTS', 4))
record = {'shape': [T, H2, H1], 'hipblaslt_MNK': [H2, T, H1], 'mode': a.mode, 'slots': ns, 'recipes': RECIPES, 'xmode': XMODE,
          'argv': sys.argv, 'check': {}, 'variants': {}, 'data_stats': {}, 'slot_check': {}}
functions, validators, adapted = {}, {}, {}


def parse_spec(spec):
    label, rest = spec.split('=', 1); layout, code, grid, word, *xo = rest.split(':')
    xo = dict(kv.split('=', 1) for kv in xo[0].split(',')) if xo and xo[0] else {}
    if code == 'prod': code = None
    if label in adapted: return label, layout, code, adapted[label]
    if code is None:
        c = copy.copy(cap); c.reconstructed_launch = None
    elif xo.get('asis'):   # code object replaced, the captured production launch (kernarg, grid, block) kept as is
        c = copy.copy(cap); c.reconstructed_launch = dict(asis=True)
    elif 'relayout' in xo:
        import relayout
        c = copy.copy(cap); c.meta = dict(cap.meta, grid=[int(grid), 1, 1], block=[int(xo.get('block', 64)), 1, 1])
        relayout.apply(c, int(xo['relayout'])); c.reconstructed_launch = dict(relayout=xo)
        if 'p32' in xo:
            ka_ = bytearray(c.kernarg)
            for pv in xo['p32'].split('+'):
                o_, v_ = pv.split('/'); struct.pack_into('<I', ka_, int(o_), int(v_, 0))
            c.kernarg = bytes(ka_)
    else:
        st_ = {}
        if 'sk' in xo:
            m_, n_, k_, a_, b_, du_, u_, *g_ = xo['sk'].split('/')
            st_ = {'streamk': dict(m=int(m_), n=int(n_), k=int(k_), mt0=int(a_), mt1=int(b_), du=int(du_), grid=int(g_[0]) if g_ else int(grid), uniform=u_ == '1')}
        argp_ = {k_[4:].replace('_', ' '): int(v_, 0) for k_, v_ in xo.items() if k_.startswith('arg.')}
        import yaml as _y
        _an = {a_['.name'].lower().replace(' ', '').replace('_', '') for a_ in _y.safe_load(Path(code).read_text().split('.amdgpu_metadata', 1)[1].split('.end_amdgpu_metadata', 1)[0])['amdhsa.kernels'][0]['.args']}
        if 'skgrid' not in _an: xo['nosk'] = '1'
        c = adapt(cap, code, {**st_, 'block': [int(xo.get('block', 256)), 1, 1], 'grid': [int(grid), 1, 1],
                              'args': {'numWG': int(grid), 'kernel info1': int(word, 0), 'kernel info0': int(xo.get('info0', '0'), 0),
                                       **({} if (xo.get('nosk') or st_) else {'skGrid': int(grid), 'skTiles': int(grid)}), **argp_}})
        c.reconstructed_launch = dict(spec=spec)
    adapted[label] = c
    return label, layout, code, c


xmodes = {'full': [''], 'shared': ['#sx'], 'both': ['', '#sx']}[XMODE]
for d in RECIPES:
    saved = {}
    gx, gw, gs = recipe_inputs(d)
    def logical(data, backend, _x=gx, _w=gw, _s=gs):
        saved.update(x=_x, w=_w, sw=_s); return _x, _w, _s
    fixture.logical_inputs = logical
    realhip, roles, ref, info = fixture.build('hipbmm', 'probe', 1)
    r = roles(0); w = saved['w']
    if d != 'zero':
        wd = (gw.float().view(H2, H1 // 32, 32) * torch.exp2(gs.float() - 127)[:, :, None]).view(H2, H1).abs()
        ABSREF[id(ref)] = gx.float().abs() @ wd.T; del wd
    golden = realhip[0](); torch.cuda.synchronize()
    st = dict(X=code_stats(r['X'].view(torch.uint8), H1), W=code_stats(w.view(torch.uint8), H1),
              SW=scale_stats(gs[::32]), ref_rms=float(ref.pow(2).mean().sqrt()),
              golden_sha256=hashlib.sha256(golden.contiguous().view(torch.uint8).cpu().numpy().tobytes()).hexdigest()[:16])
    record['data_stats'][d] = st; print('DATA', d, json.dumps(st), flush=True)
    if a.mode == 'stats':
        fcalls, froles, fref, finfo = fixture.build('flydsl', 'probe', 1)
        f0 = froles(0)
        st['SX'] = scale_stats(f0['SX'].contiguous().view(torch.uint8))
        st['flydsl_same_X'] = bool(torch.equal(f0['X'].view(torch.uint8), r['X'].view(torch.uint8)))
        st['X_roundtrip_equals_input'] = bool(d != 'uniform' or torch.equal(r['X'].view(torch.uint8), gx.float().to(torch.float8_e4m3fn).view(torch.uint8)))
        print('DATA2', d, json.dumps({k: st[k] for k in ('SX', 'flydsl_same_X', 'X_roundtrip_equals_input')}), flush=True)
        del realhip, roles, r, fcalls, froles; torch.cuda.empty_cache(); continue
    plain = [{'W': r['W'].view(torch.uint8).clone(), 'SW': r['SW'].view(torch.uint8).clone()} for _ in range(ns)]
    pre = [{'W': shuffle_weight(w, (16, 16)).view(torch.uint8).clone(), 'SW': plain[i]['SW']} for i in range(ns)]
    for i in range(ns):
        xs = {'X': r['X'].view(torch.uint8).clone(), 'SX': r['SX'].view(torch.uint8).clone()}
        plain[i].update(xs); pre[i].update(xs)
    fcalls, froles, fref, finfo = fixture.build('flydsl', 'probe', ns)
    if id(ref) in ABSREF: ABSREF[id(fref)] = ABSREF[id(ref)]
    compact = [froles(i)['SW'].contiguous().view(torch.uint8) for i in range(ns)]
    for spec in a.v:
        base, layout, code, c = parse_spec(spec)
        c = copy.copy(c); c.ref, c.golden = ref, golden
        for xm in xmodes:
            label = f'{base}{xm}@{d}'
            v = lab.Variant(label, c, code, nslots=1)
            v.shared = {}
            v.slots = [dict(s) for s in (pre if layout in ('p', 'pc') else plain)]
            if layout in ('pc', 'plc'):
                for i_, s_ in enumerate(v.slots): s_['SW'] = compact[i_]
            if xm == '#sx':
                for s_ in v.slots: s_['X'], s_['SX'] = v.slots[0]['X'], v.slots[0]['SX']
            if os.environ.get('DP_NEG') and code is not None:   # negative control: weight-scale bytes rotated by one
                for s_ in v.slots: s_['SW'] = torch.roll(s_['SW'], 1)
            record['variants'][label] = dict(v.info(), layout=layout, reconstructed=c.reconstructed_launch, recipe=d)
            _y = torch.empty(v.y['nbytes'], dtype=torch.uint8, device='cuda'); ptrs = {}
            for _i in range(len(v.slots)):
                _ka = v.kernarg(_i, _y, {})
                for off, kind, key, _d in c.words:
                    if key in ('X', 'W', 'SW', 'SX'): ptrs.setdefault(key, set()).add(struct.unpack_from('<Q', _ka, off)[0])
            record['slot_check'][label] = {'slots': len(v.slots), **{f'distinct_{k}_ptrs': len(s) for k, s in ptrs.items()}}
            del _y
            chk = replay.check_variant(v, ref, golden, int(os.environ.get('RT_REPEAT', 20))); record['check'][label] = chk
            print(label, chk, flush=True)
            if chk['ok'] and chk['deterministic']:
                functions[label] = v.calls(); validators[label] = validator(ref)
    if not a.no_real or a.flyk:
        from aiter.ops.flydsl.batched_gemm_a8w8 import run_bmm_a8w8_mxfp8
        from vllm.model_executor.kernels.linear.mxfp8 import rocm_block32_gemm as rb
        f0 = froles(0); X = r['X'].view(torch.uint8)
        same_x = torch.equal(f0['X'].view(torch.uint8), X)
        same_w = all(torch.equal(froles(i)['W'].contiguous().view(torch.uint8).flatten(), pre[i]['W'].flatten()) for i in range(ns))
        record.setdefault('flydsl_binding', {})[d] = {'same_X_bytes': same_x, 'same_W_bytes': same_w}
        assert same_x and same_w, (d, same_x, same_w)
        fxs_slots = [f0['SX'].clone() for _ in range(ns)]
        e8 = torch.float8_e8m0fnu

        def mk(i, name, shx, f0=f0, froles=froles, pre=pre, fxs_slots=fxs_slots):
            wt = pre[i]['W'].view(froles(i)['W'].dtype).view(froles(i)['W'].shape); ws = froles(i)['SW']
            j = 0 if shx else i
            xq = pre[j]['X'].view(f0['X'].dtype).view(f0['X'].shape); fxs = fxs_slots[j]
            m, k = xq.shape; n = wt.shape[0]
            def call():
                out = torch.empty((T, H2), dtype=torch.bfloat16, device='cuda')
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
        for base, name in specs:
            if name is not None and name.startswith('8w_'): name = 'flydsl_mxfp8_8w_256x256x128_F8_F8_B16_' + name[3:]
            elif name is not None and not name.startswith('flydsl_'): name = 'flydsl_bmm_mxfp8_mfma_' + name
            for xm in xmodes:
                label = f'{base}{xm}@{d}'
                try:
                    fly = [mk(i, name, xm == '#sx') for i in range(ns)]
                    fo = fly[0](); torch.cuda.synchronize(); fchk = strict_check(fo, fref)
                    fchk['equal_to_unbound_fixture'] = bool(torch.equal(fo, fcalls[0]()))
                    fchk['all_slots_ok'] = all(strict_check(fly[i](), fref)['ok'] for i in range(ns))
                    outs = [fly[0]() for _ in range(20)]; torch.cuda.synchronize()
                    fchk['deterministic'] = all(torch.equal(o, outs[0]) for o in outs)
                    fchk['ok'] = fchk['ok'] and fchk['all_slots_ok'] and fchk['deterministic']
                    del outs
                except Exception as ex:
                    fchk = {'ok': False, 'error': repr(ex)[:300]}
                fchk['kernel_name'] = name
                record['slot_check'][label] = {'slots': ns, 'distinct_W_ptrs': len({pre[i]['W'].data_ptr() for i in range(ns)}),
                                               'distinct_X_ptrs': 1 if xm == '#sx' else len({pre[i]['X'].data_ptr() for i in range(ns)})}
                record['check'][label] = fchk; print(label, fchk, flush=True)
                if fchk['ok']:
                    functions[label] = fly; validators[label] = validator(fref)
    del realhip, fcalls
    torch.cuda.synchronize(); torch.cuda.empty_cache()

if a.mode in ('check', 'stats'):
    record['all_ok'] = all(isinstance(c, dict) and c.get('ok') and c.get('deterministic', True) for c in record['check'].values())
    print('ALL_OK', record['all_ok'], flush=True)
    Path(a.out).write_text(json.dumps(record, indent=2, default=str)); sys.exit(0)

# ------------------------------------------------------------------ order
if os.environ.get('DP_ORDER'):
    order = os.environ['DP_ORDER'].split(',')
    missing = set(order) - set(functions)
    assert not missing, ('order/functions mismatch', sorted(missing), {k: v for k, v in record['check'].items() if not (isinstance(v, dict) and v.get('ok'))})
    record['unused_validated'] = sorted(set(functions) - set(order))
    functions = {k: functions[k] for k in order}
names = list(functions)
if a.mode == 'once':   # counters: --iters launches per variant (rotating slots), in order, no graphs
    for name in names:
        fs = functions[name]
        for i in range(a.iters): fs[i % len(fs)]()
        torch.cuda.synchronize(); print('once', name, a.iters, flush=True)
    Path(a.out).write_text(json.dumps(record, indent=2, default=str)); sys.exit(0)
passes = int(os.environ.get('RT_PASSES', 4))
record['order'] = names
record['pass_orders'] = [names if i % 2 == 0 else names[::-1] for i in range(passes)] if a.mode == 'time' else [names, names[::-1]]
for o_ in record['pass_orders']:
    for i, n_ in enumerate(o_):
        if n_.startswith('prod') and not os.environ.get('DP_ALLOW_PROD_ADJ'):   # order-artifact diagnostics only
            assert i + 1 < len(o_) and o_[i + 1].startswith('sac'), ('production must be followed by a sacrificial copy', o_)

graphs = {}
for name, calls in functions.items():
    for c_ in calls: validators[name](c_())
    torch.cuda.synchronize(); g = torch.cuda.CUDAGraph()
    with torch.cuda.graph(g):
        outs = [c_() for _ in range(2) for c_ in calls]
    g.replay(); torch.cuda.synchronize()
    for o in outs: validators[name](o)
    graphs[name] = (g, 2 * len(calls))

if a.mode == 'time':
    nums_ = [int(x) for x in os.environ.get('DP_NUMS', str(a.num)).split(',')]   # several window lengths in one process
    record['timing_by_num'] = {}
    for num_ in nums_:
        raw, windows = [], []
        with Monitor(a.bus) as mon:
            for pas, order in enumerate(record['pass_orders']):
                samples, win = {}, {}
                for name in order:
                    g, ncall = graphs[name]
                    for _ in range(5): g.replay()
                    ev = [(torch.cuda.Event(enable_timing=True), torch.cuda.Event(enable_timing=True)) for _ in range(num_)]
                    torch.cuda.synchronize(); t0 = time.time()
                    for s_, e_ in ev:
                        s_.record()
                        for _ in range(5): g.replay()
                        e_.record(); e_.synchronize()
                    t1 = time.time()
                    samples[name] = [s_.elapsed_time(e_) / (5 * ncall) for s_, e_ in ev]
                    win[name] = (t0, t1)
                raw.append(samples); windows.append(win)
        record['timing'] = replay.summarize(raw); record['raw'] = raw
        for name in names:
            ws_ = [mon.window(*windows[p_][name]) for p_ in range(passes)]
            ok = [w_ for w_ in ws_ if w_['n']]
            record['timing'][name].update(windows=ws_, power_w=statistics.median(w_['power_w'] for w_ in ok) if ok else None,
                                          sclk_mhz=statistics.median(w_['sclk_mhz'] for w_ in ok) if ok else None)
        record['telemetry'] = mon.summary(); record['telemetry_samples'] = mon.samples
        for k, v in record['timing'].items():
            print('TIME', k, round(v['median_us'], 3), 'P', v['power_w'] and round(v['power_w']), 'clk', v['sclk_mhz'] and round(v['sclk_mhz']), flush=True)
        print('telemetry', json.dumps(record['telemetry']), flush=True)
        for name in names:
            record['timing'][name]['window_ms'] = statistics.median((windows[p_][name][1] - windows[p_][name][0]) * 1e3 for p_ in range(passes))
        record['timing_by_num'][num_] = {k: {kk: vv for kk, vv in v.items() if kk != 'windows'} for k, v in record['timing'].items()}
        print('NUM', num_, json.dumps({k: [round(x, 3) for x in v['pass_median_us']] + [round(v['window_ms'], 1)] for k, v in record['timing'].items()}), flush=True)

if a.mode == 'ptime':
    sec = float(os.environ.get('RT_PT_SEC', 3))
    res = {}
    with Monitor(a.bus) as mon:
        for pas, order in enumerate(record['pass_orders']):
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
                r_ = dict(us=us, **mon.window(tw, t1))
                r_['energy_mj_per_call'] = r_['power_w'] * us * 1e-3 if r_['power_w'] else None
                res.setdefault(name, []).append(r_)
                print('PTIME', pas, name, json.dumps({k: (round(v, 3) if isinstance(v, float) else v) for k, v in r_.items()}), flush=True)
    record['ptime'] = res
    record['telemetry_samples'] = mon.samples
Path(a.out).write_text(json.dumps(record, indent=2, default=str))
