# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
from pathlib import Path
import sys,json,hashlib,difflib
sys.path.insert(0,'patches');import hazscan
w=Path('/workspace');sha=lambda p:hashlib.sha256(p.read_bytes()).hexdigest();rows=json.loads((w/'specs/manifest.json').read_text());r=rows[0];vs=[v for v in r['variants'] if v['label'] in ['prod','four_final','k_loop_unroll4']]
new=[('eight_vgpr','kernels/vgpr-accum-fixed.s',512,3200,None),('four_full_unroll','kernels/four-full-unroll-fixed.s',256,3200,None),('two_wg_base','kernels/residency/generated/half-pgr1-reg-onebuf-fixed.s',256,12800,'25600/8192/6144/128/128/256/0'),('two_wg_residency','kernels/residency/generated/half-pgr1-reg-onebuf-alpha.s',256,12800,'25600/8192/6144/128/128/256/0')]
lin=[]
for label,path,block,grid,sk in new:
 p=w/path;scan=hazscan.scan(p);scan['vmcnt_ordering_hits']=hazscan.vmscan(p);assert not scan['sites'] and not scan['vmcnt_ordering_hits'],(p,scan)
 spec=f'{label}=plain:/workspace/{path}:{grid}:8196:block={block},info0=0,nosk=1'+(f',sk={sk}' if sk else '')
 vs.append(dict(label=label,spec=spec,sha256=sha(p)))
 parent={'eight_vgpr':'kernels/k-loop-unroll4.s','four_full_unroll':'kernels/four-wave-final.s','two_wg_base':'kernels/residency/generated/half-pgr1-reg-onebuf.s','two_wg_residency':'kernels/residency/generated/half-pgr1-reg-onebuf-fixed.s'}[label];par=w/parent;df=p.with_suffix('.parent.diff');df.write_text(''.join(difflib.unified_diff(par.read_text().splitlines(True),p.read_text().splitlines(True),fromfile=parent,tofile=path)));lin.append(dict(label=label,parent=parent,parent_sha256=sha(par),output=path,output_sha256=sha(p),diff=str(df.relative_to(w)),hazard_scan=scan))
r.update(id='s4eight-followup',variants=vs,path_rows=[dict(label=l,description=d,produced_by='generated (TensileLite)' if l=='prod' else 'hand-patched assembly') for l,d in [('prod','hipBLASLt default (`hipb_mm`)'),('four_final','Chain base: inherited four-wave final'),('four_full_unroll','Full K-loop unroll')]],final='four_full_unroll');(w/'specs/followup-manifest.json').write_text(json.dumps([r],indent=2)+'\n');(w/'specs/followup-lineage.json').write_text(json.dumps(lin,indent=2)+'\n');print('FOLLOWUP_PREPARED')
