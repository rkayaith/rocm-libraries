# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Restore native SPREAD to independent activation/weight-lookahead emitters too."""
from pathlib import Path
import re,json,hashlib,difflib
W=Path(__file__).resolve().parents[1]
exec((W/'drivers/schedule.py').read_text().split('rows=json.loads')[0])

def deep(s):
 if '/* W tile ' not in s:return s
 # Attach tile ownership to every GR before splitting any block into atoms.
 for m in reversed(list(re.finditer(r'/\* ([BW]) tile (\d+) -> [^\n]*\*/\n',s))):
  end=m.end()
  for l in s[end:].splitlines(True):
   if re.match(r'^(buffer_load|s_(?:add_u32|addc_u32|mov_b32|nop))',l):end+=len(l)
   else:break
  old=s[m.end():end];new=re.sub(r'^(buffer_load[^\n]*)',lambda z:z[1]+' // PLSKEEP_GR '+m[1]+' '+m[2],old,flags=re.M);s=s[:m.end()]+new+s[end:]
 starts=list(re.finditer(r'/\* DTV iteration \d+[^\n]*\*/',s))
 for ii,mm in reversed(list(enumerate(starts))):
  a=mm.start();b=starts[ii+1].start() if ii+1<len(starts) else s.index('/* ===== end DTV fast path',a);blk=s[a:b]
  blocks=[]
  for m in re.finditer(r'/\* ([BW]) tile \d+ -> [^\n]*\*/\n',blk):
   end=m.end()
   for l in blk[end:].splitlines(True):
    if re.match(r'^(buffer_load|s_(?:add_u32|addc_u32|mov_b32|nop))',l):end+=len(l)
    else:break
   blocks.append((m.start(),end,m[1],blk[m.start():end]))
  if not blocks:continue
  aa=[]
  for typ in ['W','B']:
   for x,y,t,bb in blocks:
    if t==typ:aa+=atoms(bb)
  for x,y,t,bb in reversed(blocks):blk=blk[:x]+blk[y:]
  n=sum(x.count('buffer_load') for x in aa)
  # Own weight wait originally counted every future GR atom, all now later.
  def adjust(m):return m[0].replace('vmcnt('+m[1]+')','vmcnt('+str(max(0,int(m[1])-n))+')')
  blk=re.sub(r's_waitcnt vmcnt\((\d+)\)[^\n]*weights \(own wave\)[^\n]*',adjust,blk)
  mf=list(re.finditer(r'^v_mfma_scale[^\n]*\n',blk,re.M))[:8];assert len(mf)==8
  buckets=[[] for _ in range(8)]
  for j,x in enumerate(aa):buckets[min(7,j*8//len(aa))].append(x)
  for j,m in reversed(list(enumerate(mf))):blk=blk[:m.start()]+'/* PLSKEEP native SPREAD independent slot '+str(j)+' */\n'+''.join(buckets[j])+blk[m.start():]
  s=s[:a]+blk+s[b:]
 # Recount actual VMEM issue order, including early entry weight loads. Native
 # placement changes which own-tile loads are younger than each barrier wait.
 count=0;last={};out=[]
 for l in s.splitlines(True):
  if l.startswith('buffer_load'):
   m=re.search(r'PLSKEEP_GR ([BW]) (\d+)',l)
   if m:last[m[1],int(m[2])]=count
   count+=1
  m=re.search(r's_waitcnt vmcnt\((\d+)\).*tile (\d+) (activations landed|weights \(own wave\))',l)
  if m:
   key=('B' if m[3]=='activations landed' else 'W',int(m[2]));assert key in last,key;n=count-last[key]-1;assert 0<=n<=62,(key,n);l=l.replace('vmcnt('+m[1]+')','vmcnt('+str(n)+')')
  out.append(l)
 return ''.join(out)
rows=json.loads((W/'specs/manifest.json').read_text());audit=[]
for r in rows:
 if r['M']!=25600:continue
 for v,q in zip(r['variants'],r['path_rows']):
  if v['label']=='prod':continue
  p=W/q['kernel_path'];s=p.read_text();out=deep(s);p.write_text(out);v['sha256']=hashlib.sha256(out.encode()).hexdigest();p.with_suffix('.independent-spread.diff').write_text(''.join(difflib.unified_diff(s.splitlines(True),out.splitlines(True),fromfile='before/'+p.name,tofile='kernels/'+p.name)));audit.append(dict(label=v['label'],sha256=v['sha256'],independent_slots=out.count('SPREAD independent slot')))
 # Copy-issue-order is canonical native W/B SPREAD in both paths now.
 r['variants']=[v for v in r['variants'] if v['label']!='n25600_order'];r['path_rows']=[q for q in r['path_rows'] if q['label']!='n25600_order']
(W/'specs/manifest.json').write_text(json.dumps(rows,indent=2)+'\n');(W/'results/independent-spread-static.json').write_text(json.dumps(audit,indent=2)+'\n');print('DEEP_SPREAD_DONE',len(audit))
