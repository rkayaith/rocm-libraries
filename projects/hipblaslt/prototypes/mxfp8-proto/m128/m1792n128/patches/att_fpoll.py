"""att_fpoll.py UI_DIR: data-flag exchange tail per wave (cycles from the last MFMA): first encoded-partial store,
first poll issue, poll iterations, poll success (last poll check), output store, wave end; split by role."""
import glob, json, re, statistics, sys
from collections import defaultdict
d = sys.argv[1]
code = {r[2]: r[0] for r in json.load(open(f"{d}/code.json"))["code"]}
rows = defaultdict(list)
for f in glob.glob(f"{d}/se*_sm*_sl*_wv*.json"):
    w = json.load(open(f))["wave"]; ins = w["instructions"]
    asm = [code.get(i[4], "?") for i in ins]
    mf = [k for k, a in enumerate(asm) if a.startswith("v_mfma")]
    if not mf: continue
    k0 = mf[-1]; t0 = ins[k0][0]; t = lambda k: ins[k][0] - t0
    st = [k for k in range(k0, len(ins)) if 'encoded partial' in asm[k] or ('buffer_store_dwordx4' in asm[k] and 's[92:95]' in asm[k])]
    pl = [k for k in range(k0, len(ins)) if asm[k].startswith('buffer_load_dwordx4') and 's[76:79]' in asm[k]]
    ck = [k for k in range(k0, len(ins)) if asm[k].startswith('v_cmp_eq_u32') and 'v52' in asm[k]]
    out = [k for k in range(k0, len(ins)) if asm[k].startswith('buffer_store') and 's[64:67]' in asm[k]]
    role = 'reducer' if ck else 'store-only'
    r = dict(store=t(st[0]) if st else None, poll=t(pl[0]) if pl else None, iters=len(ck), ok=t(ck[-1]) if ck else None,
             first_ret=t(ck[0]) if ck else None, out=t(out[0]) if out else None, end=w['end'] - t0)
    rows[role].append(r)
for role, rs in rows.items():
    print(role, 'waves', len(rs))
    for key in ('store', 'poll', 'first_ret', 'iters', 'ok', 'out', 'end'):
        v = sorted(x[key] for x in rs if x[key] is not None)
        if v:
            print(f'  {key:9s} median {statistics.median(v):7.0f}  p10 {v[len(v)//10]:6.0f}  p90 {v[9*len(v)//10]:6.0f}  max {v[-1]:6.0f}')
