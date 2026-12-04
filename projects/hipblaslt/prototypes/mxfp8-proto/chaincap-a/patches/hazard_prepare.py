"""Fix exact audited custom sources with every hazscan rule; retain shipped baselines."""
import hashlib,importlib.util,json,os,shutil,tempfile
from pathlib import Path
W=Path('/workspace');os.chdir(W)
assert shutil.disk_usage('/').free>=100*2**30
scanner=Path('/workspace/patches/hazscan.py')
spec=importlib.util.spec_from_file_location('hazscan',scanner);hz=importlib.util.module_from_spec(spec);spec.loader.exec_module(hz)
ledger=json.loads(Path('/workspace/specs/hazard-input.json').read_text())['scans']
audit=json.loads((W/'specs/kernel-audit.json').read_text());manifest=json.loads((W/'specs/manifest.json').read_text())
fixed=W/'fixed';fixed.mkdir(exist_ok=True);entries=[]
for e in audit:
 src=Path(e['assembly']);assert hashlib.sha256(src.read_bytes()).hexdigest()==e['sha256']
 scan=next(x for x in ledger if x['sha256']==e['sha256'])
 baseline=any(v.split('=',1)[0]=='tuned' and v.split(':')[1]==str(src) for r in manifest for v in r['variants'])
 row=dict(original=str(src),original_sha256=e['sha256'],sites_before=scan['sites'],counts_before=scan['counts'],as_shipped=baseline,scanner_sha256=hashlib.sha256(scanner.read_bytes()).hexdigest())
 if scan['sites'] and not baseline:
  dst=fixed/(e['study']+'-'+e['sha256'][:12]+'.s')
  with tempfile.TemporaryDirectory(dir=fixed) as td:
   old=tempfile.tempdir;tempfile.tempdir=td
   try:
    row['fix']=hz.fix(src,dst);s=hz.scan(dst)
   finally:tempfile.tempdir=old
  assert s['sites']==0 and s['pk_f32_invalid_opsel']==0,s
  row.update(fixed=str(dst),fixed_sha256=hashlib.sha256(dst.read_bytes()).hexdigest(),sites_after=s['sites'],warnings_after=s['warnings'])
  for r in manifest:
   for i,v in enumerate(r['variants']):
    if v.split(':')[1]==str(src):r['variants'][i]=v.replace(str(src),str(dst))
 entries.append(row);print(src.name,row['sites_before'],'fixed' if 'fixed' in row else 'as shipped' if baseline else 'clean',flush=True)
(W/'specs/hazard-audit.json').write_text(json.dumps(entries,indent=2)+'\n')
(W/'specs/manifest-fixed.json').write_text(json.dumps(manifest,indent=2)+'\n')
