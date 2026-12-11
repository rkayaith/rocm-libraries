"""Add source-linked SingleBuffer comparison and measured hand difference costs."""
from pathlib import Path
import json,statistics as st,shutil,hashlib
W=Path(__file__).resolve().parents[1];A=W/'checkout/projects/hipblaslt/prototypes/mxopt/m1152-n512-k5120';H='hand-pipeline_final_compact_old_schedule'
def read(path):return json.loads((W/path).read_text())
def orders(tag):return [read(f'results/{tag}-std-r{i}.json') for i in (1,2,3)]
def paired(tag,label,reference=H):
 ds=orders(tag);values=[d['timing'][label]['median_us'] for d in ds];gaps=[a-d['timing'][reference]['median_us'] for a,d in zip(values,ds)]
 return dict(label=label,median_us=st.median(values),paired_delta_us=st.median(gaps),per_order_us=values,per_order_paired_delta_us=gaps,paired_spread_us=max(gaps)-min(gaps),measurement=tag)
base='https://github.com/rkayaith/rocm-libraries/blob/{TAG}/projects/hipblaslt/prototypes/mxopt/m1152-n512-k5120/'
costs=[]
for tag,labels in [('round2-trim',['probe-lr-address','probe-sb-address','probe-residual-address','probe-remaining-span','probe-scale-spacing','probe-accumulator-clear','probe-scalar-epilogue','probe-original-combined','probe-register-allocation']),('round2-preload-cost',['probe-preload-guard','probe-late-output-addresses','probe-final-spacing-combined'])]:
 for label in labels:
  q=paired(tag,label);p=W/'hand'/f'{label}.s';q.update(kernel=base+'kernels/hand/'+p.name,kernel_sha256=hashlib.sha256(p.read_bytes()).hexdigest());costs.append(q)
mechanisms={'probe-lr-address':'80 value-preserving native LR base additions, four per K tile; removed from the final generated loop.','probe-sb-address':'20 value-preserving per-tile SB base additions; final uses one fixed panel base and immediates.','probe-residual-address':'Eight additions at the old stage5 immediate boundary; final fixed frames eliminate these.','probe-remaining-span':'17 dependent SRD remaining-span updates after weight refills; final retains the proven full-panel span.','probe-scale-spacing':'40 three-cycle scale extraction/selection SNops, with the original instruction placement; final omits proven-covered waits.','probe-accumulator-clear':'12 additional zero accumulator writes before the original hand initialization; retained native duplicate initialization cost.','probe-scalar-epilogue':'Replace 12 packed alpha/add instructions with 24 scalar instructions; final uses packed arithmetic.','probe-original-combined':'LR/SB address additions, span updates and scale spacing together; interaction cost measured directly.','probe-register-allocation':'Increase only declared VGPR allocation from212 to252; no positive cost established.','probe-preload-guard':'Six value-preserving exact-shape compare/branch pairs and optional argument load/OR checks before activation/scale prefetch; retained guard placement cost.','probe-late-output-addresses':'Move26 hand output-address/SRD instructions from under the final MFMA to immediately before output LDS writes; isolates scheduling, with no instruction-count change.','probe-final-spacing-combined':'Pre-prefetch guards and late output-address setup together; no additive latency assumption.'}
for q in costs:q['mechanism']=mechanisms[q['label']]
sb={name:paired('final-complete',name,'gen-setup') for name in ['sb-custom','sb-fused']};sb.update(decision='Keep MultipleBuffer and custom-store-epilogue: native SingleBuffer PLSIN1 fused store is slower at the final paired comparison.',requested_modes_validated=dict(sb_custom=[0],sb_fused=[0,1]),initial_comparison={name:paired('round2-sb',name,'mb-final') for name in ['sb-custom','sb-fused'] if name in orders('round2-sb')[0]['timing']})
# Preserve every timed diagnostic source, its manifest and the exact records.
used=set()
for p in (W/'results').glob('round2*-std-r*.json'):
 if '-gate' in p.name:continue
 d=json.loads(p.read_text())
 for arg in d.get('argv',[]):
  if isinstance(arg,str) and '=' in arg:
   fields=arg.split('=',1)[1].split(':')
   if len(fields)>1 and fields[1].startswith('/workspace/') and fields[1].endswith('.s'):used.add(fields[1].removeprefix('/workspace/'))
for rel in used:
 src=W/rel
 if src.exists():
  dst=A/'drivers'/rel;dst.parent.mkdir(parents=True,exist_ok=True);shutil.copyfile(src,dst)
for p in (W/'results').glob('round2*'):
 if p.suffix=='.json':shutil.copyfile(p,A/'drivers/measurements'/p.name)
for p in (W/'results/validation').glob('round2*.json'):shutil.copyfile(p,A/'drivers/validation'/p.name)
for p in (W/'specs').glob('round2*.json'):shutil.copyfile(p,A/'drivers/specs'/p.name)
for name in ['hand_costs.py','hand_lastdiff.py','compare_manifest.py','full_config.py','prepare_prefixes.py','round2_report.py']:
 shutil.copyfile(W/'drivers'/name,A/'drivers/drivers'/name)
for q in read('evidence/round2-final-sb/generated-chain.json'):
 if q['name']=='sb-custom' and q['requested_plsin']==1:continue
 src=W/q['kernel'];dst=A/'kernels/diagnostic'/src.name;dst.parent.mkdir(exist_ok=True);shutil.copyfile(src,dst)
 sb.setdefault('kernels',[]).append(dict(name=q['name'],requested_plsin=q['requested_plsin'],kernel=base+'kernels/diagnostic/'+src.name,sha256=q['sha256']))
for p in [W/'results.json',A/'results.json']:
 d=json.loads(p.read_text());d['shapes'][0].update(single_buffer_comparison=sb,measured_hand_difference_costs=costs)
 d['shapes'][0]['difference_cost_limit']='Value-preserving hand probes measure individual mechanisms and their combined placement. They are not an additive hardware latency model or an exact recreation of every generated schedule; no claim of numerical parity is made when the final gap exceeds0.020us.'
 d['validation'].update(diagnostic_hand_costs=dict(strict_fp32_every_slot=True,slots=49,determinism_repeats=20,stress_launches=300,wrong_scale_negative=True,head_tail_guards=True,paired_orders=3),rejected_orders=[dict(set='final-complete',order=2,reason='Default comparator had a2.6806% run-to-run spread with stable controls and low within-run variance; repeated complete paired order 2.'),dict(set='round2-trim',order=3,reason='Default comparator exceeded2% drift; repeated complete paired order3.'),dict(set='round2-trim',order=2,reason='Default comparator exceeded2% drift after repetition; repeated complete paired order2.'),dict(set='round2-preload-cost',order=2,reason='Default comparator exceeded2% drift; repeated complete paired order 2.')])
 p.write_text(json.dumps(d,indent=2)+'\n')
lines=['','Final SingleBuffer comparison (same complete three-order set):','','| Configuration | Median us | Paired vs MultipleBuffer custom us |','| --- | ---: | ---: |']
for name in ['sb-custom','sb-fused']:q=sb[name];lines.append(f'| {name} | {q["median_us"]:.6f} | {q["paired_delta_us"]:+.6f} |')
lines+=['',sb['decision']+' SingleBuffer custom is measured only with requested PLSIN0; its requested PLSIN1 custom path emits duplicated direct-store labels inside native fused bodies and is excluded. Native SingleBuffer fused store fully validates in both requested modes. The production chain remains MultipleBuffer, which clears both PLSIN requests.','','Measured per-difference costs on the unchanged hand kernel:','','| Value-preserving hand probe | Paired cost us | Paired spread us |','| --- | ---: | ---: |']
for q in costs:lines.append(f'| [{q["label"]}]({q["kernel"]}) | {q["paired_delta_us"]:+.6f} | {q["paired_spread_us"]:.6f} |')
lines+=['','The address, SRD-span, scale-wait and scalar-epilogue costs were measured separately and in a combined probe before being removed from the generator. Costs smaller than their paired spread establish no independent timing effect; this applies to the small SB/span/accumulator/scalar-epilogue probes. The combined probe was measured directly. The retained guard probe places the argument loads/checks before activation prefetch, matching the placement that exposes their latency in the generated kernel; placing them after initial activation loads hides the delay and establishes no positive cost. The output-address probe moves the same 26 instructions without changing values or instruction count. The retained guard/spacing combined probe is measured directly. These costs are not summed to predict the final gap. The generated path also saves 30 static instructions overall, so this is a measured instruction-placement explanation with explicit limits, not a numerical parity claim.','', 'The first complete order 2 was rejected because only the default comparator formed a slower stable timing band: 18.829/19.336/18.919 us, with within-order spreads below 0.3%. Aggregate loaded SCLK medians were 2393 MHz in all three orders, package power peaked below 1000 W against a 1400 W cap, and MCLK was 1900 MHz. These samples do not establish a causal clock or power explanation. The entire paired order 2 was repeated under the original timer and activity gate.']
for p in [W/'RESULTS.md',A/'RESULTS.md']:p.write_text(p.read_text()+'\n'.join(lines)+'\n')
print('ROUND2 COSTS',[(q['label'],q['paired_delta_us']) for q in costs])
