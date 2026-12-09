# Reproduce genpilot4

Use source commit c3e9f4259a67269225333c9b94715b788a70b624 with the complete CI ROCm environment identified by specs/full-ci-file-manifest.json and specs/full-ci-download-checksums.json. AITER is the clean 78f416704fa989cc9db3765bcdccc10f89e8afb8 snapshot. Reuse /opt/rocm and the recorded Python packages. The retained harness uses an isolated task-owned container and exposes physical GPU4/BDF0000:85:00.0 as HIP GPU0.

The scripts expect the artifact tree at /workspace and the generator source at /workspace/generator/projects/hipblaslt/tensilelite. Prepare a new task-owned container and directory; drivers/start.sh records the original setup and must be adapted to fresh names and current GPU authorization. Do not rerun it against the stopped genpilot4 container.

Run the CPU steps in order after sourcing patches/env.sh:

```bash
python drivers/generate.py
python drivers/prepare_run.py
python drivers/static.py
python drivers/cpu_rejections.py
python drivers/inventory.py
python drivers/path_inventory.py
python drivers/verify_emission.py
```

Run the host-side validation and timing scripts only after adapting the literal container name and BDF in drivers/batch.py to the new task-owned resources. The script checks idle/foreign activity and root free space before every workload.

```bash
VALIDATE_ONLY=1 python3 drivers/batch.py specs/manifest.json
python3 drivers/fallback_final.py
python3 drivers/batch.py specs/manifest.json
```

The last command performs one three-order paired set with all PLSIN1 generated rows, the frozen READY2 kernels and FlyDSL, with sacrificial copies around the captured default. It validates both PLSIN modes before timing. Standard windows switch to sustained windows only if sampled power reaches1330W. Existing accepted records are reused only when arguments and source hashes match.

results.json and RESULTS.md use only the three final genpilot4-32_1280_4096-std-r{1,2,3}.json records. drivers/report.py regenerates them and checks the expected kernel hashes, timing gates, validation and source metadata. Its artifact revision identifies the exact kernel commit; update that revision only when the kernels actually change.

The container was stopped after final evidence retrieval. results/stop-audit.json records shutdown and root free space.
