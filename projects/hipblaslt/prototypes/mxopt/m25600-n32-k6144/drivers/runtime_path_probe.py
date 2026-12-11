# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Deliberately invalid native output if the specialized flag is selected; never timed."""
from pathlib import Path
import sys,runpy
sys.path.insert(0,str(Path('checkout/projects/hipblaslt/tensilelite').resolve()))
from tensilelite.Components.Subtile import mxopt
from tensilelite.Components.Subtile.mxopt import whole_line_output_store as store
from rocisa.code import Label
from rocisa.container import vgpr,sgpr,MUBUFModifiers
from rocisa.instruction import SCmpEQU32,SCBranchSCC0,SMovB32,SMulI32,SAddU32,SAddCU32,VMovB32,BufferStoreB32,SEndpgm
original=store.whole_line_output_store_mt128_direct
def probe(writer,kernel,module,scheduler,state):
 if mxopt.variant(kernel,'specialized-prologue')=='mt128':
  skip=Label(writer.labels.getNameInc('ProbeNotSelected'),'')
  module.add(SCmpEQU32(src0=sgpr('MxoptSpecializedEntry'),src1=1))
  module.add(SCBranchSCC0(labelName=skip.getLabelName()))
  with writer.allocTmpSgpr(6,alignment=4,tag='runtime probe SRD') as lease:
   s=lease.idx
   module.add(SMulI32(dst=sgpr(s+4),src0=sgpr('WorkGroup0'),src1=256))
   module.add(SAddU32(dst=sgpr(s),src0=sgpr('AddressD'),src1=sgpr(s+4)))
   module.add(SAddCU32(dst=sgpr(s+1),src0=sgpr('AddressD+1'),src1=0))
   module.add(SMovB32(dst=sgpr(s+2),src=32*25600*2))
   module.add(SMovB32(dst=sgpr(s+3),src='Srd127_96'))
   module.add(VMovB32(dst=vgpr(0),src=0x7fc17fc1))
   module.add(VMovB32(dst=vgpr(1),src=0))
   module.add(BufferStoreB32(src=vgpr(0),vaddr=vgpr(1),saddr=sgpr(s,4),soffset=0,mubuf=MUBUFModifiers(offen=True)))
   module.add(SEndpgm())
  module.add(skip)
 return original(writer,kernel,module,scheduler,state)
store.whole_line_output_store_mt128_direct=probe
sys.argv=['drivers/generate_chain.py','--output','generated-round2-pathprobe','--record','evidence/round2-pathprobe-records.json','--no-manifest']
runpy.run_path('drivers/generate_chain.py',run_name='__main__')
