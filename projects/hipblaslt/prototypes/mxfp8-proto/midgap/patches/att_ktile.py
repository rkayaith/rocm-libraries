"""att_ktile.py UI_DIR: per-K-tile timing from a thread trace.

For each traced wave, the MFMAs are split into groups of NMF (env ATT_NMF, default: total MFMAs / K tiles, K tiles from
ATT_KT, default 20). For each K tile k: median over waves of the start time of its first MFMA (cycles from wave begin), the
interval to the next tile, and per-tile cycles spent in s_waitcnt vmcnt / lgkmcnt / s_barrier / vmem issue (the time from
each such instruction to the wave's next issue), so the fill, steady loop and tail can be compared between bindings.
"""
import glob, json, os, re, statistics, sys
from collections import defaultdict
d = sys.argv[1]
KT = int(os.environ.get('ATT_KT', 20))
code = {r[2]: r[0] for r in json.load(open(f"{d}/code.json"))["code"]}
waves = [json.load(open(f))["wave"] for f in sorted(glob.glob(f"{d}/se*_sm*_sl*_wv*.json"))]
waves = [w for w in waves if w["instructions"]]
CL = [("vmcnt", r"^s_waitcnt.*vmcnt"), ("lgkm", r"^s_waitcnt"), ("barrier", r"^s_barrier"), ("vmem", r"^(buffer|global)_load"),
      ("mfma", r"^v_mfma")]
def kl(a):
    for n, p in CL:
        if re.search(p, a): return n
    return "other"
starts = defaultdict(list); cls = defaultdict(lambda: defaultdict(list)); ends = []; firstv = []
for w in waves:
    ins = w["instructions"]; t = [i[0] for i in ins] + [w["end"]]; b = w["begin"]
    asm = [code.get(i[4], "?") for i in ins]
    mf = [k for k, a in enumerate(asm) if a.startswith("v_mfma")]
    if len(mf) < KT: continue
    nmf = int(os.environ.get('ATT_NMF', len(mf) // KT))
    tile_first = [mf[k * nmf] for k in range(KT)]
    for k in range(KT): starts[k].append(t[tile_first[k]] - b)
    ends.append(w["end"] - b)
    v = next((k for k, a in enumerate(asm) if re.match(r"^(buffer|global)_load", a)), 0); firstv.append(t[v] - b)
    # attribute each instruction's time-to-next-issue to the K tile whose first MFMA comes next (tile k: [first(k-1), first(k)))
    bound = tile_first + [len(ins)]
    kk = 0
    acc = defaultdict(lambda: defaultdict(int))
    for i in range(len(ins)):
        while kk < KT and i >= bound[kk]: kk += 1
        acc[kk][kl(asm[i])] += t[i + 1] - t[i]
    for k in range(KT + 1):
        for c in ("vmcnt", "lgkm", "barrier", "vmem", "mfma", "other"):
            cls[k][c].append(acc[k][c])
md = lambda xs: statistics.median(xs) if xs else float('nan')
print(f"waves {len(ends)}; first vmem issue {md(firstv):.0f}; wave end {md(ends):.0f} cycles from wave begin (medians)")
print("seg  first_mfma  interval   vmcnt   lgkm  barrier  vmem   mfma  other   (segment k = up to tile k's first MFMA; k=%d = after last tile start)" % KT)
prev = 0
for k in range(KT + 1):
    s = md(starts[k]) if k < KT else md(ends)
    print(f"{k:3d} {s:10.0f} {s - prev:9.0f} " + " ".join(f"{md(cls[k][c]):6.0f}" for c in ("vmcnt", "lgkm", "barrier", "vmem", "mfma", "other")))
    prev = s
