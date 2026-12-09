# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Keep the preceding three-tile weight depth through activation lookahead."""
from pathlib import Path
import re,json,hashlib
W=Path(__file__).resolve().parents[1];rs=json.loads((W/'specs/manifest.json').read_text());r=next(r for r in rs if r['M']==25600)
for name in ['n25600_look','n25600_order','n25600_wide','specialized_guarded_epilogue','n25600_spro','terminal_wait_trim','plain_output_store','cross_tile_lr']:
 p=W/'kernels'/f'{r["shape"]}-{name}.s';s=p.read_text();p.with_suffix('.before-weight3.s').write_text(s)
 pat=r'/\* W tile 1 -> VGPR buffer 1 \*/\n(?:buffer_load[^\n]*\n){8}s_add_u32 s96, s96, 4096\ns_addc_u32 s97, s97, 0\n';m=re.search(pat,s);assert m,name
 q=m[0].replace('W tile 1 -> VGPR buffer 1','W tile 2 -> VGPR buffer 2').replace('PLSKEEP_GR W 1','PLSKEEP_GR W 2');q=re.sub(r'v\[(\d+):(\d+)\]',lambda z:'v['+str(int(z[1])+32)+':'+str(int(z[2])+32)+']',q);s=s[:m.end()]+q+s[m.end():]
 starts=list(re.finditer(r'/\* DTV iteration (\d+)[^\n]*\*/',s));assert len(starts)==24;end=s.index('/* ===== end DTV fast path',starts[-1].start());pre=s[:starts[0].start()];post=s[end:];chunks=[s[m.start():(starts[i+1].start() if i+1<len(starts) else end)] for i,m in enumerate(starts)]
 for i,q in enumerate(chunks):
  delta=(i%4-i%3)*32
  def mfma(z):return z[1]+str(int(z[2])+delta)+':'+str(int(z[3])+delta)+z[4]
  q,n=re.subn(r'(^v_mfma_scale[^\n]*?acc\[\d+:\d+\], v\[)(\d+):(\d+)(\][^\n]*\n)',mfma,q,flags=re.M);assert n>=8,(name,i,n)
  old=i+2;new=i+3
  if old<24:
   if new<24:
    d=(new%4-old%3)*32
    def load(z):return z[1]+str(int(z[2])+d)+':'+str(int(z[3])+d)+z[4]+str(new)+'\n'
    q,n=re.subn(r'(^buffer_load_dwordx4 v\[)(\d+):(\d+)(\][^\n]*PLSKEEP_GR W )'+str(old)+r'\n',load,q,flags=re.M);assert n==8,(name,i,n)
    q=q.replace('W tile '+str(old)+' -> VGPR buffer '+str(old%3),'W tile '+str(new)+' -> VGPR buffer '+str(new%4))
   else:
    q,n=re.subn(r'^buffer_load[^\n]*PLSKEEP_GR W '+str(old)+r'\n','',q,flags=re.M);assert n==8
    q=re.sub(r'/\* W tile '+str(old)+r' -> VGPR buffer \d+ \*/\n','',q)
    q,n=re.subn(r's_add_u32 s96, s96, 4096\ns_addc_u32 s97, s97, 0\n','',q,count=1);assert n==1
  chunks[i]=q
 s=pre+''.join(chunks)+post;count=0;last={};out=[]
 for l in s.splitlines(True):
  if l.startswith('buffer_load'):
   m=re.search(r'PLSKEEP_GR ([BW]) (\d+)',l)
   if m:last[m[1],int(m[2])]=count
   count+=1
  m=re.search(r's_waitcnt vmcnt\((\d+)\).*tile (\d+) (activations landed|weights \(own wave\))',l);cross=re.search(r'CROSS_LR activation tile (\d+)',l)
  if m or cross:
   key=('B',int(cross[1])) if cross else ('B' if m[3]=='activations landed' else 'W',int(m[2]));assert key in last;n=count-last[key]-1;assert 0<=n<=62;l=re.sub(r'vmcnt\(\d+\)','vmcnt('+str(n)+')',l)
  out.append(l)
 s=''.join(out);p.write_text(s)
 for v in r['variants']:
  if str(p).replace(str(W),'/workspace') in v['spec']:v['sha256']=hashlib.sha256(s.encode()).hexdigest()
r['id']='plsinkeep2-P3-NB8-32_6144_25600';(W/'specs/manifest.json').write_text(json.dumps(rs,indent=2)+'\n');print('WEIGHT_DEPTH3_RETAINED')
