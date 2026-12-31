#!/usr/bin/env python3
"""Jugar una partida, solo con el teclado.

    p = Partida()       aprieta el espacio en la presentacion y se queda cuando la nave ya se puede mover
    p.juega()           hasta quedarse sin naves, o hasta la oleada que se diga; va apuntando en p.oleadas

El piloto no sabe por donde van a ir los enemigos: mira cuanto se han movido desde la vuelta anterior y cuenta con que sigan igual. De las bombas
si sabe el camino, porque es recto. Se aparta de lo que le vaya a dar y, si no hay peligro, se pone debajo de alguien.
"""
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from maquina import Maquina  # noqa: E402

MUEVE = 0x9229
PALANCA = {(0, 0): (), (0, -1): ("arriba",), (1, -1): ("arriba", "derecha"), (1, 0): ("derecha",), (1, 1): ("abajo", "derecha"), (0, 1): ("abajo",),
           (-1, 1): ("abajo", "izquierda"), (-1, 0): ("izquierda",), (-1, -1): ("arriba", "izquierda")}
NOMBRE = ("Sprizer", "Snowper", "Bombet", "Lemik", "Wonzak", "Striker", "Filex")


class Partida:
    def __init__(self, m=None, antes=0):
        m = self.m = m or Maquina()
        self.mira = lambda: None
        self.oleadas, self.antes = [], {}
        self.linea(150, 170)
        m.cuadros(40 + antes)
        self.aprieta("espacio", 600, 620)
        m.hasta(0x8DED, tope=2000)

    def linea(self, a, b, tope=9000):
        for _ in range(tope):
            if a <= self.m.linea() <= b:
                return
            self.m.cuadros(1)
            self.mira()
        raise AssertionError("esperando la linea %d, en la %d" % (a, self.m.linea()))

    def aprieta(self, tecla, a, b):
        self.m.pulsa(tecla)
        self.linea(a, b)
        self.m.pulsa()

    def b(self, a, n=1):
        return self.m.mem[a] if n == 1 else [self.m.mem[a + i] for i in range(n)]

    def ola(self):
        return (self.m.w(0xEA20) - 0x8B4E) // 11 + 1

    def cosas(self):
        """[(x, y, dx, dy, es bomba)] de todo lo que mata, con lo que se mueve por vuelta."""
        b, r, ahora = self.b, [], {}
        for k in range(8):
            if b(0xE800 + k) & 0x80 and b(0xE810 + k) != 0xC0:
                ahora["e", k] = b(0xE808 + k), b(0xE810 + k)
        for k in range(6):
            if b(0xE900 + k):
                ahora["m", k] = b(0xE90C + k), b(0xE918 + k)
        for k, (x, y) in ahora.items():
            a, c = self.antes.get(k, (x, y))
            dx, dy = x - a, (y - c + 128) % 256 - 128
            r.append((x, y if y < 0xF0 else y - 256, dx / 2 if abs(dx) < 20 else 0, dy / 2 if abs(dy) < 20 else 0, False))
        self.nuevo = ahora
        for k in range(8):
            if b(0xE882 + k):
                d = b(0xE8D2 + k)
                r.append((b(0xE892 + k), b(0xE8A2 + k), (d - 256 if d > 127 else d) / 2, 2, True))
        return r

    @staticmethod
    def choca(x, y, a, c, bomba, m):
        if bomba:
            return x - m < a < x + 16 + m and y + 2 - m < c < y + 17 + m
        return abs(a - x) < 14 + m and -5 - m < c - y < 16 + m

    def peligro(self, i, j, cosas, x0, y0):
        """En cuantas vueltas le dan si va hacia (i, j) durante t vueltas y se para, para el mejor t."""
        mejor = 0
        for sigue in (4, 12, 24):
            x, y, cuando = x0, y0, 40
            for t in range(1, 34):
                if t <= sigue:
                    x, y = min(0xE0, max(0x18, x + 2 * i)), min(0xA8, max(0x6E, y + 2 * j))
                if any(self.choca(x, y, a + dx * t, c + dy * t, bo, 1 if t < 8 else 3) for a, c, dx, dy, bo in cosas):
                    cuando = t
                    break
            mejor = max(mejor, cuando)
        return mejor

    def piensa(self):
        x, y = self.b(0xEA0D), self.b(0xEA0E)
        cosas = self.cosas()
        blancos = [c for c in cosas if not c[4]]
        meta = min(blancos, key=lambda c: abs(c[0] + 12 * c[2] - x) + (0 if c[1] < y - 20 else 200))[0:3] if blancos else (0x70, 0, 0)
        quiero = meta[0] + 12 * meta[2]

        def nota(d):
            i, j = d
            p = self.peligro(i, j, cosas, x, y)
            nx, ny = x + 2 * i, y + 2 * j
            borde = (abs(nx - 0x78) > 80) * 3
            return -min(p, 40) * 10 + abs(nx + 6 * i - quiero) / 12 + abs(ny - 0x9C) / 8 + borde
        return min(PALANCA, key=nota)

    def juega(self, hasta=99, tope=2000000):
        m, b, ola, n, puntos = self.m, self.b, None, 0, 0
        naves = b(0xEA19)
        for _ in range(tope):
            q = m.hasta(MUEVE, 0x9022, 0x8F3B, tope=1)
            self.mira()
            if q is None:
                if m.linea() != 610:
                    break
                continue
            if q == 0x8F3B:
                self.oleadas.append((self.ola(), m.w(0xEA15) * 100, b(0xEA19)))
                if self.ola() >= hasta:
                    return self.oleadas
                continue
            if q == 0x9022:
                self.oleadas.append(("muere", m.w(0xEA15) * 100, b(0xEA19)))
                m.pulsa()
                continue
            if b(0xEA2A):
                m.pulsa()
                continue
            n += 1
            if n % 2:
                d = self.piensa()
                self.antes = self.nuevo
                m.pulsa(*PALANCA[d], *(["espacio"] if n % 8 < 4 else []))
        m.pulsa()
        return self.oleadas
