"""fly_abl.py OUT KERNELNAME... : FlyDSL config ablation at hipBLASLt M=4096 N=128 K=1280 (PyTorch Y[128,4096] =
X[128,1280] @ W[4096,1280].T). Graph timer, rotating weight slots (fixture.slots()), the tuned production call as
reference, every name on the same X/SX/W/SW buffers (FlyDSL's own fixture). Names are FlyDSL kernelNames
(flydsl_bmm_mxfp8_mfma_t...); invalid configs are reported and skipped."""
import json, os, sys
import torch
import fixture, replay
fixture.T, fixture.H2, fixture.H1 = 128, 4096, 1280
os.environ.update(ASMLAB_T="128", ASMLAB_H1="1280", ASMLAB_H2="4096")
fixture.setup_environment()
from aiter.ops.flydsl.batched_gemm_a8w8 import run_bmm_a8w8_mxfp8
ns = fixture.slots()
fly, roles, fref, finfo = fixture.build('flydsl', 'probe', ns)
functions = {'flydsl': fly}; validators = {'flydsl': lambda o: None}
def check(o):
    r = fixture.strict_check(o, fref); assert r['ok'], r
skipped = {}
for name in sys.argv[2:]:
    def call(i, name=name):
        r = roles(i); X, SX, W, SW = r['X'], r['SX'], r['W'], r['SW']
        T, K = X.shape; N = W.shape[0]
        out = torch.empty((T, N), dtype=torch.bfloat16, device='cuda')
        run_bmm_a8w8_mxfp8(X.view(T, 1, K), W.view(1, N, K), SX.view(torch.float8_e8m0fnu).view(T, 1, -1),
                           SW.view(torch.float8_e8m0fnu).view(1, N // 32, -1), out.view(T, 1, N), kernel_name=name)
        return out
    try:
        check(call(0)); check(call(1))
        g = call(0).clone()
        assert all(torch.equal(g.view(torch.int16), call(0).view(torch.int16)) for _ in range(19)), 'nondeterministic'
    except Exception as e:
        skipped[name] = repr(e)[:300]; print('SKIP', name, skipped[name], flush=True); continue
    short = name.removeprefix('flydsl_bmm_mxfp8_mfma_')
    functions[short] = [lambda i=i, c=call: c(i) for i in range(ns)]
    validators[short] = check
    print('OK', name, flush=True)
raw = replay.graph_timer(functions, validators, 30, 2)
t = replay.summarize(raw)
for k, v in sorted(t.items(), key=lambda kv: kv[1]['median_us']):
    print(f"RESULT {k} {v['median_us']:.3f} spread {v['order_spread_pct']:.2f}%", flush=True)
json.dump(dict(timing=t, skipped=skipped, slots=ns), open(sys.argv[1], 'w'), indent=1)
