# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""CPU-only source regeneration and identity checks for coordinator review round 2."""
from pathlib import Path
import os,subprocess as sp,json
W=Path(__file__).resolve().parents[1];os.chdir(W)
def run(script,**env):sp.run(['python','-B','drivers/'+script],env=dict(os.environ,**env),check=True)
def load(p):return json.loads(Path(p).read_text())
run('generate.py',CONV_OUTPUT='review2',CONV_RECORD='review2.json')
a=load('evidence/span-trim.json');b=load('evidence/review2.json');assert len(a)==len(b)==40 and all((x['M'],x['label'],x['mode'],x['sha256'])==(y['M'],y['label'],y['mode'],y['sha256']) for x,y in zip(a,b))
run('generate.py',CONV_SOURCE_ROOT='/workspace/baseline-source',CONV_ALL_OFF='1',CONV_OUTPUT='review2-alloff-baseline',CONV_RECORD='review2-alloff-baseline.json')
run('generate.py',CONV_ALL_OFF='1',CONV_OUTPUT='review2-alloff-candidate',CONV_RECORD='review2-alloff-candidate.json')
a=load('evidence/review2-alloff-baseline.json');b=load('evidence/review2-alloff-candidate.json');assert len(a)==len(b)==40 and all(x['sha256']==y['sha256'] for x,y in zip(a,b))
run('verify_accepted.py',MXBASE_RUN='review2-v6');accepted=load('verification/review2-v6.json');assert len(accepted)==192 and all(x['match'] for x in accepted)
run('prefix_generate.py');prefix=load('evidence/prefix-checks.json');assert len(prefix)==7 and all(x['identical'] for x in prefix)
Path('evidence/review2-checks.json').write_text(json.dumps(dict(cpu_only=True,source_kernels_byte_identical=40,all_off_identical=40,accepted_outputs_identical=192,prefixes=prefix,gpu_workloads=0),indent=2)+'\n');print('REVIEW2_CPU_PASS',flush=True)
