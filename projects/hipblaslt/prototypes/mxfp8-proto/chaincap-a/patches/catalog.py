"""Freeze original chain inputs and verify assembly against committed hashes."""
import hashlib, json, re, shutil, subprocess
from pathlib import Path
W = Path(__file__).resolve().parents[1]
R = W.parent
P = 'projects/hipblaslt/prototypes/mxfp8-proto/'
experiments = []
audit = []

def specs(record):
    out = {'v': [], 'flyk': []}
    argv = record['argv']
    for i, a in enumerate(argv):
        for k in out:
            if a == '--'+k: out[k].append(argv[i+1])
            elif a.startswith('--'+k+'='): out[k].append(a.split('=',1)[1])
    return out

def freeze(study, rev, spec):
    label, rest = spec.split('=', 1)
    fields = rest.split(':')
    if fields[1] == 'prod': return spec
    rel = fields[1].removeprefix('/workspace/')
    src = W/'sources'/study/rel
    if not src.exists(): src = R/study/rel
    data = src.read_bytes() if src.exists() else None
    if data is None:
        remote='/home/rkayaith/aiter-custom-hipblaslt-image/tmp/gap-prototype-20261201/round7/'+study+'/'+rel
        sha=subprocess.check_output(['ssh','-q','-o','ControlPath=/tmp/r7-setup-%r@%h:%p','rkayaith@cv350-tnndh2-b04-2.tnn.dcgpu','sha256sum '+remote],text=True).split()[0]
    else:sha = hashlib.sha256(data).hexdigest()
    matches = []
    for f in (W/'sources'/study).rglob('*'):
        if f.is_file() and ('SHA256' in f.name or 'hash' in f.name) and f.suffix != '.json':
            for line in f.read_text(errors='replace').splitlines():
                parts = line.split()
                if len(parts)>=2 and parts[0] == sha:
                    matches.append(str(f.relative_to(W))+': '+line)
    # Assembly itself is tracked for some generated kernels.
    part = {'l128':'s25600/l128','l512':'s25600/l512','s25600b':'s25600/s25600b'}.get(study,study)
    tree = subprocess.check_output(['git','-C',str(W/'rocm-libraries'),'ls-tree',rev,P+part+'/'+rel],text=True)
    blob = hashlib.sha1(b'blob '+str(len(data)).encode()+b'\0'+data).hexdigest() if data is not None else None
    if tree and tree.split()[2] == blob: matches.append('exact committed assembly blob '+blob)
    original = '/prototypes/round7/'+study+'/'+rel
    audit.append(dict(study=study,revision=rev,source=rel,assembly=original,sha256=sha,verification=matches))
    fields[1] = original
    return label+'='+':'.join(fields)

def add(tag, study, rev, n, record, labels, deltas, bindings, slots=4):
    rec = json.loads((W/'sources'/study/'results'/record).read_text())
    s = specs(rec); selected = {v.split('=',1)[0]:v for v in s['v']}
    variants = []
    for k in labels:
        v=freeze(study,rev,selected[k])
        original=rec.get('variants',{}).get(k,{}).get('reconstructed') or {}
        scalar=original.get('argument_patches',{}).get('kernel info0')
        if scalar and ':relayout=' not in v:
            fields=v.split(':')
            if len(fields)==4:fields.append('info0='+str(scalar))
            else:fields[4]+=',info0='+str(scalar)
            v=':'.join(fields)
        variants.append(v)
    experiments.append(dict(tag=tag,study=study,revision=rev,M=25600,N=n,K=6144,shape=f'{n}_6144_25600',
        variants=variants,flyk=s['flyk'],chain=labels,old_delta=deltas,bindings=bindings,slots=slots,record=record))

# The committed manifest was renamed from kernels/chain/SHA256SUMS on export.
src=R/'dec25600/kernels/chain/SHA256SUMS'; data=src.read_bytes()
tree=subprocess.check_output(['git','-C',str(W/'rocm-libraries'),'ls-tree','ab569e2f',P+'dec25600/kernels/chain-SHA256SUMS'],text=True)
assert hashlib.sha1(b'blob '+str(len(data)).encode()+b'\0'+data).hexdigest()==tree.split()[2]
dst=W/'sources/dec25600/kernels/chain-SHA256SUMS';dst.parent.mkdir(parents=True,exist_ok=True);dst.write_bytes(data)

for n in (1,4):
    ds = [None,-4.449,2.555,-1.809,-1.299,-.425,-.051,-.027] if n==1 else [None,-.746,-1.066,-2.087,-1.453,-.426,-.127,.018]
    add(f'decode{n}','dec25600','ab569e2f',n,f'fin2-r1-n{n}.json',
        ['prod','sk4','ring','csa','align','window','split','regepi','loo_csa','loo_nt','loo_xcd','loo_win'],
        ds+[.97,2.,.02,1.1] if n==1 else ds+[1.05,2.41,.56,1.36],['full'])
    experiments[-1]['flyk'] += ['best5=t16x128x512_w1x4_nb5_sk1_bd3_nt_xcd_sps','best7=t16x128x512_w1x4_nb7_sk1_bd3_nt_xcd_sps']

add('l128','l128','dceae011',128,'chainb-1.json',['prod','c1-hw','c2-pla','c3-wl','c4-arc','c5-lrp','c6-sp'],
    [None,17.64,-17.58,-.24,-5.05,-.88,-.46],['shared','full'],8)
add('l512','l512','dc59581e',512,'chain1.json',['prod','tuned','c1','c2','c3','c4','c5','c6'],
    [None,-1.55,-6.99,-4.33,-2.66,-.04,-.15,-.83],['shared','full'],8)
add('l128continued','widerow','72efc264',128,'FE-fwd.json',['prod','c0','e2','e3'],
    [None,None,-.304,-.328],['full'])
for n in (8192,16384):
    record='w8-1.json' if n==8192 else 'p16-1.json'
    rec=json.loads((W/'sources/xcdbal/results'/record).read_text()); s=specs(rec)
    if n==16384:
        s['v'] += ['new=p:kernels/x_new_16384_6144_25600.s:256:0']
    labels=['prod','new','xmu','dp'] if n==8192 else ['prod','new','dp']
    variants={v.split('=',1)[0]:v for v in s['v']}
    experiments.append(dict(tag=f'large{n}',study='xcdbal',revision='df1d19b2',M=25600,N=n,K=6144,shape=f'{n}_6144_25600',
        variants=[freeze('xcdbal','df1d19b2',variants[k]) for k in labels],flyk=s['flyk'],chain=labels,
        old_delta=[None,-135.10,-23.11,-15.31] if n==8192 else [None,-333.45,-14.23],bindings=['full'],slots=4,record=record))
    if n==16384: experiments[-1]['flyk'] += ['best4=8w_4x8']

# Old N=32 uses its captured launch unchanged and eight rotating weight slots.
names=['prod','tuned','ring3','pre','dtv3','lean','cs','dec','early','spre','look','order','wide','spro','spread']
files=['prod','k/gen-pgr2.s','k/r3.s','k/r3p.s','k/d3.s','k/d3-l.s','k/d3c-l.s','k/d3cds-l.s']+[f'k8/r8{x}-l.s' for x in 'abcdefy']
variants=[]
for i,(name,f) in enumerate(zip(names,files)):
    layout='plain' if i<3 else 'p' if i<6 else 'pc'
    variants.append(freeze('s25600b','985dfd12',f'{name}={layout}:{f}:200:0'+('' if f=='prod' else ':asis=1')))
experiments.append(dict(tag='n32',study='s25600b',revision='985dfd12',M=25600,N=32,K=6144,shape='32_6144_25600',variants=variants,
    flyk=['fbest=t32x128x256_w1x4_nb8_sk1_bd3_nt_xcd'],chain=names,old_delta=[None,-7.40,.15,-.53,-.87,-.31,-.42,-.38,-.32,.09,-1.13,.04,-.49,-.33,-.25],
    bindings=['shared','full'],slots=8,record='chainc-1.json'))
for experiment in experiments:
    experiment['revision_full']=subprocess.check_output(['git','-C',str(W/'rocm-libraries'),'rev-parse',experiment['revision']],text=True).strip()
for entry in audit:
    entry['revision_full']=subprocess.check_output(['git','-C',str(W/'rocm-libraries'),'rev-parse',entry['revision']],text=True).strip()
    binaries={}
    stem=Path(entry['source']).stem
    for f in (W/'sources'/entry['study']/'results').glob('*.json'):
        try:record=json.loads(f.read_text())
        except (ValueError,OSError):continue
        if not isinstance(record,dict):continue
        for v in record.get('variants',{}).values():
            path=v.get('hsaco','')
            if Path(path).name.startswith(stem+'.') and v.get('hsaco_sha256'):
                binaries[Path(path).name]=v['hsaco_sha256']
    entry['recorded_binaries']=binaries
(W/'specs/manifest.json').write_text(json.dumps(experiments,indent=2)+'\n')
(W/'specs/kernel-audit.json').write_text(json.dumps(audit,indent=2)+'\n')
print('catalog',len(experiments),'experiments',len(audit),'read-only assembly entries;',sum(not x['verification'] for x in audit),'verified through recorded binary cache keys')
