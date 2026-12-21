#!/usr/bin/make -f

include ../theme-control.make

all: images throbber theme

dir:
	mkdir -p $(THEME) $(DUSK_THEME) build

# dawn from here, dusk from dusk/; the entry, bullet and throbber are shared
images: dir
	$(INKSCAPE) --export-filename=$(THEME)/background.png background.svg
	$(INKSCAPE) --export-filename=$(THEME)/header-image.png header.svg
	$(INKSCAPE) --export-filename=$(THEME)/lock.png lock.svg
	$(INKSCAPE) --export-filename=$(THEME)/entry.png entry.svg
	$(INKSCAPE) --export-filename=$(THEME)/bullet.png bullet.svg
	$(INKSCAPE) --export-filename=$(THEME)/corner-image.png corner.svg
	$(INKSCAPE) --export-filename=$(THEME)/watermark.png watermark.svg
	$(INKSCAPE) --export-filename=$(DUSK_THEME)/background.png dusk/background.svg
	$(INKSCAPE) --export-filename=$(DUSK_THEME)/header-image.png dusk/header.svg
	$(INKSCAPE) --export-filename=$(DUSK_THEME)/lock.png dusk/lock.svg
	$(INKSCAPE) --export-filename=$(DUSK_THEME)/entry.png entry.svg
	$(INKSCAPE) --export-filename=$(DUSK_THEME)/bullet.png bullet.svg
	$(INKSCAPE) --export-filename=$(DUSK_THEME)/corner-image.png dusk/corner.svg
	$(INKSCAPE) --export-filename=$(DUSK_THEME)/watermark.png dusk/watermark.svg

# two-step loops the throbber over 2 s; it needs an animation- frame to keep it
throbber: dir
	set -e; for i in $$(seq 0 35); do \
		sed "s/@ROT@/$$((i * 10))/" throbber.svg.in > build/throbber.svg; \
		$(INKSCAPE) --export-filename=$(THEME)/throbber-$$(printf %04d $$((i + 1))).png build/throbber.svg; \
	done
	cp $(THEME)/throbber-0001.png $(THEME)/animation-0001.png
	cp $(THEME)/throbber-*.png $(THEME)/animation-0001.png $(DUSK_THEME)/

theme: dir
	cp $(THEME).plymouth $(THEME)/
	cp $(DUSK_THEME).plymouth $(DUSK_THEME)/

clean:
	$(RM) -r $(THEME)/ $(DUSK_THEME)/ build/

.PHONY: all dir images throbber theme clean
