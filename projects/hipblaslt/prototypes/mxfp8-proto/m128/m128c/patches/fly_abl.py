"""fly_abl.py OUT KERNELNAME... : FlyDSL ablations at M=1152 N=128 K=5120 (graph timer, 72 rotating weight slots, the
tuned production call as reference). Each name is a FlyDSL bmm kernelName (aiter run_bmm_a8w8_mxfp8); strict probe
checked on two slots per name."""
import json, os, sys
import torch
import fixture, replay
fixture.T, fixture.H2, fixture.H1 = 128, 1152, 5120
os.environ.update(ASMLAB_T='128', ASMLAB_H1='5120', ASMLAB_H2='1152')
fixture.setup_environment()
from aiter.ops.flydsl.batched_gemm_a8w8 import run_bmm_a8w8_mxfp8
ns = fixture.slots()
fly, roles, fref, finfo = fixture.build('flydsl', 'probe', ns)
functions = {'flydsl': fly}; validators = {'flydsl': lambda o: None}
def check(o):
    r = fixture.strict_check(o, fref); assert r['ok'], r
for name in sys.argv[2:]:
    def call(i, name=name):
        r = roles(i); X, SX, W, SW = r['X'], r['SX'], r['W'], r['SW']
        T, K = X.shape; N = W.shape[0]
        out = torch.empty((T, N), dtype=torch.bfloat16, device='cuda')
        run_bmm_a8w8_mxfp8(X.view(T, 1, K), W.view(1, N, K), SX.view(torch.float8_e8m0fnu).view(T, 1, -1),
                           SW.view(torch.float8_e8m0fnu).view(1, N // 32, -1), out.view(T, 1, N), kernel_name=name)
        return out
    try:
        assert roles(0)['X'].shape[0] == 128, roles(0)['X'].shape
        check(call(0)); check(call(1))
    except Exception as ex:
        print('SKIP', name, repr(ex)[:200], flush=True); continue
    functions[name] = [lambda i=i, c=call: c(i) for i in range(ns)]; validators[name] = check
    print('OK', name, flush=True)
raw = replay.graph_timer(functions, validators, 30, 2)
t = replay.summarize(raw)
for k, v in sorted(t.items(), key=lambda kv: kv[1]['median_us']):
    print(f"RESULT {v['median_us']:.3f} {k}", flush=True)
json.dump(dict(timing=t), open(sys.argv[1], 'w'), indent=1)
