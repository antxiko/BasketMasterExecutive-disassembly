; ==========================================================================
; BASKET MASTER EXECUTIVE VERSION - MSX - la rutina que reparte el segundo BIN y maneja la memoria
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x0ced4


; ----------------------------------------------------------------------
; Lo que este listado usa de fuera: rutinas de los otros y variables que no estan en este fichero.
; ----------------------------------------------------------------------
ranura_de_antes:	equ 0x0d221	; pantalla
pagina:	equ 0x0d225	; pantalla
no_hay_ram:	equ 0x0d3b3	; pantalla
que_ranura:	equ 0x0d3cc	; pantalla: B, la pagina; devuelve en A la ranura y la subranura
busca_ram:	equ 0x0d3fa	; pantalla: Prueba todas las ranuras y subranuras; acarreo si no hay

; ----------------------------------------------------------------------
; DATOS resto: Basura del ordenador en que se hizo
;   0xced4..0xcf08  (52 bytes)

; ----------------------------------------------------------------------
; LO QUE HACE EL SEGUNDO BIN AL CARGARSE. Los ficheros caen donde el BASIC deja sitio, pero el juego necesita esa memoria: esta rutina se lleva
; los dibujos a la RAM de debajo de la BIOS (pagina 0) y del BASIC (pagina 1). Se ejecuta en el mismo sitio en el que se carga.
; ----------------------------------------------------------------------
DATA_resto:
	defb 0ebh,04ah,014h,0cah,014h,04ah,014h,0cah,014h,04ah,014h,0cah,014h,04ah,004h,0cah	; ced4  .J...J...J...J..
	defb 004h,04ah,004h,0cah,004h,04ah,004h,0cah,014h,04ah,005h,0cah,014h,0c8h,014h,0cah	; cee4  .J...J...J......
	defb 014h,048h,015h,0c8h,014h,048h,015h,0cah,01ch,0c8h,015h,0c8h,000h,0b8h,04ah,035h	; cef4  .H...H........J5
	defb 06bh,010h,06fh,010h	; cf04

; ======================================================================
; CODIGO 0xcf08..0xcff3  (235 bytes)
; ======================================================================


reparte:		; BLOAD"cas:",R salta aqui
	call ram_en_la_pagina_0		;cf08   ; RAM en la pagina 0
	ld hl,0c394h		;cf0b   ; los dibujos del menu
	ld de,00007h		;cf0e   ; debajo de la BIOS, desde 0x0007
	ld bc,00b40h		;cf11   ; 2880 bytes
	ldir		;cf14   ; los lleva
	call como_estaba		;cf16   ; y la BIOS, otra vez
	ld b,001h		;cf19   ; lo que hay en la pagina 1
	call que_ranura		;cf1b   ; para volver a ponerlo
	ld (ranura_de_antes),a		;cf1e   ; se apunta
	ld a,040h		;cf21   ; 0x4000
	ld (pagina),a		;cf23   ; se apunta
	call busca_ram		;cf26   ; RAM en la pagina 1
	ld hl,08534h		;cf29   ; los dibujos de los jugadores
	ld de,0415ah		;cf2c   ; a 0x415A
	ld bc,03e60h		;cf2f   ; 15968 bytes
	ldir		;cf32   ; los lleva
	jr como_estaba		;cf34   ; vuelve a poner el BASIC
trae_el_menu:		; La llama el juego al arrancar (0xA544)
	call ram_en_la_pagina_0		;cf36   ; RAM en la pagina 0
	ld hl,00007h		;cf39   ; los dibujos del menu
	ld de,0e740h		;cf3c   ; a donde los espera el juego
	ld bc,00b40h		;cf3f   ; 2880 bytes
	ldir		;cf42   ; los trae
	jr como_estaba		;cf44   ; y la BIOS, otra vez
ram_en_la_pagina_0:
	xor a			;cf46
	ld (pagina),a		;cf47   ; direccion 0
	ld (0d3cch),a		;cf4a   ; cambia el call a la BIOS de 0xD3CC por nop, in a,(0xA8): sin BIOS no hay RSLREG
	ld hl,0a8dbh		;cf4d   ; de que va el parche
	ld (0d3cdh),hl		;cf50   ; se escribe
	ld hl,pon_ranura		;cf53   ; y los dos call a ENASLT de la biblioteca
	ld (0d414h),hl		;cf56   ; por la rutina de aqui abajo
	ld (0d440h),hl		;cf59
	ld b,a			;cf5c   ; la pagina 0
	call que_ranura		;cf5d   ; que hay en la pagina 0
	ld (ranura_de_antes),a		;cf60   ; se apunta
	call busca_ram		;cf63   ; busca RAM
	jp c,no_hay_ram		;cf66   ; no hay: Insuficiente Ram
	ret			;cf69
como_estaba:
	ld hl,00024h		;cf6a   ; los dos call, otra vez a ENASLT
	ld (0d414h),hl		;cf6d
	ld (0d440h),hl		;cf70   ; a los dos
	ld a,(pagina)		;cf73   ; la pagina
	ld h,a			;cf76   ; en H
	ld a,(ranura_de_antes)		;cf77   ; y la ranura de antes
pon_ranura:		; Como ENASLT de la BIOS: A, la ranura; H, la direccion
	call mascaras		;cf7a   ; que bits hay que tocar
	jp m,pon_subranura		;cf7d   ; esta expandida
	in a,(0a8h)		;cf80   ; el registro de ranuras
	and c			;cf82   ; se quitan
	or b			;cf83   ; y se ponen los nuevos
	out (0a8h),a		;cf84   ; puesta
	ret			;cf86
pon_subranura:
	push hl			;cf87
	call cambia_subranura		;cf88   ; la subranura
	ld c,a			;cf8b
	ld b,000h		;cf8c
	ld a,l			;cf8e
	and h			;cf8f   ; se quitan los de esta pagina
	or d			;cf90   ; y los nuevos
	ld hl,0fcc5h		;cf91   ; y se apunta donde lo busca la BIOS
	add hl,bc			;cf94
	ld (hl),a			;cf95   ; se apunta
	pop hl			;cf96
	ld a,c			;cf97   ; ahora, la ranura
	jr pon_ranura		;cf98
cambia_subranura:
	push af			;cf9a
	ld a,d			;cf9b
	and 0c0h		;cf9c   ; los bits de la pagina 3
	ld c,a			;cf9e
	pop af			;cf9f
	push af			;cfa0
	ld d,a			;cfa1
	in a,(0a8h)		;cfa2   ; la ranura, un momento en la pagina 3
	ld b,a			;cfa4
	and 03fh		;cfa5
	or c			;cfa7   ; la ranura, ahi
	out (0a8h),a		;cfa8   ; y el registro se ve en 0xFFFF
	ld a,d			;cfaa
	rrca			;cfab
	rrca			;cfac
	and 003h		;cfad
	ld d,a			;cfaf   ; la subranura
	ld a,0abh		;cfb0   ; los dos bits, repetidos cuatro veces
repite_subranura:
	add a,055h		;cfb2
	dec d			;cfb4
	jp p,repite_subranura		;cfb5
	and e			;cfb8   ; solo los de esta pagina
	ld d,a			;cfb9
	ld a,e			;cfba
	cpl			;cfbb
	ld h,a			;cfbc
	ld a,(0ffffh)		;cfbd   ; el registro de subranuras se lee al reves
	cpl			;cfc0
	ld l,a			;cfc1   ; lo que habia
	and h			;cfc2
	or d			;cfc3
	ld (0ffffh),a		;cfc4   ; puesto
	ld a,b			;cfc7
	out (0a8h),a		;cfc8   ; y la pagina 3, como estaba
	pop af			;cfca
	and 003h		;cfcb   ; la ranura
	ret			;cfcd
mascaras:
	di			;cfce   ; sola
	push af			;cfcf
	ld a,h			;cfd0   ; la pagina, de 0 a 3
	rlca			;cfd1
	rlca			;cfd2
	and 003h		;cfd3   ; los dos bits de arriba
	ld e,a			;cfd5
	ld a,0c0h		;cfd6
mascaras_gira:
	rlca			;cfd8
	rlca			;cfd9
	dec e			;cfda
	jp p,mascaras_gira		;cfdb
	ld e,a			;cfde
	cpl			;cfdf   ; y los contrarios
	ld c,a			;cfe0
	pop af			;cfe1
	push af			;cfe2
	and 003h		;cfe3   ; la ranura
	inc a			;cfe5
	ld b,a			;cfe6
	ld a,0abh		;cfe7   ; la ranura, repetida cuatro veces
mascaras_repite:
	add a,055h		;cfe9
	djnz mascaras_repite		;cfeb
	ld d,a			;cfed
	and e			;cfee   ; los de esta pagina
	ld b,a			;cfef
	pop af			;cff0
	and a			;cff1   ; el signo dice si esta expandida
	ret			;cff2

; ----------------------------------------------------------------------
; DATOS resto_2
;   0xcff3..0xcff4  (1 bytes)
DATA_resto_2:
	defb 0d0h	; cff3
