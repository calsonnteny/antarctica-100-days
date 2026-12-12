# Roadmap

## Phase 0: Repository and requirements
- [x] Create project repository.
- [x] Record project brief and working rules.
- [~] Confirm exact Minecraft 26.3 release/build and official runtime requirements. (Release 2026-09-15 and Fabric Loader floor 0.19.5 confirmed from fabricmc.net; **Java 25+ is CANDIDATE only**, no official statement retrieved.)
- [x] Confirm Essential availability for that exact release. (Essential 1.5.0 / 1.5.0.1 list Fabric 26.3; hosting behaviour still untested.)
- [x] Confirm host and partner hardware. (Host: Ryzen 5 3600, 16 GB DDR4-2666, RX 6600 XT. Partner: ROG laptop, RTX 4070 Ti. The host PC is the performance limit because Essential hosts on the host's machine.)

**Exit gate:** target platform and hosting approach confirmed with sources. *Open item: official Java statement.*

## Phase 1: Research
- [x] Research temperature/exposure systems. (Stack A chosen: Hardcore Winter.)
- [x] Research snowstorms, weather, fog, and ambience. (Hardcore Winter includes its own; alternatives excluded.)
- [x] Research terrain/world generation and biome control. (Hardcore Winter rebuilds the overworld; other worldgen excluded.)
- [~] Research structures, exploration, and environmental storytelling. (No research-station mod found; hand-placed landmark plan needs a prototype test.)
- [~] Research food, water, fuel, and shelter mechanics. (From the mod description; unverified in play.)
- [x] Research performance and quality-of-life mods. (Lithium, FerriteCore, Sodium as candidates.)
- [~] Fill the compatibility matrix with exact versions and dependencies. (Done in `research/MOD_COMPATIBILITY.md`; gaps: Hardcore Winter 1.5 version floors, official pages for FerriteCore and Lithium 0.26.2.)

**Exit gate:** every selected mod has evidence for exact game version, Fabric, dependencies, side, and multiplayer suitability. *Open items listed above; close with `tools/modrinth_audit.py` from the owner's PC.*

## Phase 2: Modpack architecture
- [x] Select one primary temperature system: Hardcore Winter (owner decision 2026-12-10).
- [x] Resolve overlapping or conflicting mechanics (see matrix section 4).
- [x] Separate required, optional-client, and development tools. (`modpack/manifest.json`.)
- [x] Produce a minimal baseline manifest. (Version lock; not tested, no `.mrpack`.)
- [x] Define installation/update/rollback process. (`docs/INSTALL_WINDOWS.md`.)

**Exit gate:** a small, internally consistent candidate pack is approved.

## Phase 3: Prototype (world save generated; client/multiplayer tests pending)
- [x] Generate disposable `ANT-PROTO-01` server-side save; verify Survival, Normal, commands disabled, and exact 26.3 DataVersion.
- [ ] Create/use a clean CurseForge client instance (`ANT-PROTO-01`, see `testing/PROTOTYPE_01.md`).
- [ ] Add Fabric Loader and required API/dependencies on both clients.
- [ ] Add Essential on both clients and verify exact file version.
- [ ] Add mods in small batches (layers L0-L3).
- [ ] Launch client, inspect logs, and test key mechanics.
- [ ] Test two-player join and host behavior.
- [x] Record the server-generated Hardcore Winter default config in `research/HARDCORE_WINTER_CONFIG.md`; compare client-generated config when launched.

**Exit gate:** stable two-player prototype with no unresolved critical errors, and the go/no-go criteria in `research/BALANCE_AND_RISK.md` met.

## Phase 4: World and progression
- [ ] Define world-generation approach and seed strategy.
- [ ] Design spawn, shelter, landmarks, and expedition routes.
- [ ] Add research facilities/ruins and discoveries (hand-placed landmark approach).
- [ ] Design day 1-100 milestone progression.
- [ ] Implement custom datapacks/quests only where needed.
- [ ] Back up and freeze world-generation configuration before final world creation.

**Exit gate:** fresh world supports the intended gameplay arc. **No final world before Phase 3 passes.**

## Phase 5: QA and packaging
- [ ] Test clean installation on host.
- [ ] Test clean installation on partner's PC.
- [ ] Verify matching mod/config versions.
- [ ] Test reconnects, death/respawn, dimensions, and world persistence.
- [ ] Record performance and known issues.
- [ ] Produce installation guide and final manifest.
- [ ] Create a backup and rollback procedure.

**Exit gate:** both players can install, join, play, leave, and rejoin reliably.
