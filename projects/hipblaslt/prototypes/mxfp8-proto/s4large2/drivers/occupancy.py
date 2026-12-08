# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
from pathlib import Path
import ctypes,json,sys
import torch
sys.path.insert(0,'asmlab/scripts');import lab
assert torch.cuda.device_count()==1
torch.cuda.init()
w=Path('/workspace');hip=lab._hip
hip.hipModuleOccupancyMaxActiveBlocksPerMultiprocessor.argtypes=[ctypes.POINTER(ctypes.c_int),ctypes.c_void_p,ctypes.c_int,ctypes.c_size_t]
hip.hipFuncGetAttribute.argtypes=[ctypes.POINTER(ctypes.c_int),ctypes.c_int,ctypes.c_void_p]
cap=lab.Capture('results/cap/hipbmm-8192_6144_25600');rows=[]
sources=[('four_wave_final',w/'transfer/prototypes/round8/casefix/kernels/largen2/generated/regen4-dtl-lean-alpha.s',256)]
for name in ['mfma-lds-interleave','coalesced-lds-reuse','cross-tile-lds-prefetch','k-loop-unroll4']:
 sources.append((name.replace('-','_'),w/f'kernels/{name}.s',256))
sources.append(('FlyDSL',w/'kernels/disassembly/flydsl.elf',512))
for name,p,block in sources:
 if p.suffix=='.s':elf=lab.assemble(p,lab.code_object_version(cap.elf),());kernel=lab.kernel_name_of(p)[0]
 else:elf=p;kernel='flydsl_bpreshuffle_mxfp8_8w_256x256x128_F8_F8_B16_4x4_row_wb32x32_k6144'
 mod=ctypes.c_void_p();lab._chk(hip.hipModuleLoad(ctypes.byref(mod),str(elf).encode()),'module');fn=ctypes.c_void_p();lab._chk(hip.hipModuleGetFunction(ctypes.byref(fn),mod,kernel.encode()),'function');n=ctypes.c_int();rc=hip.hipModuleOccupancyMaxActiveBlocksPerMultiprocessor(ctypes.byref(n),fn,block,0);lab._chk(rc,'module occupancy')
 attrs={}
 for key,idx in [('max_threads',0),('static_lds_bytes',1),('private_bytes',3),('num_regs',4)]:
  v=ctypes.c_int();r=hip.hipFuncGetAttribute(ctypes.byref(v),idx,fn);attrs[key]=dict(returncode=r,value=v.value)
 rows.append(dict(name=name,block=block,occupancy_returncode=rc,max_active_blocks_per_cu=n.value,active_waves_per_cu=n.value*block//64,attributes=attrs))
p=torch.cuda.get_device_properties(0)
(w/'results/occupancy.json').write_text(json.dumps(dict(device=str(p),logical_device=0,physical_gpu=7,bdf='0000:f5:00.0',rows=rows),indent=2)+'\n');print(rows)
