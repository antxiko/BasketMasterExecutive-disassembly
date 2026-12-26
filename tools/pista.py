#!/usr/bin/env python3
"""Las rutinas de pintar del juego, transcritas: hacen en una VRAM propia lo mismo que ellas, con los dibujos leidos de la cinta.

El emulador solo dice que se pinta y donde (que rutina se llama y con que registros y variables); los puntos salen de aqui. `distintos()`
cuenta los bytes de la VRAM que no coinciden con la del emulador, que ejecuta el juego de verdad.
"""
import os
import sys

AQUI = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, AQUI)
import formatos as F  # noqa: E402

FILAS, ANCHO, TAM = 14, 32, 0xE00


def prepara(h, w, dib, masc, corre):
    """0xB18E: una columna mas y el dibujo corrido `corre` puntos a la derecha; por la izquierda la mascara entra a unos."""
    if not corre:
        return w, dib, masc
    n = 8 * (w + 1)
    a = [(int.from_bytes(ln + b"\0", "big") >> corre).to_bytes(w + 1, "big") for ln in dib]
    b = [((int.from_bytes(ln + b"\xff", "big") >> corre) | ((1 << corre) - 1) << (n - corre)).to_bytes(w + 1, "big") for ln in masc]
    return w + 1, a, b


class Pista:
    """ganchos: las direcciones en las que se para el emulador, y la rutina de aqui que hace lo que va a hacer la del juego."""

    def __init__(self):
        self.vram = bytearray(0x4000)
        self.copia = bytearray(TAM)
        self.ganchos = {0xD255: self.pinta_cuadro, 0xD517: self.llena, 0xD529: self.numera, 0xD8EB: self.letra, 0xB1F2: self.pista_limpia,
                        0xB01C: self.pinta, 0xB1FE: self.a_la_pantalla, 0xA521: self.publico, 0xA8C8: self.la_r, 0xA4A8: self.lee,
                        0xA493: self.borra_jugador, 0xA1D1: self.a_cero, 0xA4F0: self.a_cero, 0xA8F4: self.amplia, 0xA0D0: self.cortina_trae,
                        0xA132: self.cortina_colorea, 0x9F48: self.casilla, 0x932A: self.fuerzas, 0x92E8: self.raya}
        self.registro = None                                           # si es una lista, apunta (reloj, direccion del dibujo, Y, X)

    def gancho(self, m, p):
        self.ganchos[p](m)

    def empieza(self, m):
        """Desde aqui: la VRAM y la copia, como las tiene el emulador."""
        self.vram[:] = bytes(m.vram)
        self.copia[:] = bytes(m.mem[0xC298:0xC298 + TAM])
        return self

    def presentacion(self):
        """0xCF08, con la tabla de nombres que deja SCREEN 2: la pantalla de carga entera."""
        self.vram[0:0x1800] = F.RAW["pantalla"][1][:0x1800]
        self.vram[0x1800:0x1B00] = bytes(range(256)) * 3
        for i, c in enumerate(F.RAW["pantalla"][1][0x1800:0x1B00]):
            self.vram[0x2000 + 8 * i:0x2008 + 8 * i] = bytes([c]) * 8
        return self

    # ---------------------------------------------------------------- las de la biblioteca
    def cuadro_en(self, y, x, alto, ancho, puntos, color):
        """0xD255: puntos (o None, si solo se colorea) por filas de `ancho` bytes."""
        for f in range(alto >> 3):
            v = ((y >> 3) + f) << 8 | x * 8
            for c in range(ancho):
                for k in range(8):
                    if puntos is not None:
                        self.vram[v + 8 * c + k & 0x3FFF] = puntos[(f * 8 + k) * ancho + c]
                    self.vram[0x2000 + v + 8 * c + k & 0x3FFF] = color

    def pinta_cuadro(self, m):
        y, x, alto, ancho = m.mem[0xD098], m.mem[0xD099], m.mem[0xD0A0], m.mem[0xD0A2]
        puntos = None
        if m.mem[0xD277] == 0xCD:                                      # 0x18 si solo se colorea (0xA75F)
            n = (alto >> 3) * 8 * ancho
            puntos = F.G(m.w(0xD09A), n) if m.z.l == 0x7E else bytes(n)
        self.cuadro_en(y, x, alto, ancho, puntos, m.mem[0xD1BC])

    def llena(self, m):
        z = m.z
        self.vram[z.hl:z.hl + z.bc] = bytes([z.a]) * z.bc

    def numera(self, m):
        z = m.z
        self.vram[z.hl:z.hl + z.bc] = bytes((z.a + i) & 255 for i in range(z.bc))

    def letra(self, m):
        if m.z.a >= 0x20:
            self.escribe(m.mem[0x4102], m.mem[0x4103], m.z.a, m.mem[0xD1BC])

    def escribe(self, fila, col, c, color):
        v = fila << 8 | col * 8
        self.vram[v:v + 8] = F.letra(c)
        self.vram[0x2000 + v:0x2008 + v] = bytes([color]) * 8

    # ---------------------------------------------------------------- la copia de la pantalla
    def pista_limpia(self, m=None):
        self.copia[:] = F.G(F.PISTA, TAM)

    def a_cero(self, m=None):
        self.copia[:] = bytes(TAM)

    def pinta(self, m):
        a, y, x = m.w(0xD09A), m.mem[0xD098], m.mem[0xD099]
        if self.registro is not None:
            self.registro.append((m.reloj, a, y, x))
        self.pinta_en(a, y, x)

    def pinta_en(self, a, y, x):
        """0xB01C: recorta, corre y pone con su mascara el dibujo de la direccion a."""
        h, w, dib, masc = F.dibujo(a)
        w, dib, masc = prepara(h, w, dib, masc, (x & 3) * 2)
        y = y - 256 if y >= 0x70 else y
        col = (x - 256 if x >= 128 else x) >> 2
        for i in range(h):
            if not 0 <= y + i < 112:
                continue
            for c in range(w):
                if 0 <= col + c < 32:
                    k = 32 * (y + i) + col + c
                    self.copia[k] = self.copia[k] & masc[i][c] | dib[i][c]

    def publico(self, m):
        a, d = m.z.hl, F.G(F.PUBLICO, 352)
        for i in range(32):
            self.copia[a + 32 * i:a + 32 * i + 11] = d[11 * i:11 * i + 11]

    def la_r(self, m):
        """0xA8C8: la R de la BIOS, en negativo, una vuelta si y otra no."""
        if (m.mem[0xD0CA] + 1) & 1:
            x = 0x1C if m.mem[0xD0CB] & 0x80 else 3
            for i, b in enumerate(bytes(m.rom[0x1E4F:0x1E57])):
                self.copia[0x100 + 32 * i + x] = ~b & 0xFF

    def lee(self, m):
        v = m.mem[0xB206] << 8
        for f in range(FILAS):
            for c in range(32):
                for k in range(8):
                    self.copia[(f * 8 + k) * 32 + c] = self.vram[v + f * 256 + c * 8 + k]
        self.copia[0] = 0

    def borra_jugador(self, m):
        for i in range(40):
            for c in range(5):
                k = m.z.de + 32 * i + c
                if k < TAM:
                    self.copia[k] = m.mem[0xA49F]

    # ---------------------------------------------------------------- a la VRAM
    def a_la_pantalla(self, m=None, fila=1):
        self.manda((m.mem[0xB206] if m else fila) << 8)

    def manda(self, v):
        for f in range(FILAS):
            for c in range(32):
                for k in range(8):
                    self.vram[v + f * 256 + c * 8 + k] = self.copia[(f * 8 + k) * 32 + c]

    def amplia(self, m):
        """0xA8F4: 128 x 96 puntos de la copia, al doble."""
        o = 0x100 + m.w(0xA8F9)
        for y in range(96):
            for c in range(16):
                b = self.copia[o + 32 * y + c]
                doble = int("".join(x * 2 for x in format(b, "08b")), 2)
                for j, v in ((0, doble >> 8), (1, doble & 255)):
                    for h in (2 * y, 2 * y + 1):
                        self.vram[h >> 3 << 8 | (2 * c + j) * 8 | h & 7] = v

    def cortina_trae(self, m):
        c, der = m.z.c, m.mem[0xD0AC] & 0x80
        col = 0x31 - c if der else c - 0x12
        if col >= 32 or col < 0:
            return
        for f in range(1, 16):
            v = f << 8 | col * 8
            self.vram[0x2000 + v:0x2008 + v] = b"\x11" * 8
            if f < 15:
                for k in range(8):
                    self.vram[v + k] = self.copia[((f - 1) * 8 + k) * 32 + col]

    def cortina_colorea(self, m):
        c, der = m.z.c, m.mem[0xD0AC] & 0x80
        if c >= 0x21:
            return
        col = 0x20 - c if der else c - 1
        for f in range(1, 16):
            v = f << 8 | col * 8
            self.vram[0x2000 + v:0x2008 + v] = bytes([color_de_fila(f, col, m.mem[0x93E5])]) * 8

    def casilla(self, m):
        v = m.z.h << 8 | m.z.l * 8 | 5
        self.vram[v:v + 2] = bytes([m.z.c]) * 2

    def fuerzas(self, m):
        for i in range(11):
            v = 0x3000 + ((i + m.z.l) * 8 & 0xFF | 5)
            self.vram[v:v + 2] = b"\x71\x71"

    def raya(self, m):
        for c in range(32):
            self.vram[0xF00 + 8 * c] = 0xFF

    # ---------------------------------------------------------------- el cotejo
    def distintos(self, m):
        return sum(a != b for a, b in zip(self.vram, bytes(m.vram)))


def color_de_fila(f, col, cartel=0):
    """0xA145: el color de cada casilla de la pista (o, en los descansos, del cartel)."""
    if cartel:
        return 0x11 if f == 15 else 0x1A
    if f == 15:
        return 0xF1
    if f in (6, 7):
        return 0x1A if 4 <= col < 28 else 0x1F
    return 0x1F if f <= 8 else 0x17


class Rodaje:
    """Lo que hace el juego en un GIF: cada cuadro se pinta de la VRAM de Pista, y en cada vuelta se compara con la del emulador."""

    def __init__(self, m):
        self.m, self.p = m, Pista()
        self.distintos = self.cotejos = 0

    def rueda(self, que, donde, recorte=None, escala=2):
        import vdp
        from maquina import HZ, imagen
        m, p, g, cache = self.m, self.p.empieza(self.m), vdp.Gif(1000 / HZ), {}

        def cuadro(m):
            k = bytes(p.vram) + bytes(m.vr)
            if k != cache.get("k"):
                im = imagen(m.indices_de(p.vram))
                if recorte:
                    im = im.crop(recorte)
                cache["k"], cache["im"] = k, im.resize((im.width * escala, im.height * escala), 0)
            g.pon(cache["im"])

        def coteja(m):
            self.cotejos += 1
            self.distintos += p.distintos(m)
        for d in donde:
            p.ganchos[d] = coteja
        m.pintor, m.cada_cuadro = p, cuadro
        try:
            que()
        finally:
            m.pintor = m.cada_cuadro = None
            for d in donde:
                del p.ganchos[d]
        return g
