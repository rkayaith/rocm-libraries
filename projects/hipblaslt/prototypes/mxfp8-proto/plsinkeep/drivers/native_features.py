# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Carry the native PLR1/SPREAD/aligned-scale contracts into fixed-K bodies.

Use the existing mapped read atoms, never invent a new LDS data mapping. Native
subtile PLR places the next 128K operand reads in the preceding MFMA interval.
SPREAD distributes future GR atoms among MFMA intervals. Recount both waits.
"""
import re

def regs(s):
 out=set()
 for a,b,c in re.findall(r'v\[(\d+):(\d+)\]|\bv(\d+)\b',s):
  out.update(range(int(a),int(b)+1) if a else [int(c)])
 return out

def native(s,hand_scales=False):
 start=re.search(r'/\* ===== (?:s5120|m4096n128) fast path: (.*?) =====',s)
 if not start:return s
 a=start.start();b=s.index('label_FP_Fallback:',a);f=s[a:b]
 opts=dict(x.split('=',1) for x in start[1].split())
 n128='m4096n128 fast path:' in start[0]
 nt=int(opts.get('k','1280'))//256 if not n128 else 5
 n=8 if n128 else 4;half=n//2
 mfs=list(re.finditer(r'^v_mfma[^\n]+\n',f,re.M));assert len(mfs)==nt*n,(len(mfs),nt,n)
 mf=[m[0] for m in mfs]
 # Remove complete GR atoms with their SRD advance, preserving pre-kernarg
 # requests. Each atom has an identical data mapping in the frozen body.
 gpat=r'/\* (weights|B \+ scales|activations) K tile (\d+) ->[^\n]*\n.*?(?:s_addc_u32 s89, s89, 0|s_addc_u32 s77, s77, 0)[^\n]*\n(?:s_(?:add|sub|cselect)[^\n]*\n)*'
 matches=list(re.finditer(gpat,f,re.S));groups={};early=[]
 kernwait=f.index('s_waitcnt lgkmcnt(0) // kernargs')
 for m in matches:
  key=('A' if m[1]=='weights' else 'B',int(m[2]))
  assert key not in groups,key
  groups[key]=m[0]
  if m.start()<kernwait:early.append(key)
 # Read groups carry a fresh copy of their mapped address calculations. This
 # allows the PLR reader to reuse the ordinary address scratch registers.
 lrpat=r'(?:(?:^v_add_u32 v5,[^\n]*\n^v_add_u32 v6,[^\n]*\n)(?:^ds_read[^\n]*\n)+)?^v_add_u32 v1,[^\n]*\n(?:^v_add_u32 v[234],[^\n]*\n)*(?:^ds_read[^\n]*\n)+'
 lrs=list(re.finditer(lrpat,f,re.M));assert len(lrs)==nt,(len(lrs),opts)
 local=[]
 for t,m in enumerate(lrs):
  segment=f[m.start():lrs[t+1].start() if t+1<nt else mfs[-1].end()]
  lines=segment.splitlines(True);setup=[l for l in m[0].splitlines(True) if l.startswith('v_add')];reads=[l for l in lines if l.startswith('ds_read')]
  use0=set().union(*(regs(x.split(',',1)[1]) for x in mf[t*n:t*n+half]))
  use1=set().union(*(regs(x.split(',',1)[1]) for x in mf[t*n+half:(t+1)*n]))
  r0=[];r1=[];fix=[]
  for l in reads:
   dest=regs(l.split(',',1)[0]);target=r0 if dest&use0 else r1
   assert dest&(use0|use1),(t,l)
   # MXSA compact: the two aligned dwords contain four scale bytes each.
   if hand_scales and ('MXSA' in l):
    target.append(l)
   elif 'compact MXSA' in l:
    q=re.match(r'ds_read_b64 v\[(\d+):(\d+)\], (v\d+) offset:(\d+)',l);assert q,l
    v=int(q[1]);addr=q[3];off=int(q[4])
    target.extend([f'v_and_b32 v3, 0xfffffffc, {addr} // native aligned scale group\n',f'ds_read_b32 v{v}, v3 offset:{off} // MXSA aligned K-half0 group\n',f'ds_read_b32 v{v+1}, v3 offset:{off+4} // MXSA aligned K-half1 group\n'])
    fix.extend([f'v_and_b32 v5, 3, {addr}\n','v_lshlrev_b32 v5, 3, v5\n',f'v_lshrrev_b32 v{v}, v5, v{v}\n',f'v_lshrrev_b32 v{v+1}, v5, v{v+1}\n'])
   elif 'MXSA' in l and 'expanded' in l or (not opts.get('cs')=='1' and '// MXSA' in l):
    q=re.match(r'ds_read_b32 (v\d+), (v\d+) offset:(\d+)',l);assert q,l
    target.extend([f'v_and_b32 v3, 0xfffffffc, {q[2]} // native aligned scale group\n',l.replace(q[2]+' offset:','v3 offset:')])
    # Same start-parity selector as SubtileScaleEmit (odd start permutes
    # bytes 1,0,3,1; even identity). Native op_sel controls remain unchanged.
    fix.extend(['v_and_b32 v5, 1, v13\n','s_mov_b32 s94, 0x03010301\n','v_mul_lo_u32 v5, s94, v5\n','v_add_u32 v5, 0x03020100, v5\n',f'v_perm_b32 {q[1]}, {q[1]}, {q[1]}, v5 // native scale start-parity selector\n'])
   else:target.append(l)
  local.append((setup,r0,r1,fix))
 # PLR must also keep the current scale words alive while the next tile's
 # LDS reads are in flight. The original hand loop reused one scale bank;
 # give odd tiles a separate reserved bank, including aligned group siblings.
 scale_ids=set()
 for m in lrs:
  segment=f[m.start():lrs[lrs.index(m)+1].start() if lrs.index(m)+1<nt else mfs[-1].end()]
  for l in segment.splitlines():
   if l.startswith('ds_read') and ('MXSA' in l or 'MXSB' in l):scale_ids.update(regs(l.split(',',1)[0]))
 assert len(scale_ids)<=16,scale_ids
 altbase=112 if nt>5 else 208
 # The native N128 input already uses disjoint even/odd scale banks
 # (168/169/172/173 versus 170/171/174/175). Keep that allocation.
 alt={} if n128 else {v:altbase+j for j,v in enumerate(sorted(scale_ids))}
 def scale_remap(line):
  line=re.sub(r'v\[(\d+):(\d+)\]',lambda m:f'v[{alt.get(int(m[1]),int(m[1]))}:{alt.get(int(m[2]),int(m[2]))}]',line)
  return re.sub(r'\bv(\d+)\b',lambda m:'v'+str(alt.get(int(m[1]),int(m[1]))),line)
 for t in range(1,nt,2):
  setup,r0,r1,fix=local[t]
  local[t]=(setup,[scale_remap(l) for l in r0],[scale_remap(l) for l in r1],[scale_remap(l) for l in fix])
  for j in range(n):
   m=re.match(r'(v_mfma[^,]+, [^,]+, [^,]+, [^,]+, )(v\d+), (v\d+)(.*)',mf[t*n+j]);assert m,mf[t*n+j]
   mf[t*n+j]=m[1]+scale_remap(m[2])+', '+scale_remap(m[3])+m[4]+'\n'
 # Strip old K region wholesale, including hand PLR/wait placements. Sources
 # after the last MFMA are preserved for the fused-store transplant pass.
 loop_start=min(mfs[0].start(),*(m.start() for m in lrs),*(m.start() for m in re.finditer(r'^s_waitcnt vmcnt\(\d+\) // weights \+',f,re.M)))
 prefix=f[:loop_start];tail=f[mfs[-1].end():]
 for m in matches:
  if ('A' if m[1]=='weights' else 'B',int(m[2])) not in early:prefix=prefix.replace(m[0],'')
 # Any in-loop GR requests were already discarded with the old K region.
 body=['/* PLSKEEP native PLR1/SPREAD: mapped atoms, native 128K read prefetch and GR spreading */\n']
 seen=[];ldsqueue=[];cross=opts.get('lrp') in ['1','2'] or opts.get('fil','0')!='0';partial=opts.get('lgp')=='1'
 # Original early requests and panels are already present in prefix. Panels
 # are waited with vmcnt(0) for the first tile; future loads use a recount.
 for l in prefix.splitlines():
  if 'buffer_load_' in l:seen.append(('P',0))
 due={}
 for key,g in groups.items():
  if key in early:continue
  role,t=key
  depth=int(opts.get('nd',max(2,int(opts.get('la','3'))-1))) if role=='A' and 'LDS' not in g.splitlines()[0] else 2
  if role=='B' and opts.get('lb'):depth=max(2,int(opts['lb']))
  # Native PGR2 is preserved; later explicit lookahead is still an increment.
  at=t-depth
  if at<0:due.setdefault(-1,[]).append((key,g))
  else:due.setdefault(at,[]).append((key,g))
 def issue(key,g):
  body.append(g);seen.extend([key]*g.count('buffer_load_'))
 def wait(t):
  last=max([i for i,x in enumerate(seen) if x in [('A',t),('B',t),('P',0)]] or [-1])
  cnt=min(63,len(seen)-1-last)
  body.append(f's_waitcnt vmcnt({cnt}) // weights + '+('activations/scales' if n128 else 'B/scales')+f' of K tile {t}\n')
  if opts.get('waves','2')!='1':body.append('s_barrier // native PLR cross-wave availability\n')
 def read(t,h):
  setup,r0,r1,fix=local[t];body.extend(setup)
  ls=r0 if h==0 else r1
  if partial:ls=sorted(ls,key=lambda l:0 if 'scale group' in l or 'MXSA' in l or 'MXSB' in l else 1) if not any('v_and' in l for l in ls) else ls
  body.extend(ls)
  for l in ls:
   if l.startswith('ds_read'):ldsqueue.append(regs(l.split(',',1)[0]))
 def complete(t,h,j=None):
  cnt=0
  if partial:
   use=regs(mf[t*n+(j if j is not None else h*half)].split(',',1)[1])
   last=max(i for i,x in enumerate(ldsqueue) if x&use)
   cnt=min(15,len(ldsqueue)-1-last)
  body.append(f's_waitcnt lgkmcnt({cnt}) // native LDS reads of K tile {t} half {h}\n')
  if h==0 and (j is None or j==0):body.extend(local[t][3]);body.append('s_nop 1 // scale selector to MFMA\n')
 for key,g in due.get(-1,[]):issue(key,g)
 wait(0);read(0,0)
 for t in range(nt):
  next_reads=[]
  if opts.get('fil')=='6' and t+1<nt:
   setup,r0,r1,_=local[t+1];pending=''.join(setup)
   for line in r0+r1:
    pending+=line
    if line.startswith('ds_read'):
     next_reads.append(pending);pending=''
   assert not pending
  complete(t,0)
  # The native scheduler emits half1 reads in the first MFMA interval.
  spread=[]
  for key,g in due.get(t,[]):
   # Native spreadBufferLoads places individual dependency atoms across
   # MFMA intervals. Keep each M0 setup/load chain intact, and defer the
   # SRD advance until that group's final request has been issued.
   chunks=[];pos=0
   for m in re.finditer(r'^buffer_load_[^\n]*\n',g,re.M):
    chunks.append(g[pos:m.end()]);pos=m.end()
   assert chunks,g
   chunks[-1]+=g[pos:]
   m0=re.search(r'^s_\w+ m0,',chunks[0],re.M)
   atom_prefix=chunks[0][:m0.start()] if m0 else ''
   # A dynamic wave-base scratch may be reused by native scale selection;
   # recompute its original mapped setup before subsequent LDS-DMA atoms.
   if atom_prefix and any(x in atom_prefix for x in ['v_readfirstlane','s_lshl']):
    chunks=[chunks[0]]+[atom_prefix+c for c in chunks[1:]]
   spread.extend((key,c) for c in chunks)
  for j in range(n):
   if partial and j>0:complete(t,j//half,j)
   elif j==half:complete(t,1)
   body.append(mf[t*n+j])
   if j==0 and not(cross and t>0):read(t,1)
   # SPREAD at GR-group granularity (same native dependency units). Newer
   # DTL atoms carry their M0 setup and don't reuse operand destinations.
   for k,(key,g) in enumerate(spread):
    if j==min(n-2,k*(n-1)//len(spread)):issue(key,g)
   if next_reads:
    if j==0:wait(t+1)
    for k,chunk in enumerate(next_reads):
     if j==min(n-1,k*n//len(next_reads)):
      body.append(chunk)
      for line in chunk.splitlines():
       if line.startswith('ds_read'):ldsqueue.append(regs(line.split(',',1)[0]))
   if not next_reads and j==int(opts.get('xp',half if cross else n-2)) and t+1<nt:
    wait(t+1);read(t+1,0)
    if cross:read(t+1,1)
 # Existing partial-lgkmcnt rows can be measured separately after baseline;
 # this control intentionally uses the generator's full local-read waits.
 out=s[:a]+prefix+''.join(body)+tail+s[b:]
 return out
