#!/usr/bin/env python3
"""Dos personas con las teclas de fabrica, para provocar cada regla por su camino: J1 con 1, Q, D, F y Z y J2 con los cursores y RETURN.

    d = Dos(m)                     partido de dos jugadores desde el menu, en la primera vuelta
    d.vuelta("der", "izq")         una vuelta con esos mandos; "der boton" son dos teclas a la vez
    d.lleva(1, 84, 104)            corre hasta dejar a J1 en Y = 84, X = 104
    d.coge(1)                      se hace con el balon suelto; d.gira(1, 12) mira a la derecha; d.tira(1, 5) salta y suelta en el paso 5
"""
import os
import sys

AQUI = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, AQUI)
from maquina import VUELTA  # noqa: E402

FICHA = {1: 0x940B, 2: 0x9425}
NOMBRE = {1: "arriba", 3: "abajo", 4: "izq", 12: "der"}


class Dos:
    def __init__(self, m, empieza=True):
        self.m = m
        if empieza:
            m.partido("2")

    def f(self, cual, k):
        return self.m.mem[FICHA[cual] + k]

    y = lambda s, c: s.f(c, 2)                                         # noqa: E731
    x = lambda s, c: s.f(c, 3)                                         # noqa: E731
    mira = lambda s, c: s.f(c, -1)                                     # noqa: E731
    aire = lambda s, c: s.f(c, 0) & 1                                  # noqa: E731
    tiene = lambda s, c: s.f(c, 0) >> 4 & 1                            # noqa: E731
    pitado = property(lambda s: s.m.mem[0x9400])
    puntos = property(lambda s: (s.m.mem[0x9401], s.m.mem[0x9402]))
    jugada = property(lambda s: s.m.mem[0x93EB])

    def vuelta(self, uno="", dos="", n=1):
        for _ in range(n):
            self.m.mando(uno, dos)
            assert self.m.hasta(VUELTA, tope=2000) == VUELTA
        return self

    def el(self, cual, que="", otro=""):
        return self.vuelta(que, otro) if cual == 1 else self.vuelta(otro, que)

    def espera(self, cond, uno="", dos="", tope=200):
        while not cond():
            self.vuelta(uno, dos)
            tope -= 1
            assert tope, "no pasa"
        return self

    def rumbo(self, cual, y, x):
        t = ["abajo"] if self.y(cual) < y - 1 else ["arriba"] if self.y(cual) > y + 1 else []
        t += ["der"] if self.x(cual) < x - 1 else ["izq"] if self.x(cual) > x + 1 else []
        return " ".join(t)

    def lleva(self, cual, y, x, otro="", tope=200):
        while self.rumbo(cual, y, x):
            self.el(cual, self.rumbo(cual, y, x), otro)
            tope -= 1
            assert tope, "no llega"
        return self

    def gira(self, cual, mira):
        while self.mira(cual) != mira:
            self.el(cual, ("boton " if self.tiene(cual) else "") + NOMBRE[mira])
            self.el(cual)
        return self

    def coge(self, cual, tope=200):
        """El balon suelto."""
        while not self.tiene(cual):
            if self.f(cual, 1) & 0x40 and not self.f(cual, -2) & 0x80:
                self.el(cual, "boton")
            else:
                self.el(cual, self.rumbo(cual, self.m.mem[0x93F3], self.m.mem[0x93F4]))
            tope -= 1
            assert tope, "no lo coge"
        return self.el(cual)

    def salta(self, cual):
        while self.f(cual, -2) & 0x80:
            self.el(cual)
        return self.el(cual, "boton")

    def tira(self, cual, paso=5):
        """Salta y aprieta el boton para que el balon salga en ese paso (mirando de lado a su canasta, lejos de ella)."""
        self.salta(cual)
        self.espera(lambda: self.f(cual, -4) >= paso - 1)
        return self.el(cual, "boton")

    def saque(self, cual):
        """Deja el balon a `cual`, con el otro quieto donde estaba."""
        self.coge(cual)
        return self
