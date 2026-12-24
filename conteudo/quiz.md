# Quiz — "Detetive dos Dinossauros" (v1)

**Formato:** 12 perguntas de múltipla escolha (4 alternativas), 1 acerto por pergunta, com explicação curta após a resposta.
**Pontuação:** 10 pontos por acerto (máximo 120). **Card:** acertar 8 ou mais libera o card **#08 Tricerátops**.
**Idade:** 5–8 anos (com leitura compartilhada). **Ordem:** fácil → médio.

---

## Perguntas

**1. Qual destes dinossauros é um dos mais antigos do mundo e foi encontrado no Rio Grande do Sul?**
a) Tiranossauro
b) Estauricossauro
c) Tricerátops
d) Braquiossauro
✅ **b) Estauricossauro** — Ele viveu há cerca de 233 milhões de anos, no período Triássico.

**2. Em qual período os primeiros dinossauros apareceram na Terra?**
a) Triássico
b) Jurássico
c) Cretáceo
d) Era do Gelo
✅ **a) Triássico** — Os dinossauros surgiram no Triássico e dominaram por cerca de 160 milhões de anos.

**3. Qual destes dinossauros viveu no Brasil?**
a) Tiranossauro
b) Tricerátops
c) Irritator
d) Estegossauro
✅ **c) Irritator** — Ele viveu no Ceará, na região da Chapada do Araripe.

**4. O que significa dizer que um dinossauro era herbívoro?**
a) Que comia carne
b) Que comia plantas
c) Que comia pedras
d) Que só vivia na água
✅ **b) Que comia plantas** — Herbívoros comem plantas; carnívoros comem carne.

**5. Qual dinossauro brasileiro é conhecido por ter penas?**
a) Austroposeidon
b) Ubirajara
c) Baurutitan
d) Tapuiassauro
✅ **b) Ubirajara** — Ele tinha penas nos braços e uma crina nos ombros.

**6. Qual é o maior dinossauro já descrito no Brasil?**
a) Estauricossauro
b) Saturnália
c) Austroposeidon
d) Gondwanatitan
✅ **c) Austroposeidon** — Com cerca de 25 metros, ele viveu no interior de São Paulo.

**7. O que são fósseis?**
a) Ossos de plástico de dinossauro
b) Restos ou vestígios de seres vivos preservados nas rochas
c) Pedras coloridas
d) Pegadas de animais de hoje
✅ **b) Restos ou vestígios preservados nas rochas** — Podem ser ossos, dentes, ovos, pegadas ou até fezes fossilizadas.

**8. Qual dinossauro tinha grandes placas nas costas?**
a) Estegossauro
b) Velocirraptor
c) Tiranossauro
d) Anquilossauro
✅ **a) Estegossauro** — As placas podiam servir para exibir e regular a temperatura.

**9. O Irritator foi encontrado em qual região do Brasil?**
a) Sul
b) Nordeste (Chapada do Araripe, Ceará)
c) Sudeste
d) Centro-Oeste
✅ **b) Nordeste** — A Chapada do Araripe é um dos lugares mais importantes do mundo para achar fósseis.

**10. Qual destes NÃO é um dinossauro?**
a) Tricerátops
b) Velocirraptor
c) Pterossauro
d) Anquilossauro
✅ **c) Pterossauro** — Pterossauros eram répteis voadores, parentes dos dinossauros — mas não dinossauros.

**11. Quem estuda fósseis para entender a vida no passado?**
a) Paleontólogo
b) Astronauta
c) Arquiteto
d) Agrônomo
✅ **a) Paleontólogo** — É o cientista que escava, limpa, estuda e conta a história dos fósseis.

**12. Há quanto tempo viveu o Tiranossauro?**
a) 2 mil anos
b) 68–66 milhões de anos
c) 1 bilhão de anos
d) 500 anos
✅ **b) 68–66 milhões de anos** — Ele viveu no fim do período Cretáceo.

---

## Regras de pontuação e feedback

- Cada resposta correta: **+10 pontos**; resposta errada: mostra a explicação e permite tentar de novo **uma vez** (sem perder a pergunta).
- **Card #08 Tricerátops** ao acertar 8 ou mais (com o total final).
- **Feedback:** mensagem curta de incentivo ("Você é um detetive de fósseis!") independentemente do resultado.
- **Rejogar:** permitido; o melhor resultado vale para a pontuação.
- **Acessibilidade:** botões grandes, leitura da pergunta em voz alta (TTS) opcional, sem limite de tempo.

## Sugestão de implementação

```json
{
  "id": "quiz_01",
  "pergunta": "Qual é o maior dinossauro já descrito no Brasil?",
  "opcoes": ["Estauricossauro", "Saturnália", "Austroposeidon", "Gondwanatitan"],
  "correta": 2,
  "explicacao": "Com cerca de 25 metros, ele viveu no interior de São Paulo.",
  "especie_relacionada": 11
}
```
