from pathlib import Path
import json,hashlib,difflib,re,shutil
W=Path(__file__).resolve().parents[1];B=W.parent;G=B/'branchgen';sha=lambda p:hashlib.sha256(p.read_bytes()).hexdigest()
read=lambda p:json.loads(p.read_text());pbase=W/'patches-port';pbase.mkdir(exist_ok=True);records=[]
for c in read(G/'specs/chain-inventory.json'):
 if c['M']!=1152 or c['N'] not in (512,2048):continue
 prev=None;ancestor=None
 for row in c['rows']:
  label=row['label'];path=W/'kernels'/f"{c['N']}-{label}.s";old=G/row['timed_source'];r=dict(label=label,M=c['M'],N=c['N'],K=c['K'],description=row['description'],produced_by=row['produced_by'],old_source_sha256=sha(old),old_source_url=row['timed_kernel_url'],generator_commit='0dc576dd7fcbe34f99044e09748805557abd2e05',generator_branch='users/liu-yiqian/subtile-lsu-odd-wavetile')
  if label=='prod':
   path=path.with_suffix('.disasm');r.update(generator_commit='e20e1a01de21200e6f926f13deddd8243dcd2d6c',produced_by='shipped develop library',settings='unchanged library kernel, fresh MI355X selection',parent=None)
  elif row['generated']:
   cfg=G/'specs'/f"{row['id']}-config.json";cp=W/'specs'/cfg.name;shutil.copy2(cfg,cp);r['config_path']=str(cp.relative_to(W));r['config']=read(cfg)
   if label=='b512_c00':
    r.update(generator_commit=None,produced_by='hand-built base',settings=None,exception='Branch rejects MT64x48x256. Common brief explicitly retains the hand-built base. All descendants remain patches on this retained parent.',parent=None);ancestor=None
   else:
    src=G/'kernels-branch-defaults'/row['id']/'kernel.s';raw=W/'kernels'/f"{c['N']}-{label}.generator.s";shutil.copy2(src,raw);r.update(generated_source_sha256=sha(raw),generated_source_path=str(raw.relative_to(W)),settings=dict(PostLoopStoreInNll=True,WaveTileContiguousA='removed branch setting, no active consumer'),produced_by='TensileLite on requested branch, recovered config, source defaults; hazard padding only',parent=None);ancestor=sha(raw)
    pd=pbase/f"{c['N']}-{label}.hazard-padding.diff";pd.write_text(''.join(difflib.unified_diff(raw.read_text().splitlines(True),path.read_text().splitlines(True),fromfile=str(raw.relative_to(W)),tofile=str(path.relative_to(W)))));r['padding_diff']=str(pd.relative_to(W))
   if label!='initm512_tuned':prev=path
  else:
   assert prev;pd=pbase/f"{c['N']}-{label}.diff";pd.write_text(''.join(difflib.unified_diff(prev.read_text().splitlines(True),path.read_text().splitlines(True),fromfile=str(prev.relative_to(W)),tofile=str(path.relative_to(W)))));r.update(parent=dict(path=str(prev.relative_to(W)),sha256=sha(prev)),patch_diff=str(pd.relative_to(W)),generated_ancestor_sha256=ancestor,settings=dict(PostLoopStoreInNll=True) if c['N']==2048 else None)
   if c['N']==512:r.update(generator_commit=None,port_method='Exact unchanged immediate-parent patch on the explicitly retained hand-built base',source_equal_original=sha(old)==sha(path))
   else:
    r['port_method']= 'Real port to branch-default register layout and both fused/plain NLL paths' if label in ['n2048b-original-chain_Pdtv','n2048b-original-chain_Pspl','n2048b-original-chain_Px4','n2048b-final1_d','n2048b-final1_ds'] else 'Load-spread moved onto new parent; hazard padding recomputed' if label=='n2048b-original-chain_Psp' else 'Existing exact hand-written loop/store re-emitted on branch parent, preserving branch-generated code outside intentionally replaced regions'
    if label=='n2048b-original-chain_Pdtv':r['port_details']='A operands 28:59; second weight buffer 220:251; address/dummy/temp 252/253/254, proven unused by generated loop/fused-store. SRD 88:91 and stride 92 remain free through generated loop; patch covers NGLL_INIT and NLL_FUSED as well as normal copies.'
    if label=='n2048b-final1_e2t':r['port_details']='Explicit preloop adapter saves branch SRDs through v255 lanes before copying to handwritten contract (A 12:15, B 76:79, scales 80:87 and v7/v8/v10/v12/v15/v13/v16). Adapter is retained through e2d/e3 and removed by the specialized-prologue step.'
    if label=='n2048b-final1_e3ws':r['port_details']='Closed-form original prologue replaces generic branch prologue and removes the preloop adapter, yielding the same handwritten register contract.'
   prev=path
  r.update(kernel_path=str(path.relative_to(W)),source_sha256=sha(path));records.append(r)
(W/'specs/provenance.json').write_text(json.dumps(records,indent=2)+'\n');print('PROVENANCE',len(records))
