# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Select requested validated finals; preserve exact launch and source provenance."""
import json,statistics as st,subprocess as sp
from pathlib import Path
R=Path(__file__).resolve().parents[2];W=R/'retime48b';rows=json.loads((R/'retime48/specs/manifest.json').read_text()); old={x['shape']:x for x in json.loads((R/'retime48/results/summary.json').read_text())}
updates={}
def add(sh,src,tag,name,rev):updates[sh]=(src,tag,name,rev)
for f in sorted((R/'bigload/results').glob('x1-*.json')):
 sh=f.stem[3:]
 if sh in ['8192_5120_1152','16384_5120_1152']:continue
 add(sh,'bigload',f.stem,'base' if sh=='8192_5120_1792' else 'new','d898e85f63')
add('8192_1280_8192','bigload','chain1','b3','d898e85f63')
for sh,tag,n in [('8192_6144_25600','p8-1','dp'),('16384_6144_25600','p16-1','dp'),('8192_2048_5120','w4-1','x256'),('16384_2048_5120','o5-1','st')]:add(sh,'xcdbal',tag,n,'df1d19b239')
for sh,tag,n in [('2048_5120_1152','Cn2048','w1fc'),('512_2048_5120','FA-fwd','ax4'),('512_1280_8192','FB-fwd','bx6'),('128_6144_25600','FE-fwd','e3'),('512_5120_1152','J5-fwd','w5c'),('512_5120_1792','JM-fwd','h2c'),('16384_5120_1152','K16b','p16s')]:add(sh,'widerow',tag,n,'72efc2640f2')
for sh,tag,n in [('128_2048_5120','D128','i1'),('2048_5120_1792','D2048g','r2g')]:add(sh,'midgap',tag,n,'5d1363b848e')
for sh,n in [('32_2048_5120','xlds'),('4_2048_5120','repi'),('4_1280_8192','repi')]:add(sh,'shortk','fin1-'+sh,n,'c682042dd0f')
for r in rows:
 sh=r['shape'];r['old_delta']=old[sh]['delta'];r['retime48_ours']=old[sh]['ours'];r['retime48_source']=old[sh]['kernel_source'];r['retime48_hash']=old[sh]['assembly_sha256'];r['old_run_files']=[f'retime48/results/r{i}-{sh}.json' for i in (1,2,3)]
 if sh not in updates:continue
 src,tag,n,rev=updates[sh];h=json.loads((R/src/'results'/f'{tag}.json').read_text());a=h['argv'];v=next(a[i+1] for i,x in enumerate(a[:-1]) if x=='--v' and a[i+1].startswith(n+'=')); fields=v.split('=',1)[1].split(':');asm=fields[1];dst=f'kernels/{src}/{Path(asm).name}';fields[1]=dst
 configs={}
 for label,t in h['timing'].items():
  ck=h['check'].get(label)
  if isinstance(ck,dict) and ck.get('kernel_name'):configs.setdefault(ck['kernel_name'],[]).append(t['median_us'])
 rev=sp.check_output(['git','-C',str(R/'widerow/rocm-libraries'),'rev-parse',rev],text=True).strip()
 r.update(source=src,source_revision=rev,kernel=n,original_spec=v,ours_spec='ours='+':'.join(fields),source_assembly=asm,assembly=dst,source_record=f'{src}/results/{tag}.json',fly_best_config=min(configs,key=lambda k:st.median(configs[k])) if configs else r['fly_best_config'])
(W/'specs/manifest.json').write_text(json.dumps(rows,indent=2)+'\n')
print('prepared',len(rows),'shapes;',len(updates),'updated finals')
