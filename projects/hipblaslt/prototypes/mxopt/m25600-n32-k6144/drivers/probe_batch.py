# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
from pathlib import Path
import sys,json
sys.argv=['batch','specs/round2-tail-screen.json']
exec((Path(__file__).with_name('batch.py')).read_text().split('for r in rows:')[0])
before=wait_idle()
out='results/round2-runtime-path-probe.json'
ret,ss=invoke(['python','patches/rt.py','check','results/cap/hipbmm-32_6144_25600','--out',out,'--v','probe=pc:/workspace/generated-round2-pathprobe/term_trim-plsin1.s:200:0:asis=1,asisgrid=1,block=256,p32=8/0x40080010'],dict(ASMLAB_T=32,ASMLAB_H1=6144,ASMLAB_H2=25600,RT_XROT=1,RT_SLOTS=4,RT_BUS='85',RT_REPEAT=1,RT_STRESS=1),out.replace('.json','.log'))
after=wait_idle()
assert not any(not p['ours'] and p['vram'] for s in [before,*ss,after] for p in s['procs'])
print('PROBE_RETURN',ret,flush=True)
if Path(out).exists():print(json.loads(Path(out).read_text()).get('check'),flush=True)
