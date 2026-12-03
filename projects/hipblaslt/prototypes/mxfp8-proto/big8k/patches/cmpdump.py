"""cmpdump.py A.bin B.bin: compare two raw BF16 D dumps [N=8192 tokens][M=8192 weights] (D[m + 8192 n])."""
import sys, numpy as np, torch
T, H = 8192, 8192
a = torch.from_numpy(np.fromfile(sys.argv[1], dtype=np.uint16).astype(np.int32)).view(T, H)
b = torch.from_numpy(np.fromfile(sys.argv[2], dtype=np.uint16).astype(np.int32)).view(T, H)
bad = (a != b)
print('bad fraction', bad.float().mean().item())
t = bad.view(T // 256, 256, H // 256, 256).float().mean(dim=(0, 2))   # [token in tile, weight in tile]
print('bad by token block (16):', [round(x, 2) for x in t.view(16, 16, 256).mean(dim=(1, 2)).tolist()])
print('bad by weight block (16):', [round(x, 2) for x in t.view(256, 16, 16).mean(dim=(0, 2)).tolist()])
tl = bad.view(T // 256, 256, H // 256, 256).float().mean(dim=(1, 3))   # [token tile, weight tile]
print('bad by token tile:', [round(x, 2) for x in tl.mean(dim=1).tolist()])
print('bad by weight tile:', [round(x, 2) for x in tl.mean(dim=0).tolist()])
def f(x):
    return torch.from_numpy((x.numpy().astype(np.uint32) << 16).view(np.float32))
fa, fb = f(a), f(b)
print('sample a', fa[0, :8].tolist()); print('sample b', fb[0, :8].tolist())
if len(sys.argv) > 3:   # sample element block: token row, weight col
    r, c = int(sys.argv[3]), int(sys.argv[4])
    print('a', fa[r, c:c + 8].tolist()); print('b', fb[r, c:c + 8].tolist())
    print('ratio', (fa[r, c:c + 8] / fb[r, c:c + 8]).tolist())
