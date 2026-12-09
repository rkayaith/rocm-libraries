# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
from pathlib import Path
import json,sys,hashlib,difflib,subprocess as sp,copy
from preshuffle import preshuffle,check_mapping
W=Path(__file__).resolve().parents[1];B=W.parent
sha=lambda s:hashlib.sha256(s.encode()).hexdigest()
rows=json.loads((W/'specs/parent-manifest.json').read_text());lineage=[];mapping=[]
for r in rows:
    M,N,K=r['M'],r['N'],r['K'];shape=r['shape']
    vs={v['label']:v for v in r['variants']}
    qs={q['label']:q for q in r['path_rows']}
    def source(name):
        return (W/vs[name]['spec'].split(':')[1].removeprefix('/workspace/')).read_text()
    def put(name,text,parent,template,desc,layout=None):
        p=W/'kernels'/f'{shape}-{name}.s';p.write_text(text)
        v=copy.deepcopy(vs[template]);parts=v['spec'].split(':');parts[0]=name+'='+(layout or parts[0].split('=')[1]);parts[1]='/workspace/kernels/'+p.name
        v.update(label=name,spec=':'.join(parts),sha256=sha(text));r['variants'].append(v);vs[name]=v
        q=dict(label=name,description=desc,produced_by='hand-patched assembly',kernel_path=str(p.relative_to(W)));qs[name]=q
        diff=p.with_suffix('.diff');diff.write_text(''.join(difflib.unified_diff(source(parent).splitlines(True),text.splitlines(True),fromfile=parent,tofile=name)))
        lineage.append(dict(shape=shape,label=name,parent_label=parent,parent_sha256=sha(source(parent)),output_sha256=sha(text),path=str(p.relative_to(W)),diff=str(diff.relative_to(W))))
        return q
    mapping.append(check_mapping(M,K))
    ix=next(i for i,q in enumerate(r['path_rows']) if 'preshuffle-to-registers' in q['description']);parent=r['path_rows'][ix-1]['label'];reg=r['path_rows'][ix]['label']
    layout={'plain':'p','c':'pc'}[vs[parent]['spec'].split('=')[1].split(':')[0]]
    q=put('preshuffle_lds',preshuffle(source(parent),M,N,K),parent,parent,'AIHPBLAS-5998-preshuffle: COL16_4R16 weights delivered through LDS; original LDS lane map, reads and issue placement retained',layout)
    r['path_rows'].insert(ix,q);r['path_rows'][ix+1]['description']='preshuffle-to-registers: move COL16_4R16 weights from LDS delivery to direct register loads, retaining the existing weight issue schedule'
    if M!=1152:
        # The prior serial unroll exists independently of all-K prefill: each
        # operand/scale tile has a distinct stage but loads just before use.
        p=W/'inputs/specfirst/extra-kernels'/f'{shape}-unroll.s';assert p.exists(),p
        q=put('unroll_full',p.read_text(),'specialized_generated','ring_step','k-loop-unroll4 (full form): fixed whole-K schedule with one straight-line body per 256-K tile; distinct LDS stages filled serially on demand, no all-K prefill')
        i=next(i for i,q in enumerate(r['path_rows']) if q['label']=='ring_step');r['path_rows'].insert(i,q)
        r['path_rows'][i+1]['description']='lds-ring: prefill all K tiles of both operands/scales in distinct LDS stages before MFMAs; full K-loop unroll already present'
        if N==32 and K==1280:
            # Both independent singles are in the same complete run set.
            for name,old,parent,desc in [('lookahead_only','no_entry_final',reg,'weight-prefetch-lookahead: three-tile register window, default three early tiles and no entry-fill'),('entry_only','register_weights',reg,'entry-fill only: final two early tiles and activation/weight entry order, retaining whole-K weight issue')]:
                p=W/'inputs/specfirst/extra-kernels'/f'{shape}-{old}.s';assert p.exists(),p
                put(name,p.read_text(),parent,reg,desc)
            r['entry_split_decision']=dict(before=reg,lookahead='lookahead_only',entry='entry_only',combined=r['final'])
            i=next(i for i,q in enumerate(r['path_rows']) if q['label']==r['final']);r['path_rows'].insert(i,qs['lookahead_only']);r['path_rows'][i+1]['description']='entry-fill: apply final two-tile early fill and activation/weight entry order after the three-tile register window'
    elif N==512:
        # NOLRP emits the current tile's reads before its barrier; the previous
        # iteration publishes that stage, so no LDS-read overlap is added.
        p=W/'results/emit512-decoupled.s'
        sp.run([sys.executable,str(W/'drivers/emit512.py'),str(W/'kernels'/f'{shape}-b512_c11.s'),str(p),'S=3','D=2','ORDER=WLB','NOLRP=1'],check=True)
        q=put('decoupled_barriers',p.read_text(),'b512_c11','b512_c13','decoupled-weight-waits: re-emit the same three-stage/two-tile weight pipeline with one barrier per K tile and three in-range activation copies per wave; current-tile LDS reads, no read prefetch')
        i=next(i for i,q in enumerate(r['path_rows']) if q['label']=='b512_c13');r['path_rows'].insert(i,q);r['path_rows'][i+1]['description']='lds-read-prefetch: read tile t+1 during tile t into the second register set; same re-emitted pipeline, one barrier per K tile and activation copy map'
    else:
        original=source('n2048b-final1_e2t');a=original.index('/* PRELOOP start */');b=original.index('/* n2048b emitted K loop:',a);bridge=original[a+len('/* PRELOOP start */'):b].strip()
        for name,nolrp,parent,desc in [('decoupled_barriers',True,'n2048b-final1_ds','decoupled-weight-waits: re-emitted two-stage loop with one barrier per K tile and one-tile/two-buffer weight lookahead; current-tile LDS reads, no read prefetch'),('lds_read_prefetch_only',False,'decoupled_barriers','lds-read-prefetch: next-tile LDS reads during the current MFMAs, retaining one-tile/two-buffer weight lookahead')]:
            p=W/'results'/f'emit2048-{name}.s';sp.run([sys.executable,str(W/'drivers/emit2048.py'),str(W/'kernels'/f'{shape}-n2048b-final1_ds.s'),str(p),'S=2','D=1','SC=tile','LSTART=1',*(['NOLRP=1'] if nolrp else [])],check=True)
            new=p.read_text();a=original.index('/* PRELOOP start */');b=original.index('label_SkipToEnd:');na=new.index('/* PRELOOP start */');nb=new.index('label_SkipToEnd:');loop=new[na:nb].replace('/* PRELOOP start */','/* PRELOOP start */\n'+bridge+'\n',1);text=original[:a]+loop+original[b:]
            q=put(name,text,parent,'n2048b-final1_e2t',desc)
            i=next(i for i,q in enumerate(r['path_rows']) if q['label']=='n2048b-final1_e2t');r['path_rows'].insert(i,q)
        q=next(q for q in r['path_rows'] if q['label']=='n2048b-final1_e2t');q['description']='prefetch-lookahead: weights two K tiles ahead in three register buffers; same two-stage loop, one barrier per K tile and next-tile LDS reads'
    # Do not time unreachable historical controls. Keep path rows and the two
    # independent entry singles only; every listed item is fully validated.
    required={q['label'] for q in r['path_rows']}|({'entry_only'} if 'entry_split_decision' in r else set())
    r['variants']=[v for v in r['variants'] if v['label'] in required]
    for v in r['variants']:
        if v['label']!='prod':v['sha256']=sha(source(v['label']))
    r['sustained_required']=False
(W/'specs/manifest.json').write_text(json.dumps(rows,indent=2)+'\n');(W/'specs/new-lineage.json').write_text(json.dumps(lineage,indent=2)+'\n');(W/'specs/layout-address-audit.json').write_text(json.dumps(mapping,indent=2)+'\n')
print('PREPARED',[(r['shape'],len(r['variants'])) for r in rows])
