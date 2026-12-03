#!/usr/bin/env python3
"""prodstress.py OUT.json [NSETS] [LAUNCHES]: stress the UNMODIFIED production hipb_mm (default solution, real API) at the
shape in ASMLAB_T/H1/H2. NSETS input sets (activation, weight and both scale exponent patterns from different seeds;
the strict probe data generator of asmlab fixture.py) are built once; the first output of each set is validated with the
strict FP32 probe and kept as that set's fixed reference. Then LAUNCHES launches cycle over the sets: CUDA-graph replays
of 8*NSETS back-to-back launches (each into its own output), every output compared bitwise with its set's reference,
plus 10% of the launches eager (no graph, back to back). Mismatches are recorded with set, launch and element counts."""
import json, os, sys, time
from pathlib import Path
import torch
sys.path.insert(0, '/workspace/asmlab/scripts')
import fixture
out_path = sys.argv[1]; NS = int(sys.argv[2]) if len(sys.argv) > 2 else 8; N = int(sys.argv[3]) if len(sys.argv) > 3 else 10000
fixture.setup_environment()
orig = fixture.logical_inputs
cur = {'seed': 0}
def logical(data, backend):   # fixture.logical_inputs with seeds 0/1234 replaced by per-set seeds
    s = cur['seed']; ms = torch.manual_seed; gen = torch.Generator
    torch.manual_seed = lambda x: ms(x + 7919 * s)
    class G(gen):
        def manual_seed(self, x): return super().manual_seed(x + 104729 * s)
    torch.Generator = G
    try: return orig(data, backend)
    finally: torch.manual_seed = ms; torch.Generator = gen
fixture.logical_inputs = logical
sets = []
for s in range(NS):
    cur['seed'] = s
    calls, roles, ref, info = fixture.build('hipbmm', 'probe', 1)
    y = calls[0](); torch.cuda.synchronize()
    chk = fixture.strict_check(y, ref)
    assert chk['ok'], (s, chk)
    sets.append(dict(call=calls[0], ref16=y.contiguous().view(torch.int16).clone(), chk=chk, x_sum=float(roles(0)['X'].view(torch.uint8).sum())))
assert len({st['x_sum'] for st in sets}) == NS, 'input sets are not distinct'
# which kernel runs: torch profiler on one call
from torch.profiler import profile, ProfilerActivity
with profile(activities=[ProfilerActivity.CUDA]) as prof:
    sets[0]['call'](); torch.cuda.synchronize()
kernels = sorted({e.name for e in prof.events() if e.device_type.name == 'CUDA'})
G = 8 * NS
g = torch.cuda.CUDAGraph()
for st in sets: st['call']()
torch.cuda.synchronize()
with torch.cuda.graph(g):
    outs = [sets[i % NS]['call']() for i in range(G)]
bg = None
if os.environ.get('PS_BG'):   # contention: a BF16 matmul loop on a second stream, overlapping every graph replay
    bs = torch.cuda.Stream(); A = torch.randn(4096, 4096, device='cuda', dtype=torch.bfloat16); Bm = torch.randn_like(A)
    def bg():
        with torch.cuda.stream(bs):
            for _ in range(int(os.environ.get('PS_BG', '4'))): torch.mm(A, Bm)
mism = []; launches = 0; t0 = time.time()
n_graph = int(N * 0.9) // G + 1
for r in range(n_graph):
    if bg: bg()
    g.replay()
    for i, o in enumerate(outs):
        ref = sets[i % NS]['ref16']; o16 = o.view(torch.int16)
        if not torch.equal(o16, ref):
            mism.append(dict(kind='graph', replay=r, idx=i, set=i % NS, ndiff=int((o16 != ref).sum())))
    launches += G
eager = N - launches if N > launches else N // 10
pend = []
for k in range(eager):
    pend.append((k % NS, sets[k % NS]['call']()))
    if len(pend) == 64:
        for s_, o in pend:
            if not torch.equal(o.view(torch.int16), sets[s_]['ref16']):
                mism.append(dict(kind='eager', launch=k, set=s_, ndiff=int((o.view(torch.int16) != sets[s_]['ref16']).sum())))
        pend = []
for s_, o in pend:
    if not torch.equal(o.view(torch.int16), sets[s_]['ref16']): mism.append(dict(kind='eager', set=s_))
torch.cuda.synchronize()
res = dict(background=os.environ.get('PS_BG'), shape=dict(M=fixture.H2, N=fixture.T, K=fixture.H1), sets=NS, graph_launches=launches, eager_launches=eager,
           total_launches=launches + eager, mismatches=len(mism), mismatch_detail=mism[:50], kernels=kernels,
           strict=[st['chk'] for st in sets], seconds=time.time() - t0)
Path(out_path).write_text(json.dumps(res, indent=1))
print('STRESS', json.dumps({k: v for k, v in res.items() if k not in ('strict', 'mismatch_detail')}))
