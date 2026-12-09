# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""MT32x32x256 chains: reuse the parametric s5120 emitter for early steps.

The separate historical prologue-trim/preload-entry rewrites are folded into
closed-form specialized-prologue, since the reused emitter already contains
that exact guarded preload entry. Subsequent rb4 sources remain exact.
"""
from pathlib import Path
import json,hashlib,difflib,shutil,sys,subprocess,re
from project import through_lds,regschedule
from split_helpers import stock_epilogue,serial_lds,lookahead_one,rolled,generic_prologue
from graft_helpers import graft
import hazscan
W=Path(__file__).resolve().parents[1];sha=lambda s:hashlib.sha256(s.encode()).hexdigest()
allmanifest=[];lineage=[]
for orig in json.loads((W/'inputs/rb4/specs/manifest.json').read_text()):
 M,N,K=orig['M'],orig['N'],orig['K']
 if N!=32 or K!=1280:continue
 shape=orig['shape'];grid=M//32
 r={k:v for k,v in orig.items() if k not in ['variants','path_rows','final']};r.update(id='regw-'+shape,variants=[],path_rows=[],final='final',register_step='register_weights',removal='removal',current_final='current_final',tuned_label='tuned')
 ovs={v['label']:v for v in orig['variants']};srcs={v['label']:(W/'inputs/rb4'/q['kernel_path']).read_text() for v,q in zip(orig['variants'][1:],orig['path_rows'][1:])};base=srcs['tuned'];parent=None
 def put(name,text,template,desc,requires=False,why='Works on launch, LDS or output state with generated LDS weights.',chain=True):
  global parent
  p=W/'kernels'/f'{shape}-{name}.s';p.write_text(text)
  if name!='tuned':
   audit=hazscan.scan(p)
   if audit['sites']:
    q=p.with_suffix('.raw.s');q.write_bytes(p.read_bytes());hazscan.fix(q,p)
   assert hazscan.scan(p)['sites']==0;text=p.read_text()
  parts=template['spec'].split(':');layout=parts[0].split('=',1)[1]
  if 'generated A DTL offsets' in text:layout='c' if layout=='pc' else 'plain'
  parts[0]=name+'='+layout;parts[1]='/workspace/kernels/'+p.name
  rec=dict(shape=shape,label=name,path=str(p.relative_to(W)),sha256=sha(text),parent_sha256=sha(parent) if parent else None,generator_revision='0dc576dd7fcbe34f99044e09748805557abd2e05',description=desc,requires_register_weights=requires,reason=why)
  if parent:
   q=p.with_suffix('.diff');q.write_text(''.join(difflib.unified_diff(parent.splitlines(True),text.splitlines(True),fromfile='previous',tofile=p.name)));rec['diff']=str(q.relative_to(W))
  lineage.append(rec);r['variants'].append(dict(label=name,spec=':'.join(parts),sha256=sha(text)))
  if chain:r['path_rows'].append(dict(label=name,description=desc,produced_by='generated (TensileLite)' if name=='tuned' else 'hand-patched assembly',kernel_path=str(p.relative_to(W)),requires_register_weights=requires,reason=why));parent=text
 q=orig['path_rows'][0];r['variants'].append(orig['variants'][0]);r['path_rows'].append(q);shutil.copyfile(W/'inputs/rb4'/q['kernel_path'],W/q['kernel_path'])
 put('tuned',base,ovs['tuned'],orig['path_rows'][1]['description'])
 tmp=W/'kernels'/f'{shape}-emitter-seed.s';subprocess.run([sys.executable,str(W/'drivers/fast.py'),str(W/'inputs/rb4/kernels'/f'{shape}-tuned.s'),str(tmp),f'm={M}',f'k={K}','la=1','pre=0'],check=True)
 seed=tmp.read_text();stock=stock_epilogue(seed,M,N,K)
 target=re.search(r'^label_Summation_End_\d+:',base,re.M)[0][:-1];stock=stock.replace('label_Summation_End_6',target)
 state=f'''s_mov_b32 s[sgprNumWorkGroups0], {grid}
s_mov_b32 s[sgprNumWorkGroups1], 1
s_mov_b32 s[sgprPostLoopFusedStore], 0
v_mov_b32 v1, 5
v_mov_b32 v2, 3435973837
v_mov_b32 v3, 2
v_mov_b32 v4, 5
v_mov_b32 v5, {grid}
v_mov_b32 v6, 1
'''
 stock=stock.replace('s_branch '+target,state+'s_branch '+target)
 serial=lookahead_one(serial_lds(stock));roll=rolled(serial,K)
 generic=generic_prologue(roll)
 # Replace historical persistent-rank aliases by branch WorkGroup0/1 and
 # restore the guarded sk state before entering the reused fixed schedule.
 x=generic.index('s_mov_b32 s13, s72 // original persistent workgroup rank');generic=generic[:x]+generic[x:].replace('s_mov_b32 s13, s72 // original persistent workgroup rank','s_mov_b32 s13, s[sgprWorkGroup0]',1)
 generic=generic.replace('s_mov_b32 s5, s42 // grid',f's_mov_b32 s5, {grid} // grid',1).replace('s_branch label_UNB_FixedSchedule',f's_mov_b32 s38, 5\ns_mov_b32 s41, 5\ns_mov_b32 s42, {grid}\ns_mov_b32 s43, {grid}\ns_branch label_UNB_FixedSchedule',1)
 v=ovs['preload'];plain=dict(v,spec=v['spec'].replace('preload=p:', 'preload=plain:'))
 put('fixed_rolled',through_lds(generic,M,N,K),plain,'fixed-whole-K-schedule: rolled 256-K body with generated LDS weights; generated prologue and stock epilogue retained')
 put('specialized',through_lds(roll,M,N,K),plain,'specialized-prologue: guarded closed-form preload entry and tile setup; includes historical prologue-trim/preload-entry specialization')
 put('unroll',through_lds(serial,M,N,K),plain,'whole-K-loop-unroll: distinct stages with one body per 256-K tile')
 put('ring',through_lds(regschedule(stock,ring_weights=True),M,N,K),plain,'lds-ring: fill all K tiles of BOTH operands and scales before MFMAs')
 put('lean',through_lds(regschedule(seed,ring_weights=True),M,N,K),ovs['preload'],'lean-epilogue: direct non-temporal BF16 stores replace the generated epilogue')
 # The historical preload row is the exact reused emitter; add its LDS-read
 # double-buffering here, with weight prefetch delayed to the folded step.
 put('lds_read_prefetch',through_lds(regschedule(srcs['preload'],ring_weights=True),M,N,K),ovs['preload'],'lds-read-prefetch: alternate activation/scale register stages (exact rb4 preload-entry emitter, prefetch weights deferred)')
 put('kernarg_loads',through_lds(regschedule(srcs['kernarg'],ring_weights=True,pre=3),M,N,K),ovs['kernarg'],'kernarg-preload-loads: first three weight tiles to fixed LDS stages before the kernel-argument wait')
 for ix in range(next(i for i,v in enumerate(orig['variants']) if v['label']=='compact'),len(orig['variants'])):
  v=orig['variants'][ix];name=v['label'];desc=orig['path_rows'][ix]['description']
  put(name,through_lds(regschedule(srcs[name],ring_weights=True,pre=3),M,N,K),v,desc)
 fin=srcs[orig['final']];v=ovs[orig['final']]
 put('register_weights',regschedule(fin,ring_weights=True,pre=3),v,'preshuffle-to-registers: folded switch from generated row-major LDS weights to coalesced COL16_4R16 register loads; same whole-K issue order',False,'All preceding features already support LDS weights.')
 put('weight_lookahead',regschedule(fin,la=3,pre=3),v,'weight-prefetch-lookahead: three weight tiles ahead instead of whole-K prologue issue',True,'Schedules VGPR weight buffers; removal retains the same lookahead with LDS stages.')
 # Recover exact early-fill count from the frozen emitter options.
 opts=fin[fin.index('/* ===== '):fin.index(' ===== */')];pre=int(re.search(r'\bpre=(\d+)',opts)[1]);la=int(re.search(r'\bla=(\d+)',opts)[1])
 if la!=3:put('weight_retune',regschedule(fin,la=la,pre=0),v,f'weight-prefetch-lookahead re-tune: {la} tiles ahead',True,'Retunes VGPR weight lookahead.')
 put('final',regschedule(fin,la=la,pre=pre),v,f'early-weight-fill re-tune: {pre} weight tiles before the kernel-argument wait',False,'Works with fixed LDS destinations too; removal retains identical issue placement.')
 put('removal',through_lds(regschedule(fin,la=la,pre=pre),M,N,K),v,'Removal check: reordered final with generated row-major LDS weight delivery',False,chain=False)
 put('current_final',fin,v,'Current rb4 final: exact frozen source bytes',False,chain=False)
 allmanifest.append(r)
(W/'specs/small-manifest.json').write_text(json.dumps(allmanifest,indent=2)+'\n');(W/'specs/small-lineage.json').write_text(json.dumps(lineage,indent=2)+'\n');print('SMALL_PREPARED',[(r['shape'],len(r['variants'])) for r in allmanifest])
