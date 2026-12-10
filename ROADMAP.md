# Roadmap

## Phase 0 — Repository and requirements
- [x] Create project repository.
- [x] Record project brief and working rules.
- [x] Confirm exact Minecraft 26.3 release/build and official runtime requirements. → 26.3 "Wilderness Bound" released 2026-09-15, minimum Java SE 25, datapack format 121.0 (verified 2026-12-10).
- [x] Confirm Essential availability and compatibility for that exact release. → Essential 1.5.0 [Fabric 26.3] on CurseForge (file 8894626, 2026-09-16); essential.gg/downloads lists 26.3 Fabric.
- [ ] Confirm host and partner hardware/performance constraints. *(still needs user input — see POINT.md)*

**Exit gate:** target platform and multiplayer hosting approach are confirmed with sources.

## Phase 1 — Research
- [x] Research temperature/exposure systems. → Hardcore Winter / EnvironmentZ / Natural Temperature all have exact 26.3 Fabric builds (2026-12-10 audit).
- [x] Research snowstorms, weather, fog, and ambience. → Immersive Storms 1.8.0+26.3 (client-only, flagged); Snow! Real Magic! 26.3.4+fabric; Snow Under Trees v1.7.1.
- [x] Research terrain/world generation and biome control. → Terralith 2.6.5+26.3 (needs Lithostitched); ReTerraForged rejected (no 26.3 build).
- [x] Research structures, exploration, and environmental storytelling. → AdoraBuild: Structures 2.12; Repurposed Structures 7.8.5+26.3-fabric.
- [x] Research food, water, fuel, and shelter mechanics. → Dehydration 1.5.0+26.3-fabric (needs Cloth Config). Fuel/shelter via Hardcore Winter + vanilla.
- [x] Research performance and quality-of-life mods. → Sodium mc26.3-0.9.4-fabric; Lithium mc26.3-0.26.6-fabric.
- [x] Fill the compatibility matrix with exact versions and dependencies. → research/MOD_COMPATIBILITY.md updated; evidence in reports/.

**Exit gate:** every selected mod has evidence for exact game version, Fabric, dependencies, side, and multiplayer suitability.

## Phase 2 — Modpack architecture
- [ ] Select one primary temperature system.
- [ ] Resolve overlapping or conflicting mechanics.
- [ ] Separate required, optional-client, and development tools.
- [ ] Produce a minimal baseline manifest.
- [ ] Define installation/update/rollback process.

**Exit gate:** a small, internally consistent candidate pack is approved.

## Phase 3 — Prototype
- [ ] Create a clean test instance.
- [ ] Add Fabric Loader and required API/dependencies.
- [ ] Add Essential after exact-version verification.
- [ ] Add mods in small batches.
- [ ] Launch, create test world, inspect logs, and test key mechanics.
- [ ] Test two-player join and host behavior.

**Exit gate:** stable two-player prototype with no unresolved critical errors.

## Phase 4 — World and progression
- [ ] Define world-generation approach and seed strategy.
- [ ] Design spawn, shelter, landmarks, and expedition routes.
- [ ] Add research facilities/ruins and discoveries.
- [ ] Design day 1–100 milestone progression.
- [ ] Implement custom datapacks/quests only where needed.
- [ ] Back up and freeze world-generation configuration before final world creation.

**Exit gate:** fresh world supports the intended gameplay arc.

## Phase 5 — QA and packaging
- [ ] Test clean installation on host.
- [ ] Test clean installation on partner's PC.
- [ ] Verify matching mod/config versions.
- [ ] Test reconnects, death/respawn, dimensions, and world persistence.
- [ ] Record performance and known issues.
- [ ] Produce installation guide and final manifest.
- [ ] Create a backup and rollback procedure.

**Exit gate:** both players can install, join, play, leave, and rejoin reliably.
