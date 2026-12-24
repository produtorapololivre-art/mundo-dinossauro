# Conteúdo — Mundo Dinossauro (v1)

Estrutura de conteúdo da versão 1.0 do MVP, incluindo os dois novos upsells pós-compra (mini-game de 20 fases e pacote de 100 desenhos). Tudo aqui é **rascunho de produção**: revisar fatos com fonte antes de publicar.

## Índice

| Arquivo | Conteúdo |
|---|---|
| [`historias.md`](historias.md) | Roteiro resumido das 5 histórias modulares (escolhas, finais, cards e curiosidades) |
| [`especies.md`](especies.md) | Lista das 25 espécies (14 brasileiras), campos das fichas e modelo de ficha |
| [`colorir.md`](colorir.md) | 10 desenhos para colorir (versão em linha) — produto base |
| [`quiz.md`](quiz.md) | Quiz com 12 perguntas, respostas e explicações |
| [`cacapalavras.md`](cacapalavras.md) | Caça-palavras 14×14 com 10 palavras e gabarito |
| [`jogo-memoria.md`](jogo-memoria.md) | Jogo da memória com 12 pares (24 cartas) |
| [`cards.md`](cards.md) | 12 cards colecionáveis (raridades, regras de desbloqueio) + níveis e apelidos |
| [`musicas.md`](musicas.md) | 3 músicas preset com placeholders de nome (criança e pai) |
| [`videos.md`](videos.md) | Roteiros dos 2 vídeos personalizados + especificação técnica |
| [`upsell-minigame-20-fases.md`](upsell-minigame-20-fases.md) | Design completo do mini-game "A Aventura do Tuca": história, personagens originais, controles, mecânicas, 5 mundos × 4 fases, chefes amigáveis, progressão e critérios de aceite |
| [`upsell-100-desenhos.md`](upsell-100-desenhos.md) | Lista numerada de 100 ideias de desenhos (título, espécie/cena e prompt de geração em linha) para o Pacote 100 Desenhos |

## Arquivos relacionados (fora de `conteudo/`)

| Caminho | Conteúdo |
|---|---|
| [`produto/minigame/index.html`](../produto/minigame/index.html) | Mini-game jogável (HTML + CSS + JS em um arquivo, offline, sem dependências externas, progresso em `localStorage`) |
| [`produto/desenhos/prompts-100-desenhos.json`](../produto/desenhos/prompts-100-desenhos.json) | 100 prompts prontos (JSON) extraídos de `upsell-100-desenhos.md` |
| [`produto/desenhos/extrair-prompts.ps1`](../produto/desenhos/extrair-prompts.ps1) | Script que regenera o JSON a partir da tabela do `.md` |

## Upsells — resumo

| Upsell | Preço | Conteúdo | Adesão estimada |
|---|---|---|---|
| Pacote Festa | R$ 29,90 | Kit imprimível: convite personalizado, coroa, certificado, lembrancinhas, 10 colorir extras, caça-palavras | 25% |
| Mini-game "A Aventura do Tuca" | R$ 23,90 | 20 fases em 5 mundos (plataforma 2D web, original, celular e desktop) | 10% |
| Pacote 100 Desenhos | R$ 9,90 | 100 desenhos em linha (PDF A4) além dos 10 do base | 15% |

> A documentação de design do **Pacote Festa** está na oferta (`oferta.md`) e no `README.md` da raiz; este índice cobre os novos upsells.

## Convenções de escrita

- **Público:** crianças de 5 a 8 anos, com leitura compartilhada por um adulto nas histórias.
- **Tom:** aventureiro, afetuoso, direto; frases curtas; sem violência gráfica; sem termos técnicos sem explicação.
- **Placeholders:** `{{NOME}}` (apelido da criança, 2–20 letras), `{{NOME_PAI}}` (nome do pai/responsável; fallback "pai" ou "papai"), `{{IDADE}}` (faixa etária, quando necessário).
- **Gênero:** escrever de forma neutra sempre que possível.
- **Sanitização obrigatória:** remover caracteres especiais, limitar a 20 caracteres, filtrar palavrões, aceitar apenas letras e espaços.
- **Pronúncia:** campo opcional "como se pronuncia" (ex.: "Ma-ri-a"); se vazio, usar o nome como escrito.
- **Números:** aproximar ("cerca de", "mais de") e nunca dar precisão falsa.
- **Revisão científica:** toda ficha deve passar por checklist antes de publicar (ver abaixo).

## Checklist de revisão paleontológica

- [ ] Nome popular e nome científico escritos corretamente
- [ ] Período (Triássico / Jurássico / Cretáceo) e idade em milhões de anos coerentes
- [ ] Tamanho dentro da faixa aceita pela literatura (com "aprox.")
- [ ] Alimentação coerente com o grupo (ex.: espinossaurídeo = peixes; titanossauro = plantas)
- [ ] "Viveu no Brasil?" e estado/formação corretos
- [ ] Curiosidade sem exagero nem sensacionalismo
- [ ] Linguagem revisada para 5–8 anos

## Mini-game — originalidade e segurança

- **100% original:** Tuca (protagonista), Pedrita, Pulguinha, Morceguinho, Seu Raiz, Dona Onda, Seu Pena, Dona Cerra e Grande Aurora; 20 fases, músicas e visual próprios.
- **Sem IP da Nintendo:** nenhum personagem, nome, fase, música ou elemento visual de Mario ou de outras franquias.
- **Sem chat, sem anúncios, sem coleta de dados:** progresso apenas em `localStorage`.
- **Teste rápido:** abra `produto/minigame/index.html` no navegador; `?play=1` inicia na fase 1; `?selftest=1` roda a checagem automática das 20 fases.

## Status

**v1 — rascunho de produção.** As histórias estão em roteiro resumido (sinopse + estrutura de escolhas/finais); falta expandir cada uma para 600–700 palavras de texto final e revisar com paleontólogo. As 100 artes do Pacote 100 Desenhos e as 25 ilustrações da enciclopédia ainda precisam ser geradas/revisadas.

## Fontes recomendadas para a revisão

- Museu Nacional/UFRJ (paleontologia), Museu de Zoologia da USP, Universidade Federal do Rio Grande do Sul (Triássico do RS), Museu de Paleontologia da Chapada do Araripe (CE), Museu de Ciências da Terra (MG).
- Artigos de descrição originais (Scientific Reports, Cretaceous Research, Anais da Academia Brasileira de Ciências) e fichas do Paleobiology Database.
- Valores de época/tamanho neste documento são **aproximados e arredondados** para uso infantil.
