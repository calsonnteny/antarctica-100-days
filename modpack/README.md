# Modpack Build Area

This folder will hold the final reproducible pack metadata and configuration. It is intentionally not populated with JAR files yet.

## Planned outputs
- manifest.json — human-readable exact version lock.
- modrinth.index.json — Modrinth pack index, once the approved mod set is ready.
- overrides/ — configs, resource packs, datapacks, and other pack overrides.
- README-INSTALL.md — player-facing installation guide.

## Rules
1. Never commit downloaded mod JARs unless there is a clear licensing/distribution reason and the project owner explicitly approves it.
2. Prefer a Modrinth .mrpack export or official launcher profile.
3. Lock exact versions and hashes; do not rely on latest.
4. Keep client-only visual/performance mods separate from required shared mods.
5. Do not build the final pack until compatibility and multiplayer tests pass.
