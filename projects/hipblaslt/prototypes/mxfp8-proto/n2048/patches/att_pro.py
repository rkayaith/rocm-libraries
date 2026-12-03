"""att_pro.py UI_DIR: per-instruction time from wave begin to first vmem->LDS load (prologue), top 25."""
import glob, json, sys
from collections import defaultdict
d = sys.argv[1]
code = {r[2]: r for r in json.load(open(f"{d}/code.json"))["code"]}
agg, n = defaultdict(lambda: [0, 0]), 0
for f in glob.glob(f"{d}/se*_sm*_sl*_wv*.json"):
    w = json.load(open(f))["wave"]; ins = w["instructions"]
    if not ins: continue
    asm = [code[i[4]][0] if i[4] in code else '?' for i in ins]
    k1 = next((k for k, a in enumerate(asm) if a.startswith('buffer_load') and a.rstrip().endswith('lds')), None)
    if k1 is None: continue
    n += 1
    e = agg[(-1, '<begin->first instr>')]; e[0] += ins[0][0] - w["begin"]; e[1] += 1
    for k in range(k1):
        e = agg[(ins[k][4], asm[k][:90])]; e[0] += ins[k + 1][0] - ins[k][0]; e[1] += 1
tot = sum(v[0] for v in agg.values()) / n
print(f'waves {n}, prologue cycles/wave {tot:.0f}')
for (i, a), (c, h) in sorted(agg.items(), key=lambda x: -x[1][0])[:25]:
    print(f'{c / n:8.0f} cyc/wave hits {h:5d} idx {i:5d} {a}')
