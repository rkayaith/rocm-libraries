# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
from pathlib import Path
import json,hashlib
W=Path(__file__).resolve().parents[1];rs=json.loads((W/'specs/manifest.json').read_text());r=next(r for r in rs if r['M']==25600);parent='specialized_guarded_epilogue';p=W/'kernels'/f'{r["shape"]}-{parent}.s';v=next(v for v in r['variants'] if v['label']==parent)
r['variants']=[v for v in r['variants'] if v['label']!='probe_load_spread'];old=next(v for v in r['variants'] if v['label']=='native_xcc8');old.update(label='probe_native_xcc8',spec=old['spec'].replace('native_xcc8=','probe_native_xcc8=',1),diagnostic_only=True,kernel_path='kernels/'+r['shape']+'-native_xcc8.s',compared_to=parent);r['path_rows']=[q for q in r['path_rows'] if q['label']!='native_xcc8']
for factor,shift,mask in [(1,0,0),(4,2,3)]:
 s=p.read_text()
 for a,b in [('s_lshr_b32 s97, s[sgprWorkGroup0], 1',f's_lshr_b32 s97, s[sgprWorkGroup0], {shift}'),('s_and_b32 s98, s[sgprWorkGroup0], 1',f's_and_b32 s98, s[sgprWorkGroup0], {mask}'),('s_mul_i32 s98, s98, 100',f's_mul_i32 s98, s98, {200//factor}'),('s_lshr_b32 s2, s13, 1',f's_lshr_b32 s2, s13, {shift}'),('s_and_b32 s3, s13, 1',f's_and_b32 s3, s13, {mask}'),('s_mul_i32 s3, s3, 100',f's_mul_i32 s3, s3, {200//factor}')]:assert s.count(a)==1;s=s.replace(a,b)
 label='native_xcc'+str(factor);out=W/'kernels'/f'{r["shape"]}-{label}.s';out.write_text(s);word=0x40000010|(factor<<16)
 new=dict(v,label=label,spec=v['spec'].replace(parent+'=',label+'=',1).replace(str(p).replace(str(W),'/workspace'),str(out).replace(str(W),'/workspace'))+f',asisgrid=1,block=256,p32=8/{hex(word)}',sha256=hashlib.sha256(s.encode()).hexdigest())
 if factor==1:
  idx=next(i for i,v in enumerate(r['variants']) if v.get('diagnostic_only'));r['variants'].insert(idx,new);r['path_rows'].append(dict(label=label,description='XCD-grouping: native WorkGroupMappingXCC=1 (was2), retaining exact native mapping in specialization for the200-tile grid',produced_by='hand-patched assembly; native generator launch parameter',kernel_path=str(out.relative_to(W))));r['final']=label
 else:new.update(label='probe_'+label,spec=new['spec'].replace(label+'=','probe_'+label+'=',1),diagnostic_only=True,kernel_path=str(out.relative_to(W)),compared_to=parent);r['variants'].append(new)
 actual=[wg//factor+(wg%factor)*(200//factor) for wg in range(200)];assert sorted(actual)==list(range(200));(W/'results'/f'{label}-map.json').write_text(json.dumps(dict(native_parameter='WorkGroupMappingXCC',target_word=hex(word),CU_Count=256,numWG=200,permutation=actual),indent=2)+'\n')
v=next(v for v in r['variants'] if v['label']==r['final']);r['variants'].append(dict(v,label='probe_load_spread',spec=v['spec'].replace(r['final']+'=','probe_load_spread=',1),diagnostic_only=True,kernel_path='kernels/'+r['shape']+'-'+r['final']+'.s',compared_to=r['final']));r['id']='plsinkeep2-native-xcc1-32_6144_25600';(W/'specs/manifest.json').write_text(json.dumps(rs,indent=2)+'\n');print('NATIVE_XCC_CHOICES_BUILT')
