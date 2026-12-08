import subprocess as sp,json
from pathlib import Path
C='rkayaith-aiter-custom-hipblaslt-image-proto-fullci-rb3';d=json.loads(sp.check_output(['docker','inspect',C]))[0];assert d['Config']['Labels']['task']=='round8/rb3';assert d['State']['Running'];assert len(sp.check_output(['docker','top',C,'-eo','pid'],text=True).split())==2
sp.run(['docker','stop',C],check=True);sp.run(['docker','rm',C],check=True)
a=['docker','create','--name',C,'--user','root','--label','workspace=aiter-custom-hipblaslt-image','--label','task=round8/rb3','--device','/dev/kfd','--device','/dev/dri/card33','--device','/dev/dri/renderD160','--group-add','video','--group-add','render','--ipc=host','--security-opt','seccomp=unconfined']
for e in d['Config']['Env']:a+=['-e',e]
for m in d['Mounts']:a+=['-v',m['Source']+':'+m['Destination']+('' if m['RW'] else ':ro')]
a+=['-v','/dev/shm/rkayaith-mi355prep-20261207/prototypes/round7/n2048b/results/cap/f128du256:/legacy-cap:ro','-w','/workspace',d['Image'],'sleep','infinity']
sp.run(a,check=True);z=json.loads(sp.check_output(['docker','inspect',C]))[0];assert z['Config']['Labels']['task']=='round8/rb3';assert all(m['Source'].startswith('/dev/shm/rkayaith-rb3-20261208') for m in z['Mounts'] if m['RW']);Path('/dev/shm/rkayaith-rb3-20261208/workspace/results/container-audit.json').write_text(json.dumps(z,indent=2)+'\n');sp.run(['docker','start',C],check=True)
