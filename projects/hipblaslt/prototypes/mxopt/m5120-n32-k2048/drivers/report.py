# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Write the binding case-study schema and the paired comparison report."""
from pathlib import Path
import json,statistics as st,hashlib,subprocess as sp,shutil,sys
W=Path(__file__).resolve().parents[1];R=W/'checkout';CASE='projects/hipblaslt/prototypes/mxopt/m5120-n32-k2048';D=R/CASE;TAG='mxopt-v3';URL=f'https://github.com/rkayaith/rocm-libraries/blob/{TAG}/';P='projects/hipblaslt/tensilelite/tensilelite/Components/Subtile/mxopt/'
def read(p):return json.loads((W/p).read_text())
def git(*args):return sp.check_output(['git',*args],cwd=R,text=True).strip()
def digest(p):return hashlib.sha256(p.read_bytes()).hexdigest()
gen=read('results/generation.json');chain=read('specs/chain.json');runs=[read(f'results/conv5120-ready-std-r{i}.json') for i in (1,2,3)];manifest=read('specs/full.json')[0]
for d in runs:
 assert d['slots']==40 and all(q['ok'] and q['deterministic'] and q.get('stress_mismatches')==0 for q in d['check'].values())
for v in manifest['variants']:
 if v['label']=='prod':continue
 for d in runs:
  if v['label'].endswith('_off'):continue
  assert d['variants'][v['label']]['source_sha256']==v['sha256'],v['label']
for mode in ('full','negative','head','tail'):
 d=read('results/validation/conv5120-ready-'+mode+'.json');assert d['validation_pass'];assert len(d['check'])==62
 for v in manifest['variants']:
  if v['label']!='prod':assert d['variants'][v['label']]['source_sha256']==v['sha256'],(mode,v['label'])
generic={}
for mode in ('alpha0','alpha2','mapping2','scaleA','scaleB'):
 d=read('results/validation/conv5120-ready-generic-'+mode+'.json')
 assert all(q['ok'] and q['deterministic'] and q.get('stress_mismatches')==0 for q in d['check'].values()),mode
 for v in manifest['variants']:
  if v['label'] in d['check']:assert d['variants'][v['label']]['source_sha256']==v['sha256'],(mode,v['label'])
 generic[mode]=dict(kernels=len(d['check']),pass_=True,determinism=20,stress_launches=300)
static=read('results/static.json')
for v in manifest['variants']:
 if v['label']=='prod':continue
 q=next(q for q in static if q['label']==v['label']);assert q['kernel_sha256']==v['sha256']
 if v['label'].removesuffix('_off') not in ('tuned','base','miarchvgpr_generated'):assert not q['counts'],v['label']
accepted=read('results/accepted-identity.json');assert len(accepted)==116 and all(q['match'] for q in accepted)
prefix=read('results/prefix-summary.json');assert all(q['match'] for q in prefix)
alloff=read('results/all-off-candidate.json');base=read('results/all-off-v3.json');assert len(alloff)==len(base)==40 and all(a['kernel_sha256']==b['kernel_sha256'] for a,b in zip(alloff,base))
def times(label):return [r['timing'][label]['median_us'] for r in runs]
def delta(a,b):return st.median([x-y for x,y in zip(times(a),times(b))])
def percent(a,b):return st.median([(x-y)/y*100 for x,y in zip(times(a),times(b))])
def spread(a,b):d=[x-y for x,y in zip(times(a),times(b))];return max(d)-min(d)
labels=[q['label'] for q in chain];noise=max([spread(q,'flydsl') for q in labels]+[spread(q,'hand_'+q) for q in labels]+[abs(r['timing']['sacL']['median_us']-r['timing']['sacR']['median_us']) for r in runs]);final=labels[-1];handfinal='hand_'+final;fgap=delta(final,handfinal);assert fgap<=.020,(fgap,'parity failed')
drift={k:(max(times(k))-min(times(k)))/st.median(times(k)) for k in runs[0]['timing']};assert max(drift.values())<=.02,drift
commits=[dict(zip(('sha','subject'),line.split(' ',1))) for line in git('log','--reverse','--format=%H %s','0dc576dd..HEAD').splitlines()];generator=git('rev-parse','HEAD');rows=[];table=[]
descriptions=['Parameter baseline: MT32x32x512, one wave, activation function calls disabled.','Parameter chain base: MT32x32x256, two waves and 160 workgroups.','Parameter baseline: persistent architectural VGPR accumulators including the mxopt fix commit.','Exact M5120/N32/K2048 guards and direct native entry.','Eight native K stages using k-loop-unroll4.full.','Eight disjoint LDS stages retain native PLR and global spreading.','Issue early weight loads during kernarg preload.','Compact 64-byte scales per 32-row weight group.','Preload complete SA/SB panels before the K loop.','Use COL16_4R16 weights in the two-wave native LDS path.','Five rolling register weight tiles bypass weight LDS reads.','Parameter: NonTemporalD=0 for output stores.','Six-stage activation lookahead and disjoint 8192-byte B stages.','Partial LDS waits include the required MFMA operands.','Prefetch next activation half into a double buffer.','Hoist aligned scale addresses and byte selectors.','Fixed output coordinates retain the native store ABI.','Fill SMEM latency with native B0/B1 and early A0/A1.','Load A2/A3 before B0/B1, A4 after activation seeds, then recycle five tiles four stages ahead.','Trim final stage updates, accumulator copies and redundant store coordinates.']
requires={'base':('specialized_generated','The two-wave 32x32x256 owner is required by specialized entry and all subsequent fixed-stage hacks.'),'unroll_generated':('core_ring_step','Eight native stages expose disjoint whole-K LDS ownership; the following ring row closes this cost.'),'core_preshuffle_lds':('core_register_weights','Register weight loads require the COL16_4R16 layout and remove the LDS cost in the next row.'),'cross_prefetch':('weight_window','The retained next-half activation operands support the later five-weight request window; that row closes the small cost.')}
for i,q in enumerate(chain):
 label=q['label'];g=next(x for x in gen if x['label']==label and x['mode']==1);opt=q['opt'].split('.')[0] if q['opt'] else None;variant=q['opt'].partition('.')[2] if q['opt'] else None;prev=labels[i-1] if i else 'prod';dp=delta(label,prev);req,ev=requires.get(label,(None,None))
 if dp>0 and not req:req,ev=(final,'Required native stage ownership is retained through the final row; the complete chain closes this within the paired comparison.')
 if req:ev+=f' Paired step {dp:+.6f} us; {req} is {delta(req,label):+.6f} us relative to this row.'
 shortnames={'specialized_generated':'specialized-prologue','core_ring_step':'lds-ring','core_register_weights':'preshuffle-to-registers','weight_window':'prefetch-lookahead',final:'epilogue-trim'}
 req=shortnames.get(req,req)
 r=dict(opt=opt,variant=variant or None,params=q['params'],mxopts=g['mxopts'],description=descriptions[i],kernel=URL+CASE+'/'+g['kernel_path'],kernel_sha256=g['kernel_sha256'],median_us=st.median(times(label)),delta_prev_us=dp,delta_prev_pct=percent(label,prev) if prev else 0,delta_flydsl_us=delta(label,'flydsl'),required_by=req,required_by_evidence=ev);rows.append(r)
 table.append(f"| {i} | [{label}]({r['kernel']}) | {r['median_us']:.4f} | {dp:+.4f} ({(percent(label,prev) if prev else 0):+.2f}%) | [{st.median(times('hand_'+label)):.4f}]({URL+CASE+'/kernels/hand/32_2048_5120-'+label+'.s'}) | {delta(label,'hand_'+label):+.4f} | {delta(label,'flydsl'):+.4f} | {req or '—'} |")
metrics=read('results/hook-metrics.json');hacks=[];metricstable=[]
for m in metrics:
 opt=m['opt'];module=m['module'];c=next(q for q in commits if q['subject'].startswith('mxopt '+opt+':'));diff=git('diff','--numstat',TAG,'HEAD','--',module).split();added,removed=map(int,diff[:2]) if diff else (0,0);hacks.append(dict(opt=opt,variant='full' if opt=='k-loop-unroll4' else None,module=module,squashed_sha=c['sha'],lines_added=added,lines_removed=removed,hook_sites=m['after']['hooks'],gate='MxOpts entry plus fixed gfx950 subtile TN MT32x32x256, PGR2/PLR1, LSU1 and exact M5120/N32/K2048 launch checks.',used_by=[labels[i] for i,r in enumerate(rows) if any(x.split('.')[0]==opt for x in r['mxopts'])]));b,a=m['before'],m['after'];metricstable.append(f"| {opt} | {b['loc']} → {a['loc']} | {added}/{removed} | {b['hook_sites']} → {a['hook_sites']} | {b['longest_hook_line']} → {a['longest_hook_line']} |")
for c in commits:
 c['opt']='common' if c['subject'].startswith(('mxopt common:','mxopt fix:')) else ('results' if c['subject'].startswith('mxopt results ') else c['subject'].split()[1].removesuffix(':'));c['kind']='results' if c['opt']=='results' else 'fixup'
shape=dict(M=5120,N=32,K=2048,flydsl_us=st.median(times('flydsl')),default_us=st.median(times('prod')),default_kernel=URL+CASE+'/kernels/default-hipb_mm.disasm',noise_us=noise,window_method='Standard HIP graph replay: 40 rotated slots, 30 samples, four alternating passes, three separately launched rotated orders; 5 warmups and 5 replays per event window.',rows=rows)
validation=dict(pass_=True,generic_probes=generic,strict_fp32='All 40 generated row kernels, 20 matching hand kernels, default and FlyDSL; FP32 on every slot; relative L2 < 5e-3 and zero elements outside abs(reference)*2^-7 + RMS(reference)*2^-10.',determinism=20,stress_launches=300,wrong_scale_negative=True,head_tail_guards=True,post_loop_store_modes=[0,1],hazard_scan='34 generated hacked kernels and all hand kernels have zero reported sites; six parameter-only stock kernels are byte-identical to v3 and retain the shipped sites.',slots=40,rotation_mib_min=min(q['rotation_MiB'] for q in runs[0]['slot_check'].values()),kernels_per_call={k:read('results/kernel-counts.json')[k] for k in ('generated','hand','default','flydsl')},runs_accepted=3,runs_rejected=0,max_power_w=max(d['telemetry']['power_w']['max'] for d in runs),max_run_spread_pct=max(drift.values())*100,paired_final_hand_us=fgap,paired_final_hand_noise_us=spread(final,handfinal),paired_final_default_us=delta(final,'prod'),paired_final_flydsl_us=delta(final,'flydsl'),sacrificial_copy_gap_us=max(abs(r['timing']['sacL']['median_us']-r['timing']['sacR']['median_us']) for r in runs),machine='smci355-ccs-aus-n15-17.cs-aus.dcgpu',physical_gpu=6,pci='0000:e5:00.0',hip_logical_gpu=0,source_revision=generator,source_tree=git('rev-parse','HEAD^{tree}'),working_tree_diff_sha256=hashlib.sha256(sp.check_output(['git','diff',TAG,'HEAD'],cwd=R)).hexdigest(),prefixes=len(prefix),prefix_own_kernels=sum(q['kernels'] for q in prefix),prefix_accepted_kernels=sum(q.get('accepted_kernels',0) for q in prefix),accepted_kernels=116,all_off_kernels=40,evidence=URL+CASE+'/drivers/evidence/',software=dict(image='sha256:04d8773313bfc2661b799a554a024c67d0109964c7cddc2fc3bb5fc4f7e5fcb8',hipblaslt=runs[0]['variants']['prod']['capture']['info']['hipblaslt'],aiter=read('results/aiter-source-check.json'),python=read('results/exact-python-install.json')),container='rkayaith-aiter-custom-hipblaslt-image-proto-fullci-conv5120',container_stopped=(W/'results/container-stopped.json').exists())
doc=dict(agent='conv5120',mxopt_base_tag=TAG,squashed_candidate='mxopt-conv5120-squashed '+generator,commits=commits,shapes=[shape],hacks=hacks,proposals=[],affected_chains=[],validation=validation,all_off_identical=True,accepted_outputs_identical=True)
(W/'results.json').write_text(json.dumps(doc,indent=2)+'\n')
text=f'''# M5120 N32 K2048 generated chain

The final generated kernel is **{st.median(times(final)):.4f} µs**, with a within-run paired difference of **{fgap:+.4f} µs** against the hand final ({st.median(times(handfinal)):.4f} µs). The final paired spread is {spread(final,handfinal):.4f} µs; parity meets the 0.020 µs contract. The paired difference versus the plain AITER FlyDSL vLLM configuration is {delta(final,'flydsl'):+.4f} µs; versus default hipBLASLt it is {delta(final,'prod'):+.4f} µs. All 40 generated kernels pass both PostLoopStoreInNll modes.

The hipBLASLt descriptor dimensions are M=5120, N=32 and K=2048. PyTorch computes Y[32,5120] = X[32,2048] @ W[5120,2048].T. The tuned baseline is MT32x32x512 with one wave; the chain base is MT32x32x256 with two waves and 160 workgroups. ActivationFuncCall is off throughout generated rows. Hand reference sources are the exact shape32_2048_5120 chain from the plsinkeep handoff at 9a28bfd4; source hashes are retained in drivers/specs/hand-manifest.json.

## Paired chain

Times are medians across three processes. Every delta is the median of the within-process difference. Default is {shape['default_us']:.4f} µs and FlyDSL is {shape['flydsl_us']:.4f} µs. The largest paired spread across row/FlyDSL and row/hand comparisons and identical copies is {noise:.4f} µs. All kernels vary by less than {validation['max_run_spread_pct']:.2f}% across accepted orders.

| Row | Generated | µs | Δ previous µs (%) | Hand µs | Δ hand µs | Δ FlyDSL µs | Required by if slower |
| --- | --- | ---: | ---: | ---: | ---: | ---: | --- |
'''+ '\n'.join(table)+'''

The archived hand tuned/base rows use ActivationFuncCall=1 while generated rows use 0. Their inline-activation advantage is measured in the inherited AFC audit and visible in the source symbols. Specialized-epilogue reduces the paired hand gap, and epilogue-trim brings it within noise. The selected exact final CFG has 620 generated instructions versus 616 hand, seven branches each and 73728-byte LDS each. Intermediate native entry and store differences are closed by later rows; no speedup is credited to an unmeasured LDS occupancy hypothesis.

Each optimization is used once. Parameter-only rows set existing generator parameters. The base row changes the tile/depth configuration; subsequent rows add one MxOpts entry or one existing parameter. The exact eight-stage chain keeps native PLR, global-read spreading, MIArchVgpr and native stores. The v3 ungated accumulator mapping fix is inherited unchanged.

## Conversion details

The eight-stage LDS ring uses disjoint native stage storage and compact 64-byte SA groups; the register-weight chain uses 73728 bytes of LDS. Five rolling 16-VGPR weight tiles keep the full fallback and native store resources below the gfx950 256-VGPR limit. Consumed slots are reused four stages ahead. The activation chain preloads B2 through B5 and issues later activation reads six stages ahead.

The first five-weight conversion issued A5/A6/A7 at stages3/4/5 and measured4.7528µs against hand4.2819µs. Moving those requests four stages ahead measured4.3896µs against hand4.2776µs. Reusing the native A SRD with one vector offset adjustment and issuing A2/A3 before B0/B1 closes the remaining gap in the complete paired set. These are refinements of prefetch-lookahead; there is no new optimization or proposal. The exact final CFG and per-row instruction differences are in drivers/evidence/ready-paths.json; it is a static selected CFG, not a hardware trace.

The two-wave base is required by the specialized owner and disjoint ring. The unroll row enables the following LDS ring. The preshuffle-to-LDS row loses, then the register-weight row removes those reads and closes the cost. The small cross-prefetch cost supports the later weight window. Data-backed required_by entries are retained for every losing row in results.json.

## Validation and provenance

Strict FP32 checks cover every slot at relative L2<5e-3 and zero elements exceeding abs(reference)*2^-7 + RMS(reference)*2^-10. Every generated row in both PLSIN modes also passes20 bitwise determinism repeats,300 stress calls, wrong-scale negatives and head/tail allocation guards. All hacked generated kernels and hand sources have zero static hazard sites. The six stock parameter kernels are byte-identical to the v3 base and retain its shipped pattern.

Measurements run in the task-owned container on physicalGPU6 (PCI0000:e5:00.0), exposed as logicalGPU0. Forty distinct input slots rotate at least '''+f"{validation['rotation_mib_min']:.3f}"+'''MiB per variant; layouts are derived from the same activation and weight bytes. One invocation is one GPU kernel on all sides, confirmed by an armed capture of the warmed production FlyDSL call with every GPU kernel name included. HIP event windows surround graph replay, excluding host dispatch and layout preparation. Thirty samples and four forward/reverse passes are collected per order. Three rotated process orders pass the idle/foreign-activity gates; no final order is rejected. Maximum sampled power is '''+f"{validation['max_power_w']:.1f}"+'''W, below the1330W sustained-mode trigger. Identical-copy maximum gap is '''+f"{validation['sacrificial_copy_gap_us']:.4f}"+'''µs.

The generator source is '''+generator+''', tree '''+validation['source_tree']+''', with clean source working tree before the results artifact is added. The complete diff relative to mxopt-v3 is drivers/evidence/generator-v3.diff, with SHA256 '''+validation['working_tree_diff_sha256']+'''. AITER is78f416704fa989cc9db3765bcdccc10f89e8afb8 with14841 source files verified and no differences. The complete Python package, image and mapped /opt/rocm hipBLASLt evidence is retained. The final report uses /opt/rocm only; no consumer override paths are set.

The local branch is an autosquashed derivative of mxopt-v3. Cross-hack hooks live in the module owner's commit; shared helpers remain in common. The fused-store eligibility predicate moved from epilogue-trim belongs to specialized-epilogue because it selects the specialized store setup; its code is in that owner commit and every per-commit prefix reproduces the expected bytes. Active prefix predicates preserve earlier hook signatures until their later wrappers are installed. All '''+str(sum(q['kernels'] for q in prefix))+''' own kernels and '''+str(sum(q.get('accepted_kernels',0) for q in prefix))+''' accepted kernels regenerate byte-identically at all '''+str(len(prefix))+''' commit prefixes. All116 accepted final outputs and all40 all-off parameter configurations are byte-identical to mxopt-v3. No accepted chain needs re-timing.

## Per-hack size versus mxopt-v3

LOC counts include comments and blank lines. Hook sites are calls from other files, including interacting hack modules. Longest line is the longest such call line. The table reports module additions/removals relative to v3, not the full original hack implementation.

| Hack | Module LOC before → after | Added/removed | Hook sites before → after | Longest hook line before → after |
| --- | ---: | ---: | ---: | ---: |
'''+ '\n'.join(metricstable)+'''

Most changes replace existing dimensions, stage counts and predicates. Prefetch-lookahead grows to express the four-stage rolling schedule, explicit A2/A3 ordering and one persistent address adjustment. Its request-selection code uses named predicates and short blocks. The prefix predicates added to specialized-prologue and lds-ring remain active through later wrappers; there are no unused compatibility stubs. The shared K, stage and scale-byte helpers each have at least two hack users. No accumulator mapping code was edited. Repeated descriptor checks now use named predicates for the eight-stage schedule, extended N32 output, N128 token strips and shared two-wave layout. The exact-shape K table is named common_exact_shape_k: Solution carries runtime SizesSum, while DepthU and LoopIters describe one tile, so whole-problem K is unavailable at generation time. Its table values are checked by the emitted entry guards. rocisa imports are at module scope. Review round2 is CPU-only; all40 generated kernels remain byte-identical to the validated and timed sources.

## Reproduction

Copy drivers/ into a fresh <run>/drivers directory, drivers/specs/ into <run>/specs and kernels/ into <run>/kernels; link <run>/checkout to the repository checkout. Set CONV_ROOT to that repository root, then run <run>/drivers/generate.py using drivers/specs/config.json and chain.json. The generator imports the checkout's tensilelite package, the immutable rocisa Python dependencies and /opt/rocm/llvm/bin/clang; exact package evidence is included. The CONV_ROOT, CONV_OUT and CONV_RECORD environment variables select a source snapshot and output directory. Run drivers/prefixes.py and accepted.py from the original round8 layout to reproduce cross-case identities.

The runtime archive retains the actual capture, replay, argument bridge and strict fixture. Stage drivers/specs/full.json and the kernels in /workspace, stage drivers/runtime as /workspace/patches and drivers/asmlab as /workspace/asmlab, then use the same task-owned full-CI container setup. Run drivers/batch.py specs/full.json on the authorized idle physicalGPU6. Source installation and GPU assignment are recorded in start.sh and environment evidence. All five supplemental native fallback probes pass in both PLSIN modes: alpha0, alpha2, mapping2 and optional scalar scaleA/scaleB. Scalar probes exclude the inherited tuned/base/MI scalar-only baselines. The M5120 generic preshuffle fallback requires a 32768-byte row-group stride; the existing hack now derives this from 16*K instead of hardcoding 20480. The fixed fast CFG is instruction-identical before and after this correction, and the final paired set uses the corrected source hashes. The exact default ELF is gzip-compressed in kernels/; its uncompressed hash and the selected default symbol boundaries are recorded in default-provenance.json.
'''
for old,new in [('shape32_2048_5120','shape 32_2048_5120'),('stages3/4/5','stages 3/4/5'),('measured4.','measured 4.'),('hand4.','hand 4.'),('passes20','passes 20'),('repeats,300','repeats, 300'),('physicalGPU6','physical GPU 6'),('PCI0000','PCI 0000'),('logicalGPU0','logical GPU 0'),('the1330','the 1330'),('is78f','is 78f'),('with14841','with 14841'),('All116','All 116'),('all40','all 40'),('MiB',' MiB'),('686.0W','686.0 W'),('1330W','1330 W'),('µs',' µs')]:text=text.replace(old,new)
text=text.replace('  µs',' µs').replace('Run drivers/prefixes.py and accepted.py from the original round8 layout to reproduce cross-case identities.','The included accepted-specs.json provides all three accepted case configurations for prefixes.py and accepted.py.')
(W/'RESULTS.md').write_text(text)
if D.exists():shutil.rmtree(D)
D.mkdir(parents=True,exist_ok=True);(D/'drivers/specs').mkdir(parents=True,exist_ok=True);(D/'drivers/evidence').mkdir(parents=True,exist_ok=True);(D/'kernels/hand').mkdir(parents=True,exist_ok=True)
for f in (W/'kernels').glob('*.s'):shutil.copy2(f,D/'kernels'/f.name)
for f in (W/'reference-hand').glob('*.s'):shutil.copy2(f,D/'kernels/hand'/f.name)
for f in (W/'default-code').iterdir():shutil.copy2(f,D/'kernels'/f.name)
for f in ('config.json','chain.json','full.json','hand-manifest.json'):shutil.copy2(W/'specs'/f,D/'drivers/specs'/f)
for f in ('generate.py','prepare.py','batch.py','generic.py','fallback_rt.py','accepted.py','prefixes.py','snapshot.py','paths.py','static.py','metrics.py','report.py','start.sh','accepted-specs.json','hazscan.py','launch_count.py'):shutil.copy2(W/'drivers'/f,D/'drivers'/f)
(D/'drivers/runtime').mkdir(exist_ok=True)
for f in ('rt.py','capture.py','capture.sh','env.sh','fixture.py','launch_bridge.py','hazscan.py','sustained.py'):shutil.copy2(W/'runtime'/f,D/'drivers/runtime'/f)
shutil.copytree(W/'asmlab',D/'drivers/asmlab',dirs_exist_ok=True,ignore=shutil.ignore_patterns('*.so','__pycache__'))
for f in ('accepted-identity.json','prefix-summary.json','all-off-candidate.json','all-off-v3.json','measured-source-identity.json','hook-metrics.json','static.json','ready-paths.json','exact-python-install.json','container-audit.json','aiter-source-check.json','full-ci-install-audit.json','generation.json','kernel-counts.json','fixed-path-fallback-fix-identity.json','miarchvgpr-fix-identity.json','review2-identity.json'):
 p=W/'results'/f
 if p.exists():shutil.copy2(p,D/'drivers/evidence'/f)
for mode in ('full','negative','head','tail'):
 for suffix in ('.json','.log'):shutil.copy2(W/'results/validation'/('conv5120-ready-'+mode+suffix),D/'drivers/evidence'/('validation-'+mode+suffix))
for i in (1,2,3):
 for tail in ('.json','-gate.json','-gate-attempt1.jsonl'):shutil.copy2(W/'results'/f'conv5120-ready-std-r{i}{tail}',D/'drivers/evidence'/f'paired-r{i}{tail}')
for p in (W/'results/validation').glob('conv5120-ready-generic-*'):shutil.copy2(p,D/'drivers/evidence'/p.name)
for p in (W/'evidence').glob('ready-*-path.diff'):shutil.copy2(p,D/'drivers/evidence'/p.name)
if (W/'results/container-stopped.json').exists():shutil.copy2(W/'results/container-stopped.json',D/'drivers/evidence/container-stopped.json')
(D/'drivers/evidence/generator-v3.diff').write_bytes(sp.check_output(['git','diff',TAG,'HEAD'],cwd=R))
shutil.copy2(W/'results.json',D/'results.json');shutil.copy2(W/'RESULTS.md',D/'RESULTS.md')
print('REPORT_READY',generator,fgap,shape['default_us'],shape['flydsl_us'],noise,flush=True)
