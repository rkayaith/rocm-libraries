# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Test activation ring parameters on the feature-preserving final source."""
from pathlib import Path
import re,json,hashlib
W=Path(__file__).resolve().parents[1]
def retune(s,depth):
 stages=depth+1;starts=list(re.finditer(r'/\* DTV iteration (\d+)[^\n]*\*/',s));assert len(starts)==24;end=s.index('/* ===== end DTV fast path',starts[-1].start());pre=s[:starts[0].start()];post=s[end:];chunks=[s[m.start():(starts[i+1].start() if i+1<len(starts) else end)] for i,m in enumerate(starts)]
 a=pre.index('/* B tile 0 -> LDS stage 0 */');b=pre.index('/* B tile 1 ->',a);template=pre[a:b]
 if depth>5:
  for t in range(5,depth):pre+=template.replace('B tile 0 -> LDS stage 0',f'B tile {t} -> LDS stage {t}').replace('PLSKEEP_GR B 0',f'PLSKEEP_GR B {t}').replace('s_add_u32 s91, s95, 0',f's_add_u32 s91, s95, {t*8192}')
 else:
  for t in range(depth,5):
   pat=r'/\* B tile '+str(t)+r' -> LDS stage '+str(t)+r' \*/\n.*?s_addc_u32 s\[sgprSrdB\+1\][^\n]*\n';pre,n=re.subn(pat,'',pre,count=1,flags=re.S);assert n==1
 for i,q in enumerate(chunks):
  q,n=re.subn(r'v_add_u32 v88, \d+, v8\nv_add_u32 v89, \d+, v10',f'v_add_u32 v88, {i%stages*8192}, v8\nv_add_u32 v89, {i%stages*8192}, v10',q,count=1);assert n==1
  old=i+5;new=i+depth
  first=r'/\* B tile '+str(old)+r' -> LDS stage \d+ \*/\ns_add_u32 s91, s95, \d+\ns_add_u32 m0, s91, 0\ns_nop[^\n]*\nbuffer_load[^\n]*PLSKEEP_GR B '+str(old)+r'\n';second=r's_add_u32 m0, s91, 3968\ns_nop[^\n]*\nbuffer_load[^\n]*PLSKEEP_GR B '+str(old)+r'\ns_add_u32 s\[sgprSrdB\][^\n]*\ns_addc_u32 s\[sgprSrdB\+1\][^\n]*\n'
  if old<24:
   m=re.search(first,q);z=re.search(second,q);assert m and z
   if new<24:
    f=m[0].replace(f'B tile {old} -> LDS stage {old%6}',f'B tile {new} -> LDS stage {new%stages}').replace(f'PLSKEEP_GR B {old}',f'PLSKEEP_GR B {new}');f=re.sub(r's_add_u32 s91, s95, \d+',f's_add_u32 s91, s95, {new%stages*8192}',f);g=z[0].replace(f'PLSKEEP_GR B {old}',f'PLSKEEP_GR B {new}')
   else:f=g=''
   q=q[:z.start()]+g+q[z.end():];m=re.search(first,q);assert m;q=q[:m.start()]+f+q[m.end():]
  elif new<24:
   # Use the original iteration18 atoms as templates; place around existing native MFMA slots.
   proto=chunks[18];of=23;fm=re.search(first.replace(str(old),str(of)),proto);gz=re.search(second.replace(str(old),str(of)),proto);assert fm and gz
   f=fm[0].replace(f'B tile {of} -> LDS stage {of%6}',f'B tile {new} -> LDS stage {new%stages}').replace(f'PLSKEEP_GR B {of}',f'PLSKEEP_GR B {new}');f=re.sub(r's_add_u32 s91, s95, \d+',f's_add_u32 s91, s95, {new%stages*8192}',f);g=gz[0].replace(f'PLSKEEP_GR B {of}',f'PLSKEEP_GR B {new}');ms=list(re.finditer(r'^v_mfma_scale[^\n]*\n',q,re.M));assert len(ms)>=8;q=q[:ms[7].end()]+g+q[ms[7].end():];ms=list(re.finditer(r'^v_mfma_scale[^\n]*\n',q,re.M));q=q[:ms[0].end()]+f+q[ms[0].end():]
  chunks[i]=q
 s=pre+''.join(chunks)+post;count=0;last={};out=[]
 for l in s.splitlines(True):
  if l.startswith('buffer_load'):
   m=re.search(r'PLSKEEP_GR ([BW]) (\d+)',l)
   if m:last[m[1],int(m[2])]=count
   count+=1
  m=re.search(r's_waitcnt vmcnt\((\d+)\).*tile (\d+) (activations landed|weights \(own wave\))',l)
  if m:
   key=('B' if m[3]=='activations landed' else 'W',int(m[2]));assert key in last;n=count-last[key]-1;assert 0<=n<=62;l=re.sub(r'vmcnt\(\d+\)',f'vmcnt({n})',l)
  out.append(l)
 return ''.join(out)
if __name__=='__main__':
 rs=json.loads((W/'specs/manifest.json').read_text());r=next(r for r in rs if r['M']==25600);parent=r['final'];p=W/'kernels'/f'{r["shape"]}-{parent}.s';v=next(v for v in r['variants'] if v['label']==parent)
 for probe in ['probe_scalar_global_store','probe_cross_tile_lr','probe_plain_output_store','probe_terminal_wait_trim','probe_direct_entry']:
  vv=next(x for x in r['variants'] if x['label']==probe);pp=W/vv['kernel_path'];ss=pp.read_text()
  for a,b in [('s_lshr_b32 s97, s[sgprWorkGroup0], 1','s_lshr_b32 s97, s[sgprWorkGroup0], 3'),('s_and_b32 s98, s[sgprWorkGroup0], 1','s_and_b32 s98, s[sgprWorkGroup0], 7'),('s_mul_i32 s98, s98, 100','s_mul_i32 s98, s98, 25'),('s_lshr_b32 s2, s13, 1','s_lshr_b32 s2, s13, 3'),('s_and_b32 s3, s13, 1','s_and_b32 s3, s13, 7'),('s_mul_i32 s3, s3, 100','s_mul_i32 s3, s3, 25')]:assert ss.count(a)==1,a;ss=ss.replace(a,b)
  pp.write_text(ss);vv.update(sha256=hashlib.sha256(ss.encode()).hexdigest(),compared_to=parent,spec=vv['spec']+',asisgrid=1,block=256,p32=8/0x40080010')
 for depth in [6,7]:
  s=retune(p.read_text(),depth);name='activation_a'+str(depth);out=W/'kernels'/f'{r["shape"]}-{name}.s';out.write_text(s);r['variants'].append(dict(v,label='probe_'+name,spec=v['spec'].replace(parent+'=','probe_'+name+'=',1).replace(str(p).replace(str(W),'/workspace'),str(out).replace(str(W),'/workspace')),sha256=hashlib.sha256(s.encode()).hexdigest(),diagnostic_only=True,compared_to=parent,kernel_path=str(out.relative_to(W))))
 r['id']='plsinkeep2-final-activation-32_6144_25600';(W/'specs/manifest.json').write_text(json.dumps(rs,indent=2)+'\n');print('ACTIVATION_CHOICES_BUILT')
