import json, statistics as st
def T(t): return json.load(open(f'results/{t}.json'))['timing']
isfly=lambda k: k.startswith('f') or k.startswith('pw')
sets=[('M=8192 N=16384 K=1280',['xa3','xa4','xa5'],'cov','snkpp'),('M=4096 N=16384 K=1280',['xc3','xc4','xc5'],'cov','snkpp'),
 ('M=4096 N=8192 K=1280',['xb3','xb4','xb5'],'cov','snkp'),('M=1792 N=16384 K=5120',['xd-fwd','xd-rev','xd5'],'cov','s1'),
 ('M=1792 N=8192 K=5120',['xe-fwd','xe-rev','xe5'],'cov','s1'),('M=25600 N=2048 K=6144',['xi-fwd','xi-rev','xi5'],'cov','s1')]
for name,runs,a,b in sets:
    r=[T(x) for x in runs]
    va=[x[a]['median_us'] for x in r]; vb=[x[b]['median_us'] for x in r]
    fb=[min((v['median_us'],k) for k,v in x.items() if isfly(k)) for x in r]
    d=[y-x for x,y in zip(va,vb)]; dl=[y-f[0] for y,f in zip(vb,fb)]; dc=[x-f[0] for x,f in zip(va,fb)]
    print(f"{name}: cov {st.median(va):.2f} new({b}) {st.median(vb):.2f} d {st.median(d):+.2f} ({min(d):+.2f} to {max(d):+.2f}) | FlyDSL best {st.median([f[0] for f in fb]):.2f} {[f[1] for f in fb]} | new-fly {st.median(dl):+.2f} ({min(dl):+.2f} to {max(dl):+.2f}) cov-fly {st.median(dc):+.2f}")
