# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""minsplit paired replay: variants from different captures of the same logical call
share one set of read-only inputs (X/SX and the rotating W/SW slots), so a USO-off vs
USO-on/lower-minimum A/B reads identical memory. Uses asmlab's check and graph timer.

Variant spec: LABEL=CAPDIR[:CODE.s][@p][^b0|^b1]
  @p      preshuffled weights, COL16_4R16 / (16,16)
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
p.add_argument('mode', choices=('check', 'time'))
p.add_argument('specs', nargs='+')
p.add_argument('--num', type=int, default=30)
p.add_argument('--passes', type=int, default=2)
p.add_argument('--repeat', type=int, default=20)
p.add_argument('--negative', action='store_true', help='rotate SW by one byte; every check must FAIL')
p.add_argument('--out', required=True)
a = p.parse_args()
torch.set_num_threads(1)
nslots = fixture.slots()
rec = {'argv': sys.argv, 'utc': time.strftime('%Y-%m-%d %H:%M:%S', time.gmtime()),
       'device': str(torch.cuda.get_device_properties(0)), 'pci_bus': torch.cuda.get_device_properties(0).pci_bus_id,
       'slots': nslots, 'variants': {}, 'check': {}, 'kernarg_diff': {}, 'input_sha': {}}
caps, shared, shuffled = {}, None, None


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
        layout = None
        if rest.endswith('@p'):
            rest, layout = rest[:-2], 'p'
        capdir, _, code = rest.partition(':')
        if capdir not in caps:
            caps[capdir] = lab.Capture(capdir)
            rec['input_sha'][capdir] = role_sha(caps[capdir])
            if shared is not None:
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
        if shared is None:
            shared = cap.inputs
        if layout == 'p':
            if shuffled is None:
                from aiter.ops.shuffle import shuffle_weight
                shuffled = [{'W': shuffle_weight(s['W'].view(torch.float8_e4m3fn).reshape(1152, 5120), (16, 16)).view(torch.uint8),
                             'SW': s['SW']} for s in v.slots]
            v.slots = [dict(s) for s in shuffled]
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
    functions, validators = {}, {}
    for v in variants:
        res = replay.check_variant(v, v.cap.ref, v.cap.golden, a.repeat)
        rec['check'][v.label] = res
        print(f"{v.label:20s} {'PASS' if res['ok'] else 'FAIL'} rel_l2 {res['rel_l2']:.3g} det {res['deterministic']} "
              f"=cap {res['bitwise_equal_capture']} out {res['out_sha256']} grid {v.cap.meta['grid'][0]}", flush=True)
        if a.negative:
            assert not res['ok'], v.label
        elif res['ok'] and res['deterministic']:
            functions[v.label] = v.calls()
            validators[v.label] = (lambda r: (lambda o: replay._assert(fixture.strict_check(o, r))))(v.cap.ref)
    if a.mode == 'time' and not a.negative:
        passes = replay.graph_timer(functions, validators, a.num, a.passes)
        rec['summary'] = replay.summarize(passes)
        rec['samples_ms'] = passes
        for name, s in rec['summary'].items():
            print(f"{name:20s} {s['median_us']:7.3f} us passes " + ' '.join(f"{m:.3f}" for m in s['pass_median_us'])
                  + f" spread {s['order_spread_pct']:.2f}%", flush=True)
Path(a.out).parent.mkdir(parents=True, exist_ok=True)
Path(a.out).write_text(json.dumps(rec, indent=1, default=str) + '\n')
