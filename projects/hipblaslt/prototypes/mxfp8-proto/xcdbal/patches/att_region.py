# att_region.py UI_DIR KERNEL.s [PASS_CYCLES]: MFMA-pipe idle (gaps between consecutive MFMAs beyond PASS_CYCLES = 32) per wave,
# attributed (in proportion to issue-to-next-issue cycles) to the instructions issued in between, summed by code region x class.
# Regions from the emitter's comments in KERNEL.s: K tile t of a tile (t0..t9), end = after the tile's last MFMA up to the next
# tile's first K step (half-1 store burst, tile bases), pro / post = before / after the tile loop.
import glob, json, re, sys
from collections import defaultdict
d, ks = sys.argv[1], sys.argv[2]; P = int(sys.argv[3]) if len(sys.argv) > 3 else 32
code = {r[2]: r[0] for r in json.load(open(f"{d}/code.json"))["code"]}
lines = open(ks).read().split('\n')
st = next(i for i, l in enumerate(lines) if re.match(r'^Cijk\S*:$', l.strip()))
reg, cur, inloop, idx = {}, 'pro', False, 0
for l in lines[st:]:
    s = l.strip()
    if not s or s.startswith('//'):
        continue
    if s.startswith('/*'):
        m = re.match(r'/\* K step \d+ \(tile \d+ K tile (\d+)\)', s)
        if m and inloop: cur = 't' + m.group(1)
        continue
    if s == 'label_P16_Tile:':
        inloop = True; cur = 'end'
    if s.startswith('s_cbranch_scc1 label_P16_Tile'):
        reg[idx] = cur; idx += 1; cur = 'post'; inloop = False; continue
    reg[idx] = cur; idx += 1
CL = [("wait vmcnt", r"^s_waitcnt.*vmcnt"), ("wait lgkmcnt", r"^s_waitcnt"), ("s_barrier", r"^s_barrier"),
      ("vmem->lds", r"^buffer_load.* lds"), ("vmem load", r"^(buffer|global)_load"), ("vmem store", r"^(buffer|global)_store"),
      ("lds", r"^ds_"), ("s_nop", r"^s_nop"), ("salu", r"^s_"), ("valu", r"^v_")]
cls = lambda a: next((n for n, p in CL if re.match(p, a)), "other")
def region(i):
    r = reg.get(i, '?')
    if r == 't9':   # after the tile's last MFMA (no MFMA before the next K step): end-of-tile half-1 store
        j = i
        while reg.get(j) == 't9' and not code.get(j, '').startswith('v_mfma'):
            j += 1
        if reg.get(j) != 't9':
            return 'end'
    return r
waves = [json.load(open(f))["wave"] for f in sorted(glob.glob(f"{d}/se*_sm*_sl*_wv*.json"))]
waves = [w for w in waves if w["instructions"]]
tab = defaultdict(float); span = 0.0; rtime = defaultdict(float); rc = {}
for w in waves:
    ins = w["instructions"]; t = [i[0] for i in ins] + [w["end"]]; ids = [i[4] for i in ins]; asm = [code.get(i, "?") for i in ids]
    for k in range(len(ins)):
        r = rc.setdefault(ids[k], region(ids[k])); rtime[r] += t[k + 1] - t[k]
    ms = [k for k, a in enumerate(asm) if a.startswith("v_mfma")]
    span += t[ms[-1]] - t[ms[0]]
    for a, b in zip(ms, ms[1:]):
        ex = (t[b] - t[a]) - P
        if ex <= 0 or b == a + 1:
            continue
        mid = range(a + 1, b); dur = [t[k + 1] - t[k] for k in mid]; s = sum(dur) or 1
        for k, du in zip(mid, dur):
            tab[(rc[ids[k]], cls(asm[k]))] += ex * du / s
nw = len(waves)
order = ['pro'] + [f't{i}' for i in range(10)] + ['end', 'post']
regs = [r for r in order if r in rtime] + sorted(set(rtime) - set(order))
cl = [n for n, _ in CL]
print(f"waves {nw}; MFMA span {span / nw:.0f} cycles/wave; MFMA-pipe idle per wave by region x class (cycles); time = all issue time in the region")
print(f"{'region':8s}{'time':>8s}{'idle':>8s}" + ''.join(f'{c[:9]:>10s}' for c in cl))
for r in regs:
    row = [tab.get((r, c), 0) / nw for c in cl]
    print(f"{r:8s}{rtime[r] / nw:8.0f}{sum(row):8.0f}" + ''.join(f'{x:10.0f}' for x in row))
tot = [sum(tab.get((r, c), 0) for r in regs) / nw for c in cl]
print(f"{'total':8s}{sum(rtime.values()) / nw:8.0f}{sum(tot):8.0f}" + ''.join(f'{x:10.0f}' for x in tot))
