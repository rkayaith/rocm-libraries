"""fly_dump.py T H1 H2 NAME... : compile + run FlyDSL kernelNames once at PyTorch [T, H1] x [H2, H1] (hipBLASLt M=H2 N=T
K=H1) with FLYDSL_DEBUG_DUMP_ASM (set FLYDSL_DUMP_DIR, FLYDSL_RUNTIME_ENABLE_CACHE=0) to obtain their ISA (from s4096b)."""
import os, sys
import torch
T_, H1_, H2_ = sys.argv[1:4]
os.environ.update(ASMLAB_T=T_, ASMLAB_H1=H1_, ASMLAB_H2=H2_)
import fixture
fixture.T, fixture.H2, fixture.H1 = int(T_), int(H2_), int(H1_)
fixture.setup_environment()
from aiter.ops.flydsl.batched_gemm_a8w8 import run_bmm_a8w8_mxfp8
fly, roles, fref, finfo = fixture.build('flydsl', 'probe', 1)
r = roles(0); X, SX, W, SW = r['X'], r['SX'], r['W'], r['SW']
T, K = X.shape; N = W.shape[0]
for name in sys.argv[4:]:
    out = torch.empty((T, N), dtype=torch.bfloat16, device='cuda')
    run_bmm_a8w8_mxfp8(X.view(T, 1, K), W.view(1, N, K), SX.view(torch.float8_e8m0fnu).view(T, 1, -1),
                       SW.view(torch.float8_e8m0fnu).view(1, N // 32, -1), out.view(T, 1, N),
                       kernel_name='flydsl_bmm_mxfp8_mfma_' + name)
    torch.cuda.synchronize()
    print(name, fixture.strict_check(out, fref)['ok'])
