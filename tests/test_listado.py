"""Lo que el reensamblado no puede cazar. Sin numpy ni PIL ni BIOS: solo la ROM y el listado."""
import collections
import hashlib
import json
import os
import re
import sys
import unittest

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(RAIZ, "tools"))
import basic as B  # noqa: E402
import listado as L  # noqa: E402


def lee(*r):
    with open(os.path.join(RAIZ, *r), encoding="utf-8") as f:
        return f.read()


with open(os.path.join(RAIZ, "scopeon.rom"), "rb") as _f:
    ROM = _f.read()
ASM, NOTAS = lee("src", "scopeon.asm"), lee("src", "scopeon.notes")
INS = [(int(m.group(2), 16), ";" in m.group(3)) for m in re.finditer(r"^\t(?!def[bwms])([^;\n]+?)\s*;([0-9a-f]{4})(.*)$", ASM, re.M)]
DATOS = [(int(a, 16), int(b, 16)) for a, b in re.findall(r"^D 0x([0-9A-F]{4}) 0x([0-9A-F]{4})", NOTAS, re.M)]
LS = B.lineas(B.leido())[0]
TEXTO = {n: B.texto(b) for _, n, b in LS}


class Listado(unittest.TestCase):
    def test_la_rom(self):
        self.assertEqual(hashlib.sha1(ROM).hexdigest(), "c73d4c27aa2b0fb946e398323bd67d9e53c4f9ef")
        self.assertEqual((ROM[0x10] | ROM[0x11] << 8, ROM[0x3FF0:0x3FF9]), (0xBFF0, b"ASCII-MSX"))

    def test_cuarenta_por_ciento_comentado(self):
        self.assertGreaterEqual(100 * sum(c for _, c in INS), 40 * len(INS))

    def test_las_llamadas_tienen_nombre(self):
        self.assertEqual(re.findall(r"call (?:n?[zc],|p[oe]?,|m,)?L_[0-9A-F]{4}", ASM), [])

    def test_notas_en_su_sitio(self):
        donde, hay = [int(x, 16) for x in re.findall(r"^C 0x([0-9A-F]{4})", NOTAS, re.M)], {a for a, _ in INS}
        self.assertEqual([hex(d) for d in donde if d not in hay], [])
        self.assertEqual([hex(d) for d, n in collections.Counter(donde).items() if n > 1], [])

    def test_ni_un_byte_sin_explicar(self):
        dueno = bytearray(0x4000)
        for k, a, b in json.loads(lee("work", "scopeon.trace.json"))["blocks"]:
            if k == "c":
                dueno[a - 0x8000:b - 0x8000] = b"\x01" * (b - a)
        for a, b in DATOS:
            self.assertFalse(any(dueno[a - 0x8000:b - 0x8000]), hex(a))
            dueno[a - 0x8000:b - 0x8000] = b"\x02" * (b - a)
        self.assertEqual(dueno.count(0), 0)

    def test_el_basic_da_los_mismos_bytes(self):
        t = B.programa(lee("src", "scopeon.bas"))
        self.assertEqual((len(t), t), (2651, B.leido()[:len(t)]))
        self.assertEqual([n for n in TEXTO if n not in L.notas()[2]], [])

    def test_las_oleadas(self):
        """Cuarenta y nueve de once bytes, y vuelta a la 36."""
        n, a = 0, 0x0B4E
        while ROM[a] != 0x78:
            self.assertTrue(all(c <= 6 for c in ROM[a + 6:a + 8]))
            n, a = n + 1, a + 11
        self.assertEqual((n, a), (49, 0x0D69))
        self.assertEqual((0x8CCF - 0x8B4E) // 11 + 1, 36)

    def test_el_codigo_fuente(self):
        """El texto casa con las instrucciones de prepara_demo."""
        t = ROM[0x2F63:0x3000]
        self.assertIn(b"\tLD A,168\r\tLD (SHIPY),A\r\tLD A,111\r\tLD (SHIPX),A\r\tLD A,230\r\tLD (TMHIND),A", t)
        self.assertIn(bytes([0x3E, 168, 0x32, 0x0E, 0xEA, 0x3E, 111, 0x32, 0x0D, 0xEA, 0x3E, 230, 0x32, 0x1F, 0xEA]), ROM[0x11A9:0x1207])

    def test_la_musica_que_no_suena(self):
        """La cuenta vuelve a 0 al llegar a 3."""
        self.assertEqual(ROM[0x0EE5:0x0EF0].hex(), "3c3248eafe033804af3248")

    def test_los_saltos_sin_pisar(self):
        z = [y[0] for _, _, b in LS for _, y, _ in B.trozos(b) if y[0] in (0x0D, 0x0E) and len(y) == 3]
        self.assertEqual((z.count(0x0D), z.count(0x0E)), (14, 4))


if __name__ == "__main__":
    unittest.main()
