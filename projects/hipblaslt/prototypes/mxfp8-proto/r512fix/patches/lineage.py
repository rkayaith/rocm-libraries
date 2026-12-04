# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Verify report source aliases against accepted corrected chain instructions."""
from pathlib import Path
import json,hashlib,re,shutil,tempfile
import hazscan
from fix_bounds import bounds
W=Path('/workspace');R=Path('/prototypes/round7')
assert shutil.disk_usage('/').free>=100*2**30
scratch=W/'results/lineage-tmp';scratch.mkdir(exist_ok=True);tempfile.tempdir=str(scratch)
def isa(p):
    ins,_=hazscan.parse(hazscan.disassemble(p))
    # llvm-objdump annotates branch targets with source symbol names. The encoded
    # displacement and instruction sequence remain in the compared text.
    return [re.sub(r'\s*<[^>]+>','',x['text']) for x in ins]
rows=json.loads((W/'specs/chain.json').read_text());evidence=[]
for r in rows:
    name=Path(r['source']).name
    candidates=[R/'route512/kernels'/name.removeprefix('route512-'),R/'align512/kernels'/name.removeprefix('align512-')]
    target=isa(W/r['spec'].split(':')[1]);r['report_original_sha256']=[]
    for src in candidates:
        if not src.exists():continue
        s=src.read_text()
        if 't48-d2r3l' in src.name or src.name.startswith('r6-'):s,_=bounds(s,src)
        tmp=scratch/'bounded.s';tmp.write_text(s);fixed=scratch/'fixed.s';hazscan.fix(tmp,fixed)
        same=isa(fixed)==target;h=hashlib.sha256(src.read_bytes()).hexdigest()
        evidence.append(dict(tag=r['tag'],source=str(src),source_sha256=h,fixed_sha256=r['sha256'],identical_fixed_instruction_sequence=same))
        if same:r['report_original_sha256'].append(h)
        for p in scratch.iterdir():
            if p.is_dir():shutil.rmtree(p)
            else:p.unlink()
(W/'specs/chain.json').write_text(json.dumps(rows,indent=2)+'\n')
(W/'results/report-lineage.json').write_text(json.dumps(evidence,indent=2)+'\n')
print('REPORT_LINEAGE',len(evidence),'aliases',sum(e['identical_fixed_instruction_sequence'] for e in evidence),'verified',flush=True)
