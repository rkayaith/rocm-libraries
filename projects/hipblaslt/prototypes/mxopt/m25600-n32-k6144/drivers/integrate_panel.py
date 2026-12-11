# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Integrate the measured panel candidate into its three owning commits."""
from pathlib import Path
import subprocess as sp,sys
W=Path(__file__).resolve().parents[1];R=W/'checkout'
kind=sys.argv[1];assert kind in ['serial','base','serialmask']
P=R/'projects/hipblaslt/tensilelite/tensilelite/Components/Subtile/mxopt'
def git(*args):return sp.check_output(['git',*args],cwd=R,text=True).strip()
def fixup(subject,path):
 sha=git('log','-1','--format=%H','--grep=^'+subject,'0dc576dd..HEAD');assert sha
 sp.run(['git','add',str(path.relative_to(R))],cwd=R,check=True)
 sp.run(['git','commit','--fixup='+sha],cwd=R,check=True)
p=P/'common.py';s=p.read_text();assert 'def common_mt128_panel_wave(' not in s
body='''

def common_mt128_panel_wave(writer, module, destination):
    """Use scalar wave geometry for the exact four-wave native entry."""
    if variant(writer.states.kernel, 'specialized-prologue') != 'mt128':
        return False
'''
if kind.startswith('serial'):
 body+="    module.add(VReadfirstlaneB32(dst=sgpr(destination), src=vgpr('Serial')))\n    module.add(SLShiftRightB32(dst=sgpr(destination), src=sgpr(destination), shiftHex=6))\n"
else:
 s=s.replace('from rocisa.instruction import SAddU32,','from rocisa.instruction import SAndB32, SAddU32,',1)
 body+="    module.add(SLShiftRightB32(dst=sgpr(destination), src=sgpr('LocalWriteBaseAddrB'), shiftHex=10))\n    module.add(SAndB32(dst=sgpr(destination), src0=3, src1=sgpr(destination)))\n"
body+='    return True\n';p.write_text(s+body);fixup('mxopt common: share fixed-stage scheduling',p)
p=P/'aihpblas_5999_compact_scales.py';s=p.read_text()
a="    module.add(VLShiftRightB32(dst=vgpr(tmp), shiftHex=6, src=vgpr('Serial')))\n    module.add(SNop(1))\n    module.add(VReadfirstlaneB32(dst=sgpr(wave), src=vgpr(tmp)))"
b="    if not mxopt.common.common_mt128_panel_wave(writer, module, wave):\n"+'\n'.join('    '+line for line in a.splitlines());assert a in s;s=s.replace(a,b,1)
if kind=='serialmask':
 s=s.replace('from rocisa.container import mgpr, EXEC,','from rocisa.container import mgpr, EXEC, EXECLO, EXECHI,',1)
 a="    module.add(VAndB32(dst=vgpr(selector), src0=63, src1=vgpr('Serial')))\n    module.add(VCmpXGtU32(dst=EXEC(), src0=48, src1=vgpr(selector)))\n    module.add(SNop(0))"
 b="    if mxopt.variant(writer.states.kernel, 'specialized-prologue') == 'mt128':\n        module.add(SMovB32(dst=EXECLO(), src=-1))\n        module.add(SMovB32(dst=EXECHI(), src=65535))\n    else:\n"+'\n'.join('    '+line for line in a.splitlines());assert a in s;s=s.replace(a,b,1)
p.write_text(s);fixup('mxopt AIHPBLAS-5999-compact-scales:',p)
p=P/'scale_preload.py';s=p.read_text()
a="        scale_preload_module.add(VLShiftRightB32(dst=vgpr(scale_preload_v+1),shiftHex=6,src=vgpr('Serial')))\n        scale_preload_module.add(SNop(1))\n        scale_preload_module.add(VReadfirstlaneB32(dst=sgpr(scale_preload_s.idx),src=vgpr(scale_preload_v+1)))"
b="        if not mxopt.common.common_mt128_panel_wave(writer, scale_preload_module, scale_preload_s.idx):\n"+'\n'.join('    '+line for line in a.splitlines());assert a in s;s=s.replace(a,b,1)
p.write_text(s);fixup('mxopt scale-preload:',p)
print('PANEL_FIXUPS_READY',kind,git('rev-parse','HEAD'))
