# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
from pathlib import Path
import json,re,copy,hashlib,difflib,shutil
W=Path(__file__).resolve().parents[1];S=W.parent/'s4w1x2';out=[];iv=[]
for r in json.loads((S/'specs/chain-manifest.json').read_text()):
 if r['M'] not in [4096,8192]:continue
 for v in r['variants']:
  if v.get('sha256'):
   path=v['spec'].split(':')[1];p=S/path.removeprefix('/workspace/');assert hashlib.sha256(p.read_bytes()).hexdigest()==v['sha256'];q=W/'kernels/s4'/p.relative_to(S/'kernels');q.parent.mkdir(parents=True,exist_ok=True);shutil.copyfile(p,q);v['spec']=v['spec'].replace(path,'/workspace/'+str(q.relative_to(W)))
 r['id']='unbundle-'+r['shape'];r['variants']=[v for v in r['variants'] if v['label'] not in r.get('reference_only',[])]
 for q in r['path_rows']:
  q['original_description']=q.pop('description');q['original_produced_by']=q.pop('produced_by')
 v=next(v for v in r['variants'] if v['label']=='dtv');p=W/v['spec'].split(':')[1].removeprefix('/workspace/');s=p.read_text();a=s.index('/* ===== s4096 FlyDSL-style');b=s.index('label_DV_Fallback:',a);f=s[a:b]
 ms=list(re.finditer(r'/\* B \+ scales tile (\d+) -> stage \d+ \*/\n',f));groups={}
 for m in reversed(ms):
  end=f.index('s_addc_u32 s[sgprSrdMXSB+1]',m.end());end=f.index('\n',end)+1
  groups[int(m[1])]=f[m.start():end];f=f[:m.start()]+f[end:]
 assert len(groups)==5
 for t,g in groups.items():
  pos=f.index(f'/* tile {t} */');f=f[:pos]+g+f[pos:]
 f=re.sub(r's_waitcnt vmcnt\(\d+\)( // own A \+ B/scale loads of tile \d+)',r's_waitcnt vmcnt(0)\1',f)
 ss=s[:a]+f+s[b:];dst=W/'kernels'/f'{r["shape"]}-preshuffle_serial.s';dst.write_text(ss);vv=copy.deepcopy(v);vv['label']='preshuffle_serial';vv['spec']=vv['spec'].replace('dtv=','preshuffle_serial=',1).replace('/workspace/'+str(p.relative_to(W)),'/workspace/'+str(dst.relative_to(W)));vv['sha256']=hashlib.sha256(dst.read_bytes()).hexdigest()
 desc='preshuffle-to-registers: fixed five-tile schedule, three weight tiles ahead; activation/scales loaded serially per tile, generated prologue/epilogue retained'
 r['variants'].insert(2,vv);r['path_rows'].insert(2,dict(label=vv['label'],original_description=desc,original_produced_by='hand-patched assembly',optimization=vv['label']));r['path_rows'][3]['original_description']='lds-ring: fill all five activation/scale tiles into distinct LDS stages before MFMAs; exact original DTV child'
 prev=W/r['variants'][1]['spec'].split(':')[1].removeprefix('/workspace/')
 for child,parent,name in [(dst,prev,'preshuffle_serial'),(p,dst,'lds_ring')]:
  patch=W/'kernels'/f'{r["shape"]}-{name}.diff';patch.write_text(''.join(difflib.unified_diff(parent.read_text().splitlines(True),child.read_text().splitlines(True),fromfile=str(parent.relative_to(W)),tofile=str(child.relative_to(W)))));iv.append(dict(shape=r['shape'],label=name,path=str(child.relative_to(W)),sha256=hashlib.sha256(child.read_bytes()).hexdigest(),parent_sha256=hashlib.sha256(parent.read_bytes()).hexdigest(),diff=str(patch.relative_to(W))))
 out.append(r)
(W/'drivers/s4-manifest.json').write_text(json.dumps(out,indent=2)+'\n');(W/'evidence/s4-sources.json').write_text(json.dumps(iv,indent=2)+'\n');print([(r['shape'],len(r['variants'])) for r in out])
