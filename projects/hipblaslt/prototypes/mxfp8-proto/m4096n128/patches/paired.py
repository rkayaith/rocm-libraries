"""Matched-buffer round7 checks/timing using the unmodified asmlab graph timer.

Manifest variants: {label, capture, code?, layout: plain|p|c|pc|fly,
                   backend?: hipbmm|flydsl, grid?, kind?}.
The manifest also supplies m/n/k (hipBLASLt descriptors), host and pci_bus.
Run only inside the dedicated task container after SETUP.md ends in READY.
"""
import argparse
import copy
import json
import os
import socket
import time
from pathlib import Path

p = argparse.ArgumentParser(description=__doc__)
p.add_argument('manifest')
p.add_argument('--mode', choices=('check', 'time', 'once', 'tstamp', 'tstamp2'), default='check')
p.add_argument('--out', required=True)
p.add_argument('--setup', default='/prototypes/round7/SETUP.md')
p.add_argument('--iters', type=int, default=8)
p.add_argument('--passes', type=int, default=2)
p.add_argument('--epochs', type=int, default=1)
p.add_argument('--telemetry', action='store_true')
p.add_argument('--select', help='Comma-separated variant labels')
p.add_argument('--real', action='store_true', help='Include both production APIs')
p.add_argument('--graph', action='store_true', help='tstamp: launches captured in one CUDA graph (back to back)')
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
ns = fixture.slots() if a.mode in ('time', 'once', 'tstamp', 'tstamp2') else 4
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


@torch.inference_mode()
def main():
    hipcalls, hroles, href, hinfo = fixture.build('hipbmm', 'probe', ns)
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

    # Extra FlyDSL configs (real AITER call with kernel_name) on exactly the buffers of the tuned call.
    from aiter.ops.flydsl.batched_gemm_a8w8 import run_bmm_a8w8_mxfp8
    for name in manifest.get('fly_names', []):
        def flyname(i, name=name):
            r = froles(i)
            T, K = r['X'].shape
            N = r['W'].shape[0]
            out = torch.empty((T, N), dtype=torch.bfloat16, device='cuda')
            run_bmm_a8w8_mxfp8(r['X'].view(T, 1, K), r['W'].view(1, N, K),
                               r['SX'].view(torch.float8_e8m0fnu).view(T, 1, -1),
                               r['SW'].view(torch.float8_e8m0fnu).view(1, N // 32, -1), out.view(T, 1, N),
                               kernel_name='flydsl_bmm_mxfp8_mfma_' + name)
            return out
        label = 'fly-' + name
        calls = [lambda i=i, f=flyname: f(i) for i in range(ns)]
        validate_calls(label, calls, froles)
        functions[label] = calls
        validators[label] = lambda out: check(out, href)
        record['variants'][label] = dict(kernel_name=name, buffers='same as flydsl (tuned call)')
        print('CHECK', label, True, True, flush=True)

    caps = {}
    for spec in manifest['variants']:
        if a.select and spec['label'] not in a.select.split(','):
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
        if a.mode in ('once', 'tstamp', 'tstamp2') or spec.get('diag'):
            functions[label] = v.calls(); kept.append(v)
            validators[label] = lambda out: None
            record['variants'][label] = dict(v.info(), layout=layout, kind='DIAGNOSTIC (not validated)')
            print('DIAG', label, flush=True)
            continue
        result = replay.check_variant(v, href, cap.golden, 20)
        if spec.get('expect_fail'):
            assert not result['ok'], ('negative control passed', label, result)
            record['checks'][label] = dict(result, expected='FAIL')
            print('NEGATIVE', label, 'FAILS as expected', result.get('rel_l2'), flush=True)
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
        record['checks'][label] = dict(result, negative=negative)
        record['variants'][label] = dict(v.info(), layout=layout, kind=spec.get('kind'))
        if hasattr(cap, 'reconstructed_launch'):
            record['variants'][label]['reconstructed_launch'] = cap.reconstructed_launch
        functions[label] = v.calls()
        validators[label] = lambda out: check(out, href)
        kept.append(v)
        Path(a.out + '.checkpoint.json').write_text(json.dumps(record, indent=2, default=str)+'\n')
        print('CHECK', label, result['ok'], result['deterministic'], flush=True)
    if a.mode == 'tstamp2':  # fast128.py stamp=1 records: 64 B per wave: start, end (64-bit), hw_id, xcc_id, phase lo dwords
        import statistics
        res = {}
        NREC = 512
        PH = ['kernargs', 'tile0', 'tile2', 'tile4', 'lastmfma']
        for label, fs in functions.items():
            for f in fs[:4]:
                f()
            torch.cuda.synchronize()
            g = torch.cuda.CUDAGraph()
            with torch.cuda.graph(g):
                outs = [fs[i % len(fs)]() for i in range(a.iters)]
            g.replay(); g.replay()
            torch.cuda.synchronize()
            runs, firsts, lasts = [], [], []
            for o in outs[4:]:
                y = o.contiguous().view(torch.int32).view(fixture.T, fixture.H2 // 2).cpu().long() & 0xffffffff
                # wave (row tile rt, token tile tt, row half r): dwords 0-7 at token 64tt cols (32rt+16r)/2.., 8-15 at token 64tt+1
                b = torch.stack([torch.cat([y[64 * tt + 2 * u, 16 * rt + 8 * r:16 * rt + 8 * r + 8], y[64 * tt + 2 * u + 1, 16 * rt + 8 * r:16 * rt + 8 * r + 8]])
                                 for u in range(4) for tt in range(2) for rt in range(128) for r in range(2)])
                hi = b[:, 1].mode().values
                b = b[(b[:, 1] == hi) & (b[:, 3] == hi) & (b[:, 2] > b[:, 0])]  # records actually written (other rows: output data)
                st = b[:, 0] | (b[:, 1] << 32)
                en = b[:, 2] | (b[:, 3] << 32)
                t0 = int(st.min()); firsts.append(t0); lasts.append(int(en.max()))
                ph = [[int((b[i, 6 + j] - b[i, 0]) % (1 << 32)) * 10 for j in range(5)] for i in range(len(b))]
                runs.append(dict(hw=[int(x) for x in b[:, 4]], start=[int(x - t0) * 10 for x in st], life=[int(x - y) * 10 for x, y in zip(en, st)],
                                 end=[int(x - t0) * 10 for x in en], ph=ph))
            q = lambda xs, p: sorted(xs)[min(len(xs) - 1, int(p * len(xs)))]
            med = lambda f: statistics.median(f(r) for r in runs)
            r_ = dict(n=len(runs), records=len(runs[0]['start']), start_spread_ns=med(lambda r: max(r['start'])), life_p50_ns=med(lambda r: q(r['life'], .5)),
                      life_p90_ns=med(lambda r: q(r['life'], .9)), life_max_ns=med(lambda r: max(r['life'])),
                      last_end_ns=med(lambda r: max(r['end'])),
                      period_p50_ns=statistics.median((y - x) * 10 for x, y in zip(firsts, firsts[1:])),
                      gap_p50_ns=statistics.median((y - x) * 10 for x, y in zip(lasts, firsts[1:])))
            r_['phase_p50_ns'] = {PH[j]: med(lambda r: q([p[j] for p in r['ph']], .5)) for j in range(5)}
            r_['phase_p90_ns'] = {PH[j]: med(lambda r: q([p[j] for p in r['ph']], .9)) for j in range(5)}
            from collections import Counter
            r_['simd_hist'] = dict(Counter((h >> 4) & 3 for r in runs for h in r['hw']))
            r_['waves_per_simd_slot'] = dict(Counter(h & 15 for r in runs for h in r['hw']))
            res[label] = dict(r_, runs=runs[:3])
            print('TSTAMP', label, {k: v for k, v in r_.items()}, flush=True)
        Path(a.out).write_text(json.dumps(res, indent=1) + '\n')
        return
    if a.mode == 'tstamp':  # tstamp_asm.py records: per-WG start/end (100 MHz realtime), hw_id, xcc_id
        import statistics
        res = {}
        NREC = fixture.H2 // 16  # one record per 16 weight rows (one wave)
        for label, fs in functions.items():
            if a.graph:  # back-to-back launches as in the graph timer
                for f in fs[:4]:
                    f()
                torch.cuda.synchronize()
                g = torch.cuda.CUDAGraph()
                with torch.cuda.graph(g):
                    outs = [fs[i % len(fs)]() for i in range(a.iters)]
                g.replay(); g.replay()
            else:
                outs = [fs[i % len(fs)]() for i in range(a.iters)]
            torch.cuda.synchronize()
            runs = []
            abs_first, abs_last = [], []
            for o in outs[4:]:
                b = o.contiguous().view(torch.uint8).flatten()[:32 * NREC].view(NREC, 32)[:, :24].contiguous().view(torch.int32).cpu()
                st = (b[:, 0].long() & 0xffffffff) | (b[:, 1].long() << 32)
                en = (b[:, 2].long() & 0xffffffff) | (b[:, 3].long() << 32)
                t0 = int(st.min())
                abs_first.append(t0); abs_last.append(int(en.max()))
                ph = o.contiguous().view(torch.uint8).flatten()[2 * fixture.H2:2 * fixture.H2 + 32 * NREC].view(NREC, 32)[:, :16].contiguous().view(torch.int32).cpu().long() & 0xffffffff
                stl = st & 0xffffffff
                phases = [[int((ph[i, j] - stl[i]) % (1 << 32)) * 10 for j in range(4)] for i in range(NREC)]
                runs.append(dict(start=[int(x - t0) * 10 for x in st], end=[int(x - t0) * 10 for x in en],
                                 hw=[int(x) for x in b[:, 4]], xcc=[int(x) for x in b[:, 5]], phases=phases))
            def med(f):
                return statistics.median(f(r) for r in runs)
            q = lambda xs, p: sorted(xs)[min(len(xs) - 1, int(p * len(xs)))]
            res[label] = dict(
                n=len(runs), last_end_ns=med(lambda r: max(r['end'])), start_spread_ns=med(lambda r: max(r['start'])),
                start_p50_ns=med(lambda r: q(r['start'], .5)), life_p50_ns=med(lambda r: q([e - s for s, e in zip(r['start'], r['end'])], .5)),
                life_p90_ns=med(lambda r: q([e - s for s, e in zip(r['start'], r['end'])], .9)),
                life_max_ns=med(lambda r: max(e - s for s, e in zip(r['start'], r['end']))),
                end_p50_ns=med(lambda r: q(r['end'], .5)), end_p90_ns=med(lambda r: q(r['end'], .9)))
            periods = [(b - a_) * 10 for a_, b in zip(abs_first, abs_first[1:])]
            gaps = [(b - a_) * 10 for a_, b in zip(abs_last, abs_first[1:])]
            res[label].update(period_p50_ns=statistics.median(periods), gap_p50_ns=statistics.median(gaps))
            xs = {}
            for r in runs:
                for i in range(NREC):
                    xs.setdefault(r['xcc'][i] & 15, []).append((r['start'][i], r['end'][i] - r['start'][i], r['end'][i]))
            res[label]['per_xcc'] = {x: dict(start=statistics.median(v[0] for v in vals), life=statistics.median(v[1] for v in vals),
                                             end=statistics.median(v[2] for v in vals), end_max=max(v[2] for v in vals))
                                     for x, vals in sorted(xs.items())}
            res[label]['phase_p50_ns'] = [statistics.median(p[j] for r in runs for p in r['phases']) for j in range(4)]
            res[label]['runs'] = runs[:5]
            print('TSTAMP', label, {k: v for k, v in res[label].items() if k not in ('runs', 'per_xcc')}, flush=True)
            print('PHASES', label, 'kernarg-wait/tile0-data/tile4-data/last-mfma ns after start (valid for ours6 only):', res[label]['phase_p50_ns'], flush=True)
            print('XCC', label, ' '.join(f"{x}:{v['start']:.0f}/{v['life']:.0f}/{v['end']:.0f}" for x, v in res[label]['per_xcc'].items()), flush=True)
        Path(a.out).write_text(json.dumps(res, indent=1) + '\n')
        return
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
