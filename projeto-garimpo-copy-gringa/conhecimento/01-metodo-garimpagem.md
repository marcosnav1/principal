# 01 — Método de Garimpagem de Copy Gringa

## A lógica

O TikTok Shop dos EUA abriu em 2023 e é o mercado mais maduro da plataforma. Milhares de afiliados testam ganchos, roteiros e iscas todo dia. O que sobrevive lá é **copy validada por dados**: views + vendas reais. O Brasil está meses atrás nesse ciclo.

Então:
- **Copiar brasileiro** = disputar com quem já está fazendo; o público já viu.
- **Copiar gringo** = trazer uma estrutura testada para um público que nunca viu.

O método da transcrição tem **dois passos**:
1. **Copiar a estrutura idêntica** do vídeo gringo que viralizou E vendeu.
2. **Copiar a isca de comentário** (o "rage bait"), descoberta pelos comentários mais curtidos do vídeo original.

E um passo extra, para vender:
3. **Provar que o produto funciona**, com demonstração em uso e transformação visível.

Abaixo, o pipeline completo, aprofundado.

---

## Etapa 1 — Achar o vídeo certo (garimpo)

### Onde garimpar

| Fonte | Para quê | Observação |
|---|---|---|
| **The Daily Virals** | Lista diária de vídeos de TikTok Shop viralizando, com ferramenta de **transcrição** embutida | É a ferramenta citada no vídeo: abre o vídeo, copia o link, cola em *Ferramentas → Transcrever*, copia o script |
| **Kalodata / FastMoss / EchoTik** | Ranking de vídeos e produtos por **GMV (vendas)**, não só views | Melhor filtro: "vídeos com mais vendas nos últimos 7/30 dias" na categoria do seu produto |
| **TikTok Creative Center** (Top Ads / Trends) | Anúncios com melhor desempenho por país e categoria | Bom para ganchos e estrutura de anúncio |
| **Busca nativa do TikTok** com VPN/região EUA | `#tiktokmademebuyit`, `#tiktokshopfinds`, `#tiktokshopblackfriday`, nome do produto em inglês | Ordene por mais curtidos; olhe a aba Loja |
| **Perfis de afiliados grandes dos EUA** | Criadores que viralizam em série | Siga 10–20 e acompanhe o que postam toda semana |

### Filtros de seleção (o vídeo só entra se passar)

1. **Vendeu, não só viralizou.** Prioridade para vídeos com vendas/GMV visível. Vídeo com 5M de views e quase nenhuma venda ensina a viralizar, não a vender.
2. **Recente.** Ideal: postado nos últimos 30 a 60 dias. Estrutura que funcionou em 2024 pode estar saturada lá, mas ainda ser nova aqui; registre a data.
3. **Produto existe ou pode existir no Brasil.** Está no TikTok Shop BR, Shopee, Mercado Livre ou com fornecedor nacional? Pode ser vendido aqui (Anvisa, Inmetro, categorias restritas)?
4. **Estrutura replicável.** Dá para regravar com seus recursos (pessoa, cenário, produto, IA)? Vídeos que dependem de carisma único ou de cenário impossível perdem nota.
5. **Não está saturado no Brasil.** Busque o produto no TikTok BR. Se já há dezenas de vídeos com o mesmo roteiro, o "água limpa" acabou.
6. **Engajamento proporcional.** Comentários/views alto indica que há uma isca funcionando. Compartilhamentos altos indicam gancho forte.

### Nota de Garimpo (0–100)

| Critério | Peso | Como pontuar |
|---|---|---|
| Prova de venda (GMV/vendas/itens vendidos) | 25 | 0 = sem dado de venda; 25 = vendas altas comprovadas |
| Força do gancho (retenção dos 3s iniciais) | 15 | Avaliar pelo tipo e clareza do gancho |
| Presença de isca de comentário clara | 15 | Comentário top com muitas curtidas ligado a um elemento do vídeo |
| Prova visual do produto | 15 | Demonstração, antes/depois, teste ao vivo |
| Replicabilidade (pessoa real ou IA) | 10 | Fácil de regravar = 10 |
| Disponibilidade e margem no Brasil | 10 | Produto acessível, com comissão/margem |
| Novidade no Brasil (não saturado) | 10 | Ninguém fez aqui = 10 |

- **80–100**: adaptar já, prioridade máxima.
- **60–79**: adaptar com ajustes (reforçar prova, trocar isca, etc.).
- **40–59**: guardar no banco de ideias; usar partes (gancho, isca).
- **< 40**: descartar.

---

## Etapa 2 — Extrair o material bruto

Para cada vídeo escolhido, colete:

1. **Transcrição** (The Daily Virals → Transcrever, ou outra ferramenta).
2. **Decupagem visual**: assista no mudo e anote, a cada corte, o que aparece na tela (cena, ação, texto na tela, enquadramento, objetos de fundo). Muita isca está **no visual, não na fala**.
3. **Top 10–20 comentários por curtida**, com o número de curtidas de cada.
4. **Métricas**: views, curtidas, comentários, compartilhamentos, salvamentos, vendas, data.
5. **Link do produto** e preço praticado lá fora.

Cole tudo isso no projeto. Quanto mais completo, melhor a adaptação.

---

## Etapa 3 — Traduzir para entender

Primeiro, tradução **lado a lado** (frase em inglês, tradução literal embaixo). O objetivo aqui é só entender exatamente o que foi dito e em que ordem. Não é o roteiro final.

Prompt base (já embutido no modo `/traduzir`):
> Traduza a transcrição abaixo frase por frase. Para cada frase, mostre o original em inglês e, logo abaixo, a tradução literal em português. Não resuma, não corrija, não omita nada. Marque gírias e expressões idiomáticas com [GÍRIA: significado].

---

## Etapa 4 — Decupar (desmontar a estrutura)

Classifique cada trecho do vídeo em um dos blocos (detalhes em `03-decupagem-e-transcriacao.md`):

`GANCHO → CONTEXTO/DOR → PRODUTO → PROVA → MECANISMO/DIFERENCIAL → OFERTA → CTA → LOOP`

E marque onde está a **isca de comentário**.

---

## Etapa 5 — Minerar os comentários (o mapa do tesouro)

Regra do método: **o comentário com mais curtidas normalmente aponta a isca que impulsionou o vídeo.**

Para cada comentário top, classifique:

| Tipo de comentário | O que revela | O que fazer |
|---|---|---|
| **Correção** ("é USB, não UBS", "iate não tem pneu") | Isca de erro proposital funcionou | Replicar o mesmo tipo de erro, adaptado |
| **"Alguém mais viu…?"** | Elemento de fundo / easter egg funcionou | Replicar um elemento de fundo equivalente |
| **Confusão / bug lógico** ("como assim não são três?") | Paradoxo verbal funcionou | Replicar a construção da frase |
| **Piada / meme** ("enche pneu de trem também?") | O público entrou na brincadeira | Manter o elemento que abriu espaço para a piada |
| **Pergunta de compra** ("onde compra?", "serve no carro X?") | Intenção de compra | Responder no vídeo seguinte / fixar comentário |
| **Objeção** ("isso quebra fácil", "é caro") | Barreira de venda | Virar fala de prova no roteiro adaptado |
| **Depoimento** ("comprei e é bom mesmo") | Prova social | Usar como texto na tela em variações |

Além da isca, os comentários entregam **linguagem do cliente**, as palavras exatas que o público usa. Isso vira gancho e texto na tela.

---

## Etapa 6 — Transcriar (adaptar para o Brasil)

Reescrever em português **mantendo**:
- a ordem dos blocos;
- a duração de cada bloco;
- o mecanismo do gancho;
- o tipo de prova;
- a isca (ou uma equivalente brasileira).

E **trocando**:
- palavras por expressões naturais do Brasil;
- referências culturais;
- preços para R$ e a lógica de oferta local (frete grátis, cupom, parcelamento);
- palavrão, que sai.

Detalhes e exemplos em `03-decupagem-e-transcriacao.md`.

---

## Etapa 7 — Produzir

- **Pessoa real**: gravar falas e movimentos iguais ao original (mesmos cortes, mesmos gestos, mesmo enquadramento).
- **IA**: seguir `04-producao-com-ia.md`.

Dicas de gravação do método:
- **Mostre o produto funcionando.** Não diga que funciona; prove. Use contraste: sem o produto (problema) e com o produto (solução). Exemplo do microfone: barulho ambiente sem microfone, voz limpa com microfone.
- **Iluminação atrás do celular**, apontada para o que você mostra, nunca de frente para a lente nem por trás do objeto.

---

## Etapa 8 — Publicar, medir e realimentar

- Poste e acompanhe: retenção dos 3s, % que assiste até o fim, comentários/views, cliques no carrinho, vendas.
- **Se a execução está boa e não viralizou**, o problema costuma ser a isca: teste outra variação de isca com o mesmo roteiro.
- **Se viralizou e não vendeu**, o problema é prova/oferta: reforce a demonstração e o CTA.
- Registre tudo no **Banco de Garimpo** (template em `05-templates-de-saida.md`) para saber quais estruturas e iscas funcionam no seu nicho.

### Cadência sugerida
- 3 a 5 vídeos gringos garimpados por dia.
- 1 a 3 adaptações publicadas por dia.
- Toda estrutura que funcionar → gerar 3 variações (gancho, isca, cenário) e postar nos dias seguintes.
- O método do vídeo: 14 vídeos em 22 dias até o primeiro viral que vendeu mais de R$ 1.000/dia. **Volume e consistência fazem parte do método.**
