# POINT.md — Handoff Notes

**Session date:** 2026-12-10 (Kimi)
**Branch state:** everything below committed; continue from here.

## What is done

1. **Phase 0 exit gate — mostly met.** Platform verified with sources:
   - MC 26.3 "Wilderness Bound", released 2026-09-15, **Java 25 required**, datapack format 121.0.
   - Fabric API 0.169.0+26.3 (14 builds on Modrinth).
   - Essential 1.5.0 [Fabric 26.3] exists (CurseForge file 8894626, 2026-09-16; essential.gg/downloads lists 26.3 Fabric).
   - **Decision recorded:** stay on 26.3. MC 26.4 released 2026-12-08 — do not chase it; 26.3 mod coverage is mature.
   - Still missing: host/partner hardware specs (user must provide).

2. **Phase 1 research — first full audit complete.** 14 mods audited via `tools/modrinth_audit.py` (evidence in `reports/modrinth-audit.json/.md`). See `research/MOD_COMPATIBILITY.md` for the full matrix with dependencies resolved to slugs.

3. Key decisions / rejections:
   - Primary temperature: **Hardcore Winter 1.5+26.3-fabric** (recommended; EnvironmentZ = fallback; never combine two temperature systems).
   - Thirst: **Dehydration 1.5.0+26.3-fabric** (+ Cloth Config).
   - Rejected: ReTerraForged, Coldsnap, Better Snow Coverage (no exact 26.3 build).
   - **Terralith is a worldgen mod — decide before final world creation.** Do not add later.
   - Immersive Storms is client-only — must be verified in two-player before relying on it for storms.

## Next actions (in order)

1. **Ask user for hardware specs** of both PCs (RAM, GPU) → finalize performance preset (Sodium/Lithium already picked).
2. Research quest/progression mods for the 100-day arc (queue item #1 in `research/MOD_CANDIDATES.md`).
3. Decide Terralith yes/no → then **Phase 3 prototype**: clean Fabric 0.19.5 + Fabric API 0.169.0 instance, add mods in small batches, launch, check logs, then two-player Essential test per `testing/MULTIPLAYER_TEST_PLAN.md`.
4. Note: Fabric Loader 0.19.5 was the version at the 26.3 release article — re-check https://fabricmc.net for the latest stable loader before installing.

## Token-saving tips for next session

- Don't re-audit mods; `reports/modrinth-audit.md` is committed. The full JSON evidence was too large to commit — regenerate in seconds with the command below.
- Don't re-verify the platform; cite `research/MOD_COMPATIBILITY.md`.
- Run new audits only for the next research queue, with:
  `python3 tools/modrinth_audit.py --slugs <slug...> --game-version 26.3 --loader fabric`
