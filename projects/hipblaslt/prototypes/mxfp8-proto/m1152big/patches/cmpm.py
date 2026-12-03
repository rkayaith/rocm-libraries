"""cmpm.py A.bin B.bin N [token weight]: compare two raw BF16 D dumps [N tokens][1152 weights] (D[m + 1152 n]) by
144x256 tile, wave (64 tokens), row block (16 rows) and token block (16 tokens)."""
import sys, numpy as np, torch
N, H = int(sys.argv[3]), 1152
a = torch.from_numpy(np.fromfile(sys.argv[1], dtype=np.uint16).astype(np.int32)).view(N, H)
b = torch.from_numpy(np.fromfile(sys.argv[2], dtype=np.uint16).astype(np.int32)).view(N, H)
bad = (a != b).float()
print('bad fraction', bad.mean().item())
t = bad.view(N // 256, 256, 8, 144)
print('by row tile:', [round(x, 3) for x in t.mean(dim=(0, 1, 3)).tolist()])
print('by token tile:', [round(x, 2) for x in t.mean(dim=(1, 2, 3)).tolist()])
print('by wave:', [round(x, 3) for x in t.view(N // 256, 4, 64, 8, 144).mean(dim=(0, 2, 3, 4)).tolist()])
print('by row block:', [round(x, 3) for x in t.view(N // 256, 256, 8, 9, 16).mean(dim=(0, 1, 2, 4)).tolist()])
print('by row in block:', [round(x, 3) for x in t.view(N // 256, 256, 8, 9, 16).mean(dim=(0, 1, 2, 3)).tolist()])
print('by token block in wave:', [round(x, 3) for x in t.view(N // 256, 4, 4, 16, 8, 144).mean(dim=(0, 1, 3, 4, 5)).tolist()])
print('by token in block:', [round(x, 3) for x in t.view(N // 256, 16, 16, 8, 144).mean(dim=(0, 1, 3, 4)).tolist()])
f = lambda x: torch.from_numpy((x.numpy().astype(np.uint32) << 16).view(np.float32))
fa, fb = f(a), f(b)
r, c = (int(sys.argv[4]), int(sys.argv[5])) if len(sys.argv) > 5 else (0, 0)
print('a', fa[r, c:c + 8].tolist()); print('b', fb[r, c:c + 8].tolist())
print('ratio', (fa[r, c:c + 16] / fb[r, c:c + 16]).tolist())
