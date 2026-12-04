# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Per-row historical and sustained paired deltas; refuse ungated evidence."""
import json,statistics as st
from pathlib import Path
W=Path(__file__).resolve().parents[1];jobs=json.loads((W/'specs/manifest.json').read_text());summary=[];pending=[]
names={
 'big8k':dict(c1='Hand-written base',c2='tail-overlap',c3='prefetch-across-persistent',c4='output-store-hint (sc1)'),
 'bigstore':dict(c4='Prior big8k final',c5='k-order-snake',c6='burst-store-writeback',cov='Coverage final',snk='k-order-snake',snkp='burst-store-writeback / plain stores',s1='output-store-hint (sc1)'),
 'bigload':dict(c6='Prior bigstore final',b1='short-store-rounds + pipelined-output-conversion',b2='shared-token-scales',b3='vgpr-half-accumulators',base='Prior emitter final',new='Epilogue steps',l_sbl='Without shared-token-scales',l_qrb='8 KB store rounds, no shared scales / VGPR half accumulators',l_lgp='Without precise lgkmcnt',l_cvp='Unbatched conversion, no vgpr-half-accumulators'),
 'big16k':dict(tw8='tuned-kernels',c1='Hand-written base',c2='whole-line-output-store',c3='instruction-cache-fit',c4='output-store-hint (nt)',c5='tail-overlap',c6='prefetch-across-persistent',c7='weight-sharing-xcd-map',c8='epilogue-overlap',c9='store-spread',c10='last-tile-quarters'),
 'm1152big':dict(c8_m0='balanced-tile-m1152',c8_m2='whole-row-activation-copies',c8_q='operand-sharing-2x2',c16_m2='144 × 256 base',c16_n3p='prefetch-across-persistent',c16_q1='operand-sharing-2x2',c16_q='late-second-barrier',lo_xcd='Without weight-sharing-xcd-map',lo_s2='Two LDS stages',lo_sto='Without whole-line-output-store',lo_r3='Without late-second-barrier',lo_late='Without late-second-barrier',lo_2x2='144 × 256 tile'),
 'midgap':dict(b0='Coverage base',b0pw='nontemporal-weights removed',c1='output-store-hint (nt)',c2='grouped-activation-prefetch',e7='load-spread',f1='tail-overlap',k3='AIHPBLAS-5999-compact-scales',r2a='wide-row-activation-copies',r2g='weight-refill-spread',lo5_w='nt weights restored',lo5_nt='Plain output stores',lo5_sp0='No copy/weight spread',lo5_tl='Without tail-overlap',lo5_cs='Expanded scales',lo3_bp='Without grouped-activation-prefetch'),
 'm1792n512':{'c1-hw':'Hand-written base','c2-pla':'nontemporal-weights removed','c3-xcd':'weight-sharing-xcd-map','c4-lrp':'lds-read-prefetch','c5-sp':'scale-preload','c6-wl':'whole-line-output-store','c7-ls':'load-spread','c8-nt':'output-store-hint','c9-et':'epilogue-trim','c10-asr':'aligned-scale-reads'},
 'm4096mid':dict(n1='Hand-written base',n2='all-cu-tile',n3='entry-fill',n4='output-store-hint',n5='prefetch-lookahead',n6='tail-overlap',e8nt='Coverage emitter',m2='FlyDSL tile base',m3='weight-sharing-xcd-map',m4='output-store-hint',m5='prefetch-lookahead',m6='nontemporal-weights removed',m7='tail-overlap',lo_map='Without weight-sharing-xcd-map',lo_kpl='Without kernarg-preload-loads',lo_tail='Without tail-overlap',lo_st='Plain output stores',lo_d='Previous prefetch-lookahead',lo_ef='Without entry-fill',lo_wnt='nt weights restored'),
 'n2048b':dict(base='tuned-kernels',A1w8='xcd-grouping',A2r22='scale-load order',A3r33='lds-ring',A4r33l='lean-epilogue',Pdtv='preshuffle-to-registers',Psp='load-spread',Pspl='lean-epilogue',Px4='wide-output-store',tuned='tuned-kernels',x4='Prior wide-output-store final',d='direct-epilogue-entry',ds='whole-line-output-store',e2t='prefetch-lookahead',e2d='scale-preload',e3='lds-ring',e3ws='specialized-prologue'),
 'rotgap':dict(g0='Previous final',g1='grouped-activation-prefetch',h2='prefetch-lookahead retuned',b0='Previous final',b2='grouped-activation-prefetch',c7='copy-issue-order'),
 'widerow':dict(q16='Previous m1152big final',p16='Wide-row copies, one pair region',p16s='wide-row-activation-copies (column staggered)',h2='Previous rotgap final',h2c='AIHPBLAS-5999-compact-scales',c7='Previous rotgap final',w1='wide-row-activation-copies',w1f='copy-issue-order',w1fc='AIHPBLAS-5999-compact-scales',lo1='Without wide-row-activation-copies',lo2='Without copy-issue-order',a0='Previous coverage final',ax1='output-store-hint',ax2='tail-overlap',ax3='AIHPBLAS-5999-compact-scales',ax4='wide-row-activation-copies + weight-refill-spread',b0='Previous coverage final',bx1='output-store-hint',bx2='tail-overlap',bx3='AIHPBLAS-5999-compact-scales',bx4='wide-row-activation-copies',bx5='weight-refill-spread',bx6='prefetch-lookahead',la_nt='Plain weight-load ablation',la_tl='Without tail-overlap',la_cs='Expanded-scale ablation',lb_nt='Plain weight-load ablation',lb_tl='Without tail-overlap',lb_cs='Expanded-scale ablation'),
 'xcdbal':dict(new='Prior bigload final',x256='prefetch-across-persistent (uneven split)',pd256='dynamic-tile-queues (pipelined)',big16k='Prior big16k final',st='Later emitter epilogue steps',dyn='dynamic-tile-queues'),
 'ntstores':{'final':'Prior specialized-prologue final','d-alt':'output-store-hint (nt)'},
 'nt2048':dict(ours='Previous widerow final',nt='output-store-hint (nt)',sc1='output-store-hint (sc1)')}
def ref_for(j,label,prev):
 src=j['src'];id=j['id'];vs=[v['label'] for v in j['variants']]
 if src=='big16k' and label=='c1':return 'prod'
 if src=='midgap' and label=='m1':return 'r2g'
 if src=='m1152big' and label.startswith('lo_'):return 'c8_q' if j['N']==8192 else 'c16_q'
 if src=='bigload' and label.startswith('l_'):return 'b3'
 if src=='m4096mid' and label.startswith('lo_'):return 'n6' if j['N']==512 else 'm7'
 if src=='midgap' and label.startswith('lo5_'):return 'r2g'
 if src=='midgap' and label=='lo3_bp':return 'k3'
 if src=='widerow':
  if label in ('lo1','lo2'):return 'w1fc'
  if label.startswith('la_'):return 'ax4'
  if label.startswith('lb_'):return 'bx6'
  if label in ('p16','p16s'):return 'q16'
 if src=='xcdbal' and label=='pd256':return 'x256'
 if src=='nt2048' and label in ('nt','sc1'):return 'ours'
 if id=='n2048b-original-chain':return dict(base='prod',A1w8='prod',A2r22='A1w8',A3r33='A2r22',A4r33l='A3r33',Pdtv='base',Psp='Pdtv',Pspl='Psp',Px4='Pspl')[label]
 return prev
fmt=lambda v:'—' if v is None else f'{v:+.3f}'
text='''# chaincap-b: capped case-study chains with sustained windows

HipBLASLt descriptor dimensions are M = weight rows (H2), N = activation rows/tokens (T), K = reduction length (H1). PyTorch computes Y[N,M] = X[N,K] @ W[M,K].T. Machine cv350-tnndh2-b04-2.tnn.dcgpu, MI350X gfx950, physical GPUs 4 / PCI 0000:88:00.0, 5 / PCI 0000:98:00.0 and 6 / PCI 0000:e8:00.0, each container logical GPU 0, unchanged 1000 W cap. GPU 7 was unused for compute.

Every reported invocation uses the historical probe bytes and launch specifications, the original binding plus full rotation when activations were shared, sacrificial copies flanking production in both pass directions, three variant orders, and three-second sustained replay per variant/pass with only the last two thirds used. Owned assembly starts from exact historical bytes; mandatory gfx950 hazard fixes are applied where the coordinator ledger has sites. Each Δ is within a paired invocation. Tables report medians over three accepted orders and ranges of those paired Δs. Old Δs are computed only when both historical rows are eligible under the hazard rule. Cross-GPU changes are descriptive, and are not isolated causal estimates of the timer correction. Assembly rows are prototypes, not library timings.

Root free space is checked before every invocation (pause below 100 GiB). Captures and original assembly are read through the read-only /prototypes mount. Mandatory fixed assembly, scripts, manifests, small build artifacts, isolated compiler caches and measurement outputs are written only in this task. The first attempt to duplicate capture archives was abandoned before any timing result was accepted; only this task's duplicate directory was removed. The coordinator's disk pause was obeyed and the task resumed after clearance.

'''
eligibility=json.loads((W/'specs/eligibility.json').read_text())
text+='## Power eligibility and coverage\n\nAll 22 selected shapes have logged board-power peaks of at least 950 W; no assigned shape is skipped. The emitter sweep accounts for shapes beyond the individually named chains. Eligibility is based on logged peaks, so M=4096 N=512 K=1280 remains eligible even though its sustained median power can be below the cap. [eligibility.json](specs/eligibility.json) records the exact historical files. [binding-audit.json](specs/binding-audit.json) records the historical pointer counts and selected shared/full bindings.\n\n'
text+='| M | N | K | Logged peak W |\n|---:|---:|---:|---:|\n'
for e in eligibility:text+=f'| {e["M"]} | {e["N"]} | {e["K"]} | {e["peak_logged_w"]:.0f} |\n'
text+='\n'
for j in jobs:
 for binding in j['bindings']:
  runs=[]
  for i in (1,2,3):
   tag=j['id']+'-'+binding+'-'+str(i);p=W/'results'/f'{tag}.json';g=W/'results/idle'/f'{tag}-gate.json'
   if p.exists() and g.exists() and json.loads(g.read_text()).get('pass_'):
    d=json.loads(p.read_text())
    if d.get('physical_gpu',6)==j.get('gpu',6) and all(v['source']=='prod' or ((v.get('as_shipped_baseline') or v.get('static_sites_after')==0) and d['variants'][v['label']].get('source_sha256')==v['actual_sha256']) for v in j['variants']) and all(f in d['argv'] for f in j['fly']):runs.append(d)
  if len(runs)!=3:pending.append((j['id'],binding,len(runs)));continue
  labels=[v['label'] for v in j['variants'] if not v.get('unavailable')];ts=[r['timing'] for r in runs];old=[r['timing'] for r in j['old']];prev='prod';rows=[]
  copy=max(abs(t['sacL']['median_us']-t['sacR']['median_us']) for t in ts)
  unsafe_old={v['label'] for v in j['variants'] if v.get('static_sites_before',0)>0 and not v.get('as_shipped_baseline')}
  text+=f"## M={j['M']} N={j['N']} K={j['K']}: {j['id']} ({binding} activations; GPU {j.get('gpu',6)})\n\n"
  if j['id']=='n2048b-original-chain':text+='The A rows follow hipBLASLt\'s MT96×128 decomposition; the P rows restart from the tuned MT128×96 base and follow the register-weight route. These are separate chains, with references given explicitly below.\n\n'
  text+='| Row / optimization | Kind | Δ reference | Old Δ, short µs | New µs | New Δ, sustained µs (range) | Sign change |\n|---|---|---|---:|---:|---:|---|\n'
  for label in labels:
   if not all(label in t for t in ts):continue
   ref=None if label=='prod' else ref_for(j,label,prev)
   nd=[t[label]['median_us']-t[ref]['median_us'] for t in ts if ref and ref in t]
   od=[t[label]['median_us']-t[ref]['median_us'] for t in old if ref and label in t and ref in t and label not in unsafe_old and ref not in unsafe_old]
   ov=st.median(od) if od else None;nv=st.median(nd) if nd else None;us=st.median(t[label]['median_us'] for t in ts)
   flip=bool(ov is not None and nv is not None and ov*nv<0)
   nstr='—' if nv is None else f'{nv:+.3f} ({min(nd):+.3f} to {max(nd):+.3f})'
   name='hipbmm default' if label=='prod' else names.get(j['src'],{}).get(label,label)
   if j['src']=='big16k' and label=='c7':name='xcd-grouping (4 → 8 token tiles)'
   if j['src']=='m1152big' and label=='lo_r3':name='Previous weight-read lookahead'
   if j['src']=='m1152big' and label=='lo_2x2':name='144 × 256 tile' if j['N']==8192 else 'Persistent 144 × 256 tile'
   if j['src']=='midgap' and label=='lo5_sp0':name='Without load-spread / weight-refill-spread'
   if j['src']=='midgap' and label=='m1':name='Without wide-row-activation-copies (5 stages)'
   if j['src']=='bigload' and label=='new':name='short-store-rounds + pipelined-output-conversion + shared-token-scales + vgpr-half-accumulators'
   if j['src']=='xcdbal' and label=='st':name='short-store-rounds + pipelined-output-conversion + shared-token-scales + vgpr-half-accumulators'
   kind='library (as shipped)' if label=='prod' else 'hand-written assembly'
   if j['src'] in ('n2048b','ntstores') or (j['src']=='rotgap' and j['M']==1152):kind='hand-patched assembly'
   if (j['src']=='big16k' and label=='tw8') or (j['id']=='n2048b-original-chain' and label in ('base','A1w8')):kind='generated / launch parameter'
   if j['id']=='n2048b-original-chain' and label.startswith('A'):name='Chain A: '+name
   if j['id']=='n2048b-original-chain' and label.startswith('P'):name='Chain B: '+name
   variant=next(v for v in j['variants'] if v['label']==label)
   if variant.get('baseline_kind'):kind=variant['baseline_kind']
   if variant.get('as_shipped_baseline'):kind='as shipped: '+kind
   if variant.get('hazard_fixed'):kind+='; hazard fixed'
   sign='YES (range spans zero)' if flip and min(nd)<=0<=max(nd) else 'YES' if flip else ''
   if flip and nv is not None and abs(nv)<=copy:sign+=' (within copy spread)'
   text+=f'| {name} (`{label}`) | {kind} | {ref or "—"} | {fmt(ov)} | {us:.3f} | {nstr} | {sign} |\n'
   rows.append(dict(label=label,name=name,reference=ref,old_delta=ov,new_delta=nv,new_us=us,new_delta_range=[min(nd),max(nd)] if nd else None,sign_change=flip,within_copy_spread=bool(nv is not None and abs(nv)<=copy)))
   if label!='prod' and label not in ('lo1','lo2','m1') and not label.startswith(('lo_','lo5_','lo3_','l_','la_','lb_')):prev=label
  fly=[f.split('=')[0] for f in j['fly']]+['flydsl'];final=prev
  if j['id']=='widerow-LQ-fwd':final='p16s'
  if j['src']=='xcdbal':final='x256' if j['N']==8192 else 'st'
  if j['src']=='nt2048':final='nt' if j['M']==1152 else 'sc1'
  if j['id']=='midgap-wide-row-loo':final='r2g'
  for f in fly+['BEST']:
   get=lambda t:min(t[k]['median_us'] for k in fly if k in t) if f=='BEST' else t[f]['median_us']
   uss=[get(t) for t in ts];ds=[t[final]['median_us']-get(t) for t in ts];ods=[t[final]['median_us']-get(t) for t in old if final in t and final not in unsafe_old and (f=='BEST' or f in t)]
   od=st.median(ods) if ods else None;nd=st.median(ds);flip=bool(od is not None and od*nd<0)
   text+=f'| FlyDSL {"best per invocation" if f=="BEST" else f} | FlyDSL | {final} − FlyDSL | {fmt(od)} | {st.median(uss):.3f} | {nd:+.3f} ({min(ds):+.3f} to {max(ds):+.3f}) | {"YES" if flip else ""} |\n'
  copy=max(abs(t['sacL']['median_us']-t['sacR']['median_us']) for t in ts)
  text+=f'\n{j["slots"]} slots; maximum identical-copy difference {copy:.3f} µs. Per-variant power/clock and forward/reverse medians are in the raw result JSON. Historical revision `{j["source_revision"]}`; exact hashes and specifications are in [manifest.json](specs/manifest.json).\n\n'
  # Pairwise ranking flips are calculated for every kernel and every FlyDSL candidate.
  all_labels=labels+fly;flips=[]
  for n,a in enumerate(all_labels):
   for b in all_labels[n+1:]:
    oo=[t[a]['median_us']-t[b]['median_us'] for t in old if a in t and b in t and a not in unsafe_old and b not in unsafe_old]
    nn=[t[a]['median_us']-t[b]['median_us'] for t in ts if a in t and b in t]
    if oo and nn and st.median(oo)*st.median(nn)<0:flips.append(dict(a=a,b=b,old_delta=st.median(oo),new_delta=st.median(nn)))
  for x in flips:x['within_copy_spread']=abs(x['new_delta'])<=copy
  if flips:text+='Ranking changes:\n\n'+ '\n'.join(f"- `{x['a']}` vs `{x['b']}`: {x['old_delta']:+.3f} → {x['new_delta']:+.3f} µs"+(' (within copy spread)' if x['within_copy_spread'] else '')+'.' for x in flips)+'\n\n'
  best=[min(t[k]['median_us'] for k in fly if k in t) for t in ts]
  final_deltas=[t[final]['median_us']-f for t,f in zip(ts,best)]
  summary.append(dict(batch=j['id'],binding=binding,gpu=j.get('gpu',6),M=j['M'],N=j['N'],K=j['K'],rows=rows,copy_spread=copy,ranking_changes=flips,
                      final=final,final_us=st.median(t[final]['median_us'] for t in ts),flydsl_best_us=st.median(best),
                      final_minus_flydsl=st.median(final_deltas),final_minus_flydsl_range=[min(final_deltas),max(final_deltas)]))
overview='## Completed tables\n\n'
overview+=f'{len(summary)} of {sum(len(j["bindings"]) for j in jobs)} binding tables have all three accepted orders. The final column is the median of paired final-minus-FlyDSL-best differences.\n\n'
overview+='| M | N | K | Batch | Binding | GPU | Final µs | FlyDSL best µs | Final − best µs |\n|---:|---:|---:|---|---|---:|---:|---:|---:|\n'
for s in summary:overview+=f'| {s["M"]} | {s["N"]} | {s["K"]} | {s["batch"]} | {s["binding"]} | {s["gpu"]} | {s["final_us"]:.3f} | {s["flydsl_best_us"]:.3f} | {s["final_minus_flydsl"]:+.3f} |\n'
overview+='\nStep sign changes:\n\n'
changed=[f'M={s["M"]} N={s["N"]} K={s["K"]} `{s["batch"]}/{r["label"]}` ({s["binding"]}) {r["old_delta"]:+.3f} → {r["new_delta"]:+.3f} µs'+(' (new range spans zero)' if r['new_delta_range'][0]<=0<=r['new_delta_range'][1] else '')+(' (within copy spread)' if r['within_copy_spread'] else '') for s in summary for r in s['rows'] if r['sign_change']]
overview+=('\n'.join('- '+item+'.' for item in changed) if changed else 'None in completed tables.')+'\n\n'
text=text.replace('## Power eligibility and coverage',overview+'## Power eligibility and coverage',1)
text+='## Completion and limitations\n\n'
text+='[fly-best-audit.json](specs/fly-best-audit.json) verifies inclusion of the latest frozen FlyDSL best configuration for every batch. Eight batches added an additional candidate; acceptance requires that this candidate was timed. Old short-window BEST values use the candidates available in the historical invocation, so candidate-set changes are part of those descriptive comparisons.\n\n'
text+=f'{len(summary)} batch/binding tables complete; {len(pending)} pending.\n\n'
text+='## Mandatory hazard fixes\n\nThe coordinator\'s revised rule permits reported timings only from owned kernels with zero gfx950 hazard sites. The ledger matches every selected original assembly SHA-256, including aliases stored under different paths. Sixteen owned row instances (15 distinct source files) required all-rule `hazscan.py fix`; fixed sources are rescanned to zero and validated against their unfixed rows before timing. The remaining 189 owned row instances were already zero-site. Production, three generated assembly baseline rows, and the shipped tuned N=2048 capture baseline remain as shipped and are labelled that way. Historical short-window numbers involving an owned row with sites are suppressed, including old paired differences and ranking comparisons; their sign changes cannot be assessed against an eligible historical number.\n\n'
text+='| Batch | Row | Sites before | Sites after | Fixed source SHA-256 |\n|---|---|---:|---:|---|\n'
for j in jobs:
 for v in j['variants']:
  if v.get('hazard_fixed'):text+=f'| {j["id"]} | {v["label"]} | {v["static_sites_before"]} | {v["static_sites_after"]} | `{v["fixed_sha256"]}` |\n'
text+='\n[ledger-match.json](specs/ledger-match.json) records the ledger hash and all 208 exact source-hash matches, including path aliases. [hazard-fixes.json](specs/hazard-fixes.json) records original/fixed hashes, all-rule fixer counts and the independent zero-site rescans. [hazard-validation.json](results/hazard-validation.json) records strict checks, 20-launch determinism, direct bitwise equality across every historical slot, and failed negative controls for each fixed row and both bindings. [control-audit.json](results/control-audit.json) independently checks the raw positive/negative files, exact sources and activity gates. [hazard-acceptance.json](results/hazard-acceptance.json) separates accepted original-to-fixed mappings from pending row/binding entries; acceptance requires all three independently audited fixed timing orders. Unfixed kernels are used only for this required numerical comparison, with no timing values reported. No accepted timing had to be discarded from the four completed large-shape studies: their owned rows were already zero-site.\n\n'
text+='The early original N=2048 chain lacks its archived `regen-w8x8` capture. Its exact assembly is available; the runner reconstructs the documented grid 192, WGM=8 / WGMXCC=8 (`kernel info1=0x2008`) and `kernel info0=0` through the current production ABI. This is a launch reconstruction, rather than a claim that the missing capture bytes were recovered. Per-variant reconstructed fields and validation results are retained in the raw JSON.\n\n'
text+='Signs and pairwise rankings use medians of paired differences. A sign change whose new range spans zero remains unresolved. FlyDSL candidate rankings within the measured identical-copy spread are also unresolved; a flip among close candidates does not establish a changed optimization benefit. Old shared-binding values are retained as historical references in the full-binding companion tables and include the binding change.\n\n'
text+='[gpu-assignment.json](specs/gpu-assignment.json) records the physical GPU for every table; all three orders of a table stay on that GPU. [environment-audit.json](results/environment-audit.json) records the exact library and exported AITER/vLLM/benchmark file-manifest hashes, including working-tree differences. [validation-audit.json](results/validation-audit.json) independently audits exact assembly hashes, historical probe-output hashes, strict checks, 20-run determinism, pointer rotation, paired FlyDSL bytes, production flanks, sustained windows and the activity/drift gates. All three containers use immutable image `sha256:df83b29343f4cb320331a20965bac6567fba98970f3f0f4e941f333ba1f27784`, FlyDSL 0.4.0, and unpatched hipBLASLt develop `e20e1a01de21200e6f926f13deddd8243dcd2d6c` from TheRock CI run 46930039836. AITER revision `78f416704fa989cc9db3765bcdccc10f89e8afb8` and vLLM revision `ef674770b017ce5e59f358e7472fc785aeb329c1` are contextual labels for the exported source trees; their complete materialized file-manifest hashes in the environment audits identify the exact bytes, including the archived benchmark working-tree edits. [environment-audit-g4.json](results/environment-audit-g4.json) and [environment-audit-g5.json](results/environment-audit-g5.json) retain the separate container checks. The first pilot order predates the explicit FlyDSL determinism field and is covered by the separate `pilot-determinism` control. Historical stress and negative-control evidence belongs to the unchanged kernels; fresh negative controls test the current harness on each selected shape.\n\n'
for j in jobs:
 for v in j['variants']:
  if v.get('unavailable'):text+=f"M={j['M']} N={j['N']} K={j['K']}, `{j['id']}/{v['label']}`: {v['unavailable']}.\n\n"
(W/'RESULTS.md').write_text(text);(W/'results/summary.json').write_text(json.dumps(summary,indent=2)+'\n');(W/'results/pending.json').write_text(json.dumps(pending,indent=2)+'\n')
print(len(summary),'complete;',len(pending),'pending')
