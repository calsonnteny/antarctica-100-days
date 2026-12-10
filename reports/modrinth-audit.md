# Modrinth Audit Report

- Requested Minecraft: **26.3**
- Requested loader: **fabric**
- Source: Modrinth API v2
- Reminder: metadata match is not an in-game compatibility test.

| Project | Matching versions | Latest matching version | Environment | Dependencies |
|---|---:|---|---|---|
| [Hardcore winter](https://modrinth.com/mod/hardcore-winter) | 4 | 1.5+26.3-fabric | client_and_server | P7dR8mSH (required) |
| [Natural Temperature](https://modrinth.com/mod/natural-temperature) | 7 | 1.2.6 | server_only | — |
| [EnvironmentZ](https://modrinth.com/mod/environmentz) | 1 | 2.4.0+26.3-fabric | client_and_server | P7dR8mSH (required), 9s6osm5g (required) |
| [Immersive Storms](https://modrinth.com/mod/immersive-storms) | 1 | 1.8.0+26.3 | client_only | P7dR8mSH (required), 1eAoo2KR (required) |
| [Snow! Real Magic! ⛄](https://modrinth.com/mod/snow-real-magic) | 5 | 26.3.4+fabric | client_and_server | ufdDoWPd (required), 9s6osm5g (optional) |
| [Snow Under Trees](https://modrinth.com/mod/snow-under-trees) | 3 | v1.7.1 | server_only | P7dR8mSH (required), ohNO6lps (required) |
| [Better Snow Coverage](https://modrinth.com/mod/better-snow-coverage) | 1 | 0.4.2+mc26.2 | client_only | 1eAoo2KR (required), mOgUt4GM (optional), AANobbMI (required), P7dR8mSH (required) |
| [Terralith](https://modrinth.com/mod/terralith) | 1 | 2.6.5+26.3 | server_only | XaDC71GB (required) |
| [AdoraBuild: Structures](https://modrinth.com/mod/adorabuild-structures) | 1 | 2.12 | client_and_server | — |
| [Repurposed Structures - Fabric](https://modrinth.com/mod/repurposed-structures-fabric) | 5 | 7.8.5+26.3-fabric | server_only | P7dR8mSH (required), codAaoxh (required) |
| [Dehydration](https://modrinth.com/mod/dehydration) | 1 | 1.5.0+26.3-fabric | client_and_server | P7dR8mSH (required), 9s6osm5g (required) |
| [Sodium](https://modrinth.com/mod/sodium) | 12 | mc26.3-0.9.4-fabric | client_only | — |
| [Lithium](https://modrinth.com/mod/lithium) | 6 | mc26.3-0.26.6-fabric | client_or_server_prefers_both | — |
| [Fabric API](https://modrinth.com/mod/fabric-api) | 14 | 0.169.0+26.3 | client_or_server_prefers_both | — |

Full evidence, files, hashes, and dependency records are in modrinth-audit.json (regenerate with `python3 tools/modrinth_audit.py` — see POINT.md).

Dependency ID reference: P7dR8mSH = Fabric API · 9s6osm5g = Cloth Config · 1eAoo2KR = YACL · ufdDoWPd = Kiwi · ohNO6lps = Forge Config API Port · XaDC71GB = Lithostitched · codAaoxh = MidnightLib · mOgUt4GM = Mod Menu · AANobbMI = Sodium.
