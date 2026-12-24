# Upsell — Mini-game "A Aventura do Tuca" (20 fases)

**Preço:** R$ 23,90 (compra única, upsell pós-compra) · **Adesão estimada:** 10%
**Arquivo jogável:** [`produto/minigame/index.html`](../produto/minigame/index.html) — HTML + CSS + JS em um único arquivo, sem dependências externas, funciona offline, salva progresso em `localStorage`.
**Status:** implementado (v1) — 20 fases reais, 5 mundos × 4 fases, personagens/fases/músicas/visual 100% originais.

---

## 1. História

No **Vale das Samambaias**, o filhote de Estauricossauro **Tuca** descobre que as **Pegadas de Luz** — pedrinhas douradas que iluminam os ninhos dos guardiões — se espalharam por cinco mundos. Sem elas, os guardiões não conseguem acordar para a grande festa do fim do ano.

Tuca parte em uma viagem pelo Brasil pré-histórico: do Rio Grande do Sul (Vale das Samambaias) à Chapada do Araripe (Lagoa do Araripe), passa pela Floresta das Penas (Crato), atravessa o Cerrado dos Gigantes e chega ao Coração do Brasil. Em cada mundo, um **guardião amigável** devolve uma Pegada de Luz depois que Tuca recolhe as pegadas espalhadas e chega ao ninho. No fim, o grande guardião **Grande Aurora** acorda e todos comemoram.

Tom: aventureiro, afetuoso e leve. Não há vilões: os "inimigos" são criaturinhas atrapalhadas que ficam **tontinhas** quando Tuca pisa de leve na cabeça delas — e voltam ao normal depois.

## 2. Personagem original: Tuca

- **Quem é:** filhote de *Staurikosaurus* (Estauricossauro), curioso, corajoso e muito rápido.
- **Visual original (desenhado em canvas, sem assets externos):** corpo laranja, barriga creme, focinho claro, **crista de três penas amarelas** na cabeça, cauda curta, olhos grandes e sorriso. Nada é baseado em personagens de outros jogos.
- **Animações:** correr (balanço das pernas), pular, cair, ficar invulnerável piscando após um susto, virar para a esquerda/direita.
- **Habilidades:** correr, pular (altura variável) e pisar de leve em inimigos para deixá-los tontinhos.

### Inimigos originais (criaturinhas atrapalhadas, não vilãs)

| Nome | Tipo | Aparência | Comportamento |
|---|---|---|---|
| **Pedrita** | Caminhante | Pedrinha redonda e fofa com pés e olhos | Anda de um lado para o outro |
| **Pulguinha** | Saltadora | Blob verde com anteninhas | Pula no lugar de tempos em tempos |
| **Morceguinho** | Voador | Morceguinho roxo com orelhas | Voa em vai-e-vem |

**Regra de ouro:** pisar na cabeça do inimigo o deixa **tontinho** por alguns segundos (estrelinhas). Encostar de lado tira **1 coração**. Nenhum inimigo é "derrotado" de forma violenta.

### Guardiões amigáveis (chefes)

| Mundo | Guardião | Cor | Aparição |
|---|---|---|---|
| 1 — Vale das Samambaias | **Seu Raiz** | Verde | Fase 4 |
| 2 — Lagoa do Araripe | **Dona Onda** | Azul | Fase 8 |
| 3 — Floresta das Penas | **Seu Pena** | Roxo | Fase 12 |
| 4 — Cerrado dos Gigantes | **Dona Cerra** | Laranja | Fase 16 |
| 5 — Coração do Brasil | **Grande Aurora** (chefe final) | Dourado | Fase 20 |

Os guardiões **não atacam**: ficam ao lado do ninho, balançando e sorrindo. Para "acordar" o guardião, Tuca precisa coletar a quantidade pedida de **pegadas de luz** e encostar no ninho. Ao conseguir, o guardião comemora (notinha musical) e a fase é concluída.

## 3. Controles

| Ação | Teclado | Celular / tablet |
|---|---|---|
| Andar / correr para a esquerda | `←` ou `A` | botão **◀** |
| Andar / correr para a direita | `→` ou `D` | botão **▶** |
| Pular | `Espaço`, `↑` ou `W` | botão **PULAR** |
| Pausar | `Esc` ou `P` | botão **II** no canto superior |
| Som | botão ♪ no HUD | botão ♪ no HUD |

- **Pulo variable:** segurar o botão de pular faz o pulo mais alto; soltar antes diminui a altura.
- **Coyote time (6 frames) + buffer de pulo (9 frames):** o controle perdona pequenos atrasos — importante para crianças.
- **Sem botão de corrida, sem combos, sem menus profundos:** só esquerda, direita e pular.
- Botões de toque com alvo mínimo de ~54 px e `touch-action: none`.

## 4. Mecânicas

- **Vidas:** 3 corações por tentativa. Ao levar um susto (inimigo de lado, espinho ou queda em buraco), Tuca perde 1 coração e volta ao último checkpoint com invulnerabilidade temporária.
- **Checkpoint:** bandeirinha no meio da fase. Ao passar por ela: renova os corações e passa a ser o ponto de retorno.
- **Zerou os corações?** A fase reinicia do checkpoint com 3 corações e as pegadas voltam — sem "game over" que expulsa para o menu.
- **Pegadas de Luz (moedas):** ficam flutuando pelo caminho; coletar soma pontos e é obrigatório em quantidade mínima nas fases de chefe. São desenhadas como pegadinhas douradas com brilho.
- **Espinhos:** pequenas pedras pontiagudas no chão; encostar tira 1 coração.
- **Plataformas móveis:** troncos/flutuantes que se movem na horizontal e elevadores de pedra que sobem e descem; Tuca é carregado junto.
- **Plataformas one-way:** Tuca pode pular por baixo e aterrissar em cima.
- **Queda em buraco:** perde 1 coração e volta ao checkpoint.
- **Chefes amigáveis:** o ninho só abre com o número pedido de pegadas (`Fase 4: 6 · Fase 8: 6 · Fase 12: 6 · Fase 16: 7 · Fase 20: 8`).
- **Estrelas (recompensa):** ★ concluir a fase · ★★ coletar todas as pegadas · ★★★ concluir sem levar nenhum susto (sem perder coração).
- **Pausa:** `Esc`/`P` ou botão II → continuar, reiniciar fase ou sair.
- **Sem chat, sem anúncios, sem coleta de dados.** O progresso fica só no aparelho (`localStorage`, chave `mundo-dinossauro-minigame-v1`).

## 5. Mapa — 5 mundos × 4 fases

Legenda de dificuldade: 1 = muito fácil · 5 = difícil. Inimigos: **P** = Pedritas, **U** = Pulguinhas, **M** = Morceguinhos.

| Fase | Nome | Mundo / tema | Inimigos | Objetivo / destaque | Dificuldade |
|---|---|---|---|---|---|
| 01 | Primeiros Passos | Vale das Samambaias (verde) | P | Andar, pular 3 vãos pequenos e chegar ao ninho | 1 |
| 02 | Pulo do Grilo | Vale das Samambaias | P, U | Primeiros vãos de 100 px, espinhos e Pulguinha; checkpoints | 2 |
| 03 | Samambaias Saltitantes | Vale das Samambaias | P, U | 4 vãos, mais inimigos e plataformas para moedas | 2 |
| 04 | **Seu Raiz, o Guardião** | Vale das Samambaias | P, U | Coletar 6 pegadas de luz e acordar Seu Raiz | 2 |
| 05 | Lagoa Espelhada | Lagoa do Araripe (azul) | U, P, M | Primeiros troncos móveis sobre a água; vãos maiores | 2 |
| 06 | Troncos Viajantes | Lagoa do Araripe | P, U, M | 3 troncos móveis e 2 plataformas de pedra; travessia longa | 3 |
| 07 | Onda Curta | Lagoa do Araripe | P, U, M | 5 troncos móveis em sequência; Morceguinhos no caminho | 3 |
| 08 | **Dona Onda, a Guardiã** | Lagoa do Araripe | P, U, M | Coletar 6 pegadas e acordar Dona Onda | 3 |
| 09 | Clareira das Penas | Floresta das Penas (verde-claro) | P, U, M | Plataformas em escada, Morceguinhos e Pulguinhas | 3 |
| 10 | Vento do Crato | Floresta das Penas | P, U, M | Elevadores de pedra (plataformas verticais) e moedas no alto | 3 |
| 11 | Ninho no Alto | Floresta das Penas | P, U, M | 8 trechos curtos, 2 elevadores e muitos inimigos | 4 |
| 12 | **Seu Pena, o Guardião** | Floresta das Penas | P, U, M | Coletar 6 pegadas e acordar Seu Pena | 4 |
| 13 | Estrada do Cerrado | Cerrado dos Gigantes (laranja) | P, U, M | Espinhos, tronco móvel e elevadores; mais Pulguinhas | 4 |
| 14 | Pegadas na Rocha | Cerrado dos Gigantes | P, U, M | 8 trechos, 3 elevadores e Morceguinhos | 4 |
| 15 | Gigantes Adormecidos | Cerrado dos Gigantes | P, U, M | Fase longa (3.400 px) com 8 trechos e 4 plataformas móveis | 4 |
| 16 | **Dona Cerra, a Guardiã** | Cerrado dos Gigantes | P, U | Coletar 7 pegadas e acordar Dona Cerra | 5 |
| 17 | Aurora dos Dinossauros | Coração do Brasil (dourado) | P, U, M | 8 trechos, 3 elevadores e inimigos por todo lado | 4 |
| 18 | Vale dos Gigantes | Coração do Brasil | P, U, M | 8 trechos, 4 plataformas móveis e 3 espinhos | 5 |
| 19 | Último Salto | Coração do Brasil | P, U, M | Sequência de vãos de 120 px e 4 espinhos | 5 |
| 20 | **Grande Aurora, o Guardião do Brasil** | Coração do Brasil | P, U, M | Coletar 8 pegadas e acordar o chefe final | 5 |

> **Chefe final:** "Grande Aurora" é o maior guardião, dourado, que aparece ao lado do ninho na fase 20. A fase é a mais longa (3.500 px), com 8 trechos, 4 plataformas móveis e 4 espinhos. Ao concluir, aparece o troféu e a mensagem "Você completou o Mundo Dinossauro!".

## 6. Progressão e salvamento

- **Desbloqueio:** as fases abrem em sequência (concluir a fase N libera a N+1). O mapa mostra as 20 fases em 5 blocos de 4; fases bloqueadas exibem "???".
- **Estrelas:** por fase, guarda-se a melhor pontuação de 1 a 3 estrelas.
- **Rejogar:** qualquer fase desbloqueada pode ser repetida para melhorar as estrelas.
- **Salvamento:** `localStorage` (chave `mundo-dinossauro-minigame-v1`) com `{ unlocked, stars, sound }`. "Apagar progresso" no mapa de fases (com confirmação).
- **Som:** efeitos sintetizados via WebAudio (sem arquivos), com botão de mudo persistido. A música/trilha pode entrar como fase 2 (o MVP usa efeitos e um tema leve opcional).
- **Sem contas, sem nuvem, sem coleta de dados.**

## 7. Critérios de aceite

- [x] Um único arquivo `produto/minigame/index.html` com HTML + CSS + JS, **sem dependências externas** (sem CDN, fontes, imagens ou bibliotecas)
- [x] Funciona offline (aberto localmente via `file://`) e em navegadores modernos (Chrome, Edge, Firefox, Safari)
- [x] Canvas 960 × 540 com layout responsivo (16:9), sem rolagem
- [x] **20 fases reais** distribuídas em 5 mundos × 4 fases, com dificuldade progressiva
- [x] Controles: esquerda, direita, pular (teclado e toque); pulo com altura variável; coyote time e buffer
- [x] Personagem original (Tuca), inimigos originais (Pedrita, Pulguinha, Morceguinho) e guardiões originais
- [x] 5 chefes amigáveis (um por mundo; Grande Aurora como chefe final), com exigência de pegadas para abrir o ninho
- [x] Coletáveis "pegadas de luz", checkpoints, 3 corações, respawn, espinhos, plataformas móveis, estrelas por desempenho
- [x] Progresso salvo em `localStorage` e restaurável ao reabrir (fases, estrelas, som, mudo)
- [x] Sem chat, sem anúncios, sem coleta de dados, sem login
- [x] Sem IP da Nintendo: nenhum personagem, nome, fase, música ou elemento visual de Mario ou de outras franquias
- [x] **0 erros de JavaScript** em teste automatizado (20 fases × 1.100 frames simulados) e menu renderizado em teste headless
- [ ] Teste manual em celular Android e iPhone (toque, orientação, performance) — a fazer com aparelhos reais
- [ ] Teste de dificuldade com 3–5 crianças de 5 a 8 anos e ajuste fino — a fazer na semana 3 (beta)

## 8. Especificação técnica

- **Arquivo:** `produto/minigame/index.html` (single-file, ~60 KB). Sem rede.
- **Renderização:** Canvas 2D, 960 × 540 lógicos, escalado por CSS `aspect-ratio: 16/9`.
- **Loop:** `requestAnimationFrame` com passo fixo de 1/60 s (acumulador).
- **Física:** AABB; gravidade 0,62; velocidade 3,6 px/frame; pulo −12,6; queda máxima 14. Chão sólido; plataformas one-way (pode atravessar por baixo e aterrissar em cima).
- **Dados das fases:** array `LEVELS` com `segs` (chão), `plats` (plataformas), `movers` (plataformas móveis), `coins`, `enemies` (tipo + posição), `spikes`, `cp` (checkpoint), `goal`, `need` (pegadas exigidas), `boss`, `theme`.
- **Desenho:** tudo procedural em canvas (personagem, inimigos, guardiões, cenário, nuvens, colinas, ninho, moedas). Sem imagens externas.
- **Áudio:** WebAudio (osciladores simples) — efeitos de pulo, moeda, pisada, dano, checkpoint e vitória; botão de mudo.
- **Salvamento:** `localStorage` com `try/catch`; `save = { unlocked, stars:{}, sound }`.
- **Responsividade/touch:** botões DOM sobrepostos (`pointerdown/up/cancel/leave`), visíveis em telas sensíveis ao toque ou largura ≤ 900 px.
- **Debug/teste (opcional):** `?selftest=1` roda checagem automática das 20 fases; `?play=N` inicia direto na fase N. Não afetam o uso normal.
- **Público-alvo:** 5 a 8 anos; linguagem simples; sem texto longo em jogo; sem violência; sem chat.

## 9. Riscos e cuidados

| Risco | Mitigação |
|---|---|
| Ser confundido com jogos de plataforma famosos | Nomes, personagens, fases, chefes, moedas (pegadas) e cenário próprios; nenhum "encanador", "cogumelo", "tubo" ou "Bowser" |
| Dificuldade alta para os menores | Mundo 1 fácil; vãos de 100–120 px; checkpoints; corações renovados; sem game over |
| Toque impreciso no celular | Botões grandes; coyote time + buffer; plataformas one-way; pulo variável |
| Travamento/erro em navegador antigo | JS ES5; sem dependências; fallback de áudio silencioso; `try/catch` em localStorage |
| Exposição de dados | Sem login, sem chat, sem analytics; apenas localStorage local |
| Performance em celular simples | Canvas 2D leve, poucos objetos por fase, sem partículas pesadas; testar em aparelho real |

## 10. Próximos passos

1. **Playtest com 3–5 crianças** (5–8 anos): observar onde param, medir conclusão das fases 1–4 e ajustar dificuldade.
2. **QA em aparelhos reais** (Android e iPhone): toque, proporção, rotação, som.
3. **Polimento de arte/áudio** (opcional): tema musical original por mundo, animações de comemoração, partículas leves.
4. **Integração na oferta:** disponibilizar como rota/subdomínio autenticado após a compra do upsell (ou link com acesso por e-mail).
5. **Medir adesão e uso:** % de compradores do base que compram o mini-game e taxa de conclusão das fases.
