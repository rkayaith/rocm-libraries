# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
from pathlib import Path
import re,json,hashlib
W=Path(__file__).resolve().parents[1];rs=json.loads((W/'specs/manifest.json').read_text());r=next(r for r in rs if r['M']==25600)
r['variants']=[v for v in r['variants'] if v['label'] not in ['probe_load_spread','probe_remove_storehint','probe_remove_xcc']]
v=next(v for v in r['variants'] if v['label']=='cross_tile_lr');r['variants'].remove(v);v.update(label='probe_cross_tile_lr',spec=v['spec'].replace('cross_tile_lr=','probe_cross_tile_lr=',1),diagnostic_only=True,compared_to='plain_output_store');r['variants'].append(v);r['path_rows']=[q for q in r['path_rows'] if q['label']!='cross_tile_lr'];r['final']='plain_output_store';p=W/'kernels'/f'{r["shape"]}-plain_output_store.s';s=p.read_text()
for label in ['probe_scalar_global_store','probe_terminal_wait_trim','probe_direct_entry']:
 v=next(v for v in r['variants'] if v['label']==label);out=W/v['kernel_path'];q=s
 if label=='probe_scalar_global_store':
  a=q.index('label_KEEP_SpecializedEligible:');b=q.index('label_KEEP_Generic_DTV:',a);body=q[a:b];first='buffer_store_dwordx4 v[24:27], v21, s[92:95], 0 offen';second='buffer_store_dwordx4 v[28:31], v21, s[92:95], s89 offen';assert body.count(first)==body.count(second)==1;body=body.replace(first,'global_store_dwordx4 v21, v[24:27], s[92:93]').replace(second,'v_add_u32 v22, s89, v21 // same second-half byte offset\nglobal_store_dwordx4 v22, v[28:31], s[92:93]').replace('s_mov_b32 s94, BufferOOB\ns_mov_b32 s95, Srd127_96\n','');q=q[:a]+body+q[b:]
 elif label=='probe_terminal_wait_trim':
  a=q.index('label_KEEP_SpecializedEligible:');b=q.index('label_KEEP_Generic_DTV:',a);body=q[a:b];cut=body.index('/* D SRD:');front=body[:cut];tail=body[cut:];front,n=re.subn(r'^s_waitcnt (?:lgkmcnt|vmcnt)\(0\)[^\n]*\n','',front,flags=re.M);assert n==4;front,n=re.subn(r'^s_barrier[^\n]*\n','',front,flags=re.M);assert n==3;front,n=re.subn(r'^s_nop 1[^\n]*alpha >= numSgprPreload[^\n]*\n','',front,flags=re.M);assert n==1;q=q[:a]+front+tail+q[b:]
 else:
  for line in ['s_mov_b32 s68, 24 // original epilogue guard state\n','s_mov_b32 s69, 0\n','s_mov_b32 s5, 0 // ArgType\n','s_load_dwordx8 s[88:95], s[sgprKernArgAddress:sgprKernArgAddress+1], 160 // lean: scaleA/B, scaleAlphaVec, bias\n','s_load_dword s98, s[sgprKernArgAddress:sgprKernArgAddress+1], 208 // lean: activation type\n']:assert q.count(line)==1,line;q=q.replace(line,'')
 out.write_text(q);v.update(sha256=hashlib.sha256(q.encode()).hexdigest(),compared_to=r['final'])

v=next(v for v in r['variants'] if v['label']==r['final']);r['variants'].append(dict(v,label='probe_load_spread',spec=v['spec'].replace(r['final']+'=','probe_load_spread=',1),diagnostic_only=True,compared_to=r['final']));r['id']='plsinkeep2-final-minimal-32_6144_25600';(W/'specs/manifest.json').write_text(json.dumps(rs,indent=2)+'\n');print('CROSS_REMOVED_NO_DOWNSTREAM_REQUIREMENT')
