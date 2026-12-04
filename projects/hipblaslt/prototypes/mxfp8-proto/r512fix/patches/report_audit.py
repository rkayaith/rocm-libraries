# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Conservative, line-addressed audit of every numerical report claim.

Exact status attribution and accepted SHA lineages are authoritative. Rounded
historical timing matches aid attribution; they never silently prove a claim safe.
Unattributed numerical prose is retained for the docs pass instead of omitted.
Run locally after mirroring small ledgers; no GPU or shared-source mutations.
"""
from pathlib import Path
import json,re,hashlib,collections,os
W=Path(__file__).resolve().parents[1];ROOT=W.parents[1]
REPORT=Path(os.environ.get('REPORT_MD',str(ROOT.parents[1]/'docs/mxfp8-gemm-gap/REPORT.md')))
def load(p):return json.loads(p.read_text())
def shape(s):
    if isinstance(s,list):return tuple(int(x) for x in s)
    if isinstance(s,str) and re.fullmatch(r'\d+_\d+_\d+',s):n,k,m=s.split('_');return int(m),int(n),int(k)
    return None
accepted={};accept_records=[]
for agent in ['chaincap-a','chaincap-b']:
    p=ROOT/f'round8/{agent}/results/accepted-fixes.json'
    if not p.exists():continue
    d=load(p)
    for r in d.get('entries',[]):
        for b in r.get('bindings',[]):
            if b.get('status')=='accepted':
                key=(r['original_sha256'],(b['M'],b['N'],b['K']))
                accepted[key]=dict(agent=agent,fixed_sha256=r['fixed_sha256'],evidence=str(p.relative_to(ROOT)),batch=b['batch'],binding=b['binding'])
                accept_records.append(dict(original_sha256=key[0],shape=key[1],**accepted[key]))
p=ROOT/'round8/chaincap-b/results/hazard-acceptance.json'
if p.exists():
    for r in load(p).get('accepted_original_to_fixed',[]):
        key=(r['original_sha256'],(r['M'],r['N'],r['K']))
        accepted[key]=dict(agent='chaincap-b',fixed_sha256=r['fixed_sha256'],evidence=str(p.relative_to(ROOT)),batch=r['batch'],binding=r['binding'])
        accept_records.append(dict(original_sha256=key[0],shape=key[1],**accepted[key]))
for fn,prefix in [('chain.json',''),('continuation.json','cont-'),('hazard-finals.json','hazfinal-'),('diagnostics.json','diag-')]:
    p=W/'specs'/fn
    if not p.exists():continue
    for r in load(p):
        sh=shape(r['shape'])
        if prefix=='hazfinal-':paths=[W/f'results/idle/hazfinal-r{i}-{r["shape"]}-gate.json' for i in [1,2,3]]
        else:paths=[W/f'results/idle/{prefix}{binding}-r{i}-gate.json' for binding in ['full','shared'] for i in [1,2,3]]
        if not all(p.exists() and load(p).get('pass_') for p in paths):continue
        for h in [r.get('original_sha256'),r.get('frozen_sha256'),*r.get('report_original_sha256',[])]:
            if not h:continue
            accepted[(h,sh)]=dict(agent='r512fix',fixed_sha256=r['sha256'],evidence=fn,label=r['tag'])
            accept_records.append(dict(original_sha256=h,shape=sh,**accepted[(h,sh)]))
sources={};required=load(W/'results/static-required.json')
for fn in ['static-report.json','static-required.json']:
    for r in load(W/'results'/fn)['scans']:
        if not (r['sites'] or r['pk_f32_invalid_opsel']):continue
        key=(r['sha256'],r.get('symbol'));item=sources.setdefault(key,dict(r,rows=[]))
        for row in r['rows']:
            if row not in item['rows']:item['rows'].append(row)
for i,(key,r) in enumerate(sorted(sources.items(),key=lambda x:(x[1]['path'],str(x[0]))),1):r['id']=f'S{i:04d}'
required_keys={(r['sha256'],r.get('symbol')) for r in required['scans']}
baseline_keys={key for key,r in sources.items() if r.get('symbol') and '/cap' in r['path']}
byshape=collections.defaultdict(dict)
for key,r in sources.items():
    if key not in required_keys or key in baseline_keys:continue
    for x in r['rows']:
        sh=shape(x.get('shape'))
        if sh and (r['sha256'],sh) not in accepted:byshape[sh][r['id']]=r
index=load(W/'results/report-number-index.json');idx=collections.defaultdict(list);allidx=collections.defaultdict(list)
for r in index:allidx[tuple(r['shape'])].append(r)
for r in index:
    sh=tuple(r['shape']);key=(r['sha256'],r.get('symbol'))
    if key in sources and key not in baseline_keys and (r['sha256'],sh) not in accepted:idx[sh].append(r)
lines=REPORT.read_text().splitlines();entries=[];covered=[];section='';scope=[];table=False
num=re.compile(r'(?<![A-Za-z_])[-+−±]?\d+(?:\.\d+)?(?:e[-+]?\d+)?')
dec=re.compile(r'(?<![A-Za-z_])[-+−±]?\d+\.\d+')
def scopes(text,prior):
    m=re.search(r'\bM=(\d+)',text);k=re.search(r'\bK=(\d+)',text);ns=re.findall(r'\bN=(\d+)',text)
    if not (m and k and ns):return prior
    return [(int(m[1]),int(n),int(k[1])) for n in ns]
def cells_shape(text):
    cells=[c.strip() for c in text.strip('|').split('|')]
    if len(cells)>=3 and all(c.isdigit() for c in cells[:3]):return [tuple(map(int,cells[:3]))],cells
    return None,cells
for line,text in enumerate(lines,1):
    if text.startswith('#'):
        section=text.lstrip('# ').strip();scope=scopes(text,[]);continue
    if not num.search(text):continue
    if text.startswith('|---') or not text.strip() or (text.startswith('|') and re.search(r'Before|Change|Kernel|Run|~50',text) and not re.search(r'\|\s*\d+\s*\|',text)):continue
    ss,cells=cells_shape(text) if text.startswith('|') else (None,[])
    current=ss or scopes(text,scope)
    if current and not ss:scope=current
    decimals=[m[0] for m in dec.finditer(text)]
    if not decimals and not re.search(r'cycles| ns\b|µs|%| MB\b|GB|GHz| W\b',text):continue
    pool={i:r for sh in current for i,r in byshape[sh].items()}
    if not pool:
        # A global aggregate may depend on any unsafe status selection.
        if section in ['Current status','Measurement','Power-limited shapes on MI350X'] and decimals:
            pool={r['id']:r for key,r in sources.items() if key not in baseline_keys and any(x['record'].startswith('retime48b:') and x['label']=='ours' for x in r['rows'])}
        else:continue
    # Status rows have exact source-symbol attribution; preserve the affected
    # column only, rather than blaming unrelated equal-valued measurements.
    if section=='Current status' and ss:
        rset=[]
        for r in required['scans']:
            for x in r['rows']:
                if shape(x['shape'])==ss[0] and x['record'].startswith('retime48b:') and x['label'] in ['prod','ours'] and (r['sha256'],ss[0]) not in accepted and r['sites'] and (r['sha256'],r.get('symbol')) not in baseline_keys:
                    rr=sources[(r['sha256'],r.get('symbol'))];rset.append((x['label'],rr))
        if not rset:continue
        ids=sorted(set(r['id'] for label,r in rset));kind='exact status timing source';matched=[dict(column=label,source=r['id']) for label,r in rset]
    else:
        # Prefer absolute time cells in tables. Repeated paired differences in
        # prose can collide; retain all matching candidates, with explicit status.
        vals=decimals
        if cells and not ss and len(cells)>2:vals=dec.findall(cells[2]) or vals
        if ss and len(cells)>6 and section.startswith('`'):vals=dec.findall(cells[4]+' '+cells[5]) or vals
        hits={};matched=[];clean_score=None
        if cells:
            for sh in current:
                for rr in allidx[sh]:
                    if (rr['sha256'],rr.get('symbol')) in sources and (rr['sha256'],rr.get('symbol')) not in baseline_keys and (rr['sha256'],sh) not in accepted:continue
                    for v in vals:
                        value=float(v.replace('−','-').replace('±',''));error=abs(value-rr['us']);tol=.00051 if len(v.split('.')[-1])>=3 else .0051
                        if error<=tol:clean_score=min(clean_score if clean_score is not None else error,error)
        for sh in current:
            for r in idx[sh]:
                sid=sources[(r['sha256'],r.get('symbol'))]['id']
                for v in vals:
                    try:value=float(v.replace('−','-').replace('±',''))
                    except ValueError:continue
                    tolerance=.00051 if len(v.split('.')[-1])>=3 else .0051
                    candidates=[('absolute',r['us'])]+([] if cells else [(f'paired vs {k}',d) for k,d in r['deltas'].items()])
                    for typ,d in candidates:
                        error=abs(value-d)
                        if error<=tolerance:
                            score=error+(0 if typ=='absolute' else .01)
                            if sid not in hits or score<hits[sid][0]:hits[sid]=(score,dict(number=v,match=typ,record=r['record'],label=r['label'],source=sid))
        if clean_score is not None and (not hits or clean_score<min(v[0] for v in hits.values())-1e-6):
            covered.append(dict(line=line,claim=text,reason='exact rounded absolute timing matches clean or accepted source'));continue
        if hits:
            best=min(x[0] for x in hits.values());ids=sorted(i for i,v in hits.items() if v[0]<=best+.0051)
            matched=[hits[i][1] for i in ids];kind='rounded historical numeric match; attribution requires review'
        else:ids=sorted(pool);kind='attribution pending; unsafe sources in this shape/section'
    if not ids:continue
    entries.append(dict(line=line,section=section,shape=current,numbers=num.findall(text),claim=text,attribution=kind,sources=ids,matches=matched))
data=dict(report_sha256=hashlib.sha256(REPORT.read_bytes()).hexdigest(),policy='Conservative withdrawal ledger: exact status mappings plus rounded timing candidates; unresolved attribution is retained. Accepted exact-original-hash fixes only; optimized successors do not exempt predecessors.',accepted=accept_records,covered=covered,sources=list(sources.values()),entries=entries)
(W/'results/UNRETIMED_REPORT_NUMBERS.json').write_text(json.dumps(data,indent=1)+'\n')
md=['# Report numbers requiring withdrawal, footnote, or source attribution','',f'Report SHA256 `{data["report_sha256"]}`. {len(entries)} numerical lines are retained across all report sections. Exact status-column mappings are authoritative. Historical rounded-time matches are candidates, and rows marked attribution pending are conservative review items; the ledger does not claim every candidate produced that number. The full claim text retains every numerical literal, including counter/trace facts. JSON contains exact source hashes, symbols, all candidate source IDs, matching historical records, and accepted original-to-fixed lineages. A fixed optimized successor does not clear an earlier row. Refresh this ledger after chaincap-a/b publish more accepted mappings.','', 'Per the coordinator’s updated policy, shipped baselines keep their numbers with explicit hazard-site footnotes; captured baseline symbols are listed separately in SHIPPED_BASELINE_SITES.md. Our modified kernels still require zero implemented hazard sites and accepted fixed re-timing. The scanner’s indirect-CFG limitations are documented in RESULTS.md.','', '| Report line / section | Numerical claim / report row | Kernel source IDs | Issue / attribution |','|---|---|---|---|']
for e in entries:
    ids=e['sources'];shown=', '.join(ids[:12])+(' … (all in JSON)' if len(ids)>12 else '')
    claim=e['claim'].strip().replace('|',' / ').replace('\n',' ')
    md.append(f'| {e["line"]} / {e["section"]} | {claim} | {shown} | {e["attribution"]}; hazard sites, see source table |')
md+=['','## Exact source identities and issues','','| ID | Kernel / symbol | SHA256 | Sites / rules |','|---|---|---|---|']
used=set(i for e in entries for i in e['sources'])
for r in sorted(sources.values(),key=lambda r:r['id']):
    if r['id'] not in used:continue
    path=r['path'].replace('/prototypes/round7/','').replace('/workspace/','r512fix/')
    sym=(' / '+r['symbol']) if r.get('symbol') else ''
    rules=', '.join(f'{k}={v}' for k,v in sorted(r['counts'].items()))
    if 'route512' in path and any(x in path for x in ['d2r3l','r6-','x-d2r4l','x-r4-sps']):rules+='; X 256 B overread, SX ring 256 B where live; four-stage bounds may wrap'
    md.append(f'| {r["id"]} | {path}{sym} | {r["sha256"]} | {r["sites"]}: {rules} |')
(W/'results/UNRETIMED_REPORT_NUMBERS.md').write_text('\n'.join(md)+'\n')

baseline_rows=[]
for key in baseline_keys:
    r=sources[key]
    if key not in required_keys:continue
    status=[]
    for row in r['rows']:
        if row['record'].startswith('retime48b:') and row['label']=='prod':
            sh=shape(row['shape'])
            for line,text in enumerate(lines,1):
                if not text.startswith('|'):continue
                ss,cells=cells_shape(text)
                if ss and ss[0]==sh and len(cells)>8:status.append(dict(line=line,shape=sh,hipbmm_default_us=cells[3]));break
    baseline_rows.append(dict(r,status_rows=status))
(W/'results/SHIPPED_BASELINE_SITES.json').write_text(json.dumps(dict(report_sha256=data['report_sha256'],policy='Keep shipped-baseline numbers with an explicit site-count footnote; only modified kernels require hazard-free re-timing.',sources=baseline_rows),indent=1)+'\n')
bmd=['# Shipped-baseline hazard footnotes','', 'These numbers describe unmodified code as users run it. Under the coordinator’s policy they remain in the report with this footnote: “Shipped baselines are measured as distributed; their static gfx950 hazard-site counts are recorded per exact kernel below. They have not been replaced by fixed prototypes.” Zero sites is only a result for the scanner’s implemented rules and CFG edges.','', '| Status report line | M/N/K | hipbmm default µs | Source ID | Sites / rules |','|---:|---|---:|---|---|']
for r in sorted(baseline_rows,key=lambda r:r['id']):
    for row in r['status_rows']:
        rules=', '.join(f'{k}={v}' for k,v in sorted(r['counts'].items()))
        bmd.append(f"| {row['line']} | {'/'.join(map(str,row['shape']))} | {row['hipbmm_default_us']} | {r['id']} | {r['sites']}: {rules} |")
bmd+=['','## Exact symbols and hashes','','| ID | Code object / symbol | SHA256 | Sites |','|---|---|---|---:|']
for r in sorted(baseline_rows,key=lambda r:r['id']):bmd.append(f"| {r['id']} | {r['path'].replace('/prototypes/round7/','')} / {r['symbol']} | {r['sha256']} | {r['sites']} |")
(W/'results/SHIPPED_BASELINE_SITES.md').write_text('\n'.join(bmd)+'\n')

print('REPORT_AUDIT',len(entries),'lines',len(used),'unsafe source identities',len(accept_records),'accepted lineage/binding entries')
