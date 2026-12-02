# asmlab capture and replay harness

Capture a single HIP module launch, edit its assembly, then replay it with the
captured ABI and fresh production-style buffers. The core capture/replay and
layout fixture code is copied from the validated asmlab and develop-chain
harnesses; only SPDX comment headers are added. Full capture buffers, external
AITER/vLLM/benchmark sources, and generated code objects are not bundled.

This harness needs a ROCm PyTorch environment, MI355X / gfx950 with one visible
GPU, compatible AITER/vLLM, and `coda_benchmark.runner.run_graph_benchmarks`.
The original fixture defaults to PyTorch `Y[32,1152] = X[32,5120] @ W[1152,5120].T`
(hipBLASLt descriptor m=1152, n=32, k=5120). Case-study wrappers set T explicitly.
Install matching hipBLASLt headers, host/device libraries and CMake files at
`/opt/rocm`; build rocisa before generating fresh assembly.

Run from the repository root, replacing the source and result paths:

```sh
ASMLAB="$PWD/projects/hipblaslt/prototypes/mxfp8-proto/asmlab"
AITER_SOURCE=<aiter-source>
VLLM_SOURCE=<vllm-source>
BENCHMARK_SOURCE=<benchmark-source>
CAP=<new-capture-directory>
export PYTHONPATH="$ASMLAB/scripts:$AITER_SOURCE:$VLLM_SOURCE:$BENCHMARK_SOURCE${PYTHONPATH:+:$PYTHONPATH}"
export LD_LIBRARY_PATH="/opt/rocm/lib:/opt/rocm/lib/rocm_sysdeps/lib${LD_LIBRARY_PATH:+:$LD_LIBRARY_PATH}"
export ASMLAB_BUILD=<assembly-build-cache>
unset CPATH AITER_HIPBLASLT_PATH HIPBLASLT_TENSILE_LIBPATH
bash "$ASMLAB/shim/build.sh"
ASMLAB_DIR="$CAP" ASMLAB_RE='^Cijk_' LD_PRELOAD="$ASMLAB/shim/libasmlab_shim.so" \
  python3 "$ASMLAB/scripts/capture.py" "$CAP" hipbmm --data probe
python3 "$ASMLAB/scripts/replay.py" check "base=$CAP" --repeat 20
python3 "$ASMLAB/scripts/replay.py" time "base=$CAP:<base.s>" "edit=$CAP:<edit.s>" \
  --num 30 --passes 2 --slots 72 --out <timing.json>
python3 "$ASMLAB/scripts/replay.py" check "negative=$CAP+neg" --repeat 20
```

Capture FlyDSL with backend `flydsl` and `ASMLAB_RE='mxscale|flydsl'`.
Set `TUNE_HIPBLASLT_USO=0 TENSILE_STREAMK_FIXED_GRID=144` before capture for
the T32 DU256 chain, or grid72 for DU512. Variant syntax is
`LABEL=CAPDIR[:CODE][+neg][@reused]`; edited assembly must match the capture's
kernarg layout, geometry and split assignment. `ASMLAB_BUILD` overrides the
historical `/workspace/results/build` cache default in the unchanged core.

The timer keeps 72 rotating weights (405 MiB), two traversals, five warmups,
30 samples of five graph replays and forward/reverse passes. `--quick` uses
ten samples. Check mode enforces the strict relative-L2/per-element bounds,
20-launch determinism and comparison with the captured output. A wrong-scale
negative must fail. This consolidation performs CPU syntax and assembly-byte
checks; it does not claim a new runtime result.
