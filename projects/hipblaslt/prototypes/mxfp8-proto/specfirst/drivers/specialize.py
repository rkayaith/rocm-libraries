# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Replace dispatch/SRD scalar setup; retain generated vector setup, K loop and epilogue."""
from pathlib import Path
import json, re, hashlib, difflib
import hazscan
W=Path(__file__).resolve().parents[1]
sha=lambda s:hashlib.sha256(s.encode()).hexdigest()
allrows=[]; lineage=[]
for mf in ['manifest.json','small-manifest.json']:
 rows=json.loads((W/'specs'/('parent-'+mf)).read_text())
 for r in rows:
  M,N,K=r['M'],r['N'],r['K'];nt=K//256;tn=64 if N==128 else 32;grid=M//32*(N//tn)
  parent='base' if N==128 or K==2048 else 'tuned'
  p=W/f'kernels/{r["shape"]}-{parent}.s';s=p.read_text()
  a=s.index('label_Preload_Offset_Start:')+len('label_Preload_Offset_Start:\n')
  b=s.index('/* Compute shared offsets used by m0 in DTL loads */',a)
  c=s.index('/* global read addresses: addresses a */',b)
  d=s.index('/* TileInfo(',c)
  args=s[s.index('/* Load Kernel Args */',a):s.index('s_branch label_Preload_LoadArgsEnd',a)]
  out=['/* specfirst: closed-form single-GEMM dispatch/tile setup */','s_add_u32 s0, s0, 16','s_addc_u32 s1, s1, 0',args,'s_waitcnt lgkmcnt(0)','s_mov_b32 s87, s13','v_mov_b32 v[vgprSerial], v0']
  for reg,val in [('s2',1),('s4','0x40010001'),('s5',grid),('s14',0),('s15',0),('s16',M),('s17',N),('s18',1),('s19',K),('s28',K),('s32',K),('s44','0x3f800000'),('s45',0),('s52',M)]:
   out += [f's_mov_b32 s84, {val}',f's_cmp_eq_u32 {reg}, s84','s_cbranch_scc0 label_specfirst_invalid']
  out += [f's_cmp_lt_u32 s87, {grid}','s_cbranch_scc0 label_specfirst_invalid']
  for v,reg in [(1,38),(2,39),(3,40),(4,41),(5,42),(6,43)]:out.append(f'v_mov_b32 v{v}, s{reg}')
  out += ['v_mov_b32 v7, s87',f's_mul_i32 s[sgprPersistentIterationEnd], s87, {nt}',f's_add_u32 s[sgprPersistentIterationEnd], s[sgprPersistentIterationEnd], {nt}','s_mov_b32 s[sgprPersistentIteration], s[sgprPersistentIterationEnd]',f's_lshr_b32 s[sgprWorkGroup0], s87, {1 if N==128 else 0}', 's_and_b32 s[sgprWorkGroup1], s87, 1' if N==128 else 's_mov_b32 s[sgprWorkGroup1], 0']
  for name,val in [('WorkGroup2',0),('ArgType',0),('StaggerU',0),('WGM','0x40010001'),('NumWorkGroups0',M//32),('NumWorkGroups1',N//tn),('StreamKLocalStart',0),('StreamKLocalEnd',nt),('PostLoopFusedStore',0),('StridesMXSA',K),('StridesMXSB',K)]:out.append(f's_mov_b32 s[sgpr{name}], {val}')
  out+=re.findall(r'^\.set .*$',s[a:b],re.M)
  out.append(s[b:c])
  for tc,wg,mult,bound in [('A','WorkGroup0',32*K,31*K+256),('MXSA','WorkGroup0',K,256),('B','WorkGroup1',tn*K,(tn-1)*K+256),('MXSB','WorkGroup1',(tn//32)*K,(tn//32-1)*K+256)]:
   out += [f's_mul_i32 s86, s[sgpr{wg}], {mult}',f's_add_u32 s[sgprSrd{tc}], s[sgprAddress{tc}], s86',f's_addc_u32 s[sgprSrd{tc}+1], s[sgprAddress{tc}+1], 0',f's_mov_b32 s[sgprSrd{tc}+2], {bound}',f's_mov_b32 s[sgprSrd{tc}+3], Srd127_96']
  text=s[:a].replace('s_branch label_common_kernel_entry','s_branch label_specfirst_invalid')+'\n'.join(out)+'\n'+s[d:]
  if M==8192:
   tile=s.index('/* global read addresses: work-group */',a)
   mapping=['v_readfirstlane_b32 s38, v7',f's_mov_b32 s[sgprStreamKLocalStart], 0',f's_mov_b32 s[sgprStreamKLocalEnd], {nt}',f's_add_u32 s[sgprPersistentIteration], s[sgprPersistentIteration], {nt}','s_mov_b32 s[sgprWorkGroup0], s38','s_mov_b32 s[sgprWorkGroup1], 0','s_mov_b32 s[sgprWorkGroup2], 0']
   dispatch=out[:next(i for i,x in enumerate(out) if x.startswith('v_mov_b32 v1, s38'))]
   dispatch += ['s_mov_b32 s[sgprWorkGroup0], s87','s_mov_b32 s[sgprWorkGroup1], 0','s_mov_b32 s[sgprWorkGroup2], 0','s_mov_b32 s[sgprArgType], 0','s_mov_b32 s[sgprStaggerU], 0','s_mov_b32 s[sgprWGM], 0x40010001',f's_mov_b32 s[sgprNumWorkGroups0], {M//32}',f's_mov_b32 s[sgprNumWorkGroups1], {N//tn}']
   text=s[:a].replace('s_branch label_common_kernel_entry','s_branch label_specfirst_invalid')+'\n'.join(dispatch)+'\n'+s[s.index('label_MultiGemmEnd:'):tile]+'\n'.join(mapping)+'\n'+s[b:]
  # Explicit invalid-launch exit is outside the normal generated epilogue.
  text=text.replace('label_ASM_End:', 'label_specfirst_invalid:\n'+('' if M==8192 else 'label_PersistentLoopStart:\n')+'s_endpgm\nlabel_ASM_End:',1)
  q=W/f'kernels/{r["shape"]}-specialized_generated.s';q.write_text(text)
  if hazscan.scan(q)['sites']:
   raw=q.with_suffix('.raw.s');raw.write_text(text);hazscan.fix(raw,q)
  text=q.read_text();assert not hazscan.scan(q)['sites']
  # Generated K loop and epilogue are identical except inherited hazard pads.
  loop=s[s.index('/* PRELOOP start */'):s.index('label_ASM_End:')]
  newloop=text[text.index('/* PRELOOP start */'):text.index('label_specfirst_invalid:')]
  assert loop==newloop
  q.with_suffix('.diff').write_text(''.join(difflib.unified_diff(s.splitlines(True),text.splitlines(True),fromfile=p.name,tofile=q.name)))
  v=next(v for v in r['variants'] if v['label']==parent);parts=v['spec'].split(':');parts[0]='specialized_generated=plain';parts[1]='/workspace/kernels/'+q.name
  r['variants'].append(dict(label='specialized_generated',spec=':'.join(parts),sha256=sha(text)))
  ix=next(i for i,q in enumerate(r['path_rows']) if q['label']=='ring_step')
  r['path_rows'].insert(ix,dict(label='specialized_generated',description='specialized-prologue: closed-form dispatch and scalar tile/SRD setup for this launch; generated PGR2 K loop, LDS lane maps and epilogue retained',produced_by='hand-patched assembly',kernel_path=str(q.relative_to(W))))
  if M==8192:r['path_rows'][ix]['description']='specialized-prologue: closed-form dispatch and tile decoding; generated SK live-cache initialization, SRD/lane maps, PGR2 K loop and epilogue retained'
  r['path_rows'][ix+1]['description']='lds-ring: whole-K schedule + unroll + all K tiles of both operands/scales in distinct LDS stages, on top of specialized-prologue; stock epilogue'
  ring_path=W/f'kernels/{r["shape"]}-ring_step.s'
  ring_path.with_suffix('.diff').write_text(''.join(difflib.unified_diff(text.splitlines(True),ring_path.read_text().splitlines(True),fromfile=q.name,tofile=ring_path.name)))
  r['id']='specfirst-'+r['shape'];r['physical_gpu']={'128_1280_4096':0,'32_2048_5120':2,'32_1280_4096':6,'32_1280_8192':7}[r['shape']]
  # Keep exact fixsched path and independent ring-dispatch controls only.
  keep={q['label'] for q in r['path_rows']}|{r['current_final'],'generic_ring','ring','fixed_rolled'}
  r['variants']=[v for v in r['variants'] if v['label'] in keep]
  lineage.append(dict(shape=r['shape'],label='specialized_generated',parent_path=str(p.relative_to(W)),parent_sha256=sha(s),sha256=sha(text),diff=str(q.with_suffix('.diff').relative_to(W)),generated_loop_and_epilogue_byte_identical=True,descriptor_unchanged=True))
  allrows.append(r)
 (W/'specs'/mf).write_text(json.dumps(rows,indent=2)+'\n')
for r in allrows:(W/f'specs/gpu{r["physical_gpu"]}-manifest.json').write_text(json.dumps([r],indent=2)+'\n')
(W/'specs/specialized-lineage.json').write_text(json.dumps(lineage,indent=2)+'\n')
print('SPECIALIZED',[(r['shape'],len(r['variants'])) for r in allrows])
