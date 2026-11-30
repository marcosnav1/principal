"""Montagem final do vídeo Ventilador Flor (VF-01).

Uso:
    python finalizar.py --clip1 03_clipes/clipe1.mp4 --clip2 03_clipes/clipe2.mp4 \
        --clip3 03_clipes/clipe3.mp4 --out 04_final/ventilador-flor_VF-01.mp4 [--srt legendas.srt]

O que faz (seção 6 do roteiro):
  1. Corta o silêncio do início de cada clipe (hook começa no frame 0).
  2. Junta clipe 1 -> 2 -> 3 com cortes secos, em 1080x1920.
  3. Overlays: hook (clipe 1 inteiro, já no frame 0), inset "ROSCA E27" (3,0-4,5 s),
     benefício (clipe 2), CTA acima dos 20% de baixo (clipe 3).
  4. Legendas queimadas: usa --srt se passado; senão gera a partir das falas do roteiro,
     distribuídas pelo trecho com voz de cada clipe (confira "rosqueia" e "eletricista").
  5. Corta em no máximo 24,0 s.

Precisa de ffmpeg/ffprobe no PATH (ou `pip install imageio-ffmpeg`).
"""
from __future__ import annotations

import argparse
import re
import shutil
import subprocess
import sys
import tempfile
from pathlib import Path

HERE = Path(__file__).resolve().parent
OV = HERE / "01_overlays"
MAX_DUR = 24.0
W, H = 1080, 1920

FALAS = [
    "Seu quarto vira um forno à noite? Tira a lâmpada e rosqueia isso no lugar. "
    "Ventilador de teto sem eletricista.",
    "É luz e ventilador no mesmo aparelho. E você controla tudo da cama, pelo controle.",
    "Tá saindo por menos de cinquenta reais, com frete grátis. "
    "Toca no carrinho aqui embaixo e garante o seu antes do calor apertar.",
]


def ffmpeg_bin() -> str:
    exe = shutil.which("ffmpeg")
    if exe:
        return exe
    try:
        import imageio_ffmpeg  # type: ignore

        return imageio_ffmpeg.get_ffmpeg_exe()
    except ImportError:
        sys.exit("ffmpeg não encontrado. Instale (winget install ffmpeg) ou: pip install imageio-ffmpeg")


FF = ffmpeg_bin()


def run(args: list[str]) -> subprocess.CompletedProcess:
    return subprocess.run([FF, "-hide_banner", *args], capture_output=True, text=True, encoding="utf-8", errors="replace")


def duration(path: Path) -> float:
    out = run(["-i", str(path)]).stderr
    m = re.search(r"Duration: (\d+):(\d+):([\d.]+)", out)
    if not m:
        sys.exit(f"Não consegui ler a duração de {path}")
    h, mi, s = m.groups()
    return int(h) * 3600 + int(mi) * 60 + float(s)


def speech_window(path: Path, dur: float) -> tuple[float, float]:
    """Retorna (início, fim) do trecho com voz, via silencedetect."""
    err = run(["-i", str(path), "-af", "silencedetect=noise=-35dB:d=0.25", "-f", "null", "-"]).stderr
    starts = [float(x) for x in re.findall(r"silence_start: ([\d.]+)", err)]
    ends = [float(x) for x in re.findall(r"silence_end: ([\d.]+)", err)]
    begin = 0.0
    if starts and starts[0] <= 0.05 and ends:
        begin = ends[0]
    end = dur
    if starts and starts[-1] > begin + 0.5 and (len(ends) < len(starts)):
        end = starts[-1]
    return begin, end


def ts(t: float) -> str:
    t = max(t, 0)
    h = int(t // 3600)
    m = int(t % 3600 // 60)
    s = t % 60
    return f"{h:02d}:{m:02d}:{int(s):02d},{int(round((s - int(s)) * 1000)):03d}"


def build_srt(windows: list[tuple[float, float]], path: Path) -> None:
    entries = []
    for fala, (a, b) in zip(FALAS, windows):
        words = fala.split()
        chunks = [" ".join(words[i : i + 4]) for i in range(0, len(words), 4)]
        n_words = len(words)
        t = a
        for c in chunks:
            d = (b - a) * len(c.split()) / n_words
            entries.append((t, t + d, c))
            t += d
    with path.open("w", encoding="utf-8") as f:
        for i, (a, b, c) in enumerate(entries, 1):
            f.write(f"{i}\n{ts(a)} --> {ts(b)}\n{c}\n\n")


def main() -> None:
    ap = argparse.ArgumentParser()
    ap.add_argument("--clip1", required=True, type=Path)
    ap.add_argument("--clip2", required=True, type=Path)
    ap.add_argument("--clip3", required=True, type=Path)
    ap.add_argument("--out", required=True, type=Path)
    ap.add_argument("--srt", type=Path, help="SRT já revisado (opcional)")
    ap.add_argument("--sem-legenda", action="store_true")
    a = ap.parse_args()

    clips = [a.clip1, a.clip2, a.clip3]
    tmp = Path(tempfile.mkdtemp(prefix="vf01_"))
    trimmed, spans, windows = [], [], []
    t0 = 0.0
    for i, c in enumerate(clips, 1):
        dur = duration(c)
        s_begin, s_end = speech_window(c, dur)
        cut = max(0.0, s_begin - 0.08)
        tail_end = min(dur, s_end + 0.35)
        length = tail_end - cut
        out = tmp / f"c{i}.mp4"
        r = run([
            "-y", "-ss", f"{cut:.3f}", "-i", str(c), "-t", f"{length:.3f}",
            "-vf", f"scale={W}:{H}:force_original_aspect_ratio=increase,crop={W}:{H},fps=30,setsar=1",
            "-af", "aresample=48000", "-ac", "2",
            "-c:v", "libx264", "-preset", "medium", "-crf", "17", "-c:a", "aac", "-b:a", "192k", str(out),
        ])
        if r.returncode:
            sys.exit(r.stderr[-2000:])
        length = duration(out)
        spans.append((t0, t0 + length))
        windows.append((t0 + (s_begin - cut), t0 + (s_end - cut)))
        print(f"clipe {i}: corte inicial {cut:.2f}s, dura {length:.2f}s, fala {s_begin:.2f}-{s_end:.2f}s")
        trimmed.append(out)
        t0 += length

    total = min(t0, MAX_DUR)
    if t0 > MAX_DUR:
        print(f"Aviso: soma dos clipes = {t0:.2f}s; cortando em {MAX_DUR}s. Confira se o CTA não foi cortado.")

    srt = a.srt
    if not a.sem_legenda and srt is None:
        srt = tmp / "legendas.srt"
        build_srt(windows, srt)
        keep = a.out.with_suffix(".srt")
        a.out.parent.mkdir(parents=True, exist_ok=True)
        shutil.copy(srt, keep)
        print(f"Legenda gerada (aproximada): {keep} — revise e rode de novo com --srt se precisar.")

    (s1, e1), (s2, e2), (s3, e3) = spans
    e3 = min(e3, total)
    inputs = []
    for p in trimmed:
        inputs += ["-i", str(p)]
    ovs = [OV / "ov1_hook.png", OV / "ov_inset_e27.png", OV / "ov2_beneficio.png", OV / "ov3_cta.png"]
    for p in ovs:
        inputs += ["-loop", "1", "-i", str(p)]

    fc = "[0:v][0:a][1:v][1:a][2:v][2:a]concat=n=3:v=1:a=1[v0][a0];"
    fc += f"[v0][3:v]overlay=0:0:enable='between(t,0,{e1:.3f})'[v1];"
    fc += "[4:v]fade=t=in:st=3.0:d=0.15:alpha=1,fade=t=out:st=4.35:d=0.15:alpha=1[ins];"
    fc += "[v1][ins]overlay=0:0:enable='between(t,3.0,4.5)'[v2];"
    fc += f"[v2][5:v]overlay=0:0:enable='between(t,{s2:.3f},{e2:.3f})'[v3];"
    fc += f"[v3][6:v]overlay=0:0:enable='between(t,{s3:.3f},{e3:.3f})'[v4]"
    last = "[v4]"
    if srt and not a.sem_legenda:
        local = tmp / "sub.srt"
        shutil.copy(srt, local)
        style = (
            "FontName=Inter,Bold=1,FontSize=13,PrimaryColour=&H00FFFFFF,OutlineColour=&H00000000,"
            "BorderStyle=1,Outline=2.2,Shadow=0,Alignment=2,MarginV=118"
        )
        fc += f";{last}subtitles=sub.srt:force_style='{style}'[v5]"
        last = "[v5]"

    a.out.parent.mkdir(parents=True, exist_ok=True)
    cmd = [
        "-y", *inputs, "-filter_complex", fc, "-map", last, "-map", "[a0]",
        "-t", f"{total:.3f}", "-c:v", "libx264", "-preset", "slow", "-crf", "18",
        "-pix_fmt", "yuv420p", "-r", "30", "-c:a", "aac", "-b:a", "192k", "-movflags", "+faststart",
        str(a.out.resolve()),
    ]
    r = subprocess.run([FF, "-hide_banner", *cmd], capture_output=True, text=True, cwd=tmp, encoding="utf-8", errors="replace")
    if r.returncode:
        sys.exit(r.stderr[-3000:])
    print(f"OK: {a.out} ({duration(a.out):.2f}s)")


if __name__ == "__main__":
    main()
