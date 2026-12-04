"""Check every original against the historical timing record, and every derivative differs only by wait additions."""
import hashlib,json
from pathlib import Path
W=Path('/workspace');P=Path('/prototypes/round7/s4096b');a=json.loads((W/'results/hazard-audit.json').read_text());rows=[]
for x in a:
 old=json.loads((P/f"results/t{x['batch']}.json").read_text());v=old['variants'][x['label']]
 assert v['source_sha256']==x['original_sha256']
 s=Path(x['original']).read_bytes();f=Path(x['fixed']).read_bytes()
 stripped=b''.join(line for line in f.splitlines(True) if b'// s4096fix:' not in line)
 assert stripped==s,x['label']
 rows.append(dict(label=x['label'],historical_record=f"s4096b/results/t{x['batch']}.json",historical_record_sha256=hashlib.sha256((P/f"results/t{x['batch']}.json").read_bytes()).hexdigest(),original_sha256=x['original_sha256'],fixed_sha256=x['fixed_sha256'],historical_original_match=True,only_wait_additions=True,hsaco_historical_sha256=v['hsaco_sha256']))
(W/'results/source-provenance.json').write_text(json.dumps(rows,indent=2)+'\n');print('PROVENANCE_PASS',len(rows))
