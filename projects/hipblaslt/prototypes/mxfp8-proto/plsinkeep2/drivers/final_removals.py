# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
from pathlib import Path
import re,json,hashlib
W=Path(__file__).resolve().parents[1];rs=json.loads((W/'specs/manifest.json').read_text());r=next(r for r in rs if r['M']==25600);parent=r['final'];p=W/'kernels'/f'{r["shape"]}-{parent}.s';v=next(v for v in r['variants'] if v['label']==parent)
for kind in ['storehint','xcc']:
 s=p.read_text()
 if kind=='storehint':
  a=s.index('label_KEEP_SpecializedEligible:');b=s.index('label_KEEP_Generic_DTV:',a);q,n=re.subn(r'^(buffer_store_dwordx4[^\n]*)$',r'\1 nt',s[a:b],flags=re.M);assert n==2;s=s[:a]+q+s[b:]
 else:
  for a,b in [('s_lshr_b32 s97, s[sgprWorkGroup0], 3','s_lshr_b32 s97, s[sgprWorkGroup0], 1'),('s_and_b32 s98, s[sgprWorkGroup0], 7','s_and_b32 s98, s[sgprWorkGroup0], 1'),('s_mul_i32 s98, s98, 25','s_mul_i32 s98, s98, 100'),('s_lshr_b32 s2, s13, 3','s_lshr_b32 s2, s13, 1'),('s_and_b32 s3, s13, 7','s_and_b32 s3, s13, 1'),('s_mul_i32 s3, s3, 25','s_mul_i32 s3, s3, 100')]:assert s.count(a)==1,a;s=s.replace(a,b)
 label='probe_remove_'+kind;out=W/'kernels'/f'{r["shape"]}-{label}.s';out.write_text(s);spec=v['spec'].replace(parent+'=',label+'=',1).replace(str(p).replace(str(W),'/workspace'),str(out).replace(str(W),'/workspace'))
 if kind=='xcc':spec=spec.replace('p32=8/0x40080010','p32=8/0x40020010')
 r['variants'].append(dict(v,label=label,spec=spec,sha256=hashlib.sha256(s.encode()).hexdigest(),diagnostic_only=True,compared_to=parent,kernel_path=str(out.relative_to(W))))
r['id']='plsinkeep2-final-minimal-audited-32_6144_25600' if parent=='plain_output_store' else 'plsinkeep2-final-audited-32_6144_25600';(W/'specs/manifest.json').write_text(json.dumps(rs,indent=2)+'\n');print('FINAL_REMOVALS_BUILT')
