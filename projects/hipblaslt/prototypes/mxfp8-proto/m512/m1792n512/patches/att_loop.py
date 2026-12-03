"""att_loop.py UI_DIR: per-wave cycles inside the K loop (first -> last MFMA) by instruction class and by the
instruction's position in the K tile (comment tags of the generated source are not in code.json, so classes are by opcode)."""
import glob, json, re, statistics, sys
from collections import defaultdict
d = sys.argv[1]
code = {r[2]: r[0] for r in json.load(open(f"{d}/code.json"))["code"]}
waves = [json.load(open(f))["wave"] for f in sorted(glob.glob(f"{d}/se*_sm*_sl*_wv*.json"))]
waves = [w for w in waves if w["instructions"]]
def cls(a):
    for k, p in (('wait vmcnt', r'^s_waitcnt vmcnt'), ('wait lgkm', r'^s_waitcnt lgkmcnt'), ('barrier', r'^s_barrier'), ('mfma', r'^v_mfma'),
                 ('lds-dma', r'^buffer_load.* lds'), ('w load', r'^buffer_load'), ('ds_read', r'^ds_read'), ('m0/salu', r'^s_'), ('valu', r'^v_')):
        if re.match(p, a): return k
    return 'other'
tot = defaultdict(list); first_stall = defaultdict(list)
for w in waves:
    ins = w["instructions"]; t = [i[0] for i in ins] + [w["end"]]
    asm = [code.get(i[4], "?") for i in ins]
    m = [k for k, a in enumerate(asm) if a.startswith('v_mfma')]
    acc = defaultdict(int)
    for k in range(m[0], m[-1]):
        acc[cls(asm[k])] += t[k + 1] - t[k]
    for k, v in acc.items(): tot[k].append(v)
    tot['span'].append(t[m[-1]] - t[m[0]])
print('loop cycles per wave (median over %d waves):' % len(waves))
for k, v in sorted(tot.items(), key=lambda x: -statistics.median(x[1])):
    print(f'  {k:12s} {statistics.median(v):8.0f}')
