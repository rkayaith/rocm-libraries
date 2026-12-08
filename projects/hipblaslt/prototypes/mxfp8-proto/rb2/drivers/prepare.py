# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
from pathlib import Path
import json,copy,hashlib,subprocess,re,difflib
W=Path(__file__).resolve().parents[1];B=W.parent;G=B/'branchgen'
read=lambda p:json.loads(p.read_text())
sha=lambda p:hashlib.sha256(p.read_bytes()).hexdigest()
s=next(r for r in read(G/'results.json')['shapes'] if r['M']==1152 and r['N']==128)
(W/'specs').mkdir(exist_ok=True);(W/'kernels').mkdir(exist_ok=True);(W/'ports').mkdir(exist_ok=True);(W/'inputs').mkdir(exist_ok=True)
(W/'specs/frozen-shape.json').write_text(json.dumps(s,indent=2)+'\n')
manifest=next(r for r in read(B/'mi355prep/specs/manifest.json') if r['M']==1152 and r['N']==128)
vm={v['label']:v for v in manifest['variants']}
repo=W/'checkout';assert subprocess.check_output(['git','rev-parse','--show-toplevel'],cwd=repo,text=True).strip()==str(repo)
rows=[];provenance=[];oldprev=None;newprev=None
for i,r in enumerate(s['rows']):
 label=r['label'];rid=r['id'];old=G/r['timed_source'];(W/'inputs'/old.name).write_bytes(old.read_bytes())
 if label=='prod':rows.append(dict(label=label,spec='prod=plain:prod:0:0',kind='shipped library',description=r['description']));continue
 dest=W/'kernels'/f'{label}.s';info=dict(label=label,generator_commit='0dc576dd7fcbe34f99044e09748805557abd2e05',description=r['description'],original_parent_sha256=sha(oldprev) if oldprev else None,original_source_sha256=sha(old),produced_by=r['produced_by'])
 if r['generated']:
  d=G/'kernels-branch-defaults'/rid
  dest.write_bytes((d/'kernel.s').read_bytes());info.update(config='specs/'+rid+'-config.json',settings='branch DEFAULT settings',parent_sha256=None,generated_source_sha256=sha(dest));(W/'specs'/(rid+'-config.json')).write_bytes((G/'specs'/(rid+'-config.json')).read_bytes());(W/'specs'/(rid+'-state.json')).write_bytes((d/'state.json').read_bytes())
 else:
  # Port each functional patch using the preceding generated/ported parent.
  clean=lambda p:''.join(l for l in p.read_text().splitlines(True) if not ('s_nop' in l and 'hazscan:' in l))
  a=W/'ports/merge-old.s';b=W/'ports/merge-child.s';c=W/'ports/merge-new.s'
  a.write_text(clean(oldprev));b.write_text(clean(old));c.write_text(clean(newprev))
  out=subprocess.run(['git','merge-file','-p',str(c),str(a),str(b)],cwd=repo,text=True,capture_output=True)
  dest.write_text(out.stdout);info.update(parent_sha256=sha(newprev),port_method='three-way functional patch; inherited hazscan padding removed and rescanned',merge_conflicts=out.returncode)
  (W/'ports'/f'{label}-original.diff').write_text(''.join(difflib.unified_diff(a.read_text().splitlines(True),b.read_text().splitlines(True),fromfile=oldprev.name,tofile=old.name)))
  (W/'ports'/f'{label}-ported.diff').write_text(''.join(difflib.unified_diff(c.read_text().splitlines(True),dest.read_text().splitlines(True),fromfile=newprev.name,tofile=dest.name)))
  if out.returncode:
   print('CONFLICT',label,out.returncode);provenance.append(info);break
 parts=vm[label]['spec'].split(':');parts[1]='/workspace/kernels/'+dest.name
 rows.append(dict(label=label,spec=':'.join(parts),kind=r['produced_by'],description=r['description'],sha256=sha(dest),kernel_path='kernels/'+dest.name))
 info['source_sha256']=sha(dest);provenance.append(info);oldprev=old;newprev=dest
 print('PORTED',label,sha(dest)[:12])
(W/'specs/provenance.json').write_text(json.dumps(provenance,indent=2)+'\n')
manifest['variants']=rows;manifest['id']='rb2-128_5120_1152';(W/'specs/manifest.json').write_text(json.dumps([manifest],indent=2)+'\n')
