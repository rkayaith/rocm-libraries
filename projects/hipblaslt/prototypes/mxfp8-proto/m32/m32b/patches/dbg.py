"""dbg.py MANIFEST LABEL: launch one variant once (slot 0) and print the error pattern vs the reference."""
import sys, os, json, copy
from pathlib import Path
import torch
import fixture, lab, replay
from launch_bridge import adapt
man = json.loads(Path(sys.argv[1]).read_text()); label = sys.argv[2]
fixture.T, fixture.H2, fixture.H1 = (man[k] for k in ('n', 'm', 'k'))
os.environ.update(ASMLAB_T=str(fixture.T), ASMLAB_H1=str(fixture.H1), ASMLAB_H2=str(fixture.H2))
fixture.setup_environment()
original = fixture.logical_inputs; logical = original('probe', 'flydsl'); fixture.logical_inputs = lambda d, b: logical
hipcalls, hroles, href, hinfo = fixture.build('hipbmm', 'probe', 1)
fcalls, froles, fref, finfo = fixture.build('flydsl', 'probe', 1)
hr = hroles(0); fr = froles(0)
spec = next(s for s in man['variants'] if s['label'] == label)
cap = adapt(lab.Capture(spec['capture']), spec['code'], spec['launch'])
cap.ref = href; cap.golden = hipcalls[0]()
v = lab.Variant(label, cap, spec['code'], nslots=1)
v.shared = dict(X=hr['X'].view(torch.uint8), SX=hr['SX'].view(torch.uint8))
W = fr['W'].view(torch.uint8) if spec['layout'] in ('p', 'pc') else hr['W'].view(torch.uint8)
v.slots = [dict(W=W, SW=hr['SW'].view(torch.uint8))]
for it in range(int(os.environ.get('DBG_ITERS', '1'))):
    y = v.launch(0)
torch.cuda.synchronize()
y = y.float(); r = href.float()
print('Y shape', tuple(y.shape), 'rel_l2', ((y - r).norm() / r.norm()).item())
T, M = y.shape
err = ((y - r).abs() > 0.02 * r.abs().max()).float()
blk = err.view(T // 16, 16, M // 32, 32).sum((1, 3))
print('bad per (token16, weight-tile32):'); print(blk.int().cpu().numpy())
print('zero output fraction', (y == 0).float().mean().item())
print('y[0,:8]', y[0, :8].tolist()); print('r[0,:8]', r[0, :8].tolist())
print('y[0,32:40]', y[0, 32:40].tolist()); print('r[0,32:40]', r[0, 32:40].tolist())
