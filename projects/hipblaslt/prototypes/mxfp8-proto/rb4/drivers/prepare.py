# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
from pathlib import Path
import json,re,hashlib,shutil,difflib
W=Path(__file__).resolve().parents[1];B=W.parent;GEN='0dc576dd7fcbe34f99044e09748805557abd2e05'
for d in ['specs','results','kernels','inputs','generator']:(W/d).mkdir(exist_ok=True)
shutil.copytree(B/'branchgen/generator/projects',W/'generator/projects',dirs_exist_ok=True)
sha=lambda t:hashlib.sha256(t.encode()).hexdigest()
def write(p,t):p.parent.mkdir(parents=True,exist_ok=True);p.write_text(t)
def graft(old,new,M,N):
 # Retain precisely the hand-written guarded path; replace all generated
 # dispatch, loops and fallback with the pinned branch-generated parent.
 a=old.index('/* ===== ',old.index('label_Preload_Offset_Start:'));e=old.index('/* ===== end ',a);e=old.index('\n',e)+1;fast=old[a:e]
 target=re.search(r'^label_Summation_End_\d+:',new,re.M)[0][:-1]
 fast=fast.replace('label_Summation_End_6',target)
 fast=fast.replace('s_branch '+target,f's_mov_b32 s[sgprNumWorkGroups0], {M//32} // rb4: restore shared epilogue tile count\ns_mov_b32 s[sgprNumWorkGroups1], {N//(64 if N==128 else 32)} // rb4: restore shared epilogue tile count\ns_mov_b32 s[sgprPostLoopFusedStore], 0 // rb4: shared epilogue must load its store arguments\ns_branch '+target)
 for key in ['amdhsa_accum_offset','amdhsa_next_free_vgpr','amdhsa_next_free_sgpr','amdhsa_group_segment_fixed_size']:
  pat=r'(\.'+key+r'\s+)(\d+)';v=max(int(re.search(pat,old)[2]),int(re.search(pat,new)[2]));new=re.sub(pat,lambda m:m[1]+str(v),new,count=1)
 for key in ['.vgpr_count','.sgpr_count','.group_segment_fixed_size']:
  pat=r'('+re.escape(key)+r':\s+)(\d+)';v=max(int(re.search(pat,old)[2]),int(re.search(pat,new)[2]));new=re.sub(pat,lambda m:m[1]+str(v),new,count=1)
 if 'label_UNB_FixedSchedule:' in old:
  # At the preloop branch tile coordinates are decoded into WorkGroup0/1.
  # Recover the same mapped persistent rank without the removed s72 alias.
  bridge=f's_mul_i32 s13, s[sgprWorkGroup0], {N//(64 if N==128 else 32)}\ns_add_u32 s13, s13, s[sgprWorkGroup1]\n'
  s=old.index('s_sub_u32 s0, s0, 16 // return to preloaded argument base');t=old.index('/* PRELOOP start */',s)
  bridge+=old[s:t].replace('s_mov_b32 s5, s42 // grid',f's_mov_b32 s5, {256 if N==128 else 160} // rb4: restore grid after branch scratch reuse').replace('s_branch label_UNB_FixedSchedule',f's_mov_b32 s38, {1280//256 if N==128 else 2048//256} // rb4: restore ItersPerTile\ns_mov_b32 s41, {1280//256 if N==128 else 2048//256} // rb4: restore SKItersPerWG\ns_mov_b32 s42, {256 if N==128 else 160} // rb4: restore skGrid\ns_mov_b32 s43, {M//32*(N//(64 if N==128 else 32))} // rb4: restore skTiles\ns_branch label_UNB_FixedSchedule')
  new=new.replace('/* PRELOOP start */',bridge+'/* PRELOOP start */',1)
  new=new.replace('label_ASM_End:', 'label_UNB_FixedSchedule:\n'+fast+'label_ASM_End:',1)
 else:new=new.replace('label_Preload_Offset_Start:\n','label_Preload_Offset_Start:\n'+fast,1)
 return new
out=[];lineage=[]
small=json.loads((B/'unbundle/results.json').read_text())['shapes']
for M,N,K in [(4096,128,1280),(5120,32,2048),(4096,32,1280),(8192,32,1280)]:
 s=next(x for x in small if (x['M'],x['N'],x['K'])==(M,N,K));shape=f'{N}_{K}_{M}';r=dict(id='rb4-'+shape,shape=shape,M=M,N=N,K=K,slots=s['slots'],variants=[],path_rows=[],tuned_label=s['tuned_label'],final=s['final'])
 parent=None;ancestor=None
 for ix,v in enumerate(s['rows']):
  label=v['label'];p=W/'kernels'/f'{shape}-{label}.s';pv=dict(label=label,description=v['description'],produced_by=v['produced_by']);lr=dict(shape=shape,label=label,generator_commit=GEN,description=v['description'])
  if ix==0:
   q=W/'kernels'/f'{shape}-prod.disasm';shutil.copyfile(B/'unbundle'/v['kernel_path'],q);r['variants'].append(dict(label=label,spec='prod=plain:prod:0:0'));pv['kernel_path']=str(q.relative_to(W));r['path_rows'].append(pv);continue
  old=(B/'unbundle'/v['kernel_path']).read_text();orig_spec=v['source_identity']['launch_spec'];parts=orig_spec.split(':');layout=parts[0].split('=',1)[1]
  if 'generated' in v['produced_by']:
   ident=f'mi355prep-{M}-{N}-{label}' if N==128 or M==5120 else f's4w1x2-{M}-{N}-tuned'
   d=B/'branchgen/kernels-branch-defaults'/ident
   if not d.exists():d=B/'branchgen/kernels'/ident
   new=(d/'kernel.s').read_text();ancestor=new
   cfg=B/'branchgen/specs/develop-defaults'/f'{ident}-config.json';dest=W/'specs'/f'{shape}-{label}-config.json';shutil.copyfile(cfg if cfg.exists() else B/'branchgen/specs'/f'{ident}-config.json',dest)
   lr.update(config=str(dest.relative_to(W)),settings='branch defaults',branch_source_sha256=sha(new),port='branch generation',branch_id=ident)
   if N==32 and M!=5120:assert old==new,('byte identity failed',shape,label)
  else:
   new=graft(old,ancestor,M,N) if N==128 or M==5120 else old
   lr.update(port='guarded-path graft onto branch parent; branch generic dispatch/loop/fallback retained' if new!=old else 'applies unchanged to byte-identical branch parent',original_sha256=sha(old))
  write(p,new);lr.update(output=str(p.relative_to(W)),output_sha256=sha(new),parent=str(parent.relative_to(W)) if parent else None,parent_sha256=sha(parent.read_text()) if parent else None)
  if parent:
   diff=p.with_suffix('.diff');write(diff,''.join(difflib.unified_diff(parent.read_text().splitlines(True),new.splitlines(True),fromfile=str(parent.relative_to(W)),tofile=str(p.relative_to(W)))));lr['diff']=str(diff.relative_to(W))
  # Fresh hipb capture is sufficient for metadata ABI; explicit generated
  # source now replaces capture-backed baseline and any historical cap option.
  grid=256 if N==128 else 160 if M==5120 else 128 if M==4096 else 256
  if N==128 or M==5120:
   block=64 if ix==1 and M==5120 else 128
   opts=f'block={block},info0=0,sk={M}/{N}/{K}/32/{64 if N==128 else 32}/{512 if ix==1 and M==5120 else 256}/0'
   spec=f'{label}={layout}:/workspace/{p.relative_to(W)}:{grid}:0x40010001:{opts}'
  else:
   parts[1]='/workspace/'+str(p.relative_to(W));parts=[x for x in parts if not x.startswith('cap=')];spec=':'.join(parts)
  r['variants'].append(dict(label=label,spec=spec,sha256=sha(new)));pv['kernel_path']=str(p.relative_to(W));r['path_rows'].append(pv);lineage.append(lr);parent=p
 out.append(r)
write(W/'specs/manifest.json',json.dumps(out,indent=2)+'\n');write(W/'specs/lineage.json',json.dumps(lineage,indent=2)+'\n');print('PREPARED',[(r['shape'],len(r['variants'])) for r in out])
