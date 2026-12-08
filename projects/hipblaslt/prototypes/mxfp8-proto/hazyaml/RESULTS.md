# hazyaml results

BLOCKED before container creation or benchmark execution: the prescribed host's root filesystem has 33,635,082,240 bytes available (31.325 GiB), below s4common.md's mandatory 50 GiB floor. No remote cleanup is authorized by this brief. No task container was created, so none needs stopping. The persistent SSH session was closed.

The live physical GPU 7 gate passed: 0% GPU use, 0% memory activity, 297,857,024 bytes VRAM (same baseline as other idle GPUs), and no listed owning KFD workload. GPU 6 and other users' resources were untouched.

## Commands and output

```bash
conduct --version
conduct my reservations --all --json
ssh -l rkayaith -o ControlMaster=auto -o ControlPersist=yes -o ControlPath=/tmp/hazyaml-%r@%h-%p smci355-ccs-aus-n15-17.cs-aus.dcgpu
# Inside the one persistent SSH session:
rocm-smi --showuse --showmemuse --showmeminfo vram --showpids
df -B1 / /dev/shm
exit
```

Conductor reports installed CLI 4.3.0 versus latest 5.0.0 (stale-version warning). Its complete active-reservations response was `{"reservations": [], "count": 0, "has_more": false, "page_size": 25}`, despite the brief's user-confirmed GPU reservation and successful SUT authorization. Reservation association needs reconciliation before a resumed workload; no benchmark ran.

`df -B1` reports root `/dev/nvme0n1p2`: 3,778,809,106,432 bytes total, 3,553,151,229,952 used, 33,635,082,240 available, 100% usage. `/dev/shm` has 1,538,473,320,448 bytes available. Available tmpfs does not satisfy the root free-space rule.

## Static reference evidence only

The supplied existing generated reference for hipBLASLt descriptor dimensions M=4096, N=32, K=1280 has **10** start-parity `v_perm_b32` fix-ups immediately followed by `v_mfma_scale_f32_16x16x128_f8f6f4`. This is a static scan of the supplied reference, not a regenerated YAML benchmark result, a kernel build, or client validation.

Exact source file: `round8/mi355gen/kernels/generated/m4096n32k1280/kernel.s`, SHA256 `5c0c2e1582d9f6995baafa10a59466abd8e57267a4805f86fb8cff594cb5fdba`. First site: line 2441; four-line snippet (lines 2440–2443):

```asm
s_waitcnt lgkmcnt(0)                               // Wait for LR to complete
v_perm_b32 v26, v26, v26, v20                      // scaleMXSA[group0]: start-parity byte fix-up
v_mfma_scale_f32_16x16x128_f8f6f4 acc[0:3], v[28:35], v[44:51], acc[0:3], v26, v76 op_sel:[0,0] op_sel_hi:[0,0] cbsz:0 blgp:0 // MFMA C[0,0] += A[0,K=0] * B[0,K=0]
s_waitcnt vmcnt(10)                                // Wait GR (per-subIterK): A=2 B=4 SA=1 SB=1
```

Site line numbers: 2441, 2532, 2633, 2712, 2786, 3043, 3098, 3177, 3252, 3509.

The reference was generated from `round8/mi355gen/specs/m4096n32k1280-config.json` by `round8/mi355gen/drivers/generate.py`, whose recorded unmodified generator snapshot is branch `users/liu-yiqian/subtile-lsu-odd-wavetile` at `0dc576dd7fc`. No source changes were made during this attempt.

## Outstanding work

`repro.yaml` remains undelivered: frontend acceptance, parameter minimization by regeneration, branch-client build, GPU execution and validation must still be completed after root free space reaches at least 50 GiB and reservation access is reconciled. No untested YAML is presented as a reproducer.
