"""Export compact source diffs without copying original assembly or captures."""
import difflib,hashlib,json,shutil
from pathlib import Path
W=Path('/workspace');assert shutil.disk_usage('/').free>=100*2**30
D=W/'patches/hazard-diffs';D.mkdir(exist_ok=True)
for e in json.loads((W/'specs/hazard-audit.json').read_text()):
 if 'fixed' not in e:continue
 a=Path(e['original']).read_bytes();b=Path(e['fixed']).read_bytes()
 assert hashlib.sha256(a).hexdigest()==e['original_sha256'] and hashlib.sha256(b).hexdigest()==e['fixed_sha256']
 diff=''.join(difflib.unified_diff(a.decode().splitlines(True),b.decode().splitlines(True),fromfile=e['original'].split('/round7/',1)[1],tofile='fixed/'+Path(e['fixed']).name))
 (D/(Path(e['fixed']).stem+'.patch')).write_text(diff)
print('Exported',len(list(D.glob('*.patch'))),'fix diffs')
