"""Render the pt_lean explainer video (1920x1080, 30 fps) with the soundtrack.

    python3 video/render.py <song.mp3> <out.mp4>

Numbers come from results/findings.jsonl (branch non-consolidated) and data/dre.sqlite3; the histogram data is
precomputed into video/hist.json. The main reveal is pinned to the bass drop of the song at DROP seconds.
"""
import json
import math
import random
import re
import sqlite3
import subprocess
import sys

from PIL import Image, ImageDraw, ImageFont

W, H, FPS = 1920, 1080, 30
DUR = 50.0
DROP = 15.54  # bass onset of the soundtrack (measured)

BG = (244, 244, 242)
INK = (24, 24, 26)
GREY = (120, 120, 118)
FAINT = (205, 205, 200)
RED = (222, 86, 52)
RED_BG = (247, 222, 212)

SERIF = "/System/Library/Fonts/Supplemental/Charter.ttc"
MONO = "/System/Library/Fonts/SFNSMono.ttf"
SANS = "/System/Library/Fonts/SFNS.ttf"
_fc = {}


def font(path, size, weight=None, index=0):
    k = (path, size, weight, index)
    if k not in _fc:
        f = ImageFont.truetype(path, size, index=index)
        if weight and path == MONO:
            f.set_variation_by_axes([weight, weight])  # SF Mono: YAXS and Weight axes
        _fc[k] = f
    return _fc[k]


def serif(s):
    return font(SERIF, s)


def mono(s, w=400):
    return font(MONO, s, w)


def sans(s, w=500):
    return font("/System/Library/Fonts/HelveticaNeue.ttc", s, None, 10)  # Helvetica Neue Medium


# ---------- easing / helpers ----------
def clamp(x, a=0.0, b=1.0):
    return max(a, min(b, x))


def ease(x):  # easeOutCubic
    x = clamp(x)
    return 1 - (1 - x) ** 3


def ease_io(x):
    x = clamp(x)
    return 3 * x * x - 2 * x * x * x


def prog(t, a, b):
    return clamp((t - a) / (b - a))


def fmt(n):
    return f"{int(round(n)):,}".replace(",", ".")


def mix(c1, c2, a):
    return tuple(int(c1[i] + (c2[i] - c1[i]) * a) for i in range(3))


def alpha_col(c, a):  # colour faded toward background
    return mix(BG, c, clamp(a))


# ---------- data ----------
D = json.load(open("video/hist.json"))
ACTS = {int(k): v for k, v in D["acts"].items()}
ERRS = {int(k): v for k, v in D["errs"].items()}
Y0, Y1, STEP = 1960, 2026, 2
BINS = list(range(Y0, Y1 + 1, STEP))


def bin_of(y):
    return max(0, min(len(BINS) - 1, (y - Y0) // STEP))


acts_b = [0] * len(BINS)
errs_b = [0] * len(BINS)
for y, n in ACTS.items():
    acts_b[bin_of(y)] += n
for y, n in ERRS.items():
    errs_b[bin_of(y)] += n
MAXA = max(acts_b)

# ---------- textures: real article text in tiny type ----------
db = sqlite3.connect("file:data/dre.sqlite3?mode=ro", uri=True)
random.seed(7)
lines = []
for (t,) in db.execute("select text from frags where kind='Artigo' and length(text) between 200 and 900 order by random() limit 400"):
    lines += [l for l in re.split(r"(?<=[;.:])\s+|\n", t) if l.strip()]


def text_texture(w, h, size, color, lh=None):
    img = Image.new("RGB", (w, h), BG)
    d = ImageDraw.Draw(img)
    f = mono(size)
    lh = lh or int(size * 1.35)
    y, i = 0, random.randrange(len(lines))
    while y < h:
        s = lines[i % len(lines)]
        i += 1
        d.text((0, y), s[: int(w / (size * 0.6)) + 2], font=f, fill=color)
        y += lh
    return img


TEX = text_texture(60, 400, 5, (198, 198, 193), 7)
TEX_RED = text_texture(1400, 30, 5, (232, 160, 140), 7)
SIDE = text_texture(260, 900, 9, (196, 196, 191), 13)

# chart geometry (as in the reference: wide strip near the bottom)
CX0, CX1, CY_BASE, CH = 120, 1800, 935, 280
COLW = (CX1 - CX0) / len(BINS)

# error dots: positions inside each column, more dots where more errors (sqrt scale, capped)
random.seed(11)
DOTS = []
for b, n in enumerate(errs_b):
    k = int(round(math.sqrt(n) * 1.9))
    hcol = CH * (0.25 + 0.75 * math.sqrt(acts_b[b] / MAXA)) if acts_b[b] else 0
    for _ in range(k):
        x = CX0 + b * COLW + 4 + random.random() * (COLW - 12)
        y = CY_BASE - 6 - random.random() * max(hcol - 12, 0)
        DOTS.append((x, y, random.random()))


def col_height(b):
    return CH * (0.25 + 0.75 * math.sqrt(acts_b[b] / MAXA)) if acts_b[b] else 0


def draw_chart(img, d, grow=1.0, dots=0.0, scan=None, fade=1.0, shake=0):
    for b in range(len(BINS)):
        h = col_height(b) * ease(grow * 1.6 - b / len(BINS) * 0.6)
        if h < 2:
            continue
        x = int(CX0 + b * COLW + 3)
        w = int(COLW - 7)
        crop = TEX.crop((0, 400 - int(h), w, 400))
        if fade < 1:
            crop = Image.blend(Image.new("RGB", crop.size, BG), crop, fade)
        img.paste(crop, (x, int(CY_BASE - h) + shake))
    if fade > 0:
        d.line([(CX0, CY_BASE + 2), (CX1, CY_BASE + 2)], fill=alpha_col((200, 200, 196), fade), width=1)
        for y, lab in ((1960, "1960"), (1976, "1976"), (1990, "1990"), (2008, "2008"), (2026, "hoje")):
            x = CX0 + bin_of(y) * COLW if lab != "hoje" else CX1 - 40
            d.text((x, CY_BASE + 18), lab, font=mono(17), fill=alpha_col(GREY, fade))
    if scan is not None:
        x = CX0 + (CX1 - CX0) * scan
        d.line([(x, CY_BASE - CH - 10), (x, CY_BASE)], fill=alpha_col(INK, 0.55 * fade), width=2)
    if dots > 0:
        n = len(DOTS)
        for x, y, r in DOTS:
            appear = clamp((dots - r * 0.85) / 0.15)
            if appear <= 0:
                continue
            rad = 3.4 * (1 + 0.8 * (1 - appear)) if appear < 1 else 3.4
            c = alpha_col(RED, appear * fade)
            d.ellipse([x - rad, y - rad + shake, x + rad, y + rad + shake], fill=c)


def header(d, a=1.0):
    # small project mark (our own, not the reference's brand)
    d.rectangle([120, 60, 132, 80], fill=alpha_col(INK, a))
    d.rectangle([126, 66, 132, 74], fill=BG)
    d.text((146, 59), "pt_lean", font=mono(20), fill=alpha_col((90, 90, 88), a))


def typed(s, p):
    n = int(len(s) * clamp(p))
    return s[:n]


# ---------- scenes ----------
def scene_title(img, d, t):
    a = 1 - prog(t, 3.3, 3.7)
    side_y = -int(t * 22)
    crop = SIDE.crop((0, -side_y % 400, 260, -side_y % 400 + 700))
    if a < 1:
        crop = Image.blend(Image.new("RGB", crop.size, BG), crop, a)
    img.paste(crop, (1320, 90))
    f = serif(78)
    l1 = typed("Pusemos o direito", prog(t, 0.25, 1.0))
    l2 = typed("português", prog(t, 1.0, 1.45))
    d.text((120, 300), l1, font=f, fill=alpha_col(INK, a))
    d.text((120, 392), l2, font=f, fill=alpha_col(INK, a))
    if t > 1.75:
        p = ease(prog(t, 1.75, 2.2))
        d.text((120, 484 + 14 * (1 - p)), "em Lean.", font=sans(76, 500), fill=alpha_col(INK, a * p))


def big_number(d, x, y, value, unit, sub, a=1.0, size=150, color=INK, dot=False, sub_size=None):
    s = fmt(value)
    f = mono(size, 560)
    d.text((x, y), s, font=f, fill=alpha_col(color, a))
    wnum = d.textlength(s, font=f)
    if unit:
        d.text((x + wnum + 18, y + size * 0.42), unit, font=serif(int(size * 0.32)), fill=alpha_col(GREY, a))
    if sub:
        sx = x
        if dot:
            d.ellipse([x + 2, y + size + 44, x + 16, y + size + 58], fill=alpha_col(RED, a))
            sx = x + 30
        d.text((sx, y + size + 26), sub, font=serif(sub_size or int(size * 0.3)), fill=alpha_col(INK if dot else GREY, a))


def side_list(d, items, t0, t, x=1040, y=196, a=1.0):
    d.line([(x, y), (1800, y)], fill=alpha_col((215, 215, 210), a), width=1)
    for i, (num, lab, red) in enumerate(items):
        p = ease(prog(t, t0 + i * 0.35, t0 + i * 0.35 + 0.4))
        if p <= 0:
            continue
        yy = y + 22 + i * 64
        d.text((x + 60 - 20 * (1 - p), yy), num, font=mono(42, 560), fill=alpha_col(RED if red else INK, a * p))
        tw = d.textlength(num, font=mono(42, 560))
        d.text((x + 60 + tw + 22 - 20 * (1 - p), yy + 8), lab, font=serif(30), fill=alpha_col(GREY, a * p))
        d.line([(x, yy + 60), (1800, yy + 60)], fill=alpha_col((228, 228, 224), a * p), width=1)


def scene_corpus(img, d, t):
    # 3.6 – 15.54: acts -> articles -> references (build-up), chart grows then scan runs to the drop
    a_in = ease(prog(t, 3.6, 4.0))
    grow = prog(t, 3.7, 6.5)
    scan = prog(t, 11.9, DROP) if t >= 11.9 else None
    draw_chart(img, d, grow=grow, scan=scan, fade=a_in)
    if t < 8.4:
        a = a_in * (1 - prog(t, 8.1, 8.4))
        big_number(d, 120, 150, 178294 * ease_io(prog(t, 3.7, 6.2)), "atos", "Série I do Diário da República e legislação consolidada do DRE.", a)
    elif t < 11.9:
        a = ease(prog(t, 8.4, 8.7)) * (1 - prog(t, 11.6, 11.9))
        big_number(d, 120, 150, 922387 * ease_io(prog(t, 8.4, 10.2)), "artigos", "Cada um lido, estruturado e cruzado com os outros.", a)
        side_list(d, [("6.065", "diplomas consolidados (DRE)", False), ("172.229", "atos não consolidados", False)], 9.0, t, x=1200, a=a)
    else:
        a = ease(prog(t, 11.9, 12.2))
        p = prog(t, 11.9, DROP - 0.1)
        big_number(d, 120, 150, 510252 * (p ** 1.6), "remissões", "Cada uma confrontada com o estado da norma citada.", a)


ERR_ITEMS = [("16.787", "remissões para normas revogadas", True), ("424", "numeração de códigos substituídos", True),
             ("198", "palavras repetidas", True), ("126", "artigos que não existem", True)]


def scene_drop(img, d, t):
    # DROP – 21: red dots flood the chart, count to 17.626
    flash = 1 - prog(t, DROP, DROP + 0.35)
    shake = int(round(math.sin((t - DROP) * 60) * 6 * (1 - prog(t, DROP, DROP + 0.4))))
    out = prog(t, 20.6, 21.0)
    draw_chart(img, d, grow=1.0, dots=ease(prog(t, DROP, DROP + 1.6)), fade=1 - out, shake=shake)
    n = 17626 * ease(prog(t, DROP, DROP + 1.3))
    big_number(d, 120, 150 + shake, n, "", "erros verificados", 1 - out, size=170, dot=True)
    side_list(d, ERR_ITEMS, DROP + 1.2, t, a=1 - out)
    if t > DROP + 2.2:
        d.text((120, 1010), "verificados pelo kernel do Lean 4 · amostra manual: cerca de 9 em cada 10 confirmados",
               font=mono(17), fill=alpha_col(GREY, ease(prog(t, DROP + 2.2, DROP + 2.7)) * (1 - out)))
    if flash > 0:
        ov = Image.new("RGB", (W, H), (255, 255, 255))
        img.paste(Image.blend(img, ov, 0.55 * flash ** 2))


BARS = [("remissões para normas revogadas", 16787), ("numeração de códigos substituídos", 424), ("palavras repetidas", 198),
        ("artigos que não existem", 126), ("remissões que quebram em 2027", 84), ("datas impossíveis", 7)]


def scene_types(img, d, t):
    a = ease(prog(t, 21.0, 21.4)) * (1 - prog(t, 26.6, 27.0))
    d.text((120, 200), "Por tipo de erro", font=serif(40), fill=alpha_col(INK, a))
    bx, bw = 720, 980
    for i, (lab, n) in enumerate(BARS):
        p = ease(prog(t, 21.3 + i * 0.3, 22.6 + i * 0.3))
        y = 300 + i * 92
        d.text((120, y + 2), lab, font=serif(32), fill=alpha_col(GREY, a))
        w = max(6, int(bw * (n / BARS[0][1]) ** 0.5 * p)) if n else 0
        crop = TEX_RED.crop((0, 0, w, 30))
        if a < 1:
            crop = Image.blend(Image.new("RGB", crop.size, BG), crop, a)
        img.paste(crop, (bx, y + 6))
        d.text((bx + w + 20, y), fmt(n * p), font=mono(36, 560), fill=alpha_col(INK, a))
    d.text((120, 880), "barras em escala de raiz quadrada", font=mono(17), fill=alpha_col(GREY, a * 0.8))


EX_HEAD = "Estatuto dos Benefícios Fiscais · art. 43.º, n.º 1, al. d)"
EX_TEXT = ["… uma única vez por trabalhador admitido nessa", "entidade ou noutra entidade com a qual existam",
           "relações especiais, nos termos do ", "artigo 58.º do Código do IRC", "."]


def scene_example(img, d, t):
    a = ease(prog(t, 27.0, 27.4)) * (1 - prog(t, 35.6, 36.0))
    d.text((120, 200), EX_HEAD, font=mono(26, 500), fill=alpha_col(INK, a))
    f = serif(54)
    y = 262
    d.text((120, y), EX_TEXT[0], font=f, fill=alpha_col(INK, a))
    d.text((120, y + 72), EX_TEXT[1], font=f, fill=alpha_col(INK, a))
    x3 = 120
    d.text((x3, y + 144), EX_TEXT[2], font=f, fill=alpha_col(INK, a))
    hx = x3 + d.textlength(EX_TEXT[2], font=f)
    hw = d.textlength(EX_TEXT[3], font=f)
    hp = ease(prog(t, 28.0, 28.8))
    if hp > 0:
        d.rectangle([hx - 4, y + 146, hx + (hw + 8) * hp, y + 210], fill=alpha_col(RED_BG, a))
        d.line([(hx - 4, y + 212), (hx + (hw + 8) * hp, y + 212)], fill=alpha_col(RED, a), width=3)
    d.text((hx, y + 144), EX_TEXT[3], font=f, fill=alpha_col(mix(INK, RED, hp), a))
    d.text((hx + hw, y + 144), EX_TEXT[4], font=f, fill=alpha_col(INK, a))
    ap = ease(prog(t, 29.2, 29.8))
    if ap > 0:
        ax = hx + hw / 2
        d.line([(ax, y + 222), (ax, y + 222 + 70 * ap)], fill=alpha_col(RED, a), width=3)
        if ap > 0.95:
            d.polygon([(ax - 9, y + 284), (ax + 9, y + 284), (ax, y + 298)], fill=alpha_col(RED, a))
    bp = ease(prog(t, 29.8, 30.4))
    if bp > 0:
        bxx, byy = hx - 30, y + 312
        d.rectangle([bxx, byy, bxx + 460, byy + 110], outline=alpha_col((200, 200, 196), a * bp), width=2)
        d.text((bxx + 22, byy + 18), "Código do IRC · art. 58.º", font=mono(22), fill=alpha_col(GREY, a * bp))
        d.text((bxx + 22, byy + 56), "(Revogado.)", font=serif(32), fill=alpha_col(GREY, a * bp))
        tp = ease(prog(t, 30.5, 30.9))
        d.rectangle([bxx + 490, byy + 36, bxx + 640, byy + 76], outline=alpha_col(RED, a * tp), width=2)
        d.text((bxx + 508, byy + 42), "revogado", font=mono(22, 560), fill=alpha_col(RED, a * tp))
        d.text((120, byy + 140), "A condição anti-abuso do benefício remete para um artigo que já não existe.",
               font=serif(28), fill=alpha_col(GREY, a * ease(prog(t, 31.0, 31.5))))
    lp = prog(t, 31.8, 33.6)
    if lp > 0:
        code = ["theorem DeadRef_523 :", "  citesRevoked a846 \"anexo\" \"43\" a3707", "    { act := \"Lei 2/2014\", art := \"58\" }",
                "  := by decide +kernel"]
        total = sum(len(c) for c in code)
        shown = int(total * lp)
        cx, cy = 120, 790
        d.line([(cx, 770), (1100, 770)], fill=alpha_col((220, 220, 216), a), width=1)
        for c in code:
            s = c[: max(0, shown)]
            shown -= len(c)
            d.text((cx, cy), s, font=mono(22), fill=alpha_col(INK, a))
            cy += 34
        vp = ease(prog(t, 33.9, 34.3))
        if vp > 0:
            d.ellipse([cx, cy + 30, cx + 24, cy + 54], outline=alpha_col(INK, a * vp), width=2)
            d.line([(cx + 6, cy + 42), (cx + 11, cy + 48), (cx + 19, cy + 36)], fill=alpha_col(INK, a * vp), width=2)
            d.text((cx + 38, cy + 28), "teorema verificado", font=mono(22, 560), fill=alpha_col(INK, a * vp))


def scene_ebf(img, d, t):
    a = ease(prog(t, 36.0, 36.4)) * (1 - prog(t, 41.0, 41.4))
    d.text((120, 200), "Benefícios fiscais caducam ao fim de 5 anos (EBF, art. 3.º).", font=serif(44), fill=alpha_col(INK, a))
    p1 = ease(prog(t, 36.6, 37.2))
    big_number(d, 120, 320, 7 * p1, "", "benefícios ainda “em vigor”, sem prorrogação", a * p1, size=150, color=RED, sub_size=34)
    p2 = ease(prog(t, 37.6, 38.2))
    big_number(d, 1060, 320, 6 * p2, "", "prorrogados só até 31 de dezembro de 2026", a * p2, size=150, sub_size=34)
    d.text((120, 640), "Poupança-reformados · Programa Semente · propriedade intelectual · marinha mercante …",
           font=mono(22), fill=alpha_col(GREY, a * ease(prog(t, 38.6, 39.2))))


def scene_more(img, d, t):
    a = ease(prog(t, 41.4, 41.8)) * (1 - prog(t, 45.6, 46.0))
    d.text((120, 200), "E ainda, em normas ditas em vigor:", font=serif(44), fill=alpha_col(INK, a))
    items = [(25027, "menções a escudos, impostos e serviços extintos"), (5255, "normas cujos prazos já se esgotaram"),
             (84, "remissões que deixam de funcionar em janeiro de 2027")]
    for i, (n, lab) in enumerate(items):
        p = ease(prog(t, 41.8 + i * 0.5, 42.5 + i * 0.5))
        y = 330 + i * 190
        d.text((120, y), fmt(n * p), font=mono(110, 560), fill=alpha_col(INK, a * p))
        d.text((120, y + 128), lab, font=serif(32), fill=alpha_col(GREY, a * p))
    q = ease(prog(t, 43.3, 43.9))
    d.text((1060, 520), "«até 31 de Junho de 2004»", font=serif(46), fill=alpha_col(RED, a * q))
    d.text((1060, 590), "Decreto-Lei n.º 72-H/2003 · uma de 7 datas impossíveis", font=mono(20), fill=alpha_col(GREY, a * q))


def scene_outro(img, d, t):
    a = ease(prog(t, 46.0, 46.6))
    random.seed(3)
    for x, y, r in DOTS[::3]:
        d.ellipse([x - 2, y - 520, x + 2, y - 516], fill=alpha_col(RED, 0.18 * a))
    f = serif(96)
    s = "pt_lean"
    tw = d.textlength(s, font=f)
    d.text(((W - tw) / 2, 430), s, font=f, fill=alpha_col(INK, a))
    sub = "O direito português em Lean."
    fs = mono(26)
    d.text(((W - d.textlength(sub, font=fs)) / 2, 580), sub, font=fs, fill=alpha_col(GREY, ease(prog(t, 46.5, 47.0))))
    url = "github.com/luistodobom/pt_lean"
    fu = mono(28, 560)
    d.text(((W - d.textlength(url, font=fu)) / 2, 636), url, font=fu, fill=alpha_col(INK, ease(prog(t, 46.9, 47.4))))


def frame(t):
    img = Image.new("RGB", (W, H), BG)
    d = ImageDraw.Draw(img)
    header(d, 1 - prog(t, 45.8, 46.0))
    if t < 3.7:
        scene_title(img, d, t)
    elif t < DROP:
        scene_corpus(img, d, t)
    elif t < 21.0:
        scene_drop(img, d, t)
    elif t < 27.0:
        scene_types(img, d, t)
    elif t < 36.0:
        scene_example(img, d, t)
    elif t < 41.4:
        scene_ebf(img, d, t)
    elif t < 46.0:
        scene_more(img, d, t)
    else:
        scene_outro(img, d, t)
    return img


def main():
    song, out = sys.argv[1], sys.argv[2]
    if len(sys.argv) > 3:  # preview stills: render.py song out.png t1,t2,...
        for t in map(float, sys.argv[3].split(",")):
            frame(t).save(out.replace(".png", f"_{t:05.2f}.png"))
        return
    n = int(DUR * FPS)
    ff = subprocess.Popen(["ffmpeg", "-v", "error", "-y", "-f", "rawvideo", "-pix_fmt", "rgb24", "-s", f"{W}x{H}", "-r", str(FPS), "-i", "-",
                           "-i", song, "-t", str(DUR), "-map", "0:v", "-map", "1:a",
                           "-af", f"afade=t=in:d=0.3,afade=t=out:st={DUR - 3.5}:d=3.5",
                           "-c:v", "libx264", "-pix_fmt", "yuv420p", "-crf", "18", "-preset", "medium", "-c:a", "aac", "-b:a", "192k",
                           "-movflags", "+faststart", out], stdin=subprocess.PIPE)
    for i in range(n):
        ff.stdin.write(frame(i / FPS).tobytes())
        if i % 150 == 0:
            print(f"{i}/{n}", file=sys.stderr)
    ff.stdin.close()
    ff.wait()


if __name__ == "__main__":
    main()
