# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Turn a GEKO Ductile config into a plain TensileLite config for diagnosis.

Usage: reduce_config.py in.yaml out.yaml [Key=yamlvalue ...]
Drops the Backend section, keeps only the first value of every non-group fork
parameter (unless overridden), keeps the Groups as-is, turns on rejection
reasons and full validation.  Overrides are added as fork parameters.
"""
import sys
import yaml

src, dst, *over = sys.argv[1:]
cfg = yaml.safe_load(open(src))
cfg.pop("Backend", None)
g = cfg["GlobalParameters"]
g["PrintSolutionRejectionReason"] = True
g["NumElementsToValidate"] = -1
for prob in cfg["BenchmarkProblems"]:
    step = prob[1]
    forks = step["ForkParameters"]
    keys = {}
    for kv in over:
        k, v = kv.split("=", 1)
        keys[k] = yaml.safe_load(v)
    new = []
    for p in forks:
        (k, v), = p.items()
        if k == "Groups":
            new.append(p)
        elif k in keys:
            new.append({k: keys.pop(k)})
        else:
            new.append({k: v[:1]})
    for k, v in keys.items():
        new.append({k: v})
    step["ForkParameters"] = new
yaml.safe_dump(cfg, open(dst, "w"), sort_keys=False, width=200)
