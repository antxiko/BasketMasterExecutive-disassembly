#!/usr/bin/env python3
"""Compara los tres BIN de esta cinta con los de otras ediciones, byte a byte y listado a listado.

    ediciones.py <carpeta de los volcados MSX1>      (solo lectura; no se distribuyen)
"""
import glob
import os
import re
import struct
import sys

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(RAIZ, "tools"))
from modulos import MODULOS  # noqa: E402
CAS = bytes.fromhex("1FA6DEBACC137D74")
QUIENES = [("FERPECT (.cas)", "*FERPECT*/*Basket Master - Exec*.cas"), ("ALT [a] (.cas)", "*[[]ALT*/*Basket Master - Exec*)[[]a]*.cas"),
           ("ALT English edition (.cas)", "*[[]ALT*/*Basket Master - Exec*English*.cas"), ("TSX Ibsa", "*[[]TSX*/*Basket Master - Exec*Ibsa*.tsx"),
           ("TSX Imagine", "*[[]TSX*/Basket Master (1987)*Imagine*.tsx"),
           ("Multi Sports", "*Compilations*/Multi Sports*Side B*Basket*.cas")]


def bloques(ruta):
    with open(ruta, "rb") as f:
        d = f.read()
    if d[:7] == b"ZXTape!":
        i, o = 10, []
        while i < len(d):
            t = d[i]
            i += 1
            if t == 0x4B:
                n = struct.unpack("<I", d[i:i + 4])[0]
                o.append(d[i + 16:i + 4 + n])
                i += 4 + n
            elif t == 0x35:
                i += 20 + struct.unpack("<I", d[i + 16:i + 20])[0]
            elif t == 0x32:
                i += 2 + struct.unpack("<H", d[i:i + 2])[0]
            elif t == 0x30:
                i += 1 + d[i]
            elif t == 0x12:
                i += 4
            elif t == 0x13:
                i += 1 + 2 * d[i]
            elif t == 0x20:
                i += 2
            elif t == 0x10:
                i += 4 + struct.unpack("<H", d[i + 2:i + 4])[0]
            else:
                raise SystemExit("bloque 0x%02X" % t)
        return o
    p = [m.start() for m in re.finditer(re.escape(CAS), d) if m.start() % 8 == 0] + [len(d)]
    return [d[a + 8:b] for a, b in zip(p, p[1:])]


def bines(ruta):
    """[(carga, final, arranque, bytes)] de los BIN de la cinta."""
    o, sig = [], False
    for b in bloques(ruta):
        if b[:10] == bytes([0xD0] * 10):
            sig = True
        elif sig:
            c, f, e = struct.unpack("<3H", b[:6])
            o.append((c, f, e, b[6:6 + f - c + 1]))
            sig = False
    return o


def main():
    base = sys.argv[1]
    mia = bines(os.path.join(RAIZ, "basketexec.tsx"))
    for nom, pat in QUIENES:
        for r in sorted(glob.glob(os.path.join(base, pat))):
            print("==", nom, "|", os.path.basename(r))
            suyos = bines(r)
            for i, (c, f, e, d) in enumerate(suyos):
                cand = [x for x in mia if x[0] == c and x[1] == f]
                if not cand:
                    print("  BIN %04X-%04X arranque %04X: %d bytes, no esta en la nuestra" % (c, f, e, len(d)))
                    continue
                m = cand[0][3]
                dif = [k for k in range(min(len(m), len(d))) if m[k] != d[k]]
                print("  BIN %04X-%04X arranque %04X, %d bytes de %d: %d distintos" % (c, f, e, len(d), len(m), len(dif)))
                if "-v" in sys.argv:
                    tr = []
                    for k in dif:
                        if tr and k - tr[-1][1] <= 3:
                            tr[-1][1] = k + 1
                        else:
                            tr.append([k, k + 1])
                    for a, b in tr[:60]:
                        ad = c + a
                        for mm, (fi, des, n, org) in MODULOS.items():
                            if {"pantalla": 0xB3B0, "graficos": 0x8534, "juego": 0x84D0}[fi] == c and des <= a < des + n:
                                ad = org + a - des
                                print("     %s %04X: %s -> %s" % (mm, ad, m[a:b].hex(" ")[:70], d[a:b].hex(" ")[:70]))
                    if len(tr) > 60:
                        print("     ... %d tramos" % len(tr))


if __name__ == "__main__":
    main()
