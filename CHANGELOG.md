# Changelog

All notable project changes are recorded here.

## 2026-12-10 — Phase 0/1 platform verification + candidate audit (Kimi session)
- Verified platform: MC 26.3 "Wilderness Bound" (2026-09-15, Java 25, datapack format 121.0); Fabric API 0.169.0+26.3; Essential 1.5.0 [Fabric 26.3]. Decision recorded: stay on 26.3 despite 26.4 releasing 2026-12-08.
- Audited 14 candidate mods against exact 26.3 + Fabric via Modrinth API; summary committed to `reports/modrinth-audit.md` (full JSON regenerable, see POINT.md).
- Updated `research/MOD_COMPATIBILITY.md` with verified platform rows, candidate table, and rejected leads (ReTerraForged, Better Snow Coverage, Coldsnap).
- Updated `modpack/manifest.json` with structured candidate pack, dependency tree, and rejection reasons.
- Updated ROADMAP Phase 0 (exit gate met except hardware info) and Phase 1 research checkboxes.
- Added `POINT.md` handoff for the next session.

## 2026-12-10 — Repository bootstrap
- Added project brief and Claude working instructions.
- Added phased roadmap.
- Added compatibility matrix and research queue.
- Added two-player multiplayer test plan.
- No mods have been approved or packaged yet.
