#!/usr/bin/make -f

include ../theme-control.make

PLY = ../plymouth

all: dawn dusk

# splash THEME,PLYMOUTH-SVGS,NAME,WATERMARK-SVG: Plymouth's sky, with the sun up
define splash
	mkdir -p $(1)/contents/splash/images $(1)/contents/previews build
	$(INKSCAPE) --export-dpi=192 --export-filename=$(1)/contents/splash/images/fred.png $(2)/header.svg
	$(INKSCAPE) --export-dpi=192 --export-filename=$(1)/contents/splash/images/aptosid.png $(2)/corner.svg
	$(INKSCAPE) --export-filename=$(1)/contents/splash/images/background.png $(2)/background.svg
	$(INKSCAPE) --export-filename=$(1)/contents/splash/images/watermark.png $(4)
	sed "s/@ROT@/0/" $(PLY)/throbber.svg.in > build/spinner.svg
	$(INKSCAPE) --export-dpi=192 --export-filename=$(1)/contents/splash/images/spinner.png build/spinner.svg
	sed -e "s|@IMAGES@|$(1)/contents/splash/images|" preview.svg.in > preview.svg
	$(INKSCAPE) --export-width=300 --export-height=169 --export-filename=$(1)/contents/previews/splash.png preview.svg
	$(RM) preview.svg
	cp Splash.qml $(1)/contents/splash/Splash.qml
	sed -e "s/@THEME@/$(1)/" -e "s/@CODENAME@/$(3)/" metadata.json.in > $(1)/metadata.json
endef

dawn:
	$(call splash,$(THEME),$(PLY),Ψαμάθη,watermark.svg)

dusk:
	$(call splash,$(DUSK_THEME),$(PLY)/dusk,Ψαμάθη (dusk),dusk/watermark.svg)

clean:
	$(RM) -r $(THEME)/ $(DUSK_THEME)/ build/

.PHONY: all dawn dusk clean
