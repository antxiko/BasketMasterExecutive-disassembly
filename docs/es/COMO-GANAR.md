# Cómo ganar siempre

![la jugada ganadora](../imagenes/jugada_ganadora.gif)

*Dos canastas seguidas en el nivel NBA.*

De las reglas sale una jugada en tres pasos:

- **Quitárselo.** Ponerse en su camino, de frente, y pulsar el botón cuando el balón queda a mano.
- **Llevarlo escondido.** Correr hacia la derecha y, si llega al balón, girarse para dejarlo del otro lado.
- **Tirar desde la esquina de abajo a la derecha.** Está casi debajo del aro y vale tres. Al principio entran 15 de cada 16; en cuanto sube la puntería, todos. Si no se llega, el mate.

La hemos puesto a jugar sola, con las teclas y sin tocar la memoria (`tools/partida.py`): **96 partidos, 96 ganados**.

| Nivel | Ganados | El más justo | El más amplio | El ordenador, expulsado |
|---|---|---|---|---|
| NOVATO | 32 de 32 | 23 a 4 | 127 a 2 | 1 |
| AMATEUR | 32 de 32 | 28 a 0 | 172 a 0 | 0 |
| NBA | 32 de 32 | 23 a 8 | 102 a 2 | 24 |

En NBA reacciona tan deprisa que se carga de faltas. Que haya ganado siempre no demuestra que no pueda perder.

## Cómo juega el ordenador

![el ordenador ataca](../imagenes/el_msx_ataca.gif)

*Con el balón va siempre al mismo sitio, debajo del aro, a machacar (0x8813 de `juego.asm`).*

![el ordenador tira](../imagenes/el_msx_tira.gif)

*Si le tapas el aro, se va a un punto al azar y tira en salto (0x8825).*

- Cuando está cansado se para, y te da la espalda.
- Sin el balón, persigue a quien lo lleva y pulsa el botón en cuanto lo tiene a mano.
- **El nivel solo cambia sus reflejos** y la precisión con que se coloca para tirar (0x86A2): NOVATO cambia de idea una de cada tres veces; AMATEUR, una de cada dos; NBA, siempre. No corre más ni tira mejor.
