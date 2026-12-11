"""Archive only Python generator source for consolidated prefix checks."""
from pathlib import Path
import json,subprocess as sp,tarfile,io
W=Path(__file__).resolve().parents[1];R=W/'checkout'
records=json.loads((W/'evidence/consolidated-commits.json').read_text());used={q['opt'] for q in json.loads((W/'specs/generation.json').read_text()) if q['opt']};allowed=set();out=[]
for q in records:
 if q['opt']:allowed.add(q['opt'])
 if q['opt'] in used|{'native-fix'}:out.append(dict(sha=q['sha'],subject=q['subject'],opt=q['opt'],allowed=sorted(allowed)))
(W/'specs/prefixes.json').write_text(json.dumps(out,indent=2)+'\n')
with tarfile.open(W/'evidence/round2-small-prefixes.tar','w') as outer:
 for q in out:
  data=sp.check_output(['git','-C',str(R),'archive',q['sha'],'projects/hipblaslt/tensilelite/tensilelite'])
  with tarfile.open(fileobj=io.BytesIO(data)) as inner:
   for m in inner:
    if m.isfile() and m.name.endswith('.py') and '/Tests/' not in m.name and '/CustomKernels/' not in m.name:
     content=inner.extractfile(m).read();m.name='verification/trees/'+q['sha']+'/'+m.name;outer.addfile(m,io.BytesIO(content))
print('PREFIXES',len(out),(W/'evidence/round2-small-prefixes.tar').stat().st_size,flush=True)
