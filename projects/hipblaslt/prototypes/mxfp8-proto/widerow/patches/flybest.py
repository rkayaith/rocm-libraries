#!/usr/bin/env python3
"""flybest.py JSON...: per run, the hipBLASLt-side rows and the 5 fastest FlyDSL calls (label, us, kernel name)."""
import json, sys
for f in sys.argv[1:]:
    d = json.load(open(f)); t = {k: v['median_us'] for k, v in d.get('timing', {}).items()}
    fly = sorted(((k, v) for k, v in t.items() if k.startswith(('w', 'fs', 'flydsl', 'fb'))), key=lambda x: x[1])[:5]
    print(f, {k: round(v, 3) for k, v in t.items() if not k.startswith(('w', 'fs', 'flydsl', 'fb'))},
          [(k, round(v, 3), (d['check'].get(k, {}).get('kernel_name') or 'tuned').replace('flydsl_bmm_mxfp8_mfma_', '')) for k, v in fly])
