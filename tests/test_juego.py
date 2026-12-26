"""El juego ejecutado en el emulador de tools/ (gcc y la ROM de un MSX1 europeo: MSX_BIOS) contra lo que dice el listado y contra lo que pintan
las herramientas desde la cinta. Sin ROM, falla."""
import os
import sys
import unittest

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(RAIZ, "tools"))
import escenas as E  # noqa: E402
import formatos as F  # noqa: E402
import imagenes as I  # noqa: E402
import partida as P  # noqa: E402
import pista  # noqa: E402
import reglas as R  # noqa: E402
import sonidos as S  # noqa: E402
from dos import Dos  # noqa: E402
from maquina import CICLOS_CUADRO, HZ, VUELTA  # noqa: E402

J1, J2 = 0x940B, 0x9425


class Juego(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        cls.r = E.Rodaje()
        cls.m = cls.r.m

    # ------------------------------------------------------------- lo que se ve
    def test_01_partido_entero_pintado(self):
        """Un partido en el nivel NBA, solo con las teclas; en cada vuelta, la VRAM pintada desde la cinta es la del juego."""
        self.r.uno(2)
        m, p = self.m, self.r.p.empieza(self.m)
        m.pintor = p
        malos, t = [0], []

        def cada(m, e, n):
            malos[0] += p.distintos(m)
            t.append((m.reloj, e.pitado))
        r = P.juega(m, cada=cada)
        m.pintor = None
        self.assertEqual(malos[0], 0)
        self.assertGreater(len(t), 1000)
        self.assertGreater(r[0][0], r[0][1])
        dif = sorted((b[0] - a[0]) / CICLOS_CUADRO / HZ * 1000 for a, b in zip(t, t[1:]) if not a[1])
        self.assertAlmostEqual(dif[len(dif) // 2], I.MS_VUELTA, delta=6)

    def test_02_se_gana_en_los_tres_niveles(self):
        for nivel in (0, 1, 2):
            for espera in (0, 35, 95):
                self.r.uno(nivel, espera)
                (a, b), _, _ = P.juega(self.m)
                self.assertGreater(a, b + 10, (nivel, espera))

    def test_03_pantallas_fijas(self):
        m = self.m
        m.recupera(self.r.cargada)
        h = I.presentacion()
        self.assertEqual(bytes(m.vram[:0x1B00]), bytes(h.vram[:0x1B00]))
        self.assertEqual(bytes(m.vram[0x2000:0x3800]), bytes(h.vram[0x2000:0x3800]))
        self.r.menu()
        a, b = m.vram, I.menu().vram                                   # a los lados botan los dos jugadores
        dif = [v for v in list(range(0x1800)) + list(range(0x2000, 0x3800)) if a[v] != b[v] and not ((v & 0x1FFF) >> 8 >= 15 and (v >> 3 & 31 in range(1, 6) or v >> 3 & 31 in range(26, 31)))]
        self.assertEqual(dif, [])
        self.r.menu()
        m.elige("1", 0xA6CC)
        m.hasta(0x8547)                                                # todo pintado; faltan por quitar los dos jugadores y el balon
        a, b = m.vram, I.pista().vram
        dif = [v for v in list(range(0x1800)) + list(range(0x2000, 0x3800)) if a[v] != b[v]]
        self.assertTrue(all(v < 0xF00 and (v >> 3 & 31) in (3, 4, 5, 6, 7, 8, 14, 15, 16, 17, 24, 25, 26, 27, 28, 29) for v in dif), [hex(v) for v in dif][:20])

    def test_04_la_ampliacion_de_la_repeticion(self):
        """El mate se graba y se repite: se ven catorce vueltas, y la VRAM ampliada es la nuestra."""
        d = self.r.dos()
        d.lleva(2, 72, 40)
        d.lleva(1, 84, 105)
        d.salta(1)
        m = self.m
        m.suelta()
        p = m.pintor = self.r.p.empieza(m)
        self.assertEqual(m.hasta(0xA893), 0xA893)
        n = 0
        while True:
            self.assertEqual(p.distintos(m), 0)
            if m.hasta(0xA893, VUELTA) == VUELTA:
                break
            n += 1
        m.pintor = None
        self.assertEqual(n + 1, 14)

    # ------------------------------------------------------------- la cinta
    def test_05_el_bit_estropeado(self):
        """Tal cual, el pop bc de 0x9327 se lleva la vuelta a 0x852A y el ret salta a lo que haya en 0xF55C: 0x2C00. No se llega a jugar."""
        m = self.m
        m.enciende(tal_cual=True)
        m.menu()
        m.elige("1", 0xA6CC)
        self.assertEqual(m.hasta(0x9327), 0x9327)
        self.assertEqual((m.z.sp, m.w(m.z.sp)), (0xF55A, 0x852A))
        self.assertEqual(m.hasta(0x9347), 0x9347)
        self.assertEqual((m.z.sp, m.w(m.z.sp)), (0xF55C, 0x2C00))
        self.assertIsNone(m.hasta(VUELTA, tope=3000))

    # ------------------------------------------------------------- las reglas
    def test_06_quien_alcanza_el_balon(self):
        """0x8CF7 con los dos en el suelo: 2 x 4 x 4 x 9 x 11 situaciones."""
        m, n = self.m, 0
        for lleva in (1, 2):
            self.r.dos() if lleva == 1 else self.r.balon_de_j2()
            m.suelta()
            m.hasta(0x8A95)
            g = m.guarda()
            ix, iy = (J2, J1) if lleva == 1 else (J1, J2)
            for mi in (1, 3, 4, 12):
                for mo in (1, 3, 4, 12):
                    b = R.donde_esta_el_balon(84, 60, mo)
                    for dy in range(-8, 9, 2):
                        for dx in range(-15, 16, 3):
                            m.recupera(g)
                            m.mem[0x93EB] &= 0xDF
                            m.mem[iy + 2], m.mem[iy + 3], m.mem[iy - 1] = 84, 60, mo
                            m.mem[ix + 2], m.mem[ix + 3], m.mem[ix - 1] = 84 + dy, 60 + dx, mi
                            m.mem[0x93F3], m.mem[0x93F4] = b
                            m.hasta(0x8560)
                            self.assertEqual(m.mem[ix + 1] >> 6 & 1, R.alcanza(84 + dy, 60 + dx, mi, ix == J1, b, mo), (lleva, mi, mo, dy, dx))
                            n += 1
        self.assertEqual(n, 3168)

    def tiro_en_el_aro(self):
        d = self.r.dos()
        d.lleva(2, 72, 40)
        d.lleva(1, 84, 78)
        d.gira(1, 12)
        d.tira(1, 5)
        self.m.suelta()
        return d

    def test_07_entra_o_no_entra(self):
        d, m = self.tiro_en_el_aro(), self.m
        self.assertEqual((m.mem[0x944F], m.mem[0x9450]), (20 + 1, 1))   # X = 78: (4 + 38) / 2; soltado en el quinto paso
        self.assertEqual(m.hasta(0x8B32), 0x8B32)
        g, n = m.guarda(), 0
        try:
            for dist in range(0, 60, 7):
                for paso in range(1, 9):
                    for f in (0, 7, 22):
                        for punt in (0, 25, 50):
                            dif = dist * 50 // 70 + paso * 35 // 8 + (22 - f) * 10 // 23 + (50 - punt) * 5 // 50
                            for dado in (0, 5, 15):
                                m.recupera(g)
                                m.mem[0x944D], m.mem[0x944E], m.mem[0x944F], m.mem[0x9450], m.azar.value = punt, f, dist, paso, dado | 0x40
                                m.hasta(0x8BA7)
                                self.assertEqual(not m.z.c & 1, R.entra(dif, dado), (dist, paso, f, punt, dado))
                                n += 1
        finally:
            m.azar.value = -1
        self.assertEqual(n, 1944)
        self.assertTrue(all(R.entra(13, r) for r in range(16)))
        self.assertFalse(any(R.entra(64, r) for r in range(16)))
        del d

    def test_08_cuanto_vale(self):
        m = self.m
        for cual in (1, 2):
            d = self.r.dos() if cual == 1 else self.r.balon_de_j2()
            d.lleva(3 - cual, 72, 40 if cual == 1 else 80)
            d.salta(cual)
            d.espera(lambda: d.f(cual, -4) >= 3)
            m.mando(*(("boton", "") if cual == 1 else ("", "boton")))
            self.assertEqual(m.hasta(0x99BC), 0x99BC)
            g, ix = m.guarda(), J1 if cual == 1 else J2
            for y in range(65, 111):
                for x in range(0, 116):
                    m.recupera(g)
                    m.mem[ix + 2], m.mem[ix + 3] = y, x
                    m.hasta(0x99F6)
                    self.assertEqual(m.mem[0x93D9], R.valor(y, x, cual == 1), (cual, y, x))

    def test_09_el_mate(self):
        """Desde donde se machaca, y que entra siempre."""
        m = self.m
        for cual in (1, 2):
            d = self.r.dos() if cual == 1 else self.r.balon_de_j2()
            d.lleva(3 - cual, 72, 40 if cual == 1 else 80)
            d.vuelta(n=2)
            m.mando(*(("boton", "") if cual == 1 else ("", "boton")))
            self.assertEqual(m.hasta(0x8F0F), 0x8F0F)
            g, ix = m.guarda(), J1 if cual == 1 else J2
            for y in range(76, 95):
                for x in (0, 8, 11, 12, 13, 14, 102, 103, 104, 105, 110):
                    for f in (2, 3, 22):
                        m.recupera(g)
                        m.mem[ix + 2], m.mem[ix + 3], m.mem[ix + 10] = y, x, f
                        m.hasta(0x8F76)
                        self.assertEqual(bool(m.mem[ix] & 0x20), R.mate(y, x, cual == 1, f), (cual, y, x, f))
        for k in range(12):
            d = self.r.dos()
            d.lleva(2, 72, 40)
            d.lleva(1, 82 + k % 4 * 2, 105 + k % 3)
            d.vuelta(n=k)
            d.salta(1)
            d.espera(lambda: d.pitado)
            self.assertEqual((d.pitado, d.puntos), (0xC4, (2, 0)))

    def test_10_infracciones(self):
        def fuera(d):
            d.lleva(1, 106, 60)
            d.gira(1, 3)
            d.espera(lambda: d.pitado, "abajo")

        def dobles(d):
            d.salta(1)
            d.espera(lambda: d.pitado)

        def atras(d):
            d.lleva(1, 84, 66)
            d.espera(lambda: d.pitado, "izq")
        for f, cual in ((fuera, 0x83), (dobles, 0x81), (atras, 0x85)):
            d = self.r.dos()
            d.lleva(2, 72, 90)
            f(d)
            self.assertEqual(d.pitado, cual, f.__name__)
            if cual == 0x85:
                self.assertLess(d.x(1), 62)
            self.r.sigue()
            self.assertTrue(d.tiene(2))

    def test_11_uno_mas_uno(self):
        """La personal da dos tiros libres, pero el segundo solo si entra el primero; al acabar, saca siempre el que hizo la falta."""
        vistos = set()
        for k in range(40):
            d = self.r.dos()
            d.lleva(2, 84, 72)
            d.gira(1, 4)
            d.vuelta(n=k + 2)
            while not d.pitado:
                d.vuelta("", "" if d.f(2, -2) & 0x80 else "boton" if d.f(2, 1) & 0x20 else "izq")
            self.assertEqual(d.pitado, 2)
            self.r.sigue()
            tiros = 0
            while d.m.mem[0x93D6] & 7:
                d.vuelta(n=2)
                antes = d.puntos[0]
                d.tira(1, 5)
                d.espera(lambda: d.pitado)
                self.r.sigue()
                tiros += 1
                if d.puntos[0] == antes:
                    break
            self.assertEqual(self.m.mem[0x93D6] & 7, 0)
            self.assertTrue(d.tiene(2))
            vistos.add((tiros, d.puntos[0]))
            if len(vistos) == 3:
                break
        self.assertEqual(vistos, {(1, 0), (2, 1), (2, 2)})

    def test_12_la_quinta_personal(self):
        m = self.m
        d = self.r.dos()
        d.lleva(2, 84, 72)
        d.gira(1, 4)
        d.vuelta(n=2)
        m.mem[0x9430] = 4                                              # J2 lleva cuatro
        while not d.pitado:
            d.vuelta("", "" if d.f(2, -2) & 0x80 else "boton" if d.f(2, 1) & 0x20 else "izq")
        self.assertEqual(m.mem[0x9430], 5)
        while m.hasta(VUELTA, 0xA21F) == VUELTA:                       # J1 tira sus tiros libres, y ahi se acaba
            m.mando("boton" if d.tiene(1) and not d.f(1, -2) & 0x80 and (not d.aire(1) or d.f(1, -4) >= 4) else "")
        self.assertEqual((m.mem[0x93E5], m.mem[0x93D7]), (0xFF, 1))
        m.cuadros(40)
        m.pulsa(" ")
        self.assertEqual(m.hasta(0xA5FD, VUELTA), 0xA5FD)

    def test_13_el_reloj(self):
        """Cincuenta interrupciones por segundo: es de verdad un segundo en un MSX de 50 Hz."""
        self.r.dos()
        m, v = self.m, []
        m.suelta()
        for _ in range(4):
            self.assertEqual(m.hasta(0x9F80), 0x9F80)
            v.append(m.cuadro)
        self.assertEqual([b - a for a, b in zip(v, v[1:])], [50] * 3)

    def test_21_el_tiro_que_sigue_en_el_aire_no_vale(self):
        """Un triple seguro, en el aire cuando se acaba el tiempo: se pierde. Con un segundo mas entra."""
        for queda, puntos in ((0x30, 0), (0x39, 3)):
            d, m = self.r.dos(), self.m
            d.lleva(2, 72, 40)
            d.lleva(1, 104, 107)
            d.gira(1, 1)
            d.tira(1, 5)
            d.vuelta(n=2)
            self.assertTrue(d.jugada & 2)
            m.mem[0x93E7], m.mem[0x93E8], m.mem[0x93E9], m.mem[0x93E6] = 0x30, 0x30, queda, 49
            m.suelta()
            while m.hasta(VUELTA, 0xA21F) == VUELTA and not d.pitado:
                pass
            self.assertEqual(d.puntos, (puntos, 0))

    def test_14_los_niveles(self):
        """Con el balon en manos de alguien, el MSX cambia de idea una de cada tres vueltas, una de cada dos o en todas."""
        m = self.m
        for nivel, cada in ((0, 3), (1, 2), (2, 1)):
            self.r.uno(nivel)
            d = Dos(m, False)
            d.espera(lambda: d.jugada & 1)
            pide = nueva = 0
            for _ in range(400):
                m.mando("")
                q = m.hasta(VUELTA, 0x88D2, 0x88DE)
                if q == 0x88D2:
                    pide += 1
                elif q == 0x88DE:
                    nueva += m.z.a == 0
            self.assertGreater(pide, 20)
            self.assertAlmostEqual(nueva, pide / cada, delta=1.5)

    def test_15_el_cansancio(self):
        """22 fuerzas: corriendo se pierde una cada ocho vueltas; quieto se recupera una cada dos."""
        d = self.r.dos()
        d.lleva(2, 72, 90)
        d.lleva(1, 100, 40)
        d.vuelta(n=60)
        self.assertEqual(d.f(1, 10), 22)
        n = 0
        while d.f(1, 10) > 12:
            d.vuelta("izq" if n % 20 < 10 else "der")
            n += 1
        self.assertAlmostEqual(n, 80, delta=8)
        n = 0
        while d.f(1, 10) < 22:
            d.vuelta()
            n += 1
        self.assertAlmostEqual(n, 20, delta=2)

    # ------------------------------------------------------------- los mandos y el sonido
    def test_16_el_joystick_tambien_vale(self):
        """ELEGIR CONTROL mira tambien los joysticks: las teclas 0x48 a 0x57 son sus direcciones y sus botones."""
        m = self.r.menu()
        m.elige("5", 0xACB7)
        m.cuadros(20)
        m.toca("2", baja=10, sube=30)
        for v in (0x3E, 0x3D, 0x3B, 0x37, 0x2F):                       # arriba, abajo, izquierda, derecha y boton
            m.palanca.value = v
            m.cuadros(12)
            m.palanca.value = 0x3F
            m.cuadros(25)
        m.toca("P", baja=12, sube=25)
        m.toca(" ", baja=10, sube=40)
        self.assertEqual([m.mem[F.P(0xAE5D + 2 * i)] for i in range(5)], [0x4D, 0x4E, 0x4C, 0x4F, 0x48])
        m.elige("0", 0xA694)
        m.elige("2", 0xA6CC)
        m.hasta(VUELTA)
        x = m.mem[J1 + 3]
        m.palanca.value = 0x37
        for _ in range(6):
            m.hasta(VUELTA)
        m.palanca.value = 0x3F
        self.assertEqual(m.mem[J1 + 3], x + 12)

    def test_17_ninguna_tecla_vuelve_al_basic(self):
        """La biblioteca saltaria a 0xD46F con una tecla de codigo 5; ni el teclado ni los joysticks la dan."""
        self.assertNotIn(5, bytes(self.m.mem[0xD1D0:0xD1D0 + 0x57]))

    def test_18_la_musica_y_el_silencio(self):
        m = self.m
        m.recupera(self.r.cargada)
        m.hasta(0xCC76)
        v = []
        for _ in range(3):
            self.assertEqual(m.hasta(0xAAB5, tope=2000), 0xAAB5)
            v.append(m.cuadro)
        self.assertEqual([b - a for a, b in zip(v, v[1:])], [S.dura(S.lista(0x7EAF))] * 2)
        self.r.uno(1)
        m.sonidos()
        for _ in range(300):
            m.hasta(VUELTA)
        s = m.sonidos()
        self.assertTrue(s)
        self.assertFalse([x for x in s if x[1] in (8, 10) and x[2]])    # en el partido, solo el segundo canal

    def test_19_escenas(self):
        """Las de los movimientos, enteras: ni un byte distinto. El inventario completo lo hace `make gif`."""
        esc, r = E.escenas(self.r), self.r
        antes = r.cotejos
        for n in ("presentacion", "menu", "saque", "mate_de_espaldas", "mate_de_j2_de_frente", "triple_bajo_el_aro", "tapon", "abandona"):
            esc[n]()
        self.assertEqual(r.distintos, 0)
        self.assertGreater(r.cotejos - antes, 150)

    def test_20_cada_dibujo_corrido(self):
        """La transcripcion de 0xB01C, dibujo a dibujo, en los cuatro desplazamientos y asomando por los cuatro bordes."""
        m = self.r.menu()
        m.elige("2", 0xA6CC)
        m.hasta(VUELTA)
        m.hasta(0xB01C)
        g, p, n = m.guarda(), pista.Pista(), 0
        for k in range(74):
            for y, x in ((40, 40 + k % 4), (250, 126), (100, 117), (30, 1 + k % 4)):
                m.recupera(g)
                a = F.direccion(k)
                m.mem[0xD09A], m.mem[0xD09B], m.mem[0xD098], m.mem[0xD099] = a & 255, a >> 8, y, x
                p.copia[:] = bytes(m.mem[0xC298:0xD098])
                p.pinta_en(a, y, x)
                vuelve = m.w(m.z.sp)
                m.hasta(vuelve)
                self.assertEqual(bytes(m.mem[0xC298:0xD098]), bytes(p.copia), (hex(k), y, x))
                n += 1
        self.assertEqual(n, 296)


if __name__ == "__main__":
    unittest.main()
