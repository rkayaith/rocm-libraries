# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Scan the coordinator's report-row manifests and uncapped study source records."""
from pathlib import Path
import hashlib,json,os,shutil,tempfile
import hazscan
W=Path('/workspace');R=Path('/prototypes/round7')
assert shutil.disk_usage('/').free>=100*2**30
scratch=W/'results/static-required-tmp';scratch.mkdir(exist_ok=True);tempfile.tempdir=str(scratch)
cache={};items={};issues=[];inputs={}
scanner_hash=hashlib.sha256(Path(hazscan.__file__).read_bytes()).hexdigest()
for fn in ['static-report.json','static-required.json']:
    if (W/'results'/fn).exists():
        prior=json.loads((W/'results'/fn).read_text())
        for r in prior['scans']:
            if not r['symbol'] or prior.get('scanner_sha256')==scanner_hash:cache[(r['sha256'],r['symbol'])]=r
def digest(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def resolve(s,root):
    if s.startswith('/workspace/'):return root/s[len('/workspace/'):]
    if '/round7/' in s:return R/s.split('/round7/',1)[1]
    p=Path(s);return p if p.is_absolute() else root/p
def add(src,root,label,shape,record,expected=None,sym=None,built=None):
    p=resolve(src,root);method='source'
    if not p.is_file() or (expected and digest(p)!=expected):
        if built and built.get('hsaco'):
            q=resolve(built['hsaco'],root)
            if q.is_file() and digest(q)==built.get('hsaco_sha256'):
                p=q;sym=built.get('kernel');method='exact recorded compiled object';expected=built['hsaco_sha256']
        if not p.is_file() or (expected and digest(p)!=expected):
            issues.append(dict(record=record,label=label,shape=shape,path=str(p),expected=expected,reason='missing or changed bytes'));return
    h=digest(p);row=dict(record=record,label=label,shape=shape,recovery_method=method)
    item=items.setdefault((h,sym),dict(path=str(p),sha256=h,symbol=sym,rows=[]))
    if row not in item['rows']:item['rows'].append(row)
def record(p,root,origin):
    if not p.exists():
        # Local handoffs categorize runs/checks; the shared remote records retain
        # their original flat layout. Resolve the same filename there.
        choices=[root/'results'/p.name,root/'man'/p.name,root/'manifests'/p.name,root/'patches/man'/p.name]
        if p.name=='chain.json':choices.append(root/'results/chain-r1.json')
        if p.name=='chk-chain.json':choices.append(root/'results/check-chain.json')
        p=next((q for q in choices if q.exists()),p)
    if not p.exists():issues.append(dict(record=origin,reason='missing source record'));return
    inputs[str(p)]=digest(p);d=json.loads(p.read_text())
    if not isinstance(d,dict):return
    shape=d.get('descriptor_shape') or ([d['shape'][1],d['shape'][0],d['shape'][2]] if isinstance(d.get('shape'),list) else d.get('shape'))
    if all(k in d for k in ['m','n','k']):shape=[d['m'],d['n'],d['k']]
    vv=d.get('variants',{})
    if isinstance(vv,list):vv={v['label']:v for v in vv}
    if not isinstance(vv,dict):return
    for label,v in vv.items():
        if not isinstance(v,dict):continue
        src=v.get('source') or v.get('code')
        if src:add(src,root,label,shape,origin,v.get('source_sha256'),built=v)
        elif isinstance(v.get('capture'),dict) and v['capture'].get('code_object'):
            c=v['capture'];add(c['code_object'],root,label,shape,origin,c.get('code_object_sha256'),v.get('kernel') or c.get('kernel'))
    manifest=d.get('manifest')
    if isinstance(manifest,dict):
        for v in manifest.get('variants',[]):
            actual=vv.get(v['label'],{})
            if v.get('code') and not (actual.get('source') or actual.get('code') or actual.get('capture')):add(v['code'],root,v['label'],shape,origin)

for name in ['a','b']:
    p=R/f'chaincap-{name}/specs/manifest.json';inputs[str(p)]=digest(p)
    for r in json.loads(p.read_text()):
        root=R/(r.get('src') or r['study']);origin=f"chaincap-{name}:"+(r.get('id') or r['tag'])
        for v in r['variants']:
            if isinstance(v,str):
                label=v.split('=',1)[0];src=v.split(':')[1]
                if src!='prod':add(src,R/f'chaincap-{name}' if src.startswith('/workspace/') else root,label,r['shape'],origin)
            elif v.get('assembly')!='prod':
                assembly=v['assembly'];context=R/f'chaincap-{name}' if assembly.startswith('/workspace/') else root
                add(assembly,context,v['label'],r['shape'],origin,v.get('actual_sha256') or v.get('source_sha256'))
                if v.get('original_assembly'):add(v['original_assembly'],root,v['label']+':frozen',r['shape'],origin,v.get('ledger_sha256') or v.get('source_sha256'))
        if r.get('record'):record(root/'results'/r['record'],root,origin+':source')

for r in json.loads((W/'specs/report-records.json').read_text()):
    root=R/r['study'];record(root/r['record'],root,r['study']+':'+r['record'])
# The status table also gives production-default numbers. These exact timing
# records identify the captured code-object symbol at every one of its 48 shapes.
for r in json.loads((R/'retime48b/specs/manifest.json').read_text()):
    root=R/'retime48b';name='r1-'+r['shape']+'.json'
    record(root/'results'/name,root,'retime48b:'+name)
for fn in ['manifest.json','chain.json','continuation.json','hazard-finals.json','diagnostics.json']:
    for r in json.loads((W/'specs'/fn).read_text()):add(r['spec'].split(':')[1],W,r['tag'],r['shape'],fn,r['sha256'])

out=[]
for i,(key,item) in enumerate(items.items()):
    assert shutil.disk_usage('/').free>=100*2**30
    try:
        if key in cache:s=cache[key]
        else:
            if item['symbol']:os.environ['HZ_SYM']=item['symbol']
            else:os.environ.pop('HZ_SYM',None)
            s=hazscan.scan(item['path'])
        item.update({k:s[k] for k in ['sites','counts','instructions','pk_f32_invalid_opsel','warnings']})
        item['sample_sites']=s.get('sample_sites',s.get('hits',[])[:5]);out.append(item)
        print('REQUIRED_SCAN',i,item['path'],s['sites'],'cached' if key in cache else '',flush=True)
    except Exception as ex:issues.append(dict(item,reason='scan failed',error=repr(ex)))
    finally:
        for p in scratch.iterdir():
            if p.is_dir():shutil.rmtree(p)
            else:p.unlink()
(W/'results/static-required.json').write_text(json.dumps(dict(scanner_sha256=scanner_hash,inputs=inputs,scans=out,issues=issues),indent=1)+'\n')
print('STATIC_REQUIRED_FINISHED',len(out),'with sites',sum(x['sites']>0 for x in out),'issues',len(issues),flush=True)
