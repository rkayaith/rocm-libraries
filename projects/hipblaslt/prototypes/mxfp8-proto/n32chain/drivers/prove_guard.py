# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
from pathlib import Path
import subprocess,json,hashlib,difflib,os,sys
sys.path.insert(0,'/workspace/patches');import hazscan
p=Path('/prototypes/round8/casefix/kernels/hazard-fixed/32_1280_4096-s4096_d3lfehrab.s');old=p.read_text()
a=old.index('/* fast-path lean epilogue (hoisted setup) */');b=old.index('s_endpgm',a);s=old[a:b]
for n in range(32,36):
 import re
 s,num=re.subn(f'v_cvt_pk_bf16_f32 v{n},[^\n]*',f'v_mov_b32 v{n}, 0x7fc17fc1 // diagnostic: poison ONLY the guarded fast-path store',s);assert num==1
raw=Path('kernels/guard-poison-raw.s');raw.write_text(old[:a]+s+old[b:]);q=Path('kernels/guard-poison.s');audit=hazscan.fix(raw,q);raw.unlink();assert not audit['remaining']
q.with_suffix('.diff').write_text(''.join(difflib.unified_diff(old.splitlines(True),q.read_text().splitlines(True))))
env=dict(os.environ,ASMLAB_T='32',ASMLAB_H1='1280',ASMLAB_H2='4096',RT_XROT='1',RT_SLOTS='4',RT_REPEAT='20',RT_STRESS='300',RT_BUS='98')
subprocess.run(['python','patches/rt.py','check','results/cap/hipbmm-32_1280_4096','--out','results/guard-proof.json','--v',f'wrong_guard=p:/workspace/{q}:128:0:block=128,info0=1','--v',f'correct_guard=p:/workspace/{q}:128:0x40010001:block=128,info0=0,cap=/prototypes/round7/s4096/results/cap/w2n4'],env=env,check=True)
r=json.loads(Path('results/guard-proof.json').read_text());assert r['check']['wrong_guard']['ok'] and not r['check']['correct_guard']['ok']
Path('specs/emitter-jump.json').write_text(json.dumps(dict(parent=str(p),parent_sha256=hashlib.sha256(p.read_bytes()).hexdigest(),identical_parent_r7=hashlib.sha256(Path('/prototypes/round8/casefix/kernels/hazard-fixed/32_1280_4096-s4096b_r7.s').read_bytes()).hexdigest(),poison_sha256=hashlib.sha256(q.read_bytes()).hexdigest(),hazard_fix=audit,wrong_guard_fast_store_reached=False,correct_guard_fast_store_reached=True,explanation='The first chain fell back: info1=0 does not match the explicitly checked 0x40010001. The source bytes are identical, so the old timing jump was a launch defect. The new chain restores the original capture and guard word from the specialized-prologue row onward.'),indent=2)+'\n');print('GUARD_DEFECT_PROVEN',flush=True)
