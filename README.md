# Mundo Dinossauro — MVP

Projeto de produto digital infantil: uma experiência personalizada com dinossauros para crianças de 5 a 8 anos, vendida para pais e responsáveis. **Kickoff:** 23/12/2026 · **Atualização de escopo:** 23/12/2026 23:05 (3 upsells pós-compra).

## Decisões vigentes

| Decisão | Valor |
|---|---|
| Preço do produto base | **R$ 47,90** (compra única) |
| **Upsell 1 — Pacote Festa** | **+ R$ 29,90** · adesão estimada **25%** |
| **Upsell 2 — Mini-game "A Aventura do Tuca" (20 fases)** | **+ R$ 23,90** · adesão estimada **10%** |
| **Upsell 3 — Pacote 100 Desenhos** | **+ R$ 9,90** · adesão estimada **15%** |
| Modelo | Sem assinatura, sem cobrança recorrente |
| Validação | **Sem pré-venda** — só divulgar e vender com tudo pronto |
| Construção | **3 semanas** (capacidade de 94 h/semana) |
| Orçamento | **R$ 500** (ver `unit-economics-kpis.csv`) |
| Garantia | 7 dias, reembolso integral (CDC, art. 49) |
| Ancoragem | "Preço de lançamento" — **sem âncora falsa** |
| Dados da criança | Só apelido + idade; sem foto (LGPD, art. 14) |
| Originalidade | Mini-game e desenhos 100% originais — **sem IP da Nintendo** nem personagens de filmes/desenhos |

## Estrutura da pasta

```
Projeto Padrão/
├── README.md                         ← este arquivo (escopo, Definição de Pronto, próximos passos)
├── oferta.md                         ← oferta final de 1 página (promessa, itens, preços, 3 upsells, FAQ)
├── unit-economics-kpis.csv           ← unit economics, cenários, upsells, metas e gates
├── conteudo/
│   ├── README.md                     ← índice e convenções de conteúdo
│   ├── historias.md                  ← 5 histórias modulares (escolhas, finais, cards)
│   ├── especies.md                   ← 25 espécies (14 brasileiras) + campos das fichas
│   ├── colorir.md                    ← 10 desenhos para colorir
│   ├── quiz.md                       ← quiz (12 perguntas) com respostas
│   ├── cacapalavras.md               ← caça-palavras 14x14 com gabarito
│   ├── jogo-memoria.md               ← jogo da memória (12 pares / 24 cartas)
│   ├── cards.md                      ← 12 cards colecionáveis + níveis/apelidos
│   ├── musicas.md                    ← 3 músicas preset com placeholders de nome
│   ├── videos.md                     ← roteiros dos 2 vídeos personalizados
│   ├── upsell-minigame-20-fases.md   ← design completo do mini-game (5 mundos × 4 fases)
│   └── upsell-100-desenhos.md        ← lista das 100 ideias de desenhos + prompts de linha
└── produto/
    ├── minigame/
    │   └── index.html                ← mini-game jogável (HTML+CSS+JS em 1 arquivo, offline)
    └── desenhos/
        ├── prompts-100-desenhos.json ← prompts prontos para geração (lidos do .md)
        └── extrair-prompts.ps1       ← script que gera o JSON a partir do .md
```

## Escopo do MVP

### Dentro — produto base
- Site responsivo (celular, tablet, computador), acesso por **link mágico** no e-mail do responsável.
- **Prévia grátis:** apelido + idade → capa + 2 páginas da história com o nome (sem download), captura de e-mail.
- **5 histórias interativas** personalizadas com o apelido, escolhas e 3 finais cada.
- **2 vídeos personalizados** (template + TTS) e **1 música personalizada** (nome da criança + nome do pai/responsável).
- **Enciclopédia ilustrada** com 25 fichas (14 espécies brasileiras) e aba "Dinossauros do Brasil".
- **10 desenhos para colorir**, **quiz**, **caça-palavras**, **jogo da memória**.
- **12 cards colecionáveis** (imprimíveis), **pontos, níveis e apelidos**.
- Checkout (Pix e cartão), entrega automática, e-mails de onboarding (D0, D+1, D+3).
- Página de vendas, FAQ, termos, política de privacidade, garantia de 7 dias.

### Dentro — upsells pós-compra (oferta após a compra do produto base)

| Upsell | Preço | O que é | Adesão est. | Contribuição/venda | Contribuição esperada/pedido |
|---|---|---|---|---|---|
| **Pacote Festa** | R$ 29,90 | Kit imprimível: convite personalizado, coroa, certificado, lembrancinhas, 10 colorir extras, caça-palavras | 25% | R$ 26,01 | R$ 6,50 |
| **Mini-game "A Aventura do Tuca"** | R$ 23,90 | Plataforma 2D web original, 20 fases (5 mundos × 4), celular (toque) e desktop, chefes amigáveis, checkpoints, progresso em localStorage | 10% | R$ 20,79 | R$ 2,08 |
| **Pacote 100 Desenhos** | R$ 9,90 | 100 desenhos em linha em PDF A4 para colorir (além dos 10 do base), 100% originais | 15% | R$ 8,61 | R$ 1,29 |

**Regras dos upsells:** compra única; ofertados logo após a compra base (order bump pós-pagamento) e depois na área de membros; liberação imediata; **sem custo de mídia personalizada**; contribuição calculada com taxa de checkout 8% + reembolso 5%.

### Fora do MVP (fase 2)
- App nativo (iOS/Android), assinatura, comunidade, chat, anúncios.
- Vídeo generativo por IA (só se o preço subir ou como upgrade pago).
- Livro impresso, versão em espanhol, kit escolar/professor.
- Painel administrativo sofisticado (editar dados direto no banco).
- Novos mundos/fases para o mini-game e expansões do Pacote 100 Desenhos (fase 2).

## Definição de Pronto (só lançar com todos os itens ✔)

### Produto base
- [ ] 5 histórias com escolhas e finais, funcionando com qualquer apelido (2–20 letras)
- [ ] 25 fichas ilustradas, incluindo as 14 espécies brasileiras, revisadas
- [ ] 10 desenhos para colorir em versão linha
- [ ] Quiz (12 perguntas), caça-palavras, jogo da memória
- [ ] 12 cards colecionáveis + regras de pontos, níveis e apelidos
- [ ] 2 templates de vídeo personalizado + 3 músicas preset (com inserção de nomes)
- [ ] Prévia grátis (nome → capa + 2 páginas, sem download, com captura de e-mail)
- [ ] Checkout Pix/cartão + entrega automática (link mágico) + e-mails D0/D+1/D+3
- [ ] Página de vendas final (promessa, itens, planos, garantia, FAQ, prévia)
- [ ] Termos de uso, política de privacidade e definição de "acesso vitalício"
- [ ] Teste de compra real aprovado (Pix de teste) e mídias geradas sem toque humano
- [ ] Analytics e planilha de KPIs ativos
- [ ] 5 criativos, 10 pins e 1–2 artigos publicados no lançamento
- [ ] Beta fechado com 5–8 famílias + 3 depoimentos coletados

### Upsells pós-compra
- [ ] **Pacote Festa:** kit imprimível (convite personalizado com nome, coroa, certificado, lembrancinhas, 10 colorir extras, caça-palavras), PDFs gerados e botão de compra pós-compra funcionando
- [ ] **Mini-game:** `produto/minigame/index.html` jogável em celular e desktop; 20 fases reais (5 mundos × 4), personagem/inimigos/fases/músicas originais, chefes amigáveis, checkpoints, sem chat/anúncios, progresso salvo em localStorage, funciona offline, sem IP da Nintendo; critérios de aceite de `conteudo/upsell-minigame-20-fases.md` atendidos
- [ ] **Pacote 100 Desenhos:** 100 desenhos em linha originais (lista em `conteudo/upsell-100-desenhos.md`), PDF A4 único + arquivos individuais, entrega automática
- [ ] **Fluxo de oferta dos 3 upsells:** página/etapa pós-compra (order bump) + área de membros com botões de compra; preços R$ 29,90 / R$ 23,90 / R$ 9,90; liberação automática
- [ ] **Medição:** eventos de impressão/oferta, adesão por upsell e contribuição média por pedido registrados

## Plano de construção (3 semanas)

| Semana | Foco | Entregáveis |
|---|---|---|
| **1 (dias 1–7)** | Fundação e conteúdo | Marca/domínio, oferta final, planilha de KPIs, pacote de conteúdo v1 (histórias, fichas, atividades, cards, músicas, roteiros), 10 conversas com pais, revisão paleontológica |
| **2 (dias 8–14)** | Ilustrações e engenharia | 25 ilustrações + capas/cards em estilo único, app (auth, motor de histórias, perfil/pontos, pipeline de mídia, webhook de checkout), prévia grátis; integração dos upsells (páginas de oferta, entrega, liberação) |
| **3 (dias 15–21)** | Integração, QA e lançamento | QA mobile/desktop, página de vendas final, 5 criativos, 10 pins, 1–2 artigos, FAQ/termos, beta com 5–8 famílias e 3 depoimentos; QA do mini-game e geração dos PDFs dos upsells |
| **Dia 22** | Lançamento | Tudo no ar: divulgação e vendas |
| **Dias 22–35** | Lançamento e primeira leitura | 3 vídeos/dia, Pinterest, SEO, 20 afiliados contatados, leitura dos KPIs no dia 14 após o lançamento |

## Critérios de continuidade (pós-lançamento)

| Momento | Critério | Se não bater |
|---|---|---|
| **14 dias após lançamento** | ≥ 300 visitas, ≥ 20 leads na prévia, ≥ 5 vendas (≈ 1,5–2%) | 300+ visitas e 0–2 vendas → revisar preço/headline/oferta; < 100 visitas → reforçar distribuição |
| **45 dias** | ≥ 20 vendas; conversão ≥ 1,5% | Se < 20 vendas e < 1%, revisar posicionamento |
| **Após 20 vendas** | Medir adesão dos 3 upsells | Adesão < 50% da estimativa (Festa < 12,5%; Mini-game < 5%; Desenhos < 7,5%) → revisar oferta/preço |
| **Após 50 vendas** | Testar R$ 57,90 ou R$ 67 por 7 dias | Escolher pelo maior **receita por visitante** |
| **90 dias** | Conversão ≥ 1,5%; orgânico ≥ 50%; reembolso ≤ 5%; ticket médio ≥ R$ 59,25 | Ajustar canal/oferta antes de escalar |
| **Sempre** | Reembolso > 10% → problema de entrega, não de marketing | Corrigir conteúdo e expectativa |

## Números-chave (detalhe em `unit-economics-kpis.csv`)

- Contribuição do produto base (vídeo por template): **R$ 40,47** (margem 84,5%).
- Contribuição dos upsells (taxa 8% + reembolso 5% sobre cada um): Festa **R$ 26,01** · Mini-game **R$ 20,79** · 100 Desenhos **R$ 8,61**.
- **AOV com os 3 upsells: R$ 59,25.** **Contribuição média por pedido: R$ 50,34** (+R$ 9,87 sobre a base).
- Break-even: **4–8 vendas/mês** (caixa) · **12–20 vendas/mês** (econômico).
- CAC saudável: **≤ R$ 20**; CAC máximo: **R$ 40,47**.
- Com afiliado: 30% deixa R$ 26,10; 40% deixa R$ 21,31.
- Vídeo generativo **não** entra no MVP: Lite derruba a margem para 57,8%; Fast, para 30,6%.
- Metas de funil: visita → lead ≥ 7,5%; lead → venda ≥ 8–10%; visita → venda ≥ 1,5–2%.

## Orçamento (R$ 500)

| Item | Valor |
|---|---|
| Domínio + e-mail | R$ 40 |
| Canva Pro (1 mês, opcional) | R$ 0–60 |
| Créditos de IA (imagens, TTS, música) | R$ 120 |
| Anúncios (só após a 1ª venda orgânica) | R$ 150 |
| Reserva | R$ 130–180 |

## Próximos passos

1. **Conteúdo (semana 1):** expandir as 5 histórias para o texto final; revisar as 25 fichas com fonte; finalizar letras e prompts de arte.
2. **Ilustrações:** gerar as 25 ilustrações em estilo único, versões em linha, molduras dos cards e os 100 desenhos do upsell (usar `produto/desenhos/prompts-100-desenhos.json`).
3. **Mini-game:** validar o `produto/minigame/index.html` em celular e desktop; rodar os critérios de aceite; publicar em subdomínio/rota do produto.
4. **Revisão paleontológica:** confirmar época, tamanho e alimentação das espécies (checklist em `conteudo/README.md`).
5. **Engenharia:** stack sugerida (Next.js + Supabase + storage + TTS ElevenLabs + música por IA + fila de mídia); implementar auth magic link, motor de histórias, perfil/pontos, pipeline de mídia, webhook do checkout, e-mails e o fluxo de oferta dos 3 upsells.
6. **Prévia grátis + página de vendas:** implementar o fluxo e publicar a página com a copy de `oferta.md`.
7. **Criativos e SEO:** produzir 5 vídeos curtos, 10 pins e 1–2 artigos na semana 3.
8. **Beta fechado:** 5–8 famílias na semana 3 + teste do mini-game com 3–5 crianças.
9. **Lançamento (dia 22):** publicar tudo e iniciar a rotina de 3 vídeos/dia, Pinterest, SEO e afiliados.

## Pendências e decisões abertas

- **Mini-game:** testar em aparelhos reais (Android/iOS) e ajustar dificuldade com crianças; decidir se vira rota `/minigame` ou subdomínio.
- **Pacote 100 Desenhos:** definir se a entrega é um PDF único ou PDF + pasta de PNGs; gerar e revisar as 100 artes.
- **Upsells na oferta:** decidir a ordem/posição dos 3 blocos pós-compra (testar oferta única "kit de extras" vs. blocos separados).
- **Revisão científica:** valores de tamanho e época estão arredondados; confirmar antes de publicar.
- **Nome do pai na música:** campo opcional; se vazio, usar "pai" ou "papai" — validar.
- **Pronúncia do nome:** definir se o campo "como pronuncia" entra no MVP (recomendado para TTS).
- **Música:** validar uso comercial da API escolhida (Suno pago/Lyria) antes de gerar.
- **Checkout:** confirmar taxa real da plataforma escolhida (o modelo usa 8% como estimativa).
- **Taxa/reembolso dos upsells:** o modelo aplica 8% + 5% sobre cada upsell; confirmar se a plataforma cobra taxa adicional por produto.

## Não confundir

- **Categoria validada** (concorrentes pagos de histórias personalizadas a R$ 49,90–499) ≠ **oferta validada** (Mundo Dinossauro a R$ 47,90). A oferta só se valida com as primeiras vendas após o lançamento.
- **Adesão estimada dos upsells** (25% / 10% / 15%) é hipótese, não promessa. Medir após 20 vendas.
- **Tamanho de mercado** (≈ 10–11 milhões de crianças de 5–8 anos no Brasil) ≠ demanda comprovada.
