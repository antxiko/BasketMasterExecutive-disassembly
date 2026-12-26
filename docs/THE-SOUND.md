# The sound

The MP3s come from running the game and synthesising what it writes to the sound chip (`tools/sonidos.py`): they are not recorded from an MSX.

| The music | |
|---|---|
| The menu (0x7EAF in `dibujos.asm`) | <audio controls src="audio/musica_menu.mp3"></audio> |
| The statistics (0x7EF9) | <audio controls src="audio/musica_estadisticas.mp3"></audio> |

**There is no music during the match.**

| The noises | |
|---|---|
| The ball, bouncing or on the rim (0x7B76) | <audio controls src="audio/bote.mp3"></audio> |
| The ball through the net (0x7B51) | <audio controls src="audio/red.mp3"></audio> |
| The crowd (0x7AE8) | <audio controls src="audio/publico.mp3"></audio> |
| Foul (0x7B94) | <audio controls src="audio/falta.mp3"></audio> |

| Through the keyboard's speaker | |
|---|---|
| The end of each half (0xA9AD in `juego.asm`) | <audio controls src="audio/bocina.mp3"></audio> |
| A key chosen (0xADDF) | <audio controls src="audio/pitido.mp3"></audio> |
| A key already used (0xAD91) | <audio controls src="audio/zumbido.mp3"></audio> |
