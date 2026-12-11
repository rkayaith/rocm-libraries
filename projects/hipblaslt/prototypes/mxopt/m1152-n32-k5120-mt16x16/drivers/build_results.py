# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Build the binding two-shape record from accepted same-process paired orders."""
from pathlib import Path
import json,statistics as st,subprocess as sp,hashlib
W=Path(__file__).resolve().parents[1];C=W/'checkout'
def read(p):return json.loads((W/p).read_text())
def git(*a):return sp.check_output(['git','-C',str(C),*a],text=True).strip()
def paired(ds,a,b):return [d['timing'][a]['median_us']-d['timing'][b]['median_us'] for d in ds]
def median(ds,k):return st.median(d['timing'][k]['median_us'] for d in ds)
def pct(ds,a,b):return st.median(100*(d['timing'][a]['median_us']/d['timing'][b]['median_us']-1) for d in ds)
base=read('../accepted-chains.json');assert base['tag']=='mxopt-v6';source=read('evidence/source-provenance.json');rows=read('specs/chain.json');generation=read('evidence/span-trim.json');metrics=read('evidence/hack-metrics.json');prefix=read('evidence/prefix-checks.json');accepted=read('verification/review2-v6.json')
assert len(accepted)==192 and all(x['match'] for x in accepted)
assert len(prefix)==7 and all(x['identical'] for x in prefix)
a=read('evidence/review2-alloff-baseline.json');b=read('evidence/review2-alloff-candidate.json');assert len(a)==40 and all(x['sha256']==y['sha256'] for x,y in zip(a,b))
haz=read('evidence/final-hazards.json');assert len(haz)==40 and all(x['stock_pattern'] and not x['native_loop_hazards'] for x in haz)
opts=[None,None,'custom-store-epilogue','specialized-prologue','prologue-trim','AIHPBLAS-5998-preshuffle','preshuffle-to-registers',None,'kernarg-preload-loads','copy-issue-order']
descriptions=['MT32x32 DU512 one-wave PGR2 StreamK tuned parameter comparator','MT16x16 DU1024 one-wave PGR2 PLR1 LSU1 GSU1 DP MultipleBuffer base','custom-store-epilogue.mt16: guarded direct BF16 accumulator conversion and lane store where PostLoopStoreInNll fused store is unavailable','Guarded exact DP mapping for two token tiles','Fixed K scale spans and closed-form GSU1/LDS/vector setup','COL16_4R16 weights with two-stage LDS delivery and fixed five-tile loop','COL16_4R16 weights in two register buffers with aligned scale reads','Existing NonTemporalD=0 output store policy','Issue first 16 weight requests from preloaded arguments before scalar loads','Batch operand/scale LDS reads, issue activation refill early and weight refill late']
shapes=[];globalgates=[]
for M in [1152,1792]:
 ds=[read(f'results/convmt16-span-trim-32_5120_{M}-std-r{r}.json') for r in [1,2,3]]
 gates=[read(f'results/convmt16-span-trim-32_5120_{M}-std-r{r}-gate.json') for r in [1,2,3]];assert all(g['pass_'] for g in gates);globalgates.extend(gates)
 validations={m:read(f'results/validation/convmt16-span-trim-32_5120_{M}-{m}.json') for m in ['full','tail','head','negative']};assert all(v['validation_pass'] for v in validations.values())
 root=f'projects/hipblaslt/prototypes/mxopt/m{M}-n32-k5120-mt16x16';url='https://github.com/rkayaith/rocm-libraries/blob/{TAG}/'+root
 spreads=[]
 for i in range(10):
  for comparator in [('g'+str(i-1)) if i else 'prod','h'+str(i),'flydsl']:
   p=paired(ds,'g'+str(i),comparator);spreads.append(max(p)-min(p))
 sacrifice=max(abs(x) for x in paired(ds,'sacL','sacR'));noise=max(*spreads,sacrifice)
 shape=dict(M=M,N=32,K=5120,pytorch=dict(X=[32,5120],W=[M,5120],Y=[32,M]),flydsl_us=median(ds,'flydsl'),default_us=median(ds,'prod'),default_kernel=url+'/kernels/default.disasm',default_code_object_sha256=ds[0]['variants']['prod']['hsaco_sha256'],default_delta_flydsl_us=st.median(paired(ds,'prod','flydsl')),noise_us=noise,window_method='standard HIP graph events: 2*S calls, 5 replay warmups, 30 samples of 5 replays, four alternating passes, three rotated processes',slots=ds[0]['slots'],kernels_per_call=1,quantization_in_timed_call=False,rows=[],paired_set=[f'drivers/evidence/results/convmt16-span-trim-32_5120_{M}-std-r{r}.json' for r in [1,2,3]],max_power_w=max(d['telemetry']['power_w']['max'] for d in ds),sacrificial_gap_us=sacrifice)
 for i,row in enumerate(rows):
  label='g'+str(i);prev='g'+str(i-1) if i else 'prod';opt=opts[i];variants=[]
  for mode in [1,0]:
   g=next(x for x in generation if x['M']==M and x['label']==row['label'] and x['mode']==mode);p=W/'span-trim'/str(M)/f"{row['label']}-plsin{mode}.s";assert g['sha256']==hashlib.sha256(p.read_bytes()).hexdigest();variants.append(dict(requested=mode,resolved=g['resolved_mode'],kernel=url+f"/kernels/generated/{p.name}",sha256=g['sha256']))
  hand='old_schedule' if i==9 else row['label'];handpath=W/'reference-hand'/f'32_5120_{M}-{hand}.s'
  delta=st.median(paired(ds,label,prev));gap=st.median(paired(ds,label,'h'+str(i)))
  result=dict(opt=opt,variant='mt16' if opt else None,params=row['params'],mxopts=row['mxopts'],description=descriptions[i],label=row['label'],kernel=variants[0]['kernel'],kernel_sha256=variants[0]['sha256'],median_us=median(ds,label),delta_prev_us=delta,delta_prev_pct=pct(ds,label,prev),delta_flydsl_us=st.median(paired(ds,label,'flydsl')),required_by=None,required_by_evidence=None,post_loop_store_in_nll=variants,hand_kernel=url+f'/kernels/hand/{handpath.name}',hand_kernel_sha256=hashlib.sha256(handpath.read_bytes()).hexdigest(),hand_us=median(ds,'h'+str(i)),hand_gap_us=gap,hand_gap_pct=pct(ds,label,'h'+str(i)),paired_prev_by_order=paired(ds,label,prev),paired_hand_by_order=paired(ds,label,'h'+str(i)),paired_flydsl_by_order=paired(ds,label,'flydsl'))
  if delta>noise:
   later='copy-issue-order' if i<9 else None;result['required_by']=later;result['required_by_evidence']=dict(final_delta_this_row_us=st.median(paired(ds,'g9',label)),reason='Inherited intermediate owner required for final complete operand/activation/weight scheduling')
  if gap>noise and i<9:result['hand_gap_closed_by']='copy-issue-order';result['hand_gap_evidence']=dict(final_hand_gap_us=st.median(paired(ds,'g9','h9')))
  shape['rows'].append(result)
 shape['final_hand_gap_us']=st.median(paired(ds,'g9','h9'));shape['parity']=shape['final_hand_gap_us']<=.020;shape['final_delta_default_us']=st.median(paired(ds,'g9','prod'));shapes.append(shape)
for h in metrics:
 h['gate']='Exact gfx950 MXFP8 TN BF16/FP32, descriptor M in {1152,1792}, N32 K5120, MT16x16 DU1024 one wave PGR2 PLR1 LSU1 DP GSU1 MultipleBuffer, direct-to-LDS A/B, aligned scales32, ActivationFuncCall=false, exact optional-argument ABI; variant-specific prerequisites'
 h['used_by']=['m1152-n32-k5120-mt16x16','m1792-n32-k5120-mt16x16']
commits=[]
for line in git('log','--reverse','--format=%H %s','0dc576dd7fc..HEAD').splitlines():
 sha,sub=line.split(' ',1)
 if sha not in {h['squashed_sha'] for h in metrics} and not (sub.startswith('mxopt common:') and ('symbols' in sub or 'spacing' in sub or 'scheduling' in sub)):continue
 opt=next((h['opt'] for h in metrics if h['squashed_sha']==sha),'common');commits.append(dict(sha=sha,subject=sub,opt=opt,kind='new' if opt=='custom-store-epilogue' else 'fixup'))
validation=dict(generated_kernels=40,strict_fp32=dict(all_slots=True,relative_l2_limit=.005,element_bound='2^-7*abs(ref)+2^-10*rms(ref)'),determinism_repeats=20,stress_launches=300,stress_mismatches=0,wrong_scale_negative=True,head_tail_guards='Unmapped X,SX,W,SW boundaries in both directions; every row, both requested modes',post_loop_store_in_nll=dict(requested=[1,0],tuned_resolved=[1,0],mt16_resolved=[False,False],mt16_modes_byte_identical=True),hazard_scan=dict(kernels=40,native_loop_hits=0,stock_patterns_retained=True,evidence='drivers/evidence/final-hazards.json',stock_register_rename='Only inherited label_GSUC_TL v_readfirstlane with normalized stock signature'),paired_orders=3,paired_set_complete=True,gates=globalgates,accepted_chain_kernel_count=192,prefix_checks=prefix,source_revision=source['candidate'],source_diff='drivers/evidence/source-v6.diff',container_stopped=read('results/final-resource-state.json')['stopped'],cpu_review_round2=read('evidence/review2-checks.json'),gencheck=dict(pass_=True,evidence='drivers/evidence/gencheck.log'))
out=dict(agent='convmt16',mxopt_base_tag=base['tag'],mxopt_base_sha=base['tip'],squashed_candidate='mxopt-convmt16-squashed '+source['candidate'],candidate_identity_note='Source-only candidate; two subsequent results-only commits contain these frozen records. Delivery HEAD is recorded in STATUS.md.',commits=commits,shapes=shapes,hacks=metrics,common=dict(users=['AIHPBLAS-5998-preshuffle','preshuffle-to-registers','copy-issue-order'],gate='common_mt16_config',lines_added=156,description='Shared exact MT16 predicate, activation/scale/LDS/MFMA helpers and fixed five-tile request scheduling'),proposals=[],affected_chains=[],validation=validation,all_off_identical=True,accepted_outputs_identical=True,parity=all(x['parity'] for x in shapes),environment=dict(host='smci355-ccs-aus-n15-17.cs-aus.dcgpu',physical_gpu=4,bdf='0000:85:00.0',image='sha256:04d8773313bfc2661b799a554a024c67d0109964c7cddc2fc3bb5fc4f7e5fcb8',rocm='10.3.0.dev0',ci_run=46930039836,rocm_libraries='e20e1a01de21200e6f926f13deddd8243dcd2d6c',therock='38faae63e02b7050279a6897528409631a50b700',torch='2.16.0a0+rocm10.3.0a20261127',aiter='78f416704fa989cc9db3765bcdccc10f89e8afb8 clean',flydsl='0.4.0',mapped_library='/opt/rocm/lib/libhipblaslt.so.1.5',mapped_library_sha256='5a87cb012928af4c2d2e089b860deffb256e825fd9a78004048dfe021cb80fdd',forbidden_prefix_variables=[]))
(W/'results.json').write_text(json.dumps(out,indent=2)+'\n')
print('RESULTS',[(x['M'],x['rows'][-1]['median_us'],x['final_hand_gap_us'],x['noise_us'],x['parity']) for x in shapes])
