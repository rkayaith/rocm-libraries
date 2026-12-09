from pathlib import Path
import json,re,hashlib
W=Path(__file__).resolve().parents[1];rows=json.loads((W/'specs/manifest.json').read_text());audit=[]
sha=lambda p:hashlib.sha256(p.read_bytes()).hexdigest()
for r in rows:
 vs={q['label']:q for q in r['path_rows']}
 src=lambda n:(W/vs[n]['kernel_path']).read_text()
 if r['shape'] in ['32_5120_1152','32_5120_1792']:
  s=src('k_loop_unroll_full');t=src('specialized_stock_reduce')
  a=s.index('label_UNB_M32Fixed:');body=s[a:];mf=len(re.findall(r'^v_mfma_scale',body,re.M));assert mf>=20
  audit.append(dict(shape=r['shape'],step='k_loop_unroll_full',required_by='specialized_stock_reduce',fixed_body_label='label_UNB_M32Fixed',fixed_body_mfmas=mf,unroll_source_sha256=sha(W/vs['k_loop_unroll_full']['kernel_path']),child_source_sha256=sha(W/vs['specialized_stock_reduce']['kernel_path']),contract='The generic entry branches to the fixed straight-line body; closed-form specialization replaces that entry and retains five split tiles.'))
 elif r['shape'] in ['32_1280_4096','32_1280_8192']:
  def early(n):
   s=src(n);a=s.index('/* ===== s5120 fast path:');b=s.index('s_waitcnt lgkmcnt(0) // kernargs',a);f=s[a:b]
   return len(re.findall(r'/\* weights K tile \d+ -> LDS',f)),len(re.findall(r'buffer_load_.*\blds\b',f))
  new=early('specialized_preload_entry');child=early('kernarg_loads');assert new==(0,0),new;assert child[0]==3 and child[1]==12,child
  audit.append(dict(shape=r['shape'],step='specialized_preload_entry',required_by='kernarg_loads',before_weight_tiles=0,after_weight_tiles=3,before_weight_DMA_instructions=0,after_weight_DMA_instructions=12,contract='No early operand issue in the separate entry row; child uses its preloaded address/SRD setup for the three moved weight tiles.'))
 elif r['shape']=='2048_5120_1152':
  s=src('lean_epilogue');t=src('n2048b-original-chain_Px4')
  assert 'rb3: lean store in branch fused NLL' in s and 'buffer_store_dwordx2' in s
  assert (W/'results/wide-regeneration.diff').read_text()==''
  audit.append(dict(shape=r['shape'],step='lean_epilogue',required_by='n2048b-original-chain_Px4',independent_wide_child_regeneration_byte_identical=True,contract='The same parent plus lean conversion and wide store re-emits the frozen wide child exactly. Lean alone retains two 8-byte stores per lane/subtile.'))
 else:
  s=src('coalesced_lds_reuse');t=src('cross_tile_lds_prefetch')
  assert 'single current-tile reuse barrier' in s and 'moved before p2' in t
  audit.append(dict(shape=r['shape'],step='coalesced_lds_reuse',required_by='cross_tile_lds_prefetch',reuse_barriers=s.count('single current-tile reuse barrier'),cross_tile_availability_moves=t.count('moved before p2'),contract='Current A5-A7 reads precede overwrite under one reuse barrier; cross-tile child moves availability and next A0-A3 reads into partition 2.'))
(W/'results/contract-audit.json').write_text(json.dumps(audit,indent=2)+'\n');print('CONTRACTS',len(audit))
