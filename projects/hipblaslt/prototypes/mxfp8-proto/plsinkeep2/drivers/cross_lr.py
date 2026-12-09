# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Prefetch the next tile's K0 LDS operands after the current K0 MFMAs."""
from pathlib import Path
import re,json,hashlib
W=Path(__file__).resolve().parents[1];rs=json.loads((W/'specs/manifest.json').read_text());r=next(r for r in rs if r['M']==25600);parent='specialized_guarded_epilogue';p=W/'kernels'/f'{r["shape"]}-{parent}.s';s=p.read_text()
starts=list(re.finditer(r'/\* DTV iteration (\d+)[^\n]*\*/',s));assert len(starts)==24
end=s.index('/* ===== end DTV fast path',starts[-1].start());pre=s[:starts[0].start()];post=s[end:];chunks=[s[m.start():(starts[i+1].start() if i+1<len(starts) else end)] for i,m in enumerate(starts)]
for i in range(1,24):
 q=chunks[i];q,n=re.subn(r'^s_waitcnt vmcnt\(\d+\)[^\n]*tile '+str(i)+r' activations landed[^\n]*\n','',q,count=1,flags=re.M);assert n==1
 q,n=re.subn(r'^s_barrier[^\n]*activations landed in every wave[^\n]*\n','',q,count=1,flags=re.M);assert n==1
 for reg in [52,56,60,64]:
  q,n=re.subn(r'^ds_read_b128 v\['+str(reg)+r':'+str(reg+3)+r'\][^\n]*\n','',q,count=1,flags=re.M);assert n==1
 chunks[i]=q
for i in range(23):
 q=chunks[i];mf=list(re.finditer(r'^v_mfma_scale[^\n]*\n',q,re.M));assert len(mf)==8
 j=q.index('s_waitcnt lgkmcnt(0)',mf[3].end());j=q.index('\n',j)+1
 stage=(i+1)%6*8192
 lr=f'/* CROSS_LR next tile {i+1}: K0 operands beyond native K-half PLR */\ns_waitcnt vmcnt(0) // CROSS_LR activation tile {i+1}\ns_barrier // move next tile activation barrier ahead of current K1 MFMAs\ns_nop 7\ns_nop 7 // preserve MFMA operand WAR retirement before reusing K0 bank\nv_add_u32 v88, {stage}, v8\nv_add_u32 v89, {stage}, v10\n'
 for reg,addr,off in [(52,88,0),(56,89,0),(60,88,2048),(64,89,2048)]:lr+=f'ds_read_b128 v[{reg}:{reg+3}], v{addr} offset:{off}\n'
 chunks[i]=q[:j]+lr+q[j:]
s=pre+''.join(chunks)+post
count=0;last={};out=[]
for l in s.splitlines(True):
 if l.startswith('buffer_load'):
  m=re.search(r'PLSKEEP_GR ([BW]) (\d+)',l)
  if m:last[m[1],int(m[2])]=count
  count+=1
 m=re.search(r'CROSS_LR activation tile (\d+)',l)
 if m:
  k=('B',int(m[1]));assert k in last;n=count-last[k]-1;assert 0<=n<=62;l=l.replace('vmcnt(0)','vmcnt('+str(n)+')')
 out.append(l)
s=''.join(out);out=W/'kernels'/f'{r["shape"]}-cross_tile_lr.s';out.write_text(s);v=next(v for v in r['variants'] if v['label']==parent);new=dict(v,label='cross_tile_lr',spec=v['spec'].replace(parent+'=','cross_tile_lr=',1).replace(str(p).replace(str(W),'/workspace'),str(out).replace(str(W),'/workspace')),sha256=hashlib.sha256(s.encode()).hexdigest())
r['variants']=[v for v in r['variants'] if v['label']!='probe_load_spread'];idx=next(i for i,v in enumerate(r['variants']) if v.get('diagnostic_only'));r['variants'].insert(idx,new);r['variants'].append(dict(new,label='probe_load_spread',spec=new['spec'].replace('cross_tile_lr=','probe_load_spread=',1),diagnostic_only=True,kernel_path=str(out.relative_to(W)),compared_to='cross_tile_lr'))
r['path_rows'].append(dict(label='cross_tile_lr',description='cross-tile-lds-prefetch: next K tile K0 operands overlap current K1 MFMAs, beyond preserved native K-half PLR; global-read SPREAD unchanged',produced_by='hand-patched assembly',kernel_path=str(out.relative_to(W))));r['final']='cross_tile_lr';r['id']='plsinkeep2-crosslr-32_6144_25600';(W/'specs/manifest.json').write_text(json.dumps(rs,indent=2)+'\n');print('CROSS_TILE_LR_BUILT',23)
