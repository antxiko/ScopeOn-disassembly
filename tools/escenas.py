#!/usr/bin/env python3
"""Todas las imagenes y los sonidos, de una pasada. Los dibujos salen de la ROM; lo demas, del cartucho en marcha y jugado solo con el
teclado.
Deja en work/medidas.json lo que cuenta la web.   Uso: escenas.py <carpeta de imagenes> <carpeta de sonidos>"""
import json
import os
import sys

AQUI = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, AQUI)
import numpy as np  # noqa: E402
import partida as J  # noqa: E402
import psg_sintesis as ps  # noqa: E402
import vdp  # noqa: E402
from maquina import ROM, Maquina, imagen  # noqa: E402
from PIL import Image, ImageDraw, ImageFont  # noqa: E402

CAR = sys.argv[1] if len(sys.argv) > 1 else "work/web/img"
SON = sys.argv[2] if len(sys.argv) > 2 else "work/web/audio"
MED = {}
CPU = 3579545.0


def gif(t, nombre, corte=None, escala=1, pausa=0):
    ims, cu = [], []
    for c, ix in t:
        im = imagen(ix)
        im = im.crop(corte) if corte else im
        im = im.resize((im.width * escala, im.height * escala), Image.NEAREST) if escala > 1 else im
        if ims and ims[-1].tobytes() == im.tobytes():
            continue
        ims.append(im)
        cu.append(c)
    cu.append(t[-1][0] + 2)
    ms = [10 * max(2, round(b * 100 / 60) - round(a * 100 / 60)) for a, b in zip(cu, cu[1:])]
    ms[-1] += pausa
    p = os.path.join(CAR, nombre + ".gif")
    ims[0].save(p, save_all=True, append_images=ims[1:], duration=ms, loop=0, optimize=False, disposal=1)
    print("%-16s %4d imagenes %5.1f s %5d KB" % (nombre, len(ims), sum(ms) / 1000, os.path.getsize(p) // 1024), flush=True)


def png(m, nombre, corte=None, escala=2):
    im = imagen(m.indices())
    im = im.crop(corte) if corte else im
    im.convert("RGB").resize((im.width * escala, im.height * escala), Image.NEAREST).save(os.path.join(CAR, nombre + ".png"))


def onda(ev, ini, fin):
    """Los registros del PSG, escritos cada uno en su momento, a sonido."""
    reg, cuadros, k = [0] * 16, [], 0
    reg[7] = 0xBF
    paso = CPU / 240
    for q in range(int((fin - ini) / paso) + 1):
        c = {}
        while k < len(ev) and ev[k][0] < ini + (q + 1) * paso:
            if ev[k][1] < 16:
                c[ev[k][1]] = ev[k][2]
            k += 1
        cuadros.append(sorted(c.items()))
    return ps.sintetiza(cuadros, 240, {7: 0xB8})


def graba(m, nombre, corre):
    m.sonidos()
    a, antes = m.reloj, [(m.reloj, r, m.psg[r]) for r in range(14) if r != 13]      # como estaban los registros
    corre()
    o = onda(antes + m.sonidos(), a, m.reloj)
    ps.a_mp3(o, os.path.join(SON, nombre + ".mp3"))
    print("%-16s %5.1f s  maximo %.2f" % (nombre, len(o) / ps.MUESTREO, float(np.abs(o).max())), flush=True)


class Cinta:
    """Lo que se va viendo, de dos en dos cuadros, para un GIF."""
    def __init__(self, m=None):
        self.m, self.t = m, []

    def __call__(self):
        if self.m and (not self.t or self.m.cuadro - self.t[-1][0] >= 2):
            self.t.append((self.m.cuadro, self.m.indices()))


def enemigos():
    """Los ocho pasos de cada uno, con su color, y la nave."""
    w = Image.new("RGB", (8 * 36 + 8, 8 * 38 + 4), (0, 0, 0))

    def pinta(a, x0, y0, c):
        for y in range(16):
            for x in range(16):
                if ROM[a + y + 16 * (x // 8)] >> (7 - x % 8) & 1:
                    w.paste(tuple(vdp.PALETA[c]), (x0 + 2 * x, y0 + 2 * y, x0 + 2 * x + 2, y0 + 2 * y + 2))
    for t, c in enumerate((9, 7, 10, 9, 10, 11, 6)):
        for k in range(8):
            if t == 6:
                pinta(0x3E00 + 32 * (k % 4), 6 + 36 * k, 4 + 38 * t, 6)
                pinta(0x3E00 + 32 * (k % 4 + 4), 6 + 36 * k, 4 + 38 * t, (13, 7, 11, 5)[k % 4])
            else:
                pinta(0x3800 + 256 * t + 32 * k, 6 + 36 * k, 4 + 38 * t, c)
    pinta(0x2CDF, 6, 4 + 38 * 7, 15)
    pinta(0x2CDF + 32, 6, 4 + 38 * 7, 6)
    for k in range(4):
        pinta(0x2CDF + 64 + 32 * k, 42 + 36 * k, 4 + 38 * 7, 9)
    w.save(os.path.join(CAR, "enemigos.png"))


def presentacion():
    m = Maquina()
    p = J.Partida.__new__(J.Partida)
    p.m, p.mira = m, lambda: None
    p.linea(150, 170)
    c = Cinta(m)
    p.mira = lambda: c() if len(c.t) < 1500 else None
    p.linea(300, 310, 9000)
    t = c.t[::3]
    gif(t, "presentacion")
    p.linea(310, 310)
    c = Cinta(m)
    p.mira = c
    for _ in range(420):
        m.cuadros(1)
        c()
    gif(c.t, "demostracion")
    MED["presentacion"] = t[-1][0] - t[0][0]


def oleadas():
    """Jugadas del tiron; se graban las que interesan."""
    quiero = {1: "oleada_1", 6: "oleada_6", 7: "oleada_7", 10: "oleada_10", 26: "oleada_26"}
    for a in (0, 29, 13, 41):
        p = J.Partida(antes=a)
        m = p.m
        c = Cinta(m)
        ola = [0]

        def mira():
            n = p.ola()
            if n != ola[0]:
                if ola[0] in quiero and len(c.t) > 200:
                    gif(c.t[:460], quiero.pop(ola[0]))
                ola[0] = n
                c.t = []
            if n in quiero and len(c.t) < 460 and not m.mem[0xEA2A]:
                c()
        p.mira = mira
        p.juega()
        MED.setdefault("partidas", []).append([a, p.oleadas[-2][0], p.oleadas[-1][1]])
        print(MED["partidas"][-1], sorted(quiero), flush=True)


def muere():
    """La nave, quieta, hasta que le dan."""
    p = J.Partida(antes=5)
    m = p.m
    c = Cinta(m)
    while not m.mem[0xEA2A]:
        m.cuadros(1)
        c()
    k = m.cuadro
    for _ in range(330):
        m.cuadros(1)
        c()
    gif([x for x in c.t if x[0] > k - 150], "muere")
    m.mem[0xEA19] = 0
    while m.linea() == 610 and m.z.pc:
        m.cuadros(1)
        if m.cuadro > k + 9000:
            break
        if m.mem[0xEA19] == 0 and m.linea() != 610:
            break
    p.linea(610, 620)
    m.cuadros(30)
    png(m, "final")


def sonidos():
    m = Maquina()
    p = J.Partida.__new__(J.Partida)
    p.m, p.mira = m, lambda: None
    p.linea(120, 120)
    m.cuadros(3)
    graba(m, "presentacion", lambda: m.cuadros(60 * 40))
    p.linea(150, 280)
    p.aprieta("espacio", 600, 620)
    m.hasta(0x8DB6, tope=900)
    graba(m, "despegue", lambda: m.hasta(0x8EF1, tope=3000))
    e = m.guarda()
    for n, k in (("musica_1", 1), ("musica_2", 2), ("musica_3", 3), ("musica_4", 4)):
        m.recupera(e)
        z = m.z
        z.a, z.pc = k, 0xA322
        z.sp -= 2
        m.pw(z.sp, 0xEB00)                                               # y a dar vueltas vacias
        m.mem[0xEB00], m.mem[0xEB01] = 0x18, 0xFE
        graba(m, n, lambda: m.cuadros(60 * 10))
    p = J.Partida(antes=9)
    m = p.m
    hecho = set()

    def corre(n, t):
        hecho.add(n)
        graba(m, n, lambda: m.cuadros(t))
    x = {1: ("disparo", 25), 2: ("explosion", 25)}
    p.mira = lambda: None
    vueltas = 0
    while len(hecho) < 2 and vueltas < 40000:
        vueltas += 1
        q = m.hasta(J.MUEVE, tope=2)
        if q:
            d = p.piensa()
            p.antes = p.nuevo
            m.pulsa(*J.PALANCA[d], *(["espacio"] if vueltas % 8 < 4 else []))
        k = m.mem[0xEA28]
        if k in x and x[k][0] not in hecho and m.mem[0xEA27] > 10:
            corre(*x[k])
    while not m.mem[0xEA2A]:
        m.pulsa()
        m.cuadros(1)
    graba(m, "destruida", lambda: m.cuadros(200))


if __name__ == "__main__":
    for d in (CAR, SON):
        os.makedirs(d, exist_ok=True)
    que = sys.argv[3:] or ["enemigos", "presentacion", "muere", "sonidos", "oleadas"]
    if os.path.exists("work/medidas.json"):
        MED.update(json.load(open("work/medidas.json", encoding="utf-8")))
    for q in que:
        globals()[q]()
    json.dump(MED, open("work/medidas.json", "w", encoding="utf-8"), indent=1)
