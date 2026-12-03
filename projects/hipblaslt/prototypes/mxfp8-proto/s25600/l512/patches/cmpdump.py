"""cmpdump.py A.bin B.bin: compare two raw BF16 D dumps [N=512 tokens][M=25600 weights] (D[m + 25600 n])."""
import sys, numpy as np, torch
a = torch.from_numpy(np.fromfile(sys.argv[1], dtype=np.uint16).astype(np.int32)).view(512, 25600)
b = torch.from_numpy(np.fromfile(sys.argv[2], dtype=np.uint16).astype(np.int32)).view(512, 25600)
bad = (a != b)
print('bad fraction', bad.float().mean().item())
# per 16-token x 16-weight block pattern within a 256x256 tile
t = bad.view(2, 256, 100, 256).float().mean(dim=(0, 2))   # [token in tile, weight in tile]
print('bad by token block (16):', [round(x, 2) for x in t.view(16, 16, 256).mean(dim=(1, 2)).tolist()])
print('bad by weight block (16):', [round(x, 2) for x in t.view(256, 16, 16).mean(dim=(0, 2)).tolist()])
print('bad by weight row mod 16:', [round(x, 2) for x in t.view(256, 16, 16).mean(dim=(0, 1)).tolist()])
print('bad by token mod 16:', [round(x, 2) for x in t.view(16, 16, 256).mean(dim=(0, 2)).tolist()])
print('bad by weight tile:', [round(x, 2) for x in bad.view(2, 256, 100, 256).float().mean(dim=(1, 3)).flatten().tolist()][:20])
def f(x):  # bf16 bits -> float
    return torch.from_numpy((x.numpy().astype(np.uint32) << 16).view(np.float32))
fa, fb = f(a), f(b)
print('sample a', fa[0, :8].tolist()); print('sample b', fb[0, :8].tolist())
print('ratio a/b row0', (fa[0, :8] / fb[0, :8]).tolist())
