# MI355X preparation handoff

Read RESULTS.md and STATUS.md for the blocking condition, completed preparation and remaining acceptance steps. The current scope is A/B/C for eight chainset shapes on physical GPU 7. ENV_READY.md is intentionally absent because final AITER acceptance is pending. ENV_SETUP.md identifies the prepared immutable image/prefix and independent GPU 6 setup for mi355gen.

Every assembly SHA256 and launch setting is preserved in specs/manifest.json. The runtime and validation tooling is copied from the frozen casefix/chainset implementation, with the task adaptations recorded in specs/batch-adapter.json. Historical assembly and capture files are runtime inputs under /prototypes and are excluded from this Git delivery. The pinned source revisions and complete reference manifests identify dirty-state differences explicitly.

When access returns, reconstruct the read-only /prototypes paths using the exact source-transfer ledger and required capture list; retrieve and verify the retained remote audits, apply the prepared smoke audit-path correction, rerun AITER smoke, then publish ENV_READY.md. Run drivers/baselines.py and drivers/batch.py with specs/manifest.json on the host. Captures, binaries, caches and Python/ROCm package payloads remain outside Git.
