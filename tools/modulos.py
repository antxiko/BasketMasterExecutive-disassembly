"""Los ficheros de la cinta y los listados que salen de ellos.

La cinta lleva un cargador BASIC en ASCII (BASKET) y tres BIN sin nombre (seis espacios). Los dos primeros BIN no se quedan donde caen:

- el primero (PANTALLA) deja la presentacion y una biblioteca de rutinas; no se mueve;
- el segundo (GRAFICOS) se reparte: la rutina de 0xCF08, que esta en el propio fichero, lleva sus dibujos a 0x415A y los del titulo a
  0x0007, de donde el juego los recupera a 0xE740. Cada trozo tiene su listado, en la direccion en la que se usa;
- el tercero (JUEGO) cae encima de lo que ya se ha movido, y no se mueve.

MODULOS: listado -> (fichero, desplazamiento dentro del fichero, tamano, direccion en la que se usa).
FICHEROS: fichero -> (nombre en la cinta, bloque, carga, arranque, listados que lo forman, en orden).
"""
FICHEROS = {
    "pantalla": ("      ", "block07.raw", 0xB3B0, 0xCF08, ("pantalla",)),
    "graficos": ("      ", "block09.raw", 0x8534, 0xCF08, ("dibujos", "titulo", "mueve")),
    "juego":    ("      ", "block11.raw", 0x84D0, 0x84D0, ("juego",)),
}
MODULOS = {
    "pantalla": ("pantalla", 0x0000, 0x2969, 0xB3B0),     # la presentacion y la biblioteca de rutinas
    "dibujos":  ("graficos", 0x0000, 0x3E60, 0x415A),     # jugadores, publico, efectos y musicas
    "titulo":   ("graficos", 0x3E60, 0x0B40, 0xE740),     # los dibujos del menu
    "mueve":    ("graficos", 0x49A0, 0x0120, 0xCED4),     # la rutina que reparte el fichero y maneja la memoria
    "juego":    ("juego",    0x0000, 0x4861, 0x84D0),     # el juego
}
# el cargador: un programa BASIC guardado en ASCII, con el 0x1A del final repetido hasta llenar el bloque de 256 bytes
BASIC = ('10 KEYOFF:CLEAR 200,34000!:COLOR 1,1,1:SCREEN 2\r\n20 BLOAD"cas:",R\r\n30 BLOAD"cas:",R\r\n40 BLOAD"cas:",R\r\n')
SHA = "78e2731a650eb4ca394d4a46ddb1c5a89d5cc35a535e9ba44d4137c9ab3739ab"
CODIGO = list(MODULOS)
