"""Port last-arrival reduction to the generated four-wave quadrant/partial layout."""
from pathlib import Path
import argparse,re,hashlib,json,difflib
p=argparse.ArgumentParser();p.add_argument('source');p.add_argument('output');p.add_argument('--early',action='store_true');p.add_argument('--parallel',action='store_true');a=p.parse_args()
src=Path(a.source);s=src.read_text();lo=s.index('s_cmp_eq_u32 s[sgprStreamKLocalStart], 0',s.index('// Update Alpha'));hi=s.index('label_SK_Store:',lo)
L=[];e=L.append
e('// s4w2x2 last-arrival reduction: 4 waves, one 16x16 quadrant each; 4 splits')
e('v_readfirstlane_b32 s96, v7 // physical partial slot')
e('s_mov_b32 s97, 0');e('s_mov_b32 s100, s[sgprStreamKLocalStart]')
e('label_R4_Split:');e('s_cmp_lt_u32 s100, 5');e('s_cbranch_scc1 label_R4_SplitDone');e('s_sub_u32 s100, s100, 5');e('s_add_u32 s97, s97, 1');e('s_branch label_R4_Split');e('label_R4_SplitDone:')
e('s_sub_u32 s98, s96, s97 // first physical slot for tile');e('v_readfirstlane_b32 s99, v0');e('s_lshr_b32 s99, s99, 6 // wave')
e('s_lshl_b32 s100, s96, 12');e('s_add_u32 s88, s[sgprAddressWS], s100');e('s_addc_u32 s89, s[sgprAddressWS+1], 0');e('s_mov_b32 s90, BufferOOB');e('s_mov_b32 s91, Srd127_96')
e('v_lshlrev_b32 v104, 4, v0 // 256 lanes * 16B = 4096B slot')
e('s_nop 7')
for i in range(4):e(f'v_accvgpr_read_b32 v{100+i}, acc{i}')
e('s_nop 1');e('buffer_store_dwordx4 v[100:103], v104, s[88:91], 0 offen sc0 sc1');e('s_waitcnt vmcnt(0)');e('s_barrier // all four waves have published their partials')
e('s_mov_b64 s[92:93], s[sgprAddressFlags:sgprAddressFlags+1]');e('s_mov_b32 s94, BufferOOB');e('s_mov_b32 s95, Srd127_96');e('s_lshl_b32 s97, s98, 2')
e('v_mov_b32 v106, 33792 // spare LDS broadcast word outside loop/bias storage')
e('s_cmp_eq_u32 s99, 0');e('s_cbranch_scc0 label_R4_Broadcast');e('v_mov_b32 v105, 1');e('s_mov_b64 exec, 1');e('buffer_atomic_add v105, off, s[92:95], s97 sc0 sc1');e('s_waitcnt vmcnt(0)');e('ds_write_b32 v106, v105');e('s_waitcnt lgkmcnt(0)');e('s_mov_b64 exec, -1');e('label_R4_Broadcast:');e('s_barrier');e('ds_read_b32 v105, v106');e('s_waitcnt lgkmcnt(0)');e('v_readfirstlane_b32 s100, v105');e('s_cmp_eq_u32 s100, 3');e('s_cbranch_scc1 label_R4_Last');e('s_endpgm');e('label_R4_Last:')
e('s_cmp_eq_u32 s99, 0');e('s_cbranch_scc0 label_R4_ResetDone');e('v_mov_b32 v105, 0');e('s_mov_b64 exec, 1');e('buffer_store_dword v105, off, s[92:95], s97 sc0 sc1');e('s_waitcnt vmcnt(0)');e('s_mov_b64 exec, -1');e('label_R4_ResetDone:')
e('s_lshl_b32 s100, s98, 12');e('s_add_u32 s88, s[sgprAddressWS], s100');e('s_addc_u32 s89, s[sgprAddressWS+1], 0')
for i in range(4):e(f'v_mov_b32 v{100+i}, 0')
for j in range(4):
 r=108+4*j if a.parallel else 108;e(f's_mov_b32 s100, {j*4096}');e(f'buffer_load_dwordx4 v[{r}:{r+3}], v104, s[88:91], s100 offen sc0 sc1')
 if not a.parallel:
  e('s_waitcnt vmcnt(0)')
  for i in range(4):e(f'v_add_f32 v{100+i}, v{100+i}, v{r+i}')
if a.parallel:
 e('s_waitcnt vmcnt(0)')
 for j in range(4):
  for i in range(4):e(f'v_add_f32 v{100+i}, v{100+i}, v{108+4*j+i}')
for i in range(4):e(f'v_accvgpr_write_b32 acc{i}, v{100+i}')
e('s_nop 7')
if a.early:e('s_branch label_R4_EarlyDone')
else:e('s_branch label_SK_Store')
# Keep exact generated fallback epilogue and loop. Only the split reduction block changes.
removed_labels=re.findall(r'^(label_\w+:)',s[lo:hi],re.M)
s=s[:lo]+'\n'.join(removed_labels)+'\ns_branch label_SK_Store // owner-waits region replaced\n'+s[hi:]
if a.early:
 anchor='label_GSU:\n';s=s.replace(anchor,anchor+'\n'.join(L)+'\nlabel_R4_EarlyDone:\n',1)
else:
 anchor='s_branch label_SK_Store // owner-waits region replaced\n';s=s.replace(anchor,'\n'.join(L)+'\n',1)
s=re.sub(r'\.amdhsa_next_free_sgpr \d+','.amdhsa_next_free_sgpr 102',s);s=re.sub(r'\.sgpr_count:\s+\d+','.sgpr_count: 102',s)
s=re.sub(r'\.amdhsa_group_segment_fixed_size \d+','.amdhsa_group_segment_fixed_size 49152',s);s=re.sub(r'\.group_segment_fixed_size:\s+\d+','.group_segment_fixed_size: 49152',s)
dst=Path(a.output);dst.parent.mkdir(parents=True,exist_ok=True);dst.write_text(s)
dst.with_suffix('.diff').write_text(''.join(difflib.unified_diff(src.read_text().splitlines(True),s.splitlines(True),fromfile=str(src),tofile=str(dst))))
dst.with_suffix('.json').write_text(json.dumps(dict(parent=str(src),parent_sha256=hashlib.sha256(src.read_bytes()).hexdigest(),output_sha256=hashlib.sha256(dst.read_bytes()).hexdigest(),early=a.early,parallel=a.parallel),indent=2)+'\n')
