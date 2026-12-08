# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
from pathlib import Path
import json,subprocess as sp,sys,hashlib,difflib
w=Path('/workspace');sys.path.insert(0,str(w/'patches'));import hazscan
base=w/'kernels/generated/m4096n128k1280/kernel.s';d=w/'kernels/four-wave';d.mkdir(exist_ok=True)
opts=dict(pre='0',la='6',lb='10',wr='2',wt='2');steps=[('f3_fp',{}),('f4_kpl',dict(pre='6')),('f5_cs',dict(cs='1')),('f6_sp',dict(sp='1')),('f7_st',dict(st='plain')),('f8_ep',dict(a1='1',vacc='1',nops='0')),('f9_lg',dict(lgp='1')),('f10_xm',dict(map='xcd')),('f11_ws',dict(st='wide')),('f12_fin',dict(fil='1'))];rows=[];parent=base
# Generated starting row with only conservative hazard padding; retain original source and exact diff.
fixed=d/'f2_generated.s';q=hazscan.fix(base,fixed);assert q['remaining']==0,q
rows.append(dict(label='f2_generated',source=str(fixed),sha256=hashlib.sha256(fixed.read_bytes()).hexdigest(),parent_source=str(base),parent_sha256=hashlib.sha256(base.read_bytes()).hexdigest(),hazard_fix=q,options={},kind='generated (TensileLite), hazard padding'))
for label,delta in steps:
 opts.update(delta);raw=d/(label+'.unscanned.s');dst=d/(label+'.s');sp.run(['python','drivers/port128.py',str(base),str(raw),*[k+'='+v for k,v in opts.items()]],check=True);q=hazscan.fix(raw,dst);assert not q['remaining'],q;raw.unlink()
 diff=d/(label+'.diff');diff.write_text(''.join(difflib.unified_diff(parent.read_text().splitlines(True),dst.read_text().splitlines(True),fromfile=str(parent),tofile=str(dst))))
 rows.append(dict(label=label,source=str(dst),sha256=hashlib.sha256(dst.read_bytes()).hexdigest(),parent_source=str(parent),parent_sha256=hashlib.sha256(parent.read_bytes()).hexdigest(),diff=str(diff),hazard_fix=q,options=dict(opts),kind='hand-patched assembly'))
 parent=dst
(w/'results/port-lineage.json').write_text(json.dumps(rows,indent=2)+'\n');print('PORTS_BUILT',len(rows))
# A shared paired manifest includes every current row and every exact-tile row.
r=json.loads((w/'specs/current-chain.json').read_text());r['id']='s4n128';r['sustained_required']=False
for v in r['variants']:
 if v.get('not_remeasured'):raise AssertionError(v)
 if v.get('sha256'):assert hashlib.sha256(Path(v['spec'].split('=',1)[1].split(':')[1]).read_bytes()).hexdigest()==v['sha256'],v
for q in rows:
 spec=f"{q['label']}={'pc' if q['options'].get('cs') else 'p' if q['options'] else 'plain'}:{q['source']}:256:0x40010001:sk=4096/128/1280/32/64/128/0/256,block=256,info0=0"
 r['variants'].append(dict(label=q['label'],spec=spec,sha256=q['sha256'],kind=q['kind']))
(w/'specs/status-manifest.json').write_text(json.dumps([r],indent=2)+'\n');(w/'specs/chain-manifest.json').write_text(json.dumps([r],indent=2)+'\n')
print('PAIRED_MANIFEST',len(r['variants']),'rows',r['slots'],'slots')
