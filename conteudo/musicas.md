# 3 músicas preset personalizadas (v1)

**Objetivo:** uma música curta (25–40 s) em que o **nome da criança** (`{{NOME}}`) e o **nome do pai/responsável** (`{{NOME_PAI}}`) aparecem na letra.
**Quantidade:** 1 música por compra (a criança escolhe entre as 3 na hora de personalizar; ou o sistema usa a padrão "Aventura").
**Idioma:** português do Brasil · **Voz:** TTS infantil/aventura (pt-BR) ou geração por API de música por IA.
**Direitos:** usar apenas melodia/vozes originais ou APIs com licença comercial (Suno pago, Google Lyria, ElevenLabs); **não usar a melodia de "Parabéns pra Você"**.

## Formato de produção recomendado (2 opções)

| Opção | Como funciona | Custo/venda | Quando usar |
|---|---|---|---|
| **A — Preset + TTS nos espaços** | Melodia pré-gravada (instrumental + refrão cantado) com 3 "espaços" marcados; o nome entra por TTS alinhado ao tempo | R$ 0,05–0,20 | MVP (barato, rápido, determinístico) |
| **B — API de música por IA** | Enviar a letra já com os nomes preenchidos e gerar a faixa completa | R$ 0,25–0,60 | Se a qualidade da opção A não convencer |

**Recomendação:** implementar **A** no MVP; testar **B** com 5 nomes e comparar a percepção com pais. Em ambas, gravar também uma **versão só instrumental** para o caso de o nome do pai não ser informado (usar "papai" cantado ou TTS).

## Regras de inserção dos nomes

- `{{NOME}}`: 2–20 letras, sem caracteres especiais; aparece **2 vezes** (refrão) — se o nome for longo, o sistema reduz a fonte/legenda mas mantém o áudio.
- `{{NOME_PAI}}`: opcional; se vazio, usar "papai". Aparece **1 vez** (ponte).
- Campo opcional "como se pronuncia" (ex.: "Ma-ri-a", "Téo") para o TTS; sem o campo, usar o nome como escrito.
- Evitar adjetivos flexionados por gênero; letras escritas de forma neutra.
- Filtro de palavras e limite de 20 caracteres antes de qualquer chamada de API.
- Testar com 10 nomes variados (curtos, compostos, com "h", "y", "ll", apelidos) antes de publicar.

---

## Música 1 — "Aventura no Mundo Dinossauro" (padrão)

- **Estilo:** pop-rock infantil aventureiro · **BPM:** ~120 · **Duração:** 36–40 s · **Voz:** animada, infantil
- **Estrutura:** Intro 4 s · Verso 1 8 s · Refrão 10 s · Ponte com nome do pai 6 s · Refrão final 8 s · Assinatura 2 s

**Letra (com slots):**

> **[Intro — instrumental, 4 s]**
>
> **[Verso 1]**
> Um barulho no quintal, um rugido de montão
> Era o T-Rex chamando: "vem viver essa missão!"
> Tem pegada, tem mistério, tem vulcão pra explorar
> `{{NOME}}` já pegou o mapa e começou a caminhar!
>
> **[Refrão]**
> Vem, `{{NOME}}`, vem explorar
> Um mundo inteiro pra sonhar
> Com `{{NOME_PAI}}` do meu lado
> Eu não tenho medo, não!
>
> **[Ponte]**
> Do Sul até o Ceará, dinossauro brasileiro
> Cada passo é uma pista, cada história é um mundo inteiro!
>
> **[Refrão final — repete]**
> Vem, `{{NOME}}`, vem explorar
> Um mundo inteiro pra sonhar
> Com `{{NOME_PAI}}` do meu lado
> Eu não tenho medo, não!
>
> **[Assinatura]** "Mundo Dinossauro!"

**Slots de TTS/IA:** `{{NOME}}` (2× no refrão), `{{NOME_PAI}}` (1× na ponte). Ajustar a métrica da linha "`{{NOME}}` já pegou o mapa…" conforme a pronúncia.

---

## Música 2 — "O Ninar do Ninho"

- **Estilo:** acústico, canção de ninar · **BPM:** ~70 · **Duração:** 35–40 s · **Voz:** suave, carinhosa
- **Estrutura:** Intro 4 s · Verso 8 s · Refrão 12 s · Ponte 6 s · Refrão final 8 s

**Letra (com slots):**

> **[Intro — instrumental, 4 s]**
>
> **[Verso]**
> A noite caiu no vale, a lua já brilhou
> Um pequeno dinossauro no ninho se aninhou
> E entre estrelas e samambaias, bem devagarinho
> Dorme tranquilo o `{{NOME}}`, sonhando baixinho
>
> **[Refrão]**
> Dorme, dorme, `{{NOME}}`, sonha com o que quiser
> `{{NOME_PAI}}` está bem do lado, pode descansar
> Amanhã tem aventura, tem pegada pra seguir
> Fecha os olhos, pequeno explorador, deixa a noite te embalar
>
> **[Ponte]**
> Lá no céu, o Cruzeiro do Sul brilha pra valer
> E o Estauricossauro também foi dormir
>
> **[Refrão final — repete]**
> Dorme, dorme, `{{NOME}}`, sonha com o que quiser
> `{{NOME_PAI}}` está bem do lado, pode descansar
> Amanhã tem aventura, tem pegada pra seguir
> Fecha os olhos, pequeno explorador, deixa a noite te embalar
>
> **[Assinatura]** "Boa noite, `{{NOME}}`. Até amanhã!"

**Slots:** `{{NOME}}` (3×), `{{NOME_PAI}}` (2× — repetido no refrão final).

---

## Música 3 — "Parabéns, Explorador!"

- **Estilo:** festa infantil, pop animado · **BPM:** ~120 · **Duração:** 26–30 s · **Voz:** animada, com coro infantil
- **Uso:** indicada para aniversário (o pai escolhe "música de aniversário" na personalização)
- **Estrutura:** Intro 3 s · Verso 8 s · Refrão 10 s · Ponte 4 s · Refrão final 6 s

**Letra (com slots):**

> **[Intro — instrumental, 3 s]**
>
> **[Verso]**
> Hoje é dia de festa, de alegria e de gargalhada
> O `{{NOME}}` é o centro dessa aventura danada
> Tem bolo, tem confete, tem dinossauro a comemorar
> E o `{{NOME_PAI}}` tá aqui pra ver a festa começar!
>
> **[Refrão]**
> Parabéns, parabéns, `{{NOME}}`! Que dia especial!
> Que a aventura nunca pare, que você seja feliz demais!
> Parabéns, parabéns, pequeno explorador!
> Hoje o mundo dos dinossauros te chama de campeão!
>
> **[Ponte]**
> Que venham mais descobertas, mais pegadas pra seguir
>
> **[Refrão final — repete]**
> Parabéns, parabéns, `{{NOME}}`! Que dia especial!
> Que a aventura nunca pare, que você seja feliz demais!
> Parabéns, parabéns, pequeno explorador!
> Hoje o mundo dos dinossauros te chama de campeão!
>
> **[Assinatura]** "Feliz aniversário, `{{NOME}}`!"

**Slots:** `{{NOME}}` (3×), `{{NOME_PAI}}` (1×).

---

## Checklist de produção das músicas

- [ ] Melodias originais gravadas (ou geradas por API com licença comercial confirmada)
- [ ] 2–3 timbres de voz TTS testados em pt-BR; escolher o mais natural com nomes próprios
- [ ] Slots de nome com duração fixa e "respiro" para o nome caber sem atropelar a melodia
- [ ] Teste de pronúncia com 10 nomes (curtos, compostos, incomuns, apelidos)
- [ ] Filtro de nomes (tamanho, caracteres, palavras inadequadas)
- [ ] Versão instrumental/fallback quando `{{NOME_PAI}}` estiver vazio
- [ ] Arquivo final: MP3 128–192 kbps, 40–60 s de duração máxima, com fade-out
- [ ] Entrega: player na plataforma + download "Minha música" (MP3) + legenda com a letra
- [ ] Guardar log de geração (nome, música, status, duração) para suporte
