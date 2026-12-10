# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Measure hand MFMA operand banks through native instruction constructors."""
from pathlib import Path
import json,re,hashlib,sys
sys.path.insert(0,str(Path(__file__).resolve().parent))
from hand_cost_ir import W,Node,decode,text_bytes
from paths import inspect
from hazscan import split_ops
from rocisa.instruction import (SNop,VAndB32,VLShiftLeftB32,VLShiftRightB32,VAddU32,VMovB32,
 VMulU32U24,VLShiftLeftOrB32,DSLoadB32,DSLoadB128,BufferLoadB128,BufferLoadB32)
from rocisa.container import vgpr,sgpr,DSModifiers,MUBUFModifiers
classes={'v_and_b32':(VAndB32,['dst','src0','src1']),
 'v_lshlrev_b32':(VLShiftLeftB32,['dst','shiftHex','src']),
 'v_lshrrev_b32':(VLShiftRightB32,['dst','shiftHex','src']),
 'v_add_u32':(VAddU32,['dst','src0','src1']),
 'v_mov_b32':(VMovB32,['dst','src']),
 'v_mul_u32_u24':(VMulU32U24,['dst','src0','src1']),
 'v_lshl_or_b32':(VLShiftLeftOrB32,['dst','src0','shiftHex','src1'])}
def register(token,mapping):
 m=re.fullmatch(r'([vs])(?:\[(.+)\]|(\d+))',token)
 if not m:return int(token,0)
 typ,expr,num=m.groups();expr=expr or num
 pieces=expr.split(':');start=pieces[0];size=1
 if len(pieces)==2:
  if start.isdigit():size=int(pieces[1])-int(start)+1
  else:
   assert pieces[1]==start+'+3',token
   size=4
 if start.isdigit():
  start=int(start)
  if typ=='v':
   indexes=[mapping(i) for i in range(start,start+size)]
   assert indexes==list(range(indexes[0],indexes[0]+size)),(token,indexes)
   start=indexes[0]
 else:start=start.removeprefix('vgpr' if typ=='v' else 'sgpr')
 return (vgpr if typ=='v' else sgpr)(start,size)
def native(raw,mapping):
 n=decode(raw);s=raw.split('//')[0].strip();parts=s.split(None,1)
 if not parts:return n
 op=parts[0];args,mods=split_ops(parts[1] if len(parts)>1 else '')
 if n.kind=='mfma':
  for field in ['a','b','sa','sb']:n.fields[field]=mapping(n.fields[field])
  n.mfma();return n
 if op in classes:
  cls,keys=classes[op];assert len(args)==len(keys),(s,args)
  n.instruction=cls(**{key:register(arg,mapping) for key,arg in zip(keys,args)});return n
 if op in ['ds_read_b32','ds_read_b128']:
  offset=next((int(t.split(':')[1]) for t in mods if t.startswith('offset:')),0)
  n.instruction=(DSLoadB32 if op=='ds_read_b32' else DSLoadB128)(dst=register(args[0],mapping),src=register(args[1],mapping),ds=DSModifiers(offset=offset));return n
 if op in ['buffer_load_dword','buffer_load_dwordx4']:
  lds='lds' in mods;offen='offen' in mods;nt='nt' in mods
  offset=next((int(t.split(':')[1]) for t in mods if t.startswith('offset:')),0)
  if lds:dst=None;vaddr=register(args[0],mapping);saddr=register(args[1],mapping);soffset=register(args[2],mapping)
  else:dst=register(args[0],mapping);vaddr=register(args[1],mapping);saddr=register(args[2],mapping);soffset=register(args[3],mapping)
  n.instruction=(BufferLoadB32 if op=='buffer_load_dword' else BufferLoadB128)(dst=dst,vaddr=vaddr,saddr=saddr,soffset=soffset,mubuf=MUBUFModifiers(offen=offen,lds=lds,nt=nt,offset12=offset));return n
 # Other instructions do not reference relocated physical VGPRs.
 physical=[int(x) for x in re.findall(r'\bv(\d+)\b',s)]
 assert all(mapping(v)==v for v in physical),(s,physical)
 return n
def bank_map(v):
 if 52<=v<=83 or 96<=v<=223:return v+8
 return {84:92,87:95,86:244,88:245,89:246,91:249,92:250,93:251,95:247}.get(v,v)
def main():
 src=W/'reference-hand/32_6144_25600-term_trim-dual.s';raw=src.read_text().splitlines(keepends=True);selected=set(inspect(src,'hand')['executed_lines']);last=max(i for i in selected if raw[i-1].startswith('v_mfma'))
 folder=W/'hand-bank-ir';folder.mkdir(exist_ok=True);records=[]
 for name,mapping in [('baseline',lambda v:v),('scale-banks',lambda v:{84:252,87:255}.get(v,v)),('operand-banks',bank_map),('operand-banks-matched-loop',bank_map)]:
  nodes=[];edits=[]
  for i,line in enumerate(raw,1):
   chosen=i in selected and (2558<=i<=last or line.startswith('buffer_load_dwordx4 v[') and i<2558)
   n=native(line,mapping) if chosen else decode(line)
   nodes.append(n)
   if chosen and native(line,lambda v:v).emit()!=n.emit():edits.append(i)
  if name=='operand-banks-matched-loop':
   mfmas=[i for i in sorted(selected) if nodes[i-1].kind=='mfma'];first=min(mfmas)
   for i in sorted(selected):
    n=nodes[i-1]
    if i<first and n.kind=='clear':n.omitted=True
    if first<i<last and n.kind=='nop' and n.fields==7:n.instruction=SNop(5)
   for i in mfmas:
    n=nodes[i-1];n.fields['sel'][0]=0
    if i in mfmas[:4]:n.fields['zero']=True
    n.mfma()
   bases={};seed=set();reads=0;omitted=0
   for i in sorted(selected):
    n=nodes[i-1]
    if n.kind=='read-base':
     dst,offset,source_reg=n.fields;bases[dst]=offset
     if dst in seed:n.omitted=True;omitted+=1
     else:seed.add(dst);assert offset==0
    if n.kind=='ds-read':
     dst,source_reg,offset=n.fields;offset+=bases[source_reg]
     n.instruction=DSLoadB128(dst=vgpr(mapping(dst),4),src=vgpr(mapping(source_reg)),ds=DSModifiers(offset=offset));reads+=1
    if n.kind=='zero-bias':n.omitted=True
   assert omitted==46 and reads==192
  path=folder/(name+'.s');path.write_text(''.join(n.emit() for n in nodes));binary=text_bytes(path)
  if name=='baseline':assert binary==text_bytes(src),'typed bank baseline changed .text'
  records.append(dict(name=name,source_sha256=hashlib.sha256(path.read_bytes()).hexdigest(),text_sha256=hashlib.sha256(binary).hexdigest(),changed_lines=edits,additional_loop_changes=dict(refill_nops=46,scale_selectors=96,omitted_clears=16,first_zero_mfmas=4,omitted_address_adds=46,folded_ds_reads=192,omitted_zero_bias=8) if name=='operand-banks-matched-loop' else {},description='data/scale operand banks match native modulo16; scratch addresses relocate to disjoint VGPRs' if name=='operand-banks' else 'scale operand banks shift8; data operands unchanged' if name=='scale-banks' else 'native decode baseline'))
 (W/'evidence/round2-hand-bank-ir-records.json').write_text(json.dumps(dict(baseline_text_identical=True,variants=records),indent=2)+'\n');print('HAND_BANK_IR_PASS',[(r['name'],len(r['changed_lines'])) for r in records])
if __name__=='__main__':main()
