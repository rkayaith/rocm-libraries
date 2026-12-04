# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
from pathlib import Path
import json,hashlib
W=Path('/workspace');R=Path('/prototypes/round7');p=W/'specs/manifest.json';rows=json.loads(p.read_text())
for chain,label in [('m32','dtv4'),('m128','dtv'),('m512','dtv'),('du512','pc'),('s1792','pc'),('tile48','f44-xcd')]:
 d=json.loads((R/f'remeasure/manifests/chain-{chain}.json').read_text());v=next(v for v in d['variants'] if v['label']==label);src=R/'remeasure'/v['code'].split('/workspace/',1)[1];assert src.exists()
 launch=v['launch'];grid=launch['grid'][0];block=launch['block'][0];args=launch['args'];xo=[f'block={block}',f"info0={args.get('kernel info0',0)}",f"arg.numWG={args['numWG']}"]
 if 'streamk' in launch:
  k=launch['streamk'];xo.append('sk='+ '/'.join(str(k[f]) for f in ['m','n','k','mt0','mt1','du'])+'/'+str(int(k['uniform']))+'/'+str(k['grid']))
 M,N,K=d['m'],d['n'],d['k'];tag='legacy_'+chain;spec=f'{tag}={v["layout"]}:{src}:{grid}:{args["kernel info1"]}:'+','.join(xo);h=hashlib.sha256(src.read_bytes()).hexdigest()
 if not any(r['tag']==tag for r in rows):rows.append(dict(tag=tag,shape=f'{N}_{K}_{M}',spec=spec,source=str(src),sha256=h,kind='earlier-chain-final',source_record=f'remeasure/manifests/chain-{chain}.json'))
p.write_text(json.dumps(rows,indent=2)+'\n');print('INVENTORY',len(rows),flush=True)
