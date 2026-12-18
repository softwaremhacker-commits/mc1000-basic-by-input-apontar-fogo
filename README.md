# Apontar... Fogo! — MC-1000

Conversão do programa **“Apontar... Fogo!”** da revista **INPUT**
(edição brasileira, Editora Nova Cultural, 1986), **fascículo 2, páginas 28–33 (Programação de Jogos)**,
para o **CCE MC-1000**, parte do conjunto
**“MC 1000 - BASIC by INPUT”** — os programas BASIC completos da
revista convertidos em sequências, na ordem de aparição.

É uma **implementação original em BASIC**, escrita para o MC-1000
recriando as regras e a função do programa da revista: **nenhuma
listagem da INPUT foi transcrita ou traduzida linha a linha**.
A fonte é creditada acima; o código é novo e listável/editável
(`apontar-fogo.bas`), como as listagens da revista eram feitas
para digitar.

![Tela do jogo](https://github.com/softwaremhacker-commits/mc1000-basic-by-input-apontar-fogo/releases/download/v1.0/preview.png)

## O jogo

Uma estrela surge em posição aleatória perto do topo da tela em GR6 (128×192); deslize a base de mísseis, alinhe com a estrela e dispare para cima. Acerte 10 estrelas para vencer.

- A estrela aparece perto do topo, em coluna sorteada; a base desliza na parte de baixo.
- O míssil sobe em linha reta da base; acertar a estrela gera explosão e uma nova estrela.
- Placar de estrelas/tiros e a meta de 10 estrelas são acréscimo desta conversão (a lição original era um joguinho mínimo, sem placar nem fim).

**Controles:** `O` esquerda, `P` direita (segurar desliza), `M` ou espaço dispara, `X` sai. Na tela de título, `M` começa.

## ROM A, sem payload

Alvo: **ROM MC-1000A** vigente (`mc1000a-coluna-sem-usr.zip`,
CRC32 `65ca141c`). Comandos exclusivos da ROM A: `GR6` (CG6 128×192), `COLOR2=n` (segunda paleta: fundo bege, estrela magenta, base laranja, míssil ciano) e `CIRCLE X,Y,R` (explosão). Leitura de tecla por `PEEK(283)`, com tecla segurada sem congelar. **Requer a ROM A.**

Nenhuma função que necessite de payload de fita é usada: nada de
`CLEAR2` (logo, nada de variáveis inteiras `AB%`/`AB!`) nem de
`COLUMN 80`/`32`. O programa roda só com a ROM A e a própria fita.

## Como carregar (MAME4droid)

1. Copie `apontar-fogo-mc1000.wav` para a pasta `MAME4droid/roms`
   do celular, com esse nome exato (sem sufixo `(1)`), ao lado do
   `mc1000.zip` da ROM A (banner `MC-1000A CCE COLOR COMPUTER` /
   `14618 BYTES`).
2. Inicie o MC-1000 vazio até o prompt `OK` do BASIC.
3. Menu do MAME (**START+COIN**, com a máquina rodando) →
   **File Manager → Cassette** → selecione o `.wav`.
4. **Tape Control → Rewind**.
5. No BASIC, digite **`LOAD FOGO`** e aperte RETURN.
   A tela fica parada esperando a fita — é o esperado.
6. Menu do MAME → **Tape Control → Play**. Aguarde voltar o `OK`
   (listras na tela durante a carga são normais; são ~25 s
   de fita em velocidade normal).
7. **`LIST`** para ver o programa, **`RUN`** para jogar.

Se repetir “REBOBINE A FITA E / REAPERTE O BOTAO PLAY”, confira o
nome digitado (`LOAD FOGO`), rebobine e dê Play de novo.
O `.cas` é a imagem lógica do mesmo bloco, para outros emuladores;
no MAME4droid usa-se o `.wav`.

## Arquivos

- `apontar-fogo.bas` — fonte BASIC em texto (linhas numeradas).
- `build.sh` + `ferramentas/bas2tape.py` — regenera a fita
  (`.wav`/`.cas`) a partir do `.bas`, tokenizando como a ROM A.
- `testes/` — harness de emulação e teste do programa.
- Na **Release v1.0**: `apontar-fogo-mc1000.zip` (pacote completo),
  `apontar-fogo-mc1000.wav`, `apontar-fogo-mc1000.cas`,
  `apontar-fogo.bas` e `preview.png`.

## Testes e limites

Testado em emulador Z80 com a ROM A vigente: tela inicial, início
de jogo, ação principal e fim/placar, com preview gerado da VRAM
emulada; a fita gerada foi carregada de volta no EMU1000 com a
ROM A (`LOAD FOGO` → `OK`, `LIST`, `RUN`). Programa
tokenizado: 1844 bytes.

Isso **não prova** a carga da fita no MAME4droid do Marcelo, as
cores exatas nem o som — esse teste é no aparelho. Se algo
parecer errado, uma foto da tela ajuda a diagnosticar.

Limitações: Estrela fixa (sem movimento nem tiros inimigos), como na lição; durante o voo do míssil a base não se move.
