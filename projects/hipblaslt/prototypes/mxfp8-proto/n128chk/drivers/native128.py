# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Preserve the generated PLR/SPREAD contracts in fixed-shape split-K bodies.

The source's LDS layouts, scale byte windows and global load mappings are retained.
Native PLR reads half 1 under half 0 MFMAs and next half 0 under half 1.
"""
import re

def regs(s):
 out=set()
 for a,b,c in re.findall(r'v\[(\d+):(\d+)\]|\bv(\d+)\b',s):out.update(range(int(a),int(b)+1) if a else [int(c)])
 return out

def readparts(lines):
 r0=[];r1=[];scale=[]
 for l in lines:
  if not l.startswith('ds_read'):continue
  if 'MXSA' in l or 'MXSB' in l:scale.append(l)
  elif regs(l.split(',',1)[0])&set(list(range(20,36))+list(range(52,68))):r0.append(l)
  else:r1.append(l)
 assert len(r0)==8 and len(r1)==8,(r0,r1)
 return r0,r1,scale

def aligned(scale):
 load=[];fix=[]
 for i,l in enumerate(scale):
  q=re.match(r'ds_read_b32 (v\d+), (v\d+) offset:(\d+)',l);assert q,l
  dest,addr,off=q.groups();raw=192+2*i;byte=202+i;al=204+i
  load += [f'v_and_b32 v{byte}, 3, {addr}\n',f'v_and_b32 v{al}, 0xfffffffc, {addr}\n',f'ds_read_b64 v[{raw}:{raw+1}], v{al} offset:{off} // native aligned {"MXSA" if i==0 else "MXSB"} group\n']
  fix += [f'v_alignbyte_b32 {dest}, v{raw+1}, v{raw}, v{byte} // retain exact source scale byte window\n']
 return load,fix

def spread(prefix):
 # Move only the current iteration's complete refill into MFMA intervals.
 # The dependency group ending in an EXEC restore remains atomic.
 pos=prefix.rfind('s_barrier')
 if pos<0:return prefix,[]
 pos=prefix.index('\n',pos)+1
 first=re.search(r'^s_(?:add_u32|mov_b32) m0,',prefix[pos:],re.M)
 if not first:return prefix,[]
 a=pos
 block=prefix[a:]
 if not 'buffer_load_' in block:return prefix,[]
 # Do not relocate read-coordinate setup: it is separate from refill.
 readsetup=re.search(r'^v_add_u32 v100,',block,re.M)
 tail=''
 if readsetup:tail=block[readsetup.start():];block=block[:readsetup.start()]
 atoms=[];pos=0;execdepth=False
 for m in re.finditer(r'^buffer_load_[^\n]*\n',block,re.M):
  end=m.end()
  # Keep restricted EXEC scale copies together to avoid masking MFMAs.
  z=block[pos:end]
  if 's_mov_b64 exec' in z and not 's_mov_b64 exec, -1' in z:
   close=block.find('s_mov_b64 exec, -1',end)
   if close>=0:
    end=block.index('\n',close)+1
   else:raise AssertionError('restricted EXEC without restore')
  if m.start()<pos:continue
  atoms.append(block[pos:end]);pos=end
 if not atoms:return prefix,[]
 atoms[-1]+=block[pos:]
 return prefix[:a]+tail,atoms

def transform(s,plr=True,gr=True,align=True):
 marker=re.search(r'/\* ===== (?:t128 ring hack:|m128[bc] specialized fast path)',s)
 if not marker:return s,dict(changed=False)
 a=marker.start();dynamic='t128 ring hack:' in marker[0]
 if dynamic:b=s.index('/* ===== end t128 ring hack ===== */',a)+len('/* ===== end t128 ring hack ===== */')
 else:b=s.index('label_SP_Generic:',a)
 if dynamic and 'label_UNB_Rolled:' in s[a:b]:
  b=s.index('label_UNB_Rolled:',a);dynamic=False
 region=s[a:b];original=region
 mf=list(re.finditer(r'^v_mfma[^\n]*\n',region,re.M));assert len(mf)%8==0
 # Any original hand-unroll has a rolled fallback. Patch each copy while
 # retaining separate entries; fixed sequential runs use the unrolled copy.
 groups=[];last=0
 for k in range(0,len(mf),8):
  m=mf[k:k+8];pre=region[last:m[0].start()]
  ds=list(re.finditer(r'^ds_read[^\n]*\n',pre,re.M));assert ds,pre[-1000:]
  first=ds[0].start();r0,r1,sc=readparts([x[0] for x in ds]);load,fix=aligned(sc) if align else (sc,[])
  prefix=pre[:first];after=pre[first:]
  # All mapped local reads in this domain belong to this 256-K tile.
  after=re.sub(r'^ds_read[^\n]*\n|^s_waitcnt lgkmcnt\([^\n]*\n','',after,flags=re.M)
  prefix+=after
  prefix,atoms=spread(prefix) if gr else (prefix,[])
  between=[region[m[i].end():m[i+1].start()] for i in range(7)]
  groups.append(dict(pre=prefix,r0=r0,r1=r1,sc=load,fix=fix,mf=[x[0] for x in m],between=between,atoms=atoms,start=last,end=m[-1].end()))
  last=m[-1].end()
 tail=region[last:]
 # Dynamic copies have their own local labels; keep guard failures on the
 # byte-identical original ring. Fixed split tiles have exactly five steps.
 head=groups[0]['pre'];prime=''
 if dynamic and plr:
  # Prime before any branch can enter a drain or the steady loop.
  pos=head.rfind('s_mov_b32 s61, 0')
  assert pos>=0,head[-1000:]
  pos=head.index('\n',pos)+1
  setup=''.join(re.findall(r'^v_add_u32 v10[0-5],[^\n]*\n',head,re.M))
  assert len(setup.splitlines())==6,setup
  prime='s_waitcnt vmcnt(0) // native first-half availability\ns_waitcnt lgkmcnt(0)\ns_barrier\n'+setup+''.join(groups[0]['r0']+groups[0]['sc'])
  groups[0]['pre']=head[:pos]+prime+head[pos:]
 out=[]
 for i,g in enumerate(groups):
  prefix=g['pre']
  if plr and not dynamic and i>0:
   prefix=re.sub(r'^s_waitcnt vmcnt\([^\n]*\n|^s_waitcnt lgkmcnt\([^\n]*\n|^s_barrier[^\n]*\n','',prefix,flags=re.M)
  out.append(prefix)
  # Dynamic steady/drain entries already have half0 primed; sequential fixed
  # bodies prime only the first tile. Local half1 stays in its mapped bank.
  if not plr or (i==0 and not dynamic):out.extend(g['r0']+g['sc'])
  out.append('s_waitcnt lgkmcnt(0) // native current half0 operands\n');out.extend(g['fix']);out.append('s_nop 1\n')
  if not plr:out.extend(g['r1'])
  for j,m in enumerate(g['mf']):
   if j==4:out.append('s_waitcnt lgkmcnt(0) // native current half1 operands\n')
   out.append(m)
   if plr and j==0:out.extend(g['r1'])
   for k,atom in enumerate(g['atoms']):
    if j==min(3,k*4//len(g['atoms'])):out.append(atom)
   # Existing inserted partial stores/waits remain in their original interval.
   if j<7:out.append(g['between'][j])
   if plr and j==4:
    if dynamic:
     # D1 is final. The steady loop and every other drain have a successor.
     current=g['pre']
     labels=re.findall(r'^(label_[A-Za-z0-9_]+):',current,re.M)
     lastlabel=labels[-1] if labels else ''
     successor=not lastlabel.endswith('_D1')
     if successor:
      pitch=int(re.search(r's_add_u32 s61, s61, (\d+)',original)[1]);total=int(re.search(r's_cmp_eq_u32 s61, (\d+)',original)[1])
      out.append('s_waitcnt vmcnt(0) // native next-half availability\ns_barrier // preserve cross-wave LDS publication\n')
      out += [f'v_mov_b32 v215, {total-pitch}\n', 'v_cmp_eq_u32 vcc, s61, v215\n']
      for n in range(6):
       out += [f'v_add_u32 v{208+n}, {pitch}, v{100+n}\n',f'v_add_u32 v214, {-total}, v{208+n}\n',f'v_cndmask_b32 v{208+n}, v{208+n}, v214, vcc\n']
      reads=g['r0']+([re.sub(r'\bv10([0-5])\b',lambda m:'v'+str(208+int(m[1])),l) for l in []])
      # Original scales are regenerated against the next mapped address.
      originals=readparts(re.findall(r'^ds_read[^\n]*\n',original[g['start']:g['end']],re.M))[2]
      loads,_=aligned(originals) if align else (originals,[])
      for l in g['r0']+loads:out.append(re.sub(r'\bv10([0-5])\b',lambda m:'v'+str(208+int(m[1])),l))
    elif i+1<len(groups):
     ng=groups[i+1]
     # Consecutive emitted tiles have explicit ring address setup. Moving the
     # availability wait and read setup retains complete source dependency.
     setup=''.join(re.findall(r'^v_add_u32 v10[0-5],[^\n]*\n',ng['pre'],re.M))
     count=re.findall(r's_waitcnt vmcnt\((\d+)\)',ng['pre'])[-1]
     out.append(f's_waitcnt vmcnt({count}) // native next-half availability\ns_barrier\n'+setup)
     out.extend(ng['r0']+ng['sc'])
  out.append('/* splitkkeep: native PLR/SPREAD end tile */\n')
 region=''.join(out)+tail
 if dynamic and plr:
  # Guard before the ring mutates any state. Keep all original local labels
  # unique in the non-five-iteration fallback; external joins are unchanged.
  local=set(re.findall(r'^(label_[A-Za-z0-9_]+):',original,re.M));backup=original
  for label in sorted(local,key=len,reverse=True):backup=re.sub(r'\b'+label+r'\b',label+'_SKKOriginal',backup)
  region='s_cmp_eq_u32 s[sgprLoopCounterL], 5\ns_cbranch_scc0 label_SKKOriginalRing\n'+region+'\ns_branch label_SkipToEnd\nlabel_SKKOriginalRing:\n'+backup
 return s[:a]+region+s[b:],dict(changed=True,dynamic=dynamic,groups=len(groups),PLR=plr,SPREAD=gr,aligned_scales=align)
