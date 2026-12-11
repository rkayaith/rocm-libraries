"""Measure retained native guards on the unchanged hand loop and epilogue."""
from pathlib import Path
import json,hashlib,copy
W=Path(__file__).resolve().parents[1];source=(W/'hand/512-pipeline_final_compact_old_schedule.s').read_text();at=source.index('s_waitcnt vmcnt(30)    // B(0)')
checks=''
for index,(register,value) in enumerate([('sgprSizeI',1152),('sgprSizeJ',512),('sgprSizeL',5120),('sgprSizeI',1152),('sgprSizeJ',512),('sgprSizeL',5120)]):
 checks+=f's_cmp_eq_u32 s[{register}], {value}\ns_cbranch_scc0 label_ProbeGuard{index}\nlabel_ProbeGuard{index}:\n'
loads='s_load_dwordx4 s[52:55], s[0:1], 120\ns_load_dwordx4 s[56:59], s[0:1], 136\ns_load_dword s96, s[0:1], 168\ns_waitcnt lgkmcnt(0)\n'
loads+=''.join(f's_or_b32 s96, s96, s{i}\n' for i in range(52,60))+'s_cmp_eq_u32 s96, 0\ns_cbranch_scc0 label_ProbeOptional\nlabel_ProbeOptional:\n'
def insert(s,block):
 # Scratch SGPRs are distinct from every live hand register. Same LDS/grid.
 s=s[:at]+block+s[at:];return s
variants={'optional-guard':insert(source,loads),'entry-checks':insert(source,checks),'retained-guards':insert(source,checks+loads)}
base=source;variants['sgpr-allocation']=base
s=insert(source,checks+loads);first=s.index('v_accvgpr_write acc0, 0');s=s[:first]+''.join(f'v_accvgpr_write acc{i}, 0 // duplicate native clear\n' for i in range(12))+s[first:];variants['retained-combined']=s
r=copy.deepcopy(json.loads((W/'specs/round2-sb.json').read_text())[0]);r['id']='round2-lastdiff';r['variants']=[q for q in r['variants'] if q['label'] in ['prod','mb-final','hand-pipeline_final_compact_old_schedule']]
for name,text in variants.items():
 p=W/'hand'/f'probe-{name}.s';p.write_text(text);label='probe-'+name
 r['variants'].append(dict(label=label,spec=f'{label}=pc:/workspace/hand/{p.name}:240:0x40010006:info0=1,block=256',sha256=hashlib.sha256(text.encode()).hexdigest()))
(W/'specs/round2-lastdiff.json').write_text(json.dumps([r],indent=2)+'\n')
