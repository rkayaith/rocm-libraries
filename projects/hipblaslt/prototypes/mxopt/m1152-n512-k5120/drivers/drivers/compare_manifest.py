"""Create an exact-source comparison from a generated evidence directory."""
from pathlib import Path
import json,sys
W=Path(__file__).resolve().parents[1];tag=sys.argv[1];directory=sys.argv[2]
r=dict(shape='512_5120_1152',M=1152,N=512,K=5120,slots=49,sustained_required=False,id=tag,variants=[dict(label='prod',spec='prod=plain:prod:0:0')])
for q in json.loads((W/directory/'generated-chain.json').read_text()):
 assert q['valid'] and q['error']==0,q
 label=tag+('-'+q['name'] if q['name']!='copy' else '')+('_off' if q['requested_plsin']==0 else '')
 r['variants'].append(dict(label=label,spec=f"{label}=pc:/workspace/{q['kernel']}:240:0x40010006:info0=1,block=256",sha256=q['sha256']))
h=json.loads((W/'specs/round2-sb.json').read_text())[0]
r['variants'] += [q for q in h['variants'] if q['label'] in ['mb-final','hand-pipeline_final_compact_old_schedule']]
(W/'specs'/f'{tag}.json').write_text(json.dumps([r],indent=2)+'\n')
