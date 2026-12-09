# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
from pathlib import Path
import sys,subprocess as sp,json,re,difflib,hashlib
sys.path.insert(0,str(Path(__file__).parent));import prepare as P
W,R=P.W,P.R;sha=P.sha;changes=P.changes;lineage=P.lineage
r=P.load('rb3','n512-manifest.json','512_5120_1152')
# Undo one-off loop trim from every generated-loop intermediate. Later re-emission replaces it outright.
for label in ['b512_c09','b512_c10','b512_c11']:
 p=P.path(r,label);q=sp.run(['git','merge-file','-p',str(p),str(R/'rb3/kernels/512-b512_c08.s'),str(R/'rb3/kernels/512-b512_c07.s')],cwd=W/'checkout' if (W/'checkout').exists() else W.parents[4],capture_output=True)
 assert q.returncode in [0,3];s=q.stdout.decode()
 if q.returncode:
  # Scale-preload removed these scale loads; restore only independent A bookkeeping from the reverse patch.
  def resolve(m):
   assert not m[1].strip();incoming=m[2].splitlines(True)
   return ''.join(l for l in incoming if not l.startswith(('s_nop','buffer_load')))
  s,n=re.subn(r'^<<<<<<<[^\n]*\n(.*?)^=======\n(.*?)^>>>>>>>[^\n]*\n',resolve,s,flags=re.M|re.S);assert n==3,n
 assert '<<<<<<<' not in s;p.write_text(s)
P.drop(r,'b512_c08','One-off trim has no later resource dependency. Reverse its exact patch from specialized-prologue/direct-entry/scale-preload; handwritten loop re-emission already replaces all its bookkeeping.')
P.drop(r,'b512_c15','Discard the early activation-first order. Regenerate all intervening loops with WLB; apply the final weights-first half-MFMA order once at copy-issue-order.','cont512_a3')
P.drop(r,'cont512_a4','Apply final 11-stage ring and 3-tile weight lookahead once at the earlier prefetch-lookahead position; regenerate every intervening kernel.','b512_c14')
P.describe(r,'b512_c14','prefetch-lookahead: final 11-stage activation ring and weights 3 K tiles ahead in 4 register buffers; filled before the loop')
P.drop(r,'cont512_a2','Row-complete half copies are an issue-order alternative with no layout/resource dependency. Regenerate grouped-prefetch/copy-order/XCD-map with the original per-wave half layout; later wide-row copies implement their own full-row layout.')
base=P.path(r,'b512_c11')
commands=[]
for label,opt in [('b512_c14',[]),('b512_c16',['EPI=1']),('b512_c17',['EPI=1','STNT=1']),('b512_c18',['EPI=1','STNT=1']),('cont512_a1',['EPI=1','STNT=1','BPAIR=4']),('cont512_a3',['EPI=1','STNT=1','BPAIR=4'])]:
 dst=P.path(r,label);order='WLMB' if label=='cont512_a3' else 'WLB'
 cmd=[sys.executable,str(W/'drivers/emit512.py'),str(base),str(dst),'S=11','D=3','ORDER='+order,*opt];sp.run(cmd,check=True);commands.append(cmd)
 if label in ['b512_c18','cont512_a1','cont512_a3']:sp.run([sys.executable,str(W/'drivers/align_scale.py'),str(dst),str(dst)],check=True)
# The map change keeps its original launch prologue and receives the new ring/order loop and epilogue.
a5=P.path(r,'cont512_a5');s=a5.read_text();new=P.path(r,'cont512_a3').read_text();a=s.index('/* PRELOOP start */');b=s.index('label_SkipToEnd:');na=new.index('/* PRELOOP start */');nb=new.index('label_SkipToEnd:');s=s[:a]+new[na:nb]+s[b:];a5.write_text(s)
P.describe(r,'cont512_a1','grouped-activation-prefetch: four K tiles per refill group in the 11-stage ring, retaining the original per-wave half layout')
P.describe(r,'cont512_a3','copy-issue-order: weights first, LDS reads, first MFMA half, then grouped activation copies; applied once')
P.chains.append(r)

r=P.load('rb3','n2048-main-manifest.json','2048_5120_1152');r['final']='nt2048-r1-2048_5120_1152_nt';r['tuned_label']='n2048b-original-chain_base'
# Copy the old ABI replay capture into this task; the runner rebases all input/output pointers onto the fresh paired buffers.
for v in r['variants']:v['spec']=v['spec'].replace('cap=/legacy-cap','cap=/workspace/legacy-cap')
# Undo initial generated-loop load spread from every dependent early kernel while preserving each exact epilogue.
parent=P.path(r,'n2048b-original-chain_Pdtv').read_text()
for label in ['n2048b-original-chain_Pspl','n2048b-original-chain_Px4','n2048b-final1_d','n2048b-final1_ds']:
 p=P.path(r,label);s=p.read_text()
 for c in [0,1]:
  start=f'/* MAINLOOP_C{c} start */';end=f'/* MAINLOOP_C{c} end */';a=s.index(start);b=s.index(end)+len(end);pa=parent.index(start);pb=parent.index(end)+len(end);s=s[:a]+parent[pa:pb]+s[b:]
 p.write_text(s)
P.drop(r,'n2048b-original-chain_Psp','Initial load placement only covers the first MFMAs and is later replaced. Restore the DTV generated loops in early kernels; emit contiguous loads until the final evenly spread step.','rotgap-timex1-chain-n2048_c7')
P.drop(r,'n2048b-original-chain_Pspl','The standalone lean store replaces branch fused NLL interleaving with an accumulator drain and separate conversion. The wider output-store child needs its conversion/lane contract, so fold the complete lean+wide store into that child.','n2048b-original-chain_Px4')
P.describe(r,'n2048b-original-chain_Px4','wide-output-store: specialize the lean conversion and pair two 16-row subtiles with lane swaps, six 16-byte stores per lane')
# Re-emitted loop has its own register contract. Use the current branch adapter before the specialized prologue.
script=W/'drivers/emit2048.py';base=P.path(r,'n2048b-final1_ds');base_text=base.read_text()
bridge=[]
for lane,reg in enumerate([40,41,42,43,72,73,74,75,76,77,78,79,80,81,82,83]):bridge.append(f'v_writelane_b32 v255, s{reg}, {lane}')
for lane,reg in enumerate([12,13,14,15,76,77,78,79,80,81,82,83,84,85,86,87]):bridge.append(f'v_readlane_b32 s{reg}, v255, {lane}')
bridge+=['s_lshl_b32 s57, s[sgprStrideA0I], 5','s_lshl_b32 s58, s[sgprStrideA0I], 6','v_mov_b32 v7, v14','v_mov_b32 v8, v15','v_mov_b32 v10, v17','v_mov_b32 v12, v19','v_mov_b32 v15, v22','v_mov_b32 v13, v20','v_mov_b32 v16, v23','.set sgprSrdA, 12','.set sgprSrdB, 76','.set sgprSrdMXSA, 80','.set sgprSrdMXSB, 84']
# Use existing emitter output to retain its tested adapter and relocated staging; change only loop emission inside it.
for label,sc in [('n2048b-final1_e2t','tile'),('n2048b-final1_e2d','pre')]:
 p=P.path(r,label);orig=p.read_text();tmp=W/'results'/f'emit-{label}.s';sp.run([sys.executable,str(script),str(base),str(tmp),'S=2','D=2','SC='+sc,'LSTART=24'],check=True)
 new=tmp.read_text();a=orig.index('/* PRELOOP start */');b=orig.index('label_SkipToEnd:');na=new.index('/* PRELOOP start */');nb=new.index('label_SkipToEnd:');loop=new[na:nb].replace('/* PRELOOP start */','/* PRELOOP start */\n'+'\n'.join(bridge),1);s=orig[:a]+loop+orig[b:];p.write_text(s)
P.drop(r,'n2048b-final1_e3','Discard the earlier 3-stage ring. Keep 2 stages through specialized prologue; apply final 4-stage ring once at the later LDS-ring row.','rotgap-timex1-chain-n2048_b2')
p=P.path(r,'n2048b-final1_e3ws');s=p.read_text();new=P.path(r,'n2048b-final1_e2d').read_text();a=s.index('/* PRELOOP start */');b=s.index('label_SkipToEnd:');na=new.index('/* PRELOOP start */');nb=new.index('label_SkipToEnd:');loop=new[na:nb].replace('\n'.join(bridge),'',1);s=s[:a]+loop+s[b:];p.write_text(s)
# Existing four-stage ring emitted from the specialized source; keep no spread until the final evenly distributed row.
p=P.path(r,'rotgap-timex1-chain-n2048_b2');orig=p.read_text();tmp=W/'results/emit-four-stage.s';sp.run([sys.executable,str(script),str(P.path(r,'n2048b-final1_e3ws')),str(tmp),'S=4','D=2','SC=pre','LSTART=24'],check=True);new=tmp.read_text();a=orig.index('/* PRELOOP start */');b=orig.index('label_SkipToEnd:');na=new.index('/* PRELOOP start */');nb=new.index('label_SkipToEnd:');s=orig[:a]+new[na:nb]+orig[b:];p.write_text(s)
P.describe(r,'rotgap-timex1-chain-n2048_b2','lds-ring: final 4-stage activation ring, relocated scale panels and output staging; applied once from 2 stages')
P.describe(r,'rotgap-timex1-chain-n2048_c7','load-spread: evenly distribute each tile\'s 14–20 loads across 24 MFMAs; applied once')
P.chains.append(r)
# Retain only current executable chains, frozen inputs and exact immediate-parent diffs.
for r in P.chains:
 prev=None
 for v,q in zip(r['variants'],r['path_rows']):
  p=W/q['kernel_path'];v['sha256']=sha(p);lr=next(x for x in lineage if x['shape']==r['shape'] and x['label']==v['label']);lr.update(output=q['kernel_path'],output_sha256=sha(p),generator_commit='0dc576dd7fcbe34f99044e09748805557abd2e05',settings='PostLoopStoreInNll=1; generated branch defaults')
  if prev:
   d=p.with_suffix('.diff');d.write_text(''.join(difflib.unified_diff(prev.read_text().splitlines(True),p.read_text().splitlines(True),fromfile=str(prev.relative_to(W)),tofile=str(p.relative_to(W)))));lr.update(parent=str(prev.relative_to(W)),parent_sha256=sha(prev),diff=str(d.relative_to(W)))
  prev=p
for name,data in [('manifest.json',P.chains),('lineage.json',lineage),('changes.json',changes),('middle.json',P.chains[-2:])]: (W/'specs'/name).write_text(json.dumps(data,indent=2)+'\n')
(W/'specs/emitter-commands.json').write_text(json.dumps(commands,indent=2)+'\n')
print('MIDDLE_PREPARED',[(r['shape'],len(r['variants'])) for r in P.chains[-2:]])
