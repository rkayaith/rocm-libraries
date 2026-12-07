# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Run the unchanged casefix batch with task-owned paths and container identity."""
from pathlib import Path
import hashlib,json,subprocess
subprocess.run(["docker","exec","rkayaith-aiter-custom-hipblaslt-image-proto-fullci-chainset","bash","-c","source patches/env.sh; python drivers/preflight.py"],check=True)
W=Path(__file__).resolve().parents[1]
p=W.parent/'casefix/patches/batch.py';src=p.read_text()
src=src.replace("W=Path(__file__).resolve().parents[1];os.chdir(W)","W=Path(__file__).resolve().parents[1];os.chdir(W)")
src=src.replace("C='rkayaith-aiter-custom-hipblaslt-image-proto-fullci-casefix'","C='rkayaith-aiter-custom-hipblaslt-image-proto-fullci-chainset'")
(W/'specs/batch-adapter.json').write_text(json.dumps(dict(source=str(p),sha256=hashlib.sha256(p.read_bytes()).hexdigest(),changes=['container identity only; __file__ points to task driver']),indent=2)+'\n')
exec(compile(src,str(p),'exec'),dict(__file__=str(Path(__file__).resolve()),__name__='__main__'))
