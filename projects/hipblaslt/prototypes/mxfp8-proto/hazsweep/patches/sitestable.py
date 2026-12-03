#!/usr/bin/env python3
"""sitestable.py RESULTS_DIR: Markdown table of hazard sites per rule for the original finals (scan-orig.json) and the
distinct production kernels of the epic shapes (prodscan.json)."""
import json, sys
d = sys.argv[1]
R = ['m0-ldsdma', 'valu-sgpr-valu', 'valu-exec-rwlane', 'valu-mfma-src', 'valu-permlane', 'mfma-raw', 'valu-sgpr-vmem', 'valu-vgpr-readlane']
print('| Kernel | ' + ' | '.join(f'`{r}`' for r in R) + ' | total |')
print('|---|' + '---:|' * (len(R) + 1))
for r in json.load(open(f'{d}/scan-orig.json')):
    c = r['counts']; print(f"| {r['file'].split('/')[-1][:-2]} (final) | " + ' | '.join(str(c.get(k, 0)) for k in R) + f" | {r['sites']} |")
p = json.load(open(f'{d}/prodscan.json'))
for name, v in p['kernels'].items():
    shapes = [s for s, x in p['shapes'].items() if x['kernel'] == name]
    tag = 'skinny `' + '_'.join(name.split('_')[:4]) + '`' if name.startswith('gemm_') else 'MT' + name.split('_MT')[1].split('_')[0]
    mnk = lambda s: '{2}×{0}×{1}'.format(*s.split('_'))   # T_H1_H2 -> M×N×K
    sh = ', '.join(mnk(x) for x in sorted(shapes, key=lambda s: [int(x) for x in s.split('_')])[:3]) + (' …' if len(shapes) > 3 else '')
    c = v['counts']; print(f"| production {tag} ({len(shapes)} shape{'s' if len(shapes) > 1 else ''}, M×N×K: {sh}) | " + ' | '.join(str(c.get(k, 0)) for k in R) + f" | {v['sites']} |")
