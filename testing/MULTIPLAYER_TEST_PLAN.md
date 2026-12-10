# Two-Player Multiplayer Test Plan

Target: one player hosts through Essential; the second player joins. Verify the exact Essential release and requirements before testing.

## Before launch
- [ ] Both PCs use the same Minecraft release.
- [ ] Both use compatible Fabric Loader versions.
- [ ] Both have matching required mod versions.
- [ ] Config files are synchronized where required.
- [ ] Client-only mods are not mistakenly required on the host/server.
- [ ] No untrusted JARs or unknown launchers are used.
- [ ] A clean backup exists.

## Functional tests
- [ ] Host launches to title screen without errors.
- [ ] Host creates a new test world.
- [ ] Second player can join.
- [ ] Both players see the same weather and world state.
- [ ] Temperature/exposure behaves consistently for both players.
- [ ] Shelter and heat sources work as designed.
- [ ] Structures and loot generate correctly.
- [ ] Death/respawn works.
- [ ] Disconnect/reconnect works.
- [ ] World saves and reloads with progress intact.
- [ ] No repeated critical errors in logs.

## Performance checks
Record for both PCs:
- CPU, GPU, RAM, Minecraft settings.
- Average FPS and noticeable stutters.
- Memory usage after 15 and 45 minutes.
- Host impact while the second player is connected.

## Result
Date:
Minecraft version:
Fabric Loader:
Essential version:
Modpack revision:
Host result:
Guest result:
Logs:
Known issues:
Decision: PASS / PASS WITH ISSUES / FAIL
