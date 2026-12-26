#!/usr/bin/env python3
"""De los bloques de la cinta (work/cinta, de tools/tsx_parse.py) a los binarios de cada listado (work/<modulo>.raw), comprobando que
las cabeceras son las que dice tools/modulos.py. Guarda en src/cinta.json los parametros de cada bloque del TSX (pausas, pilotos,
metadatos del volcado), que hacen falta para volver a montar la cinta."""
import json
import os
import struct
import sys

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(RAIZ, "tools"))
from modulos import BASIC, FICHEROS, MODULOS  # noqa: E402


def main():
    w = os.path.join(RAIZ, "work")

    def lee(b):
        with open(os.path.join(w, "cinta", b), "rb") as f:
            return f.read()
    assert lee("block05.raw") == BASIC.encode().ljust(256, b"\x1a"), "el cargador"
    for fich, (nombre, bloque, carga, arranque, partes) in FICHEROS.items():
        d = lee(bloque)
        assert struct.unpack("<3H", d[:6]) == (carga, carga + len(d) - 7, arranque), fich
        d, i = d[6:], 0
        for m in partes:
            _, desp, n, org = MODULOS[m]
            assert desp == i, m
            with open(os.path.join(w, m + ".raw"), "wb") as f:
                f.write(d[i:i + n])
            print("  %-8s en la cinta 0x%04X, se usa en 0x%04X-0x%04X  %5d bytes" % (m, carga + i, org, org + n - 1, n))
            i += n
        assert i == len(d), fich
    with open(os.path.join(w, "cinta", "manifest.json"), encoding="utf-8") as f:
        man = json.load(f)
    with open(os.path.join(RAIZ, "src", "cinta.json"), "w", encoding="utf-8", newline="\n") as f:
        json.dump(man, f, indent=1)
        f.write("\n")


main()
