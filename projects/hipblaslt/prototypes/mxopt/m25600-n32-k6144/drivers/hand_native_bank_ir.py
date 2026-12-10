# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Optional hand-cost probe matching the native kernel's physical VGPR map."""
from pathlib import Path
import json,re,sys,hashlib
from dataclasses import dataclass
sys.path.insert(0,str(Path(__file__).resolve().parent))
from hand_bank_ir import native,classes,register
from hand_cost_ir import W,decode,text_bytes
from paths import inspect
from rocisa.instruction import VXorB32,VOrB32,VMulLOU32,VLShiftLeftAddU32,VBfeU32,VReadfirstlaneB32
from rocisa.container import vgpr
classes.update({'v_xor_b32':(VXorB32,['dst','src0','src1']),
 'v_or_b32':(VOrB32,['dst','src0','src1']),
 'v_mul_lo_u32':(VMulLOU32,['dst','src0','src1']),
 'v_lshl_add_u32':(VLShiftLeftAddU32,['dst','src0','shiftHex','src1']),
 'v_bfe_u32':(VBfeU32,['dst','src0','src1','src2']),
 'v_readfirstlane_b32':(VReadfirstlaneB32,['dst','src'])})
@dataclass(frozen=True)
class ReverseSubtract:
 destination:object
 left:object
 right:object
 def __str__(self):return f'v_subrev_u32 {self.destination}, {self.left}, {self.right}\n'
def native_map(v):
 if 1<=v<=26:return v+135
 if 32<=v<=51:return v+130
 if 52<=v<=83:return v+136
 if 96<=v<=223:return v-88
 return {84:236,87:239,86:232,88:225,89:226,91:228,92:234,93:235,95:233,232:229,233:230}.get(v,v)
def convert(line,mapping):
 s=line.split('//')[0].strip();m=re.fullmatch(r'v_subrev_u32 (v\d+), (\d+), (v\d+)',s)
 if m:
  n=decode(line);n.instruction=ReverseSubtract(register(m[1],mapping),int(m[2]),register(m[3],mapping));return n
 return native(line,mapping)
def main():
 src=W/'reference-hand/32_6144_25600-term_trim-dual.s';raw=src.read_text().splitlines(keepends=True);selected=set(inspect(src,'hand')['executed_lines']);last=max(i for i in selected if raw[i-1].startswith('v_mfma'))
 folder=W/'hand-native-bank-ir';folder.mkdir(exist_ok=True);rs=[]
 for name,mapping in [('baseline',lambda v:v),('native-physical-vgprs',native_map)]:
  ns=[convert(line,mapping) if i in selected and i<=last else decode(line) for i,line in enumerate(raw,1)]
  p=folder/(name+'.s');p.write_text(''.join(n.emit() for n in ns));b=text_bytes(p)
  if name=='baseline':assert b==text_bytes(src),'native-map baseline changed .text'
  rs.append(dict(name=name,source_sha256=hashlib.sha256(p.read_bytes()).hexdigest(),text_sha256=hashlib.sha256(b).hexdigest()))
 (W/'evidence/round2-hand-native-bank-ir-records.json').write_text(json.dumps(dict(baseline_text_identical=True,variants=rs),indent=2)+'\n');print('HAND_NATIVE_BANK_IR_PASS')
if __name__=='__main__':main()
