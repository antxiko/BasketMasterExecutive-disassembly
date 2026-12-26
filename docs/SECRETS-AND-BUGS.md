# Secrets and bugs

Found by reading the listing and checked by running the game, except where stated.

## One bit that will not let you play

The copy of the tape this work comes from **loads, shows the menu and hangs when the match starts**. At address 0x9327 in `juego.asm` it has the byte C1, and the other six editions we compared have C3. They differ by **a single bit**:

| | Byte | What it does |
|---|---|---|
| This copy | C1 | throws away the return address, and the program ends up in the middle of the BASIC |
| The others | C3 | jumps to colour the row below the court, and carries on |

The listing keeps it, because it rebuilds the tape as it is. To play, **our emulator puts that byte right, and it is the only thing changed** in all the matches on this site. We suppose the fault is in the copy and not Dinamic's, because no other edition has it.

## The three-pointer under the hoop

![the three-pointer under the hoop](imagenes/triple_bajo_el_aro.gif)

The two-point area ends in a straight line at the top and at the bottom. Past that line **everything is worth three, even if you are touching the basket** (0x99C9). It is the basis of [the play that always wins](HOW-TO-WIN.html).

## The two baskets are not the same

On the top curve, player 2's two-point area reaches two steps further than player 1's (0x9A0C): from that spot, one gets three points and the other, two.

## The hidden way out

![leaving the match](imagenes/abandona.gif)

**SHIFT, CTRL and ESC together** leave the match and go back to the menu (0x8685). The game does not say so anywhere.

## The joystick missing from the menu

The options only mention the keyboard, but in REDEFINIR (redefine), when it asks for a key, **you can move the stick**: the program treats the joysticks as if they were more keys (0xD564 in `pantalla.asm`). We tried it in the first port.

## Whoever is not needed, out

During free throws the other player does not vanish: the game places them off the screen (0x9211).

## On the tape and not used

- A noise that never sounds (0x7B7F in `dibujos.asm`).
- The menu music with one voice fewer (0x7F71 in `dibujos.asm`).
- A piece of the scoreboard (0x784A in `dibujos.asm`).
- Bits of an earlier version of the game, among them another way of recording the replay (0xA9C7 in `juego.asm`).
- Almost half of the routines in the first file. We suppose it was a collection Dinamic used in several games.

## The other editions

We compared them, we did not play them.

- **Another copy of the Spanish edition** is the same game with the bit right. It is the good one to play.
- **Dinamic's English ones** change the texts, lack the loading screen and call the opponent DINAMIC.
- **Imagine's English one** changes the menu and the loading screen. We have seen no changes in the rules.
