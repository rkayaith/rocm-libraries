"""Negative scale controls for the frozen finals, using the same read-only assets."""
import json,os,subprocess as sp,sys,time
from pathlib import Path
W=Path(__file__).resolve().parents[1];os.chdir(W)
C='rkayaith-aiter-custom-hipblaslt-image-proto-r7-chaincap-a'
fixed={e['fixed'] for e in json.loads((W/'specs/hazard-audit.json').read_text()) if 'fixed' in e}
for r in json.loads((W/'specs/manifest-fixed.json').read_text()):
    if len(sys.argv)>1 and r['tag'] not in sys.argv[1:]:continue
    free=int(sp.check_output(['df','-B1','--output=avail','/'],text=True).splitlines()[-1])
    if free<100*2**30:print('PAUSE disk',free,flush=True);sys.exit(75)
    v=next(v for v in r['variants'][::-1] if not v.startswith('loo_'))
    out=f"results/negative-{r['tag']}.json"
    if v.split(':')[1] in fixed:
        label=v.split('=',1)[0];source=f"results/{r['tag']}-full-r1.json"
        c=json.loads((W/source).read_text())['check'][label]
        assert c['negative_rejected'] and c['bitwise_equal_unfixed']
        (W/out).write_text(json.dumps(dict(mode='inline-negative-proof',source=source,check={label:dict(ok=False,inline_negative_rejected=True,fixed_sha256=c['hazard']['fixed_sha256'])}),indent=2)+'\n')
        print('NEGATIVE',r['tag'],'existing inline proof',flush=True);continue
    with open(W/f"results/negative-{r['tag']}.log",'w') as f:
        p=sp.Popen(['docker','exec','-e','RT_XROT=1','-e','RT_BUS=98','-e','RT_REPEAT=20',C,'bash','patches/in.sh',r['shape'],'neg',out,'--v',v,'--no-real'],stdout=f,stderr=sp.STDOUT)
        with open(W/'results/batch-pids.jsonl','a') as pf:pf.write(json.dumps(dict(tag='negative-'+r['tag'],pid=p.pid,t=time.time()))+'\n')
        rc=p.wait()
    h=json.loads((W/out).read_text());checks=h['check']
    ok=rc==0 and all(not c['ok'] for c in checks.values())
    print('NEGATIVE',r['tag'],ok,flush=True)
    if not ok:raise RuntimeError('negative control unexpectedly accepted '+r['tag'])
