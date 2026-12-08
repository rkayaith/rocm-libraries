# Tested YAML reproducers for two subtile MXFP8 rejections

Both requested configurations reproduce their exact rejection with the unmodified branch's Tensile YAML frontend. Three nearby configurations complete `--build-only` successfully. All work was CPU only; the task-owned container has no `/dev/kfd` or `/dev/dri`, no device passthrough and no privileged mode. No GPU validation or performance claim is made.

## Source and environment

Generator: `ROCm/rocm-libraries`, `users/liu-yiqian/subtile-lsu-odd-wavetile` at **0dc576dd7fcbe34f99044e09748805557abd2e05**. The source was reconstructed from the exact archived sources used by [hazyaml](../hazyaml/RESULTS.md); [source-manifest.json](source-manifest.json) and [source-audit.json](source-audit.json) verify all 1,349 recorded generator/build files against their hashes with zero differences. The import audit confirms that `tensilelite` comes from `/workspace/source/projects/hipblaslt/tensilelite`, while `rocisa` comes from the shared CI installation under `/opt/rocm/share/hipblaslt/tensilelite`. No source changes, guard bypasses or substitute generator were used.

Host: `smci355-ccs-aus-n15-17.cs-aus.dcgpu`. Own container: `rkayaith-aiter-custom-hipblaslt-image-proto-fullci-rejyaml`. Immutable image: `sha256:04d8773313bfc2661b799a554a024c67d0109964c7cddc2fc3bb5fc4f7e5fcb8`. Shared complete ROCm 10.3.0.dev0 from CI run 46930039836 is mounted read-only at `/opt/rocm`. Own source, output and venv directories are under `/dev/shm/rkayaith-rejyaml-20261208`; [container-audit.json](container-audit.json), [python-versions.txt](python-versions.txt) and [RESOURCES.md](RESOURCES.md) preserve the environment and ownership evidence. One persistent SSH session and its ControlMaster transport were reused.

All matrix sizes below are **hipBLASLt descriptor dimensions**, with YAML `Exact: [M, N, batch, K]`. They are not PyTorch operand dimensions. The minimal benchmark descriptions retain the reference test's F8 inputs, B output, S accumulation, TN descriptors, MX block size 32, host pre-swizzled scales and rejection diagnostics. Bias, activation, StreamK, direct-to-LDS, non-temporal flags and scheduling overrides from the FlyDSL-shaped JSON requests are unnecessary for these rejections.

## Commands

These commands ran inside the own container, from `/workspace`:

```bash
python3 -m venv /venv
source /venv/bin/activate
export PATH=/venv/bin:/opt/rocm/bin:/opt/rocm/llvm/bin:$PATH
export ROCM_PATH=/opt/rocm HIP_PATH=/opt/rocm
export LD_LIBRARY_PATH=/opt/rocm/lib:/opt/rocm/lib/rocm_sysdeps/lib:/opt/rocm/llvm/lib:/opt/rocm/lib/host-math/lib
export PYTHONPATH=/workspace/source/projects/hipblaslt/tensilelite:/opt/rocm/share/hipblaslt/tensilelite
python -m pip install pyyaml msgpack pandas joblib tqdm rich simplejson > /workspace/install.log 2>&1
```

No `CPATH`, `AITER_HIPBLASLT_PATH` or `HIPBLASLT_TENSILE_LIBPATH` was set. The exact per-run commands and exit codes are also in [results.json](results.json). `--build-only` skips benchmark execution, result collection, LibraryLogic and LibraryClient; no GPU device is available to the container.

## 1. MT64×48×256: tensor B GR K-partition guard

Descriptor M=1152, N=512, K=5120. `MatrixInstruction` resolves to MIWaveTile=[1,3], MIWaveGroup=[4,1], four waves, and macro tile 64×48. [reject-gr.yaml](reject-gr.yaml):

```yaml
# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
GlobalParameters:
  NumElementsToValidate: -1
  DataInitTypeA: 3
  DataInitTypeB: 3
  DataInitTypeMXSA: 3
  DataInitTypeMXSB: 3
  MXScaleFormat: 1
  KeepBuildTmp: true
  PrintSolutionRejectionReason: true
BenchmarkProblems:
  - - OperationType: GEMM
      DataType: F8
      DestDataType: B
      ComputeDataType: S
      HighPrecisionAccumulate: true
      TransposeA: true
      TransposeB: false
      Batched: true
      MXBlockA: 32
      MXBlockB: 32
    - ForkParameters:
        - MatrixInstruction: [[16, 16, 128, 1, 1, 1, 3, 4, 1]]
        - DepthU: [256]
        - UseSubtileImpl: [true]
        - GlobalReadVectorWidthB: [16]
      BenchmarkFinalParameters:
        - ProblemSizes:
            - Exact: [1152, 512, 1, 5120]
```

Exact command:

```bash
python source/projects/hipblaslt/tensilelite/tensilelite/bin/Tensile reject-gr.yaml /workspace/reject-gr --gpu-targets gfx950 --build-only > reject-gr.log 2>&1; echo $? > reject-gr.exit
```

Observed output excerpt from [reject-gr.log](reject-gr.log), exit **255**:

```text
reject: UseSubtileImpl=1 hits the subtile GR K-partition bug on tensor B: loadRatioGR=2.0 with localSubtileGrid=[3, 2] (M-subtile count 3 is not a multiple of loadRatioGR and there is more than one K-partition)
# Actual Solutions: 0 / 1 after SolutionStructs
Tensile::FATAL: Your parameters resulted in 0 valid solutions.
```

The rejection is raised in [Validators/Subtile.py, lines 170–198](https://github.com/ROCm/rocm-libraries/blob/0dc576dd7fcbe34f99044e09748805557abd2e05/projects/hipblaslt/tensilelite/tensilelite/SolutionStructs/Validators/Subtile.py#L170-L198), specifically lines 191–196. Its predicate and overlap explanation are in [lines 23–34](https://github.com/ROCm/rocm-libraries/blob/0dc576dd7fcbe34f99044e09748805557abd2e05/projects/hipblaslt/tensilelite/tensilelite/SolutionStructs/Validators/Subtile.py#L23-L34): `loadRatioGR > 1`, more than one local K partition, and a per-wave subtile count indivisible by the load ratio. The validator is called after the tensor DepthU and macro tile fields are available in [Solution.py, lines 5207–5210](https://github.com/ROCm/rocm-libraries/blob/0dc576dd7fcbe34f99044e09748805557abd2e05/projects/hipblaslt/tensilelite/tensilelite/SolutionStructs/Solution.py#L5207-L5210). For tensor B, the three free-dimension subtiles and two K partitions with load ratio 2 hit that predicate.

Nearby accepted configurations exist. Changing **only** MIWaveTile N from 3 to 4 produces MT64×64×256 and builds successfully: [nearby-gr-tile64.yaml](nearby-gr-tile64.yaml), [resolved solution](nearby-gr-tile64-solution.yaml), [log](nearby-gr-tile64.log). The descriptor problem, MIWaveGroup=[4,1], GRVWB=16 and DepthU=256 stay the same; the per-wave N tile count becomes even.

The **same MT64×48** also builds with DepthU=128, PrefetchGlobalRead=2 and GlobalReadVectorWidthB=8: [nearby-gr-du128-gr8.yaml](nearby-gr-du128-gr8.yaml), [resolved solution](nearby-gr-du128-gr8-solution.yaml), [log](nearby-gr-du128-gr8.log). Its resolved `_DualPeriodMXFP8` is true. The shorter K tile removes the second local data K partition; PGR2 enables the dual-period path, and GRVWB8 satisfies the vector-count divisibility gate. This changes the requested K tile and prefetching.

GRVWB8 **alone** at DepthU=256 still rejects with the original `loadRatioGR=2.0`, `localSubtileGrid=[3, 2]` text: [nearby-gr.yaml](nearby-gr.yaml), [log](nearby-gr.log), exit 255. DepthU128/PGR2 with GRVWB16 clears that guard but rejects with `totalVectorsB 384 % NumThreads 256 != 0`, followed by `No valid DepthU found`: [nearby-gr-du128.yaml](nearby-gr-du128.yaml), [log](nearby-gr-du128.log), exit 255. Thus lowering the requested read width alone does not change the branch's cooperative-load geometry enough to accept the original MT64×48×256.

## 2. MT32×64×128: dual-period partition requirement

Descriptor M=4096, N=128, K=1280. `MatrixInstruction` resolves to MIWaveTile=[1,2], MIWaveGroup=[2,2], four waves, and macro tile 32×64. PrefetchGlobalRead=2 is required to select the candidate path that emits this precise diagnostic. [reject-du.yaml](reject-du.yaml):

```yaml
# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
GlobalParameters:
  NumElementsToValidate: -1
  DataInitTypeA: 3
  DataInitTypeB: 3
  DataInitTypeMXSA: 3
  DataInitTypeMXSB: 3
  MXScaleFormat: 1
  KeepBuildTmp: true
  PrintSolutionRejectionReason: true
BenchmarkProblems:
  - - OperationType: GEMM
      DataType: F8
      DestDataType: B
      ComputeDataType: S
      HighPrecisionAccumulate: true
      TransposeA: true
      TransposeB: false
      Batched: true
      MXBlockA: 32
      MXBlockB: 32
    - ForkParameters:
        - MatrixInstruction: [[16, 16, 128, 1, 1, 1, 2, 2, 2]]
        - DepthU: [128]
        - UseSubtileImpl: [true]
        - PrefetchGlobalRead: [2]
      BenchmarkFinalParameters:
        - ProblemSizes:
            - Exact: [4096, 128, 1, 1280]
```

Exact command:

```bash
python source/projects/hipblaslt/tensilelite/tensilelite/bin/Tensile reject-du.yaml /workspace/reject-du --gpu-targets gfx950 --build-only > reject-du.log 2>&1; echo $? > reject-du.exit
```

Observed output excerpt from [reject-du.log](reject-du.log), exit **255**:

```text
reject: UseSubtileImpl=1 mxfp8 at DepthU=128 needs a dimension of at least 3 MFMA tiles per wave to partition (dual-period path), got MIWaveTile=[1, 2]; use a DepthU multiple of 256
# Actual Solutions: 0 / 1 after SolutionStructs
Tensile::FATAL: Your parameters resulted in 0 valid solutions.
```

The rejection is raised in [Solution.py, lines 1717–1733](https://github.com/ROCm/rocm-libraries/blob/0dc576dd7fcbe34f99044e09748805557abd2e05/projects/hipblaslt/tensilelite/tensilelite/SolutionStructs/Solution.py#L1717-L1733), specifically lines 1724–1730. Candidate selection and the partitionability test are in [lines 1691–1715](https://github.com/ROCm/rocm-libraries/blob/0dc576dd7fcbe34f99044e09748805557abd2e05/projects/hipblaslt/tensilelite/tensilelite/SolutionStructs/Solution.py#L1691-L1715): PGR2 and TN MXFP8 qualify as a dual-period candidate, but at least one MIWaveTile dimension must be >=3. MIWaveTile=[1,2] cannot partition; the ordinary subtile unit is two MFMA K tiles, so DepthU must be a multiple of 256. Without explicit PGR2, this would report the generic DepthU-multiple error instead of the requested dual-period explanation.

Changing **only DepthU from 128 to 256** accepts the configuration: [nearby-du.yaml](nearby-du.yaml), [resolved solution](nearby-du-solution.yaml), [log](nearby-du.log), exit 0. MT32×64, MIWaveTile=[1,2], MIWaveGroup=[2,2], PGR2 and descriptor problem stay the same. Its resolved `_DualPeriodMXFP8` is false; the K tile doubles and uses the ordinary single-period path.

## All nearby commands and output

[nearby-gr.yaml](nearby-gr.yaml), [nearby-gr.log](nearby-gr.log), exit **255**:

```bash
python source/projects/hipblaslt/tensilelite/tensilelite/bin/Tensile nearby-gr.yaml /workspace/nearby-gr --gpu-targets gfx950 --build-only > nearby-gr.log 2>&1; echo $? > nearby-gr.exit
```

```text
reject: UseSubtileImpl=1 hits the subtile GR K-partition bug on tensor B: loadRatioGR=2.0 with localSubtileGrid=[3, 2] (M-subtile count 3 is not a multiple of loadRatioGR and there is more than one K-partition)
# Actual Solutions: 0 / 1 after SolutionStructs
```

[nearby-du.yaml](nearby-du.yaml), [nearby-du.log](nearby-du.log), exit **0**:

```bash
python source/projects/hipblaslt/tensilelite/tensilelite/bin/Tensile nearby-du.yaml /workspace/nearby-du --gpu-targets gfx950 --build-only > nearby-du.log 2>&1; echo $? > nearby-du.exit
```

```text
# Actual Solutions: 1 / 1 after SolutionStructs
# Actual Solutions: 1 / 1 after KernelWriter
```

[nearby-gr-du128.yaml](nearby-gr-du128.yaml), [nearby-gr-du128.log](nearby-gr-du128.log), exit **255**:

```bash
python source/projects/hipblaslt/tensilelite/tensilelite/bin/Tensile nearby-gr-du128.yaml /workspace/nearby-gr-du128 --gpu-targets gfx950 --build-only > nearby-gr-du128.log 2>&1; echo $? > nearby-gr-du128.exit
```

```text
reject: totalVectorsB 384 % NumThreads 256 != 0
reject: No valid DepthU found
# Actual Solutions: 0 / 1 after SolutionStructs
```

[nearby-gr-du128-gr8.yaml](nearby-gr-du128-gr8.yaml), [nearby-gr-du128-gr8.log](nearby-gr-du128-gr8.log), exit **0**:

```bash
python source/projects/hipblaslt/tensilelite/tensilelite/bin/Tensile nearby-gr-du128-gr8.yaml /workspace/nearby-gr-du128-gr8 --gpu-targets gfx950 --build-only > nearby-gr-du128-gr8.log 2>&1; echo $? > nearby-gr-du128-gr8.exit
```

```text
# Actual Solutions: 1 / 1 after SolutionStructs
# Actual Solutions: 1 / 1 after KernelWriter
```

[nearby-gr-tile64.yaml](nearby-gr-tile64.yaml), [nearby-gr-tile64.log](nearby-gr-tile64.log), exit **0**:

```bash
python source/projects/hipblaslt/tensilelite/tensilelite/bin/Tensile nearby-gr-tile64.yaml /workspace/nearby-gr-tile64 --gpu-targets gfx950 --build-only > nearby-gr-tile64.log 2>&1; echo $? > nearby-gr-tile64.exit
```

```text
# Actual Solutions: 1 / 1 after SolutionStructs
# Actual Solutions: 1 / 1 after KernelWriter
```

## Link and resource verification

Both linked generator source files were fetched from GitHub at the full revision and compared byte-for-byte with the archived source; they match. The cited one-based ranges contain the exact diagnostics and conditions. All deliverable links resolve to files retained alongside this report. The own container was stopped after collecting evidence; final running-state and root free-space checks are recorded in RESOURCES.md. Shared image/prefix and other containers were untouched.
