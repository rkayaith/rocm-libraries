from pathlib import Path
import json,hashlib,os,sys
from generate import build
w=Path('/workspace');rows=[]
for mode in (1,0):
 asm,k=build([],mode);sha=hashlib.sha256(asm.encode()).hexdigest();p=w/'results'/('inherited-all-off-plsin'+str(mode)+'.s');p.write_text(asm)
 expected=hashlib.sha256((w/'chain17-kernels'/('all-off-plsin'+str(mode)+'.s')).read_bytes()).hexdigest();assert sha==expected,(mode,sha,expected);rows.append(dict(plsin=mode,sha256=sha,match=True))
(w/'results/all-off-identity.json').write_text(json.dumps(rows,indent=2));print('ALL_OFF_MATCH',rows)
