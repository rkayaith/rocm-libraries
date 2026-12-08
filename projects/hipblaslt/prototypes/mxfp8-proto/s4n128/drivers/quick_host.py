# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
from pathlib import Path
import json,sys
w=Path(__file__).resolve().parents[1];ns=dict(__file__=str(w/'drivers/batch.py'),__name__='quick');sys.argv=[sys.argv[0],'specs/status-manifest.json'];exec(compile((w/'drivers/batch.py').read_text().split('for r in rows:')[0],'prelude','exec'),ns)
r=ns['rows'][0];vs=[v for v in r['variants'] if v['label'] in ['f2_generated','f3_fp','f12_fin']];args=sum((['--v',v['spec']] for v in vs),[]);env=dict(ASMLAB_T=128,ASMLAB_H1=1280,ASMLAB_H2=4096,RT_SLOTS=4,RT_XROT=1,RT_BUS='e5',RT_REPEAT=1)
cap='results/cap/generation-m4096n128k1280';before=ns['wait_idle']();ret,ss=ns['invoke'](['python','patches/rt.py','check',cap,'--out','results/quick.json','--quick',*args],env,'results/quick.log');after=ns['wait_idle']();(w/'results/quick-gate.json').write_text(json.dumps(dict(returncode=ret,before=before,samples=ss,after=after),indent=2)+'\n');print('QUICK_RETURN',ret)
