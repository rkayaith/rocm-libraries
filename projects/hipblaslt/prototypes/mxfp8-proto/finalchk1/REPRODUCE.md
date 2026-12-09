# Reproduce the final-level checks

The deliverable freezes every timed assembly source. The replay driver assembles each source and records its source and HSACO SHA256. It does not regenerate kernels from heuristic selection. The shipped default is captured from the pinned consumer library; its exact selected kernel and code-object hash are retained in each run JSON.

## Environment

Use the immutable image `sha256:04d8773313bfc2661b799a554a024c67d0109964c7cddc2fc3bb5fc4f7e5fcb8` and full-CI artifacts from run `46930039836`. Install the same host library, headers and device libraries under `/opt/rocm`. The package manifests and install audits are in `specs/` and `results/`.

AITER source is `78f416704fa989cc9db3765bcdccc10f89e8afb8`; FlyDSL is `0.4.0`. The shipped default uses develop `e20e1a01de21200e6f926f13deddd8243dcd2d6c`. Generated sources use branch `0dc576dd7fcbe34f99044e09748805557abd2e05`. `generator-working-tree-differences.json` records no differences across the 259 checked Python source files. The two builds are deliberately recorded separately; the requested unified-build follow-up remains open.

The owned task root was `/dev/shm/rkayaith-finalchk1-20261209`, with separate `workspace`, `venv` and `prototypes` directories. The CPU and GPU containers shared only that task's writable directories. The full-CI prefix, source environment and wheel archives were read-only mounts. Both containers are stopped. The shared environment was retained.

`drivers/start.py` records container creation and device isolation. It exposes physical GPU 6, PCI `0000:e5:00.0`, as logical GPU 0 and checks idle state. Its task names, root paths and GPU authorization cutoff describe this run. A future run must use a fresh owned root and an authorized GPU/cutoff. Match all immutable environment hashes before running.

## Build and run

Place this directory at the container's `/workspace`. Install the pinned packages in its own `/venv` using `drivers/install_environment.py`, source `patches/env.sh`, and build the capture shim with `bash asmlab/shim/build.sh`. `patches/env.sh` uses `/opt/rocm` and clears the forbidden alternate hipBLASLt include/library variables.

Keep the frozen `kernels/` and exact previous finals in `inputs/`. `specs/manifest.json` gives every layout, launch override, source hash and chain order. `specs/lineage.json` and the adjacent `.path.diff` files describe changes between chain rows. A chain row is an actual source that was built and timed. [license-header-audit.json](specs/license-header-audit.json) verifies that the 65 proposed SPDX headers preserve each HSACO exactly. The complete published-source sets were freshly validated and timed after those headers were added.

Run the CPU static check before GPU work:

```bash
python3 drivers/static_finalcheck.py
```

All retained/generated additions have zero unmatched gfx950 hazards. The exact previous MT16 finals remain unchanged and have 211 historical scanner sites each. They are comparison evidence, not proposed kernels.

On the authorized host, run the paired driver:

```bash
python3 /dev/shm/rkayaith-finalchk1-20261209/workspace/drivers/full.py 6
```

The driver captures the default from AITER's normal `hipb_mm` call, assembles all manifest variants, and invokes the plain AITER FlyDSL operation with its shipped vLLM configuration. All comparisons share exact X/W bytes. The layout adapter changes weight delivery only for the preshuffled variants.

The driver checks root free space and GPU idle/foreign activity before each invocation. It records activity throughout each run. Foreign idle KFD contexts are allowed only with zero VRAM and no GFX growth. Accepted orders require less than 2% FlyDSL drift. MT16 shapes use three orders; the large shape uses six orders including reversed ordering. Rotation is at least 400 MiB, with distinct X/SX/W/SW pointers for every slot. Sacrificial copies surround the default.

Each timed order checks strict FP32 reference accuracy on every rotating slot, 20 bitwise determinism repeats and 300 stress launches. Separate input head/tail unmapped guards cover X/SX/W/SW. Wrong-scale negatives must fail accuracy for every variant and FlyDSL. The power rule switches the entire set to 3-second sustained windows, timing the last 2 seconds, when sampled power reaches 1330 W. No accepted set reached that threshold.

Stop only the owned task containers:

```bash
python3 drivers/stop_owned.py
```

To verify saved evidence and regenerate the report with links to the commit holding the frozen sources:

```bash
python3 drivers/report_finalcheck.py <kernel-artifact-commit>
```

This checks accepted gates, exact source/HSACO identity, rotation, all validation modes, final-level removal decisions, required dependencies, static results and container shutdown. It writes `RESULTS.md`, `results.json` and `specs/lineage.json`.

## Final decisions

MT16 shapes replace native PLR/global-read SPREAD with complete operand local reads, early activation refill and late weight refill. Native scheduling controls were tested in the same paired sets. Aligned scale reads remain.

The large shape restores `copy-issue-order` and `load-spread` as separate measured rows, then retains `epilogue-trim`. It keeps native K-half PLR and the generated fused NLL terminal. All original terminal subsets and cross-tile additions are in the complete paired set. Each removed technique is tested on the selected final, including combinations.

`specialized-epilogue` removes launch-dead setup while keeping generated stores. `lean-epilogue` replaces the store with a direct BF16 store. MT16 has no generated fused NLL store because its MultipleBuffer parent fails `pairedStoreAvailable`, so its direct-store row is `lean-epilogue`. At the large-shape final, legacy direct conversion/store is already subsumed by the preserved fused whole-line terminal. Eight independently tested additive aliases have exactly their parents' source and HSACO hashes. Separate exploratory zero-bias/dead-address cleanup is excluded from this deliverable.
