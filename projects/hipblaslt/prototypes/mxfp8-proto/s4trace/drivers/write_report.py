# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Regenerate the summary of the user-stopped investigation."""
from pathlib import Path
import runpy
runpy.run_path(str(Path(__file__).with_name("write_stop_report.py")),run_name="__main__")
