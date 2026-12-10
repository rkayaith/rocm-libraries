# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
import json
from generate import W,build,sha
c=json.loads((W/'specs/genpilot6-config.json').read_text());expected={1:'5c0c2e1582d9f6995baafa10a59466abd8e57267a4805f86fb8cff594cb5fdba',0:'2344481d00d6de04d57e4e5cf652f6c07a47ab13412e944ecb509530fa6a055d'};out=[]
for mode in (1,0):
 asm,k=build([],mode,{'Mxfp8GenDescriptorM':8192},c,32);h=sha(asm.encode());assert h==expected[mode];out.append(dict(M=8192,N=32,K=1280,plsin=mode,sha256=h,match=True))
(W/'results/all-off8192.json').write_text(json.dumps(out,indent=2)+'\n');print('ALL_OFF8192_DONE')
