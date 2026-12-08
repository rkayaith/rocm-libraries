# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
from pathlib import Path
import json,urllib.request,concurrent.futures,re
W=Path(__file__).resolve().parents[1];data=json.loads((W/'results.json').read_text());urls={r['kernel_url'] for s in data['shapes'] for r in s['rows']};urls.update(re.findall(r'\]\((https://[^)]+)\)',(W/'RESULTS.md').read_text()));records=[]
cached={r['url']:r for r in json.loads((W/'results/source-link-check.json').read_text()) if r.get('pass_')} if (W/'results/source-link-check.json').exists() else {}
def check(url):
    if url in cached:return cached[url]
    for attempt in range(2):
        try:
            with urllib.request.urlopen(urllib.request.Request(url,method='HEAD'),timeout=30) as response:
                return dict(url=url,status=response.status,pass_=response.status==200)
        except Exception as exc:
            error=str(exc)
    return dict(url=url,pass_=False,error=error)
with concurrent.futures.ThreadPoolExecutor(max_workers=4) as pool:
    records=list(pool.map(check,sorted(urls)))
(W/'results/link-check.json').write_text(json.dumps(records,indent=2)+'\n');assert all(r['pass_'] for r in records),[r for r in records if not r['pass_']];print('LINKS_PASS',len(records))
