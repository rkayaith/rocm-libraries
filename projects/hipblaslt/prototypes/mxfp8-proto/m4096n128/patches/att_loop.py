"""att_loop.py UI_DIR [FROM] [N]: instruction timeline of the median-lifetime traced wave: cycle offset from wave begin,
cycles until the next issue, stall cycles, asm; from instruction FROM (default: the first s_barrier) for N instructions."""
import glob, json, statistics, sys
d = sys.argv[1]
code = {r[2]: r[0] for r in json.load(open(f"{d}/code.json"))["code"]}
waves = [json.load(open(f))["wave"] for f in sorted(glob.glob(f"{d}/se*_sm*_sl*_wv*.json"))]
waves = [w for w in waves if w["instructions"] and any(code.get(i[4], "").startswith("v_mfma") for i in w["instructions"])]
life = sorted(waves, key=lambda w: w["end"] - w["begin"])
w = life[len(life) // 2]
ins = w["instructions"]; t = [i[0] for i in ins] + [w["end"]]
asm = [code.get(i[4], "?") for i in ins]
start = int(sys.argv[2]) if len(sys.argv) > 2 and sys.argv[2] != '-' else next(k for k, a in enumerate(asm) if a.startswith('s_barrier'))
n = int(sys.argv[3]) if len(sys.argv) > 3 else 120
print(f"wave lifetime {w['end'] - w['begin']} cycles, {len(ins)} instructions")
for k in range(start, min(len(ins), start + n)):
    print(f"{k:4d} {t[k] - w['begin']:6d} {t[k + 1] - t[k]:5d} {ins[k][2]:5d}  {asm[k][:100]}")
