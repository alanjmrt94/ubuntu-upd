PACKAGE_NAME = ubuntu-upd
VERSION := $(shell cat VERSION 2>/dev/null || echo 0.1.0)
DEB_VERSION = 2
FULL_VERSION = $(VERSION)-$(DEB_VERSION)

# PPA / firma. Opcional: export SHARED_KEYS=/path/to/local-keys-dir
SHARED_KEYS ?=
DEBSIGN_KEYID ?= 5077A813F9AE818752168EA173140C59FF3EBE5D
LAUNCHPAD_PPA ?= ppa:alanjmrt94/ubuntu-tools

DIST_DIR = dist
DEBIAN_DIR = debian
PREFIX ?= /usr
DESTDIR ?=
ALIASES = upd update
PARENT_DIR = ..

# Series publicables en Launchpad PPA (plucky/questing obsolete para upload).
PPA_SERIES ?= focal jammy noble resolute stonking

.PHONY: help check install uninstall install-system install-aliases uninstall-aliases \
	clean clean-build deb deb-src sign upload ppa-release ppa-series ppa-series-upload \
	load-ppa-env gather-dist

help:
	@echo "Targets: check install uninstall deb deb-src sign ppa-series ppa-series-upload"

check:
	bash -n ./ubuntu-upd
	bash -n ./scripts/install-aliases.sh
	./ubuntu-upd --help >/dev/null
	./ubuntu-upd status >/dev/null
	UI_LANG=en LANG=en_US.UTF-8 LC_ALL=en_US.UTF-8 ./ubuntu-upd --help | grep -q 'Usage:'
	UI_LANG=es ./ubuntu-upd --help | grep -q 'Uso:'
	UI_LANG=es ./ubuntu-upd status | grep -q 'ignorado (no detectado)'
	UI_LANG=en ./ubuntu-upd status | grep -q 'ignored (not detected)'
	UI_LANG=es ./ubuntu-upd status | grep -q 'Configuración actual'
	UI_LANG=en ./ubuntu-upd status | grep -q 'Current configuration'
	UI_LANG=es ./ubuntu-upd status | grep -q 'Versión'
	./ubuntu-upd status | grep -q "$(VERSION)"
	./ubuntu-upd config >/dev/null
	./ubuntu-upd --dry-run --yes >/dev/null
	UI_LANG=es ./ubuntu-upd --dry-run --yes | grep -q 'Omitidos:'
	UI_LANG=en ./ubuntu-upd --dry-run --yes | grep -q 'Skipped:'
	man --warnings -E UTF-8 -l man/ubuntu-upd.1 >/dev/null
	man --warnings -E UTF-8 -l man/es/man1/ubuntu-upd.1 >/dev/null
	@echo "check OK"

install-system:
	install -d $(DESTDIR)$(PREFIX)/bin
	install -d $(DESTDIR)$(PREFIX)/share/man/man1
	install -d $(DESTDIR)$(PREFIX)/share/man/es/man1
	install -d $(DESTDIR)$(PREFIX)/share/doc/$(PACKAGE_NAME)
	install -d $(DESTDIR)/etc/$(PACKAGE_NAME)
	install -m 755 ubuntu-upd $(DESTDIR)$(PREFIX)/bin/ubuntu-upd
	sed "s/@VERSION@/$(VERSION)/g" man/ubuntu-upd.1 \
		> $(DESTDIR)$(PREFIX)/share/man/man1/ubuntu-upd.1
	sed "s/@VERSION@/$(VERSION)/g" man/es/man1/ubuntu-upd.1 \
		> $(DESTDIR)$(PREFIX)/share/man/es/man1/ubuntu-upd.1
	chmod 644 $(DESTDIR)$(PREFIX)/share/man/man1/ubuntu-upd.1 \
		$(DESTDIR)$(PREFIX)/share/man/es/man1/ubuntu-upd.1
	install -m 644 README.md README-es.md LICENSE CHANGELOG.md CHANGELOG-es.md VERSION \
		$(DESTDIR)$(PREFIX)/share/doc/$(PACKAGE_NAME)/
	install -m 644 config/aliases $(DESTDIR)/etc/$(PACKAGE_NAME)/aliases
	install -m 644 config/defaults $(DESTDIR)/etc/$(PACKAGE_NAME)/config

install-aliases:
	PREFIX_BIN="$(DESTDIR)$(PREFIX)"; \
	bash scripts/install-aliases.sh install \
		--prefix "$$PREFIX_BIN" \
		--package "$(PACKAGE_NAME)" \
		--canonical "$(DESTDIR)$(PREFIX)/bin/ubuntu-upd" \
		--aliases "$(ALIASES)"

uninstall-aliases:
	PREFIX_BIN="$(DESTDIR)$(PREFIX)"; \
	bash scripts/install-aliases.sh remove \
		--prefix "$$PREFIX_BIN" \
		--package "$(PACKAGE_NAME)" \
		--canonical "$(DESTDIR)$(PREFIX)/bin/ubuntu-upd" \
		--aliases "$(ALIASES)"

install: install-system install-aliases

uninstall: uninstall-aliases
	rm -f $(DESTDIR)$(PREFIX)/bin/ubuntu-upd
	rm -f $(DESTDIR)$(PREFIX)/share/man/man1/ubuntu-upd.1
	rm -f $(DESTDIR)$(PREFIX)/share/man/es/man1/ubuntu-upd.1
	rm -rf $(DESTDIR)$(PREFIX)/share/doc/$(PACKAGE_NAME)
	rm -rf $(DESTDIR)/etc/$(PACKAGE_NAME)

gather-dist:
	@mkdir -p $(DIST_DIR)
	@moved=0; \
	for f in $(PARENT_DIR)/$(PACKAGE_NAME)_$(VERSION)* \
		$(PARENT_DIR)/$(PACKAGE_NAME)-dbgsym_$(VERSION)*; do \
		[ -e "$$f" ] || continue; \
		mv -f "$$f" $(DIST_DIR)/; \
		moved=1; \
	done; \
	if [ "$$moved" -eq 0 ]; then \
		echo "No se encontraron artefactos en $(PARENT_DIR)/$(PACKAGE_NAME)_$(VERSION)*"; \
		exit 1; \
	fi; \
	echo "Artefactos en $(DIST_DIR)/:"; \
	ls -1 $(DIST_DIR)/$(PACKAGE_NAME)_$(VERSION)* 2>/dev/null || true

clean-build:
	rm -rf build
	rm -f *.deb
	rm -f $(PACKAGE_NAME)_*.deb
	rm -f $(PACKAGE_NAME)_*.tar.gz
	rm -f $(PACKAGE_NAME)_*.tar.xz
	rm -f $(PACKAGE_NAME)_*.dsc
	rm -f $(PACKAGE_NAME)_*.changes
	rm -f $(PACKAGE_NAME)_*.build
	rm -f $(PACKAGE_NAME)_*.buildinfo
	rm -f $(PACKAGE_NAME)_*.upload
	rm -f $(PACKAGE_NAME)_*.ddeb
	rm -f $(PARENT_DIR)/$(PACKAGE_NAME)_$(VERSION)*.tar.*
	rm -f $(PARENT_DIR)/$(PACKAGE_NAME)_$(VERSION)*.dsc
	rm -f $(PARENT_DIR)/$(PACKAGE_NAME)_$(VERSION)*.changes
	rm -f $(PARENT_DIR)/$(PACKAGE_NAME)_$(VERSION)*.buildinfo
	rm -f $(PARENT_DIR)/$(PACKAGE_NAME)_$(VERSION)*.upload
	rm -f $(PARENT_DIR)/$(PACKAGE_NAME)_$(VERSION)*.deb
	rm -f $(PARENT_DIR)/$(PACKAGE_NAME)_$(VERSION)*.ddeb
	rm -rf $(DEBIAN_DIR)/$(PACKAGE_NAME) $(DEBIAN_DIR)/.debhelper
	rm -f $(DEBIAN_DIR)/files $(DEBIAN_DIR)/debhelper-build-stamp
	rm -f $(DEBIAN_DIR)/$(PACKAGE_NAME).substvars

clean: clean-build
	rm -rf $(DIST_DIR)

load-ppa-env:
	@if [ -n "$(SHARED_KEYS)" ] && [ -f "$(SHARED_KEYS)/launchpad/ubuntu-tools.env" ]; then \
		echo "Usando $(SHARED_KEYS)/launchpad/ubuntu-tools.env"; \
	else \
		echo "Aviso: SHARED_KEYS no apunta a ubuntu-tools.env; usando defaults del Makefile"; \
	fi

deb: clean-build load-ppa-env
	@echo "Construyendo paquete binario $(FULL_VERSION)..."
	dpkg-buildpackage -b -us -uc
	@$(MAKE) gather-dist

deb-src: clean-build load-ppa-env
	@echo "Preparando paquete fuente para $(LAUNCHPAD_PPA)..."
	dpkg-buildpackage -S -us -uc
	@$(MAKE) gather-dist

sign: load-ppa-env
	@key="$(DEBSIGN_KEYID)"; \
	if [ -n "$(SHARED_KEYS)" ] && [ -f "$(SHARED_KEYS)/launchpad/ubuntu-tools.env" ]; then \
		set -a; . "$(SHARED_KEYS)/launchpad/ubuntu-tools.env"; set +a; \
		key="$$DEBSIGN_KEYID"; \
	fi; \
	changes="$(DIST_DIR)/$(PACKAGE_NAME)_$(FULL_VERSION)_source.changes"; \
	if [ ! -f "$$changes" ]; then \
		changes="$(DIST_DIR)/$(PACKAGE_NAME)_$(FULL_VERSION)_amd64.changes"; \
	fi; \
	if [ ! -f "$$changes" ]; then \
		echo "No existe .changes en $(DIST_DIR)/ — ejecutá 'make deb-src' o 'make deb' primero."; \
		exit 1; \
	fi; \
	echo "Firmando $$changes con $$key ..."; \
	debsign -k "$$key" "$$changes"

# Subir al PPA — SOLO con pedido explícito del mantenedor
upload: load-ppa-env
	@ppa="$(LAUNCHPAD_PPA)"; \
	if [ -n "$(SHARED_KEYS)" ] && [ -f "$(SHARED_KEYS)/launchpad/ubuntu-tools.env" ]; then \
		set -a; . "$(SHARED_KEYS)/launchpad/ubuntu-tools.env"; set +a; \
		ppa="$$LAUNCHPAD_PPA"; \
	fi; \
	changes="$(DIST_DIR)/$(PACKAGE_NAME)_$(FULL_VERSION)_source.changes"; \
	if [ ! -f "$$changes" ]; then \
		echo "No existe $$changes — ejecutá 'make deb-src' y 'make sign' primero."; \
		exit 1; \
	fi; \
	echo "Subiendo a $$ppa ..."; \
	dput "$$ppa" "$$changes"

ppa-release: deb-src sign upload

# Requiere scripts/ppa-release-series.sh (firma multi-serie; upload solo con UPLOAD=1).
ppa-series:
	@test -f scripts/ppa-release-series.sh || { \
		echo "Falta scripts/ppa-release-series.sh"; \
		exit 1; \
	}
	@chmod +x scripts/ppa-release-series.sh
	@SERIES="$(PPA_SERIES)" VERSION="$(VERSION)" DEB_VERSION="$(DEB_VERSION)" \
		SHARED_KEYS="$(SHARED_KEYS)" ./scripts/ppa-release-series.sh

# SOLO con pedido explícito del mantenedor
ppa-series-upload:
	@test -f scripts/ppa-release-series.sh || { \
		echo "Falta scripts/ppa-release-series.sh"; \
		exit 1; \
	}
	@chmod +x scripts/ppa-release-series.sh
	@SERIES="$(PPA_SERIES)" VERSION="$(VERSION)" DEB_VERSION="$(DEB_VERSION)" \
		SHARED_KEYS="$(SHARED_KEYS)" UPLOAD=1 ./scripts/ppa-release-series.sh
