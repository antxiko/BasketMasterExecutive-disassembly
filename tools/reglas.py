#!/usr/bin/env python3
"""Las reglas del partido, escritas aparte a partir del listado de src/juego.asm. tests/test_juego.py las compara con lo que hace el juego."""

ARRIBA, ABAJO, IZQ, DER = 1, 3, 4, 12


def donde_esta_el_balon(y, x, mira):
    """0x9DC2: el punto del suelo por el que lo lleva."""
    if mira & 4:
        return y, x + 9 if mira & 8 else x
    return (y + 2, x) if mira & 2 else (y - 2, x + 9)


def alcanza(y, x, mira, es_j1, balon, mira_otro=None):
    """0x8D7D, con los dos en el suelo: si quien esta en (y, x) tiene a mano el balon. mira_otro, la del que lo lleva, o None si no lo lleva nadie."""
    by, bx = balon
    if mira & 4:
        c, b = 8, 4
        if mira_otro is not None:
            if mira_otro & 4:
                c = 6
                b = (4 if mira & 8 else 3) if mira_otro & 8 else (6 if mira & 8 else 5)
            else:
                b, c = (6, 6) if mira_otro & 2 else (4, 7)
        d = bx - (x + b) if mira & 8 else x + b - bx
        return d % 256 < c and (y + 4 - by) % 256 < 9
    c, a = 6, y
    if mira_otro is None:
        a += 6
        lado = "llano"
    elif mira_otro & 4:
        a, c = a - 1, 5
        if mira & 2:
            a -= 1
        if not es_j1:
            a += 1
        a += 6
        lado = "llano"
    elif mira_otro & 2:
        c, a, lado = 3, a + 4, "vertical"
        if not mira & 2:
            a, c = a + 4, 4 if es_j1 else 5
        elif not es_j1:
            c -= 1
    else:
        c, a, lado = 5, a + 2, "vertical"
        if not mira & 2:
            a, c = a + 4, 2 if es_j1 else 3
        elif not es_j1:
            c -= 1
    del lado
    dif = a - by if mira & 2 else by - (a - 10)
    if dif % 256 >= c:
        return False
    a, c = (x + 11, 14) if mira & 2 else (x + 13, 16)
    return (a - bx) % 256 < c


PASO = [5, 4, 3, 2, 1, 6, 7, 8]                                        # 0x943A


def dificultad(y, x, es_j1, pasos, fuerzas, punteria):
    """0x8B32. pasos: los que lleva de salto al soltar (1 a 8)."""
    dist = (abs(y - 88) + (116 - x if es_j1 else x)) >> 1
    return dist * 50 // 70 + PASO[pasos - 1] * 35 // 8 + (22 - fuerzas) * 10 // 23 + (50 - punteria) * 5 // 50


def entra(dif, dado):
    """0xA0B0: dado, los cuatro bits de abajo del registro R."""
    return dif * (dado + 4) < 256


def probabilidad(dif):
    return sum(entra(dif, r) for r in range(16)) / 16


def valor(y, x, es_j1):
    """0x99BC, fuera de los tiros libres."""
    if not 72 <= y < 102:
        return 3
    d = x if es_j1 else 117 - x                                        # en espejo
    if d >= 88:
        return 2
    if d < 82:
        return 3
    if y < 76:                                                         # aqui el espejo falla: a J1 se le piden dos pasos mas
        return 2 if d >= (86 if es_j1 else 84) else 3
    return 2 if y < 94 else 3


def limites(y):
    """0x9D23: hasta donde se puede correr a esa altura."""
    b = (112 - y >> 2) + 1
    return b, 115 - b


def mate(y, x, es_j1, fuerzas):
    """0x8F0F."""
    return 80 <= y < 91 and (x >= 104 if es_j1 else x < 13) and fuerzas >= 3
