#!/usr/bin/make -f

include ../theme-control.make

PLY = ../plymouth

# sky stops: dawn's sunrise, and dusk's straight two-colour fade
DAWN_SKY = -e "s/@SKY0@/\#2b1630/" -e "s/@SKY1@/\#7a2f45/" -e "s/@SKY2@/\#c8553d/" -e "s/@SKY3@/\#f6c48a/" -e "s/@END@/0.9/"
DUSK_SKY = -e "s/@SKY0@/\#0b0818/" -e "s/@SKY1@/\#190e23/" -e "s/@SKY2@/\#221229/" -e "s/@SKY3@/\#2b1630/" -e "s/@END@/1.0/"

all: dawn dusk

# splash THEME,PLYMOUTH-SVGS,SKY,NAME
define splash
	mkdir -p $(1)/contents/splash/images $(1)/contents/previews build
	$(INKSCAPE) --export-dpi=192 --export-filename=$(1)/contents/splash/images/fred.png $(2)/header.svg
	$(INKSCAPE) --export-dpi=192 --export-filename=$(1)/contents/splash/images/aptosid.png $(2)/corner.svg
	$(INKSCAPE) --export-filename=$(1)/contents/splash/images/watermark.png $(2)/watermark.svg
	sed "s/@ROT@/0/" $(PLY)/throbber.svg.in > build/spinner.svg
	$(INKSCAPE) --export-dpi=192 --export-filename=$(1)/contents/splash/images/spinner.png build/spinner.svg
	sed $(3) -e "s|@IMAGES@|$(1)/contents/splash/images|" preview.svg.in > preview.svg
	$(INKSCAPE) --export-width=300 --export-height=169 --export-filename=$(1)/contents/previews/splash.png preview.svg
	$(RM) preview.svg
	sed $(3) Splash.qml > $(1)/contents/splash/Splash.qml
	sed -e "s/@THEME@/$(1)/" -e "s/@CODENAME@/$(4)/" metadata.json.in > $(1)/metadata.json
endef

dawn:
	$(call splash,$(THEME),$(PLY),$(DAWN_SKY),Ψαμάθη)

dusk:
	$(call splash,$(DUSK_THEME),$(PLY)/dusk,$(DUSK_SKY),Ψαμάθη (dusk))

clean:
	$(RM) -r $(THEME)/ $(DUSK_THEME)/ build/

.PHONY: all dawn dusk clean
