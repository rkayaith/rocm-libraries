# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
from pathlib import Path
import sys,re,json,copy
import preserve2048 as p
W=p.W;r=json.loads((W/'specs/n2048-dump.json').read_text())[0];v=r['variants'][0];s=(W/'inputs/original-kernels/2048_5120_1152-decoupled_barriers.s').read_text()
ms=list(re.finditer(r'^v_mfma[^\n]+',s[:s.index('label_SkipToEnd:')],re.M))[-24:];a=ms[0].start();b=ms[-1].end();dst=s[:a]+p.restore(False)+s[a:];f=W/'kernels/diag-restoreorig.s';f.write_text(dst)
# Original all-math schedule followed by the remapped optimized-store body.
new=(W/'kernels/diag-allmath.s').read_text();x=new.index('/* all math before store diagnostic */');y=new.index('label_SkipPreloopGR:',x);store=re.sub(r'^v_mfma[^\n]+\n','',new[x:y],flags=re.M)
c=s.index('/* n2048b: direct lean store');d=s.index('s_endpgm',c)+len('s_endpgm');dst=s[:c]+store+s[d:];(W/'kernels/diag-orignewstore.s').write_text(dst)
r['variants']=[dict(v,label=n,spec=n+'='+v['spec'].split('=',1)[1].replace('/workspace/kernels/2048_5120_1152-decoupled_barriers.s','/workspace/kernels/diag-'+n+'.s')) for n in ['restoreorig','orignewstore']]+[r['variants'][-1]]
(W/'specs/diag-isolate.json').write_text(json.dumps([r],indent=2)+'\n')
