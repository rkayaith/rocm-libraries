from pathlib import Path
import json,subprocess,sys
W=Path(__file__).resolve().parents[1]
rows=json.loads((W/'evidence/generated-chain.json').read_text());results=[]
for row in rows:
 source=W/row['kernel'];target=W/'evidence'/f'{source.stem}-hazards.json'
 p=subprocess.run([sys.executable,str(W/'drivers/hazscan.py'),'scan',str(source),'--json',str(target)],capture_output=True,text=True)
 results.append(dict(source=row['kernel'],returncode=p.returncode,scan=str(target.relative_to(W)) if target.exists() else None,stderr=p.stderr[-4000:]))
 print(source.stem,p.returncode,flush=True)
(W/'evidence/hazard-checks.json').write_text(json.dumps(results,indent=2)+'\n')
