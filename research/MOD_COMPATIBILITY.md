# Mod Compatibility Matrix

**Rule:** a mod is not approved until its exact Minecraft 26.3 + Fabric release and dependencies are verified from authoritative sources and then tested in this project.

Status meanings:
- **UNVERIFIED** — not yet checked against authoritative release metadata.
- **CANDIDATE** — exact-version metadata lead found; not yet validated in-game.
- **VERIFIED** — exact release and requirements confirmed with source evidence.
- **TESTED** — launched and exercised in this project's test instance.
- **REJECTED** — incompatible, unsuitable, abandoned, or redundant.

**Platform verification date: 2026-12-10** (all rows below re-checked this date via Modrinth API v2 unless noted).

## Platform

| Component | Exact version | Evidence | Status |
|---|---|---|---|
| Minecraft Java 26.3 "Wilderness Bound" | release 2026-09-15, datapack format 121.0, **minimum Java SE 25** | https://minecraft.wiki/w/Java_Edition_26.3 | VERIFIED |
| Fabric Loader | 0.19.5 (per Fabric 26.3 release article; re-check latest stable at install time) | https://www.fabricmc.net/2026/09/15/263.html | CANDIDATE |
| Fabric API | 0.169.0+26.3 | https://modrinth.com/mod/fabric-api (14 matching versions on Modrinth) | VERIFIED |
| Essential | 1.5.0 [Fabric 26.3], CurseForge file 8894626, published 2026-09-16; official downloads list "26.3 Fabric" | https://www.curseforge.com/minecraft/mc-mods/essential-mod/files/8894626 , https://essential.gg/downloads | VERIFIED |
| Java runtime | **Java 25** (launcher bundles Microsoft OpenJDK 25; server/manual installs need own Java 25) | https://minecraft.wiki/w/Java_Edition_26.3 | VERIFIED |

> **Note:** Minecraft 26.4 released 2026-12-08. Decision: **stay on 26.3** — the pack is designed and researched around it, and mod coverage for 26.3 is mature. Re-evaluate only if a key mod skips 26.3.

## Candidate mods (all audited via tools/modrinth_audit.py, game_version=26.3, loader=fabric)

| Project | Category | Exact MC 26.3 Fabric version | Dependencies | Side | Status |
|---|---|---|---|---|---|
| [Fabric API](https://modrinth.com/mod/fabric-api) | Library | 0.169.0+26.3 | — | client/server/both | VERIFIED |
| [Hardcore Winter](https://modrinth.com/mod/hardcore-winter) | Temperature | 1.5+26.3-fabric | Fabric API (required) | client_and_server | CANDIDATE |
| [EnvironmentZ](https://modrinth.com/mod/environmentz) | Temperature | 2.4.0+26.3-fabric | Fabric API, Cloth Config (required) | client_and_server | CANDIDATE |
| [Natural Temperature](https://modrinth.com/mod/natural-temperature) | Temperature | 1.2.6 | — | server_only | CANDIDATE |
| [Immersive Storms](https://modrinth.com/mod/immersive-storms) | Weather/ambience | 1.8.0+26.3 | Fabric API, YACL (required) | **client_only** | CANDIDATE — client-only means visuals are local; verify MP behavior before relying on it |
| [Snow! Real Magic!](https://modrinth.com/mod/snow-real-magic) | Snow physics | 26.3.4+fabric | Kiwi (required), Cloth Config (optional) | client_and_server | CANDIDATE |
| [Snow Under Trees](https://modrinth.com/mod/snow-under-trees) | Snow visuals | v1.7.1 | Fabric API, Forge Config API Port (required) | server_only | CANDIDATE |
| [Better Snow Coverage](https://modrinth.com/mod/better-snow-coverage) | Snow visuals | 0.4.2+mc26.2 | YACL, Sodium (required), Fabric API, Mod Menu (optional) | client_only | REJECTED — latest build targets 26.2, no exact 26.3 version |
| [Terralith](https://modrinth.com/mod/terralith) | Worldgen | 2.6.5+26.3 | Lithostitched (required) | server_only | CANDIDATE — worldgen: must be decided **before** final world creation |
| [AdoraBuild: Structures](https://modrinth.com/mod/adorabuild-structures) | Structures | 2.12 | — | client_and_server | CANDIDATE |
| [Repurposed Structures (Fabric)](https://modrinth.com/mod/repurposed-structures-fabric) | Structures | 7.8.5+26.3-fabric | Fabric API, MidnightLib (required) | server_only | CANDIDATE |
| [Dehydration](https://modrinth.com/mod/dehydration) | Water/thirst | 1.5.0+26.3-fabric | Fabric API, Cloth Config (required) | client_and_server | CANDIDATE |
| [Sodium](https://modrinth.com/mod/sodium) | Performance | mc26.3-0.9.4-fabric | — | client_only | CANDIDATE |
| [Lithium](https://modrinth.com/mod/lithium) | Performance | mc26.3-0.26.6-fabric | — | prefers both | CANDIDATE |

Full summary in `reports/modrinth-audit.md` (regenerate full JSON evidence with `python3 tools/modrinth_audit.py`, see POINT.md).

## Rejected / closed leads

| Lead | Reason | Date |
|---|---|---|
| ReTerraForged | No 26.3 Fabric build on Modrinth as of 2026-12-10; rules forbid substituting neighboring versions | 2026-12-10 |
| Better Snow Coverage | Latest build `0.4.2+mc26.2` targets 26.2; no exact 26.3 version | 2026-12-10 |
| Coldsnap | No 26.3 Fabric version found on Modrinth | 2026-12-10 |
| Climate Survival (`climatesurvival`) | Exists for 26.3 Fabric but overlaps with dedicated temperature mods; deprioritized — revisit only if Hardcore Winter/EnvironmentZ fail testing | 2026-12-10 |

## Open decisions (Phase 2)

1. **Primary temperature system — pick ONE:**
   - Hardcore Winter: purpose-built winter survival, light deps (Fabric API only). **Recommended default.**
   - EnvironmentZ: mature, needs Cloth Config; more generic biome-temperature system.
   - Natural Temperature: server-only, but newer/less proven.
   Overlap rule: do NOT combine two temperature systems.
2. **Worldgen:** Terralith adds terrain variety but changes worldgen → must be frozen before final world creation. Alternative: vanilla snowy biomes + datapack biome control.
3. **Immersive Storms is client-only** — confirm whether storm states still feel coherent in two-player Essential hosting, or find a server-authoritative weather mod.
4. Quest/progression system for the 100-day arc not yet researched (next queue item).

## Required evidence per mod (unchanged rule)
- Official project URL; exact release/version URL; supported MC version; loader; dependencies and versions; side classification; changelog/release date; known incompatibilities; test result and log reference.
