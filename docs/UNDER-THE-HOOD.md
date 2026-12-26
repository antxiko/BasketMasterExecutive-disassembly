# Under the hood

## Rebuilding the tape

The tape is not distributed. With yours in the root as `basketexec.tsx` (49,011 bytes, sha1 `59312beeb395fb1eb42c3f8b9fdcd4b7f28c86d5`):

    make              # trace, listings, the tape put together byte by byte and checks
    make test         # the tests (those of the game need gcc and an MSX BIOS)
    make imagenes     # the pictures (needs PIL)
    make gif          # the games played and the GIFs
    make sonidos      # the MP3s (needs lameenc)
    make lecturas     # which part of the tape the game uses
    make web          # the pages, with Jekyll

`make verify` reassembles the five listings, puts the tape back together with them and compares all of it with the original.

## The figures

| | |
|---|---|
| bytes in the five listings | 48,266 |
| of which, code | 12,659 |
| and data, all named | 35,607 |
| unidentified bytes | 0 |
| instructions | 5,942 |
| commented instructions | 3,066 (51.6%) |
| routines and labels | 818 |

The pace comes from counting cycles on our emulator, at 50 Hz: it has not been compared with an MSX.

## The tape

A loader in BASIC and three programs:

| On the tape | Listing | What it is |
|---|---|---|
| 0xB3B0-0xDD18 | `pantalla.asm` | the loading screen and the library of routines |
| 0x8534-0xCFF3 | `dibujos.asm`, `titulo.asm` and `mueve.asm` | the drawings, the sounds, the title and the routine that shares them out |
| 0x84D0-0xCD30 | `juego.asm` | the game |

All three load at almost the same place. That is why the second gets out of the way: it looks for memory underneath the BASIC and leaves the drawings there (0xCF08 in `mueve.asm`).

## The program

| | |
|---|---|
| `vuelta` (0x8554) | the loop of the match, some seven or eight times per second |
| `piensa_el_msx` (0x870E) | the opponent |
| `entra_o_no` (0x8B32) | the formula of the shot |
| `alcanza_el_balon` (0x8CF7) | who has the ball within reach |
| `boton` (0x8E5A) | jumping, catching, stealing or pushing |
| `en_el_aire` (0x8F76) | the jump |
| `pinta_por_orden` (0x94B0) | paints from back to front |
| `vuela_el_tiro` (0x9A1B) | the flight of the ball |
| `mueve_jugador` (0x9C83) | running and turning |
| `repite_ampliado` (0xA82C) | the replay |
| `a_la_pantalla` (0xB1FE) | from the copy to the screen |

## Three tricks

- **The replay does not store pictures.** On each pass it writes down the 79 bytes that describe the match (0xA969) and, after a dunk, paints the last fourteen again, at twice the size.
- **The ball goes up and down with the same table**, read first forwards and then backwards (0x9B69).
- **The keys are written inside the program.** Changing them means changing the instructions that read them (0xAE40).
