"""att_gap.py UI_DIR [PASS_CYCLES]: MFMA-pipe idle attribution inside the MFMA span.
For consecutive MFMAs of a wave, excess = issue gap - PASS_CYCLES (32: one 16x16x128 f8f6f4 MFMA, 8 passes x 4).
The excess is attributed to the instructions issued in between, in proportion to their issue-to-next-issue cycles,
summed by instruction class and by individual instruction (code index). Per-wave means."""
import glob, json, re, sys
from collections import defaultdict
d = sys.argv[1]; P = int(sys.argv[2]) if len(sys.argv) > 2 else 32
code = {r[2]: r[0] for r in json.load(open(f"{d}/code.json"))["code"]}
CL = [("wait vmcnt", r"^s_waitcnt.*vmcnt"), ("wait lgkmcnt", r"^s_waitcnt"), ("s_barrier", r"^s_barrier"),
      ("vmem->lds", r"^buffer_load.* lds"), ("vmem load", r"^(buffer|global)_load"), ("vmem store", r"^(buffer|global)_store"),
      ("lds", r"^ds_"), ("s_nop", r"^s_nop"), ("salu", r"^s_"), ("valu", r"^v_")]
cls = lambda a: next((n for n, p in CL if re.match(p, a)), "other")
waves = [json.load(open(f))["wave"] for f in sorted(glob.glob(f"{d}/se*_sm*_sl*_wv*.json"))]
waves = [w for w in waves if w["instructions"]]
byc, byi, tot_ex, tot_span = defaultdict(float), defaultdict(float), 0.0, 0.0
for w in waves:
    ins = w["instructions"]; t = [i[0] for i in ins] + [w["end"]]; asm = [code.get(i[4], "?") for i in ins]
    ms = [k for k, a in enumerate(asm) if a.startswith("v_mfma")]
    tot_span += t[ms[-1]] - t[ms[0]]
    for a, b in zip(ms, ms[1:]):
        ex = (t[b] - t[a]) - P
        if ex <= 0 or b == a + 1:
            if ex > 0:
                byc["mfma->mfma (dependency/pipe)"] += ex
            continue
        mid = range(a + 1, b); dur = [t[k + 1] - t[k] for k in mid]; s = sum(dur) or 1
        tot_ex += ex
        for k, du in zip(mid, dur):
            byc[cls(asm[k])] += ex * du / s; byi[(ins[k][4], asm[k])] += ex * du / s
nw = len(waves)
print(f"waves {nw}; MFMA span {tot_span / nw:.0f} cycles/wave; MFMAs {sum(1 for a in code.values() if a.startswith('v_mfma'))} in code")
print(f"MFMA-pipe idle inside the span (gaps > {P}): {tot_ex / nw:.0f} cycles/wave (+ back-to-back MFMA excess {byc.get('mfma->mfma (dependency/pipe)', 0) / nw:.0f})")
for k, v in sorted(byc.items(), key=lambda x: -x[1]):
    print(f"  {k:32s} {v / nw:9.0f}")
print("top instructions:")
for (idx, a), v in sorted(byi.items(), key=lambda x: -x[1])[:int(sys.argv[3]) if len(sys.argv) > 3 else 25]:
    print(f"  {idx:5d} {v / nw:8.0f}  {a[:90]}")
