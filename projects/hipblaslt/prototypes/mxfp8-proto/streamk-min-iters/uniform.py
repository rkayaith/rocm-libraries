# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""minsplit: real hipb_mm call (default handle, env-selected StreamK settings) with
duplicated activation rows (descriptor n) and weight rows (descriptor m).

Checks: strict FP32 probe, 20-call bitwise determinism, and uniformity: duplicated
rows of X (PyTorch Y rows) and of W (PyTorch Y columns) at different tile positions
give bitwise-identical outputs. The asmlab shim records the launch grid of one call.
Run under LD_PRELOAD=libasmlab_shim.so with ASMLAB_DIR set.
Usage: uniform.py OUT.json [--sol N]   (T from ASMLAB_T)
"""
import argparse, ctypes, glob, json, os, sys
import torch
import fixture

p = argparse.ArgumentParser()
p.add_argument('out')
p.add_argument('--sol', type=int, default=-1)
p.add_argument('--repeat', type=int, default=20)
p.add_argument('--data', default='probe', choices=('probe', 'cancel'),
               help='cancel: order-sensitive data (first K block +A, last K block -A with equal '
                    'weights, tiny middle), so any change of split boundaries shows up in BF16')
a = p.parse_args()
T, H2 = fixture.T, fixture.H2
# Periodic operands: every X row i equals row i % PX, every W row j equals row j % PW.
# Then every output element must equal its periodic representative bitwise, wherever its
# tile/split/lane position is (PX=8 < any n tile, PW=24 does not divide any m tile).
PX, PW = 8, 24
orig = fixture.logical_inputs


def dup_inputs(data, backend):
    x, wq, ws = orig(data, backend)
    if a.data == 'cancel':
        g = torch.Generator(device='cuda').manual_seed(77)
        x = (torch.randn(x.shape, device='cuda', generator=g) * 2.0 ** -18).to(torch.bfloat16)
        x[:, :32] = torch.randn((x.shape[0], 32), device='cuda', generator=g).to(torch.bfloat16)
        x[:, -32:] = -x[:, :32]
        wq = wq.clone()
        ws = ws.clone()
        wq.view(torch.uint8)[:, -32:] = wq.view(torch.uint8)[:, :32]
        ws[:, -1] = ws[:, 0]
    ix = torch.arange(x.shape[0], device=x.device) % PX
    iw = torch.arange(wq.shape[0], device=wq.device) % PW
    x = x[ix].contiguous()
    wq = wq.view(torch.uint8)[iw].contiguous().view(wq.dtype)
    ws = ws[iw].contiguous()
    return x, wq, ws


fixture.logical_inputs = dup_inputs
shim = ctypes.CDLL(None)
shim.asmlab_arm(0)
with torch.inference_mode():
    fixture.setup_environment()
    calls, roles, ref, info = fixture.build('hipbmm', 'probe', 1, a.sol)
    calls[0]()
    torch.cuda.synchronize()
    shim.asmlab_arm(1)
    y0 = calls[0]()
    torch.cuda.synchronize()
    shim.asmlab_arm(0)
    outs = [y0] + [calls[0]() for _ in range(a.repeat - 1)]
    torch.cuda.synchronize()
    chk = fixture.strict_check(y0, ref)
    if a.data == 'cancel':  # strict bound not meaningful for adversarial cancellation data
        chk = dict(chk, ok=None, note='cancel data: probe not applicable')
    det = all(torch.equal(o.view(torch.int16), y0.view(torch.int16)) for o in outs)
    yi = y0.view(torch.int16)
    rep = yi[torch.arange(T, device=yi.device) % PX][:, torch.arange(H2, device=yi.device) % PW]
    bad = (yi != rep)
    rows = {'mismatched_elements': int(bad.sum()), 'mismatched_rows': int(bad.any(1).sum()),
            'mismatched_cols': int(bad.any(0).sum()), 'elements': T * H2}
    cols = {}
    # sanity: the representatives really differ (the test is not vacuous)
    distinct = bool(not torch.equal(yi[0], yi[1])) and bool(not torch.equal(yi[:, 0], yi[:, 1]))
metas = [json.load(open(m)) for m in sorted(glob.glob(os.path.join(os.environ['ASMLAB_DIR'], 'caps', '*', 'meta.json')))]
launch = [{'name': m['name'][-60:], 'kernel_tag': ('MT' + m['name'].split('_MT')[1].split('_')[0]) if '_MT' in m['name'] else None,
           'grid': m['grid'], 'block': m['block']} for m in metas]
import hashlib
maps = {l.split()[-1] for l in open('/proc/self/maps') if any(n in l for n in ('libhipblaslt.so', 'libtensilelite-host', 'liborigami'))}
libs = {os.path.realpath(m): hashlib.sha256(open(m, 'rb').read()).hexdigest() for m in sorted(maps)}
res = dict(T=T, sol=a.sol, check=chk, deterministic=det, repeat=a.repeat, uniform_rows=rows, uniform_cols=cols, libs=libs,
           uniform=rows['mismatched_elements'] == 0, distinct_sources=distinct, launches=launch,
           env={k: v for k, v in os.environ.items() if k.startswith(('TENSILE_', 'TUNE_', 'ORIGAMI_', 'ASMLAB_T', 'LD_LIBRARY_PATH'))})
json.dump(res, open(a.out, 'w'), indent=1)
print(json.dumps({k: res[k] for k in ('T', 'sol', 'deterministic', 'uniform', 'distinct_sources')}),
      json.dumps(rows), json.dumps([(l['kernel_tag'], l['grid'][0]) for l in launch]),
      'ok', chk['ok'], 'rel_l2', chk.get('rel_l2'))
