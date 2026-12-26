#!/usr/bin/env python3
"""Todo lo que suena, sacado de ejecutar el juego: lo que escribe en el PSG, con su momento, a tools/psg_sintesis.py; y los tres ruidos que hace
con el bit del altavoz del teclado (CHGSND), como la onda cuadrada que son.

    musica_menu            0x7EAF: la presentacion animada y el menu; nueve compases y vuelta a empezar
    musica_estadisticas    0x7EF9: el descanso y el final; diez compases, una vez
    bote                   0x7B76: el balon contra el suelo o contra el aro
    red                    0x7B51: el balon por la red
    publico                0x7AE8: con una canasta
    falta                  0x7B94: con cualquier otro aviso
    bocina                 0xA9AD: el final de cada parte
    pitido, zumbido        0xADDF y 0xAD91: al elegir una tecla, y si ya estaba elegida

Uso: sonidos.py <carpeta>"""
import os
import sys

AQUI = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, AQUI)
import formatos as F  # noqa: E402
import partida as P  # noqa: E402
from dos import Dos  # noqa: E402
from maquina import CICLOS_CUADRO, HZ, RELOJ, VUELTA, Maquina  # noqa: E402

MINIMO = .25                                                           # segundos: lo mas corto se alarga con silencio


def melodia(a):
    """[(interrupciones, periodo)] de una voz. El 0xFF se mira detras de cada nota y corta ahi mismo: la ultima, siempre un silencio, no suena."""
    o = []
    while True:
        o.append((F.G(a, 1)[0], F.P(a + 1)))
        a += 3
        if F.G(a, 1)[0] == 0xFF:
            return o


def lista(a):
    """Los compases de una musica: cuatro direcciones cada uno (tres voces y los volumenes)."""
    o = []
    while F.P(a) != 0xFFFF:
        o.append([F.P(a + 2 * i) for i in range(4)])
        a += 8
    return o


def dura(compases):
    """Interrupciones. El compas lo acaba la voz que llega antes a su 0xFF, y cambiar de compas gasta una mas; uno sin voces no acaba nunca."""
    return sum(min(sum(d for d, _ in melodia(v)[:-1]) for v in c[:3] if v) + 1 for c in compases if any(c[:3]))


def cuadros_de(m, desde):
    o = [[] for _ in range((m.reloj - desde) // CICLOS_CUADRO + 1)]
    for t, r, v in m.sonidos():
        if r < 14:
            o[((t - desde) & 0xFFFFFFFF) // CICLOS_CUADRO].append((r, v))
    return o


def graba(m, que):
    psg = {r: m.psg[r] for r in range(14)}
    m.sonidos()
    t = m.reloj
    que()
    return cuadros_de(m, t), psg


def altavoz(m, que):
    """[(segundo, bit)] del altavoz del teclado."""
    m.sonidos()
    t = m.reloj
    que()
    return [(((a - t) & 0xFFFFFFFF) / RELOJ, v) for a, r, v in m.sonidos() if r == 16]


def cuadrada(cambios):
    import numpy as np
    from psg_sintesis import MUESTREO
    n = int((cambios[-1][0] + .02) * MUESTREO)
    o = np.zeros(max(n, int(MINIMO * MUESTREO)))
    for (a, v), (b, _) in zip(cambios, cambios[1:]):
        o[int(a * MUESTREO):int(b * MUESTREO)] = 1 if v else -1
    return (o * .5 * 32767).astype("int16")


def todos():
    m = Maquina().enciende()
    r, alt = {}, {}
    assert m.hasta(0xCC76) == 0xCC76
    n = dura(lista(0x7EAF))
    r["musica_menu"] = graba(m, lambda: m.cuadros(n + 200))
    m.menu()
    g = m.guarda()
    d = Dos(m)
    m.hasta(0xAAF0)                                                    # el primer bote del saque
    r["bote"] = graba(m, lambda: m.cuadros(10))
    d.coge(1)
    con = m.guarda()
    d.lleva(2, 72, 40)
    d.lleva(1, 104, 107)
    d.gira(1, 1)
    d.tira(1, 5)
    m.mando()
    while m.hasta(0xAAF0) and m.w(0xD09A) != 0x7B51:
        pass
    r["red"] = graba(m, lambda: m.cuadros(24))
    while m.hasta(0xAAF0) and m.w(0xD09A) != 0x7AE8:
        pass
    r["publico"] = graba(m, lambda: m.hasta(0x8538))
    m.recupera(con)
    d.salta(1)
    m.mando()
    while m.hasta(0xAAF0) and m.w(0xD09A) != 0x7B94:
        pass
    r["falta"] = graba(m, lambda: m.cuadros(45))
    m.recupera(g)
    m.elige("5", 0xACB7)
    m.cuadros(20)
    m.pulsa("2")
    alt["pitido"] = altavoz(m, lambda: m.hasta(0xADF4))
    m.suelta()
    m.cuadros(20)
    m.toca("O")
    m.pulsa("O")
    m.hasta(0xAD91)
    alt["zumbido"] = altavoz(m, lambda: m.hasta(0xADAC))
    m.recupera(g)
    m.partido("1")
    while m.hasta(VUELTA, 0xA9AD, 0xA893) != 0xA9AD:
        if m.z.pc == 0xA893:
            m.pulsa(" ")
        else:
            m.mando(P.decide(P.Estado(m)))
    m.suelta()
    alt["bocina"] = altavoz(m, lambda: m.hasta(0xA9C6))
    while m.hasta(0xAA7C) and m.w(0xD098) != 0x7EF9:
        pass
    r["musica_estadisticas"] = graba(m, lambda: m.cuadros(dura(lista(0x7EF9)) + 60))
    return r, alt


if __name__ == "__main__":
    import psg_sintesis as ps
    d = sys.argv[1] if len(sys.argv) > 1 else "work/web/audio"
    os.makedirs(d, exist_ok=True)
    r, alt = todos()
    for n, (c, psg) in r.items():
        assert any(8 <= x < 11 and v & 15 for e in c for x, v in e), n
        c += [[] for _ in range(int(HZ * MINIMO) + 1 - len(c))]
        ps.a_mp3(ps.sintetiza(c, HZ, psg), os.path.join(d, n + ".mp3"), 180 if n == "musica_menu" else 0, HZ)
        print("%-20s %6.2f s  %d escrituras" % (n, len(c) / HZ, sum(len(x) for x in c)))
    for n, c in alt.items():
        w = cuadrada(c)
        ps.a_mp3(w, os.path.join(d, n + ".mp3"))
        print("%-20s %6.2f s  %d cambios, %.0f Hz" % (n, len(w) / ps.MUESTREO, len(c), (len(c) - 1) / 2 / (c[-1][0] - c[0][0])))
