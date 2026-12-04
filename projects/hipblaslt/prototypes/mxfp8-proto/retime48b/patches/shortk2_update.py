# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Install coordinator-frozen low-N specs; the remote copy verifies assembly hashes."""
import json,hashlib,shutil
from pathlib import Path
W=Path(__file__).resolve().parents[1];P=W/'specs/manifest.json';rs=json.loads(P.read_text())
updates={
'1_5120_1152':('d/m1152_n1_3.s',256,'45a5b58b'),'4_5120_1152':('d/m1152_n4_x4r.s',256,'cf34005f'),
'1_5120_1792':('d/m1792_n1_x5.s',256,'6c6ce0e6'),'4_5120_1792':('d/m1792_n4_3r.s',256,'9fd148e1'),
'1_1280_4096':('d/m4096_n1_3.s',512,'923c8aac'),'4_1280_4096':('d/m4096_n4_3.s',512,'b95d83b2'),
'1_2048_5120':('d/m5120_n1_x1.s',640,'b62089f4'),'4_2048_5120':('d/m5120_n4_3.s',640,'1be979a7'),
'1_1280_8192':('d/m8192_n1_3.s',1024,'923c8aac'),'4_1280_8192':('d/m8192_n4_3.s',1024,'b95d83b2'),
'32_1280_4096':('n32/m4096_p2d.s',256,'0f66b1fc'),'32_1280_8192':('n32/m8192_p2c.s',256,'9e03d292')}
fly={}
for m in (1152,1792):
 for n in (1,4):fly[f'{n}_5120_{m}']=['t16x16x512_w1x1_nb7_sk1_bd3_nt_sps','t16x16x512_w1x1_nb8_sk1_bd3_nt_sps']
for n in (1,4):fly[f'{n}_1280_4096']=['t16x16x128_w1x1_nb11_sk1_nt_sps']
fly.update({'1_2048_5120':['t16x32x128_w1x2_nb10_sk1_nt_sps'],'32_1280_4096':['t32x16x128_w1x1_nb11_sk1_nt_sps'],'32_1280_8192':['t32x32x128_w1x2_nb9_sk1_nt_sps']})
for r in rs:
 sh=r['shape']
 if sh in updates:
  asm,g,h=updates[sh];src='kernels/'+asm;dst='kernels/shortk2/'+asm
  if r['N'] in (1,4):rest=f'plc:{src}:{g}:0:relayout=2,block=64,p32=40/{g}'
  else:
   block,mt=(64,16) if r['M']==4096 else (128,32)
   rest=f"pc:{src}:256:0x40010001:block={block},sk={r['M']}/32/1280/{mt}/32/256/0"
  source_path=W.parent/'shortk2'/src;dest_path=W/dst;dest_path.parent.mkdir(parents=True,exist_ok=True)
  actual=hashlib.sha256(source_path.read_bytes()).hexdigest();assert actual.startswith(h),(src,actual,h)
  committed=json.loads((W/'specs/shortk2-commit-hashes.json').read_text());assert actual==committed['hashes'][src]
  shutil.copy2(source_path,dest_path)
  r.update(assembly_sha256=actual,source='shortk2',source_revision='1295c7ccf325d9b1a815136e204fb6782090e792',kernel=Path(asm).stem,source_assembly=src,assembly=dst,original_spec='frozen='+rest,ours_spec='ours='+rest.replace(src,dst),expected_hash_prefix=h,source_record='coordinator frozen specs 2026-12-03; committed SHA256SUMS verified')
 if sh in fly:
  candidates=list(dict.fromkeys(r.get('fly_extra_candidates',[])+['flydsl_bmm_mxfp8_mfma_'+c for c in fly[sh]]))
  r['fly_extra_candidates']=[c for c in candidates if c!=r['fly_best_config']]
(W/'specs/assembly-sha256.json').write_text(json.dumps({r['assembly']:r['assembly_sha256'] for r in rs},indent=2)+'\n')
P.write_text(json.dumps(rs,indent=2)+'\n');print('installed',len(updates),'frozen final specs')
