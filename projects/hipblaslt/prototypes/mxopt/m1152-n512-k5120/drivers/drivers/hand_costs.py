"""Value-preserving hand diagnostics; never modifies generated assembly."""
from pathlib import Path
import re,json,hashlib,copy
W=Path(__file__).resolve().parents[1]
p=W/'hand/512-pipeline_final_compact_old_schedule.s';source=p.read_text();assert 'v17,' not in source[source.index('// RB(0)'):source.index('label_N512_Lean:')]

def address(s,residual=False,sb=False):
 lines=s.splitlines();out=[];current=None;counts=0
 for line in lines:
  match=re.search(r'// RB\((\d+)\) kh([01]) j0',line)
  if match:current=(int(match[1]),int(match[2]));left=6;chunk=0
  if current and left:
   if not residual or current[0] in (5,16):
    m=re.match(r'(ds_read_b128 v\[\d+:\d+\],) (v\d+) offset:(\d+)',line);assert m,line
    if chunk<2:
     baseoffset=int(m[3]);out.append(f'v_add_u32 v17, {baseoffset}, {m[2]} // diagnostic native LR address');counts+=1
    else:
     # The two interleaved bases need independent scratch slots.
     baseoffset=int(m[3])//12288*12288
     if int(m[3])%12288 not in (4096,8192):baseoffset=int(m[3])-4096*(chunk//2)
    scratch='v17' if chunk%2==0 else 'v186'
    if chunk==1:out[-1]=out[-1].replace('v17','v186')
    offset=int(m[3])-int(re.search(r'offset:(\d+)',lines[lines.index(line)-chunk])[1]) if False else 4096*(chunk//2)
    line=f'{m[1]} {scratch} offset:{offset}'+line[m.end():]
   left-=1;chunk+=1
   if left==0:current=None
  if sb and '// MXSB(' in line:
   m=re.match(r'(ds_read_b32 v\d+,) (v\d+) offset:(\d+)',line);assert m,line
   if 'group 0' in line:
    origin=int(m[3]);out.append(f'v_add_u32 v17, {origin}, {m[2]} // diagnostic native SB address');counts+=1
   line=f'{m[1]} v17 offset:{int(m[3])-origin}'+line[m.end():]
  out.append(line)
 return '\n'.join(out)+'\n',counts

def span(s):
 # 17 refills after the initial three panels, all 64-row loads in bounds.
 first=s.index('// RB(0)');a=s[:first];b=s[first:];b,n=re.subn(r'(s_addc_u32 s85, s85, 0)',r'\1\ns_sub_u32 s86, s86, 4096 // diagnostic remaining span',b);assert n==17,n;return a+b,n

def spacing(s):
 a=s.index('// RB(0)');b=s.index('label_N512_Lean:');mid=s[a:b];mid,n=re.subn(r'(v_perm_b32 v(?:117|119),[^\n]*)',r'\1\ns_nop 2 // diagnostic scale dependency spacing',mid);assert n==20,n
 mid,k=re.subn(r'(v_lshrrev_b32 v(?:196|197), v198, v(?:196|197)[^\n]*)',r'\1\ns_nop 2 // diagnostic compact extraction spacing',mid);assert k==20,k;return s[:a]+mid+s[b:],n+k

def accumulator(s):
 at=s.index('v_accvgpr_write acc0, 0');return s[:at]+'\n'.join(f'v_accvgpr_write acc{i}, 0 // diagnostic duplicate native clear' for i in range(12))+'\n'+s[at:],12

def epilogue(s):
 a=s.index('label_N512_Lean:');b=s.index('label_GSU_2:',a);mid=s[a:b]
 def mul(m):
  lo,hi=map(int,m.groups());return f'v_mul_f32 v{lo}, s36, v{lo}\nv_mul_f32 v{hi}, s36, v{hi}'
 def add(m):
  lo,hi=map(int,m.groups());return f'v_add_f32 v{lo}, 0, v{lo}\nv_add_f32 v{hi}, 0, v{hi}'
 mid,n=re.subn(r'v_pk_mul_f32 v\[(\d+):(\d+)\], s\[36:37\], v\[\d+:\d+\] op_sel_hi:\[0,1,1\]',mul,mid);assert n==6,n
 mid,k=re.subn(r'v_pk_add_f32 v\[(\d+):(\d+)\], v\[\d+:\d+\], 0',add,mid);assert k==6,k;return s[:a]+mid+s[b:],12

variants={};counts={}
for name,fn in [('lr-address',lambda s:address(s)),('sb-address',lambda s:address(s,sb=True)[0:2]),('residual-address',lambda s:address(s,residual=True)),('remaining-span',span),('scale-spacing',spacing),('accumulator-clear',accumulator),('scalar-epilogue',epilogue)]:
 text,n=fn(source);variants[name]=text;counts[name]=n
# SB-only excludes the LR changes introduced by address().
lr,_=address(source);both,n=address(source,sb=True);variants['sb-address']=source
lines=source.splitlines();out=[]
for line in lines:
 if '// MXSB(' in line:
  m=re.match(r'(ds_read_b32 v\d+,) (v\d+) offset:(\d+)',line)
  if 'group 0' in line:origin=int(m[3]);out.append(f'v_add_u32 v17, {origin}, {m[2]} // diagnostic native SB address')
  line=f'{m[1]} v17 offset:{int(m[3])-origin}'+line[m.end():]
 out.append(line)
variants['sb-address']='\n'.join(out)+'\n';counts['sb-address']=20
text,n=address(source,sb=True);text,_=span(text);text,_=spacing(text);variants['original-combined']=text;counts['original-combined']=157
text,n=address(source,residual=True);text,_=accumulator(text);text,_=epilogue(text);variants['residual-combined']=text;counts['residual-combined']=32
variants['register-allocation']=source.replace('next_free_vgpr 212','next_free_vgpr 252').replace('.vgpr_count:                 212','.vgpr_count:                 252');counts['register-allocation']=0
r=json.loads((W/'specs/round2-sb.json').read_text())[0];r=copy.deepcopy(r);r['id']='round2-hand-costs';r['variants']=[q for q in r['variants'] if q['label'] in ['prod','mb-final','hand-pipeline_final_compact_old_schedule']]
for name,text in variants.items():
 path=W/'hand'/f'probe-{name}.s';path.write_text(text);label='probe-'+name
 r['variants'].append(dict(label=label,spec=f'{label}=pc:/workspace/hand/{path.name}:240:0x40010006:info0=1,block=256',sha256=hashlib.sha256(text.encode()).hexdigest()))
(W/'specs/round2-hand-costs.json').write_text(json.dumps([r],indent=2)+'\n');(W/'evidence/hand-cost-probes.json').write_text(json.dumps(counts,indent=2)+'\n');print(counts)
