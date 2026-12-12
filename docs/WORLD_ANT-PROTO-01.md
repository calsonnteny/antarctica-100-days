# ANT-PROTO-01 — world record

Status: disposable prototype save generated and server-side verified. This is not the final ANTARCTICA world. The Minecraft client, Essential hosting, and two-player session remain untested.

## World

- Minecraft Java 26.3, DataVersion 5023.
- Fabric Loader 0.19.5; Fabric API 0.168.0+26.3; Hardcore Winter 1.5+26.3-fabric.
- Seed: `1521419492255597623`.
- Saved world spawn: `(1, 79, -32)`; exact player respawn radius set to 0.
- Game mode: Survival. Difficulty: Normal. Hardcore: off. Cheats/commands: disabled in the saved world (`allowCommands=false`).
- The exact Hardcore Winter generator reports the nearest snowy village at `(608, -752)`, 942 blocks from spawn. This is from the modded world, not a vanilla seed-map prediction.

## Spawn and co-op build area

A small spruce shelter sits at spawn on a leveled 21×21 snow plot, outlined with packed ice. It has two beds, a lit campfire with a chimney, crafting table, furnace, lantern, and empty barrel/chest. The clearing is reserved as a shared starting base footprint. No starter items were placed in storage.

The physical structures were created during world-building from the isolated server console. The delivered save has commands disabled; players enter and play in Survival normally.

## Seed choice and world-generation caveat

The seed was shortlisted from this Java 26.3 listing: https://minecrafttools.wiki/guides/best-minecraft-seeds-26-3 (it lists a vanilla plains village 112 blocks away), then checked under the project's actual Hardcore Winter generator. Hardcore Winter replaces the overworld generation and structure distribution, so vanilla claims about a nearby village do not carry over. The measured in-mod snowy village distance (942 blocks) is the useful reference for this save.

Hardcore Winter release metadata: https://modrinth.com/version/H5ykTBys
Minecraft 26.3 release: https://www.minecraft.net/en-us/article/minecraft-java-edition-26-3
Fabric Loader metadata: https://meta.fabricmc.net/v2/versions/loader/26.3/0.19.5/server/json
Fabric API 0.168.0+26.3: https://modrinth.com/version/MkVuWdxf

## Verification boundary

Verified on the official Minecraft 26.3 server artifact with Fabric Loader 0.19.5, Fabric API 0.168.0+26.3, and the exact Hardcore Winter file (version ID `H5ykTBys`, file ID `X4L5bqVI`). The server reached `Done`; the save contains generated region data and was reopened by the same modded server. NBT values confirm Survival, Normal, DataVersion 5023, and commands disabled. The shelter, beds, campfire, floor, pad, and border were checked in-world.

Not yet verified: launch from the CurseForge client, Essential host/invite, second-player join/rejoin, client visuals/HUD, 45-minute stability, and backup/restore. Keep this world disposable until the project checklist passes. Do not add or remove world-generation mods after opening it without taking a copy first.
