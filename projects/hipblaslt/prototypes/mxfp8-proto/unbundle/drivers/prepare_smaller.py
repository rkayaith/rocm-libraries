# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
from pathlib import Path
import re,json,hashlib,difflib,subprocess,sys,copy
W=Path(__file__).resolve().parents[1];sys.path.insert(0,str(W/'drivers'));import hazscan
base=json.loads((W.parent/'mi355prep/specs/manifest.json').read_text());out=[];inv=[]
sha=lambda s:hashlib.sha256(s.encode()).hexdigest()
def frozen(r,n):return (W/'kernels/smaller'/f'{r["shape"]}-{n}.s').read_text()
def stage(r,n,s,description,template,parent):
 p=W/'kernels'/f'{r["shape"]}-{n}.s';p.write_text(s)
 d=hazscan.scan(p)
 if d['sites']:
  q=p.with_suffix('.fixed.s');hazscan.fix(p,q);p.write_text(q.read_text());q.unlink();s=p.read_text()
 assert hazscan.scan(p)['sites']==0
 v=copy.deepcopy(template);old=v['spec'].split('=')[0];v['label']=n;v['description']=description;v['spec']=n+'='+v['spec'].split('=',1)[1];parts=v['spec'].split(':');parts[1]='/workspace/kernels/'+p.name;v['spec']=':'.join(parts);v['sha256']=sha(s)
 q=dict(label=n,original_description=description,original_produced_by='hand-patched assembly',optimization=n)
 patch=p.with_suffix('.diff');patch.write_text(''.join(difflib.unified_diff(parent.splitlines(True),s.splitlines(True),fromfile='parent',tofile=p.name)))
 inv.append(dict(shape=r['shape'],label=n,path=str(p.relative_to(W)),sha256=sha(s),parent_sha256=sha(parent),diff=str(patch.relative_to(W)),description=description));return v,q,s

def split_early(s):
 for tag in ['TE','TL']:
  a=s.index('s_cmp_eq_u32 s91, 4',s.index(f'label_{tag}_RstDone:'));b=s.index(f'label_{tag}_NoPar:',a)
  s=s[:a]+s[b:]
 return s

def m32_stock(s):
 # Retain the child's reduction arithmetic, add the original epilogue domain
 # checks, and defer all reduction/output address setup until after MFMAs.
 a=s.index('s_lshl_b32 s20, s16, 12');b=s.index('/* W0 ->',a);setup=s[a:b];s=s[:a]+s[b:]
 guards="""/* original epilogue domain guards, with addresses computed at entry */
s_load_dwordx8 s[64:71], s[0:1], 176
s_load_dword s73, s[0:1], 224
s_waitcnt lgkmcnt(0)
s_cmp_eq_u32 s45, 0
s_cbranch_scc0 label_SP_Late
s_cmp_eq_u32 s73, 0
s_cbranch_scc0 label_SP_Late
s_cmp_eq_u64 s[68:69], 0
s_cbranch_scc0 label_SP_Late
s_cmp_eq_u64 s[70:71], 0
s_cbranch_scc0 label_SP_Late
s_and_b32 s20, s6, 31
s_cmp_eq_u32 s20, 0
s_cbranch_scc0 label_SP_Late
"""
 a=s.index('s_nop 7 // MFMA results -> accvgpr reads');return s[:a]+guards+setup+s[a:]

def m32_generic(s):
 a=s.index('/* ===== m32b specialized fast path');b=s.index('/* ===== end m32b fast path',a);b=s.index('\n',b)+1;f=s[a:b];s=s[:a]+s[b:]
 # Generic kernel has already mapped the persistent rank to XCDs.
 x=f.index('s_lshr_b32 s16, s5, 3');y=f.index('s_lshr_b32 s17, s16, 2',x)
 f=f[:x]+'s_mov_b32 s16, s72 // reuse generic XCD-mapped persistent slot\n'+f[y:]
 f=re.sub(r'^s_load_dword s23, s\[0:1\], 44\n|^s_load_dwordx16 s\[24:39\], s\[0:1\], 48\n|^s_load_dwordx16 s\[40:55\], s\[0:1\], 112\n','',f,flags=re.M)
 bridge='''s_sub_u32 s0, s0, 16
s_subb_u32 s1, s1, 0
s_mov_b32 s2, 1
s_lshr_b32 s43, s16, 5 // restore original skTiles before generic aliasing
s_mov_b32 s45, 0 // restore beta after SkPartialIdx alias
s_mov_b32 s4, s7
s_mov_b32 s5, s42
s_mov_b32 s6, s16
s_mov_b32 s7, s17
s_mov_b32 s8, s18
s_mov_b32 s9, s19
s_mov_b32 s10, s20
s_mov_b32 s11, s21
s_mov_b32 s12, s22
s_branch label_UNB_M32Fixed
'''
 x=s.index('label_FP_Join:')+len('label_FP_Join:\n');s=s[:x]+bridge+s[x:];x=s.index('label_ASM_End:');return s[:x]+'label_UNB_M32Fixed:\n'+f+s[x:]

def reference(r,opts):
 m=r['M'];n='initm32_dtv4' if m==1152 else 'm1792_dtv4';p=W/'kernels/smaller'/f'{r["shape"]}-{n}.s';q=W/'kernels/reference-tmp.s'
 subprocess.run([sys.executable,str(W/'drivers/reference_m32_spec.py'),str(p),str(q),'--seq','W0,W1|B0,B1,B2,W2',*opts],check=True,stdout=subprocess.DEVNULL)
 z=q.with_suffix('.hz.s');hazscan.fix(q,z);s=z.read_text();q.unlink();z.unlink();return s
for r in base:
 if r['shape'] not in ['32_5120_1152','32_5120_1792','32_6144_25600']:continue
 r['id']='unbundle-'+r['shape'];r['sustained_required']=False;vs=[];qs=[];prev=''
 for v,q in zip(r['variants'],r['path_rows']):
  n=v['label'];s=frozen(r,n) if v.get('sha256') else ''
  if 'early' in n and r['M'] in [1152,1792]:
   v0,q0,_=stage(r,'early_partial_only',split_early(s),'early-partial-store: original serial peer reload retained',v,prev);vs.append(v0);qs.append(q0)
   q['original_description']='parallel-reload: all four peer partials loaded together; exact original early child'
  if n in ['m32_sp','m1792_sp']:
   ss=m32_stock(s)
   v0,q0,sg=stage(r,'fixed_schedule_generic',m32_generic(ss),'whole-split-fixed-schedule prerequisite: fixed five-K-tile body, exact waits; parent prologue/offset setup, epilogue guards and deferred reduction/store setup retained',v,prev);vs.append(v0);qs.append(q0)
   v0,q0,_=stage(r,'specialized_stock_reduce',ss,'specialized-prologue: closed-form launch/tile/split setup; same fixed body, epilogue guards and deferred reduction/store setup',v,sg);vs.append(v0);qs.append(q0)
   q['original_description']='direct-epilogue-entry: precompute reduction/store addresses in the prologue and remove repeated epilogue-domain guards; exact original specialized child'
  if n in ['s5_s5ds','nt1792_final']:
   opts=[];pp=prev
   configs=[('partial_store_scope',['--plain'],'partial-store-scope: plain partial stores and device-scope arrival; same XCD grouping'),('staged_packed_sum',['--plain','--pksum'],'staged-packed-sum: packed adds as successive peer partials land'),('scale_panels',['--plain','--pksum','--spre'],'scale-preload: whole-split scale panels in LDS; original LDS pitch retained'),('compact_lds',['--plain','--pksum','--spre','--compact'],'compact-lds prerequisite: pack scales and activation stages into 55296-byte LDS allocation')]
   if r['M']==1152:
    configs=[('padded_tile_map',['--pad'],'padded-tile-map prerequisite: pad 36 row tiles to 40, grid 160; keep system-scope partial stores/arrival')]+[(nm,['--pad',*op],ds) for nm,op,ds in configs]
   for nm,op,ds in configs:
    ref=reference(r,op);vv,qq,pp=stage(r,nm,ref,ds,v,pp)
    if r['M']==1152:vv['spec']=vv['spec'].replace(':200:',':160:').replace('/0/200','/0/160')
    vs.append(vv);qs.append(qq)
   if r['M']==1152:
    # Frozen last step also reschedules the initial fills for the four-tile split.
    q['original_description']='five-way-split-k: four K tiles per split, five partials, grid 200; refill order adjusted for four tiles; exact original bundled child'
   else:
    # Padding is an identity here: 56 row tiles already fill seven XCD groups.
    assert reference(r,['--plain','--pksum','--spre','--compact','--pad'])==s
    q['original_description']='padded-tile-map: rewrite tile/split mapping with padded-grid arithmetic; 56 tiles need no padding, grid stays 224; exact original bundled child'
  if n=='n25600_spro':
   pa=prev
   loads=re.search(r's_load_dwordx8 s\[88:95\].*\ns_load_dword s98.*\n',pa).group()
   guard=pa[pa.index('/* lean epilogue */'):pa.index('/* GUARDS END */')+len('/* GUARDS END */')]
   ss=s.replace('/* DTV iteration 23 */\n','/* DTV iteration 23 */\n'+loads)
   ss=ss.replace('/* lean epilogue, straight to the store (spp: launch-specific) */',guard)
   ss=ss.replace('s_branch label_FlyEntry','s_mov_b32 s68, 24 // original epilogue guard state\ns_mov_b32 s69, 0\ns_mov_b32 s5, 0 // ArgType\ns_branch label_FlyEntry',1)
   vv,qq,_=stage(r,'specialized_guarded_epilogue',ss,'specialized-prologue: closed-form setup after early weights; original guarded lean epilogue retained',v,pa);vs.append(vv);qs.append(qq)
   q['original_description']='direct-epilogue-entry: remove original argument/whole-tile guards and their loads; exact original specialized child'
  vs.append(v);qs.append(q);prev=s
 r['variants']=vs;r['path_rows']=qs;out.append(r)
(W/'drivers/smaller-manifest.json').write_text(json.dumps(out,indent=2)+'\n');(W/'evidence/smaller-sources.json').write_text(json.dumps(inv,indent=2)+'\n');print([(r['shape'],len(r['variants'])) for r in out])
