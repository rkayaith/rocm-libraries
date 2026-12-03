#!/usr/bin/env python3
"""valsum.py RESULTS_DIR SPEC...: validation summary per spec from chk-SPEC.json (strict probe on all slots, 20-launch
determinism, 300-launch bitwise stress, full rotation) and neg-SPEC.json (rolled weight scales must fail): for every
original kernel and its _m0/_hz fixes: pass flags, output hash, fixed == original bitwise, == production bitwise."""
import json, sys, os
d = sys.argv[1]; out = {}
for sp in sys.argv[2:]:
    c = json.load(open(f'{d}/chk-{sp}.json'))['check']; n = json.load(open(f'{d}/neg-{sp}.json'))['check']
    for k, v in c.items():
        if k in ('prod', 'flydsl') or k.startswith('f') and k[1:].isdigit() or k.endswith(('_m0', '_hz')): continue
        row = {}
        for var in [k, k + '_m0', k + '_hz']:
            if var not in c: continue
            x = c[var]
            row[var] = dict(strict=x['ok'], det20=x['deterministic'], stress=f"{x.get('stress_mismatches')}/{x.get('stress_launches')}",
                            stress_ref=x.get('stress_reference'), sha=x.get('out_sha256'), eq_prod=x.get('bitwise_equal_capture'),
                            eq_orig=x.get('out_sha256') == c[k].get('out_sha256'), neg_fails=not n.get(var, {}).get('ok', True),
                            neg_rel_l2=round(n.get(var, {}).get('rel_l2', float('nan')), 3))
        out[f'{sp}:{k}'] = row
        for var, r in row.items():
            ok = r['strict'] and r['det20'] and r['stress'].startswith('0/') and r['neg_fails'] and r['eq_orig']
            print(f"{sp:16s} {var:12s} {'PASS' if ok else 'FAIL'} strict={r['strict']} det20={r['det20']} stress={r['stress']} ({r['stress_ref']}) eq_orig={r['eq_orig']} eq_prod={r['eq_prod']} neg_fails={r['neg_fails']} ({r['neg_rel_l2']})")
json.dump(out, open(f'{d}/valsum.json', 'w'), indent=1)
