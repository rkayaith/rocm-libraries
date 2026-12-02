import torch, sys
d = sys.argv[1]
o = torch.load(d + '/out.pt', map_location='cpu').float(); r = torch.load(d + '/ref.pt', map_location='cpu').float()
e = ((o - r).abs() / (r.abs() + r.pow(2).mean().sqrt() * 0.01))
bad = (e > 0.05) | ~torch.isfinite(o)
print('bad frac', bad.float().mean().item(), 'nonfinite', (~torch.isfinite(o)).sum().item())
for t in range(11):
    b = bad[48 * t:min(48 * t + 48, 512)]
    print(t, ' '.join('%.2f' % b[16 * s:16 * s + 16].float().mean().item() for s in range(3)),
          ''.join(str(int(10 * b[:, 64 * c:64 * c + 64].float().mean().clamp(max=.99))) for c in range(18)))
