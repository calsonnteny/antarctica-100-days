# Balance and Risk Analysis: Stack A (Hardcore Winter), 100-day survivability

Date: 2026-12-10. Status: **analysis from published mod descriptions, not from play-testing.** Everything marked HYPOTHESIS must be confirmed in Prototype 01.

## 1. What the mod publishes (source: https://modrinth.com/mod/hardcore-winter)
- Weather is permanent but has four intensities (Mild, Normal, Heavy, Blizzard); "every day is different".
- Cold exposure builds while you stand in the open, slowly at first, then damages you.
- Heat sources matter, and "not all of them reach as far as you think". Magma counts as a tier-2 heat source (1.4.0 notes). Hot springs stop the cold from climbing at their edge.
- Crops die under open sky. Greenhouse = glass overhead + daylight on soil + a nearby heat source; then crops grow 2x faster. A stone roof over the glass breaks it.
- Animals are thinned out. Food sources: Fish Trap (8 sticks, passive, works best under frozen lakes), Woolly Mammoth (tame with hay bales, breed, Mammoth Meat described as the best food).
- Light/warmth item: handheld lantern (off-hand lantern), refuelled with Fish Oil (2 fish + glass bottle, half a tank per bottle). The lantern shield drains 1% fuel per second while active. Riding a saddled mammoth warms like a furnace.
- Underground "oasis" areas, caves and ancient cities exist; journals left by earlier survivors; interactive NPC events and a trader.
- Config keys documented in 1.4.0 notes: `stormFog`, `skyGrading`, `suppressExperimentalWarning`.
- **Not found anywhere:** a documented setting for cold speed, cold damage, weather intensity weights, or a difficulty preset. These are UNVERIFIED. No config key outside the three above may be written into the pack until seen in the generated config file.

Note: Prototype 01 targets Hardcore Winter 1.5 (CANDIDATE; confirm the exact file metadata and requirements first). If it falls back to 1.4.3, there is no mammoth.

## 2. Risks for a 100-day, two-player run

| # | Risk | Basis | Severity | Mitigation (uses only verified levers) |
|---|---|---|---|---|
| R1 | Food loop collapses early (no crops outdoors, few animals) | Mod description | High | Day 1-5 goal: greenhouse OR fish trap running. Fish Trap recipe is known from the start. Prototype must prove a fed state is reachable within 5 in-game days with no deaths. |
| R2 | Fuel/light loop depends on fish | Mod description | Medium | Fish Trap feeds both food and Fish Oil; plan two traps. Torches burn out and are lost, so stockpile them. |
| R3 | Blizzard fog "arm's length" makes travel lethal and causes getting lost | Mod description; `stormFog` key exists | High | House rule: no long trips on Blizzard days; mark routes (lanterns/blocks), use coordinates (F3) and a lodestone compass. If it is punishing, test lowering `stormFog` (key exists; accepted values unknown, read the config). |
| R4 | Host CPU load (snow accumulation, snow-ticking) on a Ryzen 5 3600 | A Winter Mode datapack author warns that raising `max_snow_accumulation_height` above 1 "might destroy your CPU" (https://modrinth.com/datapack/kinda-winter-mode, about vanilla 26.x gamerule behaviour) | Medium | Leave `max_snow_accumulation_height` at its default; do not raise it. Lithium and FerriteCore are candidates in `layers_after_baseline`, added only at L2 after L1 passes. Measure host MSPT and FPS in Prototype 01. |
| R5 | Death spiral: dying far from base in a storm loses gear and the way back | Hypothesis | High | Prototype tests respawn recovery. Decision options in section 4. |
| R6 | Optional-by-design content not appearing (research station, journals) | No station mod exists | Low | Hand-placed landmark (see compatibility matrix, section 5). |
| R7 | Mod update mid-run breaks the world | Hardcore Winter 1.4.0 notes: world generation changed; old saves show a "seam" | High | Freeze every version once the final world exists. Never update mods during the 100 days. Backup before any change. |
| R8 | Essential host offline means no play | Essential hosting model | Low | Not a cold-survival issue (the world is frozen while offline). Note for planning only. |

## 3. Go / no-go criteria for Stack A (to be decided from Prototype 01)
Stack A **passes** only if, with two players on the real hardware:
1. Both players reach a stable food source and a stable heat source by in-game day 5 without dying, using only information in the mod description and in-game books.
2. A full Blizzard-intensity day can be waited out in a shelter with no cold damage.
3. Host stays above 30 FPS and shows no sustained tick lag (record MSPT via the F3 debug screen) with both players loaded.
4. No repeated critical errors in `latest.log` over a 45-minute session.
5. Reconnect, death/respawn and save/reload work.

If criterion 1 or 2 fails and the config offers no lever, fall back to **Stack B** (Homeostatic + a separate weather mod + worldgen decision), which needs its own compatibility pass first.

## 4. Balancing ladder (apply one step at a time, in the prototype only)
Each step is reversible. Do not invent keys; use only what the prototype config actually contains.

| Step | Change | Source of the lever | Status |
|---|---|---|---|
| 0 | Defaults, vanilla difficulty Normal | n/a | baseline |
| 1 | Lower `stormFog` density/disable (cosmetic visibility only) | Hardcore Winter config key `stormFog` | key exists, allowed values UNVERIFIED |
| 2 | World option: keep inventory on death (vanilla game rule; confirm the exact rule name with tab-completion in 26.3, since 26.x renamed rules to snake_case) | Vanilla | UNVERIFIED name |
| 3 | Difficulty to Easy | Vanilla | works by definition |
| 4 | Read the whole generated config; if a cold-rate or intensity key exists, tune it by small steps and log each change | Generated config | UNKNOWN |

Do not change game rules in the final world without recording it in `CHANGELOG.md`.

## 5. House rules proposed for the 100 days (owner decides)
- Backup the world folder every in-game 10 days and before any crafting-heavy expedition.
- Two-player rule: nobody leaves base on a Blizzard day alone.
- Pre-agreed rally point and coordinates written in a book.
- Mods frozen after the final world is created (see R7).
