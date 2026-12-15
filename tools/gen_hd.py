#!/usr/bin/env python3
"""Redesenha os botoes virtuais do N64oid em HD (fator 4x).
Mesmo visual dos originais, mas vetorial -> PNG nitido.
Uso: python3 gen_hd.py <pasta_saida>
"""
import math, os, sys
from PIL import Image, ImageDraw, ImageFont, ImageFilter

S = 4          # fator HD (precisa bater com HD_FACTOR no k.smali)
SS = 3         # supersampling
D = S * SS     # escala de desenho
FONT = "/usr/share/fonts/truetype/google-fonts/ofl/roboto/Roboto[wdth,wght].ttf"
CAP = 0.711    # altura de maiuscula do Roboto / em


def font(cap_px, weight="Regular"):
    f = ImageFont.truetype(FONT, int(round(cap_px * D / CAP)))
    try:
        f.set_variation_by_name(weight)
    except Exception:
        pass
    return f


def new(w, h):
    return Image.new("RGBA", (int(w * D), int(h * D)), (0, 0, 0, 0))


def layer(base):
    return Image.new("RGBA", base.size, (0, 0, 0, 0))


def P(pts):
    return [(x * D, y * D) for x, y in pts]


def finish(im, w, h):
    return im.resize((w * S, h * S), Image.LANCZOS)


def add(base, lay):
    base.alpha_composite(lay)


def glow(base, lay, radius, gain=1.0):
    g = lay.filter(ImageFilter.GaussianBlur(radius * D))
    if gain != 1.0:
        a = g.split()[3].point(lambda v: min(255, int(v * gain)))
        g.putalpha(a)
    add(base, g)


def circle(draw, cx, cy, r, **kw):
    draw.ellipse([(cx - r) * D, (cy - r) * D, (cx + r) * D, (cy + r) * D], **kw)


def rounded_poly(pts, radii, n=14):
    """Poligono fechado com cantos arredondados (bezier quadratico)."""
    out = []
    N = len(pts)
    for i in range(N):
        p0, p1, p2 = pts[i - 1], pts[i], pts[(i + 1) % N]
        v1 = (p0[0] - p1[0], p0[1] - p1[1])
        v2 = (p2[0] - p1[0], p2[1] - p1[1])
        l1, l2 = math.hypot(*v1), math.hypot(*v2)
        r = min(radii[i], l1 / 2, l2 / 2)
        a = (p1[0] + v1[0] / l1 * r, p1[1] + v1[1] / l1 * r)
        b = (p1[0] + v2[0] / l2 * r, p1[1] + v2[1] / l2 * r)
        for k in range(n + 1):
            t = k / n
            x = (1 - t) ** 2 * a[0] + 2 * (1 - t) * t * p1[0] + t * t * b[0]
            y = (1 - t) ** 2 * a[1] + 2 * (1 - t) * t * p1[1] + t * t * b[1]
            out.append((x, y))
    return out


def outline(draw, pts, width, fill):
    q = P(pts)
    q = q + [q[0], q[1]]
    draw.line(q, fill=fill, width=int(width * D), joint="curve")
    for x, y in q[:-1]:
        r = width * D / 2
        draw.ellipse([x - r, y - r, x + r, y + r], fill=fill)


def text_c(draw, cx, base_y, s, f, fill):
    draw.text((cx * D, base_y * D), s, font=f, fill=fill, anchor="ms")


# ---------------------------------------------------------------- AB
def ab_buttons():
    w, h = 112, 48
    im = new(w, h)
    specs = [
        # centro x, letra, rim, fundo-borda, fundo-centro, cor letra
        (26, "B", (2, 115, 2, 175), (8, 40, 8, 112), (6, 14, 6, 78), (0, 217, 0, 240)),
        (87, "A", (12, 125, 135, 175), (8, 45, 55, 118), (6, 16, 19, 80), (9, 200, 205, 240)),
    ]
    f = font(19.5, "Medium")
    for cx, ch, rim, edge, mid, col in specs:
        cy, R = 24.5, 22.5
        # fundo com gradiente radial (anéis do centro p/ borda)
        for i in range(60, 0, -1):
            t = i / 60.0
            r = R * t
            k = max(0.0, (t - 0.45) / 0.55)
            c = tuple(int(mid[j] + (edge[j] - mid[j]) * k) for j in range(4))
            lay = layer(im)
            circle(ImageDraw.Draw(lay), cx, cy, r, fill=c)
            im.alpha_composite(lay) if i == 60 else None
            if i != 60:
                # substitui (não soma) o alfa para manter translucidez correta
                mask = Image.new("L", im.size, 0)
                circle(ImageDraw.Draw(mask), cx, cy, r, fill=255)
                im.paste(lay, (0, 0), mask)
        ring = layer(im)
        circle(ImageDraw.Draw(ring), cx, cy, R - 1.0, outline=rim, width=int(2.2 * D))
        add(im, ring)
        tl = layer(im)
        text_c(ImageDraw.Draw(tl), cx, cy + 19.5 / 2 * 1.0, ch, f, col)
        glow(im, tl, 1.6, 1.3)
        add(im, tl)
    return finish(im, w, h)


# ---------------------------------------------------------------- Analogico
def analog_stick():
    w = h = 117
    cx, cy, R = 58.5, 59.5, 52.5
    im = new(w, h)
    base = layer(im)
    circle(ImageDraw.Draw(base), cx, cy, R, fill=(6, 6, 6, 34))
    add(im, base)
    # sombra interna suave
    inner = layer(im)
    circle(ImageDraw.Draw(inner), cx, cy, R - 4, fill=(0, 0, 0, 22))
    add(im, inner)
    rim = layer(im)
    circle(ImageDraw.Draw(rim), cx, cy, R - 1.6, outline=(36, 36, 36, 120), width=int(3.4 * D))
    add(im, rim)
    ring = layer(im)
    circle(ImageDraw.Draw(ring), cx, cy, 16.5, outline=(40, 40, 40, 70), width=int(1.3 * D))
    add(im, ring)
    return finish(im, w, h)


def analog_thumb():
    w = h = 39
    im = new(w, h)
    cx = cy = 19.5
    lay = layer(im)
    circle(ImageDraw.Draw(lay), cx, cy, 16, fill=(0, 0, 0, 161))
    add(im, lay)
    soft = layer(im)
    circle(ImageDraw.Draw(soft), cx, cy, 16, outline=(0, 0, 0, 90), width=int(1.4 * D))
    add(im, soft)
    hi = layer(im)
    circle(ImageDraw.Draw(hi), cx, cy, 14.6, outline=(70, 70, 70, 60), width=int(0.9 * D))
    add(im, hi)
    return finish(im, w, h)


# ---------------------------------------------------------------- Botoes C
def c_buttons():
    w = h = 100
    im = new(w, h)
    col = (240, 240, 0, 240)
    cx = cy = 51
    chev = {
        "up": [(cx - 11, 21), (cx, 10), (cx + 11, 21)],
        "down": [(cx - 11, 81), (cx, 92), (cx + 11, 81)],
        "left": [(18, cy - 11), (7, cy), (18, cy + 11)],
        "right": [(84, cy - 11), (95, cy), (84, cy + 11)],
    }
    lay = layer(im)
    d = ImageDraw.Draw(lay)
    for pts in chev.values():
        q = P(pts)
        d.line(q, fill=col, width=int(3.4 * D), joint="curve")
        for x, y in (q[0], q[2]):
            r = 3.4 * D / 2
            d.ellipse([x - r, y - r, x + r, y + r], fill=col)
    add(im, lay)
    return finish(im, w, h)


# ---------------------------------------------------------------- D-Pad
def rot(pt, ang):
    a = math.radians(ang)
    x, y = pt
    return (x * math.cos(a) - y * math.sin(a), x * math.sin(a) + y * math.cos(a))


def dpad():
    w = h = 120
    im = new(w, h)
    gray = (92, 92, 92, 255)
    cells = {0: (59.5, 18.5), 90: (100.5, 59.5), 180: (59.5, 100.5), 270: (18.5, 59.5)}
    lay = layer(im)
    d = ImageDraw.Draw(lay)
    for ang, (cx, cy) in cells.items():
        sq = rounded_poly(
            [(cx - 18, cy - 18), (cx + 18, cy - 18), (cx + 18, cy + 18), (cx - 18, cy + 18)],
            [5, 5, 5, 5])
        outline(d, sq, 1.8, gray)
        pent = [(-11.5, 10.5), (-11.5, -2.5), (0, -12), (11.5, -2.5), (11.5, 10.5)]
        pent = [rot(p, ang) for p in pent]
        pent = [(cx + x, cy + y) for x, y in pent]
        outline(d, rounded_poly(pent, [1.5, 1.5, 2.5, 1.5, 1.5], 8), 1.7, gray)
    add(im, lay)
    dots = layer(im)
    dd = ImageDraw.Draw(dots)
    for ang, (cx, cy) in cells.items():
        ox, oy = rot((0, 1.0), ang)
        circle(dd, cx + ox, cy + oy, 2.3, fill=(255, 255, 255, 255))
    glow(im, dots, 2.4, 1.6)
    add(im, dots)
    return finish(im, w, h)


# ---------------------------------------------------------------- START
def start_button():
    w, h = 45, 32
    im = new(w, h)
    sh = layer(im)
    ImageDraw.Draw(sh).ellipse(P([(0.5, 1.5), (44.5, 30.5)])[0] + P([(0.5, 1.5), (44.5, 30.5)])[1],
                                fill=(0, 0, 0, 50))
    add(im, sh)
    el = layer(im)
    ImageDraw.Draw(el).ellipse([1 * D, 2 * D, 44 * D, 30 * D], fill=(0, 0, 0, 136))
    add(im, el)
    f = font(8.2, "Bold")
    tl = layer(im)
    d = ImageDraw.Draw(tl)
    # ajusta largura do texto para ~30px
    wtxt = d.textlength("START", font=f) / D
    scale = 30.0 / wtxt
    f = font(8.2 * scale, "Bold")
    text_c(d, 22.5, 16 + 8.2 * scale / 2, "START", f, (255, 255, 255, 255))
    add(im, tl)
    return finish(im, w, h)


# ---------------------------------------------------------------- Gatilhos
def shoulder_top(letter):
    w, h = 80, 40
    im = new(w, h)
    sh = layer(im)
    ImageDraw.Draw(sh).ellipse([3 * D, 3 * D, 77 * D, 37 * D], fill=(0, 0, 0, 40))
    add(im, sh)
    el = layer(im)
    ImageDraw.Draw(el).ellipse([4 * D, 4 * D, 76 * D, 36 * D], fill=(2, 0, 2, 116))
    add(im, el)
    f = font(15.5, "Regular")
    tl = layer(im)
    text_c(ImageDraw.Draw(tl), 40, 20 + 15.5 / 2, letter, f, (255, 255, 255, 255))
    add(im, tl)
    return finish(im, w, h)


def shoulder_bottom(letter, mirror):
    w, h = 80, 40
    im = new(w, h)
    pts = [(1.5, 4.5), (22, 4.5), (78.5, 19.5), (78.5, 36), (1.5, 36)]
    rad = [2.8, 18, 8, 7, 2.8]
    if mirror:
        pts = [(w - x, y) for x, y in pts]
    poly = rounded_poly(pts, rad)
    lay = layer(im)
    outline(ImageDraw.Draw(lay), poly, 2.0, (255, 255, 255, 255))
    glow(im, lay, 1.0, 0.45)
    add(im, lay)
    f = font(15.5, "Regular")
    tl = layer(im)
    x = (w - 12) if mirror else 12
    text_c(ImageDraw.Draw(tl), x, 28.5, letter, f, (255, 255, 255, 255))
    add(im, tl)
    return finish(im, w, h)


def main(out):
    os.makedirs(out, exist_ok=True)
    items = {
        "ab_buttons": ab_buttons(),
        "analog_stick": analog_stick(),
        "analog_stick_thumb": analog_thumb(),
        "c_buttons": c_buttons(),
        "dpad": dpad(),
        "start_button": start_button(),
        "tl_button_top": shoulder_top("L"),
        "tr_button_top": shoulder_top("R"),
        "tz_button_top": shoulder_top("Z"),
        "tl_button_bottom": shoulder_bottom("L", False),
        "tr_button_bottom": shoulder_bottom("R", True),
        "tz_button_bottom": shoulder_bottom("Z", False),
    }
    for name, im in items.items():
        im.save(os.path.join(out, name + ".png"), optimize=True)
        print(name, im.size)


if __name__ == "__main__":
    main(sys.argv[1] if len(sys.argv) > 1 else "hd_out")
