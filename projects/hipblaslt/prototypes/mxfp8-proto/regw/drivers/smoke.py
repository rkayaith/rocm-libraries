from pathlib import Path
p=Path(__file__).with_name('batch.py');exec(compile(p.read_text().split('for r in rows:')[0],str(p),'exec'))
r=rows[0];sh=r['shape'];env=dict(ASMLAB_T=r['N'],ASMLAB_H1=r['K'],ASMLAB_H2=r['M'],RT_XROT=1,RT_SLOTS=4,RT_BUS='65',RT_REPEAT=1,RT_STRESS=0)
cap='results/cap/hipbmm-'+sh
wait_idle()
if sp.run(['docker','exec',C,'test','-d',cap+'/caps']).returncode:
 ret,ss=invoke(['bash','patches/capture.sh',cap,'hipbmm'],env,f'results/capture-{sh}.log');assert ret==0
wait_idle();specs=sum((['--v',v['spec']] for v in r['variants']),[])
ret,ss=invoke(['python','patches/rt.py','check',cap,'--out','results/smoke-check.json',*specs],env,'results/smoke-check.log');print('SMOKE',ret,flush=True)
if ret==0:print(json.loads((W/'results/smoke-check.json').read_text())['check'],flush=True)
