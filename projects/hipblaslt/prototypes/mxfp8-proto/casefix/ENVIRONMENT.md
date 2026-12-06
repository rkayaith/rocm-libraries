# Complete CI ROCm environment

CI run 46930039836, TheRock `38faae63e02b7050279a6897528409631a50b700`, ROCm 10.3.0.dev0, rocm-libraries `e20e1a01de21200e6f926f13deddd8243dcd2d6c`, gfx950. All 297 generic/gfx950 component archives were downloaded and verified against their published SHA256 sums; the flattened installation contains 55,767 regular files. Every consumer uses `/opt/rocm`.

The derived base image removes every old `/opt/rocm*` prefix before mounting the complete CI installation. `/opt/rocm` and the isolated `/venv` use executable tmpfs mounts. The task-owned `/venv` capture quota was enlarged from 32 GiB to 128 GiB without restarting the container or changing library files; the host has 3 TiB RAM. The native payloads in the ROCm Python package roots are redirected to matching directories of the complete CI prefix; Python metadata remains available to TheRock torch bootstrap. This prevents wheel-packaged native runtimes from mixing with the selected CI runtime. The torch loaded-library and dependency audits verify the selected CI runtime and the absence of the image’s old ROCm prefix.

libamdhip64 SHA256: `c03542fced0c4af6711ca435d235fd2f93808504c7b300e5889bc7c1b47f468f`. libhipblaslt SHA256: `5a87cb012928af4c2d2e089b860deffb256e825fd9a78004048dfe021cb80fdd`. Installed file-manifest SHA256: `3194bf2ce49d773db3b1f414ac2cd7214f6aec4913cca535726b1a012dd09aa7`.

HIP compiler version 7.18.26473-0000000; AMD clang 24.0.0git, llvm-project `d196b6e0be625ae654e4d7e06bbeba0e380b51f4`.

TheRock torch is from the same UTC date as TheRock 38faae63 (2026-11-27). Torch sees physical GPU 5, BDF `0000:98:00.0`, exposed as logical GPU 0. AITER source revision is `78f416704fa989cc9db3765bcdccc10f89e8afb8` with the recorded immutable working-tree manifest; core, quantization and hipbsolgemm JIT modules were rebuilt with the CI compiler. Smoke tests pass strict FP32 checks for hipb_mm and the plain AITER FlyDSL call with its shipped vLLM config table. The new capture shim and paired full-rotation harness also pass.

| Package | Version | Exact wheel or source URL | SHA256 |
|---|---|---|---|
| torch | 2.16.0a0+rocm10.3.0a20261127 | https://nightly.repo.amd.com/rocm/pytorch/whl-next/torch/torch-2.16.0a0%2Brocm10.3.0a20261127-cp312-cp312-linux_x86_64.whl | c6b2ebefcb1bacca39f3972f987ee31b0081fe40ad8f8d79d880b8b35554227a |
| rocm | 10.3.0a20261127 | https://nightly.repo.amd.com/rocm/core/whl-next/rocm/rocm-10.3.0a20261127.tar.gz | 365e7576a5e79ccb8355abfc7bf74e1ab93c87ffd20e883807652bbe0bdbb454 |
| rocm-sdk-core | 10.3.0a20261127 | https://nightly.repo.amd.com/rocm/core/whl-next/rocm-sdk-core/rocm_sdk_core-10.3.0a20261127-py3-none-linux_x86_64.whl | a5581aa63abcf89d0d50267ec17009b6e09b9362ceabc396185136b12cb11e9a |
| rocm-sdk-libraries | 10.3.0a20261127 | https://nightly.repo.amd.com/rocm/core/whl-next/rocm-sdk-libraries/rocm_sdk_libraries-10.3.0a20261127-py3-none-linux_x86_64.whl | 59817de52896cf18e8957aac8dfb99c773c39b0b017bd714a1dec9950dcf5e62 |
| rocm-sdk-device-gfx950 | 10.3.0a20261127 | https://nightly.repo.amd.com/rocm/core/whl-next/rocm-sdk-device-gfx950/rocm_sdk_device_gfx950-10.3.0a20261127-py3-none-linux_x86_64.whl | 137ab79cfa11c24a21bb7a7b815f37779acf7f02d1432ad042b80fad6a600ef2 |
| amd-torch-device-gfx950 | 2.16.0a0+rocm10.3.0a20261127 | https://nightly.repo.amd.com/rocm/pytorch/whl-next/amd-torch-device-gfx950/amd_torch_device_gfx950-2.16.0a0%2Brocm10.3.0a20261127-cp312-cp312-linux_x86_64.whl | cae47c386a54d018f55500862af9e09d45beb140b36187492d2a00e225423105 |
| triton | 3.9.0+gitb7ddcf86.rocm10.3.0a20261127 | https://nightly.repo.amd.com/rocm/pytorch/whl-next/triton/triton-3.9.0%2Bgitb7ddcf86.rocm10.3.0a20261127-cp312-cp312-linux_x86_64.whl | 3ebccfae23c04769ed43023b8bf8bf2758e8bb1a9e6b9acb11a8cfc3f384a664 |
| rocm-bootstrap | 0.3.0 | https://nightly.repo.amd.com/rocm/core/whl-next/rocm-bootstrap/rocm_bootstrap-0.3.0-py3-none-any.whl | 62d0160ecdd86f7132dbab9aec257cb2c96327df2592b0633aa6bb56399cc095 |
| flydsl | 0.4.0 | https://files.pythonhosted.org/packages/85/c0/04a3ba583bfc30eb91234149456f90eea9124ac31584a3ef57f606a2be5e/flydsl-0.4.0-cp312-cp312-manylinux_2_27_x86_64.whl | a9d71ea05977d785f7679246a9ac67c38f36325e7fa3c77a84a2ec4e50c0c90f |

The full install audit, pip reports, prefix adapter audit, container inspection and smoke reports are retained in `results/`; `specs/python-packages.json` records all dependencies and exact URLs. The fixture uses the standard random probe and the normal per-invocation hipBLASLt heuristic path. No timing uses a round7/env container.


The TASK B generator uses the shipped TensileLite source from the full CI installation. Its additional pure Python dependencies are installed only in the task venv; the ROCm prefix is unchanged. Exact pip installation evidence is retained in `results/generator-python-install.json`.

- joblib 1.6.0: https://files.pythonhosted.org/packages/18/53/84099323c2ec4be98d935f63c033ac4151ee83836ca1050ede3b3aadf155/joblib-1.6.0-py3-none-any.whl; SHA256 `3dbbf9f6e4b592a2357b854608e980fe6390d131d7a82f011a377ef2ebef7aba`.
- cloudpickle 3.1.3: https://files.pythonhosted.org/packages/a4/42/3b121b42b114919ffc6195a81c1c7065a465f62f46477fbdb87a07699e51/cloudpickle-3.1.3-py3-none-any.whl; SHA256 `1654f4f18e416447210a63c5c25a135d65a292156aa5fa519dfa4baf7726dddb`.
