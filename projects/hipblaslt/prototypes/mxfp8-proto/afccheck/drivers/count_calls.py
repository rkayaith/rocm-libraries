# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Count captured HIP graph nodes for one actual invocation of every callable."""
from pathlib import Path
import json,re,sys
manifests=sys.argv[1:] or ['manifest-gpu'+__import__('os').environ['AFC_GPU']+'.json']
sys.argv=['batch','specs/empty.json']
import batch
W=batch.W
rows=sum([json.loads((W/'specs'/p).read_text()) for p in manifests],[])
p=W/'patches/rt.py';src=p.read_text();anchor="if a.mode in ('once', 'dump'):"
addition='''if os.environ.get('RT_GRAPH_COUNT'):
    counts={}
    for label, fs in functions.items():
        fs[0]();torch.cuda.synchronize()
        g=torch.cuda.CUDAGraph();g.enable_debug_mode()
        with torch.cuda.graph(g):o=fs[0]()
        torch.cuda.synchronize()
        fn=Path(a.out).with_name(Path(a.out).stem+'-'+label+'.dot');import ctypes
        hip=ctypes.CDLL('/opt/rocm/lib/libamdhip64.so');hp=ctypes.c_void_p(g.raw_cuda_graph());count=ctypes.c_size_t()
        assert hip.hipGraphDebugDotPrint(hp,str(fn).encode(),ctypes.c_uint(1))==0
        assert hip.hipGraphGetNodes(hp,None,ctypes.byref(count))==0
        nodes=(ctypes.c_void_p*count.value)();assert hip.hipGraphGetNodes(hp,nodes,ctypes.byref(count))==0
        types=[]
        for node in nodes:
            ty=ctypes.c_int();assert hip.hipGraphNodeGetType(ctypes.c_void_p(node),ctypes.byref(ty))==0;types.append(ty.value)
        txt=fn.read_text()
        counts[label]={'kernel_nodes':types.count(0),'node_types':types,'dot':str(fn),'text':txt}
    record['graph_counts']=counts
    Path(a.out).write_text(json.dumps(record,indent=2,default=str));sys.exit(0)
'''
assert anchor in src;(W/'patches/rt-count.py').write_text(src.replace(anchor,addition+anchor));(W/'results/call-count').mkdir(exist_ok=True)
for r in rows:
 batch.wait_idle();env=dict(ASMLAB_T=r['N'],ASMLAB_H1=r['K'],ASMLAB_H2=r['M'],RT_XROT=1,RT_SLOTS=4,RT_BUS=batch.BUS,RT_REPEAT=1,RT_GRAPH_COUNT=1)
 specs=sum((['--v',v['spec']] for v in r['variants']),[]);out='results/call-count/'+(r['id'] if 'removal' in r.get('id','') else r['shape'])+'.json'
 ret,_=batch.invoke(['python','patches/rt-count.py','once','results/cap/hipbmm-'+r['shape'],'--out',out,'--iters','1',*specs],env,out.replace('.json','.log'));assert ret==0,(r['shape'],ret)
 print('COUNT_DONE',r['shape'],flush=True)
