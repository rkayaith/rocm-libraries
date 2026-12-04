import json,glob,os,re
R='/home/rkayaith/repos/iree-workspace/workspaces/aiter-custom-hipblaslt-image/tmp/gap-prototype-20261201/round8'
bad=[];n=0
for f in sorted(glob.glob(f'{R}/m0fix/*/results/*.json')):
    s=f.split('/')[-3]; b=os.path.basename(f)[:-5]
    if not re.fullmatch(r'(t\d+[ab]?|final-r\d)',b): continue
    d=json.load(open(f)); o=json.load(open(f'{R}/{s}/results/runs/{b}.json'))
    for lab,c in d['checks'].items():
        n+=1; oc=o['checks'].get(lab,{})
        exp_fail=oc.get('ok') is False
        if exp_fail:
            if c.get('ok') is not False: bad.append((s,b,lab,'expected fail now passes'))
            continue
        ok=c.get('ok') if 'ok' in c else (c.get('strict',{}).get('ok') and c.get('all_slots_ok'))
        if not ok: bad.append((s,b,lab,'check fail')); continue
        if c.get('deterministic') is False: bad.append((s,b,lab,'nondet'))
        if oc.get('out_sha256') and c.get('out_sha256')!=oc.get('out_sha256'): bad.append((s,b,lab,'output differs from original',oc.get('out_sha256'),c.get('out_sha256')))
        neg=c.get('negative')
        if neg is not None and neg.get('ok') is not False: bad.append((s,b,lab,'negative passes'))
print(n,'checks;',len(bad),'issues')
for x in bad: print(x)
