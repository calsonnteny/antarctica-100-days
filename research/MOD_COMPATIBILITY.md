# Mod Compatibility Matrix

**Rule:** a mod is not approved until its exact Minecraft 26.3 + Fabric release and dependencies are verified from authoritative sources and then tested in this project.

Status meanings:
- **UNVERIFIED** — not yet checked against authoritative release metadata.
- **CANDIDATE** — exact-version metadata lead found; not yet validated in-game.
- **VERIFIED** — exact release and requirements confirmed with source evidence.
- **TESTED** — launched and exercised in this project's test instance.
- **REJECTED** — incompatible, unsuitable, abandoned, or redundant.

| Project | Category | Exact MC 26.3 Fabric version | Dependencies | Side | Essential suitability | Status | Evidence / checked date |
|---|---|---|---|---|---|---|---|
| Essential | Multiplayer hosting | TBD | TBD | Client/both as specified upstream | Core requirement | UNVERIFIED | Exact 26.3 Fabric release and hosting requirements still need checking |
| Fabric Loader | Mod loader | 0.19.5 listed by Fabric's 26.3 release article | Minecraft 26.3 | Client/server as applicable | Required platform | CANDIDATE | https://www.fabricmc.net/2026/09/15/263.html — release article dated 2026-09-15; re-check latest stable before setup |
| Fabric API | Library | 0.168.0+26.3 | Fabric Loader | Client, server, and client+server environments listed | Dependency only; test with final set | CANDIDATE | https://modrinth.com/version/MkVuWdxf — Modrinth metadata explicitly lists MC 26.3 and Fabric; not in-game tested |
| Temperature system A | Temperature | TBD | TBD | TBD | Must test | UNVERIFIED | Research required |
| Weather/storm system | Weather/ambience | TBD | TBD | TBD | Must test | UNVERIFIED | Research required |
| World generation | Terrain/biomes | TBD | TBD | TBD | Must test on fresh world | UNVERIFIED | Research required |
| Structures | Exploration | TBD | TBD | TBD | Must test | UNVERIFIED | Research required |
| Food/water | Survival | TBD | TBD | TBD | Must test | UNVERIFIED | Research required |
| Performance | Optimization | TBD | TBD | Client/server-specific | Must test | UNVERIFIED | Research required |

## Candidate decision record
Do not copy candidates into the final manifest until exact version and dependency checks are complete. Record rejected candidates too, with a short reason, to avoid researching them repeatedly.

## Required evidence per mod
- Official project URL.
- Exact release/version URL.
- Supported Minecraft version.
- Supported loader.
- Dependencies and versions.
- Client/server/both-side classification.
- Changelog or release date.
- Known incompatibilities.
- Test result and log reference.

## Research helper
Use tools/modrinth_audit.py to query Modrinth for exact game-version and loader metadata. A metadata match is only a candidate; it does not replace launch, multiplayer, or gameplay testing.
