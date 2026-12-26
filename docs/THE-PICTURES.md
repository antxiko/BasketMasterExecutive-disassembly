# The pictures

Drawn from the tape's bytes (`tools/imagenes.py`) and compared with the running game: 1,461 pictures from the GIFs and more than a thousand from a whole match come out identical byte by byte.

## The players

![running with the ball](imagenes/corre_con_balon.gif)

![running without it](imagenes/corre_sin_balon.gif)

![standing, bouncing it](imagenes/parado_botando.gif)

*The top row, player 1; the bottom one, player 2.*

![player 1, pose by pose](imagenes/posturas_j1.png)

![player 2](imagenes/posturas_j2.png)

**Both have the same body and only the head changes** (0x963B in `juego.asm`). The head turns by itself towards the opponent when they are near. The colour is not theirs but that of the floor they stand on: that is why they turn yellow in front of the adverts.

![the 74 drawings](imagenes/dibujos.png)

*The 74 drawings everything is built from. In grey, what lets the background show through.*

## The court

![the court](imagenes/pista.png)

![the court, without colours](imagenes/pista_sola.png)

![the crowd](imagenes/publico.gif)

![the crowd, sitting](imagenes/grada.png)

![a piece of it, standing](imagenes/publico_en_pie.png)

![the left net](imagenes/red_izquierda.gif)

![the right net](imagenes/red_derecha.gif)

![the ball and its shadow](imagenes/balon.png)

There is not a single sprite: everything is painted by the program on a copy of the screen, from back to front, and dumped whole (0xB1FE). It runs at some seven or eight pictures per second.

## The scoreboards

![a scoreboard](imagenes/marcador.png)

*A made-up example: it is not from a match.*

![backcourt violation](imagenes/aviso_campo_atras.png)

![basket](imagenes/aviso_canasta.png)

![double dribble](imagenes/aviso_dobles.png)

![out](imagenes/aviso_fuera.png)

![personal foul](imagenes/aviso_personal.png)

![the pieces](imagenes/marcador_piezas.png)

*The five notices, and the pieces of the scoreboard. The first one is not used.*

## The screens

![the loading screen](imagenes/presentacion.png)

![its drawings](imagenes/presentacion_dibujos.png)

*The fifteen drawings that make the loading screen move.*

![the menu](imagenes/menu.png)

![the title](imagenes/rotulo.png)

![the letters](imagenes/letras.png)

*The letters. The lower case ones never appear.*
