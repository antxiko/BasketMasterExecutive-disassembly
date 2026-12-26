# How to win every time

![the winning play](imagenes/jugada_ganadora.gif)

*Two baskets in a row on the NBA level.*

A play in three steps comes out of the rules:

- **Take it.** Get in their way, face to face, and press the button when the ball is within reach.
- **Carry it hidden.** Run to the right and, if they get to the ball, turn so as to leave it on the other side.
- **Shoot from the bottom right corner.** It is almost under the hoop and it is worth three. At first 15 out of 16 go in; as soon as the aim rises, all of them. If you cannot get there, dunk.

We set it to play by itself, with the keys and without touching the memory (`tools/partida.py`): **96 matches, 96 won**.

| Level | Won | The closest | The widest | The computer, fouled out |
|---|---|---|---|---|
| NOVATO | 32 of 32 | 23 to 4 | 127 to 2 | 1 |
| AMATEUR | 32 of 32 | 28 to 0 | 172 to 0 | 0 |
| NBA | 32 of 32 | 23 to 8 | 102 to 2 | 24 |

On NBA it reacts so fast that it piles up fouls. That it always won does not prove it cannot lose.

## How the computer plays

![the computer attacks](imagenes/el_msx_ataca.gif)

*With the ball it always goes to the same place, under the hoop, to dunk (0x8813 in `juego.asm`).*

![the computer shoots](imagenes/el_msx_tira.gif)

*If you cover the hoop, it goes to a random spot and takes a jump shot (0x8825).*

- When it is tired it stops, and turns its back on you.
- Without the ball, it chases whoever has it and presses the button as soon as it is within reach.
- **The level only changes its reflexes** and how precisely it lines up to shoot (0x86A2): NOVATO changes its mind one time in three; AMATEUR, one in two; NBA, always. It does not run faster or shoot better.
