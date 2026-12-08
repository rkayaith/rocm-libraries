# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
from pathlib import Path
import subprocess as sp,json
W=Path(__file__).resolve().parents[1];P=W/'kernels/m5120';P.mkdir(exist_ok=True)
opts=dict(du='512',m='5120',k='2048',nb='4',la='3',pa='3')
steps=[('fast','specialized-prologue + preshuffle-to-registers + lds-ring + lds-read-prefetch + prologue-trim + lean-epilogue',{}),('kernarg','kernarg-preload-loads',dict(pa='0',pre='3')),('compact','AIHPBLAS-5999-compact-scales',dict(cs='1')),('scales','scale-preload',dict(sp='1')),('stores','output-store-hint',dict(st='plain')),('epilogue','epilogue-trim',dict(nops='0',a1='1',vacc='1')),('interleave','mfma-lds-interleave',dict(lgp='1')),('lookahead','prefetch-lookahead',dict(pre='1',la='2')),('activation','activation-lookahead',dict(lb='3',bo='pre')),('prefetch','cross-tile-lds-prefetch',dict(lrp='1'))]
for label,goal,o in steps:
 opts.update(o);sp.run(['python3',str(W/'drivers/fast.py'),str(W/'kernels/generated/m5120n32k2048/kernel.s'),str(P/f'{label}.s'),*[f'{k}={v}' for k,v in opts.items()]],check=True)
(W/'specs/steps-512.json').write_text(json.dumps([dict(label=a,goal=b,change=c) for a,b,c in steps],indent=2)+'\n')
