# Mod Compatibility Matrix

**Rule:** a mod is not approved until its exact Minecraft 26.3 + Fabric release and dependencies are verified from authoritative sources and then tested in this project. A Modrinth/CurseForge page listing "26.3" is **not** a test result.

**Date checked:** 2026-12-10 (re-check before packaging; versions move fast).
**Decision (owner, 2026-12-10):** Stack A. Hardcore Winter is the primary temperature/weather/worldgen system. No final world until the prototype passes.

## Status meanings
- **VERIFIED**: exact release, MC 26.3, Fabric and requirements confirmed on the project's own page or release notes. *Still not tested in game.*
- **CANDIDATE**: evidence exists but is incomplete (beta, third-party-only source, dependency unconfirmed, exact file unconfirmed).
- **NOT COMPATIBLE**: documented conflict, no 26.3 build, or fails a hard requirement of Stack A. Where the conflict is documented but untested, the row says so.
- **TESTED**: launched and exercised in this project (none yet).

## 1. Platform and core

| Item | Version / constraint | Status | Source | Notes |
|---|---|---|---|---|
| Minecraft Java | 26.3 "Wilderness Bound", released 2026-09-15 | VERIFIED | https://fabricmc.net/2026/09/15/263.html | Release date from Fabric's 26.3 article. |
| Java runtime | **Java 25+** | CANDIDATE | https://minecraft.pl/en/versions/java-26-3 (aggregator); mod pages: https://modrinth.com/mod/os-weather , https://www.planetminecraft.com/mod/stormfront-mod/ | No Mojang/Fabric page stating the minimum was retrieved. Many independent mod pages agree on Java 25 for 26.x. The official launcher bundles its own runtime; Prism/MultiMC need Java 25 selected manually. Do not use Java 21 for 26.x. |
| Fabric Loader | **Floor 0.19.5** (required by Hardcore Winter 1.4.3). Fabric's 26.3 article: "latest stable ... (currently 0.19.5)" on 2026-09-15 | VERIFIED (floor) | https://fabricmc.net/2026/09/15/263.html ; https://modrinth.com/mod/hardcore-winter/version/1.4.3+26.3-fabric | 0.20.1 is **not** the project minimum. |
| Fabric Loader 0.20.1 | Published on official Maven 2026-10-19 | CANDIDATE | https://maven.fabricmc.net/net/fabricmc/fabric-loader/0.20.1/ | Exists; "stable" channel status not confirmed. Some third-party mods require >=0.20.1, Stack A does not. Use the latest stable the Fabric installer offers; it must be >=0.19.5. |
| Fabric API | **Floor 0.161.0+26.3** (Hardcore Winter 1.4.3) | VERIFIED (floor) | https://modrinth.com/mod/hardcore-winter/version/1.4.3+26.3-fabric | **0.160.5+26.3 is below the floor** (https://modrinth.com/mod/fabric-api/version/oCYG2H4L). Do not use it with Hardcore Winter 1.4.3. |
| Fabric API (pinned) | **0.168.0+26.3** (MkVuWdxf, 2026-12-01, Release) | VERIFIED (listing) | https://modrinth.com/mod/fabric-api/version/0.168.0+26.3 | Re-verified 2026-12-10. 0.169.0+26.3 (2026-12-04) is listed as Beta; not used. |
| Essential | **1.5.2** for Fabric 26.3 | CANDIDATE | https://www.curseforge.com/minecraft/mc-mods/essential-mod/files/9189689 (1.5.1 notes, lists 1.5.2) ; https://modgrid.org/mod/essential (third party) | 1.5.1 notes: fixes not being able to OP players when hosting on 26.3. Replaces the earlier 1.5.0 listing. Hosting with this pack is untested. |

## 2. Primary system (Stack A)

| Item | Version | Status | Source | Notes |
|---|---|---|---|---|
| **Hardcore Winter** | Page/audit lists 26.3 Fabric and version **1.5**; exact 1.5 file ID and loader/API floors are not recorded in the committed audit. **Verified fallback file: 1.4.3+26.3-fabric** (2026-09-19) | CANDIDATE | https://modrinth.com/mod/hardcore-winter ; https://modrinth.com/mod/hardcore-winter/version/1.4.3+26.3-fabric | Manifest and POINT select 1.5 as the Prototype 01 target, pending confirmation of exact file metadata and requirements; it is not a compatibility/test result. Fallback 1.4.3 has version ID I3kgKooh and requires Loader 0.19.5+ and Fabric API 0.161.0+. The author says 1.4.x worlds carry over. Must be installed on both client and host. Rebuilds the overworld; anything else touching worldgen, biomes or structure placement "will fight with it" (author). |
| Difficulty config | Config file exists (keys seen in 1.4.0 notes: `stormFog`, `skyGrading`, `suppressExperimentalWarning`; file rewritten on every load) | UNVERIFIED | https://modrinth.com/mod/hardcore-winter/version/1.4.0+26.2-fabric | **No documented difficulty or cold-rate setting was found.** Do not assume one exists. First prototype task: launch once, read the generated config, record every key in `research/HARDCORE_WINTER_CONFIG.md`. |

## 3. Performance (host PC: Ryzen 5 3600, 16 GB DDR4-2666, RX 6600 XT)

| Item | Version | Status | Source | Notes |
|---|---|---|---|---|
| Sodium | mc26.3-**0.9.3-beta.4**-fabric (client-side, Beta) | CANDIDATE | https://modrinth.com/version/2MZWfUts | Official page lists 26.3 Fabric. It is a beta; a third-party list shows 0.9.2 as the stable build (https://github.com/HugoAndresAmayaChairez/mycorrhiza/wiki/EN-Compatibility). Test against Hardcore Winter's storm fog and sky grading (untested interaction). |
| Lithium | **0.26.2** (reported); official tags seen: 0.26.0, **0.26.1** | CANDIDATE | https://newreleases.io/project/github/CaffeineMC/lithium/release/mc26.3-0.26.1 ; 0.26.2 via https://github.com/DragomirFr/Dragomir/releases | **Do not use 0.26.0**: the 0.26.1 notes say it disables an optimization that causes chunk corruption. Use >=0.26.1, preferably 0.26.2 once its official page is confirmed. Back up worlds. |
| FerriteCore | 9.0.0 | CANDIDATE | third-party only (mycorrhiza wiki list above) | Official page not retrieved. Low-risk memory saver. |
| ImmediatelyFast | 1.17.1+26.3-fabric | CANDIDATE | third-party only (same list) | Optional, client-side. |
| Sodium Extra | mc26.3-0.9.4 (Release) | VERIFIED (listing) | https://modrinth.com/mod/sodium-extra/version/mc26.3-0.9.4+fabric | Optional. Touches fog handling, which may interact with Hardcore Winter's storm fog. Leave out of baseline. |
| C2ME | 0.4.2-alpha.0.106+26.3 | CANDIDATE, excluded | third-party list | Alpha. Excluded from baseline. |
| Iris + shaders | Iris 1.11.7+26.3 (third-party) | CANDIDATE, excluded | third-party list | Hardcore Winter draws its own fog, sky and lightmap grading; shaders untested against it. Revisit after the baseline passes. |
| ModernFix | none for 26.x | NOT COMPATIBLE | third-party list | No 26.3 build found. |

## 4. Evaluated and excluded from Stack A

| Item | Version seen | Status | Source | Reason |
|---|---|---|---|---|
| Homeostatic | 26.3 listed | CANDIDATE, excluded | https://modrinth.com/mod/oDobngty | Second temperature system. Rule: one primary system. Fallback for Stack B only. |
| Temperate Core | 1.0.0 (Loader 0.20.1+, Java 25+) | CANDIDATE, excluded | https://www.curseforge.com/minecraft/mc-mods/temperate-core | Overlaps Hardcore Winter's cold exposure. |
| Stormfront / OS Weather / Everlasting Winter | 26.3 listed | CANDIDATE, excluded | https://www.planetminecraft.com/mod/stormfront-mod/ ; https://modrinth.com/mod/os-weather ; https://modrinth.com/project/everlasting-winter | Overlap with Hardcore Winter's weather; would fight over snow and fog. |
| Kinda Winter Mode / Winter Mode datapacks | 26.x | NOT COMPATIBLE (documented, untested) | https://modrinth.com/project/eRgCVTXo | Author states incompatibility with anything overriding vanilla generation; Hardcore Winter rebuilds the overworld. |
| Ice Caves Backport | 0.1.7+26.3-fabric | NOT COMPATIBLE (expected, untested) | https://modrinth.com/mod/icb/version/DWEk0J4f | Adds a biome via worldgen. |
| Avali Nexus + TerraBlender | 26.3 | NOT COMPATIBLE (expected, untested) | https://github.com/Maxime66410/AvaliNexus/wiki | TerraBlender adds a biome to the overworld; off-theme. |

## 5. Structures / research station

| Item | Version | Status | Source | Notes |
|---|---|---|---|---|
| Repurposed Structures | 7.8.5+26.3-fabric | CANDIDATE, excluded from baseline | https://modrinth.com/mod/repurposed-structures-fabric/version/x253ZohV | Changes where structures spawn, which Hardcore Winter warns against. Isolated experiment only. |
| Antarctic research-station mod/datapack for 26.3 | n/a | **None found** | searches 2026-12-10 | Only map/schematic downloads (e.g. https://www.planetminecraft.com/project/arctic-research-station/); licences and permissions unchecked. |
| **Chosen approach** | Hand-placed landmark: vanilla structure NBT + `/place template` from a project datapack | UNVERIFIED | n/a | Does not touch worldgen, so it cannot conflict with Hardcore Winter. Needs a prototype test (command syntax and 26.3 behaviour). Hardcore Winter already provides wrecks, towers, hot springs, books and NPC events. |

## Evidence required per mod
Official project URL; exact version URL; supported MC version; loader; dependencies; side; changelog/release date; known incompatibilities; test result and log reference.

## Research helper
tools/modrinth_audit.py queries the Modrinth API for exact game-version and loader metadata. Run it from the owner's PC (the research session could not reach the Modrinth API) to close every "exact file / dependency" gap above.

## 6. Merge notes (2026-12-10, after the Kimi audit in reports/modrinth-audit.md)
These notes override older rows above.
- Hardcore Winter: baseline is now **1.5+26.3-fabric** (requires Fabric API; loader and API version floors for 1.5 not checked). Fallback: 1.4.3.
- Fabric API stays at 0.168.0+26.3; 0.169.0+26.3 was listed as Beta.
- Layer versions: Sodium mc26.3-0.9.4-fabric, Lithium mc26.3-0.26.6-fabric.
- Java 25: minecraft.wiki page cited by Kimi (https://minecraft.wiki/w/Java_Edition_26.3).
- Terralith: excluded (worldgen conflict). Dehydration: deferred.
