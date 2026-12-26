# Secretos y fallos

Encontrados leyendo el listado y comprobados ejecutando el juego, salvo donde se dice.

## Un bit que no deja jugar

La copia de la cinta de la que sale este trabajo **carga, enseña el menú y se cuelga al empezar el partido**. En la dirección 0x9327 de `juego.asm` trae el byte C1, y las otras seis ediciones que hemos comparado traen C3. Se diferencian en **un solo bit**:

| | Byte | Lo que hace |
|---|---|---|
| Esta copia | C1 | tira la dirección de vuelta, y el programa acaba en mitad del BASIC |
| Las demás | C3 | salta a colorear la fila de debajo de la pista, y sigue |

El listado lo conserva, porque rehace la cinta tal como es. Para jugar, **nuestro emulador pone ese byte bien, y es lo único que se cambia** en todas las partidas de esta web. Suponemos que el fallo es de la copia y no de Dinamic, porque ninguna otra edición lo tiene.

## El triple de debajo del aro

![el triple de debajo del aro](../imagenes/triple_bajo_el_aro.gif)

La zona de dos puntos acaba en una línea recta por arriba y por abajo. Pasada esa línea **todo vale tres, aunque estés tocando la canasta** (0x99C9). Es la base de [la jugada que gana siempre](COMO-GANAR.html).

## Las dos canastas no son iguales

En la curva de arriba, la zona de dos del jugador 2 llega dos pasos más lejos que la del jugador 1 (0x9A0C): desde ese sitio, a uno le valen tres puntos y al otro, dos.

## La salida escondida

![dejar el partido](../imagenes/abandona.gif)

**SHIFT, CTRL y ESC a la vez** dejan el partido y vuelven al menú (0x8685). No lo dice en ninguna parte del juego.

## El joystick que no sale en el menú

Las opciones solo hablan de teclado, pero en REDEFINIR, cuando pide una tecla, **se puede mover la palanca**: el programa trata los joysticks como si fueran más teclas (0xD564 de `pantalla.asm`). Lo hemos probado en el primer puerto.

## Quien sobra, fuera

En los tiros libres el otro jugador no desaparece: el juego lo coloca fuera de la pantalla (0x9211).

## Lo que está en la cinta y no se usa

- Un ruido que no suena nunca (0x7B7F de `dibujos.asm`).
- La música del menú con una voz menos (0x7F71 de `dibujos.asm`).
- Una pieza del marcador (0x784A de `dibujos.asm`).
- Trozos de una versión anterior del juego, entre ellos otra forma de grabar la repetición (0xA9C7 de `juego.asm`).
- Casi la mitad de las rutinas del primer fichero. Suponemos que era una colección que Dinamic usaba en varios juegos.

## Las otras ediciones

Las hemos comparado, no jugado.

- **Otra copia de la edición española** es el mismo juego con el bit bien. Es la buena para jugar.
- **Las inglesas de Dinamic** cambian los textos, no traen la pantalla de carga y llaman DINAMIC al rival.
- **La inglesa de Imagine** cambia el menú y la pantalla de carga. No hemos visto cambios en las reglas.
