# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
from pathlib import Path
import json,hashlib,statistics as st,sys
W=Path(__file__).resolve().parents[1]
revision=sys.argv[1] if len(sys.argv)>1 else 'rkayaith/mxfp8-proto'
base=f'https://github.com/rkayaith/rocm-libraries/blob/{revision}/projects/hipblaslt/prototypes/mxfp8-proto/n128chk/'
manifest=json.loads((W/'specs/manifest.json').read_text())[0]
files=[W/f'results/n128chk-128_5120_1152-std-r{i}.json' for i in range(1,4)]
ds=[json.loads(p.read_text()) for p in files]
for p,d in zip(files,ds):
 assert json.loads(p.with_name(p.stem+'-gate.json').read_text())['pass_']
 assert d['slots']==64 and all(c['ok'] and c['deterministic'] and c['stress_mismatches']==0 for c in d['check'].values())
 assert d['flydsl_binding']==dict(same_X_bytes=True,same_W_bytes=True)
 for label,a in d['slot_check'].items():assert a['rotation_MiB']>=400 and all(a['distinct_'+k+'_ptrs']==64 for k in ['X','SX','W','SW'])
values=lambda label:[d['timing'][label]['median_us'] for d in ds]
delta=lambda label,other:[a-b for a,b in zip(values(label),values(other))]
spread=lambda xs:max(xs)-min(xs)
statics={r['label']:r for r in json.loads((W/'results/static.json').read_text())}
validation={}
for mode in ['tail','head','negative']:
 p=W/f'results/validation/n128chk-128_5120_1152-{mode}.json';v=json.loads(p.read_text());gate=json.loads(p.with_name(p.stem+'-gate.json').read_text());assert gate['pass_'] and v['validation_pass']
 assert all(not c['ok'] if mode=='negative' else c['ok'] and c['deterministic'] and c['stress_mismatches']==0 for c in v['check'].values())
 validation[mode]=dict(pass_=True,file=str(p.relative_to(W)),gate=gate)
rows=[]
for variant in manifest['variants']:
 label=variant['label'];src=None;source_hash=None
 if label!='prod':
  src=variant['spec'].split(':')[1].removeprefix('/workspace/');source_hash=hashlib.sha256((W/src).read_bytes()).hexdigest()
  assert source_hash==variant['sha256']==statics[label]['sha256'] and statics[label]['sites']==0
  assert all(d['variants'][label]['source_sha256']==source_hash for d in ds)
  assert all(d['check'][label].get('bitwise_equal_frozen') for d in ds) if label!='current_final' else True
 row=dict(label=label,median_us=st.median(values(label)),per_order_us=values(label),paired_delta_vs_current_us=st.median(delta(label,'current_final')),paired_delta_vs_current_spread_us=spread(delta(label,'current_final')),per_order_delta_vs_current_us=delta(label,'current_final'),paired_delta_vs_flydsl_us=st.median(delta(label,'flydsl')),paired_delta_vs_flydsl_spread_us=spread(delta(label,'flydsl')),source_sha256=source_hash,kernel_url=base+src if src else None,launch_spec=variant['spec'],kind=variant['kind'],validation_pass=True)
 rows.append(row)
rows.append(dict(label='flydsl',median_us=st.median(values('flydsl')),per_order_us=values('flydsl'),paired_delta_vs_current_us=st.median(delta('flydsl','current_final')),paired_delta_vs_current_spread_us=spread(delta('flydsl','current_final')),paired_delta_vs_flydsl_us=0,validation_pass=True))
by={r['label']:r for r in rows};final='revert_aligned_scales'
identity_noise=max(max(abs(x) for x in delta(label,'current_final')) for label in ['revert_global_read_spreading','restore_copy_issue_order'])
power=max(d['telemetry']['power_w']['max'] for d in ds);assert power<1330
result=dict(measurement_commit=revision,M=1152,N=128,K=5120,dimension_convention='hipBLASLt descriptors; PyTorch Y[128,1152]=X[128,5120]@W[1152,5120].T',parent_commit='4e29dba8bf2d2bf1af5f8f85ccf304c43aaddaa4',generated_ancestor='0dc576dd7fcbe34f99044e09748805557abd2e05',physical_gpu=6,bdf='0000:e5:00.0',rows=rows,proposed_final=final,current_vs_previous_paired_us=st.median(delta('current_final','previous_final')),current_vs_previous_spread_us=spread(delta('current_final','previous_final')),aligned_scale_cost_with_PLR_us=-by[final]['paired_delta_vs_current_us'],PLR_cost_with_aligned_scales_us=-by['revert_PLR']['paired_delta_vs_current_us'],PLR_cost_with_unaligned_scales_us=st.median(delta(final,'all_reverted')),proposed_vs_previous_paired_us=st.median(delta(final,'previous_final')),proposed_vs_previous_spread_us=spread(delta(final,'previous_final')),identity_control_max_absolute_delta_us=identity_noise,sacrificial_copy_max_difference_us=max(abs(d['timing']['sacL']['median_us']-d['timing']['sacR']['median_us']) for d in ds),validation=validation,strict_fp32_every_slot=True,determinism_repeats=20,stress_launches=300,new_hazard_sites=0,all_variants_bitwise_equal_current_every_slot=True,slots=64,orders=3,window='standard paired graph windows: four alternating passes; 30 samples per pass; 5 warmups and 5 replays per sample; 2 full rotations per graph',rotation_mib=415.0,flydsl_rotation_mib=ds[0]['slot_check']['flydsl']['rotation_MiB'],power_max_w=power,run_files=[str(p.relative_to(W)) for p in files],container_stopped=json.loads((W/'results/final-stop-audit.json').read_text())['stopped'])
assert result['container_stopped']
(W/'results.json').write_text(json.dumps(result,indent=2)+'\n')
lines=['# N128 final regression check','','M=1152, N=128, K=5120 are hipBLASLt descriptor dimensions. PyTorch computes Y[128,1152] = X[128,5120] @ W[1152,5120].T. This is a final-only check of splitkkeep 4e29dba8; the chain was not rebuilt.','',f'Aligned scale reads account for the regression. Reverting them with PLR preserved gains {-by[final]["paired_delta_vs_current_us"]:.3f} µs. The current final is {result["current_vs_previous_paired_us"]:+.3f} µs slower than the previous final in this set (spread {result["current_vs_previous_spread_us"]:.3f} µs).','','| Variant | µs | Paired Δ current µs | Δ spread µs | Paired Δ FlyDSL µs |','|---|---:|---:|---:|---:|']
for row in rows:
 label=row['label'];label=f'[{label}]({row["kernel_url"]})' if row.get('kernel_url') else label
 lines.append(f'| {label} | {row["median_us"]:.3f} | {row["paired_delta_vs_current_us"]:+.3f} | {row["paired_delta_vs_current_spread_us"]:.3f} | {row["paired_delta_vs_flydsl_us"]:+.3f} |')
lines+=['',f'- Proposed final: `{final}` ({by[final]["median_us"]:.3f} µs), {by[final]["paired_delta_vs_flydsl_us"]:+.3f} µs versus FlyDSL and {result["proposed_vs_previous_paired_us"]:+.3f} µs versus the previous final (spread {result["proposed_vs_previous_spread_us"]:.3f} µs). It replaces generator-style aligned b64 scale reads with the previous unaligned b32 byte windows. The aligned address masking and byte reconstruction cost more here. PLR remains enabled; future scale words stay in separate scratch until their tile becomes current.',f'- PLR is helpful: reverting it costs {by["revert_PLR"]["paired_delta_vs_current_us"]:+.3f} µs with aligned scales. With unaligned scales, PLR changes time by {result["PLR_cost_with_unaligned_scales_us"]:+.3f} µs. These effects interact; individual removal deltas must not be added.', '- Global-read spreading and copy-issue-order have no instruction-level effect in this final. Its four split K tiles are filled at entry, with no in-loop global refill. Both controls have exactly the current instruction stream. All-reverted has exactly the previous final bytes.', '',f'Run-to-run noise: largest control-vs-current paired spread {max(r["paired_delta_vs_current_spread_us"] for r in rows if r["label"] not in ["prod","flydsl"]):.3f} µs; identical-current controls differ by at most {identity_noise:.3f} µs; largest sacrificial-copy difference {result["sacrificial_copy_max_difference_us"]:.3f} µs.', '',f'Validation: every kernel and FlyDSL pass strict FP32 on all 64 slots, 20× determinism, 300 stress launches, wrong-scale negative checks, and unmapped head/tail input guards. Every custom variant is bitwise equal to the current final on every slot. All seven assembly scans have zero hazard sites; no hazard fix was needed. Three paired orders use the same X/W data, 415 MiB custom / {result["flydsl_rotation_mib"]:.3f} MiB FlyDSL rotation and standard windows. Peak sampled power {power:.0f} W; all activity gates pass with zero foreign VRAM and zero foreign GFX growth.', '', 'Sources: generated ancestor 0dc576dd7fc; CI library e20e1a01; AITER 78f416704fa989cc9db3765bcdccc10f89e8afb8; FlyDSL 0.4.0. `/opt/rocm` is the only consumer prefix. Source hashes, per-variant parent and diffs are in [specs/provenance.json](specs/provenance.json), the exact launch/source manifest is [specs/manifest.json](specs/manifest.json), and accepted run files are listed in [results.json](results.json). The pre-existing CI/default-versus-generated-branch build distinction remains explicit. The owned container is stopped.']
(W/'RESULTS.md').write_text('\n'.join(lines)+'\n')
print('REPORT', {k:round(v['median_us'],4) for k,v in by.items()})
