# Spawn Grace

Mod for **Project Zomboid Build 42**: spawn protection that waits for you. After joining or respawning you are invisible to zombies, and the countdown only starts when you move. Works in **singleplayer and multiplayer**.

> Portugues mais abaixo.

![preview](preview.png)

## Features

- Invisible to zombies after **joining the server** or **respawning**.
- The countdown starts only when you **do something**: walk more than 1 tile, enter a vehicle, start an action (open a container, eat...) or aim/attack. Standing still to read a window or look at the map keeps you protected.
- After the first move you get `Seconds` seconds (real time), then zombies can see you.
- If you stand still for `MaxWaitMinutes`, the countdown starts anyway.
- Halo messages over the character: protected, countdown, protection over. Your character is semi-transparent on your screen while protected.
- Admins who are already invisible are left alone.

Languages: English, Portuguese (BR), Portuguese (PT). Other languages fall back to English.

Current version: **1.0.0** - see [CHANGELOG.md](CHANGELOG.md).

## How it works

Client-only. Invisibility is local: the "extra" invisible flag on the player's own game, not the admin invisibility cheat, so the server does not treat it as a cheat. Every tick the mod also clears the player as the target of nearby zombies. Same technique as [B42] Safe Spawn.

Do not use it together with another spawn protection mod (such as Safe Spawn): both change the same flag.

## Sandbox options (page "Spawn Grace")

| Option | Default | What it does |
|---|---|---|
| `SpawnGrace.Enabled` | true | turns the protection on |
| `SpawnGrace.Seconds` | 5 | protection seconds after the first move (1 to 8) |
| `SpawnGrace.MaxWaitMinutes` | 5 | max time standing still before the countdown starts |

## Server setup

    Mods=...;SpawnGrace
    WorkshopItems=...;<this mod's Workshop ID>

## License

[MIT](LICENSE). Project Zomboid and its assets belong to The Indie Stone; this license covers only this mod's own files.

---

# Spawn Grace (Protecao ao Nascer)

Mod para **Project Zomboid Build 42**: protecao ao nascer que espera voce. Ao entrar ou renascer voce fica invisivel para os zumbis, e a contagem so comeca quando voce se mexe. Funciona no **solo e no multiplayer**.

## O que faz

- Invisivel para os zumbis ao **entrar no servidor** ou **renascer**.
- A contagem so comeca quando voce **faz algo**: anda mais de 1 quadrado, entra num carro, comeca uma acao (abrir container, comer...) ou mira/ataca. Parado lendo uma janela ou olhando o mapa, continua protegido.
- Depois do primeiro movimento ficam `Seconds` segundos (tempo real) e a protecao acaba.
- Se ficar parado `MaxWaitMinutes` minutos, a contagem comeca mesmo assim.
- Avisos na cabeca do personagem: protegido, contagem, protecao encerrada. Na sua tela o personagem fica meio transparente enquanto protegido.
- Admin que ja esta invisivel nao e mexido.

Nao use junto com outro mod de protecao ao nascer (como o Safe Spawn): os dois mexem na mesma flag.

Opcoes de sandbox (pagina "Protecao ao Nascer"): `Enabled` (ligado), `Seconds` (5, de 1 a 8), `MaxWaitMinutes` (5).

## Autor

Swamp Loco

## Licenca

[MIT](LICENSE).
