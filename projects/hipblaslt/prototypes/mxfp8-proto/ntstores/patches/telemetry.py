# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Optional temporary sysfs telemetry during the unmodified graph timer."""
import threading
import time
from pathlib import Path


class Monitor:
    def __init__(self, bus, enabled=False):
        self.enabled = enabled
        self.root = Path('/sys/bus/pci/devices') / f'0000:{bus}:00.0'
        self.samples = []
        self.stop = threading.Event()

    def sample(self):
        hw = next((self.root / 'hwmon').glob('hwmon*'))
        paths = dict(power_uw=hw/'power1_input', power_cap_uw=hw/'power1_cap',
                     sclk_hz=hw/'freq1_input', mclk_hz=hw/'freq2_input',
                     gpu_busy_pct=self.root/'gpu_busy_percent')
        row = dict(monotonic=time.monotonic(), utc=time.time())
        for label, path in paths.items():
            try:
                row[label] = int(path.read_text())
            except (OSError, ValueError) as error:
                row[label] = str(error)
        self.samples.append(row)

    def run(self):
        while not self.stop.is_set():
            self.sample()
            self.stop.wait(0.2)

    def __enter__(self):
        if self.enabled:
            self.thread = threading.Thread(target=self.run, daemon=True)
            self.thread.start()
        return self

    def __exit__(self, *args):
        if self.enabled:
            self.stop.set()
            self.thread.join()
