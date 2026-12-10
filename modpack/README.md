# Modpack Build Area

Baseline `0.2.0-prototype` (Stack A: Hardcore Winter). **Not tested in game.**

- `manifest.json` — exact version lock.
- `overrides/config/` — empty until a test run generates real config files.
- `overrides/datapacks/` — empty; no datapack in the baseline.
- `scripts/verify-mods.ps1` — checks the installed JARs against the lock.
- `scripts/backup-world.ps1` — zips one world folder.

Install guide: `docs/INSTALL_WINDOWS.md`. No JAR files are committed.
No `.mrpack` yet: it needs file hashes, to be taken from a verified install.
