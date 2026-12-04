# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""histsum.py hist|hp RESULT.json [DATA]: summaries of hist.sh (power-history) and hp.sh (after-production) order tests per window length."""
import json, sys
kind, f = sys.argv[1], sys.argv[2]
r = json.load(open(f)); m = lambda v: sum(v) / len(v)
for num, t in r['timing_by_num'].items():
    if kind == 'hist':
        a, b = t['a@probe']['pass_median_us'], t['b@probe']['pass_median_us']
        az, au = [a[0], a[2]], [a[1], a[3]]; bu, bz = [b[0], b[2]], [b[1], b[3]]
        print(f"{f} num {num} window {t['a@probe']['window_ms']:.0f} ms: probe after zero-data window {m(az + bz):.2f} (a {[round(x, 2) for x in az]}, b {[round(x, 2) for x in bz]}); "
              f"after uniform-data window {m(au + bu):.2f} (a {[round(x, 2) for x in au]}, b {[round(x, 2) for x in bu]}); diff {m(au + bu) - m(az + bz):+.2f} us; "
              f"zero {t['a@zero']['median_us']:.2f} uniform {t['a@uniform']['median_us']:.2f}")
    else:
        d = sys.argv[3]
        a, b = t[f'a@{d}']['pass_median_us'], t[f'b@{d}']['pass_median_us']
        af, ar, bf, br = m([a[0], a[2]]), m([a[1], a[3]]), m([b[0], b[2]]), m([b[1], b[3]])
        print(f"{f} num {num} window {t[f'a@{d}']['window_ms']:.0f} ms: a after prod {af:.3f}, a after b {ar:.3f}; control b {bf:.3f} / {br:.3f}; "
              f"artifact {(af - ar) - (bf - br):+.3f} us; prod {t[f'prod@{d}']['median_us']:.2f} us, W prod {t[f'prod@{d}']['power_w']} ours {t[f'a@{d}']['power_w']}, "
              f"MHz prod {t[f'prod@{d}']['sclk_mhz']} ours {t[f'a@{d}']['sclk_mhz']}")
