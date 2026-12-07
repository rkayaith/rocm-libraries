# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Prepare exact vLLM tile configs without loading a GPU runtime."""
from pathlib import Path
import json,hashlib
W=Path(__file__).resolve().parents[1];B=W.parent
base=json.loads((B/'n32chain/kernels/n32-generated/generated/m8192-tuned-config.json').read_text())
rows=json.loads((W/'specs/flydsl-rows.json').read_text());out=[]
for r in rows:
 m,n,k=int(r['N']),int(r['M']),int(r['K']);name=f'm{m}n{n}k{k}'
 # hipBLASLt A is weights: reverse PyTorch/FlyDSL token/weight tile axes.
 if n==512:mt=(64,48);wg=(4,1);wt=(1,3);du=256
 elif n==128:mt=(32,64);wg=(2,2);wt=(1,2);du=128
 elif m in [1152,1792]:mt=(32,32);wg=(2,2);wt=(1,1);du=256
 else:mt=(32,32);wg=(2,1);wt=(1,2);du=512 if m==5120 else 256
 c=json.loads(json.dumps(base));c.update(MatrixInstruction=[16,16,128,1,1,*wt,*wg],DepthU=du,LocalSplitU=1,DirectToLds=1)
 if n==512:c.update(TileProcessingStrategy='None',GlobalSplitU=1,PrefetchLocalRead=0,NonTemporalA=0,NonTemporalD=0,WaveSeparateGlobalReadB=1)
 (W/'specs'/f'{name}-config.json').write_text(json.dumps(c,indent=2)+'\n')
 out.append(dict(name=name,M=m,N=n,K=k,flydsl=r,macro_tile=[*mt,du],mi_wave_tile=list(wt),mi_wave_group=list(wg),num_waves=wg[0]*wg[1],split_k=int(r['splitK']),config=f'specs/{name}-config.json',generator_commit='0dc576dd7fc'))
(W/'specs/generation-manifest.json').write_text(json.dumps(out,indent=2)+'\n')
files={str(p.relative_to(W/'generator')):hashlib.sha256(p.read_bytes()).hexdigest() for p in (W/'generator').rglob('*') if p.is_file()}
(W/'specs/generator-source-audit.json').write_text(json.dumps(dict(commit='0dc576dd7fc',branch='users/liu-yiqian/subtile-lsu-odd-wavetile',differences=[],files=files),indent=2)+'\n')
print('Prepared',len(out),'exact configs and',len(files),'source hashes')
