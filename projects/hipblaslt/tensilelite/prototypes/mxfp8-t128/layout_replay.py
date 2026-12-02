# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Common logical 32x32 probe, layout-aware asm replay and real FlyDSL graph timer."""
import os,sys,json,hashlib,argparse
from pathlib import Path
import torch
import fixture,lab,replay
from aiter.ops.shuffle import shuffle_weight
p=argparse.ArgumentParser();p.add_argument('mode',choices=['check','time']);p.add_argument('cap');p.add_argument('base');p.add_argument('--out',required=True);p.add_argument('--quick',action='store_true');p.add_argument('--negative',action='store_true');p.add_argument('--context',action='append',default=[]);a=p.parse_args()
fixture.setup_environment()
original=fixture.logical_inputs
saved={}
def logical(data,backend):
 x,w,sw=original(data,'flydsl');saved.update(x=x,w=w,sw=sw);return x,w,sw
fixture.logical_inputs=logical
# Use grouped weight exponents for baseline AND compact; activation remains per row.
realhip,roles,ref,info=fixture.build('hipbmm','probe',1)
r=roles(0);w=saved['w'];sw=saved['sw'][::32].contiguous();assert sw.shape==(36,160)
cap=lab.Capture(a.cap);assert tuple(cap.roles['Y']['shape'])==(fixture.T,1152)
cap.ref=ref;cap.golden=realhip[0]();torch.cuda.synchronize()
ns=72 if a.mode=='time' else 4
plain=[{'W':r['W'].view(torch.uint8).clone(),'SW':r['SW'].view(torch.uint8).clone()} for _ in range(ns)]
pre=[{'W':shuffle_weight(w,(16,16)).view(torch.uint8).clone(),'SW':plain[i]['SW']} for i in range(ns)]
compact=[sw.view(torch.uint8).clone() for _ in range(ns)]
functions={};validators={};record={'shape':[fixture.T,1152,5120],'mode':a.mode,'slots':ns,'fixture':'per-row X and per-32x32-block W scale exponent probe','check':{},'variants':{}}
for feat in os.environ.get('LAYOUT_FEATURES','base,p,c,pc').split(','):
 code=a.base if feat=='base' else a.base.removesuffix('.s')+'-'+feat+'.s'
 v=lab.Variant(feat,cap,code,nslots=1)
 v.shared={'X':r['X'].view(torch.uint8),'SX':r['SX'].view(torch.uint8)}
 v.slots=[dict(s) for s in (pre if 'p' in feat and feat!='base' else plain)]
 if 'c' in feat:
  for i,s in enumerate(v.slots):s['SW']=compact[i]
 if a.negative and feat!='base':
  for s in v.slots:s['SW']=torch.roll(s['SW'],1)
 chk=replay.check_variant(v,ref,cap.golden,20);record['check'][feat]=chk;record['variants'][feat]=v.info();record['variants'][feat]['effective_bindings']={key:{'nbytes':tensor.numel()*tensor.element_size(),'shape':list(tensor.shape),'stride':list(tensor.stride())} for key,tensor in (v.shared|v.slots[0]).items()};record['variants'][feat]['weight_layout']='COL16_4R16' if 'p' in feat and feat!='base' else 'row-major W[N,K]';record['variants'][feat]['weight_scale_layout']='compact row-major SW[N/32,K/32]' if 'c' in feat else 'expanded BLK32_UE8M0_32_8_EXT';print(feat,chk,flush=True)
 if not chk['ok'] or not chk['deterministic']:
  out=v.launch(0).float(); e=(out-ref); chk['rel_by_n_half']=[float(e.view(fixture.T,36,2,16)[:,:,h,:].norm()/ref.view(fixture.T,36,2,16)[:,:,h,:].norm()) for h in range(2)]
  print('half errors',chk['rel_by_n_half'],flush=True)
  Path(a.out).write_text(json.dumps(record,indent=2));continue
 functions[feat]=v.calls();validators[feat]=lambda out: assert_check(out,ref)
for spec in a.context:
 label,rest=spec.split('=',1);directory,code=rest.split(':',1)
 cc=lab.Capture(directory);v=lab.Variant(label,cc,code,nslots=1)
 v.shared={'X':r['X'].view(torch.uint8),'SX':r['SX'].view(torch.uint8)};v.slots=[dict(s) for s in plain]
 if 'compact' in label:
  for i,s in enumerate(v.slots):s['SW']=compact[i] if not a.negative else torch.roll(compact[i],1)
 chk=replay.check_variant(v,ref,cap.golden,20);record['check'][label]=chk;record['variants'][label]=v.info();print(label,chk,flush=True)
 if chk['ok'] and chk['deterministic']:
  functions[label]=v.calls();validators[label]=lambda out:assert_check(out,ref)
def assert_check(out,reference):
 r=fixture.strict_check(out,reference)
 assert r['ok'],r
# Real FlyDSL call shares logical data/reference and uses production allocations.
# t128 addition: also time the captured, tuned FlyDSL launch by replay (its own capture data).
flycap=os.environ.get('LAYOUT_FLYCAP')
if flycap:
 fc=lab.Capture(flycap);fv=lab.Variant('fly-replay',fc,None,None,ns)
 chk=replay.check_variant(fv,fc.ref,fc.golden,20);record['check']['fly-replay']=chk;record['variants']['fly-replay']=fv.info();print('fly-replay',chk,flush=True)
 if chk['ok']:
  functions['fly-replay']=fv.calls();validators['fly-replay']=(lambda rr:(lambda out:assert_check(out,rr)))(fc.ref)
fly,_,fref,finfo=fixture.build('flydsl','probe',ns)
assert_check(fly[0](),fref);functions['flydsl']=fly;validators['flydsl']=lambda out:assert_check(out,fref)
record['flydsl_fixture']=finfo
if a.mode=='time' and len(functions)>1:
 raw=replay.graph_timer(functions,validators,10 if a.quick else 30,2);record['timing']=replay.summarize(raw);record['raw']=raw;print(record['timing'],flush=True)
Path(a.out).write_text(json.dumps(record,indent=2))
