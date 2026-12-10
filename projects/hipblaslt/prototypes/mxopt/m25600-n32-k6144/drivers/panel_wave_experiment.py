# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Change native panel geometry in Python IR, before assembly serialization."""
from pathlib import Path
import os,sys,runpy,inspect
sys.path.insert(0,str(Path('checkout/projects/hipblaslt/tensilelite').resolve()))
from tensilelite.Components.Subtile import mxopt
from tensilelite.Components.Subtile.mxopt import aihpblas_5999_compact_scales as a,scale_preload as b
from rocisa.instruction import SLShiftRightB32,SAndB32,SMovB32
from rocisa.container import EXECLO,EXECHI
kind=os.environ.get('CONV_PANEL_WAVE','serial')
mask=os.environ.get('CONV_PANEL_MASK')=='1'
for module,name,old,dst in [
 (a,'aihpblas_5999_compact_scales_mt128_panel',"    module.add(VLShiftRightB32(dst=vgpr(tmp), shiftHex=6, src=vgpr('Serial')))\n    module.add(SNop(1))\n    module.add(VReadfirstlaneB32(dst=sgpr(wave), src=vgpr(tmp)))",'wave'),
 (b,'scale_preload_mt128_panel',"        scale_preload_module.add(VLShiftRightB32(dst=vgpr(scale_preload_v+1),shiftHex=6,src=vgpr('Serial')))\n        scale_preload_module.add(SNop(1))\n        scale_preload_module.add(VReadfirstlaneB32(dst=sgpr(scale_preload_s.idx),src=vgpr(scale_preload_v+1)))",'scale_preload_s.idx')]:
 source=inspect.getsource(getattr(module,name));assert old in source
 indent=old[:len(old)-len(old.lstrip())];owner='module' if module is a else 'scale_preload_module'
 if kind=='serial':
  new=f"{owner}.add(VReadfirstlaneB32(dst=sgpr({dst}),src=vgpr('Serial')))\n{owner}.add(SLShiftRightB32(dst=sgpr({dst}),src=sgpr({dst}),shiftHex=6))"
 else:
  new=f"{owner}.add(SLShiftRightB32(dst=sgpr({dst}),src=sgpr('LocalWriteBaseAddrB'),shiftHex=10))\n{owner}.add(SAndB32(dst=sgpr({dst}),src0=3,src1=sgpr({dst})))"
 new='\n'.join(indent+'    '+line for line in new.splitlines())
 replacement=indent+"if mxopt.variant(writer.states.kernel,'specialized-prologue') == 'mt128':\n"+new+'\n'+indent+'else:\n'+'\n'.join('    '+line for line in old.splitlines())
 source=source.replace(old,replacement)
 if module is a and mask:
  oldmask="    module.add(VAndB32(dst=vgpr(selector), src0=63, src1=vgpr('Serial')))\n    module.add(VCmpXGtU32(dst=EXEC(), src0=48, src1=vgpr(selector)))\n    module.add(SNop(0))"
  assert oldmask in source
  newmask="    if mxopt.variant(writer.states.kernel,'specialized-prologue') == 'mt128':\n        module.add(SMovB32(dst=EXECLO(),src=-1))\n        module.add(SMovB32(dst=EXECHI(),src=65535))\n    else:\n"+'\n'.join('    '+line for line in oldmask.splitlines())
  source=source.replace(oldmask,newmask)
 namespace=dict(module.__dict__,SLShiftRightB32=SLShiftRightB32,SAndB32=SAndB32,SMovB32=SMovB32,EXECLO=EXECLO,EXECHI=EXECHI);exec(source,namespace);setattr(module,name,namespace[name])
kind+=('mask' if mask else '')
folder='generated-round2-panel-'+kind
sys.argv=['drivers/generate_chain.py','--output',folder,'--record','evidence/round2-panel-'+kind+'-records.json','--no-manifest']
runpy.run_path('drivers/generate_chain.py',run_name='__main__')
