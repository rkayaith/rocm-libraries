# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
from pathlib import Path
import copy,json,re,hashlib,difflib
w=Path(__file__).resolve().parents[1];r=json.loads((w/'specs/complete-manifest.json').read_text())[0];v=copy.deepcopy(next(v for v in r['variants'] if v['label']=='epilogue_overlap'));p=w/v['spec'].split(':')[1].removeprefix('/workspace/');s=p.read_text();a=s.index('/* PRELOOP start */');b=s.index('label_SkipPreloopGR:',a);sec=s[a:b]
base=re.sub(r's_waitcnt vmcnt\(\d+\)','s_waitcnt vmcnt(0)',sec)
controls={
 'frontier_delay': re.sub(r'(^s_waitcnt[^\n]*lgkmcnt\(0\)[^\n]*\n)',r'\1s_nop 31 // diagnostic frontier drain\n',base,flags=re.M),
 'mfma_delay15': re.sub(r'(^v_mfma[^\n]*\n)',r'\1s_nop 15 // diagnostic MFMA drain\n',base,flags=re.M),
 'mfma_delay31': re.sub(r'(^v_mfma[^\n]*\n)',r'\1s_nop 31 // diagnostic MFMA drain\n',base,flags=re.M),
 'lds_read_drain': re.sub(r'(^ds_read[^\n]*\n)',r'\1s_waitcnt lgkmcnt(0) // diagnostic LDS read drain\n',base,flags=re.M),
}
rr=copy.deepcopy(r);rr['id']='drain-controls';rr['path_rows']=[];rr['variants']=[]
for n,body in controls.items():
 t=s[:a]+body+s[b:];f=w/'kernels/drain-controls'/f'{n}.s';f.parent.mkdir(exist_ok=True);f.write_text(t);f.with_suffix('.diff').write_text(''.join(difflib.unified_diff(s.splitlines(True),t.splitlines(True),fromfile=str(p.relative_to(w)),tofile=str(f.relative_to(w)))))
 q=copy.deepcopy(v);q.update(label=n,spec=n+'='+v['spec'].split('=',1)[1].replace(str(p.relative_to(w)),str(f.relative_to(w))),sha256=hashlib.sha256(t.encode()).hexdigest(),audit_parent=str(p.relative_to(w)));rr['variants'].append(q)
(w/'specs/drain-controls.json').write_text(json.dumps([rr],indent=2)+'\n')
x=(w/'drivers/race_batch.py').read_text().replace("'race-forward'","'drain-forward'").replace("'race-reverse'","'drain-reverse'").replace("'race-random-load'","'drain-random-load'").replace('1000,10000','2000,20000');(w/'drivers/drain_batch.py').write_text(x)
