"""tsum.py TAG...: (host or container, cwd = task root) per-variant median us, telemetry and gate of results/TAG.json."""
import json, sys, os
for tag in sys.argv[1:]:
    d = json.load(open(f'results/{tag}.json'))
    t = d.get('timing', {}); tel = d.get('telemetry', {})
    g = open(f'results/idle/{tag}-gate.txt').read().strip() if os.path.exists(f'results/idle/{tag}-gate.txt') else 'no gate file'
    sl = {k: (v['slots'], v['distinct_W_ptrs'], v['distinct_SW_ptrs'], v.get('distinct_X_ptrs')) for k, v in d.get('slot_check', {}).items()}
    print(tag, 'slots(n,W,SW,X)', sorted(set(sl.values())), '|', g.split('->')[-1].strip(), '|',
          'P', tel.get('power_w', {}).get('median'), 'W clk', tel.get('sclk_mhz', {}).get('median'), 'MHz')
    print('  ', {k: round(v['median_us'], 2) for k, v in t.items()})
    bad = [k for k, v in d.get('check', {}).items() if isinstance(v, dict) and not v.get('ok')]
    if bad: print('   CHECK FAIL', bad)
