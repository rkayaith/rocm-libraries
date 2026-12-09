import torch
from pathlib import Path
for p in Path('/workspace/results').glob('dump-*.pt'):
 d=torch.load(p,weights_only=False);y=d['output'];g=d['reference'];print(p.name,y.shape,g.shape)
 y=y.flatten().view(32,25600).float();g=g.flatten().view(32,25600).float();bad=(~torch.isclose(y,g,atol=.1,rtol=.01))
 print('finites',torch.isfinite(y).sum().item(),'bad rows',bad.sum(1).tolist(),'bad columns first64',bad.sum(0)[:64].tolist())
 print('y first',y[:2,:20]);print('g first',g[:2,:20])
