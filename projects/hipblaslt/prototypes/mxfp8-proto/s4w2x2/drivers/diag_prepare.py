from pathlib import Path
W=Path('/workspace');s=(W/'patches/rt.py').read_text();a="Path(f'{a.out}.{label}.bin').write_bytes(y.contiguous().view(torch.uint8).cpu().numpy().tobytes()); print('dumped', label, flush=True)";assert a in s
s=s.replace(a,a+'''
        import numpy as np
        print('BUFS',label,{str(k):b.numel() for k,b in v.bufs.items()},flush=True)
        for key,b in v.bufs.items():
            if b.numel()<2000000: Path(f'{a.out}.{label}.buf{key}.bin').write_bytes(b.cpu().numpy().tobytes())
        ws=v.bufs[next(k for k in v.bufs if str(k)=='3')].cpu().numpy().view(np.float32)
        q=torch.empty_like(saved['x'],dtype=torch.float8_e4m3fn);sx=torch.empty((32,160),device='cuda',dtype=torch.uint8)
        import aiter
        aiter.dynamic_per_group_scaled_quant(q,saved['x'],sx,group_size=32,shuffle_scale=False)
        xx=fixture.dequant(q,sx).float();ww=fixture.dequant(saved['w'],saved['sw']).float()
        expected=[]
        for split in range(4):expected.append((xx[:,split*1280:(split+1)*1280] @ ww[:,split*1280:(split+1)*1280].T)[0,0].item())
        print('PARTIAL_SAMPLE',label,'expected',expected,'actual',[float(ws[slot*1024]) for slot in range(4)],flush=True)
        prefix=[(xx[:,split*1280:split*1280+1024] @ ww[:,split*1280:split*1280+1024].T)[0,0].item() for split in range(4)]
        print('PARTIAL_PREFIX',label,prefix,flush=True)


        ss=ws[:144*1024].reshape(36,4,256,4).sum(axis=1).reshape(36,4,64,4)
        o=np.empty((32,1152),np.float32)
        for tile in range(36):
            for wave in range(4):
                for lane in range(64):
                    o[(wave//2)*16+lane%16,tile*32+(wave%2)*16+(lane//16)*4:tile*32+(wave%2)*16+(lane//16)*4+4]=ss[tile,wave,lane]
        rr=ref.cpu().numpy();yy=y.float().cpu().numpy();print('WS_ERRORS',label,np.linalg.norm(o-rr)/np.linalg.norm(rr),np.linalg.norm(o-yy)/np.linalg.norm(rr),flush=True)
''');(W/'drivers/diagrt.py').write_text(s)
