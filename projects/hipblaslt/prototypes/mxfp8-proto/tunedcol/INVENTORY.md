# Tuned kernel inventory

tunedcol: NOTE pre-timing inventory (hipBLASLt M/N/K). Exact-shape search only; 1792/32 and 1792/2048 not searched (m32b records only optimized/FlyDSL sweeps).

1152/1/5120: shipped VALU BM1 TN1 LANES_K16 (sel2); round8/skinny shipped-alternative search; file /prototypes/round7/skinny/kernels/sk/sel2.s; sha256 60698b2d3facc58ac09c1f97677eda0f78e650889d6e70f83a443a99858e02ee

4096/32/1280: MT32x32x256 PGR2 NTA4; round7/s4096; file /prototypes/round7/s4096/k/d256p2n4.s; sha256 36f53c53f7bdd1b72fbd1add57022de6991541e7f832c8cc35310e6c6b1393dc

5120/32/2048: MT32x32x512 PGR2 NTA4; round8/s5120; file /home/rkayaith/aiter-custom-hipblaslt-image/tmp/gap-prototype-20261201/round7/s5120/results/cap/t512n4p2; sha256 94e7a7d5a7c6b602cea272d89d26d8488c9bf77ff7982baae6e9f3b1c9e03945

1152/32/5120: MT32x32x512 PGR2; round7/remeasure; report tuned-kernels; file /prototypes/round7/remeasure/kernels/m32-du512/base.s; sha256 786a11a2e2a582149b46a67557fc67b7252863e8b59b69582d9b1120538e073d

25600/32/6144: MT128x32x256 PGR2; round7/s25600; round8/s25600b; file /prototypes/round7/s25600b/k/gen-pgr2.s; sha256 ddeb31ab3ecfc416fbcd357e7db340999e03069a77096fad9de5ef7e65f2f31e

4096/128/1280: MT32x64x256 PGR2 NTA4; round8/m4096n128; file /prototypes/round7/m4096n128/k/w2t64.s; sha256 3569554a54d1f6bd95d839901da64f5ce2ed1264196f331e3aca7cfbb88fba14

1152/128/5120: MT32x32x512 PGR2; round7/remeasure; report tuned-kernels; file /prototypes/round7/remeasure/kernels/reference/develop-tuned128.s; sha256 2bef765252504f70f0fd45428f4a9a2da5dca42feae80636ae1479671bd67efb

25600/128/6144: production default (best in recorded search); round8/l128; file /home/rkayaith/aiter-custom-hipblaslt-image/tmp/gap-prototype-20261201/round7/retime48b/results/cap/hipbmm-128_6144_25600; sha256 b5d1889163fa0e547a8c1acc480d097070cfdd26ca9f2659f328602f970711a1

1152/512/5120: MT32x64x256 PGR2; round7/remeasure; report tuned-kernels; file /prototypes/round7/remeasure/kernels/reference/develop-tuned512.s; sha256 2b5f46164dd447a7777de9b7f4d25dea2aaf2581f7f037969c8edc8864ed2765

25600/512/6144: MT256x256x128 PGR2 WGM8; round8/l512; file /prototypes/round7/l512/kernels/sweep-MT256x256x128_MI16x16x1_MIWT8_8_PGR2_PLR0_WG32_8_1.s; sha256 01a3db313eb75922311811a1d9bf34c078dc1db3d7ee56aec37d439e5564cdc3

1152/2048/5120: MT128x96x256 PGR2; round6/n2048; round8/n2048b; file /home/rkayaith/aiter-custom-hipblaslt-image/tmp/gap-prototype-20261201/round7/n2048b/results/cap/f128du256; sha256 7e5520250a00bf6e2b8074c5e213ec776f3d5e1ff7ce5f756d9b419306630589

8192/8192/1280: production default (best in recorded search); round8/big8k; file /home/rkayaith/aiter-custom-hipblaslt-image/tmp/gap-prototype-20261201/round7/retime48b/results/cap/hipbmm-8192_1280_8192; sha256 b5d1889163fa0e547a8c1acc480d097070cfdd26ca9f2659f328602f970711a1

5120/16384/2048: production default (best in recorded search); round8/big16k; file /home/rkayaith/aiter-custom-hipblaslt-image/tmp/gap-prototype-20261201/round7/retime48b/results/cap/hipbmm-16384_2048_5120; sha256 b5d1889163fa0e547a8c1acc480d097070cfdd26ca9f2659f328602f970711a1

Other 35 epic shapes: not searched, retained as such in inventory.json. Timings start after this inventory; our finals use retime48b + specified nt2048/r512fix overrides with hashes verified.
