"""att_list.py UI_DIR KERNEL.s REGIONS: per-instruction mean time (issue to next issue) and stall per wave, in code order,
for the instructions of the given regions (comma-separated, att_region.py's region names), aggregated over all executions."""
import glob, json, re, sys
from collections import defaultdict
d, ks, want = sys.argv[1], sys.argv[2], set(sys.argv[3].split(','))
sys.argv = sys.argv[:3]
code = {r[2]: r[0] for r in json.load(open(f"{d}/code.json"))["code"]}
lines = open(ks).read().split('\n')
st = next(i for i, l in enumerate(lines) if re.match(r'^Cijk\S*:$', l.strip()))
reg, cur, inloop, idx = {}, 'pro', False, 0
for l in lines[st:]:
    s = l.strip()
    if not s or s.startswith('//'): continue
    if s.startswith('/*'):
        m = re.match(r'/\* K step \d+ \(tile \d+ K tile (\d+)\)', s)
        if m and inloop: cur = 't' + m.group(1)
        continue
    if s == 'label_P16_Tile:': inloop = True; cur = 'end'
    if s.startswith('s_cbranch_scc1 label_P16_Tile'): reg[idx] = cur; idx += 1; cur = 'post'; inloop = False; continue
    reg[idx] = cur; idx += 1
waves = [json.load(open(f))["wave"] for f in sorted(glob.glob(f"{d}/se*_sm*_sl*_wv*.json"))]
waves = [w for w in waves if w["instructions"]]
du, sl, n = defaultdict(float), defaultdict(float), defaultdict(int)
for w in waves:
    ins = w["instructions"]; t = [i[0] for i in ins] + [w["end"]]
    for k, i in enumerate(ins):
        du[i[4]] += t[k + 1] - t[k]; sl[i[4]] += i[2]; n[i[4]] += 1
nw = len(waves); tot = 0
for i in sorted(du):
    if reg.get(i) in want:
        tot += du[i] / nw
        print(f"{i:5d} {reg[i]:4s} n {n[i] / nw:4.1f} time {du[i] / nw:6.0f} stall {sl[i] / nw:6.0f} cum {tot:7.0f}  {code.get(i, '?')[:90]}")
