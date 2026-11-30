# Producao VF-01 - Ventilador de Teto Flor (gflow-cli / Google Flow)
# Rodar no PowerShell, dentro desta pasta:
#   .\produzir.ps1            -> roda tudo, pausando para voce conferir cada etapa
#   .\produzir.ps1 -Etapa 2   -> comeca da etapa 2 (1 limpeza, 2 frames, 3 videos, 4 montagem)
#   .\produzir.ps1 -SemPausa  -> nao pausa (usa sempre a variacao 1)
param(
    [int]$Etapa = 1,
    [string]$ModeloVideo = "omni-flash",       # Omni 1.1 Flash (padrao). Outros so por pedido expresso: omni-1.2-flash / veo-lite
    [string]$ModeloImagem = "nano-pro",
    [switch]$SemPausa
)
$ErrorActionPreference = "Stop"
[Console]::OutputEncoding = [System.Text.Encoding]::UTF8
Set-Location $PSScriptRoot

$REF = "00_referencias_limpas"
$LIMPAS = "02_flow_limpas"
$FRAMES = "02_frames"
$CLIPES = "03_clipes"
$FINAL = "04_final"
New-Item -ItemType Directory -Force $LIMPAS, $FRAMES, $CLIPES, $FINAL, "_variacoes" | Out-Null

function Pausa($msg) {
    if ($SemPausa) { return }
    Write-Host ""
    Write-Host ">>> $msg" -ForegroundColor Yellow
    Read-Host "Enter para continuar (Ctrl+C para parar)"
}

# Gera variacoes com i2i e copia a 1a para o nome final (se ainda nao existir).
function Gerar-Imagem([string]$nome, [string]$destDir, [string]$aspect, [string[]]$refs, [string]$prompt, [int]$n = 2) {
    $final = Join-Path $destDir "$nome.png"
    if (Test-Path $final) { Write-Host "pulando $nome (ja existe $final)"; return }
    $vdir = Join-Path "_variacoes" $nome
    New-Item -ItemType Directory -Force $vdir | Out-Null
    $ga = @("image", "i2i", $prompt, "--model", $ModeloImagem, "--aspect", $aspect, "-n", $n, "--out", $vdir, "--project-name", "VF-01 Ventilador Flor")
    foreach ($r in $refs) { $ga += @("--ref", $r) }
    Write-Host "== gerando $nome ($n variacoes) ==" -ForegroundColor Cyan
    & gflow @ga
    if ($LASTEXITCODE -ne 0) { throw "gflow falhou em $nome (exit $LASTEXITCODE)" }
    $pick = Get-ChildItem $vdir -File | Where-Object { $_.Extension -in ".png", ".jpg", ".jpeg", ".webp" } | Sort-Object Name | Select-Object -First 1
    if (-not $pick) { throw "nenhuma imagem gerada em $vdir" }
    if ($pick.Extension -eq ".png") { Copy-Item $pick.FullName $final }
    else {
        & ffmpeg -hide_banner -loglevel error -y -i $pick.FullName $final
        if ($LASTEXITCODE -ne 0) { throw "ffmpeg falhou ao converter $($pick.Name)" }
    }
    Write-Host "  -> $final (variacoes em $vdir)"
}

function Gerar-Video([string]$nome, [string]$frame, [string]$prompt) {
    $out = Join-Path $CLIPES "$nome.mp4"
    if (Test-Path $out) { Write-Host "pulando $nome (ja existe)"; return }
    Write-Host "== gerando $nome ($ModeloVideo, 8 s, 9:16) ==" -ForegroundColor Cyan
    # PowerShell 5.1 nao escapa aspas internas ao chamar programas externos
    if ($PSVersionTable.PSVersion.Major -lt 7) { $prompt = $prompt -replace '"', '\"' }
    $ga = @("video", "i2v", "--initial-frame", $frame, $prompt, "--model", $ModeloVideo, "--aspect", "9:16", "--duration", "8", "--out-file", $out, "--project-name", "VF-01 Ventilador Flor")
    if ($ModeloVideo -like "omni*") { $ga += @("--resolution", "720p") }
    & gflow @ga
    if ($LASTEXITCODE -ne 0) { throw "gflow falhou em $nome (exit $LASTEXITCODE)" }
}

# ---------------------------------------------------------------- pre-checagem
gflow auth status
if ($LASTEXITCODE -ne 0) { Write-Host "Faca login: gflow auth login --browser chrome" -ForegroundColor Red; exit 1 }
gflow credits

# ============================================================ ETAPA 1 - limpeza no Flow
if ($Etapa -le 1) {
    Gerar-Imagem "A_morena" $LIMPAS "9:16" @("$REF\A_ref_crop.png") @"
Recreate this exact same woman as a clean, high-resolution vertical photo: identical face, identical long straight dark hair, same warm smile, black sports top and black leggings, sitting on a beige sofa in a bright, simple room, looking at the camera. Remove every overlay from the reference: no circles, no avatar badges, no hearts, no icons, no text, no frame lines, no UI. Realistic smartphone photo, natural skin texture, sharp focus on the face.
"@
    Gerar-Imagem "B_cacheada" $LIMPAS "9:16" @("$REF\B_face_crop.png", "$REF\B_body_crop.png") @"
Recreate this exact same woman as a clean, high-resolution vertical photo, using the first image for the face and the second for the outfit and body: identical face, short curly afro hair in a puff, eyes open, warm smile, beige sports top, burgundy high-waist leggings. She stands in a bright, simple room looking at the camera. Remove everything that is not her: no inset avatars or faces of other people, no hearts, no icons, no text, no water bottle, no UI. Realistic smartphone photo, natural skin texture, sharp focus on the face.
"@
    Gerar-Imagem "ventilador" $LIMPAS "1:1" @("$REF\fan_white.jpg", "$REF\fan_on_crop.png") @"
Clean product photo of this exact ceiling fan on a pure white background, three-quarter view from slightly below: white body, SIX white flower-petal shaped blades around a round white LED light dome, small gold accent ring, short white neck with an E27 screw base on top (no long downrod). LED light on with a soft warm glow. Keep the exact shape, size proportions and number of blades of the references. No text, no logos, no graphics, no air or wind effects.
"@
    Gerar-Imagem "controle" $LIMPAS "1:1" @("$REF\remote_crop.png") @"
Clean product photo of this exact small white remote control on a pure white background, front view, straight, fully visible: same rectangular shape and the same button layout (red power button at the top, round M button in the center ring, rows of round buttons). No hands, no background graphics, no text added.
"@
    Pausa "Confira $LIMPAS (rosto igual, sem overlays; ventilador com 6 pas de petala). Para trocar, copie outra variacao de _variacoes\<nome>\ por cima."
}

$A = "$LIMPAS\A_morena.png"; $B = "$LIMPAS\B_cacheada.png"
$FAN = "$LIMPAS\ventilador.png"; $CTRL = "$LIMPAS\controle.png"

# ============================================================ ETAPA 2 - primeiros frames
if ($Etapa -le 2) {
    Gerar-Imagem "frame1" $FRAMES "9:16" @($A, $FAN) @"
Use the attached woman as the exact same person (face, long straight dark hair, black sports top and black leggings) and the attached ceiling fan as the exact product. Vertical 9:16 photo of a simple, tidy Brazilian bedroom at night, warm lamp-off ambience lit only by the fan's own LED light. The ceiling fan is screwed directly into the ceiling light socket (E27 bulb socket, no extra mount), white, with SIX white flower-petal shaped blades around a round white LED light dome, identical to the reference, realistic small size (about 42 cm wide). The woman sits on the edge of the bed in the lower half of the frame, looking at the camera, one arm raised pointing up at the fan. Fan fully visible in the upper third, not cropped. Smartphone-style realistic photo, natural skin, no text, no logos, no watermark, no UI.
"@
    Gerar-Imagem "frame2" $FRAMES "9:16" @($B, $FAN, $CTRL) @"
Use the attached woman as the exact same person (face, short curly afro hair in a puff, beige sports top, burgundy leggings) and the attached ceiling fan and remote control as the exact products. Vertical 9:16 photo of a cozy Brazilian bedroom in the evening. The white ceiling fan with SIX flower-petal blades and a round LED light dome is screwed into the ceiling light socket, light on, fully visible in the upper third. The woman sits on the bed, relaxed, holding the small white remote control in one hand pointed toward the ceiling, smiling at the camera. Remote matches the reference (white, rectangular, round buttons). Realistic smartphone look, natural light from the fan, no text, no logos, no watermark, no UI.
"@
    Gerar-Imagem "frame3" $FRAMES "9:16" @($A, $FAN) @"
Use the attached woman as the exact same person (face, long straight dark hair, black sports top and black leggings) and the attached ceiling fan as the exact product. Vertical 9:16 medium shot in the same simple Brazilian bedroom at night. She stands facing the camera, confident and friendly, the white six-petal ceiling fan with LED light glowing on the ceiling behind her, slightly out of focus but recognizable. Her hand is starting to point down toward the bottom of the frame. Leave the bottom 20% of the image clean and uncluttered for on-screen buttons. Realistic smartphone photo, no text, no logos, no watermark, no UI.
"@
    Pausa "Confira ${FRAMES}: 6 pas de petala, cupula redonda, encaixado direto no bocal, tamanho pequeno. Se vier com 4-5 pas ou haste comprida, apague o frame e rode -Etapa 2 de novo."
}

# ============================================================ ETAPA 3 - videos (voz nativa)
if ($Etapa -le 3) {
    Gerar-Video "clipe1" "$FRAMES\frame1.png" @"
Vertical 9:16, 8 seconds, continuous handheld smartphone shot. Same woman and same bedroom as the start frame: long straight dark hair, black sports top, black leggings, sitting on the edge of the bed at night. On the ceiling, the white ceiling fan with six flower-petal blades and a round LED light dome, screwed directly into the light socket, spins smoothly at medium speed with its light on; the blades blur naturally while the dome stays sharp. She looks at the camera with an exasperated-then-relieved expression, points up at the fan, then back to the camera. The fan keeps its exact shape, six blades and size for the whole shot; it does not move position, wobble or change color. Camera tilts slightly up toward the fan and back down to her face.

She speaks in Brazilian Portuguese, natural conversational tone, energetic but not shouting:
"Seu quarto vira um forno à noite? Tira a lâmpada e rosqueia isso no lugar. Ventilador de teto sem eletricista."

Audio: her clear voice plus a soft whoosh of the fan. No music. No subtitles, no on-screen text, no logos. No mist, cold air effects, frost or visible wind lines.
"@
    Gerar-Video "clipe2" "$FRAMES\frame2.png" @"
Vertical 9:16, 8 seconds, continuous handheld smartphone shot. Same woman as the start frame: short curly afro hair in a puff, beige sports top, burgundy leggings, sitting relaxed on a bed in a cozy Brazilian bedroom in the evening. She holds a small white remote control. Above her, the white ceiling fan with six flower-petal blades and a round LED light dome, screwed into the ceiling light socket, spins smoothly. She points the remote up and presses a button once: the fan's LED light changes from warm yellow to bright white, one clean change. She smiles at the camera and speaks. The fan keeps its exact shape, six blades and size; the remote stays the same small white remote in her hand.

She speaks in Brazilian Portuguese, warm, confident, conversational:
"É luz e ventilador no mesmo aparelho. E você controla tudo da cama, pelo controle."

Audio: her clear voice, a soft remote click, gentle fan whoosh. No music. No subtitles, no on-screen text, no logos. No mist, cold air or wind effects.
"@
    Gerar-Video "clipe3" "$FRAMES\frame3.png" @"
Vertical 9:16, 8 seconds, continuous handheld smartphone shot. Same woman as the start frame: long straight dark hair, black sports top, black leggings, standing in a simple Brazilian bedroom at night facing the camera. Behind her on the ceiling, the white ceiling fan with six flower-petal blades and a round LED light dome spins smoothly with its light on, recognizable and unchanged. She speaks directly to the viewer like a friend giving a deal tip, direct and persuasive, and on the last sentence points down firmly toward the bottom of the frame with her index finger and holds the gesture until the end.

She speaks in Brazilian Portuguese, direct, confident salesperson tone, clear diction, not shouting:
"Tá saindo por menos de cinquenta reais, com frete grátis. Toca no carrinho aqui embaixo e garante o seu antes do calor apertar."

Audio: her clear voice only, faint fan whoosh. No music. No subtitles, no on-screen text, no price graphics, no logos.
"@
    Pausa "Assista ${CLIPES}: fala completa e sincronizada, 6 pas o tempo todo, sem nevoa/vento. Se o clipe 3 cortou a fala, apague-o, troque a fala pela versao curta (README) e rode -Etapa 3."
}

# ============================================================ ETAPA 4 - montagem
if ($Etapa -le 4) {
    uv run python finalizar.py --clip1 "$CLIPES\clipe1.mp4" --clip2 "$CLIPES\clipe2.mp4" --clip3 "$CLIPES\clipe3.mp4" --out "$FINAL\ventilador-flor_VF-01.mp4"
    Write-Host ""
    Write-Host "PRONTO: $FINAL\ventilador-flor_VF-01.mp4" -ForegroundColor Green
    Write-Host "Revise a legenda em $FINAL\ventilador-flor_VF-01.srt; se editar, rode:"
    Write-Host "  uv run python finalizar.py --clip1 $CLIPES\clipe1.mp4 --clip2 $CLIPES\clipe2.mp4 --clip3 $CLIPES\clipe3.mp4 --out $FINAL\ventilador-flor_VF-01.mp4 --srt $FINAL\ventilador-flor_VF-01.srt"
}
