"""Wait for the recorded own decode1 batch, then run independent batches sequentially."""
import json,os,subprocess as sp,sys,time
from pathlib import Path
W=Path(__file__).resolve().parents[1];os.chdir(W)
pid=int(sys.argv[1])
while True:
    try:os.kill(pid,0)
    except ProcessLookupError:break
    # A reparented completed subprocess may briefly remain a zombie.
    try:
        if Path(f'/proc/{pid}/stat').read_text().split()[2]=='Z':break
    except FileNotFoundError:break
    time.sleep(3)
for tag in ['decode4','n32','l128','l512','l128continued','large8192','large16384']:
    free=int(sp.check_output(['df','-B1','--output=avail','/'],text=True).splitlines()[-1])
    if free<100*2**30:print('PAUSE',tag,'disk',free,flush=True);sys.exit(75)
    with open(W/f'results/batch-{tag}.log','w') as log:
        p=sp.Popen([sys.executable,'patches/bench.py',tag],stdout=log,stderr=sp.STDOUT)
        with open(W/'results/batch-pids.jsonl','a') as f:f.write(json.dumps(dict(tag=tag,pid=p.pid,t=time.time()))+'\n')
        rc=p.wait()
    print('BATCH',tag,'exit',rc,flush=True)
    if rc:sys.exit(rc)
free=int(sp.check_output(['df','-B1','--output=avail','/'],text=True).splitlines()[-1])
if free<100*2**30:print('PAUSE disk',free,flush=True);sys.exit(75)
with open(W/'results/negative-batch.log','w') as log:
    p=sp.Popen([sys.executable,'patches/negative.py'],stdout=log,stderr=sp.STDOUT)
    with open(W/'results/batch-pids.jsonl','a') as f:f.write(json.dumps(dict(tag='negative',pid=p.pid,t=time.time()))+'\n')
    rc=p.wait()
print('NEGATIVE batch exit',rc,flush=True)
print('QUEUE DONE',flush=True)
