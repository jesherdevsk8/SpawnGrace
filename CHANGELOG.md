# Changelog

Versions follow `MAJOR.MINOR.PATCH`: fixes bump PATCH (1.0.1), new features bump MINOR (1.1.0).
Update `version`/`modversion` in both `mod.info` files on every release.

## 1.0.0 - 2026-12-22

First public release.

- Invisible to zombies after joining the server or respawning.
- The countdown starts only on the first move, action, vehicle or attack; standing still (reading a window) keeps you protected.
- Protection seconds after moving: default 5, sandbox range 1 to 8 (clamped in code too).
- Max wait standing still before the countdown starts anyway: default 5 minutes.
- Halo messages: protected, countdown, protection over.
- Admins who are already invisible are left alone.
- Client-only, multiplayer safe: local invisibility flag plus clearing zombie targets, not the admin invisibility cheat.
- English, Portuguese (BR) and Portuguese (PT) translations.
