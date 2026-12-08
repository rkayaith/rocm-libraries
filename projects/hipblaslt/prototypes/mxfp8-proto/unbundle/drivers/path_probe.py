# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Numeric sentinels verify that intermediates execute their intended bodies."""
from pathlib import Path
import subprocess as sp,json,re,time,shutil
W=Path(__file__).resolve().parents[1];C='rkayaith-aiter-custom-hipblaslt-image-proto-fullci-unbundle';B=Path('/sys/bus/pci/devices/0000:f5:00.0');out=[]
for name in ['manifest.json','smaller-manifest.json']:
 for r in json.loads((W/'drivers'/name).read_text()):
  label='raw_rolled_generic' if name=='manifest.json' else 'fixed_schedule_generic'
  v=next((v for v in r['variants'] if v['label']==label),None)
  if not v:continue
  p=W/v['spec'].split(':')[1].removeprefix('/workspace/');s=p.read_text();a=s.index('label_UNB_FixedSchedule:' if name=='manifest.json' else 'label_UNB_M32Fixed:');z,n=re.subn(r'(v_accvgpr_write acc\d+, )0\b',r'\g<1>4.0 // numeric sentinel for intended path',s[a:]);assert n>0
  dst=W/'kernels'/f'{r["shape"]}-path-sentinel.s';dst.write_text(s[:a]+z)
  spec=v['spec'].replace('/workspace/'+str(p.relative_to(W)),'/workspace/'+str(dst.relative_to(W)))
  while True:
   assert shutil.disk_usage('/').free>50*2**30
   d=json.loads(sp.check_output(['amd-smi','process','-g','7','--json']));pp=[q['process_info'] for g in d for q in g.get('process_list',[]) if isinstance(q.get('process_info'),dict)]
   if int((B/'gpu_busy_percent').read_text())==0 and int((B/'mem_info_vram_used').read_text())<400000000 and all(q['memory_usage']['vram_mem']['value']==0 for q in pp):break
   time.sleep(5)
  env=dict(ASMLAB_T=r['N'],ASMLAB_H1=r['K'],ASMLAB_H2=r['M'],RT_XROT=1,RT_SLOTS=4,RT_BUS='f5',RT_REPEAT=1,RT_STRESS=1)
  capture='results/cap/hipbmm-'+r['shape']
  if not (W/capture/'roles.json').exists():
   cmd=['docker','exec']+sum((['-e',k+'='+str(v)] for k,v in env.items()),[])+[C,'bash','-c','source patches/env.sh; exec "$@"','capture','bash','patches/capture.sh',capture,'hipbmm']
   with (W/'results'/('path-capture-'+r['shape']+'.log')).open('w') as f:assert sp.call(cmd,stdout=f,stderr=sp.STDOUT)==0
  path=f'results/path-sentinel-{r["shape"]}.json'
  cmd=['docker','exec']+sum((['-e',k+'='+str(v)] for k,v in env.items()),[])+[C,'bash','-c','source patches/env.sh; exec "$@"','path','python','patches/rt.py','check','results/cap/hipbmm-'+r['shape'],'--out',path,'--v',spec]
  with (W/path.replace('.json','.log')).open('w') as f:ret=sp.call(cmd,stdout=f,stderr=sp.STDOUT)
  assert (W/path).exists(),ret;d=json.loads((W/path).read_text());entered=not d['check'][label]['ok'];out.append(dict(shape=r['shape'],label=label,modified_acc_initializers=n,intended_body_entered=entered,check=d['check'][label],diagnostic_file=path));print(r['shape'],label,'ENTERED' if entered else 'FALLBACK',flush=True)
(W/'evidence/intended-path-checks.json').write_text(json.dumps(out,indent=2)+'\n');assert all(q['intended_body_entered'] for q in out)
