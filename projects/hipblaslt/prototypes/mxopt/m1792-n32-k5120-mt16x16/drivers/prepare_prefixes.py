# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Export commit prefixes locally; run prefix_generate.py through the persistent remote shell."""
from pathlib import Path
import subprocess as sp,tarfile,io,json
W=Path(__file__).resolve().parents[1];C=W/'checkout';P='projects/hipblaslt/tensilelite/'
opts=['custom-store-epilogue','specialized-prologue','kernarg-preload-loads','AIHPBLAS-5998-preshuffle','preshuffle-to-registers','prologue-trim','copy-issue-order'];available=[];records=[]
commits=sp.check_output(['git','-C',str(C),'log','--reverse','--format=%H %s','0dc576dd7fc..HEAD'],text=True).splitlines()
for line in commits:
 sha,sub=line.split(' ',1);opt=next((o for o in opts if sub.startswith('mxopt '+o+':')),None)
 if not opt:continue
 available.append(opt);root=W/'prefixes'/opt
 data=sp.check_output(['git','-C',str(C),'archive',sha,P])
 with tarfile.open(fileobj=io.BytesIO(data)) as ar:
  for m in ar:
   if m.isfile() and m.name.endswith('.py'):
    p=root/m.name;p.parent.mkdir(parents=True,exist_ok=True);p.write_bytes(ar.extractfile(m).read())
 records.append(dict(sha=sha,opt=opt,available=list(available)))
(W/'specs/prefixes.json').write_text(json.dumps(records,indent=2)+'\n')
print('PREFIX_EXPORT',len(records))
