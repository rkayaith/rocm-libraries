#!/bin/bash
# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
set -euo pipefail
cd /home/rkayaith/aiter-custom-hipblaslt-image/tmp/gap-prototype-20261201/round8/chainset
container=rkayaith-aiter-custom-hipblaslt-image-proto-fullci-chainset
docker exec "$container" bash -c 'source patches/env.sh; python -m pip install --no-cache-dir --no-deps --no-build-isolation --no-index --report results/exact-python-install.json /venv/wheels/*whl /venv/wheels/*tar.gz; python patches/repoint_rocm_packages.py; python patches/smoke_torch.py; python patches/smoke_aiter.py' > results/exact-python-setup.log 2>&1
python3 drivers/batch.py specs/merged-manifest.json > results/batch.log 2>&1
