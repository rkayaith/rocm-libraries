# MI355X preparation — blocked

The current scope is tasks A, B and C for the eight chainset shapes on physical GPU 7. D/E and the n32chain/large-N measurements belong to mi355gen on GPU 6. No report document was edited. No timing results were collected, so no MI355X chain table, paired difference, noise estimate, default-kernel comparison or power-cap classification is claimed.

## Blocking condition

SSH initially worked, then new connections stalled at “Checking authorization now...” and timed out. A bounded persistent SSH attempt and a bounded retry after refreshing target metadata both failed at 10.235.25.163 port 22. Conductor identifies the same enabled host in an unrestricted-access pool; the user's empty active reservation list is normal for that pool and does not establish the cause. The exact upstream connectivity/SUT-auth cause remains unknown. Source and runtime audits are retained remotely; attempts to retrieve them also stalled.

## Task A observations and acceptance

The selected physical GPU 7 is AMD Instinct MI355X, gfx950, 256 CUs, BDF 0000:f5:00.0, KFD node 6, card33/renderD160, ROCR UUID GPU-4daedddd5ac80103. Its socket power limit is 1400 W; available graphics levels are 94/500/2400 MHz, memory is 1900 MHz. These are the fresh amd-smi static observations, not sustained workload clocks. The latest successful root-space observation was 114827317248 available bytes, above the 53687091200-byte floor.

The complete ROCm 10.3.0.dev0 environment from CI run 46930039836 was populated in executable host tmpfs with the pinned TheRock 38faae63e02b7050279a6897528409631a50b700 artifact tools. All 297 component archive SHA256s and all 55,767 flattened installation files and symlink targets passed the same casefix verification. The installed file manifest is casefix's 3194bf2ce49d773db3b1f414ac2cd7214f6aec4913cca535726b1a012dd09aa7; libamdhip64 is c03542fced0c4af6711ca435d235fd2f93808504c7b300e5889bc7c1b47f468f and libhipblaslt is 5a87cb012928af4c2d2e089b860deffb256e825fd9a78004048dfe021cb80fdd. The consumer prefix is /opt/rocm, mounted read-only from /dev/shm/rkayaith-mi355prep-20261207/rocm. The slim image has no alternate ROCm prefix.

Pinned Python archives were SHA256-checked before installation: TheRock torch 2.16.0a0+rocm10.3.0a20261127, FlyDSL 0.4.0 and the original casefix dependencies. Wheel-native ROCm roots were redirected to /opt/rocm. Torch's GPU visibility, tensor smoke, mapped-library audit and ldd dependency audit passed with no unresolved dependencies. AITER 78f416704fa989cc9db3765bcdccc10f89e8afb8 was reconstructed from the clean reference checkout; all 14,841 reference file hashes passed with no working-tree differences. The first source transfer omitted tracked device-code files; the missing files were restored and the complete source audit passed before acceptance was attempted.

AITER's core, quantization and hipb extension rebuilt in the task-owned /venv/cache. The hipb_mm and plain FlyDSL strict FP32 checks completed, but the smoke audit then asserted because its unchanged output scanner searched /workspace/cache/aiter rather than the task-owned /venv/cache/aiter. The local correction is prepared; its transfer/retry could not be confirmed after SSH stopped working. Task A therefore has not reached its final acceptance marker, and ENV_READY.md has not been written. ENV_SETUP.md and drivers/start_gpu6.sh provide the exact prepared image/prefix and independent GPU 6 setup for verification when connectivity returns.

## Task B preparation

The immutable AITER CSV SHA256 is 133bfa0464af3dc9459d308b45a0cafcb1a77d6e3c9277750efa0851e731b991. The local CSV contains gfx950/256-CU rows for all eight scoped shapes; specs/expected-flydsl-config-rows.json records their exact names. This is an expected-dispatch inventory, not a live MI355X dispatch confirmation. The prepared config_rows.py checks the actual AITER dispatcher against those exact rows. No fresh per-shape defaults have been captured.

## Task C preparation

The scoped manifest preserves all eight chainset shapes, all exact assembly hashes and all frozen launch settings. It retains 133 assembly entries including diagnostic/status variants present in the original paired sets. The task batch adapts only container identity, physical GPU/BDF, disk floor and power threshold to this host. It preserves full operand rotation, strict per-slot FP32 validation, 20 determinism repetitions, 300 stress launches, wrong-scale negatives, input head/tail guards, sacrificial copies, rotated orders, the 2% FlyDSL drift gate and foreign-activity gates. Its MI355X sustained-window trigger is 95% of the 1400 W limit, with the original explicitly sustained rows retained. No batch has run.

## Resources and resumption

The owned container rkayaith-aiter-custom-hipblaslt-image-proto-fullci-mi355prep was created from the no-ROCm Ubuntu image c56d70c2e52f. Build prerequisites were committed to reusable image rkayaith-aiter-custom-hipblaslt-image-mi355prep-base:46930039836, immutable ID sha256:04d8773313bfc2661b799a554a024c67d0109964c7cddc2fc3bb5fc4f7e5fcb8. Shared prefix/source/archive assets must remain available for mi355gen. RESOURCES.md records all task-owned paths and the pending cleanup.

The container could not be stopped after connectivity failed; its last confirmed entrypoint was sleep infinity and no timing batch was launched. On resumption, verify ownership and current GPU 7 idleness, apply the local smoke_aiter.py audit-path correction, rerun AITER smoke and retrieve the audit evidence, then write ENV_READY.md. Run baselines.py before batch.py, with the scoped eight-shape manifest. Stop only the owned mi355prep container after completion. Do not remove the shared immutable assets while mi355gen needs them.
