# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Record additional PLSIN1 investigations in the invretime family schema."""
from pathlib import Path
import json,sys,statistics as st,hashlib
w=Path(__file__).resolve().parents[1];read=lambda p:json.loads(p.read_text());base=f'https://github.com/rkayaith/rocm-libraries/blob/{sys.argv[1]}/projects/hipblaslt/prototypes/mxfp8-proto/plsin/'
r=read(w/'specs/extra-manifest.json')[0];ds=[];files=[]
for i in range(1,7):
 p=w/f'results/{r["id"]}-long-r{i}.json'
 if not p.exists():continue
 assert read(p.with_name(p.stem+'-gate.json'))['pass_'];ds.append(read(p));files.append(str(p.relative_to(w)))
assert len(ds)>=3
copies=max(abs(d['timing']['sacL']['median_us']-d['timing']['sacR']['median_us']) for d in ds);assert len(ds)==(6 if copies>1 else 3)
for mode in ['head','tail','negative']:assert read(w/f'results/validation/{r["id"]}-{mode}.json')['validation_pass']
lineage=read(w/'specs/extra-lineage.json');families=[]
for group,names in [('Output cache policy',['output_nt','output_sc1','output_sc1nt']),('MFMA wave priority',['mfma_priority1','mfma_priority2']),('Final K tile LDS barriers',['nll_barriers'])]:
 variants=[]
 for n in names:
  rec=next(x for x in lineage if x['label']==n);p=w/rec['output'];assert hashlib.sha256(p.read_bytes()).hexdigest()==rec['output_sha256'];dv=[d['timing'][n]['median_us']-d['timing']['k_loop_unroll4']['median_us'] for d in ds]
  variants.append(dict(variant=n,control='k_loop_unroll4',median_us=st.median(d['timing'][n]['median_us'] for d in ds),control_median_us=st.median(d['timing']['k_loop_unroll4']['median_us'] for d in ds),paired_delta_us=st.median(dv),paired_delta_min_us=min(dv),paired_delta_max_us=max(dv),noise_us=max(dv)-min(dv),kernel_link=base+rec['output'],control_link=base+rec['parent'],provenance=rec))
 families.append(dict(group=group,tried='PLSIN1 final-parent candidates; fixed hipBLASLt M=25600 N=8192 K=6144',M=25600,N=8192,K=6144,pairs=[[v['variant'],v['control']] for v in variants],variants=variants,variant_count=len(variants),best=min(variants,key=lambda v:v['paired_delta_us'])))
result=dict(status='DONE',families=families,accepted_orders=len(ds),sacrificial_spread_us=copies,window_method='3s sustained, last2s',run_files=files)
(w/'extra-results.json').write_text(json.dumps(result,indent=2)+'\n');main=read(w/'results.json');main['families']=families;main['extra_investigation']=result;(w/'results.json').write_text(json.dumps(main,indent=2)+'\n')
ls=['','## Further PLSIN1 investigations','','All candidates use the PLSIN1 k-loop-unroll4 parent, the same rotating buffers and FlyDSL vLLM comparator. Each passes strict, deterministic, stress, wrong-scale, head/tail-guard and hazard checks. Values come from one additional paired run set. These are separate candidate comparisons; they are not adjacent steps of the main chain.','','| Technique | Candidate | µs | Paired Δ vs PLSIN1 k-loop-unroll4 µs | Paired noise µs |','|---|---|---:|---:|---:|']
for family in families:
 for v in family['variants']:ls.append(f'| {family["group"]} | [{v["variant"]}]({v["kernel_link"]}) | {v["median_us"]:.3f} | {v["paired_delta_us"]:+.3f} | {v["noise_us"]:.3f} |')
with (w/'RESULTS.md').open('a') as f:f.write('\n'.join(ls)+'\n')
print('EXTRA_SUMMARIZED',[(f['group'],f['best']['paired_delta_us']) for f in families])
