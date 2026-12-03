#include <hip/hip_runtime.h>
#include <cstdio>
__global__ void k(int* out, int* buf, int nrec) {
  __amdgpu_buffer_rsrc_t r = __builtin_amdgcn_make_buffer_rsrc(buf, (short)0, nrec, 0x00020000);
  int t = threadIdx.x;  // case t: voffset/soffset combos
  int vo = (t & 1) ? 64 : 0, so = (t & 2) ? 64 : 0;
  out[t] = __builtin_amdgcn_raw_buffer_load_b32(r, vo, so, 0);
}
int main() {
  int *b, *o; hipMalloc(&b, 4096); hipMalloc(&o, 64);
  int h[1024]; for (int i = 0; i < 1024; i++) h[i] = 1000 + i; hipMemcpy(b, h, 4096, hipMemcpyHostToDevice);
  k<<<1, 4>>>(o, b, 32);  // num_records 32 bytes: offsets 64 out of range
  int r[4]; hipMemcpy(r, o, 16, hipMemcpyDeviceToHost);
  printf("vo0 so0 %d | vo64 so0 %d | vo0 so64 %d | vo64 so64 %d\n", r[0], r[1], r[2], r[3]);
}
