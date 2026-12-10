# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Hand counterfactuals through ROCisa instruction IR, with baseline .text identity.

The hand source is immutable input. Selected nop, MFMA and accumulator-clear
instructions are decoded to native nodes. Edits happen on those nodes before
serialization; unmodified directives and other instructions remain opaque.
This is a hand-kernel diagnostic frontend, not a generator optimization.
"""
from pathlib import Path
import copy,json,re,subprocess as sp,tempfile,hashlib,sys
from dataclasses import dataclass
from rocisa import rocIsa
from rocisa.instruction import SNop,MXMFMAInstruction,VAccvgprWrite,DSLoadB128,VAddU32
from rocisa.container import accvgpr,vgpr,VOP3PModifiers,DSModifiers
from rocisa.enum import InstType
sys.path.insert(0,str(Path(__file__).resolve().parent))
from paths import inspect
W=Path(__file__).resolve().parents[1]
r=rocIsa.getInstance();r.init((9,5,0),'/opt/rocm/llvm/bin/clang++');r.setKernel((9,5,0),64)
@dataclass
class Node:
 raw:str
 instruction:object=None
 kind:str='opaque'
 fields:object=None
 omitted:bool=False
 def emit(self):return '' if self.omitted else str(self.instruction) if self.instruction is not None else self.raw
 def mfma(self):
  f=self.fields;kw=dict(instType=InstType.INST_F8,accType=InstType.INST_F32,variant=[16,16,128,1],acc=accvgpr(f['acc'],4),a=vgpr(f['a'],8),b=vgpr(f['b'],8),mxsa=vgpr(f['sa']),mxsb=vgpr(f['sb']),vop3=VOP3PModifiers(op_sel=f['sel'],op_sel_hi=f['hi']))
  if f.get('zero'):kw['acc2_imm']=0
  else:kw['acc2']=accvgpr(f['acc'],4)
  self.instruction=MXMFMAInstruction(**kw)
def decode(raw):
 s=raw.split('//')[0].strip();n=Node(raw)
 m=re.fullmatch(r's_nop (\d+)',s)
 if m:n.kind='nop';n.fields=int(m[1]);n.instruction=SNop(n.fields)
 m=re.fullmatch(r'v_accvgpr_write acc(\d+), 0',s)
 if m:n.kind='clear';n.fields=int(m[1]);n.instruction=VAccvgprWrite(dst=accvgpr(n.fields),src=0)
 m=re.fullmatch(r'v_mfma_scale_f32_16x16x128_f8f6f4 acc\[(\d+):\d+\], v\[(\d+):\d+\], v\[(\d+):\d+\], acc\[\d+:\d+\], v(\d+), v(\d+) op_sel:\[(\d+),(\d+)\] op_sel_hi:\[(\d+),(\d+)\] cbsz:0 blgp:0',s)
 if m:
  x=list(map(int,m.groups()));n.kind='mfma';n.fields=dict(acc=x[0],a=x[1],b=x[2],sa=x[3],sb=x[4],sel=x[5:7],hi=x[7:9]);n.mfma()
 m=re.fullmatch(r'v_add_u32 v(88|89), (\d+), v(8|10)',s)
 if m:
  x=list(map(int,m.groups()));n.kind='read-base';n.fields=x;n.instruction=VAddU32(dst=vgpr(x[0]),src0=x[1],src1=vgpr(x[2]))
 m=re.fullmatch(r'ds_read_b128 v\[(\d+):\d+\], v(88|89) offset:(\d+)',s)
 if m:
  x=list(map(int,m.groups()));n.kind='ds-read';n.fields=x;n.instruction=DSLoadB128(dst=vgpr(x[0],4),src=vgpr(x[1]),ds=DSModifiers(offset=x[2]))
 m=re.fullmatch(r'v_pk_add_f32 v\[(\d+):\d+\], 0, v\[\d+:\d+\]',s)
 if m:n.kind='zero-bias';n.fields=int(m[1])
 return n
def text_bytes(path):
 with tempfile.TemporaryDirectory(prefix='conv25600-hand-ir-') as d:
  o=Path(d)/'k.o';t=Path(d)/'text'
  sp.run(['/opt/rocm/llvm/bin/clang','-x','assembler','-target','amdgcn-amd-amdhsa','-mcpu=gfx950','-c',str(path),'-o',str(o)],check=True,capture_output=True)
  sp.run(['/opt/rocm/llvm/bin/llvm-objcopy','--dump-section','.text='+str(t),str(o)],check=True,capture_output=True)
  return t.read_bytes()
def main():
 src=W/'reference-hand/32_6144_25600-term_trim-dual.s';nodes=[decode(x) for x in src.read_text().splitlines(keepends=True)]
 selected=set(inspect(src,'hand')['executed_lines']);mfmas=[i for i in sorted(selected) if nodes[i-1].kind=='mfma'];assert len(mfmas)==192
 first,last=min(mfmas),max(mfmas)
 folder=W/'hand-cost-ir';folder.mkdir(exist_ok=True);records=[]
 for name in ['baseline','refill12','selectors02','zero-init','refill12-selectors02','zero-init-refill12-selectors02','fixed-read-bases','omit-zero-bias']:
  ns=copy.deepcopy(nodes);edits=[]
  if 'refill12' in name:
   for i in sorted(selected):
    n=ns[i-1]
    if first<i<last and n.kind=='nop' and n.fields==7:n.instruction=SNop(5);edits.append(dict(line=i,change='refill16-to12-cycles'))
   assert sum(e['change']=='refill16-to12-cycles' for e in edits)==46
  if 'selectors02' in name:
   for i in mfmas:
    n=ns[i-1]
    if n.fields['sel'][0]==1:n.fields['sel'][0]=0;n.mfma();edits.append(dict(line=i,change='duplicate-SA-byte1/3-to0/2'))
   assert sum(e['change']=='duplicate-SA-byte1/3-to0/2' for e in edits)==96
  if 'zero-init' in name:
   for i in sorted(selected):
    if i<first and ns[i-1].kind=='clear':ns[i-1].omitted=True;edits.append(dict(line=i,change='omit-clear'))
   assert sum(e['change']=='omit-clear' for e in edits)==16
   for i in mfmas[:4]:ns[i-1].fields['zero']=True;ns[i-1].mfma();edits.append(dict(line=i,change='first-MFMA-zero'))
  if name=='fixed-read-bases':
   bases={};seed=set();reads=0
   for i in sorted(selected):
    n=ns[i-1]
    if n.kind=='read-base':
     dst,offset,source_reg=n.fields;bases[dst]=offset
     if dst in seed:n.omitted=True;edits.append(dict(line=i,change='omit-repeated-read-base'))
     else:seed.add(dst);assert offset==0
    if n.kind=='ds-read':
     dst,source_reg,offset=n.fields;offset+=bases[source_reg];assert offset<65536
     n.instruction=DSLoadB128(dst=vgpr(dst,4),src=vgpr(source_reg),ds=DSModifiers(offset=offset));reads+=1
   assert len(edits)==46 and reads==192
  if name=='omit-zero-bias':
   for i in sorted(selected):
    if ns[i-1].kind=='zero-bias':ns[i-1].omitted=True;edits.append(dict(line=i,change='omit-zero-bias'))
   assert len(edits)==8
  out=folder/(name+'.s');out.write_text(''.join(n.emit() for n in ns));binary=text_bytes(out)
  if name=='baseline':assert binary==text_bytes(src),'IR baseline changed .text'
  records.append(dict(name=name,source_sha256=hashlib.sha256(out.read_bytes()).hexdigest(),text_sha256=hashlib.sha256(binary).hexdigest(),changes=edits,decoded_native_nodes=sum(n.instruction is not None for n in nodes)))
 (W/'evidence/round2-hand-cost-ir-records.json').write_text(json.dumps(dict(baseline_text_identical=True,input_sha256=hashlib.sha256(src.read_bytes()).hexdigest(),variants=records),indent=2)+'\n')
 print('HAND_IR_BASELINE_TEXT_IDENTITY_PASS',[(r['name'],len(r['changes'])) for r in records])
if __name__=='__main__':main()
