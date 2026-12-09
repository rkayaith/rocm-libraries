# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Retune the existing activation-lookahead step to FlyDSL nb8 without changing native features."""
from pathlib import Path
import re,json,hashlib
W=Path(__file__).resolve().parents[1];rs=json.loads((W/'specs/manifest.json').read_text());r=next(r for r in rs if r['M']==25600)
for name in ['n25600_look','n25600_order','n25600_wide','specialized_guarded_epilogue','n25600_spro','terminal_wait_trim','plain_output_store','cross_tile_lr']:
 p=W/'kernels'/f'{r["shape"]}-{name}.s';s=p.read_text();p.with_suffix('.before-nb8.s').write_text(s)
 starts=list(re.finditer(r'/\* DTV iteration (\d+)[^\n]*\*/',s));assert len(starts)==24;end=s.index('/* ===== end DTV fast path',starts[-1].start());pre=s[:starts[0].start()];post=s[end:];chunks=[s[m.start():(starts[i+1].start() if i+1<len(starts) else end)] for i,m in enumerate(starts)]
 a=pre.index('/* B tile 0 -> LDS stage 0 */');b=pre.index('/* B tile 1 ->',a);template=pre[a:b]
 for t in [5,6]:
  q=template.replace('B tile 0 -> LDS stage 0','B tile '+str(t)+' -> LDS stage '+str(t)).replace('PLSKEEP_GR B 0','PLSKEEP_GR B '+str(t)).replace('s_add_u32 s91, s95, 0','s_add_u32 s91, s95, '+str(t*8192));pre+=q
 for i,q in enumerate(chunks):
  q,n=re.subn(r'v_add_u32 v88, \d+, v8\nv_add_u32 v89, \d+, v10',f'v_add_u32 v88, {i%8*8192}, v8\nv_add_u32 v89, {i%8*8192}, v10',q,count=1);assert n==1
  if 'CROSS_LR next tile' in q:
   a=q.index('/* CROSS_LR next tile');part=q[a:];part,n=re.subn(r'v_add_u32 v88, \d+, v8\nv_add_u32 v89, \d+, v10',f'v_add_u32 v88, {(i+1)%8*8192}, v8\nv_add_u32 v89, {(i+1)%8*8192}, v10',part,count=1);assert n==1;q=q[:a]+part
  old=i+5;new=i+7
  if old<24:
   first=r'/\* B tile '+str(old)+r' -> LDS stage \d+ \*/\ns_add_u32 s91, s95, \d+\ns_add_u32 m0, s91, 0\ns_nop[^\n]*\nbuffer_load[^\n]*PLSKEEP_GR B '+str(old)+r'\n'
   second=r's_add_u32 m0, s91, 3968\ns_nop[^\n]*\nbuffer_load[^\n]*PLSKEEP_GR B '+str(old)+r'\ns_add_u32 s\[sgprSrdB\][^\n]*\ns_addc_u32 s\[sgprSrdB\+1\][^\n]*\n'
   m=re.search(first,q);assert m,(name,i,'first');z=re.search(second,q);assert z,(name,i,'second')
   if new<24:
    f=m[0].replace('B tile '+str(old)+' -> LDS stage '+str(old%6),'B tile '+str(new)+' -> LDS stage '+str(new%8)).replace('PLSKEEP_GR B '+str(old),'PLSKEEP_GR B '+str(new));f=re.sub(r's_add_u32 s91, s95, \d+',f's_add_u32 s91, s95, {new%8*8192}',f);g=z[0].replace('PLSKEEP_GR B '+str(old),'PLSKEEP_GR B '+str(new))
   else:f='';g=''
   q=q[:z.start()]+g+q[z.end():];m=re.search(first,q);assert m;q=q[:m.start()]+f+q[m.end():]
  chunks[i]=q
 s=pre+''.join(chunks)+post;count=0;last={};out=[]
 for l in s.splitlines(True):
  if l.startswith('buffer_load'):
   m=re.search(r'PLSKEEP_GR ([BW]) (\d+)',l)
   if m:last[m[1],int(m[2])]=count
   count+=1
  m=re.search(r's_waitcnt vmcnt\((\d+)\).*tile (\d+) (activations landed|weights \(own wave\))',l)
  cross=re.search(r'CROSS_LR activation tile (\d+)',l)
  if m or cross:
   key=('B',int(cross[1])) if cross else ('B' if m[3]=='activations landed' else 'W',int(m[2]));assert key in last;n=count-last[key]-1;assert 0<=n<=62;l=re.sub(r'vmcnt\(\d+\)','vmcnt('+str(n)+')',l)
  out.append(l)
 s=''.join(out);p.write_text(s)
 for v in r['variants']:
  if str(p).replace(str(W),'/workspace') in v['spec']:v['sha256']=hashlib.sha256(s.encode()).hexdigest()
r['variants']=[v for v in r['variants'] if v['label']!='probe_load_spread'];v=next(v for v in r['variants'] if v['label']=='cross_tile_lr');v.update(label='probe_cross_tile_lr',spec=v['spec'].replace('cross_tile_lr=','probe_cross_tile_lr=',1),diagnostic_only=True,kernel_path='kernels/'+r['shape']+'-cross_tile_lr.s',compared_to='specialized_guarded_epilogue');r['path_rows']=[q for q in r['path_rows'] if q['label']!='cross_tile_lr'];r['final']='specialized_guarded_epilogue';r['id']='plsinkeep2-nb8-32_6144_25600'
v=next(v for v in r['variants'] if v['label']==r['final']);r['variants'].append(dict(v,label='probe_load_spread',spec=v['spec'].replace(r['final']+'=','probe_load_spread=',1),diagnostic_only=True,kernel_path='kernels/'+r['shape']+'-'+r['final']+'.s',compared_to=r['final']))
(W/'specs/manifest.json').write_text(json.dumps(rs,indent=2)+'\n');print('NB8_RETUNE_DONE')
