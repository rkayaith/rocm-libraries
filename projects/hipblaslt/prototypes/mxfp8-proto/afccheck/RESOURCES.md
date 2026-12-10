# Measured resources

Physical GPUs 5 and 7 were user-authorized through approximately 2026-12-10 07:10Z. Physical GPU4 was excluded. Container label5 exposed physical GPU7 (BDF0000:f5:00.0, KFDnode6, renderD160); container label7 exposed physical GPU5 (BDF0000:95:00.0, KFDnode9, renderD184). Both batches and graph counts completed. Both task-owned containers were stopped at approximately 03:48Z, with Running=false; both boards returned to 0% activity and 297766912 B driver VRAM baseline. Root free space was 167008559104 B, above the enforced 50GiB floor.

The containers used the immutable image sha256:04d8773313bfc2661b799a554a024c67d0109964c7cddc2fc3bb5fc4f7e5fcb8. The shared CI prefix and Python archives were mounted read-only. Each container had independent source artifacts, captures, venv and caches. Stop audits, mount ownership, physical mapping and idle state are retained in gpu*/results/.
