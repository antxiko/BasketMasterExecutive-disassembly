#!/usr/bin/env python3
"""Los datos de la cinta, por la direccion en la que los usa el juego, y sus formatos. No depende del emulador."""
import os
import sys

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(RAIZ, "tools"))
from modulos import MODULOS  # noqa: E402

RAW = {}
for _m in ("juego", "dibujos", "titulo", "pantalla"):
    with open(os.path.join(RAIZ, "work", _m + ".raw"), "rb") as _f:
        RAW[_m] = (MODULOS[_m][3], _f.read())

DIBUJOS, TABLA = 0x415A, 0x7760                                        # 74 dibujos con mascara
MARCADORES, TABLA_MARC, LISTA_MARC = 0x784A, 0x7ADC, 0x77F8
PRES, TABLA_PRES, GUION = 0xC298, 0xCC56, 0xCCE7
PISTA, PUBLICO = 0xB498, 0xB338
LETRAS = 0xD918                                                        # la letra de codigo 0 (en la cinta empiezan en la 0x20)
ROTULO = [(0xE740, 16, 0x41, 0), (0xE920, 40, 0x71, 2), (0xEDD0, 32, 0x41, 7), (0xF190, 8, 0x17, 11)]


def G(a, n):
    """n bytes de la cinta. El juego (tercer BIN) manda sobre la pantalla (primero), que pisa al cargarse."""
    for m in ("juego", "dibujos", "titulo", "pantalla"):
        o, d = RAW[m]
        if o <= a and a + n <= o + len(d):
            return d[a - o:a - o + n]
    raise ValueError("0x%04X+%d no esta en la cinta" % (a, n))


def P(a):
    d = G(a, 2)
    return d[0] | d[1] << 8


def direccion(n):
    return DIBUJOS + P(TABLA + 2 * n)


def dibujo(a):
    """(alto, ancho en bytes, [linea del dibujo], [linea de la mascara]) del que esta en a."""
    h, w = G(a, 2)
    w //= 2
    d = G(a + 2, h * w * 2)
    return h, w, [d[2 * w * y:2 * w * y + w] for y in range(h)], [d[2 * w * y + w:2 * w * y + 2 * w] for y in range(h)]


def texto(a, fin=0xFF):
    o = b""
    while G(a, 1)[0] != fin:
        o += G(a, 1)
        a += 1
    return o.decode("ascii")


def letra(c):
    return G(LETRAS + 8 * c, 8) if c != 0x7F else G(LETRAS + 8 * c, 1)


def guion():
    o, a = [], GUION
    while G(a, 1)[0] != 0xFF:
        o.append(tuple(G(a, 3)))
        a += 3
    return o
