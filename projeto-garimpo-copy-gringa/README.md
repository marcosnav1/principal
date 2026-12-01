# Projeto Claude — Garimpo de Copy Gringa (TikTok Shop)

Base de instruções para um **Projeto no Claude** que garimpa vídeos que vendem no TikTok Shop de fora do Brasil, desmonta a estrutura e a isca de comentário, e entrega roteiros adaptados para o Brasil, com pessoa real ou com IA.

## Como montar o projeto no Claude

1. Em claude.ai, vá em **Projetos → Criar projeto**. Nome: *Garimpo de Copy Gringa*.
2. Abra **Instruções do projeto** e cole o conteúdo de `INSTRUCOES-DO-PROJETO.md`.
3. Em **Conhecimento do projeto**, suba os 6 arquivos da pasta `conhecimento/`.
4. Pronto. Em cada conversa, cole a transcrição do vídeo gringo, os comentários top e as métricas. Se não disser nada, o Claude roda o `/pacote` completo.

## Estrutura

```
INSTRUCOES-DO-PROJETO.md          → system prompt (papel, modos, regras)
conhecimento/
  01-metodo-garimpagem.md          → pipeline em 8 etapas + Nota de Garimpo
  02-biblioteca-bait-de-comentario.md → 8 tipos de isca, com exemplos e regras
  03-decupagem-e-transcriacao.md   → blocos do vídeo, tipos de gancho, tradução → transcriação
  04-producao-com-ia.md            → como levar o roteiro para vídeo de IA
  05-templates-de-saida.md         → formato de cada entrega
  06-limites-e-politicas.md        → onde está a linha (isca, IA, alegações)
```

## Fluxo diário sugerido

1. Abrir The Daily Virals / Kalodata / FastMoss → escolher 3–5 vídeos que **venderam**.
2. Para cada um: transcrever, copiar os top 10–20 comentários com curtidas e anotar métricas.
3. Colar no projeto → `/avaliar`. Os que tiverem nota ≥ 60 → `/pacote`.
4. Gravar ou gerar com IA → postar → registrar no Banco de Garimpo.
5. Viralizou e não vendeu → reforçar prova. Não viralizou → trocar a isca e repostar.

## Exemplo de mensagem para o projeto

```
/pacote
Produto que vou vender: calibrador portátil de pneu, R$ 129,90 no TikTok Shop BR.

TRANSCRIÇÃO (EN):
[cole aqui]

CENA (o que aparece):
0-2s homem no carro mostrando pneu baixo...

TOP COMENTÁRIOS:
1. "since when do yachts have tires 😭" — 48k curtidas
2. "where can I buy this" — 12k
...

MÉTRICAS: 6,2M views, 410k curtidas, 9k comentários, ~3.000 vendidos, postado há 18 dias.
```
