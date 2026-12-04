import json,sys,os,hashlib,tempfile,difflib,re
from pathlib import Path
sys.path.insert(0,os.path.dirname(os.path.abspath(__file__)))
P=Path('/home/rkayaith/aiter-custom-hipblaslt-image/tmp/gap-prototype-20261201/round7')
import importlib.util
spec=importlib.util.spec_from_file_location('prep',P/'m0fix/m0prep.py')
# reuse fix() without running module body: copy minimal
import hazscan as hz
tempfile.tempdir=str(P/'m0fix/tmp')
src_prep=(P/'m0fix/m0prep.py').read_text().split('rows=json.load')[0]
exec(src_prep)
s2=json.load(open(P/'m0fix/scan2.json'));audit=json.load(open(P/'m0fix/fix-audit.json'))
done={a['original_sha256'] for a in audit}
for h,v in s2.items():
  if (v['m0dword'] or v['mfmaraw']) and h not in done:
    src=P/v['file'];dst=P/v['file'].split('/')[0]/'m0fix/k'/Path(v['file']).relative_to(v['file'].split('/')[0]+'/k')
    dst.parent.mkdir(parents=True,exist_ok=True);t,after=fix(src,dst)
    dst.with_suffix('.diff').write_text(''.join(difflib.unified_diff(src.read_text().splitlines(True),dst.read_text().splitlines(True),'original/'+src.name,'fixed/'+src.name)))
    audit.append(dict(study=v['file'].split('/')[0],original=str(src),original_sha256=h,fixed=str(dst),fixed_sha256=hashlib.sha256(dst.read_bytes()).hexdigest(),fixed_sites=t,remaining_out_of_scope=after));print('fixed',dst)
json.dump(audit,open(P/'m0fix/fix-audit.json','w'),indent=1)
fixedby={a['original_sha256']:a['fixed'] for a in audit}
def remap(s,m,drop=(),subst=None):
  vs=[]
  for v in m['variants']:
    if v['label'] in drop: continue
    c=v.get('code')
    if subst and v['label'] in subst: v['substituted_from']=c; c=v['code']=subst[v['label']]
    if c and c.endswith('.s') and c.startswith('/workspace/') and 'm0fix' not in c:
      f=P/s/c[len('/workspace/'):];h=hashlib.sha256(f.read_bytes()).hexdigest()
      if h in fixedby: v['original_code']=c; v['code']='/workspace/'+str(Path(fixedby[h]).relative_to(P/s))
    vs.append(v)
  m['variants']=vs;return m
jobs=[('s4096b','t13',(),{'c7':'/workspace/k/c7_ep.s'}),('s4096b','t14',(),{'c7':'/workspace/k/c7_ep.s'}),('s4096b','t15',(),{'c7':'/workspace/k/c7_ep.s'}),('s4096b','t16',(),{'c7':'/workspace/k/c7_ep.s'}),
 ('s5120','t9',('r_c6','r_g4'),None),('s5120','t11',('v4',),None),
 ('m4096n128','t3',('d_A','d_B','d_AB','d_E'),None),('m4096n128','t4',('dAB',),None),('m4096n128','t5',('k2AB',),None),('m4096n128','t6',('sw',),None)]
for s,b,drop,sub in jobs:
  m=remap(s,json.loads((P/s/'man'/(b+'.json')).read_text()),drop,sub);(P/s/'m0fix/man'/(b+'.json')).write_text(json.dumps(m,indent=1))
  r=P/s/'m0fix/results'/(b+'.json')
  if r.exists(): r.rename(r.with_suffix('.superseded.json'))
open(P/'m0fix/batches2.txt','w').write(''.join(f'{s} {b}\n' for s,b,_,_ in jobs))
ts=[]
for b in ['ts1','ts3','ts4','ts5','ts6']:
  m=remap('s4096b',json.loads((P/'s4096b/man'/(b+'.json')).read_text()));(P/'s4096b/m0fix/man'/(b+'.json')).write_text(json.dumps(m,indent=1));ts.append(f's4096b {b} tstamp\n')
open(P/'m0fix/tsbatches2.txt','w').write(''.join(ts))
print('ok')
