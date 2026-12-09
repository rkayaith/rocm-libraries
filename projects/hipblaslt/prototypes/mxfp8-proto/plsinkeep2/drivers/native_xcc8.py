# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Tune the existing native WorkGroupMappingXCC parameter from two groups to eight."""
from pathlib import Path
import json,hashlib
W=Path(__file__).resolve().parents[1];rs=json.loads((W/'specs/manifest.json').read_text());r=next(r for r in rs if r['M']==25600)
r['variants']=[v for v in r['variants'] if v['label']!='probe_load_spread'];g=next(v for v in r['variants'] if v['label']=='scalar_global_store');g.update(label='probe_scalar_global_store',spec=g['spec'].replace('scalar_global_store=','probe_scalar_global_store=',1),diagnostic_only=True,kernel_path='kernels/'+r['shape']+'-scalar_global_store.s',compared_to='specialized_guarded_epilogue');r['path_rows']=[q for q in r['path_rows'] if q['label']!='scalar_global_store']
parent='specialized_guarded_epilogue';p=W/'kernels'/f'{r["shape"]}-{parent}.s';s=p.read_text()
for old,new in [('s_lshr_b32 s97, s[sgprWorkGroup0], 1','s_lshr_b32 s97, s[sgprWorkGroup0], 3'),('s_and_b32 s98, s[sgprWorkGroup0], 1','s_and_b32 s98, s[sgprWorkGroup0], 7'),('s_mul_i32 s98, s98, 100','s_mul_i32 s98, s98, 25'),('s_lshr_b32 s2, s13, 1','s_lshr_b32 s2, s13, 3'),('s_and_b32 s3, s13, 1','s_and_b32 s3, s13, 7'),('s_mul_i32 s3, s3, 100','s_mul_i32 s3, s3, 25')]:
 assert s.count(old)==1,old;s=s.replace(old,new)
s=s.replace('tile = wg/2 + (wg%2)*100 (WGMXCC 2, 200 WGs)','tile = wg/8 + (wg%8)*25 (native WGMXCC 8, 200 WGs)').replace('tile map WGMXCC 2','tile map native WGMXCC 8');out=W/'kernels'/f'{r["shape"]}-native_xcc8.s';out.write_text(s)
v=next(v for v in r['variants'] if v['label']==parent);new=dict(v,label='native_xcc8',spec=v['spec'].replace(parent+'=','native_xcc8=',1).replace(str(p).replace(str(W),'/workspace'),str(out).replace(str(W),'/workspace'))+',asisgrid=1,block=256,p32=8/0x40080010',sha256=hashlib.sha256(s.encode()).hexdigest());idx=next(i for i,v in enumerate(r['variants']) if v.get('diagnostic_only'));r['variants'].insert(idx,new)
r['path_rows'].append(dict(label='native_xcc8',description='XCD-grouping: native WorkGroupMappingXCC=8 (was2), retaining its exact closed-form specialization for the200-tile grid',produced_by='native generator parameter with hand-patched specialization',kernel_path=str(out.relative_to(W))));r['final']='native_xcc8';r['id']='plsinkeep2-native-xcc8-32_6144_25600';r['variants'].append(dict(new,label='probe_load_spread',spec=new['spec'].replace('native_xcc8=','probe_load_spread=',1),diagnostic_only=True,kernel_path=str(out.relative_to(W)),compared_to='native_xcc8'))
# Native XCCG_nonzero mapping at CU_Count256, numWG200: all workgroups fit one partial CU group.
actual=[]
for wg in range(200):
 native=(wg//256)*256+(wg%256)//8+(wg%8)*((200 if wg>0 else 256)//8)
 closed=wg//8+(wg%8)*25;assert native==closed;actual.append(closed)
assert sorted(actual)==list(range(200));(W/'results/native-xcc8-map.json').write_text(json.dumps(dict(native_parameter='WorkGroupMappingXCC',original_word='0x40020010',target_word='0x40080010',CU_Count=256,numWG=200,permutation=actual,launch_patch='p32=8/0x40080010',generic='Unmodified generated chiplet_transform sees the native8 parameter; ineligible epilogues retain the same launch patch.'),indent=2)+'\n');(W/'specs/manifest.json').write_text(json.dumps(rs,indent=2)+'\n');print('NATIVE_XCC8_BUILT')
