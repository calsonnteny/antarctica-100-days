# POINT.md: handoff (any agent or reviewer reads this first)

## State (2026-12-10)
- Phase 1 research and Phase 2 files are done and merged with the Kimi audit.
- **Nothing has been run in Minecraft.** Scripts were tested only on PowerShell 7 Linux with mocked Modrinth responses.
- Version lock: `modpack/manifest.json`. Where documents disagree, the manifest wins.

## Next, in order
1. L0 on both PCs (`testing/PROTOTYPE_01.md`): Fabric API + Essential; guest joins. (Needs a human.)
2. L1: use the manifest's selected Hardcore Winter target `1.5+26.3-fabric` only after confirming its exact file metadata; the committed audit does not record that metadata or its loader/API floors. If it cannot be confirmed or fails, use the documented 1.4.3 fallback.
3. Run `modpack/scripts/verify-mods.ps1` on both PCs; fill `testing/PHASE3_PROTOTYPE_CHECKLIST.md`.
4. Copy generated config keys into `research/HARDCORE_WINTER_CONFIG.md`.
5. L2 performance mods, only after L1 passes.

## Rules for agents
- One agent edits at a time: `git pull` first, commit small, push when done.
- Never mark anything TESTED or PASS without a log or a result from the owner.
- No final world before the prototype passes. No new mods before L1 passes.
- No tokens, credentials, JAR files, or world saves in the repo.
