"""cmpq.py A.bin B.bin N: compare raw BF16 D dumps [N tokens][1152 weights] by 288x256 tile structure (2x2 waves of 144x128)."""
import sys, numpy as np, torch
N, H = int(sys.argv[3]), 1152
a = torch.from_numpy(np.fromfile(sys.argv[1], dtype=np.uint16).astype(np.int32)).view(N, H)
b = torch.from_numpy(np.fromfile(sys.argv[2], dtype=np.uint16).astype(np.int32)).view(N, H)
bad = (a != b).float()
print('bad fraction', bad.mean().item())
t = bad.view(N // 256, 2, 8, 16, 4, 2, 9, 16)   # [ntile][wc][j][p][itile][wr][i][row]
print('by itile', [round(x, 3) for x in t.mean(dim=(0, 1, 2, 3, 5, 6, 7)).tolist()])
print('by wr', [round(x, 3) for x in t.mean(dim=(0, 1, 2, 3, 4, 6, 7)).tolist()], 'by wc', [round(x, 3) for x in t.mean(dim=(0, 2, 3, 4, 5, 6, 7)).tolist()])
print('by i', [round(x, 3) for x in t.mean(dim=(0, 1, 2, 3, 4, 5, 7)).tolist()])
print('by j', [round(x, 3) for x in t.mean(dim=(0, 1, 3, 4, 5, 6, 7)).tolist()])
print('by p', [round(x, 3) for x in t.mean(dim=(0, 1, 2, 4, 5, 6, 7)).tolist()])
print('by row', [round(x, 3) for x in t.mean(dim=(0, 1, 2, 3, 4, 5, 6)).tolist()])
f = lambda x: torch.from_numpy((x.numpy().astype(np.uint32) << 16).view(np.float32))
fa, fb = f(a), f(b)
print('a', fa[0, :8].tolist()); print('b', fb[0, :8].tolist()); print('ratio', (fa[0, :16] / fb[0, :16]).tolist())
print('a1', fa[0, 144:152].tolist()); print('b1', fb[0, 144:152].tolist())
