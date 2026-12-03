# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""s25600 paired replay (from round5/minsplit pair.py; shape from ASMLAB_T/H1/H2, --slots, FlyDSL own inputs): variants from different captures of the same logical call
share one set of read-only inputs (X/SX and the rotating W/SW slots), so a USO-off vs
USO-on/lower-minimum A/B reads identical memory. Uses asmlab's check and graph timer.

Variant spec: LABEL=CAPDIR[:CODE.s][@p|@own][^b0|^b1][%OFF=VAL...]
  @p      preshuffled weights, COL16_4R16 / (16,16)
  @own    keep the capture's own inputs (FlyDSL: its preshuffled W and 32x32 scales); X/SX not shared
  ^b0/^b1 clear/set bit 29 (uniform-summation-order per-tile mapping selector) of the
          captured MagicShiftItersPerTile kernarg word (offset 112 for these kernels)
usage: pair.py {check,time} SPEC... [--num 30 --passes 2] --out OUT.json
"""
import argparse, hashlib, json, os, sys, time
from pathlib import Path
import torch
import fixture, lab, replay

USO_WORD, USO_BIT = 112, 1 << 29

p = argparse.ArgumentParser()
p.add_argument('mode', choices=('check', 'time', 'rec', 'once', 'dump'))
p.add_argument('--iters', type=int, default=12, help='rec: eager launches cycling the slots; records come from the last one')
p.add_argument('specs', nargs='+')
p.add_argument('--num', type=int, default=30)
p.add_argument('--passes', type=int, default=2)
p.add_argument('--repeat', type=int, default=20)
p.add_argument('--negative', action='store_true', help='rotate SW by one byte; every check must FAIL')
p.add_argument('--out', required=True)
p.add_argument('--slots', type=int, default=8)
a = p.parse_args()
torch.set_num_threads(1)
nslots = a.slots
rec = {'argv': sys.argv, 'utc': time.strftime('%Y-%m-%d %H:%M:%S', time.gmtime()),
       'device': str(torch.cuda.get_device_properties(0)), 'pci_bus': torch.cuda.get_device_properties(0).pci_bus_id,
       'slots': nslots, 'variants': {}, 'check': {}, 'kernarg_diff': {}, 'input_sha': {}}
caps, shared, shuffled, compact = {}, None, None, None


def role_sha(cap):
    return {r: hashlib.sha256(cap.role_bytes(r).numpy().tobytes()).hexdigest()[:16]
            for r in ('X', 'SX', 'W', 'SW') if r in cap.roles}


with torch.inference_mode():
    variants = []
    for spec in a.specs:
        label, rest = spec.split('=', 1)
        bit = None
        if rest[-3:] in ('^b0', '^b1'):
            rest, bit = rest[:-3], int(rest[-1])
        kw = {}
        while '%' in rest:   # %OFF=VAL: overwrite kernarg dword at byte OFF (e.g. %8=... WGM/WGMXCC word)
            rest, kv = rest.rsplit('%', 1)
            o_, v_ = kv.split('=')
            kw[int(o_, 0)] = int(v_, 0)
        layout = None
        own = rest.endswith('@own') or rest.endswith('@shw')
        shw = rest.endswith('@shw')   # FlyDSL on the hipBLASLt variants' preshuffled W and compact SW slots (byte-identical, checked)
        if own:
            rest = rest[:-4]
        if rest.endswith('@p') or rest.endswith('@pc') or rest.endswith('@c'):
            rest, layout = rest.rsplit('@', 1)
        capdir, _, code = rest.partition(':')
        if capdir not in caps:
            caps[capdir] = lab.Capture(capdir)
            rec['input_sha'][capdir] = role_sha(caps[capdir])
            if shared is not None and not own:
                first = next(iter(rec['input_sha'].values()))
                assert rec['input_sha'][capdir] == first, ('inputs differ', capdir)
                caps[capdir].inputs = shared
        cap = caps[capdir]
        v = lab.Variant(label, cap, code or None, None, nslots)
        if bit is not None:
            word = int.from_bytes(v.template[USO_WORD:USO_WORD + 4], 'little')
            assert (word & ~USO_BIT) < 64, ('unexpected MagicShiftItersPerTile', word)
            word = (word | USO_BIT) if bit else (word & ~USO_BIT)
            v.template[USO_WORD:USO_WORD + 4] = word.to_bytes(4, 'little')
        for o_, v_ in kw.items():
            print(f'{label}: kernarg[{o_}] {int.from_bytes(v.template[o_:o_ + 4], "little"):#x} -> {v_:#x}', flush=True)
            v.template[o_:o_ + 4] = v_.to_bytes(4, 'little')
        if shared is None and not own:
            shared = cap.inputs
        if layout and 'c' in layout:   # compact 32x32 weight scales SW[H2/32, H1/32] (needs a capture made with ASMLAB_WROWS=32)
            if compact is None:
                assert os.environ.get('ASMLAB_WROWS') == '32', 'compact scales need block-constant probe weights'
                _, _, ws = fixture.logical_inputs('probe', 'hipbmm')
                cs = ws[::32].contiguous().view(torch.uint8)
                assert tuple(cs.shape) == (fixture.H2 // 32, fixture.H1 // 32), cs.shape
                compact = [cs.clone() for _ in v.slots]
            v.slots = [dict(s_, SW=compact[i]) for i, s_ in enumerate(v.slots)]
        if layout and 'p' in layout:
            if shuffled is None:
                from aiter.ops.shuffle import shuffle_weight
                if os.environ.get('PAIR_PAD_MB'):   # placement probe: allocation made before the preshuffled slots
                    rec['pad_mb'] = int(os.environ['PAIR_PAD_MB'])
                    _pad = torch.empty(rec['pad_mb'] << 20, dtype=torch.uint8, device='cuda')
                shuffled = [{'W': shuffle_weight(s['W'].view(torch.float8_e4m3fn).reshape(fixture.H2, fixture.H1), (16, 16)).view(torch.uint8),
                             'SW': s['SW']} for s in v.slots]
                if os.environ.get('PAIR_W_OFFSET'):   # placement probe: every preshuffled slot starts OFF bytes into a 2 MiB-aligned buffer
                    off = int(os.environ['PAIR_W_OFFSET'], 0)
                    rec['w_offset'] = off
                    _keep = []
                    for s_ in shuffled:
                        nb = s_['W'].numel()
                        big = torch.empty(nb + off + (4 << 20), dtype=torch.uint8, device='cuda')
                        a0 = (-big.data_ptr()) % (2 << 20)
                        dstv = big[a0 + off:a0 + off + nb]
                        dstv.copy_(s_['W'].reshape(-1))
                        _keep.append(big)
                        s_['W'] = dstv.view(s_['W'].shape)
                    del _keep
                    torch.cuda.synchronize()
            v.slots = [dict(s, SW=v.slots[i]['SW']) for i, s in enumerate(shuffled)]
        if shw:
            assert shuffled is not None and compact is not None, '@shw needs an earlier @pc variant'
            # The same activation bytes use the same allocation as the final kernel.
            assert torch.equal(v.shared['X'].view(-1), variants[0].shared['X'].view(-1)), 'FlyDSL X bytes differ'
            v.shared = dict(v.shared, X=variants[0].shared['X'])
            rec['shared_X_with_flydsl'] = True
            w0, sw0 = cap.role_bytes('W').cuda(), cap.role_bytes('SW').cuda()
            assert torch.equal(w0.view(-1), shuffled[0]['W'].view(-1)) and torch.equal(sw0.view(-1), compact[0].view(-1)), 'FlyDSL W/SW bytes differ'
            v.slots = [dict(v.slots[i], W=shuffled[i]['W'].view(v.slots[i]['W'].dtype).view(v.slots[i]['W'].shape),
                            SW=compact[i].view(v.slots[i]['SW'].dtype).view(v.slots[i]['SW'].shape)) for i in range(len(v.slots))]
            rec['variants'].setdefault('_shw', {})[label] = 'W/SW slots shared with the @pc variants (byte-identical to the FlyDSL capture)'
        if a.negative:
            v.slots = [dict(s, SW=torch.roll(s['SW'], 1)) for s in v.slots]
        variants.append(v)
        rec['variants'][label] = dict(v.info(), x_ptr=v.shared['X'].data_ptr(), w0_ptr=v.slots[0]['W'].data_ptr(),
                                      magic_shift_word=int.from_bytes(v.template[USO_WORD:USO_WORD + 4], 'little'))
    # kernarg / geometry comparison against the first variant's capture
    base = variants[0].cap
    for capdir, cap in caps.items():
        ka, kb = bytes(base.kernarg), bytes(cap.kernarg)
        rec['kernarg_diff'][capdir] = {
            'grid': cap.meta['grid'], 'block': cap.meta['block'], 'kernel': cap.meta['name'][-40:],
            'len': len(kb), 'differing_dwords': [
                (i, int.from_bytes(ka[i:i + 4], 'little'), int.from_bytes(kb[i:i + 4], 'little'))
                for i in range(0, min(len(ka), len(kb)), 4) if ka[i:i + 4] != kb[i:i + 4]]}
    if a.mode == 'dump':   # dump8.py diagnostics: raw output bytes of one launch (slot 0) per variant -> OUT.<label>.npy
        import numpy as np
        for v in variants:
            y = v.launch(0)
            torch.cuda.synchronize()
            np.save(f'{a.out}.{v.label}.npy', y.view(torch.uint8).reshape(-1).cpu().numpy())
            print(v.label, 'dumped', flush=True)
        sys.exit(0)
    if a.mode == 'once':   # profiler launches: --iters eager launches per variant cycling the slots (no checks)
        for v in variants:
            if os.environ.get('PAIR_ONLY') and v.label not in os.environ['PAIR_ONLY'].split(','):
                continue   # built (allocation order kept) but not launched
            for i in range(a.iters):
                v.launch(i % len(v.slots))
            torch.cuda.synchronize()
            print(v.label, 'once', a.iters, flush=True)
        Path(a.out).write_text(json.dumps(rec, indent=0, default=str) + '\n')
        sys.exit(0)
    if a.mode == 'rec':   # instrument.py records: 8 dwords per wave at Y + tile*256 + wave*64
        import numpy as np
        rec['records'] = {}
        for v in variants:
            outs = []
            for i in range(a.iters):
                outs.append(v.launch(i % len(v.slots)))
            torch.cuda.synchronize()
            ys = [o.view(torch.uint8).reshape(-1).cpu().numpy() for o in outs[-3:]]
            runs = []
            for y in ys:
                r = []
                for tile in range(fixture.H2 // 128):
                    for w in range(4):
                        d = np.frombuffer(y[tile * 256 + w * 64: tile * 256 + w * 64 + 32].tobytes(), dtype='<u4')
                        if d[7] != 0x5a5a5a5a:
                            continue
                        r.append(dict(pid=int(d[0] & 0xffff), wave=int(d[0] >> 16), hwid=int(d[1]), xcc=int(d[2]), start=int(d[3]),
                                      end=int(d[4]) | (int(d[5]) << 32), tile=int(d[6]),
                                      mt0=int(np.frombuffer(y[tile * 256 + w * 64 + 32: tile * 256 + w * 64 + 40].tobytes(), dtype='<u4')[0]),
                                      mt1=int(np.frombuffer(y[tile * 256 + w * 64 + 32: tile * 256 + w * 64 + 40].tobytes(), dtype='<u4')[1])))
                runs.append(r)
            rec['records'][v.label] = runs
            print(v.label, [len(r) for r in runs], flush=True)
        Path(a.out).write_text(json.dumps(rec, indent=0, default=str) + '\n')
        sys.exit(0)
    functions, validators = {}, {}
    final_golden = None
    for v in variants:
        if v.label == 'final':
            final_golden = v.launch(0).clone()
        if v.label != 'flydsl':
            assert final_golden is not None
            v.cap.golden = final_golden
        res = replay.check_variant(v, v.cap.ref, v.cap.golden, a.repeat)
        if not a.negative and v.label != 'flydsl':
            assert res['ok'] and res['deterministic'] and res['bitwise_equal_capture'], (v.label, res)
        rec['check'][v.label] = res
        print(f"{v.label:20s} {'PASS' if res['ok'] else 'FAIL'} rel_l2 {res['rel_l2']:.3g} det {res['deterministic']} "
              f"=cap {res['bitwise_equal_capture']} out {res['out_sha256']} grid {v.cap.meta['grid'][0]}", flush=True)
        if a.negative:
            assert not res['ok'], v.label
        elif res['ok'] and res['deterministic']:
            functions[v.label] = v.calls()
            validators[v.label] = (lambda r: (lambda o: replay._assert(fixture.strict_check(o, r))))(v.cap.ref)
        elif v.label in os.environ.get('PAIR_DIAG', '').split(','):   # diagnostic kernels (wrong output by design): timed without validation
            functions[v.label] = v.calls()
            validators[v.label] = lambda o: None
            rec['check'][v.label]['diagnostic_timed_without_validation'] = True
    if a.mode == 'time' and not a.negative:
        passes = replay.graph_timer(functions, validators, a.num, a.passes)
        rec['summary'] = replay.summarize(passes)
        rec['samples_ms'] = passes
        for name, s in rec['summary'].items():
            print(f"{name:20s} {s['median_us']:7.3f} us passes " + ' '.join(f"{m:.3f}" for m in s['pass_median_us'])
                  + f" spread {s['order_spread_pct']:.2f}%", flush=True)
Path(a.out).parent.mkdir(parents=True, exist_ok=True)
Path(a.out).write_text(json.dumps(rec, indent=1, default=str) + '\n')
