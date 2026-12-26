#!/usr/bin/env python3
"""Las imagenes fijas y los GIF de los movimientos sueltos, dibujados desde los bytes de la cinta (tools/formatos.py) con las rutinas de pintar
transcritas (tools/pista.py). Aqui no se ejecuta el juego; tests/test_juego.py compara las pantallas con las suyas.

    imagenes.py <carpeta de imagenes> <carpeta de GIF>"""
import os
import sys

from PIL import Image, ImageDraw

AQUI = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, AQUI)
import formatos as F  # noqa: E402
import reglas as R  # noqa: E402
import vdp  # noqa: E402
from pista import Pista, color_de_fila  # noqa: E402
from vdp import PALETA  # noqa: E402

MS_VUELTA = 133                                                        # lo que dura una vuelta (test 01)
FONDO = (96, 96, 112)


def pantalla(vram):
    """SCREEN 2 con la tabla de nombres en orden, borde negro."""
    im = Image.new("RGB", (256, 192))
    px = im.load()
    for v in range(0x1800):
        f, c, k = v >> 8, v >> 3 & 31, v & 7
        b, col = vram[v], vram[0x2000 + v]
        for x in range(8):
            t = col >> 4 if b >> (7 - x) & 1 else col & 15
            px[c * 8 + x, f * 8 + k] = PALETA[t] if t else (0, 0, 0)
    return im


class Hoja(Pista):
    def colorea(self, y, x, alto, ancho, color):
        self.cuadro_en(y, x, alto, ancho, None, color)

    def escribe_en(self, fila, col, texto, color=0xF1):
        for i, c in enumerate(texto):
            self.escribe(fila, col + i, ord(c), color)

    def borra(self, color):
        self.vram[0:0x1800] = bytes(0x1800)
        self.vram[0x2000:0x3800] = bytes([color]) * 0x1800
        return self

    def dibujo(self, n, y, x):
        self.pinta_en(F.direccion(n), y & 255, x & 255)

    def jugador(self, cual, y, x, mira, paso=1, balon=False, parado=False):
        """0x95A1, en el suelo: el cuerpo y la cabeza. Los pasos de correr son los mismos con balon y sin el; parado y botando, otros."""
        k = F.G(0x9446 if parado else 0x9442, 4)[paso & 3]
        g = 0 if mira == 4 else 12 if mira == 12 else 24 if mira == 3 else 36
        self.dibujo(k + (3 if balon else 0) + g, y - 28, x)
        self.dibujo(10 + g + (cual == 1), y + (0xDB if parado else F.G(0x944A + k, 1)[0]) - 256, x)


def presentacion():
    return Hoja().presentacion()


def menu(nivel=0):
    h = Hoja().borra(0xF1)
    for a, alto, color, fila in F.ROTULO:
        h.cuadro_en(fila * 8, 1, alto, 30, F.G(a, alto * 30), color)
    h.colorea(0, 17, 16, 2, 0x81)
    for x in (1, 30):
        h.colorea(16, x, 40, 1, 0x17)
        h.colorea(56, x, 32, 1, 0x17)
    h.colorea(96, 1, 96, 30, 0x17)
    h.cuadro_en(96, 6, 88, 20, bytes(88 * 20), 0xF1)
    a = 0xA797
    t = []
    while len(t) < 5:
        t.append(F.texto(a))
        a += len(t[-1]) + 1
    for fila, x in zip((13, 15, 17, 19, 21), t):
        h.escribe_en(fila, 8, x)
    h.escribe_en(17, 8 + len(t[2]), F.texto((0xA7DA, 0xA7E2, 0xA7EA)[nivel]))
    return h


def marcadores(h):
    a = F.LISTA_MARC
    while F.G(a, 1)[0] != 0xFF:
        x, fila, n = F.G(a, 3)
        d = F.MARCADORES + F.P(F.TABLA_MARC + 2 * n)
        alto, ancho = F.G(d, 2)
        h.cuadro_en(fila * 8, x, alto, ancho, F.G(d + 2, alto * ancho), 0x51)
        a += 3
    for col in (1, 20):
        for i in range(11):
            v = 0x3000 + (col + i) * 8 + 5
            h.vram[v:v + 2] = b"\x71\x71"
            h.vram[v - 0x2000:v - 0x1FFE] = b"\xee\xee"
    return h


def nombre(h, columna, texto, color=0xF1):
    h.escribe_en(20, columna, texto, color)


def pista(colores=True, reloj="5:00", nombres=(None, None), puntos=(0, 0), faltas=(0, 0)):
    """La pista vacia con las redes y los marcadores, como al empezar."""
    h = marcadores(Hoja().borra(0x11))
    h.pista_limpia()
    h.dibujo(0x3E, 24, 4)
    h.dibujo(0x43, 24, 112)
    h.a_la_pantalla()
    for f in range(1, 16):
        for c in range(32):
            v = 0x2000 + f * 256 + c * 8
            h.vram[v:v + 8] = bytes([color_de_fila(f, c)]) * 8
    h.raya(None)
    h.escribe_en(17, 14, F.texto(0x9348))
    h.escribe_en(20, 14, reloj)
    for k, col in ((0, 1), (1, 20)):
        for n in range(5):
            h.escribe(18, col + n, 0x31 + n, 0x91 if n < faltas[k] else 0xF1)
        h.escribe_en(18, col + 7, "%03d" % puntos[k], 0xA1)
        nombre(h, col, nombres[k] or F.texto((0x9452, 0x945E)[k]))
    return h


def suelto(n, escala=4, tinta=(0, 0, 0), papel=(255, 255, 255)):
    h, w, d, m = F.dibujo(F.direccion(n))
    im = Image.new("RGB", (w * 8, h), FONDO)
    for y in range(h):
        for x in range(w * 8):
            a, b = d[y][x >> 3] >> (7 - (x & 7)) & 1, m[y][x >> 3] >> (7 - (x & 7)) & 1
            if a or not b:
                im.putpixel((x, y), papel if a else tinta)
    return im.resize((im.width * escala, im.height * escala), 0)


def tapiz(ims, cols, sep=8, fondo=FONDO, nombres=None):
    w, h = max(i.width for i in ims) + sep, max(i.height for i in ims) + sep + (12 if nombres else 0)
    o = Image.new("RGB", (w * cols + sep, h * ((len(ims) + cols - 1) // cols) + sep), fondo)
    dr = ImageDraw.Draw(o)
    for k, i in enumerate(ims):
        x, y = sep + k % cols * w, sep + k // cols * h
        o.paste(i, (x, y))
        if nombres:
            dr.text((x, y + h - sep - 12), nombres[k], fill=(255, 255, 255))
    return o


def en_la_pista(pinta, recorte=None, escala=3, cartel=False):
    """pinta(h) sobre la pista, con sus colores, recortado."""
    h = pista()
    h.pista_limpia()
    pinta(h)
    h.a_la_pantalla()
    im = pantalla(h.vram)
    if recorte:
        im = im.crop(recorte)
    return im.resize((im.width * escala, im.height * escala), 0)


def movimiento(cuerpos, recorte, escala=3):
    """Una vuelta por imagen."""
    g = vdp.Gif(MS_VUELTA)
    for p in cuerpos:
        g.pon(en_la_pista(p, recorte, escala))
    return g


def bits(datos, ancho, alto, color=(0, 0, 0), papel=(255, 255, 255), escala=3):
    im = Image.new("RGB", (ancho * 8, alto), papel)
    for y in range(alto):
        for x in range(ancho * 8):
            if datos[y * ancho + (x >> 3)] >> (7 - (x & 7)) & 1:
                im.putpixel((x, y), color)
    return im.resize((im.width * escala, im.height * escala), 0)


def mapa_de_tiro(escala=6):
    """Desde donde entra un tiro de J1: la probabilidad soltando en el quinto paso, con las fuerzas y la punteria del principio."""
    o = Image.new("RGB", (116 * escala, 46 * escala), FONDO)
    d = ImageDraw.Draw(o)
    n = {"mate": 0, "seguro": 0, "nunca": 0, "dos": 0, "tres": 0, "sitios": 0}
    for y in range(65, 111):
        lo, hi = R.limites(y)
        for x in range(lo, hi + 1):
            n["sitios"] += 1
            v = R.valor(y, x, True)
            p = R.probabilidad(R.dificultad(y, x, True, 5, 22, 25))
            n["dos" if v == 2 else "tres"] += 1
            if R.mate(y, x, True, 22):
                c = (212, 82, 77)
                n["mate"] += 1
            else:
                n["seguro"] += p == 1
                n["nunca"] += p == 0
                b = (60, 180, 90) if v == 2 else (80, 110, 240)
                c = tuple(int(30 + (k - 30) * p) for k in b)
            d.rectangle((x * escala, (y - 65) * escala, x * escala + escala - 1, (y - 65) * escala + escala - 1), fill=c)
    return o, n


def imagenes(d):
    os.makedirs(d, exist_ok=True)

    def g(n, im, escala=1):
        if escala > 1:
            im = im.resize((im.width * escala, im.height * escala), 0)
        im.save(os.path.join(d, n + ".png"))
        print("  %-28s %d x %d" % (n + ".png", im.width, im.height))
    g("presentacion", pantalla(presentacion().vram), 3)
    g("menu", pantalla(menu().vram), 3)
    g("rotulo", pantalla(menu().vram).crop((8, 0, 248, 96)), 3)
    g("pista", pantalla(pista().vram), 3)
    g("pista_sola", bits(F.G(F.PISTA, 0xE00), 32, 112))
    g("grada", bits(F.G(F.PISTA + 32 * 8, 32 * 32), 32, 32))
    g("publico_en_pie", bits(F.G(F.PUBLICO, 352), 11, 32, escala=5))
    g("dibujos", tapiz([suelto(n) for n in range(74)], 12, nombres=["%02X" % n for n in range(74)]))
    pr = [F.PRES + F.P(F.TABLA_PRES + 2 * i) for i in range(15)]
    g("presentacion_dibujos", tapiz([bits(F.G(a + 2, F.G(a, 1)[0] * F.G(a + 1, 1)[0]), F.G(a + 1, 1)[0], F.G(a, 1)[0], (255, 255, 255) if i > 2 else PALETA[8], (0, 0, 0)) for i, a in enumerate(pr)], 5))
    ma = [F.MARCADORES + F.P(F.TABLA_MARC + 2 * i) for i in range(5)]
    g("marcador_piezas", tapiz([bits(F.G(a + 2, F.G(a, 1)[0] * F.G(a + 1, 1)[0]), F.G(a + 1, 1)[0], F.G(a, 1)[0], PALETA[5], (0, 0, 0), 4) for a in ma], 5))
    letras = Hoja().borra(0x11)
    for i in range(95):
        letras.escribe(1 + i // 16 * 2, i % 16 * 2, 32 + i, 0xF1)
    g("letras", pantalla(letras.vram).crop((0, 0, 256, 104)), 3)
    # los avisos, en su sitio
    a, t = 0x946A, []
    while len(t) < 6:
        t.append(F.texto(a))
        a += len(t[-1]) + 1
    for n, x in zip(("dobles", "personal", "fuera", "canasta", "campo_atras"), t[1:]):
        h = pista(nombres=(F.texto(0x9452), F.texto(0x945E)))
        h.escribe_en(20, 1, x, 0x91)
        g("aviso_" + n, pantalla(h.vram).crop((0, 128, 256, 176)), 3)
    g("marcador", pantalla(pista(reloj="0:42", puntos=(48, 36), faltas=(2, 4)).vram).crop((0, 128, 256, 176)), 3)
    im, n = mapa_de_tiro()
    g("mapa_de_tiro", im)
    print("   ", n)
    for k, cual in ((1, "j1"), (2, "j2")):
        ims = []
        for mira in (4, 12, 3, 1):
            for bal, paso, par in ((False, 0, False), (False, 1, False), (False, 2, False), (True, 0, False), (True, 1, False), (True, 2, False), (True, 1, True), (True, 3, True)):
                ims.append(en_la_pista(lambda h: h.jugador(k, 84, 60, mira, paso, bal, par), (108, 40, 156, 96)))
        g("posturas_" + cual, tapiz(ims, 8))
    g("balon", tapiz([suelto(0x48, 12), suelto(0x49, 12)], 2))


def gifs(d):
    os.makedirs(d, exist_ok=True)

    def g(n, gif):
        gif.guarda(os.path.join(d, n + ".gif"))
        print("  %-28s %d imagenes, %.1f s" % (n + ".gif", len(gif), sum(gif.durs) / 1000))
    sitios = ((4, 30), (12, 52), (3, 74), (1, 96))
    for n, balon, parado in (("corre_sin_balon", False, False), ("corre_con_balon", True, False), ("parado_botando", True, True)):
        def paso(p):
            def f(h):
                for mira, x in sitios:
                    h.jugador(1, 72, x - 10, mira, p, balon, parado)
                    h.jugador(2, 109, x - 10, mira, p, balon, parado)
            return f
        g(n, movimiento([paso(p) for p in range(4)], (24, 38, 240, 124)))

    reds = lambda n: [0x3E] * 4 + [0x3F, 0x40, 0x41, 0x42] if n else [0x43] * 4 + [0x44, 0x45, 0x46, 0x47]  # noqa: E731
    for n, x, nombre_ in ((1, 4, "red_izquierda"), (0, 112, "red_derecha")):
        g(nombre_, movimiento([lambda h, k=k: h.dibujo(k, 24, x) for k in reds(n)], (0, 20, 48, 64) if n else (208, 20, 256, 64), 5))

    def publico(k):
        def f(h):
            if k:
                for o in (0x105, 0x110):
                    for i in range(32):
                        h.copia[o + 32 * i:o + 32 * i + 11] = F.G(F.PUBLICO + 11 * i, 11)
        return f
    g("publico", movimiento([publico(0), publico(1)], (0, 8, 256, 72), 2))


if __name__ == "__main__":
    imagenes(sys.argv[1] if len(sys.argv) > 1 else "work/web/imagenes")
    gifs(sys.argv[2] if len(sys.argv) > 2 else "work/web/gif")
