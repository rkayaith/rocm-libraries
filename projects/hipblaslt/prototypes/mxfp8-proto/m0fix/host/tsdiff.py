import json,glob,os,sys
R='/home/rkayaith/repos/iree-workspace/workspaces/aiter-custom-hipblaslt-image/tmp/gap-prototype-20261201/round8'
def leaves(x,p=''):
    if isinstance(x,dict):
        for k,v in x.items(): yield from leaves(v,p+'/'+str(k))
    elif isinstance(x,list):
        for i,v in enumerate(x): yield from leaves(v,p+f'[{i}]')
    elif isinstance(x,(int,float)): yield p,x
for s in ['s4096b','s5120','m4096n128']:
    for f in sorted(glob.glob(f'{R}/m0fix/{s}/ts84/*.json')):
        b=os.path.basename(f)
        of=f'{R}/{s}/results/ts/{b}'
        if not os.path.exists(of): print('noold',s,b); continue
        o=dict(leaves(json.load(open(of)))); n=dict(leaves(json.load(open(f))))
        d=[(k,o[k],n.get(k)) for k in o if 'per_xcc' not in k and 'end_max' not in k and '/runs[' not in k and 'raw' not in k and n.get(k) is not None and abs(o[k]-n[k])>40]
        print(s,b,'fields',len(o),'diff>40ns',len(d),d[:6])
