# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Summarize accepted three-order paired measurements without including sacrificial slots."""
import json, statistics as st, math, sys, csv, ast, re
from pathlib import Path
W=Path(__file__).resolve().parents[1]; manifest=json.loads((W/'specs/manifest.json').read_text()); rows=[]; gate_rows=[]
partial='--partial' in sys.argv
accepted={}
accepted_attempts={}
for log in (W/'results/batch-final.log',W/'results/batch-resume.log'):
    if not log.exists():continue
    for line in log.read_text().splitlines():
        match=re.match(r'PASS (r[123]-[0-9_]+) attempt ([0-9]+) (\{.*\}) gate ',line)
        if match:
            accepted[match[1]]=ast.literal_eval(match[3]); accepted_attempts[match[1]]=int(match[2])
for m in manifest:
    sh=m['shape']; runs=[]
    for i in (1,2,3):
        p=W/f'results/r{i}-{sh}.json'; g=W/f'results/idle/r{i}-{sh}-gate.json'
        if not p.exists() or not g.exists():break
        r=json.loads(p.read_text()); gate=json.loads(g.read_text()); assert gate['pass_'],(sh,i,gate)
        assert r['slots']==m['slots'],(sh,i,r['slots'],m['slots'])
        assert r['shape']==[m['N'],m['M'],m['K']],(sh,r['shape'])
        assert set(r['timing'])=={'prod','ours','fbest','flydsl','sacL','sacR'}
        assert accepted.get(f'r{i}-{sh}')=={k:round(v['median_us'],3) for k,v in r['timing'].items()},(sh,i,'no matching acceptance log')
        runlog=W/f'results/r{i}-{sh}-attempt{accepted_attempts[f"r{i}-{sh}"]}.log'
        logged_times=[]
        for line in runlog.read_text().splitlines():
            try: value=ast.literal_eval(line)
            except (SyntaxError,ValueError):continue
            if isinstance(value,dict) and set(value)==set(r['timing']) and all(isinstance(v,(int,float)) for v in value.values()):logged_times.append(value)
        assert accepted[f'r{i}-{sh}'] in logged_times,(sh,i,'raw invocation did not print accepted values')
        assert r['variants']['ours']['source_sha256']==m['assembly_sha256']
        for sac in ('sacL','sacR'):
            assert r['variants'][sac]['source_sha256']==m['assembly_sha256']
            assert r['variants'][sac]['hsaco_sha256']==r['variants']['ours']['hsaco_sha256']
        for order in r['pass_orders']:
            j=order.index('prod'); assert j+1==len(order) or order[j+1].startswith('sac')
        assert r['flydsl_binding']['same_X_bytes'] and r['flydsl_binding']['same_W_bytes']
        assert all(c['ok'] for c in r['check'].values())
        for k in ('prod','ours','sacL','sacR'):assert r['check'][k]['deterministic']
        for k in ('prod','ours','sacL','sacR','flydsl','fbest'):
            sc=r['slot_check'][k]; assert sc['slots']==m['slots']
            assert sc['distinct_W_ptrs']==m['slots'] and sc['distinct_X_ptrs']==m['slots'],(sh,k,sc)
        runs.append(r);gate_rows.append(dict(shape=sh,run=i,**gate))
    if len(runs)<3:
        if partial:continue
        raise RuntimeError('incomplete shape '+sh)
    ts=[{k:v['median_us'] for k,v in r['timing'].items()} for r in runs]
    med=lambda k:st.median(t[k] for t in ts)
    best=[min(t['flydsl'],t['fbest']) for t in ts]; dd=[t['ours']-b for t,b in zip(ts,best)]
    configs=[m['fly_best_config'] if t['fbest']<t['flydsl'] else 'tuned (production call)' for t in ts]
    d=st.median(dd)
    tel=[r['telemetry'] for r in runs]
    row=dict(shape=sh,M=m['M'],N=m['N'],K=m['K'],slots=m['slots'],runs=3,hipbmm=med('prod'),fly_tuned=med('flydsl'),
             fly_named=med('fbest'),fly_best=st.median(best),fly_best_configs=configs,ours=med('ours'),kernel=m['kernel'],
             kernel_source=m['source'],assembly=m['assembly'],assembly_sha256=m['assembly_sha256'],source_revision=m['source_revision'],
             delta=d,delta_range=[min(dd),max(dd)],old_delta=m['old_delta'],change=d-m['old_delta'],
             win='win' if d<-.05 else 'loss' if d>.05 else 'tie',
             paired_times=ts,power_w=[t['power_w']['median'] for t in tel],sclk_mhz=[t['sclk_mhz']['median'] for t in tel],
             cap_w=[t['cap_w']['median'] for t in tel],
             sac_minus_ours={k:[t[k]-t['ours'] for t in ts] for k in ('sacL','sacR')})
    rows.append(row)
rows.sort(key=lambda r:(r['N'],r['M']))
(W/'results/summary.json').write_text(json.dumps(rows,indent=2)+'\n')
(W/'results/gates.json').write_text(json.dumps(gate_rows,indent=2)+'\n')
keys=['M','N','K','slots','hipbmm','fly_tuned','fly_best','ours','kernel','kernel_source','delta','delta_range','old_delta','change','win']
with (W/'results/table.csv').open('w') as f:
    w=csv.DictWriter(f,fieldnames=keys,lineterminator='\n');w.writeheader();w.writerows({k:r[k] for k in keys} for r in rows)
geo=lambda k:math.exp(st.mean(math.log(r[k]) for r in rows)) if rows else None
agg=dict(shapes=len(rows),accepted_runs=sum(r['runs'] for r in rows),wins=sum(r['win']=='win' for r in rows),ties=sum(r['win']=='tie' for r in rows),losses=sum(r['win']=='loss' for r in rows),geomeans={k:geo(k) for k in ('hipbmm','fly_tuned','fly_best','ours')})
(W/'results/aggregate.json').write_text(json.dumps(agg,indent=2)+'\n')
def short(n):return n.replace('flydsl_bmm_mxfp8_mfma_','').replace('flydsl_mxfp8_8w_256x256x128_F8_F8_B16_','8w_').replace('flydsl_mxpsh_128x256x128_F8_F8_B16_','mxpsh_')
lines=['| M | N | K | hipbmm | FlyDSL tuned | FlyDSL best (config) | Ours (kernel) | Δ vs FlyDSL best median (range) | Old coverage Δ | Change |','|---:|---:|---:|---:|---:|---|---|---:|---:|---:|']
for r in rows:
    names=' / '.join(short(n) for n in dict.fromkeys(r['fly_best_configs']));lo,hi=r['delta_range'];kernel=f"{r['kernel_source']}/{r['kernel']}"
    lines.append(f"| {r['M']} | {r['N']} | {r['K']} | {r['hipbmm']:.3f} | {r['fly_tuned']:.3f} | {r['fly_best']:.3f} (`{names}`) | {r['ours']:.3f} (`{kernel}`) | {r['delta']:+.3f} ({lo:+.3f} to {hi:+.3f}) | {r['old_delta']:+.3f} | {r['change']:+.3f} |")
(W/'results/table.md').write_text('\n'.join(lines)+'\n')
print(json.dumps(agg,indent=2))
