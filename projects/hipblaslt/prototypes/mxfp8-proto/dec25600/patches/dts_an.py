"""dts_an.py RESULT.json: break down gen6 diag=ts wave records (last replay) by wave in WG, SIMD, SE, XCC, SIMD sharing."""
import json, statistics as st, collections, sys
d = json.load(open(sys.argv[1]))['dts']
for lab in d:
    raw = d[lab]['raw_last']; t0 = min(r[0] for r in raw)
    rel = lambda x: ((x - t0) % (1 << 32)) * 10
    rows = [dict(st=rel(r[0]), p0=rel(r[1]), p1=rel(r[2]), ak=rel(r[4]), hw=r[5], xcc=r[6], gw=r[7]) for r in raw]
    W = int(sys.argv[2]) if len(sys.argv) > 2 else 5
    for r in rows:
        hw = r['hw']; r['wave_slot'] = hw & 15; r['simd'] = (hw >> 4) & 3; r['cu'] = (hw >> 8) & 15; r['sh'] = (hw >> 12) & 1; r['se'] = (hw >> 13) & 7; r['w'] = r['gw'] % W
    print(lab, 'end', max(r['ak'] for r in rows))
    for key in ('w', 'simd', 'se', 'xcc'):
        g = collections.defaultdict(list)
        for r in rows: g[r[key]].append(r['p1'])
        print(' ', key, {k: (round(st.median(v)), round(min(v)), round(max(v)), len(v)) for k, v in sorted(g.items())})
    g = collections.defaultdict(list)
    for r in rows: g[(r['xcc'], r['se'], r['sh'], r['cu'], r['simd'])].append(r)
    two = [r for v in g.values() if len(v) == 2 for r in v]; one = [r for v in g.values() if len(v) == 1 for r in v]
    if two: print('  simd-shared waves', len(two), 'last MFMA p50', st.median(r['p1'] for r in two), '| alone', len(one), st.median(r['p1'] for r in one))
    print('  per-wave stream (last-first MFMA) p50', st.median(r['p1'] - r['p0'] for r in rows), 'first MFMA p50', st.median(r['p0'] for r in rows))
    hist = collections.Counter(int(r['p1'] // 1000) for r in rows); print('  last MFMA histogram (us):', dict(sorted(hist.items())))
