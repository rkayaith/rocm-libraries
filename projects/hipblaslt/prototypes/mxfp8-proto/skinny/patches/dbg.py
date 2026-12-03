"""dbg.py MANIFEST LABEL: launch one variant once (slot 0) and print the error pattern vs the reference."""
import sys, os, json, struct
from pathlib import Path
import torch
import fixture, lab
man = json.loads(Path(sys.argv[1]).read_text()); label = sys.argv[2]
fixture.T, fixture.H2, fixture.H1 = (man[k] for k in ('n', 'm', 'k'))
os.environ.update(ASMLAB_T=str(fixture.T), ASMLAB_H1=str(fixture.H1), ASMLAB_H2=str(fixture.H2))
fixture.setup_environment()
original = fixture.logical_inputs; logical = original('probe', 'flydsl'); fixture.logical_inputs = lambda d, b: logical
hipcalls, hroles, href, hinfo = fixture.build('hipbmm', 'probe', 1)
hr = hroles(0)
spec = next(s for s in man['variants'] if s['label'] == label)
cap = lab.Capture(spec['capture'])
if spec.get('grid'): cap.meta = dict(cap.meta, grid=[spec['grid'], 1, 1])
if spec.get('block'): cap.meta = dict(cap.meta, block=[spec['block'], 1, 1])
if spec.get('relayout'):
    import relayout; relayout.apply(cap, spec['relayout'])
ka = bytearray(cap.kernarg)
for o, val in spec.get('patch32', {}).items(): struct.pack_into('<I', ka, int(o), int(val))
cap.kernarg = bytes(ka)
v = lab.Variant(label, cap, spec['code'], nslots=1)
v.shared = dict(X=hr['X'].view(torch.uint8), SX=hr['SX'].view(torch.uint8))
v.slots = [dict(W=hr['W'].view(torch.uint8), SW=hr['SW'].view(torch.uint8))]
syn = os.environ.get('SYN')
if syn:
    X, W, SX, SW = (v.shared['X'], v.slots[0]['W'], v.shared['SX'], v.slots[0]['SW'])
    T, K, M = fixture.T, fixture.H1, fixture.H2
    SX.fill_(127); SW.fill_(127)
    f8 = lambda t: t.to(torch.float8_e4m3fn).view(torch.uint8)
    kk = torch.arange(K, device='cuda'); rr = torch.arange(M, device='cuda'); tt = torch.arange(T, device='cuda')
    if syn == 'row':
        Wf = (rr[:, None] % 7 - 3).float().expand(M, K); Xf = torch.ones(T, K, device='cuda')
    elif syn.startswith('s'):
        b0 = int(syn[1:])
        Wf = ((kk[None, :] // 32) == b0).float().expand(M, K) * (rr[:, None] % 3 + 1)
        Xf = ((kk[None, :] // 32) % 8 + 1).float().expand(T, K) * (tt[:, None] + 1)
        def swz(nat):
            R_, C_ = nat.shape
            return nat.view(R_ // 32, 2, 16, C_ // 8, 2, 4).permute(0, 3, 5, 2, 4, 1).reshape(R_, C_)
        bb = torch.arange(K // 32, device='cuda')
        swn = (127 + (rr[:, None] % 3) + (bb[None, :] % 2)).to(torch.uint8)
        TP = SX.numel() // (K // 32)
        sxn = (127 + (bb[None, :] % 3) + torch.arange(TP, device='cuda')[:, None] % 2).to(torch.uint8)
        SW.view(-1)[:M * K // 32].copy_(swz(swn).flatten()); SX.view(-1).copy_(swz(sxn).flatten())
        es = torch.exp2((swn.float() - 127))[:, :, None].expand(M, K // 32, 32).reshape(M, K)
        ex = torch.exp2((sxn[:T].float() - 127))[:, :, None].expand(T, K // 32, 32).reshape(T, K)
        W.view(M, K).copy_(f8(Wf)); X.view(T, K).copy_(f8(Xf))
        Wf = Wf * es; Xf = Xf * ex
    else:
        b0 = int(syn)
        Wf = ((kk[None, :] // 32) == b0).float().expand(M, K) * (rr[:, None] % 3 + 1)
        Xf = ((kk[None, :] // 32) % 8 + 1).float().expand(T, K) * (tt[:, None] + 1)
    if not syn.startswith('s'): W.view(M, K).copy_(f8(Wf)); X.view(T, K).copy_(f8(Xf))
    href = (Xf.float() @ Wf.float().T)
y = v.launch(0); torch.cuda.synchronize()
y = y.float(); r = href.float()
print('Y shape', tuple(y.shape), 'rel_l2', ((y - r).norm() / r.norm()).item())
torch.set_printoptions(precision=4, linewidth=200, sci_mode=True)
for t in range(y.shape[0]):
    print('t', t, 'y', y[t, :12].cpu()); print('t', t, 'r', r[t, :12].cpu())
bad = ((y - r).abs() > 0.02 * r.abs().max() + 1e-30)
print('bad rows (first 40):', bad.any(0).nonzero().flatten()[:40].tolist(), 'count', int(bad.sum()))
