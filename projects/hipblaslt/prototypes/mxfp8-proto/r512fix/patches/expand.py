# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Add superseded status and case-study finals, referencing immutable shared kernels."""
from pathlib import Path
import json,hashlib
R=Path('/prototypes/round7');W=Path('/workspace');rows=json.loads((W/'specs/manifest.json').read_text())
def add(tag,sh,src,spec,kind='earlier-chain-final'):
 f=spec.split('=',1)[1].split(':');p=R/src/f[1];assert p.exists(),p;h=hashlib.sha256(p.read_bytes()).hexdigest()
 if any(r['shape']==sh and r['sha256']==h and r['spec'].split(':')[2:]==f[2:] for r in rows):return
 f[0]=tag+'='+f[0];f[1]=str(p);rows.append(dict(tag=tag,shape=sh,spec=':'.join(f),source=str(p),sha256=h,kind=kind))
for r in json.loads((R/'retime48/specs/manifest.json').read_text()):add('earlier_'+r['shape'],r['shape'],'retime48',r['ours_spec'])
for src,fn,labels in [('rotgap','specs/chain-n512.txt',['a5']),('rotgap','specs/chain-n2048.txt',['c7']),('rotgap','specs/chain-m1792.txt',['h2'])]:
 import shlex
 a=shlex.split((R/src/fn).read_text());sh=a[0]
 for i,x in enumerate(a[:-1]):
  if x=='--v' and a[i+1].split('=',1)[0] in labels:add(src+'_'+a[i+1].split('=',1)[0],sh,src,a[i+1])
for src,fn,labels in [('bigstore','results/chain1.json',['c6']),('shortk','results/fin1-32_2048_5120.json',['xlds']),('shortk','results/fin1-4_2048_5120.json',['repi']),('shortk','results/fin1-4_1280_8192.json',['repi'])]:
 p=R/src/fn
 if not p.exists():print('MISSING_RECORD',p);continue
 d=json.loads(p.read_text());T,M,K=d['shape'];sh=f'{T}_{K}_{M}';a=d['argv']
 for i,x in enumerate(a[:-1]):
  if x=='--v' and a[i+1].split('=',1)[0] in labels:add(src+'_'+a[i+1].split('=',1)[0]+'_'+sh,sh,src,a[i+1])
# Selected status table finals take precedence, but the earlier status kernels remain separately audited.
for r in rows:
 if r['kind']=='chain512' and 'route512' in r['source']:
  pass
(W/'specs/manifest.json').write_text(json.dumps(rows,indent=2)+'\n');print('INVENTORY',len(rows),flush=True)
