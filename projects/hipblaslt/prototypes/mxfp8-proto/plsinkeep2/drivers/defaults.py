# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
from pathlib import Path
import json,sys,subprocess as sp,hashlib
W=Path('/workspace');rs=[]
for fn in sys.argv[1:]:rs+=json.loads((W/fn).read_text())
audit=[]
for r in rs:
 ps=list((W/'results').glob(r['id']+'-*-r[1-6].json'));assert ps
 ds=[json.loads(p.read_text()) for p in ps];vs=[d['variants']['prod'] for d in ds];assert len({v['hsaco_sha256'] for v in vs})==1;assert len({v['kernel'] for v in vs})==1
 v=vs[0];p=Path(v['hsaco']);assert p.exists(),p;assert hashlib.sha256(p.read_bytes()).hexdigest()==v['hsaco_sha256'];out=W/'kernels'/f'{r["shape"]}-prod.disasm'
 data=sp.check_output(['/opt/rocm/llvm/bin/llvm-objdump','--disassemble','--mcpu=gfx950','--disassemble-symbols='+v['kernel'],str(p)],text=True);assert v['kernel']+'>:' in data;out.write_text(data)
 audit.append(dict(shape=r['shape'],kernel=v['kernel'],hsaco_sha256=v['hsaco_sha256'],source_sha256=hashlib.sha256(out.read_bytes()).hexdigest(),path=str(out.relative_to(W))))
(W/'results/default-identity.json').write_text(json.dumps(audit,indent=2)+'\n');print('DEFAULT_IDENTITIES',len(audit))
