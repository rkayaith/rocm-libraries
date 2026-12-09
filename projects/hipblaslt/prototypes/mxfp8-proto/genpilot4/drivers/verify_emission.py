# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
from generate import *
rows=json.loads((W/'results/generation.json').read_text());verified=[]
for q in rows:
 a,k=build(q['flags'],q['plsin'],q['updates']);sha=hashlib.sha256(a.encode()).hexdigest();assert sha==q['source_sha256'],(q['label'],q['plsin'],sha,q['source_sha256']);verified.append(dict(label=q['label'],plsin=q['plsin'],source_sha256=sha))
(W/'results/emission-verification.json').write_text(json.dumps(verified,indent=2)+'\n');print('EMISSION_VERIFIED',len(verified))
