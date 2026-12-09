# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Apply final load spreading once when the full handwritten loop first exists."""
from pathlib import Path
import json,sys,subprocess as sp,re,hashlib,copy
W=Path(__file__).resolve().parents[1];r=next(r for r in json.loads((W/'specs/middle.json').read_text()) if r['N']==2048);r['id']='chainfix2-'+r['shape'];r['sustained_required']=False
K=W/'kernels';find=lambda n:next(q for q in r['path_rows'] if q['label']==n);path=lambda n:W/find(n)['kernel_path']
oldloop=path('n2048b-final1_e2t').read_text();a=oldloop.index('/* PRELOOP start */');b=oldloop.index('/* n2048b emitted K loop:',a);bridge=oldloop[a+len('/* PRELOOP start */'):b].strip()
base=path('n2048b-final1_ds');script=W/'drivers/emit2048.py'
def emit(label,S,SC,even,adapter,source):
 p=path(label);original=p.read_text();tmp=W/'results'/('finalemit-'+label+'.s')
 sp.run([sys.executable,str(script),str(source),str(tmp),'S='+str(S),'D=2','SC='+SC,'LSTART=1',*(['EVEN=1'] if even else [])],check=True)
 new=tmp.read_text();a=original.index('/* PRELOOP start */');b=original.index('label_SkipToEnd:');na=new.index('/* PRELOOP start */');nb=new.index('label_SkipToEnd:');loop=new[na:nb]
 if adapter:loop=loop.replace('/* PRELOOP start */','/* PRELOOP start */\n'+bridge+'\n',1)
 p.write_text(original[:a]+loop+original[b:])
# Prefetch row uses the existing emitter's natural contiguous per-MFMA issue slots, avoiding the artificial wait-until-all-MFMAs baseline.
emit('n2048b-final1_e2t',2,'tile',False,True,base)
# The new measured row installs the complete even schedule immediately after first loop emission.
q=copy.deepcopy(find('n2048b-final1_e2t'));v=copy.deepcopy(next(v for v in r['variants'] if v['label']==q['label']));old=q['label'];new='load_spread_even2';p=K/f'{r["shape"]}-{new}.s';p.write_bytes(path(old).read_bytes());q.update(label=new,kernel_path=str(p.relative_to(W)),description='load-spread: final even placement of global loads across 24 MFMAs, applied once at first handwritten-loop emission')
v.update(label=new,spec=v['spec'].replace(old+'=',new+'=').replace(str(path(old).relative_to(W)),str(p.relative_to(W))))
i=next(i for i,q in enumerate(r['path_rows']) if q['label']==old)+1;r['path_rows'].insert(i,q);r['variants'].insert(i,v)
emit(new,2,'tile',True,True,base)
emit('n2048b-final1_e2d',2,'pre',True,True,base)
emit('n2048b-final1_e3ws',2,'pre',True,False,base)
emit('rotgap-timex1-chain-n2048_b2',4,'pre',True,False,path('n2048b-final1_e3ws'))
remove='rotgap-timex1-chain-n2048_c7';r['variants']=[v for v in r['variants'] if v['label']!=remove];r['path_rows']=[q for q in r['path_rows'] if q['label']!=remove]
for v,q in zip(r['variants'],r['path_rows']):v['sha256']=hashlib.sha256((W/q['kernel_path']).read_bytes()).hexdigest()
(W/'specs/n2048-final.json').write_text(json.dumps([r],indent=2)+'\n')
(W/'specs/n2048-final-changes.json').write_text(json.dumps([dict(shape=r['shape'],removed='n2048b-original-chain_Psp',folded_into=new,reason='The initial generated-loop partial spread is superseded. Apply the full even placement once immediately after the first handwritten loop, carry it through scale preload, specialization and the four-stage ring.'),dict(shape=r['shape'],removed=remove,folded_into=new,reason='The full even placement is already present; the later completion row is removed in code.'),dict(shape=r['shape'],reason='Rejected an artificial contiguous-after-all-MFMAs intermediate: it made prefetch +2.511 us. Restore the existing emitter\'s natural issue slots, then measure the full even schedule explicitly at first loop emission.')],indent=2)+'\n')
print('FINAL_2048_PREPARED',len(r['variants']))
