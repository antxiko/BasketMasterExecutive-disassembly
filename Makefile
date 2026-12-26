# Fernando Martin Basket Master - Executive Version (Dinamic, MSX) - desensamblado
#
# Una cinta con un cargador BASIC y tres ficheros BIN, repartidos en cinco listados: tools/modulos.py dice cual es cada uno, de que
# fichero sale y en que direccion se usa.
#
# El orden: sacar los ficheros de la cinta -> trazar y generar los listados -> reensamblarlos, volver a montar la cinta y
# comprobar que sale byte a byte -> las comprobaciones que el reensamblado NO cubre.
# La cinta no se distribuye: hace falta en la raiz basketexec.tsx, y `make comprueba` verifica su sha256.

TSX    = basketexec.tsx
SHA    = 78e2731a650eb4ca394d4a46ddb1c5a89d5cc35a535e9ba44d4137c9ab3739ab
SRC    = src
WORK   = work
W      = $(WORK)
PY    ?= python3
PYIMG ?= /c/Users/Antxiko/AppData/Local/Programs/Python/Python313/python.exe
MSX_BIOS ?= C:/Users/Antxiko/Documents/openMSX/share/systemroms/vg8020_basic-bios1.rom
export MSX_BIOS W

MODS         = pantalla dibujos titulo mueve juego
ORG_pantalla = 0xB3B0
ORG_dibujos  = 0x415A
ORG_titulo   = 0xE740
ORG_mueve    = 0xCED4
ORG_juego    = 0x84D0
TIT          = BASKET MASTER EXECUTIVE VERSION - MSX
TIT_pantalla = $(TIT) - la presentacion y la biblioteca de rutinas (primer BIN)
TIT_dibujos  = $(TIT) - dibujos, efectos y musicas (segundo BIN, 0x8534-0xC393 en la cinta)
TIT_titulo   = $(TIT) - los dibujos del menu (segundo BIN, 0xC394-0xCED3 en la cinta)
TIT_mueve    = $(TIT) - la rutina que reparte el segundo BIN y maneja la memoria
TIT_juego    = $(TIT) - el juego (tercer BIN)

all: listado verify sanity

$(TSX):
	@echo "=================================================================="
	@echo " Falta $@, y este repositorio NO lo distribuye."
	@echo " Es la cinta de Fernando Martin Basket Master - Executive Version"
	@echo " (Dinamic, 1987) para MSX, en formato TSX."
	@echo "     sha256: $(SHA)"
	@echo "=================================================================="
	@false

comprueba: $(TSX)
	@echo "$(SHA)  $(TSX)" | shasum -a 256 -c -

cinta: $(W)/.extraido
$(W)/.extraido: $(TSX) tools/tsx_parse.py tools/prepara.py tools/modulos.py
	@echo "$(SHA)  $(TSX)" | shasum -a 256 -c -
	@mkdir -p $(W)/cinta
	$(PY) tools/tsx_parse.py $(TSX) $(W)/cinta --manifest >/dev/null
	$(PY) tools/prepara.py
	@touch $@

# El trazado sigue el flujo desde los puntos de entrada. Los que no se pueden deducir estaticamente (el gancho de la interrupcion, lo
# que llama el cargador) estan en el .entries, cada uno con su porque.
$(W)/%.trace.json: $(SRC)/%.entries $(SRC)/%.nocode tools/z80trace.py $(W)/.extraido
	$(PY) tools/z80trace.py $(W)/$*.raw $(ORG_$*) $(SRC)/$*.entries $(W)/$* $(SRC)/$*.nocode

trace: $(MODS:%=$(W)/%.trace.json)

$(SRC)/%.asm: $(W)/%.trace.json $(MODS:%=$(SRC)/%.notes) tools/mkasm.py
	$(PY) tools/mkasm.py $(W)/$*.raw $(ORG_$*) $(W)/$*.trace.json $(SRC)/$*.notes $(WORK)/msx.sym $@ "$(TIT_$*)"

listado: $(MODS:%=$(SRC)/%.asm)

# La prueba que decide si el desensamblado es fiable: cada listado da su fichero, y con ellos se monta la cinta entera.
verify: comprueba listado
	@mkdir -p $(W)/monta
	@for m in $(MODS); do o=`sed -n "s/^ORG_$$m *= *//p" Makefile`; \
	  sh tools/verify_build.sh $(SRC)/$$m.asm $(W)/$$m.raw $$o sin $(W)/monta || exit 1; done
	@echo "== la cinta, montada con lo reensamblado =="
	@$(PY) tools/monta_cinta.py

# Lo que el reensamblado NO puede cazar: que unos datos se esten leyendo como codigo. El binario sale identico igual.
sanity: trace listado
	@echo "== ningun byte declarado como datos puede salir como codigo =="
	@for m in $(MODS); do $(PY) tools/check_trace.py $(W)/$$m.trace.json $(SRC)/$$m.nocode || exit 1; done
	@$(PY) tools/check_datos_como_codigo.py $(W) $(SRC)
	@echo "== ningun punto de entrada puede caer dentro de una zona de datos =="
	@for m in $(MODS); do $(PY) tools/check_entradas.py $(SRC)/$$m.entries $(SRC)/$$m.notes $(SRC)/$$m.nocode || exit 1; \
	  $(PY) tools/check_notas.py $(SRC)/$$m.notes $(SRC)/$$m.asm || exit 1; done
	@echo "== ni un byte de la cinta sin asignar =="
	@$(PY) tools/presupuesto.py $(W) $(SRC)

densidad:
	@for m in pantalla mueve juego; do echo "== $$m"; $(PY) tools/densidad.py $(SRC)/$$m.asm; done

test: test_listado test_juego

test_listado:
	$(PY) -m unittest tests.test_listado -v

test_juego:
	$(PYIMG) -m unittest tests.test_juego -v

# ---------------------------------------------------------------------------
# Lo que sale de la cinta y de ejecutarla: gcc, PIL y lameenc (el python de Programs) y la ROM de un MSX1 europeo (MSX_BIOS).
# ---------------------------------------------------------------------------
SALIDA ?= $(W)/web

imagenes: $(W)/.extraido
	$(PYIMG) tools/imagenes.py $(SALIDA)/imagenes $(SALIDA)/gif

gif: $(W)/.extraido
	$(PYIMG) tools/escenas.py $(SALIDA)/gif

sonidos: $(W)/.extraido
	$(PYIMG) tools/sonidos.py $(SALIDA)/audio

lecturas: listado
	$(PYIMG) tools/lecturas.py

.PHONY: imagenes gif sonidos lecturas
.PHONY: all comprueba cinta trace listado verify sanity densidad test test_listado test_juego
.PRECIOUS: $(W)/%.trace.json

JEKYLL ?= C:/msys64/mingw64/bin/ruby C:/msys64/mingw64/bin/jekyll
web:
	python3 tools/jekyll.py docs
	python3 tools/make_web.py docs/imagenes docs/index.html en
	python3 tools/make_web.py docs/imagenes docs/es/index.html es
	rm -rf $(WORK)/_site
	$(JEKYLL) build -s docs -d $(WORK)/_site
	python3 tools/check_enlaces.py $(WORK)/_site

.PHONY: web
