# Changelog

All notable project changes are recorded here.

## 2026-12-10 — Prototype world artifact generated (server-side only)

- Save: `ANT-PROTO-01`; seed `1521419492255597623`.
- Generated with Minecraft 26.3, Fabric Loader 0.19.5, Fabric API 0.168.0+26.3, and Hardcore Winter 1.5+26.3-fabric.
- World metadata checked after save: DataVersion 5023, Survival, Normal, cheats disabled (`allowCommands=false`); spawn camp and 21×21 shared base plot present.
- Under the Hardcore Winter generator, `/locate structure minecraft:village_snowy` returned X=608, Z=-752, 942 blocks from spawn.
- This is a disposable prototype, not the final world. No Minecraft client launch, Essential host/invite, or guest join test has been performed. See `docs/WORLD_ANT-PROTO-01.md` and `docs/INSTALL_CURSEFORGE_ANT-PROTO-01.md`.

## 2026-12-10: Merge with Kimi audit
- Baseline Hardcore Winter raised to 1.5+26.3-fabric (per Kimi Modrinth audit); 1.4.3 kept as fallback.
- Layer versions: Sodium 0.9.4, Lithium 0.26.6.
- Terralith and other worldgen/structure mods excluded; Dehydration deferred.

## 2026-12-10 — Phase 0/1 platform verification + candidate audit (Kimi session)
- Verified platform: MC 26.3 "Wilderness Bound" (2026-09-15, Java 25, datapack format 121.0); Fabric API 0.169.0+26.3; Essential 1.5.0 [Fabric 26.3]. Decision recorded: stay on 26.3 despite 26.4 releasing 2026-12-08.
- Audited 14 candidate mods against exact 26.3 + Fabric via Modrinth API; summary committed to `reports/modrinth-audit.md` (full JSON regenerable, see POINT.md).
- Updated `research/MOD_COMPATIBILITY.md` with verified platform rows, candidate table, and rejected leads (ReTerraForged, Better Snow Coverage, Coldsnap).
- Updated `modpack/manifest.json` with structured candidate pack, dependency tree, and rejection reasons.
- Updated ROADMAP Phase 0 (exit gate met except hardware info) and Phase 1 research checkboxes.
- Added `POINT.md` handoff for the next session.

## 2026-12-10: Phase 2 baseline (not tested)
- Locked Loader 0.19.5, Fabric API 0.168.0+26.3 (re-verified), Hardcore Winter 1.4.3 (instead of 1.5.x), Essential 1.5.2.
- Lithium, FerriteCore, Sodium moved to layers added after the baseline passes.
- Added Windows install guide, result checklist, verify and backup scripts.

## 2026-12-10: Phase 1 research (Stack A) and prototype preparation
- Owner chose Stack A (Hardcore Winter as the primary temperature/weather/worldgen system). No final world will be created before Prototype 01.
- Rewrote `research/MOD_COMPATIBILITY.md` with sourced VERIFIED / CANDIDATE / NOT COMPATIBLE statuses.
- Added `research/BALANCE_AND_RISK.md` (100-day survivability analysis, go/no-go criteria, balancing ladder).
- Added `testing/PROTOTYPE_01.md` (two-player Essential smoke test, not yet run).
- Updated `modpack/manifest.json` (research manifest only; Fabric API floor corrected to 0.161.0+26.3; earlier 0.168.0+26.3 entry marked UNVERIFIED).
- Updated `research/MOD_CANDIDATES.md` with Phase 1 outcomes.
- Corrections: Fabric Loader 0.20.1 is not the minimum (floor 0.19.5); Lithium 0.26.0 must be avoided.
- Nothing has been launched or tested yet.

## 2026-12-10: Repository bootstrap
- Added project brief and Claude working instructions.
- Added phased roadmap.
- Added compatibility matrix and research queue.
- Added two-player multiplayer test plan.
- No mods have been approved or packaged yet.
