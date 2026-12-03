// m0dma.cpp: does the gfx950 ReadM0 -> LDS-DMA hazard (SALU write of M0 directly before buffer_load ... lds) manifest?
// Each wave issues 32 LDS-DMA dword loads per round, each preceded by `s_add_u32 m0, base, j*256` with NOPS s_nops in
// between (0 = the hazardous pattern of the hand-written kernels; 1 = llc's treatment). Load j copies 64 source dwords to
// LDS bytes [base + 256 j, base + 256 j + 256). A load that used the previous M0 would land in slot j-1 and leave slot j
// stale. After every round each lane checks all 32 slots against the source; mismatches are counted.
// Build: hipcc -O2 --offload-arch=gfx950 -DNOPS=0 m0dma.cpp -o m0dma0
#include <hip/hip_runtime.h>
#include <cstdio>
#include <cstdlib>
#include <vector>
#ifndef NOPS
#define NOPS 0
#endif
#define STR2(x) #x
#define STR(x) STR2(x)
#if NOPS == 0
#define PAD ""
#else
#define PAD "s_nop " STR(NOPS) "-1\n"
#endif
typedef int v4i __attribute__((ext_vector_type(4)));
#ifndef NEGJ
#define NEGJ 99
#endif
// NEGJ (negative control): load NEGJ uses the previous slot's M0 value, as a stale M0 would.
#ifndef DW
#define DW 1   // dwords per lane per LDS-DMA load: 1 (buffer_load_dword) or 4 (buffer_load_dwordx4, as our kernels)
#endif
#ifndef GL
#define GL 0   // 1: global_load_lds_dword(x4) with an SGPR base (the form Table 11 of the CDNA4 ISA lists), 0: MUBUF ... lds
#endif
#if GL
#define OP (DW == 4 ? "global_load_lds_dwordx4" : "global_load_lds_dword")
#define SRC " %[t], %[sa]"
#elif DW == 4
#define OP "buffer_load_dwordx4"
#define SRC " %[t], %[rsrc], 0 offen lds"
#else
#define OP "buffer_load_dword"
#define SRC " %[t], %[rsrc], 0 offen lds"
#endif
#define SLOT STR(DW) "*256"
#if GL
#if DW == 4
#define OPS "global_load_lds_dwordx4"
#else
#define OPS "global_load_lds_dword"
#endif
#else
#define OPS OP
#endif
#define L(j) "v_add_u32 %[t], " #j "*" SLOT ", %[off]\ns_add_u32 m0, %[b], " #j "*" SLOT "-(" #j "==" STR(NEGJ) ")*" SLOT "\n" PAD OPS SRC "\n"
__global__ __launch_bounds__(256) void k(const unsigned* src, unsigned nsrc, unsigned rounds, unsigned long long* bad) {
  __shared__ unsigned lds[4 * 32 * 64 * DW];
  const unsigned wave = threadIdx.x / 64, lane = threadIdx.x % 64;
  unsigned long long nb = 0;
  for (unsigned r = 0; r < rounds; ++r) {
    // source window for this wave and round (dword index), 32 loads x 64 lanes
    unsigned start = ((blockIdx.x * 4 + wave) * 131 + r * 977) % (nsrc - 32 * 64 * DW);
    const unsigned* base = src + start;
    v4i rsrc;
    unsigned long long a = (unsigned long long)base;
    rsrc.x = (int)(a & 0xffffffff); rsrc.y = (int)(a >> 32); rsrc.z = 32 * 64 * 4 * DW; rsrc.w = 0x00020000;
    rsrc.x = __builtin_amdgcn_readfirstlane(rsrc.x); rsrc.y = __builtin_amdgcn_readfirstlane(rsrc.y);
    unsigned ldsbase = (unsigned)(size_t)((__attribute__((address_space(3))) unsigned*)(lds + wave * 32 * 64 * DW));
    ldsbase = __builtin_amdgcn_readfirstlane(ldsbase);
    unsigned off = lane * 4 * DW, t;
    unsigned long long sa = ((unsigned long long)(unsigned)rsrc.y << 32) | (unsigned)rsrc.x;
    // poison this wave's slots so that a missed write is detected
    for (int j = 0; j < 32 * DW; ++j) lds[wave * 32 * 64 * DW + j * 64 + lane] = 0xdeadbeefu ^ r;
    __builtin_amdgcn_s_waitcnt(0xc07f);   // lgkmcnt(0)
    asm volatile(
      "s_nop 4\n"   // rsrc/base SGPRs come from v_readfirstlane: VALU SGPR write -> VMEM read needs 5 wait states
      L(0) L(1) L(2) L(3) L(4) L(5) L(6) L(7) L(8) L(9) L(10) L(11) L(12) L(13) L(14) L(15)
      L(16) L(17) L(18) L(19) L(20) L(21) L(22) L(23) L(24) L(25) L(26) L(27) L(28) L(29) L(30) L(31)
      "s_waitcnt vmcnt(0)\n"
      : [t] "=&v"(t) : [b] "s"(ldsbase), [off] "v"(off), [rsrc] "s"(rsrc), [sa] "s"(sa) : "memory", "m0");
    for (int j = 0; j < 32 * DW; ++j) {   // LDS-DMA lane l of load i writes dwords [i*64*DW + l*DW, +DW): same order as the source
      unsigned want = base[j * 64 + lane];
      unsigned got = lds[wave * 32 * 64 * DW + j * 64 + lane];
      nb += (want != got);
    }
    __builtin_amdgcn_s_waitcnt(0xc07f);
  }
  if (nb) atomicAdd(bad, nb);
}
int main(int argc, char** argv) {
  unsigned launches = argc > 1 ? atoi(argv[1]) : 100, rounds = argc > 2 ? atoi(argv[2]) : 64, grid = argc > 3 ? atoi(argv[3]) : 2048;
  unsigned nsrc = 1 << 24;
  std::vector<unsigned> h(nsrc);
  for (unsigned i = 0; i < nsrc; ++i) h[i] = i * 2654435761u ^ 0x5bd1e995u;
  unsigned* d; unsigned long long* bad;
  hipMalloc(&d, nsrc * 4); hipMemcpy(d, h.data(), nsrc * 4, hipMemcpyHostToDevice);
  hipMalloc(&bad, 8); hipMemset(bad, 0, 8);
  hipEvent_t e0, e1; hipEventCreate(&e0); hipEventCreate(&e1); hipEventRecord(e0);
  for (unsigned i = 0; i < launches; ++i) hipLaunchKernelGGL(k, dim3(grid), dim3(256), 0, 0, d, nsrc, rounds, bad);
  hipEventRecord(e1); hipEventSynchronize(e1); float ms; hipEventElapsedTime(&ms, e0, e1);
  unsigned long long hb; hipMemcpy(&hb, bad, 8, hipMemcpyDeviceToHost);
  double dma = (double)launches * grid * 4 * rounds * 32;  // wave-level LDS-DMA instructions
  printf("M0DMA gl=%d dw=%d negj=%d nops=%d launches=%u grid=%u rounds=%u wave_dma_loads=%.3e mismatched_dwords=%llu ms=%.1f err=%s\n",
         GL, DW, NEGJ, NOPS, launches, grid, rounds, dma, hb, ms, hipGetErrorString(hipGetLastError()));
  return 0;
}
