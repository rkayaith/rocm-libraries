"""Summarize instrument.py records (pair.py rec): per-WG start/end (100 MHz realtime -> ns) by XCC, SE, tile."""
import json, statistics as st, sys, collections
d = json.load(open(sys.argv[1]))
for label, runs in d['records'].items():
    for ri, r in enumerate(runs[-1:]):
        t0 = min(x['start'] for x in r)
        wg = collections.defaultdict(list)
        for x in r:
            wg[x['pid']].append(x)
        rows = []
        for pid, ws in wg.items():
            s = min((w['start'] - t0) % 2**32 for w in ws) * 10
            e = max(((w['end'] & 0xffffffff) - t0) % 2**32 for w in ws) * 10
            h = ws[0]['hwid']
            rows.append(dict(pid=pid, tile=ws[0]['tile'], xcc=ws[0]['xcc'] & 0xf, se=(h >> 13) & 7, cu=(h >> 8) & 15, sh=(h >> 12) & 1,
                             start=s, end=e, dur=e - s, mhz=st.median(((w['mt1'] - w['mt0']) % 2**32) / ((((w['end'] & 0xffffffff) - w['start']) % 2**32) * 10) * 1000 for w in ws), wspread=(max(((w['end'] & 0xffffffff) - t0) % 2**32 for w in ws) - min(((w['end'] & 0xffffffff) - t0) % 2**32 for w in ws)) * 10))
        ends = sorted(x['end'] for x in rows)
        print(f'== {label}: {len(rows)} WGs  start min/med/max {min(x["start"] for x in rows)}/{int(st.median(x["start"] for x in rows))}/{max(x["start"] for x in rows)} ns'
              f'  end min/med/p90/max {ends[0]}/{int(st.median(ends))}/{ends[int(0.9 * len(ends))]}/{ends[-1]}  dur med {int(st.median(x["dur"] for x in rows))}'
              f'  wave-end spread in WG med {int(st.median(x["wspread"] for x in rows))}  shader MHz min/med/max {int(min(x["mhz"] for x in rows))}/{int(st.median(x["mhz"] for x in rows))}/{int(max(x["mhz"] for x in rows))}')
        by = collections.defaultdict(list)
        for x in rows:
            by[x['xcc']].append(x)
        print('  per XCC: xcc nWG start_med end_min end_med end_max | tiles')
        for k in sorted(by):
            v = by[k]
            print(f'   {k} {len(v):3d} {int(st.median(x["start"] for x in v)):6d} {min(x["end"] for x in v):6d} {int(st.median(x["end"] for x in v)):6d} {max(x["end"] for x in v):6d} | tiles {min(x["tile"] for x in v)}..{max(x["tile"] for x in v)}')
        # pid -> xcc check
        print('  pid%8 == xcc for', sum(1 for x in rows if x['pid'] % 8 == x['xcc']), 'of', len(rows))
        # slowest/fastest 10 WGs
        rs = sorted(rows, key=lambda x: x['end'])
        print('  fastest:', [(x['tile'], x['xcc'], x['se'], x['cu'], x['end']) for x in rs[:6]])
        print('  slowest:', [(x['tile'], x['xcc'], x['se'], x['cu'], x['end']) for x in rs[-10:]])
        # tile-index trend: end by tile decile
        rt = sorted(rows, key=lambda x: x['tile'])
        print('  end median by tile block of 25:', [int(st.median(x['end'] for x in rt[i:i + 25])) for i in range(0, len(rt), 25)])
        # per SE within XCC: CUs used
        cus = collections.Counter((x['xcc'], x['se']) for x in rows)
        print('  WGs per (xcc,se):', dict(sorted(cus.items())))
