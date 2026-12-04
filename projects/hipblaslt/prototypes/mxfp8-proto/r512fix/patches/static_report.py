# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Read-only scan of timed case-study rows, legacy chains and frozen selections.

The collection is deliberately a superset of report rows. Preserve hashes from
timing records and flag changed/missing bytes instead of silently substituting.
"""
from pathlib import Path
import hashlib, json, os, shutil, tempfile
import hazscan

W=Path('/workspace');R=Path('/prototypes/round7')
assert shutil.disk_usage('/').free>=100*2**30
scratch=W/'results/static-tmp';scratch.mkdir(exist_ok=True)
tempfile.tempdir=str(scratch)
items={};issues=[];records=0

def resolve(s,root):
    s=str(s)
    if s.startswith('/workspace/'):return root/s[len('/workspace/'):]
    if '/round7/' in s:return R/s.split('/round7/',1)[1]
    if '/round5/' in s:return Path('/prototypes/round5')/s.split('/round5/',1)[1]
    if '/round6/' in s:return Path('/prototypes/round6')/s.split('/round6/',1)[1]
    p=Path(s)
    return p if p.is_absolute() else root/p

def add(src,root,record,label,shape,expected=None,sym=None):
    p=resolve(src,root)
    if not p.is_file():
        issues.append(dict(record=str(record),label=label,path=str(p),reason='missing',expected=expected));return
    h=hashlib.sha256(p.read_bytes()).hexdigest()
    if expected and h!=expected:
        issues.append(dict(record=str(record),label=label,path=str(p),reason='changed bytes',expected=expected,actual=h));return
    key=h+'|'+(sym or '')
    item=items.setdefault(key,dict(path=str(p),sha256=h,symbol=sym,rows=[]))
    row=dict(record=str(record),label=label,shape=shape)
    if row not in item['rows']:item['rows'].append(row)

for root in sorted(R.iterdir()):
    if not root.is_dir() or root.name in ['r512fix','chaincap-a','chaincap-b','setup-smoke','env']:continue
    paths=set((root/'results').glob('*.json'))|set((root/'results/manifests').glob('*.json'))|set((root/'manifests').glob('chain-*.json'))
    for p in sorted(paths):
        if 'checkpoint' in p.name or p.stat().st_size>20*2**20:continue
        try:d=json.loads(p.read_text())
        except (ValueError,OSError):continue
        if not isinstance(d,dict):continue
        vv=d.get('variants',{})
        legacy=isinstance(vv,list) and all(k in d for k in ['m','n','k'])
        if not legacy and not any(d.get(k) for k in ['timing','ptime','epochs','raw']):continue
        records+=1
        shape=[d['m'],d['n'],d['k']] if legacy else d.get('descriptor_shape') or ([d['shape'][1],d['shape'][0],d['shape'][2]] if isinstance(d.get('shape'),list) else d.get('shape'))
        vv={v['label']:v for v in vv} if isinstance(vv,list) else vv
        if not isinstance(vv,dict):continue
        for label,v in vv.items():
            if not isinstance(v,dict):continue
            src=v.get('source') or v.get('code')
            if src:
                add(src,root,p,label,shape,v.get('source_sha256'))
            elif isinstance(v.get('capture'),dict) and v['capture'].get('code_object'):
                c=v['capture'];add(c['code_object'],root,p,label,shape,c.get('code_object_sha256'),v.get('kernel') or c.get('kernel'))
        # Paired legacy runners retain complete source manifests inside results.
        manifest=d.get('manifest',{})
        if isinstance(manifest,dict):
            for v in manifest.get('variants',[]):
                if v.get('code'):add(v['code'],root,p,v['label'],shape)

for fn in ['manifest.json','chain.json','continuation.json','hazard-finals.json']:
    for r in json.loads((W/'specs'/fn).read_text()):
        add(r['spec'].split(':')[1],W,W/'specs'/fn,r['tag'],r['shape'],r['sha256'])

out=[]
for i,item in enumerate(items.values()):
    assert shutil.disk_usage('/').free>=100*2**30
    if item['symbol']:os.environ['HZ_SYM']=item['symbol']
    else:os.environ.pop('HZ_SYM',None)
    try:
        s=hazscan.scan(item['path'])
        item.update({k:s[k] for k in ['sites','counts','instructions','pk_f32_invalid_opsel','warnings']})
        item['sample_sites']=s['hits'][:5]
        out.append(item)
        print('SCAN',i,item['path'],item['symbol'] or '',s['sites'],flush=True)
    except Exception as ex:
        issues.append(dict(path=item['path'],symbol=item['symbol'],reason='scan failed',error=repr(ex),rows=item['rows']))
    finally:
        for p in scratch.iterdir():
            if p.is_dir():shutil.rmtree(p)
            else:p.unlink()
    if i%20==0:(W/'results/static-report.json').write_text(json.dumps(dict(records=records,scans=out,issues=issues),indent=1)+'\n')
(W/'results/static-report.json').write_text(json.dumps(dict(records=records,scans=out,issues=issues),indent=1)+'\n')
print('STATIC_REPORT_FINISHED',records,len(out),'with sites',sum(s['sites']>0 for s in out),'issues',len(issues),flush=True)
