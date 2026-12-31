"""El cartucho ejecutado. Hace falta la BIOS de un MSX1 japones (variable MSX_BIOS)."""
import os
import sys
import unittest

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(RAIZ, "tools"))
import partida as J  # noqa: E402


class Juego(unittest.TestCase):
    def test_unas_oleadas(self):
        p = J.Partida()
        self.assertEqual(p.b(0xEA19), 4)
        o = p.juega(hasta=6)
        self.assertEqual(o[-1][0], 6)
        self.assertGreater(o[-1][1], 0)

    def test_la_musica_tres_no_se_pide(self):
        """A322 recibe en A la musica: en cinco oleadas, nunca un 3."""
        p, pedidas = J.Partida(), []
        m = p.m
        ola = 0
        while ola < 6:
            q = m.hasta(0xA322, J.MUEVE, tope=300)
            if q == 0xA322:
                pedidas.append(m.z.a)
            elif q == J.MUEVE:
                d = p.piensa()
                p.antes = p.nuevo
                m.pulsa(*J.PALANCA[d])
                ola = p.ola()
                m.mem[0xEA23] = min(m.mem[0xEA23], 3)                   # oleadas cortas, para no tardar
                m.mem[0xEA19] = 4
        self.assertNotIn(3, pedidas)


if __name__ == "__main__":
    unittest.main()
