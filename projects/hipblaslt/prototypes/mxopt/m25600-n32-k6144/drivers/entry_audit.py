# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Evaluate native preload scalar guards against captured kernargs; no assembly mutations."""
import re,struct,json,sys
from pathlib import Path
W=Path(__file__).resolve().parents[1]
p=Path(sys.argv[1]);capture=W/'evidence/capture-meta/64/kernarg.bin'
if capture.exists():
 b=bytearray(capture.read_bytes())
else:
 captured=json.loads((W/'evidence/captured-preload-words.json').read_text())
 b=bytearray(struct.pack('<'+'I'*len(captured),*captured))
struct.pack_into('<I',b,8,int(sys.argv[2],0))
words=list(struct.unpack('<'+'I'*(len(b)//4),b[:len(b)//4*4]));regs={i+2:v for i,v in enumerate(words[:11])};regs.update({0:0,1:0,13:0,14:0,15:0});const={};lines=p.read_text().splitlines()
def ev(x):
 x=x.strip()
 if x.startswith('s['):return regs[ev(x[2:-1])]
 if re.fullmatch('s[0-9]+',x):return regs[int(x[1:])]
 if '+' in x:return sum(ev(v) for v in x.split('+'))
 if x in const:return const[x]
 return int(x,0)
def idx(x):return ev(x[2:-1]) if x.startswith('s[') else int(x[1:])
for l in lines:
 if l.startswith('.set '):
  k,v=l[5:].split(',',1)
  try:const[k.strip()]=ev(v)
  except ValueError:pass
labels={l.split(':')[0]:i for i,l in enumerate(lines) if re.match(r'^label_\w+:',l)};pc=labels['label_Preload_Offset_Start'];scc=False;carry=0;checks=[];loads=[]
while True:
 l=lines[pc].split('//')[0].strip();pc+=1
 if 'label_MxoptMt128SetupReady:' in l:outcome='accepted';break
 if 'label_MxoptMt128SetupReject:' in l:outcome='rejected';break
 if '--guards-only' in sys.argv and l.startswith('s_mov_b32 s[sgprWorkGroup0],'):
  outcome='accepted_guards';break
 if not l.startswith('s_'):continue
 op,*tail=l.split(None,1);a=[x.strip() for x in tail[0].split(',')] if tail else []
 if op.startswith('s_load_dword'):
  count=int(op.split('x')[1]) if 'x' in op else 1;dst=a[0];start=ev(dst[2:-1].split(':')[0]) if dst.startswith('s[') else int(dst[1:]);off=regs[0]+ev(a[2]);loads.append(dict(line=pc,effective_offset=off,dwords=count));
  for i in range(count):regs[start+i]=words[off//4+i]
 elif op=='s_mov_b64':
  d=ev(a[0][2:-1].split(':')[0]);s=ev(a[1][2:-1].split(':')[0]);regs[d],regs[d+1]=regs[s],regs[s+1]
 elif op=='s_mov_b32':regs[idx(a[0])]=ev(a[1])
 elif op=='s_and_b32':regs[idx(a[0])]=ev(a[1])&ev(a[2])
 elif op=='s_or_b32':regs[idx(a[0])]=ev(a[1])|ev(a[2])
 elif op=='s_lshr_b32':regs[idx(a[0])]=ev(a[1])>>ev(a[2])
 elif op in ('s_add_u32','s_addc_u32'):
  v=ev(a[1])+ev(a[2])+(carry if op=='s_addc_u32' else 0);regs[idx(a[0])]=v&0xffffffff;carry=v>>32
 elif op=='s_mul_i32':regs[idx(a[0])]=(ev(a[1])*ev(a[2]))&0xffffffff
 elif op=='s_cmp_eq_u32':scc=ev(a[0])==ev(a[1]);checks.append(dict(line=pc,lhs=ev(a[0]),rhs=ev(a[1]),pass_=scc))
 elif op.startswith('s_cbranch'):
  if scc==(op=='s_cbranch_scc1'):pc=labels[a[0]]
 elif op=='s_branch':pc=labels[a[0]]
 elif op in ('s_waitcnt','s_nop'):pass
 elif op=='s_mov_b32' and a[0]=='m0':pass
 else:raise AssertionError((pc,l))
print(json.dumps(dict(source=str(p),outcome=outcome,checks=checks,loads=loads),indent=2))
