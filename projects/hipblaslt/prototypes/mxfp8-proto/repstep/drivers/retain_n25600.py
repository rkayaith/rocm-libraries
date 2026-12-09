from pathlib import Path
import json,copy,hashlib,shutil
W=Path(__file__).resolve().parents[1];S=W/'inputs/finalchk1';r=copy.deepcopy(next(r for r in json.loads((W/'finalchk1-manifest.json').read_text()) if r['M']==25600));r.update(id='repstep-retained-32_6144_25600',source_task='finalchk1',source_commit='b0fea2c2',orders=3,sustained_required=False)
desc={q['label']:q for q in next(r for r in json.loads((S/'results.json').read_text())['shapes'] if r['M']==25600)['rows']};labels={q['label'] for q in r['path_rows']};r['variants']=[v for v in r['variants'] if v['label'] in labels]
for q in r['path_rows']:
 l=q['label'];v=next(v for v in r['variants'] if v['label']==l);q['description']=desc[l]['description'];q['produced_by']=desc[l]['produced_by'];q['required_by']=desc[l].get('required_by')
 p=S/desc[l]['kernel_url'].split('/finalchk1/',1)[1];dst=W/'kernels'/(r['shape']+'-'+l+p.suffix);shutil.copy2(p,dst);q['kernel_path']=str(dst.relative_to(W))
 if l=='prod':v.pop('sha256',None)
 else:
  parts=v['spec'].split(':');parts[1]='/workspace/'+q['kernel_path'];v['spec']=':'.join(parts);v['sha256']=hashlib.sha256(dst.read_bytes()).hexdigest();v.pop('not_remeasured',None)
 if l=='n25600_ring3':
  q['description']='lds-ring: three full operand/scale stages, two tiles ahead; the later fourth activation stage requires the intervening preshuffle-to-registers transition'
  q['required_by']='preshuffle-to-registers: full LDS weight tiles require 49152 bytes per stage; four such stages need 196608 bytes and fail launch. Moving weights to registers frees their 32768 bytes per stage, allowing the later four 16384-byte activation/scale stages.'
 if l=='dtv_ring4':q['description']='lds-ring: four 16384-byte activation/scale stages after weights have moved to registers; two-tile weight lookahead retained'
v=copy.deepcopy(next(v for v in r['variants'] if v['label']==r['final']));v['label']='old_final';v['spec']=v['spec'].replace(r['final']+'=','old_final=',1);r['variants'].append(v)
r['fold_decision']='retained split: first folded four-full-stage kernel assembled and passed static hazards, but could not launch because 196608 bytes exceeds the MI355X per-workgroup LDS limit; the intervening direct-register weights transition is required'
(W/'specs/manifest-n25600.json').write_text(json.dumps([r],indent=2)+'\n');print('N25600_RETAINED',len(r['variants']))
