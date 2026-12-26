# Los dibujos

Dibujados con los bytes de la cinta (`tools/imagenes.py`) y comparados con el juego ejecutado: 1.461 imágenes de los GIF y más de mil de un partido entero salen iguales byte a byte.

## Los jugadores

![corriendo con el balón](../imagenes/corre_con_balon.gif)

![corriendo sin él](../imagenes/corre_sin_balon.gif)

![parado, botando](../imagenes/parado_botando.gif)

*La fila de arriba, el jugador 1; la de abajo, el 2.*

![el jugador 1, postura a postura](../imagenes/posturas_j1.png)

![el jugador 2](../imagenes/posturas_j2.png)

**Los dos tienen el mismo cuerpo y solo cambian de cabeza** (0x963B de `juego.asm`). La cabeza se vuelve sola hacia el rival cuando está cerca. El color no es suyo, sino del suelo que pisan: por eso se ponen amarillos delante de los anuncios.

![los 74 dibujos](../imagenes/dibujos.png)

*Los 74 dibujos con los que se monta todo. En gris, lo que deja ver el fondo.*

## La pista

![la pista](../imagenes/pista.png)

![la pista, sin colores](../imagenes/pista_sola.png)

![la grada](../imagenes/publico.gif)

![la grada, sentada](../imagenes/grada.png)

![un trozo, en pie](../imagenes/publico_en_pie.png)

![la red izquierda](../imagenes/red_izquierda.gif)

![la red derecha](../imagenes/red_derecha.gif)

![el balón y su sombra](../imagenes/balon.png)

No hay ni un sprite: todo se pinta por programa en una copia de la pantalla, de atrás adelante, y se vuelca entera (0xB1FE). Va a unas siete u ocho imágenes por segundo.

## Los marcadores

![un marcador](../imagenes/marcador.png)

*Un ejemplo compuesto: no es de una partida.*

![campo atrás](../imagenes/aviso_campo_atras.png)

![canasta](../imagenes/aviso_canasta.png)

![dobles](../imagenes/aviso_dobles.png)

![fuera](../imagenes/aviso_fuera.png)

![personal](../imagenes/aviso_personal.png)

![las piezas](../imagenes/marcador_piezas.png)

*Los cinco avisos, y las piezas del marcador. La primera no se usa.*

## Las pantallas

![la pantalla de carga](../imagenes/presentacion.png)

![sus dibujos](../imagenes/presentacion_dibujos.png)

*Los quince dibujos con los que se mueve la pantalla de carga.*

![el menú](../imagenes/menu.png)

![el rótulo](../imagenes/rotulo.png)

![las letras](../imagenes/letras.png)

*Las letras. Las minúsculas no salen nunca.*
