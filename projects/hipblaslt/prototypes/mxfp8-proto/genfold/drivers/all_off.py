# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""CPU-only original all-off identity checks."""
import json
from generate import W, build, sha
out=[]
for n,pilot in [(32,5),(128,7)]:
    expected={1:'5c0c2e1582d9f6995baafa10a59466abd8e57267a4805f86fb8cff594cb5fdba',0:'2344481d00d6de04d57e4e5cf652f6c07a47ab13412e944ecb509530fa6a055d'} if n==32 else {1:'81042caecd02ce2fc86685e8f0848ff23e0a952ca7959330b530fa095c99726f',0:'8c26870835de7d4ca8cb2e4fe517ca7940684c1f36422cbdaaa86358fbd45f2a'}
    c=json.loads((W/f'specs/genpilot{pilot}-config.json').read_text())
    for mode in (1,0):
        asm,k=build([],mode,{},c,n)
        digest=sha(asm.encode());assert digest==expected[mode],(n,mode,digest)
        (W/f'kernels/n{n}/all-off-plsin{mode}.s').write_text(asm)
        out.append(dict(N=n,plsin=mode,sha256=digest,match=True))
(W/'results/all-off-identity.json').write_text(json.dumps(out,indent=2)+'\n')
print('ALL_OFF_DONE')
