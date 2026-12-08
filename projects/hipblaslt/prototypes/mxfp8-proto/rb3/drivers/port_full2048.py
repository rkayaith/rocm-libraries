from pathlib import Path
import sys,re,json,subprocess as sp,difflib,hashlib
W=Path(__file__).resolve().parents[1];G=W.parent/'branchgen';K=W/'kernels';D=W/'drivers';sha=lambda s:hashlib.sha256(s.encode()).hexdigest();chain=next(c for c in json.loads((G/'specs/chain-inventory.json').read_text()) if c['M']==1152 and c['N']==2048)
# Fallback lean path: branch static-grid is not the legacy StreamK-owner path; branch aliases own scale/activation argument registers.
s=(W.parent/'n2048b/work/patches/patch_lean96.py').read_text();s=s.replace("'s_cmp_eq_u32 s[sgprStreamKLocalStart], 0', f's_cbranch_scc0 {S}',\n     's_cmp_eq_u32 s[sgprStreamKLocalEnd], s[sgprItersPerTile]', f's_cbranch_scc0 {S}',",'')
s=s.replace("'s_or_b32 s8, s76, s77'","'s_or_b32 s8, s72, s73'").replace('(78, 79, 80, 81, 82, 83, 88)','(74, 75, 76, 77, 78, 79, 84)');(D/'patch_lean_fallback.py').write_text(s)
# Emit lean for fused NLL from the matching lane layout, and keep guarded fallbacks for the partial tile.
for label,x4 in [('n2048b-original-chain_Pspl',False),('n2048b-original-chain_Px4',True)]:
 dest=K/f'2048-{label}.s';sp.run([sys.executable,str(D/'patch_lean_fallback.py'),str(K/'2048-n2048b-original-chain_Psp.s'),str(dest),'t128',*(['x4'] if x4 else [])],check=True)
 sp.run([sys.executable,str(D/'patch_lean_branch.py'),str(dest),str(dest),*(['x4'] if x4 else [])],check=True)
# Direct and LDS-staged direct stores: same launch-specific original emitter, ported to BOTH generated NLL exits.
ps=(W.parent/'n2048b/patches/patch_direct.py').read_text();(D/'patch_direct.py').write_text(ps)
for label,stage in [('n2048b-final1_d',False),('n2048b-final1_ds',True)]:
 dest=K/f'2048-{label}.s';sp.run([sys.executable,str(D/'patch_direct.py'),str(K/'2048-n2048b-original-chain_Px4.s'),str(dest),*(['stage'] if stage else [])],check=True)
 s=dest.read_text();block=s.split('label_SkipToEnd:\n',1)[1].split('s_endpgm',1)[0]+'s_endpgm\n'
 for q in [0,1]:
  key=f'/* NLL_C{q}_FUSED end */';start=s.index(key)+len(key);stop=s.index('s_branch label_PersistentLoopClose',start)+len('s_branch label_PersistentLoopClose');tailmf=[l for l in s[start:stop].splitlines() if l.startswith('v_mfma_scale')];assert len(tailmf)==8;s=s[:start]+'\n'+'\n'.join(['s_waitcnt lgkmcnt(0)',*tailmf])+'\n'+block+s[stop:]
 dest.write_text(s)
# Convert live branch prologue resources to the exact register contract of the existing hand-written loop.
# Source SRDs are saved before overlapping old-layout destinations are written; scratch v255 dies before loop entry.
bridge=['/* rb3 explicit adapter: branch prologue -> hand-written-loop register contract */']
for lane,r in enumerate([40,41,42,43,72,73,74,75,76,77,78,79,80,81,82,83]):bridge.append(f'v_writelane_b32 v255, s{r}, {lane}')
for lane,r in enumerate([12,13,14,15,76,77,78,79,80,81,82,83,84,85,86,87]):bridge.append(f'v_readlane_b32 s{r}, v255, {lane}')
bridge+=['s_lshl_b32 s57, s[sgprStrideA0I], 5','s_lshl_b32 s58, s[sgprStrideA0I], 6','v_mov_b32 v7, v14','v_mov_b32 v8, v15','v_mov_b32 v10, v17','v_mov_b32 v12, v19','v_mov_b32 v15, v22','v_mov_b32 v13, v20','v_mov_b32 v16, v23','.set sgprSrdA, 12','.set sgprSrdB, 76','.set sgprSrdMXSA, 80','.set sgprSrdMXSB, 84']
# Hand-written loops replace the generated K loop, including the new fused NLL copies; generated prologue, metadata and dead tail/store paths remain the branch's.
prev=(K/'2048-n2048b-final1_ds.s').read_text()
for row in chain['rows'][8:]:
 label=row['label'];old=(G/row['timed_source']).read_text();dest=K/f'2048-{label}.s'
 if label=='n2048b-final1_e3ws':
  # This step's closed-form prologue assumes the hand-written register contract; its optimization removes the adapter and generic branch setup.
  a=prev.index('label_Preload_Offset_Start:');b=prev.index('/* PRELOOP start */');oa=old.index('label_Preload_Offset_Start:');ob=old.index('/* PRELOOP start */');s=(prev[:a]+old[oa:ob]+prev[b:]).replace('\n'.join(bridge)+'\n','',1)
 else:
  a=prev.index('/* PRELOOP start */');b=prev.index('label_SkipToEnd:');oa=old.index('/* PRELOOP start */');ob=old.index('label_SkipToEnd:');adapter='\n'.join(bridge)+'\n' if label in ['n2048b-final1_e2t','n2048b-final1_e2d','n2048b-final1_e3'] else ''
  loop=old[oa:ob].replace('/* PRELOOP start */','/* PRELOOP start */\n'+adapter,1);s=prev[:a]+loop+prev[b:]
 # The step's exact original direct store is hand-written and must change with wide-row/compact and NT later steps.
 a=s.index('label_SkipToEnd:');b=s.index('s_endpgm',a)+len('s_endpgm');oa=old.index('label_SkipToEnd:');ob=old.index('s_endpgm',oa)+len('s_endpgm');s=s[:a]+old[oa:ob]+s[b:]
 for key in ['next_free_vgpr','next_free_sgpr','accum_offset','group_segment_fixed_size']:
  v=re.search(r'\.amdhsa_'+key+r'\s+(\d+)',old).group(1);s=re.sub(r'(\.amdhsa_'+key+r'\s+)\d+',lambda m:m[1]+v,s)
 # Exact handwritten metadata counts must match the new resource declarations.
 for key in ['.vgpr_count','.sgpr_count','.agpr_count','.group_segment_fixed_size']:
  m=re.search(re.escape(key)+r':\s+(\d+)',old)
  if m:s=re.sub(r'('+re.escape(key)+r':\s+)\d+',lambda q:q[1]+m[1],s)
 dest.write_text(s);prev=s
# Per-row parent and exact diffs are recomputed after hazard padding in finalize_provenance.py.
print('PORT_FULL2048',len(chain['rows'])-1)
