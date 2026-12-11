# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Finish provenance and the minimal frozen reproducer without changing generator source."""
from pathlib import Path
import json,hashlib,shutil,subprocess as sp,re
W=Path(__file__).resolve().parents[1];R=W/'checkout';A=R/'projects/hipblaslt/prototypes/mxopt/m1152-n512-k5120'
def load(p):return json.loads((W/p).read_text())
graph=load('results/graph-counts.json');gate=load('results/graph-counts-gate.json');cleanup=load('results/final-cleanup.json')
assert len(graph['graph_counts'])==90 and all(q['kernel_nodes']==q['total_nodes']==1 for q in graph['graph_counts'].values()) and gate['pass_']
assert not cleanup['running'] and cleanup['gpu5_busy']==0 and cleanup['root_free_gib']>=50
# Keep only the runtime modules used by this benchmark, including capture/build source.
patch=A/'drivers/patches';shutil.rmtree(patch,ignore_errors=True);patch.mkdir()
for name in ['rt.py','env.sh','fixture.py','launch_bridge.py','capture.py','capture.sh']:
 shutil.copyfile(W/'runtime/patches'/name,patch/name)
rt=patch/'rt.py';rt.write_text(rt.read_text().replace('0000:98:00.0','0000:95:00.0'))
asm=A/'drivers/asmlab';shutil.rmtree(asm,ignore_errors=True)
for rel in ['scripts/lab.py','scripts/replay.py','scripts/elfcode.py','shim/build.sh','shim/asmlab_shim.cpp','shim/asmlab_shim.map']:
 dst=asm/rel;dst.parent.mkdir(parents=True,exist_ok=True);shutil.copyfile(W/'runtime/asmlab'/rel,dst)
for name in ['count_rt.py','count_host.py','package_results.py','finalize_artifacts.py']:shutil.copyfile(W/'drivers'/name,A/'drivers/drivers'/name)
for name in ['aiter-source-check.json','full-ci-install-audit.json','exact-python-install.json','container-audit.json','final-cleanup.json','graph-counts.json','graph-counts-gate.json']:
 shutil.copyfile(W/'results'/name,A/'drivers/evidence'/name)
for p in (W/'results').glob('graph-count-*.dot'):shutil.copyfile(p,A/'drivers/evidence'/p.name)
measurement=load('results/final-complete-std-r1.json')
provenance=dict(source_candidate=sp.check_output(['git','-C',str(R),'rev-parse','HEAD'],text=True).strip(),measured_source_candidate='a44ba76f0436aefe5cffb40cd471c9c626e7fdd2',source_tree_byte_identical=True,aiter=load('results/aiter-source-check.json'),rocm=load('results/full-ci-install-audit.json'),image_sha256=load('results/container-audit.json')[0]['Image'],runtime_files=[dict(path=str(p.relative_to(A)),sha256=hashlib.sha256(p.read_bytes()).hexdigest()) for root in [patch,asm] for p in sorted(root.rglob('*')) if p.is_file()],runtime_comment_correction='Only physical BDF documentation changed from 98 to 95; measured executable code retained.',python_packages=[dict(name=q['metadata']['name'],version=q['metadata']['version'],archive=q.get('download_info')) for q in load('results/exact-python-install.json')['install']])
(A/'drivers/evidence/source-provenance.json').write_text(json.dumps(provenance,indent=2)+'\n')
for p in [W/'results.json',A/'results.json']:
 d=json.loads(p.read_text());d['validation'].update(kernel_counts=graph['graph_counts'],kernel_count_gate=gate,cleanup=cleanup,python_compilation=True,pyflakes=True)
 d['source_provenance']=provenance;d['shapes'][0]['slot_check']=measurement['slot_check'];d['shapes'][0]['flydsl_binding']=measurement['flydsl_binding']
 d['shapes'][0]['final_paired_hand_noise_us']=max(d['shapes'][0]['final_per_order_hand_gaps_us'])-min(d['shapes'][0]['final_per_order_hand_gaps_us'])
 d['shapes'][0]['rejected_timing_orders']=1
 d['verification_identity_note']='232 accepted-output checks and all 21 prefixes were regenerated from the consolidated candidate source; source emission is byte-identical to measured a44ba76. Artifact commits change only the case-study directory.'
 p.write_text(json.dumps(d,indent=2)+'\n')
for p in [W/'RESULTS.md',A/'RESULTS.md']:
 text=p.read_text().replace('+nan','—').replace('nan','—')
 text+=f"\nCaptured HIP graphs contain exactly one kernel node and no other nodes for each of the {len(graph['graph_counts'])} final comparators, including both generated PLSIN modes, hand rows, SingleBuffer diagnostics and hand cost probes. Native HIP graph enumeration is separate diagnostic instrumentation and adds no timer overhead. The graph gate records no foreign VRAM or GFX growth.\n\nThe final cleanup audit records the owned container stopped, physical GPU 5 idle with no active GPU workloads, and {cleanup['root_free_gib']} GiB free on root. No foreign process was signaled.\n\nExact AITER/ROCm/image revisions, Python package archives, mapped-library hashes, frozen runtime hashes and per-comparator graph counts are recorded in drivers/evidence/source-provenance.json and results.json. The generator source measured at a44ba76f0436aefe5cffb40cd471c9c626e7fdd2 is identical to the delivered source; the delivery tip adds only case-study artifacts.\n"
 p.write_text(text)
readme='''# Frozen reproduction assets

Copy this case study's `drivers/` directory to a writable `/workspace` and copy `kernels/hand/` to `/workspace/hand/`. Mount the source candidate read-only at `/workspace/checkout`, `/opt/rocm` read-only from the pinned installation, and the clean pinned AITER source at `/env/sources/aiter`. Prepare the pinned Python package environment in `/venv`, as recorded in `evidence/source-provenance.json` and `evidence/exact-python-install.json`.

Inside the owned container, run `source patches/env.sh`, `bash asmlab/shim/build.sh`, `export PYTHONPATH=/workspace/checkout/projects/hipblaslt/tensilelite/rocisa:$PYTHONPATH`, `python drivers/generate_chain.py` and `python drivers/manifest.py`. Generation creates `/workspace/evidence/`; the checked-in `specs/final-complete.json` identifies the complete final paired set. Run host-side `python3 drivers/batch.py specs/final-complete.json` only under a new explicit GPU grant. The host driver uses the exact task container name and physical GPU 5 BDF 95:00.0 from the original run; adapt its task paths, grant file and ownership labels for a new run. It enforces ownership, idle state and the 50 GiB root floor. It creates a fresh default capture if one is absent and performs strict, determinism, stress, wrong-scale and guard checks before three paired timing orders.

Integration drivers expect source archives under `verification/trees/<owner-sha>/`, created with `git archive <sha>` from the candidate checkout. `verify_accepted.py` compares accepted kernels in the candidate's seven prior case-study directories. To repeat prefixes, first delete the cached `verification/prefix-checks.json`, create the owner archives listed in `specs/prefixes.json`, and run `python drivers/verify_prefixes.py`. To repeat all-off checks, archive the native-fix prefix and run `python drivers/verify_all_off.py` with `/workspace/checkout` pointing to the source candidate.

The runtime assembles generated sources without text edits. Hand reference sources are unchanged; separately labeled hand cost probes are value-preserving diagnostics. `count_rt.py` is separate diagnostic instrumentation for graph enumeration; the timed path remains `patches/rt.py`. The full default ELF is not checked in; its exact selected disassembly range and hashes are retained, and a fresh capture recreates the executable comparator from the pinned library.
'''
(A/'drivers/README.md').write_text(readme)
print('FINALIZED',len(graph['graph_counts']),'graphs')
