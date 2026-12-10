# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Optional hand-cost counterfactual for the native complete-tile terminal."""
from pathlib import Path
import sys,json,hashlib
sys.path.insert(0,str(Path(__file__).resolve().parent))
from hand_cost_ir import W,decode,text_bytes
from paths import inspect
from rocisa.code import Module
from rocisa.instruction import (SWaitCnt,SBarrier,SNop,VAndB32,VMulU32U24,VLShiftRightB32,
 VLShiftLeftAddU32,VBfeU32,VAddU32,VAccvgprReadB32,VCvtPkF32toBF16,DSStoreB64,DSLoadB128,
 VMulLOU32,VLShiftLeftB32,SMulI32,SAddU32,SAddCU32,SMovB32,BufferStoreB128,SEndpgm)
from rocisa.container import sgpr,vgpr,accvgpr,DSModifiers,MUBUFModifiers

def terminal():
 m=Module('hand native complete tile terminal')
 m.add(VAndB32(dst=vgpr(90),src0=15,src1=vgpr('Serial')))
 m.add(VMulU32U24(dst=vgpr(93),src0=272,src1=vgpr(90)))
 m.add(VLShiftRightB32(dst=vgpr(92),shiftHex=6,src=vgpr('Serial')))
 m.add(VLShiftLeftAddU32(dst=vgpr(93),src0=vgpr(92),shiftHex=6,src1=vgpr(93)))
 m.add(VBfeU32(dst=vgpr(91),src0=vgpr('Serial'),src1=4,src2=2))
 m.add(VLShiftLeftAddU32(dst=vgpr(93),src0=vgpr(91),shiftHex=3,src1=vgpr(93)))
 m.add(VAddU32(dst=vgpr(93),src0=73728,src1=vgpr(93)))
 m.add(SNop(1))
 for i in range(16):m.add(VAccvgprReadB32(dst=vgpr(20+i),src=accvgpr(i)))
 for i in range(8):m.add(VCvtPkF32toBF16(dst=vgpr(40+i),src0=vgpr(20+i*2),src1=vgpr(21+i*2)))
 for i,offset in enumerate([0,32,4352,4384]):m.add(DSStoreB64(dstAddr=vgpr(93),src=vgpr(40+i*2,2),ds=DSModifiers(offset=offset)))
 m.add(SWaitCnt(dscnt=0));m.add(SBarrier())
 m.add(VLShiftRightB32(dst=vgpr(94),shiftHex=4,src=vgpr('Serial')))
 m.add(VAndB32(dst=vgpr(95),src0=15,src1=vgpr('Serial')))
 m.add(VMulU32U24(dst=vgpr(20),src0=272,src1=vgpr(94)))
 m.add(VLShiftLeftAddU32(dst=vgpr(20),src0=vgpr(95),shiftHex=4,src1=vgpr(20)))
 m.add(VAddU32(dst=vgpr(20),src0=73728,src1=vgpr(20)))
 for half in range(2):m.add(DSLoadB128(dst=vgpr(24+half*4,4),src=vgpr(20),ds=DSModifiers(offset=half*4352)))
 m.add(VMulLOU32(dst=vgpr(21),src0=vgpr(94),src1=sgpr('StrideD1J')))
 m.add(VLShiftLeftB32(dst=vgpr(21),shiftHex=1,src=vgpr(21)))
 m.add(VLShiftLeftAddU32(dst=vgpr(21),src0=vgpr(95),shiftHex=4,src1=vgpr(21)))
 m.add(SMulI32(dst=sgpr(89),src0=sgpr('WorkGroup0'),src1=256))
 m.add(SAddU32(dst=sgpr(92),src0=sgpr('AddressD'),src1=sgpr(89)))
 m.add(SAddCU32(dst=sgpr(93),src0=sgpr('AddressD+1'),src1=0))
 m.add(SMovB32(dst=sgpr(94),src=1638400));m.add(SMovB32(dst=sgpr(95),src='Srd127_96'))
 m.add(SMovB32(dst=sgpr(89),src=819200));m.add(SWaitCnt(dscnt=0))
 for half in range(2):m.add(BufferStoreB128(src=vgpr(24+half*4,4),vaddr=vgpr(21),saddr=sgpr(92,4),soffset=0 if half==0 else sgpr(89),mubuf=MUBUFModifiers(offen=True)))
 m.add(SEndpgm());assert len(m.flatitems())==58
 return m

def main():
 src=W/'reference-hand/32_6144_25600-term_trim-dual.s';raw=src.read_text().splitlines(keepends=True);q=inspect(src,'hand');selected=q['executed_lines'];last=max(i for i in selected if raw[i-1].startswith('v_mfma'));suffix=[i for i in selected if i>last];assert len(suffix)==79
 folder=W/'hand-terminal-ir';folder.mkdir(exist_ok=True);rs=[]
 for name in ['baseline','native-terminal']:
  ns=[decode(line) for line in raw]
  if name=='native-terminal':
   for i in suffix:ns[i-1].omitted=True
   ns[suffix[0]-1].omitted=False;ns[suffix[0]-1].instruction=terminal()
  p=folder/(name+'.s');p.write_text(''.join(n.emit() for n in ns));b=text_bytes(p)
  if name=='baseline':assert b==text_bytes(src),'terminal baseline changed .text'
  rs.append(dict(name=name,source_sha256=hashlib.sha256(p.read_bytes()).hexdigest(),text_sha256=hashlib.sha256(b).hexdigest(),terminal_instruction_count=79 if name=='baseline' else 58))
 (W/'evidence/round2-hand-terminal-ir-records.json').write_text(json.dumps(dict(baseline_text_identical=True,variants=rs),indent=2)+'\n');print('HAND_TERMINAL_IR_PASS')
if __name__=='__main__':main()
