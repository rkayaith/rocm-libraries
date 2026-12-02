# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Split a GEKO Ductile config into plain TensileLite configs, one per
(Groups[0] entry, PrefetchGlobalRead value), every other fork list cut to its
first value.  Used to find which candidates crash kernel generation.

Usage: split_groups.py in.yaml outdir
"""
import os
import sys
import yaml

src, outdir = sys.argv[1:]
os.makedirs(outdir, exist_ok=True)
cfg = yaml.safe_load(open(src))
cfg.pop("Backend", None)
cfg["GlobalParameters"]["PrintSolutionRejectionReason"] = True
step = cfg["BenchmarkProblems"][0][1]
forks = step["ForkParameters"]
groups = next(p["Groups"] for p in forks if "Groups" in p)
pgrs = next(p["PrefetchGlobalRead"] for p in forks if "PrefetchGlobalRead" in p)
for gi, g in enumerate(groups[0]):
    for pgr in pgrs:
        new = []
        for p in forks:
            (k, v), = p.items()
            if k == "Groups":
                new.append({"Groups": [[g]] + v[1:]})
            elif k == "PrefetchGlobalRead":
                new.append({k: [pgr]})
            else:
                new.append({k: v[:1]})
        step["ForkParameters"] = new
        mi = g["MatrixInstruction"]
        name = f"g{gi}_mi{mi[5]}x{mi[6]}w{mi[7]}x{mi[8]}_du{g['DepthU']}_pgr{pgr}"
        yaml.safe_dump(cfg, open(f"{outdir}/{name}.yaml", "w"), sort_keys=False, width=200)
        print(name)
