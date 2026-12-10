# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Run optional argument probes under the same host resource gates."""
from pathlib import Path
import sys
sys.argv=['batch','specs/round2-fallback-mapping.json']
exec((Path(__file__).with_name('batch.py')).read_text().split('for r in rows:')[0])
for mode in [1,0]:
 disk();before=wait_idle()
 env=dict(ASMLAB_T=32,ASMLAB_H1=6144,ASMLAB_H2=25600,RT_XROT=1,RT_SLOTS=4,RT_BUS='85',RT_REPEAT=20,RT_STRESS=300)
 out=f'results/round2-optional-features-plsin{mode}.json'
 ret,samples=invoke(['python','drivers/fallback_features.py',f'/workspace/generated-round2-panel-base/term_trim-plsin{mode}.s',out],env,out.replace('.json','.log'))
 after=wait_idle();assert ret==0,(mode,ret)
 assert all(not any(not q['ours'] and q['vram'] for q in s['procs']) for s in [before,*samples,after])
 print('OPTIONAL_FEATURES_PASS',mode,flush=True)
