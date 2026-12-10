# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
from pathlib import Path
import sys,json,hashlib,subprocess
w=Path(__file__).resolve().parents[1];root=w/'checkout';tag=sys.argv[1]
git=lambda *a:subprocess.check_output(['git','-C',str(root),*a],text=True)
files=git('ls-files','projects/hipblaslt/tensilelite/tensilelite').splitlines()
r=dict(head=git('rev-parse','HEAD').strip(),status=git('status','--porcelain','--untracked-files=no','--','projects/hipblaslt/tensilelite/tensilelite'),files={n:hashlib.sha256((root/n).read_bytes()).hexdigest() for n in files if (root/n).is_file()})
(w/'evidence'/f'{tag}-source.json').write_text(json.dumps(r,indent=2)+'\n');(w/'evidence'/f'{tag}-source.diff').write_text(git('diff','HEAD','--','projects/hipblaslt/tensilelite/tensilelite'))
