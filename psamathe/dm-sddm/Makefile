#!/usr/bin/make -f

include ../theme-control.make

CODENAME = $(lastword $(subst -, ,$(THEME)))
DAWN = ../wallpaper/$(THEME)-16x9.svg
DUSK = ../wallpaper/$(THEME)-16x9-dark.svg
VERSION = $(shell dpkg-parsechangelog --file ../../debian/changelog --show-field Version || echo 0.1)

all: dawn dusk

# sddm THEME,SCENE,CODENAME
define sddm
	mkdir -p $(1)
	$(INKSCAPE) --export-width=2560 --export-height=1440 --export-filename=$(1)/background.png $(2)
	$(INKSCAPE) --export-width=960 --export-height=540 --export-filename=$(1)/preview.png $(2)
	$(INKSCAPE) --export-width=72 --export-height=72 --export-filename=$(1)/angle-down.png angle-down.svg
	cp Main.qml theme.conf $(1)
	sed \
		-e s/\@CODENAME_SAFE\@/$(3)/ \
		-e s/\@VERSION\@/$(VERSION)/ \
			metadata.desktop.in >$(1)/metadata.desktop
	sed -e s/\@CODENAME_SAFE\@/$(CODENAME)/ README.in >$(1)/README
endef

dawn:
	$(call sddm,$(THEME),$(DAWN),$(CODENAME))

dusk:
	$(call sddm,$(DUSK_THEME),$(DUSK),$(CODENAME)-dusk)

clean:
	$(RM) -r $(THEME)/ $(DUSK_THEME)/

.PHONY: all dawn dusk clean
