# El sonido

Los MP3 salen de ejecutar el juego y sintetizar lo que escribe en el chip de sonido (`tools/sonidos.py`): no están grabados de un MSX.

| La música | |
|---|---|
| El menú (0x7EAF de `dibujos.asm`) | <audio controls src="../audio/musica_menu.mp3"></audio> |
| Las estadísticas (0x7EF9) | <audio controls src="../audio/musica_estadisticas.mp3"></audio> |

**Durante el partido no hay música.**

| Los ruidos | |
|---|---|
| El balón, al botar o en el aro (0x7B76) | <audio controls src="../audio/bote.mp3"></audio> |
| El balón por la red (0x7B51) | <audio controls src="../audio/red.mp3"></audio> |
| El público (0x7AE8) | <audio controls src="../audio/publico.mp3"></audio> |
| Falta (0x7B94) | <audio controls src="../audio/falta.mp3"></audio> |

| Por el altavoz del teclado | |
|---|---|
| El final de cada parte (0xA9AD de `juego.asm`) | <audio controls src="../audio/bocina.mp3"></audio> |
| Una tecla elegida (0xADDF) | <audio controls src="../audio/pitido.mp3"></audio> |
| Una tecla repetida (0xAD91) | <audio controls src="../audio/zumbido.mp3"></audio> |
