import json,glob,os,sys,statistics as st
R='/home/rkayaith/repos/iree-workspace/workspaces/aiter-custom-hipblaslt-image/tmp/gap-prototype-20261201/round8'
def load(p):
    return json.load(open(p))
def med(runs,lab): 
    v=[r['timing'][lab]['median_us'] for r in runs if lab in r['timing']]; return st.median(v) if v else None
def pd(runs,a,b):
    v=[r['timing'][a]['median_us']-r['timing'][b]['median_us'] for r in runs if a in r['timing'] and b in r['timing']]; return (st.median(v),min(v),max(v)) if v else None
def runs(study,batches,new):
    out=[]
    for b in batches:
        p=f'{R}/m0fix/{study}/results/{b}.json' if new else f'{R}/{study}/results/runs/{b}.json'
        if os.path.exists(p): out.append(load(p))
    return out
if __name__=='__main__':
    study=sys.argv[1]; batches=sys.argv[2].split(','); base=sys.argv[3] if len(sys.argv)>3 else None
    O=runs(study,batches,False); N=runs(study,batches,True)
    labs=[l for l in O[0]['timing']]
    prev=None
    print(f'{"label":34s} {"old":>8s} {"new":>8s}  {"oldΔbase":>22s} {"newΔbase":>24s}')
    for l in labs:
        o=med(O,l); n=med(N,l)
        ob=pd(O,l,base) if base else None; nb=pd(N,l,base) if base else None
        f=lambda x: '' if not x else f'{x[0]:+.3f} ({x[1]:+.3f}..{x[2]:+.3f})'
        print(f'{l[:34]:34s} {o if o is None else round(o,3)!s:>8s} {n if n is None else round(n,3)!s:>8s}  {f(ob):>22s} {f(nb):>24s}')

def chain(study,batches,labels,new=True,dp=2,ref=None):
    Rn=runs(study,batches,new); prev=None
    for l in labels:
        m=med(Rn,l); s=f'{l}: {m:.{dp}f}'
        if prev: d=pd(Rn,l,prev); s+=f'  Δ {d[0]:+.{dp}f} ({d[1]:+.{dp}f} to {d[2]:+.{dp}f})'
        if ref: d=pd(Rn,l,ref); s+=f'  vs {ref} {d[0]:+.3f} ({d[1]:+.3f}..{d[2]:+.3f})'
        print(s); prev=l
