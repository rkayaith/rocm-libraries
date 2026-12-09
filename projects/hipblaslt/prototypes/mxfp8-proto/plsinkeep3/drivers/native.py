# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Preserve PLR, broad GR spreading, and aligned scale groups after replacement."""
from pathlib import Path
import re,json,copy,hashlib,subprocess as sp,sys
W=Path(__file__).resolve().parents[1]
def spread(sec,slots=6,start=0):
 lines=sec.splitlines();blocks=[];keep=[];i=0;old_pre=0;mf=False
 while i<len(lines):
  l=lines[i]
  isw=l.startswith('buffer_load') and ('// W(' in l)
  isb=l.startswith(('s_add_u32 m0','s_mov_b32 m0')) and i+2<len(lines) and lines[i+1].startswith('s_nop') and lines[i+2].startswith('buffer_load') and any(t in lines[i+2] for t in ['// B(','// MXSA(','// MXSB('])
  if isw or isb:
   n=1 if isw else 3;b=lines[i:i+n];i+=n
   # The pointer advance belongs to the preceding request cohort.
   while i<len(lines) and (lines[i].startswith(('s_add_u32 s','s_addc_u32 s','s_sub_u32 s')) and not lines[i].startswith('s_add_u32 s98')):
    b.append(lines[i]);i+=1
   blocks.append(b)
   if not mf:old_pre+=1
   continue
  if l.startswith('s_waitcnt vmcnt') and '// W(' in l and not mf:
   m=re.search(r'vmcnt\((\d+)\)',l);l=l.replace(m[0],f'vmcnt({max(0,int(m[1])-old_pre)})')
  if l.startswith('v_mfma'):mf=True
  keep.append(l);i+=1
 if not blocks:return sec
 # All request cohorts retain their original order and SRD advance.
 pos=[start+(k*(slots-start))//len(blocks) for k in range(len(blocks))];out=[];j=0;m=-1
 for l in keep:
  out.append(l)
  if l.startswith('v_mfma'):
   m+=1
   while j<len(blocks) and pos[j]<=m:out.extend(blocks[j]);j+=1
 assert j==len(blocks),(m,j,len(blocks))
 return '\n'.join(out)+'\n'
def spread512(s):
 # Every current-tile publication frontier is kept before future requests.
 pat=r'^s_waitcnt vmcnt\([^\n]+// iter (\d+):[^\n]+\n'
 starts=[m.start() for m in re.finditer(pat,s,re.M)]
 last=s.rfind('s_waitcnt lgkmcnt(0)',starts[-1],s.index('// tile 19 kh0'));starts.append(last)
 # Last tile has no refill; first 19 tiles are transformed independently.
 for a,b in reversed(list(zip(starts,starts[1:]))):s=s[:a]+spread(s[a:b])+s[b:]
 return s

def align512(s):
 if 'compact: SA read PA' in s:
  a=s.index('v_bfe_u32 v13, v0, 4, 2');b=s.index('\n',s.index('compact: SA read PA',a))
  s=s[:a]+"v_bfe_u32 v198, v0, 4, 2\nv_lshlrev_b32 v198, 3, v198\nv_mov_b32 v13, s91\nv_add_u32 v13, 135168, v13 // compact aligned group base"+s[b:]
  a=s.index('/* PRELOOP start */');b=s.index('label_SkipToEnd:',a);lines=s[a:b].splitlines();pending=set();out=[]
  for l in lines:
   m=re.match(r'ds_read_u8 v(18|19|196|197), v13',l)
   if m:pending.add(int(m[1]));l=l.replace('ds_read_u8','ds_read_b32')
   m=re.match(r'v_mfma.*?, v(18|19|196|197), v',l)
   if m and int(m[1]) in pending:
    r=int(m[1]);out+=['s_waitcnt lgkmcnt(0)',f'v_lshrrev_b32 v{r}, v198, v{r}',f'v_and_b32 v{r}, 255, v{r}','s_nop 2'];pending.remove(r)
   out.append(l)
  return s[:a]+'\n'.join(out)+'\n'+s[b:]
 # Native aligned group contract; fixed shift is the layout-aware odd-wave selector.
 if 'aligned-scale-reads: omit odd-wave byte offset' in s:return s
 if 'v_add3_u32 v13, v185, v186, v187' in s:
  s=s.replace('v_add3_u32 v13, v185, v186, v187','v_add_u32 v13, v185, v187\nv_readfirstlane_b32 s79, v186\ns_lshl_b32 s79, s79, 3')
  # Shift before consumption, after lgkm wait; 20 static tiles.
  s=re.sub(r'(^v_perm_b32 v\d+,.*?// tile48 scale realign \((\d+)\))',lambda m:f'v_lshrrev_b32 v{18+int(m[2])%2}, s79, v{18+int(m[2])%2}\n'+m[1],s,flags=re.M)
 else:
  # Retained generator-derived K loops: aligned v13 with a per-wave perm selector.
  marker='v_add_u32 v13, v20, v19';assert marker in s
  s=s.replace(marker,'v_add_u32 v13, v20, 0\nv_readfirstlane_b32 s79, v19\ns_lshl_b32 s79, s79, 3')
  # v18/19 contain A scale ping-pong registers; shift just after LR completion,
  # before their first MFMA consumer. Track fresh reads across generated body.
  lines=s.splitlines();pending=set();out=[]
  for l in lines:
   m=re.match(r'ds_read_b32 v(18|19), v13',l)
   if m:pending.add(int(m[1]))
   m=re.match(r'v_mfma.*?, v(18|19), v',l)
   if m and int(m[1]) in pending:
    r=int(m[1]);out+=['s_waitcnt lgkmcnt(0)',f'v_lshrrev_b32 v{r}, s79, v{r}','s_nop 2'];pending.remove(r)
   out.append(l)
  s='\n'.join(out)+'\n'
 return s

def prepare512():
 r=copy.deepcopy(json.loads((W/'specs/parent-manifest.json').read_text())[0]);remove={'b512_c13','b512_c18'}
 for v in r['variants']:
  if v['label']=='prod':continue
  p=W/v['spec'].split(':')[1].removeprefix('/workspace/');s=(W/'inputs/original-kernels'/p.name).read_text()
  if v['label']=='decoupled_barriers':s=(W/'inputs/original-kernels/512_5120_1152-b512_c13.s').read_text()
  if 'n512c: B load setup' in s:s=spread512(s)
  # The first replacement ring and every descendant carry aligned scale reads.
  if v['label'] not in ['initm512_tuned','b512_c00','preshuffle_lds','b512_c01','b512_c02']:s=align512(s)
  p.write_text(s)
 r['path_rows']=[q for q in r['path_rows'] if q['label'] not in remove]
 labels={q['label'] for q in r['path_rows']};r['variants']=[v for v in r['variants'] if v['label'] in labels]
 for q in r['path_rows']:
  if q['label']=='decoupled_barriers':q['description']='decoupled-weight-waits: one publication/reuse barrier per K tile and three in-range activation copies per wave; retain double-buffered next-tile LDS reads, native GR spreading, and aligned scales'
  if q['label']=='b512_c04':q['description']='lds-ring: three activation/scale stages; retain native per-K-half LDS prefetch/interleave and global-read placement; aligned group-scale selection'
 r['id']='plsinkeep3-native512'
 r['native_removed']={'b512_c13':'Restores double-buffered PLR only; now present in first re-emitted loop; no additional scheduling change or dependent.','b512_c18':'Aligned group read/odd-wave selection restored in all replacement paths; no additional change or dependent.'}
 (W/'specs/n512-manifest.json').write_text(json.dumps([r],indent=2)+'\n')
if __name__=='__main__':prepare512();print('NATIVE512_PREPARED')

def spread2048(s,start=0):
 a=s.index('/* PRELOOP start */');b=s.index('label_SkipToEnd:',a)
 # Preserve first tile setup and loop control, changing only intra-tile cohorts.
 starts=[a+m.start() for m in re.finditer(r'^/\* K tile \d+ \*/',s[a:b],re.M)];starts.append(b)
 for x,y in reversed(list(zip(starts,starts[1:]))):
  sec=s[x:y]
  # Final fused tile has no future loads and remains byte-for-byte untouched.
  s=s[:x]+spread(sec,24,start)+s[y:]
 return s

def align2048(s):
 if '// SA read: PA + 256 w + l/16 (compact)' not in s:return s
 old='v_and_b32 v198, 63, v0\nv_lshrrev_b32 v198, 4, v198\nv_add_u32 v198, s99, v198'
 assert old in s
 s=s.replace(old,'v_bfe_u32 v219, v0, 4, 2\nv_lshlrev_b32 v219, 3, v219\nv_mov_b32 v198, s99')
 a=s.index('/* PRELOOP start */');b=s.index('label_SkipToEnd:',a);pending=set();out=[]
 for l in s[a:b].splitlines():
  m=re.match(r'ds_read_u8 v(18|19|220|221), v198',l)
  if m:pending.add(int(m[1]));l=l.replace('ds_read_u8','ds_read_b32')
  m=re.match(r'v_mfma.*?, v(18|19|220|221), v',l)
  if m and int(m[1]) in pending:
   n=int(m[1]);out+=['s_waitcnt lgkmcnt(0)',f'v_lshrrev_b32 v{n}, v219, v{n}',f'v_and_b32 v{n}, 255, v{n}','s_nop 2'];pending.remove(n)
  out.append(l)
 return s[:a]+'\n'.join(out)+'\n'+s[b:]

def prepare2048():
 import preserve2048 as p
 r=copy.deepcopy(json.loads((W/'specs/parent-manifest.json').read_text())[1]);remove={'lds_read_prefetch_only','n2048b-final1_d'}
 # Direct-entry only affected edges originally; after preserving fused arm it
 # contributes no extra eligible path behavior. Keep generic clipped fallback.
 for v in r['variants']:
  n=v['label']
  if n=='prod':continue
  f=W/v['spec'].split(':')[1].removeprefix('/workspace/');s=(W/'inputs/original-kernels'/f.name).read_text()
  if n=='decoupled_barriers':s=(W/'inputs/original-kernels/2048_5120_1152-lds_read_prefetch_only.s').read_text()
  if 'NLL_C0_FUSED start' not in s:s=align2048(spread2048(s,1 if n=='load_spread_even2' else 0))
  if n in ['lean_epilogue','n2048b-original-chain_Px4','n2048b-final1_d','n2048b-final1_ds']:s=p.from_generated(s,n=='n2048b-final1_ds',n!='lean_epilogue')
  elif 'NLL_C0_FUSED start' not in s:s=p.from_loop(s)
  if n in ['n2048b-final1_d','n2048b-final1_ds']:s=s.replace('label_SkipToEnd:\n','label_SkipToEnd:\ns_mov_b32 s10, 0\ns_branch label_Summation_End_26\n',1)
  if s!=(W/'inputs/original-kernels'/f.name).read_text():s=re.sub(r'\.amdhsa_next_free_sgpr \d+','.amdhsa_next_free_sgpr 102',s);s=re.sub(r'\.sgpr_count: +\d+','.sgpr_count:                 102',s)
  f.write_text(s)
 r['path_rows']=[q for q in r['path_rows'] if q['label'] not in remove];labels={q['label'] for q in r['path_rows']};r['variants']=[v for v in r['variants'] if v['label'] in labels]
 for q in r['path_rows']:
  if q['label']=='decoupled_barriers':q['description']='decoupled-weight-waits: one publication/reuse barrier per K tile and one-tile weight lookahead; preserve double-buffered LDS read interleave, broad native GR spreading, aligned group scales and fused terminal store'
  if q['label']=='n2048b-final1_e2t':q['description']='prefetch-lookahead: two-tile weight lookahead in three register buffers; preserve LDS prefetch/interleave, GR spreading, aligned scales and fused terminal store'
  if q['label']=='lean_epilogue':q['description']='lean-epilogue: two 8-byte BF16 stores per lane/subtile without generated permlane pairing; preserve generated final-tile MFMA/read/store interleave and eligibility'
 r['id']='plsinkeep3-native2048'
 r['native_removed']={'lds_read_prefetch_only':'Basic double-buffered LDS prefetch/interleave now present at first re-emission; no extra waits/barriers or dependent.','load_spread_even2':'Even broad spreading is native; baseline uses first available MFMA slot. The former one-slot offset adds no necessary independent feature; all descendants retain their weight/copy ordering.','n2048b-final1_d':'Eligible generated NLL already enters terminal store directly; original direct branch changed only partial tiles, now handled by correct generic fallback.'}
 (W/'specs/n2048-manifest.json').write_text(json.dumps([r],indent=2)+'\n')

def finalize512():
 prepare512();r=json.loads((W/'specs/n512-manifest.json').read_text())[0]
 removed={'b512_c16','cont512_w5c'};after=False
 old=(W/'inputs/original-kernels/512_5120_1152-b512_c14.s').read_text();x=old.index('label_R512_Lean:');y=old.index('s_endpgm',x)+len('s_endpgm');body=old[x:y]
 for q in r['path_rows']:
  n=q['label']
  if n=='b512_c16':after=True
  if after and n not in removed:
   f=W/q['kernel_path'];s=f.read_text();a=s.index('/* n512c lean store: addresses under');b=s.index('s_branch label_N512_Lean',a)+len('s_branch label_N512_Lean');s=s[:a]+'s_branch label_R512_Lean'+s[b:]
   a=s.index('label_N512_Lean:');b=s.index('s_endpgm',a)+len('s_endpgm');s=s[:a]+s[b:]
   a=s.index('label_R512_Lean:');b=s.index('s_endpgm',a)+len('s_endpgm');nb=re.sub(r'(^buffer_store[^\n]+)',r'\1 nt',body,flags=re.M);s=s[:a]+nb+s[b:];f.write_text(s)
  if n=='b512_c06':q['description']='whole-line-output-store: LDS staged output and 16-byte chunks of complete 128-byte lines; SRVW has no legal equivalent for this rejected odd-tile configuration'
  if n=='decoupled_barriers':q['description']='coalesced-lds-reuse: one whole-K publication/reuse barrier instead of two per-K-half barriers; preserve native double-buffered reads, GR spreading and aligned scales'
 r['native_removed'].update(b512_c16='Measured -0.039 us with paired spread 0.051 us on preserved baseline; no later row requires trim. Removed trim in every descendant.',cont512_w5c='Aligned compact reads add +0.089 us with spread 0.043 us; no later dependent. Removed from final path.')
 r['path_rows']=[q for q in r['path_rows'] if q['label'] not in removed];labels={q['label'] for q in r['path_rows']};r['variants']=[v for v in r['variants'] if v['label'] in labels];r['final']='cont512_w5';r['id']='plsinkeep3-final512'
 (W/'specs/n512-manifest.json').write_text(json.dumps([r],indent=2)+'\n')
