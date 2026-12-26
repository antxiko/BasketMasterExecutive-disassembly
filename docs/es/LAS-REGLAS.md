# Las reglas

Las que de verdad aplica el programa, sacadas del listado y comprobadas ejecutándolo.

## Si entra o no

Cuando el balón llega al aro, el juego calcula lo difícil que era el tiro y **lo enfrenta a un número al azar** (0x8B32 de `juego.asm`):

    dificultad = distancia x 50 / 70
               + paso x 35 / 8
               + (22 - fuerzas) x 10 / 23
               + (50 - puntería) x 5 / 50

    entra si  dificultad x (4 + un número al azar de 0 a 15)  es menor que 256

- **El paso** es el momento del salto en que se suelta. El mejor es el quinto.
- **Las fuerzas** son la barra de encima del marcador. Corriendo se gastan y quieto se recuperan.
- **La puntería** es una racha: meterla la sube y fallar la baja. No se ve en la pantalla.

Con dificultad 13 o menos **entra siempre**; con 64 o más, **nunca**.

![desde dónde entra](../imagenes/mapa_de_tiro.png)

*La fórmula pintada sobre la pista, atacando a la derecha: cuanto más claro, más fácil. Verde, dos puntos; azul, tres; rojo, el mate.*

## El mate

**No pasa por la fórmula: entra siempre** (0x97CB). Hacen falta tres fuerzas y saltar al lado del aro. Solo se falla si el rival lo corta en el aire o si te lo llevas por delante:

![personal en el mate](../imagenes/personal_en_el_mate.gif)

*Personal, y la canasta no vale.*

## Lo que se pita

![dobles](../imagenes/dobles.gif)

*DOBLES: caer del salto con el balón en las manos.*

![fuera](../imagenes/fuera.gif)

*FUERA: pasar la línea de arriba o la de abajo. Por los lados no se puede salir.*

![campo atrás](../imagenes/campo_atras.gif)

*CAMPO ATRAS: volver al campo propio.*

![personal y tiros libres](../imagenes/personal_y_tiros_libres.gif)

*PERSONAL: pulsar el botón pegado al rival sin tener el balón a mano.*

La personal da un tiro libre, **y otro solo si entra el primero** (0x863A). Después saca el que hizo la falta.

![expulsado](../imagenes/expulsado.gif)

*A la quinta personal se acaba el partido (0x863E).*

## Las fuerzas

![sin fuerzas](../imagenes/sin_fuerzas.gif)

*Con la barra vacía se corre menos y se salta la mitad.*

## El reloj

Cuenta cincuenta golpes por segundo, los de un MSX europeo. En uno de 60 Hz cada parte duraría 4 minutos y 10 segundos; eso está calculado, no probado. **Un tiro que está en el aire cuando se acaba el tiempo no vale** (0x8593).

## Con el de 1986

| | Basket Master | Executive Version |
|---|---|---|
| Si entra | una suma, sin suerte | una suma contra un número al azar |
| El mate | entra siempre | entra siempre, pero se puede cortar |
| La personal | dos tiros libres | uno, y otro si entra |
| Expulsado | a la sexta, y con un fallo | a la quinta |
| El ordenador | juega siempre igual | tres niveles |
| Tiro en el aire al acabar | vale | no vale |

Son dos programas distintos. El otro está en [su propio desensamblado](https://antxiko.github.io/BasketMaster-disassembly/es/).
