# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Emit existing chiplet_transform with the separately recorded constant-divisor overlay."""
from pathlib import Path
import sys,json,hashlib
W=Path('/workspace');sys.path.insert(0,'/opt/rocm/share/hipblaslt/tensilelite');sys.path.insert(0,str(W/'generator/projects/hipblaslt/tensilelite'))
from rocisa import rocIsa
ti=rocIsa.getInstance();ti.init((9,5,0),"/opt/rocm/llvm/bin/clang",False);ti.setKernel((9,5,0),64)
from tensilelite.Components.WorkGroupMappingAlgos import chiplet_transform
class Pool:
 def __init__(self,start):self.next=start
 def checkOut(self,n,**kw):r=self.next;self.next+=n;return r
 def checkOutAligned(self,n,a,**kw):return self.checkOut(n)
 def checkIn(self,r):pass
class Writer:
 sgprPool=Pool(88);vgprPool=Pool(100)
w=Writer();module=chiplet_transform(w,{'WavefrontSize':64},94,96,97)
# Numeric operands intentionally match this fixed mapping entry's free registers.
s='s_mov_b32 s94, s13 // native remap input\ns_mov_b32 s96, 128 // MT0 tiles\ns_mov_b32 s97, 2 // MT1 tiles\n'+str(module)
p=W/'kernels/native-xcc.s.inc';p.write_text(s)
(W/'results/native-xcc.json').write_text(json.dumps(dict(component='chiplet_transform',generator_commit='0dc576dd7fc',source_sha256=hashlib.sha256((W/'generator/projects/hipblaslt/tensilelite/tensilelite/Components/WorkGroupMappingAlgos.py').read_bytes()).hexdigest(),fragment_sha256=hashlib.sha256(p.read_bytes()).hexdigest(),formula='32*(w%8)+w//8',all_256_equal=all(32*(w%8)+w//8==(w%8)*(256//8)+w//8 for w in range(256))),indent=2)+'\n')
print('NATIVE_XCC_EMITTED')
