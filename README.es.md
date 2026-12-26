# Basket Master Executive Version - desensamblado comentado

*(Also [in English](README.md).)*

El desensamblado comentado de **Basket Master Executive Version** (Dinamic, 1987) para MSX, una cinta con la pantalla de carga, los dibujos y el juego.

- **100 %** del binario explicado: 12.659 bytes de código y 35.607 de datos con nombre; ni un byte sin asignar.
- **51,6 %** de las instrucciones comentadas, 818 rutinas y etiquetas.
- El listado reensambla en el volcado **byte a byte** (`make verify`).
- La fórmula del tiro, con su mapa: [LAS REGLAS](docs/es/LAS-REGLAS.md). La jugada que ganó 96 partidos de 96: [CÓMO GANAR SIEMPRE](docs/es/COMO-GANAR.md).
- El bit que no deja jugar, los triples debajo del aro y otros hallazgos: [SECRETOS Y FALLOS](docs/es/SECRETOS-Y-FALLOS.md).
- Cada imagen y cada sonido sale de leer la cinta o de ejecutarla en nuestro propio emulador.

La web: <https://antxiko.github.io/BasketMasterExecutive-disassembly/es/>
(en inglés: <https://antxiko.github.io/BasketMasterExecutive-disassembly/>).

## Rehacerlo

La imagen del original no se distribuye. Pon la tuya en la raíz como `basketexec.tsx` (sha1 `59312bee...`) y ejecuta `make`. Los detalles están en [POR DENTRO](docs/es/POR-DENTRO.md).

## Legal

El juego es de sus titulares. La licencia de `LICENSE` cubre solo las herramientas, los comentarios, el análisis y la documentación. Lee [AVISO-LEGAL.md](AVISO-LEGAL.md).
