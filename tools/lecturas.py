#!/usr/bin/env python3
"""Que lee y que ejecuta el juego de la cinta, medido desde que arranca el tercer BIN: todas las escenas de tools/escenas.py, tres partidos enteros
ganados (uno por nivel), otro en el que J1 no se mueve y la pausa. Dice que zonas de datos (directivas D de src/*.notes) no se leen nunca y
que instrucciones no se ejecutan.

    lecturas.py        escribe work/lecturas.json"""
import json
import os
import re
import sys

AQUI = os.path.dirname(os.path.abspath(__file__))
RAIZ = os.path.dirname(AQUI)
sys.path.insert(0, AQUI)
import escenas as E  # noqa: E402
import partida as P  # noqa: E402
from maquina import VUELTA  # noqa: E402
from modulos import MODULOS  # noqa: E402


def recorre():
    r = E.Rodaje()
    m = r.m
    m.enciende()
    for a in range(65536):
        m.leido[a] = m.visto[a] = 0
    m.menu()
    for f in E.escenas(r).values():
        f()
    for nivel in (0, 1, 2):
        r.uno(nivel)
        P.juega(m)
    r.uno(1)
    P.juega(m, lambda e: "")
    r.uno()
    m.cuadros(30)
    m.toca("6", baja=20, sube=40)
    m.toca(" ", baja=20, sube=20)
    m.hasta(VUELTA)
    return bytes(m.visto), bytes(m.leido)


def main():
    visto, leido = recorre()
    zonas, sin, total = [], {}, {}
    for f in MODULOS:
        if f != "mueve":
            with open(os.path.join(RAIZ, "src", f + ".notes"), encoding="utf-8") as g:
                for ln in g:
                    k = re.match(r"D 0x(\w+) 0x(\w+) (\S+)", ln)
                    if k:
                        a, b = int(k.group(1), 16), int(k.group(2), 16)
                        zonas.append([k.group(3), a, b, sum(leido[a:b]), f])
        with open(os.path.join(RAIZ, "src", f + ".asm"), encoding="utf-8") as g:
            ins = [int(k.group(1), 16) for k in (re.match(r"^\t(?!def[bw])[^;]*;([0-9a-f]{4})\b", ln) for ln in g) if k]
        total[f], sin[f] = len(ins), [a for a in ins if not visto[a]]
    with open(os.path.join(RAIZ, "work", "lecturas.json"), "w", encoding="utf-8") as g:
        json.dump({"zonas": zonas, "instrucciones": total, "no_ejecutadas": sin}, g)
    for f in total:
        if total[f]:
            t = []
            for a in sin[f]:
                if t and a - t[-1][1] <= 4:
                    t[-1][1] = a
                else:
                    t.append([a, a])
            print("%s: %d instrucciones, %d no ejecutadas (%.1f %% ejecutadas)" % (f, total[f], len(sin[f]), 100 - 100 * len(sin[f]) / total[f]))
            print("   ", " ".join("%04X-%04X" % (a, b) for a, b in t))
    print("zonas de datos sin leer del todo:")
    for n, a, b, k, f in zonas:
        if k < b - a:
            print("  %-9s %04X-%04X %-28s %5d de %5d" % (f, a, b - 1, n, k, b - a))


if __name__ == "__main__":
    main()
