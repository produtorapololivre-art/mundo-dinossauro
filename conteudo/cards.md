# 12 cards colecionáveis + níveis (v1)

**Coleção:** "Guardiões do Mundo Dinossauro" · 12 cards · todos digitais e imprimíveis.
**Raridades e cores:** Comum (verde), Rara (azul), Épica (roxa), Lendária (dourada).
**Regras:** cards não são comprados; só são conquistados jogando. Cada card vale **+5 pontos** ao ser desbloqueado (além dos pontos da atividade que o liberou). Cards já conquistados continuam no álbum.

## Os 12 cards

| Nº | Nome | Raridade | Força | Velocidade | Sabedoria | Curiosidade (verso do card) | Como ganhar |
|---|---|---|---|---|---|---|---|
| 01 | Tiranossauro | **Lendária** | 10 | 8 | 7 | "O rei dos dinossauros tinha uma mordida capaz de quebrar ossos." | Concluir as 5 histórias |
| 02 | Austroposeidon | **Épica** | 10 | 3 | 6 | "O maior dinossauro já descrito no Brasil, com cerca de 25 metros." | Concluir a História 4 |
| 03 | Picnemosauro | **Épica** | 8 | 7 | 6 | "Grande predador brasileiro do Cretáceo, encontrado no Mato Grosso." | Concluir a História 5 |
| 04 | Espinossauro | **Épica** | 8 | 7 | 7 | "Tinha uma vela nas costas e um focinho de crocodilo para pescar." | Descobrir 2 finais alternativos (em qualquer história) |
| 05 | Irritator | **Rara** | 7 | 7 | 7 | "Espinossauro brasileiro que viveu no Ceará há cerca de 110 milhões de anos." | Concluir a História 2 |
| 06 | Estauricossauro | **Rara** | 5 | 9 | 6 | "Um dos dinossauros mais antigos do mundo; viveu no Rio Grande do Sul." | Concluir a História 1 |
| 07 | Ubirajara | **Rara** | 3 | 9 | 7 | "Pequeno dinossauro com penas nos braços e crina nos ombros; viveu no Ceará." | Concluir a História 3 |
| 08 | Tricerátops | **Rara** | 8 | 5 | 6 | "Tinha três chifres e um escudo ósseo na cabeça." | Acertar 8 ou mais perguntas no quiz |
| 09 | Velocirraptor | **Rara** | 4 | 10 | 7 | "Pequeno, veloz e emplumado; na vida real, do tamanho de um peru grande." | Completar o caça-palavras |
| 10 | Estegossauro | **Comum** | 6 | 4 | 5 | "As placas nas costas podiam servir para exibir e regular a temperatura." | Completar o jogo da memória |
| 11 | Braquiossauro | **Comum** | 8 | 3 | 5 | "Pescoço enorme para alcançar as copas das árvores." | Abrir 10 fichas da enciclopédia |
| 12 | Saturnália | **Comum** | 3 | 8 | 6 | "Dinossauro muito antigo do Rio Grande do Sul; o nome homenageia o Brasil." | Marcar 3 desenhos como coloridos |

**Distribuição de raridade:** 1 Lendária · 3 Épicas · 5 Raras · 3 Comuns.

## Níveis e apelidos

| Pontos | Nível / apelido | Descrição no perfil |
|---|---|---|
| 0–29 | **Explorador Iniciante** | "Sua aventura está só começando." |
| 30–59 | **Amigo do Estauricossauro** | "Você já fez seu primeiro amigo do Triássico." |
| 60–99 | **Paleontólogo Mirim** | "Você já descobriu pistas e fósseis pelo caminho." |
| 100–149 | **Guardião do Cretáceo** | "Os dinossauros confiam em você." |
| 150+ | **Amigo do T-Rex** | "O rei dos dinossauros te chama pelo nome." |

> **Como os pontos chegam:** +20 por história concluída; +10 por 2º final alternativo na mesma história; +10 por 2 finais alternativos (card #04); +10 quiz (≥ 8 acertos); +10 caça-palavras; +10 memória; +10 por 3 desenhos coloridos; +10 por 10 fichas abertas; +5 por card desbloqueado. Máximo possível na v1: ~**280 pontos** (incluindo bônus do Pacote Festa).

## Especificação de impressão

- **Tamanho:** 6,3 × 8,8 cm (proporção de card colecionável), com sangria de 3 mm.
- **Frente:** ilustração da espécie, número (`#01`), nome popular, selo de raridade, três atributos (Força / Velocidade / Sabedoria), logo discreto.
- **Verso:** curiosidade + "Mundo Dinossauro" + número novamente.
- **A4:** 8 cards por folha (2 × 4) — 12 cards = 2 folhas (frente/verso). Papel 250 g, opcional plastificar.
- **Assets:** `cards/card_01_front.png` … `cards/card_12_front.png` e `cards/card_01_back.png` … `cards/card_12_back.png`.

## Página "Álbum" (UI)

- Grade com 12 espaços; **bloqueado** = silhueta + "Como ganhar" (ex.: "Conclua a História 4").
- **Desbloqueado** = card colorido + botão "Ver detalhes" e "Imprimir".
- Barra de progresso: "7 de 12 cards".
- Aviso ao conquistar: animação curta + som + "+5 pontos".
- Botão "Imprimir meus cards" gera um PDF com todos os cards desbloqueados.

## Implementação (modelo de dados)

```json
{
  "cards": [
    {
      "id": 1,
      "nome": "Tiranossauro",
      "raridade": "lendaria",
      "forca": 10,
      "velocidade": 8,
      "sabedoria": 7,
      "curiosidade": "O rei dos dinossauros tinha uma mordida capaz de quebrar ossos.",
      "regra": {"tipo": "concluir_todas_historias", "quantidade": 5},
      "pontos": 5,
      "asset_front": "cards/card_01_front.png",
      "asset_back": "cards/card_01_back.png"
    }
  ],
  "niveis": [
    {"min": 0, "max": 29, "apelido": "Explorador Iniciante"},
    {"min": 30, "max": 59, "apelido": "Amigo do Estauricossauro"},
    {"min": 60, "max": 99, "apelido": "Paleontólogo Mirim"},
    {"min": 100, "max": 149, "apelido": "Guardião do Cretáceo"},
    {"min": 150, "max": null, "apelido": "Amigo do T-Rex"}
  ]
}
```
