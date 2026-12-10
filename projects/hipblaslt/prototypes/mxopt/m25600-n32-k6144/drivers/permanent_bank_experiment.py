# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Verify a bounded native scale lease matches the scoped diagnostic byte-for-byte."""
from pathlib import Path
import sys,runpy
sys.path.insert(0,str(Path('checkout/projects/hipblaslt/tensilelite').resolve()))
from tensilelite.Components.Subtile import mxopt
from tensilelite.Components.Subtile.mxopt import preshuffle_to_registers as p,lds_ring as l
from tensilelite.Components.Subtile.Kernel import RegisterTileInfo
original_allocate=p.preshuffle_to_registers_mt128_allocate
original_emit=l.lds_ring_mt128_emit
def allocate(writer,state):
 original_allocate(writer,state)
 if not mxopt.enabled(writer.states.kernel,'load-spread'):return
 base=writer.vgprPool.checkOutAligned(4,4,tag='native paired scale banks',preventOverflow=False)
 emitter=state['emitter']
 state['scale_bank_lease']=base;state['scale_bank_saved']=(emitter.vgprTilesSA,emitter.vgprTilesSB)
 a=RegisterTileInfo(writer.vgprPool);a.append(base+3)
 b=RegisterTileInfo(writer.vgprPool);b.append(base)
 emitter.vgprTilesSA,emitter.vgprTilesSB=[a,a],[b,b]
 writer._permanentBankState=state
def finish(scheduler,writer,kernel):
 module=original_emit(scheduler,writer,kernel)
 if hasattr(writer,'_permanentBankState'):
  state=writer._permanentBankState;state['emitter'].vgprTilesSA,state['emitter'].vgprTilesSB=state['scale_bank_saved']
  writer.vgprPool.checkIn(state['scale_bank_lease']);del writer._permanentBankState
 return module
p.preshuffle_to_registers_mt128_allocate=allocate
l.lds_ring_mt128_emit=finish
sys.argv=['drivers/generate_chain.py','--output','generated-round2-bank-permanent','--record','evidence/round2-bank-permanent-records.json','--no-manifest']
runpy.run_path('drivers/generate_chain.py',run_name='__main__')
