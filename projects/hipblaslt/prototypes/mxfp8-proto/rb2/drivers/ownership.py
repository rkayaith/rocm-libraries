# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
import json, subprocess
from pathlib import Path
c=json.loads(subprocess.check_output(['docker','inspect','rkayaith-aiter-custom-hipblaslt-image-proto-fullci-rb2']))[0]
assert c['Config']['Labels']['task']=='round8/rb2'
root='/dev/shm/rkayaith-rb2-20261208'
for m in c['Mounts']:
 if m['RW']: assert m['Source'].startswith(root+'/'),m
assert {d['PathOnHost'] for d in c['HostConfig']['Devices']}=={'/dev/kfd','/dev/dri/card57','/dev/dri/renderD184'}
Path(__file__).resolve().parents[1].joinpath('results/ownership.json').write_text(json.dumps({'pass':True,'container':c['Name'],'mounts':c['Mounts'],'devices':c['HostConfig']['Devices']},indent=2)+'\n')
