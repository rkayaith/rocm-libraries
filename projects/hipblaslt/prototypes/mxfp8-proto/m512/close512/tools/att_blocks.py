# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""att_blocks.py UI_DIR [MIN_CYC]: prologue of the median wave split into straight-line blocks
(at branches / waitcnt / barrier); prints block start index, cycles, instr count, first+last instr."""
import glob, json, sys
d = sys.argv[1]; mc = int(sys.argv[2]) if len(sys.argv) > 2 else 60
rng = [int(x) for x in sys.argv[3].split(':')] if len(sys.argv) > 3 else None
code = {r[2]: r for r in json.load(open(f"{d}/code.json"))["code"]}
ws = []
for f in sorted(glob.glob(f"{d}/se*_sm*_sl*_wv*.json")):
    w = json.load(open(f))["wave"]; ins = w["instructions"]
    if not ins: continue
    asm = [code[i[4]][0] if i[4] in code else '?' for i in ins]
    k1 = next((k for k, a in enumerate(asm) if a.startswith('buffer_load') and a.rstrip().endswith('lds')), None)
    if k1: ws.append((ins[k1][0] - w["begin"], ins, asm, k1, w["begin"]))
ws.sort(key=lambda x: x[0]); tot, ins, asm, k1, b = ws[len(ws) // 2]
print('prologue cycles', tot, 'instrs', k1, 'begin->first instr', ins[0][0] - b)
if rng:
    for k in range(*rng):
        print(f'{k:4d} t={ins[k][0]-b:5d} +{ins[k+1][0]-ins[k][0]:3d} {asm[k][:70]}')
    sys.exit()
s = 0
for k in range(k1 + 1):
    a = asm[k]
    if k == k1 or a.startswith(('s_cbranch', 's_branch', 's_setpc', 's_waitcnt', 's_barrier')):
        cyc = ins[min(k + 1, k1)][0] - ins[s][0]
        if cyc >= mc:
            big = max(range(s, min(k + 1, k1)), key=lambda j: ins[j + 1][0] - ins[j][0], default=s)
            print(f'{s:4d}-{k:4d} cyc {cyc:5d} n {k - s + 1:3d} | {asm[s][:42]:42s} | max {ins[big+1][0]-ins[big][0]:4d} {asm[big][:40]}')
        s = k + 1
