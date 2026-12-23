#!/usr/bin/make -f

include ../theme-control.make

NEMESIS_ICONS = ../../nemesis/theme-grub/icons
GLYPHS = cancel edit efi find.efi find.none kbd memtest type tz unset
NOTO   = /usr/share/fonts/truetype/noto
DEJAVU = /usr/share/fonts/truetype/dejavu

# crop SVG,OUT,X,Y,W,H: cut one 9-slice tile from an SVG at its natural size
crop = $(INKSCAPE) --export-area=$(3):$(4):$$(($(3) + $(5))):$$(($(4) + $(6))) \
	--export-filename=$(THEME)/$(2).png $(1)

all: background fonts menu select progress scrollbar icons theme dusk

dir:
	mkdir -p $(THEME)

# the wallpaper before sunrise: the sun's glow is over the dunes, the sun not yet;
# 16:10, as GRUB fills the screen with it and crops the rest
background: dir
	$(INKSCAPE) --export-width=1920 --export-height=1200 --export-filename=$(THEME)/background.png \
		background.svg

fonts: dir
	grub-mkfont -s 24 -o $(THEME)/noto_sans_regular_24.pf2 $(NOTO)/NotoSans-Regular.ttf
	grub-mkfont -s 24 -o $(THEME)/noto_sans_bold_24.pf2 $(NOTO)/NotoSans-Bold.ttf
	grub-mkfont -s 18 -o $(THEME)/noto_sans_regular_18.pf2 $(NOTO)/NotoSans-Regular.ttf
	grub-mkfont -s 18 -r 0x2190-0x21ff -o $(THEME)/dejavu_sans_arrows_18.pf2 $(DEJAVU)/DejaVuSans.ttf
	grub-mkfont -s 18 -o $(THEME)/dejavu_sans_mono_18.pf2 $(DEJAVU)/DejaVuSansMono.ttf

# the menu's bottom edge carries the footer, so both span the menu's width
menu: dir
	$(call crop,menu.svg,menu_nw,0,0,16,16)
	$(call crop,menu.svg,menu_n,16,0,16,16)
	$(call crop,menu.svg,menu_ne,32,0,16,16)
	$(call crop,menu.svg,menu_w,0,16,16,16)
	$(call crop,menu.svg,menu_c,16,16,16,16)
	$(call crop,menu.svg,menu_e,32,16,16,16)
	$(call crop,menu.svg,menu_sw,0,32,16,96)
	$(call crop,menu.svg,menu_s,16,32,16,96)
	$(call crop,menu.svg,menu_se,32,32,16,96)
	$(call crop,box.svg,term_nw,0,0,16,16)
	$(call crop,box.svg,term_n,16,0,16,16)
	$(call crop,box.svg,term_ne,32,0,16,16)
	$(call crop,box.svg,term_w,0,16,16,16)
	$(call crop,box.svg,term_c,16,16,16,16)
	$(call crop,box.svg,term_e,32,16,16,16)
	$(call crop,box.svg,term_sw,0,32,16,16)
	$(call crop,box.svg,term_s,16,32,16,16)
	$(call crop,box.svg,term_se,32,32,16,16)

# end caps only, so GRUB adds no top padding to the selected item
select: dir
	$(call crop,select.svg,select_w,0,0,12,40)
	$(call crop,select.svg,select_c,18,0,12,40)
	$(call crop,select.svg,select_e,36,0,12,40)

# GRUB draws progress bars at least 28 px tall: clear rows above and below
progress: dir
	$(call crop,bar.svg,progress_bar_nw,0,0,3,11)
	$(call crop,bar.svg,progress_bar_n,3,0,42,11)
	$(call crop,bar.svg,progress_bar_ne,45,0,3,11)
	$(call crop,bar.svg,progress_bar_w,0,11,3,6)
	$(call crop,bar.svg,progress_bar_c,3,11,42,6)
	$(call crop,bar.svg,progress_bar_e,45,11,3,6)
	$(call crop,bar.svg,progress_bar_sw,0,17,3,11)
	$(call crop,bar.svg,progress_bar_s,3,17,42,11)
	$(call crop,bar.svg,progress_bar_se,45,17,3,11)
	$(call crop,fill.svg,progress_fill_w,0,11,3,6)
	$(call crop,fill.svg,progress_fill_c,3,11,42,6)
	$(call crop,fill.svg,progress_fill_e,45,11,3,6)

scrollbar: dir
	$(call crop,scroll.svg,scroll_frame_n,0,0,6,3)
	$(call crop,scroll.svg,scroll_frame_c,0,3,6,6)
	$(call crop,scroll.svg,scroll_frame_s,0,9,6,3)
	$(call crop,thumb.svg,scroll_thumb_n,0,0,6,3)
	$(call crop,thumb.svg,scroll_thumb_c,0,3,6,6)
	$(call crop,thumb.svg,scroll_thumb_s,0,9,6,3)

# Nemesis icons in sand, outlined so they read on the amber highlight too
icons: dir
	mkdir -p $(THEME)/icons build
	set -e; for i in $(GLYPHS); do \
		sed 's/#bebebe/#d9c294/g' $(NEMESIS_ICONS)/$$i.svg > build/$$i.svg; \
		sed 's/@ICON@/'$$i'/; s/@VB@/20/g; s/@S@/16/g; s/@R@/0.9/' icon.svg.in > build/$$i-icon.svg; \
		$(INKSCAPE) --export-width=28 --export-height=28 --export-filename=$(THEME)/icons/$$i.png build/$$i-icon.svg; \
	done
	set -e; for a in amd64:amd64 arm64:amd64 i386:686; do \
		set -- $$(echo $$a | tr : ' '); \
		sed 's/#000000/#1a1230/g; s/#ffffff/#f3d9a6/g; s/#ff0000/#f3d9a6/g' \
			$(NEMESIS_ICONS)/aptosid.$$2.svg > build/fred-$$1.svg; \
		sed 's/@ICON@/fred-'$$1'/; s/@VB@/36/g; s/@S@/32/g; s/@R@/1.2/' icon.svg.in > build/fred-$$1-icon.svg; \
		$(INKSCAPE) --export-width=28 --export-height=28 --export-filename=$(THEME)/icons/aptosid.$$1.png build/fred-$$1-icon.svg; \
	done

theme: dir
	cp theme.txt $(THEME)

# the same theme over the dusk scene
dusk: background fonts menu select progress scrollbar icons theme
	$(RM) -r $(DUSK_THEME)
	cp -r $(THEME) $(DUSK_THEME)
	$(INKSCAPE) --export-width=1920 --export-height=1200 --export-filename=$(DUSK_THEME)/background.png \
		background-dusk.svg

clean:
	$(RM) -r $(THEME)/ $(DUSK_THEME)/ build/

.PHONY: all dir background fonts menu select progress scrollbar icons theme dusk clean
