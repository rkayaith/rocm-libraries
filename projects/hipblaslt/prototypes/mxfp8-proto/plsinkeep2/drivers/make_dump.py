from pathlib import Path
w=Path('/dev/shm/rkayaith-plsinkeep2-20261209/workspace');s=(w/'patches/rt.py').read_text()
s=s.replace('    chk = replay.check_variant', "    torch.save(dict(output=v.launch(0).cpu(),reference=cap.golden.cpu()), '/workspace/results/dump-'+label+'.pt')\n    chk = replay.check_variant")
(w/'patches/rt_dump.py').write_text(s)
