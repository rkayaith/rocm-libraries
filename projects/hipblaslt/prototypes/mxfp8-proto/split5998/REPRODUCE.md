# Reproduce split5998

Read RESOURCES.md for the immutable image/prefix and the pinned environment. Use a fresh task-owned container/root derived from drivers/start.sh; the script verifies the task label and every mount before entering the container. Keep only physical GPU 7 exposed, maintain at least 50 GiB free on root, and use one persistent SSH control connection. Set the supervisor deadline to the current explicit authorization. All mutable sources, captures, environments, caches and results belong to this task.

The complete original chain manifests are frozen in specs/parent-manifest.json. Their kernel sources are retained in kernels; the additional original serial-unroll and entry-control sources are frozen in inputs/specfirst/extra-kernels with hashes in specs/frozen-extra-inputs.json. The two parent source publications and every original final source hash are recorded in input-audit.json. inputs/{chainfix,specfirst}/results.json preserve the original immutable source links as provenance; their timings are not used in the current results.

The unchanged legacy capture used by the M=1152, N=2048 ASIS sources was copied from round8/chainfix/legacy-cap into this task’s legacy-cap before remote synchronization. Its full captures remain in the task-owned remote root recorded in RESOURCES.md; retain the local legacy-cap assets when reproducing this ABI replay. Fresh default captures are produced independently by the normal supervisor for every shape. All actual rotating input/weight/scale bytes and FP32 references come from the current fixture, including the variants that use the legacy ABI template.

To regenerate sources, run the following with a compatible gfx950 LLVM toolchain. For a clean rebuild, start with the frozen parent source files and regenerate specs/screening-manifest.json from the first static pass rather than retaining an earlier intermediate manifest.

```bash
python3 drivers/prepare.py
python3 drivers/static.py
python3 drivers/generate_unroll.py
python3 drivers/finalize.py
python3 drivers/static.py
python3 drivers/verify_regeneration.py
```

prepare.py adds the COL16_4R16-through-LDS rows and barrier/read/lookahead variants, keeping final sources unchanged. preshuffle.py changes global weight addressing while preserving each predecessor’s LDS map. emit512.py and emit2048.py expose NOLRP to emit current-tile reads before the barrier; turning it off adds next-tile LDS-read overlap. generate_unroll.py fully unrolls the generated PGR2 body while retaining its original two LDS stages and epilogue. finalize.py installs those independent unroll rows and the selected entry/lookahead paths in the built manifest before timing. verify_regeneration.py rebuilds the emitters in an independent directory and compares all 113 timed assembly sources byte for byte. Source, address-map, hazard and final-hash parity checks are retained in specs/ and results/static.json.

Synchronize drivers, specs, kernels and the task’s legacy-cap into its remote workspace. The batch supervisor invoked by drivers/run.sh performs fresh default capture, strict FP32 checks at every rotating slot, 20 deterministic repetitions, 300 stress launches, wrong-scale negatives, head/tail guards and one complete three-order paired set with all manifest variants and FlyDSL’s vLLM configuration. It enforces idle/foreign-activity and deadline gates, at least 400 MiB rotation, sacrificial copies around default, and repeats the complete set with 3 s sustained windows measuring the last 2 s if sampled power reaches 1330 W.

After the complete final batch, archive each fresh selected default with drivers/disassemble_defaults.py inside the task-owned container, stop only that container using drivers/stop.py on the host, and collect the manifest/default source updates and final results. Source links are pinned to the immutable source publication commit supplied to drivers/summarize.py. The summarizer rejects incomplete or stale sets and checks every source hash, validation, guard, rotation and foreign-activity record before writing RESULTS.md/results.json.
