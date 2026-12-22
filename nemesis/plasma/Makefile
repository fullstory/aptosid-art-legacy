#!/usr/bin/make -f

include ../theme-control.make

INKSCAPE = inkscape --export-type=png --export-width=3840
SPLASH   = splash/$(THEME)/contents
IMAGES   = wallpaper/$(THEME)/contents/images
PLAIN    = wallpaper/$(THEME)-plain/contents/images

# Plasma 6's splash screen, and the wallpaper at 4K, with and without Fred
all: 16x9 16x10
	$(INKSCAPE) --export-width=128 --export-filename=$(SPLASH)/splash/images/spinner.png spinner.svg
	mkdir -p $(SPLASH)/previews
	$(INKSCAPE) --export-width=300 --export-filename=$(SPLASH)/previews/splash.png ../wallpaper/$(THEME)-really-wide.svg
	cp Splash.qml $(SPLASH)/splash/
	cp splash.json splash/$(THEME)/metadata.json
	cp wallpaper.json wallpaper/$(THEME)/metadata.json
	sed -e 's/"$(THEME)"/"$(THEME)-plain"/' -e 's/"aptosid Νέμεσις"/"aptosid Νέμεσις (plain)"/' \
		wallpaper.json > wallpaper/$(THEME)-plain/metadata.json

# render SHAPE,SIZE,SVG
define render
	mkdir -p $(SPLASH)/splash/images $(IMAGES) $(PLAIN)
	$(INKSCAPE) --export-filename=$(IMAGES)/$(2).png $(3)
	perl -0pe 's/<g\s[^>]*inkscape:label="fred".*(?=<\/svg>)//s' $(3) > plain-$(1).svg
	$(INKSCAPE) --export-filename=$(PLAIN)/$(2).png plain-$(1).svg
	$(RM) plain-$(1).svg
	cp $(IMAGES)/$(2).png $(SPLASH)/splash/images/fred-$(1).png
	cp $(PLAIN)/$(2).png $(SPLASH)/splash/images/plain-$(1).png
endef

16x9:
	$(call render,$@,3840x2160,../wallpaper/$(THEME)-really-wide.svg)

16x10:
	$(call render,$@,3840x2400,../wallpaper/$(THEME)-wide.svg)

clean:
	$(RM) -r splash/ wallpaper/ plain-*.svg

.PHONY: all clean 16x9 16x10
