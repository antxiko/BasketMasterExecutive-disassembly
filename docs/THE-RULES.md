# The rules

The ones the program really applies, taken from the listing and checked by running it.

## Whether it goes in

When the ball reaches the hoop, the game works out how difficult the shot was and **pits it against a random number** (0x8B32 in `juego.asm`):

    difficulty = distance x 50 / 70
               + step x 35 / 8
               + (22 - strength) x 10 / 23
               + (50 - aim) x 5 / 50

    it goes in if  difficulty x (4 + a random number from 0 to 15)  is less than 256

- **The step** is the moment of the jump at which you let go. The best is the fifth.
- **The strength** is the bar above the scoreboard. Running uses it up and standing still brings it back.
- **The aim** is a streak: scoring raises it and missing lowers it. It is not shown on the screen.

With a difficulty of 13 or less **it always goes in**; with 64 or more, **never**.

![where it goes in from](imagenes/mapa_de_tiro.png)

*The formula painted on the court, attacking to the right: the lighter, the easier. Green, two points; blue, three; red, the dunk.*

## The dunk

**It does not go through the formula: it always goes in** (0x97CB). It takes three units of strength and a jump beside the hoop. It only fails if the opponent stops it in the air or if you run them over:

![a foul in the dunk](imagenes/personal_en_el_mate.gif)

*A personal foul, and the basket does not count.*

## What gets called

![double dribble](imagenes/dobles.gif)

*DOBLES, double dribble: landing from the jump with the ball in your hands.*

![out](imagenes/fuera.gif)

*FUERA, out: crossing the line at the top or at the bottom. You cannot go out at the sides.*

![backcourt violation](imagenes/campo_atras.gif)

*CAMPO ATRAS, backcourt violation: going back to your own half.*

![a personal foul and free throws](imagenes/personal_y_tiros_libres.gif)

*PERSONAL, personal foul: pressing the button right against the opponent without the ball within reach.*

A personal foul gives one free throw, **and another only if the first goes in** (0x863A). Then whoever committed the foul gets the ball.

![fouled out](imagenes/expulsado.gif)

*The fifth personal foul ends the match (0x863E).*

## The strength

![out of strength](imagenes/sin_fuerzas.gif)

*With the bar empty you run less and jump half as high.*

## The clock

It counts fifty beats per second, those of a European MSX. On a 60 Hz one each half would last 4 minutes and 10 seconds; that is worked out, not tried. **A shot in the air when time runs out does not count** (0x8593).

## Against the 1986 one

| | Basket Master | Executive Version |
|---|---|---|
| Whether it goes in | a sum, with no luck | a sum against a random number |
| The dunk | always goes in | always goes in, but it can be stopped |
| The personal foul | two free throws | one, and another if it goes in |
| Fouled out | at the sixth, and with a bug | at the fifth |
| The computer | always plays the same | three levels |
| Shot in the air at the end | counts | does not count |

They are two different programs. The other one has [its own disassembly](https://antxiko.github.io/BasketMaster-disassembly/).
