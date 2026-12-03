"""Matched-buffer round7 checks/timing using the unmodified asmlab graph timer.

Manifest variants: {label, capture, code?, layout: plain|p|c|pc|fly,
                   backend?: hipbmm|flydsl, grid?, kind?}.
The manifest also supplies m/n/k (hipBLASLt descriptors), host and pci_bus.
Run only inside the dedicated task container after SETUP.md ends in READY.
"""
import argparse
import copy
import hashlib
import json
import os
import socket
import time
from pathlib import Path

p = argparse.ArgumentParser(description=__doc__)
p.add_argument('manifest')
p.add_argument('--mode', choices=('check', 'time', 'once'), default='check')
p.add_argument('--out', required=True)
p.add_argument('--setup', default='/prototypes/round7/SETUP.md')
p.add_argument('--iters', type=int, default=8)
p.add_argument('--passes', type=int, default=2)
p.add_argument('--epochs', type=int, default=1)
p.add_argument('--telemetry', action='store_true')
p.add_argument('--select', help='Comma-separated variant labels')
p.add_argument('--real', action='store_true', help='Include both production APIs')
a = p.parse_args()
assert Path(a.setup).read_text().rstrip().splitlines()[-1] == 'READY', 'Setup gate is closed'
manifest = json.loads(Path(a.manifest).read_text())

# Import GPU packages only after checking the setup gate.
import torch
import fixture
import lab
import replay

fixture.T, fixture.H2, fixture.H1 = (manifest[k] for k in ('n', 'm', 'k'))
os.environ.update(ASMLAB_T=str(fixture.T), ASMLAB_H1=str(fixture.H1), ASMLAB_H2=str(fixture.H2))
fixture.setup_environment()
props = torch.cuda.get_device_properties(0)
assert torch.cuda.device_count() == 1
assert props.pci_bus_id == int(manifest['pci_bus'], 16), props
ns = fixture.slots() if a.mode in ('time', 'once') else 4
assert ns * fixture.H1 * fixture.H2 >= 400 * 1024**2 or a.mode == 'check'
original = fixture.logical_inputs
logical = original('probe', 'flydsl')
fixture.logical_inputs = lambda data, backend: logical
record = dict(argv=os.sys.argv, pid=os.getpid(), utc=time.strftime('%Y-%m-%d %H:%M:%S', time.gmtime()),
              host=manifest['host'], container_hostname=socket.gethostname(), gpu=manifest['gpu'],
              device=str(props), pci_bus=props.pci_bus_id, descriptor_shape=[fixture.H2, fixture.T, fixture.H1],
              torch=torch.__version__, slots=ns, rotation_fp8_bytes=ns*fixture.H2*fixture.H1,
              manifest=manifest, checks={}, variants={}, paired_buffers={})


def check(out, ref):
    result = fixture.strict_check(out, ref)
    assert result['ok'], result


HREF = [None]
LAST_OUT = [None]


def alternating(label, v, original_slots, compare=True):
    """m128c alternating-input test: launches alternate between the real and the rolled weight scales (different
    partials in consecutive launches); every output must equal the reference variant's output for the same input."""
    rolled = [dict(s, SW=s['SW'].flatten().roll(1).reshape(s['SW'].shape)) for s in original_slots]
    outs = []
    try:
        for i in range(16):
            v.slots = rolled if i % 2 else original_slots
            outs.append(v.launch(i % 4 if i % 2 == 0 else 0))
    finally:
        v.slots = original_slots
    torch.cuda.synchronize()
    alt = [hashlib.sha256(o.contiguous().view(torch.int16).cpu().numpy().tobytes()).hexdigest()[:16] for o in outs]
    ok = len(set(alt[0::2])) == 1 and len(set(alt[1::2])) == 1
    strict = all(fixture.strict_check(o, HREF[0])['ok'] for o in outs[0::2])
    ref = record.setdefault('alt_reference', alt)
    # bitwise-equal kernels (same real-input output as the reference) must match it on the rolled inputs too
    same = compare and alt[0] == ref[0]  # FlyDSL's compact SW rolls into a different input
    return dict(ok=ok and strict and (alt == ref or not same), consistent=ok, strict_real=strict,
                equal_reference=alt == ref, hashes=sorted(set(alt)))


def nan_input(label, v, original_slots, compare=True):
    """m128c: NaN/Inf-producing weight scales (first 64 SW bytes 0xFF = e8m0 NaN, next 64 bytes 0xFE = 2^127); the
    output (incl. NaN payloads) must equal the reference variant's output bitwise."""
    def bad(s):
        sw = s['SW'].clone().view(torch.uint8).flatten()
        sw[:64] = 0xFF; sw[64:128] = 0xFE
        return dict(s, SW=sw.reshape(s['SW'].shape).view(s['SW'].dtype))
    try:
        v.slots = [bad(s) for s in original_slots]
        outs = [v.launch(0) for _ in range(4)]
    finally:
        v.slots = original_slots
    torch.cuda.synchronize()
    h = [hashlib.sha256(o.contiguous().view(torch.int16).cpu().numpy().tobytes()).hexdigest()[:16] for o in outs]
    f = outs[0].float()
    ref = record.setdefault('nan_reference', h[0])
    return dict(ok=len(set(h)) == 1 and (h[0] == ref or not compare), hash=h[0], equal_reference=h[0] == ref,
                nan=int(f.isnan().sum()), inf=int(f.isinf().sum()))


def nan_injection(label, v, golden):
    """m128c: --naninj builds store partial bits 0xFFFFFFFF (lane 5, dword 0 of the 3 groups split 1 stores):
    those outputs must be NaN, all others bitwise equal to the golden output, and the launch must not spin."""
    torch.cuda.synchronize()
    t0, t1 = torch.cuda.Event(enable_timing=True), torch.cuda.Event(enable_timing=True)
    t0.record(); out = v.launch(0); t1.record(); torch.cuda.synchronize()
    ms = t0.elapsed_time(t1)
    o, g = out.contiguous().view(torch.int16), golden.contiguous().view(torch.int16)
    nan = out.float().isnan()
    same = (o == g) | nan
    return dict(launch_ms=ms, nan=int(nan.sum()), others_bitwise=bool(same.all()))


def hwid_report(label, v, fkey, splits=5, tiles=36):
    """m128c --hwid diagnostic: per WG slot (tile * splits + split) XCC id, HW id, s_memrealtime at loop start / exit."""
    import numpy as np
    torch.cuda.synchronize()
    reps = []
    for rep in range(8):
        buf = v.bufs[fkey]
        buf[6 << 20:(6 << 20) + tiles * splits * 32].zero_()
        torch.cuda.synchronize()
        for i in range(1 if rep < 4 else 40):   # reps 0-3: isolated launch; 4-7: last of 40 back-to-back launches
            v.launch(i % 4)
        torch.cuda.synchronize()
        d = buf[6 << 20:(6 << 20) + tiles * splits * 32].clone().cpu().numpy().view(np.uint32).reshape(tiles, splits, 8)
        buf[6 << 20:(6 << 20) + tiles * splits * 32].zero_()
        xcc = d[:, :, 0] & 0xF; cu = (d[:, :, 1] >> 8) & 0xF; sh = (d[:, :, 1] >> 12) & 1; se = (d[:, :, 1] >> 13) & 7
        t0 = d[:, :, 2].astype(np.int64) | (d[:, :, 3].astype(np.int64) << 32)
        t1 = d[:, :, 6].astype(np.int64) | (d[:, :, 7].astype(np.int64) << 32)
        same_xcc = bool((xcc == xcc[:, :1]).all())
        overlap = t0.max(axis=1) < t1.min(axis=1)   # every split started before any split of the tile exited
        units = {(int(x), int(a), int(b), int(c)) for x, a, b, c in zip(xcc.flat, se.flat, sh.flat, cu.flat)}
        reps.append(dict(all_recorded=bool((t0 > 0).all() and (t1 > 0).all()), tile_splits_same_xcc=same_xcc,
                         tiles_with_all_splits_coresident=int(overlap.sum()), distinct_cus=len(units),
                         per_xcc=[int((xcc[:, 0] == x).sum()) for x in range(8)],
                         start_spread_ticks=int(t0.max() - t0.min()), max_tile_wait_ticks=int((t1 - t0).max()),
                         raw=dict(xcc=xcc.tolist(), se=se.tolist(), cu=cu.tolist(), t0=(t0 - t0.min()).tolist(), t1=(t1 - t0.min()).tolist())))
    return reps


@torch.inference_mode()
def main():
    hipcalls, hroles, href, hinfo = fixture.build('hipbmm', 'probe', ns)
    HREF[0] = href
    flycalls_original, froles_original, fref, finfo = fixture.build('flydsl', 'probe', ns)
    hr = hroles(0)
    fr = froles_original(0)
    # Quantization is outside timing. Equal quantized X bytes share the hipbmm allocation.
    assert torch.equal(hr['X'].view(torch.uint8), fr['X'].view(torch.uint8))
    check(hipcalls[0](), fref)
    from vllm.model_executor.kernels.linear.mxfp8 import rocm_block32_gemm as rb
    from aiter.ops.shuffle import shuffle_weight
    preshuffled = shuffle_weight(logical[1], (16, 16)).view(torch.uint8)
    assert preshuffled.numel() == fr['W'].numel()
    assert torch.equal(preshuffled.flatten(), fr['W'].view(torch.uint8).flatten())
    plain = [dict(W=hroles(i)['W'].view(torch.uint8), SW=hroles(i)['SW'].view(torch.uint8)) for i in range(ns)]
    pre = [dict(W=froles_original(i)['W'].view(torch.uint8), SW=plain[i]['SW']) for i in range(ns)]
    compact = [froles_original(i)['SW'].view(torch.uint8) for i in range(ns)]

    def froles(i):
        return dict(X=hr['X'], SX=fr['SX'], W=pre[i]['W'].view(fr['W'].dtype).reshape(fr['W'].shape),
                    SW=compact[i].view(fr['SW'].dtype).reshape(fr['SW'].shape))

    def flycall(i):
        r = froles(i)
        out = torch.empty((fixture.T, fixture.H2), dtype=torch.bfloat16, device='cuda')
        rb._aiter_gemm(r['X'], r['SX'], r['W'], r['SW'], out)
        return out

    flycalls = [lambda i=i: flycall(i) for i in range(ns)]
    hgold, fgold = hipcalls[0]().clone(), flycalls[0]().clone()
    check(fgold, href)
    shared = dict(X=hr['X'].view(torch.uint8), SX=hr['SX'].view(torch.uint8))
    flyshared = dict(X=shared['X'], SX=fr['SX'].view(torch.uint8))
    record['paired_buffers'] = dict(
        X_shared=True, SX_shared_across_hipbmm=True,
        SX_flydsl_layout='row-major, separate from shuffled hipbmm SX',
        weights_shared_across_equal_layouts=True, compact_SW_shared_with_flydsl=True,
        hip_shared={k:v.data_ptr() for k,v in shared.items()},
        fly_shared={k:v.data_ptr() for k,v in flyshared.items()},
        plain=[{k:v.data_ptr() for k,v in s.items()} for s in plain],
        pre=[{k:v.data_ptr() for k,v in s.items()} for s in pre],
        compact_SW=[v.data_ptr() for v in compact])
    functions, validators, kept = {}, {}, []

    def validate_calls(label, calls, roles):
        for call in calls:
            check(call(), href)
        golden = calls[0]().clone()
        deterministic = all(torch.equal(golden.view(torch.int16), calls[0]().view(torch.int16)) for _ in range(19))
        assert deterministic, label
        sw = roles(0)['SW']
        saved = sw.clone()
        try:
            sw.view(torch.uint8).copy_(saved.view(torch.uint8).flatten().roll(1).reshape(sw.shape))
            negative = fixture.strict_check(calls[0](), href)
        finally:
            sw.copy_(saved)
        assert not negative['ok'], (label, negative)
        record['checks'][label] = dict(strict=fixture.strict_check(golden, href), all_slots_ok=True,
                                       deterministic=True, repeat=20, negative=negative)

    if a.real:
        for label, calls, roles, info in [('real-hipbmm', hipcalls, hroles, hinfo),
                                          ('real-flydsl', flycalls, froles, finfo)]:
            validate_calls(label, calls, roles)
            functions[label] = calls
            validators[label] = lambda out: check(out, href)
            record['variants'][label] = info

    caps = {}
    for spec in manifest['variants']:
        if a.select and spec['label'] not in a.select.split(','):
            continue
        if spec.get('backend') == 'flyk':
            # FlyDSL by kernelName on the same matched buffers as the production FlyDSL call
            from aiter.ops.flydsl.batched_gemm_a8w8 import run_bmm_a8w8_mxfp8

            def flyk(i, name=spec['kernel']):
                r = froles(i); X, SX, W, SW = r['X'], r['SX'], r['W'], r['SW']
                T, K = X.shape; N = W.shape[0]
                out = torch.empty((T, N), dtype=torch.bfloat16, device='cuda')
                run_bmm_a8w8_mxfp8(X.view(T, 1, K), W.view(1, N, K), SX.view(torch.float8_e8m0fnu).view(T, 1, -1),
                                   SW.view(torch.float8_e8m0fnu).view(1, N // 32, -1), out.view(T, 1, N), kernel_name=name)
                return out
            calls = [lambda i=i: flyk(i) for i in range(ns)]
            validate_calls(spec['label'], calls, froles)
            functions[spec['label']] = calls
            validators[spec['label']] = lambda out: check(out, href)
            record['variants'][spec['label']] = dict(kind='FlyDSL kernelName', kernel=spec['kernel'])
            print('CHECK', spec['label'], 'flyk ok', flush=True)
            continue
        label, layout = spec['label'], spec.get('layout', 'plain')
        backend = spec.get('backend', 'hipbmm')
        directory = spec['capture']
        if directory not in caps:
            caps[directory] = lab.Capture(directory)
        cap = copy.copy(caps[directory])
        assert tuple(cap.roles['Y']['shape']) == (fixture.T, fixture.H2)
        if spec.get('launch'):
            from launch_bridge import adapt
            cap = adapt(cap, spec['code'], spec['launch'])
        cap.ref, cap.golden = href, fgold if backend == 'flydsl' else hgold
        if spec.get('grid'):
            cap.meta = dict(cap.meta, grid=[spec['grid'], 1, 1])
        v = lab.Variant(label, cap, spec.get('code'), nslots=1)
        v.shared = dict(flyshared if backend == 'flydsl' else shared)
        if backend == 'flydsl':
            v.slots = [dict(W=pre[i]['W'], SW=compact[i]) for i in range(ns)]
        else:
            assert layout in ('plain', 'p', 'c', 'pc'), layout
            v.slots = [dict(s) for s in (pre if 'p' in layout and layout != 'plain' else plain)]
            if 'c' in layout:
                for i,s in enumerate(v.slots):
                    s['SW'] = compact[i]
        if a.mode == 'once' or spec.get('diag'):
            functions[label] = v.calls(); kept.append(v)
            validators[label] = lambda out: None
            record['variants'][label] = dict(v.info(), layout=layout, kind='DIAGNOSTIC (not validated)')
            print('DIAG', label, flush=True)
            continue
        result = replay.check_variant(v, href, cap.golden, 20)
        # m128c: the StreamK flags buffer (kernarg word 96, 8 MB) must be all zero after the launches (hipBLASLt contract;
        # the fpoll kernels keep their partial slots there and reset them)
        torch.cuda.synchronize()
        fkey = next((key for off, kind, key, _ in cap.words if kind == 'buf' and off == 96), None)
        if fkey is not None and fkey in getattr(v, 'bufs', {}):
            result['flags_nonzero_bytes'] = int((v.bufs[fkey] != 0).sum())
            assert result['flags_nonzero_bytes'] == 0 or spec.get('hwid') or spec.get('neg') or spec.get('altneg') or spec.get('naninj'), (label, 'flags buffer not left zero', result['flags_nonzero_bytes'])
        if spec.get('hwid'):
            fk = next((key for off, kind, key, _ in cap.words if kind == 'buf' and off == 96), None)
            record['checks'][label] = dict(hwid=hwid_report(label, v, fk))
            for r in record['checks'][label]['hwid']:
                print('HWID', label, {k: x for k, x in r.items() if k != 'raw'}, flush=True)
            continue
        if spec.get('naninj'):
            result['nan_injection'] = nan_injection(label, v, LAST_OUT[0])  # previous validated variant (same summation)
            record['checks'][label] = dict(result)
            print('CHECK', label, 'NANINJ', result['nan_injection'], flush=True)
            continue
        if spec.get('altneg'):
            result['alternating'] = alternating(label, v, v.slots)
            record['checks'][label] = dict(result, expect='alternating FAIL')
            assert not result['alternating']['ok'], ('alternating negative passed', label, result['alternating'])
            print('CHECK', label, 'ALTNEG FAIL as expected', result['alternating'], flush=True)
            continue
        if spec.get('neg'):
            record['checks'][label] = dict(result, expect='FAIL')
            assert not result['ok'], ('negative build passed', label)
            print('CHECK', label, 'NEG FAIL as expected', result['rel_l2'], flush=True)
            continue
        if not result['ok'] or not result['deterministic']:
            record['failed_variant'] = dict(label=label, result=result)
            Path(a.out + '.checkpoint.json').write_text(json.dumps(record, indent=2, default=str)+'\n')
            raise AssertionError((label, result))
        original_slots = v.slots
        try:
            v.slots = [dict(s, SW=s['SW'].flatten().roll(1).reshape(s['SW'].shape)) for s in original_slots]
            negative = fixture.strict_check(v.launch(0), href)
        finally:
            v.slots = original_slots
        assert not negative['ok'], (label, negative)
        result['alternating'] = alternating(label, v, original_slots, backend != 'flydsl')
        assert result['alternating']['ok'], (label, 'alternating-input test failed', result['alternating'])
        same_real = result['out_sha256'] == record.setdefault('real_reference', result['out_sha256'])
        result['nan_input'] = nan_input(label, v, original_slots, backend != 'flydsl' and same_real)
        assert result['nan_input']['ok'], (label, 'NaN-input test failed', result['nan_input'])
        LAST_OUT[0] = v.launch(0).clone()
        record['checks'][label] = dict(result, negative=negative)
        record['variants'][label] = dict(v.info(), layout=layout, kind=spec.get('kind'))
        if hasattr(cap, 'reconstructed_launch'):
            record['variants'][label]['reconstructed_launch'] = cap.reconstructed_launch
        functions[label] = v.calls()
        validators[label] = lambda out: check(out, href)
        kept.append(v)
        Path(a.out + '.checkpoint.json').write_text(json.dumps(record, indent=2, default=str)+'\n')
        print('CHECK', label, result['ok'], result['deterministic'], result['out_sha256'], flush=True)
    if a.mode == 'once':
        for label, fs in functions.items():
            for i in range(a.iters):
                fs[i % len(fs)]()
            torch.cuda.synchronize()
            print('ONCE', label, a.iters, flush=True)
        Path(a.out).write_text(json.dumps(dict(argv=os.sys.argv, labels=list(functions)), indent=2) + '\n')
        return
    from coda_benchmark.runner import _mapped_hipblaslt_library
    mapped = _mapped_hipblaslt_library()
    record['hipblaslt'] = dict(path=str(mapped), sha256=lab.sha256(mapped))
    if a.mode == 'time':
        assert len(functions) >= 2
        from telemetry import Monitor
        with Monitor(manifest['pci_bus'], enabled=a.telemetry) as monitor:
            epochs = [replay.graph_timer(functions, validators, 30, a.passes) for _ in range(a.epochs)]
        raw = [item for epoch in epochs for item in epoch]
        record['epochs'] = [replay.summarize(epoch) for epoch in epochs]
        record['telemetry'] = monitor.samples
        record['timing'], record['raw'] = replay.summarize(raw), raw
        import statistics
        for label, summary in record['timing'].items():
            samples = sorted(v * 1000 for run in raw for v in run[label])
            summary.update(sample_min_us=min(samples), sample_max_us=max(samples), sample_p10_us=samples[len(samples)//10], sample_p90_us=samples[9*len(samples)//10])
        for label,value in record['timing'].items():
            print('RESULT', label, value, flush=True)
        if 'flydsl' in record['timing']:
            fly = record['timing']['flydsl']['median_us']
            print('PAIRED', ' '.join(f"{k}={v['median_us']:.3f}({v['median_us']-fly:+.3f})" for k, v in record['timing'].items()), flush=True)
        tel = [r for r in monitor.samples if isinstance(r.get('power_uw'), int)]
        if tel:
            pw = sorted(r['power_uw'] / 1e6 for r in tel); sc = sorted(r['sclk_hz'] / 1e6 for r in tel if isinstance(r.get('sclk_hz'), int))
            print(f'TELEMETRY power_w median {pw[len(pw)//2]:.0f} max {pw[-1]:.0f}; sclk_mhz median {sc[len(sc)//2]:.0f} min {sc[0]:.0f}', flush=True)
        record['spread_above_5pct'] = max(v['order_spread_pct'] for v in record['timing'].values()) > 5
    Path(a.out).write_text(json.dumps(record, indent=2, default=str)+'\n')


main()
