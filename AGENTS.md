# AGENTS.md

Guide for AI coding agents working on this repository, whatever the tool or model. Read it before changing anything. For what the mod does, see [README.md](README.md). For release history, see [CHANGELOG.md](CHANGELOG.md).

## Project

**Spawn Grace** is a Project Zomboid **Build 42** mod in Lua. After joining or respawning the player is invisible to zombies, and the countdown only starts on the first move, action, vehicle or attack. It works in singleplayer and multiplayer, and it is client-only.

- Mod ID: `SpawnGrace`
- Steam Workshop ID: not published yet
- This repository **is** the Workshop upload folder. The in-game uploader sends only `Contents/`, `preview.png` and `workshop.txt`.
- It replaces the Workshop mod [B42] Safe Spawn (`MinidoracatSafeSpawn`, 3653490664) on the maintainer's server. Never run both.

## Working with the maintainer

- Talk to the maintainer in **Brazilian Portuguese**. Write commits, code identifiers and repository docs in **English**.
- Commit, push, tag or publish only when the maintainer asks.
- Never rewrite history that is already on `origin`.

## Local setup

- The real folder is `~/Zomboid/Workshop/SpawnGrace`. `~/github/SpawnGrace` is a symlink to it. There is only one copy.
- Never make the folder the game reads a symlink: PZ fails to load `media/scripts/*.txt` through one.
- Game log: `~/Zomboid/console.txt` (client: `~/Zomboid/Logs/*DebugLog.txt`).

## How it works (keep it this way)

- Do **not** use `player:setInvisible()` on the client or the admin invisibility cheat: in MP a non-admin client changing cheats is unauthorized. Use the local `setExtraInfoFlag(CheatType.INVISIBLE, true)` and clear `zombie:getTarget() == player` every tick.
- Start only when the player is registered on the server: `getPlayerByOnlineID(player:getOnlineID()) == player`.
- Only release the flag if this mod set it (`borrowed`), so admin invisibility is untouched.
- `Seconds` is capped at 8 in `sandbox-options.txt` and clamped in code: the maintainer does not want servers leaving players invisible for minutes.

## Workflow and releases

`MAJOR.MINOR.PATCH`: a fix bumps PATCH, a new feature bumps MINOR. Keep fixes and features in separate releases.

1. Set `version` and `modversion` in **both** `Contents/mods/SpawnGrace/mod.info` and `Contents/mods/SpawnGrace/42/mod.info`.
2. In `CHANGELOG.md`, add `## X.Y.Z - YYYY-MM-DD` with **Added** and/or **Fixed** lists.
3. Update `Current version` in `README.md`, and the EN/PT-BR descriptions in `README.md` and `workshop.txt` if behavior changed.
4. Commit with the message `Release X.Y.Z`.
5. The maintainer uploads to the Workshop from the game and tests on their server.
6. Create the annotated tag `vX.Y.Z` (message `Spawn Grace X.Y.Z`) on the release commit.
7. Commit the `id=` line the uploader writes into `workshop.txt`. Without it, the next upload creates a new Workshop item.

Commits: English, imperative subject line, optional body that says why. One logical change per commit.
