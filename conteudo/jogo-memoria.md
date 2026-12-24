# Jogo da memória — "Quem é quem?" (v1)

**Formato:** 12 pares = **24 cartas** (12 ilustrações repetidas 2 vezes). Reaproveita as ilustrações da enciclopédia (`especie_xx.png`).
**Pontuação:** cada par encontrado = +5 pontos (máximo 60). Completar o jogo = +10 pontos e card **#10 Estegossauro**.
**Faixa:** 4–10 anos (com níveis de dificuldade).

## Pares (12)

| Par | Espécie | Asset | Curiosidade exibida ao acertar o par |
|---|---|---|---|
| 1 | Tiranossauro | `especie_15.png` | "Tinha uma mordida capaz de quebrar ossos." |
| 2 | Tricerátops | `especie_16.png` | "Tinha três chifres e um escudo ósseo." |
| 3 | Estegossauro | `especie_18.png` | "As placas ajudavam a exibir e a regular a temperatura." |
| 4 | Braquiossauro | `especie_19.png` | "Pescoço enorme para alcançar as copas." |
| 5 | Espinossauro | `especie_21.png` | "Tinha uma vela nas costas e comia peixes." |
| 6 | Anquilossauro | `especie_22.png` | "Armadura de ossos e cauda com martelo." |
| 7 | Irritator | `especie_09.png` | "Viveu no Ceará e comia peixes." |
| 8 | Estauricossauro | `especie_01.png` | "Um dos dinossauros mais antigos do mundo; viveu no RS." |
| 9 | Picnemosauro | `especie_08.png` | "Grande predador brasileiro do Cretáceo." |
| 10 | Austroposeidon | `especie_11.png` | "O maior dinossauro já descrito no Brasil." |
| 11 | Ubirajara | `especie_10.png` | "Tinha penas e viveu no Ceará." |
| 12 | Velocirraptor | `especie_17.png` | "Era pequeno, veloz e emplumado." |

## Regras do jogo

- As cartas ficam viradas para baixo em uma grade (ex.: 6 × 4).
- A cada jogada, a criança vira **duas cartas**: se formarem o mesmo par, ficam abertas e ganha os pontos; se não, voltam a ficar viradas para baixo.
- O jogo termina quando todos os pares forem encontrados; mostra o total de jogadas e o tempo.
- **Níveis:** Fácil = 6 pares (12 cartas); Médio = 8 pares; Difícil = 12 pares.
- **Modo dois jogadores (opcional):** alterna quem vira as cartas; quem encontrar mais pares vence.
- Ao acertar um par, uma faixa com a curiosidade da espécie aparece por 3 segundos ("Você encontrou o Irritator! Sabia que…").

## Especificação de impressão (opcional)

- Carta: 6 × 6 cm (ou 5 × 7 cm), com margem de corte; **frente** = ilustração + nome em destaque (cor + texto, nunca só cor); **verso** = padrão do Mundo Dinossauro (pegadas) para todas iguais.
- A4: 6 cartas por folha (3 × 2); 24 cartas = 4 folhas de frente + 4 folhas de verso.
- Papel sugerido: 180–250 g; opcional plastificar.
- **Acessibilidade:** cada par tem cor de borda distinta e nome escrito; contraste alto; fonte mínima 14 pt na carta impressa.

## Implementação digital

```json
{
  "pares": [
    {"especie_id": 15, "nome": "Tiranossauro", "asset": "especie_15.png", "curiosidade": "Tinha uma mordida capaz de quebrar ossos."}
  ],
  "niveis": {"facil": 6, "medio": 8, "dificil": 12},
  "pontos_por_par": 5,
  "pontos_completar": 10,
  "card_ao_completar": 10
}
```
