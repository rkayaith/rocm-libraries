// lb.cpp: host for lbgen.py kernels. usage: lb CO W ITERS U BYTES_PER_INSTR [reps]
// Launches 256 workgroups x 64W threads (one per CU: 160 KB LDS), prints median kernel us, median per-wave cycles (s_memtime),
// clock (memtime / memrealtime x 100 MHz) and bytes per CU per cycle.
#include <hip/hip_runtime.h>
#include <cstdio>
#include <cstdlib>
#include <vector>
#include <algorithm>
#define CK(x) do { hipError_t e_ = (x); if (e_ != hipSuccess) { printf("err %s line %d\n", hipGetErrorString(e_), __LINE__); exit(1); } } while (0)
int main(int argc, char** argv) {
  const char* co = argv[1]; int W = atoi(argv[2]); unsigned iters = atoi(argv[3]); int U = atoi(argv[4]); int bpi = atoi(argv[5]);
  int reps = argc > 6 ? atoi(argv[6]) : 7; int grid = getenv("LBGRID") ? atoi(getenv("LBGRID")) : 256;
  hipModule_t mod; hipFunction_t fn;
  CK(hipModuleLoad(&mod, co)); CK(hipModuleGetFunction(&fn, mod, "lb"));
  size_t inb = (size_t)(getenv("LBGRID") ? 1088 : 1088) << 20; if (getenv("LBBIG")) inb = (size_t)8 * 128 << 20; inb += 64 << 20;
  char* in; unsigned* out; CK(hipMalloc(&in, inb)); CK(hipMalloc(&out, 256 * 16 * 16));
  CK(hipMemset(in, 1, inb));
  struct { void* a; void* b; unsigned n; unsigned pad; } args = {in, out, iters, 0};
  size_t sz = 24; void* cfg[] = {HIP_LAUNCH_PARAM_BUFFER_POINTER, &args, HIP_LAUNCH_PARAM_BUFFER_SIZE, &sz, HIP_LAUNCH_PARAM_END};
  hipEvent_t a, b; CK(hipEventCreate(&a)); CK(hipEventCreate(&b));
  std::vector<double> us, cyc, clk;
  for (int r = 0; r < reps + 1; r++) {
    CK(hipMemset(out, 0, 256 * 16 * 16));
    CK(hipEventRecord(a)); CK(hipModuleLaunchKernel(fn, grid, 1, 1, 64 * W, 1, 1, 0, 0, nullptr, cfg)); CK(hipEventRecord(b));
    CK(hipEventSynchronize(b)); float ms; CK(hipEventElapsedTime(&ms, a, b));
    std::vector<unsigned> h(256 * 16 * 4); CK(hipMemcpy(h.data(), out, h.size() * 4, hipMemcpyDeviceToHost));
    std::vector<double> c, f;
    for (int g = 0; g < grid; g++) for (int w = 0; w < W; w++) {
      unsigned* p = &h[(g * 16 + w) * 4]; double mt = p[0] + 4294967296.0 * p[1], rt = p[2] + 4294967296.0 * p[3];
      c.push_back(mt); f.push_back(mt / rt * 100.0);
    }
    std::sort(c.begin(), c.end()); std::sort(f.begin(), f.end());
    if (r) { us.push_back(ms * 1000); cyc.push_back(c[c.size() / 2]); clk.push_back(f[f.size() / 2]); }
  }
  std::sort(us.begin(), us.end()); std::sort(cyc.begin(), cyc.end()); std::sort(clk.begin(), clk.end());
  double bytes_cu = (double)W * iters * U * bpi, mc = cyc[cyc.size() / 2];
  printf("us %.1f cycles %.0f MHz %.0f B/clk/CU %.2f GB/s %.0f\n", us[us.size() / 2], mc, clk[clk.size() / 2], bytes_cu / mc,
         bytes_cu * grid / (us[us.size() / 2] * 1e3));
  return 0;
}
