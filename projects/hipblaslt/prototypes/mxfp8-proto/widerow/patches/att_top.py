"""att_top.py UI_DIR [N]: top-N code lines by mean stall cycles per wave (stall = time from ready to issue, ATT),
plus stall by K-step block position (comment tags in the asm are not in code.json; uses the code index order)."""
import glob, json, sys
from collections import defaultdict
d = sys.argv[1]; N = int(sys.argv[2]) if len(sys.argv) > 2 else 40
code = {r[2]: r[0] for r in json.load(open(f"{d}/code.json"))["code"]}
waves = [json.load(open(f))["wave"] for f in sorted(glob.glob(f"{d}/se*_sm*_sl*_wv*.json"))]
waves = [w for w in waves if w["instructions"]]
st = defaultdict(int); du = defaultdict(int); cnt = defaultdict(int)
for w in waves:
    ins = w["instructions"]; t = [i[0] for i in ins] + [w["end"]]
    for k, i in enumerate(ins):
        st[i[4]] += i[2]; du[i[4]] += t[k + 1] - t[k]; cnt[i[4]] += 1
nw = len(waves)
print(f"waves {nw}; total mean stall/wave {sum(st.values()) / nw:.0f}, mean time/wave {sum(du.values()) / nw:.0f}")
for idx in sorted(st, key=lambda x: -st[x])[:N]:
    print(f"{idx:6d} n/wave {cnt[idx] / nw:5.1f} stall {st[idx] / nw:7.0f} time {du[idx] / nw:7.0f}  {code.get(idx, '?')[:100]}")
