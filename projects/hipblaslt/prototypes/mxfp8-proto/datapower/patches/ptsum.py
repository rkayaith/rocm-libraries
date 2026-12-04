# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""ptsum.py LOG... : mean over the forward/reverse ptime windows per variant: us, W, MHz, mJ per call, kcycles per call."""
import sys, json, collections
for f in sys.argv[1:]:
    d = collections.defaultdict(list)
    for l in open(f, errors='replace'):
        if l.startswith('PTIME '):
            _, p, n, j = l.split(' ', 3); d[n].append(json.loads(j))
    for n, v in d.items():
        a = lambda k: sum(x[k] for x in v) / len(v)
        print(f"{n:30s} us {a('us'):8.2f}  W {a('power_w'):6.0f}  MHz {a('sclk_mhz'):6.0f}  mJ {a('energy_mj_per_call'):8.4f}  kcyc {sum(x['us'] * x['sclk_mhz'] for x in v) / len(v) / 1000:8.1f}")
