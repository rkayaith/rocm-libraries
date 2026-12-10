"""Record exact measured parent/child SHA256 and diffs after hazard fixes."""
from pathlib import Path
import json,hashlib,difflib
W=Path(__file__).resolve().parents[1];r=json.loads((W/'specs/manifest-n128.json').read_text())[0];rows=[];prev=None
for q in r['path_rows']:
 p=W/q['kernel_path'];data=p.read_bytes();sha=hashlib.sha256(data).hexdigest();label=q['label']
 if label=='prod':continue
 parent=W/'inputs/n128raw'/('128_5120_1152-'+label+'.s') if label in ['initm128_tuned','initm128_base'] else prev
 before=parent.read_text();rel='diffs/'+p.stem+'.diff';(W/rel).write_text(''.join(difflib.unified_diff(before.splitlines(True),data.decode().splitlines(True),fromfile=str(parent.relative_to(W)),tofile=q['kernel_path'])))
 rows.append(dict(label=label,source=q['kernel_path'],sha256=sha,parent_source=str(parent.relative_to(W)),parent_sha256=hashlib.sha256(parent.read_bytes()).hexdigest(),diff=rel,generated_revision='0dc576dd7fcbe34f99044e09748805557abd2e05',reviewed_revision='eafad7f0fd15d6caf5130b3f538fe83a966cfd0a'))
 prev=p
(W/'specs/attributed-lineage.json').write_text(json.dumps(rows,indent=2)+'\n');print('ATTRIBUTED_LINEAGE',len(rows))
