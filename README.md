# Spawn Grace (Protecao ao Nascer)

Mod simples para Project Zomboid Build 42 (multiplayer e solo), feito para
substituir o [B42] Safe Spawn no servidor.

## O que faz

- Ao **entrar no servidor** ou **renascer**, o jogador fica invisivel para os zumbis.
- A contagem so comeca quando ele **faz algo**: anda mais de 1 quadrado, entra num
  carro, comeca uma acao (abrir container, comer, etc.) ou mira/ataca.
  Enquanto estiver parado (lendo a lore, olhando o mapa), continua protegido.
- Depois do primeiro movimento ficam `Seconds` segundos (tempo real) e a protecao acaba.
- Se ficar parado `MaxWaitMinutes` minutos, a contagem comeca mesmo assim.
- Avisos na cabeca do personagem: "Protegido: invisivel ate voce se mexer",
  contagem regressiva e "Protecao encerrada".
- Admin que ja esta invisivel nao e mexido.

## Como funciona

Tudo no cliente. A invisibilidade e local (a flag "extra" de invisivel no jogo do
proprio jogador, nao a trapaca de admin, entao o servidor nao trata como trapaca),
e a cada tick o mod tira o jogador do alvo dos zumbis por perto. E a mesma tecnica
do Safe Spawn. O personagem fica meio transparente na tela dele enquanto protegido.

Nao use junto com o Safe Spawn: os dois mexem na mesma flag.

## Opcoes de sandbox (pagina "Protecao ao Nascer")

| Opcao | Padrao | O que e |
|---|---|---|
| `SpawnGrace.Enabled` | true | liga a protecao |
| `SpawnGrace.Seconds` | 5 | segundos de protecao depois do primeiro movimento (1 a 8) |
| `SpawnGrace.MaxWaitMinutes` | 5 | tempo maximo parado antes de a contagem comecar |

## Servidor

    Mods=...;SpawnGrace
    WorkshopItems=...;<id deste mod>

Tirar `MinidoracatSafeSpawn` de `Mods=` e `3653490664` de `WorkshopItems=`.

## Workshop

`workshop.txt` com `visibility=unlisted`. Conteudo em `Contents/`.
