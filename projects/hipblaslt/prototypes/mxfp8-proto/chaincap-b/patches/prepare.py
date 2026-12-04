# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Inventory immutable historical chain rows and exact launch specifications."""
import json, subprocess as sp, statistics as st
from pathlib import Path
R=Path(__file__).resolve().parents[2];W=R/'chaincap-b';repo=R/'widerow/rocm-libraries'; jobs=[]
def add(src,tag,labels=None,shared=False,group=None):
 p=R/src/'results'/f'{tag}.json';d=json.loads(p.read_text());shape=d['shape'];shape=shape['pytorch'] if isinstance(shape,dict) else shape
 a=d['argv'];vs=[a[i+1] for i,x in enumerate(a[:-1]) if x=='--v'];fly=[a[i+1] for i,x in enumerate(a[:-1]) if x=='--flyk' and a[i+1].split('=')[0] in d.get('timing',{})]
 if labels is None:labels=[v.split('=')[0] for v in vs if not v.split('=')[0].startswith(('sac','dg','neg','t_'))]
 selected=[]
 for v in vs:
  label,rest=v.split('=',1)
  if label not in labels:continue
  fields=rest.split(':');info=d['variants'][label];opts={};capdir=None
  if src in ('n2048b','ntstores'):
   layout,capdir,code,*extra=fields;capdir=capdir.removeprefix('/workspace/');code=code.removeprefix('/workspace/');grid=info['capture']['grid'][0];word='0'; opts={'asis':'1','cap':f'caps/{src}/{Path(capdir).name}'}
   if code=='-':code='prod'
  else:
   layout,code,grid,word,*extra=fields
   if extra:opts.update(kv.split('=',1) for kv in extra[0].split(',') if kv)
   settings=info.get('reconstructed',{});settings=(settings or {}).get('settings',{})
   for key,value in settings.get('args',{}).items():
    if key=='kernel info0':opts['info0']=str(value)
    elif key not in ['numWG','kernel info1','skGrid','skTiles']:opts['arg.'+key.replace(' ','_')]=str(value)
   if settings.get('block',[256])[0]!=256:opts['block']=str(settings['block'][0])
  dst=f'kernels/{src}/{code}' if code!='prod' else 'prod'
  spec=label+'='+':'.join(map(str,[layout,dst,grid,word]))+(':'+','.join(k+'='+v for k,v in opts.items()) if opts else '')
  selected.append(dict(label=label,original_spec=v,spec=spec,source=code,assembly=dst,source_sha256=info.get('source_sha256'),hsaco_sha256=info.get('hsaco_sha256'),capture=capdir,expected_bitwise=d.get('check',{}).get(label,{}).get('bitwise_equal_capture'),expected_out_sha256=d.get('check',{}).get(label,{}).get('out_sha256')))
  if code=='prod' and label!='prod':selected[-1].update(as_shipped_baseline=True,baseline_kind='TensileLite generated tuned production capture')
 cap=d['argv'][2] if len(d['argv'])>2 and d['argv'][2].startswith('results/') else 'results/cap/hipbmm-n2048'
 revs={'big8k':'ea2cd604fd','bigstore':'574c5f1477','bigload':'d898e85f63','big16k':'1cb3af6d','m1152big':'d19943791fe','midgap':'5d1363b848e','m1792n512':'900af029','m4096mid':'f6362a77562','n2048b':'c5f326b1','rotgap':'b5132675431','widerow':'72efc2640f2','xcdbal':'df1d19b239','ntstores':'3b60c77c','nt2048':'ca601f2f6d0'}
 try:rev=sp.check_output(['git','-C',str(repo),'rev-parse',revs[src]],text=True,stderr=sp.DEVNULL).strip()
 except sp.CalledProcessError:rev=None
 import re
 pattern=re.sub(r'(?<![0-9])1(?![0-9])','[1-3]',tag,count=1)
 if tag=='chain1':pattern='chain[1-9]'
 if tag=='ch4':pattern='ch[4-6]'
 if tag.endswith('-fwd'):pattern=tag[:-3]+'*'
 files=sorted((R/src/'results').glob(pattern+'.json'))
 old=[]
 for f in files:
  q=json.loads(f.read_text())
  if 'timing' in q:old.append({'file':str(f.relative_to(R)), 'timing':q['timing']})
 if not old:old=[{'file':str(p.relative_to(R)),'timing':d.get('timing',{})}]
 jobs.append(dict(id=group or src+'-'+tag,src=src,source_revision=rev,shape=f'{shape[0]}_{shape[2]}_{shape[1]}',M=shape[1],N=shape[0],K=shape[2],slots=d['slots'],bindings=['shared','full'] if shared else ['full'],cap=cap,variants=selected,fly=fly,old=old,source_record=str(p.relative_to(R))))
add('big8k','chain1',['prod','c1','c2','c3','c4'])
add('bigstore','chain1',['prod','c4','c5','c6'])
add('bigload','chain1',['prod','c6','b1','b2','b3','l_sbl','l_lgp','l_cvp','l_qrb'])
add('big16k','ch4',['prod','tw8']+[f'c{i}' for i in range(1,11)])
for n in (8192,16384):
 add('m1152big',f'u1-{n}_5120_1152',[ 'prod']+(['c8_m0','c8_m2','c8_q'] if n==8192 else ['c16_m2','c16_n3p','c16_q1','c16_q']))
 add('m1152big',f'lo1-{n}_5120_1152')
add('widerow','LQ-fwd',['prod','q16','p16','p16s'])
add('midgap','G2048-fwd',['prod','b0','b0pw','c1','c2','e7','f1','k3','r2a','r2g','lo5_w','lo5_nt','lo5_sp0','lo5_tl','lo5_cs'])
add('midgap','F2048-fwd',['prod','k3','lo3_bp'])
add('midgap','G2048-fwd',['prod','r2g','m1'],group='midgap-wide-row-loo')
add('m1792n512','chain1',shared=True)
add('rotgap','timex1-chain-m1792',['prod','g0','g1','h2'])
add('rotgap','times1-chain-m1792',['prod','g0','g1','h2'],shared=True)
add('widerow','JM-fwd',['prod','h2','h2c'])
for n in (512,2048):
 add('m4096mid',f'f1-{n}', ['prod']+(['n1','n2','n3','n4','n5','n6','lo_map','lo_kpl','lo_tail','lo_st','lo_d','lo_ef'] if n==512 else ['e8nt','m2','m3','m4','m5','m6','m7','lo_map','lo_kpl','lo_tail','lo_st','lo_d','lo_wnt']))
add('n2048b','final1',shared=True)
add('rotgap','timex1-chain-n2048',['prod','b0','b2','c7'])
add('rotgap','times1-chain-n2048',['prod','b0','b2','c7'],shared=True)
add('widerow','JN-fwd',['prod','c7','w1','w1f','w1fc','lo1','lo2'])
add('widerow','FA-fwd',['prod','a0','ax1','ax2','ax3','ax4','la_nt','la_tl','la_cs'])
add('widerow','FB-fwd',['prod','b0','bx1','bx2','bx3','bx4','bx5','bx6','lb_nt','lb_tl','lb_cs'])
add('xcdbal','y4-1',['prod','new','x256','pd256'])
for f in sorted((R/'bigload/results').glob('x1-*.json')):
 if '1152' in f.stem:continue
 add('bigload',f.stem,['prod','base','new'])
for tag in ['xa1','xb1','xc1']:
 add('bigstore',tag,['prod','cov','snk','snkp'])
for tag in ['xd-fwd','xe-fwd','xi-fwd']:
 add('bigstore',tag,['prod','cov','s1'])
add('xcdbal','o5-1',['prod','big16k','st','dyn'])
add('ntstores','n2048-r1',['final','d-alt'],shared=True)
for shape in ['2048_5120_1152','512_2048_5120','512_1280_8192']:
 add('nt2048','r1-'+shape,['prod','ours','nt','sc1'])
# Historical n2048 chain A and first chain B rows, rebuilt in n2048b.
p=R.parent/'round6/n2048/results/mi350x/final1.json';d=json.loads(p.read_text());vs=[dict(label='prod',original_spec='prod=plain:prod:0:0',spec='prod=plain:prod:0:0',source='prod',assembly='prod',expected_bitwise=True)]
for label,v in d['variants'].items():
 if label=='prod':continue
 code=v['source'].removeprefix('/workspace/');cap=v['capture']['dir'].removeprefix('/workspace/');grid=v['capture']['grid'][0]
 vs.append(dict(label=label,original_spec=label+'='+code,spec=f'{label}='+('plain' if label.startswith(('A','base')) else 'p')+f':kernels/n2048b/{code}:{grid}:0:asis=1,cap=caps/n2048b/{Path(cap).name}',source=code,assembly=f'kernels/n2048b/{code}',source_sha256=v['source_sha256'],hsaco_sha256=v['hsaco_sha256'],capture=cap))
old=[dict(file=str(f.relative_to(R.parent)),timing=json.loads(f.read_text())['timing']) for f in sorted(p.parent.glob('final[12].json'))]
jobs.append(dict(id='n2048b-original-chain',src='n2048b',source_revision=sp.check_output(['git','-C',str(repo),'rev-parse','c5f326b1'],text=True).strip(),shape='2048_5120_1152',M=1152,N=2048,K=5120,slots=72,bindings=['shared','full'],cap='results/cap/hipbmm-n2048',variants=vs,fly=[],old=old,source_record=str(p.relative_to(R.parent))))
frozen={r['shape']:r for r in json.loads((R/'retime48b/specs/manifest.json').read_text())}
def fly_name(n):
 if n.startswith('8w_'):return 'flydsl_mxfp8_8w_256x256x128_F8_F8_B16_'+n[3:]
 return n if n.startswith('flydsl_') else 'flydsl_bmm_mxfp8_mfma_'+n
for j in jobs:
 r=frozen[j['shape']];names={fly_name(s.split('=',1)[1]) for s in j['fly']};names.add(r.get('fly_tuned_config'))
 if r.get('fly_best_config') and r['fly_best_config'] not in names:j['fly'].append('frozen_best='+r['fly_best_config'])
(W/'specs/manifest.json').write_text(json.dumps(jobs,indent=2)+'\n')
print('prepared',len(jobs),'batches',sum(len(j['variants']) for j in jobs),'variant rows')
