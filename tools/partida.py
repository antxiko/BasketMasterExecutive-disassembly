#!/usr/bin/env python3
"""Un partido entero jugado con las teclas de J1. El piloto solo mira lo que se ve en pantalla (donde esta cada uno, hacia donde mira, quien lleva
el balon y si el balon pequenio de debajo del nombre esta encendido) y sigue una jugada sacada de las reglas:

    sin el balon    se pone en el camino del MSX, mirandolo, y pulsa el boton en cuanto lo tiene a mano: se lo quita sin falta
    con el balon    corre hacia la canasta de la derecha sin ensenarle nunca el balon: si le llega, se gira (boton y direccion)
    en X = 104      con Y entre 80 y 90 y nadie en medio, el boton: mate, que entra siempre

    partida.py [nivel] [cuadros de espera]      un partido
    partida.py --serie                          96 partidos"""
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import reglas as R  # noqa: E402
from maquina import RELOJ, VUELTA, Maquina  # noqa: E402

J1, J2 = 0x940B, 0x9425


class Estado:
    def __init__(self, m):
        M = m.mem
        self.jugada, self.pitado = M[0x93EB], M[0x9400]
        self.balon = (M[0x93F3], M[0x93F4])
        self.tiros_libres = M[0x93D6]
        self.puntos = (M[0x9401], M[0x9402])
        self.y, self.x, self.mira = M[J1 + 2], M[J1 + 3], M[J1 - 1]
        self.y2, self.x2, self.mira2 = M[J2 + 2], M[J2 + 3], M[J2 - 1]
        self.mio, self.suyo = M[J1] >> 4 & 1, M[J2] >> 4 & 1
        self.mate = M[J1] >> 5 & 1
        self.mate2 = M[J2] >> 5 & 1
        self.aire, self.aire2 = M[J1] & 1, M[J2] & 1
        self.bajando = M[J1] >> 1 & 1
        self.a_mano = M[J1 + 1] >> 6 & 1
        self.fuerzas, self.punteria = M[J1 + 10], M[J1 - 3]
        self.pasos = M[J1 - 4]
        self.pasado = M[J1 + 1] >> 4 & 1
        self.plan = 0                                                  # 1 si la ultima vez que lo tuvo lo perdio: lo pone juega()
        self.con = 0                                                   # vueltas que lleva J1 con el balon: lo pone juega()
        self.apretado = M[J1 - 2] >> 7 & 1


PASOS = [(dy, dx) for dy in (0, -2, 2) for dx in (2, 0, -2)]
TECLAS = {-2: ("arriba", "izq"), 0: ("", ""), 2: ("abajo", "der")}


def teclas(dy, dx):
    return " ".join(x for x in (TECLAS[dy][0], TECLAS[dx][1]) if x)


def hacia(y, x, e, margen=1):
    dy = 2 if e.y < y - margen else -2 if e.y > y + margen else 0
    dx = 2 if e.x < x - margen else -2 if e.x > x + margen else 0
    return teclas(dy, dx)


def meta(y, x, prisa):
    """Lo que falta hasta la esquina de abajo a la derecha, donde el triple es seguro; con prisa, hasta la zona."""
    if prisa == 1:
        return max(0, 104 - x) + max(0, abs(y - 85) - 5) * .5
    return max(0, 106 - x) + max(0, 102 - y) * .5


def peligro(y, x, mira, e):
    """Desde cuantas de las cuatro direcciones alcanzaria J2 el balon, si se queda donde esta."""
    b = R.donde_esta_el_balon(y, x, mira)
    return sum(R.alcanza(e.y2, e.x2, m, False, b, mira) for m in (1, 3, 4, 12))


def con_balon(e):
    prisa = 2 if e.con >= 120 else 1 if e.con >= 60 or e.plan else 0
    minimo, lejos = ((1.9, 96), (1.2, 88), (.8, 76))[prisa]
    if e.aire:
        if e.mate or e.bajando and e.pasos > 7:
            return ""
        cuando = 4 if e.mira & 4 else 5                                # de lado, la primera vuelta solo lo gira
        return "boton" if e.pasos + 1 >= cuando else ""
    tiro = R.valor(e.y, e.x, True) * R.probabilidad(R.dificultad(e.y, e.x, True, 5, e.fuerzas, e.punteria))
    if R.mate(e.y, e.x, True, e.fuerzas):
        tiro = 2 if prisa and (abs(e.y2 - 84) > 5 or e.x2 < e.x - 16) else 0
    if tiro >= minimo and e.x >= lejos:
        return "" if e.apretado else "boton"
    mejor = None
    for dy, dx in PASOS:
        y, x = e.y + dy, e.x + dx
        lo, hi = R.limites(y)
        if not lo <= x <= hi or not 67 <= y <= 107 or (e.pasado and x < 64):
            continue
        choca = abs(y - e.y2) < 3 and abs(x - e.x2) < 9 and (abs(x - e.x2) <= abs(e.x - e.x2))
        falta = meta(y, x, prisa)
        for mira in (4, 12, 1, 3):
            gira = mira != e.mira
            if gira and (e.apretado or {4: "izq", 12: "der", 1: "arriba", 3: "abajo"}[mira] != teclas(dy, dx)):
                continue
            c = falta + 1.5 * peligro(y, x, mira, e) + 40 * choca + 2 * gira
            if mejor is None or c < mejor[0]:
                mejor = (c, ("boton " if gira else "") + teclas(dy, dx))
    return mejor[1] if mejor else ""


def a_por_el(e):
    """Sin el balon y con el MSX llevandolo: delante de el, mirandolo; en cuanto las reglas dicen que se llega, el boton."""
    if R.alcanza(e.y, e.x, e.mira, True, e.balon, e.mira2) and not e.aire2 and not e.jugada & 0x20:
        return "" if e.apretado else "boton"
    by, bx = e.balon
    if e.mira2 & 8:                                                    # lo lleva por la derecha
        dx = -2 if e.x > bx + 2 else 2 if e.x < bx else 0
        dx = -2 if dx == 0 and not (e.mira & 12) == 4 else dx
    else:
        dx = 2 if e.x < bx - 10 else -2 if e.x > bx - 7 else 0
        dx = 2 if dx == 0 and (e.mira & 12) != 12 else dx
    dy = 2 if e.y < by - 2 else -2 if e.y > by + 2 else 0
    return teclas(dy, dx)


def decide(e):
    """El mando de esta vuelta."""
    if e.pitado:
        return ""
    if e.tiros_libres:
        if not e.mio:
            return ""
        return "" if e.apretado else ("boton" if not e.aire or e.pasos >= 4 else "")
    if e.mio:
        return con_balon(e)
    if e.suyo:
        return a_por_el(e)
    if e.a_mano:
        return "" if e.apretado else "boton"
    return hacia(*e.balon, e)


def juega(m, piloto=decide, cada=None, tope=20000):
    """Hasta que se vuelve al menu; devuelve (puntos, vueltas, segundos)."""
    n, t, con, plan = 0, m.reloj, 0, 0
    p = (0, 0)
    while n < tope:
        e = Estado(m)
        p = e.puntos
        if con and not e.mio and e.suyo:                               # perdido sin tirar: la proxima vez, por otro sitio
            plan ^= 1
        con = con + 1 if e.mio else 0
        e.con, e.plan = con, plan
        if cada:
            cada(m, e, n)
        m.mando(piloto(e))
        q = m.hasta(VUELTA, 0xA21F, 0xA893, 0xA5FD)
        if q == 0xA5FD:
            m.suelta()
            return p, n, (m.reloj - t) / RELOJ
        if q in (0xA21F, 0xA893):                                      # el descanso o la repeticion esperan
            m.suelta()
            if q == 0xA21F:
                p = (m.mem[0x9401], m.mem[0x9402])
                m.cuadros(80)
                m.pulsa(" ")
                assert m.hasta(VUELTA, 0xA5FD) is not None
                if m.z.pc == 0xA5FD:
                    m.suelta()
                    return p, n, (m.reloj - t) / RELOJ
                m.suelta()
            else:
                m.pulsa(" ")
                m.hasta(VUELTA)
                m.suelta()
        n += 1
    raise AssertionError("no se acaba")


def serie():
    """Los tres niveles, con 32 momentos de empezar cada uno."""
    m = Maquina().enciende().menu()
    g = m.guarda()
    for nivel in (0, 1, 2):
        r = []
        for espera in range(0, 160, 5):
            m.recupera(g)
            m.cuadros(espera)
            r.append(juega(m.partido("1", nivel))[0] + (m.mem[0x9430] == 5,))
        d = sorted(r, key=lambda x: x[0] - x[1])
        print("nivel %d: %d ganados de %d; el mas justo %d a %d, el mas amplio %d a %d; el MSX, expulsado en %d" % (
            nivel, sum(a > b for a, b, _ in r), len(r), *d[0][:2], *d[-1][:2], sum(x[2] for x in r)), flush=True)


if __name__ == "__main__":
    if "--serie" in sys.argv:
        sys.exit(serie())
    nivel, espera = (int(x) for x in ([x for x in sys.argv[1:] if x[0] != '-'] + ["0", "0"])[:2])
    m = Maquina().enciende().menu()
    m.cuadros(espera)
    m.partido("1", nivel)
    ult = [None]

    def cada(m, e, n):
        k = (e.puntos, e.pitado, e.mio, e.suyo)
        if "-v" in sys.argv and k != ult[0]:
            print(n, "%c:%c%c" % tuple(m.mem[0x93E7:0x93EA]), e.puntos, "pitado %02X" % e.pitado, "mio" if e.mio else "suyo" if e.suyo else "-", "J1", (e.x, e.y), "J2", (e.x2, e.y2), "F", e.fuerzas)
            ult[0] = k
    print(juega(m, cada=cada), "personales", m.mem[0x9416], m.mem[0x9430])
