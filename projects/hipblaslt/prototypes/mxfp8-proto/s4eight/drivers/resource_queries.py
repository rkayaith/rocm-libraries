# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""HIP occupancy queries; hypothetical descriptors are NEVER launched."""
from pathlib import Path
import ctypes,json,sys,re
import torch
sys.path.insert(0,'asmlab/scripts');import lab
w=Path('/workspace');hip=lab._hip;torch.cuda.init();hip.hipModuleOccupancyMaxActiveBlocksPerMultiprocessor.argtypes=[ctypes.POINTER(ctypes.c_int),ctypes.c_void_p,ctypes.c_int,ctypes.c_size_t];hip.hipFuncGetAttribute.argtypes=[ctypes.POINTER(ctypes.c_int),ctypes.c_int,ctypes.c_void_p]
D=w/'kernels/query-only';D.mkdir(exist_ok=True);base=w/'kernels/four-wave-final.s';rows=[]
ps=[('four_actual',base,256,False),('four_single_buffer',w/'kernels/four-single-buffer.s',256,False),('eight_actual',w/'kernels/k-loop-unroll4.s',512,False),('eight_vgpr_accum',w/'kernels/vgpr-accum-fixed.s',512,False)]
for label,lds,total in [('four_half_lds',73728,512),('four_half_registers',147456,256),('four_half_both',73728,256)]:
 t=base.read_text();t=re.sub(r'(\.amdhsa_group_segment_fixed_size\s+)147456',rf'\g<1>{lds}',t);t=re.sub(r'(\.amdhsa_next_free_vgpr\s+)512',rf'\g<1>{total}',t);t=re.sub(r'(\.group_segment_fixed_size:\s+)147456',rf'\g<1>{lds}',t);p=D/(label+'.s');p.write_text(t);ps.append((label,p,256,True))
for name,p,block,hyp in ps:
 elf=lab.assemble(p,'5',());kernel=lab.kernel_name_of(p)[0];mod=ctypes.c_void_p();lab._chk(hip.hipModuleLoad(ctypes.byref(mod),str(elf).encode()),'module');fn=ctypes.c_void_p();lab._chk(hip.hipModuleGetFunction(ctypes.byref(fn),mod,kernel.encode()),'fn');n=ctypes.c_int();rc=hip.hipModuleOccupancyMaxActiveBlocksPerMultiprocessor(ctypes.byref(n),fn,block,0);lab._chk(rc,'occupancy');attrs={}
 for key,i in [('static_lds_bytes',1),('private_bytes',3),('num_regs',4)]:
  a=ctypes.c_int();r=hip.hipFuncGetAttribute(ctypes.byref(a),i,fn);attrs[key]=dict(returncode=r,value=a.value)
 rows.append(dict(name=name,source=str(p.relative_to(w)),hypothetical_descriptor_only=hyp,launched=False,block=block,max_active_blocks_per_cu=n.value,max_waves_per_simd=n.value*block//64/4,attributes=attrs))
(w/'results/resource-queries.json').write_text(json.dumps(rows,indent=2)+'\n');print(rows)
