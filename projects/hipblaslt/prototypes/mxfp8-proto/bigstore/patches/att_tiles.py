"""att_tiles.py UI_DIR: per-tile timeline from ATT. For every traced wave, the issue times of its s_barrier
instructions (one per K tile) and of the first/last MFMA; prints the median over waves of: wave begin -> first
barrier, the interval between consecutive barriers (per tile index), last barrier -> last MFMA -> wave end."""
import glob, json, statistics, sys
d = sys.argv[1]
code = {r[2]: r[0] for r in json.load(open(f'{d}/code.json'))['code']}
rows = []
for f in glob.glob(f'{d}/se*_sm*_sl*_wv*.json'):
    w = json.load(open(f))['wave']
    ins = w['instructions']
    if not ins:
        continue
    bars = [i[0] for i in ins if code.get(i[4], '').startswith('s_barrier')]
    mf = [i[0] for i in ins if code.get(i[4], '').startswith('v_mfma')]
    if not mf:
        continue
    rows.append((w['begin'], bars, mf[0], mf[-1], w['end']))
nb = statistics.mode(len(r[1]) for r in rows)
rows = [r for r in rows if len(r[1]) == nb]
med = lambda xs: statistics.median(xs)
print(f'waves {len(rows)}, barriers per wave {nb}')
print('begin->bar0', round(med([r[1][0] - r[0] for r in rows])), ' begin->mfma1', round(med([r[2] - r[0] for r in rows])))
iv = [round(med([r[1][k] - r[1][k - 1] for r in rows])) for k in range(1, nb)]
print('bar interval per tile:', iv)
print('sum of intervals', sum(iv), ' lastbar->lastmfma', round(med([r[3] - r[1][-1] for r in rows])), ' lastmfma->end', round(med([r[4] - r[3] for r in rows])),
      ' total', round(med([r[4] - r[0] for r in rows])))
