# Research and Tooling Stack

This is the approved workflow for Claude.ai Free. Keep the stack small: the repository is the source of truth, Modrinth is the main mod metadata source, and official Fabric/Minecraft pages are authoritative.

## Recommended tools

| Tool | Purpose | Status |
|---|---|---|
| Claude Project + GitHub integration | Keep project instructions and selected repository files available to Claude | Recommended |
| Modrinth API v2 | Check project metadata, exact game versions, loaders, dependencies, and files | Recommended |
| tools/modrinth_audit.py | Query Modrinth for candidate slugs and write JSON/Markdown reports | Added |
| Official Fabric docs/news | Loader, Fabric API, and developer/runtime changes | Required reference |
| GitHub repository | Store decisions, manifests, configs, test notes, and deliverables | Required |

## Claude.ai setup

1. Open Claude and create a Project named Antarctica — 100 Days Survival.
2. Add this repository through the GitHub option in Project Knowledge, if available in the account UI.
3. Select README.md, PROJECT_BRIEF.md, CLAUDE_INSTRUCTIONS.md, ROADMAP.md, research/, and PROMPT_FOR_CLAUDE.md first.
4. Keep selected context small. Add testing/, modpack/, or world-design files only when that phase needs them.
5. Sync the repository again after important changes so Claude sees the latest version.

Important: GitHub project knowledge is not automatically the same as permission for Claude to commit/push changes. If Claude can only read selected files, ask it to produce complete file contents or a patch, then use GitHub's web editor to save them. Do not assume a pasted repository URL grants write access.

## Modrinth audit workflow

Run from a terminal with Python 3.10+:

    python tools/modrinth_audit.py --slugs fabric-api sodium lithium --game-version 26.3 --loader fabric

The script writes reports/modrinth-audit.json and reports/modrinth-audit.md. It only checks published Modrinth metadata. It does not prove mods work together, work with Essential, or pass in-game testing.

## MCP policy

Do not install several MCP servers just to make Claude look more capable. For Claude.ai Free, begin with the built-in GitHub project integration (if available) and the public Modrinth API workflow above. Consider a remote MCP only if a specific missing action is identified and the service can be securely hosted and authenticated. Never expose a local Minecraft server, GitHub token, or private API key publicly.

## Source references

- Claude GitHub integration: https://support.claude.com/en/articles/10167454-use-the-github-integration
- Modrinth API overview: https://docs.modrinth.com/api/
- Modrinth version metadata: https://docs.modrinth.com/api/operations/getversionfromidornumber/
- Fabric for Minecraft 26.3: https://www.fabricmc.net/2026/09/15/263.html
- Fabric API 0.168.0+26.3: https://modrinth.com/version/MkVuWdxf
