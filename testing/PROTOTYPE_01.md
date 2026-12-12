# Prototype 01: Two-player Essential smoke test (NOT the final world)

**Status:** server-side world artifact generated with owner approval. `ANT-PROTO-01` remains a disposable prototype; Minecraft client launch, Essential hosting, and two-player smoke tests are still pending. See `docs/WORLD_ANT-PROTO-01.md`. Seed: `1521419492255597623`.

Extends `testing/MULTIPLAYER_TEST_PLAN.md` with the Stack A layers.

## Environment (both players)
- Java 25 (see matrix; confirm in the launcher's instance settings).
- Fabric Loader: **0.19.5** (locked; both players identical).
- Separate profile/instance named `ANT-PROTO-01` on each PC. Never reuse the main Minecraft profile.
- Mods must be downloaded only from the official Modrinth/CurseForge project pages listed in `research/MOD_COMPATIBILITY.md`.
- Both PCs use identical mod files; run `modpack/scripts/verify-mods.ps1` on both PCs and compare hashes. Record results in `PHASE3_PROTOTYPE_CHECKLIST.md`.

## Layers (add one at a time; stop at the first failure)
| Layer | Adds | Expected check |
|---|---|---|
| L0 | Fabric Loader + Fabric API 0.168.0+26.3 + Essential 1.5.2 | Host and guest launch; create a vanilla world; guest joins through Essential. |
| L1 | + Hardcore Winter target **1.5+26.3-fabric** (CANDIDATE; confirm the exact file metadata and requirements first; fallback 1.4.3) | New world in `ANT-PROTO-01`; cold HUD appears for both; blizzard fog and snow render for both. This is a test plan, not compatibility evidence. |
| L2 | + Lithium (0.26.6) + FerriteCore + Sodium (0.9.4) | Same checks; compare FPS/MSPT with L1. |
| L3 (optional) | + ImmediatelyFast, Sodium Extra | Only if L2 is stable; watch for fog/sky rendering changes. |

Excluded from every layer: other weather, temperature or worldgen mods, shaders, claim mods, structure mods.

## First-launch tasks (L1)
- [x] Record the generated Hardcore Winter server defaults in `research/HARDCORE_WINTER_CONFIG.md`; client config generation remains pending.
- [x] Record exact release metadata and test versions: Hardcore Winter `1.5+26.3-fabric` (Modrinth version `H5ykTBys`, file `X4L5bqVI`), Fabric API `0.168.0+26.3`, Loader `0.19.5`, Java 25. The exact modded server started and generated the save.
- [ ] Confirm the client `latest.log` has no `ERROR` lines from Hardcore Winter or Essential; Essential/client have not been launched yet.

## Scenarios (record for both players)
1. **Join/host:** guest joins; both see the same weather and fog; inventory and cold HUD work for both.
2. **Day 1-5 survival:** with no outside help, can you get fire, shelter and a first food source (fish trap or greenhouse)? Count deaths and time (in-game days) to a stable state.
3. **Blizzard day:** shelter during a Blizzard-intensity day with a heat source; any cold damage?
4. **Greenhouse test:** build glass roof + heat source; confirm a crop grows; then put a stone roof above the glass and confirm it fails (as described).
5. **Fish loop:** fish trap under a frozen lake; craft Fish Oil; refuel lantern.
6. **Mammoth (if encountered):** tame/saddle only if safe; note warmth and saddlebags.
7. **Landmark test:** in a throwaway world, place one vanilla structure NBT with `/place template` to confirm command syntax and that it does not disturb generation.
8. **Resilience:** death and respawn far from base; disconnect/reconnect; stop hosting and rehost; save and reload with progress intact.
9. **Performance (host):** 15 and 45 minutes with both players; log FPS, MSPT (F3), RAM use, stutters. Compare L1 vs L2.
10. **Balance ladder:** only if scenario 2 or 3 fails, apply the next step of `research/BALANCE_AND_RISK.md` section 4 and repeat.

## Stop conditions
Stop and report if: the world fails to load, any chunk corruption or "chunk deleted" style message appears (Lithium 0.26.0 was reported to corrupt chunks; use 0.26.6), the guest cannot join, or the host drops below 20 FPS with one guest.

## Backup and rollback
- Copy the `ANT-PROTO-01` save folder before each layer is added.
- Rollback = remove the last mod file and restore the backup. Do not carry any `ANT-PROTO-01` data into the final world.

## Result template
```
Date:
Minecraft: 26.3   Java:   Fabric Loader:   Fabric API:
Essential:   Hardcore Winter:   Lithium:   Sodium:   FerriteCore:
Host PC: Ryzen 5 3600 / 16 GB / RX 6600 XT      Guest PC: ROG laptop RTX 4070 Ti
Layer reached (L0-L3):
Scenario results (1-10):
Performance (host FPS / MSPT / RAM):
Logs (attach latest.log, crash reports):
Known issues:
Decision: PASS / PASS WITH ISSUES / FAIL   -> Stack A continues / switch to Stack B
```
