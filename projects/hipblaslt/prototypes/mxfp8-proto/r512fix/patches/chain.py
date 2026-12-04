# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Prepare the report's complete chain B using fixed bounds and gfx950 hazard padding."""
from pathlib import Path
import json,hashlib,shutil
import hazscan
W=Path(__file__).resolve().parents[1]
assert shutil.disk_usage('/').free>=100*2**30,'disk gate'
rows=json.loads((W/'specs/manifest.json').read_text());fixed={r['original_spec']:r for r in json.loads((W/'specs/fixed.json').read_text())}
keys=[('route_t48_fix','chain-base',17.84),('route_t48_dtv','preshuffle-to-registers',16.38),('r512_t48_dl_0x40010006','lean-epilogue',15.65),('r512_t48_dl_0x80006','xcd-grouping',14.49),('r512_t48_d2r3l_0x80006','lds-ring',14.41),('r512_r6_early_0x80006','prologue-trim',13.88),('r512_r6_ew_0x80006','wide-output-store',13.72),('r512_r6_ewb_0x80006','decoupled-weight-waits',13.64),('r512_r6_ewbs_0x80006','loop-trim',13.62),('r512_r6_sp_0x80006','specialized-prologue',None),('r512_r6_spp_0x80006','direct-epilogue-entry',12.71),('r512_r6_sps_0x80006','scale-preload',12.13),('align_r6_asr','aligned-scale-reads-generated',12.019),('n512c_c1_lrp','lds-read-prefetch',11.42),('n512c_c2_pla','prefetch-lookahead',10.54),('n512c_c3_cio','copy-issue-order',10.46),('n512c_c4_epo','epilogue-trim',10.37),('n512c_c5_nt','output-store-hint',10.31),('align_c6_asr','aligned-scale-reads',10.19)]
chain=[]
for i,(tag,name,old) in enumerate(keys):
 r=next(r for r in rows if r['tag']==tag);r=dict(fixed.get(r['spec'],r));fields=r['spec'].split(':');src=W/fields[1];assert hashlib.sha256(src.read_bytes()).hexdigest()==r['sha256'],tag;dst=W/f'kernels/chain/c{i:02d}.s';dst.parent.mkdir(parents=True,exist_ok=True)
 hz=hazscan.fix(src,dst);scan=hazscan.scan(dst);assert scan['sites']==0 and scan['pk_f32_invalid_opsel']==0,scan
 if i==0:fields[0]=fields[0].split('=',1)[0]+'=plain'
 fields[0]=f'c{i:02d}='+fields[0].split('=',1)[1];fields[1]=str(dst.relative_to(W));r.update(tag=f'c{i:02d}',spec=':'.join(fields),name=name,old_report_us=old,sha256=hashlib.sha256(dst.read_bytes()).hexdigest(),hazard_fix=hz,hazard_scan=dict(sites=scan['sites'],counts=scan['counts']))
 chain.append(r);print('CHAIN',r['tag'],name,hz['fixed_sites'],flush=True)
(W/'specs/chain.json').write_text(json.dumps(chain,indent=2)+'\n')
