# Antarctica: 100 Days Survival

A two-player Minecraft Java survival project built around an Antarctic expedition: cold exposure, shelter, storms, scarce resources, exploration, abandoned research sites, environmental storytelling, and optional mystery/horror.

## Project goals
- Playable by two people using Fabric and Essential (one player hosts).
- Target Minecraft Java **26.3**, subject to verification against official release metadata and each dependency.
- Deliver a tested modpack, world save, configuration, custom datapacks/quests where useful, and installation instructions for both players.
- Prefer stable, maintained mods and a coherent gameplay loop over a large mod count.

## Current status
**Prototype 01 save generated and verified server-side** on Minecraft 26.3 + Fabric + Hardcore Winter. The save is Survival/Normal with commands disabled. CurseForge client launch, Essential hosting, and two-player tests remain pending; see `docs/WORLD_ANT-PROTO-01.md` and `docs/INSTALL_CURSEFORGE_ANT-PROTO-01.md`.

## Repository map
- `PROJECT_BRIEF.md` — scope and design pillars.
- `CLAUDE_INSTRUCTIONS.md` — working rules for Claude.
- `ROADMAP.md` — phased plan and acceptance gates.
- `research/MOD_COMPATIBILITY.md` — evidence-based compatibility matrix.
- `research/MOD_CANDIDATES.md` — candidate research queue.
- `testing/MULTIPLAYER_TEST_PLAN.md` — two-player test checklist.
- `CHANGELOG.md` — meaningful project changes.

## Non-goals
- Do not assume a mod supports 26.3 because it supports an older version.
- Do not bundle unverified, unofficial, or redistributed JARs.
- Do not add overlapping temperature/thirst systems without a deliberate design decision.
- Do not treat a successful launch as proof that multiplayer gameplay is correct.

## How to contribute
Record source URLs, exact game version, loader, mod version, side requirements, dependencies, and verification date for every proposed mod. Keep decisions and test results in this repository.
