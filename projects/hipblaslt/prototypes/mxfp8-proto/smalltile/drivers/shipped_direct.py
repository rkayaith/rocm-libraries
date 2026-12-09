# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Search the complete shipped disassembly for the two exact direct hazard patterns."""
from pathlib import Path
import sys,json,collections,hashlib
W=Path('/workspace');sys.path.insert(0,str(W/'patches'));import hazscan
from bare_capture import loadcap
cap=loadcap('results/cap/hipbmm-32_1280_4096');past=collections.deque(maxlen=8);out=[];counts=collections.Counter();total=0
for line in (W/'results/shipped-all.disasm').open():
 m=hazscan.INS.match(line)
 if not m:continue
 op,rest,addr=m[1],m[2],int(m[3],16);total+=1
 if op in ['v_mfma_scale_f32_16x16x128_f8f6f4','v_cvt_f32_u32_e32']:
  counts[op]+=1;ops,mods=hazscan.split_ops(rest);c=hazscan.classify(dict(op=op,ops=ops,mods=mods));d=0
  for p in reversed(past):
   if d>=2:break
   if ((op.startswith('v_mfma') and p['op']=='v_perm_b32') or (op=='v_cvt_f32_u32_e32' and p['op']=='v_readfirstlane_b32')) and p['defs'] & c['uses']:
    out.append(dict(producer=p['text'],producer_addr=p['addr'],consumer=op+' '+rest,consumer_addr=addr,waitstates=d,needed=2-d))
   d+=p['ws']
  if len({x['consumer'].split()[0] for x in out})==2:break
 ops,mods=hazscan.split_ops(rest)
 p=dict(op=op,addr=addr,text=op+' '+rest,ws=(int(ops[0],0)+1) if op=='s_nop' else 1,defs=hazscan.regs(ops[0]) if op in ['v_perm_b32','v_readfirstlane_b32'] else set());past.append(p)
r=dict(elf_sha256=hashlib.sha256(Path(cap.elf).read_bytes()).hexdigest(),scanned_instructions=total,op_counts=counts,witnesses=out,complete_scan=len({x['consumer'].split()[0] for x in out})!=2)
(W/'results/shipped-direct-patterns.json').write_text(json.dumps(r,indent=2)+'\n');print('DIRECT_PATTERNS',total,len(out),counts,flush=True)
