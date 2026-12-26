"""Lo que se puede comprobar con la cinta y los listados, sin emulador, numpy ni PIL. Antes, `make listado verify`."""
import contextlib
import hashlib
import io
import os
import re
import sys
import unittest

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(RAIZ, "tools"))
import formatos as F  # noqa: E402
import monta_cinta  # noqa: E402
import presupuesto  # noqa: E402
from modulos import MODULOS, SHA  # noqa: E402

CODIGO = {"pantalla": 1054, "mueve": 129, "juego": 4758}


def src(n):
    with open(os.path.join(RAIZ, "src", n), encoding="utf-8") as f:
        return f.read()


class Listado(unittest.TestCase):
    def test_la_cinta_sale_identica(self):
        t = monta_cinta.monta(os.path.join(RAIZ, "work", "monta"))
        self.assertEqual((len(t), hashlib.sha256(t).hexdigest()), (49011, SHA))

    def test_cada_listado_da_su_trozo(self):
        for m in MODULOS:
            with open(os.path.join(RAIZ, "work", "monta", m + ".bin"), "rb") as f, open(os.path.join(RAIZ, "work", m + ".raw"), "rb") as g:
                self.assertEqual(f.read(), g.read(), m)

    def test_nada_sin_explicar(self):
        s, viejo = io.StringIO(), sys.argv
        sys.argv = ["presupuesto.py", os.path.join(RAIZ, "work"), os.path.join(RAIZ, "src")]
        try:
            with contextlib.redirect_stdout(s):
                presupuesto.main()
        finally:
            sys.argv = viejo
        n = re.findall(r"(\d+) bytes: +(\d+) codigo, +(\d+) datos, +(\d+) sin", s.getvalue())
        self.assertEqual([tuple(map(int, x)) for x in n], [(10601, 1922, 8679, 0), (15968, 0, 15968, 0), (2880, 0, 2880, 0), (288, 235, 53, 0), (18529, 10502, 8027, 0)])

    def test_la_mitad_comentada(self):
        n = c = 0
        for m, cuantas in CODIGO.items():
            k = 0
            for ln in src(m + ".asm").split("\n"):
                x = re.match(r"^\t(?!defb|defw)[^;]*;[0-9a-f]{4}(.*)$", ln)
                if x:
                    k, c = k + 1, c + (";" in x.group(1))
            self.assertEqual(k, cuantas, m)
            n += k
        self.assertGreater(c / n, 0.5)

    def test_toda_rutina_llamada_tiene_nombre(self):
        for m in MODULOS:
            self.assertNotRegex(src(m + ".asm"), r"\tcall L_")

    def test_los_saltos_indirectos(self):
        """Uno en el juego (la lista de pintado) y uno en la biblioteca (los finales de escribir numeros, que el juego no usa)."""
        self.assertEqual([len(re.findall(r"\tjp \((?:hl|ix|iy)\)", src(m + ".asm"))) for m in CODIGO], [1, 0, 1])


class Cinta(unittest.TestCase):
    def test_los_textos_y_su_traduccion(self):
        with open(os.path.join(RAIZ, "tools", "traducciones.tsv"), encoding="utf-8") as f:
            t = [ln.rstrip("\n").split("\t") for ln in f][1:]
        self.assertGreater(len(t), 40)
        for a, original, ingles in t:
            d = F.G(int(a, 16), len(original) + 1)
            self.assertEqual(d[:-1].decode("ascii"), original)
            self.assertTrue(d[-1] in (0xFF, 0x2B) or original == "DiNaMiC")
            self.assertTrue(ingles)

    def test_el_bit_estropeado(self):
        self.assertEqual(F.G(0x9327, 3), bytes([0xC1, 0xAD, 0xA0]))    # en las demas ediciones, C3 AD A0

    def test_los_dibujos(self):
        """Setenta y cuatro, uno detras de otro y sin huecos."""
        a = F.DIBUJOS
        for n in range(74):
            self.assertEqual(F.direccion(n), a)
            h, w = F.G(a, 2)
            self.assertIn((h, w), {(32, 6), (40, 6), (16, 6), (24, 6), (8, 2)})
            a += 2 + h * w
        self.assertEqual(a, 0x774E)

    def test_los_dos_jugadores_solo_cambian_de_cabeza(self):
        """Los mismos cuerpos para los dos; las cabezas, dibujos seguidos."""
        for k in range(4):
            self.assertNotEqual(F.dibujo(F.direccion(12 * k + 10)), F.dibujo(F.direccion(12 * k + 11)))

    def test_el_nombre_del_msx(self):
        self.assertEqual(F.texto(0xA7F2).strip(), "MARTIN F.")

    def test_firma_y_ano(self):
        """Ni autores ni ano en letras: el (C) DINAMIC 1987 es un dibujo del rotulo."""
        for _, d in F.RAW.values():
            for t in (b"1987", b"1986", b"PROGRAM", b"DINAMIC"):
                self.assertNotIn(t, d)


class Barrido(unittest.TestCase):
    def test_ningun_nombre_de_otro_juego(self):
        malos = re.compile("trueno|grand ?national|gervasio|marsp|mar2r|butamaru|army|cartucho|consola", re.I)
        for c in ("src", "tests", "tools"):
            for n in os.listdir(os.path.join(RAIZ, c)):
                if n.endswith((".notes", ".entries", ".asm")) or n in PROPIOS:
                    with open(os.path.join(RAIZ, c, n), encoding="utf-8") as f:
                        self.assertIsNone(malos.search(f.read()), n)


PROPIOS = ("dos.py", "ediciones.py", "escenas.py", "formatos.py", "imagenes.py", "lecturas.py", "maquina.py", "maquina.c", "modulos.py",
           "monta_cinta.py", "partida.py", "pista.py", "prepara.py", "reglas.py", "sonidos.py", "traducciones.tsv", "test_juego.py")

if __name__ == "__main__":
    unittest.main()
