# 04 — Produção com IA (levar o roteiro garimpado para vídeo de IA)

O método original é com pessoa real gravando igual ao gringo. Aqui está como aplicar o mesmo método quando o vídeo é feito (total ou parcialmente) com IA.

## Princípio: IA no envelope, produto real na prova

O comprador do TikTok Shop compra porque **viu o produto funcionar**. Se a demonstração é gerada por IA, você corre dois riscos:
1. **Enganar o comprador**: a IA "mostra" o produto fazendo algo que ele não faz → devolução, avaliação ruim, violação de política.
2. **Perder confiança**: público percebe que é IA e não acredita na prova.

Então:
| Parte do vídeo | IA? |
|---|---|
| Gancho visual / cena de contexto / b-roll de dor | ✅ Pode ser IA |
| Narração (voz) | ✅ Pode ser IA (voz clonada sua ou voz sintética) |
| Avatar/apresentador | ✅ Pode ser IA, com rótulo |
| Texto na tela, legendas, cortes | ✅ IA/edição |
| **Prova do produto funcionando** | ⚠️ **Preferir filmagem real do produto** (sua, do fornecedor com autorização, ou do próprio anúncio da loja) |
| Elemento de isca de fundo | ✅ Fácil de inserir com IA (objeto curioso no cenário) |

## Fluxo de produção

1. **Roteiro transcriado** (saída do modo `/adaptar`).
2. **Shot list**: quebrar cada bloco em cenas de 1,5 a 3s (o TikTok de venda tem corte rápido).
3. **Para cada cena, definir:**
   - Tipo: IA (imagem→vídeo), filmagem real, tela/print, avatar falando
   - Prompt visual (se IA)
   - Fala/narração
   - Texto na tela
   - Duração
4. **Voz**: gerar a narração inteira de uma vez (mais natural) e cortar depois. Tom conversado, não de locutor.
5. **Montagem**: vertical 9:16, legenda grande e queimada, cortes no ritmo da fala, música baixa ou som trend.
6. **Rótulo de IA**: ative o rótulo de "conteúdo gerado por IA" do TikTok quando houver pessoa ou cena realista gerada por IA.

## Como replicar o original quando ele tem pessoa real

O gringo gravou com uma pessoa. Você vai fazer com IA. Mantenha:
- **O mesmo enquadramento** (selfie, POV, mão + produto, carro)
- **Os mesmos gestos-chave** descritos no prompt ("pessoa puxa a manga da camiseta mostrando o ajuste no braço")
- **O mesmo número de cortes**
- **O mesmo ponto onde a isca aparece**

## Template de prompt de cena (para geradores de imagem/vídeo)

```
Vídeo vertical 9:16, estilo UGC gravado no celular, iluminação natural [interna/externa],
[descrição da pessoa: idade, estilo, roupa brasileira comum],
[ação exata da cena, em 1 frase],
[cenário brasileiro realista: cozinha de apartamento, carro popular, quarto],
câmera na mão com leve tremor, sem texto na imagem, [duração]s.
Elemento de fundo (isca): [objeto curioso, fora de foco, parcialmente visível].
```

## Isca com IA: cuidados
- Elemento de fundo deve aparecer **parcial e fora de foco**, por 0,5 a 1s.
- Não gere pessoas reais (políticos, celebridades) — ver `06-limites-e-politicas.md`.
- Erros de vocabulário (Tipo 2) funcionam perfeitamente na narração por IA: escreva a palavra "errada" no roteiro da voz.

## Checklist de IA antes de postar
- [ ] A prova do produto mostra o produto real fazendo o que ele realmente faz
- [ ] Nenhuma cena de IA exagera o resultado (tamanho, potência, efeito)
- [ ] Rótulo de IA ativado quando aplicável
- [ ] Nenhum rosto ou voz de pessoa real sem autorização
- [ ] Legenda revisada (IA erra nome de produto; só deixe o erro se ele for a isca)
