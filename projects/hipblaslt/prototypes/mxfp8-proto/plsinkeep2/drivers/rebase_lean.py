# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Drop lean epilogue recovery and rebase later scale/loop steps on fused stores."""
from pathlib import Path
import re,json,hashlib,difflib
W=Path(__file__).resolve().parents[1];p=W/'kernels/32_6144_25600-n25600_dtv3.s';s=p.read_text();a=s.index('/* DTV iteration 23 */');x=s.index('/* NLL_C1_FUSED start */',a);y=s.index('s_endpgm\n',x)+len('s_endpgm\n');gen=s[x:y]
labels=['n25600_cs','n25600_dec','n25600_early','n25600_spre','n25600_look','n25600_order']
r=next(r for r in json.loads((W/'specs/manifest.json').read_text()) if r['M']==25600)
for label in labels:
 p=W/'kernels'/f'{r["shape"]}-{label}.s';s=p.read_text();a=s.index('/* DTV iteration 23 */');x=s.index('/* NLL_C1_FUSED start */',a);y=s.index('s_endpgm\n',x)+len('s_endpgm\n');old=s[x:y];mf=iter(re.findall(r'^v_mfma_scale[^\n]*',old,re.M));body=re.sub(r'^v_mfma_scale[^\n]*',lambda m:next(mf),gen,flags=re.M);out=s[:x]+body+s[y:];p.write_text(out);p.with_suffix('.lean-rebase.diff').write_text(''.join(difflib.unified_diff(s.splitlines(True),out.splitlines(True),fromfile='lean/'+p.name,tofile='kernels/'+p.name)))
 for v in r['variants']:
  if v['label']==label:v['sha256']=hashlib.sha256(out.encode()).hexdigest()
rows=json.loads((W/'specs/manifest.json').read_text());r['variants']=[v for v in r['variants'] if v['label']!='n25600_lean'];r['path_rows']=[q for q in r['path_rows'] if q['label']!='n25600_lean'];rows=[r if x['M']==25600 else x for x in rows];(W/'specs/manifest.json').write_text(json.dumps(rows,indent=2)+'\n');print('LEAN_REBASED',labels)
