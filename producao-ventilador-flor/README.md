# Produção VF-01 — Ventilador de Teto Flor

O kit original (roteiro, prompts, fotos) está em `00_ROTEIRO_E_PROMPTS.md`. Esta pasta transforma ele em produção automática com o **gflow-cli** (Google Flow).

## Estrutura

| Pasta/arquivo | Conteúdo |
|---|---|
| `00_referencias_limpas/` | Limpeza manual: recortes das influencers e dos produtos, sem os elementos da tela do TikTok (selo "R", coração, avatar de outra pessoa, garrafa) e sem os textos de anúncio |
| `01_overlays/` | Textos da edição em 1080×1920 transparente: hook, inset "ROSCA E27 = BOCAL DA LÂMPADA", benefício, CTA (acima dos 20% de baixo) |
| `produzir.ps1` | Roda tudo no Flow: **1** recria as influencers e os produtos limpos → **2** primeiros frames (Nano Banana Pro) → **3** clipes de 8 s com fala nativa → **4** montagem |
| `finalizar.py` | Montagem: corta o silêncio inicial, junta 1→2→3, aplica os overlays nos tempos do roteiro, queima as legendas, limita a 24 s |
| `gerar_overlays.py` | Regenera os overlays (opcional; usa a fonte Inter ExtraBold) |

Saídas: `02_flow_limpas/`, `02_frames/`, `03_clipes/`, `04_final/ventilador-flor_VF-01.mp4` (+ `.srt`). As variações ficam em `_variacoes/`.

## Como rodar (no PC, PowerShell, nesta pasta)

```powershell
gflow auth status          # se não estiver logado: gflow auth login --browser chrome
.\produzir.ps1             # pausa ao fim de cada etapa para você conferir
```

- Retomar de uma etapa: `.\produzir.ps1 -Etapa 3`. Arquivos que já existem são pulados. Para refazer um, apague o arquivo.
- Escolher outra variação: copie o arquivo de `_variacoes\<nome>\` por cima de `02_flow_limpas\<nome>.png` ou de `02_frames\<nome>.png`.
- Modelo de vídeo: o padrão é `omni-flash` (Omni 1.1 Flash, 8 s, 720p, ~12 créditos por clipe). Use outro (`-ModeloVideo omni-1.2-flash`, ~24 créditos) só se a direção do projeto pedir expressamente.
- Fala curta do clipe 3, se o modelo cortar: "Menos de cinquenta reais e frete grátis. Toca no carrinho e garante o seu."

## Conferências (seção 8 do roteiro)

- [ ] Ventilador com 6 pás de pétala e cúpula de luz em todos os clipes
- [ ] Sem efeito de frio, névoa ou "ar gelado"
- [ ] Boca sincronizada com a fala. Legenda revisada ("rosqueia", "eletricista")
- [ ] Preço e frete grátis conferidos no dia. Selo **Conteúdo gerado por IA** + vínculo do TikTok Shop
- [ ] Duração ≤ 24 s
