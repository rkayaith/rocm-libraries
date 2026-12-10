# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Fail closed until the coordinator records a new explicit user GPU grant."""
from datetime import datetime, timezone
from pathlib import Path
import json, sys
W = Path(__file__).resolve().parents[1]

def require(gpu):
    p = W / 'GPU_GRANT.json'
    if not p.exists():
        raise RuntimeError('GPU work disabled: awaiting a new explicit grant; GPU_GRANT.json is absent')
    d = json.loads(p.read_text())
    assert d['task'] == 'genfold' and d['source'] == 'explicit-user-grant'
    assert gpu in d['physical_gpus'] and gpu in (4, 5)
    now = datetime.now(timezone.utc)
    start = datetime.fromisoformat(d['starts_utc'].replace('Z', '+00:00'))
    end = datetime.fromisoformat(d['expires_utc'].replace('Z', '+00:00'))
    assert start.tzinfo and end.tzinfo and start <= now < end, 'GPU grant is not active'
    return d

if __name__ == '__main__':
    require(int(sys.argv[1]))
