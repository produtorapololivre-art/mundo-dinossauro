# 2 vídeos personalizados — roteiros (v1)

**Entrega:** 2 vídeos por compra, gerados automaticamente (template + TTS), com o **nome da criança** (`{{NOME}}`) na legenda e na fala.
**Duração:** 20–25 s cada · **Formato:** MP4 (H.264), 1080 × 1080 (quadrado — funciona bem no celular e no WhatsApp), 24–30 fps, legendas queimadas, marca d'água discreta do logo.
**Produção:** template de vídeo (cenas em loop + ilustrações da enciclopédia + voz TTS pt-BR + trilha original/royalty-free). **Sem IA generativa de vídeo no MVP** (custo/latência).
**Promessa ao cliente:** vídeos prontos em poucos minutos; em caso de fila, em até 24 h.

## Regras de personalização

- `{{NOME}}`: 2–20 letras, sanitizado (só letras e espaços, sem palavras inadequadas). Se o nome tiver mais de 14 caracteres, reduzir a fonte da legenda automaticamente.
- Fala: usar TTS pt-BR (modelo rápido/econômico; ~US$ 0,04/1.000 caracteres). Usar o campo "como se pronuncia", se existir.
- Legenda na tela: `{{NOME}}` em destaque (cor de contraste, fonte arredondada grande).
- **Não** usar foto, sobrenome, idade ou qualquer outro dado da criança.
- Sem links, sem preços, sem chamadas de compra dentro do vídeo (é um presente, não um anúncio).
- Versão com legendas em português; guardar também a versão sem legenda para impressão? (não necessário no MVP)

---

## Vídeo 1 — "O Recado do T-Rex" (dinossauro famoso)

**Objetivo:** encantar a criança e convidá-la para a aventura, apresentando o Mundo Dinossauro.

| Tempo | Imagem / template | Legenda na tela | Fala (TTS) |
|---|---|---|---|
| 0–4 s | Floresta pré-histórica ao amanhecer; o T-Rex entra em cena e ruge de forma simpática | `{{NOME}}`, tenho um recado pra você! | "Oi, `{{NOME}}`! Eu sou o T-Rex, o rei dos dinossauros!" |
| 4–10 s | Close do T-Rex sorridente, olhando para a câmera | Ouvi dizer que você é fera! | "Ouvi dizer que você é fera! E que adora uma aventura." |
| 10–16 s | Montagem rápida: pegadas na lama → vulcão → card colecionável → mapa do Brasil | No Mundo Dinossauro, a aventura é sua | "No Mundo Dinossauro, você escolhe o caminho, descobre os dinossauros do Brasil e coleciona cards incríveis." |
| 16–22 s | T-Rex apontando para a frente, animado; fundo com dinossauros ao longe | Corre lá, `{{NOME}}`! | "Então corre, `{{NOME}}`! A turma está te esperando. Até mais!" |
| 22–25 s | Cartela final: logo "Mundo Dinossauro" + "Sua aventura começa agora" | — | (trilha + rugido suave) |

**Arte (prompt-base):** "paleoart infantil, cartum 3D, Tiranossauro simpático e expressivo, floresta do Cretáceo com samambaias e coníferas, luz quente de amanhecer, cores vibrantes, sem texto, sem pessoas, enquadramento 1:1, espaço limpo na parte inferior para legendas".
**Prompt da cena 1:** "T-Rex entrando em cena na floresta, plano médio, olhar curioso e amigável".
**Prompt da cena 4:** "T-Rex apontando para a câmera com expressão de incentivo, plano médio, fundo desfocado com silhuetas de dinossauros".
**Não usar:** imagens de filmes/franquias, dentes ou expressões assustadoras, sangue.

---

## Vídeo 2 — "A Missão do Austroposeidon" (dinossauro brasileiro)

**Objetivo:** apresentar o diferencial do produto (dinossauros do Brasil) e o tom de "missão de paleontólogo mirim".

| Tempo | Imagem / template | Legenda na tela | Fala (TTS) |
|---|---|---|---|
| 0–4 s | Cerrado ao entardecer; o Austroposeidon aparece ao longe e caminha devagar | `{{NOME}}`, você topa uma missão? | "Ei, `{{NOME}}`! Eu sou o Austroposeidon, o maior dinossauro do Brasil!" |
| 4–10 s | Plano médio do Austroposeidon; árvores pequenas para mostrar o tamanho; um mapa na mão? (sem humanos) | Eu vivi em São Paulo há 85 milhões de anos! | "Eu vivi em São Paulo há uns 85 milhões de anos. Sou grandão: quase 25 metros do focinho à cauda!" |
| 10–16 s | Travelling sobre pegadas fossilizadas na rocha → card de fóssil → silhuetas de outros dinos brasileiros | Encontre as pistas comigo! | "Aqui no Mundo Dinossauro, você vai encontrar minhas pistas, meus amigos do Sul e do Ceará, e muitos outros dinossauros brasileiros." |
| 16–22 s | Austroposeidon abaixa o pescoço e "olha" para a câmera; brilho de descoberta | Sua missão começa agora, `{{NOME}}`! | "Então vem, `{{NOME}}`! Sua missão de paleontólogo mirim começa agora!" |
| 22–25 s | Cartela final: logo + "Dinossauros do Brasil" | — | (trilha + som de passos pesados suaves) |

**Arte (prompt-base):** "paleoart infantil, cartum 3D, titanossauro gigante e gentil, cerrado brasileiro com árvores retorcidas, luz dourada de fim de tarde, cores quentes, sem texto, sem pessoas, enquadramento 1:1, espaço limpo na parte inferior para legendas".
**Prompt da cena 2:** "titanossauro de corpo inteiro, árvores pequenas para dar escala, expressão curiosa e amigável".
**Prompt da cena 3:** "pegadas de três dedos fossilizadas em uma laje de rocha, close, com folhas ao redor".
**Cuidado:** o Austroposeidon é conhecido por fósseis (vértebras), não por um esqueleto completo — a ilustração é uma reconstrução artística; constar no verso/rodapé "reconstrução artística".

---

## Especificação técnica do pipeline

```text
checkout pago
  → webhook (valida assinatura)
  → registro do pedido (status: paid)
  → sanitizar nome + pronúncia
  → fila de mídia:
        1. TTS do roteiro (voz pt-BR) → audio.mp3
        2. composição do vídeo (template + cenas + legenda com {{NOME}} + áudio) → video.mp4
        3. upload no storage (URL assinada)
  → status: delivered
  → e-mail "Seus vídeos estão prontos" + links
  → se falhar: 3 retries; se ainda falhar → status: manual + alerta; promessa de 24h
```

- **Bibliotecas sugeridas:** Remotion (React) ou ffmpeg + template de cenas; TTS ElevenLabs (voz pt-BR) ou similar; armazenamento em nuvem com URL assinada.
- **Custo estimado por vídeo (template):** TTS ~US$ 0,01–0,03 (350–450 caracteres) + render/armazenamento ~R$ 0,05 = **≈ R$ 0,10–0,30**.
- **Idempotência:** um pedido = um job por vídeo; não gerar duas vezes para o mesmo pedido.
- **Limite:** 2 vídeos por pedido; não há geração ilimitada.
- **Logs:** pedido, nome (apelido), status, duração, timestamps — sem dados sensíveis além do apelido.

## Checklist antes de publicar

- [ ] Roteiros revisados por adulto (tom, duração, clareza)
- [ ] Teste de TTS com 10 nomes variados e com campo de pronúncia
- [ ] Legendas com `{{NOME}}` em destaque e quebra automática para nomes longos
- [ ] Vídeos de teste assistidos por 2–3 crianças (atenção e reação)
- [ ] Watermark e logo corretos; sem links/preços
- [ ] Teste de falha (API fora do ar) e retry
- [ ] Custo real medido por vídeo no primeiro mês
