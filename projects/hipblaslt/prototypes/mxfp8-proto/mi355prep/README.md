# MI355X preparation handoff

Scope: tasks A, B and C for the eight chainset shapes on physical GPU 7. Read [RESULTS.md](RESULTS.md) for the complete environment and paired chain tables, [ENV_READY.md](ENV_READY.md) for independent GPU 6 setup, and [RESOURCES.md](RESOURCES.md) for resource ownership and retained shared assets.

Every frozen assembly SHA256 and launch setting is preserved in specs/manifest.json. Exact source bytes are archived under kernels/exact and fresh shipped default disassemblies under kernels/default; specs/source-links.json and specs/default-kernel-identity.json connect each measured row to its immutable source. Original source whitespace is preserved to maintain SHA256 identity. Runtime inputs under /prototypes, captures, binaries, caches and package payloads are excluded from Git.

The runtime and validation tooling follows the frozen casefix/chainset method. Task adapters select physical GPU 7, its BDF and owned container, enforce the 50 GiB root-space floor and use a 1330 W conservative sustained-window trigger for the 1400 W MI355X limit. Exact revisions, installed-file manifests, source reference hashes and mapped-library audits are retained in results/.
