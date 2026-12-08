# hazyaml: tested minimal benchmark reproducer

DONE: [repro.yaml](repro.yaml) generates one valid gfx950 MXFP8 subtile solution, assembles its kernel, and passes the branch-built TensileLite client's full-element validation on physical GPU 7 of `smci355-ccs-aus-n15-17.cs-aus.dcgpu`. The exact generated assembly contains **four** start-parity `v_perm_b32` fix-ups immediately followed by the consuming `v_mfma_scale_f32_16x16x128_f8f6f4`, with zero independent instructions in between. This reproduces the reported instruction-spacing pattern; the client did not report a numerical failure.

## Exact tested inputs and source provenance

hipBLASLt descriptor dimensions are **M=4096, N=32, K=1280**, with batch count 1 (`Exact: [4096, 32, 1, 1280]`), TransposeA=true and TransposeB=false. These are descriptor dimensions, not PyTorch operand dimensions. The solution specifies `MatrixInstruction: [16, 16, 128, 1, 1, 1, 2, 2, 1]`, `DepthU: 256`, and `UseSubtileImpl: true`; resolved macro tile is 32×32, MIWaveTile=[1,2], MIWaveGroup=[2,1], and 128 threads. [solution.yaml](solution.yaml) preserves the complete resolved solution.

Generator and C++ client source: `ROCm/rocm-libraries`, branch `users/liu-yiqian/subtile-lsu-odd-wavetile`, exact revision **0dc576dd7fcbe34f99044e09748805557abd2e05**. Sources came from exact Git archives; no generator or client source was modified. The final [source audit](source-audit.json) compares all 1,349 recorded runtime/build source files against [source-manifest.json](source-manifest.json), with zero differences. Tests, CustomKernels, unrelated device-library logic and prototypes are outside that manifest. The archive's CMake inputs include the branch's library/experimental and shared/stinkytofu sources.

Environment: immutable image `sha256:04d8773313bfc2661b799a554a024c67d0109964c7cddc2fc3bb5fc4f7e5fcb8`, casefix/mi355 complete ROCm 10.3.0.dev0 from CI run 46930039836 and TheRock 38faae63e02b7050279a6897528409631a50b700, mounted read-only at `/opt/rocm`. The Python generator imports the branch's tensilelite package and the shared CI-installed rocisa extension. The client reports `5.0.0+g0dc576dd7fcbe34f99044e09748805557abd2e05`; [ldd evidence](client-ldd.txt) confirms its host library is `/workspace/client-build/tensilelite/libtensilelite-host.so.1`, built from this branch, while ROCm dependencies resolve under `/opt/rocm`. [python-versions.txt](python-versions.txt) records the independent venv. No CPATH, AITER_HIPBLASLT_PATH or HIPBLASLT_TENSILE_LIBPATH was set.

YAML SHA256: `f271cac0efc1bccfc6c9c178e07bff26150f9f4d0993631f10051d9da040a37c`.

## Exact commands and results

Commands below ran inside task-owned container `rkayaith-aiter-custom-hipblaslt-image-proto-fullci-hazyaml`, with `/workspace/source` holding the exact source archives. The container exposes only GPU 7's card33/renderD160 plus /dev/kfd, sets `ROCR_VISIBLE_DEVICES=GPU-4daedddd5ac80103`, derived from KFD unique_id 5597655329648673027, and sets `HIP_VISIBLE_DEVICES=0`. The actual UUID is recorded in RESOURCES.md; physical GPU 7 is logical device 0 in the container.

```bash
source /venv/bin/activate
export PATH=/venv/bin:/opt/rocm/bin:/opt/rocm/llvm/bin:$PATH
export ROCM_PATH=/opt/rocm HIP_PATH=/opt/rocm
export LD_LIBRARY_PATH=/opt/rocm/lib:/opt/rocm/lib/rocm_sysdeps/lib:/opt/rocm/llvm/lib:/opt/rocm/lib/host-math/lib
export PYTHONPATH=/workspace/source/projects/hipblaslt/tensilelite:/opt/rocm/share/hipblaslt/tensilelite
cmake --preset tensilelite -S /workspace/source/projects/hipblaslt -B /workspace/client-build -DGPU_TARGETS=gfx950 -DHIPBLASLT_ENABLE_THEROCK=ON -DTHEROCK_TOOLCHAIN_ROOT=/opt/rocm -DTENSILELITE_SOURCE_REVISION=0dc576dd7fcbe34f99044e09748805557abd2e05
cmake --build /workspace/client-build --target tensilelite-client --parallel 12
python /workspace/source/projects/hipblaslt/tensilelite/tensilelite/bin/Tensile /workspace/repro.yaml /workspace/tested-final --gpu-targets gfx950 --build-only
/opt/rocm/bin/amd-smi process -g 0000:f5:00.0 --json
cat /sys/bus/pci/devices/0000:f5:00.0/gpu_busy_percent /sys/bus/pci/devices/0000:f5:00.0/mem_info_vram_used
python /workspace/source/projects/hipblaslt/tensilelite/tensilelite/bin/Tensile /workspace/repro.yaml /workspace/tested-final --gpu-targets gfx950 --prebuilt-client /workspace/client-build/tensilelite/client/tensilelite-client --use-cache
```

CMake configure and client build exited 0; the build reached 100%. [tested-final-build.log](tested-final-build.log) records one valid solution and `Actual Solutions: 1 / 1 after KernelWriter`, successful assembly/linking, and build-only exit 0. The validation command reused that exact output and exited 0. [validation.log](validation.log) records the exact problem `(4096,32,1,1280)`, `PASSED`, `ERR2=0`, `ERR=0`, and `clientExit=0 (PASS)`. `NumElementsToValidate: -1` requests all 131,072 output elements. The reported client time is 22.799 µs; this correctness run is not a paired performance comparison.

A clean standalone generation/validation can also use the same last command with a fresh output directory and without `--use-cache`; the two-stage form above is the exact tested command sequence. To scan the preserved source, run `python scan.py generated/*.s` from this deliverable directory.

## Exact committed assembly and every site

Exact filename: `Cijk_Alik_Bljk_F8BS_MXAE8B32_MXBE8B32_BH_UserArg05a7rrv2VXkwLt-d9elJ7RroXGI3xDpS-ppSzq9q8Ns=.s`. [Committed assembly at its immutable source commit](https://github.com/ROCm/rocm-libraries/blob/c941122d9a93c665d38aad8be1fd43a39ef91bec/projects/hipblaslt/prototypes/mxfp8-proto/hazyaml/generated/Cijk_Alik_Bljk_F8BS_MXAE8B32_MXBE8B32_BH_UserArg05a7rrv2VXkwLt-d9elJ7RroXGI3xDpS-ppSzq9q8Ns=.s), SHA256 **f7530478e05b8fc58ff21f04df0f1e67d1af198826d854dd6c65ed9f2fed947b**. The file is copied byte-for-byte from the generated `tested-final` cache without renaming, editing, reformatting, or inserting instructions. Its hash was identical before validation, after validation and after local transfer. [generated-source.json](generated-source.json) records the complete original cache path and code-object hash; [sites.json](sites.json) records each exact instruction string and its one-based line numbers.

Every link below targets the identical assembly text in source commit `c941122d9a93c665d38aad8be1fd43a39ef91bec`. Each MFMA reads the scale VGPR written on the immediately preceding line.

| Site | v_perm_b32 line | Consuming v_mfma_scale line | Independent intervening instructions |
| --- | --- | --- | --- |
| 1 | [2184](https://github.com/ROCm/rocm-libraries/blob/c941122d9a93c665d38aad8be1fd43a39ef91bec/projects/hipblaslt/prototypes/mxfp8-proto/hazyaml/generated/Cijk_Alik_Bljk_F8BS_MXAE8B32_MXBE8B32_BH_UserArg05a7rrv2VXkwLt-d9elJ7RroXGI3xDpS-ppSzq9q8Ns=.s#L2184) | [2185](https://github.com/ROCm/rocm-libraries/blob/c941122d9a93c665d38aad8be1fd43a39ef91bec/projects/hipblaslt/prototypes/mxfp8-proto/hazyaml/generated/Cijk_Alik_Bljk_F8BS_MXAE8B32_MXBE8B32_BH_UserArg05a7rrv2VXkwLt-d9elJ7RroXGI3xDpS-ppSzq9q8Ns=.s#L2185) | 0 |
| 2 | [2266](https://github.com/ROCm/rocm-libraries/blob/c941122d9a93c665d38aad8be1fd43a39ef91bec/projects/hipblaslt/prototypes/mxfp8-proto/hazyaml/generated/Cijk_Alik_Bljk_F8BS_MXAE8B32_MXBE8B32_BH_UserArg05a7rrv2VXkwLt-d9elJ7RroXGI3xDpS-ppSzq9q8Ns=.s#L2266) | [2267](https://github.com/ROCm/rocm-libraries/blob/c941122d9a93c665d38aad8be1fd43a39ef91bec/projects/hipblaslt/prototypes/mxfp8-proto/hazyaml/generated/Cijk_Alik_Bljk_F8BS_MXAE8B32_MXBE8B32_BH_UserArg05a7rrv2VXkwLt-d9elJ7RroXGI3xDpS-ppSzq9q8Ns=.s#L2267) | 0 |
| 3 | [2351](https://github.com/ROCm/rocm-libraries/blob/c941122d9a93c665d38aad8be1fd43a39ef91bec/projects/hipblaslt/prototypes/mxfp8-proto/hazyaml/generated/Cijk_Alik_Bljk_F8BS_MXAE8B32_MXBE8B32_BH_UserArg05a7rrv2VXkwLt-d9elJ7RroXGI3xDpS-ppSzq9q8Ns=.s#L2351) | [2352](https://github.com/ROCm/rocm-libraries/blob/c941122d9a93c665d38aad8be1fd43a39ef91bec/projects/hipblaslt/prototypes/mxfp8-proto/hazyaml/generated/Cijk_Alik_Bljk_F8BS_MXAE8B32_MXBE8B32_BH_UserArg05a7rrv2VXkwLt-d9elJ7RroXGI3xDpS-ppSzq9q8Ns=.s#L2352) | 0 |
| 4 | [2403](https://github.com/ROCm/rocm-libraries/blob/c941122d9a93c665d38aad8be1fd43a39ef91bec/projects/hipblaslt/prototypes/mxfp8-proto/hazyaml/generated/Cijk_Alik_Bljk_F8BS_MXAE8B32_MXBE8B32_BH_UserArg05a7rrv2VXkwLt-d9elJ7RroXGI3xDpS-ppSzq9q8Ns=.s#L2403) | [2404](https://github.com/ROCm/rocm-libraries/blob/c941122d9a93c665d38aad8be1fd43a39ef91bec/projects/hipblaslt/prototypes/mxfp8-proto/hazyaml/generated/Cijk_Alik_Bljk_F8BS_MXAE8B32_MXBE8B32_BH_UserArg05a7rrv2VXkwLt-d9elJ7RroXGI3xDpS-ppSzq9q8Ns=.s#L2404) | 0 |

Four-line snippet from `Cijk_Alik_Bljk_F8BS_MXAE8B32_MXBE8B32_BH_UserArg05a7rrv2VXkwLt-d9elJ7RroXGI3xDpS-ppSzq9q8Ns=.s`, exact lines 2183–2186:

```asm
s_waitcnt lgkmcnt(0)                               // Wait for LR to complete
v_perm_b32 v19, v19, v19, v13                      // scaleMXSA[group0]: start-parity byte fix-up
v_mfma_scale_f32_16x16x128_f8f6f4 acc[0:3], v[20:27], v[36:43], acc[0:3], v19, v69 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[0,0] += A[0,K=0] * B[0,K=0]
s_waitcnt vmcnt(0)                                 // Wait GR (per-subIterK): A=0 B=0 SA=0 SB=0
```

The bug report requires two independent instructions after the scale VGPR write; each of these four sites has zero.

## Minimization and frontend checks

[minimization.json](minimization.json) records nine successive parameter-removal builds, each using the branch's Tensile YAML frontend, producing one assembly kernel and exiting 0. Removed SourceSwap, WorkAssignment, PrefetchLocalRead, ScheduleIterAlg, KernelLanguage and StaggerU retained ten sites. Removing PrefetchGlobalRead uses the default PGR=1 and reduces the site count to four; removing DirectToLds and TileProcessingStrategy retains those four. Thus the original PGR=2/StreamK/direct-to-LDS choices are unnecessary for reproducing the spacing defect. All three remaining solution keys specify the requested subtile matrix instruction, DepthU and implementation. Global parameters retain full validation, random inputs and scales, the reference tests' host pre-swizzled scale format, preserved build files and rejection diagnostics.

TransposeB=false must remain explicit: omitting it selects the frontend's default true and rejects the candidate with `No TLU=1 subtile geometry for dtype F8`. The YAML was corrected and regenerated in the fresh `tested-final` output directory. No generator change was made, and the accepted final YAML has no rejected keys.

## Resource completion

The disk checkpoint was cleared: root available bytes were 134,634,393,600 at resume and 412,461,076,480 after completion, both above the 50 GiB floor. Physical GPU 7 passed the immediate pre-run and post-run checks with no owning process, 0% activity and baseline VRAM 297,852,928 bytes; [pre-run](pre-run-gpu7-processes.json) and [post-run](post-run-gpu7-processes.json) evidence is committed. GPU 6 and foreign containers were untouched.

The owning container was stopped and `docker inspect --format '{{.State.Running}}'` returned **false**. Own source/build artifacts remain under `/dev/shm/rkayaith-hazyaml-20261208`; shared image/prefix remain unchanged. [RESOURCES.md](RESOURCES.md) records resource ownership and final state.
