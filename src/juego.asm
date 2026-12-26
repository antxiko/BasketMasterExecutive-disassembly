; ==========================================================================
; BASKET MASTER EXECUTIVE VERSION - MSX - el juego (tercer BIN)
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x084d0


; ----------------------------------------------------------------------
; Etiquetas que no caen en ninguna posicion emitida del listado
; (destinos fuera del binario o dentro de una instruccion).
; ----------------------------------------------------------------------
fila_de_la_copia:	equ 0x0b205
fila_de_la_copia_alta:	equ 0x0b206
copia_desde:	equ 0x0b214

; ----------------------------------------------------------------------
; Lo que este listado usa de fuera: rutinas de los otros y variables que no estan en este fichero.
; ----------------------------------------------------------------------
trae_el_menu:	equ 0x0cf36	; mueve: La llama el juego al arrancar (0xA544)
linea:	equ 0x0d098	; pantalla: Linea (o Y) en la que se pinta
columna:	equ 0x0d099	; pantalla
dibujo:	equ 0x0d09a	; pantalla: Los puntos que se pintan
alto:	equ 0x0d0a0	; pantalla: En puntos
ancho:	equ 0x0d0a2	; pantalla: En casillas
quien_saca:	equ 0x0d0ac	; pantalla: Lo pitado, para la cortina
r_encendida:	equ 0x0d0ca	; pantalla
lado_de_la_repeticion:	equ 0x0d0cb	; pantalla
color:	equ 0x0d1bc	; pantalla
registro_7:	equ 0x0d1cb	; pantalla
borra_cuadro:	equ 0x0d241	; pantalla: Un cuadro de ceros
borra_en_pantalla:	equ 0x0d247	; pantalla
pinta_cuadro:	equ 0x0d252	; pantalla: HL no; las variables: donde, los puntos, alto y ancho. Pinta los puntos y luego el color
prepara_la_maquina:	equ 0x0d358	; pantalla
gancho_de_la_musica:	equ 0x0d49b	; pantalla
gancho_del_reloj:	equ 0x0d49e	; pantalla
cuenta_interrupciones:	equ 0x0d4ad	; pantalla
borra_la_pantalla:	equ 0x0d4ca	; pantalla
enciende:	equ 0x0d4f0	; pantalla
apaga:	equ 0x0d501	; pantalla
color_de_letra:	equ 0x0d555	; pantalla: A, el color
lee_teclado:	equ 0x0d564	; pantalla
busca_tecla:	equ 0x0d5a9	; pantalla: La primera tecla apretada: su numero en 0x410F y su letra en 0x4110; 0xFF si no hay
tecla_apretada:	equ 0x0d5de	; pantalla: A, su numero; Z si lo esta
azar:	equ 0x0d606	; pantalla
azar_entre:	equ 0x0d622	; pantalla: HL y DE, los topes
lee_texto:	equ 0x0d680	; pantalla: Hasta linea (0xD098) letras, en 0x4146; acaba en 0xFF
multiplica_16:	equ 0x0d724	; pantalla: HL = HL x BC
divide_16:	equ 0x0d73b	; pantalla: HL = HL / BC; el resto, en 0x411A
pausa:	equ 0x0d7c4	; pantalla: A, cuanto; con 0, espera una tecla
espera_tecla:	equ 0x0d7c7	; pantalla: Devuelve en A la letra
letra_b:	equ 0x0d8eb	; pantalla

; ======================================================================
; CODIGO 0x84d0..0x8696  (454 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; EL JUEGO. BLOAD"cas:",R salta aqui con la pantalla de carga puesta, la biblioteca de rutinas en 0xD160-0xDD18 (primer BIN), los
; dibujos en 0x415A-0x7FB9 y los del menu en 0x0007 (segundo BIN).
;
; El jugador 1 (J1) ataca siempre la canasta de la derecha y el jugador 2 (J2, o el MSX), la de la izquierda.
; Una posicion son dos bytes: Y en lineas de la pista (0 a 0x6F) y X en pasos de dos pixeles (0 a 0x7F).
; Direcciones, en un mando y en hacia donde se mira: 1 arriba, 3 abajo, 4 izquierda, 0x0C derecha; el bit 4 es el boton.
;
; Cada jugador es una ficha: J1 en 0x940B y J2 en 0x9425. El codigo la lleva en IX (el que juega) y en IY (el otro):
; -7 bit 0, parado contra el lado inclinado de la pista   -6 vueltas que dura el freno de cada bote   -5 alterna al ir sin fuerzas
; -4 pasos que lleva de salto   -3 punteria (0 a 50, empieza en 25)
; -2 el mando: bits 0 a 3 direccion, 4 boton recien pulsado, 5 suelta de frente, 6 acaba de coger o soltar, 7 boton ya atendido
; -1 hacia donde mira
; 0 estado: bit 0 en el aire, 1 bajando, 2 botando parado, 3 al caer seran dobles, 4 tiene el balon, 5 mate, 6 mate de espaldas,
; 7 suelta en dos tiempos
; +1 bit 0 ataca a la derecha (J1), 1 y 2 girandose para tirar, 3 ya no puede coger el balon en este salto, 4 ha pasado de campo,
; 5 pegado al otro, 6 balon a mano, 7 salto corto
; +2 Y, +3 X en el suelo   +4 Y, +5 X en el aire   +6 paso de la carrera, +7 su dibujo   +8 pasos que quedan de subida
; +9 cuenta del cansancio   +0A fuerzas (0 a 22)   +0B personales
; +0C canastas intentadas, +0D metidas   +0E tiros libres, +0F metidos   +10 rebotes   +11 triples, +12 metidos
;
; La jugada (0x93EB): bit 0 alguien tiene el balon, 1 tiro en el aire, 2 cayendo por la red, 3 rebotando en el aro, 4 suelto
; por el suelo, 5 recien cogido, 6 acaba de botar, 7 es de J1.
; ----------------------------------------------------------------------
entrada:
	jp arranca		;84d0
j_redes:
	jp pinta_las_redes		;84d3
j_balon:
	jp pinta_el_balon		;84d6
j_suelta_el_tiro:
	jp suelta_el_tiro		;84d9
j_canasta:
	jp canasta		;84dc
j_piensa_el_msx:
	jp piensa_el_msx		;84df
j_en_el_aire:
	jp en_el_aire		;84e2
j_boton:
	jp boton		;84e5
arranca:		; Prepara la memoria y la pantalla y pasa a la presentacion
	call t_prepara		;84e8   ; trae los dibujos del menu a 0xE740 y pone los mandos de fabrica
	ld a,0c9h		;84eb   ; 0xC9 es un ret: que la biblioteca no borre la pantalla de carga
	ld (0d4cah),a		;84ed   ; encima del call que la limpia
	call prepara_la_maquina		;84f0   ; interrupcion propia, impresion propia y RAM en la pagina 1
	ld a,0cdh		;84f3   ; y el call vuelve a su sitio
	ld (0d4cah),a		;84f5
	ld hl,07eafh		;84f8   ; la musica del menu
	ld (linea),hl		;84fb
	xor a			;84fe   ; 0: que se repita
	ld (musica_una_vez),a		;84ff
	call pon_musica		;8502   ; empieza a sonar
	call presentacion		;8505   ; la presentacion se mueve hasta que se pulsa una tecla
al_menu:		; Aqui se vuelve al acabar un partido
	ld hl,07eafh		;8508   ; la musica del menu otra vez
	ld (linea),hl		;850b
	xor a			;850e
	ld (musica_una_vez),a		;850f
	call pon_musica		;8512
	call t_menu		;8515   ; el menu: vuelve cuando se elige 1 o 2 jugadores
	ld hl,07f49h		;8518   ; una lista de musica vacia: en el partido no hay
	ld (linea),hl		;851b   ; la lista de tres silencios
	call pon_musica		;851e
	ld a,(tecla_de_pausa)		;8521   ; la tecla de pausa que se eligio
	ld (0867ah),a		;8524   ; dentro de la comparacion de 0x8679
	call partido_nuevo		;8527   ; partido nuevo
	jr arranca_el_reloj		;852a   ; a jugar
repite_el_mate:
	xor a			;852c
	ld (sin_botes),a		;852d   ; que se vuelvan a oir los botes
	call t_repeticion		;8530   ; la repeticion, ampliada
	call pinta_todo		;8533   ; y repinta la pista
	jr arranca_el_reloj		;8536   ; sin poner nada a cero
saca_otra_vez:		; Tras una falta, una canasta o el descanso
	call coloca		;8538   ; coloca a cada uno
	call pista_limpia		;853b   ; pista limpia
	call s_pinta_por_orden		;853e   ; pinta a los dos y el balon
	call s_escribe_nombres		;8541   ; los nombres
	call t_cortina		;8544   ; la cortina que trae la pantalla
arranca_el_reloj:
	ld a,(tiros_libres)		;8547   ; en los tiros libres
	and a			;854a   ; el reloj no corre
	call z,s_reloj_en_marcha		;854b
	call t_empieza_a_grabar		;854e   ; la grabacion de la repeticion, vacia
	call prepara_al_msx		;8551   ; el MSX elige a donde ira

; ----------------------------------------------------------------------
; LA VUELTA DEL PARTIDO. No espera a nada: va tan deprisa como puede el Z80.
; ----------------------------------------------------------------------
vuelta:
	call pista_limpia		;8554   ; pista limpia en la copia de la pantalla
	call t_salta_el_publico		;8557   ; el publico salta si hay canasta
	call mueve_el_balon		;855a   ; mueve el balon
	ld a,(jugada)		;855d
	res 5,a		;8560   ; el balon ya no esta "recien cogido"
	ld (jugada),a		;8562
	call s_lee_los_mandos		;8565   ; lee los mandos (y piensa el MSX)
	ld ix,0940bh		;8568   ; primero J1
	ld iy,09425h		;856c   ; el otro es J2
	call s_mueve_jugador		;8570   ; lo mueve
	ld ix,09425h		;8573   ; y despues J2
	ld iy,0940bh		;8577   ; el otro es J1
	call s_mueve_jugador		;857b
	call t_graba		;857e   ; apunta la vuelta para la repeticion
	call s_pinta_por_orden		;8581   ; pinta canastas, balon y jugadores, de atras adelante
	call s_escribe_el_tiempo		;8584   ; el tiempo
	call a_la_pantalla		;8587   ; de la copia a la VRAM
	call mira_la_pausa		;858a   ; la tecla de pausa
	call mira_si_abandona		;858d   ; SHIFT, CTRL y ESC a la vez
	jp z,al_menu		;8590   ; dejan el partido
	ld a,(fin_del_tiempo)		;8593   ; se acabo el tiempo
	and a			;8596
	jp nz,fin_de_parte		;8597   ; al descanso o al final
	ld a,(pitado)		;859a   ; hay algo pitado
	and a			;859d   ; no: otra vuelta
	jp z,vuelta		;859e
	call s_reloj_parado		;85a1   ; si: el reloj se para
	ld a,(cuenta_aviso)		;85a4   ; las vueltas que quedan de aviso
	and a			;85a7
	jr z,aviso_visto		;85a8   ; ya se ha visto: a sacar
	dec a			;85aa
	ld (cuenta_aviso),a		;85ab   ; una vuelta menos
	cp 013h		;85ae   ; en la primera de las 20
	jp nz,vuelta		;85b0   ; se escribe el aviso
	ld a,091h		;85b3   ; rojo
	ld (color),a		;85b5
	ld hl,00114h		;85b8   ; fila 20, columna 1: el lado de J1
	ld a,(pitado)		;85bb   ; que se ha pitado
	ld (quien_saca),a		;85be   ; lo recuerda la cortina
	ld b,a			;85c1   ; el aviso, en B
	and 080h		;85c2   ; bit 7: a J1
	jr nz,L_85C8		;85c4   ; lo hizo J1
	ld h,014h		;85c6   ; columna 20: el de J2
L_85C8:
	ld (04102h),hl		;85c8   ; donde escribe la biblioteca
	ld hl,0946ah		;85cb   ; los avisos, uno detras de otro
	ld a,b			;85ce
	and 03fh		;85cf   ; el numero de aviso
	ld b,a			;85d1
salta_avisos:
	ld a,(hl)			;85d2
	inc hl			;85d3
	inc a			;85d4   ; cada uno acaba en 0xFF
	jr nz,salta_avisos		;85d5   ; busca el 0xFF
	djnz salta_avisos		;85d7   ; tantos como diga
	ex de,hl			;85d9
	call s_escribe_seguido		;85da   ; lo escribe
	ld a,(pitado)		;85dd   ; otra vez el aviso
	and 007h		;85e0   ; el numero, sin el bit de quien
	ld e,006h		;85e2   ; el publico, mas lento
	cp 004h		;85e4   ; 4 es canasta
	jr z,L_85ED		;85e6   ; deja el 6
	dec e			;85e8   ; 5 para lo demas
	xor a			;85e9   ; si no lo es, no hay repeticion que valga
	ld (repeticion),a		;85ea
L_85ED:
	ld a,e			;85ed   ; 5 o 6
	ld (velocidad_del_ruido),a		;85ee   ; velocidad del ruido
	ld hl,00002h		;85f1   ; en el canal B
	ld (linea),hl		;85f4
	ld hl,07b94h		;85f7   ; el pitido de las faltas
	cp 005h		;85fa   ; las faltas
	jr z,L_8606		;85fc
	ld a,001h		;85fe   ; la canasta no deja oir los botes
	ld (sin_botes),a		;8600   ; y el publico, de fondo
	ld hl,07ae8h		;8603   ; el ruido del publico
L_8606:
	ld (dibujo),hl		;8606   ; el que toque
	call pon_ruido		;8609   ; suena
	jp vuelta		;860c
aviso_visto:
	ld a,(repeticion)		;860f   ; se ha visto un mate
	and a			;8612
	jp nz,repite_el_mate		;8613   ; se repite
	ld a,(tiros_libres)		;8616   ; tiros libres pendientes
	ld e,a			;8619   ; con el bit de quien
	and 007h		;861a   ; ninguno
	jp z,saca_otra_vez		;861c
	dec e			;861f   ; uno menos
	ld a,e			;8620
	ld (tiros_libres),a		;8621   ; el que queda, o ninguno
	and 007h		;8624   ; era el segundo
	jr z,mira_expulsados		;8626   ; ya no hay mas
	ld a,(pitado)		;8628   ; el que se acaba de tirar
	and 007h		;862b   ; que se ha pitado
	cp 004h		;862d   ; ha entrado
	jr nz,fallo_el_primero		;862f   ; ha fallado
	call coloca_tiro_libre		;8631   ; coloca para el segundo
	call s_escribe_nombres		;8634   ; los nombres otra vez
	jp vuelta		;8637
fallo_el_primero:
	xor a			;863a   ; el fallo quita el segundo: es la regla del uno mas uno
	ld (tiros_libres),a		;863b
mira_expulsados:
	ld a,(personales_j1)		;863e   ; cinco personales de J1
	cp 005h		;8641
	jr z,expulsado		;8643   ; fuera
	ld a,(personales_j2)		;8645   ; o cinco de J2
	cp 005h		;8648
	jp nz,saca_otra_vez		;864a   ; nadie: se sigue
expulsado:
	ld a,001h		;864d   ; no habra mas partes
	ld (partes),a		;864f
	ld a,0ffh		;8652   ; 0xFF: por personales
	ld (fin_del_tiempo),a		;8654
fin_de_parte:
	xor a			;8657   ; el publico y los botes, a su aire
	ld (sin_botes),a		;8658
	call t_fin_de_parte		;865b   ; el cartel y las estadisticas
	call reloj_a_cinco		;865e   ; el reloj, a 5:00
	ld a,(partes)		;8661   ; partes que quedan
	dec a			;8664
	ld (partes),a		;8665
	jp z,al_menu		;8668   ; ninguna: al menu
	ld a,016h		;866b   ; 22: en el descanso se recuperan las fuerzas
	ld (fuerzas_j1),a		;866d   ; las de J1
	ld (fuerzas_j2),a		;8670   ; y las de J2
	jp saca_otra_vez		;8673   ; empieza la segunda parte
mira_la_pausa:
	ld a,(0410fh)		;8676   ; la tecla apretada (fila x 8 + bit)
	cp 006h		;8679   ; el 6, o la que se haya elegido (se escribe aqui)
	ret nz			;867b   ; sigue
	call s_reloj_parado		;867c   ; para el reloj
	call espera_tecla		;867f   ; espera otra tecla
	jp s_reloj_en_marcha		;8682   ; y lo echa a andar
mira_si_abandona:		; Vuelve con Z si estan apretadas las tres teclas
	ld a,030h		;8685   ; SHIFT
	call tecla_apretada		;8687
	ret nz			;868a   ; no
	ld a,031h		;868b   ; CTRL
	call tecla_apretada		;868d
	ret nz			;8690   ; no
	ld a,03ah		;8691   ; ESC
	jp tecla_apretada		;8693

; ----------------------------------------------------------------------
; DATOS vars_del_msx: Lo que recuerda el MSX
;   0x8696..0x869c  (6 bytes)
orden_del_msx:		; La ultima orden que ha dado el MSX
	defb 000h	; 8696
descanso_del_msx:		; Vueltas que le quedan de descansar con el balon
	defb 000h	; 8697
cuenta_reflejos:
	defb 000h	; 8698
giro_del_mate:		; Hacia donde se girara el MSX en el proximo mate
	defb 000h	; 8699
destino_y:		; El sitio desde el que tirara si J1 le tapa el aro
	defb 000h	; 869a
destino_x:
	defb 000h	; 869b

; ======================================================================
; CODIGO 0x869c..0x9348  (3244 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; EL MSX JUEGA. Solo lo hace en partidas de un jugador: 0x8716 decide una orden de mando por vuelta, con las mismas reglas y las
; mismas teclas que una persona.
; ----------------------------------------------------------------------
prepara_al_msx:		; Al empezar cada jugada
	ld hl,00000h		;869c   ; sin orden y sin descanso
	ld (orden_del_msx),hl		;869f
	ld a,(nivel)		;86a2   ; el nivel: 0 novato, 1 amateur, 2 NBA
	and 003h		;86a5   ; solo dos bits
	sub 004h		;86a7   ; al reves: el novato, el mas lento
	neg		;86a9   ; 4 menos el nivel
	dec a			;86ab   ; 3, 2 o 1: las vueltas que tarda en reaccionar
	ld (088d7h),a		;86ac   ; dentro de la comparacion de 0x88D6
	call azar		;86af   ; al azar
	and 003h		;86b2   ; cuatro giros
	ld c,00ch		;86b4   ; 0: se colgara mirando a la derecha
	jr z,L_86C4		;86b6   ; el primero
	cp 002h		;86b8
	ld c,001h		;86ba   ; 1: hacia arriba
	jr c,L_86C4		;86bc   ; el segundo
	ld c,004h		;86be   ; 2: a la izquierda
	jr z,L_86C4		;86c0   ; el tercero
	ld c,003h		;86c2   ; 3: hacia abajo
L_86C4:
	ld a,c			;86c4
	ld (giro_del_mate),a		;86c5   ; el giro del proximo mate
	ld ix,09425h		;86c8   ; IX, el MSX
	ld iy,0940bh		;86cc   ; IY, J1
elige_destino:		; Un punto al azar desde el que tirar
	ld a,r		;86d0   ; el registro R hace de dado
	cp 064h		;86d2   ; 100 de cada 128
	push af			;86d4   ; guarda el sorteo
	ld de,00046h		;86d5   ; la Y, entre 70 y 101
	ld hl,00066h		;86d8   ; el tope de abajo
	jr c,sortea_destino		;86db   ; casi siempre, en toda la pista
	ld a,(ix+002h)		;86dd   ; si no, lejos de J1
	cp (iy+002h)		;86e0   ; J1 esta mas abajo
	ld hl,0004eh		;86e3   ; la Y, entre 70 y 77
	jr c,sortea_destino		;86e6
	ld de,0005eh		;86e8   ; J1 esta mas arriba: entre 94 y 103
	ld hl,00068h		;86eb
sortea_destino:
	call azar_entre		;86ee   ; un numero al azar entre DE y HL
	ld h,014h		;86f1   ; X = 40, que el sorteo de abajo cambia
	res 0,l		;86f3   ; par: los jugadores se mueven de dos en dos lineas
	ld (destino_y),hl		;86f5   ; apunta la Y
	pop af			;86f8   ; y el sorteo de antes
	ld de,00018h		;86f9   ; la X, desde 24
	jr c,sortea_destino_x		;86fc
	ld de,0000ah		;86fe   ; o desde 10
sortea_destino_x:
	ld hl,00022h		;8701   ; hasta 34
	call azar_entre		;8704   ; otro numero
	res 0,l		;8707   ; par
	ld a,l			;8709
	ld (destino_x),a		;870a   ; apunta la X
	ret			;870d
piensa_el_msx:		; Deja en 0xAC4E la orden de esta vuelta
	ld ix,09425h		;870e   ; IX, el MSX; IY, J1
	ld iy,0940bh		;8712
	ld a,(tiros_libres)		;8716   ; en los tiros libres
	and a			;8719   ; no
	jr z,msx_en_juego		;871a
	bit 4,(ix+000h)		;871c   ; no le toca tirar
	jr z,msx_quieto		;8720   ; no lleva el balon: quieto
	bit 0,(ix+000h)		;8722   ; ya ha saltado
	jr nz,msx_suelta		;8726   ; si: a ver si suelta
	ld a,010h		;8728   ; el boton: salta
	jp msx_ordena		;872a
msx_en_juego:
	ld a,(pitado)		;872d   ; hay algo pitado
	and a			;8730   ; no
	jr z,msx_jugando		;8731
	bit 7,a		;8733   ; a J1: no hace nada
	ret nz			;8735   ; que espere
	and 007h		;8736   ; que ha sido
	cp 004h		;8738   ; o no es canasta
	ret nz			;873a
	ld hl,06454h		;873b   ; ha metido el: a X = 100, Y = 84
	res 6,(ix+001h)		;873e   ; sin el boton
	res 0,(ix+002h)		;8742   ; y a una linea par
	jp msx_persigue		;8746   ; se va para alla
msx_jugando:
	bit 4,(ix+000h)		;8749   ; sin el balon
	jp z,msx_defiende		;874d   ; a defender
	bit 0,(ix+000h)		;8750   ; en el suelo
	jr z,msx_con_balon		;8754   ; aun no ha saltado
	bit 5,(ix+000h)		;8756   ; en pleno mate
	ld a,(giro_del_mate)		;875a   ; gira hacia donde le toco
	jp nz,msx_ordena		;875d   ; a pulsar tambien
	bit 3,(ix+000h)		;8760   ; en el salto de un tiro
	jr nz,msx_suelta		;8764   ; si
	ld a,(ix+003h)		;8766   ; lejos de la canasta
	cp 020h		;8769
	jr nc,msx_quieto		;876b   ; quieto
	ld a,r		;876d   ; una de cada dos veces
	and 010h		;876f
	jp nz,msx_reflejos		;8771   ; se mueve en el aire
	jr msx_quieto		;8774
msx_suelta:
	bit 1,(ix+000h)		;8776   ; cuando empieza a bajar
	ld a,010h		;877a   ; el boton: tira
	jp nz,msx_ordena		;877c   ; abajo: suelta
msx_quieto:
	xor a			;877f
	jp msx_ordena		;8780   ; aun no: espera
msx_con_balon:
	ld a,(descanso_del_msx)		;8783   ; le queda descanso
	and a			;8786
	jr z,msx_mira_fuerzas		;8787   ; no
	dec a			;8789   ; una vuelta menos
	ld (descanso_del_msx),a		;878a
	jr nz,msx_descansa		;878d   ; todavia
msx_mira_fuerzas:
	ld a,(ix+00ah)		;878f   ; sus fuerzas
	cp 004h		;8792   ; con cuatro o mas ataca
	jr nc,msx_ataca		;8794   ; a por la canasta
	ld c,a			;8796   ; las que tiene
	ld a,r		;8797   ; sin ellas, se para un rato al azar
	and 00fh		;8799   ; 3 a 15
	or 003h		;879b   ; nunca menos de tres
	add a,c			;879d
	rlca			;879e   ; y el doble, mas las fuerzas que tenga
	ld (descanso_del_msx),a		;879f
msx_descansa:		; Quieto, dando la espalda a J1 para que no se lo quite
	ld a,(ix+002h)		;87a2   ; su Y
	sub (iy+002h)		;87a5   ; distancia en Y
	ld e,001h		;87a8   ; E = 1: J1 esta por encima
	jr nc,msx_mide_y		;87aa   ; J1 esta por debajo
	dec e			;87ac
	neg		;87ad
msx_mide_y:
	cp 006h		;87af   ; lejos: ni se mueve
	jr nc,msx_quieto		;87b1   ; quieto
	ld a,(ix+003h)		;87b3   ; su X, dos pasos mas alla
	add a,002h		;87b6   ; distancia en X
	sub (iy+003h)		;87b8
	ld d,001h		;87bb   ; D = 1: J1 esta a la izquierda
	jr nc,msx_mide_x		;87bd   ; J1 esta a la derecha
	dec d			;87bf
	neg		;87c0
msx_mide_x:
	cp 00eh		;87c2   ; lejos
	jr nc,msx_quieto		;87c4   ; quieto
	cp 006h		;87c6   ; casi encima: se tapa de arriba o de abajo
	jr c,msx_gira_vertical		;87c8   ; del todo
	ld a,d			;87ca
	and a			;87cb
	ld a,(ix-001h)		;87cc   ; hacia donde mira
	jr z,msx_gira_izquierda		;87cf   ; J1 esta a la derecha
	xor 00ch		;87d1   ; ya mira a la derecha
	jr z,msx_quieto		;87d3   ; pues quieto
	ld a,01ch		;87d5   ; boton y derecha: se gira
	jp msx_reflejos		;87d7
msx_gira_izquierda:
	xor 004h		;87da   ; ya mira a la izquierda
	jr z,msx_quieto		;87dc   ; quieto
	ld a,014h		;87de   ; boton e izquierda
	jp msx_reflejos		;87e0
msx_gira_vertical:
	ld a,e			;87e3
	and a			;87e4
	ld a,(ix-001h)		;87e5   ; hacia donde mira
	jr z,msx_gira_arriba		;87e8   ; J1 esta por debajo
	xor 003h		;87ea   ; ya mira abajo
	jp z,msx_quieto		;87ec   ; quieto
	ld a,013h		;87ef   ; boton y abajo
	jp msx_reflejos		;87f1
msx_gira_arriba:
	xor 001h		;87f4
	jp z,msx_quieto		;87f6   ; quieto
	ld a,011h		;87f9   ; boton y arriba
	jp msx_reflejos		;87fb
msx_ataca:
	ld a,(ix-001h)		;87fe
	and 00ch		;8801   ; mirando a la izquierda, su canasta
	cp 004h		;8803   ; ya
	jr z,msx_elige_sitio		;8805   ; a andar
	ld a,(orden_del_msx)		;8807   ; si no iba hacia la derecha
	bit 3,a		;880a   ; si volvia sobre sus pasos
	jr nz,msx_elige_sitio		;880c   ; sigue
	ld a,014h		;880e   ; se gira hacia ella
	jp msx_reflejos		;8810   ; se gira
msx_elige_sitio:
	ld hl,00754h		;8813   ; debajo del aro: X = 7, Y = 84
	ld a,(ix+002h)		;8816   ; su Y
	cp l			;8819   ; ha llegado
	jr nz,msx_mira_el_aro		;881a
	ld a,(ix+003h)		;881c   ; su X
	cp h			;881f
	ld a,010h		;8820   ; el boton: mate
	jp z,msx_ordena		;8822   ; salta desde ahi
msx_mira_el_aro:
	ld a,(088d7h)		;8825   ; cuanto se acerca J1 al aro
	inc a			;8828   ; el margen y uno mas
	neg		;8829
	add a,(iy+003h)		;882b   ; la X de J1, sin el margen
	cp 00eh		;882e   ; lejos: esta libre
	jr nc,msx_mira_si_llega		;8830   ; no estorba
	cp 004h		;8832   ; y mas cerca, tampoco
	jr c,msx_mira_si_llega		;8834   ; no estorba
	ld a,(iy+002h)		;8836   ; y a que altura
	cp 051h		;8839   ; entre 81 y 87 lo tapa
	jr c,msx_mira_si_llega		;883b   ; no lo tapa
	cp 058h		;883d
	jr nc,msx_mira_si_llega		;883f   ; no lo tapa
	ld hl,(destino_y)		;8841   ; entonces tirara desde el destino al azar
msx_mira_si_llega:
	ld a,(088d7h)		;8844   ; el margen: 3, 2 o 1 segun el nivel
	ld c,a			;8847   ; en C, el ancho de la casilla que vale
	ld b,a			;8848   ; el novato se conforma con menos precision
	inc c			;8849   ; una mas
	cp 003h		;884a   ; los novatos
	jr c,msx_llega_y		;884c
	inc c			;884e   ; y otra
msx_llega_y:
	add a,(ix+002h)		;884f   ; su Y menos la del destino
	sub l			;8852   ; le resta la Y del destino
	jr c,msx_camina		;8853   ; aun no
	cp c			;8855   ; se ha pasado
	jr nc,msx_camina		;8856
	ld a,(ix+003h)		;8858   ; y la X
	add a,b			;885b
	sub h			;885c   ; menos la del destino
	jr c,msx_camina		;885d
	cp c			;885f   ; se ha pasado
	jr nc,msx_camina		;8860
	call elige_destino		;8862   ; ya: el siguiente sera otro
	ld a,010h		;8865   ; el boton: salta
	jr msx_ordena		;8867   ; en el suelo: es saltar
msx_camina:
	call rodea_a_j1		;8869   ; rodea a J1
	and a			;886c
	jr nz,msx_reflejos		;886d   ; por ahi
	ld a,010h		;886f   ; esta en el punto exacto: salta
	jr msx_reflejos		;8871
msx_defiende:
	ld hl,(balon_suelo)		;8873   ; donde esta el balon en el suelo
	ld a,(jugada)		;8876   ; que pasa con el balon
	bit 2,a		;8879   ; cae por la red: nada que hacer
	ret nz			;887b
	bit 4,a		;887c
	jr nz,msx_persigue		;887e   ; suelto por el suelo: a por el
	bit 3,a		;8880   ; ha fallado alguien
	jr nz,msx_al_rebote		;8882   ; en el aro: al rebote
	bit 1,a		;8884   ; nadie lo tiene, pero esta quieto
	jr z,msx_persigue		;8886   ; no hay tiro
	bit 7,a		;8888
	jr z,msx_persigue		;888a   ; y si lo hay, es suyo
msx_al_rebote:
	ld a,(ix+003h)		;888c   ; a menos de cuatro pasos del balon
	sub h			;888f
	ld e,004h		;8890   ; a la izquierda, si acaso
	jr nc,msx_rebote_cerca		;8892   ; a la derecha del balon
	neg		;8894
msx_rebote_cerca:
	cp 004h		;8896
	jr nc,msx_persigue		;8898   ; aun no: se acerca
	ld a,010h		;889a   ; salta hacia el
	or e			;889c
	jr msx_reflejos		;889d
msx_persigue:
	bit 6,(ix+001h)		;889f   ; el balon a mano
	ld a,010h		;88a3   ; el boton: lo coge o lo roba
	jr nz,msx_reflejos		;88a5   ; a por el
	call persigue_el_balon		;88a7   ; hacia donde ir
	and a			;88aa   ; se mueve
	jr nz,msx_roba		;88ab
	ld a,(ix+003h)		;88ad   ; si se ha quedado sobre el punto
	xor 001h		;88b0   ; baila un paso
	ld (ix+003h),a		;88b2
	ld a,(ix+002h)		;88b5
	xor 001h		;88b8   ; y una linea
	ld (ix+002h),a		;88ba
	xor a			;88bd   ; sin direccion
msx_roba:
	bit 6,(ix+001h)		;88be   ; aun con el balon a mano
	jr z,msx_reflejos		;88c2   ; no
	or 010h		;88c4   ; con el balon a mano, ademas el boton
msx_reflejos:		; El nivel es esto: cada cuantas vueltas cambia de idea
	ld c,a			;88c6
	and a			;88c7   ; nada que hacer
	jr z,msx_ordena		;88c8   ; no espera
	ld a,(jugada)		;88ca   ; si alguien lleva el balon
	bit 0,a		;88cd   ; lo lleva alguien
	ld a,c			;88cf
	jr z,msx_ordena		;88d0   ; no: reacciona al momento
	ld a,(cuenta_reflejos)		;88d2   ; cuenta de una en una
	inc a			;88d5   ; una mas
	cp 001h		;88d6   ; hasta 3, 2 o 1, segun el nivel (se escribe aqui)
	jr c,msx_repite		;88d8   ; aun no
	xor a			;88da   ; vuelta a empezar
msx_repite:
	ld (cuenta_reflejos),a		;88db
	and a			;88de   ; toca o no toca
	ld a,c			;88df   ; toca pensar: la orden nueva
	jr z,msx_ordena		;88e0   ; toca
	ld a,(orden_del_msx)		;88e2   ; no toca: repite la anterior
msx_ordena:
	bit 7,(ix-002h)		;88e5   ; el boton hay que soltarlo entre dos pulsaciones
	jr z,msx_guarda_orden		;88e9   ; no lo ha pulsado
	res 4,a		;88eb   ; sin el
msx_guarda_orden:
	ld (tecla_j2),a		;88ed   ; el mando de J2
	ld (orden_del_msx),a		;88f0   ; y la recuerda
	ret			;88f3
rodea_a_j1:		; HL, el destino; lo cambia si J1 esta en medio
	ld c,00ch		;88f4   ; a cuanto se aparta
	ld a,(ix+002h)		;88f6   ; cerca de la banda de abajo
	cp 054h		;88f9   ; abajo
	jr nc,rodea_mide		;88fb
	ld a,(iy+002h)		;88fd   ; o J1 arriba
	cp 051h		;8900   ; linea 81
	jr nc,rodea_mide		;8902   ; se aparta mas
	ld c,010h		;8904   ; dieciseis pasos
rodea_mide:
	ld a,h			;8906   ; la X del destino
	sub 006h		;8907
	sub (iy+003h)		;8909   ; J1 no esta entre los dos
	jp nc,camina_hacia		;890c   ; recto
	neg		;890f
	ld b,a			;8911   ; lo que hay de J1 al destino
	ld a,(ix+003h)		;8912   ; y la X del MSX
	add a,006h		;8915
	sub (iy+003h)		;8917   ; lo mismo por el otro lado
	jp c,camina_hacia		;891a   ; recto
	ld a,b			;891d   ; esta en medio
	cp c			;891e   ; a que distancia
	jp nc,rodea_lejos		;891f   ; lejos: se prepara
	ld a,(ix+002h)		;8922   ; cerca: quien esta mas arriba
	sub (iy+002h)		;8925
	ld e,001h		;8928   ; J1 esta mas arriba
	jr nc,rodea_lado		;892a
	dec e			;892c
	neg		;892d
rodea_lado:
	ld a,(iy+002h)		;892f   ; J1 y el destino
	cp l			;8932   ; y por que lado queda el destino
	ld a,001h		;8933
	jr nc,rodea_decide		;8935   ; J1 queda por debajo
	dec a			;8937
rodea_decide:
	add a,e			;8938   ; los dos resultados
	cp 001h		;8939   ; iguales
	jp z,camina_hacia		;893b   ; lados distintos: recto
	ld a,00dh		;893e   ; arriba y a la derecha
	ret nc			;8940   ; dos: los dos por abajo
	ld a,00fh		;8941   ; abajo y a la derecha
	ret			;8943
rodea_lejos:
	ld e,001h		;8944
	ld a,l			;8946   ; la Y del destino
	sub (iy+002h)		;8947   ; distancia de J1 a la linea del destino
	jr nc,rodea_lejos_y		;894a   ; J1 esta mas arriba
	dec e			;894c
	neg		;894d
rodea_lejos_y:
	inc a			;894f   ; a par
	res 0,a		;8950
	cp 006h		;8952   ; no estorba
	jp nc,camina_hacia		;8954   ; pasa de largo
	add a,006h		;8957   ; el destino se corre lo que falte
	dec e			;8959
	jr z,rodea_corre		;895a   ; hacia un lado
	neg		;895c   ; o hacia el otro
rodea_corre:
	add a,l			;895e   ; el destino nuevo
	ld l,a			;895f
	jp camina_hacia		;8960   ; y hacia alli
persigue_el_balon:		; Como defiende: HL, donde esta el balon
	ld c,008h		;8963
	bit 4,(iy+000h)		;8965   ; J1 no lo lleva
	jr z,L_896D		;8969   ; no
	ld c,00ah		;896b   ; y si lo lleva, le da mas sitio
L_896D:
	ld a,(ix+003h)		;896d   ; distancia en X
	sub (iy+003h)		;8970
	jr nc,persigue_mide		;8973   ; el MSX esta a la derecha
	neg		;8975
persigue_mide:
	cp c			;8977
	ld d,a			;8978   ; se guarda
	jp nc,camina_hacia		;8979   ; lejos: recto al balon
	ld b,(iy+002h)		;897c   ; la Y de J1
	res 4,b		;897f   ; entre 16
	srl b		;8981   ; entre 16
	srl b		;8983
	srl b		;8985
	srl b		;8987
	bit 4,(iy+000h)		;8989   ; J1 no lleva el balon
	jr z,persigue_de_lado		;898d   ; no
	bit 2,(iy-001h)		;898f   ; J1 mira de lado
	jr nz,persigue_de_lado		;8993   ; si
	ld a,(ix+002h)		;8995   ; J1 mira arriba o abajo
	cp l			;8998   ; y la del balon
	bit 1,(iy-001h)		;8999   ; hacia arriba
	jr z,persigue_arriba		;899d   ; hacia abajo
	inc l			;899f   ; se pone dos lineas mas abajo
	inc l			;89a0
	jr nc,camina_hacia		;89a1   ; ya esta por ese lado
	ld a,d			;89a3   ; si no esta ya encima
	cp 006h		;89a4
	jr nc,camina_hacia		;89a6   ; lejos: rodea
	ld e,003h		;89a8   ; abajo
	ld a,014h		;89aa   ; cuanto se separa en X
	sub b			;89ac
	ld b,a			;89ad
persigue_separa:
	ld a,h			;89ae   ; la X, mas a la izquierda
	sub b			;89af
	ld h,a			;89b0
	jr camina_hacia_x		;89b1   ; decide el lado
persigue_arriba:
	jr c,camina_hacia		;89b3   ; ya esta por ese lado
	ld a,d			;89b5
	cp 006h		;89b6
	jr c,persigue_arriba_cerca		;89b8   ; encima
	dec l			;89ba   ; dos lineas mas arriba
	dec l			;89bb
	jr camina_hacia		;89bc   ; rodea
persigue_arriba_cerca:
	ld e,001h		;89be   ; sube
	ld a,062h		;89c0   ; 98 mas la altura
	add a,b			;89c2
	ld b,00fh		;89c3   ; quince pasos
	cp (iy+003h)		;89c5   ; si J1 esta mas alla
	jr c,persigue_separa		;89c8   ; por la izquierda
	inc h			;89ca   ; y si no, dos por la derecha
	inc h			;89cb
	jr camina_hacia_x		;89cc
persigue_de_lado:
	ld a,(ix+002h)		;89ce   ; distancia en Y
	sub (iy+002h)		;89d1
	jr nc,persigue_mide_y		;89d4
	neg		;89d6
persigue_mide_y:
	inc a			;89d8   ; a par
	res 0,a		;89d9
	cp 004h		;89db   ; lejos: recto
	jr nc,camina_hacia		;89dd   ; lejos
	ld a,(iy+002h)		;89df   ; a que altura lleva el balon
	sub l			;89e2   ; menos la del balon
	ld e,001h		;89e3
	jr nc,persigue_altura		;89e5
	dec e			;89e7
	neg		;89e8
persigue_altura:
	inc a			;89ea   ; a par
	res 0,a		;89eb
	cp 004h		;89ed
	jr nc,camina_hacia		;89ef   ; lejos: recto
	and a			;89f1   ; a la misma
	jr nz,persigue_esquiva		;89f2   ; distinta
	ld e,003h		;89f4   ; baja un paso
	jr camina_hacia_x		;89f6
persigue_esquiva:
	dec e			;89f8   ; por que lado
	ld e,003h		;89f9
	jr nz,camina_hacia_x		;89fb   ; baja
	ld e,001h		;89fd   ; o sube
	jr camina_hacia_x		;89ff
camina_hacia:		; Devuelve en A la direccion para ir a HL
	ld a,l			;8a01   ; misma Y: nada en vertical
	ld e,000h		;8a02
	cp (ix+002h)		;8a04   ; y la suya
	jr z,camina_hacia_x		;8a07   ; ya esta
	inc e			;8a09   ; 1: arriba
	jr c,camina_hacia_x		;8a0a   ; mas arriba
	ld e,003h		;8a0c   ; 3: abajo
camina_hacia_x:
	ld a,(ix+003h)		;8a0e   ; la X
	cp h			;8a11   ; y a la que va
	ld a,e			;8a12   ; misma X
	jr z,camina_junta		;8a13
	ld a,00ch		;8a15   ; 0x0C: derecha
	jr c,camina_junta		;8a17   ; a la derecha
	ld a,004h		;8a19   ; 4: izquierda
camina_junta:
	or e			;8a1b
	bit 0,(ix-007h)		;8a1c   ; si choca con el lado inclinado
	ret z			;8a20   ; no choca
	ld a,e			;8a21   ; solo sube o baja
	ret			;8a22

; ----------------------------------------------------------------------
; EL BALON. Suelto, en el aire o en el aro se mueve aqui, una vez por vuelta; cuando lo lleva alguien, en 0x9DC2.
; ----------------------------------------------------------------------
mueve_el_balon:
	ld a,(jugada)		;8a23   ; que hace el balon
	bit 0,a		;8a26   ; lo lleva alguien
	jr nz,mira_quien_alcanza		;8a28   ; no se mueve aqui
	bit 2,a		;8a2a   ; cae por la red
	jr nz,mira_quien_alcanza		;8a2c   ; ni aqui
	bit 1,a		;8a2e   ; un tiro
	jr nz,vuela		;8a30   ; el tiro
	bit 3,a		;8a32   ; en el aro
	jr nz,rebota_en_el_aro		;8a34   ; el aro
	bit 4,a		;8a36   ; quieto del todo
	jr z,mira_quien_alcanza		;8a38   ; nada
	ld ix,093f1h		;8a3a   ; suelto por el suelo: bota cada vez menos
	bit 0,(ix-002h)		;8a3e   ; esta subiendo
	jr nz,bota_hacia_arriba		;8a42   ; si
	ld a,(ix+000h)		;8a44   ; su Y
	add a,006h		;8a47   ; cae seis lineas por vuelta
	ld (ix+000h),a		;8a49
	cp (ix+002h)		;8a4c   ; hasta el suelo
	jr c,mira_quien_alcanza		;8a4f
	ld a,(ix+002h)		;8a51   ; clavado en el suelo
	ld (ix+000h),a		;8a54
	set 0,(ix-002h)		;8a57   ; y vuelve a subir
	jp ruido_del_bote		;8a5b   ; el ruido del bote
se_para:
	xor a			;8a5e   ; el balon, muerto en el suelo
	ld (jugada),a		;8a5f
	call ruido_del_bote		;8a62   ; su ultimo ruido
	jr mira_quien_alcanza		;8a65
bota_hacia_arriba:
	ld a,(ix+000h)		;8a67   ; su Y
	cp (ix-001h)		;8a6a   ; ha llegado arriba
	jr c,bota_menos		;8a6d   ; ya esta arriba
	sub 006h		;8a6f   ; sube seis lineas
	ld (ix+000h),a		;8a71   ; mas arriba
	jr mira_quien_alcanza		;8a74
bota_menos:
	ld a,(ix-001h)		;8a76   ; el techo del bote baja seis lineas
	add a,006h		;8a79   ; mas bajo que antes
	cp (ix+002h)		;8a7b   ; ya no da para otro
	jr nc,se_para		;8a7e   ; se para
	ld (ix-001h),a		;8a80
	res 0,(ix-002h)		;8a83   ; a caer
	jr mira_quien_alcanza		;8a87
rebota_en_el_aro:
	call s_rebota		;8a89   ; un paso del baile
	jr mira_quien_alcanza		;8a8c
vuela:
	exx			;8a8e
	push bc			;8a8f   ; el vuelo usa los registros de repuesto
	call s_vuela		;8a90   ; y uno del vuelo
	pop bc			;8a93
	exx			;8a94
mira_quien_alcanza:		; El dibujito del balon que se enciende al lado del nombre de quien lo tiene a mano
	ld ix,0940bh		;8a95   ; J1
	ld iy,09425h		;8a99
	ld hl,00690h		;8a9d   ; fila 18, columna 6: J1
	call mira_si_alcanza		;8aa0
	ld ix,09425h		;8aa3
	ld iy,0940bh		;8aa7
	ld hl,01990h		;8aab   ; fila 18, columna 25: J2
mira_si_alcanza:
	push hl			;8aae
	call alcanza_el_balon		;8aaf   ; el acarreo dice si llega
	ld de,07750h		;8ab2   ; el dibujo del balon
	set 6,(ix+001h)		;8ab5   ; bit 6 de la ficha: con el boton lo coge
	jr c,pinta_aviso_balon		;8ab9   ; si
	res 6,(ix+001h)		;8abb
	ld de,07758h		;8abf   ; el dibujo en blanco
pinta_aviso_balon:
	pop hl			;8ac2
	ld (linea),hl		;8ac3
	ld (dibujo),de		;8ac6   ; que dibujo
	ld hl,00008h		;8aca   ; ocho lineas
	ld (alto),hl		;8acd
	ld l,001h		;8ad0   ; por un caracter
	ld (ancho),hl		;8ad2
	ld a,0a1h		;8ad5   ; amarillo sobre negro
	ld (color),a		;8ad7
	jp pinta_cuadro		;8ada

; ----------------------------------------------------------------------
; Lo pinta la lista de 0x94B0 cuando toca por profundidad: primero la sombra y luego el balon.
; ----------------------------------------------------------------------
pinta_el_balon:
	ld hl,(balon_suelo)		;8add   ; donde esta en el suelo
	ld a,l			;8ae0
	sub 004h		;8ae1   ; la sombra, cuatro lineas mas arriba de su punto
	ld l,a			;8ae3
	ld (linea),hl		;8ae4
	ld a,049h		;8ae7   ; el dibujo de la sombra
	call s_busca_el_dibujo		;8ae9   ; lo busca
	call pinta		;8aec   ; lo pinta
	ld hl,(balon_suelo)		;8aef   ; botando, a su altura
	ld a,(jugada)		;8af2   ; en el aire, en el aro o botando
	and 01ah		;8af5   ; en el aire
	jr z,pinta_balon_en_el_aire		;8af7
	ld hl,(balon_y)		;8af9   ; X y Y en el aire
pinta_balon_en_el_aire:
	ld a,l			;8afc
	sub 008h		;8afd   ; ocho lineas mas arriba
	ld l,a			;8aff
	ld (linea),hl		;8b00
	ld a,048h		;8b03   ; el dibujo del balon
	call s_busca_el_dibujo		;8b05   ; lo busca
	call pinta		;8b08   ; lo pinta
	ld ix,093f5h		;8b0b   ; ha acabado el vuelo o el baile en el aro
	bit 1,(ix+000h)		;8b0f
	ret z			;8b13   ; no
	ld (ix+000h),000h		;8b14   ; se acaba
	ld a,(jugada)		;8b18   ; que era
	bit 3,a		;8b1b
	jr z,entra_o_no		;8b1d   ; un tiro: ahora se decide
	and 0e0h		;8b1f   ; salia del aro
	set 4,a		;8b21   ; queda suelto por el suelo
	ld (jugada),a		;8b23
empieza_a_botar:
	ld hl,093f1h		;8b26   ; donde esta ahora
	ld a,(hl)			;8b29
	dec hl			;8b2a
	add a,006h		;8b2b   ; el primer bote sube hasta seis lineas menos
	ld (hl),a			;8b2d
	dec hl			;8b2e
	ld (hl),000h		;8b2f   ; empieza cayendo
	ret			;8b31

; ----------------------------------------------------------------------
; ENTRA O NO ENTRA. Se decide cuando el balon llega al aro, con lo que se apunto al soltarlo (0x90EF):
; dificultad = distancia x 50 / 70  +  paso x 35 / 8  +  (22 - fuerzas) x 10 / 23  +  (50 - punteria) x 5 / 50
; entra si  dificultad x (4 + un numero al azar de 0 a 15)  no llega a 256.
; Con dificultad 13 o menos entra siempre; con 64 o mas, nunca. Las divisiones son enteras.
; ----------------------------------------------------------------------
entra_o_no:
	ld a,(tiro_distancia)		;8b32   ; la distancia al aro
	ld bc,00032h		;8b35   ; por 50
	ld l,a			;8b38
	ld h,b			;8b39   ; en HL
	call multiplica_16		;8b3a   ; multiplica
	ld bc,00046h		;8b3d   ; entre 70
	call divide_16		;8b40   ; divide
	ex de,hl			;8b43   ; la suma va en DE
	ld a,(tiro_paso)		;8b44   ; en que paso del salto se solto: 1 el mejor, 8 el peor
	ld bc,00023h		;8b47   ; por 35
	ld l,a			;8b4a
	ld h,b			;8b4b
	call multiplica_16		;8b4c   ; multiplica
	ld bc,00008h		;8b4f   ; entre 8
	call divide_16		;8b52   ; divide
	add hl,de			;8b55   ; se suma
	ex de,hl			;8b56
	ld a,(tiro_fuerzas)		;8b57   ; las fuerzas que tenia
	ld bc,0000ah		;8b5a   ; por 10
	neg		;8b5d   ; las que le faltaban para 22
	add a,016h		;8b5f
	ld l,a			;8b61
	ld h,b			;8b62
	call multiplica_16		;8b63   ; multiplica
	ld bc,00017h		;8b66   ; entre 23
	call divide_16		;8b69   ; divide
	add hl,de			;8b6c   ; se suma
	ex de,hl			;8b6d
	ld a,(tiro_punteria)		;8b6e   ; la punteria
	ld bc,00005h		;8b71   ; por 5
	neg		;8b74   ; lo que le faltaba para 50
	add a,032h		;8b76
	ld l,a			;8b78
	ld h,b			;8b79
	call multiplica_16		;8b7a   ; multiplica
	ld bc,00032h		;8b7d   ; entre 50
	call divide_16		;8b80   ; divide
	add hl,de			;8b83   ; la dificultad
	ld a,r		;8b84   ; el registro R hace de dado
	and 00fh		;8b86   ; de 4 a 19
	add a,004h		;8b88
	ld c,l			;8b8a   ; en C
	call t_multiplica		;8b8b   ; multiplica; el acarreo dice si pasa de 255
	rl c		;8b8e   ; y con el, el bit 0 de C: fallo
	ld a,(jugada)		;8b90   ; de J1 o de J2
	bit 7,a		;8b93   ; de quien es el tiro
	ld ix,09425h		;8b95   ; IX, el que ha tirado
	ld iy,0940bh		;8b99   ; y IY, el otro
	jr z,apunta_el_tiro		;8b9d
	ld ix,0940bh		;8b9f
	ld iy,09425h		;8ba3
apunta_el_tiro:
	ld a,(valor_del_tiro)		;8ba7   ; cuanto valia
	cp 003h		;8baa   ; no era de tres
	jr nz,apunta_tiro_libre		;8bac
	inc (ix+011h)		;8bae   ; un triple mas intentado
	bit 0,c		;8bb1   ; ha fallado
	jr nz,decide_el_tiro		;8bb3
	inc (ix+012h)		;8bb5   ; y metido
	jr decide_el_tiro		;8bb8
apunta_tiro_libre:
	cp 001h		;8bba   ; no era un tiro libre
	jr nz,apunta_canasta		;8bbc
	inc (ix+00eh)		;8bbe   ; tiros libres
	bit 0,c		;8bc1
	jr nz,decide_el_tiro		;8bc3   ; fallado
	inc (ix+00fh)		;8bc5   ; metido
	jr decide_el_tiro		;8bc8
apunta_canasta:
	inc (ix+00ch)		;8bca   ; canastas de dos (las metidas, en 0x8C16)
decide_el_tiro:
	bit 0,c		;8bcd
	jr z,canasta		;8bcf   ; ha entrado
	ld a,(jugada)		;8bd1   ; la jugada
	res 1,a		;8bd4   ; deja de volar
	set 3,a		;8bd6   ; y baila en el aro
	ld (jugada),a		;8bd8
	ld a,(ix-003h)		;8bdb   ; fallar quita dos de punteria
	sub 002h		;8bde   ; de dos en dos
	jr nc,quita_punteria		;8be0   ; nunca por debajo de 0
	xor a			;8be2
quita_punteria:
	ld (ix-003h),a		;8be3
	ld a,(iy-003h)		;8be6   ; y le da una al otro
	inc a			;8be9   ; hasta 50
	cp 033h		;8bea
	jr z,acaba_el_fallo		;8bec   ; ya esta al tope
	ld (iy-003h),a		;8bee   ; guardada
acaba_el_fallo:
	call ruido_del_bote		;8bf1   ; el golpe en el aro
	ld a,(tiros_libres)		;8bf4   ; no era un tiro libre
	and a			;8bf7
	ret z			;8bf8
	ld e,003h		;8bf9   ; lo era: el balon es del otro, como en un FUERA
	jp s_pita		;8bfb
ruido_del_bote:
	ld a,(sin_botes)		;8bfe   ; callado
	and a			;8c01   ; no toca
	ret nz			;8c02
	inc a			;8c03
	ld (velocidad_del_ruido),a		;8c04   ; velocidad
	ld hl,00002h		;8c07   ; en el canal B
	ld (linea),hl		;8c0a
	ld hl,07b76h		;8c0d   ; el ruido del bote
	ld (dibujo),hl		;8c10   ; el ruido
	jp pon_ruido		;8c13   ; suena
canasta:		; IX, el que la mete
	ld a,(valor_del_tiro)		;8c16
	cp 002h		;8c19   ; las de dos (y los mates)
	jr nz,celebra		;8c1b   ; el tiro libre y el triple ya se apuntaron
	inc (ix+00dh)		;8c1d   ; una metida mas
celebra:
	ld a,(jugada)		;8c20
	res 1,a		;8c23   ; deja de volar
	set 2,a		;8c25   ; y cae por la red
	ld (jugada),a		;8c27   ; a la red
	ld de,093dch		;8c2a   ; los dibujos de la red moviendose
	ld (dibujo_de_la_red),de		;8c2d   ; el primero
	ld a,(ix-003h)		;8c31   ; la punteria
	add a,002h		;8c34   ; dos mas por meterla
	cp 032h		;8c36   ; hasta 50
	jr c,da_punteria		;8c38
	ld a,032h		;8c3a
da_punteria:
	ld (ix-003h),a		;8c3c
	ld a,(iy-003h)		;8c3f   ; la del otro
	and a			;8c42   ; y una menos para el otro
	jr z,ruido_de_la_red		;8c43   ; ya esta a cero
	dec (iy-003h)		;8c45
ruido_de_la_red:
	bit 5,(ix+000h)		;8c48   ; el mate ya tiene su ruido
	ret nz			;8c4c   ; un mate
	xor a			;8c4d   ; a toda velocidad
	ld (velocidad_del_ruido),a		;8c4e
	ld hl,00002h		;8c51
	ld (linea),hl		;8c54
	ld hl,07b51h		;8c57   ; el balon por la red
	ld (dibujo),hl		;8c5a   ; el ruido
	jp pon_ruido		;8c5d   ; suena

; ----------------------------------------------------------------------
; Lo pinta la lista de 0x94B0, a la altura de la linea 83.
; ----------------------------------------------------------------------
pinta_las_redes:
	ld hl,00418h		;8c60   ; linea 24, X = 4: la de la izquierda
	ld de,09402h		;8c63   ; a quien le suma: J2
	ld ix,09425h		;8c66   ; IX, el dueno: J2
	call pinta_una_red		;8c6a   ; la pinta
	ld hl,07018h		;8c6d   ; X = 112: la de la derecha
	ld de,09401h		;8c70   ; a J1
	ld ix,0940bh		;8c73
pinta_una_red:
	push hl			;8c77
	ld a,(jugada)		;8c78   ; la jugada
	ld c,a			;8c7b
	bit 2,a		;8c7c   ; hay canasta
	ld a,03eh		;8c7e   ; la red en reposo
	jr z,dibuja_la_red		;8c80
	rlc c		;8c82   ; de quien es
	ld a,(ix+001h)		;8c84   ; su canasta
	xor c			;8c87   ; si coincide
	and 001h		;8c88
	ld a,03eh		;8c8a
	jr nz,dibuja_la_red		;8c8c   ; no es esta
	ld hl,(dibujo_de_la_red)		;8c8e   ; el dibujo que toca
	ld a,(hl)			;8c91
	inc hl			;8c92   ; el siguiente, para la proxima vuelta
	ld (dibujo_de_la_red),hl		;8c93   ; lo deja apuntado
	cp 0ffh		;8c96   ; 0xFF: la red ha acabado
	jr nz,dibuja_la_red		;8c98
	ld hl,093f1h		;8c9a   ; el balon sale por debajo
	ld a,02ah		;8c9d   ; a 42 lineas
	ld (hl),a			;8c9f
	dec hl			;8ca0
	add a,008h		;8ca1
	ld (hl),a			;8ca3
	dec hl			;8ca4   ; bajando
	ld (hl),000h		;8ca5   ; y empieza cayendo
	ld a,(jugada)		;8ca7
	res 2,a		;8caa   ; ya no hay canasta
	set 4,a		;8cac   ; y si balon suelto
	ld (jugada),a		;8cae
	ld a,(pitado)		;8cb1   ; la pudieron pitar
	and a			;8cb4   ; no habia nada pitado
	jr z,suma_los_puntos		;8cb5
	and 080h		;8cb7
	ld c,a			;8cb9
	ld a,(jugada)		;8cba   ; la falta es de quien ha metido: no vale
	and 080h		;8cbd
	xor c			;8cbf
	jr z,red_con_balon		;8cc0
suma_los_puntos:
	ld a,(valor_del_tiro)		;8cc2   ; 1, 2 o 3
	ex de,hl			;8cc5   ; HL, su marcador
	add a,(hl)			;8cc6   ; al marcador
	ld (hl),a			;8cc7
	ld a,(repeticion)		;8cc8   ; en la repeticion
	dec a			;8ccb   ; repitiendo
	call nz,s_escribe_puntos		;8ccc   ; no se escribe
	ld e,044h		;8ccf   ; el aviso CANASTA
	call s_pita		;8cd1   ; lo pita
red_con_balon:
	ld a,(balon_suelo_x)		;8cd4   ; la X del balon
	ld h,a			;8cd7
	ld l,022h		;8cd8
	ld (linea),hl		;8cda   ; el balon, a 34 lineas
	ld a,048h		;8cdd
	call s_busca_el_dibujo		;8cdf   ; lo busca
	call pinta		;8ce2   ; lo pinta
	ld a,042h		;8ce5   ; la red con el balon saliendo
dibuja_la_red:
	pop hl			;8ce7
	ld (linea),hl		;8ce8   ; donde va la red
	bit 6,h		;8ceb   ; la de la derecha
	jr z,L_8CF1		;8ced
	add a,005h		;8cef   ; son los cinco dibujos siguientes
L_8CF1:
	call s_busca_el_dibujo		;8cf1   ; busca el dibujo
	jp pinta		;8cf4

; ----------------------------------------------------------------------
; QUIEN LLEGA AL BALON. Acarreo si IX lo tiene a mano: en el suelo por delante de donde mira; en el aire, ademas, a la altura
; de las manos.
; ----------------------------------------------------------------------
alcanza_el_balon:
	ld c,000h		;8cf7
	ld a,(jugada)		;8cf9
	bit 5,a		;8cfc   ; recien cogido
	jr nz,alcanza_quien_lleva		;8cfe   ; solo quien lo lleva
	bit 0,a		;8d00   ; lo lleva alguien
	jr nz,alcanza_al_rival		;8d02
	bit 2,a		;8d04   ; cae por la red
	jr z,alcanza_suelto		;8d06
alcanza_quien_lleva:
	and a			;8d08   ; sin acarreo de momento
	bit 4,(ix+000h)		;8d09   ; lo lleva el
	ret z			;8d0d
	scf			;8d0e   ; si
	ret			;8d0f
alcanza_suelto:
	bit 1,a		;8d10
	jr nz,alcanza_con_salto		;8d12   ; es un tiro
	bit 3,a		;8d14   ; no
	jr z,alcanza_botando		;8d16
	ld c,0e6h		;8d18   ; las manos, 26 lineas por encima de los pies
	bit 0,(ix+000h)		;8d1a   ; si no ha saltado
	jr z,alcanza_en_el_aire		;8d1e   ; no
	jr alcanza_con_salto		;8d20
alcanza_botando:
	bit 4,a		;8d22
	jr z,alcanza_en_el_suelo		;8d24   ; parado en el suelo
	bit 0,(ix+000h)		;8d26   ; botando, y el ha saltado
	jr z,alcanza_en_el_suelo		;8d2a
alcanza_con_salto:
	ld c,0e2h		;8d2c   ; 30 lineas por encima
alcanza_en_el_aire:
	ld hl,(balon_y)		;8d2e   ; a la altura del balon
	jr alcanza_los_dos		;8d31   ; mira las dos cosas
alcanza_al_rival:
	scf			;8d33
	bit 4,(ix+000h)		;8d34
	ret nz			;8d38   ; lo lleva el mismo
	ld hl,(balon_suelo)		;8d39   ; en el suelo
	bit 0,(iy+000h)		;8d3c   ; el otro ha saltado con el
	jr z,alcanza_los_dos		;8d40   ; no
	ld l,(iy+004h)		;8d42   ; a su altura
alcanza_los_dos:
	push hl			;8d45   ; guarda la altura
	push bc			;8d46
	call alcanza_en_el_suelo		;8d47   ; primero, en el suelo
	pop bc			;8d4a
	pop hl			;8d4b
	ret nc			;8d4c   ; lejos
	ld e,(ix+002h)		;8d4d   ; desde donde llega: sus pies
	ld d,(ix+003h)		;8d50
	bit 0,(ix+000h)		;8d53   ; y despues, en el aire
	jr z,alcanza_corrige		;8d57   ; no ha saltado
	ld e,(ix+004h)		;8d59   ; o donde este en el aire
	ld d,(ix+005h)		;8d5c
alcanza_corrige:
	bit 0,(iy+000h)		;8d5f   ; el otro no ha saltado
	jr z,alcanza_delante		;8d63   ; el balon no lo lleva nadie en el aire
	ld a,l			;8d65   ; la diferencia de altura
	sub e			;8d66   ; el de abajo llega peor
	jr nc,L_8D6C		;8d67
	neg		;8d69
	add a,a			;8d6b   ; el doble de lejos
L_8D6C:
	neg		;8d6c
	add a,c			;8d6e   ; la correccion
	ld c,a			;8d6f
	jr alcanza_delante		;8d70
alcanza_en_el_suelo:
	ld hl,(balon_suelo)		;8d72   ; el punto del suelo sobre el que esta
	ld e,(ix+002h)		;8d75   ; sus pies
	ld d,(ix+003h)		;8d78
	ld c,000h		;8d7b   ; sin correccion
alcanza_delante:
	ld a,e			;8d7d   ; su Y corregida
	add a,c			;8d7e
	ld e,a			;8d7f
	bit 2,(ix-001h)		;8d80   ; mira arriba o abajo
	jr z,alcanza_mirando_vertical		;8d84   ; si
	ld c,008h		;8d86   ; de lado: hasta ocho pasos
	ld b,004h		;8d88
	bit 4,(iy+000h)		;8d8a   ; el otro no lo lleva
	jr z,alcanza_compara_x		;8d8e   ; no
	ld c,006h		;8d90   ; y si lo lleva
	bit 2,(iy-001h)		;8d92   ; depende de como se miren
	jr z,alcanza_a_uno_vertical		;8d96   ; mira arriba o abajo
	ld b,003h		;8d98   ; menos alcance
	bit 3,(iy-001h)		;8d9a   ; los dos de lado
	jr nz,alcanza_misma_mano		;8d9e   ; hacia la derecha los dos
	ld b,006h		;8da0   ; mas alcance
	bit 3,(ix-001h)		;8da2   ; de frente
	jr nz,alcanza_compara_x		;8da6   ; no
	dec b			;8da8
	jr alcanza_compara_x		;8da9
alcanza_misma_mano:
	bit 3,(ix-001h)		;8dab
	jr z,alcanza_compara_x		;8daf   ; no
	inc b			;8db1   ; uno mas
	jr alcanza_compara_x		;8db2
alcanza_a_uno_vertical:
	ld b,006h		;8db4
	ld c,b			;8db6
	bit 1,(iy-001h)		;8db7
	jr nz,alcanza_compara_x		;8dbb   ; mira hacia abajo
	ld b,004h		;8dbd   ; mas atras
	inc c			;8dbf
alcanza_compara_x:
	ld a,d			;8dc0   ; su X y lo que llega
	add a,b			;8dc1
	ld d,a			;8dc2
	bit 3,(ix-001h)		;8dc3   ; mira a la izquierda
	jr z,alcanza_x		;8dc7   ; se cambian los papeles
	ld d,h			;8dc9   ; al reves
	ld h,a			;8dca
alcanza_x:
	ld a,d			;8dcb   ; la diferencia
	sub h			;8dcc
	cp c			;8dcd
	ret nc			;8dce   ; fuera de alcance
	ld a,e			;8dcf   ; y ahora la Y
	add a,004h		;8dd0   ; y menos de cinco lineas de diferencia
	sub l			;8dd2   ; menos la del balon
	cp 009h		;8dd3   ; de cuatro arriba a cuatro abajo
	ret			;8dd5
alcanza_mirando_vertical:
	ld c,006h		;8dd6   ; hasta seis lineas
	ld a,e			;8dd8
	bit 4,(iy+000h)		;8dd9   ; el otro no lo lleva
	jr z,alcanza_hacia_abajo		;8ddd   ; no
	bit 2,(iy-001h)		;8ddf   ; lo lleva de lado
	jr z,alcanza_vertical_a_vertical		;8de3   ; no
	dec a			;8de5
	dec c			;8de6
	bit 1,(ix-001h)		;8de7
	jr z,alcanza_a_uno_de_lado		;8deb   ; mira arriba
	dec a			;8ded
	jr alcanza_a_uno_de_lado		;8dee
alcanza_vertical_a_vertical:
	bit 1,(iy-001h)		;8df0   ; lo lleva mirando arriba
	jr z,alcanza_a_uno_de_espaldas		;8df4   ; mira hacia arriba
	ld c,003h		;8df6   ; lo lleva mirando abajo
	add a,004h		;8df8   ; cuatro lineas mas
	ld e,a			;8dfa
	bit 1,(ix-001h)		;8dfb
	jr nz,alcanza_corrige_lado		;8dff   ; los dos abajo
	add a,004h		;8e01   ; y otras cuatro
	ld e,a			;8e03
	inc c			;8e04
	bit 0,(ix+001h)		;8e05   ; J1 llega un poco menos
	jr nz,alcanza_hacia_arriba		;8e09   ; J1
	inc c			;8e0b
	jr alcanza_hacia_arriba		;8e0c
alcanza_a_uno_de_espaldas:
	ld c,005h		;8e0e   ; cinco lineas
	add a,002h		;8e10
	ld e,a			;8e12
	bit 1,(ix-001h)		;8e13
	jr nz,alcanza_corrige_lado		;8e17   ; mira hacia abajo
	add a,004h		;8e19
	ld e,a			;8e1b
	ld c,002h		;8e1c   ; de espaldas casi no llega
	bit 0,(ix+001h)		;8e1e
	jr nz,alcanza_hacia_arriba		;8e22   ; J1
	inc c			;8e24
	jr alcanza_hacia_arriba		;8e25
alcanza_corrige_lado:
	bit 0,(ix+001h)		;8e27
	jr nz,alcanza_compara_y		;8e2b   ; J1
	dec c			;8e2d
	jr alcanza_compara_y		;8e2e
alcanza_a_uno_de_lado:
	bit 0,(ix+001h)		;8e30
	jr nz,alcanza_hacia_abajo		;8e34   ; J1
	inc a			;8e36
alcanza_hacia_abajo:
	add a,006h		;8e37   ; seis lineas por delante
	ld e,a			;8e39
	bit 1,(ix-001h)		;8e3a
	jr nz,alcanza_compara_y		;8e3e   ; mira abajo
alcanza_hacia_arriba:
	sub 00ah		;8e40   ; diez menos si mira arriba
	ld e,l			;8e42   ; y los papeles cambiados
	ld l,a			;8e43
alcanza_compara_y:
	ld a,e			;8e44   ; la diferencia
	sub l			;8e45
	cp c			;8e46
	ret nc			;8e47   ; fuera de alcance
	ld a,d			;8e48   ; la X
	add a,00dh		;8e49
	bit 1,(ix-001h)		;8e4b   ; y la X
	ld c,010h		;8e4f   ; dieciseis pasos de ancho
	jr z,alcanza_y_x		;8e51
	dec c			;8e53   ; catorce si mira abajo
	dec c			;8e54
	dec a			;8e55
	dec a			;8e56
alcanza_y_x:
	sub h			;8e57   ; menos la del balon
	cp c			;8e58
	ret			;8e59

; ----------------------------------------------------------------------
; EL BOTON. Con el balon, salta para tirar; con el balon a mano, lo coge (o lo roba); pegado al que lo lleva, lo empuja (personal);
; y si no, salta.
; ----------------------------------------------------------------------
boton:
	res 4,(ix-002h)		;8e5a   ; atendido
	bit 4,(ix+000h)		;8e5e   ; lo lleva el
	jp nz,salta_con_balon		;8e62   ; salta con el
	bit 6,(ix+001h)		;8e65   ; lo tiene a mano
	jp z,empuja_o_salta		;8e69   ; no
	bit 3,(ix+001h)		;8e6c   ; y puede cogerlo
	jp nz,empuja_o_salta		;8e70   ; ya no puede: salta
coge_el_balon:
	ld a,(jugada)		;8e73
	bit 3,a		;8e76   ; venia del aro
	jr z,se_lo_lleva		;8e78   ; no
	inc (ix+010h)		;8e7a   ; un rebote mas
se_lo_lleva:
	ld a,(jugada)		;8e7d
	ld c,a			;8e80   ; lo que hacia
	ld a,021h		;8e81   ; cogido, y recien cogido
	bit 0,(ix+001h)		;8e83   ; de J1
	jr z,suyo		;8e87   ; es J2
	set 7,a		;8e89   ; el bit 7
suyo:
	ld (jugada),a		;8e8b
	xor a			;8e8e
	ld (vuelo),a		;8e8f   ; el vuelo se acabo
	res 2,(iy+000h)		;8e92   ; el otro deja de tenerlo
	res 4,(ix-002h)		;8e96   ; el boton ya ha servido
	res 6,(iy+001h)		;8e9a   ; al otro se le apaga
	set 4,(ix+000h)		;8e9e   ; suyo
	res 4,(iy+000h)		;8ea2   ; y del otro, no
	res 4,(iy+001h)		;8ea6   ; el campo atras empieza de cero
	res 3,(iy+000h)		;8eaa   ; ni dobles
	res 7,(iy+000h)		;8eae   ; ni tiro a medias
	res 5,(iy-002h)		;8eb2   ; ni suelta
	res 1,(iy+001h)		;8eb6   ; ni se gira
	res 2,(iy+001h)		;8eba   ; para tirar
	ld (ix+006h),003h		;8ebe   ; las piernas quietas
	bit 0,c		;8ec2   ; se lo ha quitado al otro
	jr nz,le_corta_el_mate		;8ec4   ; si: no hay que agacharse
	bit 0,(ix+000h)		;8ec6   ; lo ha cogido en el aire
	jr nz,le_corta_el_mate		;8eca   ; si
	ld a,(balon_y)		;8ecc   ; a que altura estaba
	ld c,a			;8ecf
	ld a,(balon_suelo)		;8ed0   ; menos la del suelo
	sub c			;8ed3
	cp 014h		;8ed4   ; bajo: se agacha a por el
	jr c,le_corta_el_mate		;8ed6   ; bajo
	set 6,(ix-002h)		;8ed8   ; alto: lo coge estirandose
	ld l,(ix+002h)		;8edc   ; dos lineas mas arriba
	dec l			;8edf
	dec l			;8ee0
	ld h,(ix+003h)		;8ee1   ; la misma X
	ld (ix+004h),l		;8ee4   ; el dibujo estirado sale de ahi
	ld (ix+005h),h		;8ee7
le_corta_el_mate:
	bit 5,(iy+000h)		;8eea   ; el otro estaba en pleno mate
	res 5,(iy+000h)		;8eee   ; ya no
	jp z,s_lleva_el_balon		;8ef2   ; no: a llevarlo
	ld (iy+008h),004h		;8ef5   ; y cae
	xor a			;8ef9   ; sin repeticion
	ld (repeticion),a		;8efa   ; nada que repetir
	jp s_lleva_el_balon		;8efd   ; a llevarlo
empuja_o_salta:
	bit 4,(iy+000h)		;8f00   ; el otro no tiene el balon
	jr z,salto_normal		;8f04   ; no
	bit 5,(ix+001h)		;8f06   ; o no estan pegados
	jr z,salto_normal		;8f0a   ; no
	jp s_empuja		;8f0c   ; personal
salta_con_balon:
	set 3,(ix+000h)		;8f0f   ; si cae con el, dobles
	ld l,(ix+002h)		;8f13   ; su Y
	ld h,(ix+003h)		;8f16   ; su X
	ld a,l			;8f19
	cp 050h		;8f1a   ; el mate: Y entre 80 y 90
	jr c,salto_normal		;8f1c   ; muy arriba
	cp 05bh		;8f1e
	jr nc,salto_normal		;8f20   ; muy abajo
	ld a,h			;8f22
	bit 0,(ix+001h)		;8f23   ; J1
	jr nz,mate_de_j1		;8f27   ; si
	cp 00dh		;8f29   ; J2: X menor de 13
	jr nc,salto_normal		;8f2b   ; muy lejos
	jr tiene_fuerzas_para_el_mate		;8f2d
mate_de_j1:
	cp 068h		;8f2f   ; J1: X de 104 en adelante
	jr c,salto_normal		;8f31   ; muy lejos
tiene_fuerzas_para_el_mate:
	ld a,(ix+00ah)		;8f33
	cp 003h		;8f36   ; hacen falta tres
	jr c,salto_corto		;8f38   ; no llega: salto corto
	set 5,(ix+000h)		;8f3a   ; a machacar
	res 3,(ix+000h)		;8f3e   ; el mate no puede ser dobles
	ld b,009h		;8f42   ; sube nueve pasos
	ld a,(pitado)		;8f44   ; en los tiros libres y con algo pitado
	and a			;8f47
	jr nz,despega		;8f48   ; si: no se repite
	ld a,002h		;8f4a   ; no se repite
	ld (repeticion),a		;8f4c   ; se repetira al acabar
	jr despega		;8f4f
salto_normal:
	ld a,(ix+00ah)		;8f51   ; las fuerzas
	ld b,004h		;8f54   ; sube cuatro pasos
	and a			;8f56
	jr nz,despega		;8f57   ; le quedan
salto_corto:
	ld b,002h		;8f59   ; sin fuerzas, dos
	set 7,(ix+001h)		;8f5b   ; y el balon se suelta solo
despega:
	ld (ix+008h),b		;8f5f   ; los pasos que subira
	set 0,(ix+000h)		;8f62   ; en el aire
	ld (ix-004h),000h		;8f66   ; ningun paso todavia
	ld l,(ix+002h)		;8f6a   ; sale de donde esta
	ld h,(ix+003h)		;8f6d   ; el aire empieza en el suelo
	ld (ix+004h),l		;8f70   ; la Y
	ld (ix+005h),h		;8f73   ; la X
en_el_aire:		; Una vuelta de salto
	inc (ix-004h)		;8f76   ; un paso mas
	call s_gira_en_el_aire		;8f79   ; en el aire tambien se gira
	bit 1,(ix+000h)		;8f7c   ; ya baja
	jp nz,baja		;8f80   ; bajando
	call s_se_cansa		;8f83   ; saltar cansa: dos veces por paso
	call s_se_cansa		;8f86   ; y otra
	bit 5,(ix+000h)		;8f89   ; no es un mate
	jr z,sube		;8f8d   ; no
	bit 2,(ix-001h)		;8f8f   ; mira arriba o abajo
	jr z,mate_vuela		;8f93   ; si
	res 6,(ix+000h)		;8f95   ; de cara
	ld e,008h		;8f99   ; el lado del aro de J1
	bit 0,(ix+001h)		;8f9b
	jr nz,mate_mira_adonde		;8f9f   ; J1
	ld e,000h		;8fa1   ; el de J2
mate_mira_adonde:
	ld a,(ix-001h)		;8fa3   ; hacia donde mira
	and 008h		;8fa6
	xor e			;8fa8
	jr z,mate_vuela		;8fa9   ; de cara
	set 6,(ix+000h)		;8fab   ; de espaldas al aro
mate_vuela:
	ld bc,00000h		;8faf   ; la direccion del empujon, por si acaso
	ld a,(ix+002h)		;8fb2   ; hacia la linea 84, la del aro
	cp 054h		;8fb5
	jr z,mate_hacia_el_aro		;8fb7   ; ya esta en ella
	ld c,002h		;8fb9   ; de dos en dos lineas
	jr c,mate_corrige_y		;8fbb   ; desde arriba, baja
	ld c,0feh		;8fbd
mate_corrige_y:
	add a,c			;8fbf
	ld (ix+002h),a		;8fc0   ; dos lineas
mate_hacia_el_aro:
	ld e,009h		;8fc3   ; el de J2, en X = 9
	bit 0,(ix+001h)		;8fc5
	jr z,mate_corrige_x		;8fc9   ; J2
	ld e,06bh		;8fcb   ; el de J1, en X = 107
mate_corrige_x:
	ld a,(ix+003h)		;8fcd   ; su X
	cp e			;8fd0
	jr z,mate_avanza		;8fd1   ; llego
	jr nc,mate_a_la_izquierda		;8fd3
	inc a			;8fd5   ; un paso a la derecha
	ld b,001h		;8fd6
	jr mate_avanza		;8fd8
mate_a_la_izquierda:
	dec a			;8fda
	ld b,0ffh		;8fdb
mate_avanza:
	ld (ix+003h),a		;8fdd   ; en el suelo
	ld (ix+005h),a		;8fe0   ; y en el aire
	call s_choca_en_el_mate		;8fe3   ; si se lleva por delante al otro, es personal suya
sube:
	ld a,(ix+004h)		;8fe6   ; su Y en el aire
	sub 004h		;8fe9   ; cuatro lineas por paso
	ld (ix+004h),a		;8feb   ; arriba
	dec (ix+008h)		;8fee   ; los pasos de subida
	jr nz,sigue_en_el_aire		;8ff1   ; aun sube
	set 1,(ix+000h)		;8ff3   ; a bajar
	bit 4,(ix+000h)		;8ff7   ; sin balon
	jr z,sigue_en_el_aire		;8ffb   ; no
	bit 7,(ix+001h)		;8ffd   ; el salto corto
	jr z,sigue_en_el_aire		;9001   ; no
	set 4,(ix-002h)		;9003   ; suelta el balon el solo
	jr tira		;9007   ; a soltarlo
sigue_en_el_aire:
	bit 5,(ix+000h)		;9009
	ret nz			;900d   ; el mate no se suelta a mano
	bit 7,(ix+000h)		;900e   ; la suelta ya ha empezado
	jr z,mira_que_hace_en_el_aire		;9012   ; no
	set 5,(ix-002h)		;9014   ; el dibujo de la suelta
	ret			;9018
mira_que_hace_en_el_aire:
	bit 4,(ix+000h)		;9019
	jr nz,tira		;901d   ; con el balon
	bit 3,(ix+001h)		;901f   ; en este salto ya no
	ret nz			;9023   ; nada que hacer
	ld a,(jugada)		;9024   ; la jugada
	bit 1,a		;9027   ; hay un tiro
	jr z,coge_en_el_aire		;9029
	ld c,(ix+001h)		;902b   ; y es suyo: no se lo puede coger a si mismo
	rrc c		;902e   ; el bit de su lado
	xor c			;9030
	and 080h		;9031   ; coincide
	ret z			;9033   ; pues no
coge_en_el_aire:
	bit 6,(ix+001h)		;9034   ; el balon a mano: lo coge sin pulsar (tapon o rebote)
	ret z			;9038   ; no llega
	bit 3,(ix+001h)		;9039
	ret nz			;903d   ; ya no puede
	jp coge_el_balon		;903e
tira:
	bit 1,(ix+001h)		;9041   ; ya esta de cara al aro
	jr nz,gira_debajo		;9045   ; si
	bit 2,(ix+001h)		;9047   ; girandose
	jr nz,gira_hacia_el_aro		;904b   ; si
	bit 4,(ix-002h)		;904d   ; hasta que no se pulsa el boton, nada
	ret z			;9051   ; no lo ha pulsado
	ld a,(ix+003h)		;9052   ; su X
	bit 0,(ix+001h)		;9055   ; J1
	jr nz,tira_j1		;9059
	cp 014h		;905b   ; J2, a menos de 20 del fondo
	jr c,debajo_del_aro		;905d   ; si
	jr tira_de_lejos		;905f
tira_j1:
	cp 060h		;9061   ; J1, de 96 en adelante
	jr nc,debajo_del_aro		;9063
tira_de_lejos:
	bit 2,(ix-001h)		;9065
	jr nz,tira_girandose		;9069   ; mira de lado
	set 7,(ix+000h)		;906b   ; mirando arriba o abajo, suelta en dos tiempos
	set 5,(ix-002h)		;906f   ; los brazos
	xor a			;9073
	ld (ix+007h),a		;9074   ; por el primer dibujo
	jp s_lleva_el_balon		;9077   ; el balon, con el
tira_girandose:
	set 2,(ix+001h)		;907a
gira_hacia_el_aro:
	ld c,(ix-001h)		;907e   ; hacia donde mira
	bit 0,(ix+001h)		;9081
	jr nz,gira_hacia_el_aro_j1		;9085   ; J1
	bit 2,c		;9087   ; mira arriba o abajo
	jr z,mira_a_la_izquierda		;9089   ; mira arriba o abajo
	bit 3,c		;908b   ; ya mira a la izquierda, la canasta de J2
	jr z,suelta_el_tiro		;908d   ; si: suelta
	ld (ix-001h),003h		;908f   ; primero, media vuelta
	jp s_lleva_el_balon		;9093
mira_a_la_izquierda:
	ld (ix-001h),004h		;9096   ; 4
	jp s_lleva_el_balon		;909a
mira_a_la_derecha:
	ld (ix-001h),00ch		;909d   ; 0x0C
	jp s_lleva_el_balon		;90a1
gira_hacia_el_aro_j1:
	bit 2,c		;90a4
	jr z,mira_a_la_derecha		;90a6   ; mira arriba o abajo
	bit 3,c		;90a8   ; ya mira a la derecha
	jr nz,suelta_el_tiro		;90aa   ; si: suelta
	ld (ix-001h),001h		;90ac   ; primero, hacia arriba
	jp s_lleva_el_balon		;90b0
debajo_del_aro:
	set 1,(ix+001h)		;90b3   ; por abajo o por arriba, segun donde este
gira_debajo:
	ld c,(ix-001h)		;90b7   ; hacia donde mira
	ld a,(ix+002h)		;90ba   ; su Y
	cp 055h		;90bd   ; pegado a la canasta hay que mirar a la linea 84
	jr nc,gira_debajo_por_abajo		;90bf   ; por debajo del aro
	bit 0,c		;90c1   ; desde arriba, hacia abajo
	jr z,mira_abajo		;90c3   ; de lado
	bit 1,c		;90c5
	jr nz,suelta_el_tiro		;90c7   ; ya mira abajo: suelta
gira_debajo_de_lado:
	ld a,004h		;90c9   ; la izquierda
	bit 0,(ix+001h)		;90cb
	jr z,pon_mirada		;90cf   ; J2
	ld a,00ch		;90d1   ; la derecha
pon_mirada:
	ld (ix-001h),a		;90d3
	jp s_lleva_el_balon		;90d6
mira_abajo:
	ld (ix-001h),003h		;90d9   ; 3
	jp s_lleva_el_balon		;90dd
mira_arriba:
	ld (ix-001h),001h		;90e0   ; 1
	jp s_lleva_el_balon		;90e4
gira_debajo_por_abajo:
	bit 0,c		;90e7
	jr z,mira_arriba		;90e9   ; de lado: hacia arriba
	bit 1,c		;90eb
	jr nz,gira_debajo_de_lado		;90ed   ; mira abajo: de lado

; ----------------------------------------------------------------------
; SUELTA EL BALON. Apunta con que tira: 0x8B32 lo decidira cuando llegue al aro.
; ----------------------------------------------------------------------
suelta_el_tiro:
	ld a,002h		;90ef   ; un tiro en el aire
	bit 0,(ix+001h)		;90f1
	jr z,tiro_en_el_aire		;90f5   ; J2
	set 7,a		;90f7   ; de J1
tiro_en_el_aire:
	ld (jugada),a		;90f9
	res 4,(ix+000h)		;90fc   ; ya no lo tiene
	res 3,(ix+000h)		;9100   ; ni sera dobles
	res 2,(ix+000h)		;9104   ; ni bota
	call s_cuanto_vale		;9108   ; cuanto vale, segun donde este
	ld a,(ix-003h)		;910b   ; la punteria
	ld (tiro_punteria),a		;910e   ; se apunta
	ld a,(ix+00ah)		;9111   ; las fuerzas
	ld (tiro_fuerzas),a		;9114   ; se apuntan
	ld hl,0943ah		;9117   ; el paso del salto
	ld d,000h		;911a   ; el paso
	ld e,(ix-004h)		;911c   ; cuantos lleva
	dec e			;911f   ; desde el primero
	add hl,de			;9120
	ld a,(hl)			;9121   ; 5, 4, 3, 2, 1, 6, 7 y 8: el mejor es el quinto
	ld (tiro_paso),a		;9122   ; se apunta
	ld a,(ix+002h)		;9125   ; la distancia en Y a la linea 88
	sub 058h		;9128
	jr nc,mide_la_distancia		;912a   ; siempre positiva
	neg		;912c
mide_la_distancia:
	ld c,a			;912e
	ld a,(ix+003h)		;912f   ; y la distancia en X al fondo
	bit 0,(ix+001h)		;9132
	jr z,junta_la_distancia		;9136   ; J2
	neg		;9138   ; el de la derecha: 116 menos la X
	add a,074h		;913a
junta_la_distancia:
	add a,c			;913c
	srl a		;913d   ; la media de las dos
	ld (tiro_distancia),a		;913f   ; se apunta
	ld a,(ix+004h)		;9142   ; el balon sale de las manos
	ld h,(ix+005h)		;9145   ; su X en el aire
	sub 01ah		;9148   ; 26 lineas por encima de los pies
	ld l,a			;914a
	bit 0,(ix+001h)		;914b
	jr z,suelta_hacia_la_izquierda		;914f   ; J2
	inc h			;9151   ; un paso a la derecha
	bit 0,(ix-001h)		;9152   ; segun hacia donde mire
	jr nz,suelta_dos_mas		;9156   ; no mira a la derecha
	ld a,h			;9158
	add a,008h		;9159   ; ocho mas
	ld h,a			;915b
	jr suelta_desde		;915c
suelta_hacia_la_izquierda:
	dec h			;915e   ; un paso a la izquierda
	bit 0,(ix-001h)		;915f
	jr z,suelta_desde		;9163   ; mira de lado
suelta_dos_mas:
	inc h			;9165
	inc h			;9166
suelta_desde:
	ld (balon_y),hl		;9167   ; el balon, ahi
	ld l,(ix+002h)		;916a   ; la sombra, a sus pies
	ld (balon_suelo),hl		;916d   ; y su sombra
	set 6,(ix-002h)		;9170   ; los brazos arriba
	set 4,(ix+001h)		;9174   ; no se le puede pitar campo atras
	ret			;9178
baja:
	ld l,(ix+004h)		;9179   ; donde esta
	ld h,(ix+005h)		;917c
	call sigue_en_el_aire		;917f   ; todavia puede tirar o coger
	ld a,(ix+004h)		;9182   ; baja
	add a,004h		;9185   ; cuatro lineas por paso
	ld (ix+004h),a		;9187
	cp (ix+002h)		;918a   ; aun no ha llegado al suelo
	ret c			;918d   ; todavia
	ld a,(ix+000h)		;918e   ; en el suelo: del salto no queda nada
	and 018h		;9191
	ld (ix+000h),a		;9193   ; solo quedan el balon y los dobles
	ld a,(ix+001h)		;9196
	and 071h		;9199   ; y el campo que ya ha pasado
	ld (ix+001h),a		;919b
	ld (ix+006h),000h		;919e   ; la carrera, desde el principio
	bit 3,(ix+000h)		;91a2   ; ha caido con el balon
	res 3,(ix+000h)		;91a6
	ret z			;91aa   ; no: todo bien
	ld a,(tiros_libres)		;91ab   ; en los tiros libres se perdona
	and a			;91ae
	ret nz			;91af   ; no se pita
	ld e,001h		;91b0   ; 1: DOBLES
	jp s_pita		;91b2   ; pitan

; ----------------------------------------------------------------------
; COLOCA A LOS JUGADORES segun lo que se haya pitado (0x9400).
; ----------------------------------------------------------------------
coloca:
	xor a			;91b5   ; sin tiros libres
	ld (tiros_libres),a		;91b6   ; ninguno
	ld (vuelo),a		;91b9   ; sin vuelo
	ld (lado_j2),a		;91bc   ; J2, el bit 0 a cero
	inc a			;91bf
	ld (lado_j1),a		;91c0   ; J1 ataca a la derecha
	ld hl,00c00h		;91c3   ; J1 mira a la derecha
	ld (mando_j1),hl		;91c6   ; mando a cero y mirada
	ld hl,00400h		;91c9   ; J2 mira a la izquierda
	ld (mando_j2),hl		;91cc   ; igual
	ld a,(pitado)		;91cf   ; si no hay nada pitado
	and a			;91d2
	jr nz,coloca_tras_un_aviso		;91d3   ; si hay
	ld hl,01054h		;91d5   ; saque: J1 en X = 16, Y = 84
	ld (pos_j1),hl		;91d8   ; J1
	ld h,064h		;91db   ; J2 en X = 100
	ld (pos_j2),hl		;91dd   ; J2, a la misma altura
	ld h,03eh		;91e0   ; el balon en el centro, X = 62
	ld (balon_suelo),hl		;91e2
	ld l,026h		;91e5   ; a 38 lineas
	ld (balon_y),hl		;91e7
	call empieza_a_botar		;91ea   ; y cae botando
	ld a,010h		;91ed   ; suelto
	ld (jugada),a		;91ef
	xor a			;91f2   ; no lo tiene nadie
	ld (estado_j1),a		;91f3
	ld (estado_j2),a		;91f6   ; ni J2
	ld (lado_j2),a		;91f9
	jr a_jugar		;91fc   ; a jugar
coloca_tras_un_aviso:
	ld e,a			;91fe
	and 007h		;91ff   ; que ha sido
	cp 002h		;9201   ; personal
	jr nz,coloca_saque		;9203   ; no es personal
	ld a,e			;9205
	ld (tiros_libres),a		;9206   ; dos tiros libres
	ld a,016h		;9209   ; con las fuerzas a tope
	ld (fuerzas_j1),a		;920b   ; J1
	ld (fuerzas_j2),a		;920e   ; y J2
coloca_tiro_libre:
	bit 7,e		;9211   ; de quien fue la falta
	jr z,tira_j1_los_libres		;9213   ; fue de J2
	ld hl,0c854h		;9215   ; J1 aparte, en X = 200 (fuera de la vista)
	ld (pos_j1),hl		;9218   ; J1
	ld h,018h		;921b   ; J2 tira desde X = 24
	jr saca_j2		;921d   ; los dos con la misma Y
tira_j1_los_libres:
	ld hl,05c54h		;921f   ; J1 tira desde X = 92
	ld (pos_j1),hl		;9222   ; J1
	ld h,0c8h		;9225   ; y J2, fuera de la vista
	jr coloca_con_j1		;9227   ; con el balon de J1
coloca_saque:
	bit 7,e		;9229   ; la hizo J1: saca J2
	jr z,saca_j1		;922b   ; saca J1
	ld hl,03654h		;922d   ; J1 en X = 54
	ld (pos_j1),hl		;9230   ; J1, en su campo
	ld h,064h		;9233   ; J2 en X = 100
saca_j2:
	ld (pos_j2),hl		;9235
	ld ix,09425h		;9238   ; J2
	ld a,010h		;923c   ; el balon, de J2
	ld (estado_j2),a		;923e   ; lo tiene
	xor a			;9241
	ld (estado_j1),a		;9242   ; J1, no
	ld a,001h		;9245   ; cogido
	jr con_balon		;9247   ; de J2
saca_j1:
	ld hl,01054h		;9249   ; J1 en X = 16
	ld (pos_j1),hl		;924c   ; J1, en su fondo
	ld h,03eh		;924f   ; J2 en X = 62
coloca_con_j1:
	ld (pos_j2),hl		;9251
	ld ix,0940bh		;9254   ; J1
	ld a,010h		;9258   ; el balon, de J1
	ld (estado_j1),a		;925a   ; lo tiene
	xor a			;925d
	ld (estado_j2),a		;925e   ; J2, no
	ld a,081h		;9261   ; cogido y de J1
con_balon:
	ld (jugada),a		;9263   ; cogido
	call s_lleva_el_balon		;9266   ; el balon, en sus manos
a_jugar:
	xor a			;9269
	ld (pitado),a		;926a   ; nada pitado
	ld (sin_botes),a		;926d
	jp s_pinta_fuerzas		;9270   ; las barras de fuerza
partido_a_cero:
	ld hl,093ebh		;9273   ; de aqui en adelante, 79 bytes a cero: jugada, fichas y puntos
	ld de,093ech		;9276   ; encima del siguiente
	ld (hl),000h		;9279
	ld bc,0004eh		;927b
	ldir		;927e
	ld a,002h		;9280   ; dos partes
	ld (partes),a		;9282
	ld a,016h		;9285   ; fuerzas a tope
	ld (fuerzas_j1),a		;9287
	ld (fuerzas_j2),a		;928a   ; las de J2
	ld a,019h		;928d   ; la punteria, a la mitad
	ld (punteria_j1),a		;928f   ; J1
	ld (punteria_j2),a		;9292   ; y J2
reloj_a_cinco:
	ld hl,093e0h		;9295   ; el tiempo del principio, 5:00
	ld de,093e5h		;9298   ; al reloj
	ld bc,00005h		;929b
	ldir		;929e
	xor a			;92a0
	ld (pitado),a		;92a1   ; nada pitado
	jp s_reloj_parado		;92a4   ; y parado
partido_nuevo:
	call partido_a_cero		;92a7
pinta_todo:
	ld a,011h		;92aa   ; negro
	ld (color),a		;92ac   ; para toda la pantalla
	call borra_la_pantalla		;92af   ; borra la pantalla
	call coloca		;92b2   ; cada uno a su sitio
	call pinta_marcadores		;92b5   ; los marcadores de abajo
	ld l,001h		;92b8   ; columna 1: las fuerzas de J1
	call colorea_las_fuerzas		;92ba   ; las colorea
	ld l,014h		;92bd   ; y 20: las de J2
	call colorea_las_fuerzas		;92bf   ; las colorea
	call s_pinta_fuerzas		;92c2   ; y las llena
	ld a,0f1h		;92c5   ; blanco sobre negro
	ld (color),a		;92c7
	ld hl,00e11h		;92ca   ; fila 17, columna 14
	ld de,09348h		;92cd   ; TIME
	call s_escribe_en		;92d0   ; lo escribe
	call s_escribe_el_tiempo		;92d3   ; el tiempo
	call s_escribe_personales		;92d6   ; las personales
	call s_escribe_puntos		;92d9   ; los puntos
	call s_escribe_nombres		;92dc   ; los nombres
	call pista_limpia		;92df   ; la pista
	call s_pinta_por_orden		;92e2   ; los jugadores
	call a_la_pantalla		;92e5   ; a la VRAM
	ld b,020h		;92e8   ; la raya de debajo de la pista
raya_de_abajo:
	di			;92ea
	ld a,020h		;92eb   ; columna a columna
	sub b			;92ed   ; columna por ocho
	rlca			;92ee
	rlca			;92ef
	rlca			;92f0
	out (099h),a		;92f1   ; la primera linea de la fila 15
	ld a,04fh		;92f3   ; la direccion 0x0F00 + 7, patrones
	out (099h),a		;92f5
	ei			;92f7
	ld a,0ffh		;92f8   ; blanca entera
	out (098h),a		;92fa
	djnz raya_de_abajo		;92fc
	ld hl,00008h		;92fe   ; los colores, por franjas: la grada
	ld bc,02048h		;9301   ; 72 lineas, todo el ancho
	ld a,01fh		;9304   ; negro sobre blanco
	call t_colorea		;9306   ; colorea
	ld hl,00430h		;9309   ; los anuncios
	ld bc,01810h		;930c   ; 16 lineas, 24 columnas
	ld a,01ah		;930f   ; negro sobre amarillo
	call t_colorea		;9311   ; colorea
	ld hl,00048h		;9314   ; el suelo
	ld bc,02030h		;9317   ; 48 lineas
	ld a,017h		;931a   ; negro sobre cian
	call t_colorea		;931c   ; colorea
	ld hl,00078h		;931f   ; y la fila de abajo, blanco sobre negro
	ld bc,02008h		;9322   ; ocho lineas
	ld a,0f1h		;9325   ; blanco sobre negro

; ----------------------------------------------------------------------
; UN BIT ESTROPEADO EN ESTA CINTA. Aqui hay C1 AD A0 y en las otras seis ediciones comparadas (la de FERPECT, la [a], las dos
; inglesas, la de Imagine y la del Multi Sports) hay C3 AD A0: jp 0xA0AD, que colorea la fila y vuelve. Con el C1 no vuelve bien:
; el pop bc se lleva la direccion de vuelta, sigue por colorea_las_fuerzas y el ret salta a donde diga la pila vacia.
; ----------------------------------------------------------------------
	pop bc			;9327   ; deberia ser jp 0xA0AD (0xC3 en vez de 0xC1); asi tira la direccion de vuelta
	xor l			;9328
	and b			;9329
colorea_las_fuerzas:
	ld b,00bh		;932a   ; once columnas
colorea_una_columna:
	di			;932c   ; que columna
	ld a,00bh		;932d
	sub b			;932f   ; de izquierda a derecha
	add a,l			;9330   ; desde la primera
	rlca			;9331
	rlca			;9332
	rlca			;9333
	or 005h		;9334   ; la sexta linea del caracter
	out (099h),a		;9336   ; parte baja de la direccion
	ld a,070h		;9338   ; fila 16 de la tabla de colores
	out (099h),a		;933a   ; 0x30: colores, tercer tercio
	ei			;933c
	ld a,071h		;933d   ; cian sobre negro
	out (098h),a		;933f
	push af			;9341
	pop af			;9342
	out (098h),a		;9343   ; dos lineas
	djnz colorea_una_columna		;9345
	ret			;9347

; ----------------------------------------------------------------------
; DATOS rotulo_time: TIME
;   0x9348..0x934d  (5 bytes)
DATA_rotulo_time:
	defb 054h,049h,04dh,045h,0ffh	; 9348

; ----------------------------------------------------------------------
; DATOS resto_tabla: Resto de una version anterior de la tabla que sigue: sus
;   saltos caen a mitad de instruccion
;   0x934d..0x9376  (41 bytes)
DATA_resto_tabla:
	defb 0c3h,035h,09fh,0c3h,011h,095h,0c3h,07eh,094h,0c3h,0e9h,099h,0c3h,0a7h,098h,0c3h	; 934d  .5.....~........
	defb 018h,099h,0c3h,08ah,099h,0c3h,03dh,09eh,0c3h,0eah,09fh,0c3h,0edh,09fh,0c3h,0f3h	; 935d  ......=.........
	defb 09eh,0c3h,050h,09eh,0c3h,0a2h,09eh,0c3h,0d9h	; 936d  ..P......

; ======================================================================
; CODIGO 0x9376..0x93ca  (84 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; La segunda tabla de saltos: asi se llaman unas a otras las partes del programa, que se ensamblaron por separado.
; ----------------------------------------------------------------------
s_letra:
	jp letra		;9376
s_escribe_el_tiempo:
	jp escribe_el_tiempo		;9379
s_reloj_en_marcha:
	jp reloj_en_marcha		;937c
s_reloj_parado:
	jp reloj_parado		;937f
s_lee_los_mandos:
	jp lee_los_mandos		;9382
s_pinta_por_orden:
	jp pinta_por_orden		;9385
s_vuela:
	jp vuela_el_tiro		;9388
s_choca_en_el_mate:
	jp choca_en_el_mate		;938b
s_gira_en_el_aire:
	jp gira_en_el_aire		;938e
s_cuanto_vale:
	jp cuanto_vale		;9391
s_busca_el_dibujo:
	jp busca_el_dibujo		;9394
s_escribe_en:
	jp escribe_en		;9397
s_escribe_seguido:
	jp escribe_seguido		;939a
s_pinta_fuerzas:
	jp pinta_fuerzas		;939d
s_descansa:		; No la usa nadie: a 0x9E82 se llega desde 0x9C80
	jp descansa		;93a0
s_se_cansa:
	jp se_cansa		;93a3
s_escribe_nombres:
	jp escribe_nombres		;93a6
s_escribe_personales:
	jp escribe_personales		;93a9
s_escribe_puntos:
	jp escribe_puntos		;93ac
s_tres_cifras:
	jp tres_cifras		;93af
s_pita:
	jp pita		;93b2
s_rebota:
	jp rebota		;93b5
s_empuja:
	jp empuja		;93b8
s_mueve_jugador:
	jp mueve_jugador		;93bb
s_lleva_el_balon:
	jp lleva_el_balon		;93be
s_dos_cifras:
	jp dos_cifras		;93c1
s_pinta_j1:
	jp pinta_j1		;93c4
s_pinta_j2:
	jp pinta_j2		;93c7

; ----------------------------------------------------------------------
; DATOS vars_varias: Variables sueltas
;   0x93ca..0x93dc  (18 bytes)
DATA_vars_varias:
	defb 000h,000h,000h,000h,000h,000h,000h	; 93ca
en_repeticion:
	defb 000h	; 93d1
nivel:		; 0 novato, 1 amateur, 2 NBA
	defb 000h	; 93d2
repeticion:		; 2 hay un mate que repetir, 1 se ha acabado
	defb 000h	; 93d3
puntero_repeticion:
	defb 000h,000h	; 93d4
tiros_libres:		; Bits 0 a 2, los que quedan; bit 7, de quien fue la falta
	defb 000h	; 93d6
partes:
	defb 000h	; 93d7
sin_botes:		; Con otro ruido sonando, los botes callan
	defb 000h	; 93d8
valor_del_tiro:		; 1, 2 o 3
	defb 000h	; 93d9
dibujo_de_la_red:
	defb 000h,000h	; 93da

; ----------------------------------------------------------------------
; DATOS red_dibujos: Los tres dibujos de la red moviendose
;   0x93dc..0x93e0  (4 bytes)
DATA_red_dibujos:
	defb 03fh,040h,041h,0ffh	; 93dc

; ----------------------------------------------------------------------
; DATOS reloj_inicial: Fin, interrupciones y las tres cifras de 5:00
;   0x93e0..0x93e5  (5 bytes)
DATA_reloj_inicial:
	defb 000h,000h,035h,030h,030h	; 93e0

; ----------------------------------------------------------------------
; DATOS vars_partido: Reloj, jugada, balon y fichas de los dos jugadores; de
;   0x93EB a 0x9439 es lo que se graba para repetir
;   0x93e5..0x943a  (85 bytes)
fin_del_tiempo:		; 1 se acabo, 0xFF expulsado
	defb 000h	; 93e5
interrupciones:		; Cincuenta hacen un segundo
	defb 000h	; 93e6
minutos:
	defb 000h	; 93e7
decenas:
	defb 000h	; 93e8
segundos:
	defb 000h	; 93e9
contra_el_msx:
	defb 000h	; 93ea
jugada:
	defb 000h	; 93eb
media_subida:
	defb 000h	; 93ec
altura_del_vuelo:
	defb 000h,000h	; 93ed
pasos_del_vuelo:
	defb 000h	; 93ef
techo_del_bote:
	defb 000h	; 93f0
balon_y:		; Y en el aire
	defb 000h,000h	; 93f1
balon_suelo:		; Y y X de su sombra
	defb 000h	; 93f3
balon_suelo_x:
	defb 000h	; 93f4
vuelo:		; Bit 0 empezado, 1 acabado, 2 ya encima del aro, 6 y 7 variantes
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 93f5  ...........
pitado:		; Bits 0 a 2: 1 dobles, 2 personal, 3 fuera, 4 canasta, 5 campo atras; bit 7, lo hizo J1
	defb 000h	; 9400
puntos_j1:
	defb 000h	; 9401
puntos_j2:
	defb 000h,000h,000h,000h,000h,000h	; 9402
punteria_j1:
	defb 000h	; 9408
mando_j1:
	defb 000h	; 9409
mira_j1:
	defb 000h	; 940a
estado_j1:
	defb 000h	; 940b
lado_j1:
	defb 000h	; 940c
pos_j1:
	defb 000h	; 940d
x_j1:
	defb 000h,000h,000h,000h,000h,000h,000h	; 940e
fuerzas_j1:
	defb 000h	; 9415
personales_j1:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9416  ............
punteria_j2:
	defb 000h	; 9422
mando_j2:
	defb 000h	; 9423
mira_j2:
	defb 000h	; 9424
estado_j2:
	defb 000h	; 9425
lado_j2:
	defb 000h	; 9426
pos_j2:
	defb 000h	; 9427
x_j2:
	defb 000h,000h,000h,000h,000h,000h,000h	; 9428
fuerzas_j2:
	defb 000h	; 942f
personales_j2:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9430  ..........

; ----------------------------------------------------------------------
; DATOS paso_a_dificultad: Cuanto cuesta segun el paso del salto en el que se
;   suelta (1 el mejor)
;   0x943a..0x9442  (8 bytes)
DATA_paso_a_dificultad:
	defb 005h,004h,003h,002h,001h,006h,007h,008h	; 943a  ........

; ----------------------------------------------------------------------
; DATOS carrera: Los cuatro pasos de correr (con el balon, tres dibujos mas
;   alla)
;   0x9442..0x9446  (4 bytes)
DATA_carrera:
	defb 000h,001h,002h,001h	; 9442

; ----------------------------------------------------------------------
; DATOS bote_parado: Los cuatro pasos de botar parado
;   0x9446..0x944a  (4 bytes)
DATA_bote_parado:
	defb 001h,003h,001h,004h	; 9446

; ----------------------------------------------------------------------
; DATOS alto_de_la_cabeza: Cuanto sube la cabeza en cada dibujo de la carrera
;   0x944a..0x944d  (3 bytes)
DATA_alto_de_la_cabeza:
	defb 0ddh,0dbh,0ddh	; 944a

; ----------------------------------------------------------------------
; DATOS vars_tiro: Con que se tiro, y la cuenta del aviso
;   0x944d..0x9452  (5 bytes)
tiro_punteria:
	defb 000h	; 944d
tiro_fuerzas:
	defb 000h	; 944e
tiro_distancia:
	defb 000h	; 944f
tiro_paso:
	defb 000h	; 9450
cuenta_aviso:
	defb 000h	; 9451

; ----------------------------------------------------------------------
; DATOS nombre_j1: El rotulo de J1, con sitio para nueve letras
;   0x9452..0x945e  (12 bytes)
DATA_nombre_j1:
	defb 020h,04ah,055h,047h,041h,044h,04fh,052h,020h,031h,020h,0ffh	; 9452   JUGADOR 1 .

; ----------------------------------------------------------------------
; DATOS nombre_j2: El de J2: MARTIN F. es el nombre que se pone al MSX
;   0x945e..0x946a  (12 bytes)
DATA_nombre_j2:
	defb 020h,04dh,041h,052h,054h,049h,04eh,020h,046h,02eh,020h,0ffh	; 945e   MARTIN F. .

; ----------------------------------------------------------------------
; DATOS avisos: DOBLES, PERSONAL, FUERA, CANASTA y CAMPO ATRAS
;   0x946a..0x94a7  (61 bytes)
DATA_avisos:
	defb 0ffh,044h,020h,04fh,020h,042h,020h,04ch,020h,045h,020h,053h,0ffh,020h,020h,050h	; 946a  .D O B L E S.  P
	defb 045h,052h,053h,04fh,04eh,041h,04ch,020h,0ffh,020h,02ah,020h,046h,055h,045h,052h	; 947a  ERSONAL . * FUER
	defb 041h,020h,02ah,020h,0ffh,020h,043h,041h,04eh,041h,053h,054h,041h,020h,021h,020h	; 948a  A * . CANASTA ! 
	defb 0ffh,043h,041h,04dh,050h,04fh,020h,041h,054h,052h,041h,053h,0ffh	; 949a  .CAMPO ATRAS.

; ----------------------------------------------------------------------
; DATOS dibujos_con_bote: Los dibujos en los que el balon toca el suelo
;   0x94a7..0x94b0  (9 bytes)
DATA_dibujos_con_bote:
	defb 003h,006h,00fh,012h,01bh,01eh,027h,02ah,000h	; 94a7  ......'*.

; ======================================================================
; CODIGO 0x94b0..0x9b69  (1721 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; PINTA POR ORDEN. Mete en una lista las redes, el balon y los jugadores con su Y, la ordena de menor a mayor y pinta: asi lo que
; esta mas cerca tapa a lo que esta mas lejos.
; ----------------------------------------------------------------------
pinta_por_orden:
	ld hl,0d9b6h		;94b0   ; la lista
	ld a,053h		;94b3   ; las redes, en la linea 83
	ld de,084d3h		;94b5
	call apunta_en_la_lista		;94b8   ; se apunta
	ld a,(jugada)		;94bb   ; el balon solo va aparte
	bit 0,a		;94be
	jr nz,apunta_jugadores		;94c0   ; si nadie lo lleva
	bit 2,a		;94c2   ; ni cae por la red
	jr nz,apunta_jugadores		;94c4
	ld a,(balon_suelo)		;94c6   ; donde esta en el suelo
	ld de,084d6h		;94c9   ; su rutina
	call apunta_en_la_lista		;94cc   ; se apunta
apunta_jugadores:
	ld a,(pos_j1)		;94cf   ; los pies de J1
	ld de,pinta_j1		;94d2   ; su rutina
	call apunta_en_la_lista		;94d5   ; se apunta
	ld a,(pos_j2)		;94d8   ; los de J2
	ld de,pinta_j2		;94db   ; su rutina
	call apunta_en_la_lista		;94de   ; se apunta
	ld (hl),000h		;94e1   ; el final de la lista
	ld b,001h		;94e3   ; una pasada
ordena:
	ld ix,0d9b6h		;94e5   ; desde el principio
ordena_uno:
	ld a,(ix+000h)		;94e9   ; la Y de este
	and a			;94ec
	jr z,pinta_la_lista		;94ed   ; fin
	cp (ix+003h)		;94ef   ; y la del siguiente
	jr z,ordena_siguiente		;94f2   ; estan bien
	jr c,ordena_siguiente		;94f4
	ld c,a			;94f6   ; se intercambian
	ld a,(ix+003h)		;94f7   ; al reves
	and a			;94fa   ; no hay siguiente
	jr z,pinta_la_lista		;94fb
	ld (ix+003h),c		;94fd   ; se cambian
	ld (ix+000h),a		;9500   ; la Y
	ld l,(ix+001h)		;9503   ; con su rutina
	ld h,(ix+002h)		;9506
	ld e,(ix+004h)		;9509
	ld d,(ix+005h)		;950c
	ex de,hl			;950f
	ld (ix+001h),l		;9510   ; y la rutina
	ld (ix+002h),h		;9513
	ld (ix+004h),e		;9516
	ld (ix+005h),d		;9519
	inc b			;951c   ; hara falta otra pasada
ordena_siguiente:
	inc ix		;951d   ; tres bytes por entrada
	inc ix		;951f
	inc ix		;9521
	jr ordena_uno		;9523
pinta_la_lista:
	djnz ordena		;9525   ; hasta que no se cambie nada
	ld hl,0d9b6h		;9527   ; ya ordenada
pinta_el_siguiente:
	ld a,(hl)			;952a
	and a			;952b   ; se acabo
	ret z			;952c   ; fin
	inc hl			;952d   ; que rutina lo pinta
	ld e,(hl)			;952e
	inc hl			;952f
	ld d,(hl)			;9530   ; parte alta
	inc hl			;9531
	push hl			;9532
	ex de,hl			;9533   ; en HL
	call llama_a_hl		;9534   ; la llama
	pop hl			;9537
	jp pinta_el_siguiente		;9538
llama_a_hl:
	jp (hl)			;953b
apunta_en_la_lista:
	ld (hl),a			;953c   ; la Y
	inc hl			;953d
	ld (hl),e			;953e   ; y la rutina, dos bytes
	inc hl			;953f
	ld (hl),d			;9540
	inc hl			;9541
	ret			;9542

; ----------------------------------------------------------------------
; LOS MANDOS. El boton solo cuenta al pulsarlo: mientras siga apretado, el bit 7 de la ficha lo anula.
; ----------------------------------------------------------------------
lee_los_mandos:
	call u_lee_los_teclados		;9543   ; los dos teclados
	ld a,(mando_j1)		;9546   ; lo que hacia J1
	ld c,a			;9549   ; se guarda
	ld a,(tecla_j1)		;954a   ; lo que hace
	bit 4,a		;954d   ; no pulsa
	jr z,mando_de_j1		;954f
	bit 7,c		;9551   ; ya pulsaba
	set 7,a		;9553   ; no estaba
	jr z,mando_de_j1		;9555
	res 4,a		;9557   ; no vuelve a contar
mando_de_j1:
	ld (mando_j1),a		;9559
	ld a,(contra_el_msx)		;955c   ; en partidas de uno
	and a			;955f
	call nz,j_piensa_el_msx		;9560   ; a J2 lo lleva el MSX
	ld a,(mando_j2)		;9563   ; lo mismo con J2
	ld c,a			;9566   ; el mando de J2
	ld a,(tecla_j2)		;9567
	bit 4,a		;956a
	jr z,mando_de_j2		;956c
	bit 7,c		;956e   ; ya lo pulsaba
	set 7,a		;9570
	jr z,mando_de_j2		;9572   ; no
	res 4,a		;9574
mando_de_j2:
	ld (mando_j2),a		;9576
	ld a,(tiros_libres)		;9579   ; en los tiros libres
	and a			;957c
	ret z			;957d   ; no
	ld a,(mando_j1)		;957e   ; solo vale el boton
	and 0f0h		;9581
	ld (mando_j1),a		;9583   ; J1
	ld a,(mando_j2)		;9586
	and 0f0h		;9589
	ld (mando_j2),a		;958b   ; J2
	ret			;958e
pinta_j2:
	ld ix,09425h		;958f   ; J2
	ld iy,0940bh		;9593   ; y J1, el otro
	jr pinta_un_jugador		;9597
pinta_j1:
	ld ix,0940bh		;9599   ; J1
	ld iy,09425h		;959d   ; y J2, el otro
pinta_un_jugador:		; IX, su ficha
	bit 5,(ix+000h)		;95a1   ; machacando
	jp nz,pinta_el_mate		;95a5   ; el mate
	bit 5,(ix-002h)		;95a8   ; soltando de frente o de espaldas
	jp nz,pinta_la_suelta		;95ac   ; la suelta
	bit 7,(ix+000h)		;95af   ; en dos tiempos
	jp nz,pinta_la_suelta		;95b3
	bit 6,(ix-002h)		;95b6   ; acaba de coger el balon o de soltarlo
	jp nz,pinta_en_el_aire		;95ba   ; como en el aire
	bit 0,(ix+000h)		;95bd   ; en el aire
	jp nz,pinta_en_el_aire		;95c1   ; con el salto
	ld e,001h		;95c4   ; sin balon
	ld hl,09442h		;95c6   ; los pasos de la carrera
	ld a,(ix-002h)		;95c9
	and 01fh		;95cc   ; quieto
	jr nz,pinta_corriendo		;95ce
	bit 4,(ix+000h)		;95d0   ; no lleva el balon
	jr z,siguiente_paso		;95d4   ; si no lo lleva
	ld hl,09446h		;95d6   ; bota parado: otra carrera
	dec e			;95d9
	set 2,(ix+000h)		;95da   ; empieza a botar parado
	ld a,(ix+006h)		;95de   ; el paso
	jr siguiente_paso		;95e1
pinta_corriendo:
	ld a,(ix+006h)		;95e3   ; el paso
	bit 2,(ix+000h)		;95e6   ; estaba botando parado
	res 2,(ix+000h)		;95ea   ; ya anda
	jr z,siguiente_paso		;95ee
	dec a			;95f0   ; retoma la carrera
	set 0,a		;95f1   ; en un paso con bote
siguiente_paso:
	inc a			;95f3
	and 003h		;95f4   ; cuatro pasos y vuelta
	ld (ix+006h),a		;95f6   ; se guarda
	ld b,000h		;95f9
	ld c,a			;95fb
	add hl,bc			;95fc   ; su entrada
	ld a,(hl)			;95fd   ; el dibujo de este paso
	ld (ix+007h),a		;95fe   ; se guarda
	ld c,a			;9601
	ld hl,0944ah		;9602   ; cuanto sube la cabeza
	add hl,bc			;9605
	ld a,(hl)			;9606
	ld l,(ix+002h)		;9607   ; sus pies
	ld h,(ix+003h)		;960a
	dec e			;960d
	jr z,pinta_cuerpo_y_cabeza		;960e   ; corriendo
	ld a,0dbh		;9610   ; parado, siempre igual
pinta_cuerpo_y_cabeza:
	add a,l			;9612
	ld l,a			;9613
	push hl			;9614   ; se guardan para la cabeza
	push ix		;9615
	push iy		;9617
	call pinta_el_cuerpo		;9619   ; el cuerpo
	pop iy		;961c   ; los recupera
	pop ix		;961e
	pop hl			;9620
	ld a,00ah		;9621   ; las cabezas, segun hacia donde mire
	bit 2,(ix-001h)		;9623   ; de lado
	jr nz,cabeza_de_lado		;9627   ; si
	ld a,022h		;9629   ; de frente o de espaldas
	bit 1,(ix-001h)		;962b
	jr z,cabeza_siguiente		;962f   ; de espaldas
	jr cabeza_de_quien		;9631
cabeza_de_lado:
	bit 3,(ix-001h)		;9633
	jr z,cabeza_de_quien		;9637   ; hacia la izquierda
cabeza_siguiente:
	add a,00ch		;9639   ; doce mas alla
cabeza_de_quien:
	bit 0,(ix+001h)		;963b   ; J1 y J2 solo se distinguen en la cabeza
	jr z,cabeza_con_balon		;963f   ; J2
	inc a			;9641   ; la de J1 es la siguiente
cabeza_con_balon:
	bit 4,(ix+000h)		;9642   ; lleva el balon
	call nz,mira_al_rival		;9646   ; con el balon, si tiene al otro cerca lo mira
	ld (linea),hl		;9649   ; donde va
	call busca_el_dibujo		;964c   ; busca el dibujo
	jp pinta		;964f   ; lo pinta
pinta_el_cuerpo:
	ld l,(ix+002h)		;9652   ; sus pies
	ld h,(ix+003h)		;9655
	ld a,l			;9658   ; 28 lineas por encima de los pies
	sub 01ch		;9659
	ld l,a			;965b
	bit 4,(ix+000h)		;965c   ; lleva el balon
	ld a,(ix+007h)		;9660   ; el paso de la carrera
	jr z,cuerpo_de_lado		;9663   ; no
	add a,003h		;9665   ; con balon, tres dibujos mas alla
cuerpo_de_lado:
	bit 2,(ix-001h)		;9667   ; de lado
	jr nz,cuerpo_a_la_derecha		;966b   ; si
	add a,018h		;966d   ; de frente
	bit 1,(ix-001h)		;966f
	jr z,cuerpo_siguiente		;9673   ; de espaldas
	jr pinta_y_mira_si_bota		;9675
cuerpo_a_la_derecha:
	bit 3,(ix-001h)		;9677
	jr z,pinta_y_mira_si_bota		;967b   ; hacia la izquierda
cuerpo_siguiente:
	add a,00ch		;967d   ; doce mas alla
pinta_y_mira_si_bota:
	ld (linea),hl		;967f   ; donde va
	push ix		;9682
	push af			;9684
	call busca_el_dibujo		;9685   ; lo busca
	call pinta		;9688   ; lo pinta
	pop de			;968b
	pop ix		;968c
	ld hl,094a7h		;968e   ; los dibujos con el balon en el suelo
busca_bote:
	ld a,(hl)			;9691
	inc hl			;9692   ; 0: no bota
	and a			;9693   ; en este no
	ret z			;9694
	cp d			;9695
	jr nz,busca_bote		;9696
	ld a,(jugada)		;9698   ; acaba de botar
	set 6,a		;969b   ; apunta el bote
	ld (jugada),a		;969d
	ld (ix-006h),003h		;96a0   ; frena tres vueltas
	ld a,(sin_botes)		;96a4   ; el ruido
	and a			;96a7   ; callado
	ret nz			;96a8
	inc a			;96a9
	ld (velocidad_del_ruido),a		;96aa   ; a toda velocidad
	ld hl,00002h		;96ad
	ld (linea),hl		;96b0   ; el canal
	ld hl,07b76h		;96b3
	ld (dibujo),hl		;96b6   ; su ruido
	jp pon_ruido		;96b9   ; suena
mira_al_rival:		; Devuelve en A la cabeza
	bit 2,(ix+000h)		;96bc   ; botando parado, no
	ret nz			;96c0   ; bota parado
	ld c,a			;96c1
	ld a,(ix+003h)		;96c2   ; a que lado esta el otro
	sub (iy+003h)		;96c5   ; menos la del otro
	ld b,00ah		;96c8   ; de perfil hacia la izquierda
	ld e,000h		;96ca
	jr nc,mira_al_rival_x		;96cc
	ld b,016h		;96ce   ; o hacia la derecha
	inc e			;96d0
	neg		;96d1
mira_al_rival_x:
	cp 006h		;96d3   ; a mas de seis pasos
	jr nc,no_lo_mira		;96d5   ; no lo mira
	ld a,(ix+002h)		;96d7   ; y la Y
	sub (iy+002h)		;96da
	jr nc,mira_al_rival_y		;96dd
	neg		;96df
mira_al_rival_y:
	cp 00ah		;96e1   ; o a mas de diez lineas
	jr nc,no_lo_mira		;96e3
	bit 0,(ix+001h)		;96e5   ; J1
	jr z,mira_al_rival_gira		;96e9
	inc b			;96eb   ; la cabeza de J1
mira_al_rival_gira:
	ld a,b			;96ec
	cp c			;96ed   ; ya miraba hacia alli
	ret z			;96ee
	bit 2,(ix-001h)		;96ef
	jr z,mira_al_rival_de_frente		;96f3   ; de perfil no hay mas que hacer
	ret			;96f5
mira_al_rival_de_frente:
	bit 1,(ix-001h)		;96f6
	jr z,no_lo_mira		;96fa   ; de espaldas no mira
	bit 0,(ix+001h)		;96fc
	ret z			;9700   ; J2
	dec l			;9701   ; la cabeza de J1, un paso a la izquierda
	ret			;9702
no_lo_mira:
	ld a,c			;9703
	ret			;9704
pinta_en_el_aire:
	bit 2,(ix-001h)		;9705   ; el orden cambia para que la cabeza no tape los brazos
	jr nz,cuerpo_despues		;9709   ; de lado
	bit 1,(ix-001h)		;970b
	jr nz,cuerpo_despues		;970f   ; mirando abajo
	push ix		;9711
	call cuerpo_en_el_aire		;9713   ; el cuerpo
	pop ix		;9716
cabeza_en_el_aire:
	ld l,(ix+004h)		;9718   ; donde esta en el aire
	ld h,(ix+005h)		;971b
	ld a,l			;971e
	sub 025h		;971f   ; 37 lineas por encima
	ld l,a			;9721
	ld a,00ah		;9722   ; la de lado
	bit 2,(ix-001h)		;9724
	jr z,cabeza_en_el_aire_vertical		;9728   ; de frente o de espaldas
	bit 3,(ix-001h)		;972a
	jr z,cabeza_en_el_aire_de_quien		;972e   ; hacia la izquierda
	jr cabeza_en_el_aire_siguiente		;9730
cabeza_en_el_aire_vertical:
	add a,018h		;9732
	bit 1,(ix-001h)		;9734
	jr nz,cabeza_en_el_aire_de_quien		;9738   ; mirando abajo
cabeza_en_el_aire_siguiente:
	add a,00ch		;973a   ; doce mas alla
cabeza_en_el_aire_de_quien:
	bit 0,(ix+001h)		;973c
	jr z,L_9743		;9740   ; J2
	inc a			;9742
L_9743:
	ld (linea),hl		;9743   ; donde va
	call busca_el_dibujo		;9746   ; la busca
	jp pinta		;9749   ; la pinta
cuerpo_despues:
	push ix		;974c
	call cabeza_en_el_aire		;974e   ; primero, la cabeza
	pop ix		;9751
cuerpo_en_el_aire:
	ld l,(ix+004h)		;9753   ; donde esta en el aire
	ld h,(ix+005h)		;9756
	ld a,l			;9759
	sub 024h		;975a   ; 36 lineas por encima
	ld l,a			;975c
	bit 4,(ix+000h)		;975d   ; con el balon
	ld a,009h		;9761   ; con los brazos arriba
	jr z,cuerpo_en_el_aire_adonde		;9763   ; sin el
	dec a			;9765   ; con el balon en las manos
cuerpo_en_el_aire_adonde:
	bit 2,(ix-001h)		;9766
	jr z,cuerpo_en_el_aire_vertical		;976a   ; de frente o de espaldas
	bit 3,(ix-001h)		;976c
	jr z,pinta_cuerpo_en_el_aire		;9770   ; hacia la izquierda
	add a,00ch		;9772   ; doce mas alla
	inc h			;9774   ; mirando a la derecha va un paso mas alla
	jr pinta_cuerpo_en_el_aire		;9775
cuerpo_en_el_aire_vertical:
	add a,024h		;9777   ; 24 mas alla: de frente
	bit 1,(ix-001h)		;9779
	jr z,pinta_cuerpo_en_el_aire		;977d
	sub 00ch		;977f   ; quitando los doce de las espaldas
pinta_cuerpo_en_el_aire:
	ld (linea),hl		;9781   ; donde va
	call busca_el_dibujo		;9784   ; lo busca
	jp pinta		;9787   ; lo pinta

; ----------------------------------------------------------------------
; LA SUELTA DE FRENTE Y DE ESPALDAS: dos dibujos de cuerpo entero, el brazo con el balon y el brazo ya vacio.
; ----------------------------------------------------------------------
pinta_la_suelta:
	ld l,(ix+004h)		;978a   ; donde esta en el aire
	ld h,(ix+005h)		;978d
	ld a,l			;9790
	sub 024h		;9791
	ld l,a			;9793
	bit 0,(ix+001h)		;9794   ; J1 va dos pasos a la izquierda
	jr z,suelta_dibujo		;9798
	dec h			;979a
	dec h			;979b
suelta_dibujo:
	ld (linea),hl		;979c   ; donde va
	ld a,(ix+007h)		;979f   ; por cual va
	add a,036h		;97a2   ; los dibujos 0x36 a 0x3D
	bit 1,(ix-001h)		;97a4
	jr nz,suelta_de_quien		;97a8   ; mira abajo
	inc a			;97aa   ; los de espaldas
	inc a			;97ab
suelta_de_quien:
	bit 0,(ix+001h)		;97ac
	jr z,suelta_pinta		;97b0   ; J2
	add a,004h		;97b2   ; los de J1
suelta_pinta:
	call busca_el_dibujo		;97b4   ; lo busca
	push ix		;97b7
	call pinta		;97b9   ; lo pinta
	pop ix		;97bc
	ld a,(ix+007h)		;97be   ; por cual iba
	inc a			;97c1
	and 001h		;97c2   ; ya se ha visto el segundo
	ret z			;97c4
	ld (ix+007h),a		;97c5   ; el siguiente
	jp j_suelta_el_tiro		;97c8   ; en el primero sale el balon

; ----------------------------------------------------------------------
; EL MATE. Entra siempre: ni 0x8B32 lo mira ni hay azar. El balon cae cuando el jugador llega a la altura del aro.
; ----------------------------------------------------------------------
mate_de_espaldas:
	cp 022h		;97cb
	jp nc,pinta_en_el_aire		;97cd   ; aun no esta arriba
	call hunde_el_balon		;97d0   ; lo hunde
	jp pinta_en_el_aire		;97d3
hunde_el_balon:
	xor a			;97d6
	bit 0,(ix+001h)		;97d7
	jr z,hunde		;97db   ; J2
	set 7,a		;97dd   ; de J1
hunde:
	ld (jugada),a		;97df
	ld a,(pitado)		;97e2   ; si ya habian pitado algo
	and a			;97e5   ; habia algo
	ld a,000h		;97e6
	jr nz,hunde_valor		;97e8   ; no vale
	inc (ix+00ch)		;97ea   ; una canasta de dos intentada
	ld a,002h		;97ed   ; y vale dos
hunde_valor:
	ld (valor_del_tiro),a		;97ef
	jp j_canasta		;97f2   ; canasta
pinta_el_mate:
	ld a,(ix+004h)		;97f5   ; donde esta en el aire
	ld h,(ix+005h)		;97f8
	dec h			;97fb
	sub 024h		;97fc   ; 36 lineas por encima y un paso a la izquierda
	ld l,a			;97fe
	ld (linea),hl		;97ff   ; donde va
	ld c,002h		;9802   ; los de espaldas al aro
	bit 6,(ix+000h)		;9804   ; segun de donde venga
	jr nz,mate_que_paso		;9808   ; de espaldas
	dec c			;980a
mate_que_paso:
	bit 1,(ix+000h)		;980b   ; ya baja
	jr nz,mate_dibujo		;980f   ; ya cuelga
	dec c			;9811   ; el primer dibujo
	ld a,(jugada)		;9812   ; el balon ya cae por la red
	bit 2,a		;9815   ; cae por la red
	ld a,l			;9817
	jr nz,mate_se_descuelga		;9818
	bit 6,(ix+000h)		;981a
	jr z,mate_de_cara		;981e   ; de cara
	jr mate_de_espaldas		;9820
mate_de_cara:
	cp 022h		;9822   ; subiendo
	jp nc,pinta_en_el_aire		;9824   ; todavia es un salto normal
	jr mate_al_aro		;9827
mate_se_descuelga:
	set 1,(ix+000h)		;9829   ; a bajar
	set 3,(ix+001h)		;982d   ; y nada de volver a coger el balon
	res 4,(ix+000h)		;9831   ; ni lo tiene
	res 3,(ix+000h)		;9835   ; ni son dobles
	ld hl,0084ch		;9839   ; el balon, en X = 8
	bit 0,(ix+001h)		;983c
	jr z,mate_deja_el_balon		;9840   ; J2
	ld h,074h		;9842   ; o en X = 116
mate_deja_el_balon:
	ld (balon_suelo),hl		;9844   ; su sombra
	ld l,021h		;9847   ; a la altura del aro
	ld (balon_y),hl		;9849   ; el balon
	inc c			;984c   ; el dibujo del brazo abajo
	push bc			;984d
	ld hl,(linea)		;984e   ; se guarda para el dibujo
	push hl			;9851
	xor a			;9852
	ld (velocidad_del_ruido),a		;9853   ; el ruido de la red
	ld hl,00002h		;9856
	ld (linea),hl		;9859   ; el canal
	ld hl,07b51h		;985c
	ld (dibujo),hl		;985f   ; su ruido
	call pon_ruido		;9862   ; suena
	pop hl			;9865
	ld (linea),hl		;9866   ; lo recupera
	pop bc			;9869
	jr mate_dibujo		;986a
mate_al_aro:
	set 3,(ix+001h)		;986c   ; en este salto ya no lo coge
	cp 01dh		;9870   ; a 29 lineas entra
	call c,hunde_el_balon		;9872   ; lo hunde
mate_dibujo:
	ld a,030h		;9875   ; los dibujos 0x30 a 0x35
	add a,c			;9877   ; el que toque
	ld c,001h		;9878
	bit 2,(ix-001h)		;987a   ; de lado
	jr nz,mate_de_lado		;987e   ; de lado
	ld hl,0d099h		;9880   ; mirando arriba o abajo hay cuatro mas para cada uno
	bit 0,(ix+001h)		;9883
	jr z,mate_de_j2_vertical		;9887   ; J2
	bit 1,(ix-001h)		;9889
	jr nz,mate_de_j1_vertical		;988d   ; mirando abajo
	add a,002h		;988f
	inc (hl)			;9891   ; un paso a la derecha
mate_de_j1_vertical:
	dec c			;9892
	add a,008h		;9893
	jr mate_de_lado		;9895
mate_de_j2_vertical:
	inc (hl)			;9897   ; un paso a la derecha
	add a,006h		;9898   ; ocho... los suyos van despues
	bit 1,(ix-001h)		;989a
	jr nz,mate_de_lado		;989e   ; mirando abajo
	add a,002h		;98a0
	jr mate_pinta		;98a2
mate_de_lado:
	bit 0,(ix+001h)		;98a4
	jr z,mate_pinta		;98a8   ; J2
	add a,002h		;98aa   ; J1, dos mas alla
	add a,c			;98ac
mate_pinta:
	call busca_el_dibujo		;98ad   ; lo busca
	jp pinta		;98b0   ; lo pinta

; ----------------------------------------------------------------------
; LA PERSONAL. IX empuja a IY y lo mueve dos lineas o un paso.
; ----------------------------------------------------------------------
empuja:
	ld e,(iy+002h)		;98b3   ; donde esta el otro
	ld d,(iy+003h)		;98b6
	ld bc,00000h		;98b9   ; sin moverlo de momento
	ld a,(ix-001h)		;98bc   ; hacia donde mira
	bit 0,a		;98bf
	jr z,empuja_de_lado		;98c1   ; no es arriba ni abajo
	ld c,0feh		;98c3   ; hacia arriba
	bit 1,a		;98c5
	jr z,empuja_de_lado		;98c7   ; arriba
	ld c,002h		;98c9   ; hacia abajo
empuja_de_lado:
	bit 2,a		;98cb
	jr z,desplaza		;98cd   ; no es de lado
	ld b,0ffh		;98cf   ; hacia la izquierda
	bit 3,a		;98d1
	jr z,desplaza		;98d3   ; izquierda
	ld b,001h		;98d5   ; o hacia la derecha
	jr desplaza		;98d7
choca_en_el_mate:		; Machacando: si se lleva al otro por delante, lo empuja
	ld l,(ix+002h)		;98d9   ; donde esta
	ld h,(ix+003h)		;98dc
	ld e,(iy+002h)		;98df   ; y donde el otro
	ld d,(iy+003h)		;98e2
	ld a,h			;98e5   ; distancia en X
	sub d			;98e6
	jr nc,choca_x		;98e7
	neg		;98e9
choca_x:
	cp 006h		;98eb   ; a mas de seis pasos
	ret nc			;98ed   ; lejos
	ld a,l			;98ee   ; distancia en Y
	sub e			;98ef
	jr nc,choca_y		;98f0
	neg		;98f2
choca_y:
	cp 003h		;98f4   ; o a tres lineas
	ret nc			;98f6   ; lejos
desplaza:		; Mueve a IY y pita personal de IX
	ld a,e			;98f7
	add a,c			;98f8
	ld (iy+002h),a		;98f9   ; la Y nueva
	ld a,d			;98fc
	add a,b			;98fd
	ld (iy+003h),a		;98fe   ; la X nueva
	ld (iy+005h),a		;9901   ; y en el aire
	ld e,002h		;9904   ; 2: PERSONAL
	bit 0,(iy+000h)		;9906
	jr nz,pita		;990a   ; el otro esta en el aire
	ld a,(iy-002h)		;990c
	and 01fh		;990f   ; o quieto
	jr nz,pita		;9911   ; se mueve solo
	ld a,(iy-001h)		;9913
	ld (iy-002h),a		;9916   ; si no, sigue corriendo hacia donde mira

; ----------------------------------------------------------------------
; PITA. E dice que: 1 dobles, 2 personal, 3 fuera, 4 canasta (0x44), 5 campo atras; IX, quien.
; ----------------------------------------------------------------------
pita:
	ld a,(pitado)		;9919
	and a			;991c   ; ya habian pitado otra cosa
	ret nz			;991d   ; si: esta no cuenta
	bit 0,(ix+001h)		;991e
	jr z,pita_apunta		;9922   ; J2
	set 7,e		;9924   ; bit 7: J1
pita_apunta:
	ld a,e			;9926
	ld (pitado),a		;9927   ; pitado
	ld a,014h		;992a   ; el aviso dura 20 vueltas
	ld (cuenta_aviso),a		;992c   ; y se cuentan
	ld a,e			;992f
	res 7,a		;9930
	cp 002h		;9932   ; no es personal
	ret nz			;9934   ; las demas, listas
	ld a,(ix+00bh)		;9935   ; las que lleva
	cp 005h		;9938   ; cinco como mucho
	ret z			;993a   ; ya las tenia
	inc (ix+00bh)		;993b   ; una mas
	push ix		;993e
	push iy		;9940
	call escribe_personales		;9942   ; y al marcador
	pop iy		;9945
	pop ix		;9947
	ret			;9949

; ----------------------------------------------------------------------
; GIRARSE EN EL AIRE. Un cuarto de vuelta por paso: de izquierda a derecha se pasa por arriba o por abajo.
; ----------------------------------------------------------------------
gira_en_el_aire:
	bit 3,(ix+001h)		;994a
	ret nz			;994e   ; ya no puede cambiar
	bit 1,(ix+001h)		;994f   ; si se esta girando para tirar, no manda el jugador
	ret nz			;9953   ; no
	bit 2,(ix+001h)		;9954
	ret nz			;9958   ; no
	ld a,(ix-002h)		;9959   ; la direccion que se aprieta
	and 00fh		;995c
	ret z			;995e   ; ninguna
	ld c,(ix-001h)		;995f   ; hacia donde mira
	bit 2,a		;9962   ; hacia arriba o abajo
	jr z,gira_en_vertical		;9964   ; no: de lado
	bit 0,c		;9966   ; ya mira de lado
	jr z,gira_desde_un_lado		;9968   ; pide la derecha
	bit 3,a		;996a
	jr z,cara_a_la_izquierda		;996c   ; hacia la izquierda
	jr cara_a_la_derecha		;996e   ; hacia la derecha
gira_desde_un_lado:
	bit 3,a		;9970
	jr nz,gira_hacia_la_derecha		;9972   ; pide la derecha
	bit 3,c		;9974
	ret z			;9976   ; ya miraba a la izquierda
cara_abajo:
	ld (ix-001h),003h		;9977   ; 3
	res 6,(ix+000h)		;997b
	ret			;997f
gira_hacia_la_derecha:
	bit 3,c		;9980
	ret nz			;9982   ; ya miraba a la derecha
cara_arriba:
	ld (ix-001h),001h		;9983   ; 1
	res 6,(ix+000h)		;9987
	ret			;998b
gira_en_vertical:
	bit 2,c		;998c
	jr z,gira_desde_vertical		;998e   ; ya miraba de lado
	bit 1,a		;9990   ; pide arriba
	jr z,cara_arriba		;9992   ; arriba
	jr cara_abajo		;9994   ; abajo
gira_desde_vertical:
	bit 1,a		;9996
	jr nz,gira_hacia_abajo		;9998   ; abajo
	bit 1,c		;999a   ; mira abajo
	ret z			;999c   ; ya miraba arriba
cara_a_la_derecha:
	ld (ix-001h),00ch		;999d   ; 0x0C
	bit 0,(ix+001h)		;99a1
	ret z			;99a5   ; J2
	res 6,(ix+000h)		;99a6   ; mirando a su canasta ya no es de espaldas
	ret			;99aa
gira_hacia_abajo:
	bit 1,c		;99ab
	ret nz			;99ad
cara_a_la_izquierda:
	ld (ix-001h),004h		;99ae   ; 4
	bit 0,(ix+001h)		;99b2
	ret nz			;99b6   ; J1
	res 6,(ix+000h)		;99b7
	ret			;99bb

; ----------------------------------------------------------------------
; CUANTO VALE. Un tiro libre, 1. De campo, 3; o 2 si la Y esta entre 72 y 101 y la X, para J1, es de 88 en adelante, o de 82 a 87
; dentro del arco (Y de 76 a 93; o, por encima, X de 86). Para J2 es casi lo mismo en espejo: X menor de 30, de 30 a 35 en el arco y, por
; encima de el, hasta 33 (a J1 se le piden dos pasos mas).
; ----------------------------------------------------------------------
cuanto_vale:
	ld a,(tiros_libres)		;99bc   ; quedan tiros libres
	ld c,001h		;99bf   ; un tiro libre vale 1
	and a			;99c1
	jr nz,vale_eso		;99c2
	ld c,003h		;99c4   ; de momento, tres
	ld a,(ix+002h)		;99c6   ; su Y
	cp 048h		;99c9   ; por encima de la linea
	jr c,vale_eso		;99cb   ; tres
	cp 066h		;99cd   ; o por debajo
	jr nc,vale_eso		;99cf   ; tres
	ld a,(ix+003h)		;99d1   ; la distancia a su canasta
	bit 0,(ix+001h)		;99d4
	jr z,cuanto_vale_j2		;99d8   ; J2
	cp 052h		;99da   ; J1: lejos
	jr c,vale_eso		;99dc   ; lejos: tres
	cp 058h		;99de   ; cerca: dos
	jr nc,vale_dos		;99e0   ; seguro: dos
	ld a,(ix+002h)		;99e2   ; en la curva depende de la Y
	cp 04ch		;99e5   ; bajo la curva
	jr nc,curva_de_j1		;99e7
	ld a,(ix+003h)		;99e9   ; por encima de la curva
	cp 056h		;99ec
	jr c,vale_eso		;99ee   ; tres
vale_dos:
	res 0,c		;99f0
vale_eso:
	ld a,c			;99f2
	ld (valor_del_tiro),a		;99f3   ; apuntado
	ret			;99f6
curva_de_j1:
	cp 05eh		;99f7
	jr c,vale_dos		;99f9   ; dentro
	jr vale_eso		;99fb   ; fuera: tres
cuanto_vale_j2:
	cp 024h		;99fd   ; J2: lejos
	jr nc,vale_eso		;99ff   ; tres
	cp 01eh		;9a01   ; cerca
	jr c,vale_dos		;9a03   ; dos
	ld a,(ix+002h)		;9a05   ; en la curva
	cp 04ch		;9a08
	jr nc,curva_de_j2		;9a0a
	ld a,(ix+003h)		;9a0c   ; por encima
	cp 022h		;9a0f
	jr c,vale_dos		;9a11   ; dos
	jr vale_eso		;9a13   ; tres
curva_de_j2:
	cp 05eh		;9a15
	jr c,vale_dos		;9a17   ; dos
	jr vale_eso		;9a19   ; tres

; ----------------------------------------------------------------------
; EL VUELO DEL TIRO. En el suelo, la sombra va en linea recta (Bresenham) hasta el aro; el balon sube segun la tabla de 0x9B69 la
; primera mitad y la lee al reves en la segunda, y ademas se ajusta para acabar justo a la altura del aro.
; ----------------------------------------------------------------------
vuela_el_tiro:
	ld ix,093f5h		;9a1b
	bit 0,(ix+000h)		;9a1f   ; ya esta en marcha
	jr nz,tiro_en_marcha		;9a23
	ld (ix+000h),001h		;9a25   ; empieza
	ld a,001h		;9a29   ; el primer paso
	ld (techo_del_bote),a		;9a2b
	ld hl,09b69h		;9a2e   ; la tabla de subida
	ld (altura_del_vuelo),hl		;9a31   ; desde el principio
	ld l,(ix-002h)		;9a34   ; la Y de la sombra
	ld h,(ix-001h)		;9a37   ; y la X
	ld a,(balon_y)		;9a3a   ; desde que altura sale
	ld (ix+001h),a		;9a3d   ; se guarda
	sub 01eh		;9a40   ; lo que le falta hasta la linea 30, la del aro
	jr nc,tiro_altura		;9a42
	neg		;9a44
	set 7,(ix+000h)		;9a46   ; sale de mas arriba
tiro_altura:
	ld (ix+002h),a		;9a4a
	ld de,00554h		;9a4d   ; el aro: Y = 84, X = 5 x 2
	bit 7,(ix-00ah)		;9a50   ; de quien es
	jr z,tiro_distancia_x		;9a54   ; J2
	ld d,039h		;9a56   ; el de la derecha, X = 57 x 2
tiro_distancia_x:
	ld a,d			;9a58   ; la X, entre dos
	srl h		;9a59   ; la X va de dos en dos
	sub h			;9a5b   ; lo que hay hasta el aro
	ld d,002h		;9a5c   ; hacia la derecha
	jr nc,tiro_distancia_y		;9a5e
	neg		;9a60   ; en positivo
	ld d,0feh		;9a62   ; o hacia la izquierda
tiro_distancia_y:
	ld b,a			;9a64   ; en B
	ld a,e			;9a65
	sub l			;9a66   ; menos la Y de la sombra
	ld e,002h		;9a67   ; hacia abajo
	jr nc,tiro_el_mas_largo		;9a69
	neg		;9a6b   ; en positivo
	ld e,0feh		;9a6d   ; o hacia arriba
tiro_el_mas_largo:
	ld c,a			;9a6f   ; y la Y tambien
	srl c		;9a70   ; entre dos
	ld a,b			;9a72
	cp c			;9a73   ; los pasos son los de la distancia mayor
	jr nc,tiro_pasos		;9a74
	ld a,c			;9a76
tiro_pasos:
	ld (pasos_del_vuelo),a		;9a77   ; los pasos
	srl a		;9a7a   ; la mitad, subiendo
	ld (media_subida),a		;9a7c   ; se guarda
	call recta		;9a7f   ; prepara la recta y da el primer paso
	jr tiro_sube		;9a82   ; y a sumar la altura
tiro_en_marcha:
	bit 2,(ix+000h)		;9a84   ; aun no ha llegado
	jr z,tiro_un_paso		;9a88   ; en vuelo
	ld a,(jugada)		;9a8a   ; sobre el aro: cae hacia dentro
	bit 7,a		;9a8d   ; de quien
	ld a,001h		;9a8f   ; uno a la derecha
	jr nz,tiro_cae		;9a91
	neg		;9a93   ; o a la izquierda
tiro_cae:
	ld c,(ix-001h)		;9a95
	add a,c			;9a98
	ld (ix-001h),a		;9a99   ; la sombra
	ld (ix-003h),a		;9a9c   ; y el balon
	ld a,(ix-004h)		;9a9f   ; cuatro lineas
	add a,004h		;9aa2
	ld (ix-004h),a		;9aa4
	set 1,(ix+000h)		;9aa7   ; y se decide si entra
	ret			;9aab
tiro_un_paso:
	call recta_sigue		;9aac   ; el siguiente punto de la recta
tiro_sube:
	ld hl,(altura_del_vuelo)		;9aaf   ; lo que sube en este paso
	ld c,(hl)			;9ab2   ; lo que toca
	ld a,(media_subida)		;9ab3   ; los que quedan de subir
	and a			;9ab6   ; ya se han acabado los de subir
	jr z,tiro_baja		;9ab7
	dec a			;9ab9
	ld (media_subida),a		;9aba   ; uno menos
	inc hl			;9abd   ; el siguiente
	jr tiro_ajusta		;9abe
tiro_baja:
	dec hl			;9ac0   ; bajando, la tabla al reves
tiro_ajusta:
	ld (altura_del_vuelo),hl		;9ac1   ; por donde va
	ld h,(ix-001h)		;9ac4
	ld (ix-003h),h		;9ac7   ; la X del balon, la de la sombra
	push bc			;9aca
	ld c,(ix-005h)		;9acb   ; los pasos que lleva
	inc (ix-005h)		;9ace   ; uno mas
	ld l,(ix+002h)		;9ad1   ; lo que sale mas bajo que el aro
	ld h,000h		;9ad4
	ld b,h			;9ad6
	call multiplica_16		;9ad7   ; por los pasos
	ld b,000h		;9ada
	ld c,(ix-006h)		;9adc   ; los pasos de todo el vuelo
	call divide_16		;9adf   ; y entre los que son: el ajuste
	bit 7,(ix+000h)		;9ae2   ; el signo
	jr z,tiro_pon_altura		;9ae6
	ld a,l			;9ae8   ; en contra si salio de mas arriba
	neg		;9ae9
	ld l,a			;9aeb
tiro_pon_altura:
	ld a,(ix+001h)		;9aec   ; la altura de salida
	sub l			;9aef   ; menos la recta
	pop bc			;9af0
	sub c			;9af1   ; y menos lo de la tabla
	ld (ix-004h),a		;9af2   ; donde se ve
	ret			;9af5
recta:		; Bresenham: B, C los dos lados; el mayor manda
	ld a,c			;9af6   ; cual es mayor
	cp b			;9af7
	jr nc,recta_tumbada		;9af8
	ld l,c			;9afa
	push de			;9afb
	xor a			;9afc
	ld e,a			;9afd
	jr recta_empieza		;9afe
recta_tumbada:
	or c			;9b00
	jr z,recta_acaba		;9b01   ; ni un paso: ya esta encima
	ld l,b			;9b03
	ld b,c			;9b04
	push de			;9b05
	ld d,000h		;9b06
recta_empieza:
	ld h,b			;9b08   ; empieza por la mitad
	ld a,b			;9b09
	rra			;9b0a
recta_paso:
	add a,l			;9b0b   ; suma el menor
	jr c,recta_diagonal		;9b0c
	cp h			;9b0e   ; llega al mayor
	jr c,recta_recto		;9b0f
recta_diagonal:
	sub h			;9b11   ; da la vuelta
	ld c,a			;9b12
	exx			;9b13   ; paso en los dos
	pop bc			;9b14
	push bc			;9b15
	jr recta_mueve		;9b16
recta_recto:
	ld c,a			;9b18
	push de			;9b19   ; solo en el mayor
	exx			;9b1a
	pop bc			;9b1b
recta_mueve:
	ld a,b			;9b1c   ; la X
	add a,(ix-001h)		;9b1d   ; mueve la X de la sombra
	ld (ix-001h),a		;9b20
	ld b,a			;9b23
	ld a,c			;9b24   ; la Y
	add a,(ix-002h)		;9b25   ; y la Y
	ld (ix-002h),a		;9b28
	exx			;9b2b
	dec b			;9b2c   ; queda un paso menos
	ld (ix+003h),l		;9b2d   ; y se guarda todo para el siguiente
	ld (ix+004h),h		;9b30   ; el mayor
	ld (ix+005h),c		;9b33   ; la cuenta
	ld (ix+006h),b		;9b36   ; los pasos que quedan
	ld (ix+007h),e		;9b39
	ld (ix+008h),d		;9b3c
	pop hl			;9b3f
	ld (ix+009h),l		;9b40   ; y hacia donde va
	ld (ix+00ah),h		;9b43
	ret nz			;9b46   ; aun no ha llegado
recta_acaba:
	set 2,(ix+000h)		;9b47   ; llego
	ret			;9b4b
recta_sigue:		; Recupera la recta donde se quedo
	ld e,(ix+009h)		;9b4c   ; los dos sentidos
	ld d,(ix+00ah)		;9b4f
	push de			;9b52
	ld l,(ix+003h)		;9b53   ; los dos lados
	ld h,(ix+004h)		;9b56
	ld c,(ix+005h)		;9b59   ; la cuenta y los pasos
	ld b,(ix+006h)		;9b5c
	ld e,(ix+007h)		;9b5f   ; el paso recto
	ld d,(ix+008h)		;9b62
	ld a,c			;9b65   ; y un paso mas
	jp recta_paso		;9b66

; ----------------------------------------------------------------------
; DATOS subida_del_tiro: Cuantas lineas sube en cada paso (se lee restando
;   desde el punto de salida)
;   0x9b69..0x9b89  (32 bytes)
DATA_subida_del_tiro:
	defb 002h,003h,003h,004h,004h,005h,005h,006h,006h,007h,007h,008h,008h,009h,009h,00ah	; 9b69  ................
	defb 00ah,00ah,00bh,00bh,00bh,00ch,00ch,00ch,00ch,00ch,00dh,00dh,00dh,00dh,00dh,00dh	; 9b79  ................

; ----------------------------------------------------------------------
; DATOS rebote_0: Los cuatro bailes del aro: por vuelta, cuanto se mueve en Y,
;   en X y en altura; 0xFF, fin
;   0x9b89..0x9b9f  (22 bytes)
DATA_rebote_0:
	defb 000h,002h,0fch	; 9b89
	defb 0feh,001h,000h	; 9b8c
	defb 000h,001h,002h	; 9b8f
	defb 000h,001h,002h	; 9b92
	defb 000h,000h,006h	; 9b95
	defb 000h,000h,006h	; 9b98
	defb 000h,000h,006h	; 9b9b
	defb 0ffh	; 9b9e

; ----------------------------------------------------------------------
; DATOS rebote_1
;   0x9b9f..0x9bbb  (28 bytes)
DATA_rebote_1:
	defb 000h,002h,0fch	; 9b9f
	defb 0feh,002h,0feh	; 9ba2
	defb 0feh,002h,000h	; 9ba5
	defb 000h,002h,004h	; 9ba8
	defb 000h,002h,004h	; 9bab
	defb 000h,001h,004h	; 9bae
	defb 000h,001h,006h	; 9bb1
	defb 000h,001h,006h	; 9bb4
	defb 000h,000h,006h	; 9bb7
	defb 0ffh	; 9bba

; ----------------------------------------------------------------------
; DATOS rebote_2
;   0x9bbb..0x9bd7  (28 bytes)
DATA_rebote_2:
	defb 000h,002h,0fch	; 9bbb
	defb 0feh,002h,0feh	; 9bbe
	defb 0feh,002h,000h	; 9bc1
	defb 0feh,002h,002h	; 9bc4
	defb 0feh,002h,004h	; 9bc7
	defb 000h,002h,004h	; 9bca
	defb 000h,002h,006h	; 9bcd
	defb 000h,001h,006h	; 9bd0
	defb 000h,001h,006h	; 9bd3
	defb 0ffh	; 9bd6

; ----------------------------------------------------------------------
; DATOS rebote_3
;   0x9bd7..0x9bf6  (31 bytes)
DATA_rebote_3:
	defb 000h,002h,0fch	; 9bd7
	defb 0feh,002h,0fch	; 9bda
	defb 0feh,002h,0fch	; 9bdd
	defb 000h,002h,000h	; 9be0
	defb 0feh,002h,004h	; 9be3
	defb 0feh,002h,004h	; 9be6
	defb 000h,001h,004h	; 9be9
	defb 000h,001h,004h	; 9bec
	defb 000h,001h,006h	; 9bef
	defb 000h,001h,006h	; 9bf2
	defb 0ffh	; 9bf5

; ======================================================================
; CODIGO 0x9bf6..0xa06f  (1145 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; EL ARO. Un tiro fallado sigue uno de cuatro recorridos al azar, hacia arriba, hacia abajo o recto.
; ----------------------------------------------------------------------
rebota:
	ld ix,093f5h		;9bf6   ; la ficha del vuelo
	bit 0,(ix+000h)		;9bfa   ; ya esta en marcha
	jp nz,rebote_paso		;9bfe
	ld (ix+000h),041h		;9c01   ; empezado, y sin moverse en Y
	call azar		;9c05   ; un numero para el lado
	push af			;9c08   ; se guarda
	call azar		;9c09   ; y otro para el recorrido
	and 003h		;9c0c   ; uno de cuatro
	ld hl,09b89h		;9c0e   ; el primero
	jr z,rebote_elegido		;9c11
	ld hl,09b9fh		;9c13   ; el segundo
	dec a			;9c16
	jr z,rebote_elegido		;9c17
	ld hl,09bbbh		;9c19   ; el tercero
	dec a			;9c1c
	jr z,rebote_elegido		;9c1d
	ld hl,09bd7h		;9c1f   ; el cuarto
rebote_elegido:
	ld (altura_del_vuelo),hl		;9c22   ; por ahi empieza
	pop af			;9c25   ; una de cada cuatro veces
	and 003h		;9c26
	jr z,rebote_paso		;9c28   ; rebota recto
	res 6,(ix+000h)		;9c2a   ; las demas, tambien en Y
	bit 0,a		;9c2e   ; y la mitad de ellas
	jr z,rebote_paso		;9c30
	set 7,(ix+000h)		;9c32   ; al reves
rebote_paso:
	ld hl,(altura_del_vuelo)		;9c36   ; por donde va
	ld a,(tiros_libres)		;9c39   ; en los tiros libres se mueve siempre
	and a			;9c3c
	jr nz,rebote_y		;9c3d   ; si
	bit 6,(ix+000h)		;9c3f
	jr nz,rebote_x		;9c43   ; recto
rebote_y:
	ld a,(hl)			;9c45   ; la Y
	bit 7,(ix+000h)		;9c46
	jr z,rebote_mueve_y		;9c4a   ; tal cual
	neg		;9c4c
rebote_mueve_y:
	add a,(ix-002h)		;9c4e
	ld (ix-002h),a		;9c51   ; la sombra
rebote_x:
	inc hl			;9c54
	ld a,(jugada)		;9c55   ; en que aro
	bit 7,a		;9c58
	ld a,(hl)			;9c5a   ; la X
	jr z,rebote_mueve_x		;9c5b
	neg		;9c5d
rebote_mueve_x:
	add a,(ix-001h)		;9c5f
	ld (ix-001h),a		;9c62   ; la sombra
	ld (ix-003h),a		;9c65   ; y el balon
	inc hl			;9c68
	ld a,(hl)			;9c69
	add a,(ix-004h)		;9c6a   ; la altura
	ld (ix-004h),a		;9c6d   ; donde se ve
	inc hl			;9c70
	ld (altura_del_vuelo),hl		;9c71   ; el paso siguiente
	ld a,(hl)			;9c74   ; el siguiente
	inc a			;9c75
	ret nz			;9c76   ; queda mas
	set 1,(ix+000h)		;9c77   ; se acabo: a caer
	ret			;9c7b
sin_mando:
	res 5,(ix+001h)		;9c7c   ; ni pegado a nadie
	jp descansa		;9c80   ; quieto, recupera fuerzas

; ----------------------------------------------------------------------
; MUEVE A UN JUGADOR (IX). La direccion lo hace correr y el boton salta o coge.
; Con el balon, correr no lo gira (asi se protege de espaldas); se gira apretando a la vez el boton y una direccion.
; ----------------------------------------------------------------------
mueve_jugador:
	res 0,(ix-007h)		;9c83   ; de momento no choca
	bit 0,(ix+000h)		;9c87   ; en el aire
	jp nz,j_en_el_aire		;9c8b   ; sigue el salto
	ld a,(ix-002h)		;9c8e   ; lo que pide
	and 01fh		;9c91   ; sin el bit de ya atendido
	jr z,sin_mando		;9c93   ; nada
	ld b,(ix-001h)		;9c95   ; (no lo usa)
	cp 010h		;9c98   ; el boton solo
	jp z,j_boton		;9c9a   ; el boton
	bit 4,(ix+000h)		;9c9d   ; no lleva el balon
	jr z,mueve_sin_balon		;9ca1   ; sin el balon
	bit 4,a		;9ca3   ; con el balon y sin el boton
	jr z,corre		;9ca5   ; corre sin girarse
	res 4,a		;9ca7   ; con el boton, se gira hacia alli
	cp (ix-001h)		;9ca9   ; pero si ya miraba hacia alli, salta
	jp z,j_boton		;9cac   ; el boton
	jr se_gira		;9caf
mueve_sin_balon:
	bit 4,a		;9cb1   ; sin balon, el boton con direccion tambien salta
	jp nz,j_boton		;9cb3   ; el boton
se_gira:
	ld (ix-001h),a		;9cb6   ; mira hacia donde va
corre:
	ld c,a			;9cb9
	ld l,(ix+002h)		;9cba   ; donde esta
	ld h,(ix+003h)		;9cbd
	ld e,(iy+002h)		;9cc0   ; y el otro
	ld d,(iy+003h)		;9cc3
	res 5,(ix+001h)		;9cc6   ; ni pegado al otro
	bit 0,c		;9cca
	jr z,mira_los_lados		;9ccc   ; arriba o abajo
	ld a,l			;9cce
	bit 1,c		;9ccf   ; hacia abajo
	jr nz,baja_por_la_pista		;9cd1   ; hacia arriba: hasta la linea 65
	cp 041h		;9cd3
	jr c,mira_los_lados		;9cd5   ; no pasa de ahi
	ld a,d			;9cd7   ; el otro, delante
	sub h			;9cd8
	jr nc,sube_mira_al_otro		;9cd9
	neg		;9cdb
sube_mira_al_otro:
	cp 006h		;9cdd
	jr nc,sube_una		;9cdf   ; no estorba
	ld a,l			;9ce1   ; si estan pegados
	inc a			;9ce2
	cp e			;9ce3
	jr c,sube_una		;9ce4   ; el otro esta detras
	sub 006h		;9ce6
	cp e			;9ce8
	set 5,(ix+001h)		;9ce9   ; no se mueve
	jr c,mira_los_lados		;9ced   ; quieto
	res 5,(ix+001h)		;9cef
sube_una:
	dec l			;9cf3   ; una linea
	call da_otro_paso		;9cf4   ; y otra, si no lo frenan el cansancio o el bote
	jr nz,mira_los_lados		;9cf7   ; una sola
	dec l			;9cf9
	jr mira_los_lados		;9cfa
baja_por_la_pista:
	cp 06eh		;9cfc   ; hacia abajo, hasta la 110
	jr nc,mira_los_lados		;9cfe   ; no pasa de ahi
	ld a,d			;9d00   ; la distancia en X
	sub h			;9d01
	jr nc,baja_mira_al_otro		;9d02
	neg		;9d04
baja_mira_al_otro:
	cp 006h		;9d06
	jr nc,baja_una		;9d08   ; no estorba
	ld a,e			;9d0a
	inc a			;9d0b
	cp l			;9d0c
	jr c,baja_una		;9d0d   ; el otro esta detras
	sub 006h		;9d0f
	cp l			;9d11
	set 5,(ix+001h)		;9d12
	jr c,mira_los_lados		;9d16   ; quieto
	res 5,(ix+001h)		;9d18
baja_una:
	inc l			;9d1c
	call da_otro_paso		;9d1d
	jr nz,mira_los_lados		;9d20   ; una sola
	inc l			;9d22
mira_los_lados:
	ld a,070h		;9d23   ; el lado izquierdo es inclinado
	ld c,a			;9d25   ; se guarda
	sub l			;9d26   ; las lineas que faltan hasta abajo
	srl a		;9d27   ; un paso cada cuatro lineas
	srl a		;9d29
	inc a			;9d2b   ; uno mas
	ld b,a			;9d2c   ; hasta donde llega a esta altura
	cp h			;9d2d
	jr c,mira_el_derecho		;9d2e   ; se ha salido
	ld a,h			;9d30   ; la siguiente
	inc a			;9d31
	cp b			;9d32   ; aun cabe
	jr nc,corre_de_lado		;9d33   ; bien
	ld (ix-002h),00ch		;9d35   ; en el borde solo puede ir a la derecha
	jr corre_de_lado		;9d39
mira_el_derecho:
	neg		;9d3b
	add a,073h		;9d3d   ; 115 menos eso
	ld c,a			;9d3f   ; el tope de la derecha
	cp h			;9d40   ; cabe
	jr nc,corre_de_lado		;9d41
	ld a,h			;9d43   ; dos pasos menos
	dec a			;9d44
	dec a			;9d45
	cp c			;9d46
	jr c,corre_de_lado		;9d47   ; bien
	jr z,corre_de_lado		;9d49   ; justo
	ld (ix-002h),004h		;9d4b   ; en el borde solo puede ir a la izquierda
corre_de_lado:
	bit 2,(ix-002h)		;9d4f
	jr z,ya_se_ha_movido		;9d53   ; no se mueve de lado
	bit 3,(ix-002h)		;9d55
	jr nz,a_la_derecha		;9d59   ; hacia la derecha
	set 0,(ix-007h)		;9d5b   ; el borde lo para
	ld a,b			;9d5f   ; el tope de la izquierda
	cp h			;9d60
	jr nc,ya_se_ha_movido		;9d61   ; no puede
	res 0,(ix-007h)		;9d63   ; si puede
	ld a,l			;9d67   ; la distancia en Y
	sub e			;9d68
	jr nc,izquierda_mira_al_otro		;9d69
	neg		;9d6b
izquierda_mira_al_otro:
	cp 003h		;9d6d
	jr nc,izquierda_una		;9d6f   ; no estorba
	ld a,h			;9d71
	cp d			;9d72
	jr c,izquierda_una		;9d73   ; el otro esta al otro lado
	sub 008h		;9d75
	cp d			;9d77
	set 5,(ix+001h)		;9d78   ; pegado a el
	jr c,ya_se_ha_movido		;9d7c   ; quieto
	res 5,(ix+001h)		;9d7e
izquierda_una:
	dec h			;9d82   ; un paso, que son dos pixeles
	call da_otro_paso		;9d83
	jr nz,ya_se_ha_movido		;9d86   ; uno solo
	dec h			;9d88
	jr ya_se_ha_movido		;9d89
a_la_derecha:
	set 0,(ix-007h)		;9d8b
	ld a,c			;9d8f   ; el tope de la derecha
	cp h			;9d90
	jr c,ya_se_ha_movido		;9d91   ; no puede
	res 0,(ix-007h)		;9d93   ; si puede
	ld a,l			;9d97   ; la distancia en Y
	sub e			;9d98
	jr nc,derecha_mira_al_otro		;9d99
	neg		;9d9b
derecha_mira_al_otro:
	cp 003h		;9d9d
	jr nc,derecha_una		;9d9f   ; no estorba
	ld a,d			;9da1
	cp h			;9da2
	jr c,derecha_una		;9da3   ; el otro esta al otro lado
	sub 008h		;9da5
	cp h			;9da7
	set 5,(ix+001h)		;9da8
	jr c,ya_se_ha_movido		;9dac   ; quieto
	res 5,(ix+001h)		;9dae
derecha_una:
	inc h			;9db2
	call da_otro_paso		;9db3
	jr nz,ya_se_ha_movido		;9db6   ; uno solo
	inc h			;9db8
ya_se_ha_movido:
	ld (ix+002h),l		;9db9   ; la Y
	ld (ix+003h),h		;9dbc   ; y la X
	call se_cansa		;9dbf   ; correr cansa

; ----------------------------------------------------------------------
; EL BALON VA CON QUIEN LO LLEVA, por delante de donde mira. De aqui salen el FUERA y el CAMPO ATRAS.
; ----------------------------------------------------------------------
lleva_el_balon:
	ld l,(ix+002h)		;9dc2   ; sus pies
	ld h,(ix+003h)		;9dc5
	bit 4,(ix+000h)		;9dc8
	ret z			;9dcc   ; no lo lleva
	ld c,(ix-001h)		;9dcd   ; hacia donde mira
	bit 2,c		;9dd0
	jr z,lleva_vertical		;9dd2   ; arriba o abajo
	bit 3,c		;9dd4
	jr z,pon_el_balon		;9dd6   ; a la izquierda, en su misma X
	ld a,h			;9dd8
	add a,009h		;9dd9   ; a la derecha, nueve pasos mas alla
	ld h,a			;9ddb
	jr pon_el_balon		;9ddc
lleva_vertical:
	bit 1,c		;9dde
	ld c,002h		;9de0   ; hacia abajo, dos lineas
	jr nz,lleva_y		;9de2   ; hacia abajo
	ld c,0feh		;9de4   ; hacia arriba, dos menos
	ld a,h			;9de6   ; un poco a la derecha
	add a,009h		;9de7
	ld h,a			;9de9
lleva_y:
	ld a,l			;9dea
	add a,c			;9deb
	ld l,a			;9dec
pon_el_balon:
	ld (balon_suelo),hl		;9ded   ; el suelo que pisa el balon
	ld a,l			;9df0   ; la linea de arriba
	cp 041h		;9df1
	jr c,balon_fuera		;9df3   ; se ha salido
	cp 06eh		;9df5   ; o la de abajo
	jr c,mira_campo_atras		;9df7   ; dentro
balon_fuera:
	bit 4,(ix+000h)		;9df9
	jr z,mira_campo_atras		;9dfd   ; no lo lleva nadie
	ld e,003h		;9dff   ; 3: FUERA
	call pita		;9e01   ; pitan
	ret			;9e04
mira_campo_atras:
	bit 4,(ix+000h)		;9e05
	jr nz,campo_atras		;9e09   ; lo lleva
	res 4,(ix+001h)		;9e0b   ; empieza de cero
	ret			;9e0f
campo_atras:
	bit 4,(ix+001h)		;9e10   ; ya habia pasado
	ld a,(ix+003h)		;9e14   ; su X
	jr nz,vuelve_atras		;9e17   ; si
	bit 0,(ix+001h)		;9e19   ; J1
	jr z,pasa_j2		;9e1d   ; J2
	cp 03eh		;9e1f   ; pasa al llegar a X = 62
	ret c			;9e21   ; aun no
	set 4,(ix+001h)		;9e22
	ret			;9e26
pasa_j2:
	cp 038h		;9e27   ; J2, al bajar de 56
	ret nc			;9e29   ; aun no
	set 4,(ix+001h)		;9e2a
	ret			;9e2e
vuelve_atras:
	bit 0,(ix+001h)		;9e2f
	jr z,vuelve_atras_j2		;9e33   ; J2
	cp 03eh		;9e35   ; J1 sigue delante de 62
	ret nc			;9e37   ; bien
	jr pita_campo_atras		;9e38
vuelve_atras_j2:
	cp 038h		;9e3a
	ret c			;9e3c   ; bien
pita_campo_atras:
	ld e,005h		;9e3d   ; 5: CAMPO ATRAS
	call pita		;9e3f   ; pitan
	res 4,(ix+001h)		;9e42   ; y vuelve a empezar
	ret			;9e46
da_otro_paso:		; Z: puede dar el segundo paso de la vuelta
	ld a,(ix+00ah)		;9e47   ; sus fuerzas
	and a			;9e4a   ; le quedan fuerzas
	jr nz,frena_el_bote		;9e4b
	ld a,(ix-005h)		;9e4d   ; sin ellas, uno si y uno no
	inc a			;9e50
	and 001h		;9e51   ; 0 o 1
	ld (ix-005h),a		;9e53
	ret			;9e56
frena_el_bote:
	bit 4,(ix+000h)		;9e57
	ret z			;9e5b   ; sin el balon, siempre
	ld a,(jugada)		;9e5c
	bit 6,a		;9e5f
	ret z			;9e61   ; entre bote y bote, tambien
	dec (ix-006h)		;9e62   ; acaba de botar: pierde dos segundos pasos
	ret nz			;9e65   ; todavia frenado
	ld a,(jugada)		;9e66
	res 6,a		;9e69   ; ya no
	ld (jugada),a		;9e6b
	ret			;9e6e
busca_el_dibujo:		; A, su numero; deja la direccion en 0xD09A
	add a,a			;9e6f   ; dos bytes cada una
	ld l,a			;9e70
	ld h,000h		;9e71
	ld de,07760h		;9e73   ; la tabla de los dibujos
	add hl,de			;9e76   ; su entrada
	ld e,(hl)			;9e77
	inc hl			;9e78   ; en DE
	ld d,(hl)			;9e79
	ld hl,0415ah		;9e7a   ; lo que dice la tabla se suma aqui
	add hl,de			;9e7d
	ld (dibujo),hl		;9e7e
	ret			;9e81

; ----------------------------------------------------------------------
; LAS FUERZAS: van de 0 a 22 y son la barra de debajo de la pista. Quieto se recupera una cada dos vueltas; corriendo se pierde una
; cada ocho, y en el aire cada vuelta cuenta dos.
; ----------------------------------------------------------------------
descansa:
	ld a,(tiros_libres)		;9e82   ; en los tiros libres no
	and a			;9e85
	ret nz			;9e86
	ld a,(repeticion)		;9e87   ; ni en la repeticion
	dec a			;9e8a   ; se esta repitiendo
	ret z			;9e8b
	ld a,(ix+00ah)		;9e8c   ; ya las tiene todas
	cp 016h		;9e8f
	ret nc			;9e91   ; a tope
	ld a,001h		;9e92   ; una cada dos
	ld b,a			;9e94
	ld c,(ix+009h)		;9e95   ; la cuenta
	bit 7,c		;9e98   ; el bit 7 dice que venia corriendo
	jr z,descansa_cuenta		;9e9a
	ld b,a			;9e9c   ; se da la vuelta a la cuenta
	res 7,c		;9e9d
	sub c			;9e9f
	jr nc,L_9EA3		;9ea0   ; de lo que faltaba
	xor a			;9ea2
L_9EA3:
	ld c,a			;9ea3
	ld a,b			;9ea4
descansa_cuenta:
	inc c			;9ea5
	cp c			;9ea6   ; le toca
	jr nc,descansa_guarda		;9ea7
	ld c,000h		;9ea9
descansa_guarda:
	ld (ix+009h),c		;9eab   ; se guarda
	ret nc			;9eae   ; aun no
	ld hl,01001h		;9eaf   ; la barra: fila 16, columna 1
	bit 0,(ix+001h)		;9eb2   ; J2
	jr nz,sube_la_barra		;9eb6
	ld l,014h		;9eb8   ; la de J2, en la 20
sube_la_barra:
	ld a,(ix+00ah)		;9eba
	inc a			;9ebd   ; una mas
	ld (ix+00ah),a		;9ebe   ; se guarda
	dec a			;9ec1
	ld d,000h		;9ec2   ; la casilla
	ld e,a			;9ec4
	srl e		;9ec5   ; dos por caracter
	add hl,de			;9ec7
	ld c,0e0h		;9ec8   ; media casilla
	bit 0,a		;9eca   ; par o impar
	jp z,pon_casilla		;9ecc   ; nueva
	ld c,0eeh		;9ecf   ; o entera
	jp pon_casilla		;9ed1
se_cansa:
	ld a,(tiros_libres)		;9ed4   ; en los tiros libres no
	and a			;9ed7
	ret nz			;9ed8
	ld a,(repeticion)		;9ed9   ; ni en la repeticion
	dec a			;9edc
	ret z			;9edd
	ld a,(ix+00ah)		;9ede   ; las que tiene
	and a			;9ee1   ; ya no le quedan
	ret z			;9ee2
	ld a,007h		;9ee3   ; una cada ocho
	ld b,a			;9ee5
	ld c,(ix+009h)		;9ee6   ; la cuenta
	bit 7,c		;9ee9
	jr nz,se_cansa_cuenta		;9eeb
	ld b,a			;9eed   ; venia de descansar
	sub c			;9eee
	jr nc,L_9EF2		;9eef
	xor a			;9ef1
L_9EF2:
	ld c,a			;9ef2
	ld a,b			;9ef3
se_cansa_cuenta:
	res 7,c		;9ef4
	inc c			;9ef6   ; le toca
	cp c			;9ef7
	jr nc,se_cansa_guarda		;9ef8
	ld c,000h		;9efa
se_cansa_guarda:
	set 7,c		;9efc
	ld (ix+009h),c		;9efe   ; se guarda
	ret nc			;9f01
	ld hl,01001h		;9f02
	bit 0,(ix+001h)		;9f05   ; J2
	jr nz,baja_la_barra		;9f09
	ld l,014h		;9f0b
baja_la_barra:
	ld a,(ix+00ah)		;9f0d
	dec a			;9f10   ; una menos
	ld (ix+00ah),a		;9f11   ; se guarda
	inc a			;9f14
	ld d,000h		;9f15   ; la casilla
	ld e,a			;9f17
	srl e		;9f18
	add hl,de			;9f1a
	ld c,d			;9f1b   ; la casilla, vacia
	bit 0,a		;9f1c   ; par o impar
	jr nz,pon_casilla		;9f1e
	ld c,0e0h		;9f20   ; o a medias
	dec l			;9f22   ; la anterior
	jr pon_casilla		;9f23
pinta_fuerzas:		; Las dos barras enteras
	ld hl,01001h		;9f25
	ld a,(fuerzas_j1)		;9f28   ; las de J1
	ld c,0eeh		;9f2b   ; la casilla llena
	call pinta_una_barra		;9f2d
	ld hl,01014h		;9f30   ; columna 20
	ld a,(fuerzas_j2)		;9f33   ; las de J2
pinta_una_barra:
	and a			;9f36
	ret z			;9f37
	ld b,a			;9f38   ; dos por casilla
	srl b		;9f39
	jr z,pinta_media		;9f3b
pinta_casilla:
	call pon_casilla		;9f3d
	inc l			;9f40   ; la siguiente
	djnz pinta_casilla		;9f41
pinta_media:
	bit 0,a		;9f43
	ret z			;9f45
	ld c,0e0h		;9f46   ; media
pon_casilla:		; HL, fila y columna; C, el dibujo
	push hl			;9f48
	di			;9f49
	ld a,l			;9f4a
	rlca			;9f4b
	rlca			;9f4c
	rlca			;9f4d
	or 005h		;9f4e   ; lineas 5 y 6 del caracter
	out (099h),a		;9f50
	ld a,h			;9f52   ; fila 16 de los patrones
	or 040h		;9f53
	out (099h),a		;9f55
	ei			;9f57
	ld a,c			;9f58
	out (098h),a		;9f59
	add hl,hl			;9f5b
	out (098h),a		;9f5c
	pop hl			;9f5e
	ret			;9f5f
reloj_en_marcha:
	ld hl,reloj		;9f60   ; la segunda llamada de la interrupcion: el reloj
	ld (gancho_del_reloj),hl		;9f63   ; su direccion en el call de la interrupcion
	ret			;9f66
reloj_parado:
	ld hl,un_ret		;9f67   ; o un ret
	ld (gancho_del_reloj),hl		;9f6a   ; su direccion en el call de la interrupcion
un_ret:
	ret			;9f6d

; ----------------------------------------------------------------------
; EL RELOJ, desde la interrupcion. Cincuenta por segundo: en un MSX de 60 Hz cada parte dura 4:10.
; ----------------------------------------------------------------------
reloj:
	call cuenta_interrupciones		;9f6e   ; lo que hacia la biblioteca
	ld a,(interrupciones)		;9f71   ; las interrupciones de este segundo
	inc a			;9f74
	cp 032h		;9f75   ; cincuenta
	jr c,reloj_guarda		;9f77
	xor a			;9f79
reloj_guarda:
	ld (interrupciones),a		;9f7a
	ret c			;9f7d   ; no ha pasado un segundo
	ld a,02fh		;9f7e   ; el caracter de antes del 0
	ld hl,093e9h		;9f80   ; las unidades
	dec (hl)			;9f83   ; un segundo menos
	cp (hl)			;9f84
	ret nz			;9f85
	ld (hl),039h		;9f86   ; un 9
	dec hl			;9f88   ; y una decena menos
	dec (hl)			;9f89
	cp (hl)			;9f8a
	ret nz			;9f8b
	ld (hl),035h		;9f8c   ; un 5
	dec hl			;9f8e   ; y un minuto menos
	dec (hl)			;9f8f
	cp (hl)			;9f90
	ret nz			;9f91
	ld a,001h		;9f92   ; se acabo el tiempo
	ld (fin_del_tiempo),a		;9f94   ; se vera en 0x8593
	jp reloj_parado		;9f97   ; y el reloj se para
escribe_el_tiempo:
	ld a,(fin_del_tiempo)		;9f9a
	and a			;9f9d   ; acabado, ya no
	ret nz			;9f9e
	ld hl,00e14h		;9f9f   ; fila 20, columna 14
	ld (04102h),hl		;9fa2
	ld a,0f1h		;9fa5   ; blanco sobre negro
	ld (color),a		;9fa7
	ld hl,093e7h		;9faa   ; los minutos
	ld a,(hl)			;9fad
	call letra		;9fae   ; la escribe
	ld a,03ah		;9fb1   ; los dos puntos
	call letra		;9fb3
	inc hl			;9fb6   ; las decenas
	ld a,(hl)			;9fb7
	call letra		;9fb8
	inc hl			;9fbb   ; las unidades
	ld a,(hl)			;9fbc
	jp letra		;9fbd
escribe_personales:		; Del 1 al 5 para cada uno; las hechas, en rojo
	ld hl,00112h		;9fc0   ; fila 18, columna 1
	ld (04102h),hl		;9fc3
	ld a,(personales_j1)		;9fc6   ; las de J1
	call escribe_cinco		;9fc9
	ld a,014h		;9fcc   ; columna 20
	ld (04103h),a		;9fce
	ld a,(personales_j2)		;9fd1   ; las de J2
escribe_cinco:
	ld c,a			;9fd4
	inc c			;9fd5
	ld b,005h		;9fd6   ; cinco cifras
escribe_una:
	push bc			;9fd8
	ld a,006h		;9fd9
	sub b			;9fdb   ; hasta la suya
	cp c			;9fdc
	ld a,091h		;9fdd   ; rojo
	jr c,color_personal		;9fdf
	ld a,0f1h		;9fe1   ; blanco
color_personal:
	ld (color),a		;9fe3
	pop bc			;9fe6
	ld a,006h		;9fe7   ; el numero
	sub b			;9fe9
	add a,030h		;9fea
	call letra		;9fec   ; lo escribe
	djnz escribe_una		;9fef
	ret			;9ff1
escribe_puntos:
	ld hl,00812h		;9ff2   ; fila 18, columna 8
	ld (04102h),hl		;9ff5
	ld a,0a1h		;9ff8   ; amarillo
	ld (color),a		;9ffa
	ld a,(puntos_j1)		;9ffd   ; los de J1
	call cifras_con_ceros		;a000
	ld a,01bh		;a003   ; columna 27
	ld (04103h),a		;a005   ; y los de J2
	ld a,(puntos_j2)		;a008
	jp cifras_con_ceros		;a00b
escribe_nombres:
	ld a,0f1h		;a00e   ; blanco sobre negro
	ld (color),a		;a010
	ld de,09452h		;a013   ; el de J1
	ld hl,00114h		;a016   ; fila 20, columna 1
	call escribe_en		;a019   ; lo escribe
	ld hl,01414h		;a01c   ; columna 20
escribe_en:		; HL, columna y fila; DE, el texto, acabado en 0xFF
	ld (04102h),hl		;a01f   ; donde escribe la biblioteca
escribe_seguido:
	ld a,(de)			;a022
	inc de			;a023
	cp 0ffh		;a024   ; el final
	ret z			;a026
	call letra		;a027   ; la letra
	jr escribe_seguido		;a02a
dos_cifras:
	push hl			;a02c
	push de			;a02d
	ld l,a			;a02e
	ld h,000h		;a02f
	ld b,0ffh		;a031   ; -10, y 0 delante
	ld e,030h		;a033
	jr las_decenas		;a035
cifras_con_ceros:
	ld c,030h		;a037   ; ceros delante
	jr cifras		;a039
tres_cifras:		; Con blancos delante
	ld c,020h		;a03b
cifras:
	push hl			;a03d
	push de			;a03e
	ld l,a			;a03f
	ld h,000h		;a040
	ld e,c			;a042
	ld bc,0ff9ch		;a043   ; las centenas
	call cifra		;a046   ; una cifra
las_decenas:
	ld c,0f6h		;a049   ; -10
	call cifra		;a04b
	ld a,l			;a04e   ; lo que queda
	call cifra_cero		;a04f
	pop de			;a052
	pop hl			;a053
	ret			;a054
cifra:
	xor a			;a055
resta_potencia:
	add hl,bc			;a056
	inc a			;a057
	jr c,resta_potencia		;a058   ; mientras quepa
	sbc hl,bc		;a05a   ; una de mas
	dec a			;a05c
	jr z,cifra_lista		;a05d   ; un cero: el que toque
cifra_cero:
	ld e,030h		;a05f
cifra_lista:
	add a,e			;a061
	ret m			;a062
letra:		; Escribe A sin tocar los registros
	push af			;a063
	push bc			;a064
	push de			;a065
	push hl			;a066
	call letra_b		;a067   ; la rutina de la biblioteca
	pop hl			;a06a
	pop de			;a06b
	pop bc			;a06c
	pop af			;a06d
	ret			;a06e

; ----------------------------------------------------------------------
; DATOS resto_1: Restos: un trozo de la propia rutina, mal alineado; nadie
;   llega aqui
;   0xa06f..0xa08c  (29 bytes)
DATA_resto_1:
	defb 083h,0f8h,0f5h,0c5h,0d5h,0e5h,0cdh,0ebh,0d8h,0e1h,0d1h,0c1h,0f1h,0c9h,0d8h,0e1h	; a06f  ................
	defb 0d1h,0c1h,0f1h,0c9h,0beh,0a0h,018h,0f6h,0e5h,0d5h,06fh,026h,000h	; a07f  ..........o&.

; ======================================================================
; CODIGO 0xa08c..0xa0a4  (24 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; La tercera tabla de saltos.
; ----------------------------------------------------------------------
t_cortina:
	jp cortina		;a08c
t_fin_de_parte:
	jp pantalla_de_fin		;a08f
t_salta_el_publico:
	jp salta_el_publico		;a092
t_menu:
	jp menu		;a095
t_repeticion:
	jp repite_ampliado		;a098
t_empieza_a_grabar:
	jp empieza_a_grabar		;a09b
t_graba:
	jp graba		;a09e
t_prepara:
	jp prepara		;a0a1

; ----------------------------------------------------------------------
; DATOS hueco_1: Dos entradas de la tabla, vacias
;   0xa0a4..0xa0aa  (6 bytes)
DATA_hueco_1:
	defb 000h,000h,000h,000h,000h,000h	; a0a4

; ======================================================================
; CODIGO 0xa0aa..0xa362  (696 bytes)
; ======================================================================


t_multiplica:
	jp multiplica		;a0aa
t_colorea:
	jp colorea		;a0ad
multiplica:		; A por C: el acarreo dice si pasa de 255
	ld l,a			;a0b0
	xor a			;a0b1
	ld b,008h		;a0b2   ; ocho bits
multiplica_bit:
	add a,a			;a0b4
	ret c			;a0b5   ; se ha pasado
	rl c		;a0b6
	jr nc,multiplica_sigue		;a0b8
	add a,l			;a0ba   ; se suma
	ret c			;a0bb
multiplica_sigue:
	djnz multiplica_bit		;a0bc
	ret			;a0be

; ----------------------------------------------------------------------
; LA CORTINA que trae la pantalla al sacar: una banda negra de 17 columnas que cruza la pista; delante de ella queda lo viejo y detras, lo
; nuevo. Con el bit 7 de lo pitado va de izquierda a derecha.
; ----------------------------------------------------------------------
cortina:
	ld ix,0d0ach		;a0bf   ; bit 7: hacia que lado
	ld c,031h		;a0c3   ; 49 pasos
cortina_paso:
	call cortina_trae		;a0c5   ; el borde de delante: tapa una columna de negro y pone debajo el dibujo nuevo
	call cortina_colorea		;a0c8   ; el de detras: da color a una columna
	halt			;a0cb   ; uno por interrupcion
	dec c			;a0cc
	jr nz,cortina_paso		;a0cd
	ret			;a0cf
cortina_trae:
	ld b,00fh		;a0d0   ; quince filas
	bit 7,(ix+000h)		;a0d2
	jr z,cortina_trae_alreves		;a0d6   ; de derecha a izquierda
	ld a,031h		;a0d8   ; de izquierda a derecha
	sub c			;a0da
	cp 020h		;a0db
	ret nc			;a0dd   ; ha pasado del borde
	jr cortina_columna		;a0de
cortina_trae_alreves:
	ld a,c			;a0e0
	cp 012h		;a0e1   ; el borde de delante ya ha salido
	ret c			;a0e3
cortina_trae_fila:
	bit 7,(ix+000h)		;a0e4
	jr z,cortina_trae_derecha		;a0e8
	ld a,031h		;a0ea
	sub c			;a0ec
	jr cortina_columna		;a0ed
cortina_trae_derecha:
	ld a,c			;a0ef
	sub 012h		;a0f0
cortina_columna:
	di			;a0f2
	ld e,a			;a0f3   ; la columna
	rlca			;a0f4
	rlca			;a0f5
	rlca			;a0f6
	ld d,a			;a0f7
	push de			;a0f8
	out (099h),a		;a0f9
	ld a,010h		;a0fb   ; la fila
	sub b			;a0fd
	or 060h		;a0fe   ; tabla de colores
	out (099h),a		;a100
	ei			;a102
	ld e,011h		;a103   ; negro sobre negro: no se ve
	call ocho_veces		;a105
	pop de			;a108
	ld a,b			;a109
	cp 001h		;a10a   ; la primera fila no tiene dibujo
	ret z			;a10c
	di			;a10d
	ld a,d			;a10e   ; la misma casilla, en los patrones
	out (099h),a		;a10f
	ld a,010h		;a111
	sub b			;a113
	or 040h		;a114
	out (099h),a		;a116
	ei			;a118
	ld a,00fh		;a119   ; de la copia de la pantalla
	sub b			;a11b
	ld h,a			;a11c
	ld l,e			;a11d
	ld de,0c298h		;a11e
	add hl,de			;a121
	ld de,00020h		;a122   ; 32 bytes por linea
	push bc			;a125
	ld b,008h		;a126
cortina_copia:
	ld a,(hl)			;a128
	out (098h),a		;a129   ; las ocho lineas
	add hl,de			;a12b
	djnz cortina_copia		;a12c
	pop bc			;a12e
	djnz cortina_trae_fila		;a12f
	ret			;a131
cortina_colorea:
	ld b,00fh		;a132   ; quince filas
	ld a,c			;a134
	cp 021h		;a135   ; todavia no ha entrado
	ret nc			;a137
cortina_color:
	ld a,c			;a138
	dec a			;a139
	ld d,a			;a13a
	bit 7,(ix+000h)		;a13b
	jr z,cortina_color_columna		;a13f
	ld a,020h		;a141
	sub c			;a143
	ld d,c			;a144
cortina_color_columna:
	rlca			;a145
	rlca			;a146
	rlca			;a147   ; la columna por ocho
	di			;a148
	out (099h),a		;a149
	ld a,010h		;a14b   ; la fila
	sub b			;a14d
	or 060h		;a14e   ; tabla de colores
	out (099h),a		;a150
	ei			;a152
	ld e,01ah		;a153   ; en los carteles, negro sobre amarillo
	ld a,(fin_del_tiempo)		;a155   ; en el descanso
	and a			;a158
	ld a,b			;a159
	jr nz,cortina_cartel		;a15a
	ld e,01fh		;a15c   ; la grada: negro sobre blanco
	cp 00bh		;a15e
	jr nc,cortina_pon_color		;a160
	cp 009h		;a162
	jr nc,cortina_pista		;a164
	ld e,01fh		;a166   ; el borde de los anuncios
	cp 008h		;a168
	jr nc,cortina_pon_color		;a16a
	ld e,017h		;a16c   ; el suelo de la pista: negro sobre cian
	cp 001h		;a16e
	jr nz,cortina_pon_color		;a170
	ld e,0f1h		;a172   ; la fila de abajo: blanco sobre negro
	jr cortina_pon_color		;a174
cortina_cartel:
	cp 001h		;a176
	jr nz,cortina_pon_color		;a178
	ld e,011h		;a17a
	jr cortina_pon_color		;a17c
cortina_pista:
	ld a,d			;a17e
	bit 7,(ix+000h)		;a17f
	jr z,cortina_pista_alreves		;a183
	cp 01dh		;a185
	jr nc,cortina_pon_color		;a187
	cp 005h		;a189
	jr c,cortina_pon_color		;a18b
	ld e,01ah		;a18d   ; los anuncios: negro sobre amarillo
	jr cortina_pon_color		;a18f
cortina_pista_alreves:
	cp 01ch		;a191
	jr nc,cortina_pon_color		;a193
	cp 004h		;a195
	jr c,cortina_pon_color		;a197
	ld e,01ah		;a199
cortina_pon_color:
	call ocho_veces		;a19b
	djnz cortina_color		;a19e
	ret			;a1a0
ocho_veces:
	ld d,008h		;a1a1
ocho_veces_mas:
	ld a,e			;a1a3
	out (098h),a		;a1a4
	dec d			;a1a6
	jr nz,ocho_veces_mas		;a1a7
	ret			;a1a9

; ----------------------------------------------------------------------
; EL DESCANSO Y EL FINAL: el cartel, los dos jugadores que entran andando y las estadisticas.
; ----------------------------------------------------------------------
pantalla_de_fin:
	ld a,(fin_del_tiempo)		;a1aa
	bit 7,a		;a1ad   ; por tiempo
	jr z,fin_por_tiempo		;a1af
	ld hl,00806h		;a1b1   ; fila 6, columna 8
	ld de,0a37bh		;a1b4   ; FIN DE JUEGO POR PERSONALES
	call s_escribe_en		;a1b7   ; lo escribe
	inc l			;a1ba
	jr cartel		;a1bb   ; el segundo renglon
fin_por_tiempo:
	ld hl,00b07h		;a1bd   ; fila 7, columna 11
	ld de,0a3bfh		;a1c0   ; TIEMPO !!
cartel:
	call s_escribe_en		;a1c3
	inc l			;a1c6
	call s_escribe_en		;a1c7   ; y el tercero
	inc l			;a1ca
	call s_escribe_en		;a1cb   ; y el cuarto
	call bocina		;a1ce   ; la bocina
	ld hl,0c298h		;a1d1   ; la copia de la pantalla, en blanco
	ld de,0c299h		;a1d4   ; un cero que se va copiando
	ld (hl),000h		;a1d7
	ld bc,00dffh		;a1d9
	ldir		;a1dc
	call s_escribe_nombres		;a1de   ; los nombres
	call cortina		;a1e1   ; la cortina
	ld hl,07ef9h		;a1e4   ; la musica de las estadisticas
	ld (linea),hl		;a1e7
	call pon_musica		;a1ea   ; suena
	call entran_los_jugadores		;a1ed   ; los dos jugadores entran
	ld hl,00110h		;a1f0   ; el color del cuadro de la izquierda
	ld bc,00528h		;a1f3   ; 40 lineas, cinco columnas
	ld a,017h		;a1f6
	call colorea		;a1f8   ; colorea
	ld ix,0940bh		;a1fb   ; J1
	ld hl,00602h		;a1ff   ; fila 2, columna 6
	call estadisticas		;a202   ; sus numeros
	ld hl,01a48h		;a205   ; y el de la derecha
	ld bc,00528h		;a208
	ld a,017h		;a20b
	call colorea		;a20d   ; colorea
	ld ix,09425h		;a210   ; J2
	ld hl,00109h		;a214   ; fila 9, columna 1
	call estadisticas		;a217   ; sus numeros
	ld a,0ffh		;a21a   ; el parpadeo, desde el principio
	ld (cuenta_aviso),a		;a21c
espera_tecla_bailando:
	call botan_parados		;a21f   ; botan parados
	call parpadea_expulsado		;a222   ; el cartel parpadea
	call lee_teclado		;a225   ; las teclas
	call busca_tecla		;a228
	ld a,(04110h)		;a22b   ; hay alguna
	inc a			;a22e   ; ninguna
	jr z,espera_tecla_bailando		;a22f
	ret			;a231
parpadea_expulsado:
	ld a,(fin_del_tiempo)		;a232
	bit 7,a		;a235   ; por personales
	jr nz,parpadea		;a237   ; no hace falta
	ld a,005h		;a239   ; una pausa
	jp pausa		;a23b
parpadea:
	ld a,(cuenta_aviso)		;a23e
	inc a			;a241   ; dieciseis colores
	and 00fh		;a242
	ld (cuenta_aviso),a		;a244
	call color_de_letra		;a247   ; el color de la letra
	ld de,0a362h		;a24a   ; EXPULSADO POR PERSONALES
	ld hl,00703h		;a24d   ; debajo de J2
	ld a,(pitado)		;a250   ; quien
	bit 7,a		;a253   ; J2
	jr z,parpadea_escribe		;a255
	ld hl,0020ah		;a257   ; o de J1
parpadea_escribe:
	jp s_escribe_en		;a25a

; ----------------------------------------------------------------------
; LAS ESTADISTICAS de un jugador: canastas, personales, tiros libres, rebotes y triples, con su porcentaje.
; ----------------------------------------------------------------------
estadisticas:
	call botan_parados		;a25d   ; siguen botando
	ld a,0f1h		;a260   ; blanco sobre negro
	ld (color),a		;a262
	ld de,0a3e3h		;a265   ; CANASTAS
	call s_escribe_en		;a268   ; lo escribe
	ld b,006h		;a26b   ; puntos de relleno
	call puntitos		;a26d
	ld a,0f1h		;a270   ; blanco sobre negro
	ld (color),a		;a272
	ld a,(ix+00dh)		;a275   ; metidas
	call s_dos_cifras		;a278   ; dos cifras
	ld a,02fh		;a27b   ; la barra
	call s_letra		;a27d   ; la escribe
	ld a,(ix+00ch)		;a280   ; intentadas
	call s_dos_cifras		;a283   ; dos cifras
	ld a,020h		;a286
	call s_letra		;a288   ; un blanco
	ld c,(ix+00ch)		;a28b   ; las intentadas
	ld b,(ix+00dh)		;a28e   ; y las metidas
	call porcentaje		;a291   ; el tanto por ciento
	call botan_parados		;a294   ; que no se paren
	inc l			;a297
	call s_escribe_en		;a298   ; PERSONALES
	ld b,007h		;a29b   ; siete puntos
	call puntitos		;a29d
	ld a,0f1h		;a2a0   ; blanco sobre negro
	ld (color),a		;a2a2
	ld a,(ix+00bh)		;a2a5   ; cuantas
	call s_dos_cifras		;a2a8   ; dos cifras
	ld b,005h		;a2ab   ; cinco blancos
	call blancos		;a2ad
	call botan_parados		;a2b0   ; que no se paren
	inc l			;a2b3
	call s_escribe_en		;a2b4   ; TIROS LIBRES
	ld b,002h		;a2b7   ; dos puntos
	call puntitos		;a2b9
	ld a,0f1h		;a2bc   ; blanco sobre negro
	ld (color),a		;a2be
	ld a,(ix+00fh)		;a2c1   ; metidos
	call s_dos_cifras		;a2c4   ; dos cifras
	ld a,02fh		;a2c7
	call s_letra		;a2c9   ; la barra
	ld a,(ix+00eh)		;a2cc   ; intentados
	call s_dos_cifras		;a2cf   ; dos cifras
	ld a,020h		;a2d2
	call s_letra		;a2d4   ; un blanco
	ld c,(ix+00eh)		;a2d7   ; los intentados
	ld b,(ix+00fh)		;a2da   ; y los metidos
	call porcentaje		;a2dd
	call botan_parados		;a2e0   ; que no se paren
	inc l			;a2e3
	call s_escribe_en		;a2e4   ; REBOTES
	ld b,00ah		;a2e7   ; diez puntos
	call puntitos		;a2e9
	ld a,0f1h		;a2ec   ; blanco sobre negro
	ld (color),a		;a2ee
	ld a,(ix+010h)		;a2f1   ; cuantos
	call s_dos_cifras		;a2f4   ; dos cifras
	ld b,005h		;a2f7   ; cinco blancos
	call blancos		;a2f9
	call botan_parados		;a2fc   ; que no se paren
	inc l			;a2ff
	call s_escribe_en		;a300   ; TRIPLES
	ld b,007h		;a303   ; siete puntos
	call puntitos		;a305
	ld a,0f1h		;a308   ; blanco sobre negro
	ld (color),a		;a30a
	ld a,(ix+012h)		;a30d   ; metidos
	call s_dos_cifras		;a310   ; dos cifras
	ld a,02fh		;a313
	call s_letra		;a315   ; la barra
	ld a,(ix+011h)		;a318   ; intentados
	call s_dos_cifras		;a31b   ; dos cifras
	ld a,020h		;a31e
	call s_letra		;a320   ; un blanco
	ld c,(ix+011h)		;a323   ; los intentados
	ld b,(ix+012h)		;a326   ; y los metidos
	jp porcentaje		;a329
puntitos:		; B puntos en cian
	push bc			;a32c
	ld a,071h		;a32d   ; cian sobre negro
	ld (color),a		;a32f
	pop bc			;a332
	ld a,02eh		;a333   ; el punto
	jr repite_letra		;a335
blancos:
	ld a,020h		;a337   ; un blanco
repite_letra:
	push af			;a339
	call s_letra		;a33a   ; la escribe
	pop af			;a33d
	djnz repite_letra		;a33e
	ret			;a340
porcentaje:		; B de C, en tanto por ciento
	push hl			;a341
	push de			;a342
	ld e,c			;a343
	ld l,b			;a344
	ld bc,00064h		;a345
	ld a,e			;a348   ; el divisor
	and a			;a349   ; ninguno intentado
	jr z,porcentaje_escribe		;a34a
	ld d,b			;a34c
	ld h,b			;a34d
	call multiplica_16		;a34e   ; por cien
	ld c,e			;a351   ; en BC
	ld b,d			;a352
	call divide_16		;a353   ; entre los intentados
	ld a,l			;a356   ; cabe en un byte
porcentaje_escribe:
	call s_tres_cifras		;a357   ; tres cifras
	ld a,025h		;a35a   ; el signo %
	call s_letra		;a35c   ; lo escribe
	pop de			;a35f
	pop hl			;a360
	ret			;a361

; ----------------------------------------------------------------------
; DATOS texto_expulsado: EXPULSADO POR PERSONALES
;   0xa362..0xa37b  (25 bytes)
DATA_texto_expulsado:
	defb 045h,058h,050h,055h,04ch,053h,041h,044h,04fh,020h,050h,04fh,052h,020h,050h,045h	; a362  EXPULSADO POR PE
	defb 052h,053h,04fh,04eh,041h,04ch,045h,053h,0ffh	; a372  RSONALES.

; ----------------------------------------------------------------------
; DATOS texto_fin_personales: FIN DE JUEGO POR PERSONALES, con sus marcos en
;   blanco
;   0xa37b..0xa3bf  (68 bytes)
DATA_texto_fin_personales:
	defb 020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h	; a37b                  
	defb 0ffh,020h,046h,049h,04eh,020h,020h,044h,045h,020h,020h,04ah,055h,045h,047h,04fh	; a38b  . FIN  DE  JUEGO
	defb 020h,0ffh,020h,050h,04fh,052h,020h,050h,045h,052h,053h,04fh,04eh,041h,04ch,045h	; a39b   . POR PERSONALE
	defb 053h,020h,0ffh,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h	; a3ab  S .             
	defb 020h,020h,020h,0ffh	; a3bb

; ----------------------------------------------------------------------
; DATOS texto_tiempo: TIEMPO !!, con sus marcos en blanco
;   0xa3bf..0xa3e3  (36 bytes)
DATA_texto_tiempo:
	defb 020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,0ffh,020h,054h,049h,045h	; a3bf             . TIE
	defb 04dh,050h,04fh,020h,021h,021h,020h,0ffh,020h,020h,020h,020h,020h,020h,020h,020h	; a3cf  MPO !! .        
	defb 020h,020h,020h,0ffh	; a3df

; ----------------------------------------------------------------------
; DATOS textos_estadisticas: CANASTAS, PERSONALES, TIROS LIBRES, REBOTES y
;   TRIPLES
;   0xa3e3..0xa419  (54 bytes)
DATA_textos_estadisticas:
	defb 020h,043h,041h,04eh,041h,053h,054h,041h,053h,0ffh,020h,050h,045h,052h,053h,04fh	; a3e3   CANASTAS. PERSO
	defb 04eh,041h,04ch,045h,053h,0ffh,020h,054h,049h,052h,04fh,053h,020h,04ch,049h,042h	; a3f3  NALES. TIROS LIB
	defb 052h,045h,053h,0ffh,020h,052h,045h,042h,04fh,054h,045h,053h,0ffh,020h,054h,052h	; a403  RES. REBOTES. TR
	defb 049h,050h,04ch,045h,053h,0ffh	; a413

; ======================================================================
; CODIGO 0xa419..0xa797  (894 bytes)
; ======================================================================


entran_los_jugadores:
	ld hl,07e2ch		;a419   ; J1, en X = 126 y Y = 44
	ld (pos_j1),hl		;a41c
	ld hl,0f864h		;a41f   ; J2 sale por el borde izquierdo
	ld (pos_j2),hl		;a422   ; Y = 100, X = -8
	ld a,010h		;a425   ; los dos con el balon
	ld (estado_j1),a		;a427   ; J1
	ld (estado_j2),a		;a42a   ; y J2
	ld hl,00404h		;a42d   ; J1 anda hacia la izquierda
	ld (mando_j1),hl		;a430   ; con la mirada
	ld hl,00c0ch		;a433   ; y J2 hacia la derecha
	ld (mando_j2),hl		;a436
andan:
	call pinta_andando		;a439
	ld a,(x_j1)		;a43c   ; dos pasos
	dec a			;a43f
	dec a			;a440
	ld (x_j1),a		;a441   ; J1 se mueve
	ld a,(x_j2)		;a444
	inc a			;a447
	inc a			;a448
	ld (x_j2),a		;a449   ; y J2
	cp 06eh		;a44c   ; hasta X = 110
	jr nz,andan		;a44e
	ld a,003h		;a450   ; se giran hacia fuera
	ld (mira_j1),a		;a452   ; J1, hacia abajo
	ld (mira_j2),a		;a455   ; J2, tambien
	call pinta_andando		;a458
	ld a,00ch		;a45b   ; y se miran
	ld (mira_j1),a		;a45d   ; J1, a la derecha
	ld a,004h		;a460
	ld (mira_j2),a		;a462   ; J2, a la izquierda
	call pinta_andando		;a465
	xor a			;a468   ; y se quedan botando
	ld (mando_j1),a		;a469   ; parado
	ld (mando_j2),a		;a46c   ; y el otro
	jp pinta_andando		;a46f
botan_parados:
	push hl			;a472
	push de			;a473
	push ix		;a474
	call lee_la_pantalla		;a476   ; lo que hay en la pantalla
	ld de,00101h		;a479   ; se borran los dos sitios
	call borra_un_jugador		;a47c   ; los borra
	ld de,0081ah		;a47f   ; linea 64, columna 26
	call borra_un_jugador		;a482
	call s_pinta_j1		;a485   ; y se pintan otra vez
	call s_pinta_j2		;a488   ; y J2
	call a_la_pantalla		;a48b   ; a la VRAM
	pop ix		;a48e
	pop de			;a490
	pop hl			;a491
	ret			;a492
borra_un_jugador:		; 40 lineas de cinco columnas
	ld hl,0c298h		;a493
	add hl,de			;a496   ; donde empieza
	ld de,0001bh		;a497   ; lo que falta para la linea siguiente
	ld b,028h		;a49a
borra_linea:
	ld c,005h		;a49c
borra_byte:
	ld (hl),0ffh		;a49e   ; con 0xFF en el cartel; el menu escribe aqui un 0
	inc hl			;a4a0
	dec c			;a4a1
	jr nz,borra_byte		;a4a2
	add hl,de			;a4a4
	djnz borra_linea		;a4a5
	ret			;a4a7
lee_la_pantalla:		; De la VRAM a la copia
	ld hl,(fila_de_la_copia)		;a4a8   ; desde que fila, y un byte mas alla
	inc l			;a4ab
	ld ix,0b258h		;a4ac   ; las direcciones de las lineas
	ld b,00eh		;a4b0   ; catorce filas
	ld de,00020h		;a4b2   ; 32 bytes por linea
lee_una_fila:
	push bc			;a4b5
	push hl			;a4b6
	di			;a4b7
	ld a,l			;a4b8
	out (099h),a		;a4b9
	ld a,h			;a4bb
	or 040h		;a4bc   ; con el bit 6 el chip no adelanta la lectura: el primer byte de cada fila es el que quedo leido de la anterior
	out (099h),a		;a4be
	ei			;a4c0
	ld l,(ix+000h)		;a4c1
	ld h,(ix+001h)		;a4c4
	ld bc,00010h		;a4c7   ; ocho lineas mas abajo
	add ix,bc		;a4ca
	ld b,020h		;a4cc
lee_una_casilla:
	push bc			;a4ce
	push hl			;a4cf
	ld b,008h		;a4d0
lee_un_byte:
	in a,(098h)		;a4d2
	ld (hl),a			;a4d4   ; a la copia
	add hl,de			;a4d5
	djnz lee_un_byte		;a4d6
	pop hl			;a4d8
	pop bc			;a4d9
	inc hl			;a4da
	djnz lee_una_casilla		;a4db
	pop hl			;a4dd
	pop bc			;a4de
	inc h			;a4df
	djnz lee_una_fila		;a4e0
	xor a			;a4e2
	ld (0c298h),a		;a4e3   ; menos el primero de todos, que se borra
	ret			;a4e6
pinta_andando:
	call s_pinta_j1		;a4e7   ; J1
	call s_pinta_j2		;a4ea   ; y J2
	call a_la_pantalla		;a4ed   ; a la VRAM
	ld hl,0c298h		;a4f0   ; y se borra para la siguiente
	ld de,0c299h		;a4f3
	ld (hl),000h		;a4f6
	ld bc,00dffh		;a4f8
	ldir		;a4fb
	ld a,005h		;a4fd   ; una pausa
	jp pausa		;a4ff
salta_el_publico:
	ld a,(pitado)		;a502   ; que se ha pitado
	and 00fh		;a505   ; el aviso
	cp 004h		;a507   ; solo con una canasta
	ret nz			;a509
	ld a,(cuenta_aviso)		;a50a   ; una vuelta si y otra no
	bit 0,a		;a50d   ; esta no
	ret nz			;a50f
	ld a,r		;a510   ; un numero al azar que luego no se usa
	ld ix,00003h		;a512
	defb 0ddh,06fh	;ld ixl,a		;a516
	ld hl,00105h		;a518   ; linea 8, columna 5
	call pinta_publico		;a51b
	ld hl,00110h		;a51e   ; y columna 16
pinta_publico:
	ld de,0c298h		;a521   ; la copia de la pantalla
	add hl,de			;a524
	ld de,0b338h		;a525   ; la grada con los brazos en alto
	ex de,hl			;a528
	ld b,000h		;a529
	ld a,020h		;a52b   ; 32 lineas
pinta_publico_linea:
	ld c,00bh		;a52d
	ldir		;a52f   ; once bytes
	ex de,hl			;a531
	ld c,015h		;a532   ; y a la siguiente
	add hl,bc			;a534
	ex de,hl			;a535
	dec a			;a536
	jr nz,pinta_publico_linea		;a537
	ret			;a539
prepara:
	ld a,001h		;a53a   ; borde negro
	ld (registro_7),a		;a53c
	ld a,0f1h		;a53f   ; blanco sobre negro
	ld (color),a		;a541
	call trae_el_menu		;a544   ; trae los dibujos del menu
	jp u_teclas_de_fabrica		;a547   ; y las teclas de fabrica

; ----------------------------------------------------------------------
; EL ROTULO DEL MENU, en cuatro trozos: FERNANDO MARTIN, Executive, VERSION y el margen de abajo.
; ----------------------------------------------------------------------
rotulo:
	ld a,041h		;a54a   ; azul oscuro sobre negro
	ld (color),a		;a54c
	ld hl,00100h		;a54f   ; fila 0, columna 1
	ld (linea),hl		;a552   ; donde
	ld hl,0e740h		;a555
	ld (dibujo),hl		;a558   ; los puntos
	ld hl,00010h		;a55b   ; 16 lineas por 30 columnas
	ld (alto),hl		;a55e   ; se apuntan
	ld l,01eh		;a561   ; 30 casillas de ancho
	ld (ancho),hl		;a563
	call pinta_cuadro		;a566   ; lo pinta la biblioteca
	ld hl,01100h		;a569   ; columna 17 en vertical, fila 0
	ld bc,00210h		;a56c   ; dos columnas, en rojo claro
	ld a,081h		;a56f
	call colorea		;a571   ; colorea
	ld a,071h		;a574   ; cian
	ld (color),a		;a576
	ld hl,00110h		;a579   ; fila 2
	ld (linea),hl		;a57c
	ld hl,0e920h		;a57f   ; los puntos
	ld (dibujo),hl		;a582
	ld hl,00028h		;a585   ; 40 lineas
	ld (alto),hl		;a588   ; se apuntan
	ld l,01eh		;a58b   ; 30 casillas
	ld (ancho),hl		;a58d
	call pinta_cuadro		;a590   ; lo pinta la biblioteca
	ld hl,00110h		;a593   ; el margen de la izquierda
	ld bc,00128h		;a596
	ld a,017h		;a599   ; los margenes, negro sobre cian
	call colorea		;a59b   ; colorea
	ld hl,01e10h		;a59e   ; y el de la derecha
	ld bc,00128h		;a5a1
	ld a,017h		;a5a4
	call colorea		;a5a6   ; colorea
	ld a,041h		;a5a9   ; azul oscuro
	ld (color),a		;a5ab
	ld hl,00138h		;a5ae   ; fila 7
	ld (linea),hl		;a5b1
	ld hl,0edd0h		;a5b4   ; los puntos
	ld (dibujo),hl		;a5b7
	ld hl,00020h		;a5ba   ; 32 lineas
	ld (alto),hl		;a5bd   ; se apuntan
	ld l,01eh		;a5c0
	ld (ancho),hl		;a5c2
	call pinta_cuadro		;a5c5   ; lo pinta la biblioteca
	ld hl,00138h		;a5c8   ; el margen de la izquierda
	ld bc,00120h		;a5cb
	ld a,017h		;a5ce
	call colorea		;a5d0   ; colorea
	ld hl,01e38h		;a5d3   ; y el de la derecha
	ld bc,00120h		;a5d6
	ld a,017h		;a5d9
	call colorea		;a5db   ; colorea
	ld a,017h		;a5de   ; negro sobre cian
	ld (color),a		;a5e0
	ld hl,00158h		;a5e3   ; fila 11
	ld (linea),hl		;a5e6
	ld hl,0f190h		;a5e9   ; los puntos
	ld (dibujo),hl		;a5ec
	ld hl,00008h		;a5ef   ; ocho lineas
	ld (alto),hl		;a5f2   ; se apuntan
	ld l,01eh		;a5f5
	ld (ancho),hl		;a5f7
	jp pinta_cuadro		;a5fa   ; lo pinta la biblioteca

; ----------------------------------------------------------------------
; EL MENU
; ----------------------------------------------------------------------
menu:
	ld a,0f1h		;a5fd   ; blanco sobre negro
	ld (color),a		;a5ff
	call borra_la_pantalla		;a602   ; borra la pantalla
	call rotulo		;a605   ; el rotulo
	ld a,007h		;a608
	ld (fila_de_la_copia_alta),a		;a60a   ; los jugadores se pintan desde la fila 7
	ld hl,00160h		;a60d   ; el fondo de abajo
	ld bc,01e60h		;a610   ; 96 lineas, 30 columnas
	ld a,017h		;a613
	call colorea		;a615   ; colorea
menu_opciones:
	ld hl,00660h		;a618   ; borra el recuadro
	ld (linea),hl		;a61b
	ld hl,00058h		;a61e   ; 88 lineas
	ld (alto),hl		;a621
	ld l,014h		;a624   ; 20 casillas
	ld (ancho),hl		;a626
	ld a,0f1h		;a629   ; blanco sobre negro
	ld (color),a		;a62b
	call borra_en_pantalla		;a62e   ; pinta ceros
	ld hl,0076eh		;a631   ; los dos jugadores que botan a los lados
	ld (pos_j1),hl		;a634   ; J1, en X = 14
	ld h,06eh		;a637
	ld (pos_j2),hl		;a639   ; J2, en X = 110
	ld hl,00c00h		;a63c   ; mirando hacia dentro
	ld (mando_j1),hl		;a63f   ; J1
	ld hl,00400h		;a642
	ld (mando_j2),hl		;a645   ; J2
	ld a,010h		;a648   ; con el balon
	ld (estado_j1),a		;a64a   ; J1
	ld (estado_j2),a		;a64d
	xor a			;a650
	ld (lado_j2),a		;a651   ; J2
	ld (borra_byte+1),a		;a654   ; se borran a negro
	inc a			;a657
	ld (lado_j1),a		;a658   ; J1 ataca a la derecha
	ld de,0a797h		;a65b   ; 1 JUGADOR
	ld hl,0080dh		;a65e   ; fila 13, columna 8
	call s_escribe_en		;a661   ; lo escribe
	ld l,00fh		;a664   ; 2 JUGADORES
	call s_escribe_en		;a666   ; lo escribe
menu_nivel:
	ld hl,00811h		;a669   ; fila 17
	ld de,0a7adh		;a66c   ; 3 NIVEL
	call s_escribe_en		;a66f   ; lo escribe
	push de			;a672
	ld de,0a7dah		;a673   ; el primero
	ld a,(nivel)		;a676   ; cual
	and 003h		;a679
	jr z,menu_escribe_nivel		;a67b   ; NOVATO
	ld de,0a7e2h		;a67d   ; el segundo
	dec a			;a680   ; AMATEUR
	jr z,menu_escribe_nivel		;a681
	ld de,0a7eah		;a683   ; NBA
menu_escribe_nivel:
	call s_escribe_seguido		;a686   ; a continuacion
	pop de			;a689
	ld l,013h		;a68a   ; 4 CAMBIAR NOMBRES
	call s_escribe_en		;a68c   ; fila 19
	ld l,015h		;a68f   ; 5 ELEGIR CONTROL
	call s_escribe_en		;a691   ; fila 21
menu_espera:
	call botan_en_el_menu		;a694   ; botan
	ld a,(04110h)		;a697   ; la tecla
	cp 035h		;a69a   ; el 5
	jp z,menu_control		;a69c
	cp 034h		;a69f   ; el 4
	jr z,menu_nombres		;a6a1
	cp 033h		;a6a3   ; el 3
	jr z,menu_cambia_nivel		;a6a5
	ld c,001h		;a6a7   ; el 1, contra el MSX
	cp 031h		;a6a9
	jr z,menu_a_jugar		;a6ab   ; el 2
	cp 032h		;a6ad
	jr nz,menu_espera		;a6af   ; otra cosa
	dec c			;a6b1
menu_a_jugar:
	ld a,c			;a6b2
	ld (contra_el_msx),a		;a6b3   ; quien lleva a J2
	and a			;a6b6   ; JUGADOR 2
	ld hl,0a7fdh		;a6b7
	jr z,menu_pon_nombre		;a6ba
	ld hl,0a7f2h		;a6bc   ; o MARTIN F.
menu_pon_nombre:
	ld de,0945fh		;a6bf   ; el rotulo de J2
	ld bc,0000ah		;a6c2   ; a su rotulo
	ldir		;a6c5
	ld a,001h		;a6c7   ; los jugadores, otra vez desde la fila 1
	ld (fila_de_la_copia_alta),a		;a6c9
	ret			;a6cc
menu_cambia_nivel:
	ld a,(nivel)		;a6cd
	inc a			;a6d0   ; 0, 1, 2 y vuelta
	cp 003h		;a6d1
	jr c,menu_guarda_nivel		;a6d3   ; aun cabe
	xor a			;a6d5
menu_guarda_nivel:
	ld (nivel),a		;a6d6
	ld a,00ah		;a6d9   ; una pausa
	call pausa		;a6db   ; espera
	jp menu_nivel		;a6de   ; y lo escribe
menu_nombres:
	ld hl,00660h		;a6e1   ; borra el recuadro
	ld (linea),hl		;a6e4
	ld hl,00050h		;a6e7
	ld (alto),hl		;a6ea
	ld l,014h		;a6ed
	ld (ancho),hl		;a6ef
	ld a,0f1h		;a6f2   ; blanco sobre negro
	ld (color),a		;a6f4
	call borra_en_pantalla		;a6f7   ; pinta ceros
	ld hl,0080eh		;a6fa   ; CAMPO IZQUIERDO
	ld de,0a808h		;a6fd   ; el rotulo
	call s_escribe_en		;a700
	ld hl,00810h		;a703   ; donde se escribe
	ld (04102h),hl		;a706
	ld hl,00009h		;a709   ; hasta nueve letras
	ld (linea),hl		;a70c   ; nueve
	call lee_texto		;a70f   ; las lee la biblioteca
	ld de,09453h		;a712   ; el nombre de J1
	call guarda_nombre		;a715   ; lo guarda
	ld hl,00812h		;a718   ; CAMPO DERECHO
	ld de,0a81ah		;a71b   ; el rotulo
	call s_escribe_en		;a71e
	ld hl,00814h		;a721   ; donde se escribe
	ld (04102h),hl		;a724
	ld hl,00009h		;a727
	ld (linea),hl		;a72a   ; nueve
	call lee_texto		;a72d
	ld de,0a7fdh		;a730   ; el del segundo jugador (contra el MSX no sale)
	call guarda_nombre		;a733   ; lo guarda
	jp menu_opciones		;a736   ; y al menu
guarda_nombre:		; DE, donde
	ld hl,04146h		;a739   ; donde deja la biblioteca lo escrito
	ld c,000h		;a73c
guarda_letra:
	ld a,(hl)			;a73e
	cp 0ffh		;a73f   ; el final
	jr z,rellena_nombre		;a741
	ld (de),a			;a743   ; se copia
	inc de			;a744
	inc hl			;a745
	inc c			;a746
	jr guarda_letra		;a747
rellena_nombre:
	ld a,c			;a749   ; vacio: se queda el que habia
	and a			;a74a
	ret z			;a74b
	sub 009h		;a74c   ; las que faltan
	ret z			;a74e   ; las nueve
	neg		;a74f
	ex de,hl			;a751
rellena_blanco:
	ld (hl),020h		;a752   ; un blanco
	inc hl			;a754
	dec a			;a755
	jr nz,rellena_blanco		;a756
	ret			;a758
menu_control:
	call u_menu_de_control		;a759   ; las teclas
	jp menu_opciones		;a75c
colorea:		; HL, fila x 8 y columna; B, columnas; C, lineas; A, el color
	ld (color),a		;a75f
	ld (linea),hl		;a762   ; donde
	ld h,000h		;a765
	ld l,c			;a767
	ld (alto),hl		;a768   ; las lineas
	ld l,b			;a76b
	ld (ancho),hl		;a76c   ; las columnas
	ld hl,00118h		;a76f   ; solo la mitad de la rutina de la biblioteca que colorea
	ld (0d277h),hl		;a772   ; se cambia un call de dentro
	call pinta_cuadro		;a775   ; y se llama
	ld hl,088cdh		;a778
	ld (0d277h),hl		;a77b   ; y se deja como estaba
	ret			;a77e
botan_en_el_menu:
	call lee_la_pantalla		;a77f   ; lo que hay en la pantalla
	ld de,00901h		;a782
	call borra_un_jugador		;a785   ; borra a J1
	ld de,0091ah		;a788
	call borra_un_jugador		;a78b   ; y a J2
	call s_pinta_j1		;a78e   ; J1
	call s_pinta_j2		;a791   ; y J2
	jp a_la_pantalla		;a794   ; a la VRAM

; ----------------------------------------------------------------------
; DATOS texto_jugadores: 1 JUGADOR y 2 JUGADORES
;   0xa797..0xa7ad  (22 bytes)
DATA_texto_jugadores:
	defb 031h,020h,04ah,055h,047h,041h,044h,04fh,052h,0ffh,032h,020h,04ah,055h,047h,041h	; a797  1 JUGADOR.2 JUGA
	defb 044h,04fh,052h,045h,053h,0ffh	; a7a7

; ----------------------------------------------------------------------
; DATOS texto_opciones: 3 NIVEL, 4 CAMBIAR NOMBRES y 5 ELEGIR CONTROL
;   0xa7ad..0xa7da  (45 bytes)
DATA_texto_opciones:
	defb 033h,020h,04eh,049h,056h,045h,04ch,020h,0ffh,034h,020h,043h,041h,04dh,042h,049h	; a7ad  3 NIVEL .4 CAMBI
	defb 041h,052h,020h,04eh,04fh,04dh,042h,052h,045h,053h,0ffh,035h,020h,045h,04ch,045h	; a7bd  AR NOMBRES.5 ELE
	defb 047h,049h,052h,020h,020h,043h,04fh,04eh,054h,052h,04fh,04ch,0ffh	; a7cd  GIR  CONTROL.

; ----------------------------------------------------------------------
; DATOS texto_niveles: NOVATO, AMATEUR y NBA
;   0xa7da..0xa7f2  (24 bytes)
DATA_texto_niveles:
	defb 04eh,04fh,056h,041h,054h,04fh,020h,0ffh,041h,04dh,041h,054h,045h,055h,052h,0ffh	; a7da  NOVATO .AMATEUR.
	defb 04eh,042h,041h,020h,020h,020h,020h,0ffh	; a7ea  NBA    .

; ----------------------------------------------------------------------
; DATOS texto_segundo: MARTIN F. y JUGADOR 2
;   0xa7f2..0xa808  (22 bytes)
DATA_texto_segundo:
	defb 04dh,041h,052h,054h,049h,04eh,020h,046h,02eh,020h,0ffh,04ah,055h,047h,041h,044h	; a7f2  MARTIN F. .JUGAD
	defb 04fh,052h,020h,032h,020h,0ffh	; a802

; ----------------------------------------------------------------------
; DATOS texto_campos: CAMPO IZQUIERDO y CAMPO DERECHO
;   0xa808..0xa82c  (36 bytes)
DATA_texto_campos:
	defb 043h,041h,04dh,050h,04fh,020h,049h,05ah,051h,055h,049h,045h,052h,044h,04fh,03ah	; a808  CAMPO IZQUIERDO:
	defb 020h,0ffh,043h,041h,04dh,050h,04fh,020h,020h,020h,044h,045h,052h,045h,043h,048h	; a818   .CAMPO   DERECH
	defb 04fh,03ah,020h,0ffh	; a828

; ======================================================================
; CODIGO 0xa82c..0xa9c7  (411 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; LA REPETICION DEL MATE. Con las ultimas catorce vueltas grabadas (79 bytes cada una) vuelve a pintar la jugada y ensenia media pista al
; doble de tamanio: cada punto, cuatro.
; ----------------------------------------------------------------------
repite_ampliado:
	call apaga		;a82c   ; apaga la pantalla
	ld hl,00000h		;a82f   ; la grada, negro sobre blanco
	ld bc,02070h		;a832   ; 112 lineas
	ld a,01fh		;a835
	call colorea		;a837   ; colorea
	ld hl,00840h		;a83a   ; los anuncios, sobre amarillo
	ld bc,01820h		;a83d   ; 32 lineas, 24 columnas
	ld a,(pitado)		;a840   ; que mitad
	bit 7,a		;a843
	jr z,repeticion_colores		;a845   ; J2: la mitad izquierda
	ld h,000h		;a847
repeticion_colores:
	ld a,01ah		;a849
	call colorea		;a84b   ; colorea
	ld hl,00070h		;a84e   ; el suelo, sobre cian
	ld bc,02050h		;a851   ; 80 lineas
	ld a,017h		;a854
	call colorea		;a856   ; colorea
	ld hl,0de93h		;a859   ; desde la primera grabada
	ld (puntero_repeticion),hl		;a85c   ; el puntero de la repeticion
	ld hl,093ebh		;a85f   ; guarda la de verdad
	ld de,0de44h		;a862   ; al final de las grabadas
	ld bc,0004fh		;a865   ; las fichas
	ldir		;a868
	xor a			;a86a   ; la R, apagada
	ld (r_encendida),a		;a86b
	inc a			;a86e   ; para que no cuente nada
	ld (en_repeticion),a		;a86f   ; la biblioteca no cuenta puntos
	ld a,(pitado)		;a872   ; quien hizo el mate
	ld (lado_de_la_repeticion),a		;a875   ; para la R
	bit 7,a		;a878
	ld hl,00000h		;a87a   ; la mitad izquierda
	jr z,repeticion_mitad		;a87d
	ld l,010h		;a87f   ; o la derecha
repeticion_mitad:
	ld (0a8f9h),hl		;a881   ; dentro del ld de 0xA8F8
	call lee_la_grabacion		;a884   ; la primera vuelta
	call pista_limpia		;a887   ; la pista
	call s_pinta_por_orden		;a88a   ; los jugadores y el balon
	call amplia		;a88d   ; la ampliacion
	call enciende		;a890   ; enciende la pantalla
repeticion_bucle:
	ld a,(repeticion)		;a893   ; 1: no quedan
	dec a			;a896
	ld a,00ah		;a897   ; una pausa larga
	jr z,repeticion_acaba		;a899
	call lee_la_grabacion		;a89b   ; la siguiente vuelta
	call pista_limpia		;a89e   ; la pista
	call s_pinta_por_orden		;a8a1   ; los jugadores y el balon
	call pinta_la_r		;a8a4   ; la R parpadea
	call amplia		;a8a7   ; y la ampliacion a la VRAM
	ld a,(04110h)		;a8aa   ; la barra espaciadora
	sub 020h		;a8ad   ; la corta
	jr nz,repeticion_bucle		;a8af
	ld (repeticion),a		;a8b1   ; cero: se ha visto
	inc a			;a8b4
repeticion_acaba:
	ld hl,0de44h		;a8b5   ; la de verdad vuelve a su sitio
	ld de,093ebh		;a8b8   ; de donde se guardo
	ld bc,0004fh		;a8bb
	ldir		;a8be
	call pausa		;a8c0   ; la pausa
	xor a			;a8c3
	ld (en_repeticion),a		;a8c4   ; todo normal
	ret			;a8c7
pinta_la_r:
	ld a,(r_encendida)		;a8c8
	inc a			;a8cb
	and 001h		;a8cc   ; una vez si y otra no
	ld (r_encendida),a		;a8ce   ; para la proxima
	ret z			;a8d1
	ld bc,00003h		;a8d2   ; en la esquina de fuera
	ld a,(lado_de_la_repeticion)		;a8d5   ; que mitad
	bit 7,a		;a8d8
	jr z,pinta_la_r_aqui		;a8da   ; la izquierda
	ld c,01ch		;a8dc   ; la columna 28
pinta_la_r_aqui:
	ld de,01e4fh		;a8de   ; la R del juego de letras de la BIOS
	ld hl,0c398h		;a8e1   ; fila 8 de la copia
	add hl,bc			;a8e4
	ld bc,00820h		;a8e5   ; ocho lineas
pinta_la_r_linea:
	ld a,(de)			;a8e8
	cpl			;a8e9   ; en negro
	ld (hl),a			;a8ea
	inc de			;a8eb
	ld a,b			;a8ec
	ld b,000h		;a8ed   ; 32 bytes por linea
	add hl,bc			;a8ef
	ld b,a			;a8f0
	djnz pinta_la_r_linea		;a8f1
	ret			;a8f3
amplia:
	ld iy,0c398h		;a8f4   ; desde la linea 8 de la copia
	ld de,00000h		;a8f8   ; la mitad que toque (se escribe aqui)
	add iy,de		;a8fb
	ld hl,00000h		;a8fd   ; linea 0 de la pantalla
amplia_linea:
	push hl			;a900
	ld b,010h		;a901   ; 16 bytes de ancho
amplia_byte:
	ld a,(iy+000h)		;a903
	ld d,001h		;a906   ; cada bit sale dos veces: medio byte por vuelta
amplia_alto:
	rlca			;a908
	rl d		;a909
	bit 0,d		;a90b
	jr z,amplia_alto_dobla		;a90d
	scf			;a90f
amplia_alto_dobla:
	rl d		;a910
	jr nc,amplia_alto		;a912
	ld e,001h		;a914   ; y el otro medio
amplia_bajo:
	rlca			;a916
	rl e		;a917
	bit 0,e		;a919
	jr z,amplia_bajo_dobla		;a91b
	scf			;a91d
amplia_bajo_dobla:
	rl e		;a91e
	jr nc,amplia_bajo		;a920
	ld a,d			;a922
	call pon_dos_lineas		;a923   ; las dos casillas
	ld a,e			;a926
	call pon_dos_lineas		;a927
	inc iy		;a92a   ; el siguiente byte
	djnz amplia_byte		;a92c
	ld de,00010h		;a92e   ; la otra mitad de la linea no se ve
	add iy,de		;a931
	pop hl			;a933
	inc h			;a934   ; dos lineas de pantalla por cada una
	inc h			;a935
	ld a,h			;a936
	cp 0c0h		;a937   ; hasta la 192
	jr c,amplia_linea		;a939   ; otra linea
	ret			;a93b
pon_dos_lineas:
	push af			;a93c
	ld a,h			;a93d   ; linea dentro del caracter
	and 007h		;a93e
	ld c,a			;a940
	ld a,l			;a941   ; columna
	rlca			;a942
	rlca			;a943
	rlca			;a944   ; mas la linea
	or c			;a945
	di			;a946
	out (099h),a		;a947
	ld a,h			;a949   ; fila
	srl a		;a94a
	srl a		;a94c
	srl a		;a94e   ; entre ocho
	or 040h		;a950
	out (099h),a		;a952
	ei			;a954
	pop af			;a955
	out (098h),a		;a956   ; dos veces, una debajo de otra
	push af			;a958
	pop af			;a959
	out (098h),a		;a95a   ; la segunda
	inc l			;a95c
	ret			;a95d
empieza_a_grabar:
	xor a			;a95e
	ld (repeticion),a		;a95f
	ld hl,0de93h		;a962   ; vuelve al principio
	ld (puntero_repeticion),hl		;a965
	ret			;a968
graba:
	ld a,(pitado)		;a969
	and a			;a96c
	ret nz			;a96d   ; con algo pitado, no
	ld de,(puntero_repeticion)		;a96e   ; donde toca
	ld hl,093ebh		;a972   ; los 79 bytes de la partida
	ld bc,0004fh		;a975
	ldir		;a978
	ld hl,0e2e5h		;a97a   ; sitio para quince vueltas
	sbc hl,de		;a97d
	jr nc,graba_guarda		;a97f   ; aun cabe
	ld de,0de93h		;a981   ; se tira la primera
	ld hl,0dee2h		;a984   ; y las demas se corren
	ld bc,00452h		;a987
	ldir		;a98a
graba_guarda:
	ld (puntero_repeticion),de		;a98c
	ret			;a990
lee_la_grabacion:
	ld hl,(puntero_repeticion)		;a991   ; por donde va
	ld de,093ebh		;a994   ; a la partida
	ld bc,0004fh		;a997
	ldir		;a99a
	ld (puntero_repeticion),hl		;a99c   ; para la siguiente
	ex de,hl			;a99f   ; si queda otra
	ld hl,0e2e5h		;a9a0   ; lo ultimo grabado
	scf			;a9a3
	sbc hl,de		;a9a4
	ret nc			;a9a6
	ld a,001h		;a9a7   ; no
	ld (repeticion),a		;a9a9   ; no queda nada
	ret			;a9ac
bocina:		; Al acabar una parte; el altavoz del teclado
	di			;a9ad
	ld e,096h		;a9ae   ; 150 medias ondas
	xor a			;a9b0
bocina_onda:
	push af			;a9b1
	call 00135h		;a9b2   ; BIOS CHGSND - Alternates the 1-bit sound port status | el altavoz
	pop af			;a9b5
	xor 010h		;a9b6   ; arriba o abajo
	ld d,a			;a9b8
	ld bc,002bch		;a9b9   ; 700 vueltas
bocina_espera:
	dec bc			;a9bc
	ld a,b			;a9bd
	or c			;a9be
	jr nz,bocina_espera		;a9bf
	ld a,d			;a9c1
	dec e			;a9c2   ; otra
	jr nz,bocina_onda		;a9c3
	ei			;a9c5
	ret			;a9c6

; ----------------------------------------------------------------------
; DATOS resto_2: Restos: 0xA9C7-0xA9E9 es la rutina de grabar de una version
;   anterior y lo demas, trozos de dibujos. Nadie llega aqui
;   0xa9c7..0xaa7c  (181 bytes)
DATA_resto_2:
	defb 03ah,000h,094h,0a7h,0c0h,0edh,05bh,0d4h,093h,021h,0ebh,093h,001h,04fh,000h,0edh	; a9c7  :.....[..!...O..
	defb 0b0h,021h,0e5h,0e2h,0edh,052h,030h,00bh,011h,093h,0deh,021h,0e2h,0deh,001h,052h	; a9d7  .!...R0....!...R
	defb 004h,0edh,0b0h,0edh,053h,0d4h,070h,060h,0ffh,080h,01fh,000h,00fh,080h,0ffh,0f0h	; a9e7  ....S.p`........
	defb 07fh,028h,006h,000h,000h,000h,0ffh,0ffh,0ffh,000h,0e0h,000h,0ffh,01fh,0ffh,003h	; a9f7  .(..............
	defb 090h,000h,0fch,00fh,0ffh,004h,050h,000h,0f8h,00fh,0ffh,00bh,03eh,000h,0f0h,001h	; aa07  ......P.....>...
	defb 0ffh,00ch,0bfh,000h,0f3h,000h,0ffh,001h,09fh,000h,0feh,000h,0ffh,001h,093h,080h	; aa17  ................
	defb 0feh,000h,07fh,001h,099h,000h,0feh,000h,0ffh,001h,09ah,000h,0feh,001h,0ffh,001h	; aa27  ................
	defb 091h,000h,0feh,000h,0ffh,001h,091h,000h,0feh,000h,0ffh,001h,02eh,000h,0feh,001h	; aa37  ................
	defb 0ffh,001h,021h,000h,0feh,000h,0ffh,002h,020h,080h,0fch,000h,07fh,002h,030h,080h	; aa47  ..!..... .....0.
	defb 0fch,000h,07fh,002h,03fh,000h,0fch,000h,0ffh,001h,0cah,000h,0feh,001h,0ffh,001h	; aa57  ....?...........
	defb 002h,000h,0feh,001h,0ffh,001h,004h,000h,0feh,003h,0ffh,000h,084h,000h,0ffh,003h	; aa67  ................
	defb 0ffh,000h,0fch,018h,06fh	; aa77

; ======================================================================
; CODIGO 0xaa7c..0xaa82  (6 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; LA MUSICA Y LOS RUIDOS. 0xAA7C pone una musica (0xD098, su lista; 0xAA82, 0 si se repite); 0xAA80, un ruido en el canal C del
; PSG (0xD09A, el ruido; 0xAA83, vueltas entre paso y paso).
; Una musica es una lista de compases de ocho bytes: la melodia de cada canal (0, callado) y la tabla de volumenes; acaba en FFFF.
; Una melodia son notas de tres bytes, duracion en interrupciones y periodo (0, silencio); detras de la ultima va un 0xFF, y la
; voz que llega antes al suyo acaba el compas sin tocar esa ultima.
; ----------------------------------------------------------------------
pon_musica:
	jr $+9		;aa7c
calla_la_musica:		; No la usa nadie
	jr $+89		;aa7e
pon_ruido:
	jr $+112		;aa80

; ----------------------------------------------------------------------
; DATOS vars_ruido
;   0xaa82..0xaa85  (3 bytes)
musica_una_vez:
	defb 000h	; aa82
velocidad_del_ruido:
	defb 005h	; aa83
ruido_sagrado:
	defb 000h	; aa84

; ======================================================================
; CODIGO 0xaa85..0xab23  (158 bytes)
; ======================================================================


musica_desde_el_principio:
	ld hl,(linea)		;aa85   ; la lista
	di			;aa88   ; que no la pillen a medias
	ld (principio_de_la_lista),hl		;aa89   ; donde empieza la lista
musica_compas:
	ld (siguiente_en_la_lista),hl		;aa8c
siguiente_compas:
	ld hl,(siguiente_en_la_lista)		;aa8f   ; por donde va
	ld iy,0ac09h		;aa92   ; las fichas de los tres canales
	ld b,003h		;aa96   ; tres canales
compas_canal:
	ld (iy+000h),000h		;aa98   ; el volumen, desde el principio
	ld (iy+001h),000h		;aa9c
	ld e,(hl)			;aaa0   ; la melodia de este canal
	inc hl			;aaa1
	ld d,(hl)			;aaa2
	inc hl			;aaa3
	ld a,e			;aaa4
	and d			;aaa5   ; si es FFFF
	cp 0ffh		;aaa6
	jr nz,compas_apunta		;aaa8
	ld a,(musica_una_vez)		;aaaa   ; se acaba la lista
	or a			;aaad   ; una sola vez
	ld a,000h		;aaae
	ld (musica_una_vez),a		;aab0
	jr nz,solo_ruidos		;aab3
	ld hl,(principio_de_la_lista)		;aab5   ; o se repite
	jr musica_compas		;aab8   ; otra vuelta
compas_apunta:
	ld (iy+002h),e		;aaba   ; su melodia
	ld (iy+003h),d		;aabd
	ld de,00008h		;aac0   ; el canal siguiente
	add iy,de		;aac3
	djnz compas_canal		;aac5
	ld e,(hl)			;aac7   ; la tabla de volumenes
	inc hl			;aac8
	ld d,(hl)			;aac9
	inc hl			;aaca   ; para el proximo compas
	ld (siguiente_en_la_lista),hl		;aacb   ; el proximo
	ld hl,0ac25h		;aace
	ex de,hl			;aad1
	ld bc,0001eh		;aad2   ; treinta bytes
	ldir		;aad5   ; a su sitio
musica_en_marcha:
	ld hl,0ab28h		;aad7   ; toca la musica y los ruidos
pon_gancho:
	di			;aada
	ld a,007h		;aadb   ; el mezclador
	ld c,0b8h		;aadd   ; tres tonos, sin ruido
	call psg		;aadf   ; al PSG
	xor a			;aae2
	ld (ruido_sonando),a		;aae3   ; el ruido que hubiera, fuera
	ld (gancho_de_la_musica),hl		;aae6   ; la primera llamada de la interrupcion
	jr psg_en_silencio		;aae9
solo_ruidos:
	ld hl,0ab83h		;aaeb   ; solo los ruidos
	jr pon_gancho		;aaee
empieza_un_ruido:
	ld hl,(melodia_canal_2)		;aaf0   ; si suena la melodia del segundo canal
	ld a,h			;aaf3
	or l			;aaf4
	ret nz			;aaf5   ; no se oye el ruido
	ld a,(ruido_sonando)		;aaf6   ; ya hay otro
	or a			;aaf9
	jr z,ruido_nuevo		;aafa   ; no hay
	ld a,(ruido_sagrado)		;aafc   ; y es de los que no se cortan
	or a			;aaff
	ret nz			;ab00
ruido_nuevo:
	ld hl,(dibujo)		;ab01
	di			;ab04
	ld (ruido_puntero),hl		;ab05   ; donde empieza
	ld hl,00001h		;ab08   ; en marcha, sin espera
	ld (ruido_sonando),hl		;ab0b
	ld a,009h		;ab0e   ; el volumen del segundo canal, por envolvente
	ld c,010h		;ab10   ; el volumen, por envolvente
	call psg		;ab12
	ld a,006h		;ab15   ; el tono del ruido, el mas grave
	ld c,01fh		;ab17   ; al PSG
	call psg		;ab19
	ei			;ab1c
	ret			;ab1d
psg_en_silencio:
	call 00090h		;ab1e   ; BIOS GICINI - Initialises PSG and sets initial value for the PLAY statement
	ei			;ab21
	ret			;ab22

; ----------------------------------------------------------------------
; DATOS resto_3: Restos de una version anterior
;   0xab23..0xab28  (5 bytes)
DATA_resto_3:
	defb 00eh,000h,0c3h,0ffh,0abh	; ab23

; ======================================================================
; CODIGO 0xab28..0xac05  (221 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; LA INTERRUPCION: primero la musica, canal a canal, y despues el ruido.
; ----------------------------------------------------------------------
toca_la_musica:
	ld iy,0ac09h		;ab28   ; las fichas de los canales
	ld b,003h		;ab2c   ; tres canales
toca_un_canal:
	push bc			;ab2e
	ld l,(iy+002h)		;ab2f   ; su melodia
	ld h,(iy+003h)		;ab32
	ld a,h			;ab35   ; no tiene
	or l			;ab36   ; callado
	jr z,canal_siguiente		;ab37
	ld a,(iy+001h)		;ab39   ; lo que le queda a la nota
	or a			;ab3c
	jr z,nota_nueva		;ab3d
	dec (iy+001h)		;ab3f   ; una interrupcion menos
	jr nota_suena		;ab42
nota_nueva:
	ld a,(hl)			;ab44   ; la duracion
	dec a			;ab45
	ld (iy+001h),a		;ab46
	ld (iy+000h),0ffh		;ab49   ; el volumen vuelve a empezar
	inc hl			;ab4d
	ld d,(iy+006h)		;ab4e   ; el registro del tono
	call psg_dos_registros		;ab51   ; lo escribe
	ld a,(hl)			;ab54   ; 0xFF detras: se acaba el compas
	cp 0ffh		;ab55
	jr nz,nota_guarda		;ab57   ; aun no
	xor a			;ab59
	ld (0ab21h),a		;ab5a   ; (0xAB21 no lo lee nadie)
	call siguiente_compas		;ab5d   ; el siguiente
	ld a,0fbh		;ab60   ; (ni esto)
	ld (0ab21h),a		;ab62
	pop bc			;ab65
	jr toca_el_ruido		;ab66   ; y los ruidos
nota_guarda:
	ld (iy+002h),l		;ab68
	ld (iy+003h),h		;ab6b
nota_suena:
	ld a,(iy+000h)		;ab6e   ; por donde va el volumen
	cp 009h		;ab71   ; nueve es el ultimo
	jr z,nota_volumen		;ab73
	inc (iy+000h)		;ab75   ; un paso mas
nota_volumen:
	call escribe_volumen		;ab78   ; al PSG
canal_siguiente:
	ld de,00008h		;ab7b   ; la ficha siguiente
	add iy,de		;ab7e
	pop bc			;ab80
	djnz toca_un_canal		;ab81
toca_el_ruido:
	ld a,(ruido_sonando)		;ab83   ; hay ruido
	or a			;ab86
	ret z			;ab87   ; no hay
	ld a,(ruido_espera)		;ab88   ; espera
	or a			;ab8b
	jr z,ruido_paso		;ab8c
	dec a			;ab8e   ; una menos
	ld (ruido_espera),a		;ab8f
	ret			;ab92
ruido_paso:
	ld a,(velocidad_del_ruido)		;ab93   ; las vueltas entre pasos
	ld (ruido_espera),a		;ab96   ; otra vez a esperar
	ld hl,(ruido_puntero)		;ab99
	ld a,(hl)			;ab9c   ; 0xFF: se acabo
	cp 0ffh		;ab9d
	jr nz,ruido_lee		;ab9f
	xor a			;aba1
	ld (ruido_sonando),a		;aba2   ; callado
	ld c,000h		;aba5
	jr ruido_volumen		;aba7
ruido_lee:
	ld d,a			;aba9
	bit 2,d		;abaa   ; bit 2: con el generador de ruido
	jr z,ruido_solo_tono		;abac
	ld c,0a8h		;abae   ; tono en dos canales y ruido en uno
	jr ruido_mezcla		;abb0
ruido_solo_tono:
	ld c,0b8h		;abb2
ruido_mezcla:
	ld a,007h		;abb4
	call psg		;abb6   ; al PSG
	inc hl			;abb9
	ld c,(hl)			;abba   ; el periodo
	inc hl			;abbb
	ld (ruido_puntero),hl		;abbc   ; el proximo paso
	ld a,002h		;abbf   ; en el segundo canal
	push af			;abc1
	call psg		;abc2   ; la parte baja
	ld a,d			;abc5
	and 003h		;abc6   ; los dos bits de arriba
	ld c,a			;abc8
	pop af			;abc9
	inc a			;abca
	call psg		;abcb   ; la parte alta
	ld c,d			;abce   ; y el volumen, en los cuatro altos
	srl c		;abcf
	srl c		;abd1
	srl c		;abd3
	srl c		;abd5
ruido_volumen:
	ld a,009h		;abd7
	jr psg		;abd9   ; al PSG
psg_dos_registros:
	ld a,d			;abdb
	ld c,(hl)			;abdc
	inc hl			;abdd
	call psg		;abde   ; la parte baja
	ld a,d			;abe1
	inc a			;abe2
	ld c,(hl)			;abe3
	inc hl			;abe4
	jr psg		;abe5   ; la parte alta
escribe_volumen:
	ld c,000h		;abe7
	dec hl			;abe9   ; el periodo de la nota
	ld a,(hl)			;abea
	dec hl			;abeb
	or (hl)			;abec
	jr z,escribe_registro		;abed   ; silencio
	ld e,(iy+000h)		;abef   ; por donde va
	ld d,000h		;abf2   ; la tabla de volumenes
	ld l,(iy+004h)		;abf4
	ld h,(iy+005h)		;abf7
	add hl,de			;abfa
	ld c,(hl)			;abfb   ; el volumen
escribe_registro:
	ld a,(iy+007h)		;abfc
psg:		; A, el registro; C, el valor
	ld e,c			;abff
	call 00093h		;ac00   ; BIOS WRTPSG - Writes data to PSG-register | la BIOS lo escribe
	di			;ac03
	ret			;ac04

; ----------------------------------------------------------------------
; DATOS vars_musica
;   0xac05..0xac09  (4 bytes)
siguiente_en_la_lista:
	defb 000h,000h	; ac05
principio_de_la_lista:
	defb 000h,000h	; ac07

; ----------------------------------------------------------------------
; DATOS fichas_canales: Tres canales de ocho bytes: paso del volumen, lo que
;   queda de nota, melodia, tabla de volumenes, registro del tono y del
;   volumen
;   0xac09..0xac21  (24 bytes)
DATA_fichas_canales:
	defb 000h,000h,000h,000h,025h,0ach,000h,008h	; ac09  ....%...
	defb 000h,000h	; ac11
melodia_canal_2:
	defb 000h,000h,02fh,0ach,002h,009h,000h,000h	; ac13  ../.....
	defb 000h,000h,039h,0ach,004h,00ah	; ac1b

; ----------------------------------------------------------------------
; DATOS vars_ruido_2
;   0xac21..0xac25  (4 bytes)
ruido_sonando:
	defb 000h	; ac21
ruido_espera:
	defb 000h	; ac22
ruido_puntero:
	defb 000h,000h	; ac23

; ----------------------------------------------------------------------
; DATOS volumenes: Las tres tablas de volumenes que se usan ahora (diez bytes
;   cada una)
;   0xac25..0xac44  (31 bytes)
DATA_volumenes:
	defb 00dh,00ch,00bh,00ah,009h,008h,007h,006h,005h,004h	; ac25  ..........
	defb 00dh,00ch,00bh,00ah,009h,008h,007h,006h,005h,004h	; ac2f  ..........
	defb 00dh,00ch,00bh,00ah,009h,008h,007h,006h,005h,004h	; ac39  ..........
	defb 0c9h	; ac43

; ======================================================================
; CODIGO 0xac44..0xac4d  (9 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ELEGIR CONTROL
; ----------------------------------------------------------------------
u_teclas_de_fabrica:
	jp teclas_de_fabrica		;ac44
u_menu_de_control:
	jp menu_de_control		;ac47
u_lee_los_teclados:
	jp lee_los_teclados		;ac4a

; ----------------------------------------------------------------------
; DATOS vars_mandos: Lo que piden J1 y J2, y la tecla de pausa
;   0xac4d..0xac50  (3 bytes)
tecla_j1:
	defb 000h	; ac4d
tecla_j2:
	defb 000h	; ac4e
tecla_de_pausa:
	defb 000h	; ac4f

; ======================================================================
; CODIGO 0xac50..0xae0f  (447 bytes)
; ======================================================================


menu_de_control:
	ld hl,00660h		;ac50   ; borra el recuadro
	ld (linea),hl		;ac53
	ld hl,00058h		;ac56   ; 88 lineas
	ld (alto),hl		;ac59
	ld l,014h		;ac5c   ; 20 casillas
	ld (ancho),hl		;ac5e
	ld a,0f1h		;ac61   ; blanco sobre negro
	ld (color),a		;ac63
	call borra_cuadro		;ac66   ; borra
control_escribe:
	ld a,0a1h		;ac69   ; amarillo
	ld (color),a		;ac6b
	ld hl,00a0dh		;ac6e   ; fila 13, columna 10
	ld de,0ae77h		;ac71   ; JUGADOR 1
	call escribe_en_bios		;ac74   ; lo escribe
	ld a,031h		;ac77
	ld b,a			;ac79
	rst 18h			;ac7a
	ld a,(j1_de_fabrica)		;ac7b   ; en blanco o en verde, el elegido
	inc l			;ac7e
	call escribe_opcion		;ac7f   ; 1 TECLADO
	ld a,(j1_redefinido)		;ac82   ; el otro
	inc b			;ac85
	inc l			;ac86
	call escribe_opcion		;ac87   ; 2 REDEFINIR
	ld a,0a1h		;ac8a   ; amarillo
	ld (color),a		;ac8c
	inc l			;ac8f
	inc l			;ac90
	ld de,0ae77h		;ac91   ; el mismo rotulo
	call escribe_en_bios		;ac94   ; lo escribe
	ld a,032h		;ac97   ; JUGADOR 2
	rst 18h			;ac99
	ld a,(j2_de_fabrica)		;ac9a
	inc b			;ac9d
	inc l			;ac9e
	call escribe_opcion		;ac9f   ; 3 TECLADO
	ld a,(j2_redefinido)		;aca2   ; el otro
	inc b			;aca5
	inc l			;aca6
	call escribe_opcion		;aca7   ; 4 REDEFINIR
	ld a,0f1h		;acaa   ; blanco
	ld (color),a		;acac
	inc l			;acaf
	inc l			;acb0
	ld de,0ae92h		;acb1   ; 0 MENU
	call escribe_en_bios		;acb4   ; lo escribe
control_espera:
	call espera_tecla		;acb7   ; espera una tecla
	cp 030h		;acba
	jr c,control_espera		;acbc
	jp z,pitido		;acbe   ; el 0: vuelve al menu
	cp 035h		;acc1
	jr nc,control_espera		;acc3   ; solo del 1 al 4
	push af			;acc5
	call pitido		;acc6   ; un pitido
	pop af			;acc9
	cp 031h		;acca
	jr z,control_fabrica_j1		;accc   ; 1
	cp 033h		;acce
	jp z,control_fabrica_j2		;acd0   ; 3
	cp 034h		;acd3
	jr z,control_redefine_j2		;acd5   ; 4
	ld a,031h		;acd7   ; 2: pregunta las teclas de J1
	call pregunta_teclas		;acd9   ; las pide
	ld ix,0ae5dh		;acdc   ; donde se guardan
	call pon_teclas_pedidas		;ace0   ; las pone
	ld hl,00100h		;ace3   ; la segunda opcion
	jr control_marca_j1		;ace6
control_redefine_j2:
	ld a,032h		;ace8
	call pregunta_teclas		;acea   ; las pide
	ld ix,0ae6dh		;aced   ; donde se guardan
	call pon_teclas_pedidas		;acf1   ; las pone
	ld hl,00100h		;acf4   ; la segunda opcion
	jr control_marca_j2		;acf7
control_fabrica_j1:
	call teclas_fabrica_j1		;acf9   ; las pone
	ld hl,00001h		;acfc   ; la primera opcion
control_marca_j1:
	ld (j1_de_fabrica),hl		;acff
	jp control_escribe		;ad02   ; y lo vuelve a escribir
control_fabrica_j2:
	call teclas_fabrica_j2		;ad05   ; las pone
	ld hl,00001h		;ad08   ; la primera opcion
control_marca_j2:
	ld (j2_de_fabrica),hl		;ad0b
	jp control_escribe		;ad0e   ; y lo vuelve a escribir
pregunta_teclas:		; A, el numero del jugador
	push af			;ad11
	ld hl,00960h		;ad12   ; borra el recuadro
	ld (linea),hl		;ad15
	ld hl,00058h		;ad18
	ld (alto),hl		;ad1b
	ld l,00eh		;ad1e
	ld (ancho),hl		;ad20
	call borra_cuadro		;ad23   ; borra
	ld hl,0ae0fh		;ad26   ; las seis, por preguntar
	ld de,0ae10h		;ad29
	ld bc,00005h		;ad2c
	ld (hl),0ffh		;ad2f
	ldir		;ad31
	ld a,0a1h		;ad33   ; el titulo
	ld (color),a		;ad35
	ld hl,00a0dh		;ad38
	ld de,0ae77h		;ad3b
	call escribe_en_bios		;ad3e   ; lo escribe
	pop af			;ad41
	rst 18h			;ad42
	ld a,0f1h		;ad43   ; blanco
	ld (color),a		;ad45
	ld ix,0ae0fh		;ad48   ; donde se van guardando
	ld bc,0ae0fh		;ad4c   ; donde se guardan
	ld de,0ae99h		;ad4f   ; los rotulos, seguidos
	ld hl,0090fh		;ad52   ; fila 15, columna 9
	call pregunta_una		;ad55   ; ARRIBA
	inc l			;ad58
	call pregunta_una		;ad59   ; ABAJO
	inc l			;ad5c
	call pregunta_una		;ad5d   ; IZQUIERDA
	inc l			;ad60
	call pregunta_una		;ad61   ; DERECHA
	inc l			;ad64
	inc l			;ad65
	call pregunta_una		;ad66   ; FUNCION
	inc l			;ad69
	call pregunta_una		;ad6a   ; PAUSA
espera_que_suelte:
	call espera_tecla		;ad6d   ; espera una tecla que no sea un numero
	cp 030h		;ad70
	jr c,borra_recuadro		;ad72
	cp 03ah		;ad74
	jr c,espera_que_suelte		;ad76
borra_recuadro:
	ld hl,00860h		;ad78
	ld (linea),hl		;ad7b
	ld hl,00058h		;ad7e
	ld (alto),hl		;ad81
	ld l,011h		;ad84
	ld (ancho),hl		;ad86
	jp borra_cuadro		;ad89   ; borra
pregunta_una:
	call escribe_en_bios		;ad8c
	jr pregunta_otra_vez		;ad8f
tecla_repetida:
	di			;ad91
	push bc			;ad92   ; el zumbido de tecla ya usada
	push hl			;ad93
	ld l,04bh		;ad94
	xor a			;ad96
zumbido_onda:
	push af			;ad97
	call 00135h		;ad98   ; BIOS CHGSND - Alternates the 1-bit sound port status
	ld bc,002bch		;ad9b
zumbido_espera:
	dec bc			;ad9e
	ld a,b			;ad9f
	or c			;ada0
	jr nz,zumbido_espera		;ada1
	pop af			;ada3
	xor 001h		;ada4
	dec l			;ada6
	jr nz,zumbido_onda		;ada7
	pop hl			;ada9
	pop bc			;adaa
	ei			;adab
pregunta_otra_vez:
	push de			;adac
	push bc			;adad
	push hl			;adae
	call espera_tecla_nueva		;adaf   ; espera una tecla
	pop hl			;adb2
	pop bc			;adb3
	pop de			;adb4
	cp (ix+000h)		;adb5   ; si ya se ha elegido para otra cosa
	jr z,tecla_repetida		;adb8   ; no vale
	cp (ix+001h)		;adba
	jr z,tecla_repetida		;adbd
	cp (ix+002h)		;adbf
	jr z,tecla_repetida		;adc2
	cp (ix+003h)		;adc4
	jr z,tecla_repetida		;adc7
	cp (ix+004h)		;adc9
	jr z,tecla_repetida		;adcc
	cp (ix+005h)		;adce
	jr z,tecla_repetida		;add1
	ld (bc),a			;add3   ; se guarda
	inc bc			;add4
	push de			;add5
	push bc			;add6
	ld de,0aee1h		;add7   ; O.K.
	call escribe_bios		;adda   ; O.K. detras
	pop bc			;addd
	pop de			;adde
pitido:
	push bc			;addf
	di			;ade0
	ld c,0c8h		;ade1   ; 200 medias ondas
	xor a			;ade3
pitido_onda:
	push af			;ade4
	call 00135h		;ade5   ; BIOS CHGSND - Alternates the 1-bit sound port status | el altavoz
	pop af			;ade8
	xor 001h		;ade9
	ld b,064h		;adeb
pitido_espera:
	djnz pitido_espera		;aded
	dec c			;adef
	jr nz,pitido_onda		;adf0
	ei			;adf2
	pop bc			;adf3
	ret			;adf4
espera_tecla_nueva:		; Espera a que no haya ninguna apretada, y luego a que se apriete una
	call lee_teclado		;adf5   ; lee los teclados y los joysticks
	call busca_tecla		;adf8   ; cual
	ld a,(0410fh)		;adfb   ; hay alguna
	inc a			;adfe
	jr nz,espera_tecla_nueva		;adff
espera_tecla_apretada:
	call lee_teclado		;ae01   ; lee los teclados y los joysticks
	call busca_tecla		;ae04   ; cual
	ld a,(0410fh)		;ae07   ; ninguna
	cp 0ffh		;ae0a   ; el numero de tecla: fila x 8 + bit; las filas 9 y 10 son los joysticks
	jr z,espera_tecla_apretada		;ae0c
	ret			;ae0e

; ----------------------------------------------------------------------
; DATOS teclas_pedidas
;   0xae0f..0xae15  (6 bytes)
DATA_teclas_pedidas:
	defb 000h,000h,000h,000h,000h,000h	; ae0f

; ----------------------------------------------------------------------
; DATOS vars_control
;   0xae15..0xae19  (4 bytes)
j1_de_fabrica:
	defb 000h	; ae15
j1_redefinido:
	defb 000h	; ae16
j2_de_fabrica:
	defb 000h	; ae17
j2_redefinido:
	defb 000h	; ae18

; ======================================================================
; CODIGO 0xae19..0xae57  (62 bytes)
; ======================================================================


teclas_de_fabrica:
	ld a,001h		;ae19
	ld (j1_de_fabrica),a		;ae1b   ; J1, de fabrica
	ld (j2_de_fabrica),a		;ae1e   ; y J2
	xor a			;ae21
	ld (j1_redefinido),a		;ae22
	ld (j2_redefinido),a		;ae25
	call teclas_fabrica_j2		;ae28   ; las de J2
teclas_fabrica_j1:
	ld ix,0ae5dh		;ae2b   ; donde van
	ld hl,0ae57h		;ae2f   ; y cuales son
	jr pon_teclas		;ae32
teclas_fabrica_j2:
	ld ix,0ae6dh		;ae34   ; donde van
	ld hl,0ae67h		;ae38   ; y cuales son
	jr pon_teclas		;ae3b
pon_teclas_pedidas:
	ld hl,0ae0fh		;ae3d   ; las recien pedidas
pon_teclas:
	ld bc,00005h		;ae40   ; cinco teclas
pon_una_tecla:
	ld e,(ix+000h)		;ae43   ; donde esta el ld a,n de 0xAF05 que la lee
	inc ix		;ae46   ; en DE, la direccion
	ld d,(ix+000h)		;ae48
	inc ix		;ae4b
	ldi		;ae4d   ; la tecla, dentro de la instruccion
	jp pe,pon_una_tecla		;ae4f   ; queda otra
	ld a,(hl)			;ae52   ; y la sexta, la de pausa
	ld (tecla_de_pausa),a		;ae53   ; se guarda
	ret			;ae56

; ----------------------------------------------------------------------
; DATOS fabrica_j1: 1 arriba, Q abajo, D izquierda, F derecha, Z boton y 6
;   pausa
;   0xae57..0xae5d  (6 bytes)
DATA_fabrica_j1:
	defb 001h,026h,019h,01bh,02fh,006h	; ae57

; ----------------------------------------------------------------------
; DATOS donde_j1: Las cinco instrucciones que las leen
;   0xae5d..0xae67  (10 bytes)
DATA_donde_j1:
	defw 0af0eh,0af17h,0af2ah,0af33h,0af46h	; ae5d

; ----------------------------------------------------------------------
; DATOS fabrica_j2: Los cursores, RETURN y el 6
;   0xae67..0xae6d  (6 bytes)
DATA_fabrica_j2:
	defb 045h,046h,044h,047h,03fh,006h	; ae67

; ----------------------------------------------------------------------
; DATOS donde_j2
;   0xae6d..0xae77  (10 bytes)
DATA_donde_j2:
	defw 0af55h,0af5eh,0af71h,0af7ah,0af8dh	; ae6d

; ----------------------------------------------------------------------
; DATOS textos_control: JUGADOR, TECLADO, REDEFINIR y 0 MENU
;   0xae77..0xae99  (34 bytes)
DATA_textos_control:
	defb 04ah,055h,047h,041h,044h,04fh,052h,020h,0ffh,054h,045h,043h,04ch,041h,044h,04fh	; ae77  JUGADOR .TECLADO
	defb 0ffh,052h,045h,044h,045h,046h,049h,04eh,049h,052h,0ffh,030h,020h,04dh,045h,04eh	; ae87  .REDEFINIR.0 MEN
	defb 055h,0ffh	; ae97

; ----------------------------------------------------------------------
; DATOS textos_teclas: ARRIBA, ABAJO, IZQUIERDA, DERECHA, FUNCION y PAUSA
;   0xae99..0xaee1  (72 bytes)
DATA_textos_teclas:
	defb 041h,052h,052h,049h,042h,041h,03ah,020h,020h,020h,020h,0ffh,041h,042h,041h,04ah	; ae99  ARRIBA:    .ABAJ
	defb 04fh,03ah,020h,020h,020h,020h,020h,0ffh,049h,05ah,051h,055h,049h,045h,052h,044h	; aea9  O:     .IZQUIERD
	defb 041h,03ah,020h,0ffh,044h,045h,052h,045h,043h,048h,041h,03ah,020h,020h,020h,0ffh	; aeb9  A: .DERECHA:   .
	defb 046h,055h,04eh,043h,049h,04fh,04eh,03ah,020h,020h,020h,0ffh,050h,041h,055h,053h	; aec9  FUNCION:   .PAUS
	defb 041h,03ah,020h,020h,020h,020h,020h,0ffh	; aed9  A:     .

; ----------------------------------------------------------------------
; DATOS texto_ok: O.K.
;   0xaee1..0xaee6  (5 bytes)
DATA_texto_ok:
	defb 04fh,02eh,04bh,02eh,0ffh	; aee1

; ======================================================================
; CODIGO 0xaee6..0xaf9a  (180 bytes)
; ======================================================================


escribe_opcion:		; B, el numero; A, si esta elegida
	ld (04102h),hl		;aee6   ; donde
	and a			;aee9
	ld a,0f1h		;aeea
	jr z,escribe_opcion_color		;aeec   ; blanco
	ld a,021h		;aeee   ; verde
escribe_opcion_color:
	ld (color),a		;aef0
	ld a,b			;aef3
	rst 18h			;aef4   ; el numero, por la rutina de imprimir de la BIOS
	ld a,020h		;aef5   ; un blanco
	rst 18h			;aef7
	jr escribe_bios		;aef8
escribe_en_bios:
	ld (04102h),hl		;aefa
escribe_bios:
	ld a,(de)			;aefd
	inc de			;aefe
	cp 0ffh		;aeff
	ret z			;af01
	rst 18h			;af02
	jr escribe_bios		;af03

; ----------------------------------------------------------------------
; LEE LOS DOS MANDOS. Cada numero de tecla esta escrito dentro del codigo: cambiar los controles es cambiarlos aqui. Arriba y abajo a la
; vez (o izquierda y derecha) no hacen nada.
; ----------------------------------------------------------------------
lee_los_teclados:
	call lee_teclado		;af05   ; todos
	call busca_tecla		;af08   ; la que haya
	ld e,000h		;af0b   ; E, lo que pide J1
	ld a,001h		;af0d   ; arriba
	call tecla_apretada		;af0f   ; esta apretada
	jr nz,L_AF16		;af12
	set 0,e		;af14   ; 1
L_AF16:
	ld a,026h		;af16   ; abajo
	call tecla_apretada		;af18   ; esta apretada
	jr nz,lee_izquierda_j1		;af1b
	set 1,e		;af1d   ; 3
	bit 0,e		;af1f   ; y arriba
	set 0,e		;af21
	jr z,lee_izquierda_j1		;af23   ; las dos a la vez
	res 0,e		;af25   ; ninguna
	res 1,e		;af27
lee_izquierda_j1:
	ld a,019h		;af29   ; izquierda
	call tecla_apretada		;af2b   ; esta apretada
	jr nz,lee_derecha_j1		;af2e
	set 2,e		;af30   ; 4
lee_derecha_j1:
	ld a,01bh		;af32   ; derecha
	call tecla_apretada		;af34   ; esta apretada
	jr nz,lee_boton_j1		;af37
	set 3,e		;af39   ; 0x0C
	bit 2,e		;af3b   ; y la izquierda
	set 2,e		;af3d
	jr z,lee_boton_j1		;af3f
	res 2,e		;af41
	res 3,e		;af43
lee_boton_j1:
	ld a,02fh		;af45   ; el boton
	call tecla_apretada		;af47   ; esta apretada
	jr nz,guarda_mando_j1		;af4a
	set 4,e		;af4c   ; el bit 4
guarda_mando_j1:
	ld a,e			;af4e
	ld (tecla_j1),a		;af4f   ; el mando de J1
	ld e,000h		;af52
	ld a,045h		;af54   ; lo mismo con J2
	call tecla_apretada		;af56   ; esta apretada
	jr nz,lee_abajo_j2		;af59
	set 0,e		;af5b
lee_abajo_j2:
	ld a,046h		;af5d   ; abajo
	call tecla_apretada		;af5f   ; esta apretada
	jr nz,lee_izquierda_j2		;af62
	set 1,e		;af64
	bit 0,e		;af66
	set 0,e		;af68
	jr z,lee_izquierda_j2		;af6a
	res 0,e		;af6c
	res 1,e		;af6e
lee_izquierda_j2:
	ld a,044h		;af70   ; izquierda
	call tecla_apretada		;af72
	jr nz,lee_derecha_j2		;af75
	set 2,e		;af77
lee_derecha_j2:
	ld a,047h		;af79   ; derecha
	call tecla_apretada		;af7b
	jr nz,lee_boton_j2		;af7e
	set 3,e		;af80
	bit 2,e		;af82
	set 2,e		;af84
	jr z,lee_boton_j2		;af86
	res 2,e		;af88
	res 3,e		;af8a
lee_boton_j2:
	ld a,03fh		;af8c   ; el boton
	call tecla_apretada		;af8e
	jr nz,guarda_mando_j2		;af91
	set 4,e		;af93
guarda_mando_j2:
	ld a,e			;af95
	ld (tecla_j2),a		;af96   ; el mando de J2
	ret			;af99

; ----------------------------------------------------------------------
; DATOS resto_4: Restos: el final de dos versiones anteriores de la rutina y
;   trozos de dibujos
;   0xaf9a..0xafc8  (46 bytes)
DATA_resto_4:
	defb 0deh,0d5h,020h,002h,0cbh,0e3h,07bh,032h,04eh,0ach,0c9h,0d5h,020h,002h,0cbh,0e3h	; af9a  .. ...{2N... ...
	defb 07bh,032h,04eh,0ach,0c9h,0feh,000h,07fh,000h,09bh,080h,0ffh,000h,07fh,000h,051h	; afaa  {2N............Q
	defb 080h,0ffh,080h,07fh,000h,082h,040h,0ffh,000h,03fh,000h,082h,03ch,0ffh	; afba  ......@..?..<.

; ======================================================================
; CODIGO 0xafc8..0xb01b  (83 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; LOS MARCADORES de debajo de la pista, montados con cuatro dibujos.
; ----------------------------------------------------------------------
pinta_marcadores:
	ld ix,077f8h		;afc8   ; la lista: columna, fila y dibujo
	ld a,051h		;afcc   ; azul claro sobre negro
	ld (color),a		;afce
	xor a			;afd1
	ld (0d0a1h),a		;afd2
	ld (0d0a3h),a		;afd5
marcador_pieza:
	ld a,(ix+000h)		;afd8
	inc a			;afdb
	ret z			;afdc   ; 0xFF: ya estan
	ld l,(ix+002h)		;afdd   ; cual
	ld h,000h		;afe0
	add hl,hl			;afe2
	ld de,07adch		;afe3   ; los dibujos de los marcadores
	add hl,de			;afe6
	ld e,(hl)			;afe7
	inc hl			;afe8
	ld d,(hl)			;afe9
	ld hl,0784ah		;afea
	add hl,de			;afed   ; alto y ancho
	ld c,(hl)			;afee
	inc hl			;afef
	ld b,(hl)			;aff0
	inc hl			;aff1
	ld d,(ix+000h)		;aff2   ; columna
	ld e,(ix+001h)		;aff5   ; y fila
	ex de,hl			;aff8
	call pinta_pieza		;aff9
	inc ix		;affc
	inc ix		;affe
	inc ix		;b000
	jr marcador_pieza		;b002
pinta_pieza:
	ld a,l			;b004
	rlca			;b005
	rlca			;b006
	rlca			;b007
	ld l,a			;b008
	ld (linea),hl		;b009
	ld (dibujo),de		;b00c
	ld a,c			;b010
	ld (alto),a		;b011
	ld a,b			;b014
	ld (ancho),a		;b015
	jp pinta_cuadro		;b018

; ----------------------------------------------------------------------
; DATOS resto_5
;   0xb01b..0xb01c  (1 bytes)
DATA_resto_5:
	defb 0ffh	; b01b

; ======================================================================
; CODIGO 0xb01c..0xb1dc  (448 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; PINTA UN DIBUJO con su mascara en la copia de la pantalla, recortado y corrido 0, 2, 4 o 6 pixeles. 0xD098, linea; 0xD099, X en pasos
; de dos pixeles; 0xD09A, el dibujo: alto, ancho en bytes (dibujo mas mascara) y, linea a linea, el dibujo y la mascara.
; ----------------------------------------------------------------------
pinta:
	ld hl,(dibujo)		;b01c
	ld c,(hl)			;b01f   ; alto
	inc hl			;b020
	ld b,(hl)			;b021   ; ancho
	inc hl			;b022
	ld (dibujo),hl		;b023
	ld (alto_del_dibujo),bc		;b026
	ld ix,0d098h		;b02a
	ld iy,0b1deh		;b02e   ; donde se prepara el recorte
	srl b		;b032   ; solo el dibujo, sin la mascara
	ld a,(columna)		;b034   ; los pixeles que sobran
	and 003h		;b037
	push af			;b039
	jr z,pinta_medidas		;b03a
	inc b			;b03c   ; corrido ocupa una columna mas
pinta_medidas:
	ld (iy+003h),b		;b03d
	ld a,(columna)		;b040   ; la columna
	sra a		;b043
	sra a		;b045
	ld (recorte_x),a		;b047
	ld b,(ix+000h)		;b04a   ; la primera linea
	ld (iy+000h),b		;b04d
	ld a,c			;b050
	ld (iy+001h),a		;b051
	add a,b			;b054
	ld c,a			;b055   ; y la ultima
recorta_y:
	ld a,(recorte_y)		;b056
	ld h,000h		;b059
	ld l,070h		;b05b
	cp l			;b05d   ; empieza por debajo de la pista
	jr nc,recorta_arriba		;b05e
	cp h			;b060
	jr nc,recorta_abajo		;b061   ; cabe por arriba
	ld a,c			;b063
	sub h			;b064   ; no llega a verse
	jr c,no_se_ve		;b065
	ld (recorte_alto),a		;b067   ; lo que se ve
	ld (iy+000h),h		;b06a
	jr recorta_x		;b06d
recorta_arriba:
	add a,(iy+001h)		;b06f   ; empieza por encima: las lineas que asoman
	jp m,no_se_ve		;b072
	cp (iy+001h)		;b075
	jr nc,no_se_ve		;b078
	ld (recorte_alto),a		;b07a
	ld (iy+000h),000h		;b07d
	jr recorta_y		;b081
recorta_abajo:
	ld a,c			;b083
	cp l			;b084
	jr c,recorta_x		;b085
	ld b,(iy+000h)		;b087
	ld a,l			;b08a   ; hasta la linea 112
	sub b			;b08b
	ld (recorte_alto),a		;b08c
recorta_x:
	ld c,(iy+003h)		;b08f
	ld (iy+004h),000h		;b092   ; desde que columna del dibujo
	ld a,(recorte_x)		;b096
	ld d,a			;b099
	add a,c			;b09a
	ld e,a			;b09b
	ld a,d			;b09c
	ld h,000h		;b09d
	ld l,020h		;b09f
	cp l			;b0a1
	jr nc,recorta_izquierda		;b0a2   ; empieza fuera
	cp h			;b0a4
	jr nc,recorta_derecha		;b0a5
	ld a,e			;b0a7   ; acaba dentro
	sub h			;b0a8
	jr c,no_se_ve		;b0a9
	jr z,no_se_ve		;b0ab
recorta_guarda_x:
	ld (recorte_ancho),a		;b0ad
	ld a,h			;b0b0
	ld (recorte_x),a		;b0b1
	sub d			;b0b4
	ld (recorte_desde),a		;b0b5
	jr recortado		;b0b8
recorta_izquierda:
	add a,c			;b0ba
	sub h			;b0bb
	jp m,no_se_ve		;b0bc
	jr z,no_se_ve		;b0bf
	cp c			;b0c1
	jr nc,no_se_ve		;b0c2
	push af			;b0c4
	sub c			;b0c5
	ld d,a			;b0c6
	pop af			;b0c7
	jr recorta_guarda_x		;b0c8
recorta_derecha:
	ld a,e			;b0ca
	cp l			;b0cb
	jr c,recortado		;b0cc
	ld a,l			;b0ce   ; hasta la columna 32
	sub d			;b0cf
	ld (recorte_ancho),a		;b0d0
	jr recortado		;b0d3
no_se_ve:
	ld (iy+001h),000h		;b0d5   ; ninguna linea
recortado:
	pop af			;b0d9
	jr nz,prepara_corrido		;b0da   ; corrido
	ld a,(ancho_del_dibujo)		;b0dc   ; sin correr: se copian las lineas tal cual
	ld (0b1d1h),a		;b0df
	ld hl,linea_derecha		;b0e2
	srl a		;b0e5
	ld c,a			;b0e7
	jr prepara_llamada		;b0e8
prepara_corrido:
	ld (0b1a9h),a		;b0ea   ; lo que se corre
	cp 002h		;b0ed   ; la mascara que tapa el hueco: 2 pixeles
	ld a,003h		;b0ef
	jr c,prepara_anchos		;b0f1
	ld a,00fh		;b0f3   ; cuatro
	jr z,prepara_anchos		;b0f5
	ld a,03fh		;b0f7   ; seis
prepara_anchos:
	ld (0b19ah),a		;b0f9
	ld a,(ancho_del_dibujo)		;b0fc
	srl a		;b0ff
	ld (0b192h),a		;b101
	ld (0b19eh),a		;b104
	inc a			;b107
	ld c,a			;b108
	add a,c			;b109
	ld (0b1b4h),a		;b10a
	ld (0b1c2h),a		;b10d
	ld hl,linea_corrida		;b110
prepara_llamada:
	ld (0b167h),hl		;b113   ; que rutina prepara cada linea
	ld a,c			;b116
	ld (0b180h),a		;b117
	ld a,(linea)		;b11a   ; las lineas que se salta
	sub (iy+000h)		;b11d
	ld hl,00000h		;b120
	jr z,prepara_bucle		;b123
	jp p,salta_lineas		;b125
	neg		;b128
salta_lineas:
	ld b,a			;b12a
	ld a,(ancho_del_dibujo)		;b12b
	ld e,a			;b12e
	ld d,h			;b12f
salta_una_linea:
	add hl,de			;b130
	djnz salta_una_linea		;b131
prepara_bucle:
	ld de,(dibujo)		;b133
	add hl,de			;b137
	ld (dibujo),hl		;b138
	ld a,(recorte_ancho)		;b13b   ; columnas
	ld (0b17ch),a		;b13e
	ld a,(recorte_x)		;b141   ; desde cual
	ld (0b174h),a		;b144
	ld hl,0b1e4h		;b147
	ld de,(recorte_desde)		;b14a
	add hl,de			;b14e
	ld (0b179h),hl		;b14f
	ld l,(iy+000h)		;b152   ; la primera linea en la copia
	ld h,000h		;b155
	ld de,0b258h		;b157
	add hl,hl			;b15a
	add hl,de			;b15b
	push hl			;b15c
	pop ix		;b15d
	ld a,(recorte_alto)		;b15f   ; las lineas
	or a			;b162
	ret z			;b163
	ld b,a			;b164
pinta_linea:
	push bc			;b165
	call linea_derecha		;b166   ; trae la linea, corrida o no
	ld l,(ix+000h)		;b169   ; la direccion de la linea en la copia
	inc ix		;b16c
	ld h,(ix+000h)		;b16e
	inc ix		;b171
	ld de,00000h		;b173   ; mas la columna
	add hl,de			;b176
	ld iy,0b1e4h		;b177   ; el dibujo preparado
	ld b,004h		;b17b   ; columnas (se escribe aqui)
pinta_byte:
	ld a,(hl)			;b17d
	and (iy+003h)		;b17e   ; la mascara deja el fondo
	or (iy+000h)		;b181   ; y el dibujo se suma
	ld (hl),a			;b184
	inc iy		;b185
	inc hl			;b187
	djnz pinta_byte		;b188
	pop bc			;b18a
	djnz pinta_linea		;b18b
	ret			;b18d
linea_corrida:
	ld de,0b1e4h		;b18e   ; el dibujo
	ld bc,00002h		;b191
	ld hl,(dibujo)		;b194
	ldir		;b197   ; mas un byte vacio
	ld a,000h		;b199
	ld (de),a			;b19b
	inc de			;b19c
	ld bc,00002h		;b19d   ; y la mascara
	ldir		;b1a0
	ld (dibujo),hl		;b1a2
	ld a,0ffh		;b1a5   ; mas uno que no tapa
	ld (de),a			;b1a7
	ld a,000h		;b1a8   ; lo que se corre
	cp 002h		;b1aa
	jr c,corre_dos		;b1ac   ; dos: solo a la derecha
	ex af,af'			;b1ae   ; cuatro o seis: medio byte
	ld hl,0b1e4h		;b1af
	xor a			;b1b2
	ld b,006h		;b1b3
corre_medio_byte:
	rrd		;b1b5
	inc hl			;b1b7
	djnz corre_medio_byte		;b1b8
	ex af,af'			;b1ba
	ret z			;b1bb   ; eran cuatro
corre_dos:
	ld b,002h		;b1bc   ; dos bits
corre_un_bit:
	ld hl,0b1e4h		;b1be
	ld a,006h		;b1c1
	and a			;b1c3
corre_byte:
	rr (hl)		;b1c4
	inc hl			;b1c6
	dec a			;b1c7
	jr nz,corre_byte		;b1c8
	djnz corre_un_bit		;b1ca
	ret			;b1cc
linea_derecha:		; Sin correr
	ld de,0b1e4h		;b1cd
	ld bc,00004h		;b1d0
	ld hl,(dibujo)		;b1d3
	ldir		;b1d6
	ld (dibujo),hl		;b1d8
	ret			;b1db

; ----------------------------------------------------------------------
; DATOS vars_pinta
;   0xb1dc..0xb1e4  (8 bytes)
alto_del_dibujo:
	defb 000h	; b1dc
ancho_del_dibujo:
	defb 000h	; b1dd
recorte_y:
	defb 000h	; b1de
recorte_alto:
	defb 000h	; b1df
recorte_x:
	defb 000h	; b1e0
recorte_ancho:
	defb 000h	; b1e1
recorte_desde:
	defb 000h,000h	; b1e2

; ----------------------------------------------------------------------
; DATOS linea_preparada: Una linea, con su mascara detras
;   0xb1e4..0xb1f2  (14 bytes)
DATA_linea_preparada:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b1e4  ..............

; ======================================================================
; CODIGO 0xb1f2..0xb258  (102 bytes)
; ======================================================================


pista_limpia:
	ld hl,0b498h		;b1f2   ; la pista guardada
	ld de,0c298h		;b1f5   ; a la copia de la pantalla
	ld bc,00e00h		;b1f8
	ldir		;b1fb
	ret			;b1fd

; ----------------------------------------------------------------------
; DE LA COPIA A LA VRAM: 14 filas de 32 casillas, 3584 bytes. La copia va por lineas de 32 bytes y la VRAM, por casillas de 8.
; ----------------------------------------------------------------------
a_la_pantalla:
	ld hl,0c298h		;b1fe
	ld (copia_desde),hl		;b201
	ld hl,00100h		;b204   ; desde la fila 1 (en el menu, desde la 7)
	ld de,00020h		;b207
	ld b,00eh		;b20a   ; catorce filas
una_fila:
	push bc			;b20c
	push hl			;b20d
	ld a,l			;b20e
	di			;b20f
	call manda_una_fila		;b210   ; la escribe
	ld hl,00000h		;b213   ; la siguiente, ocho lineas mas abajo
	ld bc,00100h		;b216
	add hl,bc			;b219
	ld (copia_desde),hl		;b21a
	pop hl			;b21d
	inc h			;b21e
	pop bc			;b21f
	djnz una_fila		;b220
	ret			;b222
manda_una_fila:
	out (099h),a		;b223
	ld a,h			;b225
	or 040h		;b226   ; para escribir
	out (099h),a		;b228
	ei			;b22a
	or 020h		;b22b
	ld h,a			;b22d
	ld hl,(copia_desde)		;b22e
	ld b,020h		;b231   ; 32 casillas
manda_una_casilla:
	push hl			;b233   ; sus ocho lineas
	ld a,(hl)			;b234
	out (098h),a		;b235
	add hl,de			;b237   ; 32 bytes mas alla
	ld a,(hl)			;b238
	out (098h),a		;b239
	add hl,de			;b23b
	ld a,(hl)			;b23c
	out (098h),a		;b23d
	add hl,de			;b23f
	ld a,(hl)			;b240
	out (098h),a		;b241
	add hl,de			;b243
	ld a,(hl)			;b244
	out (098h),a		;b245
	add hl,de			;b247
	ld a,(hl)			;b248
	out (098h),a		;b249
	add hl,de			;b24b
	ld a,(hl)			;b24c
	out (098h),a		;b24d
	add hl,de			;b24f
	ld a,(hl)			;b250
	out (098h),a		;b251
	pop hl			;b253
	inc hl			;b254
	djnz manda_una_casilla		;b255
	ret			;b257

; ----------------------------------------------------------------------
; DATOS lineas: La direccion en la copia de la pantalla de cada una de las 112
;   lineas
;   0xb258..0xb338  (224 bytes)
DATA_lineas:
	defw 0c298h,0c2b8h,0c2d8h,0c2f8h,0c318h,0c338h,0c358h,0c378h	; b258
	defw 0c398h,0c3b8h,0c3d8h,0c3f8h,0c418h,0c438h,0c458h,0c478h	; b268
	defw 0c498h,0c4b8h,0c4d8h,0c4f8h,0c518h,0c538h,0c558h,0c578h	; b278
	defw 0c598h,0c5b8h,0c5d8h,0c5f8h,0c618h,0c638h,0c658h,0c678h	; b288
	defw 0c698h,0c6b8h,0c6d8h,0c6f8h,0c718h,0c738h,0c758h,0c778h	; b298
	defw 0c798h,0c7b8h,0c7d8h,0c7f8h,0c818h,0c838h,0c858h,0c878h	; b2a8
	defw 0c898h,0c8b8h,0c8d8h,0c8f8h,0c918h,0c938h,0c958h,0c978h	; b2b8
	defw 0c998h,0c9b8h,0c9d8h,0c9f8h,0ca18h,0ca38h,0ca58h,0ca78h	; b2c8
	defw 0ca98h,0cab8h,0cad8h,0caf8h,0cb18h,0cb38h,0cb58h,0cb78h	; b2d8
	defw 0cb98h,0cbb8h,0cbd8h,0cbf8h,0cc18h,0cc38h,0cc58h,0cc78h	; b2e8
	defw 0cc98h,0ccb8h,0ccd8h,0ccf8h,0cd18h,0cd38h,0cd58h,0cd78h	; b2f8
	defw 0cd98h,0cdb8h,0cdd8h,0cdf8h,0ce18h,0ce38h,0ce58h,0ce78h	; b308
	defw 0ce98h,0ceb8h,0ced8h,0cef8h,0cf18h,0cf38h,0cf58h,0cf78h	; b318
	defw 0cf98h,0cfb8h,0cfd8h,0cff8h,0d018h,0d038h,0d058h,0d078h	; b328

; ----------------------------------------------------------------------
; DATOS publico_de_pie: La grada con los brazos en alto, 88 x 32 puntos: se
;   pone dos veces cuando hay canasta
;   0xb338..0xb498  (352 bytes)
DATA_publico_de_pie:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b338  ...........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b343  ...........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,09fh,0ffh	; b34e  ...........
	defb 055h,070h,0f5h,055h,0ffh,0efh,071h,0d5h,055h,0bfh,00fh	; b359  Up.U..q.U..
	defb 0aah,0f5h,06ah,0aah,0e1h,0f6h,0e0h,0eah,0aah,0dfh,057h	; b364  ..j.......W
	defb 055h,0c0h,055h,055h,0cah,0efh,04dh,055h,055h,0cch,007h	; b36f  U.UU..MUU..
	defb 0aah,0e0h,0eah,0aah,0c0h,0e6h,0c0h,06ah,0aah,0eeh,007h	; b37a  .......j...
	defb 055h,064h,0ffh,0ffh,0e9h,0e7h,0e8h,0ffh,0ffh,0e6h,04fh	; b385  Ud........O
	defb 0ffh,0f3h,0ffh,0ffh,0e6h,0cfh,0efh,0ffh,0ffh,0f3h,077h	; b390  ..........w
	defb 001h,0f0h,07ch,01fh,026h,090h,066h,09fh,080h,011h,034h	; b39b  ..|.&.f...4
	defb 007h,0f8h,0feh,03fh,0a9h,020h,031h,0bfh,080h,07fh,08eh	; b3a6  ...?. 1....
	defb 007h,007h,0feh,070h,0f7h,079h,0f7h,0b0h,0d8h,070h,0fah	; b3b1  ...p.y...p.
	defb 00fh,042h,086h,075h,052h,07fh,052h,0f5h,0e4h,075h,06ah	; b3bc  .B.uR.R..uj
	defb 00ch,002h,056h,040h,072h,086h,052h,0c0h,07ch,0c0h,068h	; b3c7  ..V@r.R.|.h
	defb 00ch,00dh,002h,040h,0f9h,0aah,08eh,0c0h,064h,0c0h,048h	; b3d2  ...@....d.H
	defb 00eh,049h,002h,06eh,0c9h,002h,0c9h,069h,0a4h,069h,0b1h	; b3dd  .I.n...i.i.
	defb 0feh,031h,093h,06eh,0ffh,032h,092h,066h,0e7h,0eeh,065h	; b3e8  .1.n.2.f..e
	defb 0aah,009h,063h,0f1h,0cfh,033h,0a4h,0e6h,0cah,066h,0b5h	; b3f3  ..c..3...f.
	defb 05eh,0ceh,085h,06ah,0ffh,086h,0c9h,028h,09dh,028h,0e5h	; b3fe  ^..j...(.(.
	defb 0a3h,07bh,0eah,0abh,09fh,0fdh,0fdh,0f7h,0feh,0f7h,08fh	; b409  .{.........
	defb 059h,029h,0f1h,024h,0ffh,01ah,0c5h,052h,087h,052h,07fh	; b414  Y).$...R.R.
	defb 08bh,0e9h,019h,00fh,0fch,0a5h,087h,052h,006h,09ch,0b1h	; b41f  .......R...
	defb 054h,0aah,0a8h,040h,07ch,00ah,0abh,04dh,04bh,090h,0ebh	; b42a  T..@|..MK..
	defb 0ffh,0feh,00fh,0ffh,0feh,00fh,003h,041h,003h,09fh,0e0h	; b435  .......A...
	defb 000h,006h,098h,000h,00eh,0e8h,07bh,099h,033h,0a0h,069h	; b440  ......{.3.i
	defb 000h,006h,068h,000h,006h,068h,0b2h,095h,033h,020h,066h	; b44b  ..h..h..3 f
	defb 000h,002h,000h,000h,002h,090h,084h,099h,035h,020h,021h	; b456  ........5 !
	defb 000h,00fh,074h,000h,00fh,070h,04ch,080h,08fh,040h,0f7h	; b461  ..t..pL..@.
	defb 000h,015h,02ah,000h,005h,020h,0aah,041h,04ah,041h,052h	; b46c  ..*.. .AJAR
	defb 000h,034h,0cah,000h,004h,0c8h,081h,022h,032h,081h,0bfh	; b477  .4....."2..
	defb 000h,034h,01bh,000h,004h,04ch,081h,09dh,001h,081h,06ah	; b482  .4...L....j
	defb 000h,000h,000h,000h,000h,000h,080h,000h,000h,000h,000h	; b48d  ...........

; ----------------------------------------------------------------------
; DATOS pista: La pista vacia: 256 x 112 puntos, 32 bytes por linea
;   0xb498..0xc298  (3584 bytes)
DATA_pista:
	defb 0ffh,0f1h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,08fh,0ffh	; b498  ................................
	defb 0ffh,0f2h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,04fh,0ffh	; b4b8  ..............................O.
	defb 0ffh,0e4h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,027h,0ffh	; b4d8  ..............................'.
	defb 0ffh,0e4h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,027h,0ffh	; b4f8  ..............................'.
	defb 0ffh,0c8h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,013h,0ffh	; b518  ................................
	defb 0ffh,0c8h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,013h,0ffh	; b538  ................................
	defb 0ffh,090h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,009h,0ffh	; b558  ................................
	defb 0ffh,090h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,009h,0ffh	; b578  ................................
	defb 0ffh,020h,0ffh,0ffh,0feh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,07fh,0ffh,0ffh,004h,0ffh	; b598  . ..............................
	defb 0ffh,020h,0ffh,0ffh,0feh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,07fh,0ffh,0ffh,004h,0ffh	; b5b8  . ..............................
	defb 0feh,040h,0ffh,0ffh,0feh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,07fh,0ffh,0ffh,002h,07fh	; b5d8  .@..............................
	defb 0feh,040h,0ffh,0ffh,0feh,055h,05fh,055h,055h,055h,055h,05fh,055h,055h,055h,0fdh,055h,05fh,055h,055h,055h,055h,05fh,055h,055h,055h,0fdh,07fh,0ffh,0ffh,002h,07fh	; b5f8  .@...U_UUUU_UUU.U_UUUU_UUU......
	defb 0fch,080h,0ffh,0ffh,0fdh,0aah,0bfh,0aah,0aah,0beh,0aah,0bfh,0aah,0aah,0abh,0feh,0aah,0bfh,0aah,0aah,0beh,0aah,0bfh,0aah,0aah,0abh,0feh,0bfh,0ffh,0ffh,001h,03fh	; b618  ...............................?
	defb 0fch,080h,0ffh,0ffh,0fdh,055h,070h,0d5h,055h,07fh,055h,071h,0d5h,055h,057h,00dh,055h,070h,0d5h,055h,07fh,055h,071h,0d5h,055h,057h,00dh,0bfh,0ffh,0ffh,001h,03fh	; b638  .....Up.U.Uq.UW.Up.U.Uq.UW.....?
	defb 0f9h,000h,0ffh,0ffh,0fdh,0aah,0b5h,06ah,0aah,0e1h,0aah,0e0h,0eah,0aah,0abh,056h,0aah,0b5h,06ah,0aah,0e1h,0aah,0e0h,0eah,0aah,0abh,056h,0bfh,0ffh,0ffh,000h,09fh	; b658  .......j.......V..j.......V.....
	defb 0f9h,000h,0ffh,0ffh,0fbh,055h,040h,055h,055h,04ah,0d5h,04dh,055h,055h,054h,005h,055h,040h,055h,055h,04ah,0d5h,04dh,055h,055h,054h,005h,0dfh,0ffh,0ffh,000h,09fh	; b678  .....U@UUJ.MUUT.U@UUJ.MUUT......
	defb 0f2h,000h,0ffh,0ffh,0fbh,0ffh,0e0h,0ffh,0ffh,0c0h,0ffh,0c0h,07fh,0ffh,0feh,007h,0ffh,0e0h,0ffh,0ffh,0c0h,0ffh,0c0h,07fh,0ffh,0feh,007h,0dfh,0ffh,0ffh,018h,04fh	; b698  ...............................O
	defb 0f2h,018h,0ffh,0ffh,0fbh,000h,020h,0c0h,000h,069h,080h,060h,0c0h,000h,002h,04ch,000h,020h,0c0h,000h,069h,080h,060h,0c0h,000h,002h,04ch,0dfh,0ffh,0ffh,018h,04fh	; b6b8  ...... ..i.`...L. ..i.`...L....O
	defb 0e4h,028h,0ffh,0ffh,0f7h,000h,033h,040h,000h,066h,080h,063h,0cfh,000h,003h,034h,000h,033h,040h,000h,066h,080h,063h,0cfh,000h,003h,034h,0efh,0ffh,0ffh,014h,027h	; b6d8  .(....3@.f.c...4.3@.f.c...4....'
	defb 0e4h,028h,0ffh,0ffh,0f7h,001h,0f0h,07ch,01fh,020h,080h,066h,09fh,080h,01fh,004h,001h,0f0h,07ch,01fh,020h,080h,066h,09fh,080h,01fh,004h,0efh,0ffh,0ffh,014h,027h	; b6f8  .(.....|. .f......|. .f........'
	defb 0c8h,048h,0ffh,0ffh,0f7h,003h,0f8h,0feh,03fh,0afh,080h,031h,0bfh,080h,07fh,08ch,003h,0f8h,0feh,03fh,0afh,080h,031h,0bfh,080h,07fh,08ch,0efh,0ffh,0ffh,012h,013h	; b718  .H......?..1.......?..1.........
	defb 0c8h,048h,0ffh,0ffh,0efh,007h,007h,0feh,070h,0f3h,0f9h,0f7h,0b0h,0c0h,070h,0f8h,007h,007h,0feh,070h,0f3h,0f9h,0f7h,0b0h,0c0h,070h,0f8h,0f7h,0ffh,0ffh,012h,013h	; b738  .H......p.....p....p.....p......
	defb 0f0h,088h,0ffh,0ffh,0efh,007h,042h,086h,075h,05eh,0ffh,052h,0f5h,0c0h,075h,068h,007h,042h,086h,075h,05eh,0ffh,052h,0f5h,0c0h,075h,068h,0f7h,0ffh,0ffh,011h,00fh	; b758  ......B.u^.R..uh.B.u^.R..uh.....
	defb 0b0h,088h,0ffh,0ffh,0efh,004h,002h,056h,040h,040h,087h,052h,0c0h,040h,0c0h,068h,004h,002h,056h,040h,040h,087h,052h,0c0h,040h,0c0h,068h,0f7h,0ffh,0ffh,011h,00dh	; b778  .......V@@.R.@.h..V@@.R.@.h.....
	defb 0d1h,008h,0ffh,0ffh,0dfh,0fch,00ch,003h,0c0h,0ffh,0abh,0ceh,0c0h,07fh,0c0h,04fh,0fch,00ch,003h,0c0h,0ffh,0abh,0ceh,0c0h,07fh,0c0h,04fh,0fbh,0ffh,0ffh,010h,08bh	; b798  ...............O..........O.....
	defb 0b1h,008h,0ffh,0ffh,0deh,0aeh,04fh,002h,0e0h,0afh,003h,0c9h,060h,0eah,0e9h,0b6h,0aeh,04fh,002h,0e0h,0afh,003h,0c9h,060h,0eah,0e9h,0b6h,0bbh,0ffh,0ffh,010h,08dh	; b7b8  ......O.....`....O.....`........
	defb 0d1h,018h,0ffh,0ffh,0ddh,056h,031h,003h,066h,057h,003h,092h,066h,055h,0e6h,067h,056h,031h,003h,066h,057h,003h,092h,066h,055h,0e6h,067h,05bh,0ffh,0ffh,008h,08bh	; b7d8  .....V1.fW..fU.gV1.fW..fU.g[....
	defb 0b1h,010h,0ffh,0ffh,0bah,0aah,009h,062h,0f1h,0afh,033h,0a4h,060h,0aah,060h,0b6h,0aah,009h,062h,0f1h,0afh,033h,0a4h,060h,0aah,060h,0b6h,0bdh,0ffh,0ffh,008h,08dh	; b7f8  .......b..3.`.`...b..3.`.`......
	defb 0d1h,021h,0ffh,0ffh,0bdh,056h,089h,085h,0eah,0dfh,086h,0c8h,028h,0fdh,028h,0e5h,056h,089h,085h,0eah,0dfh,086h,0c8h,028h,0fdh,028h,0e5h,05dh,0ffh,0ffh,084h,08bh	; b818  .!...V......(.(.V......(.(.]....
	defb 0b1h,021h,0ffh,0ffh,0bah,0bfh,078h,0fbh,0fbh,0efh,0fdh,0fdh,0f7h,0feh,0f7h,09eh,0bfh,078h,0fbh,0fbh,0efh,0fdh,0fdh,0f7h,0feh,0f7h,08eh,0adh,0ffh,0ffh,084h,08dh	; b838  .!....x..........x..............
	defb 0d1h,043h,0ffh,0ffh,075h,055h,023h,0e7h,080h,03fh,01eh,0c5h,052h,087h,052h,0ffh,055h,023h,0e7h,080h,03fh,01eh,0c5h,052h,087h,052h,0ffh,05eh,0ffh,0ffh,0c2h,08bh	; b858  .C..uU#..?..R.R.U#..?..R.R.^....
	defb 0b1h,043h,0ffh,0ffh,07fh,0ffh,0ffh,0ffh,0ffh,0fch,0afh,087h,053h,007h,0ffh,0e1h,0ffh,0ffh,0ffh,0ffh,0fch,0afh,087h,053h,007h,0ffh,0f1h,0feh,0ffh,0ffh,0c2h,08dh	; b878  .C..........S..........S........
	defb 0d1h,087h,0ffh,0ffh,060h,000h,006h,0a8h,000h,00ch,008h,0abh,04dh,04bh,000h,0d5h,000h,006h,0a8h,000h,00ch,008h,0abh,04dh,04bh,000h,06ah,086h,0ffh,0ffh,0e1h,08bh	; b898  ....`.......MK.........MK.j.....
	defb 0b1h,087h,0ffh,0feh,0e0h,000h,006h,008h,000h,00eh,008h,003h,041h,003h,000h,0c1h,000h,006h,008h,000h,00eh,008h,003h,041h,003h,000h,060h,087h,07fh,0ffh,0e1h,08dh	; b8b8  ............A..........A..`.....
	defb 0d0h,00fh,0ffh,0feh,0e0h,000h,006h,008h,000h,00eh,068h,04bh,099h,003h,000h,0c1h,000h,006h,008h,000h,00eh,068h,04bh,099h,003h,000h,060h,087h,07fh,0ffh,0f0h,00bh	; b8d8  ..........hK.........hK...`.....
	defb 0b0h,00fh,0ffh,0feh,0e0h,000h,006h,068h,000h,006h,008h,0b2h,095h,062h,000h,0cdh,000h,006h,068h,000h,006h,008h,0b2h,095h,062h,000h,066h,087h,07fh,0ffh,0f0h,00dh	; b8f8  .......h.....b....h.....b.f.....
	defb 0d0h,01fh,0ffh,0fdh,0e0h,000h,002h,008h,000h,002h,090h,084h,099h,004h,000h,043h,000h,002h,008h,000h,002h,090h,084h,099h,004h,000h,021h,087h,0bfh,0ffh,0f8h,00bh	; b918  ...............C..........!.....
	defb 0b0h,01fh,0ffh,0fdh,0e0h,000h,00fh,070h,000h,00fh,070h,0dch,080h,08ch,001h,0efh,000h,00fh,070h,000h,00fh,070h,0dch,080h,08ch,000h,0f7h,087h,0bfh,0ffh,0f8h,00dh	; b938  .......p..p.......p..p..........
	defb 0d0h,03fh,0ffh,0fdh,0e0h,000h,00dh,028h,000h,005h,020h,0a8h,0ffh,0f4h,000h,0a5h,000h,005h,020h,000h,005h,020h,0a8h,0ffh,0f4h,000h,052h,087h,0bfh,0ffh,0fch,00bh	; b958  .?.....(.. ....... .. ....R.....
	defb 0b0h,03fh,0ffh,0fch,000h,000h,010h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,03fh,0ffh,0fch,00dh	; b978  .?..........................?...
	defb 0d0h,07fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0feh,00bh	; b998  ................................
	defb 0b0h,07fh,0ffh,0ffh,000h,000h,000h,000h,000h,000h,0c0h,000h,000h,000h,000h,000h,0c0h,000h,000h,000h,000h,000h,0c0h,000h,000h,000h,000h,000h,07fh,0ffh,0feh,00dh	; b9b8  ................................
	defb 0d0h,0ffh,0ffh,0ffh,000h,000h,000h,000h,000h,000h,0c0h,000h,000h,000h,000h,000h,0c0h,000h,000h,000h,000h,000h,0c0h,000h,000h,000h,000h,000h,07fh,0ffh,0ffh,00bh	; b9d8  ................................
	defb 0b0h,0ffh,0ffh,0ffh,001h,0c1h,0c1h,0ffh,0e0h,038h,0c1h,0c1h,0c1h,0ffh,0e0h,038h,0c1h,0c1h,0c1h,0ffh,0e0h,038h,0c1h,0c1h,0c1h,0ffh,0e0h,038h,07fh,0ffh,0ffh,00dh	; b9f8  .........8.....8.....8.....8....
	defb 0d1h,0ffh,0ffh,0ffh,001h,0e3h,0c7h,0ffh,0f0h,078h,0c1h,0e3h,0c7h,0ffh,0f0h,078h,0c1h,0e3h,0c7h,0ffh,0f0h,078h,0c1h,0e3h,0c7h,0ffh,0f0h,078h,07fh,0ffh,0ffh,08bh	; ba18  .........x.....x.....x.....x....
	defb 0b1h,0ffh,0ffh,0ffh,001h,0f7h,0cfh,0ffh,0f8h,0f8h,0c1h,0f7h,0cfh,0ffh,0f8h,0f8h,0c1h,0f7h,0cfh,0ffh,0f8h,0f8h,0c1h,0f7h,0cfh,0ffh,0f8h,0f8h,07fh,0ffh,0ffh,08dh	; ba38  ................................
	defb 0d3h,0ffh,0ffh,0ffh,003h,0ffh,0efh,000h,07dh,0f0h,0c3h,0ffh,0efh,000h,07dh,0f0h,0c3h,0ffh,0efh,000h,07dh,0f0h,0c3h,0ffh,0efh,000h,07dh,0f0h,07fh,0ffh,0ffh,0cbh	; ba58  ........}.....}.....}.....}.....
	defb 0b3h,0ffh,0ffh,0ffh,003h,0ffh,0efh,0f8h,03fh,0e0h,0c3h,0ffh,0efh,0f8h,03fh,0e0h,0c3h,0ffh,0efh,0f8h,03fh,0e0h,0c3h,0ffh,0efh,0f8h,03fh,0e0h,07fh,0ffh,0ffh,0cdh	; ba78  ........?.....?.....?.....?.....
	defb 0d7h,0ffh,0ffh,0ffh,003h,0ffh,0efh,0feh,01fh,0c0h,0c3h,0ffh,0efh,0feh,01fh,0c0h,0c3h,0ffh,0efh,0feh,01fh,0c0h,0c3h,0ffh,0efh,0feh,01fh,0c0h,07fh,0ffh,0ffh,0ebh	; ba98  ................................
	defb 0b7h,0ffh,0ffh,0ffh,007h,0beh,0f7h,0ffh,00fh,080h,0c7h,0beh,0f7h,0ffh,00fh,080h,0c7h,0beh,0f7h,0ffh,00fh,080h,0c7h,0beh,0f7h,0ffh,00fh,080h,07fh,0ffh,0ffh,0edh	; bab8  ................................
	defb 0ffh,0ffh,0ffh,0ffh,007h,0beh,0f1h,0ffh,01fh,0c0h,0c7h,0beh,0f1h,0ffh,01fh,0c0h,0c7h,0beh,0f1h,0ffh,01fh,0c0h,0c7h,0beh,0f1h,0ffh,01fh,0c0h,07fh,0ffh,0ffh,0ffh	; bad8  ................................
	defb 0ffh,0ffh,0ffh,0fdh,007h,0beh,0f0h,00fh,03fh,0e0h,0c7h,0beh,0f0h,00fh,03fh,0e0h,0c7h,0beh,0f0h,00fh,03fh,0e0h,0c7h,0beh,0f0h,00fh,03fh,0e0h,07fh,0ffh,0ffh,0ffh	; baf8  ........?.....?.....?.....?.....
	defb 0ffh,0ffh,0ffh,0fdh,00fh,01ch,07fh,0ffh,07dh,0f0h,0cfh,01ch,07fh,0ffh,07dh,0f0h,0cfh,01ch,07fh,0ffh,07dh,0f0h,0cfh,01ch,07fh,0ffh,07dh,0f0h,07fh,0ffh,0ffh,0ffh	; bb18  ........}.....}.....}.....}.....
	defb 0ffh,0ffh,0ffh,0f9h,00fh,01ch,07fh,0feh,0f8h,0f8h,0cfh,01ch,07fh,0feh,0f8h,0f8h,0cfh,01ch,07fh,0feh,0f8h,0f8h,0cfh,01ch,07fh,0feh,0f8h,0f8h,05fh,0ffh,0ffh,0ffh	; bb38  ............................_...
	defb 0ffh,0ffh,0ffh,0f9h,00fh,01ch,07fh,0fdh,0f0h,078h,0cfh,01ch,07fh,0fdh,0f0h,078h,0cfh,01ch,07fh,0fdh,0f0h,078h,0cfh,01ch,07fh,0fdh,0f0h,078h,05fh,0ffh,0ffh,0ffh	; bb58  .........x.....x.....x.....x_...
	defb 0ffh,0ffh,0ffh,0f5h,000h,000h,000h,000h,000h,000h,0c0h,000h,000h,000h,000h,000h,0c0h,000h,000h,000h,000h,000h,0c0h,000h,000h,000h,000h,000h,04fh,0ffh,0ffh,0ffh	; bb78  ............................O...
	defb 0ffh,0ffh,0ffh,0f1h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0cfh,0ffh,0ffh,0ffh	; bb98  ................................
	defb 0ffh,0ffh,0ffh,0e4h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,017h,0ffh,0ffh,0ffh	; bbb8  ................................
	defb 0ffh,0ffh,0ffh,0eah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0a7h,0ffh,0ffh,0ffh	; bbd8  ................................
	defb 0ffh,0ffh,0ffh,0d5h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,053h,0ffh,0ffh,0ffh	; bbf8  ....UUUUUUUUUUUUUUUUUUUUUUUUS...
	defb 0ffh,0ffh,0ffh,0cah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0abh,0ffh,0ffh,0ffh	; bc18  ................................
	defb 0ffh,0ffh,0ffh,095h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,0ffh,0ffh,0ffh	; bc38  ....UUUUUUUUUUUUUUUUUUUUUUUUU...
	defb 0ffh,0ffh,0ffh,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0a9h,0ffh,0ffh,0ffh	; bc58  ................................
	defb 0ffh,0ffh,0ffh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0ffh,0ffh,0ffh	; bc78  ................................
	defb 0ffh,0ffh,0ffh,07fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0feh,0ffh,0ffh,0ffh	; bc98  ................................
	defb 0ffh,0ffh,0feh,080h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,080h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,001h,07fh,0ffh,0ffh	; bcb8  ................................
	defb 0ffh,0ffh,0feh,080h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,080h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,001h,07fh,0ffh,0ffh	; bcd8  ................................
	defb 0ffh,0ffh,0fdh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,080h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0bfh,0ffh,0ffh	; bcf8  ................................
	defb 0ffh,0ffh,0fdh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,080h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0bfh,0ffh,0ffh	; bd18  ................................
	defb 0ffh,0ffh,0fah,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,080h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,05fh,0ffh,0ffh	; bd38  ............................._..
	defb 0ffh,0ffh,0fbh,0ffh,0ffh,0ffh,0ffh,0feh,000h,000h,000h,000h,000h,000h,000h,000h,080h,000h,000h,000h,000h,000h,000h,000h,07fh,0ffh,0ffh,0ffh,0ffh,0dfh,0ffh,0ffh	; bd58  ................................
	defb 0ffh,0ffh,0f4h,000h,000h,000h,000h,001h,0f0h,000h,000h,000h,000h,000h,000h,000h,080h,000h,000h,000h,000h,000h,000h,00fh,080h,000h,000h,000h,000h,02fh,0ffh,0ffh	; bd78  ............................./..
	defb 0ffh,0ffh,0f4h,000h,000h,000h,000h,000h,00eh,000h,000h,000h,000h,000h,000h,000h,080h,000h,000h,000h,000h,000h,000h,070h,000h,000h,000h,000h,000h,02fh,0ffh,0ffh	; bd98  .......................p...../..
	defb 0ffh,0ffh,0e8h,000h,000h,000h,000h,000h,001h,0c0h,000h,000h,000h,000h,000h,000h,080h,000h,000h,000h,000h,000h,003h,080h,000h,000h,000h,000h,000h,017h,0ffh,0ffh	; bdb8  ................................
	defb 0ffh,0ffh,0e8h,000h,000h,000h,000h,000h,000h,030h,000h,000h,000h,000h,000h,000h,080h,000h,000h,000h,000h,000h,00ch,000h,000h,000h,000h,000h,000h,017h,0ffh,0ffh	; bdd8  .........0......................
	defb 0ffh,0ffh,0dfh,0e0h,000h,000h,000h,000h,000h,008h,000h,000h,000h,000h,000h,000h,080h,000h,000h,000h,000h,000h,010h,000h,000h,000h,000h,000h,007h,0fbh,0ffh,0ffh	; bdf8  ................................
	defb 0ffh,0ffh,0d5h,05fh,0ffh,0f8h,000h,000h,000h,004h,000h,000h,000h,000h,000h,000h,080h,000h,000h,000h,000h,000h,020h,000h,000h,000h,01fh,0ffh,0fah,0abh,0ffh,0ffh	; be18  ..._.................. .........
	defb 0ffh,0ffh,0aah,0aah,0aah,0afh,0ffh,0f0h,000h,004h,000h,000h,000h,000h,000h,07fh,0feh,000h,000h,000h,000h,000h,020h,000h,00fh,0ffh,0f5h,055h,055h,055h,0ffh,0ffh	; be38  ...................... ....UUU..
	defb 0ffh,0ffh,0b5h,055h,055h,055h,054h,00eh,000h,002h,000h,000h,000h,000h,003h,080h,081h,0c0h,000h,000h,000h,000h,040h,000h,070h,02ah,0aah,0aah,0aah,0adh,0ffh,0ffh	; be58  ...UUUT...............@.p*......
	defb 0ffh,0ffh,06ah,0aah,0aah,0aah,0ach,001h,0c0h,001h,000h,000h,000h,000h,01ch,000h,080h,038h,000h,000h,000h,000h,080h,003h,080h,035h,055h,055h,055h,056h,0ffh,0ffh	; be78  ..j..............8.......5UUUV..
	defb 0ffh,0ffh,055h,055h,055h,055h,058h,000h,030h,001h,000h,000h,000h,000h,060h,000h,080h,006h,000h,000h,000h,000h,080h,00ch,000h,01ah,0aah,0aah,0aah,0aah,0ffh,0ffh	; be98  ..UUUUX.0.....`.................
	defb 0ffh,0feh,0aah,0aah,0aah,0aah,0a8h,000h,008h,001h,000h,000h,000h,000h,080h,000h,080h,001h,000h,000h,000h,000h,080h,010h,000h,015h,055h,055h,055h,055h,07fh,0ffh	; beb8  ..........................UUUU..
	defb 0ffh,0feh,0d5h,055h,055h,055h,050h,000h,004h,001h,000h,000h,000h,001h,000h,000h,080h,000h,080h,000h,000h,000h,080h,020h,000h,00ah,0aah,0aah,0aah,0abh,07fh,0ffh	; bed8  ...UUUP................ ........
	defb 0ffh,0fdh,0aah,0aah,0aah,0aah,0b0h,000h,004h,001h,000h,000h,000h,001h,000h,000h,080h,000h,080h,000h,000h,000h,080h,020h,000h,00dh,055h,055h,055h,055h,0bfh,0ffh	; bef8  ....................... ..UUUU..
	defb 0ffh,0fdh,055h,055h,055h,055h,050h,000h,002h,001h,000h,000h,000h,002h,000h,000h,080h,000h,040h,000h,000h,000h,080h,040h,000h,00ah,0aah,0aah,0aah,0aah,0bfh,0ffh	; bf18  ..UUUUP...........@....@........
	defb 0ffh,0fah,0aah,0aah,0aah,0aah,0b0h,000h,002h,001h,000h,000h,000h,002h,000h,000h,080h,000h,040h,000h,000h,000h,080h,040h,000h,00dh,055h,055h,055h,055h,05fh,0ffh	; bf38  ..................@....@..UUUU_.
	defb 0ffh,0fbh,055h,055h,055h,055h,060h,000h,004h,002h,000h,000h,000h,001h,000h,000h,080h,000h,080h,000h,000h,000h,040h,020h,000h,006h,0aah,0aah,0aah,0aah,0dfh,0ffh	; bf58  ..UUUU`...............@ ........
	defb 0ffh,0f6h,0aah,0aah,0aah,0aah,0a0h,000h,004h,002h,000h,000h,000h,001h,000h,000h,080h,000h,080h,000h,000h,000h,040h,020h,000h,005h,055h,055h,055h,055h,06fh,0ffh	; bf78  ......................@ ..UUUUo.
	defb 0ffh,0f5h,055h,055h,055h,055h,060h,000h,008h,002h,000h,000h,000h,000h,080h,000h,080h,001h,000h,000h,000h,000h,040h,010h,000h,006h,0aah,0aah,0aah,0aah,0afh,0ffh	; bf98  ..UUUU`...............@.........
	defb 0ffh,0eah,0aah,0aah,0aah,0aah,0c0h,000h,030h,004h,000h,000h,000h,000h,060h,000h,080h,006h,000h,000h,000h,000h,020h,00ch,000h,003h,055h,055h,055h,055h,057h,0ffh	; bfb8  ........0.....`....... ...UUUUW.
	defb 0ffh,0edh,055h,055h,055h,055h,040h,001h,0c0h,008h,000h,000h,000h,000h,01ch,000h,080h,038h,000h,000h,000h,000h,010h,003h,080h,002h,0aah,0aah,0aah,0aah,0b7h,0ffh	; bfd8  ..UUUU@..........8..............
	defb 0ffh,0dah,0aah,0aah,0aah,0aah,0c0h,03eh,000h,008h,000h,000h,000h,000h,003h,080h,081h,0c0h,000h,000h,000h,000h,010h,000h,07ch,003h,055h,055h,055h,055h,05bh,0ffh	; bff8  .......>................|.UUUU[.
	defb 0ffh,0d5h,055h,055h,055h,0ffh,0ffh,0c0h,000h,010h,000h,000h,000h,000h,000h,07fh,0feh,000h,000h,000h,000h,000h,008h,000h,003h,0ffh,0ffh,0aah,0aah,0aah,0abh,0ffh	; c018  ..UUU...........................
	defb 0ffh,0aah,0afh,0ffh,0feh,000h,000h,000h,000h,020h,000h,000h,000h,000h,000h,000h,080h,000h,000h,000h,000h,000h,004h,000h,000h,000h,000h,07fh,0ffh,0f5h,055h,0ffh	; c038  ......... ....................U.
	defb 0ffh,0bfh,0f8h,000h,000h,000h,000h,000h,000h,0c0h,000h,000h,000h,000h,000h,000h,080h,000h,000h,000h,000h,000h,003h,000h,000h,000h,000h,000h,000h,01fh,0fdh,0ffh	; c058  ................................
	defb 0ffh,040h,000h,000h,000h,000h,000h,000h,001h,000h,000h,000h,000h,000h,000h,000h,080h,000h,000h,000h,000h,000h,000h,080h,000h,000h,000h,000h,000h,000h,002h,0ffh	; c078  .@..............................
	defb 0ffh,040h,000h,000h,000h,000h,000h,000h,006h,000h,000h,000h,000h,000h,000h,000h,080h,000h,000h,000h,000h,000h,000h,060h,000h,000h,000h,000h,000h,000h,002h,0ffh	; c098  .@.....................`........
	defb 0feh,080h,000h,000h,000h,000h,000h,000h,018h,000h,000h,000h,000h,000h,000h,000h,080h,000h,000h,000h,000h,000h,000h,018h,000h,000h,000h,000h,000h,000h,001h,07fh	; c0b8  ................................
	defb 0feh,080h,000h,000h,000h,000h,000h,001h,0e0h,000h,000h,000h,000h,000h,000h,000h,080h,000h,000h,000h,000h,000h,000h,007h,080h,000h,000h,000h,000h,000h,001h,07fh	; c0d8  ................................
	defb 0fdh,000h,000h,000h,000h,000h,000h,01eh,000h,000h,000h,000h,000h,000h,000h,000h,080h,000h,000h,000h,000h,000h,000h,000h,078h,000h,000h,000h,000h,000h,000h,0bfh	; c0f8  ........................x.......
	defb 0fdh,000h,000h,000h,000h,000h,003h,0e0h,000h,000h,000h,000h,000h,000h,000h,000h,080h,000h,000h,000h,000h,000h,000h,000h,007h,0c0h,000h,000h,000h,000h,000h,0bfh	; c118  ................................
	defb 0fbh,0ffh,0ffh,0ffh,0ffh,0ffh,0fch,000h,000h,000h,000h,000h,000h,000h,000h,000h,080h,000h,000h,000h,000h,000h,000h,000h,000h,03fh,0ffh,0ffh,0ffh,0ffh,0ffh,0dfh	; c138  .........................?......
	defb 0fah,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,080h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,05fh	; c158  ..............................._
	defb 0f4h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,080h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,02fh	; c178  .............................../
	defb 0f4h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,080h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,02fh	; c198  .............................../
	defb 0e8h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,080h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,017h	; c1b8  ................................
	defb 0e8h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,080h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,017h	; c1d8  ................................
	defb 0d0h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,080h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,00bh	; c1f8  ................................
	defb 0d0h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,080h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,00bh	; c218  ................................
	defb 0a0h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,080h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,005h	; c238  ................................
	defb 0a0h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,080h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,005h	; c258  ................................
	defb 07fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0feh	; c278  ................................

; ----------------------------------------------------------------------
; DATOS presentacion_dibujos: Quince dibujos: alto, ancho en casillas y los
;   puntos (32 bytes cada linea de casillas)
;   0xc298..0xcc56  (2494 bytes)

; ----------------------------------------------------------------------
; Desde aqui, 0xC298-0xD097, va la copia de la pantalla en la que se pinta todo. Lo que hay en la cinta solo sirve antes de empezar: los
; dibujos y el codigo de la presentacion animada, que la primera pista borra.
; ----------------------------------------------------------------------
DATA_presentacion_dibujos:
	defb 020h,004h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c298   ...............
	defb 000h,000h,000h,00fh,0f0h,000h,000h,03fh,0f8h,000h,000h,0cfh,0f7h,000h,001h,0dfh	; c2a8  .......?........
	defb 0f3h,080h,003h,0efh,0f7h,0c0h,007h,0e7h,0efh,0e0h,00fh,0f3h,0e7h,0f0h,00fh,0f7h	; c2b8  ................
	defb 0cfh,0f0h,01fh,0fbh,0dfh,0e0h,007h,0f9h,0bfh,098h,029h,0fdh,07eh,03ch,016h,07ch	; c2c8  ..........).~<.|
	defb 0f8h,0fch,02fh,082h,063h,0fch,017h,0ffh,00fh,0fch,02fh,0feh,03fh,0fch,017h,0f9h	; c2d8  ../.c...../.?...
	defb 041h,0fch,02bh,0e7h,03eh,03ch,015h,09eh,09fh,088h,00ah,07dh,0cfh,0e0h,011h,0fbh	; c2e8  A.+.><.....}....
	defb 0dfh,0f0h,002h,0fbh,0efh,0f0h,005h,077h,0efh,0e0h,002h,097h,0f7h,0c0h,001h,045h	; c2f8  .......w.......E
	defb 051h,080h,000h,0aah,0abh,000h,000h,025h,054h,000h,000h,00ah,0a0h,000h,000h,000h	; c308  Q......%T.......
	defb 000h,000h,020h,004h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c318  .. .............
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,01fh,0f8h,000h	; c328  ................
	defb 000h,07fh,0feh,000h,000h,0f0h,007h,000h,001h,0cfh,0f9h,080h,003h,03fh,0feh,040h	; c338  .............?.@
	defb 006h,0ffh,0ffh,0a0h,009h,0ffh,0ffh,0c0h,007h,0ffh,0ffh,0f0h,00bh,0ffh,0ffh,0f0h	; c348  ................
	defb 017h,0f0h,01fh,0f8h,02fh,0cfh,0efh,0f0h,017h,0bfh,0f7h,0c4h,02ah,07fh,0f8h,01ch	; c358  ..../.......*...
	defb 001h,0ffh,0ffh,0f0h,023h,0ffh,0ffh,0ech,009h,0ffh,0ffh,09ch,012h,07fh,0feh,078h	; c368  ....#..........x
	defb 005h,0bfh,0fdh,0f8h,012h,0c0h,003h,0f0h,009h,07fh,0ffh,080h,004h,0bfh,0feh,060h	; c378  ...............`
	defb 002h,055h,051h,0c0h,001h,02ah,0a3h,080h,000h,080h,015h,000h,000h,00ah,0a8h,000h	; c388  .UQ..*..........
	defb 000h,000h,000h,000h,020h,004h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c398  .... ...........
	defb 000h,000h,000h,000h,000h,000h,000h,00fh,0e0h,000h,000h,03fh,0dch,000h,000h,0ffh	; c3a8  ...........?....
	defb 0bfh,000h,000h,0ffh,0bfh,080h,000h,0ffh,07fh,080h,002h,0feh,0ffh,0c0h,006h,0feh	; c3b8  ................
	defb 0ffh,0a0h,007h,07dh,0feh,060h,00fh,07dh,0fdh,0e0h,00eh,0fbh,0f3h,0f0h,00ah,0f7h	; c3c8  ...}.`.}........
	defb 0cfh,0f0h,007h,077h,0bfh,0f0h,00bh,077h,07fh,0f0h,004h,076h,0ffh,0f0h,00ah,06eh	; c3d8  ...w...w...v...n
	defb 0ffh,0e0h,006h,08dh,0ffh,0d0h,009h,0c1h,0feh,030h,005h,0dch,001h,0f0h,008h,0ddh	; c3e8  .........0......
	defb 0ffh,0f0h,001h,0edh,0ffh,0e0h,002h,0eeh,0ffh,0e0h,001h,06fh,03fh,0c0h,000h,0abh	; c3f8  ...........o?...
	defb 0c7h,080h,001h,055h,051h,080h,000h,0a2h,0a9h,000h,000h,031h,054h,000h,000h,00ah	; c408  ...UQ......1T...
	defb 0a0h,000h,000h,000h,000h,000h,038h,004h,000h,000h,000h,000h,000h,01eh,000h,000h	; c418  ......8.........
	defb 000h,0e1h,0c0h,000h,001h,000h,030h,0e0h,006h,000h,00bh,040h,008h,000h,005h,040h	; c428  ......0....@...@
	defb 010h,000h,000h,07ch,010h,000h,000h,006h,020h,000h,000h,008h,020h,000h,000h,017h	; c438  ...|.... ... ...
	defb 040h,000h,000h,001h,040h,000h,000h,001h,033h,000h,000h,000h,02dh,0f8h,000h,000h	; c448  @...@...3...-...
	defb 033h,09ch,000h,000h,007h,066h,080h,000h,003h,0fbh,0c0h,000h,001h,0dfh,0f8h,070h	; c458  3....f.........p
	defb 001h,00fh,0f8h,0f8h,003h,0d7h,0f8h,0d8h,007h,0ffh,0f9h,0a9h,00fh,07fh,0ffh,069h	; c468  ...............i
	defb 00fh,0bfh,0ffh,0a9h,002h,0b7h,0ffh,0bah,001h,0f9h,0ffh,072h,001h,07eh,0ffh,0f4h	; c478  ...........r.~..
	defb 002h,0e7h,07fh,0e4h,01fh,0f3h,0feh,0c4h,00ch,0edh,0fdh,088h,033h,01fh,0bdh,088h	; c488  ............3...
	defb 03fh,0ffh,0b9h,088h,00fh,0fbh,0bbh,084h,009h,0e7h,07bh,088h,00fh,0ffh,077h,088h	; c498  ?.........{...w.
	defb 01fh,0feh,0ffh,098h,01fh,0ffh,0ffh,028h,01fh,0ffh,0ffh,020h,03fh,0ffh,0ffh,040h	; c4a8  .......(... ?..@
	defb 03fh,0ffh,0feh,0c0h,07fh,0ffh,0feh,080h,07fh,0ffh,0fdh,000h,07fh,0f7h,0fch,080h	; c4b8  ?...............
	defb 0ffh,0edh,0fdh,080h,0ffh,0dbh,0fch,000h,0ffh,0a7h,0f8h,000h,03fh,01fh,0f8h,000h	; c4c8  ............?...
	defb 080h,07fh,0f8h,000h,0a5h,0dfh,0f8h,000h,0adh,0efh,0f6h,0c0h,0a5h,0dfh,0f5h,0aeh	; c4d8  ................
	defb 0aeh,0bfh,0e9h,04fh,0a5h,0ffh,0eah,09fh,0afh,0ffh,0d6h,0b8h,0a7h,0ffh,02eh,09fh	; c4e8  ...O............
	defb 0d3h,0feh,0ddh,03fh,0d7h,0f9h,03dh,07fh,038h,004h,000h,000h,000h,000h,000h,01eh	; c4f8  ...?..=.8.......
	defb 000h,000h,000h,0e1h,0c0h,000h,001h,000h,030h,0e0h,006h,000h,00bh,040h,008h,000h	; c508  ........0....@..
	defb 005h,040h,010h,000h,000h,07ch,010h,000h,000h,006h,020h,000h,000h,008h,020h,000h	; c518  .@...|.... ... .
	defb 000h,017h,040h,000h,000h,001h,040h,000h,000h,001h,033h,000h,000h,000h,02dh,0f8h	; c528  ..@...@...3...-.
	defb 000h,000h,033h,08ch,000h,000h,007h,076h,080h,000h,003h,0fbh,0c0h,000h,001h,0cfh	; c538  ..3....v........
	defb 0f8h,070h,001h,007h,0f8h,0f8h,003h,0e7h,0f8h,0d8h,007h,0ffh,0f9h,0a9h,00fh,07fh	; c548  .p..............
	defb 0ffh,069h,00fh,0bfh,0ffh,0a9h,002h,0b7h,0ffh,0bah,001h,0f9h,0ffh,072h,001h,07eh	; c558  .i...........r.~
	defb 0ffh,0f4h,002h,0e7h,07fh,0e4h,01fh,0f3h,0feh,0c4h,00ch,0edh,0fdh,088h,033h,01fh	; c568  ..............3.
	defb 0bdh,088h,03fh,0ffh,0b9h,088h,00fh,0fbh,0bbh,084h,009h,0e7h,07bh,088h,00fh,0ffh	; c578  ..?.........{...
	defb 077h,088h,01fh,0feh,0ffh,098h,01fh,0ffh,0ffh,028h,01fh,0ffh,0ffh,020h,03fh,0ffh	; c588  w........(... ?.
	defb 0ffh,040h,03fh,0ffh,0feh,0c0h,07fh,0ffh,0feh,080h,07fh,0ffh,0fdh,000h,07fh,0f7h	; c598  .@?.............
	defb 0fch,080h,0ffh,0edh,0fdh,080h,0ffh,0dbh,0fch,000h,0ffh,0a7h,0f8h,000h,03fh,01fh	; c5a8  ..............?.
	defb 0f8h,000h,080h,07fh,0f8h,000h,0a5h,0dfh,0f8h,000h,0adh,0efh,0f6h,0c0h,0a5h,0dfh	; c5b8  ................
	defb 0f5h,0aeh,0aeh,0bfh,0e9h,04fh,0a5h,0ffh,0eah,09fh,0afh,0ffh,0d6h,0b8h,0a7h,0ffh	; c5c8  .....O..........
	defb 02eh,09fh,0d3h,0feh,0ddh,03fh,0d7h,0f9h,03dh,07fh,038h,004h,000h,000h,000h,000h	; c5d8  .....?..=.8.....
	defb 000h,01eh,000h,000h,000h,0e1h,0c0h,000h,001h,000h,030h,0e0h,006h,000h,00bh,040h	; c5e8  ..........0....@
	defb 008h,000h,005h,040h,010h,000h,000h,07ch,010h,000h,000h,006h,020h,000h,000h,008h	; c5f8  ...@...|.... ...
	defb 020h,000h,000h,017h,040h,000h,000h,001h,040h,000h,000h,001h,033h,000h,000h,000h	; c608   ...@...@...3...
	defb 02dh,0c8h,000h,000h,033h,0b4h,000h,000h,007h,07ah,080h,000h,003h,0ffh,0c0h,000h	; c618  -...3....z......
	defb 001h,0cfh,0f8h,070h,001h,007h,0f8h,0f8h,003h,0e7h,0f8h,0d8h,007h,0ffh,0f9h,0a9h	; c628  ...p............
	defb 00fh,07fh,0ffh,069h,00fh,0bfh,0ffh,0a9h,002h,0b7h,0ffh,0bah,001h,0f9h,0ffh,072h	; c638  ...i...........r
	defb 001h,07eh,0ffh,0f4h,002h,0e7h,07fh,0e4h,01fh,0f3h,0feh,0c4h,00ch,0edh,0fdh,088h	; c648  .~..............
	defb 033h,01fh,0bdh,088h,03fh,0ffh,0b9h,088h,00fh,0fbh,0bbh,084h,009h,0e7h,07bh,088h	; c658  3...?.........{.
	defb 00fh,0ffh,077h,088h,01fh,0feh,0ffh,098h,01fh,0ffh,0ffh,028h,01fh,0ffh,0ffh,020h	; c668  ..w........(... 
	defb 03fh,0ffh,0ffh,040h,03fh,0ffh,0feh,0c0h,07fh,0ffh,0feh,080h,07fh,0ffh,0fdh,000h	; c678  ?..@?...........
	defb 07fh,0f7h,0fch,080h,0ffh,0edh,0fdh,080h,0ffh,0dbh,0fch,000h,0ffh,0a7h,0f8h,000h	; c688  ................
	defb 03fh,01fh,0f8h,000h,080h,07fh,0f8h,000h,0a5h,0dfh,0f8h,000h,0adh,0efh,0f6h,0c0h	; c698  ?...............
	defb 0a5h,0dfh,0f5h,0aeh,0aeh,0bfh,0e9h,04fh,0a5h,0ffh,0eah,09fh,0afh,0ffh,0d6h,0b8h	; c6a8  .......O........
	defb 0a7h,0ffh,02eh,09fh,0d3h,0feh,0ddh,03fh,0d7h,0f9h,03dh,07fh,038h,004h,000h,000h	; c6b8  .......?..=.8...
	defb 000h,000h,000h,01eh,000h,000h,000h,0e1h,0c0h,000h,001h,000h,030h,0e0h,006h,000h	; c6c8  ............0...
	defb 00bh,040h,008h,000h,005h,040h,010h,000h,000h,07ch,010h,000h,000h,006h,020h,000h	; c6d8  .@...@...|.... .
	defb 000h,008h,020h,000h,000h,017h,040h,000h,000h,001h,040h,000h,000h,001h,033h,000h	; c6e8  .. ...@...@...3.
	defb 000h,000h,02dh,0f8h,000h,000h,033h,08ch,000h,000h,007h,076h,080h,000h,003h,0fbh	; c6f8  ..-...3....v....
	defb 0c0h,000h,001h,0cfh,0f8h,070h,001h,007h,0f8h,0f8h,003h,0e7h,0f8h,0d8h,007h,0ffh	; c708  .....p..........
	defb 0f9h,0a9h,00fh,07fh,0ffh,069h,00fh,0bfh,0ffh,0a9h,002h,0b7h,0ffh,0bah,001h,0f9h	; c718  .....i..........
	defb 0ffh,072h,001h,07eh,0ffh,0f4h,002h,0e7h,07fh,0e4h,01fh,0f3h,0feh,0c4h,00ch,0e1h	; c728  .r.~............
	defb 0fdh,088h,000h,005h,0bdh,088h,00fh,06dh,0b9h,088h,00fh,0fdh,0bbh,084h,00fh,0fdh	; c738  .......m........
	defb 07bh,088h,00fh,0f1h,077h,088h,007h,065h,0bfh,098h,000h,015h,0bfh,028h,007h,07dh	; c748  {...w..e.....(.}
	defb 0bfh,020h,00fh,0fdh,0bfh,040h,00fh,0fdh,0feh,0c0h,00fh,0ebh,0eeh,080h,00fh,0e7h	; c758  . ...@..........
	defb 0edh,000h,04eh,0dfh,0ech,080h,0c0h,03fh,0ddh,080h,0ffh,0efh,0bch,000h,07fh,09fh	; c768  ..N....?........
	defb 0b8h,000h,020h,07fh,078h,000h,03fh,0feh,0f8h,000h,03fh,0f9h,0f8h,000h,07fh,0f7h	; c778  .. .x.?...?.....
	defb 0f6h,0c0h,07fh,0efh,0f5h,0aeh,07fh,0dfh,0e9h,04fh,0bfh,0bfh,0eah,09fh,080h,07fh	; c788  .........O......
	defb 0d6h,0b8h,0a7h,0ffh,02eh,09fh,0d3h,0feh,0ddh,03fh,0d7h,0f9h,03dh,07fh,038h,004h	; c798  .........?..=.8.
	defb 000h,000h,000h,000h,000h,01eh,000h,000h,000h,0e1h,0c0h,000h,001h,000h,030h,0e0h	; c7a8  ..............0.
	defb 006h,000h,00bh,040h,008h,000h,005h,040h,010h,000h,000h,07ch,010h,000h,000h,006h	; c7b8  ...@...@...|....
	defb 020h,000h,000h,008h,020h,000h,000h,017h,040h,000h,000h,001h,040h,000h,000h,001h	; c7c8   ... ...@...@...
	defb 033h,000h,000h,000h,02dh,0c8h,000h,000h,033h,0b4h,000h,000h,007h,07ah,080h,000h	; c7d8  3...-...3....z..
	defb 003h,0ffh,0c0h,000h,001h,0cfh,0f8h,070h,001h,007h,0f8h,0f8h,003h,0e7h,0f8h,0d8h	; c7e8  .......p........
	defb 007h,0ffh,0f9h,0a9h,00fh,07fh,0ffh,069h,00fh,0bfh,0ffh,0a9h,002h,0b7h,0ffh,0bah	; c7f8  .......i........
	defb 001h,0f9h,0ffh,072h,001h,07eh,0ffh,0f4h,002h,0e7h,07fh,0e4h,01fh,0f3h,0feh,0c4h	; c808  ...r.~..........
	defb 00ch,0e1h,0fdh,088h,000h,005h,0bdh,088h,00fh,06dh,0b9h,088h,00fh,0fdh,0bbh,084h	; c818  .........m......
	defb 00fh,0fdh,07bh,088h,00fh,0f1h,077h,088h,007h,065h,0bfh,098h,000h,015h,0bfh,028h	; c828  ..{...w..e.....(
	defb 007h,07dh,0bfh,020h,00fh,0fdh,0bfh,040h,00fh,0fdh,0feh,0c0h,00fh,0ebh,0eeh,080h	; c838  .}. ...@........
	defb 00fh,0e7h,0edh,000h,04eh,0dfh,0ech,080h,0c0h,03fh,0ddh,080h,0ffh,0efh,0bch,000h	; c848  ....N....?......
	defb 07fh,09fh,0b8h,000h,020h,07fh,078h,000h,03fh,0feh,0f8h,000h,03fh,0f9h,0f8h,000h	; c858  .... .x.?...?...
	defb 07fh,0f7h,0f6h,0c0h,07fh,0efh,0f5h,0aeh,07fh,0dfh,0e9h,04fh,0bfh,0bfh,0eah,09fh	; c868  ...........O....
	defb 080h,07fh,0d6h,0b8h,0a7h,0ffh,02eh,09fh,0d3h,0feh,0ddh,03fh,0d7h,0f9h,03dh,07fh	; c878  ...........?..=.
	defb 038h,004h,000h,000h,000h,000h,000h,01eh,000h,000h,000h,0e1h,0c0h,000h,001h,000h	; c888  8...............
	defb 030h,0e0h,006h,000h,00bh,040h,008h,000h,005h,040h,010h,000h,000h,07ch,010h,000h	; c898  0....@...@...|..
	defb 000h,006h,020h,000h,000h,008h,020h,000h,000h,017h,040h,000h,000h,001h,040h,000h	; c8a8  .. ... ...@...@.
	defb 000h,001h,033h,000h,000h,000h,02dh,0c8h,000h,000h,033h,0b4h,000h,000h,007h,07ah	; c8b8  ..3...-...3....z
	defb 080h,000h,003h,0ffh,0c0h,000h,001h,0cfh,0f8h,070h,001h,007h,0f8h,0f8h,003h,0e7h	; c8c8  .........p......
	defb 0f8h,0d8h,007h,0ffh,0f9h,0a9h,00fh,07fh,0ffh,069h,00fh,0bfh,0ffh,0a9h,002h,0b7h	; c8d8  .........i......
	defb 0ffh,0bah,001h,0f9h,0ffh,072h,001h,07eh,0cfh,0f4h,002h,0e7h,02fh,0e4h,01fh,0f3h	; c8e8  .....r.~..../...
	defb 05eh,0c4h,00ch,0e0h,0bdh,088h,001h,005h,03dh,088h,00eh,0aah,0b9h,088h,00fh,045h	; c8f8  ^.......=......E
	defb 0bbh,084h,00fh,0b9h,07bh,088h,00fh,0b9h,077h,088h,007h,039h,0bfh,098h,000h,045h	; c908  ....{...w..9...E
	defb 0bfh,028h,006h,0bah,0bfh,020h,00dh,07dh,03fh,040h,00ah,0fch,0feh,0c0h,005h,0ebh	; c918  .(... .}?@......
	defb 0eeh,080h,003h,0e7h,0edh,000h,04eh,0dfh,0ech,080h,0c0h,03fh,0ddh,080h,0ffh,0efh	; c928  ......N....?....
	defb 0bch,000h,07fh,09fh,0b8h,000h,020h,07fh,078h,000h,03fh,0feh,0f8h,000h,03fh,0f9h	; c938  ...... .x.?...?.
	defb 0f8h,000h,07fh,0f7h,0f6h,0c0h,07fh,0efh,0f5h,0aeh,07fh,0dfh,0e9h,04fh,0bfh,0bfh	; c948  .............O..
	defb 0eah,09fh,080h,07fh,0d6h,0b8h,0a7h,0ffh,02eh,09fh,0d3h,0feh,0ddh,03fh,0d7h,0f9h	; c958  .............?..
	defb 03dh,07fh,038h,004h,000h,000h,000h,000h,000h,01eh,000h,000h,000h,0e1h,0c0h,000h	; c968  =.8.............
	defb 001h,000h,030h,0e0h,006h,000h,00bh,040h,008h,000h,005h,040h,010h,000h,000h,07ch	; c978  ..0....@...@...|
	defb 010h,000h,000h,006h,020h,000h,000h,008h,020h,000h,000h,017h,040h,000h,000h,001h	; c988  .... ... ...@...
	defb 040h,000h,000h,001h,033h,000h,000h,000h,02dh,0f8h,000h,000h,033h,08ch,000h,000h	; c998  @...3...-...3...
	defb 007h,076h,080h,000h,003h,0fbh,0c0h,000h,001h,0cfh,0f8h,070h,001h,007h,0f8h,0f8h	; c9a8  .v.........p....
	defb 003h,0e7h,0f8h,0d8h,007h,0ffh,0f9h,0a9h,00fh,07fh,0ffh,069h,00fh,0bfh,0ffh,0a9h	; c9b8  ...........i....
	defb 002h,0b6h,07fh,0bah,001h,0f9h,07fh,072h,001h,07dh,07fh,0f4h,002h,0e2h,07fh,0e4h	; c9c8  .......r.}......
	defb 01fh,0f2h,0feh,0c4h,00ch,0e5h,0fdh,088h,000h,005h,0bdh,088h,00fh,069h,0b9h,088h	; c9d8  .............i..
	defb 00eh,09ch,0bbh,084h,00fh,07fh,07bh,088h,00fh,018h,0b7h,088h,007h,055h,03fh,098h	; c9e8  ......{......U?.
	defb 000h,015h,0bfh,028h,007h,02dh,0bfh,020h,00fh,0adh,0bfh,040h,00fh,05dh,0feh,0c0h	; c9f8  ...(.-. ...@.]..
	defb 00fh,04bh,0eeh,080h,00eh,0a7h,0edh,000h,04eh,09fh,0ech,080h,0c0h,03fh,0ddh,080h	; ca08  .K......N....?..
	defb 0ffh,0efh,0bch,000h,07fh,09fh,0b8h,000h,020h,07fh,078h,000h,03fh,0feh,0f8h,000h	; ca18  ........ .x.?...
	defb 03fh,0f9h,0f8h,000h,07fh,0f7h,0f6h,0c0h,07fh,0efh,0f5h,0aeh,07fh,0dfh,0e9h,04fh	; ca28  ?..............O
	defb 0bfh,0bfh,0eah,09fh,080h,07fh,0d6h,0b8h,0a7h,0ffh,02eh,09fh,0d3h,0feh,0ddh,03fh	; ca38  ...............?
	defb 0d7h,0f9h,03dh,07fh,038h,004h,000h,000h,000h,000h,000h,01eh,000h,000h,000h,0e1h	; ca48  ..=.8...........
	defb 0c0h,000h,001h,000h,030h,0e0h,006h,000h,00bh,040h,008h,000h,005h,040h,010h,000h	; ca58  ....0....@...@..
	defb 000h,07ch,010h,000h,000h,006h,020h,000h,000h,008h,020h,000h,000h,017h,040h,000h	; ca68  .|.... ... ...@.
	defb 000h,001h,040h,000h,000h,001h,033h,000h,000h,000h,02dh,0c8h,000h,000h,033h,0b4h	; ca78  ..@...3...-...3.
	defb 000h,000h,007h,07ah,080h,000h,003h,0ffh,0c0h,000h,001h,0cfh,0f8h,070h,001h,007h	; ca88  ...z.........p..
	defb 0f8h,0f8h,003h,0e7h,0f8h,0d8h,007h,0ffh,0f9h,0a9h,00fh,07fh,0ffh,069h,00fh,0bfh	; ca98  .............i..
	defb 0ffh,0a9h,002h,0b7h,0ffh,0bah,001h,0f9h,0ffh,072h,001h,07eh,0ffh,0f4h,002h,0e7h	; caa8  .........r.~....
	defb 07fh,0e4h,01fh,0d3h,0feh,0c4h,00ch,0d1h,0fdh,088h,000h,015h,0bdh,088h,00fh,055h	; cab8  ...............U
	defb 0b9h,088h,00fh,0d5h,0bbh,084h,00fh,038h,07bh,088h,00eh,0ffh,077h,088h,007h,038h	; cac8  .......8{...w..8
	defb 0bfh,098h,000h,015h,0bfh,028h,007h,055h,0bfh,020h,00fh,0d5h,0bfh,040h,00fh,0d5h	; cad8  .....(.U. ...@..
	defb 0feh,0c0h,00fh,0d3h,0eeh,080h,00fh,0e7h,0edh,000h,04eh,0cfh,0ech,080h,0c0h,03fh	; cae8  ..........N....?
	defb 0ddh,080h,0ffh,0efh,0bch,000h,07fh,09fh,0b8h,000h,020h,07fh,078h,000h,03fh,0feh	; caf8  .......... .x.?.
	defb 0f8h,000h,03fh,0f9h,0f8h,000h,07fh,0f7h,0f6h,0c0h,07fh,0efh,0f5h,0aeh,07fh,0dfh	; cb08  ..?.............
	defb 0e9h,04fh,0bfh,0bfh,0eah,09fh,080h,07fh,0d6h,0b8h,0a7h,0ffh,02eh,09fh,0d3h,0feh	; cb18  .O..............
	defb 0ddh,03fh,0d7h,0f9h,03dh,07fh,018h,003h,003h,0dfh,0feh,071h,0bfh,0feh,0fch,067h	; cb28  .?..=......q...g
	defb 0f6h,0feh,0dfh,0ech,0feh,0dbh,0f8h,0feh,0d6h,0d0h,0f8h,036h,0f0h,0c1h,034h,0e0h	; cb38  ...........6..4.
	defb 00fh,0adh,0c0h,0ffh,069h,0c0h,0ffh,06dh,0e0h,0ffh,0aeh,0e0h,0ffh,0b6h,0f0h,0ffh	; cb48  ....i..m........
	defb 0d7h,070h,0ffh,0dbh,018h,0ffh,0e9h,068h,0ffh,0eah,0a8h,0ffh,0f2h,0b0h,01fh,0f0h	; cb58  .p.....h........
	defb 000h,040h,0e0h,000h,055h,000h,000h,0f5h,040h,000h,0ffh,040h,000h,0ffh,0e0h,000h	; cb68  .@..U...@..@....
	defb 018h,003h,003h,0dfh,0feh,071h,0bfh,0feh,0fch,067h,0f6h,0feh,0dfh,0ech,0feh,0dbh	; cb78  .....q...g......
	defb 0f8h,0feh,0d6h,0d0h,0f8h,0b6h,0f0h,0c0h,0b4h,0e0h,00dh,0adh,0c0h,0fdh,069h,0c0h	; cb88  ..............i.
	defb 0fdh,06dh,0e0h,0feh,0aeh,0e0h,0feh,0b6h,0f0h,0ffh,057h,070h,0ffh,09bh,018h,0ffh	; cb98  .m........Wp....
	defb 0a9h,068h,0ffh,0cah,0a8h,0ffh,0f2h,0b0h,01fh,0f0h,000h,040h,0e0h,000h,055h,000h	; cba8  .h.........@..U.
	defb 000h,0f5h,040h,000h,0ffh,040h,000h,0ffh,0e0h,000h,018h,003h,003h,0dfh,0feh,071h	; cbb8  ..@..@.........q
	defb 0bfh,0feh,0fch,067h,0f6h,0feh,0dfh,0ech,0feh,0dbh,0f8h,0feh,0d6h,0d0h,0f8h,0b6h	; cbc8  ...g............
	defb 0f0h,0c0h,0b4h,0e0h,00dh,0adh,0c0h,0fdh,069h,0c0h,0fdh,06dh,080h,0fbh,06dh,0c0h	; cbd8  ........i..m..m.
	defb 0fbh,05eh,0e0h,0fbh,05eh,0e0h,0f5h,06eh,030h,0f5h,022h,0d0h,0f8h,055h,040h,0ffh	; cbe8  .^..^..n0."..U@.
	defb 055h,060h,01fh,058h,000h,040h,090h,000h,055h,000h,000h,0f5h,040h,000h,0ffh,040h	; cbf8  U`.X.@..U...@..@
	defb 000h,0ffh,0e0h,000h,018h,003h,003h,0dfh,0feh,071h,0bfh,0feh,0fch,067h,0f6h,0feh	; cc08  .........q...g..
	defb 0dfh,0ech,0feh,0dbh,0f8h,0feh,0d6h,0d0h,0f8h,0b6h,0f0h,0c1h,0b4h,0e0h,00dh,0adh	; cc18  ................
	defb 0c0h,0fdh,069h,0c0h,0fdh,06dh,080h,0fbh,06bh,000h,0fah,0dbh,000h,0f2h,0dbh,000h	; cc28  ..i..m..k.......
	defb 0f4h,051h,000h,0f4h,085h,000h,0f8h,095h,000h,0feh,096h,000h,01fh,000h,000h,040h	; cc38  .Q.............@
	defb 080h,000h,055h,000h,000h,0f5h,040h,000h,0ffh,040h,000h,0ffh,0e0h,000h	; cc48  ..U...@..@....

; ----------------------------------------------------------------------
; DATOS presentacion_tabla: Donde empieza cada dibujo, desde 0xC298; el ultimo
;   no existe
;   0xcc56..0xcc76  (32 bytes)
DATA_presentacion_tabla:
	defw 00000h,00082h,00104h,00186h,00268h,0034ah,0042ch,0050eh	; cc56
	defw 005f0h,006d2h,007b4h,00896h,008e0h,0092ah,00974h,009beh	; cc66

; ======================================================================
; CODIGO 0xcc76..0xcce7  (113 bytes)
; ======================================================================


presentacion:		; Hasta que se pulse una tecla: gira el balon y Fernando Martin habla
	ld a,(0410fh)		;cc76   ; que se suelte la que hubiera
	inc a			;cc79
	jr nz,presentacion		;cc7a
presentacion_vuelta:
	ld ix,0cce7h		;cc7c
presentacion_paso:
	ld a,(ix+000h)		;cc80
	cp 0ffh		;cc83   ; 0xFF: otra vez
	jr z,presentacion_vuelta		;cc85
	ld a,081h		;cc87   ; rojo sobre negro
	ld (color),a		;cc89
	ld hl,00100h		;cc8c   ; arriba a la izquierda: el balon
	call presentacion_dibujo		;cc8f
	ld a,0f1h		;cc92   ; blanco
	ld (color),a		;cc94
	ld hl,00601h		;cc97   ; fila 1, columna 6: la cara
	call presentacion_dibujo		;cc9a
	ld hl,0070ah		;cc9d   ; fila 10, columna 7: la camiseta
	call presentacion_dibujo		;cca0
	push ix		;cca3   ; una pausa
	ld a,00dh		;cca5
	call pausa		;cca7
	pop ix		;ccaa
	ld a,(0410fh)		;ccac   ; hay tecla
	inc a			;ccaf
	jr z,presentacion_paso		;ccb0
	ret			;ccb2
presentacion_dibujo:		; HL, donde; IX, que dibujo
	push hl			;ccb3
	ld l,(ix+000h)		;ccb4
	ld h,000h		;ccb7
	add hl,hl			;ccb9
	ld de,0cc56h		;ccba   ; la tabla
	add hl,de			;ccbd
	ld e,(hl)			;ccbe
	inc hl			;ccbf
	ld d,(hl)			;ccc0
	ld hl,0c298h		;ccc1   ; lo que dice se suma aqui
	add hl,de			;ccc4
	ld c,(hl)			;ccc5   ; alto
	inc hl			;ccc6
	ld b,(hl)			;ccc7
	inc hl			;ccc8   ; ancho
	ex de,hl			;ccc9
	pop hl			;ccca
	ld a,l			;cccb
	rlca			;cccc
	rlca			;cccd
	rlca			;ccce
	ld l,a			;cccf
	ld (linea),hl		;ccd0   ; donde
	ld (dibujo),de		;ccd3   ; los puntos
	ld h,000h		;ccd7
	ld l,c			;ccd9
	ld (alto),hl		;ccda
	ld l,b			;ccdd
	ld (ancho),hl		;ccde
	call pinta_cuadro		;cce1   ; lo pinta la biblioteca
	inc ix		;cce4   ; el siguiente
	ret			;cce6

; ----------------------------------------------------------------------
; DATOS presentacion_guion: Balon, cara y camiseta de cada paso; 0xFF al final
;   0xcce7..0xcd30  (73 bytes)
DATA_presentacion_guion:
	defb 000h,003h,00bh	; cce7
	defb 001h,003h,00bh	; ccea
	defb 002h,003h,00ch	; cced
	defb 000h,003h,00ch	; ccf0
	defb 001h,003h,00dh	; ccf3
	defb 002h,003h,00dh	; ccf6
	defb 000h,003h,00eh	; ccf9
	defb 001h,004h,00eh	; ccfc
	defb 002h,005h,00dh	; ccff
	defb 000h,004h,00dh	; cd02
	defb 001h,005h,00ch	; cd05
	defb 002h,004h,00ch	; cd08
	defb 000h,005h,00bh	; cd0b
	defb 001h,006h,00bh	; cd0e
	defb 002h,006h,00ch	; cd11
	defb 000h,006h,00ch	; cd14
	defb 001h,007h,00dh	; cd17
	defb 002h,006h,00dh	; cd1a
	defb 000h,007h,00eh	; cd1d
	defb 001h,006h,00eh	; cd20
	defb 002h,007h,00dh	; cd23
	defb 000h,008h,00dh	; cd26
	defb 001h,009h,00ch	; cd29
	defb 002h,00ah,00ch	; cd2c
	defb 0ffh	; cd2f

; ----------------------------------------------------------------------
; DATOS resto_6
;   0xcd30..0xcd31  (1 bytes)
DATA_resto_6:
	defb 021h	; cd30
