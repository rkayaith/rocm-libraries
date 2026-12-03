; Seed IR: llc -stop-before=post-RA-hazard-rec gives MIR syntax for the gfx950 opcodes used by our kernels.
target triple = "amdgcn-amd-amdhsa"

declare void @llvm.amdgcn.raw.buffer.load.lds(<4 x i32>, ptr addrspace(3), i32, i32, i32, i32, i32)
declare <4 x float> @llvm.amdgcn.mfma.scale.f32.16x16x128.f8f6f4.v8i32.v8i32(<8 x i32>, <8 x i32>, <4 x float>, i32, i32, i32, i32, i32, i32)
declare <16 x float> @llvm.amdgcn.mfma.scale.f32.32x32x64.f8f6f4.v8i32.v8i32(<8 x i32>, <8 x i32>, <16 x float>, i32, i32, i32, i32, i32, i32)
declare i32 @llvm.amdgcn.readfirstlane.i32(i32)
declare {i32, i32} @llvm.amdgcn.permlane16.swap(i32, i32, i1, i1)

define amdgpu_kernel void @k(<4 x i32> inreg %rsrc, ptr addrspace(3) inreg %lds, i32 %v, <8 x i32> %a, <8 x i32> %b, ptr addrspace(1) %out, i32 inreg %sa, i32 inreg %sb) {
  call void @llvm.amdgcn.raw.buffer.load.lds(<4 x i32> %rsrc, ptr addrspace(3) %lds, i32 16, i32 %v, i32 0, i32 0, i32 0)
  %r = call <4 x float> @llvm.amdgcn.mfma.scale.f32.16x16x128.f8f6f4.v8i32.v8i32(<8 x i32> %a, <8 x i32> %b, <4 x float> zeroinitializer, i32 0, i32 0, i32 0, i32 %sa, i32 0, i32 %sb)
  %r2 = call <16 x float> @llvm.amdgcn.mfma.scale.f32.32x32x64.f8f6f4.v8i32.v8i32(<8 x i32> %a, <8 x i32> %b, <16 x float> zeroinitializer, i32 0, i32 0, i32 0, i32 %sa, i32 0, i32 %sb)
  %e = extractelement <4 x float> %r, i32 0
  %e2 = extractelement <16 x float> %r2, i32 3
  %s = fadd float %e, %e2
  %i = bitcast float %s to i32
  %f = call i32 @llvm.amdgcn.readfirstlane.i32(i32 %i)
  %p = call {i32, i32} @llvm.amdgcn.permlane16.swap(i32 %f, i32 %v, i1 false, i1 false)
  %p0 = extractvalue {i32, i32} %p, 0
  store i32 %p0, ptr addrspace(1) %out
  ret void
}
