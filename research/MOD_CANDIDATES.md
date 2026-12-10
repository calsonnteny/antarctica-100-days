# Mod Research Queue

This is a research queue, not an approved mod list. Confirm exact Minecraft 26.3 Fabric availability before recommending installation.

## Research categories
1. Temperature, cold exposure, insulation, clothing, and heat sources.
2. Snow accumulation, blizzards, wind, fog, visibility, and weather ambience.
3. Antarctic-like terrain, snow/ice biomes, world generation, and biome placement.
4. Abandoned research stations, ruins, underground facilities, and loot.
5. Food preservation, cooking, water/ice, fuel, and shelter.
6. Environmental storytelling, journals, maps, discoveries, and optional horror.
7. Co-op objectives and lightweight quest/progression systems.
8. Performance, memory, rendering, and server/client stability.

## Initial leads to verify
These are leads from preliminary research only; none is approved:
- Hardcore Winter — investigate its current project page, loader, exact game versions, and mechanics.
- Coldsnap — investigate datapack/mod format, exact game version, and overlap with other temperature systems.
- Climate Survival — investigate exact version and whether it is a datapack or mod for the target release.
- ReTerraForged — investigate current maintenance, Fabric support, exact game version, and world-creation workflow.
- AdoraBuild: Structures — investigate exact version, dependencies, and worldgen compatibility.
- Immersive Storms — investigate exact version, loader, and multiplayer behavior.

For every lead, update the compatibility matrix with evidence. If a project has no exact 26.3 Fabric build, leave it unverified or reject it; do not substitute a neighboring version.

## Lead resolution log (2026-12-10)

| Lead | Result |
|---|---|
| Hardcore Winter | ✅ exact build `1.5+26.3-fabric`, deps: Fabric API. Primary temperature candidate. |
| Coldsnap | ❌ no 26.3 Fabric version found on Modrinth — rejected. |
| Climate Survival | ⚠️ has 26.3 Fabric build but overlaps with dedicated temperature mods — deprioritized, revisit as fallback only. |
| ReTerraForged | ❌ no 26.3 Fabric build — rejected. Use Terralith (2.6.5+26.3, needs Lithostitched) or vanilla+datapack instead. |
| AdoraBuild: Structures | ✅ `2.12` for 26.3 Fabric, no deps. |
| Immersive Storms | ✅ `1.8.0+26.3` but **client-only** — multiplayer coherence unproven; verify in Phase 3. |

## Next research queue (Phase 1 remainder / Phase 2 input)
1. Quest/progression system for the 100-day arc (lightweight, Fabric 26.3, co-op friendly).
2. Ambient sound/horror seasoning mods (add fog/atmosphere: check "Effective"-style and fog mods for 26.3).
3. Storage/organization and map/navigation mods suitable for expeditions.
4. Backup/modpack export tooling (Modrinth pack format / packwiz) for reproducible installs.
