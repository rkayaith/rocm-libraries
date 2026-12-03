"""att_top.py UI_DIR K0 K1 [N]: per instruction (code line) cycles from issue to the wave's next issue, summed over the
instructions between the first MFMA of K tile K0 and the first MFMA of K tile K1 (tile split as att_ktile.py), mean per
wave; top N lines with the instruction text and its source line number (kernel .s line when assembled with -g)."""
import glob, json, os, re, statistics, sys
from collections import defaultdict
d = sys.argv[1]; K0, K1 = int(sys.argv[2]), int(sys.argv[3]); N = int(sys.argv[4]) if len(sys.argv) > 4 else 25
KT = int(os.environ.get('ATT_KT', 20))
rows = json.load(open(f"{d}/code.json"))["code"]
code = {r[2]: r[0] for r in rows}; src = {r[2]: r[3] for r in rows}
waves = [json.load(open(f))["wave"] for f in sorted(glob.glob(f"{d}/se*_sm*_sl*_wv*.json"))]
waves = [w for w in waves if w["instructions"]]
acc = defaultdict(int); n = 0; tot = 0
for w in waves:
    ins = w["instructions"]; t = [i[0] for i in ins] + [w["end"]]
    asm = [code.get(i[4], "?") for i in ins]
    mf = [k for k, a in enumerate(asm) if a.startswith("v_mfma")]
    if len(mf) < KT: continue
    nmf = len(mf) // KT; b = [mf[k * nmf] for k in range(KT)] + [len(ins)]
    n += 1
    for i in range(b[K0], b[K1]):
        acc[ins[i][4]] += t[i + 1] - t[i]; tot += t[i + 1] - t[i]
print(f"waves {n}; tiles {K0}..{K1 - 1}: {tot / n:.0f} cycles per wave")
for k, v in sorted(acc.items(), key=lambda kv: -kv[1])[:N]:
    print(f"{v / n:8.0f}  {str(src.get(k, ''))[-28:]:28s} {code.get(k, '?')[:90]}")
