# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
from pathlib import Path
import json,sys,hashlib,re,copy,difflib,math
W=Path('/workspace');sys.path.insert(0,str(W/'patches'));import hazscan
sha=lambda p:hashlib.sha256(p.read_bytes()).hexdigest()
rows=json.loads((W/'results/generation.json').read_text());original=json.loads((W/'specs/case-rows.json').read_text());ids={r['id'] for r in original};rows=[r for r in rows if r['id'] in ids]
stat=[];manifests={5:[],7:[]};groups={}
def clean(s):
 name=re.search(r'^\.protected (\S+)',s,re.M)[1];s=s.replace(name,'KERNEL');s=re.sub(r'^// (?:Copyright Advanced Micro Devices.*|SPDX-License-Identifier: MIT)\n','',s,flags=re.M);return re.sub(r'^.*s_nop \d+.*(?:hazscan|hazfix|hazsweep|hazard).*\n','',s,flags=re.M)
for r in rows:
 assert r['generated'],r
 orig=W/r['original_path'];mode=r['parent_mode'];p=W/'kernels'/f"{r['id']}-afc{mode}.s"
 assert clean(orig.read_text())==clean(p.read_text()),('parent mismatch',r['id'])
 r['raw_parent_identity']=True
 # Preserve the exact existing case-study padded parent; newly generated modes receive the same hazard rules.
 p.write_bytes(orig.read_bytes());variants=[]
 for afc in [1,0,2]:
  p=W/'kernels'/f"{r['id']}-afc{afc}.s";rawsha=sha(p)
  if afc!=mode:
   # Replay only the already-recorded padding at byte-identical source blocks. This leaves inherited generator hazards unchanged.
   source=p.read_text();old=orig.read_text();ol=old.splitlines(True);nl=source.splitlines(True)
   oi=[i for i,l in enumerate(ol) if re.search(r's_nop \d+.*(?:hazscan|hazfix|hazsweep|hazard)',l)];base=[l for i,l in enumerate(ol) if i not in set(oi)]
   blocks=difflib.SequenceMatcher(a=base,b=nl,autojunk=False).get_matching_blocks();mapping={i+k:j+k for i,j,n in blocks for k in range(n)};adds={};basepos=0
   for i,l in enumerate(ol):
    if i in oi:
     if basepos in mapping:adds.setdefault(mapping[basepos],[]).append(l)
    else:basepos+=1
   p.write_text(''.join(''.join(adds.get(i,[]))+l for i,l in enumerate(nl)));fixed=dict(kind='identical-inherited-padding',sites=sum(map(len,adds.values())))
  else:fixed=None
  scan=hazscan.scan(p);assert scan['pk_f32_invalid_opsel']==0,(r['id'],afc,scan['counts'])
  stat.append(dict(id=r['id'],afc=afc,source_sha256=sha(p),raw_sha256=rawsha,fix=fixed,scan=scan));r['source_sha256'][str(afc)]=sha(p)
  role=r['role']+('_mt16' if '@mt16' in r['shape'] else '');label=role+['_inline0','_afc1','_none0'][afc];parts=r['launch_spec'].split(':');layout=parts[0].split('=')[1];grid=int(parts[2]);word=parts[3];opts=':'.join(parts[4:])
  if r['shape']=='1152_2048_5120':grid=198;word='0x40010001';opts='block=256,info0=0,sk=1152/2048/5120/128/96/256/0'
  if r['shape']=='25600_32_6144':grid=200;word='0x40010001';opts='block=256,info0=0,sk=25600/32/6144/128/32/256/0'
  spec=f'{label}={layout}:{p}:{grid}:{word}:{opts}'
  variants.append(dict(label=label,spec=spec,sha256=sha(p),case_id=r['id'],afc=afc))
  print('STATIC',r['id'],afc,scan['sites'],flush=True)
 # Full padded diff plus raw diff prove activation emission only; the matrix loop prefix is byte-identical.
 a=(W/'kernels'/f"{r['id']}-afc1.s").read_text();b=(W/'kernels'/f"{r['id']}-afc0.s").read_text();c=(W/'kernels'/f"{r['id']}-afc2.s").read_text()
 for tag,x,y in [('afc',a,b),('none',a,c)]:
  (W/'diffs'/f"{r['id']}-{tag}-padded.diff").write_text(''.join(difflib.unified_diff(x.splitlines(True),y.splitlines(True),fromfile='AFC1',tofile='AFC0-'+tag)))
 groups.setdefault(r['shape'].split('@')[0],[]).extend(variants)
 (W/'results/static.json').write_text(json.dumps(stat,indent=2)+'\n')
(W/'results/generation-accepted.json').write_text(json.dumps(rows,indent=2)+'\n')
for i,(shape,vs) in enumerate(groups.items()):
 M,N,K=map(int,shape.split('_'));gpu=5 if i%2==0 else 7
 # Include each MT16 study in the same set as the corresponding split-K study.
 # Distinct bytes includes X, W, SX, SW (plain format per-row scales).
 bytes_per_slot=(N*K+M*K)+(N*K//32+M*K//1024);slots=min(96,max(4,math.ceil(400*2**20/bytes_per_slot)))
 r=dict(id='afccheck-'+shape,shape=f'{N}_{K}_{M}',M=M,N=N,K=K,slots=slots,container_label=gpu,physical_gpu=12-gpu,variants=[dict(label='prod',spec='prod=plain:prod:0:0'),*vs],final=vs[-1]['label'])
 manifests[gpu].append(r)
for gpu,ms in manifests.items():(W/'specs'/f'manifest-gpu{gpu}.json').write_text(json.dumps(ms,indent=2)+'\n')
print('PREPARE_DONE',flush=True)
