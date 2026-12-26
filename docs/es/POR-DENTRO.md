# Por dentro

## Rehacer la cinta

La cinta no se distribuye. Con la tuya en la raíz como `basketexec.tsx` (49.011 bytes, sha1 `59312beeb395fb1eb42c3f8b9fdcd4b7f28c86d5`):

    make              # trazado, listados, la cinta montada byte a byte y comprobaciones
    make test         # las pruebas (las del juego necesitan gcc y una BIOS de MSX)
    make imagenes     # las imágenes (necesita PIL)
    make gif          # las partidas y los GIF
    make sonidos      # los MP3 (necesita lameenc)
    make lecturas     # qué parte de la cinta usa el juego
    make web          # las páginas, con Jekyll

`make verify` reensambla los cinco listados, vuelve a montar la cinta con ellos y la compara entera con la original.

## Las cifras

| | |
|---|---|
| bytes en los cinco listados | 48.266 |
| de ellos, código | 12.659 |
| y datos, con nombre | 35.607 |
| bytes sin identificar | 0 |
| instrucciones | 5.942 |
| instrucciones comentadas | 3.066 (51,6 %) |
| rutinas y etiquetas | 818 |

El ritmo sale de contar ciclos en nuestro emulador, a 50 Hz: no está comparado con un MSX.

## La cinta

Un cargador en BASIC y tres programas:

| En la cinta | Listado | Qué es |
|---|---|---|
| 0xB3B0-0xDD18 | `pantalla.asm` | la pantalla de carga y la biblioteca de rutinas |
| 0x8534-0xCFF3 | `dibujos.asm`, `titulo.asm` y `mueve.asm` | los dibujos, los sonidos, el rótulo y la rutina que los reparte |
| 0x84D0-0xCD30 | `juego.asm` | el juego |

Los tres se cargan casi en el mismo sitio. Por eso el segundo se quita de en medio: busca memoria debajo del BASIC y deja allí los dibujos (0xCF08 de `mueve.asm`).

## El programa

| | |
|---|---|
| `vuelta` (0x8554) | el bucle del partido, unas siete u ocho veces por segundo |
| `piensa_el_msx` (0x870E) | el rival |
| `entra_o_no` (0x8B32) | la fórmula del tiro |
| `alcanza_el_balon` (0x8CF7) | quién tiene el balón a mano |
| `boton` (0x8E5A) | saltar, coger, robar o empujar |
| `en_el_aire` (0x8F76) | el salto |
| `pinta_por_orden` (0x94B0) | pinta de atrás adelante |
| `vuela_el_tiro` (0x9A1B) | el vuelo del balón |
| `mueve_jugador` (0x9C83) | correr y girarse |
| `repite_ampliado` (0xA82C) | la repetición |
| `a_la_pantalla` (0xB1FE) | de la copia a la pantalla |

## Tres trucos

- **La repetición no guarda imágenes.** En cada vuelta apunta los 79 bytes que describen el partido (0xA969) y, tras un mate, vuelve a pintar las últimas catorce, al doble de tamaño.
- **El balón sube y baja con la misma tabla**, leída primero hacia delante y luego al revés (0x9B69).
- **Las teclas están escritas dentro del programa.** Cambiarlas es cambiar las instrucciones que las leen (0xAE40).
