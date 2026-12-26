#!/usr/bin/env python3
"""EL CONTENIDO de la web de este juego: lo unico que es de este juego. Las cifras las comprueba tests/test_web.py."""

NOMBRE = 'Basket Master Executive Version'
EDITOR = 'Dinamic'
ANIO = 1987
REPOSITORIO = 'https://github.com/antxiko/BasketMasterExecutive-disassembly'
SHA1 = '59312beeb395fb1eb42c3f8b9fdcd4b7f28c86d5'
TAM = 48266
CODIGO = 12659
DATOS = 35607
RUTINAS = 818
INSTRUCCIONES = 5942
COMENTARIOS = 3066


def densidad(idioma):
    """El porcentaje comentado, con la coma o el punto de cada idioma."""
    d = "%.1f" % (100.0 * COMENTARIOS / INSTRUCCIONES)
    return d.replace(".", ",") if idioma == "es" else d


PIE_LEGAL = {'es': '<em>Basket Master Executive Version</em> es un juego de Dinamic de 1987 para MSX. Todos los derechos sobre el juego '
       'siguen siendo de sus titulares. Este trabajo es de preservaci&oacute;n, estudio y documentaci&oacute;n, y la imagen del '
       'original no se distribuye.',
 'en': '<em>Basket Master Executive Version</em> is a 1987 Dinamic game for the MSX. All rights in the game remain with their '
       'holders. This is preservation, study and documentation work, and the image of the original is not distributed.'}

PORTADA = {'es': {'titulo': 'Fernando Mart&iacute;n Basket Master Executive Version - desensamblado comentado',
        'claim': 'El segundo baloncesto uno contra uno de Dinamic. Aqu&iacute; est&aacute; <b>la f&oacute;rmula que decide si '
                 'entra un tiro</b>, con su mapa, y la jugada que sale de ella: <b>96 partidos, 96 ganados</b>. Y sus secretos: '
                 'triples debajo del aro, una salida escondida y una cinta que <b>no deja jugar por un solo bit</b>.',
        'ficha': ['Dinamic - <b>(c) 1987</b>',
                  '<b>sin firmar</b>',
                  'cinta de <b>49.011 bytes</b>',
                  '<b>MSX</b>, 64 KB',
                  'Volcado <b>59312bee...</b>'],
        'aviso': '<b>Aqu&iacute; no hay capturas de otro emulador.</b> Cada imagen sale de <b>los datos de la cinta</b> o de '
                 '<b>ejecutarla</b> en un emulador nuestro, y los partidos est&aacute;n jugados con las teclas.'},
 'en': {'titulo': 'Fernando Mart&iacute;n Basket Master Executive Version - commented disassembly',
        'claim': "Dinamic's second one-on-one basketball. Here is <b>the formula that decides whether a shot goes in</b>, with "
                 'its map, and the play that comes out of it: <b>96 matches, 96 won</b>. And its secrets: three-pointers under '
                 'the hoop, a hidden way out and a tape that <b>will not let you play because of a single bit</b>.',
        'ficha': ['Dinamic - <b>(c) 1987</b>',
                  '<b>unsigned</b>',
                  '<b>49,011-byte</b> tape',
                  '<b>MSX</b>, 64 KB',
                  'Dump <b>59312bee...</b>'],
        'aviso': "<b>There are no screenshots from another emulator here.</b> Every picture comes from <b>the tape's own "
                 'data</b> or from <b>running it</b> on an emulator of ours, and the matches are played with the keys.'}}

PAGINAS = [[('THE-GAME.html',
   'EL-JUEGO.html',
   'The game',
   'El juego',
   'the keys, the plays and the eight dunks',
   'las teclas, las jugadas y los ocho mates'),
  ('THE-RULES.html',
   'LAS-REGLAS.html',
   'The rules',
   'Las reglas',
   'the formula of the shot, the fouls and the clock',
   'la f&oacute;rmula del tiro, las faltas y el reloj'),
  ('HOW-TO-WIN.html',
   'COMO-GANAR.html',
   'How to win every time',
   'C&oacute;mo ganar siempre',
   '96 matches out of 96, and how the computer plays',
   '96 partidos de 96, y c&oacute;mo juega el ordenador'),
  ('THE-PICTURES.html',
   'LOS-DIBUJOS.html',
   'The pictures',
   'Los dibujos',
   'the players, pose by pose, the court and the crowd',
   'los jugadores, postura a postura, la pista y la grada'),
  ('THE-SOUND.html',
   'EL-SONIDO.html',
   'The sound',
   'El sonido',
   'two tunes and seven noises, in MP3',
   'dos m&uacute;sicas y siete ruidos, en MP3'),
  ('THE-TEXTS.html',
   'LOS-TEXTOS.html',
   'The texts',
   'Los textos',
   'everything it writes, translated',
   'todo lo que escribe, traducido')],
 [('SECRETS-AND-BUGS.html',
   'SECRETOS-Y-FALLOS.html',
   'Secrets and bugs',
   'Secretos y fallos',
   'a wrong bit, three points under the hoop and the hidden joystick',
   'un bit equivocado, tres puntos bajo el aro y el joystick escondido')],
 [('UNDER-THE-HOOD.html',
   'POR-DENTRO.html',
   'Under the hood',
   'Por dentro',
   'the tape, the program and three tricks',
   'la cinta, el programa y tres trucos')]]

VIEJAS = {}

LOGOTIPO = 'rotulo.png'
