"""dbg128.py MANIFEST REF_LABEL LABEL: launch both variants once (slot 0) and print a 32x32 sub-block map of
mismatches (PyTorch Y[128, 1152]: rows = tokens (N), cols = weights (M)); '.' equal, 'x' differ, 'n' NaN."""
import copy, os, sys, json
import torch
import fixture, lab
from pathlib import Path
man = json.loads(Path(sys.argv[1]).read_text())
fixture.T, fixture.H2, fixture.H1 = man['n'], man['m'], man['k']
os.environ.update(ASMLAB_T=str(fixture.T), ASMLAB_H1=str(fixture.H1), ASMLAB_H2=str(fixture.H2))
fixture.setup_environment()
logical = fixture.logical_inputs('probe', 'flydsl')
fixture.logical_inputs = lambda d, b: logical
hip, hroles, href, _ = fixture.build('hipbmm', 'probe', 2)
fly, froles, fref, _ = fixture.build('flydsl', 'probe', 2)
hr, fr = hroles(0), froles(0)
shared = dict(X=hr['X'].view(torch.uint8), SX=hr['SX'].view(torch.uint8))
pre = [dict(W=froles(i)['W'].view(torch.uint8), SW=hroles(i)['SW'].view(torch.uint8)) for i in range(2)]
outs = {}
from launch_bridge import adapt
for spec in man['variants']:
    if spec['label'] not in sys.argv[2:]:
        continue
    cap = lab.Capture(spec['capture'])
    cap = adapt(cap, spec['code'], spec['launch'])
    v = lab.Variant(spec['label'], cap, spec['code'], nslots=1)
    v.shared = dict(shared); v.slots = [dict(s) for s in pre]
    o = v.launch(0); torch.cuda.synchronize(); outs[spec['label']] = o.float().cpu()
r, t = outs[sys.argv[2]], outs[sys.argv[3]]
print('ref ok', fixture.strict_check(outs[sys.argv[2]].to(torch.bfloat16).cuda(), href)['ok'])
for i in range(0, r.shape[0], 32):
    row = ''
    for j in range(0, r.shape[1], 32):
        a, b = r[i:i+32, j:j+32], t[i:i+32, j:j+32]
        row += 'n' if torch.isnan(b).any() else ('.' if torch.equal(a, b) else 'x')
    print(f'{i:4d} {row}')
d = (r - t).abs(); print('max diff', d[~torch.isnan(d)].max().item() if (~torch.isnan(d)).any() else 'all nan')
print('sample ref', r[0, :8].tolist()); print('sample out', t[0, :8].tolist())
