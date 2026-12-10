# Local Research Tools

These optional helpers can be inspected and improved by Claude, but a Python script must be run in a local terminal to produce reports.

## Requirements
- Python 3.10 or newer.
- Internet access to the public Modrinth API.
- No third-party Python packages required.

## Modrinth compatibility audit

Example:

    python tools/modrinth_audit.py --slugs fabric-api sodium lithium --game-version 26.3 --loader fabric

Outputs are written to reports/. The report lists exact Modrinth versions that declare the requested Minecraft version and loader, plus dependencies, environment, files, and source URLs.

## Important limitations
- Modrinth metadata is not a compatibility guarantee.
- A matching version tag does not prove mods work together.
- Essential-hosted multiplayer, world generation, performance, and gameplay behavior must be tested separately.
- Do not download or install JARs automatically based only on this report.
