# Mod Compatibility Matrix

**Rule:** a mod is not approved until its exact Minecraft 26.3 + Fabric release and dependencies are verified from an authoritative source.

Status meanings:
- **UNVERIFIED** — not yet checked against authoritative release metadata.
- **CANDIDATE** — worth investigating; not approved for installation.
- **VERIFIED** — exact release and requirements confirmed with source evidence.
- **TESTED** — launched and exercised in this project's test instance.
- **REJECTED** — incompatible, unsuitable, abandoned, or redundant.

| Project | Category | Exact MC 26.3 Fabric version | Dependencies | Side | Essential suitability | Status | Evidence / checked date |
|---|---|---|---|---|---|---|---|
| Essential | Multiplayer hosting | TBD | TBD | Client/both as specified upstream | Core requirement | UNVERIFIED | Official project page required |
| Fabric API | Library | TBD | Fabric Loader | Usually both where required | Dependency only | UNVERIFIED | Official Modrinth/GitHub |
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
