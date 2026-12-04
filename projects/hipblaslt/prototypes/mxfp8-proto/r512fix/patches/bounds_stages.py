# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Investigate the legacy SW tail after the owned diagnostic timing queue."""
from pathlib import Path
import json,subprocess as sp,time,os,shutil
W=Path(__file__).resolve().parents[1];C='rkayaith-aiter-custom-hipblaslt-image-proto-r7-r512fix'
pid=int((W/'results/owned-diagnostic-stage-runner-pid.txt').read_text())
while Path(f'/proc/{pid}').exists():time.sleep(10)
assert shutil.disk_usage('/').free>=100*2**30
with open(W/'results/compact-validation.log','w') as log:
    p=sp.Popen(['python3','-u','patches/validate.py'],cwd=W,env=dict(os.environ,VALIDATION_FILE='specs/bounds-rechecks.json'),stdout=log,stderr=sp.STDOUT)
    (W/'results/owned-compact-validation-pid.txt').write_text(str(p.pid)+'\n');ret=p.wait()
assert ret==0 and 'FAILED' not in (W/'results/compact-validation.log').read_text()
r=json.loads((W/'specs/compact-bounds.json').read_text())[0]
proof=[]
for pad in [0,7,8,16]:
    assert shutil.disk_usage('/').free>=100*2**30
    tag=f'compact-original-sw-pad{pad}'
    cmd=['docker','exec','-e','HIP_VISIBLE_DEVICES=0','-e',f'RT_GUARD=SW:{pad}','-e','RT_BUS=88','-e','RT_REPEAT=20','-e','RT_STRESS=300','-e','RT_XROT=1',C,'bash','-c',f'export ASMLAB_T=32 ASMLAB_H1=5120 ASMLAB_H2=1792; source asmlab/scripts/env.sh >/dev/null 2>&1; exec python3 patches/rt.py check results/cap/hipbmm-32_5120_1792 --no-real --out results/guard/{tag}.json "$@"','bounds','--v',r['original_spec']]
    with open(W/f'results/guard/{tag}.log','w') as log:
        p=sp.Popen(cmd,stdout=log,stderr=sp.STDOUT);(W/'results/owned-bounds-probe-pid.txt').write_text(str(p.pid)+'\n');ret=p.wait()
    proof.append(dict(pad_bytes=pad,returncode=ret,record=f'results/guard/{tag}.json',log=f'results/guard/{tag}.log'));print('SW_PAD',pad,'return',ret,flush=True);time.sleep(5)
assert proof[0]['returncode']!=0 and proof[1]['returncode']!=0 and proof[2]['returncode']==0 and proof[3]['returncode']==0,proof
tag='compact-fixed-vs-original-pad8'
cmd=['docker','exec','-e','HIP_VISIBLE_DEVICES=0','-e','RT_GUARD=X,SX,W,SW:8','-e','RT_BITWISE_BASE=bounded=frozen','-e','RT_BUS=88','-e','RT_REPEAT=20','-e','RT_STRESS=300','-e','RT_XROT=1',C,'bash','-c',f'export ASMLAB_T=32 ASMLAB_H1=5120 ASMLAB_H2=1792; source asmlab/scripts/env.sh >/dev/null 2>&1; exec python3 patches/rt.py check results/cap/hipbmm-32_5120_1792 --no-real --out results/guard/{tag}.json "$@"','bounds','--v','bounded='+r['spec'].split('=',1)[1],'--v','frozen='+r['original_spec'].split('=',1)[1]]
with open(W/f'results/guard/{tag}.log','w') as log:
    p=sp.Popen(cmd,stdout=log,stderr=sp.STDOUT);(W/'results/owned-bounds-probe-pid.txt').write_text(str(p.pid)+'\n');ret=p.wait()
assert ret==0
d=json.loads((W/f'results/guard/{tag}.json').read_text());assert d['check']['bounded']['bitwise_equal_frozen']
(W/'results/compact-bounds-proof.json').write_text(json.dumps(dict(role='SW',overread_bytes=8,probes=proof,fixed_sha256=r['sha256'],original_sha256=r['original_sha256'],bitwise_record=f'results/guard/{tag}.json'),indent=2)+'\n')
print('BOUNDS_STAGES_FINISHED',flush=True)
