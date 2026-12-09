# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
from pathlib import Path
import sys,json,os,re,subprocess as sp,hashlib
W=Path('/workspace');sys.path.insert(0,str(W/'patches'));import hazscan;from bare_capture import loadcap
cap=loadcap('results/cap/hipbmm-'+sys.argv[1]);t=sp.check_output(['/opt/rocm/llvm/bin/llvm-objdump','-t',str(cap.elf)],text=True)
names=[m[1] for m in re.finditer(r'[0-9a-f]{16}\s.*\sF\s+\.text\s+[0-9a-f]+\s+(?:\.\w+\s+)?(\S+)$',t,re.M)];names=[n for n in names if 'MXAE8B32_MXBE8B32' in n];names.sort(key=lambda n:('_PGR2_' not in n,'_USI1_' not in n,n));out=[];seen=set();target={('valu-mfma-src','v_perm_b32','v_mfma_scale_f32_16x16x128_f8f6f4'),('valu-sgpr-valu','v_readfirstlane_b32','v_cvt_f32_u32_e32')}
for name in names:
 os.environ['HZ_SYM']=name;a=hazscan.scan(cap.elf);pairs=set()
 for hit in a['hits']:
  for rule,p in hit.get('producer',{}).items():pairs.add((rule,p[1].split()[0],hit['text'].split()[0]))
 seen|=pairs;out.append(dict(kernel=name,scan=a,pairings=sorted(pairs)));(W/'results/shipped-hazard-patterns.json').write_text(json.dumps(dict(elf_sha256=hashlib.sha256(Path(cap.elf).read_bytes()).hexdigest(),scans=out,all_pairings=sorted(seen),missing_target=sorted(target-seen)),indent=2)+'\n');print('SHIPPED',len(out),len(names),sorted(target-seen),flush=True)
 if not target-seen:break
print('SHIPPED_DONE',len(out),sorted(target-seen),flush=True)
