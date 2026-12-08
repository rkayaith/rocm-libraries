# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Port FlyDSL's all-token reuse across each pair of weight subtiles.

Keep native MFMA operands and accumulator layout. Reorder the 32 MFMAs per tile to W-pairs across all four token subtiles. Issue upper-token LDS reads before upper-weight reads; wait8 proves lower-weight/all-token readiness. Keep the inherited full read-ownership drain/reuse barrier and data-availability barrier. Lower-weight registers may be overwritten after the first16 MFMAs. Delay next lower-token LDS reads until all32 current MFMAs finish. This tests reuse order separately from native operand transposition.
"""
from pathlib import Path
import json,re,hashlib,difflib,subprocess as sp
w=Path(__file__).resolve().parents[1];p=w/'kernels/output-permlane-pipeline-fixed.s';t=p.read_text();a=t.index('label_LoopBeginL:');b=t.index('label_SkipMainloop:')
def patch(m):
 q=m[0];lines=q.splitlines(True);indices=[i for i,l in enumerate(lines) if l.startswith('v_mfma_scale')];assert len(indices)==32
 mf=[lines[i] for i in indices];mf.sort(key=lambda l:(int(re.search(r'MFMA C\[(\d+),(\d+)\]',l)[1])//2,int(re.search(r'MFMA C\[(\d+),(\d+)\]',l)[2]),int(re.search(r'MFMA C\[(\d+),(\d+)\]',l)[1])%2))
 for i,l in zip(indices,mf):lines[i]=l
 q=''.join(lines);first=q.index('ds_read_b128');end=q.index('s_setprio 1',first);loads=q[first:end].splitlines(True);assert len(loads)==12
 q=q[:first]+''.join([l for l in loads if 'SubtileB' in l]+[l for l in loads if 'SubtileA' in l])+q[end:]
 q=q.replace('lgkmcnt(14)','lgkmcnt(8)').replace('lgkmcnt(12)','lgkmcnt(8)')
 ls=q.splitlines(True);delayed=[l for l in ls if l.startswith('ds_read_b128') and any('v['+str(v)+':' in l for v in [84,88,92,96])];assert len(delayed)==4
 ls=[l for l in ls if l not in delayed];i=max(i for i,l in enumerate(ls) if l.startswith('v_mfma_scale'))+1;ls[i:i]=delayed
 return ''.join(ls)
s=t[:a]+re.sub(r'/\* MAINLOOP_C[01] start \*/.*?/\* MAINLOOP_C[01] end \*/',patch,t[a:b],flags=re.S)+t[b:];name='token-reuse-order';src=w/'kernels'/f'{name}.s';dst=w/'kernels'/f'{name}-fixed.s';src.write_text(s);src.with_suffix('.diff').write_text(''.join(difflib.unified_diff(t.splitlines(True),s.splitlines(True),fromfile=str(p.relative_to(w)),tofile=str(src.relative_to(w)))))
(w/'specs'/f'{name}-lineage.json').write_text(json.dumps(dict(parent=str(p.relative_to(w)),parent_sha256=hashlib.sha256(p.read_bytes()).hexdigest(),output=str(src.relative_to(w)),output_sha256=hashlib.sha256(src.read_bytes()).hexdigest(),description=__doc__),indent=2)+'\n')
sp.run(['python','patches/hazscan.py','fix',str(src),str(dst)],check=True);sp.run(['python','patches/hazscan.py','scan',str(dst),'--json',f'specs/{name}-hazards.json'],check=True);sp.run(['clang','-x','assembler','-target','amdgcn-amd-amdhsa','-mcpu=gfx950','-mcode-object-version=4','-c',str(dst),'-o',f'results/build/{name}.o'],check=True);dst.with_suffix('.diff').write_text(''.join(difflib.unified_diff(src.read_text().splitlines(True),dst.read_text().splitlines(True),fromfile=str(src.relative_to(w)),tofile=str(dst.relative_to(w)))))
r=json.loads((w/'specs/output-permlane-manifest.json').read_text())[0];r['id']='s4trace-token-reuse-order';r['variants']=[v for v in r['variants'] if v['label'] in ['prod','static_a_ring_phase','output_permlane_pipeline','four_final']];r['variants'].insert(-1,dict(label='token_reuse_order',spec=f'token_reuse_order=plain:/workspace/kernels/{dst.name}:3200:8196:block=512,info0=0,nosk=1',sha256=hashlib.sha256(dst.read_bytes()).hexdigest()));r['path_rows']=[dict(label=v['label'],description='hipBLASLt default (`hipb_mm`)' if v['label']=='prod' else v['label'].replace('_',' '),produced_by='generated (TensileLite)' if v['label']=='prod' else 'hand-patched assembly') for v in r['variants']];(w/'specs/token-reuse-order-manifest.json').write_text(json.dumps([r],indent=2)+'\n');print('TOKEN_REUSE_ORDER_PREPARED')
