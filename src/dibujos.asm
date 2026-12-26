; ==========================================================================
; BASKET MASTER EXECUTIVE VERSION - MSX - dibujos, efectos y musicas (segundo BIN, 0x8534-0xC393 en la cinta)
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x0415a


; ----------------------------------------------------------------------
; DATOS dibujo_00: corre sin balon, paso 1, mirando a la izquierda
;   0x415a..0x421c  (194 bytes)

; ----------------------------------------------------------------------
; LOS DIBUJOS, LOS RUIDOS Y LAS MUSICAS (segundo BIN, en la cinta en 0x8534). No hay ni una instruccion.
; Cada dibujo: alto en lineas, ancho en bytes contando la mascara, y linea a linea el dibujo y luego la mascara (a 1 deja el fondo).
; ----------------------------------------------------------------------
DATA_dibujo_00:
	defb 020h,006h	; 415a
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 415c
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 4162
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 4168
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 416e
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 4174
	defb 000h,000h,018h,0ffh,0ffh,0e7h	; 417a
	defb 000h,000h,064h,0ffh,0ffh,083h	; 4180
	defb 000h,087h,084h,0ffh,000h,003h	; 4186
	defb 001h,04ah,012h,0feh,000h,001h	; 418c
	defb 031h,04ah,02ah,0ceh,000h,011h	; 4192
	defb 049h,0b2h,04ah,086h,000h,031h	; 4198
	defb 046h,041h,08ah,080h,000h,071h	; 419e
	defb 032h,060h,092h,0c0h,000h,061h	; 41a4
	defb 008h,090h,08ah,0f0h,060h,071h	; 41aa
	defb 007h,01fh,084h,0f8h,0e0h,07bh	; 41b0
	defb 000h,020h,0c0h,0ffh,0c0h,03fh	; 41b6
	defb 000h,048h,040h,0ffh,080h,03fh	; 41bc
	defb 000h,048h,040h,0ffh,080h,03fh	; 41c2
	defb 000h,03ch,090h,0ffh,0c0h,06fh	; 41c8
	defb 000h,013h,0e8h,0ffh,0e0h,007h	; 41ce
	defb 000h,011h,028h,0ffh,0e0h,007h	; 41d4
	defb 000h,023h,0f4h,0ffh,0c0h,003h	; 41da
	defb 018h,034h,034h,0e7h,0c3h,0c3h	; 41e0
	defb 024h,048h,034h,0c3h,087h,0c3h	; 41e6
	defb 026h,090h,034h,0c1h,00fh,0c3h	; 41ec
	defb 027h,0d0h,048h,0c0h,00fh,087h	; 41f2
	defb 013h,0a0h,030h,0e0h,01fh,0cfh	; 41f8
	defb 009h,0e0h,000h,0f0h,01fh,0ffh	; 41fe
	defb 004h,0e0h,000h,0f8h,01fh,0ffh	; 4204
	defb 002h,020h,000h,0fch,01fh,0ffh	; 420a
	defb 001h,0c0h,000h,0feh,03fh,0ffh	; 4210
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 4216

; ----------------------------------------------------------------------
; DATOS dibujo_01: sin balon, quieto o paso 2, mirando a la izquierda
;   0x421c..0x42de  (194 bytes)
DATA_dibujo_01:
	defb 020h,006h	; 421c
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 421e
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 4224
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 422a
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 4230
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 4236
	defb 000h,087h,080h,0ffh,000h,07fh	; 423c
	defb 001h,04ah,060h,0feh,000h,01fh	; 4242
	defb 001h,04ah,010h,0feh,000h,00fh	; 4248
	defb 001h,032h,008h,0feh,000h,007h	; 424e
	defb 000h,081h,0c4h,0ffh,000h,003h	; 4254
	defb 000h,040h,0a2h,0ffh,080h,041h	; 425a
	defb 000h,0a0h,0b2h,0ffh,000h,041h	; 4260
	defb 01fh,013h,0c4h,0e0h,000h,003h	; 4266
	defb 010h,03eh,018h,0e0h,000h,007h	; 426c
	defb 013h,0e2h,060h,0e0h,000h,01fh	; 4272
	defb 00ch,049h,0c0h,0f3h,080h,03fh	; 4278
	defb 000h,070h,040h,0ffh,080h,03fh	; 427e
	defb 000h,09fh,080h,0ffh,000h,07fh	; 4284
	defb 000h,091h,000h,0ffh,000h,0ffh	; 428a
	defb 001h,022h,000h,0feh,001h,0ffh	; 4290
	defb 001h,022h,000h,0feh,001h,0ffh	; 4296
	defb 002h,044h,000h,0fch,003h,0ffh	; 429c
	defb 001h,024h,000h,0feh,003h,0ffh	; 42a2
	defb 000h,0feh,000h,0ffh,001h,0ffh	; 42a8
	defb 000h,049h,000h,0ffh,080h,0ffh	; 42ae
	defb 000h,077h,0c0h,0ffh,088h,03fh	; 42b4
	defb 003h,0f6h,0a0h,0fch,008h,01fh	; 42ba
	defb 004h,01fh,0a0h,0f8h,000h,01fh	; 42c0
	defb 003h,0e0h,020h,0fch,000h,01fh	; 42c6
	defb 000h,01fh,0c0h,0ffh,0e0h,03fh	; 42cc
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 42d2
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 42d8

; ----------------------------------------------------------------------
; DATOS dibujo_02: corre sin balon, paso 3, mirando a la izquierda
;   0x42de..0x43a0  (194 bytes)
DATA_dibujo_02:
	defb 020h,006h	; 42de
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 42e0
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 42e6
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 42ec
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 42f2
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 42f8
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 42fe
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 4304
	defb 000h,043h,0c0h,0ffh,080h,03fh	; 430a
	defb 000h,0a5h,020h,0ffh,000h,01fh	; 4310
	defb 000h,0a5h,010h,0ffh,000h,00fh	; 4316
	defb 000h,099h,090h,0ffh,000h,00fh	; 431c
	defb 000h,042h,048h,0ffh,080h,007h	; 4322
	defb 000h,022h,024h,0ffh,0c0h,003h	; 4328
	defb 000h,051h,084h,0ffh,080h,003h	; 432e
	defb 000h,09fh,0f8h,0ffh,000h,007h	; 4334
	defb 000h,0a0h,080h,0ffh,000h,07fh	; 433a
	defb 000h,040h,040h,0ffh,080h,03fh	; 4340
	defb 000h,048h,040h,0ffh,080h,03fh	; 4346
	defb 000h,068h,040h,0ffh,080h,03fh	; 434c
	defb 000h,05fh,090h,0ffh,080h,06fh	; 4352
	defb 000h,088h,0a8h,0ffh,000h,047h	; 4358
	defb 000h,099h,0e4h,0ffh,000h,003h	; 435e
	defb 061h,029h,054h,09eh,010h,003h	; 4364
	defb 093h,049h,034h,00ch,030h,003h	; 436a
	defb 094h,0c7h,0f4h,008h,038h,003h	; 4370
	defb 098h,080h,034h,000h,07fh,0c3h	; 4376
	defb 04dh,000h,044h,080h,0ffh,083h	; 437c
	defb 04eh,000h,038h,081h,0ffh,0c7h	; 4382
	defb 026h,000h,000h,0c1h,0ffh,0ffh	; 4388
	defb 012h,000h,000h,0e1h,0ffh,0ffh	; 438e
	defb 00ch,000h,000h,0f3h,0ffh,0ffh	; 4394
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 439a

; ----------------------------------------------------------------------
; DATOS dibujo_03: corre con balon, paso 1 (toca el suelo), mirando a la
;   izquierda
;   0x43a0..0x4462  (194 bytes)
DATA_dibujo_03:
	defb 020h,006h	; 43a0
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 43a2
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 43a8
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 43ae
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 43b4
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 43ba
	defb 000h,000h,018h,0ffh,0ffh,0e7h	; 43c0
	defb 000h,000h,064h,0ffh,0ffh,083h	; 43c6
	defb 000h,087h,084h,0ffh,000h,003h	; 43cc
	defb 001h,04ah,012h,0feh,000h,001h	; 43d2
	defb 003h,04ah,02ah,0fch,000h,011h	; 43d8
	defb 004h,0b2h,04ah,0f8h,000h,031h	; 43de
	defb 009h,081h,08ah,0f0h,000h,071h	; 43e4
	defb 012h,040h,092h,0e1h,080h,061h	; 43ea
	defb 024h,020h,08ah,0c3h,0c0h,071h	; 43f0
	defb 048h,01fh,084h,087h,0e0h,07bh	; 43f6
	defb 090h,020h,0c0h,00fh,0c0h,03fh	; 43fc
	defb 0a0h,048h,040h,01fh,080h,03fh	; 4402
	defb 0c0h,048h,040h,03fh,080h,03fh	; 4408
	defb 000h,034h,090h,0ffh,0c0h,06fh	; 440e
	defb 000h,013h,0e8h,0ffh,0e0h,007h	; 4414
	defb 000h,013h,028h,0ffh,0e0h,007h	; 441a
	defb 000h,027h,0f4h,0ffh,0c0h,003h	; 4420
	defb 018h,028h,034h,0e7h,0c7h,0c3h	; 4426
	defb 024h,070h,034h,0c3h,08fh,0c3h	; 442c
	defb 026h,090h,034h,0c1h,00fh,0c3h	; 4432
	defb 067h,090h,048h,080h,00fh,087h	; 4438
	defb 0f3h,060h,030h,000h,01fh,0cfh	; 443e
	defb 0a9h,0c0h,000h,000h,03fh,0ffh	; 4444
	defb 0d4h,0e0h,000h,000h,01fh,0ffh	; 444a
	defb 07eh,020h,000h,080h,01fh,0ffh	; 4450
	defb 001h,0c0h,000h,0feh,03fh,0ffh	; 4456
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 445c

; ----------------------------------------------------------------------
; DATOS dibujo_04: con balon: paso 2 y parado botando, mirando a la izquierda
;   0x4462..0x4524  (194 bytes)
DATA_dibujo_04:
	defb 020h,006h	; 4462
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 4464
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 446a
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 4470
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 4476
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 447c
	defb 000h,087h,080h,0ffh,000h,07fh	; 4482
	defb 001h,04ah,060h,0feh,000h,01fh	; 4488
	defb 001h,04ah,010h,0feh,000h,00fh	; 448e
	defb 003h,032h,008h,0fch,000h,007h	; 4494
	defb 03eh,081h,0c4h,0c0h,000h,003h	; 449a
	defb 040h,040h,0a2h,080h,000h,041h	; 44a0
	defb 087h,0a0h,0b2h,000h,040h,041h	; 44a6
	defb 098h,013h,0c4h,007h,0e0h,003h	; 44ac
	defb 060h,01eh,018h,09fh,0e0h,007h	; 44b2
	defb 000h,022h,060h,0ffh,0c0h,01fh	; 44b8
	defb 038h,049h,0c0h,0c7h,080h,03fh	; 44be
	defb 06ch,070h,040h,083h,080h,03fh	; 44c4
	defb 0d2h,09fh,080h,001h,000h,07fh	; 44ca
	defb 0a2h,091h,000h,001h,000h,0ffh	; 44d0
	defb 0d3h,022h,000h,000h,001h,0ffh	; 44d6
	defb 06dh,022h,000h,082h,001h,0ffh	; 44dc
	defb 03ah,044h,000h,0c4h,003h,0ffh	; 44e2
	defb 001h,024h,000h,0feh,003h,0ffh	; 44e8
	defb 000h,0feh,000h,0ffh,001h,0ffh	; 44ee
	defb 000h,049h,000h,0ffh,080h,0ffh	; 44f4
	defb 000h,077h,0c0h,0ffh,080h,03fh	; 44fa
	defb 003h,0f6h,0a0h,0fch,000h,01fh	; 4500
	defb 004h,01fh,0a0h,0f8h,000h,01fh	; 4506
	defb 003h,0e0h,020h,0fch,000h,01fh	; 450c
	defb 0fch,01fh,0c0h,003h,0e0h,03fh	; 4512
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 4518
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 451e

; ----------------------------------------------------------------------
; DATOS dibujo_05: corre con balon, paso 3, mirando a la izquierda
;   0x4524..0x45e6  (194 bytes)
DATA_dibujo_05:
	defb 020h,006h	; 4524
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 4526
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 452c
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 4532
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 4538
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 453e
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 4544
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 454a
	defb 000h,087h,0c0h,0ffh,000h,03fh	; 4550
	defb 001h,04ah,020h,0feh,000h,01fh	; 4556
	defb 031h,04ah,010h,0ceh,000h,00fh	; 455c
	defb 04ah,0b1h,090h,084h,000h,00fh	; 4562
	defb 07ch,042h,048h,080h,000h,007h	; 4568
	defb 06ch,0e2h,024h,080h,000h,003h	; 456e
	defb 0d3h,011h,084h,000h,0e0h,003h	; 4574
	defb 0a2h,01fh,0f8h,001h,0e0h,007h	; 457a
	defb 0d2h,020h,080h,001h,0c0h,07fh	; 4580
	defb 06ch,040h,040h,083h,080h,03fh	; 4586
	defb 038h,048h,040h,0c7h,080h,03fh	; 458c
	defb 000h,068h,040h,0ffh,080h,03fh	; 4592
	defb 000h,05fh,090h,0ffh,080h,06fh	; 4598
	defb 000h,088h,0a8h,0ffh,000h,047h	; 459e
	defb 000h,099h,0e4h,0ffh,000h,003h	; 45a4
	defb 061h,029h,054h,09eh,010h,003h	; 45aa
	defb 093h,049h,034h,00ch,030h,003h	; 45b0
	defb 094h,0c7h,0f4h,008h,038h,003h	; 45b6
	defb 098h,080h,034h,000h,07fh,0c3h	; 45bc
	defb 04dh,000h,044h,080h,0ffh,083h	; 45c2
	defb 04eh,000h,038h,081h,0ffh,0c7h	; 45c8
	defb 026h,000h,000h,0c1h,0ffh,0ffh	; 45ce
	defb 0f2h,000h,000h,001h,0ffh,0ffh	; 45d4
	defb 00ch,000h,000h,0f3h,0ffh,0ffh	; 45da
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 45e0

; ----------------------------------------------------------------------
; DATOS dibujo_06: parado botando (toca el suelo), mirando a la izquierda
;   0x45e6..0x46a8  (194 bytes)
DATA_dibujo_06:
	defb 020h,006h	; 45e6
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 45e8
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 45ee
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 45f4
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 45fa
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 4600
	defb 000h,087h,080h,0ffh,000h,07fh	; 4606
	defb 001h,04ah,060h,0feh,000h,01fh	; 460c
	defb 003h,04ah,010h,0fch,000h,00fh	; 4612
	defb 005h,032h,008h,0f8h,000h,007h	; 4618
	defb 009h,081h,0c4h,0f0h,000h,003h	; 461e
	defb 012h,040h,0a2h,0e1h,080h,041h	; 4624
	defb 024h,020h,0b2h,0c3h,0c0h,041h	; 462a
	defb 048h,013h,0c4h,087h,0e0h,003h	; 4630
	defb 090h,01eh,018h,00fh,0e0h,007h	; 4636
	defb 0a0h,022h,060h,01fh,0c0h,01fh	; 463c
	defb 0c0h,049h,0c0h,03fh,080h,03fh	; 4642
	defb 000h,070h,040h,0ffh,080h,03fh	; 4648
	defb 000h,09fh,080h,0ffh,000h,07fh	; 464e
	defb 000h,091h,000h,0ffh,000h,0ffh	; 4654
	defb 001h,022h,000h,0feh,001h,0ffh	; 465a
	defb 001h,022h,000h,0feh,001h,0ffh	; 4660
	defb 002h,044h,000h,0fch,003h,0ffh	; 4666
	defb 001h,024h,000h,0feh,003h,0ffh	; 466c
	defb 000h,0feh,000h,0ffh,001h,0ffh	; 4672
	defb 000h,049h,000h,0ffh,080h,0ffh	; 4678
	defb 000h,077h,0c0h,0ffh,080h,03fh	; 467e
	defb 07eh,0f6h,0a0h,081h,000h,01fh	; 4684
	defb 0a9h,01fh,0a0h,000h,000h,01fh	; 468a
	defb 0d1h,0e0h,020h,000h,000h,01fh	; 4690
	defb 07eh,01fh,0c0h,081h,0e0h,03fh	; 4696
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 469c
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 46a2

; ----------------------------------------------------------------------
; DATOS dibujo_07: parado botando, el balon a media altura, mirando a la
;   izquierda
;   0x46a8..0x476a  (194 bytes)
DATA_dibujo_07:
	defb 020h,006h	; 46a8
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 46aa
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 46b0
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 46b6
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 46bc
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 46c2
	defb 000h,087h,080h,0ffh,000h,07fh	; 46c8
	defb 001h,04ah,060h,0feh,000h,01fh	; 46ce
	defb 001h,04ah,010h,0feh,000h,00fh	; 46d4
	defb 001h,032h,008h,0feh,000h,007h	; 46da
	defb 03ah,081h,0c4h,0c4h,000h,003h	; 46e0
	defb 044h,040h,0a2h,080h,000h,041h	; 46e6
	defb 07ch,0e0h,0b2h,080h,000h,041h	; 46ec
	defb 06dh,013h,0c4h,080h,0e0h,003h	; 46f2
	defb 0d2h,01eh,018h,001h,0e0h,007h	; 46f8
	defb 0a2h,022h,060h,001h,0c0h,01fh	; 46fe
	defb 0d2h,049h,0c0h,001h,080h,03fh	; 4704
	defb 06ch,070h,040h,083h,080h,03fh	; 470a
	defb 038h,09fh,080h,0c7h,000h,07fh	; 4710
	defb 000h,091h,000h,0ffh,000h,0ffh	; 4716
	defb 001h,022h,000h,0feh,001h,0ffh	; 471c
	defb 001h,022h,000h,0feh,001h,0ffh	; 4722
	defb 002h,044h,000h,0fch,003h,0ffh	; 4728
	defb 001h,024h,000h,0feh,003h,0ffh	; 472e
	defb 000h,0feh,000h,0ffh,001h,0ffh	; 4734
	defb 000h,049h,000h,0ffh,080h,0ffh	; 473a
	defb 000h,077h,0c0h,0ffh,080h,03fh	; 4740
	defb 003h,0f6h,0a0h,0fch,000h,01fh	; 4746
	defb 004h,01fh,0a0h,0f8h,000h,01fh	; 474c
	defb 003h,0e0h,020h,0fch,000h,01fh	; 4752
	defb 0fch,01fh,0c0h,003h,0e0h,03fh	; 4758
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 475e
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 4764

; ----------------------------------------------------------------------
; DATOS dibujo_08: cuerpo en el aire con el balon, mirando a la izquierda
;   0x476a..0x485c  (242 bytes)
DATA_dibujo_08:
	defb 028h,006h	; 476a
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 476c
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 4772
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 4778
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 477e
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 4784
	defb 00eh,000h,000h,0f1h,0ffh,0ffh	; 478a
	defb 015h,000h,000h,0e0h,0ffh,0ffh	; 4790
	defb 028h,080h,000h,0c0h,07fh,0ffh	; 4796
	defb 03eh,080h,000h,0c0h,07fh,0ffh	; 479c
	defb 031h,080h,000h,0c0h,07fh,0ffh	; 47a2
	defb 031h,080h,000h,0c0h,07fh,0ffh	; 47a8
	defb 028h,080h,000h,0c0h,07fh,0ffh	; 47ae
	defb 014h,080h,000h,0e0h,07fh,0ffh	; 47b4
	defb 014h,047h,000h,0e0h,038h,0ffh	; 47ba
	defb 00ah,048h,080h,0f0h,030h,07fh	; 47c0
	defb 005h,030h,080h,0f8h,000h,07fh	; 47c6
	defb 005h,001h,080h,0f8h,000h,07fh	; 47cc
	defb 002h,08eh,080h,0fch,000h,07fh	; 47d2
	defb 001h,0f0h,080h,0feh,000h,07fh	; 47d8
	defb 000h,040h,080h,0ffh,080h,07fh	; 47de
	defb 000h,021h,000h,0ffh,0c0h,0ffh	; 47e4
	defb 000h,03fh,000h,0ffh,0c0h,0ffh	; 47ea
	defb 000h,041h,080h,0ffh,080h,07fh	; 47f0
	defb 000h,050h,080h,0ffh,080h,07fh	; 47f6
	defb 000h,060h,080h,0ffh,080h,07fh	; 47fc
	defb 000h,05fh,000h,0ffh,080h,0ffh	; 4802
	defb 000h,051h,000h,0ffh,080h,0ffh	; 4808
	defb 000h,051h,000h,0ffh,080h,0ffh	; 480e
	defb 000h,052h,000h,0ffh,081h,0ffh	; 4814
	defb 000h,052h,000h,0ffh,081h,0ffh	; 481a
	defb 000h,072h,000h,0ffh,081h,0ffh	; 4820
	defb 000h,05fh,000h,0ffh,080h,0ffh	; 4826
	defb 000h,029h,000h,0ffh,0c0h,0ffh	; 482c
	defb 000h,024h,080h,0ffh,0c0h,07fh	; 4832
	defb 000h,01bh,0c0h,0ffh,0e0h,03fh	; 4838
	defb 000h,01bh,060h,0ffh,0e0h,01fh	; 483e
	defb 000h,07bh,0d0h,0ffh,080h,00fh	; 4844
	defb 000h,08fh,010h,0ffh,000h,00fh	; 484a
	defb 000h,070h,060h,0ffh,080h,01fh	; 4850
	defb 000h,00fh,080h,0ffh,0f0h,07fh	; 4856

; ----------------------------------------------------------------------
; DATOS dibujo_09: cuerpo en el aire sin el, mirando a la izquierda
;   0x485c..0x494e  (242 bytes)
DATA_dibujo_09:
	defb 028h,006h	; 485c
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 485e
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 4864
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 486a
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 4870
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 4876
	defb 018h,000h,000h,0e7h,0ffh,0ffh	; 487c
	defb 024h,000h,000h,0c3h,0ffh,0ffh	; 4882
	defb 062h,000h,000h,081h,0ffh,0ffh	; 4888
	defb 059h,080h,000h,080h,07fh,0ffh	; 488e
	defb 034h,040h,000h,0c0h,03fh,0ffh	; 4894
	defb 00ah,020h,000h,0f0h,01fh,0ffh	; 489a
	defb 005h,018h,000h,0f8h,007h,0ffh	; 48a0
	defb 002h,084h,000h,0fch,003h,0ffh	; 48a6
	defb 001h,062h,000h,0feh,001h,0ffh	; 48ac
	defb 000h,0d1h,080h,0ffh,000h,07fh	; 48b2
	defb 000h,0a8h,040h,0ffh,000h,03fh	; 48b8
	defb 000h,0a4h,040h,0ffh,000h,03fh	; 48be
	defb 000h,05bh,080h,0ffh,080h,07fh	; 48c4
	defb 000h,040h,080h,0ffh,080h,07fh	; 48ca
	defb 000h,020h,080h,0ffh,0c0h,07fh	; 48d0
	defb 000h,021h,000h,0ffh,0c0h,0ffh	; 48d6
	defb 000h,03fh,000h,0ffh,0c0h,0ffh	; 48dc
	defb 000h,041h,080h,0ffh,080h,07fh	; 48e2
	defb 000h,050h,080h,0ffh,080h,07fh	; 48e8
	defb 000h,060h,080h,0ffh,080h,07fh	; 48ee
	defb 000h,05fh,000h,0ffh,080h,0ffh	; 48f4
	defb 000h,051h,000h,0ffh,080h,0ffh	; 48fa
	defb 000h,051h,000h,0ffh,080h,0ffh	; 4900
	defb 000h,052h,000h,0ffh,081h,0ffh	; 4906
	defb 000h,052h,000h,0ffh,081h,0ffh	; 490c
	defb 000h,072h,000h,0ffh,081h,0ffh	; 4912
	defb 000h,05fh,000h,0ffh,080h,0ffh	; 4918
	defb 000h,029h,000h,0ffh,0c0h,0ffh	; 491e
	defb 000h,024h,080h,0ffh,0c0h,07fh	; 4924
	defb 000h,01bh,0c0h,0ffh,0e0h,03fh	; 492a
	defb 000h,01bh,060h,0ffh,0e0h,01fh	; 4930
	defb 000h,07bh,0d0h,0ffh,080h,00fh	; 4936
	defb 000h,08fh,010h,0ffh,000h,00fh	; 493c
	defb 000h,070h,060h,0ffh,080h,01fh	; 4942
	defb 000h,00fh,080h,0ffh,0f0h,07fh	; 4948

; ----------------------------------------------------------------------
; DATOS dibujo_0A: cabeza de J2, mirando a la izquierda
;   0x494e..0x49b0  (98 bytes)
DATA_dibujo_0A:
	defb 010h,006h	; 494e
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 4950
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 4956
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 495c
	defb 000h,0feh,000h,0ffh,001h,0ffh	; 4962
	defb 001h,0feh,000h,0feh,001h,0ffh	; 4968
	defb 001h,0ffh,000h,0feh,000h,0ffh	; 496e
	defb 003h,087h,000h,0fch,000h,0ffh	; 4974
	defb 001h,037h,000h,0feh,000h,0ffh	; 497a
	defb 000h,0a3h,000h,0ffh,000h,0ffh	; 4980
	defb 001h,003h,000h,0feh,000h,0ffh	; 4986
	defb 001h,003h,000h,0feh,000h,0ffh	; 498c
	defb 000h,0e2h,000h,0ffh,001h,0ffh	; 4992
	defb 001h,004h,000h,0feh,003h,0ffh	; 4998
	defb 002h,00ch,000h,0fch,003h,0ffh	; 499e
	defb 002h,014h,000h,0fch,003h,0ffh	; 49a4
	defb 001h,0e0h,000h,0feh,01fh,0ffh	; 49aa

; ----------------------------------------------------------------------
; DATOS dibujo_0B: cabeza de J1, mirando a la izquierda
;   0x49b0..0x4a12  (98 bytes)
DATA_dibujo_0B:
	defb 010h,006h	; 49b0
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 49b2
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 49b8
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 49be
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 49c4
	defb 001h,0fch,000h,0feh,003h,0ffh	; 49ca
	defb 003h,0ffh,000h,0fch,000h,0ffh	; 49d0
	defb 003h,0ffh,000h,0fch,000h,0ffh	; 49d6
	defb 001h,00fh,080h,0feh,000h,07fh	; 49dc
	defb 001h,06fh,080h,0feh,000h,07fh	; 49e2
	defb 002h,043h,080h,0fch,000h,07fh	; 49e8
	defb 004h,003h,080h,0f8h,000h,07fh	; 49ee
	defb 007h,007h,000h,0f8h,000h,0ffh	; 49f4
	defb 001h,0c7h,000h,0feh,000h,0ffh	; 49fa
	defb 001h,006h,000h,0feh,001h,0ffh	; 4a00
	defb 001h,014h,000h,0feh,003h,0ffh	; 4a06
	defb 001h,0e0h,000h,0feh,01fh,0ffh	; 4a0c

; ----------------------------------------------------------------------
; DATOS dibujo_0C: corre sin balon, paso 1, mirando a la derecha
;   0x4a12..0x4ad4  (194 bytes)
DATA_dibujo_0C:
	defb 020h,006h	; 4a12
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 4a14
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 4a1a
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 4a20
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 4a26
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 4a2c
	defb 018h,000h,000h,0e7h,0ffh,0ffh	; 4a32
	defb 026h,000h,000h,0c1h,0ffh,0ffh	; 4a38
	defb 021h,0e1h,000h,0c0h,000h,0ffh	; 4a3e
	defb 048h,052h,080h,080h,000h,07fh	; 4a44
	defb 054h,052h,08ch,088h,000h,073h	; 4a4a
	defb 052h,04dh,092h,08ch,000h,061h	; 4a50
	defb 051h,082h,062h,08eh,000h,001h	; 4a56
	defb 049h,006h,04ch,086h,000h,003h	; 4a5c
	defb 051h,009h,010h,08eh,006h,00fh	; 4a62
	defb 021h,0f8h,0e0h,0deh,007h,01fh	; 4a68
	defb 003h,004h,000h,0fch,003h,0ffh	; 4a6e
	defb 002h,012h,000h,0fch,001h,0ffh	; 4a74
	defb 002h,012h,000h,0fch,001h,0ffh	; 4a7a
	defb 009h,03ch,000h,0f6h,003h,0ffh	; 4a80
	defb 017h,0c8h,000h,0e0h,007h,0ffh	; 4a86
	defb 014h,088h,000h,0e0h,007h,0ffh	; 4a8c
	defb 02fh,0c4h,000h,0c0h,003h,0ffh	; 4a92
	defb 02ch,02ch,018h,0c3h,0c3h,0e7h	; 4a98
	defb 02ch,012h,024h,0c3h,0e1h,0c3h	; 4a9e
	defb 02ch,009h,064h,0c3h,0f0h,083h	; 4aa4
	defb 012h,00bh,0e4h,0e1h,0f0h,003h	; 4aaa
	defb 00ch,005h,0c8h,0f3h,0f8h,007h	; 4ab0
	defb 000h,007h,090h,0ffh,0f8h,00fh	; 4ab6
	defb 000h,007h,020h,0ffh,0f8h,01fh	; 4abc
	defb 000h,004h,040h,0ffh,0f8h,03fh	; 4ac2
	defb 000h,003h,080h,0ffh,0fch,07fh	; 4ac8
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 4ace

; ----------------------------------------------------------------------
; DATOS dibujo_0D: sin balon, quieto o paso 2, mirando a la derecha
;   0x4ad4..0x4b96  (194 bytes)
DATA_dibujo_0D:
	defb 020h,006h	; 4ad4
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 4ad6
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 4adc
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 4ae2
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 4ae8
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 4aee
	defb 001h,0e1h,000h,0feh,000h,0ffh	; 4af4
	defb 006h,052h,080h,0f8h,000h,07fh	; 4afa
	defb 008h,052h,080h,0f0h,000h,07fh	; 4b00
	defb 010h,04ch,080h,0e0h,000h,07fh	; 4b06
	defb 023h,081h,000h,0c0h,000h,0ffh	; 4b0c
	defb 045h,002h,000h,082h,001h,0ffh	; 4b12
	defb 04dh,005h,000h,082h,000h,0ffh	; 4b18
	defb 023h,0c8h,0f8h,0c0h,000h,007h	; 4b1e
	defb 018h,07ch,008h,0e0h,000h,007h	; 4b24
	defb 006h,047h,0c8h,0f8h,000h,007h	; 4b2a
	defb 003h,092h,030h,0fch,001h,0cfh	; 4b30
	defb 002h,00eh,000h,0fch,001h,0ffh	; 4b36
	defb 001h,0f9h,000h,0feh,000h,0ffh	; 4b3c
	defb 000h,089h,000h,0ffh,000h,0ffh	; 4b42
	defb 000h,044h,080h,0ffh,080h,07fh	; 4b48
	defb 000h,044h,080h,0ffh,080h,07fh	; 4b4e
	defb 000h,022h,040h,0ffh,0c0h,03fh	; 4b54
	defb 000h,024h,080h,0ffh,0c0h,07fh	; 4b5a
	defb 000h,07fh,000h,0ffh,080h,0ffh	; 4b60
	defb 000h,092h,000h,0ffh,001h,0ffh	; 4b66
	defb 003h,0eeh,000h,0fch,011h,0ffh	; 4b6c
	defb 005h,06fh,0c0h,0f8h,010h,03fh	; 4b72
	defb 005h,0f8h,020h,0f8h,000h,01fh	; 4b78
	defb 004h,007h,0c0h,0f8h,000h,03fh	; 4b7e
	defb 003h,0f8h,000h,0fch,007h,0ffh	; 4b84
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 4b8a
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 4b90

; ----------------------------------------------------------------------
; DATOS dibujo_0E: corre sin balon, paso 3, mirando a la derecha
;   0x4b96..0x4c58  (194 bytes)
DATA_dibujo_0E:
	defb 020h,006h	; 4b96
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 4b98
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 4b9e
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 4ba4
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 4baa
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 4bb0
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 4bb6
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 4bbc
	defb 003h,0c2h,000h,0fch,001h,0ffh	; 4bc2
	defb 004h,0a5h,000h,0f8h,000h,0ffh	; 4bc8
	defb 008h,0a5h,000h,0f0h,000h,0ffh	; 4bce
	defb 009h,099h,000h,0f0h,000h,0ffh	; 4bd4
	defb 012h,042h,000h,0e0h,001h,0ffh	; 4bda
	defb 024h,044h,000h,0c0h,003h,0ffh	; 4be0
	defb 021h,08ah,000h,0c0h,001h,0ffh	; 4be6
	defb 01fh,0f9h,000h,0e0h,000h,0ffh	; 4bec
	defb 001h,005h,000h,0feh,000h,0ffh	; 4bf2
	defb 002h,002h,000h,0fch,001h,0ffh	; 4bf8
	defb 002h,012h,000h,0fch,001h,0ffh	; 4bfe
	defb 002h,016h,000h,0fch,001h,0ffh	; 4c04
	defb 009h,0fah,000h,0f6h,001h,0ffh	; 4c0a
	defb 015h,011h,000h,0e2h,000h,0ffh	; 4c10
	defb 027h,099h,000h,0c0h,000h,0ffh	; 4c16
	defb 02ah,094h,086h,0c0h,008h,079h	; 4c1c
	defb 02ch,092h,0c9h,0c0h,00ch,030h	; 4c22
	defb 02fh,0e3h,029h,0c0h,01ch,010h	; 4c28
	defb 02ch,001h,019h,0c3h,0feh,000h	; 4c2e
	defb 022h,000h,0b2h,0c1h,0ffh,001h	; 4c34
	defb 01ch,000h,072h,0e3h,0ffh,081h	; 4c3a
	defb 000h,000h,064h,0ffh,0ffh,083h	; 4c40
	defb 000h,000h,048h,0ffh,0ffh,087h	; 4c46
	defb 000h,000h,030h,0ffh,0ffh,0cfh	; 4c4c
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 4c52

; ----------------------------------------------------------------------
; DATOS dibujo_0F: corre con balon, paso 1 (toca el suelo), mirando a la
;   derecha
;   0x4c58..0x4d1a  (194 bytes)
DATA_dibujo_0F:
	defb 020h,006h	; 4c58
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 4c5a
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 4c60
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 4c66
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 4c6c
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 4c72
	defb 018h,000h,000h,0e7h,0ffh,0ffh	; 4c78
	defb 026h,000h,000h,0c1h,0ffh,0ffh	; 4c7e
	defb 021h,0e1h,000h,0c0h,000h,0ffh	; 4c84
	defb 048h,052h,080h,080h,000h,07fh	; 4c8a
	defb 054h,052h,0c0h,088h,000h,03fh	; 4c90
	defb 052h,04dh,020h,08ch,000h,01fh	; 4c96
	defb 051h,081h,090h,08eh,000h,00fh	; 4c9c
	defb 049h,002h,048h,086h,001h,087h	; 4ca2
	defb 051h,004h,024h,08eh,003h,0c3h	; 4ca8
	defb 021h,0f8h,012h,0deh,007h,0e1h	; 4cae
	defb 003h,004h,009h,0fch,003h,0f0h	; 4cb4
	defb 002h,012h,005h,0fch,001h,0f8h	; 4cba
	defb 002h,012h,003h,0fch,001h,0fch	; 4cc0
	defb 009h,02ch,000h,0f6h,003h,0ffh	; 4cc6
	defb 017h,0c8h,000h,0e0h,007h,0ffh	; 4ccc
	defb 014h,0c8h,000h,0e0h,007h,0ffh	; 4cd2
	defb 02fh,0e4h,000h,0c0h,003h,0ffh	; 4cd8
	defb 02ch,014h,018h,0c3h,0e3h,0e7h	; 4cde
	defb 02ch,00eh,024h,0c3h,0f1h,0c3h	; 4ce4
	defb 02ch,009h,064h,0c3h,0f0h,083h	; 4cea
	defb 012h,009h,0e4h,0e1h,0f0h,001h	; 4cf0
	defb 00ch,006h,0ceh,0f3h,0f8h,000h	; 4cf6
	defb 000h,003h,095h,0ffh,0fch,000h	; 4cfc
	defb 000h,007h,029h,0ffh,0f8h,000h	; 4d02
	defb 000h,004h,07eh,0ffh,0f8h,001h	; 4d08
	defb 000h,003h,080h,0ffh,0fch,07fh	; 4d0e
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 4d14

; ----------------------------------------------------------------------
; DATOS dibujo_10: con balon: paso 2 y parado botando, mirando a la derecha
;   0x4d1a..0x4ddc  (194 bytes)
DATA_dibujo_10:
	defb 020h,006h	; 4d1a
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 4d1c
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 4d22
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 4d28
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 4d2e
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 4d34
	defb 001h,0e1h,000h,0feh,000h,0ffh	; 4d3a
	defb 006h,052h,080h,0f8h,000h,07fh	; 4d40
	defb 008h,052h,080h,0f0h,000h,07fh	; 4d46
	defb 010h,04ch,0c0h,0e0h,000h,03fh	; 4d4c
	defb 023h,081h,07ch,0c0h,000h,003h	; 4d52
	defb 045h,002h,002h,082h,000h,001h	; 4d58
	defb 04dh,005h,0e1h,082h,002h,000h	; 4d5e
	defb 023h,0c8h,019h,0c0h,007h,0e0h	; 4d64
	defb 018h,078h,006h,0e0h,007h,0f9h	; 4d6a
	defb 006h,044h,000h,0f8h,003h,0ffh	; 4d70
	defb 003h,092h,01ch,0fch,001h,0e3h	; 4d76
	defb 002h,00eh,036h,0fch,001h,0c1h	; 4d7c
	defb 001h,0f9h,069h,0feh,000h,080h	; 4d82
	defb 000h,089h,051h,0ffh,000h,080h	; 4d88
	defb 000h,044h,0e9h,0ffh,080h,000h	; 4d8e
	defb 000h,044h,0b6h,0ffh,080h,041h	; 4d94
	defb 000h,022h,05ch,0ffh,0c0h,023h	; 4d9a
	defb 000h,024h,080h,0ffh,0c0h,07fh	; 4da0
	defb 000h,07fh,000h,0ffh,080h,0ffh	; 4da6
	defb 000h,092h,000h,0ffh,001h,0ffh	; 4dac
	defb 003h,0eeh,000h,0fch,001h,0ffh	; 4db2
	defb 005h,06fh,0c0h,0f8h,000h,03fh	; 4db8
	defb 005h,0f8h,020h,0f8h,000h,01fh	; 4dbe
	defb 004h,007h,0c0h,0f8h,000h,03fh	; 4dc4
	defb 003h,0f8h,03fh,0fch,007h,0c0h	; 4dca
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 4dd0
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 4dd6

; ----------------------------------------------------------------------
; DATOS dibujo_11: corre con balon, paso 3, mirando a la derecha
;   0x4ddc..0x4e9e  (194 bytes)
DATA_dibujo_11:
	defb 020h,006h	; 4ddc
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 4dde
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 4de4
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 4dea
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 4df0
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 4df6
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 4dfc
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 4e02
	defb 003h,0e1h,000h,0fch,000h,0ffh	; 4e08
	defb 004h,052h,080h,0f8h,000h,07fh	; 4e0e
	defb 008h,052h,08ch,0f0h,000h,073h	; 4e14
	defb 009h,08dh,052h,0f0h,000h,021h	; 4e1a
	defb 012h,042h,03eh,0e0h,000h,001h	; 4e20
	defb 024h,047h,036h,0c0h,000h,001h	; 4e26
	defb 021h,088h,0e9h,0c0h,007h,000h	; 4e2c
	defb 01fh,0f8h,051h,0e0h,007h,080h	; 4e32
	defb 001h,004h,069h,0feh,003h,080h	; 4e38
	defb 002h,002h,036h,0fch,001h,0c1h	; 4e3e
	defb 002h,012h,01ch,0fch,001h,0e3h	; 4e44
	defb 002h,016h,000h,0fch,001h,0ffh	; 4e4a
	defb 009h,0fah,000h,0f6h,001h,0ffh	; 4e50
	defb 015h,011h,000h,0e2h,000h,0ffh	; 4e56
	defb 027h,099h,000h,0c0h,000h,0ffh	; 4e5c
	defb 02ah,094h,086h,0c0h,008h,079h	; 4e62
	defb 02ch,092h,0c9h,0c0h,00ch,030h	; 4e68
	defb 02fh,0e3h,029h,0c0h,01ch,010h	; 4e6e
	defb 02ch,001h,019h,0c3h,0feh,000h	; 4e74
	defb 022h,000h,0b2h,0c1h,0ffh,001h	; 4e7a
	defb 01ch,000h,072h,0e3h,0ffh,081h	; 4e80
	defb 000h,000h,064h,0ffh,0ffh,083h	; 4e86
	defb 000h,000h,04fh,0ffh,0ffh,080h	; 4e8c
	defb 000h,000h,030h,0ffh,0ffh,0cfh	; 4e92
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 4e98

; ----------------------------------------------------------------------
; DATOS dibujo_12: parado botando (toca el suelo), mirando a la derecha
;   0x4e9e..0x4f60  (194 bytes)
DATA_dibujo_12:
	defb 020h,006h	; 4e9e
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 4ea0
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 4ea6
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 4eac
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 4eb2
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 4eb8
	defb 001h,0e1h,000h,0feh,000h,0ffh	; 4ebe
	defb 006h,052h,080h,0f8h,000h,07fh	; 4ec4
	defb 008h,052h,0c0h,0f0h,000h,03fh	; 4eca
	defb 010h,04ch,0a0h,0e0h,000h,01fh	; 4ed0
	defb 023h,081h,090h,0c0h,000h,00fh	; 4ed6
	defb 045h,002h,048h,082h,001h,087h	; 4edc
	defb 04dh,004h,024h,082h,003h,0c3h	; 4ee2
	defb 023h,0c8h,012h,0c0h,007h,0e1h	; 4ee8
	defb 018h,078h,009h,0e0h,007h,0f0h	; 4eee
	defb 006h,044h,005h,0f8h,003h,0f8h	; 4ef4
	defb 003h,092h,003h,0fch,001h,0fch	; 4efa
	defb 002h,00eh,000h,0fch,001h,0ffh	; 4f00
	defb 001h,0f9h,000h,0feh,000h,0ffh	; 4f06
	defb 000h,089h,000h,0ffh,000h,0ffh	; 4f0c
	defb 000h,044h,080h,0ffh,080h,07fh	; 4f12
	defb 000h,044h,080h,0ffh,080h,07fh	; 4f18
	defb 000h,022h,040h,0ffh,0c0h,03fh	; 4f1e
	defb 000h,024h,080h,0ffh,0c0h,07fh	; 4f24
	defb 000h,07fh,000h,0ffh,080h,0ffh	; 4f2a
	defb 000h,092h,000h,0ffh,001h,0ffh	; 4f30
	defb 003h,0eeh,000h,0fch,001h,0ffh	; 4f36
	defb 005h,06fh,07eh,0f8h,000h,081h	; 4f3c
	defb 005h,0f8h,0d5h,0f8h,000h,000h	; 4f42
	defb 004h,007h,0a9h,0f8h,000h,000h	; 4f48
	defb 003h,0f8h,07eh,0fch,007h,081h	; 4f4e
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 4f54
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 4f5a

; ----------------------------------------------------------------------
; DATOS dibujo_13: parado botando, el balon a media altura, mirando a la
;   derecha
;   0x4f60..0x5022  (194 bytes)
DATA_dibujo_13:
	defb 020h,006h	; 4f60
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 4f62
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 4f68
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 4f6e
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 4f74
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 4f7a
	defb 001h,0e1h,000h,0feh,000h,0ffh	; 4f80
	defb 006h,052h,080h,0f8h,000h,07fh	; 4f86
	defb 008h,052h,080h,0f0h,000h,07fh	; 4f8c
	defb 010h,04ch,080h,0e0h,000h,07fh	; 4f92
	defb 023h,081h,05ch,0c0h,000h,023h	; 4f98
	defb 045h,002h,022h,082h,000h,001h	; 4f9e
	defb 04dh,007h,03eh,082h,000h,001h	; 4fa4
	defb 023h,0c8h,0b6h,0c0h,007h,001h	; 4faa
	defb 018h,078h,069h,0e0h,007h,080h	; 4fb0
	defb 006h,044h,051h,0f8h,003h,080h	; 4fb6
	defb 003h,092h,069h,0fch,001h,080h	; 4fbc
	defb 002h,00eh,036h,0fch,001h,0c1h	; 4fc2
	defb 001h,0f9h,01ch,0feh,000h,0e3h	; 4fc8
	defb 000h,089h,000h,0ffh,000h,0ffh	; 4fce
	defb 000h,044h,080h,0ffh,080h,07fh	; 4fd4
	defb 000h,044h,080h,0ffh,080h,07fh	; 4fda
	defb 000h,022h,040h,0ffh,0c0h,03fh	; 4fe0
	defb 000h,024h,080h,0ffh,0c0h,07fh	; 4fe6
	defb 000h,07fh,000h,0ffh,080h,0ffh	; 4fec
	defb 000h,092h,000h,0ffh,001h,0ffh	; 4ff2
	defb 003h,0eeh,000h,0fch,001h,0ffh	; 4ff8
	defb 005h,06fh,0c0h,0f8h,000h,03fh	; 4ffe
	defb 005h,0f8h,020h,0f8h,000h,01fh	; 5004
	defb 004h,007h,0c0h,0f8h,000h,03fh	; 500a
	defb 003h,0f8h,03fh,0fch,007h,0c0h	; 5010
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 5016
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 501c

; ----------------------------------------------------------------------
; DATOS dibujo_14: cuerpo en el aire con el balon, mirando a la derecha
;   0x5022..0x5114  (242 bytes)
DATA_dibujo_14:
	defb 028h,006h	; 5022
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 5024
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 502a
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 5030
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 5036
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 503c
	defb 000h,000h,070h,0ffh,0ffh,08fh	; 5042
	defb 000h,000h,0d8h,0ffh,0ffh,007h	; 5048
	defb 000h,001h,0a4h,0ffh,0feh,003h	; 504e
	defb 000h,001h,07ch,0ffh,0feh,003h	; 5054
	defb 000h,001h,08ch,0ffh,0feh,003h	; 505a
	defb 000h,001h,08ch,0ffh,0feh,003h	; 5060
	defb 000h,001h,014h,0ffh,0feh,003h	; 5066
	defb 000h,001h,028h,0ffh,0feh,007h	; 506c
	defb 000h,0e2h,028h,0ffh,01ch,007h	; 5072
	defb 001h,012h,050h,0feh,00ch,00fh	; 5078
	defb 001h,00ch,0a0h,0feh,000h,01fh	; 507e
	defb 001h,080h,0a0h,0feh,000h,01fh	; 5084
	defb 001h,071h,040h,0feh,000h,03fh	; 508a
	defb 001h,00fh,080h,0feh,000h,07fh	; 5090
	defb 001h,002h,000h,0feh,001h,0ffh	; 5096
	defb 000h,084h,000h,0ffh,003h,0ffh	; 509c
	defb 000h,0fch,000h,0ffh,003h,0ffh	; 50a2
	defb 001h,082h,000h,0feh,001h,0ffh	; 50a8
	defb 001h,00ah,000h,0feh,001h,0ffh	; 50ae
	defb 001h,006h,000h,0feh,001h,0ffh	; 50b4
	defb 000h,0fah,000h,0ffh,001h,0ffh	; 50ba
	defb 000h,08ah,000h,0ffh,001h,0ffh	; 50c0
	defb 000h,08ah,000h,0ffh,001h,0ffh	; 50c6
	defb 000h,04ah,000h,0ffh,081h,0ffh	; 50cc
	defb 000h,04ah,000h,0ffh,081h,0ffh	; 50d2
	defb 000h,04eh,000h,0ffh,081h,0ffh	; 50d8
	defb 000h,0fah,000h,0ffh,001h,0ffh	; 50de
	defb 000h,094h,000h,0ffh,003h,0ffh	; 50e4
	defb 001h,024h,000h,0feh,003h,0ffh	; 50ea
	defb 003h,0d8h,000h,0fch,007h,0ffh	; 50f0
	defb 006h,0d8h,000h,0f8h,007h,0ffh	; 50f6
	defb 00bh,0deh,000h,0f0h,001h,0ffh	; 50fc
	defb 008h,0f1h,000h,0f0h,000h,0ffh	; 5102
	defb 006h,00eh,000h,0f8h,001h,0ffh	; 5108
	defb 001h,0f0h,000h,0feh,00fh,0ffh	; 510e

; ----------------------------------------------------------------------
; DATOS dibujo_15: cuerpo en el aire sin el, mirando a la derecha
;   0x5114..0x5206  (242 bytes)
DATA_dibujo_15:
	defb 028h,006h	; 5114
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 5116
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 511c
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 5122
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 5128
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 512e
	defb 000h,000h,018h,0ffh,0ffh,0e7h	; 5134
	defb 000h,000h,024h,0ffh,0ffh,0c3h	; 513a
	defb 000h,000h,046h,0ffh,0ffh,081h	; 5140
	defb 000h,001h,09ah,0ffh,0feh,001h	; 5146
	defb 000h,002h,02ch,0ffh,0fch,003h	; 514c
	defb 000h,004h,050h,0ffh,0f8h,00fh	; 5152
	defb 000h,018h,0a0h,0ffh,0e0h,01fh	; 5158
	defb 000h,021h,040h,0ffh,0c0h,03fh	; 515e
	defb 000h,046h,080h,0ffh,080h,07fh	; 5164
	defb 001h,08bh,000h,0feh,000h,0ffh	; 516a
	defb 002h,015h,000h,0fch,000h,0ffh	; 5170
	defb 002h,025h,000h,0fch,000h,0ffh	; 5176
	defb 001h,0dah,000h,0feh,001h,0ffh	; 517c
	defb 001h,002h,000h,0feh,001h,0ffh	; 5182
	defb 001h,004h,000h,0feh,003h,0ffh	; 5188
	defb 000h,084h,000h,0ffh,003h,0ffh	; 518e
	defb 000h,0fch,000h,0ffh,003h,0ffh	; 5194
	defb 001h,082h,000h,0feh,001h,0ffh	; 519a
	defb 001h,00ah,000h,0feh,001h,0ffh	; 51a0
	defb 001h,006h,000h,0feh,001h,0ffh	; 51a6
	defb 000h,0fah,000h,0ffh,001h,0ffh	; 51ac
	defb 000h,08ah,000h,0ffh,001h,0ffh	; 51b2
	defb 000h,08ah,000h,0ffh,001h,0ffh	; 51b8
	defb 000h,04ah,000h,0ffh,081h,0ffh	; 51be
	defb 000h,04ah,000h,0ffh,081h,0ffh	; 51c4
	defb 000h,04eh,000h,0ffh,081h,0ffh	; 51ca
	defb 000h,0fah,000h,0ffh,001h,0ffh	; 51d0
	defb 000h,094h,000h,0ffh,003h,0ffh	; 51d6
	defb 001h,024h,000h,0feh,003h,0ffh	; 51dc
	defb 003h,0d8h,000h,0fch,007h,0ffh	; 51e2
	defb 006h,0d8h,000h,0f8h,007h,0ffh	; 51e8
	defb 00bh,0deh,000h,0f0h,001h,0ffh	; 51ee
	defb 008h,0f1h,000h,0f0h,000h,0ffh	; 51f4
	defb 006h,00eh,000h,0f8h,001h,0ffh	; 51fa
	defb 001h,0f0h,000h,0feh,00fh,0ffh	; 5200

; ----------------------------------------------------------------------
; DATOS dibujo_16: cabeza de J2, mirando a la derecha
;   0x5206..0x5268  (98 bytes)
DATA_dibujo_16:
	defb 010h,006h	; 5206
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 5208
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 520e
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 5214
	defb 000h,07fh,000h,0ffh,080h,0ffh	; 521a
	defb 000h,07fh,080h,0ffh,080h,07fh	; 5220
	defb 000h,0ffh,080h,0ffh,000h,07fh	; 5226
	defb 000h,0e1h,0c0h,0ffh,000h,03fh	; 522c
	defb 000h,0ech,080h,0ffh,000h,07fh	; 5232
	defb 000h,0c5h,000h,0ffh,000h,0ffh	; 5238
	defb 000h,0c0h,080h,0ffh,000h,07fh	; 523e
	defb 000h,0c0h,080h,0ffh,000h,07fh	; 5244
	defb 000h,047h,000h,0ffh,080h,0ffh	; 524a
	defb 000h,020h,080h,0ffh,0c0h,07fh	; 5250
	defb 000h,030h,040h,0ffh,0c0h,03fh	; 5256
	defb 000h,028h,040h,0ffh,0c0h,03fh	; 525c
	defb 000h,007h,080h,0ffh,0f8h,07fh	; 5262

; ----------------------------------------------------------------------
; DATOS dibujo_17: cabeza de J1, mirando a la derecha
;   0x5268..0x52ca  (98 bytes)
DATA_dibujo_17:
	defb 010h,006h	; 5268
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 526a
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 5270
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 5276
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 527c
	defb 000h,03fh,080h,0ffh,0c0h,07fh	; 5282
	defb 000h,0ffh,0c0h,0ffh,000h,03fh	; 5288
	defb 000h,0ffh,0c0h,0ffh,000h,03fh	; 528e
	defb 001h,0f0h,080h,0feh,000h,07fh	; 5294
	defb 001h,0f6h,080h,0feh,000h,07fh	; 529a
	defb 001h,0c2h,040h,0feh,000h,03fh	; 52a0
	defb 001h,0c0h,020h,0feh,000h,01fh	; 52a6
	defb 000h,0e0h,0e0h,0ffh,000h,01fh	; 52ac
	defb 000h,0e3h,080h,0ffh,000h,07fh	; 52b2
	defb 000h,060h,080h,0ffh,080h,07fh	; 52b8
	defb 000h,028h,080h,0ffh,0c0h,07fh	; 52be
	defb 000h,007h,080h,0ffh,0f8h,07fh	; 52c4

; ----------------------------------------------------------------------
; DATOS dibujo_18: corre sin balon, paso 1, de frente
;   0x52ca..0x538c  (194 bytes)
DATA_dibujo_18:
	defb 020h,006h	; 52ca
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 52cc
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 52d2
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 52d8
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 52de
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 52e4
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 52ea
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 52f0
	defb 007h,081h,0f0h,0f8h,000h,00fh	; 52f6
	defb 009h,042h,08ch,0f0h,000h,003h	; 52fc
	defb 011h,024h,082h,0e0h,000h,001h	; 5302
	defb 013h,018h,0f2h,0e0h,000h,001h	; 5308
	defb 023h,061h,00ah,0c0h,000h,0f1h	; 530e
	defb 010h,091h,012h,0e0h,000h,0e1h	; 5314
	defb 00ch,011h,012h,0f0h,000h,0e1h	; 531a
	defb 003h,0e1h,00ch,0fch,000h,0f3h	; 5320
	defb 000h,066h,000h,0ffh,081h,0ffh	; 5326
	defb 000h,05ah,000h,0ffh,081h,0ffh	; 532c
	defb 000h,081h,000h,0ffh,000h,0ffh	; 5332
	defb 001h,011h,000h,0feh,000h,0ffh	; 5338
	defb 002h,093h,000h,0fch,000h,0ffh	; 533e
	defb 004h,06ch,080h,0f8h,010h,07fh	; 5344
	defb 008h,0c4h,080h,0f0h,038h,07fh	; 534a
	defb 011h,045h,0c0h,0e0h,038h,03fh	; 5350
	defb 013h,043h,040h,0e0h,03ch,03fh	; 5356
	defb 00fh,042h,058h,0f0h,03ch,027h	; 535c
	defb 001h,042h,064h,0feh,03ch,003h	; 5362
	defb 002h,041h,064h,0fch,03eh,003h	; 5368
	defb 003h,081h,0c4h,0fch,07eh,003h	; 536e
	defb 000h,001h,088h,0ffh,0feh,007h	; 5374
	defb 000h,001h,010h,0ffh,0feh,00fh	; 537a
	defb 000h,001h,020h,0ffh,0feh,01fh	; 5380
	defb 000h,000h,0c0h,0ffh,0ffh,03fh	; 5386

; ----------------------------------------------------------------------
; DATOS dibujo_19: sin balon, quieto o paso 2, de frente
;   0x538c..0x544e  (194 bytes)
DATA_dibujo_19:
	defb 020h,006h	; 538c
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 538e
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 5394
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 539a
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 53a0
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 53a6
	defb 007h,081h,0e0h,0f8h,000h,01fh	; 53ac
	defb 009h,042h,090h,0f0h,000h,00fh	; 53b2
	defb 011h,024h,088h,0e0h,000h,007h	; 53b8
	defb 013h,018h,0c8h,0e0h,000h,007h	; 53be
	defb 025h,000h,0a4h,0c2h,000h,043h	; 53c4
	defb 024h,081h,024h,0c3h,000h,0c3h	; 53ca
	defb 024h,081h,024h,0c3h,000h,0c3h	; 53d0
	defb 012h,081h,048h,0e1h,000h,087h	; 53d6
	defb 012h,046h,048h,0e1h,081h,087h	; 53dc
	defb 014h,0b9h,028h,0e3h,000h,0c7h	; 53e2
	defb 00ch,081h,030h,0f3h,000h,0cfh	; 53e8
	defb 001h,008h,080h,0feh,000h,07fh	; 53ee
	defb 001h,008h,080h,0feh,000h,07fh	; 53f4
	defb 001h,0f7h,080h,0feh,008h,07fh	; 53fa
	defb 002h,024h,040h,0fch,018h,03fh	; 5400
	defb 002h,024h,040h,0fch,018h,03fh	; 5406
	defb 004h,042h,020h,0f8h,03ch,01fh	; 540c
	defb 002h,042h,040h,0fch,03ch,03fh	; 5412
	defb 003h,0c3h,0c0h,0fch,03ch,03fh	; 5418
	defb 002h,042h,040h,0fch,03ch,03fh	; 541e
	defb 001h,024h,080h,0feh,018h,07fh	; 5424
	defb 001h,0e7h,080h,0feh,018h,07fh	; 542a
	defb 003h,0e7h,0c0h,0fch,018h,03fh	; 5430
	defb 006h,066h,060h,0f8h,018h,01fh	; 5436
	defb 004h,024h,020h,0f8h,018h,01fh	; 543c
	defb 003h,0c3h,0c0h,0fch,03ch,03fh	; 5442
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 5448

; ----------------------------------------------------------------------
; DATOS dibujo_1A: corre sin balon, paso 3, de frente
;   0x544e..0x5510  (194 bytes)
DATA_dibujo_1A:
	defb 020h,006h	; 544e
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 5450
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 5456
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 545c
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 5462
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 5468
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 546e
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 5474
	defb 00fh,081h,0e0h,0f0h,000h,01fh	; 547a
	defb 031h,042h,090h,0c0h,000h,00fh	; 5480
	defb 041h,024h,088h,080h,000h,007h	; 5486
	defb 04fh,018h,0c8h,080h,000h,007h	; 548c
	defb 051h,00dh,0c4h,08eh,000h,003h	; 5492
	defb 048h,092h,008h,087h,000h,007h	; 5498
	defb 048h,090h,030h,087h,000h,00fh	; 549e
	defb 030h,08fh,0c0h,0cfh,000h,03fh	; 54a4
	defb 000h,0e6h,000h,0ffh,001h,0ffh	; 54aa
	defb 000h,05ah,000h,0ffh,081h,0ffh	; 54b0
	defb 000h,081h,000h,0ffh,000h,0ffh	; 54b6
	defb 000h,088h,080h,0ffh,000h,07fh	; 54bc
	defb 000h,0c9h,080h,0ffh,000h,07fh	; 54c2
	defb 001h,036h,040h,0feh,008h,03fh	; 54c8
	defb 001h,022h,020h,0feh,01ch,01fh	; 54ce
	defb 001h,023h,010h,0feh,01ch,00fh	; 54d4
	defb 001h,042h,0b0h,0feh,03ch,00fh	; 54da
	defb 01ah,0c2h,0c0h,0e4h,03ch,03fh	; 54e0
	defb 026h,042h,0c0h,0c0h,03ch,03fh	; 54e6
	defb 027h,082h,0c0h,0c0h,07ch,03fh	; 54ec
	defb 023h,082h,020h,0c0h,07ch,01fh	; 54f2
	defb 011h,081h,0e0h,0e0h,07eh,01fh	; 54f8
	defb 008h,080h,000h,0f0h,07fh,0ffh	; 54fe
	defb 004h,080h,000h,0f8h,07fh,0ffh	; 5504
	defb 003h,000h,000h,0fch,0ffh,0ffh	; 550a

; ----------------------------------------------------------------------
; DATOS dibujo_1B: corre con balon, paso 1 (toca el suelo), de frente
;   0x5510..0x55d2  (194 bytes)
DATA_dibujo_1B:
	defb 020h,006h	; 5510
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 5512
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 5518
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 551e
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 5524
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 552a
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 5530
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 5536
	defb 001h,081h,0f0h,0feh,000h,00fh	; 553c
	defb 007h,042h,08ch,0f8h,000h,003h	; 5542
	defb 009h,024h,082h,0f0h,000h,001h	; 5548
	defb 009h,018h,0f2h,0f0h,000h,001h	; 554e
	defb 011h,000h,08ah,0e0h,000h,071h	; 5554
	defb 012h,081h,012h,0e1h,000h,0e1h	; 555a
	defb 014h,081h,012h,0e3h,000h,0e1h	; 5560
	defb 024h,081h,00ch,0c3h,000h,0f3h	; 5566
	defb 024h,065h,000h,0c3h,080h,0ffh	; 556c
	defb 028h,05ah,000h,0c7h,081h,0ffh	; 5572
	defb 024h,081h,000h,0c3h,000h,0ffh	; 5578
	defb 049h,011h,000h,086h,000h,0ffh	; 557e
	defb 071h,093h,000h,08eh,000h,0ffh	; 5584
	defb 002h,06ch,080h,0fch,010h,07fh	; 558a
	defb 004h,044h,080h,0f8h,038h,07fh	; 5590
	defb 008h,0c4h,080h,0f0h,038h,07fh	; 5596
	defb 00dh,042h,080h,0f0h,03ch,07fh	; 559c
	defb 003h,043h,058h,0fch,03ch,027h	; 55a2
	defb 003h,042h,064h,0fch,03ch,003h	; 55a8
	defb 03fh,041h,0e4h,0c0h,03eh,003h	; 55ae
	defb 06bh,041h,0c4h,080h,03eh,003h	; 55b4
	defb 0d4h,0c1h,088h,000h,03eh,007h	; 55ba
	defb 0aah,081h,010h,000h,07eh,00fh	; 55c0
	defb 07fh,001h,020h,080h,0feh,01fh	; 55c6
	defb 000h,000h,0c0h,0ffh,0ffh,03fh	; 55cc

; ----------------------------------------------------------------------
; DATOS dibujo_1C: con balon: paso 2 y parado botando, de frente
;   0x55d2..0x5694  (194 bytes)
DATA_dibujo_1C:
	defb 020h,006h	; 55d2
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 55d4
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 55da
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 55e0
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 55e6
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 55ec
	defb 003h,081h,0e0h,0fch,000h,01fh	; 55f2
	defb 005h,042h,090h,0f8h,000h,00fh	; 55f8
	defb 009h,024h,088h,0f0h,000h,007h	; 55fe
	defb 009h,018h,0c8h,0f0h,000h,007h	; 5604
	defb 009h,000h,0a4h,0f0h,000h,043h	; 560a
	defb 012h,081h,024h,0e1h,000h,0c3h	; 5610
	defb 03ch,081h,024h,0c3h,000h,0c3h	; 5616
	defb 042h,081h,048h,081h,000h,087h	; 561c
	defb 03ch,042h,048h,0c3h,081h,087h	; 5622
	defb 000h,0bdh,028h,0ffh,000h,0c7h	; 5628
	defb 000h,081h,030h,0ffh,000h,0cfh	; 562e
	defb 039h,010h,080h,0c6h,000h,07fh	; 5634
	defb 06dh,010h,080h,082h,000h,07fh	; 563a
	defb 0d3h,0efh,080h,000h,010h,07fh	; 5640
	defb 0a2h,024h,040h,000h,018h,03fh	; 5646
	defb 0d2h,024h,040h,000h,018h,03fh	; 564c
	defb 06ch,042h,020h,080h,03ch,01fh	; 5652
	defb 03ah,042h,040h,0c4h,03ch,03fh	; 5658
	defb 003h,0c3h,0c0h,0fch,03ch,03fh	; 565e
	defb 002h,042h,040h,0fch,03ch,03fh	; 5664
	defb 001h,024h,080h,0feh,018h,07fh	; 566a
	defb 001h,0e7h,080h,0feh,018h,07fh	; 5670
	defb 003h,0e7h,0c0h,0fch,018h,03fh	; 5676
	defb 006h,066h,060h,0f8h,018h,01fh	; 567c
	defb 0fch,024h,020h,000h,018h,01fh	; 5682
	defb 003h,0c3h,0c0h,0fch,03ch,03fh	; 5688
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 568e

; ----------------------------------------------------------------------
; DATOS dibujo_1D: corre con balon, paso 3, de frente
;   0x5694..0x5756  (194 bytes)
DATA_dibujo_1D:
	defb 020h,006h	; 5694
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 5696
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 569c
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 56a2
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 56a8
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 56ae
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 56b4
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 56ba
	defb 003h,081h,0e0h,0fch,000h,01fh	; 56c0
	defb 005h,042h,090h,0f8h,000h,00fh	; 56c6
	defb 03dh,024h,088h,0c0h,000h,007h	; 56cc
	defb 043h,018h,0c8h,080h,000h,007h	; 56d2
	defb 03dh,006h,0c4h,0c2h,000h,003h	; 56d8
	defb 06ch,089h,008h,083h,000h,007h	; 56de
	defb 0d2h,088h,030h,001h,000h,00fh	; 56e4
	defb 0a2h,08fh,0c0h,001h,000h,03fh	; 56ea
	defb 0d2h,0a5h,000h,001h,002h,0ffh	; 56f0
	defb 06ch,05ah,000h,083h,081h,0ffh	; 56f6
	defb 038h,081h,000h,0c7h,000h,0ffh	; 56fc
	defb 000h,088h,080h,0ffh,000h,07fh	; 5702
	defb 000h,0c9h,040h,0ffh,000h,03fh	; 5708
	defb 001h,036h,020h,0feh,008h,01fh	; 570e
	defb 001h,023h,010h,0feh,01ch,00fh	; 5714
	defb 003h,0a2h,088h,0fch,01ch,007h	; 571a
	defb 002h,0c2h,0c8h,0fch,03ch,007h	; 5720
	defb 01ah,042h,0f0h,0e4h,03ch,00fh	; 5726
	defb 026h,042h,080h,0c0h,03ch,07fh	; 572c
	defb 026h,082h,040h,0c0h,07ch,03fh	; 5732
	defb 023h,081h,0c0h,0c0h,07eh,03fh	; 5738
	defb 011h,080h,000h,0e0h,07fh,0ffh	; 573e
	defb 0f8h,080h,000h,000h,07fh,0ffh	; 5744
	defb 004h,080h,000h,0f8h,07fh,0ffh	; 574a
	defb 003h,000h,000h,0fch,0ffh,0ffh	; 5750

; ----------------------------------------------------------------------
; DATOS dibujo_1E: parado botando (toca el suelo), de frente
;   0x5756..0x5818  (194 bytes)
DATA_dibujo_1E:
	defb 020h,006h	; 5756
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 5758
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 575e
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 5764
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 576a
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 5770
	defb 001h,081h,0e0h,0feh,000h,01fh	; 5776
	defb 007h,042h,090h,0f8h,000h,00fh	; 577c
	defb 009h,024h,088h,0f0h,000h,007h	; 5782
	defb 009h,018h,0c8h,0f0h,000h,007h	; 5788
	defb 011h,000h,0a4h,0e0h,000h,043h	; 578e
	defb 012h,081h,024h,0e1h,000h,0c3h	; 5794
	defb 014h,081h,024h,0e3h,000h,0c3h	; 579a
	defb 024h,081h,048h,0c3h,000h,087h	; 57a0
	defb 024h,042h,048h,0c3h,081h,087h	; 57a6
	defb 028h,0bdh,028h,0c7h,000h,0c7h	; 57ac
	defb 024h,081h,030h,0c3h,000h,0cfh	; 57b2
	defb 049h,010h,080h,086h,000h,07fh	; 57b8
	defb 071h,010h,080h,08eh,000h,07fh	; 57be
	defb 001h,0efh,080h,0feh,010h,07fh	; 57c4
	defb 002h,024h,040h,0fch,018h,03fh	; 57ca
	defb 002h,024h,040h,0fch,018h,03fh	; 57d0
	defb 004h,042h,020h,0f8h,03ch,01fh	; 57d6
	defb 002h,042h,040h,0fch,03ch,03fh	; 57dc
	defb 003h,0c3h,0c0h,0fch,03ch,03fh	; 57e2
	defb 002h,042h,040h,0fch,03ch,03fh	; 57e8
	defb 001h,024h,080h,0feh,018h,07fh	; 57ee
	defb 03fh,0e7h,080h,0c0h,018h,07fh	; 57f4
	defb 06bh,0e7h,0c0h,080h,018h,03fh	; 57fa
	defb 0d4h,0e6h,060h,000h,018h,01fh	; 5800
	defb 0aah,0a4h,020h,000h,018h,01fh	; 5806
	defb 07fh,0c3h,0c0h,080h,03ch,03fh	; 580c
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 5812

; ----------------------------------------------------------------------
; DATOS dibujo_1F: parado botando, el balon a media altura, de frente
;   0x5818..0x58da  (194 bytes)
DATA_dibujo_1F:
	defb 020h,006h	; 5818
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 581a
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 5820
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 5826
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 582c
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 5832
	defb 003h,081h,0e0h,0fch,000h,01fh	; 5838
	defb 005h,042h,090h,0f8h,000h,00fh	; 583e
	defb 03dh,024h,088h,0c0h,000h,007h	; 5844
	defb 043h,018h,0c8h,080h,000h,007h	; 584a
	defb 03dh,000h,0a4h,0c2h,000h,043h	; 5850
	defb 06ch,081h,024h,083h,000h,0c3h	; 5856
	defb 0d2h,081h,024h,001h,000h,0c3h	; 585c
	defb 0a2h,081h,048h,001h,000h,087h	; 5862
	defb 0d2h,042h,048h,001h,081h,087h	; 5868
	defb 06ch,0bdh,028h,083h,000h,0c7h	; 586e
	defb 038h,081h,030h,0c7h,000h,0cfh	; 5874
	defb 001h,010h,080h,0feh,000h,07fh	; 587a
	defb 001h,010h,080h,0feh,000h,07fh	; 5880
	defb 001h,0efh,080h,0feh,010h,07fh	; 5886
	defb 002h,024h,040h,0fch,018h,03fh	; 588c
	defb 002h,024h,040h,0fch,018h,03fh	; 5892
	defb 004h,042h,020h,0f8h,03ch,01fh	; 5898
	defb 002h,042h,040h,0fch,03ch,03fh	; 589e
	defb 003h,0c3h,0c0h,0fch,03ch,03fh	; 58a4
	defb 002h,042h,040h,0fch,03ch,03fh	; 58aa
	defb 001h,024h,080h,0feh,018h,07fh	; 58b0
	defb 001h,0e7h,080h,0feh,018h,07fh	; 58b6
	defb 003h,0e7h,0c0h,0fch,018h,03fh	; 58bc
	defb 002h,066h,060h,0fch,018h,01fh	; 58c2
	defb 0fch,024h,020h,000h,018h,01fh	; 58c8
	defb 003h,0c3h,0c0h,0fch,03ch,03fh	; 58ce
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 58d4

; ----------------------------------------------------------------------
; DATOS dibujo_20: cuerpo en el aire con el balon, de frente
;   0x58da..0x59cc  (242 bytes)
DATA_dibujo_20:
	defb 028h,006h	; 58da
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 58dc
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 58e2
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 58e8
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 58ee
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 58f4
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 58fa
	defb 000h,03ch,000h,0ffh,0c3h,0ffh	; 5900
	defb 001h,0ebh,080h,0feh,000h,07fh	; 5906
	defb 002h,0d1h,040h,0fch,000h,03fh	; 590c
	defb 002h,0a9h,040h,0fch,000h,03fh	; 5912
	defb 004h,0d1h,020h,0f8h,000h,01fh	; 5918
	defb 008h,0a9h,010h,0f0h,000h,00fh	; 591e
	defb 011h,056h,088h,0e0h,081h,007h	; 5924
	defb 023h,0bdh,0c4h,0c0h,042h,003h	; 592a
	defb 025h,042h,0a4h,0c0h,000h,003h	; 5930
	defb 011h,024h,088h,0e0h,000h,007h	; 5936
	defb 00dh,018h,0b0h,0f0h,000h,00fh	; 593c
	defb 003h,000h,0c0h,0fch,000h,03fh	; 5942
	defb 000h,081h,000h,0ffh,000h,0ffh	; 5948
	defb 000h,081h,000h,0ffh,000h,0ffh	; 594e
	defb 000h,081h,000h,0ffh,000h,0ffh	; 5954
	defb 000h,066h,000h,0ffh,081h,0ffh	; 595a
	defb 000h,099h,000h,0ffh,000h,0ffh	; 5960
	defb 000h,081h,000h,0ffh,000h,0ffh	; 5966
	defb 001h,008h,080h,0feh,000h,07fh	; 596c
	defb 001h,008h,080h,0feh,000h,07fh	; 5972
	defb 001h,0ffh,080h,0feh,000h,07fh	; 5978
	defb 001h,018h,080h,0feh,000h,07fh	; 597e
	defb 001h,018h,080h,0feh,000h,07fh	; 5984
	defb 001h,018h,080h,0feh,000h,07fh	; 598a
	defb 002h,024h,040h,0fch,018h,03fh	; 5990
	defb 001h,018h,080h,0feh,000h,07fh	; 5996
	defb 001h,0ffh,080h,0feh,000h,07fh	; 599c
	defb 000h,099h,000h,0ffh,000h,0ffh	; 59a2
	defb 000h,0ffh,000h,0ffh,000h,0ffh	; 59a8
	defb 000h,0ffh,000h,0ffh,000h,0ffh	; 59ae
	defb 001h,05ah,080h,0feh,000h,07fh	; 59b4
	defb 001h,018h,080h,0feh,000h,07fh	; 59ba
	defb 000h,0e7h,000h,0ffh,018h,0ffh	; 59c0
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 59c6

; ----------------------------------------------------------------------
; DATOS dibujo_21: cuerpo en el aire sin el, de frente
;   0x59cc..0x5abe  (242 bytes)
DATA_dibujo_21:
	defb 028h,006h	; 59cc
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 59ce
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 59d4
	defb 000h,066h,000h,0ffh,099h,0ffh	; 59da
	defb 000h,0a5h,000h,0ffh,018h,0ffh	; 59e0
	defb 001h,024h,080h,0feh,018h,07fh	; 59e6
	defb 002h,024h,040h,0fch,018h,03fh	; 59ec
	defb 002h,0a5h,040h,0fch,018h,03fh	; 59f2
	defb 002h,066h,040h,0fch,018h,03fh	; 59f8
	defb 002h,042h,040h,0fch,03ch,03fh	; 59fe
	defb 002h,081h,040h,0fch,07eh,03fh	; 5a04
	defb 004h,081h,020h,0f8h,07eh,01fh	; 5a0a
	defb 004h,081h,020h,0f8h,07eh,01fh	; 5a10
	defb 008h,081h,010h,0f0h,07eh,00fh	; 5a16
	defb 008h,081h,010h,0f0h,07eh,00fh	; 5a1c
	defb 009h,042h,090h,0f0h,03ch,00fh	; 5a22
	defb 005h,024h,0a0h,0f8h,000h,01fh	; 5a28
	defb 005h,018h,0a0h,0f8h,000h,01fh	; 5a2e
	defb 003h,000h,0c0h,0fch,000h,03fh	; 5a34
	defb 000h,081h,000h,0ffh,000h,0ffh	; 5a3a
	defb 000h,081h,000h,0ffh,000h,0ffh	; 5a40
	defb 000h,081h,000h,0ffh,000h,0ffh	; 5a46
	defb 000h,066h,000h,0ffh,081h,0ffh	; 5a4c
	defb 000h,099h,000h,0ffh,000h,0ffh	; 5a52
	defb 000h,081h,000h,0ffh,000h,0ffh	; 5a58
	defb 001h,008h,080h,0feh,000h,07fh	; 5a5e
	defb 001h,008h,080h,0feh,000h,07fh	; 5a64
	defb 001h,0ffh,080h,0feh,000h,07fh	; 5a6a
	defb 001h,018h,080h,0feh,000h,07fh	; 5a70
	defb 001h,018h,080h,0feh,000h,07fh	; 5a76
	defb 001h,018h,080h,0feh,000h,07fh	; 5a7c
	defb 002h,024h,040h,0fch,018h,03fh	; 5a82
	defb 001h,018h,080h,0feh,000h,07fh	; 5a88
	defb 001h,0ffh,080h,0feh,000h,07fh	; 5a8e
	defb 000h,099h,000h,0ffh,000h,0ffh	; 5a94
	defb 000h,0ffh,000h,0ffh,000h,0ffh	; 5a9a
	defb 000h,0ffh,000h,0ffh,000h,0ffh	; 5aa0
	defb 001h,05ah,080h,0feh,000h,07fh	; 5aa6
	defb 001h,018h,080h,0feh,000h,07fh	; 5aac
	defb 000h,0e7h,000h,0ffh,018h,0ffh	; 5ab2
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 5ab8

; ----------------------------------------------------------------------
; DATOS dibujo_22: cabeza de J2, de frente
;   0x5abe..0x5b20  (98 bytes)
DATA_dibujo_22:
	defb 010h,006h	; 5abe
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 5ac0
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 5ac6
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 5acc
	defb 000h,072h,000h,0ffh,081h,0ffh	; 5ad2
	defb 000h,0fbh,000h,0ffh,000h,0ffh	; 5ad8
	defb 000h,0fbh,000h,0ffh,000h,0ffh	; 5ade
	defb 000h,0dbh,000h,0ffh,000h,0ffh	; 5ae4
	defb 001h,0c1h,080h,0feh,000h,07fh	; 5aea
	defb 001h,037h,080h,0feh,000h,07fh	; 5af0
	defb 001h,014h,080h,0feh,000h,07fh	; 5af6
	defb 001h,081h,080h,0feh,000h,07fh	; 5afc
	defb 000h,0bdh,000h,0ffh,000h,0ffh	; 5b02
	defb 000h,081h,000h,0ffh,000h,0ffh	; 5b08
	defb 000h,081h,000h,0ffh,000h,0ffh	; 5b0e
	defb 000h,042h,000h,0ffh,081h,0ffh	; 5b14
	defb 000h,03ch,000h,0ffh,0c3h,0ffh	; 5b1a

; ----------------------------------------------------------------------
; DATOS dibujo_23: cabeza de J1, de frente
;   0x5b20..0x5b82  (98 bytes)
DATA_dibujo_23:
	defb 010h,006h	; 5b20
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 5b22
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 5b28
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 5b2e
	defb 000h,07eh,000h,0ffh,081h,0ffh	; 5b34
	defb 000h,0ffh,000h,0ffh,000h,0ffh	; 5b3a
	defb 001h,0ffh,080h,0feh,000h,07fh	; 5b40
	defb 001h,0efh,080h,0feh,000h,07fh	; 5b46
	defb 001h,081h,080h,0feh,000h,07fh	; 5b4c
	defb 001h,066h,080h,0feh,000h,07fh	; 5b52
	defb 001h,054h,080h,0feh,000h,07fh	; 5b58
	defb 001h,010h,080h,0feh,000h,07fh	; 5b5e
	defb 000h,0a1h,000h,0ffh,000h,0ffh	; 5b64
	defb 000h,099h,000h,0ffh,000h,0ffh	; 5b6a
	defb 000h,042h,000h,0ffh,081h,0ffh	; 5b70
	defb 000h,042h,000h,0ffh,081h,0ffh	; 5b76
	defb 000h,03ch,000h,0ffh,0c3h,0ffh	; 5b7c

; ----------------------------------------------------------------------
; DATOS dibujo_24: corre sin balon, paso 1, de espaldas
;   0x5b82..0x5c44  (194 bytes)
DATA_dibujo_24:
	defb 020h,006h	; 5b82
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 5b84
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 5b8a
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 5b90
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 5b96
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 5b9c
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 5ba2
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 5ba8
	defb 00fh,081h,0e0h,0f0h,000h,01fh	; 5bae
	defb 071h,042h,090h,0c0h,000h,00fh	; 5bb4
	defb 041h,042h,088h,080h,000h,007h	; 5bba
	defb 04fh,03ch,0c8h,080h,000h,007h	; 5bc0
	defb 051h,000h,0c4h,08eh,000h,003h	; 5bc6
	defb 048h,081h,008h,087h,000h,007h	; 5bcc
	defb 048h,081h,030h,087h,000h,00fh	; 5bd2
	defb 030h,081h,0c0h,0cfh,000h,03fh	; 5bd8
	defb 000h,066h,000h,0ffh,081h,0ffh	; 5bde
	defb 000h,05ah,000h,0ffh,081h,0ffh	; 5be4
	defb 000h,081h,000h,0ffh,000h,0ffh	; 5bea
	defb 000h,080h,080h,0ffh,000h,07fh	; 5bf0
	defb 000h,0c9h,080h,0ffh,000h,07fh	; 5bf6
	defb 001h,036h,040h,0feh,008h,03fh	; 5bfc
	defb 001h,023h,0a0h,0feh,01ch,01fh	; 5c02
	defb 001h,022h,050h,0feh,01ch,00fh	; 5c08
	defb 01dh,042h,070h,0e2h,03ch,00fh	; 5c0e
	defb 022h,0c2h,040h,0c0h,03ch,03fh	; 5c14
	defb 02eh,042h,020h,0c0h,03ch,01fh	; 5c1a
	defb 025h,082h,020h,0c0h,07ch,01fh	; 5c20
	defb 017h,081h,0c0h,0e0h,07eh,03fh	; 5c26
	defb 00bh,080h,000h,0f0h,07fh,0ffh	; 5c2c
	defb 004h,080h,000h,0f8h,07fh,0ffh	; 5c32
	defb 003h,000h,000h,0fch,0ffh,0ffh	; 5c38
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 5c3e

; ----------------------------------------------------------------------
; DATOS dibujo_25: sin balon, quieto o paso 2, de espaldas
;   0x5c44..0x5d06  (194 bytes)
DATA_dibujo_25:
	defb 020h,006h	; 5c44
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 5c46
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 5c4c
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 5c52
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 5c58
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 5c5e
	defb 007h,081h,0e0h,0f8h,000h,01fh	; 5c64
	defb 009h,042h,090h,0f0h,000h,00fh	; 5c6a
	defb 011h,042h,088h,0e0h,000h,007h	; 5c70
	defb 013h,03ch,0c8h,0e0h,000h,007h	; 5c76
	defb 025h,000h,0a4h,0c2h,000h,043h	; 5c7c
	defb 024h,081h,024h,0c3h,000h,0c3h	; 5c82
	defb 024h,081h,024h,0c3h,000h,0c3h	; 5c88
	defb 012h,081h,048h,0e1h,000h,087h	; 5c8e
	defb 012h,066h,048h,0e1h,081h,087h	; 5c94
	defb 014h,099h,028h,0e3h,000h,0c7h	; 5c9a
	defb 00ch,081h,030h,0f3h,000h,0cfh	; 5ca0
	defb 001h,000h,080h,0feh,000h,07fh	; 5ca6
	defb 001h,008h,080h,0feh,000h,07fh	; 5cac
	defb 001h,0f7h,080h,0feh,008h,07fh	; 5cb2
	defb 002h,024h,040h,0fch,018h,03fh	; 5cb8
	defb 002h,024h,040h,0fch,018h,03fh	; 5cbe
	defb 004h,042h,020h,0f8h,03ch,01fh	; 5cc4
	defb 002h,042h,040h,0fch,03ch,03fh	; 5cca
	defb 003h,0c3h,0c0h,0fch,03ch,03fh	; 5cd0
	defb 002h,042h,040h,0fch,03ch,03fh	; 5cd6
	defb 001h,024h,080h,0feh,018h,07fh	; 5cdc
	defb 006h,0e7h,060h,0f8h,018h,01fh	; 5ce2
	defb 00bh,0e7h,0d0h,0f0h,018h,00fh	; 5ce8
	defb 009h,0e7h,090h,0f0h,018h,00fh	; 5cee
	defb 004h,024h,020h,0f8h,018h,01fh	; 5cf4
	defb 003h,0c3h,0c0h,0fch,03ch,03fh	; 5cfa
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 5d00

; ----------------------------------------------------------------------
; DATOS dibujo_26: corre sin balon, paso 3, de espaldas
;   0x5d06..0x5dc8  (194 bytes)
DATA_dibujo_26:
	defb 020h,006h	; 5d06
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 5d08
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 5d0e
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 5d14
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 5d1a
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 5d20
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 5d26
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 5d2c
	defb 007h,081h,0f0h,0f8h,000h,00fh	; 5d32
	defb 009h,042h,08ch,0f0h,000h,003h	; 5d38
	defb 011h,042h,082h,0e0h,000h,001h	; 5d3e
	defb 013h,03ch,0f2h,0e0h,000h,001h	; 5d44
	defb 023h,000h,08ah,0c0h,000h,071h	; 5d4a
	defb 010h,081h,012h,0e0h,000h,0e1h	; 5d50
	defb 00ch,081h,012h,0f0h,000h,0e1h	; 5d56
	defb 003h,081h,00ch,0fch,000h,0f3h	; 5d5c
	defb 000h,0a5h,000h,0ffh,000h,0ffh	; 5d62
	defb 000h,05ah,000h,0ffh,081h,0ffh	; 5d68
	defb 000h,081h,000h,0ffh,000h,0ffh	; 5d6e
	defb 001h,001h,000h,0feh,000h,0ffh	; 5d74
	defb 001h,093h,000h,0feh,000h,0ffh	; 5d7a
	defb 002h,06ch,080h,0fch,010h,07fh	; 5d80
	defb 005h,0c4h,080h,0f8h,038h,07fh	; 5d86
	defb 00ah,044h,080h,0f0h,038h,07fh	; 5d8c
	defb 00eh,042h,0b8h,0f0h,03ch,047h	; 5d92
	defb 002h,043h,044h,0fch,03ch,003h	; 5d98
	defb 004h,042h,074h,0f8h,03ch,003h	; 5d9e
	defb 004h,041h,0a4h,0f8h,03eh,003h	; 5da4
	defb 003h,081h,0e8h,0fch,07eh,007h	; 5daa
	defb 000h,001h,0d0h,0ffh,0feh,00fh	; 5db0
	defb 000h,001h,020h,0ffh,0feh,01fh	; 5db6
	defb 000h,000h,0c0h,0ffh,0ffh,03fh	; 5dbc
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 5dc2

; ----------------------------------------------------------------------
; DATOS dibujo_27: corre con balon, paso 1 (toca el suelo), de espaldas
;   0x5dc8..0x5e8a  (194 bytes)
DATA_dibujo_27:
	defb 020h,006h	; 5dc8
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 5dca
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 5dd0
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 5dd6
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 5ddc
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 5de2
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 5de8
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 5dee
	defb 00fh,081h,080h,0f0h,000h,07fh	; 5df4
	defb 031h,042h,0e0h,0c0h,000h,01fh	; 5dfa
	defb 041h,042h,090h,080h,000h,00fh	; 5e00
	defb 04fh,03ch,090h,080h,000h,00fh	; 5e06
	defb 051h,000h,088h,08eh,000h,007h	; 5e0c
	defb 048h,081h,048h,087h,000h,087h	; 5e12
	defb 048h,081h,028h,087h,000h,0c7h	; 5e18
	defb 030h,081h,024h,0cfh,000h,0c3h	; 5e1e
	defb 000h,0a6h,024h,0ffh,001h,0c3h	; 5e24
	defb 000h,05ah,014h,0ffh,081h,0e3h	; 5e2a
	defb 000h,081h,024h,0ffh,000h,0c3h	; 5e30
	defb 000h,080h,092h,0ffh,000h,061h	; 5e36
	defb 000h,0c9h,08eh,0ffh,000h,071h	; 5e3c
	defb 001h,036h,040h,0feh,008h,03fh	; 5e42
	defb 001h,023h,0a0h,0feh,01ch,01fh	; 5e48
	defb 001h,022h,050h,0feh,01ch,00fh	; 5e4e
	defb 01dh,042h,070h,0e2h,03ch,00fh	; 5e54
	defb 022h,0c2h,040h,0c0h,03ch,03fh	; 5e5a
	defb 02eh,042h,020h,0c0h,03ch,01fh	; 5e60
	defb 025h,082h,03ch,0c0h,07ch,003h	; 5e66
	defb 017h,082h,02ah,0e0h,07ch,001h	; 5e6c
	defb 00bh,081h,0d3h,0f0h,07eh,000h	; 5e72
	defb 004h,081h,0a9h,0f8h,07eh,000h	; 5e78
	defb 003h,000h,0feh,0fch,0ffh,001h	; 5e7e
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 5e84

; ----------------------------------------------------------------------
; DATOS dibujo_28: con balon: paso 2 y parado botando, de espaldas
;   0x5e8a..0x5f4c  (194 bytes)
DATA_dibujo_28:
	defb 020h,006h	; 5e8a
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 5e8c
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 5e92
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 5e98
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 5e9e
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 5ea4
	defb 007h,081h,0c0h,0f8h,000h,03fh	; 5eaa
	defb 009h,042h,0a0h,0f0h,000h,01fh	; 5eb0
	defb 011h,042h,090h,0e0h,000h,00fh	; 5eb6
	defb 013h,03ch,090h,0e0h,000h,00fh	; 5ebc
	defb 025h,000h,090h,0c2h,000h,00fh	; 5ec2
	defb 024h,081h,048h,0c3h,000h,087h	; 5ec8
	defb 024h,081h,024h,0c3h,000h,0c3h	; 5ece
	defb 012h,081h,042h,0e1h,000h,081h	; 5ed4
	defb 012h,066h,03ch,0e1h,081h,0c3h	; 5eda
	defb 014h,099h,000h,0e3h,000h,0ffh	; 5ee0
	defb 00ch,081h,000h,0f3h,000h,0ffh	; 5ee6
	defb 001h,000h,09ch,0feh,000h,063h	; 5eec
	defb 001h,008h,0b6h,0feh,000h,041h	; 5ef2
	defb 001h,0f7h,0e9h,0feh,008h,000h	; 5ef8
	defb 002h,024h,051h,0fch,018h,000h	; 5efe
	defb 002h,024h,069h,0fch,018h,000h	; 5f04
	defb 004h,042h,036h,0f8h,03ch,001h	; 5f0a
	defb 002h,042h,05ch,0fch,03ch,023h	; 5f10
	defb 003h,0c3h,0c0h,0fch,03ch,03fh	; 5f16
	defb 002h,042h,040h,0fch,03ch,03fh	; 5f1c
	defb 001h,024h,080h,0feh,018h,07fh	; 5f22
	defb 006h,0e7h,060h,0f8h,018h,01fh	; 5f28
	defb 00bh,0e7h,0d0h,0f0h,018h,00fh	; 5f2e
	defb 009h,0e7h,09fh,0f0h,018h,000h	; 5f34
	defb 004h,024h,020h,0f8h,018h,01fh	; 5f3a
	defb 003h,0c3h,0c0h,0fch,03ch,03fh	; 5f40
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 5f46

; ----------------------------------------------------------------------
; DATOS dibujo_29: corre con balon, paso 3, de espaldas
;   0x5f4c..0x600e  (194 bytes)
DATA_dibujo_29:
	defb 020h,006h	; 5f4c
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 5f4e
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 5f54
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 5f5a
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 5f60
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 5f66
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 5f6c
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 5f72
	defb 007h,081h,0c0h,0f8h,000h,03fh	; 5f78
	defb 009h,042h,0a0h,0f0h,000h,01fh	; 5f7e
	defb 011h,042h,09eh,0e0h,000h,001h	; 5f84
	defb 013h,03ch,0c9h,0e0h,000h,000h	; 5f8a
	defb 023h,080h,0a3h,0c0h,000h,000h	; 5f90
	defb 010h,081h,05dh,0e0h,000h,080h	; 5f96
	defb 00ch,081h,051h,0f0h,000h,080h	; 5f9c
	defb 003h,081h,02ah,0fch,000h,0c1h	; 5fa2
	defb 000h,066h,01ch,0ffh,081h,0e3h	; 5fa8
	defb 000h,05ah,000h,0ffh,081h,0ffh	; 5fae
	defb 000h,081h,000h,0ffh,000h,0ffh	; 5fb4
	defb 001h,001h,000h,0feh,000h,0ffh	; 5fba
	defb 001h,093h,000h,0feh,000h,0ffh	; 5fc0
	defb 002h,06ch,080h,0fch,010h,07fh	; 5fc6
	defb 005h,0c4h,080h,0f8h,038h,07fh	; 5fcc
	defb 00ah,044h,080h,0f0h,038h,07fh	; 5fd2
	defb 00eh,042h,0b8h,0f0h,03ch,047h	; 5fd8
	defb 002h,043h,044h,0fch,03ch,003h	; 5fde
	defb 004h,042h,074h,0f8h,03ch,003h	; 5fe4
	defb 004h,041h,0a4h,0f8h,03eh,003h	; 5fea
	defb 003h,081h,0e8h,0fch,07eh,007h	; 5ff0
	defb 000h,001h,0dfh,0ffh,0feh,000h	; 5ff6
	defb 000h,001h,020h,0ffh,0feh,01fh	; 5ffc
	defb 000h,000h,0c0h,0ffh,0ffh,03fh	; 6002
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 6008

; ----------------------------------------------------------------------
; DATOS dibujo_2A: parado botando (toca el suelo), de espaldas
;   0x600e..0x60d0  (194 bytes)
DATA_dibujo_2A:
	defb 020h,006h	; 600e
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 6010
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 6016
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 601c
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 6022
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 6028
	defb 007h,081h,080h,0f8h,000h,07fh	; 602e
	defb 009h,042h,0e0h,0f0h,000h,01fh	; 6034
	defb 011h,042h,090h,0e0h,000h,00fh	; 603a
	defb 013h,03ch,090h,0e0h,000h,00fh	; 6040
	defb 025h,000h,088h,0c2h,000h,007h	; 6046
	defb 024h,081h,048h,0c3h,000h,087h	; 604c
	defb 024h,081h,028h,0c3h,000h,0c7h	; 6052
	defb 012h,081h,024h,0e1h,000h,0c3h	; 6058
	defb 012h,066h,024h,0e1h,081h,0c3h	; 605e
	defb 014h,099h,014h,0e3h,000h,0e3h	; 6064
	defb 00ch,081h,024h,0f3h,000h,0c3h	; 606a
	defb 001h,000h,092h,0feh,000h,061h	; 6070
	defb 001h,008h,08eh,0feh,000h,071h	; 6076
	defb 001h,0f7h,080h,0feh,008h,07fh	; 607c
	defb 002h,024h,040h,0fch,018h,03fh	; 6082
	defb 002h,024h,040h,0fch,018h,03fh	; 6088
	defb 004h,042h,020h,0f8h,03ch,01fh	; 608e
	defb 002h,042h,040h,0fch,03ch,03fh	; 6094
	defb 003h,0c3h,0c0h,0fch,03ch,03fh	; 609a
	defb 002h,042h,040h,0fch,03ch,03fh	; 60a0
	defb 001h,024h,0bch,0feh,018h,043h	; 60a6
	defb 006h,0e7h,076h,0f8h,018h,001h	; 60ac
	defb 00bh,0e7h,0d9h,0f0h,018h,000h	; 60b2
	defb 009h,0e7h,095h,0f0h,018h,000h	; 60b8
	defb 004h,024h,03eh,0f8h,018h,001h	; 60be
	defb 003h,0c3h,0c0h,0fch,03ch,03fh	; 60c4
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 60ca

; ----------------------------------------------------------------------
; DATOS dibujo_2B: parado botando, el balon a media altura, de espaldas
;   0x60d0..0x6192  (194 bytes)
DATA_dibujo_2B:
	defb 020h,006h	; 60d0
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 60d2
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 60d8
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 60de
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 60e4
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 60ea
	defb 007h,081h,0c0h,0f8h,000h,03fh	; 60f0
	defb 009h,042h,0a0h,0f0h,000h,01fh	; 60f6
	defb 011h,042h,09eh,0e0h,000h,001h	; 60fc
	defb 013h,03ch,0c9h,0e0h,000h,000h	; 6102
	defb 025h,000h,0e3h,0c2h,000h,000h	; 6108
	defb 024h,081h,07dh,0c3h,000h,080h	; 610e
	defb 024h,081h,051h,0c3h,000h,080h	; 6114
	defb 012h,081h,02ah,0e1h,000h,0c1h	; 611a
	defb 012h,066h,01ch,0e1h,081h,0e3h	; 6120
	defb 014h,099h,000h,0e3h,000h,0ffh	; 6126
	defb 00ch,081h,000h,0f3h,000h,0ffh	; 612c
	defb 001h,000h,080h,0feh,000h,07fh	; 6132
	defb 001h,008h,080h,0feh,000h,07fh	; 6138
	defb 001h,0f7h,080h,0feh,008h,07fh	; 613e
	defb 002h,024h,040h,0fch,018h,03fh	; 6144
	defb 002h,024h,040h,0fch,018h,03fh	; 614a
	defb 004h,042h,020h,0f8h,03ch,01fh	; 6150
	defb 002h,042h,040h,0fch,03ch,03fh	; 6156
	defb 003h,0c3h,0c0h,0fch,03ch,03fh	; 615c
	defb 002h,042h,040h,0fch,03ch,03fh	; 6162
	defb 001h,024h,080h,0feh,018h,07fh	; 6168
	defb 006h,0e7h,060h,0f8h,018h,01fh	; 616e
	defb 00bh,0e7h,0d0h,0f0h,018h,00fh	; 6174
	defb 009h,0e7h,09fh,0f0h,018h,000h	; 617a
	defb 004h,024h,020h,0f8h,018h,01fh	; 6180
	defb 003h,0c3h,0c0h,0fch,03ch,03fh	; 6186
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 618c

; ----------------------------------------------------------------------
; DATOS dibujo_2C: cuerpo en el aire con el balon, de espaldas
;   0x6192..0x6284  (242 bytes)
DATA_dibujo_2C:
	defb 028h,006h	; 6192
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 6194
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 619a
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 61a0
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 61a6
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 61ac
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 61b2
	defb 000h,03ch,000h,0ffh,0c3h,0ffh	; 61b8
	defb 001h,0ebh,080h,0feh,000h,07fh	; 61be
	defb 002h,0d1h,040h,0fch,000h,03fh	; 61c4
	defb 002h,0a9h,040h,0fch,000h,03fh	; 61ca
	defb 004h,0d1h,020h,0f8h,000h,01fh	; 61d0
	defb 008h,0a9h,010h,0f0h,000h,00fh	; 61d6
	defb 011h,056h,088h,0e0h,081h,007h	; 61dc
	defb 023h,0bdh,0c4h,0c0h,042h,003h	; 61e2
	defb 021h,042h,084h,0c0h,000h,003h	; 61e8
	defb 011h,042h,088h,0e0h,000h,007h	; 61ee
	defb 00dh,03ch,0b0h,0f0h,000h,00fh	; 61f4
	defb 003h,000h,0c0h,0fch,000h,03fh	; 61fa
	defb 000h,081h,000h,0ffh,000h,0ffh	; 6200
	defb 000h,081h,000h,0ffh,000h,0ffh	; 6206
	defb 000h,081h,000h,0ffh,000h,0ffh	; 620c
	defb 000h,042h,000h,0ffh,081h,0ffh	; 6212
	defb 000h,0bdh,000h,0ffh,000h,0ffh	; 6218
	defb 000h,081h,000h,0ffh,000h,0ffh	; 621e
	defb 001h,000h,080h,0feh,000h,07fh	; 6224
	defb 001h,008h,080h,0feh,000h,07fh	; 622a
	defb 001h,0ffh,080h,0feh,000h,07fh	; 6230
	defb 001h,018h,080h,0feh,000h,07fh	; 6236
	defb 001h,018h,080h,0feh,000h,07fh	; 623c
	defb 001h,018h,080h,0feh,000h,07fh	; 6242
	defb 002h,024h,040h,0fch,018h,03fh	; 6248
	defb 001h,018h,080h,0feh,000h,07fh	; 624e
	defb 001h,07eh,080h,0feh,000h,07fh	; 6254
	defb 000h,099h,000h,0ffh,000h,0ffh	; 625a
	defb 000h,099h,000h,0ffh,000h,0ffh	; 6260
	defb 000h,099h,000h,0ffh,000h,0ffh	; 6266
	defb 001h,018h,080h,0feh,000h,07fh	; 626c
	defb 001h,018h,080h,0feh,000h,07fh	; 6272
	defb 000h,0e7h,000h,0ffh,018h,0ffh	; 6278
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 627e

; ----------------------------------------------------------------------
; DATOS dibujo_2D: cuerpo en el aire sin el, de espaldas
;   0x6284..0x6376  (242 bytes)
DATA_dibujo_2D:
	defb 028h,006h	; 6284
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 6286
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 628c
	defb 000h,0e7h,000h,0ffh,000h,0ffh	; 6292
	defb 001h,000h,080h,0feh,000h,07fh	; 6298
	defb 002h,000h,040h,0fch,000h,03fh	; 629e
	defb 002h,000h,040h,0fch,000h,03fh	; 62a4
	defb 004h,000h,020h,0f8h,000h,01fh	; 62aa
	defb 004h,000h,020h,0f8h,000h,01fh	; 62b0
	defb 004h,000h,020h,0f8h,000h,01fh	; 62b6
	defb 004h,000h,020h,0f8h,000h,01fh	; 62bc
	defb 004h,000h,020h,0f8h,000h,01fh	; 62c2
	defb 004h,000h,020h,0f8h,000h,01fh	; 62c8
	defb 008h,000h,010h,0f0h,000h,00fh	; 62ce
	defb 009h,081h,090h,0f0h,000h,00fh	; 62d4
	defb 009h,042h,090h,0f0h,000h,00fh	; 62da
	defb 005h,042h,0a0h,0f8h,000h,01fh	; 62e0
	defb 005h,03ch,0a0h,0f8h,000h,01fh	; 62e6
	defb 003h,000h,0c0h,0fch,000h,03fh	; 62ec
	defb 000h,081h,000h,0ffh,000h,0ffh	; 62f2
	defb 000h,081h,000h,0ffh,000h,0ffh	; 62f8
	defb 000h,081h,000h,0ffh,000h,0ffh	; 62fe
	defb 000h,042h,000h,0ffh,081h,0ffh	; 6304
	defb 000h,0bdh,000h,0ffh,000h,0ffh	; 630a
	defb 000h,081h,000h,0ffh,000h,0ffh	; 6310
	defb 001h,000h,080h,0feh,000h,07fh	; 6316
	defb 001h,008h,080h,0feh,000h,07fh	; 631c
	defb 001h,0ffh,080h,0feh,000h,07fh	; 6322
	defb 001h,018h,080h,0feh,000h,07fh	; 6328
	defb 001h,018h,080h,0feh,000h,07fh	; 632e
	defb 001h,018h,080h,0feh,000h,07fh	; 6334
	defb 002h,024h,040h,0fch,018h,03fh	; 633a
	defb 001h,018h,080h,0feh,000h,07fh	; 6340
	defb 001h,07eh,080h,0feh,000h,07fh	; 6346
	defb 000h,099h,000h,0ffh,000h,0ffh	; 634c
	defb 000h,099h,000h,0ffh,000h,0ffh	; 6352
	defb 000h,099h,000h,0ffh,000h,0ffh	; 6358
	defb 001h,018h,080h,0feh,000h,07fh	; 635e
	defb 001h,018h,080h,0feh,000h,07fh	; 6364
	defb 000h,0e7h,000h,0ffh,018h,0ffh	; 636a
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 6370

; ----------------------------------------------------------------------
; DATOS dibujo_2E: cabeza de J2, de espaldas
;   0x6376..0x63d8  (98 bytes)
DATA_dibujo_2E:
	defb 010h,006h	; 6376
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 6378
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 637e
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 6384
	defb 000h,05eh,000h,0ffh,081h,0ffh	; 638a
	defb 000h,0dfh,000h,0ffh,000h,0ffh	; 6390
	defb 000h,0dfh,000h,0ffh,000h,0ffh	; 6396
	defb 000h,0ffh,000h,0ffh,000h,0ffh	; 639c
	defb 001h,0ffh,080h,0feh,000h,07fh	; 63a2
	defb 001h,0ffh,080h,0feh,000h,07fh	; 63a8
	defb 001h,0ffh,080h,0feh,000h,07fh	; 63ae
	defb 001h,0ffh,080h,0feh,000h,07fh	; 63b4
	defb 000h,0ffh,000h,0ffh,000h,0ffh	; 63ba
	defb 000h,0ffh,000h,0ffh,000h,0ffh	; 63c0
	defb 000h,07eh,000h,0ffh,081h,0ffh	; 63c6
	defb 000h,042h,000h,0ffh,081h,0ffh	; 63cc
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 63d2

; ----------------------------------------------------------------------
; DATOS dibujo_2F: cabeza de J1, de espaldas
;   0x63d8..0x643a  (98 bytes)
DATA_dibujo_2F:
	defb 010h,006h	; 63d8
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 63da
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 63e0
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 63e6
	defb 000h,076h,000h,0ffh,081h,0ffh	; 63ec
	defb 000h,0f7h,000h,0ffh,000h,0ffh	; 63f2
	defb 001h,0f7h,080h,0feh,000h,07fh	; 63f8
	defb 001h,0ffh,080h,0feh,000h,07fh	; 63fe
	defb 001h,0ffh,080h,0feh,000h,07fh	; 6404
	defb 001h,0ffh,080h,0feh,000h,07fh	; 640a
	defb 001h,0ffh,080h,0feh,000h,07fh	; 6410
	defb 001h,0ffh,080h,0feh,000h,07fh	; 6416
	defb 000h,0ffh,000h,0ffh,000h,0ffh	; 641c
	defb 000h,0ffh,000h,0ffh,000h,0ffh	; 6422
	defb 000h,07eh,000h,0ffh,081h,0ffh	; 6428
	defb 000h,07eh,000h,0ffh,081h,0ffh	; 642e
	defb 000h,042h,000h,0ffh,081h,0ffh	; 6434

; ----------------------------------------------------------------------
; DATOS dibujo_30: Mate, dibujo 1
;   0x643a..0x652c  (242 bytes)
DATA_dibujo_30:
	defb 028h,006h	; 643a
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 643c
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 6442
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 6448
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 644e
	defb 000h,07fh,000h,0ffh,080h,0ffh	; 6454
	defb 000h,0ffh,000h,0ffh,000h,0ffh	; 645a
	defb 000h,0ffh,080h,0ffh,000h,07fh	; 6460
	defb 001h,0c3h,080h,0feh,000h,07fh	; 6466
	defb 000h,09bh,080h,0ffh,000h,07fh	; 646c
	defb 000h,051h,080h,0ffh,080h,07fh	; 6472
	defb 000h,082h,040h,0ffh,000h,03fh	; 6478
	defb 000h,082h,03ch,0ffh,000h,003h	; 647e
	defb 000h,074h,0aah,0ffh,080h,001h	; 6484
	defb 000h,084h,0b1h,0ffh,000h,000h	; 648a
	defb 001h,004h,099h,0feh,000h,000h	; 6490
	defb 001h,00ch,091h,0feh,000h,000h	; 6496
	defb 000h,0fch,0cah,0ffh,000h,001h	; 649c
	defb 000h,053h,0cch,0ffh,080h,003h	; 64a2
	defb 000h,040h,0b0h,0ffh,080h,04fh	; 64a8
	defb 000h,020h,080h,0ffh,0c0h,07fh	; 64ae
	defb 000h,021h,000h,0ffh,0c0h,0ffh	; 64b4
	defb 000h,03fh,000h,0ffh,0c0h,0ffh	; 64ba
	defb 000h,041h,080h,0ffh,080h,07fh	; 64c0
	defb 000h,050h,080h,0ffh,080h,07fh	; 64c6
	defb 000h,060h,080h,0ffh,080h,07fh	; 64cc
	defb 000h,05fh,000h,0ffh,080h,0ffh	; 64d2
	defb 000h,051h,000h,0ffh,080h,0ffh	; 64d8
	defb 000h,051h,000h,0ffh,080h,0ffh	; 64de
	defb 000h,052h,000h,0ffh,081h,0ffh	; 64e4
	defb 000h,052h,000h,0ffh,081h,0ffh	; 64ea
	defb 000h,072h,000h,0ffh,081h,0ffh	; 64f0
	defb 000h,05fh,000h,0ffh,080h,0ffh	; 64f6
	defb 000h,029h,000h,0ffh,0c0h,0ffh	; 64fc
	defb 000h,024h,080h,0ffh,0c0h,07fh	; 6502
	defb 000h,01bh,0c0h,0ffh,0e0h,03fh	; 6508
	defb 000h,01bh,060h,0ffh,0e0h,01fh	; 650e
	defb 000h,07bh,0d0h,0ffh,080h,00fh	; 6514
	defb 000h,08fh,010h,0ffh,000h,00fh	; 651a
	defb 000h,070h,060h,0ffh,080h,01fh	; 6520
	defb 000h,00fh,080h,0ffh,0f0h,07fh	; 6526

; ----------------------------------------------------------------------
; DATOS dibujo_31: Mate, dibujo 2
;   0x652c..0x661e  (242 bytes)
DATA_dibujo_31:
	defb 028h,006h	; 652c
	defb 000h,070h,000h,0ffh,08fh,0ffh	; 652e
	defb 000h,088h,000h,0ffh,007h,0ffh	; 6534
	defb 001h,064h,000h,0feh,003h,0ffh	; 653a
	defb 001h,094h,000h,0feh,063h,0ffh	; 6540
	defb 000h,073h,000h,0ffh,080h,0ffh	; 6546
	defb 000h,0f3h,000h,0ffh,000h,0ffh	; 654c
	defb 000h,0f9h,080h,0ffh,000h,07fh	; 6552
	defb 001h,0c9h,080h,0feh,000h,07fh	; 6558
	defb 000h,099h,080h,0ffh,000h,07fh	; 655e
	defb 000h,059h,080h,0ffh,080h,07fh	; 6564
	defb 000h,088h,080h,0ffh,000h,07fh	; 656a
	defb 000h,088h,080h,0ffh,000h,07fh	; 6570
	defb 000h,074h,080h,0ffh,080h,07fh	; 6576
	defb 000h,084h,080h,0ffh,000h,07fh	; 657c
	defb 001h,004h,040h,0feh,000h,03fh	; 6582
	defb 001h,00ch,040h,0feh,000h,03fh	; 6588
	defb 000h,0fch,040h,0ffh,000h,03fh	; 658e
	defb 000h,053h,080h,0ffh,080h,07fh	; 6594
	defb 000h,040h,080h,0ffh,080h,07fh	; 659a
	defb 000h,020h,080h,0ffh,0c0h,07fh	; 65a0
	defb 000h,021h,000h,0ffh,0c0h,0ffh	; 65a6
	defb 000h,03fh,000h,0ffh,0c0h,0ffh	; 65ac
	defb 000h,041h,080h,0ffh,080h,07fh	; 65b2
	defb 000h,050h,080h,0ffh,080h,07fh	; 65b8
	defb 000h,060h,080h,0ffh,080h,07fh	; 65be
	defb 000h,05fh,000h,0ffh,080h,0ffh	; 65c4
	defb 000h,051h,000h,0ffh,080h,0ffh	; 65ca
	defb 000h,051h,000h,0ffh,080h,0ffh	; 65d0
	defb 000h,052h,000h,0ffh,081h,0ffh	; 65d6
	defb 000h,052h,000h,0ffh,081h,0ffh	; 65dc
	defb 000h,072h,000h,0ffh,081h,0ffh	; 65e2
	defb 000h,05fh,000h,0ffh,080h,0ffh	; 65e8
	defb 000h,029h,000h,0ffh,0c0h,0ffh	; 65ee
	defb 000h,024h,080h,0ffh,0c0h,07fh	; 65f4
	defb 000h,01bh,0c0h,0ffh,0e0h,03fh	; 65fa
	defb 000h,01bh,060h,0ffh,0e0h,01fh	; 6600
	defb 000h,07bh,0d0h,0ffh,080h,00fh	; 6606
	defb 000h,08fh,010h,0ffh,000h,00fh	; 660c
	defb 000h,070h,060h,0ffh,080h,01fh	; 6612
	defb 000h,00fh,080h,0ffh,0f0h,07fh	; 6618

; ----------------------------------------------------------------------
; DATOS dibujo_32: Mate, dibujo 3
;   0x661e..0x6710  (242 bytes)
DATA_dibujo_32:
	defb 028h,006h	; 661e
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 6620
	defb 000h,0e0h,000h,0ffh,01fh,0ffh	; 6626
	defb 003h,090h,000h,0fch,00fh,0ffh	; 662c
	defb 004h,050h,000h,0f8h,00fh,0ffh	; 6632
	defb 00bh,03eh,000h,0f0h,001h,0ffh	; 6638
	defb 00ch,0bfh,000h,0f3h,000h,0ffh	; 663e
	defb 001h,09fh,000h,0feh,000h,0ffh	; 6644
	defb 001h,093h,080h,0feh,000h,07fh	; 664a
	defb 001h,099h,000h,0feh,000h,0ffh	; 6650
	defb 001h,09ah,000h,0feh,001h,0ffh	; 6656
	defb 001h,091h,000h,0feh,000h,0ffh	; 665c
	defb 001h,091h,000h,0feh,000h,0ffh	; 6662
	defb 001h,02eh,000h,0feh,001h,0ffh	; 6668
	defb 001h,021h,000h,0feh,000h,0ffh	; 666e
	defb 002h,020h,080h,0fch,000h,07fh	; 6674
	defb 002h,030h,080h,0fch,000h,07fh	; 667a
	defb 002h,03fh,000h,0fch,000h,0ffh	; 6680
	defb 001h,0cah,000h,0feh,001h,0ffh	; 6686
	defb 001h,002h,000h,0feh,001h,0ffh	; 668c
	defb 001h,004h,000h,0feh,003h,0ffh	; 6692
	defb 000h,084h,000h,0ffh,003h,0ffh	; 6698
	defb 000h,0fch,000h,0ffh,003h,0ffh	; 669e
	defb 001h,082h,000h,0feh,001h,0ffh	; 66a4
	defb 001h,00ah,000h,0feh,001h,0ffh	; 66aa
	defb 001h,006h,000h,0feh,001h,0ffh	; 66b0
	defb 000h,0fdh,000h,0ffh,000h,0ffh	; 66b6
	defb 000h,045h,000h,0ffh,080h,0ffh	; 66bc
	defb 000h,042h,080h,0ffh,080h,07fh	; 66c2
	defb 000h,022h,080h,0ffh,0c0h,07fh	; 66c8
	defb 000h,012h,080h,0ffh,0e0h,07fh	; 66ce
	defb 000h,011h,040h,0ffh,0e0h,03fh	; 66d4
	defb 000h,01eh,080h,0ffh,0e0h,07fh	; 66da
	defb 000h,022h,080h,0ffh,0c0h,07fh	; 66e0
	defb 000h,075h,000h,0ffh,080h,0ffh	; 66e6
	defb 000h,0dah,000h,0ffh,001h,0ffh	; 66ec
	defb 001h,07bh,080h,0feh,000h,07fh	; 66f2
	defb 001h,01ch,040h,0feh,000h,03fh	; 66f8
	defb 000h,0c3h,080h,0ffh,000h,07fh	; 66fe
	defb 000h,03ch,000h,0ffh,0c3h,0ffh	; 6704
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 670a

; ----------------------------------------------------------------------
; DATOS dibujo_33: Mate, dibujo 4
;   0x6710..0x6802  (242 bytes)
DATA_dibujo_33:
	defb 028h,006h	; 6710
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 6712
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 6718
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 671e
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 6724
	defb 000h,07fh,000h,0ffh,080h,0ffh	; 672a
	defb 001h,0ffh,080h,0feh,000h,07fh	; 6730
	defb 001h,0ffh,080h,0feh,000h,07fh	; 6736
	defb 003h,0e1h,000h,0fch,000h,0ffh	; 673c
	defb 003h,0edh,000h,0fch,000h,0ffh	; 6742
	defb 003h,084h,080h,0fch,000h,07fh	; 6748
	defb 002h,040h,040h,0fch,000h,03fh	; 674e
	defb 03ch,041h,0c0h,0c0h,000h,03fh	; 6754
	defb 055h,027h,000h,080h,000h,0ffh	; 675a
	defb 08dh,021h,000h,000h,000h,0ffh	; 6760
	defb 099h,021h,000h,000h,000h,0ffh	; 6766
	defb 089h,03fh,000h,000h,000h,0ffh	; 676c
	defb 053h,036h,000h,080h,001h,0ffh	; 6772
	defb 033h,0cah,000h,0c0h,001h,0ffh	; 6778
	defb 00dh,002h,000h,0f2h,001h,0ffh	; 677e
	defb 001h,004h,000h,0feh,003h,0ffh	; 6784
	defb 000h,084h,000h,0ffh,003h,0ffh	; 678a
	defb 000h,0fch,000h,0ffh,003h,0ffh	; 6790
	defb 001h,082h,000h,0feh,001h,0ffh	; 6796
	defb 001h,00ah,000h,0feh,001h,0ffh	; 679c
	defb 001h,006h,000h,0feh,001h,0ffh	; 67a2
	defb 000h,0fah,000h,0ffh,001h,0ffh	; 67a8
	defb 000h,08ah,000h,0ffh,001h,0ffh	; 67ae
	defb 000h,08ah,000h,0ffh,001h,0ffh	; 67b4
	defb 000h,04ah,000h,0ffh,081h,0ffh	; 67ba
	defb 000h,04ah,000h,0ffh,081h,0ffh	; 67c0
	defb 000h,04eh,000h,0ffh,081h,0ffh	; 67c6
	defb 000h,0fah,000h,0ffh,001h,0ffh	; 67cc
	defb 000h,094h,000h,0ffh,003h,0ffh	; 67d2
	defb 001h,024h,000h,0feh,003h,0ffh	; 67d8
	defb 003h,0d8h,000h,0fch,007h,0ffh	; 67de
	defb 006h,0d8h,000h,0f8h,007h,0ffh	; 67e4
	defb 00bh,0deh,000h,0f0h,001h,0ffh	; 67ea
	defb 008h,0f1h,000h,0f0h,000h,0ffh	; 67f0
	defb 006h,00eh,000h,0f8h,001h,0ffh	; 67f6
	defb 001h,0f0h,000h,0feh,00fh,0ffh	; 67fc

; ----------------------------------------------------------------------
; DATOS dibujo_34: Mate, dibujo 5
;   0x6802..0x68f4  (242 bytes)
DATA_dibujo_34:
	defb 028h,006h	; 6802
	defb 000h,00eh,000h,0ffh,0f1h,0ffh	; 6804
	defb 000h,011h,000h,0ffh,0e0h,0ffh	; 680a
	defb 000h,026h,080h,0ffh,0c0h,07fh	; 6810
	defb 000h,029h,080h,0ffh,0c6h,07fh	; 6816
	defb 000h,04fh,000h,0ffh,080h,0ffh	; 681c
	defb 001h,0cfh,080h,0feh,000h,07fh	; 6822
	defb 001h,09fh,080h,0feh,000h,07fh	; 6828
	defb 003h,099h,000h,0fch,000h,0ffh	; 682e
	defb 003h,09dh,000h,0fch,000h,0ffh	; 6834
	defb 003h,094h,080h,0fch,000h,07fh	; 683a
	defb 003h,010h,040h,0fch,000h,03fh	; 6840
	defb 003h,011h,0c0h,0fch,000h,03fh	; 6846
	defb 001h,027h,000h,0feh,000h,0ffh	; 684c
	defb 001h,021h,000h,0feh,000h,0ffh	; 6852
	defb 002h,021h,000h,0fch,000h,0ffh	; 6858
	defb 002h,03fh,000h,0fch,000h,0ffh	; 685e
	defb 002h,036h,000h,0fch,001h,0ffh	; 6864
	defb 001h,0cah,000h,0feh,001h,0ffh	; 686a
	defb 001h,002h,000h,0feh,001h,0ffh	; 6870
	defb 001h,004h,000h,0feh,003h,0ffh	; 6876
	defb 000h,084h,000h,0ffh,003h,0ffh	; 687c
	defb 000h,0fch,000h,0ffh,003h,0ffh	; 6882
	defb 001h,082h,000h,0feh,001h,0ffh	; 6888
	defb 001h,00ah,000h,0feh,001h,0ffh	; 688e
	defb 001h,006h,000h,0feh,001h,0ffh	; 6894
	defb 000h,0fah,000h,0ffh,001h,0ffh	; 689a
	defb 000h,08ah,000h,0ffh,001h,0ffh	; 68a0
	defb 000h,08ah,000h,0ffh,001h,0ffh	; 68a6
	defb 000h,04ah,000h,0ffh,081h,0ffh	; 68ac
	defb 000h,04ah,000h,0ffh,081h,0ffh	; 68b2
	defb 000h,04eh,000h,0ffh,081h,0ffh	; 68b8
	defb 000h,0fah,000h,0ffh,001h,0ffh	; 68be
	defb 000h,094h,000h,0ffh,003h,0ffh	; 68c4
	defb 001h,024h,000h,0feh,003h,0ffh	; 68ca
	defb 003h,0d8h,000h,0fch,007h,0ffh	; 68d0
	defb 006h,0d8h,000h,0f8h,007h,0ffh	; 68d6
	defb 00bh,0deh,000h,0f0h,001h,0ffh	; 68dc
	defb 008h,0f1h,000h,0f0h,000h,0ffh	; 68e2
	defb 006h,00eh,000h,0f8h,001h,0ffh	; 68e8
	defb 001h,0f0h,000h,0feh,00fh,0ffh	; 68ee

; ----------------------------------------------------------------------
; DATOS dibujo_35: Mate, dibujo 6
;   0x68f4..0x69e6  (242 bytes)
DATA_dibujo_35:
	defb 028h,006h	; 68f4
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 68f6
	defb 000h,007h,000h,0ffh,0f8h,0ffh	; 68fc
	defb 000h,009h,0c0h,0ffh,0f0h,03fh	; 6902
	defb 000h,00ah,020h,0ffh,0f0h,01fh	; 6908
	defb 000h,0fch,0d0h,0ffh,000h,00fh	; 690e
	defb 001h,0fdh,030h,0feh,000h,0cfh	; 6914
	defb 001h,0f9h,080h,0feh,000h,07fh	; 691a
	defb 000h,089h,080h,0ffh,000h,07fh	; 6920
	defb 000h,0b9h,0c0h,0ffh,000h,03fh	; 6926
	defb 001h,029h,0c0h,0feh,000h,03fh	; 692c
	defb 002h,009h,0c0h,0fch,000h,03fh	; 6932
	defb 003h,089h,0c0h,0fch,000h,03fh	; 6938
	defb 000h,0e4h,080h,0ffh,000h,07fh	; 693e
	defb 000h,084h,080h,0ffh,000h,07fh	; 6944
	defb 000h,08ch,040h,0ffh,000h,03fh	; 694a
	defb 000h,0fch,040h,0ffh,000h,03fh	; 6950
	defb 000h,06ch,040h,0ffh,080h,03fh	; 6956
	defb 000h,053h,080h,0ffh,080h,07fh	; 695c
	defb 000h,040h,080h,0ffh,080h,07fh	; 6962
	defb 000h,020h,080h,0ffh,0c0h,07fh	; 6968
	defb 000h,021h,000h,0ffh,0c0h,0ffh	; 696e
	defb 000h,03fh,000h,0ffh,0c0h,0ffh	; 6974
	defb 000h,041h,080h,0ffh,080h,07fh	; 697a
	defb 000h,050h,080h,0ffh,080h,07fh	; 6980
	defb 000h,060h,080h,0ffh,080h,07fh	; 6986
	defb 000h,0bfh,000h,0ffh,000h,0ffh	; 698c
	defb 000h,0a2h,000h,0ffh,001h,0ffh	; 6992
	defb 001h,042h,000h,0feh,001h,0ffh	; 6998
	defb 001h,044h,000h,0feh,003h,0ffh	; 699e
	defb 001h,048h,000h,0feh,007h,0ffh	; 69a4
	defb 002h,088h,000h,0fch,007h,0ffh	; 69aa
	defb 001h,078h,000h,0feh,007h,0ffh	; 69b0
	defb 001h,044h,000h,0feh,003h,0ffh	; 69b6
	defb 000h,0aeh,000h,0ffh,001h,0ffh	; 69bc
	defb 000h,05bh,000h,0ffh,080h,0ffh	; 69c2
	defb 001h,0deh,080h,0feh,000h,07fh	; 69c8
	defb 002h,038h,080h,0fch,000h,07fh	; 69ce
	defb 001h,0c3h,000h,0feh,000h,0ffh	; 69d4
	defb 000h,03ch,000h,0ffh,0c3h,0ffh	; 69da
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 69e0

; ----------------------------------------------------------------------
; DATOS dibujo_36: Suelta de frente de J2, dibujo 1
;   0x69e6..0x6ad8  (242 bytes)
DATA_dibujo_36:
	defb 028h,006h	; 69e6
	defb 000h,003h,080h,0ffh,0fch,07fh	; 69e8
	defb 000h,006h,0c0h,0ffh,0f8h,03fh	; 69ee
	defb 001h,0fdh,030h,0feh,000h,00fh	; 69f4
	defb 003h,0fah,028h,0fch,000h,007h	; 69fa
	defb 003h,0fdh,028h,0fch,000h,007h	; 6a00
	defb 007h,00eh,0c8h,0f8h,000h,007h	; 6a06
	defb 002h,06fh,0d0h,0fch,000h,00fh	; 6a0c
	defb 001h,04eh,090h,0feh,001h,00fh	; 6a12
	defb 002h,006h,090h,0fch,001h,00fh	; 6a18
	defb 002h,007h,0a0h,0fch,000h,01fh	; 6a1e
	defb 001h,0c5h,020h,0feh,002h,01fh	; 6a24
	defb 002h,009h,020h,0fch,006h,01fh	; 6a2a
	defb 004h,01eh,040h,0f8h,000h,03fh	; 6a30
	defb 004h,02eh,040h,0f8h,000h,03fh	; 6a36
	defb 00fh,0cah,040h,0f0h,000h,03fh	; 6a3c
	defb 014h,092h,080h,0e0h,000h,07fh	; 6a42
	defb 024h,062h,080h,0c0h,000h,07fh	; 6a48
	defb 024h,003h,000h,0c0h,000h,0ffh	; 6a4e
	defb 04fh,0e4h,000h,080h,003h,0ffh	; 6a54
	defb 040h,024h,000h,080h,003h,0ffh	; 6a5a
	defb 03fh,0c4h,000h,0c0h,003h,0ffh	; 6a60
	defb 001h,018h,000h,0feh,007h,0ffh	; 6a66
	defb 002h,0e4h,000h,0fch,003h,0ffh	; 6a6c
	defb 002h,004h,000h,0fch,003h,0ffh	; 6a72
	defb 004h,042h,000h,0f8h,001h,0ffh	; 6a78
	defb 004h,042h,000h,0f8h,001h,0ffh	; 6a7e
	defb 007h,0feh,000h,0f8h,001h,0ffh	; 6a84
	defb 004h,062h,000h,0f8h,001h,0ffh	; 6a8a
	defb 004h,062h,000h,0f8h,001h,0ffh	; 6a90
	defb 004h,062h,000h,0f8h,001h,0ffh	; 6a96
	defb 008h,091h,000h,0f0h,060h,0ffh	; 6a9c
	defb 004h,062h,000h,0f8h,001h,0ffh	; 6aa2
	defb 007h,0feh,000h,0f8h,001h,0ffh	; 6aa8
	defb 002h,064h,000h,0fch,003h,0ffh	; 6aae
	defb 003h,0fch,000h,0fch,003h,0ffh	; 6ab4
	defb 003h,0fch,000h,0fch,003h,0ffh	; 6aba
	defb 005h,06ah,000h,0f8h,001h,0ffh	; 6ac0
	defb 004h,062h,000h,0f8h,001h,0ffh	; 6ac6
	defb 003h,09ch,000h,0fch,063h,0ffh	; 6acc
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 6ad2

; ----------------------------------------------------------------------
; DATOS dibujo_37: Suelta de frente de J2, dibujo 2
;   0x6ad8..0x6bca  (242 bytes)
DATA_dibujo_37:
	defb 028h,006h	; 6ad8
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 6ada
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 6ae0
	defb 001h,0fch,000h,0feh,003h,0ffh	; 6ae6
	defb 003h,0fch,000h,0fch,003h,0ffh	; 6aec
	defb 002h,01eh,000h,0fch,001h,0ffh	; 6af2
	defb 007h,0c2h,000h,0f8h,001h,0ffh	; 6af8
	defb 002h,071h,000h,0fch,000h,0ffh	; 6afe
	defb 001h,049h,000h,0feh,000h,0ffh	; 6b04
	defb 002h,004h,080h,0fch,000h,07fh	; 6b0a
	defb 002h,004h,080h,0fch,000h,07fh	; 6b10
	defb 001h,0ceh,080h,0feh,000h,07fh	; 6b16
	defb 002h,00ah,040h,0fch,004h,03fh	; 6b1c
	defb 004h,01ah,040h,0f8h,004h,03fh	; 6b22
	defb 004h,02eh,040h,0f8h,000h,03fh	; 6b28
	defb 00fh,0cah,040h,0f0h,000h,03fh	; 6b2e
	defb 014h,092h,040h,0e0h,000h,03fh	; 6b34
	defb 024h,062h,080h,0c0h,000h,07fh	; 6b3a
	defb 024h,003h,000h,0c0h,000h,0ffh	; 6b40
	defb 04fh,0e4h,000h,080h,003h,0ffh	; 6b46
	defb 040h,024h,000h,080h,003h,0ffh	; 6b4c
	defb 03fh,0c4h,000h,0c0h,003h,0ffh	; 6b52
	defb 001h,018h,000h,0feh,007h,0ffh	; 6b58
	defb 002h,0e4h,000h,0fch,003h,0ffh	; 6b5e
	defb 002h,004h,000h,0fch,003h,0ffh	; 6b64
	defb 004h,042h,000h,0f8h,001h,0ffh	; 6b6a
	defb 004h,042h,000h,0f8h,001h,0ffh	; 6b70
	defb 007h,0feh,000h,0f8h,001h,0ffh	; 6b76
	defb 004h,062h,000h,0f8h,001h,0ffh	; 6b7c
	defb 004h,062h,000h,0f8h,001h,0ffh	; 6b82
	defb 004h,062h,000h,0f8h,001h,0ffh	; 6b88
	defb 008h,091h,000h,0f0h,060h,0ffh	; 6b8e
	defb 004h,062h,000h,0f8h,001h,0ffh	; 6b94
	defb 007h,0feh,000h,0f8h,001h,0ffh	; 6b9a
	defb 002h,064h,000h,0fch,003h,0ffh	; 6ba0
	defb 003h,0fch,000h,0fch,003h,0ffh	; 6ba6
	defb 003h,0fch,000h,0fch,003h,0ffh	; 6bac
	defb 005h,06ah,000h,0f8h,001h,0ffh	; 6bb2
	defb 004h,062h,000h,0f8h,001h,0ffh	; 6bb8
	defb 003h,09ch,000h,0fch,063h,0ffh	; 6bbe
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 6bc4

; ----------------------------------------------------------------------
; DATOS dibujo_38: Suelta de espaldas de J2, dibujo 1
;   0x6bca..0x6cbc  (242 bytes)
DATA_dibujo_38:
	defb 028h,006h	; 6bca
	defb 000h,001h,0c0h,0ffh,0feh,03fh	; 6bcc
	defb 000h,003h,060h,0ffh,0fch,01fh	; 6bd2
	defb 000h,006h,098h,0ffh,0f8h,007h	; 6bd8
	defb 001h,0fdh,014h,0feh,000h,003h	; 6bde
	defb 003h,0feh,094h,0fch,000h,003h	; 6be4
	defb 003h,0ffh,064h,0fch,000h,003h	; 6bea
	defb 007h,0ffh,0e8h,0f8h,000h,007h	; 6bf0
	defb 002h,0ffh,048h,0fch,000h,087h	; 6bf6
	defb 001h,07fh,048h,0feh,000h,087h	; 6bfc
	defb 002h,03fh,050h,0fch,000h,08fh	; 6c02
	defb 002h,03eh,090h,0fch,001h,00fh	; 6c08
	defb 001h,07eh,090h,0feh,001h,00fh	; 6c0e
	defb 002h,07dh,020h,0fch,002h,01fh	; 6c14
	defb 003h,087h,020h,0fch,000h,01fh	; 6c1a
	defb 006h,085h,020h,0f8h,000h,01fh	; 6c20
	defb 00ah,085h,040h,0f0h,000h,03fh	; 6c26
	defb 012h,079h,040h,0e0h,000h,03fh	; 6c2c
	defb 012h,001h,080h,0e0h,000h,07fh	; 6c32
	defb 027h,002h,000h,0c0h,001h,0ffh	; 6c38
	defb 021h,002h,000h,0c0h,001h,0ffh	; 6c3e
	defb 01fh,002h,000h,0e0h,001h,0ffh	; 6c44
	defb 001h,0cch,000h,0feh,003h,0ffh	; 6c4a
	defb 001h,032h,000h,0feh,001h,0ffh	; 6c50
	defb 001h,002h,000h,0feh,001h,0ffh	; 6c56
	defb 002h,001h,000h,0fch,000h,0ffh	; 6c5c
	defb 002h,021h,000h,0fch,000h,0ffh	; 6c62
	defb 003h,0ffh,000h,0fch,000h,0ffh	; 6c68
	defb 002h,031h,000h,0fch,000h,0ffh	; 6c6e
	defb 002h,031h,000h,0fch,000h,0ffh	; 6c74
	defb 002h,031h,000h,0fch,000h,0ffh	; 6c7a
	defb 004h,048h,080h,0f8h,030h,07fh	; 6c80
	defb 002h,031h,000h,0fch,000h,0ffh	; 6c86
	defb 002h,0fdh,000h,0fch,000h,0ffh	; 6c8c
	defb 001h,032h,000h,0feh,001h,0ffh	; 6c92
	defb 001h,032h,000h,0feh,001h,0ffh	; 6c98
	defb 001h,032h,000h,0feh,001h,0ffh	; 6c9e
	defb 002h,031h,000h,0fch,000h,0ffh	; 6ca4
	defb 002h,031h,000h,0fch,000h,0ffh	; 6caa
	defb 001h,0ceh,000h,0feh,031h,0ffh	; 6cb0
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 6cb6

; ----------------------------------------------------------------------
; DATOS dibujo_39: Suelta de espaldas de J2, dibujo 2
;   0x6cbc..0x6dae  (242 bytes)
DATA_dibujo_39:
	defb 028h,006h	; 6cbc
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 6cbe
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 6cc4
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 6cca
	defb 001h,0fch,000h,0feh,003h,0ffh	; 6cd0
	defb 003h,0feh,000h,0fch,001h,0ffh	; 6cd6
	defb 003h,0ffh,000h,0fch,000h,0ffh	; 6cdc
	defb 007h,0ffh,080h,0f8h,000h,07fh	; 6ce2
	defb 002h,0feh,080h,0fch,000h,07fh	; 6ce8
	defb 001h,07fh,040h,0feh,000h,03fh	; 6cee
	defb 002h,03fh,040h,0fch,000h,03fh	; 6cf4
	defb 002h,03fh,040h,0fch,000h,03fh	; 6cfa
	defb 001h,07fh,020h,0feh,000h,01fh	; 6d00
	defb 002h,07dh,020h,0fch,002h,01fh	; 6d06
	defb 003h,087h,020h,0fch,000h,01fh	; 6d0c
	defb 006h,085h,020h,0f8h,000h,01fh	; 6d12
	defb 00ah,085h,020h,0f0h,000h,01fh	; 6d18
	defb 012h,079h,040h,0e0h,000h,03fh	; 6d1e
	defb 012h,001h,080h,0e0h,000h,07fh	; 6d24
	defb 027h,002h,000h,0c0h,001h,0ffh	; 6d2a
	defb 021h,002h,000h,0c0h,001h,0ffh	; 6d30
	defb 01fh,002h,000h,0e0h,001h,0ffh	; 6d36
	defb 001h,0cch,000h,0feh,003h,0ffh	; 6d3c
	defb 001h,032h,000h,0feh,001h,0ffh	; 6d42
	defb 001h,002h,000h,0feh,001h,0ffh	; 6d48
	defb 002h,001h,000h,0fch,000h,0ffh	; 6d4e
	defb 002h,021h,000h,0fch,000h,0ffh	; 6d54
	defb 003h,0ffh,000h,0fch,000h,0ffh	; 6d5a
	defb 002h,031h,000h,0fch,000h,0ffh	; 6d60
	defb 002h,031h,000h,0fch,000h,0ffh	; 6d66
	defb 002h,031h,000h,0fch,000h,0ffh	; 6d6c
	defb 004h,048h,080h,0f8h,030h,07fh	; 6d72
	defb 002h,031h,000h,0fch,000h,0ffh	; 6d78
	defb 002h,0fdh,000h,0fch,000h,0ffh	; 6d7e
	defb 001h,032h,000h,0feh,001h,0ffh	; 6d84
	defb 001h,032h,000h,0feh,001h,0ffh	; 6d8a
	defb 001h,032h,000h,0feh,001h,0ffh	; 6d90
	defb 002h,031h,000h,0fch,000h,0ffh	; 6d96
	defb 002h,031h,000h,0fch,000h,0ffh	; 6d9c
	defb 001h,0ceh,000h,0feh,031h,0ffh	; 6da2
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 6da8

; ----------------------------------------------------------------------
; DATOS dibujo_3A: Suelta de frente de J1, dibujo 1
;   0x6dae..0x6ea0  (242 bytes)
DATA_dibujo_3A:
	defb 028h,006h	; 6dae
	defb 001h,0c0h,000h,0feh,03fh,0ffh	; 6db0
	defb 003h,060h,000h,0fch,01fh,0ffh	; 6db6
	defb 00eh,090h,000h,0f0h,00fh,0ffh	; 6dbc
	defb 015h,01fh,0c0h,0e0h,000h,03fh	; 6dc2
	defb 016h,09fh,0e0h,0e0h,000h,01fh	; 6dc8
	defb 013h,07fh,0e0h,0e0h,000h,01fh	; 6dce
	defb 00bh,0f8h,040h,0f0h,000h,03fh	; 6dd4
	defb 009h,0fbh,040h,0f0h,000h,03fh	; 6dda
	defb 009h,0e1h,020h,0f0h,000h,01fh	; 6de0
	defb 005h,0e0h,010h,0f8h,000h,00fh	; 6de6
	defb 004h,0f0h,070h,0f8h,000h,00fh	; 6dec
	defb 004h,0f1h,0c0h,0f8h,000h,03fh	; 6df2
	defb 002h,070h,040h,0fch,000h,03fh	; 6df8
	defb 002h,074h,060h,0fch,000h,01fh	; 6dfe
	defb 002h,013h,0f0h,0fch,000h,00fh	; 6e04
	defb 001h,049h,028h,0feh,000h,007h	; 6e0a
	defb 001h,046h,024h,0feh,000h,003h	; 6e10
	defb 000h,0c0h,024h,0ffh,000h,003h	; 6e16
	defb 000h,027h,0f2h,0ffh,0c0h,001h	; 6e1c
	defb 000h,024h,002h,0ffh,0c0h,001h	; 6e22
	defb 000h,023h,0fch,0ffh,0c0h,003h	; 6e28
	defb 000h,018h,0c0h,0ffh,0e0h,03fh	; 6e2e
	defb 000h,027h,040h,0ffh,0c0h,03fh	; 6e34
	defb 000h,020h,040h,0ffh,0c0h,03fh	; 6e3a
	defb 000h,042h,020h,0ffh,080h,01fh	; 6e40
	defb 000h,042h,020h,0ffh,080h,01fh	; 6e46
	defb 000h,07fh,0e0h,0ffh,080h,01fh	; 6e4c
	defb 000h,046h,020h,0ffh,080h,01fh	; 6e52
	defb 000h,046h,020h,0ffh,080h,01fh	; 6e58
	defb 000h,046h,020h,0ffh,080h,01fh	; 6e5e
	defb 000h,089h,010h,0ffh,006h,00fh	; 6e64
	defb 000h,046h,020h,0ffh,080h,01fh	; 6e6a
	defb 000h,07fh,0e0h,0ffh,080h,01fh	; 6e70
	defb 000h,026h,040h,0ffh,0c0h,03fh	; 6e76
	defb 000h,03fh,0c0h,0ffh,0c0h,03fh	; 6e7c
	defb 000h,03fh,0c0h,0ffh,0c0h,03fh	; 6e82
	defb 000h,056h,0a0h,0ffh,080h,01fh	; 6e88
	defb 000h,046h,020h,0ffh,080h,01fh	; 6e8e
	defb 000h,039h,0c0h,0ffh,0c6h,03fh	; 6e94
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 6e9a

; ----------------------------------------------------------------------
; DATOS dibujo_3B: Suelta de frente de J1, dibujo 2
;   0x6ea0..0x6f92  (242 bytes)
DATA_dibujo_3B:
	defb 028h,006h	; 6ea0
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 6ea2
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 6ea8
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 6eae
	defb 000h,01fh,0c0h,0ffh,0e0h,03fh	; 6eb4
	defb 000h,078h,060h,0ffh,080h,01fh	; 6eba
	defb 000h,0c3h,0e0h,0ffh,000h,01fh	; 6ec0
	defb 000h,08ch,040h,0ffh,000h,03fh	; 6ec6
	defb 001h,09bh,040h,0feh,000h,03fh	; 6ecc
	defb 001h,021h,020h,0feh,000h,01fh	; 6ed2
	defb 001h,020h,010h,0feh,000h,00fh	; 6ed8
	defb 001h,070h,070h,0feh,000h,00fh	; 6ede
	defb 002h,071h,0c0h,0fch,000h,03fh	; 6ee4
	defb 002h,070h,040h,0fch,000h,03fh	; 6eea
	defb 002h,074h,060h,0fch,000h,01fh	; 6ef0
	defb 002h,013h,0f0h,0fch,000h,00fh	; 6ef6
	defb 002h,049h,028h,0fch,000h,007h	; 6efc
	defb 001h,046h,024h,0feh,000h,003h	; 6f02
	defb 000h,0c0h,024h,0ffh,000h,003h	; 6f08
	defb 000h,027h,0f2h,0ffh,0c0h,001h	; 6f0e
	defb 000h,024h,002h,0ffh,0c0h,001h	; 6f14
	defb 000h,023h,0fch,0ffh,0c0h,003h	; 6f1a
	defb 000h,018h,0c0h,0ffh,0e0h,03fh	; 6f20
	defb 000h,027h,040h,0ffh,0c0h,03fh	; 6f26
	defb 000h,020h,040h,0ffh,0c0h,03fh	; 6f2c
	defb 000h,042h,020h,0ffh,080h,01fh	; 6f32
	defb 000h,042h,020h,0ffh,080h,01fh	; 6f38
	defb 000h,07fh,0e0h,0ffh,080h,01fh	; 6f3e
	defb 000h,046h,020h,0ffh,080h,01fh	; 6f44
	defb 000h,046h,020h,0ffh,080h,01fh	; 6f4a
	defb 000h,046h,020h,0ffh,080h,01fh	; 6f50
	defb 000h,089h,010h,0ffh,006h,00fh	; 6f56
	defb 000h,046h,020h,0ffh,080h,01fh	; 6f5c
	defb 000h,07fh,0e0h,0ffh,080h,01fh	; 6f62
	defb 000h,026h,040h,0ffh,0c0h,03fh	; 6f68
	defb 000h,03fh,0c0h,0ffh,0c0h,03fh	; 6f6e
	defb 000h,03fh,0c0h,0ffh,0c0h,03fh	; 6f74
	defb 000h,056h,0a0h,0ffh,080h,01fh	; 6f7a
	defb 000h,046h,020h,0ffh,080h,01fh	; 6f80
	defb 000h,039h,0c0h,0ffh,0c6h,03fh	; 6f86
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 6f8c

; ----------------------------------------------------------------------
; DATOS dibujo_3C: Suelta de espaldas de J1, dibujo 1
;   0x6f92..0x7084  (242 bytes)
DATA_dibujo_3C:
	defb 028h,006h	; 6f92
	defb 003h,080h,000h,0fch,07fh,0ffh	; 6f94
	defb 006h,0c0h,000h,0f8h,03fh,0ffh	; 6f9a
	defb 01dh,020h,000h,0e0h,01fh,0ffh	; 6fa0
	defb 02ah,07fh,080h,0c0h,000h,07fh	; 6fa6
	defb 02dh,0ffh,0c0h,0c0h,000h,03fh	; 6fac
	defb 025h,0ffh,0c0h,0c0h,000h,03fh	; 6fb2
	defb 017h,0feh,080h,0e0h,000h,07fh	; 6fb8
	defb 013h,0feh,080h,0e0h,000h,07fh	; 6fbe
	defb 013h,0feh,040h,0e0h,000h,03fh	; 6fc4
	defb 00bh,0fch,020h,0f0h,000h,01fh	; 6fca
	defb 009h,0fch,0e0h,0f0h,000h,01fh	; 6fd0
	defb 009h,0fdh,080h,0f0h,000h,07fh	; 6fd6
	defb 004h,0fch,080h,0f8h,000h,07fh	; 6fdc
	defb 004h,0fbh,0c0h,0f8h,000h,03fh	; 6fe2
	defb 004h,0a1h,060h,0f8h,000h,01fh	; 6fe8
	defb 002h,0a1h,050h,0fch,000h,00fh	; 6fee
	defb 002h,09eh,048h,0fch,000h,007h	; 6ff4
	defb 001h,080h,048h,0feh,000h,007h	; 6ffa
	defb 000h,040h,0e4h,0ffh,080h,003h	; 7000
	defb 000h,040h,084h,0ffh,080h,003h	; 7006
	defb 000h,040h,0f8h,0ffh,080h,007h	; 700c
	defb 000h,033h,080h,0ffh,0c0h,07fh	; 7012
	defb 000h,04ch,080h,0ffh,080h,07fh	; 7018
	defb 000h,040h,080h,0ffh,080h,07fh	; 701e
	defb 000h,080h,040h,0ffh,000h,03fh	; 7024
	defb 000h,084h,040h,0ffh,000h,03fh	; 702a
	defb 000h,0ffh,0c0h,0ffh,000h,03fh	; 7030
	defb 000h,08ch,040h,0ffh,000h,03fh	; 7036
	defb 000h,08ch,040h,0ffh,000h,03fh	; 703c
	defb 000h,08ch,040h,0ffh,000h,03fh	; 7042
	defb 001h,012h,020h,0feh,00ch,01fh	; 7048
	defb 000h,08ch,040h,0ffh,000h,03fh	; 704e
	defb 000h,0bfh,040h,0ffh,000h,03fh	; 7054
	defb 000h,04ch,080h,0ffh,080h,07fh	; 705a
	defb 000h,04ch,080h,0ffh,080h,07fh	; 7060
	defb 000h,04ch,080h,0ffh,080h,07fh	; 7066
	defb 000h,08ch,040h,0ffh,000h,03fh	; 706c
	defb 000h,08ch,040h,0ffh,000h,03fh	; 7072
	defb 000h,073h,080h,0ffh,08ch,07fh	; 7078
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 707e

; ----------------------------------------------------------------------
; DATOS dibujo_3D: Suelta de espaldas de J1, dibujo 2
;   0x7084..0x7176  (242 bytes)
DATA_dibujo_3D:
	defb 028h,006h	; 7084
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 7086
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 708c
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 7092
	defb 000h,07fh,080h,0ffh,080h,07fh	; 7098
	defb 001h,0ffh,0c0h,0feh,000h,03fh	; 709e
	defb 001h,0ffh,0c0h,0feh,000h,03fh	; 70a4
	defb 003h,0feh,080h,0fch,000h,07fh	; 70aa
	defb 003h,0feh,080h,0fch,000h,07fh	; 70b0
	defb 003h,0feh,040h,0fch,000h,03fh	; 70b6
	defb 003h,0fch,020h,0fch,000h,01fh	; 70bc
	defb 003h,0fch,0e0h,0fch,000h,01fh	; 70c2
	defb 005h,0fdh,080h,0f8h,000h,07fh	; 70c8
	defb 004h,0fch,080h,0f8h,000h,07fh	; 70ce
	defb 004h,0fbh,0c0h,0f8h,000h,03fh	; 70d4
	defb 004h,0a1h,060h,0f8h,000h,01fh	; 70da
	defb 004h,0a1h,050h,0f8h,000h,00fh	; 70e0
	defb 002h,09eh,048h,0fch,000h,007h	; 70e6
	defb 001h,080h,048h,0feh,000h,007h	; 70ec
	defb 000h,040h,0e4h,0ffh,080h,003h	; 70f2
	defb 000h,040h,084h,0ffh,080h,003h	; 70f8
	defb 000h,040h,0f8h,0ffh,080h,007h	; 70fe
	defb 000h,033h,080h,0ffh,0c0h,07fh	; 7104
	defb 000h,04ch,080h,0ffh,080h,07fh	; 710a
	defb 000h,040h,080h,0ffh,080h,07fh	; 7110
	defb 000h,080h,040h,0ffh,000h,03fh	; 7116
	defb 000h,084h,040h,0ffh,000h,03fh	; 711c
	defb 000h,0ffh,0c0h,0ffh,000h,03fh	; 7122
	defb 000h,08ch,040h,0ffh,000h,03fh	; 7128
	defb 000h,08ch,040h,0ffh,000h,03fh	; 712e
	defb 000h,08ch,040h,0ffh,000h,03fh	; 7134
	defb 001h,012h,020h,0feh,00ch,01fh	; 713a
	defb 000h,08ch,040h,0ffh,000h,03fh	; 7140
	defb 000h,0bfh,040h,0ffh,000h,03fh	; 7146
	defb 000h,04ch,080h,0ffh,080h,07fh	; 714c
	defb 000h,04ch,080h,0ffh,080h,07fh	; 7152
	defb 000h,04ch,080h,0ffh,080h,07fh	; 7158
	defb 000h,08ch,040h,0ffh,000h,03fh	; 715e
	defb 000h,08ch,040h,0ffh,000h,03fh	; 7164
	defb 000h,073h,080h,0ffh,08ch,07fh	; 716a
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 7170

; ----------------------------------------------------------------------
; DATOS dibujo_3E: Red de la izquierda, dibujo 1
;   0x7176..0x7208  (146 bytes)
DATA_dibujo_3E:
	defb 018h,006h	; 7176
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 7178
	defb 000h,000h,000h,0fbh,0e0h,0ffh	; 717e
	defb 01ch,01fh,000h,0e0h,000h,03fh	; 7184
	defb 013h,0ffh,0c0h,0e0h,000h,01fh	; 718a
	defb 021h,0f2h,0e0h,0c0h,000h,00fh	; 7190
	defb 023h,049h,030h,0c0h,000h,007h	; 7196
	defb 047h,024h,0b0h,080h,000h,007h	; 719c
	defb 05fh,092h,070h,080h,000h,007h	; 71a2
	defb 0e1h,0e9h,0e0h,000h,000h,00fh	; 71a8
	defb 001h,0ffh,0e0h,01ch,000h,00fh	; 71ae
	defb 000h,09fh,020h,0feh,000h,00fh	; 71b4
	defb 000h,064h,0c0h,0ffh,000h,01fh	; 71ba
	defb 000h,052h,040h,0ffh,000h,01fh	; 71c0
	defb 000h,0c9h,040h,0feh,000h,01fh	; 71c6
	defb 000h,064h,0c0h,0ffh,000h,01fh	; 71cc
	defb 000h,0a5h,040h,0feh,000h,01fh	; 71d2
	defb 001h,01ah,020h,0fch,040h,08fh	; 71d8
	defb 000h,012h,000h,0feh,0c0h,0dfh	; 71de
	defb 000h,000h,000h,0ffh,0edh,0ffh	; 71e4
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 71ea
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 71f0
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 71f6
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 71fc
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 7202

; ----------------------------------------------------------------------
; DATOS dibujo_3F: Red de la izquierda, dibujo 2
;   0x7208..0x729a  (146 bytes)
DATA_dibujo_3F:
	defb 018h,006h	; 7208
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 720a
	defb 000h,000h,000h,0fbh,0e0h,0ffh	; 7210
	defb 01ch,01fh,000h,0e0h,000h,03fh	; 7216
	defb 013h,0ffh,0c0h,0e0h,000h,01fh	; 721c
	defb 021h,0deh,0e0h,0c0h,000h,00fh	; 7222
	defb 023h,0abh,030h,0c0h,000h,007h	; 7228
	defb 047h,054h,0b0h,080h,000h,007h	; 722e
	defb 05fh,0e8h,0f0h,080h,000h,007h	; 7234
	defb 0e1h,0f7h,0e0h,000h,000h,00fh	; 723a
	defb 001h,0ffh,0e0h,01ch,000h,00fh	; 7240
	defb 000h,09fh,020h,0feh,000h,00fh	; 7246
	defb 000h,064h,0c0h,0ffh,000h,01fh	; 724c
	defb 000h,052h,040h,0ffh,000h,01fh	; 7252
	defb 000h,049h,040h,0ffh,000h,01fh	; 7258
	defb 000h,024h,0a0h,0ffh,080h,00fh	; 725e
	defb 000h,06bh,040h,0ffh,000h,01fh	; 7264
	defb 000h,092h,000h,0feh,000h,0bfh	; 726a
	defb 000h,000h,000h,0ffh,06dh,0ffh	; 7270
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 7276
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 727c
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 7282
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 7288
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 728e
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 7294

; ----------------------------------------------------------------------
; DATOS dibujo_40: Red de la izquierda, dibujo 3
;   0x729a..0x732c  (146 bytes)
DATA_dibujo_40:
	defb 018h,006h	; 729a
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 729c
	defb 000h,000h,000h,0fbh,0e0h,0ffh	; 72a2
	defb 01ch,01fh,000h,0e0h,000h,03fh	; 72a8
	defb 013h,0ffh,0c0h,0e0h,000h,01fh	; 72ae
	defb 021h,0f2h,0e0h,0c0h,000h,00fh	; 72b4
	defb 023h,049h,030h,0c0h,000h,007h	; 72ba
	defb 047h,03eh,0b0h,080h,000h,007h	; 72c0
	defb 05fh,0abh,070h,080h,000h,007h	; 72c6
	defb 0e1h,0f5h,0e0h,000h,000h,00fh	; 72cc
	defb 001h,0ffh,0e0h,01ch,000h,00fh	; 72d2
	defb 000h,0dfh,020h,0feh,000h,00fh	; 72d8
	defb 001h,024h,090h,0fch,000h,007h	; 72de
	defb 001h,092h,050h,0fch,000h,007h	; 72e4
	defb 000h,0c9h,020h,0feh,000h,00fh	; 72ea
	defb 000h,000h,000h,0ffh,000h,01fh	; 72f0
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 72f6
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 72fc
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 7302
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 7308
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 730e
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 7314
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 731a
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 7320
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 7326

; ----------------------------------------------------------------------
; DATOS dibujo_41: Red de la izquierda, dibujo 4
;   0x732c..0x73be  (146 bytes)
DATA_dibujo_41:
	defb 018h,006h	; 732c
	defb 000h,089h,000h,0feh,040h,07fh	; 732e
	defb 000h,0b6h,080h,0fah,000h,03fh	; 7334
	defb 01ch,048h,080h,0e0h,000h,03fh	; 733a
	defb 013h,0e9h,0c0h,0e0h,000h,01fh	; 7340
	defb 021h,0d6h,0e0h,0c0h,000h,00fh	; 7346
	defb 023h,049h,030h,0c0h,000h,007h	; 734c
	defb 047h,024h,0b0h,080h,000h,007h	; 7352
	defb 05fh,092h,070h,080h,000h,007h	; 7358
	defb 0e1h,0e9h,0e0h,000h,000h,00fh	; 735e
	defb 000h,0ffh,0c0h,01eh,000h,01fh	; 7364
	defb 000h,05fh,040h,0ffh,000h,01fh	; 736a
	defb 000h,029h,080h,0ffh,080h,03fh	; 7370
	defb 000h,006h,000h,0ffh,0d0h,07fh	; 7376
	defb 000h,000h,000h,0ffh,0f9h,0ffh	; 737c
	defb 000h,03ch,000h,0ffh,0c3h,0ffh	; 7382
	defb 000h,056h,000h,0ffh,081h,0ffh	; 7388
	defb 000h,0a9h,000h,0ffh,000h,0ffh	; 738e
	defb 000h,0d1h,000h,0ffh,000h,0ffh	; 7394
	defb 000h,0a9h,000h,0ffh,000h,0ffh	; 739a
	defb 000h,0d1h,000h,0ffh,000h,0ffh	; 73a0
	defb 000h,06ah,000h,0ffh,081h,0ffh	; 73a6
	defb 000h,03ch,000h,0ffh,0c3h,0ffh	; 73ac
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 73b2
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 73b8

; ----------------------------------------------------------------------
; DATOS dibujo_42: Red de la izquierda, dibujo 5
;   0x73be..0x7450  (146 bytes)
DATA_dibujo_42:
	defb 018h,006h	; 73be
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 73c0
	defb 000h,000h,000h,0fbh,0e0h,0ffh	; 73c6
	defb 01ch,01fh,000h,0e0h,000h,03fh	; 73cc
	defb 013h,0ffh,0c0h,0e0h,000h,01fh	; 73d2
	defb 021h,0f2h,0e0h,0c0h,000h,00fh	; 73d8
	defb 023h,049h,030h,0c0h,000h,007h	; 73de
	defb 047h,024h,0b0h,080h,000h,007h	; 73e4
	defb 05fh,092h,070h,080h,000h,007h	; 73ea
	defb 0e1h,0e9h,0e0h,000h,000h,00fh	; 73f0
	defb 001h,0ffh,0e0h,01ch,000h,00fh	; 73f6
	defb 000h,09fh,020h,0feh,000h,00fh	; 73fc
	defb 000h,064h,090h,0ffh,000h,007h	; 7402
	defb 000h,032h,048h,0ffh,080h,003h	; 7408
	defb 000h,019h,028h,0ffh,0c0h,003h	; 740e
	defb 000h,006h,0b0h,0ffh,0e0h,007h	; 7414
	defb 000h,009h,040h,0ffh,0e0h,00fh	; 741a
	defb 000h,001h,000h,0ffh,0f4h,03fh	; 7420
	defb 000h,000h,000h,0ffh,0feh,0ffh	; 7426
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 742c
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 7432
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 7438
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 743e
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 7444
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 744a

; ----------------------------------------------------------------------
; DATOS dibujo_43: Red de la derecha, dibujo 1
;   0x7450..0x74e2  (146 bytes)
DATA_dibujo_43:
	defb 018h,006h	; 7450
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 7452
	defb 000h,000h,000h,0ffh,007h,0dfh	; 7458
	defb 000h,0f8h,038h,0fch,000h,007h	; 745e
	defb 003h,0ffh,0c8h,0f8h,000h,007h	; 7464
	defb 007h,04fh,084h,0f0h,000h,003h	; 746a
	defb 00ch,092h,0c4h,0e0h,000h,003h	; 7470
	defb 00dh,024h,0e2h,0e0h,000h,001h	; 7476
	defb 00eh,049h,0fah,0e0h,000h,001h	; 747c
	defb 007h,097h,087h,0f0h,000h,000h	; 7482
	defb 007h,0ffh,080h,0f0h,000h,038h	; 7488
	defb 004h,0f9h,000h,0f0h,000h,07fh	; 748e
	defb 003h,026h,000h,0f8h,000h,0ffh	; 7494
	defb 002h,04ah,000h,0f8h,000h,0ffh	; 749a
	defb 002h,093h,000h,0f8h,000h,07fh	; 74a0
	defb 003h,026h,000h,0f8h,000h,0ffh	; 74a6
	defb 002h,0a5h,000h,0f8h,000h,07fh	; 74ac
	defb 004h,058h,080h,0f1h,002h,03fh	; 74b2
	defb 000h,048h,000h,0fbh,003h,07fh	; 74b8
	defb 000h,000h,000h,0ffh,0b7h,0ffh	; 74be
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 74c4
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 74ca
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 74d0
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 74d6
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 74dc

; ----------------------------------------------------------------------
; DATOS dibujo_44: Red de la derecha, dibujo 2
;   0x74e2..0x7574  (146 bytes)
DATA_dibujo_44:
	defb 018h,006h	; 74e2
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 74e4
	defb 000h,000h,000h,0ffh,007h,0dfh	; 74ea
	defb 000h,0f8h,038h,0fch,000h,007h	; 74f0
	defb 003h,0ffh,0c8h,0f8h,000h,007h	; 74f6
	defb 007h,07bh,084h,0f0h,000h,003h	; 74fc
	defb 00ch,0d5h,0c4h,0e0h,000h,003h	; 7502
	defb 00dh,02ah,0e2h,0e0h,000h,001h	; 7508
	defb 00fh,017h,0fah,0e0h,000h,001h	; 750e
	defb 007h,0efh,087h,0f0h,000h,000h	; 7514
	defb 007h,0ffh,080h,0f0h,000h,038h	; 751a
	defb 004h,0f9h,000h,0f0h,000h,07fh	; 7520
	defb 003h,026h,000h,0f8h,000h,0ffh	; 7526
	defb 002h,04ah,000h,0f8h,000h,0ffh	; 752c
	defb 002h,092h,000h,0f8h,000h,0ffh	; 7532
	defb 005h,024h,000h,0f0h,001h,0ffh	; 7538
	defb 002h,0d6h,000h,0f8h,000h,0ffh	; 753e
	defb 000h,049h,000h,0fdh,000h,07fh	; 7544
	defb 000h,000h,000h,0ffh,0b6h,0ffh	; 754a
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 7550
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 7556
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 755c
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 7562
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 7568
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 756e

; ----------------------------------------------------------------------
; DATOS dibujo_45: Red de la derecha, dibujo 3
;   0x7574..0x7606  (146 bytes)
DATA_dibujo_45:
	defb 018h,006h	; 7574
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 7576
	defb 000h,000h,000h,0ffh,007h,0dfh	; 757c
	defb 000h,0f8h,038h,0fch,000h,007h	; 7582
	defb 003h,0ffh,0c8h,0f8h,000h,007h	; 7588
	defb 007h,04fh,084h,0f0h,000h,003h	; 758e
	defb 00ch,092h,0c4h,0e0h,000h,003h	; 7594
	defb 00dh,07ch,0e2h,0e0h,000h,001h	; 759a
	defb 00eh,0d5h,0fah,0e0h,000h,001h	; 75a0
	defb 007h,0afh,087h,0f0h,000h,000h	; 75a6
	defb 007h,0ffh,080h,0f0h,000h,038h	; 75ac
	defb 004h,0fbh,000h,0f0h,000h,07fh	; 75b2
	defb 009h,024h,080h,0e0h,000h,03fh	; 75b8
	defb 00ah,049h,080h,0e0h,000h,03fh	; 75be
	defb 004h,093h,000h,0f0h,000h,07fh	; 75c4
	defb 000h,000h,000h,0f8h,000h,0ffh	; 75ca
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 75d0
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 75d6
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 75dc
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 75e2
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 75e8
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 75ee
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 75f4
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 75fa
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 7600

; ----------------------------------------------------------------------
; DATOS dibujo_46: Red de la derecha, dibujo 4
;   0x7606..0x7698  (146 bytes)
DATA_dibujo_46:
	defb 018h,006h	; 7606
	defb 000h,091h,000h,0feh,002h,07fh	; 7608
	defb 001h,06dh,000h,0fch,000h,05fh	; 760e
	defb 001h,012h,038h,0fch,000h,007h	; 7614
	defb 003h,097h,0c8h,0f8h,000h,007h	; 761a
	defb 007h,06bh,084h,0f0h,000h,003h	; 7620
	defb 00ch,092h,0c4h,0e0h,000h,003h	; 7626
	defb 00dh,024h,0e2h,0e0h,000h,001h	; 762c
	defb 00eh,049h,0fah,0e0h,000h,001h	; 7632
	defb 007h,097h,087h,0f0h,000h,000h	; 7638
	defb 003h,0ffh,000h,0f8h,000h,078h	; 763e
	defb 002h,0fah,000h,0f8h,000h,0ffh	; 7644
	defb 001h,094h,000h,0fch,001h,0ffh	; 764a
	defb 000h,060h,000h,0feh,00bh,0ffh	; 7650
	defb 000h,000h,000h,0ffh,09fh,0ffh	; 7656
	defb 000h,03ch,000h,0ffh,0c3h,0ffh	; 765c
	defb 000h,06ah,000h,0ffh,081h,0ffh	; 7662
	defb 000h,095h,000h,0ffh,000h,0ffh	; 7668
	defb 000h,08bh,000h,0ffh,000h,0ffh	; 766e
	defb 000h,095h,000h,0ffh,000h,0ffh	; 7674
	defb 000h,08bh,000h,0ffh,000h,0ffh	; 767a
	defb 000h,056h,000h,0ffh,081h,0ffh	; 7680
	defb 000h,03ch,000h,0ffh,0c3h,0ffh	; 7686
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 768c
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 7692

; ----------------------------------------------------------------------
; DATOS dibujo_47: Red de la derecha, dibujo 5
;   0x7698..0x772a  (146 bytes)
DATA_dibujo_47:
	defb 018h,006h	; 7698
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 769a
	defb 000h,000h,000h,0ffh,007h,0dfh	; 76a0
	defb 000h,0f8h,038h,0fch,000h,007h	; 76a6
	defb 003h,0ffh,0c8h,0f8h,000h,007h	; 76ac
	defb 007h,04fh,084h,0f0h,000h,003h	; 76b2
	defb 00ch,092h,0c4h,0e0h,000h,003h	; 76b8
	defb 00dh,024h,0e2h,0e0h,000h,001h	; 76be
	defb 00eh,049h,0fah,0e0h,000h,001h	; 76c4
	defb 007h,097h,087h,0f0h,000h,000h	; 76ca
	defb 007h,0ffh,080h,0f0h,000h,038h	; 76d0
	defb 004h,0f9h,000h,0f0h,000h,07fh	; 76d6
	defb 009h,026h,000h,0e0h,000h,0ffh	; 76dc
	defb 012h,04ch,000h,0c0h,001h,0ffh	; 76e2
	defb 014h,098h,000h,0c0h,003h,0ffh	; 76e8
	defb 00dh,060h,000h,0e0h,007h,0ffh	; 76ee
	defb 002h,090h,000h,0f0h,007h,0ffh	; 76f4
	defb 000h,080h,000h,0fch,02fh,0ffh	; 76fa
	defb 000h,000h,000h,0ffh,07fh,0ffh	; 7700
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 7706
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 770c
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 7712
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 7718
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 771e
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 7724

; ----------------------------------------------------------------------
; DATOS dibujo_48: El balon
;   0x772a..0x773c  (18 bytes)
DATA_dibujo_48:
	defb 008h,002h	; 772a
	defb 03ch,0c3h	; 772c
	defb 056h,081h	; 772e
	defb 0a9h,000h	; 7730
	defb 0d1h,000h	; 7732
	defb 0a9h,000h	; 7734
	defb 0d1h,000h	; 7736
	defb 06ah,081h	; 7738
	defb 03ch,0c3h	; 773a

; ----------------------------------------------------------------------
; DATOS dibujo_49: La sombra del balon
;   0x773c..0x774e  (18 bytes)
DATA_dibujo_49:
	defb 008h,002h	; 773c
	defb 000h,0ffh	; 773e
	defb 000h,0ffh	; 7740
	defb 000h,0ffh	; 7742
	defb 000h,0ffh	; 7744
	defb 0feh,001h	; 7746
	defb 000h,0ffh	; 7748
	defb 000h,0ffh	; 774a
	defb 000h,0ffh	; 774c

; ----------------------------------------------------------------------
; DATOS medidas_del_aviso: Alto y ancho de los dos que siguen, que se pintan
;   sin mirarlos
;   0x774e..0x7750  (2 bytes)
DATA_medidas_del_aviso:
	defb 008h,002h	; 774e

; ----------------------------------------------------------------------
; DATOS aviso_balon: El balon pequenio que se enciende junto al nombre
;   0x7750..0x7758  (8 bytes)
DATA_aviso_balon:
	defb 03ch,056h,0a9h,0d1h,0a9h,0d1h,06ah,03ch	; 7750  <V....j<

; ----------------------------------------------------------------------
; DATOS aviso_balon_apagado
;   0x7758..0x7760  (8 bytes)
DATA_aviso_balon_apagado:
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 7758  ........

; ----------------------------------------------------------------------
; DATOS tabla_de_dibujos: Donde empieza cada dibujo, desde 0x415A
;   0x7760..0x77f8  (152 bytes)
DATA_tabla_de_dibujos:
	defw 00000h,000c2h,00184h,00246h,00308h,003cah,0048ch,0054eh	; 7760
	defw 00610h,00702h,007f4h,00856h,008b8h,0097ah,00a3ch,00afeh	; 7770
	defw 00bc0h,00c82h,00d44h,00e06h,00ec8h,00fbah,010ach,0110eh	; 7780
	defw 01170h,01232h,012f4h,013b6h,01478h,0153ah,015fch,016beh	; 7790
	defw 01780h,01872h,01964h,019c6h,01a28h,01aeah,01bach,01c6eh	; 77a0
	defw 01d30h,01df2h,01eb4h,01f76h,02038h,0212ah,0221ch,0227eh	; 77b0
	defw 022e0h,023d2h,024c4h,025b6h,026a8h,0279ah,0288ch,0297eh	; 77c0
	defw 02a70h,02b62h,02c54h,02d46h,02e38h,02f2ah,0301ch,030aeh	; 77d0
	defw 03140h,031d2h,03264h,032f6h,03388h,0341ah,034ach,0353eh	; 77e0
	defw 035d0h,035e2h,035f4h,03606h	; 77f0

; ----------------------------------------------------------------------
; DATOS lista_de_marcadores: Columna, fila y dibujo de cada pieza; acaba en
;   0xFF
;   0x77f8..0x784a  (82 bytes)
DATA_lista_de_marcadores:
	defb 000h,010h,000h	; 77f8
	defb 001h,010h,001h	; 77fb
	defb 002h,010h,001h	; 77fe
	defb 003h,010h,001h	; 7801
	defb 004h,010h,001h	; 7804
	defb 005h,010h,001h	; 7807
	defb 006h,010h,001h	; 780a
	defb 007h,010h,001h	; 780d
	defb 008h,010h,001h	; 7810
	defb 009h,010h,001h	; 7813
	defb 00ah,010h,001h	; 7816
	defb 00bh,010h,001h	; 7819
	defb 007h,011h,002h	; 781c
	defb 00ch,010h,003h	; 781f
	defb 014h,010h,001h	; 7822
	defb 015h,010h,001h	; 7825
	defb 016h,010h,001h	; 7828
	defb 017h,010h,001h	; 782b
	defb 018h,010h,001h	; 782e
	defb 019h,010h,001h	; 7831
	defb 01ah,010h,001h	; 7834
	defb 01bh,010h,001h	; 7837
	defb 01ch,010h,001h	; 783a
	defb 01dh,010h,001h	; 783d
	defb 01eh,010h,001h	; 7840
	defb 01ah,011h,002h	; 7843
	defb 01fh,010h,004h	; 7846
	defb 0ffh	; 7849

; ----------------------------------------------------------------------
; DATOS dibujos_de_marcadores: Cinco piezas del marcador: alto, ancho en
;   casillas y los puntos. La lista no pide la primera
;   0x784a..0x7adc  (658 bytes)
DATA_dibujos_de_marcadores:
	defb 030h,001h,00fh,008h,00bh,00ah,00ah,00ah,00ah,00ah,00ah,00bh,00bh,00ah,00ah,00ah	; 784a  0...............
	defb 00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00bh,00bh,00ah	; 785a  ................
	defb 00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,00bh,008h,00fh,000h	; 786a  ................
	defb 000h,000h,030h,001h,0ffh,000h,0ffh,000h,000h,000h,000h,000h,000h,0ffh,0ffh,000h	; 787a  ..0.............
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0ffh	; 788a  ................
	defb 0ffh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0ffh,000h	; 789a  ................
	defb 0ffh,000h,000h,000h,018h,005h,000h,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,0ffh	; 78aa  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,000h,00fh,0ffh,0ffh,0ffh,0f0h,00ch	; 78ba  ................
	defb 000h,000h,000h,030h,00ch,000h,000h,000h,030h,00ch,000h,000h,000h,030h,00ch,000h	; 78ca  ...0....0....0..
	defb 000h,000h,030h,00ch,000h,000h,000h,030h,00ch,000h,000h,000h,030h,00ch,000h,000h	; 78da  ..0....0....0...
	defb 000h,030h,00ch,000h,000h,000h,030h,00ch,000h,000h,000h,030h,00ch,000h,000h,000h	; 78ea  .0....0....0....
	defb 030h,00ch,000h,000h,000h,030h,00ch,000h,000h,000h,030h,00fh,0ffh,0ffh,0ffh,0f0h	; 78fa  0....0....0.....
	defb 000h,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h	; 790a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,030h,008h	; 791a  ..............0.
	defb 0f8h,000h,000h,000h,000h,000h,000h,01fh,014h,000h,000h,000h,000h,000h,000h,028h	; 792a  ...............(
	defb 0d2h,000h,000h,000h,000h,000h,000h,04bh,051h,000h,000h,000h,000h,000h,000h,08ah	; 793a  .......KQ.......
	defb 050h,080h,000h,000h,000h,000h,001h,00ah,050h,040h,000h,000h,000h,000h,002h,00ah	; 794a  P.......P@......
	defb 050h,023h,0ffh,0ffh,0ffh,0ffh,0c4h,00ah,050h,012h,000h,000h,000h,000h,048h,00ah	; 795a  P#......P.....H.
	defb 050h,012h,000h,000h,000h,000h,048h,00ah,0d0h,012h,000h,000h,000h,000h,048h,00bh	; 796a  P.....H.......H.
	defb 0d0h,012h,000h,000h,000h,000h,048h,00bh,050h,012h,000h,000h,000h,000h,048h,00ah	; 797a  ......H.P.....H.
	defb 050h,012h,000h,000h,000h,000h,048h,00ah,050h,012h,000h,000h,000h,000h,048h,00ah	; 798a  P.....H.P.....H.
	defb 050h,012h,000h,000h,000h,000h,048h,00ah,050h,012h,000h,000h,000h,000h,048h,00ah	; 799a  P.....H.P.....H.
	defb 050h,012h,000h,000h,000h,000h,048h,00ah,050h,013h,0ffh,0ffh,0ffh,0ffh,0c8h,00ah	; 79aa  P.....H.P.......
	defb 050h,010h,0ffh,0ffh,0ffh,0ffh,008h,00ah,050h,010h,000h,000h,000h,000h,008h,00ah	; 79ba  P.......P.......
	defb 050h,010h,000h,000h,000h,000h,008h,00ah,050h,010h,0ffh,0ffh,0ffh,0ffh,008h,00ah	; 79ca  P.......P.......
	defb 050h,013h,0ffh,0ffh,0ffh,0ffh,0c8h,00ah,050h,012h,000h,000h,000h,000h,048h,00ah	; 79da  P.......P.....H.
	defb 050h,012h,000h,000h,000h,000h,048h,00ah,050h,013h,0ffh,0ffh,0ffh,0ffh,0c8h,00ah	; 79ea  P.....H.P.......
	defb 050h,010h,0ffh,0ffh,0ffh,0ffh,008h,00ah,0d0h,010h,000h,000h,000h,000h,008h,00bh	; 79fa  P...............
	defb 0d0h,010h,000h,000h,000h,000h,008h,00bh,050h,010h,0ffh,0ffh,0ffh,0ffh,008h,00ah	; 7a0a  ........P.......
	defb 050h,013h,0ffh,0ffh,0ffh,0ffh,0c8h,00ah,050h,012h,000h,000h,000h,000h,048h,00ah	; 7a1a  P.......P.....H.
	defb 050h,012h,000h,000h,000h,000h,048h,00ah,050h,012h,000h,000h,000h,000h,048h,00ah	; 7a2a  P.....H.P.....H.
	defb 050h,012h,000h,000h,000h,000h,048h,00ah,050h,012h,000h,000h,000h,000h,048h,00ah	; 7a3a  P.....H.P.....H.
	defb 050h,012h,000h,000h,000h,000h,048h,00ah,050h,012h,000h,000h,000h,000h,048h,00ah	; 7a4a  P.....H.P.....H.
	defb 050h,022h,000h,000h,000h,000h,044h,00ah,050h,042h,000h,000h,000h,000h,042h,00ah	; 7a5a  P"....D.PB....B.
	defb 050h,082h,000h,000h,000h,000h,041h,00ah,051h,003h,0ffh,0ffh,0ffh,0ffh,0c0h,08ah	; 7a6a  P.....A.Q.......
	defb 0d2h,000h,000h,000h,000h,000h,000h,04bh,014h,000h,000h,000h,000h,000h,000h,028h	; 7a7a  .......K.......(
	defb 0f8h,000h,000h,000h,000h,000h,000h,01fh,000h,000h,000h,000h,000h,000h,000h,000h	; 7a8a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7a9a  ................
	defb 030h,001h,0f0h,010h,0d0h,050h,050h,050h,050h,050h,050h,0d0h,0d0h,050h,050h,050h	; 7aaa  0....PPPPPP..PPP
	defb 050h,050h,050h,050h,050h,050h,050h,050h,050h,050h,050h,050h,050h,0d0h,0d0h,050h	; 7aba  PPPPPPPPPPPPP..P
	defb 050h,050h,050h,050h,050h,050h,050h,050h,050h,050h,050h,050h,0d0h,010h,0f0h,000h	; 7aca  PPPPPPPPPPPP....
	defb 000h,000h	; 7ada

; ----------------------------------------------------------------------
; DATOS tabla_de_marcadores: Donde empieza cada una, desde 0x784A
;   0x7adc..0x7ae8  (12 bytes)
DATA_tabla_de_marcadores:
	defb 000h,000h,032h,000h,064h,000h,0deh,000h,060h,002h,092h,002h	; 7adc  ..2.d...`...

; ----------------------------------------------------------------------
; DATOS ruido_publico: El publico al meter una canasta. Los ruidos: parejas de
;   volumen (bits 4 a 7), ruido (2) y periodo (0 y 1; y el segundo byte);
;   0xFF, fin
;   0x7ae8..0x7b3d  (85 bytes)
DATA_ruido_publico:
	defb 0f6h,0bch	; 7ae8
	defb 0f6h,0bch	; 7aea
	defb 0f6h,0bch	; 7aec
	defb 0f6h,0bch	; 7aee
	defb 0f6h,0bch	; 7af0
	defb 0f6h,0bch	; 7af2
	defb 0f6h,0bch	; 7af4
	defb 0f6h,0bch	; 7af6
	defb 0f6h,0bch	; 7af8
	defb 0f6h,0bch	; 7afa
	defb 0f6h,0bch	; 7afc
	defb 0f6h,0bch	; 7afe
	defb 0e6h,0bch	; 7b00
	defb 0e6h,0bch	; 7b02
	defb 0d6h,0bch	; 7b04
	defb 0d6h,0bch	; 7b06
	defb 0c6h,0bch	; 7b08
	defb 0c6h,0bch	; 7b0a
	defb 0b6h,0bch	; 7b0c
	defb 0b6h,0bch	; 7b0e
	defb 0a6h,0bch	; 7b10
	defb 0a6h,0bch	; 7b12
	defb 096h,0bch	; 7b14
	defb 096h,0bch	; 7b16
	defb 086h,0bch	; 7b18
	defb 086h,0bch	; 7b1a
	defb 076h,0bch	; 7b1c
	defb 076h,0bch	; 7b1e
	defb 066h,0bch	; 7b20
	defb 066h,0bch	; 7b22
	defb 056h,0bch	; 7b24
	defb 056h,0bch	; 7b26
	defb 046h,0bch	; 7b28
	defb 046h,0bch	; 7b2a
	defb 036h,0bch	; 7b2c
	defb 036h,0bch	; 7b2e
	defb 026h,0bch	; 7b30
	defb 026h,0bch	; 7b32
	defb 016h,0bch	; 7b34
	defb 016h,0bch	; 7b36
	defb 006h,0bch	; 7b38
	defb 006h,0bch	; 7b3a
	defb 0ffh	; 7b3c

; ----------------------------------------------------------------------
; DATOS resto_1: El final de otro ruido, sin principio
;   0x7b3d..0x7b51  (20 bytes)
DATA_resto_1:
	defb 0bch,066h,0bch,056h,0bch,046h,0bch,036h,0bch,026h,0bch,016h,0bch,006h,0bch,006h	; 7b3d  .f.V.F.6.&......
	defb 0bch,006h,0bch,0ffh	; 7b4d

; ----------------------------------------------------------------------
; DATOS ruido_red: El balon por la red
;   0x7b51..0x7b76  (37 bytes)
DATA_ruido_red:
	defb 0f4h,0c8h	; 7b51
	defb 0f4h,0dch	; 7b53
	defb 0f4h,0f0h	; 7b55
	defb 0f5h,004h	; 7b57
	defb 0e5h,018h	; 7b59
	defb 0d5h,02ch	; 7b5b
	defb 0c5h,040h	; 7b5d
	defb 0b5h,054h	; 7b5f
	defb 0a5h,068h	; 7b61
	defb 095h,07ch	; 7b63
	defb 085h,090h	; 7b65
	defb 075h,0a4h	; 7b67
	defb 065h,0b8h	; 7b69
	defb 055h,0cch	; 7b6b
	defb 045h,0e0h	; 7b6d
	defb 035h,0f4h	; 7b6f
	defb 026h,008h	; 7b71
	defb 016h,01ch	; 7b73
	defb 0ffh	; 7b75

; ----------------------------------------------------------------------
; DATOS ruido_bote: El balon contra el suelo o contra el aro
;   0x7b76..0x7b7f  (9 bytes)
DATA_ruido_bote:
	defb 0f6h,0bch	; 7b76
	defb 0a6h,0bch	; 7b78
	defb 056h,0eeh	; 7b7a
	defb 056h,0eeh	; 7b7c
	defb 0ffh	; 7b7e

; ----------------------------------------------------------------------
; DATOS ruido_7B7F: Un ruido que no pide nadie
;   0x7b7f..0x7b94  (21 bytes)
DATA_ruido_7B7F:
	defb 0f3h,0e8h	; 7b7f
	defb 0f3h,0e8h	; 7b81
	defb 0f3h,0e8h	; 7b83
	defb 0f3h,0e8h	; 7b85
	defb 0f3h,0e8h	; 7b87
	defb 0f3h,0e8h	; 7b89
	defb 0f3h,0e8h	; 7b8b
	defb 0f3h,0e8h	; 7b8d
	defb 0f3h,0e8h	; 7b8f
	defb 0f3h,0e8h	; 7b91
	defb 0ffh	; 7b93

; ----------------------------------------------------------------------
; DATOS ruido_falta: El aviso de las faltas
;   0x7b94..0x7b9d  (9 bytes)
DATA_ruido_falta:
	defb 0f1h,0deh	; 7b94
	defb 0f1h,0deh	; 7b96
	defb 0f3h,0bch	; 7b98
	defb 0f3h,0bch	; 7b9a
	defb 0ffh	; 7b9c

; ----------------------------------------------------------------------
; DATOS melodias: Los compases: notas de tres bytes, duracion y periodo; el
;   0xFF acaba el compas
;   0x7b9d..0x7eaf  (786 bytes)
DATA_melodias:
	defb 006h,000h,000h,006h,038h,002h,006h,0fah,001h,006h,0c3h,001h,00ch,0aah,001h,00ch	; 7b9d  ....8...........
	defb 000h,000h,00ch,0deh,001h,00ch,000h,000h,00ch,018h,002h,006h,000h,000h,006h,038h	; 7bad  ...............8
	defb 002h,006h,000h,000h,0ffh,01ch,001h,006h,000h,000h,006h,038h,002h,006h,0fah,001h	; 7bbd  ...........8....
	defb 006h,0c3h,001h,00ch,0aah,001h,00ch,053h,003h,00ch,066h,001h,00ch,053h,003h,00ch	; 7bcd  .......S..f..S..
	defb 07bh,001h,006h,053h,003h,006h,01ch,001h,006h,000h,000h,0ffh,000h,000h,00ch,000h	; 7bdd  {..S............
	defb 000h,00ch,000h,000h,006h,000h,000h,00ch,000h,000h,0ffh,000h,000h,00ch,0aah,001h	; 7bed  ................
	defb 00ch,000h,000h,00ch,0deh,001h,00ch,000h,000h,00ch,00ch,001h,00ch,000h,000h,00ch	; 7bfd  ................
	defb 01ch,001h,00ch,000h,000h,006h,000h,000h,0ffh,000h,000h,006h,000h,000h,006h,08eh	; 7c0d  ................
	defb 000h,006h,000h,000h,0ffh,08eh,000h,006h,07fh,000h,006h,06ah,000h,006h,07fh,000h	; 7c1d  ...........j....
	defb 006h,06ah,000h,00ch,06ah,000h,00ch,000h,000h,006h,000h,000h,0ffh,000h,000h,006h	; 7c2d  .j..j...........
	defb 000h,000h,00ch,054h,000h,006h,05fh,000h,00ch,06ah,000h,006h,08eh,000h,006h,08eh	; 7c3d  ...T.._..j......
	defb 000h,006h,000h,000h,0ffh,000h,000h,006h,07fh,000h,006h,06ah,000h,006h,07fh,000h	; 7c4d  ...........j....
	defb 00ch,06ah,000h,00ch,05fh,000h,006h,054h,000h,00ch,000h,000h,0ffh,050h,000h,00ch	; 7c5d  .j.._..T.....P..
	defb 052h,001h,00ch,000h,000h,00ch,052h,001h,00ch,000h,000h,0ffh,000h,000h,006h,000h	; 7c6d  R.....R.........
	defb 000h,00ch,054h,000h,006h,05fh,000h,00ch,064h,000h,006h,000h,000h,006h,064h,000h	; 7c7d  ..T.._..d.....d.
	defb 006h,000h,000h,0ffh,06ah,000h,006h,05fh,000h,006h,05fh,000h,006h,000h,000h,006h	; 7c8d  ....j.._.._.....
	defb 05fh,000h,00ch,054h,000h,00ch,054h,000h,00ch,000h,000h,0ffh,05fh,000h,018h,06ah	; 7c9d  _..T..T....._..j
	defb 000h,00ch,000h,000h,00ch,000h,000h,0ffh,000h,000h,006h,000h,000h,006h,000h,000h	; 7cad  ................
	defb 006h,000h,000h,006h,000h,000h,00ch,000h,000h,00ch,000h,000h,00ch,066h,001h,00ch	; 7cbd  .............f..
	defb 000h,000h,00ch,03fh,001h,006h,000h,000h,006h,01ch,001h,006h,000h,000h,0ffh,000h	; 7ccd  ...?............
	defb 000h,00ch,047h,000h,00ch,047h,000h,00ch,047h,000h,00ch,047h,000h,00ch,000h,000h	; 7cdd  ..G..G..G..G....
	defb 006h,050h,000h,006h,059h,000h,006h,050h,000h,006h,047h,000h,00ch,000h,000h,00ch	; 7ced  .P..Y..P..G.....
	defb 000h,000h,0ffh,000h,000h,00ch,000h,000h,00ch,000h,000h,00ch,000h,000h,00ch,000h	; 7cfd  ................
	defb 000h,0ffh,000h,000h,00ch,000h,000h,00ch,000h,000h,00ch,066h,001h,00ch,000h,000h	; 7d0d  ...........f....
	defb 00ch,03fh,001h,00ch,000h,000h,00ch,08eh,000h,00ch,000h,000h,006h,000h,000h,0ffh	; 7d1d  .?..............
	defb 000h,000h,006h,000h,000h,006h,000h,000h,006h,000h,000h,0ffh,000h,000h,006h,07eh	; 7d2d  ...............~
	defb 002h,006h,000h,000h,006h,0aah,001h,006h,000h,000h,006h,07eh,002h,006h,000h,000h	; 7d3d  ...........~....
	defb 006h,0aah,001h,006h,000h,000h,006h,000h,000h,0ffh,000h,000h,006h,0aah,001h,006h	; 7d4d  ................
	defb 000h,000h,006h,01ch,001h,006h,000h,000h,006h,0aah,001h,006h,000h,000h,006h,01ch	; 7d5d  ................
	defb 001h,006h,000h,000h,006h,000h,000h,0ffh,000h,000h,018h,000h,000h,00ch,000h,000h	; 7d6d  ................
	defb 00ch,053h,003h,00ch,000h,000h,0ffh,000h,000h,006h,0aah,001h,006h,000h,000h,006h	; 7d7d  .S..............
	defb 01ch,001h,006h,000h,000h,006h,0fdh,000h,006h,000h,000h,006h,052h,001h,00ch,000h	; 7d8d  ............R...
	defb 000h,006h,000h,000h,0ffh,000h,000h,006h,0f6h,002h,006h,000h,000h,006h,0fah,001h	; 7d9d  ................
	defb 006h,000h,000h,006h,01ch,001h,006h,000h,000h,006h,0c3h,001h,00ch,000h,000h,006h	; 7dad  ................
	defb 000h,000h,0ffh,000h,000h,006h,000h,000h,006h,000h,000h,006h,000h,000h,006h,000h	; 7dbd  ................
	defb 000h,00ch,000h,000h,00ch,000h,000h,00ch,000h,000h,00ch,000h,000h,00ch,000h,000h	; 7dcd  ................
	defb 006h,000h,000h,006h,000h,000h,006h,000h,000h,0ffh,000h,000h,00ch,059h,000h,00ch	; 7ddd  .............Y..
	defb 059h,000h,00ch,059h,000h,00ch,059h,000h,00ch,000h,000h,006h,05fh,000h,006h,06ah	; 7ded  Y..Y..Y....._..j
	defb 000h,006h,05fh,000h,006h,059h,000h,00ch,000h,000h,00ch,000h,000h,0ffh,000h,000h	; 7dfd  .._..Y..........
	defb 00ch,000h,000h,00ch,000h,000h,00ch,000h,000h,00ch,000h,000h,0ffh,000h,000h,00ch	; 7e0d  ................
	defb 000h,000h,00ch,000h,000h,00ch,000h,000h,00ch,000h,000h,00ch,000h,000h,00ch,000h	; 7e1d  ................
	defb 000h,00ch,000h,000h,00ch,000h,000h,006h,000h,000h,0ffh,000h,000h,006h,000h,000h	; 7e2d  ................
	defb 006h,000h,000h,006h,000h,000h,0ffh,000h,000h,006h,000h,000h,006h,000h,000h,006h	; 7e3d  ................
	defb 0fdh,000h,006h,000h,000h,006h,000h,000h,006h,000h,000h,006h,0fdh,000h,006h,000h	; 7e4d  ................
	defb 000h,006h,000h,000h,0ffh,0fdh,000h,006h,000h,000h,006h,000h,000h,006h,052h,001h	; 7e5d  ..............R.
	defb 006h,000h,000h,006h,000h,000h,006h,000h,000h,006h,052h,001h,006h,000h,000h,006h	; 7e6d  ..........R.....
	defb 000h,000h,0ffh,000h,000h,006h,000h,000h,006h,000h,000h,006h,000h,000h,006h,000h	; 7e7d  ................
	defb 000h,006h,000h,000h,006h,000h,000h,006h,000h,000h,00ch,000h,000h,006h,000h,000h	; 7e8d  ................
	defb 0ffh,000h,000h,018h,000h,000h,00ch,000h,000h,00ch,01ch,001h,00ch,000h,000h,0ffh	; 7e9d  ................
	defb 000h,000h	; 7ead

; ----------------------------------------------------------------------
; DATOS musica_menu: Nueve compases: tres canales y la tabla de volumenes
;   0x7eaf..0x7ef9  (74 bytes)
DATA_musica_menu:
	defw 07b9dh,07cb7h,07dc2h,07f53h	; 7eaf  -> DATA_melodias 0x7cb7 0x7dc2 DATA_volumenes_buenos
	defw 07bc4h,07cb7h,07dc2h,07f53h	; 7eb7  -> 0x7bc4 0x7cb7 0x7dc2 DATA_volumenes_buenos
	defw 07bc4h,07cb7h,07dc2h,07f53h	; 7ebf  -> 0x7bc4 0x7cb7 0x7dc2 DATA_volumenes_buenos
	defw 07b9dh,07cb7h,07dc2h,07f53h	; 7ec7  -> DATA_melodias 0x7cb7 0x7dc2 DATA_volumenes_buenos
	defw 07bebh,07d02h,07e0dh,07f53h	; 7ecf  -> 0x7beb 0x7d02 0x7e0d DATA_volumenes_buenos
	defw 07bf7h,07cdeh,07de9h,07f53h	; 7ed7  -> 0x7bf7 0x7cde 0x7de9 DATA_volumenes_buenos
	defw 07bf7h,07cdeh,07de9h,07f53h	; 7edf  -> 0x7bf7 0x7cde 0x7de9 DATA_volumenes_buenos
	defw 07bf7h,07cdeh,07de9h,07f53h	; 7ee7  -> 0x7bf7 0x7cde 0x7de9 DATA_volumenes_buenos
	defw 07bf7h,07cb7h,07dc2h,07f53h	; 7eef  -> 0x7bf7 0x7cb7 0x7dc2 DATA_volumenes_buenos
	defw 0ffffh	; 7ef7

; ----------------------------------------------------------------------
; DATOS musica_estadisticas: Diez compases; al acabar sigue con el compas
;   callado de detras, que no termina nunca: suena una vez
;   0x7ef9..0x7f49  (80 bytes)
DATA_musica_estadisticas:
	defw 07c18h,07d2fh,07e3ah,07f53h	; 7ef9  -> 0x7c18 0x7d2f 0x7e3a DATA_volumenes_buenos
	defw 07c24h,07d3bh,07e46h,07f53h	; 7f01  -> 0x7c24 0x7d3b 0x7e46 DATA_volumenes_buenos
	defw 07c3ch,07d59h,07e64h,07f53h	; 7f09  -> 0x7c3c 0x7d59 0x7e64 DATA_volumenes_buenos
	defw 07c54h,07d3bh,07e46h,07f53h	; 7f11  -> 0x7c54 0x7d3b 0x7e46 DATA_volumenes_buenos
	defw 07c6ch,07d77h,07e82h,07f53h	; 7f19  -> 0x7c6c 0x7d77 0x7e82 DATA_volumenes_buenos
	defw 07c18h,07d2fh,07e3ah,07f53h	; 7f21  -> 0x7c18 0x7d2f 0x7e3a DATA_volumenes_buenos
	defw 07c24h,07d3bh,07e46h,07f53h	; 7f29  -> 0x7c24 0x7d3b 0x7e46 DATA_volumenes_buenos
	defw 07c7bh,07d86h,07e82h,07f53h	; 7f31  -> 0x7c7b 0x7d86 0x7e82 DATA_volumenes_buenos
	defw 07c93h,07da4h,07e82h,07f53h	; 7f39  -> 0x7c93 0x7da4 0x7e82 DATA_volumenes_buenos
	defw 07cabh,07d77h,07e82h,07f53h	; 7f41  -> 0x7cab 0x7d77 0x7e82 DATA_volumenes_buenos

; ----------------------------------------------------------------------
; DATOS musica_silencio: Un compas sin melodias. Como ningun canal lee un
;   final, dura para siempre: es el silencio del partido
;   0x7f49..0x7f53  (10 bytes)
DATA_musica_silencio:
	defw 00000h,00000h,00000h,00000h	; 7f49
	defw 0ffffh	; 7f51

; ----------------------------------------------------------------------
; DATOS volumenes_buenos: Tres tablas de diez volumenes
;   0x7f53..0x7f71  (30 bytes)
DATA_volumenes_buenos:
	defb 00fh,00eh,00dh,00ch,00bh,00ah,009h,008h,007h,006h	; 7f53  ..........
	defb 00fh,00eh,00dh,00ch,00bh,00ah,009h,008h,007h,006h	; 7f5d  ..........
	defb 00fh,00eh,00dh,00ch,00bh,00ah,009h,008h,007h,006h	; 7f67  ..........

; ----------------------------------------------------------------------
; DATOS musica_sin_segunda_voz: La musica del menu sin el segundo canal: no la
;   pide nadie
;   0x7f71..0x7fba  (73 bytes)
DATA_musica_sin_segunda_voz:
	defw 07b9dh,00000h,07dc2h,07f53h	; 7f71  -> DATA_melodias 0x0000 0x7dc2 DATA_volumenes_buenos
	defw 07bc4h,00000h,07dc2h,07f53h	; 7f79  -> 0x7bc4 0x0000 0x7dc2 DATA_volumenes_buenos
	defw 07bc4h,00000h,07dc2h,07f53h	; 7f81  -> 0x7bc4 0x0000 0x7dc2 DATA_volumenes_buenos
	defw 07b9dh,00000h,07dc2h,07f53h	; 7f89  -> DATA_melodias 0x0000 0x7dc2 DATA_volumenes_buenos
	defw 07bebh,00000h,07e0dh,07f53h	; 7f91  -> 0x7beb 0x0000 0x7e0d DATA_volumenes_buenos
	defw 07bf7h,00000h,07de9h,07f53h	; 7f99  -> 0x7bf7 0x0000 0x7de9 DATA_volumenes_buenos
	defw 07bf7h,00000h,07de9h,07f53h	; 7fa1  -> 0x7bf7 0x0000 0x7de9 DATA_volumenes_buenos
	defw 07bf7h,00000h,07de9h,07f53h	; 7fa9  -> 0x7bf7 0x0000 0x7de9 DATA_volumenes_buenos
	defw 07bf7h,00000h,07dc2h,07f53h	; 7fb1  -> 0x7bf7 0x0000 0x7dc2 DATA_volumenes_buenos
	defb 0ffh	; 7fb9
