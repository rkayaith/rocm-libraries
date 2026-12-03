#!/usr/bin/env python3
"""sm.py RESULT.json ... : per-run table of median µs per label (sorted) and Δ vs a reference label (env REF, default flydsl best)"""
import json, sys, os
for f in sys.argv[1:]:
    r = json.load(open(f)); tm = r['timing']
    med = {k: v['median_us'] for k, v in tm.items()}
    fl = {k: v for k, v in med.items() if k == 'flydsl' or k.startswith('fs')}
    fb = min(fl, key=fl.get) if fl else None
    ref = os.environ.get('REF', fb)
    tel = r.get('telemetry', {})
    print(f"== {os.path.basename(f)}  order={r.get('pass_orders', [[]])[0][:3]}...  power={tel.get('power_w', {}).get('median') if tel.get('power_w') else None} sclk={tel.get('sclk_mhz', {}).get('median') if tel.get('sclk_mhz') else None}  flybest={fb} {fl.get(fb, 0):.3f}")
    for k, v in sorted(med.items(), key=lambda x: x[1]):
        print(f"  {k:10s} {v:7.3f}  {v - med[ref]:+.3f}")
