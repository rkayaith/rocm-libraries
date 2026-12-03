// mb.hip: load/store overlap microbenchmark with the big8k data-movement pattern (M=8192 N=8192 K=1280, 256x256 tiles,
// 256 persistent workgroups x 4 tiles, 1 workgroup per CU via 160 KB LDS, 4 waves, weight-sharing XCD map GM=8).
// Per tile and wave: KT=10 K steps, each 8 x 1 KB weight loads + 8 x 1 KB token loads (to VGPRs, L2-resident inputs),
// and 32 x 1 KB stores (8 tokens x one 128-byte line each, our whole-line pattern) of the tile's 256x256 BF16 output.
// Store schedule (sched): 0 = all 32 stores after the tile's last K step; 1 = the previous tile's 32 stores spread over
// this tile's K steps (rate ~3.2 per step); 2 = no stores; 3 = no loads (stores only, at tile end); 4 = burst at tile end for
// alternate CUs of each XCD, the other CUs store the previous tile in one burst at mid-tile (K step 5); 5 = same split by XCD.
// flags: bit0 = nt stores, bit1 = sc1 stores, bit2 = only XCDs 0-3 work (diagnostic), bit3 unused.
// usage: mb SCHED FLAGS [reps] -> prints us per launch (median of reps) and GPU clock via s_memtime / s_memrealtime.
#include <hip/hip_runtime.h>
#include <cstdio>
#include <cstdlib>
#include <vector>
#include <algorithm>

#define M 8192
#define N 8192
#define K 1280
#define KT (K / 128)
#define GRID 256
#define NTL 4
#define GM 8
#define MT_N (M / 256)
#define NT_N (N / 256)

typedef int v4i __attribute__((ext_vector_type(4)));

__device__ inline v4i ld(const char* p) { return *(const v4i*)p; }

__device__ inline void st(char* p, v4i v, int flags) {
  if (flags & 1) __builtin_nontemporal_store(v, (v4i*)p);
  else if (flags & 2) asm volatile("global_store_dwordx4 %0, %1, off sc1" :: "v"(p), "v"(v) : "memory");
  else *(v4i*)p = v;
}

__global__ __launch_bounds__(256) void mix(const char* __restrict__ W, const char* __restrict__ X, char* __restrict__ Y,
                                           int sched, int flags, unsigned long long* clk, int* sink) {
  extern __shared__ char lds[];
  int wg = blockIdx.x, w = threadIdx.x >> 6, l = threadIdx.x & 63;
  if ((flags & 4) && (wg & 4)) return;
  unsigned long long t0 = __builtin_amdgcn_s_memtime(), r0 = __builtin_amdgcn_s_memrealtime();
  v4i acc = {l, w, wg, 0};
  bool grpB = sched == 4 ? ((wg >> 3) & 1) : ((wg & 7) >= 4);   // 4: alternate CUs within each XCD, 5: XCDs 4-7
  v4i bw[2][8], bx[2][8];
  long pmt = -1, pnt = -1;
  for (int k = 0; k < NTL + 1; k++) {
    int mt = -1, nt = -1;
    if (k < NTL) {
      int G = k * GRID + wg; int g = (G & 7) * (MT_N * NT_N / 8) + (G >> 3);
      int grp = g / (GM * MT_N), r = g % (GM * MT_N);
      nt = grp * GM + (r % GM); mt = r / GM;
      if (flags & 32) { int x = wg & 7, i = wg >> 3; mt = 4 * x + (i >> 3); nt = 8 * k + (i & 7); }   // row-band map: all XCDs on the same 8 token tiles
      if (flags & 64) { int x = wg & 7, i = wg >> 3; mt = 4 * x + (i & 3); nt = 8 * k + (i >> 2); }
    }
    const char* wb = W + (long)mt * 256 * K + (long)w * 64 * K;    // wave's 64 weight rows (K bytes each), contiguous
    const char* xb = X + (long)nt * 256 * K;                      // tile's 256 token rows
    for (int t = 0; t < KT; t++) {
      if (k < NTL && sched != 3) {
        #pragma unroll
        for (int i = 0; i < 8; i++) {
          bw[t & 1][i] = ld(wb + (long)(t * 8 + i) * 1024 + l * 16);   // preshuffled: 1 KB contiguous per load
          bx[t & 1][i] = ld(xb + (long)(w * 64 + i * 8) * K + t * 128 + (l >> 3) * K + (l & 7) * 16);
        }
        if (t > 0) {
          #pragma unroll
          for (int i = 0; i < 8; i++) acc ^= bw[(t - 1) & 1][i] + bx[(t - 1) & 1][i];
        }
      }
      if ((sched == 4 || sched == 5) && grpB && t == KT / 2 && pmt >= 0) {   // group B: previous tile's stores in one burst at mid-tile
        for (int s = 0; s < 32; s++) {
          int tok = s * 8 + (l >> 3);
          st(Y + ((long)pnt * 256 + tok) * (2 * M) + pmt * 512 + w * 128 + (l & 7) * 16, acc, flags);
        }
      }
      if (sched == 1 && pmt >= 0) {   // previous tile's stores spread over this tile's K steps
        for (int s = (t * 32) / KT; s < ((t + 1) * 32) / KT; s++) {
          int tok = s * 8 + (l >> 3);
          char* p = Y + ((long)pnt * 256 + tok) * (2 * M) + pmt * 512 + w * 128 + (l & 7) * 16;
          st(p, acc, flags);
        }
      }
    }
    if (k < NTL && sched != 3) {
      #pragma unroll
      for (int i = 0; i < 8; i++) acc ^= bw[(KT - 1) & 1][i] + bx[(KT - 1) & 1][i];
    }
    if ((sched == 4 || sched == 5) && k < NTL) { }   // stores issued inside the K loop (see below)
    if ((sched == 0 || sched == 3 || ((sched == 4 || sched == 5) && !grpB)) && k < NTL) {
      for (int s = 0; s < 32; s++) {
        int tok = s * 8 + (l >> 3);
        char* p = Y + ((long)nt * 256 + tok) * (2 * M) + mt * 512 + w * 128 + (l & 7) * 16;
        if (flags & 8) p = Y + ((long)(k * GRID + wg) * 4 + w) * 32768 + s * 1024 + l * 16;   // contiguous 32 KB per wave per tile
        if (flags & 128) p = Y + ((long)nt * 256 + w * 64 + s * 2 + (l >> 5)) * (2 * M) + mt * 512 + (l & 31) * 16;   // 2 rows x 512 B per instruction (wave owns 64 token rows)
        if (flags & 256) p = Y + ((long)nt * 256 + w * 64 + s * 2 + (l >> 5)) * (2 * M) + mt * 512 + ((l & 31) ^ ((s & 3) << 3)) * 16;   // same, 128 B chunks rotated
        if (flags & 16) p = Y + ((long)nt * 256 + s * 8 + (l >> 3)) * (2 * M) + mt * 512 + w * 128 + (l & 7) * 16 - (long)(s * 8 + (l >> 3)) * (2 * M) + (long)(s * 8 + (l >> 3)) * 512 + (long)nt * 0;  // unused
        st(p, acc, flags);
      }
    }
    pmt = mt; pnt = nt;
  }
  if (acc.x == 0x7fffffff && acc.y == 0x12345) sink[0] = acc.z + lds[l];
  unsigned long long t1 = __builtin_amdgcn_s_memtime(), r1 = __builtin_amdgcn_s_memrealtime();
  if (threadIdx.x == 0) { clk[2 * wg] = t1 - t0; clk[2 * wg + 1] = r1 - r0; }
}

int main(int argc, char** argv) {
  int sched = atoi(argv[1]), flags = atoi(argv[2]), reps = argc > 3 ? atoi(argv[3]) : 200;
  int nslot = 16;   // rotate inputs and outputs over slots (> 256 MB) so nothing stays in MALL between launches
  std::vector<char*> W(nslot), X(nslot), Y(nslot);
  for (int s = 0; s < nslot; s++) {
    hipMalloc(&W[s], (size_t)M * K); hipMalloc(&X[s], (size_t)N * K); hipMalloc(&Y[s], (size_t)M * N * 2);
    hipMemset(W[s], 1, (size_t)M * K); hipMemset(X[s], 2, (size_t)N * K);
  }
  unsigned long long* clk; int* sink; hipMalloc(&clk, GRID * 16); hipMalloc(&sink, 64);
  hipFuncSetAttribute((const void*)mix, hipFuncAttributeMaxDynamicSharedMemorySize, 160 * 1024);
  hipEvent_t e0, e1; hipEventCreate(&e0); hipEventCreate(&e1);
  std::vector<float> ts;
  for (int r = 0; r < reps + 10; r++) {
    int s = r % nslot;
    hipEventRecord(e0);
    for (int q = 0; q < 8; q++) {
      int s2 = (s + q) % nslot;
      mix<<<GRID, 256, 160 * 1024>>>(W[s2], X[s2], Y[s2], sched, flags, clk, sink);
    }
    hipEventRecord(e1); hipEventSynchronize(e1);
    float ms; hipEventElapsedTime(&ms, e0, e1); if (r >= 10) ts.push_back(ms * 1000 / 8);
  }
  std::sort(ts.begin(), ts.end());
  std::vector<unsigned long long> h(GRID * 2); hipMemcpy(h.data(), clk, GRID * 16, hipMemcpyDeviceToHost);
  double cyc = 0, rt = 0; int n = 0;
  for (int i = 0; i < GRID; i++) if (h[2 * i + 1]) { cyc += h[2 * i]; rt += h[2 * i + 1]; n++; }
  printf("MB sched=%d flags=%d us=%.2f (p10 %.2f p90 %.2f) wg_cycles=%.0f wg_us=%.2f clk_mhz=%.0f\n", sched, flags, ts[ts.size() / 2],
         ts[ts.size() / 10], ts[ts.size() * 9 / 10], cyc / n, rt / n / 100.0, cyc / (rt / 100.0));
  return 0;
}
