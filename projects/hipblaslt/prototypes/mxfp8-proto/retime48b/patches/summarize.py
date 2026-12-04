# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Summarize accepted three-order paired measurements without including sacrificial slots."""
import json, statistics as st, math, sys, csv, ast, re
from pathlib import Path
W=Path(__file__).resolve().parents[1]; manifest=json.loads((W/'specs/manifest.json').read_text()); rows=[]; gate_rows=[]
partial='--partial' in sys.argv
if not partial:
    assert len(manifest)==48
    assert all(re.fullmatch('[0-9a-f]{40}',m['source_revision']) for m in manifest), 'full source commits required'
accepted={}
for log in sorted((W/'results').glob('batch-*.log'),key=lambda p:p.stat().st_mtime):
    if not log.exists():continue
    for line in log.read_text().splitlines():
        match=re.match(r'PASS (r[1-6]-[0-9_]+) attempt ([0-9]+) (\{.*\}) gate (\{.*\})$',line)
        if match:
            accepted.setdefault(match[1],[]).append((ast.literal_eval(match[3]),int(match[2]),ast.literal_eval(match[4])))
for m in manifest:
    sh=m['shape']; runs=[]
    initial=[W/f'results/r{i}-{sh}.json' for i in (1,2,3)]
    need_extra=False
    if all(p.exists() for p in initial) and all((W/f'results/idle/r{i}-{sh}-gate.json').exists() for i in (1,2,3)):
        h=[json.loads(p.read_text()) for p in initial]
        need_extra=max(abs(r['timing']['sacL']['median_us']-r['timing']['sacR']['median_us']) for r in h)>1
    count=6 if need_extra or (W/f'results/r4-{sh}.json').exists() else 3
    for i in range(1,count+1):
        p=W/f'results/r{i}-{sh}.json'; g=W/f'results/idle/r{i}-{sh}-gate.json'
        if not p.exists() or not g.exists():break
        r=json.loads(p.read_text()); gate=json.loads(g.read_text()); assert gate['pass_'],(sh,i,gate)
        assert gate['returncode']==0 and gate['checks_ok'] and gate['foreign_vram_max']==0 and gate['foreign_gfx_ns_growth']==0 and gate['flydsl_drift']<=.02,(sh,i,gate)
        argv=r['argv']; actual_num=int(argv[argv.index('--num')+1]) if '--num' in argv else 30
        if actual_num!=m.get('window_num',30) and m.get('window_method')!='window1s':
            if partial:break
            raise RuntimeError('timer sample count does not match manifest '+sh)
        if m.get('window_method')=='sustained3s' and r.get('window_method')!='sustained3s':
            if partial:break
            raise RuntimeError('sustained timer required '+sh)
        assert r['slots']==m['slots'],(sh,i,r['slots'],m['slots'])
        assert r['shape']==[m['N'],m['M'],m['K']],(sh,r['shape'])
        flylabels=['flydsl','fbest']+[f'fextra{j}' for j in range(1,len(m.get('fly_extra_candidates',[]))+1)]
        assert set(r['timing'])=={'prod','ours','sacL','sacR',*flylabels}
        actual={k:round(v['median_us'],3) for k,v in r['timing'].items()}
        matching=[attempt for times,attempt,accepted_gate in accepted.get(f'r{i}-{sh}',[]) if times==actual and accepted_gate==gate]
        assert matching,(sh,i,'no matching acceptance log')
        samples=[json.loads(line) for line in (W/f'results/idle/r{i}-{sh}-attempt{matching[-1]}.jsonl').read_text().splitlines()]
        assert len(samples)==gate['samples']
        for sample in (samples[0],samples[-1]):
            assert sample['busy']==0 and sample['vram']<400000000
        foreign={}
        for sample in samples:
            for process in sample['procs']:
                if not process['ours']:
                    assert process['vram']==0
                    foreign.setdefault(process['pid'],[]).append(process['gfx_ns'])
        assert all(max(values)==min(values) for values in foreign.values())
        if r.get('window_method')=='sustained3s':
            assert r['mode']=='ptime' and r['window_requested_s']==3 and r['measurement_tail_s']==2
            assert set(r['ptime'])==set(r['timing']) and all(len(value)==2 for value in r['ptime'].values())
        runlog=W/f'results/r{i}-{sh}-attempt{matching[-1]}.log'
        logged_times=[]
        for line in runlog.read_text().splitlines():
            try: value=ast.literal_eval(line)
            except (SyntaxError,ValueError):continue
            if isinstance(value,dict) and set(value)==set(r['timing']) and all(isinstance(v,(int,float)) for v in value.values()):logged_times.append(value)
        assert actual in logged_times,(sh,i,'raw invocation did not print accepted values')
        assert r['variants']['ours']['source_sha256']==m['assembly_sha256']
        for sac in ('sacL','sacR'):
            assert r['variants'][sac]['source_sha256']==m['assembly_sha256']
            assert r['variants'][sac]['hsaco_sha256']==r['variants']['ours']['hsaco_sha256']
        assert len(r['pass_orders'])==(2 if r.get('window_method')=='sustained3s' else 4)
        for pi,order in enumerate(r['pass_orders']):
            assert order==(r['order'] if pi%2==0 else r['order'][::-1])
            j=order.index('prod');assert 0<j<len(order)-1 and {order[j-1],order[j+1]}=={'sacL','sacR'}
        assert r['flydsl_binding']['same_X_bytes'] and r['flydsl_binding']['same_W_bytes']
        assert all(c['ok'] for c in r['check'].values())
        for k in ('prod','ours','sacL','sacR'):assert r['check'][k]['deterministic']
        for k in ('prod','ours','sacL','sacR',*flylabels):
            sc=r['slot_check'][k]; assert sc['slots']==m['slots']
            assert sc['distinct_W_ptrs']==m['slots'] and sc['distinct_X_ptrs']==m['slots'],(sh,k,sc)
        runs.append(r);gate_rows.append(dict(shape=sh,run=i,**gate))
    if len(runs)<count:
        if partial:continue
        raise RuntimeError('incomplete shape '+sh)
    ts=[{k:v['median_us'] for k,v in r['timing'].items()} for r in runs]
    med=lambda k:st.median(t[k] for t in ts)
    best=[min(t[k] for k in flylabels) for t in ts]; dd=[t['ours']-b for t,b in zip(ts,best)]
    configmap={'flydsl':m.get('fly_tuned_config','tuned (production call)'),'fbest':m['fly_best_config'],**{f'fextra{j}':c for j,c in enumerate(m.get('fly_extra_candidates',[]),1)}}
    configs=[configmap[min(flylabels,key=lambda k:t[k])] for t in ts]
    d=st.median(dd)
    tel=[r['telemetry'] for r in runs]
    row=dict(shape=sh,M=m['M'],N=m['N'],K=m['K'],slots=m['slots'],runs=count,copy_spread=[abs(t['sacL']-t['sacR']) for t in ts],copy_spread_max=max(abs(t['sacL']-t['sacR']) for t in ts),hipbmm=med('prod'),fly_tuned=med('flydsl'),
             fly_named=med('fbest'),fly_best=st.median(best),fly_best_configs=configs,ours=med('ours'),kernel=m['kernel'],
             kernel_source=m['source'],assembly=m['assembly'],assembly_sha256=m['assembly_sha256'],source_revision=m['source_revision'],
             delta=d,delta_range=[min(dd),max(dd)],old_delta=m['old_delta'],change=d-m['old_delta'],
             win='win' if d<-.05 else 'loss' if d>.05 else 'tie',
             paired_times=ts,power_w=[t['power_w']['median'] for t in tel],sclk_mhz=[t['sclk_mhz']['median'] for t in tel],
             cap_w=[t['cap_w']['median'] for t in tel],
             sac_minus_ours={k:[t[k]-t['ours'] for t in ts] for k in ('sacL','sacR')})
    windows=[3.0] if m.get('window_method')=='sustained3s' else [sum(values)*10*h['slots']/1000 for h in runs for pas in h['raw'] for values in pas.values()]
    short=m.get('short_window')
    if short:
        short=dict(short)
        originals=[json.loads(p.read_text()) for p in sorted((W/'results/short-window').glob('r[1-6]-'+sh+'.json'))]
        if originals:
            bt=[{k:v['median_us'] for k,v in h['timing'].items()} for h in originals]
            bd=[t['ours']-min(t[k] for k in t if k in ('fbest','flydsl') or k.startswith('fextra')) for t in bt]
            short.update(delta_range=[min(bd),max(bd)],copy_spread_max=max(abs(t['sacL']-t['sacR']) for t in bt),runs=len(bt))
        elif sh=='16384_6144_25600':
            recovered=json.loads((W/'specs/recover-short16384.json').read_text())
            short.update({k:recovered[k] for k in ('delta_range','copy_spread_max','runs','spread_evidence')})
        else:
            # The overwritten row's original rounded acceptance values are in the original batch log.
            bt=[]
            for line in (W/'results/short-window/batch-resume2.log').read_text().splitlines():
                match=re.match(r'PASS r[1-6]-'+sh+r' attempt [0-9]+ (\{.*\}) gate (\{.*\})$',line)
                if match:bt.append(ast.literal_eval(match[1]))
            assert len(bt)==short['runs']
            bd=[t['ours']-min(t[k] for k in t if k in ('fbest','flydsl') or k.startswith('fextra')) for t in bt]
            short.update(delta_range=[min(bd),max(bd)],copy_spread_max=max(abs(t['sacL']-t['sacR']) for t in bt),spread_evidence='rounded original acceptance log')
    intermediate=m.get('intermediate_window')
    if intermediate:
        intermediate=dict(intermediate)
        h=[json.loads(p.read_text()) for p in (W/'results/intermediate150').glob('r[1-6]-'+sh+'.json')]
        iw=[sum(values)*10*r['slots']/1000 for r in h for pas in r['raw'] for values in pas.values()]
        assert iw
        intermediate.update(window_min_s=min(iw),window_max_s=max(iw))
    row.update(window_min_s=min(windows),window_max_s=max(windows),intermediate_window=intermediate,window_num=m.get('window_num',30),window_method=m.get('window_method','samples30'),power_max=max(h['telemetry']['power_w']['max'] for h in runs),short_window=short,short_ours=short['ours'] if short else row['ours'],short_best=short['fly_best'] if short else row['fly_best'],short_delta=short['delta'] if short else row['delta'],long_minus_short=row['delta']-short['delta'] if short else 0)
    row.update(intermediate_ours=intermediate['ours'] if intermediate else None,intermediate_best=intermediate['fly_best'] if intermediate else None,intermediate_delta=intermediate['delta'] if intermediate else None,intermediate_window_min_s=intermediate['window_min_s'] if intermediate else None,intermediate_window_max_s=intermediate['window_max_s'] if intermediate else None,intermediate_method=intermediate.get('method','samples150') if intermediate else None)
    if not partial and (m['M']==25600 or m.get('sustained_required')) and (row['power_max']>=950 or short):assert row['window_method']=='sustained3s', (sh,'3-second sustained timer required')
    if not partial:assert (row['power_max']<950 and not short) or row['window_min_s']>=1,(sh,'capped shape needs >=1 second windows',row['window_min_s'])
    rows.append(row)
rows.sort(key=lambda r:(r['N'],r['M']))
(W/'results/summary.json').write_text(json.dumps(rows,indent=2)+'\n')
(W/'results/gates.json').write_text(json.dumps(gate_rows,indent=2)+'\n')
keys=['M','N','K','slots','runs','source_revision','assembly_sha256','copy_spread_max','window_method','window_num','window_min_s','window_max_s','power_max','short_ours','short_best','short_delta','long_minus_short','intermediate_method','intermediate_ours','intermediate_best','intermediate_delta','intermediate_window_min_s','intermediate_window_max_s','hipbmm','fly_tuned','fly_best','ours','kernel','kernel_source','delta','delta_range','old_delta','change','win']
with (W/'results/table.csv').open('w') as f:
    w=csv.DictWriter(f,fieldnames=keys,lineterminator='\n');w.writeheader();w.writerows({k:r[k] for k in keys} for r in rows)
geo=lambda k:math.exp(st.mean(math.log(r[k]) for r in rows)) if rows else None
agg=dict(shapes=len(rows),accepted_runs=sum(r['runs'] for r in rows),wins=sum(r['win']=='win' for r in rows),ties=sum(r['win']=='tie' for r in rows),losses=sum(r['win']=='loss' for r in rows),geomeans={k:geo(k) for k in ('hipbmm','fly_tuned','fly_best','ours')})
agg['capped_shapes']=[r['shape'] for r in rows if r['power_max']>=950 or r['short_window']]
agg['timing_classes']={'sustained3s':sum(r['window_method']=='sustained3s' for r in rows),'capped_samples':sum(r['window_method']!='sustained3s' and bool(r['power_max']>=950 or r['short_window']) for r in rows),'uncapped_samples':sum(r['window_method']!='sustained3s' and not (r['power_max']>=950 or r['short_window']) for r in rows)}
agg['methods']={method:sum(r['window_method']==method for r in rows) for method in sorted(set(r['window_method'] for r in rows))}
(W/'results/aggregate.json').write_text(json.dumps(agg,indent=2)+'\n')
def short(n):return n.replace('flydsl_bmm_mxfp8_mfma_','').replace('flydsl_mxfp8_8w_256x256x128_F8_F8_B16_','8w_').replace('flydsl_mxpsh_128x256x128_F8_F8_B16_','mxpsh_')
lines=['| M | N | K | hipbmm | FlyDSL tuned | FlyDSL best (config) | Ours (kernel) | Δ vs FlyDSL best median (range) | retime48 Δ | Change | Runs / method / window min–max s | Copy spread max | Short ours / best / Δ | Δ long − short |','|---:|---:|---:|---:|---:|---|---|---:|---:|---:|---:|---:|---:|---:|']
for r in rows:
    names=' / '.join(short(n) for n in dict.fromkeys(r['fly_best_configs']));lo,hi=r['delta_range'];kernel=f"{r['kernel_source']}/{r['kernel']}"
    lines.append(f"| {r['M']} | {r['N']} | {r['K']} | {r['hipbmm']:.3f} | {r['fly_tuned']:.3f} | {r['fly_best']:.3f} (`{names}`) | {r['ours']:.3f} (`{kernel}`) | {r['delta']:+.3f} ({lo:+.3f} to {hi:+.3f}) | {r['old_delta']:+.3f} | {r['change']:+.3f} | {r['runs']} / {r['window_method']} / {r['window_min_s']:.3f}–{r['window_max_s']:.3f} | {r['copy_spread_max']:.3f} | {r['short_ours']:.3f} / {r['short_best']:.3f} / {r['short_delta']:+.3f} | {r['long_minus_short']:+.3f} |")
(W/'results/table.md').write_text('\n'.join(lines)+'\n')
print(json.dumps(agg,indent=2))
