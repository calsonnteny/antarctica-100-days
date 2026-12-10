# Roadmap

## Phase 0 — Repository and requirements
- [x] Create project repository.
- [x] Record project brief and working rules.
- [ ] Confirm exact Minecraft 26.3 release/build and official runtime requirements.
- [ ] Confirm Essential availability and compatibility for that exact release.
- [ ] Confirm host and partner hardware/performance constraints.

**Exit gate:** target platform and multiplayer hosting approach are confirmed with sources.

## Phase 1 — Research
- [ ] Research temperature/exposure systems.
- [ ] Research snowstorms, weather, fog, and ambience.
- [ ] Research terrain/world generation and biome control.
- [ ] Research structures, exploration, and environmental storytelling.
- [ ] Research food, water, fuel, and shelter mechanics.
- [ ] Research performance and quality-of-life mods.
- [ ] Fill the compatibility matrix with exact versions and dependencies.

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
