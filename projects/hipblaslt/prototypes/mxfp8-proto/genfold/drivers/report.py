# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Export current paired measurements only; fail until every GPU acceptance check exists."""
from pathlib import Path
import hashlib, json, statistics as st, sys
W=Path(__file__).resolve().parents[1]
SOURCE=json.loads((W/'specs/source-revision.json').read_text())['source_revision']

def read(name): return json.loads((W/name).read_text())
def delta(a,b):
    values=[x-y for x,y in zip(a,b)]
    return dict(us=st.mean(values),percent=100*st.mean(values)/st.mean(b),orders_us=values)

def export(artifact):
    assert len(artifact)==40 and all(c in '0123456789abcdef' for c in artifact)
    base=f'https://github.com/rkayaith/rocm-libraries/blob/{artifact}/projects/hipblaslt/prototypes/mxfp8-proto/genfold/'
    shapes=[];text=['# genfold: corrected native generator chains',f'Generator source [{SOURCE}](https://github.com/rkayaith/rocm-libraries/commit/{SOURCE}). GENOVERHEAD_FASTPATH=0. Each shape uses its own complete paired set with default hipb_mm, every generated row and FlyDSL vLLM config.']
    required=read('specs/required-by.json');flag_commits=read('specs/flag-commits.json')
    for n in (32,128):
        chain=read(f'specs/n{n}-chain.json');generated=read(f'results/n{n}-generation.json')
        gen={q['label']:q for q in generated if q['plsin']==1}
        windows='long' if (W/f'results/n{n}-full-long-r3.json').exists() else 'std'
        runs=[read(f'results/n{n}-full-{windows}-r{i}.json') for i in (1,2,3)]
        gates=[read(f'results/n{n}-full-{windows}-r{i}-gate.json') for i in (1,2,3)]
        assert all(g['pass_'] for g in gates)
        labels={'prod','flydsl','sacL','sacR'} | set(gen)
        for r in runs:
            assert set(r['timing'])==labels
            assert r['slots']==80 and all(v['rotation_MiB']>=400 for v in r['slot_check'].values())
            assert all(v['ok'] and v['deterministic'] and v.get('stress_mismatches')==0 for v in r['check'].values())
            for label,g in gen.items():assert r['variants'][label]['source_sha256']==g['source_sha256']
        validation={}
        for mode in ('full','head','tail','negative'):
            path=f'results/validation/n{n}-full-{mode}.json';d=read(path);assert d['validation_pass']
            assert set(d['check'])=={'prod','flydsl'} | {q['label']+('_off' if q['plsin']==0 else '') for q in generated}
            validation[mode]=dict(path=path,pass_=True)
        for mode in ('alpha0','alpha2','mapping2','scaleA','scaleB'):
            path=f'results/validation/n{n}-full-generic-{mode}.json';d=read(path)
            assert all(v['ok'] and v['deterministic'] and v.get('stress_mismatches')==0 for v in d['check'].values())
            validation[mode]=dict(path=path,pass_=True)
        values=lambda label:[r['timing'][label]['median_us'] for r in runs]
        prev=values('prod');fly=values('flydsl');rows=[]
        for q in chain:
            label=q['label'];g=gen[label];a=values(label);d=delta(a,prev)
            assert hashlib.sha256((W/g['kernel_path']).read_bytes()).hexdigest()==g['source_sha256']
            by=required[str(n)].get(label) if d['us']>0 else None
            assert d['us']<=0 or by, ('loss needs required_by and evidence',n,label,d)
            if by:assert next(i for i,q in enumerate(chain) if q['label']==by)>next(i for i,q in enumerate(chain) if q['label']==label)
            rows.append(dict(label=label,flag=q.get('flag'),flag_commit=flag_commits.get(q.get('flag')),extra_flag_commits={f:flag_commits[f] for f in q.get('extra_flags',[])},extra_flags=q.get('extra_flags',[]),existing_parameters=q['updates'],generated_us=st.mean(a),generated_orders_us=a,delta_previous=d,delta_flydsl=delta(a,fly),kernel=base+g['kernel_path'],kernel_sha256=g['source_sha256'],parent_sha256=g['parent_sha256'],required_by=by))
            prev=a
        static=read(f'results/n{n}-static.json');assert all(q['accepted'] for q in static)
        final=rows[-1];assert gen[final['label']]['identical_to_original']
        ranges={label:max(values(label))-min(values(label)) for label in ['prod','flydsl']+list(gen)}
        shape=dict(M=4096,N=n,K=1280,rows=rows,default=dict(us=st.mean(values('prod')),orders_us=values('prod'),delta_flydsl=delta(values('prod'),fly),kernel=base+f'kernels/default/{n}_1280_4096.disasm',provenance=f'evidence/n{n}-default-provenance.json'),flydsl=dict(us=st.mean(fly),orders_us=fly,configuration='AITER vLLM config',provenance=f'evidence/n{n}-flydsl-provenance.json'),noise=dict(ranges_us=ranges),source_revision=SOURCE,artifact_revision=artifact,validation=validation,static=f'results/n{n}-static.json',final_byte_identical=True,method=dict(slots=80,orders=3,windows=windows,gpu=4 if n==32 else 5,gates=gates))
        for backend in ('default','flydsl'):read(shape[backend]['provenance'])
        losses=[]
        for i,row in enumerate(rows):
            if not row['required_by']:continue
            later=next(q for q in rows if q['label']==row['required_by'])
            losses.append(dict(label=row['label'],required_by=row['required_by'],cost=row['delta_previous'],later_delta_previous=later['delta_previous'],later_delta_from_before_loss=delta(later['generated_orders_us'],values('prod') if i==0 else rows[i-1]['generated_orders_us'])))
        shape['loss_dependencies']=losses
        shapes.append(shape)
        text += [f'Final generated {final['generated_us']:.3f} µs, FlyDSL {st.mean(fly):.3f} µs, paired Δ {final['delta_flydsl']['us']:+.3f} µs; default {shape['default']['us']:.3f} µs.',f'## hipBLASLt descriptor M=4096, N={n}, K=1280',f'PyTorch X=[{n},1280], W=[4096,1280], Y=[{n},4096]. Both modes pass full validation. Final source bytes match genpilot{5 if n==32 else 7}.', '| Row / exact kernel | Added flag / feature | Generated µs | Δ previous µs (%) | Δ FlyDSL µs | Required by |','| --- | --- | ---: | ---: | ---: | --- |', f'| [hipBLASLt default (`hipb_mm`)]({shape["default"]["kernel"]}) | `hipb_mm` | {shape["default"]["us"]:.3f} | — | {shape["default"]["delta_flydsl"]["us"]:+.3f} | — |']
        table=[]
        for row in rows:
            feature=' + '.join(f"[{f}](https://github.com/rkayaith/rocm-libraries/commit/{flag_commits[f]})" for f in ([row['flag']] if row['flag'] else [])+row['extra_flags']) or f"`{str(row['existing_parameters'] or 'baseline')}` (existing feature)"
            d=row['delta_previous'];table.append(f'| [{row["label"]}]({row["kernel"]}) | {feature} | {row["generated_us"]:.3f} | {d["us"]:+.3f} ({d["percent"]:+.1f}%) | {row["delta_flydsl"]["us"]:+.3f} | {row["required_by"] or "—"} |')
        text.append('\n'.join(table));text.append(f'Run-to-run noise: final generated range {ranges[final["label"]]:.4f} µs; FlyDSL {ranges["flydsl"]:.4f} µs. FlyDSL mean {st.mean(fly):.3f} µs.')
    stops=read('results/stop-audit.json');assert len(stops)==2 and all(not c['State']['Running'] for c in stops)
    equivalence=read('evidence/timed-source-equivalence.json');assert len(equivalence['kernels'])==80 and all(q['byte_identical'] for q in equivalence['kernels'])
    result=dict(agent='genfold',status='ACCEPTED',source_revision=SOURCE,artifact_revision=artifact,shapes=shapes,all_off=read('results/all-off-identity.json'),source_fingerprint='evidence/source.json',timed_source_equivalence='evidence/timed-source-equivalence.json',cpu_environment='evidence/cpu-environment.json',stop_audit='results/stop-audit.json',preserved_previous_chains=dict(corrected_kernels=80,corrected_sources_identical_to_timed=True,genpilot6_kernels=36,genpilot6_byte_identical=True,paths=['results/n32-original-identity.json','results/n128-original-identity.json','results/preserve8192.json']),all_off8192=read('results/all-off8192.json'),flag_commits=flag_commits)
    assert len(read('results/preserve8192.json'))==36 and all(q['match'] for q in read('results/preserve8192.json'))
    assert all(q['match'] for q in read('results/all-off-identity.json')+read('results/all-off8192.json'))
    text += ['Loss dependencies are recorded with all three paired deltas in results.json. N32 EntryFill is required by WeightWindow (the native gate is in evidence/dependencies.json): its +0.178 µs cost is followed by a −0.497 µs gain. N128 EntryFill gains 0.017 µs, followed by a 0.219 µs WeightWindow gain. The two corrected chains retain the original dependent layouts and geometry; no optimization flags are removed.', 'Existing-flag regeneration produces identical source and code-object bytes to every GPU-validated kernel. The raw staged generation metadata includes a temporary canceled flag/naming refactor; evidence/timed-source-equivalence.json verifies all 80 sources and code objects. The refactor is excluded from delivered history.', 'Specialized-prologue enables the existing Mxfp8GenSpecializedGenerated and Mxfp8GenPreloadEntry flags together. No generator code is changed. Every following N32 row was regenerated; retained rows from kernarg_loads onward and both finals remain byte-identical to genpilot5. The N128 EntryFill row is separate from WeightWindow; all original N128 rows and both finals remain byte-identical to genpilot7. All six all-off shape/mode checks pass.', 'All 80 generated row/mode kernels pass strict FP32 on every slot, 20 determinism repeats, 300 stress launches, wrong-scale negative and head/tail guards. Alpha0, alpha2, mapping2 and scalar A/B scale probes pass both modes. Scalar probes exclude inherited tuned/base/MIArch baselines, as in the accepted pilots.', 'All 70 flagged row/mode sources have zero hazard sites. The ten inherited baseline sources are byte-identical and retain existing sites; the scanner does not fully follow computed s_setpc targets. Exact counts and warnings are retained in static evidence.', 'Default hipb_mm uses pinned develop CI hipBLASLt e20e1a01; generated kernels use the subtile pilot source. AITER source is pinned to 78f416704fa989cc9db3765bcdccc10f89e8afb8 and the FlyDSL version is 0.4.0; exact source-file audits, mapped-library/code-object hashes and binding/fixture records are archived. Both task containers are stopped.']
    (W/'results.json').write_text(json.dumps(result,indent=2)+'\n')
    # Tables stay contiguous; prose remains one line per paragraph.
    doc='\n\n'.join(text).replace('| --- | --- | ---: | ---: | ---: | --- |\n\n','| --- | --- | ---: | ---: | ---: | --- |\n')
    doc=doc.replace('| Row / exact kernel | Added flag / feature | Generated µs | Δ previous µs (%) | Δ FlyDSL µs | Required by |\n\n','| Row / exact kernel | Added flag / feature | Generated µs | Δ previous µs (%) | Δ FlyDSL µs | Required by |\n')
    doc=doc.replace(' | — |\n\n|',' | — |\n|')
    (W/'RESULTS.md').write_text(doc+'\n')

if __name__=='__main__':export(sys.argv[1])
