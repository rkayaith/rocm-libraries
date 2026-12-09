# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Sequential final source/diagnostic and ineligible-epilogue probes."""
import os,subprocess as sp
for cmd,extra in [(['python3','drivers/validate.py'],{}),(['python3','drivers/fallback_test.py'],{}),(['python3','drivers/fallback_test.py'],{'RT_OPTIONAL_SCALE':'AddressScaleA'})]:
 sp.run(cmd,env=os.environ|extra,check=True)
print('FINAL_CHECKS_PASS',flush=True)
