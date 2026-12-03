"""xtest.py (m1792n128): the m128c data-flag split-exchange tests (round8/m128c patches/paired.py), for rt.py check mode
with RT_XTEST=1. Per hipBLASLt-side variant:
  flags_zero      the StreamK flags buffer (kernarg offset 96; partial slots at +64 KB) is all zero after the launches
  alternating     16 launches alternating between the real and the rolled weight scales (different partials in consecutive
                  launches): each input's outputs identical, real-input outputs strict-pass, and equal to the first tested
                  variant's outputs (reference) when the real-input output matches it
  nan_input       weight-scale bytes 0..63 = 0xFF (e8m0 NaN), 64..127 = 0xFE (2^127): 4 identical outputs, equal to the
                  reference variant's NaN-input output when the real-input output matches
Label prefixes: inj*  NaN-injection build (--naninj): outputs NaN exactly where injected, all others bitwise equal to the
                      previous validated variant (same summation), launch must not spin (ms reported)
                altneg* no-reset build: the alternating test must FAIL (stale reads detected)
                hw*   --hwid build: per (tile, split) XCC id, HW id, s_memrealtime at loop start / exit (co-residency)"""
import hashlib
import torch

STATE = {}


def _h(o):
    return hashlib.sha256(o.contiguous().view(torch.int16).cpu().numpy().tobytes()).hexdigest()[:16]


def _fbuf(v, c):
    fkey = next((key for off, kind, key, _ in c.words if kind == 'buf' and off == 96), None)
    return v.bufs.get(fkey) if fkey is not None else None


def alternating(v, ref, fixture):
    orig = v.slots
    rolled = [dict(s, SW=s['SW'].flatten().roll(1).reshape(s['SW'].shape)) for s in orig]
    outs = []
    try:
        for i in range(16):
            v.slots = rolled if i % 2 else orig
            outs.append(v.launch(i % len(orig) if i % 2 == 0 else 0).clone())
    finally:
        v.slots = orig
    torch.cuda.synchronize()
    hs = [_h(o) for o in outs]
    consistent = len(set(hs[0::2])) == 1 and len(set(hs[1::2])) == 1
    # slot i % len outputs differ per slot only if the slot inputs differ; all slots carry the same logical inputs
    strict = all(fixture.strict_check(o, ref)['ok'] for o in outs[0::2])
    r = STATE.setdefault('alt_reference', hs)
    same = hs[0] == r[0]
    return dict(ok=consistent and strict and (hs == r or not same), consistent=consistent, strict_real=strict,
                equal_reference=hs == r, hashes=sorted(set(hs)))


def nan_input(v):
    orig = v.slots
    def bad(s):
        sw = s['SW'].clone().view(torch.uint8).flatten(); sw[:64] = 0xFF; sw[64:128] = 0xFE
        return dict(s, SW=sw.reshape(s['SW'].shape).view(s['SW'].dtype))
    try:
        v.slots = [bad(s) for s in orig]
        outs = [v.launch(0).clone() for _ in range(4)]
    finally:
        v.slots = orig
    torch.cuda.synchronize()
    hs = [_h(o) for o in outs]; f = outs[0].float()
    r = STATE.setdefault('nan_reference', hs[0])
    return dict(consistent=len(set(hs)) == 1, hash=hs[0], equal_reference=hs[0] == r,
                nan=int(f.isnan().sum()), inf=int(f.isinf().sum()))


def nan_injection(v, golden):
    torch.cuda.synchronize()
    t0, t1 = torch.cuda.Event(enable_timing=True), torch.cuda.Event(enable_timing=True)
    t0.record(); out = v.launch(0); t1.record(); torch.cuda.synchronize()
    o, g = out.contiguous().view(torch.int16), golden.contiguous().view(torch.int16)
    nan = out.float().isnan()
    return dict(launch_ms=t0.elapsed_time(t1), nan=int(nan.sum()), others_bitwise=bool(((o == g) | nan).all()))


def hwid(v, buf, tiles, splits):
    import numpy as np
    reps = []
    n = tiles * splits * 32
    for rep in range(8):
        buf[6 << 20:(6 << 20) + n].zero_(); torch.cuda.synchronize()
        for i in range(1 if rep < 4 else 40):
            v.launch(i % len(v.slots))
        torch.cuda.synchronize()
        d = buf[6 << 20:(6 << 20) + n].clone().cpu().numpy().view(np.uint32).reshape(tiles, splits, 8)
        buf[6 << 20:(6 << 20) + n].zero_()
        xcc = d[:, :, 0] & 0xF; cu = (d[:, :, 1] >> 8) & 0xF; sh = (d[:, :, 1] >> 12) & 1; se = (d[:, :, 1] >> 13) & 7
        t0 = d[:, :, 2].astype(np.int64) | (d[:, :, 3].astype(np.int64) << 32)
        t1 = d[:, :, 6].astype(np.int64) | (d[:, :, 7].astype(np.int64) << 32)
        units = {(int(x), int(a), int(b), int(c)) for x, a, b, c in zip(xcc.flat, se.flat, sh.flat, cu.flat)}
        per_xcc = {int(x): int((xcc == x).sum()) for x in set(xcc.flat)}
        reps.append(dict(all_recorded=bool((t0 > 0).all() and (t1 > 0).all()), tile_splits_same_xcc=bool((xcc == xcc[:, :1]).all()),
                         all_splits_started_before_any_exit=bool((t0.max(axis=1) < t1.min(axis=1)).all()),
                         distinct_cus=len(units), workgroups=tiles * splits, per_xcc=per_xcc, isolated=rep < 4))
    return reps


def run(label, v, c, ref, record, fixture):
    import os
    torch.cuda.synchronize()
    res = {}
    buf = _fbuf(v, c)
    if label.startswith('hw'):
        tiles, splits = (int(x) for x in os.environ.get('RT_HW', '56,4').split(','))
        res['hwid'] = hwid(v, buf, tiles, splits)
        return res
    if label.startswith('inj'):
        res['nan_injection'] = nan_injection(v, STATE['last_out'])
        return res
    if label.startswith('altneg'):
        res['alternating'] = alternating(v, ref, fixture); res['expect'] = 'alternating FAIL'
        res['ok'] = not res['alternating']['ok']
        return res
    res['flags_nonzero_bytes'] = int((buf != 0).sum()) if buf is not None else None
    res['alternating'] = alternating(v, ref, fixture)
    torch.cuda.synchronize()
    res['nan_input'] = nan_input(v)
    res['flags_nonzero_bytes_after'] = int((buf != 0).sum()) if buf is not None else None
    STATE['last_out'] = v.launch(0).clone(); torch.cuda.synchronize()
    res['ok'] = (res['flags_nonzero_bytes'] == 0 and res['flags_nonzero_bytes_after'] == 0 and res['alternating']['ok']
                 and res['nan_input']['consistent'])
    return res
