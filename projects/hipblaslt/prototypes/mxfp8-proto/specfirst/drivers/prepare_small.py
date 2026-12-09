# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""MT32x32x256 chains: reuse the parametric s5120 emitter for early steps.

Pre-kernarg rows use the emitter with hardware preload disabled. The guarded
preload entry and early weight loads are introduced together in kernarg_loads.
Entry-fill and its retune are emitted as one direct step.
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
  p=W/'kernels'/f'{shape}-{name}.s';p.write_text(text);p.with_suffix('.raw.s').unlink(missing_ok=True)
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
 tmp=W/'kernels'/f'{shape}-emitter-seed.s';subprocess.run([sys.executable,str(W/'drivers/fast.py'),str(W/'inputs/rb4/kernels'/f'{shape}-tuned.s'),str(tmp),f'm={M}',f'k={K}','la=1','pre=0','preload=0'],check=True)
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
 generic=generic.replace('s_mov_b32 s5, s42 // grid',f's_mov_b32 s5, {grid} // grid',1).replace('s_branch label_UNB_FixedSchedule',f's_add_u32 s86, s0, 0x10\ns_addc_u32 s87, s1, 0\ns_load_dwordx8 s[68:75], s[86:87], 160\ns_mov_b32 s67, 0\ns_mov_b32 s38, 5\ns_mov_b32 s41, 5\ns_mov_b32 s42, {grid}\ns_mov_b32 s43, {grid}\ns_branch label_UNB_FixedSchedule',1)
 v=ovs['preload'];plain=dict(v,spec=v['spec'].replace('preload=p:', 'preload=plain:'))
 put('fixed_rolled',through_lds(generic,M,N,K),plain,'fixed-whole-K-schedule: rolled 256-K body with generated LDS weights; generated prologue and stock epilogue retained')
 put('specialized',through_lds(roll,M,N,K),plain,'specialized-prologue: closed-form tile setup with explicit SMEM argument loads; preload entry deferred to kernarg-preload-loads')
 put('unroll',through_lds(serial,M,N,K),plain,'whole-K-loop-unroll: distinct stages with one body per 256-K tile')
 put('ring',through_lds(regschedule(stock,ring_weights=True),M,N,K),plain,'lds-ring: fill all K tiles of BOTH operands and scales before MFMAs')
 put('lean',through_lds(regschedule(seed,ring_weights=True),M,N,K),ovs['preload'],'lean-epilogue: direct non-temporal BF16 stores replace the generated epilogue')
 def emit(old,**changes):
  text=srcs[old];a=text.index('/* ===== s5120 fast path: ')+len('/* ===== s5120 fast path: ');b=text.index(' ===== */',a)
  opts=dict(x.split('=',1) for x in text[a:b].split());opts.pop('du',None);opts.update({k:str(v) for k,v in changes.items()});opts['m']=str(M);opts['k']=str(K)
  tmp=W/'kernels'/f'{shape}-emitter-seed.s'
  subprocess.run([sys.executable,str(W/'drivers/fast.py'),str(W/'inputs/rb4/kernels'/f'{shape}-tuned.s'),str(tmp),*[k+'='+v for k,v in opts.items()]],check=True)
  return tmp.read_text()
 put('lds_read_prefetch',through_lds(regschedule(emit('preload',preload=0,pa=0),ring_weights=True),M,N,K),ovs['preload'],'lds-read-prefetch: alternate activation/scale register stages; explicit SMEM argument entry retained')
 put('kernarg_loads',through_lds(regschedule(srcs['kernarg'],ring_weights=True,pre=3),M,N,K),ovs['kernarg'],'kernarg-preload-loads: guarded preload-entry specialization and first three weight tiles before the argument wait, folded into one directly built step')
 for name in ['compact','scales','stores','epilogue']:
  put(name,through_lds(regschedule(srcs[name],ring_weights=True,pre=3),M,N,K),ovs[name],orig['path_rows'][next(i for i,v in enumerate(orig['variants']) if v['label']==name)]['description'])
 # Entry fill uses its final retuned count and order from the outset; no
 # arithmetic delta folding and no separate later retune row.
 entry_order='P+B0+B1+A2+A3+B2+A4'
 put('entry',through_lds(regschedule(emit('entry',pre=2,ord=entry_order+'+B3+B4'),ring_weights=True,pre=2),M,N,K),ovs['entry'],'entry-fill: one folded step introducing the final two-tile early fill and retuned activation/weight entry order')
 for name in ['prefetch','activation']+(['allcu'] if M==4096 else []):
  order=entry_order+('+B3+B4' if name=='prefetch' else '')
  put(name,through_lds(regschedule(emit(name,pre=2,ord=order),ring_weights=True,pre=2),M,N,K),ovs[name],orig['path_rows'][next(i for i,v in enumerate(orig['variants']) if v['label']==name)]['description'])
 fin=srcs[orig['final']];v=ovs[orig['final']]
 put('register_weights',regschedule(fin,ring_weights=True,pre=2),v,'preshuffle-to-registers: one folded switch to coalesced COL16_4R16 register loads; same two-tile early fill and whole-K issue order',False,'All preceding features already support LDS weights.')
 put('weight_lookahead',fin,v,'weight-prefetch-lookahead: final three-tile window and original interleaved weight issue placement instead of whole-K prologue issue; reordered final',True,'Schedules VGPR weight buffers; removal retains the same lookahead with LDS stages.')
 r['final']='weight_lookahead'
 put('removal',through_lds(fin,M,N,K),v,'Removal check: reordered final with generated row-major LDS weight delivery',False,chain=False)
 if True:
  # Keep cross-tile LDS prefetch (lrp=1) and activation lookahead (lb=3)
  # while removing only entry-fill's order and pre=2 retune.
  ne=emit('allcu' if M==4096 else 'activation',pre=3,ord='')
  put('no_entry_activation',through_lds(regschedule(emit('activation',pre=3,ord=''),ring_weights=True,pre=3),M,N,K),ovs['activation'],'activation-lookahead without entry-fill; cross-tile LDS prefetch retained',False,chain=False)
  put('no_entry_allcu',through_lds(regschedule(ne,ring_weights=True,pre=3),M,N,K),v,'all-cu-tile without entry-fill; generated LDS weights retained',False,chain=False)
  put('no_entry_register_weights',regschedule(ne,ring_weights=True,pre=3),v,'preshuffle-to-registers without entry-fill: coalesced COL16_4R16 delivery with the same whole-K issue order',False,chain=False)
  put('no_entry_final',ne,v,'Entry-fill removal: final with pre=3 and default issue order; cross-tile LDS prefetch and activation lookahead retained',False,chain=False)
  put('no_entry_lds',through_lds(ne,M,N,K),v,'Entry-fill and register-weight removal; cross-tile LDS prefetch retained',False,chain=False)
  put('no_entry_prefetch',through_lds(regschedule(emit('prefetch',pre=3,ord=''),ring_weights=True,pre=3),M,N,K),ovs['prefetch'],'Cross-tile LDS prefetch without entry-fill, directly built dependency check',False,chain=False)
 put('current_final',fin,v,'Current rb4 final: exact frozen source bytes',False,chain=False)
 if M==4096:
  # Full paired attribution shows entry-fill costs time with LDS weights
  # but gains after register lookahead. Cross-tile prefetch is independent.
  r['path_rows']=r['path_rows'][:next(i for i,q in enumerate(r['path_rows']) if q['label']=='entry')]
  for n in ['no_entry_prefetch','no_entry_activation','no_entry_allcu','no_entry_register_weights','no_entry_final','weight_lookahead']:
   x=next(x for x in lineage if x['shape']==shape and x['label']==n)
   desc=x['description']
   if n=='no_entry_final':desc='weight-prefetch-lookahead: three weight tiles ahead, with entry-fill absent'
   if n=='weight_lookahead':desc='entry-fill: one folded step applying the final two-tile early fill and retuned entry order after register lookahead; reordered final'
   r['path_rows'].append(dict(label=n,description=desc,produced_by='hand-patched assembly',kernel_path=x['path'],requires_register_weights=n=='no_entry_final',reason='Schedules VGPR weight buffers; the next entry-fill step recovers the benefit of this window.' if n=='no_entry_final' else 'Functionally supports LDS weights; entry-fill is deferred to expose its gain after register lookahead.' if n=='weight_lookahead' else 'Supports generated LDS weights; entry-fill is absent.'))
  r['register_step']='no_entry_register_weights';r['comparators_extra']=['entry','register_weights','no_entry_lds']
 allmanifest.append(r)
(W/'specs/small-manifest.json').write_text(json.dumps(allmanifest,indent=2)+'\n');(W/'specs/small-lineage.json').write_text(json.dumps(lineage,indent=2)+'\n');print('SMALL_PREPARED',[(r['shape'],len(r['variants'])) for r in allmanifest])

from lineage_paths import refresh
refresh()
