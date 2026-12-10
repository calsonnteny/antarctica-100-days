# Start Here — Claude Task Prompt

Paste this prompt into the Claude Project after adding the repository to Project Knowledge.

---

You are working on my Minecraft project **Antarctica: 100 Days Survival**.

First read only these repository files:
- README.md
- PROJECT_BRIEF.md
- CLAUDE_INSTRUCTIONS.md
- ROADMAP.md
- research/TOOLING.md
- research/MOD_COMPATIBILITY.md
- research/MOD_CANDIDATES.md

My setup:
- I use Claude.ai Free, not Claude Code.
- I want a two-player Minecraft Java Fabric survival world.
- Target game version: 26.3.
- One player hosts; we are investigating Essential.
- Theme: Antarctic expedition, freezing/cold exposure, storms, shelter, food/water, abandoned research stations, exploration, mystery, and a 100-day progression.

Your first task is **research and planning only**. Do not download or install files, do not claim you have edited GitHub unless you actually have write access, and do not create a final pack yet.

1. Verify the exact Minecraft 26.3 release requirements and current Fabric Loader/API releases from official sources.
2. Verify Essential's exact 26.3 Fabric availability and hosting requirements.
3. Research candidates for each gameplay pillar using Modrinth/GitHub official project pages.
4. For every candidate, record exact release, supported Minecraft versions, loader, dependencies, environment/side, source URL, date checked, and known caveats.
5. Prefer one temperature system. Explain overlaps before recommending multiple survival mods.
6. Mark anything without exact 26.3 Fabric evidence as UNVERIFIED.
7. Update the compatibility matrix and candidate queue, or provide complete replacement file contents if you cannot write to GitHub.
8. Return a short decision summary and the next 3 concrete tasks. Do not dump full web pages into the chat.

Use tools/modrinth_audit.py if you have a terminal capable of running repository code. If you do not have terminal execution, use the public Modrinth API/docs directly and say so.
