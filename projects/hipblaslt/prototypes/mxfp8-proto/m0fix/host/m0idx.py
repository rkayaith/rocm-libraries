import json,glob,os,re,statistics as st,collections,sys
R='/home/rkayaith/repos/iree-workspace/workspaces/aiter-custom-hipblaslt-image/tmp/gap-prototype-20261201/round8'
F='/home/rkayaith/repos/iree-workspace/workspaces/aiter-custom-hipblaslt-image/docs/mxfp8-gemm-gap/REPORT.md'
DROP={('s4096b','chain-r1'),('s4096b','chain-r2'),('s4096b','chain-r3'),('s5120','final-r1'),('s5120','final-r2'),('s5120','final-r3')}
BADLAB={('s5120','t9'):{'r_c6','r_g4'},('s5120','t11'):{'v4'},('m4096n128','t3'):{'d_A','d_B','d_AB','d_E'},('m4096n128','t4'):{'dAB'},('m4096n128','t5'):{'k2AB'},('m4096n128','t6'):{'sw'}}
def groups(study):
    fs=sorted(glob.glob(f'{R}/{study}/results/runs/*.json'))
    g=collections.defaultdict(list)
    for f in fs:
        b=os.path.basename(f)[:-5]
        if not re.fullmatch(r'(t\d+[ab]?|final-r\d|chain-r\d)',b): continue
        key=re.sub(r'-r\d$','',b); key=re.sub(r'(t\d+)[ab]$',r'\1',key); g[key].append(b)
    return g
idx=collections.defaultdict(list)
for study in ['s4096b','s5120','m4096n128']:
    for key,bs in groups(study).items():
        O=[json.load(open(f'{R}/{study}/results/runs/{b}.json')) for b in bs]
        N=[json.load(open(f'{R}/m0fix/{study}/results/{b}.json')) for b in bs if os.path.exists(f'{R}/m0fix/{study}/results/{b}.json')]
        if any((study,b) in DROP for b in bs): N=[]
        bad=BADLAB.get((study,bs[0]),set())
        labs=list(O[0]['timing'])
        def m(R_,l): v=[r['timing'][l]['median_us'] for r in R_ if l in r['timing']]; return st.median(v) if v else None
        def d(R_,a,b): v=[r['timing'][a]['median_us']-r['timing'][b]['median_us'] for r in R_ if a in r['timing'] and b in r['timing']]; return st.median(v) if v else None
        for a in labs:
            o=m(O,a); n=m(N,a) if a not in bad else None
            for dp in (2,3): idx[f'{o:.{dp}f}'].append((study,key,a,'',round(n,dp) if n else None))
            for b in labs:
                if a==b: continue
                o=d(O,a,b); n=d(N,a,b) if a not in bad and b not in bad else None
                for dp in (2,3):
                    s=f'{abs(o):.{dp}f}'
                    if float(s)==0: continue
                    idx[s].append((study,key,a,b,None if n is None else round(n,dp)))
json.dump(idx,open('/tmp/m0idx.json','w'))
print(len(idx))
