# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
import sys,json
sys.argv=['batch','specs/empty.json']
import batch
for name,m,n,k,mt0,mt1,block in [('m4096n32k1280-miav1',4096,32,1280,32,32,128),('m4096n32k1280-onewave',4096,32,1280,16,32,64)]:
 batch.wait_idle();grid=m//mt0*(n//mt1)
 spec=f'gen=plain:/workspace/kernels/generated/{name}/kernel.s:{grid}:0x40010001:block={block},info0=0,sk={m}/{n}/{k}/{mt0}/{mt1}/256/0'
 env=dict(ASMLAB_T=n,ASMLAB_H1=k,ASMLAB_H2=m,RT_XROT=1,RT_SLOTS=4,RT_REPEAT=20,RT_STRESS=300,RT_BUS='95')
 out='results/validation/'+name+'-probe.json';ret,_=batch.invoke(['python','patches/rt.py','check',f'results/cap/hipbmm-{n}_{k}_{m}','--out',out,'--v',spec],env,out.replace('.json','.log'));print(name,ret,flush=True)
