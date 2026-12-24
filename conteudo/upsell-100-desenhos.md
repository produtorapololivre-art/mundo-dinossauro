# Upsell — Pacote 100 Desenhos (R$ 9,90)

**Preço:** R$ 9,90 (compra única, upsell pós-compra) · **Adesão estimada:** 15%
**O que é:** 100 desenhos em linha para imprimir e colorir (PDF A4), **além dos 10** do produto base. **100% originais** — nenhum personagem de desenho animado, filme ou franquia.

## Como usar os prompts

- Cada linha da tabela traz um **prompt de geração em linha**. Aplique a ele o **sufixo padrão** abaixo para gerar a arte.
- **Sufixo padrão (adicionar a todos os prompts):** "Ilustração em linha para colorir, traço preto grosso e contínuo, áreas amplas para colorir, sem preenchimento, sem sombras, fundo branco, sem texto, A4 retrato, estilo cartum infantil para 5 a 8 anos, 100% original, sem personagens de franquias."
- **Prompt negativo sugerido:** "cor, sombreado, gradiente, textura realista, texto, moldura, personagens de desenhos animados, logotipos, violência, dentes assustadores".
- **Pipeline recomendado:** gerar → revisar (linhas fechadas, áreas grandes, simetria, patas/dedos coerentes) → converter para PNG 300 dpi (2480 × 3508 px) → montar o PDF com 100 páginas + capa + página de instruções.
- **Saída:** `produto/desenhos/prompts-100-desenhos.json` (gerado pelo script `produto/desenhos/extrair-prompts.ps1` a partir desta tabela) com `id`, `titulo`, `especie_cena`, `prompt` e `prompt_completo`.
- **Status:** lista de ideias/prompts v1 — as artes ainda precisam ser geradas e revisadas.

## Lista numerada (100 ideias)

### Bloco A — 25 espécies em ação (001–025)

| # | Título | Espécie / cena | Prompt de geração em linha |
|---|---|---|---|
| 001 | Estauricossauro em disparada | Estauricossauro (espécie 01) | Estauricossauro correndo entre samambaias, cauda levantada, expressão alegre, chão de terra e folhas |
| 002 | Saturnália no lanche | Saturnália (espécie 02) | Saturnália comendo folhas baixinhas, corpo pequeno e ágil, samambaias ao redor |
| 003 | Buriolestes farejando | Buriolestes (espécie 03) | Buriolestes cheirando uma pegada no chão, curioso, floresta de samambaias ao fundo |
| 004 | Unaysaurus no riacho | Unaysaurus (espécie 04) | Unaysaurus bebendo água em um riacho calmo, pedras e plantas ao redor |
| 005 | Amazonossauro na floresta | Amazonossauro (espécie 05) | Amazonossauro caminhando entre árvores gigantes, pescoço comprido, folhas grandes |
| 006 | Gondwanatitan entre copas | Gondwanatitan (espécie 06) | Gondwanatitan com o pescoço entre as copas das árvores, comendo folhas |
| 007 | Maxakalissauro e filhote | Maxakalissauro (espécie 07) | Maxakalissauro com um filhote ao lado, andando devagar, arbustos e colinas ao fundo |
| 008 | Picnemosauro vigiando o ninho | Picnemosauro (espécie 08) | Picnemosauro em pé vigiando um ninho com ovos, cerrado ao entardecer, árvores retorcidas |
| 009 | Irritator pescando | Irritator (espécie 09) | Irritator com o focinho comprido dentro da água, peixinhos pulando, lagoa com vitórias-régias |
| 010 | Ubirajara dançando | Ubirajara (espécie 10) | Ubirajara abrindo as penas dos braços em uma dança, crina nos ombros, folhas voando |
| 011 | Austroposeidon gigante | Austroposeidon (espécie 11) | Austroposeidon andando pelo cerrado, árvores pequenas para mostrar o tamanho, sol ao fundo |
| 012 | Tapuiassauro comendo | Tapuiassauro (espécie 12) | Tapuiassauro comendo folhas altas, pescoço levantado, floresta aberta |
| 013 | Trigonossauro em família | Trigonossauro (espécie 13) | Três Trigonossauros em família, um filhote no meio, colinas do Triângulo Mineiro ao fundo |
| 014 | Baurutitan no rio | Baurutitan (espécie 14) | Baurutitan atravessando um rio raso, água nas patas, samambaias na margem |
| 015 | Tiranossauro na rocha | Tiranossauro (espécie 15) | Tiranossauro de pé sobre uma rocha, rugindo de forma amigável, samambaias ao redor |
| 016 | Tricerátops e flores | Tricerátops (espécie 16) | Tricerátops pastando flores, escudo ósseo e três chifres em destaque |
| 017 | Velocirraptor veloz | Velocirraptor (espécie 17) | Velocirraptor correndo entre folhas, penas nos braços, expressão determinada e fofa |
| 018 | Estegossauro ao sol | Estegossauro (espécie 18) | Estegossauro com as placas das costas ao sol, sorrindo, árvores ao fundo |
| 019 | Braquiossauro na copa | Braquiossauro (espécie 19) | Braquiossauro comendo folhas na copa de uma árvore alta, pescoço longo |
| 020 | Diplodoco e a cauda | Diplodoco (espécie 20) | Diplodoco balançando a cauda em um vale com lago, corpo comprido em primeiro plano |
| 021 | Espinossauro pescador | Espinossauro (espécie 21) | Espinossauro com a vela nas costas pescando em um rio, peixe pulando, capim na margem |
| 022 | Anquilossauro blindado | Anquilossauro (espécie 22) | Anquilossauro com armadura e cauda em formato de martelo, arbustos ao redor |
| 023 | Parasaurolofo chamando | Parasaurolofo (espécie 23) | Parasaurolofo com a crista na cabeça chamando os amigos, floresta ao fundo |
| 024 | Alossauro no mirante | Alossauro (espécie 24) | Alossauro observando o vale do alto de uma rocha, vento nas folhas |
| 025 | Giganotossauro nas montanhas | Giganotossauro (espécie 25) | Giganotossauro caminhando com montanhas ao fundo, expressão curiosa |

### Bloco B — cenários pré-históricos (026–035)

| # | Título | Espécie / cena | Prompt de geração em linha |
|---|---|---|---|
| 026 | Ninho com ovos | Ninho | Ninho de gravetos com quatro ovos e samambaias ao redor, chão de terra |
| 027 | Ovo rachando | Filhote de dinossauro | Ovo de dinossauro rachando com um filhote fofo aparecendo pela casca |
| 028 | Pegadas na lama | Pegadas | Trilha de pegadas de três dedos na lama, samambaias e pedrinhas ao redor |
| 029 | Pequeno paleontólogo | Criança exploradora genérica | Criança exploradora genérica usando chapéu, ajoelhada com pincel e escova ao lado de um osso na terra |
| 030 | Vulcão ao longe | Paisagem | Vulcão distante soltando fumaça leve, silhueta de dinossauros ao longe, samambaias em primeiro plano |
| 031 | Chuva no Triássico | Paisagem | Chuva fina caindo sobre samambaias gigantes, poças no chão, céu com nuvens |
| 032 | Lagoa calma | Paisagem | Lagoa calma com peixinhos e libélulas, vitórias-régias, pedras na margem |
| 033 | Floresta de coníferas | Paisagem | Floresta de coníferas altas e samambaias, troncos grossos, feixes de luz |
| 034 | Cerrado ao pôr do sol | Paisagem | Cerrado com árvores retorcidas e arbustos, sol redondo no horizonte |
| 035 | Céu noturno | Paisagem | Céu noturno cheio de estrelas, lua crescente e pterossauros voando ao longe |

### Bloco C — dinossauros fofos e brincadeiras (036–050)

| # | Título | Espécie / cena | Prompt de geração em linha |
|---|---|---|---|
| 036 | Dino dormindo | Cena fofa | Dinossauro fofo dormindo abraçado a um ovo, capim e flores ao redor |
| 037 | Banho de lama | Cena fofa | Dinossauro fofo tomando banho de lama, bolhas e respingos |
| 038 | Chapéu de explorador | Cena fofa | Dinossauro fofo usando chapéu de explorador e mochila pequena |
| 039 | Balão | Cena fofa | Dinossauro fofo segurando um balão, nuvens ao fundo |
| 040 | Lendo um livro | Cena fofa | Dinossauro fofo deitado lendo um livro ilustrado, samambaias ao redor |
| 041 | Desenhando no chão | Cena fofa | Dinossauro fofo desenhando com giz no chão de pedra, flores ao redor |
| 042 | Fruta gigante | Cena fofa | Dinossauro fofo comendo uma fruta gigante, sementes e folhas no chão |
| 043 | Flor na boca | Cena fofa | Dinossauro fofo com uma flor na boca, borboletas ao redor |
| 044 | Guarda-chuva | Cena fofa | Dinossauro fofo com guarda-chuva na chuva, poças e nuvens |
| 045 | Óculos de sol | Cena fofa | Dinossauro fofo com óculos de sol, praia de areia e coqueiros |
| 046 | Bolo de aniversário | Cena fofa | Dinossauro fofo com um bolo de aniversário e velinhas, guirlanda de folhas |
| 047 | Coroa de rei | Cena fofa | Dinossauro fofo com coroa de rei, capa curta, trono de pedra |
| 048 | Escovando os dentes | Cena fofa | Dinossauro fofo escovando os dentes, escova e pasta, espuma |
| 049 | Pulando corda | Cena fofa | Dinossauro fofo pulando corda, expressão alegre, flores ao redor |
| 050 | Esconde-esconde | Cena fofa | Dinossauro fofo espiando atrás de uma árvore, folhas cobrindo parte do corpo |

### Bloco D — o Tuca e o mini-game (051–065)

> Tuca: filhote de Estauricossauro laranja, barriga creme, crista de três penas amarelas, olhos grandes.

| # | Título | Espécie / cena | Prompt de geração em linha |
|---|---|---|---|
| 051 | Tuca acenando | Tuca | Tuca, filhote de Estauricossauro laranja com barriga creme e crista de três penas, acenando com a pata, sorrindo, samambaias ao fundo |
| 052 | Tuca em disparada | Tuca | Tuca correndo com a crista de penas ao vento, poeirinha atrás, expressão alegre |
| 053 | Tuca pulando | Tuca | Tuca pulando de um tronco, patas dobradas, expressão de alegria |
| 054 | Tuca e a pegada de luz | Tuca | Tuca segurando uma pegada de luz dourada com as duas patas, brilho suave ao redor |
| 055 | Tuca e o ninho | Tuca | Tuca ao lado de um ninho com um ovo brilhante, samambaias e luz suave |
| 056 | Tuca e Pedrita | Tuca e Pedrita | Tuca ao lado de Pedrita, uma pedrinha redonda e fofa com estrelinhas de tontura ao redor |
| 057 | Tuca e Pulguinha | Tuca e Pulguinha | Tuca e Pulguinha, um grilo verde fofo com antenas, pulando juntos |
| 058 | Tuca e Morceguinho | Tuca e Morceguinho | Tuca e Morceguinho, um morcego roxo fofo, voando entre nuvens |
| 059 | Tuca no tronco flutuante | Tuca | Tuca em cima de um tronco flutuante em uma lagoa calma, peixinhos ao redor |
| 060 | Tuca na Floresta das Penas | Tuca | Tuca entre árvores altas com penas coloridas voando, samambaias no chão |
| 061 | Tuca no Cerrado | Tuca | Tuca no Cerrado ao pôr do sol, com árvores retorcidas e arbustos |
| 062 | Tuca e Seu Raiz | Tuca e Seu Raiz | Tuca ao lado de Seu Raiz, um guardião dinossauro verde e sorridente, samambaias ao redor |
| 063 | Tuca e Dona Onda | Tuca e Dona Onda | Tuca ao lado de Dona Onda, uma guardiã dinossauro azul e sorridente, lagoa ao fundo |
| 064 | Tuca e Dona Cerra | Tuca e Dona Cerra | Tuca ao lado de Dona Cerra, uma guardiã dinossauro laranja e sorridente, cerrado ao fundo |
| 065 | Tuca e Grande Aurora | Tuca e Grande Aurora | Tuca comemorando com estrelas ao lado do Grande Aurora, um guardião dourado e sorridente |

### Bloco E — cenários, fósseis e ferramentas (066–080)

| # | Título | Espécie / cena | Prompt de geração em linha |
|---|---|---|---|
| 066 | Museu | Fóssil | Esqueleto de titanossauro montado em um museu, pedestal e placa sem texto |
| 067 | Dente fossilizado | Fóssil | Dente fossilizado em close, textura de pedra e rachaduras |
| 068 | Pegadas fossilizadas | Fóssil | Pegadas fossilizadas em uma laje de rocha, close |
| 069 | Ferramentas | Ferramentas | Ferramentas de paleontólogo: pincel, escova, picareta pequena e lupa, sobre uma lona |
| 070 | Mapa do tesouro | Ferramentas | Mapa do tesouro com trilha de pegadas, montanhas e rio, sem texto |
| 071 | Bússola e caderno | Ferramentas | Bússola e caderno de campo abertos, lápis ao lado |
| 072 | Mochila de explorador | Ferramentas | Mochila de explorador aberta com lanterna e cantil sobre uma pedra |
| 073 | Acampamento | Ferramentas | Barraca de acampamento com lanterna pendurada, estrelas ao fundo |
| 074 | Lanterna e fóssil | Fóssil | Lanterna iluminando um fóssil em uma parede de rocha |
| 075 | Crânio de tiranossauro | Fóssil | Crânio de tiranossauro em exposição no museu, pedestal |
| 076 | Costelas na rocha | Fóssil | Costelas gigantes saindo da rocha, escova e pincel ao lado |
| 077 | Fóssil de folha | Fóssil | Bloco de rocha com fóssil de folha, rachaduras e camadas |
| 078 | Ovo fossilizado | Fóssil | Ovo fossilizado em um bloco de rocha, textura de pedra |
| 079 | Balde e pá | Escavação | Balde e pá de areia na escavação, pegadas ao redor |
| 080 | Trilha até o ninho | Escavação | Trilha de pegadas levando até um ninho no horizonte, samambaias |

### Bloco F — mandalas, padrões e letras (081–090)

| # | Título | Espécie / cena | Prompt de geração em linha |
|---|---|---|---|
| 081 | Mandala de pegadas | Padrão | Mandala circular feita de pegadas de três dedos e folhas |
| 082 | Mandala de ovos | Padrão | Mandala circular de ovos, samambaias e flores |
| 083 | Padrão de dinos | Padrão | Padrão repetido de dinossauros fofos em linhas, para papel de parede de colorir |
| 084 | Letras D-I-N-O | Letras | Letras D-I-N-O em blocos decorados com pegadas e samambaias |
| 085 | Letras B-R-A-S-I-L | Letras | Letras B-R-A-S-I-L decoradas com dinossauros brasileiros e folhas |
| 086 | Moldura de foto | Moldura | Moldura de foto retangular com dinossauros fofos nos cantos, sem texto |
| 087 | Escamas zendoodle | Padrão | Padrão de escamas de dinossauro em zendoodle, formas arredondadas |
| 088 | Samambaias | Padrão | Padrão de samambaias e folhas tropicais, contornos limpos |
| 089 | Coroa de colorir | Recortável | Coroa de colorir com dinossauros e pegadas, para recortar |
| 090 | Marcador de página | Recortável | Marcador de página com dinossauro fofo e pegadas, para recortar |

### Bloco G — festa e comemoração (091–100)

| # | Título | Espécie / cena | Prompt de geração em linha |
|---|---|---|---|
| 091 | Bolo com dinossauros | Festa | Bolo de aniversário decorado com dinossauros fofos e velinhas |
| 092 | Bexigas e confetes | Festa | Bexigas e confetes com pegadas e dinossauros, caindo |
| 093 | Dinos de chapéu de festa | Festa | Dinossauros fofos usando chapéus de festa, confetes ao redor |
| 094 | Cartão com balão | Festa | Cartão com dinossauro fofo segurando um balão, sem texto |
| 095 | Docinhos | Festa | Dinossauro fofo comendo docinhos coloridos em uma mesa |
| 096 | Dino dançando | Festa | Dinossauro fofo dançando com notas musicais ao redor |
| 097 | Bolo e velas | Festa | Dinossauro fofo com bolo e velas, expressão de surpresa |
| 098 | Foto de família | Festa | Família de dinossauros fofos posando para uma foto, moldura |
| 099 | Piquenique no vale | Festa | Piquenique no vale: toalha, cesta de frutas, dinossauros fofos |
| 100 | Festa no vale | Festa | Festa no vale: lanternas, fogos de artifício, dinossauros comemorando |

## Notas de produção

- **Originalidade:** nenhum personagem, cenário ou elemento de desenhos animados, filmes ou franquias; os personagens do Bloco D são os mesmos do mini-game (Tuca, Pedrita, Pulguinha, Morceguinho, Seu Raiz, Dona Onda, Dona Cerra, Grande Aurora).
- **Coerência com o produto base:** as 15 primeiras artes do Bloco D podem ser usadas como material de divulgação e como bônus do Pacote Festa; os desenhos 001–025 conversam com a enciclopédia.
- **Numeração:** manter o número no canto de cada página (ex.: `#047`) para controle de produção.
- **Revisão:** conferir linha fechada, áreas amplas (para crianças de 5–8 anos), sem detalhes minúsculos, sem texto dentro da arte.
- **Entrega:** PDF único A4 (100 páginas) + arquivos PNG individuais (opcional) + capa.
- **Status:** prompts prontos; as 100 artes precisam ser geradas, revisadas e montadas em PDF.
