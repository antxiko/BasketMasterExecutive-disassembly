#!/usr/bin/env python3
"""Los GIF jugados: el juego ejecutado (tools/maquina.py) con sus teclas, y cada cuadro pintado desde la cinta (tools/pista.py), al ritmo del MSX
(50,16 cuadros por segundo). El programa no espera a nada: cuanto dura cada vuelta sale de contar los ciclos de sus instrucciones.

    escenas.py <carpeta> [nombre ...]

En cada vuelta se compara la VRAM pintada con la del emulador; los bytes distintos salen en el informe (tienen que ser 0). Ninguna escena toca
la memoria del juego: donde hay azar (si un tiro entra, por donde rebota) se repite con otro momento de tirar hasta que sale lo que se busca.
"""
import os
import sys

AQUI = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, AQUI)
import partida as P  # noqa: E402
import pista  # noqa: E402
from dos import Dos  # noqa: E402
from maquina import VUELTA, Maquina  # noqa: E402

COTEJOS = (VUELTA, 0xA694, 0xCC80, 0xACB7, 0xA21F, 0xA893)


class Rodaje(pista.Rodaje):
    def __init__(self):
        super().__init__(Maquina().enciende())
        self.cargada = self.m.guarda()
        self.m.menu()
        self.en_menu = self.m.guarda()
        self._dos = None

    def rueda(self, que, donde=COTEJOS, **k):
        return super().rueda(que, donde, **k)

    def menu(self):
        self.m.recupera(self.en_menu)
        return self.m

    def uno(self, nivel=0, espera=0):
        self.menu().cuadros(espera)
        return self.m.partido("1", nivel)

    def dos(self):
        """Dos personas y el balon para J1, los dos quietos."""
        d = Dos(self.menu(), self._dos is None)
        if self._dos is None:
            d.coge(1)
            self._dos = self.m.guarda()
        self.m.recupera(self._dos)
        return d

    def balon_de_j2(self):
        d = self.dos()
        d.lleva(1, 105, 40)
        d.salta(1)                                                     # salta y no suelta: dobles, y saca J2
        d.espera(lambda: d.pitado)
        self.sigue()
        d.vuelta(n=2)
        return d

    def sigue(self):
        """Lo que quede del aviso, la cortina y hasta la primera vuelta de la jugada siguiente."""
        m = self.m
        m.suelta()
        while m.mem[0x9400]:
            m.hasta(VUELTA)

    def hasta_que(self, prepara, sale):
        """Repite prepara(d, k) con k vueltas mas de espera hasta que sale(d); y devuelve esa k."""
        for k in range(60):
            d = prepara(k)
            if sale(d):
                return k
        raise AssertionError("no sale")


def escenas(r):
    m = r.m
    esc = {}

    def nueva(f):
        esc[f.__name__] = f
        return f

    @nueva
    def presentacion():
        """La pantalla de carga con todo leido: gira el balon y la cara habla. Una vuelta entera de los 24 pasos."""
        m.recupera(r.cargada)
        m.hasta(0xCC80)
        return r.rueda(lambda: [m.hasta(0xCC80) for _ in range(24)])

    @nueva
    def menu():
        """El menu: los dos jugadores botan, se cambia de nivel tres veces y empieza el partido."""
        r.menu()

        def f():
            m.cuadros(100)
            for _ in range(3):
                m.elige("3", 0xA669)
                m.cuadros(50)
            m.elige("1", 0xA6CC)
            m.hasta(VUELTA)
            m.cuadros(40)
        return r.rueda(f)

    @nueva
    def cambiar_nombres():
        """La opcion 4: se escriben dos nombres; con RETURN sin escribir se queda el que habia."""
        r.menu()

        def f():
            m.cuadros(30)
            m.elige("4", 0xA6E1)
            m.cuadros(30)
            for n in ("CORBALAN", "EPI"):
                for c in n:
                    m.toca(c, baja=8, sube=8)
                m.cuadros(15)
                m.toca("return", baja=8, sube=20)
            m.hasta(0xA694)
            m.cuadros(40)
            m.elige("2", 0xA6CC)
            m.hasta(VUELTA)
            m.cuadros(60)
        return r.rueda(f)

    @nueva
    def elegir_control():
        """La opcion 5: las teclas de J1, otra vez (la ultima, repetida, no vale), y vuelta al menu."""
        r.menu()

        def f():
            m.cuadros(30)
            m.elige("5", 0xACB7)
            m.cuadros(40)
            m.toca("2", baja=10, sube=30)
            for t in ("O", "K", "N", "M", " ", " ", "P"):
                m.toca(t, baja=12, sube=25)
            m.cuadros(30)
            m.toca(" ", baja=10, sube=40)
            m.toca("0", baja=10, sube=60)
        return r.rueda(f)

    @nueva
    def saque():
        """El principio: el balon cae en el centro y los dos corren a por el."""
        r.menu()
        m.elige("2", 0xA6CC)

        def f():
            m.hasta(VUELTA)
            d = Dos(m, False)
            while not d.tiene(1) and not d.tiene(2):
                d.vuelta("boton" if d.f(1, 1) & 0x40 and not d.f(1, -2) & 0x80 else "der", "izq" if d.x(2) > 72 else "")
            d.vuelta(n=6)
        return r.rueda(f)

    @nueva
    def girar_y_correr():
        """Con el balon, la direccion sola corre sin girarse; el boton y la direccion giran."""
        d = r.dos()
        d.lleva(2, 72, 90)

        def f():
            d.vuelta("izq", n=10).vuelta("der", n=10).vuelta(n=3)
            for t in ("boton arriba", "boton der", "boton abajo", "boton izq"):
                d.vuelta(t).vuelta(n=5)
        return r.rueda(f)

    @nueva
    def mate():
        """J1 corre a la canasta y machaca: dos puntos, y la repeticion ampliada."""
        d = r.dos()
        d.lleva(2, 72, 40)
        d.lleva(1, 84, 88)

        def f():
            d.lleva(1, 84, 105)
            d.salta(1)
            d.espera(lambda: d.puntos[0])
            m.suelta()
            m.hasta(0xA82C)
            m.hasta(VUELTA)
            m.cuadros(20)
        return r.rueda(f)

    def mate_mirando(mira, cual=1):
        d = r.dos() if cual == 1 else r.balon_de_j2()
        otro = 3 - cual
        d.lleva(otro, 72, 40 if cual == 1 else 80)
        d.lleva(cual, 84, 105 if cual == 1 else 11)
        d.gira(cual, mira)
        d.lleva(cual, 84, 106 if cual == 1 else 11)                    # girarse lo ha movido; con el balon, correr no lo gira

        def f():
            d.vuelta(n=2)
            d.salta(cual)
            d.espera(lambda: d.puntos[cual - 1])
            d.espera(lambda: not d.aire(cual))
            d.vuelta(n=3)
        return r.rueda(f)

    @nueva
    def mate_de_frente():
        """J1 machaca mirando hacia abajo."""
        return mate_mirando(3)

    @nueva
    def mate_por_arriba():
        """J1 machaca mirando hacia arriba."""
        return mate_mirando(1)

    @nueva
    def mate_de_espaldas():
        """J1 machaca de espaldas al aro."""
        return mate_mirando(4)

    @nueva
    def mate_de_j2():
        """J2 machaca en la canasta de la izquierda."""
        return mate_mirando(4, 2)

    @nueva
    def mate_de_j2_de_espaldas():
        """J2 machaca de espaldas."""
        return mate_mirando(12, 2)

    @nueva
    def mate_de_j2_de_frente():
        """J2 machaca mirando hacia abajo."""
        return mate_mirando(3, 2)

    @nueva
    def mate_de_j2_por_arriba():
        """J2 machaca mirando hacia arriba."""
        return mate_mirando(1, 2)

    def tiro(y, x, paso, sale, cola=8, cual=1, mira=None, otro=(72, 40)):
        def prepara(k, y=y, x=x):
            d = r.dos() if cual == 1 else r.balon_de_j2()
            d.lleva(3 - cual, *otro)
            d.lleva(cual, y, x)
            d.gira(cual, mira or (12 if cual == 1 else 4))
            d.vuelta(n=k)
            return d

        def dispara(d):
            d.tira(cual, paso)
            d.espera(lambda: not d.jugada & 3)

        def prueba(k):
            d = prepara(k)
            dispara(d)
            d.espera(lambda: not d.jugada & 2)
            return d
        k = r.hasta_que(prueba, sale)
        d = prepara(k)

        def f():
            d.vuelta(n=3)
            dispara(d)
            d.espera(lambda: not d.jugada & 0x0E)
            d.vuelta(n=cola)
        # las tres vueltas de antes cambian el azar: se buscan otra vez con ellas
        for k in range(60):
            d = prepara(k)
            g = m.guarda()
            d.vuelta(n=3)
            dispara(d)
            if sale(d):
                m.recupera(g)
                return r.rueda(f)
        raise AssertionError("no sale")

    dentro = lambda d: bool(d.jugada & 4)                               # noqa: E731
    fuera_ = lambda d: bool(d.jugada & 8)                               # noqa: E731

    @nueva
    def canasta_de_dos():
        """Un tiro de dos desde la zona, con el publico en pie."""
        return tiro(94, 92, 5, dentro)

    @nueva
    def triple():
        """Un triple desde el centro."""
        return tiro(84, 78, 5, dentro)

    @nueva
    def triple_bajo_el_aro():
        """Pegado a la banda de abajo, casi debajo de la canasta: tambien vale tres."""
        def prepara():
            d = r.dos()
            d.lleva(2, 72, 40)
            d.lleva(1, 104, 107)
            d.gira(1, 1)
            return d
        d = prepara()

        def f():
            d.vuelta(n=3)
            d.tira(1, 5)
            d.espera(lambda: d.puntos[0])
            d.vuelta(n=8)
        return r.rueda(f)

    @nueva
    def rebote():
        """El mismo triple, fallado: el balon baila en el aro y queda botando."""
        return tiro(84, 78, 5, fuera_, cola=25)

    @nueva
    def suelta_de_frente():
        """Mirando hacia abajo, el tiro sale en dos tiempos."""
        d = r.dos()
        d.lleva(2, 72, 40)
        d.lleva(1, 84, 78)
        d.gira(1, 3)

        def f():
            d.vuelta(n=3)
            d.tira(1, 4)
            d.espera(lambda: not d.jugada & 1)
            d.espera(lambda: not d.jugada & 2)
            d.vuelta(n=10)
        return r.rueda(f)

    @nueva
    def tiro_de_j2():
        """J2 tira de lejos y la mete."""
        return tiro(84, 40, 5, dentro, cual=2, otro=(72, 80))

    @nueva
    def robo():
        """J2 se lo quita a J1 de frente."""
        d = r.dos()
        d.lleva(2, 84, 78)
        d.gira(1, 12)

        def f():
            d.vuelta(n=3)
            while not d.tiene(2):
                d.vuelta("", "boton" if d.f(2, 1) & 0x40 and not d.f(2, -2) & 0x80 else "" if d.f(2, 1) & 0x40 else "izq")
            d.vuelta(n=3)
            d.vuelta("", "izq", n=8)
        return r.rueda(f)

    @nueva
    def tapon():
        """J1 salta a tirar y J2, que ha saltado delante, se queda con el balon sin pulsar nada mas."""
        for x2 in range(66, 78, 2):
            for antes in range(0, 5):
                d = r.dos()
                d.lleva(1, 84, 56)
                d.gira(1, 12)
                d.lleva(2, 84, x2)
                d.gira(2, 4)
                d.vuelta(n=2)
                g = m.guarda()

                def f():
                    d.vuelta(n=3)
                    d.vuelta("boton", "")
                    for k in range(12):
                        d.vuelta("boton" if k == 3 else "", "boton" if k == antes else "")
                        if d.tiene(2):
                            break
                    d.vuelta(n=8)
                try:
                    f()
                except AssertionError:
                    continue
                if d.tiene(2) and not d.pitado:
                    m.recupera(g)
                    return r.rueda(f)
        raise AssertionError("no hay tapon")

    def busca(prepara, casos, juega, vale):
        """El primer caso en el que pasa lo que se busca."""
        for c in casos:
            try:
                d = prepara(*c)
                g = m.guarda()
                juega(d, *c)
            except AssertionError:
                continue
            if vale(d):
                m.recupera(g)
                return r.rueda(lambda: juega(d, *c))
        raise AssertionError("no sale")

    def en_el_mate(y2, x2, antes):
        d = r.dos()
        d.lleva(2, 72, 40)
        d.lleva(1, 84, 100)
        d.gira(1, 4)                                                   # de espaldas al aro, el balon queda del lado de J2
        d.lleva(1, 84, 106)
        d.lleva(2, y2, x2 - 6)
        d.lleva(2, y2, x2)
        return d

    @nueva
    def corta_el_mate():
        """J1 va a machacar y J2, que salta a su lado, le quita el balon en el aire."""
        def f(d, y2, x2, antes):
            d.vuelta(n=2)
            d.vuelta("boton")
            for k in range(14):
                d.vuelta("", "boton" if k == antes else "")
                if d.tiene(2) or d.pitado or d.puntos[0]:
                    break
            d.vuelta(n=8)
        return busca(en_el_mate, [(y, x, k) for y in (82, 84, 86) for x in (96, 97, 98, 95) for k in range(0, 9)], f, lambda d: d.tiene(2) and not d.pitado and not d.puntos[0])

    @nueva
    def personal_en_el_mate():
        """J1 se lleva por delante a J2 mientras machaca: personal de J1, y la canasta no vale."""
        def g_(y2, x2, _):
            d = r.dos()
            d.lleva(2, y2, x2)
            d.lleva(1, 90 if y2 < 88 else 80, 104)
            return d

        def f(d, *_):
            d.vuelta(n=2)
            d.vuelta("boton")
            d.espera(lambda: d.pitado, tope=20)
            d.vuelta(n=9)
        return busca(g_, [(y, x, 0) for y in (82, 84, 86) for x in (106, 107, 108)], f, lambda d: d.pitado == 0x82 and not d.puntos[0])

    @nueva
    def personal_y_tiros_libres():
        """J2 empuja a J1 por detras: personal, y J1 tira dos (el segundo, solo si entra el primero)."""
        def f(d):
            while not d.pitado:
                d.vuelta("", "" if d.f(2, -2) & 0x80 else "boton" if d.f(2, 1) & 0x20 else "izq")
            r.sigue()
            for _ in range(2):
                if not d.tiene(1):
                    break
                d.vuelta(n=3)
                d.tira(1, 5)
                d.espera(lambda: d.pitado)
                r.sigue()
            d.vuelta(n=4)
        for k in range(60):
            d = r.dos()
            d.lleva(2, 84, 72)
            d.gira(1, 4)
            d.vuelta(n=k + 2)
            g = m.guarda()
            f(d)
            if d.puntos == (2, 0):
                m.recupera(g)
                return r.rueda(lambda: f(d))
        raise AssertionError("no entran los dos")

    @nueva
    def fuera():
        """J1 pisa la banda de abajo con el balon."""
        d = r.dos()
        d.lleva(2, 72, 90)
        d.lleva(1, 104, 60)
        d.gira(1, 3)

        def f():
            d.espera(lambda: d.pitado, "abajo")
            r.sigue()
            d.vuelta(n=4)
        return r.rueda(f)

    @nueva
    def campo_atras():
        """J1 pasa del centro y vuelve."""
        d = r.dos()
        d.lleva(2, 72, 90)
        d.lleva(1, 84, 58)

        def f():
            d.lleva(1, 84, 68)
            d.vuelta(n=3)
            d.espera(lambda: d.pitado, "izq")
            r.sigue()
            d.vuelta(n=4)
        return r.rueda(f)

    @nueva
    def dobles():
        """J1 salta y cae con el balon en las manos."""
        d = r.dos()
        d.lleva(2, 72, 90)
        d.gira(1, 12)

        def f():
            d.vuelta(n=3)
            d.salta(1)
            d.espera(lambda: d.pitado)
            r.sigue()
            d.vuelta(n=4)
        return r.rueda(f)

    @nueva
    def sin_fuerzas():
        """J1 corre hasta quedarse sin fuerzas: la barra baja, va mas despacio y salta la mitad."""
        d = r.dos()
        d.lleva(2, 72, 90)
        while d.f(1, 10) > 2:
            d.vuelta("izq", n=5).vuelta("der", n=5)

        def f():
            for _ in range(5):
                d.vuelta("izq", n=5).vuelta("der", n=5)
            d.tira(1, 3)
            d.espera(lambda: not d.aire(1))
            d.vuelta(n=12)
        return r.rueda(f)

    @nueva
    def el_msx_ataca():
        """El MSX, solo ante la canasta: va recto a machacar."""
        r.uno(1)
        d = Dos(m, False)
        d.espera(lambda: d.tiene(2))

        def f():
            d.espera(lambda: d.puntos[1], "")
            d.espera(lambda: not d.aire(2))
            d.vuelta(n=3)
        d.lleva(1, 104, 84)
        return r.rueda(f)

    @nueva
    def el_msx_tira():
        """Si J1 tapa el aro, el MSX elige otro sitio y tira en salto."""
        r.uno(1)
        d = Dos(m, False)
        d.espera(lambda: d.tiene(2))
        d.lleva(1, 84, 14)

        def f():
            d.espera(lambda: d.jugada & 2 or d.pitado)
            d.espera(lambda: not d.jugada & 6)
            d.vuelta(n=10)
        return r.rueda(f)

    @nueva
    def jugada_ganadora():
        """El principio de un partido en el nivel NBA: quitarselo, llevarlo sin ensenarselo y meterla, dos veces."""
        r.uno(2)

        def f():
            while m.mem[0x9401] < 5:
                m.mando(P.decide(P.Estado(m)))
                m.hasta(VUELTA)
            m.suelta()
            m.cuadros(60)
        return r.rueda(f)

    def acaba(tope):
        """El partido con el piloto hasta que quede tan poco como `tope` en las dos cifras de los segundos."""
        while not (m.mem[0x93E7] == 0x30 and bytes(m.mem[0x93E8:0x93EA]).decode() <= tope and not m.mem[0x9400]):
            m.mando(P.decide(P.Estado(m)))
            q = m.hasta(VUELTA, 0xA893)
            if q == 0xA893:
                m.pulsa(" ")
                m.hasta(VUELTA)

    def remate(fin):
        def f():
            while m.hasta(VUELTA, 0xA21F) == VUELTA:
                m.mando(P.decide(P.Estado(m)))
            m.suelta()
            m.cuadros(260)
            m.pulsa(" ")
            m.hasta(fin)
            m.suelta()
            m.cuadros(60)
        return f

    @nueva
    def descanso():
        """Se acaba la primera parte: la bocina, la cortina, los dos jugadores que entran y las estadisticas; y la segunda."""
        r.uno()
        acaba("03")
        return r.rueda(remate(VUELTA))

    @nueva
    def final():
        """El final del partido, y el menu."""
        r.uno()
        acaba("03")
        remate(VUELTA)()
        acaba("03")
        return r.rueda(remate(0xA694))

    @nueva
    def expulsado():
        """La quinta personal: el partido se acaba ahi."""
        d = r.dos()
        for k in range(5):
            if not d.tiene(1):                                          # que lo tenga J1, en su campo
                d.lleva(1, 84, 24)
                d.gira(2, 4) if d.tiene(2) else None
                r.sigue()
                d.lleva(2, 104, 70)
                d.salta(2)
                d.espera(lambda: d.pitado)
                r.sigue()
            d.vuelta(n=2)
            d.lleva(2, 84, d.x(1) + 14)
            d.gira(1, 4)

            def falta():
                while not d.pitado:
                    d.vuelta("", "" if d.f(2, -2) & 0x80 else "boton" if d.f(2, 1) & 0x20 else "izq")
            if k == 4:
                break
            falta()
            r.sigue()
            for _ in range(2):
                if d.tiene(1) and d.m.mem[0x93D6] & 7:
                    d.vuelta(n=2)
                    d.tira(1, 5)
                    d.espera(lambda: d.pitado)
                    r.sigue()

        def f():
            falta()
            m.suelta()
            while m.hasta(VUELTA, 0xA21F) == VUELTA:
                if d.tiene(1):
                    d.tira(1, 5) if not d.aire(1) and not d.pitado else None
                m.suelta()
            m.cuadros(300)
        return r.rueda(f)

    @nueva
    def abandona():
        """SHIFT, CTRL y ESC a la vez dejan el partido."""
        d = r.dos()

        def f():
            d.vuelta(n=5)
            m.pulsa("shift", "ctrl", "esc")
            m.hasta(0xA694)
            m.suelta()
            m.cuadros(60)
        return r.rueda(f)
    return esc


def main():
    carpeta = sys.argv[1] if len(sys.argv) > 1 else "work/web/gif"
    os.makedirs(carpeta, exist_ok=True)
    r = Rodaje()
    esc = escenas(r)
    total = 0
    for n in sys.argv[2:] or esc:
        antes = r.distintos, r.cotejos
        try:
            g = esc[n]()
        except (AssertionError, SystemExit) as e:
            print("%-26s FALLA: %s" % (n, e), flush=True)
            total += 1
            continue
        g.guarda(os.path.join(carpeta, n + ".gif"))
        print("%-26s %4d imagenes %6.1f s  %4d cotejos %d distintos  %6d KB" % (n, len(g), sum(g.durs) / 1000, r.cotejos - antes[1], r.distintos - antes[0], os.path.getsize(os.path.join(carpeta, n + ".gif")) // 1024), flush=True)
    print("en total: %d cotejos, %d bytes distintos" % (r.cotejos, r.distintos))
    sys.exit(1 if r.distintos or total else 0)


if __name__ == "__main__":
    main()
