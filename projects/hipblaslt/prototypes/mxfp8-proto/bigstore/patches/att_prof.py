"""att_prof.py UI_DIR [BUCKET]: mean stall and time per wave by code-index bucket, with the bucket's first MFMA
(its accumulator / weight / token registers locate the K step and block) and its VMEM/LDS/barrier counts."""
import glob, json, sys, re
from collections import defaultdict
d = sys.argv[1]; B = int(sys.argv[2]) if len(sys.argv) > 2 else 100
code = {r[2]: r[0] for r in json.load(open(f"{d}/code.json"))["code"]}
waves = [json.load(open(f))["wave"] for f in sorted(glob.glob(f"{d}/se*_sm*_sl*_wv*.json"))]
waves = [w for w in waves if w["instructions"]]
st = defaultdict(int); du = defaultdict(int)
for w in waves:
    ins = w["instructions"]; t = [i[0] for i in ins] + [w["end"]]
    for k, i in enumerate(ins):
        st[i[4] // B] += i[2]; du[i[4] // B] += t[k + 1] - t[k]
nw = len(waves)
for b in sorted(du):
    idx = [i for i in code if i // B == b]
    mf = next((code[i] for i in sorted(idx) if code[i].startswith('v_mfma')), '')
    m = re.match(r'v_mfma\S+ (a\[\d+:\d+\]), (v\[\d+:\d+\]), (v\[\d+:\d+\])', mf)
    n = lambda p: sum(1 for i in idx if re.match(p, code[i]))
    print(f"{b * B:6d} time {du[b] / nw:7.0f} stall {st[b] / nw:7.0f}  mfma {n('v_mfma'):3d} vld {n('buffer_load'):2d} vst {n('buffer_store'):2d} bar {n('s_barrier')} lgkw {n('s_waitcnt.*lgkm')} {m.groups() if m else ''}")
