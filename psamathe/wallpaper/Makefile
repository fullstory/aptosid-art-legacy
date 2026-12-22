#!/usr/bin/make -f

include ../theme-control.make

SIZES = 3840x2160 3840x2400 5120x2160
DARK  = $(SIZES:%=dark-%)
PLAIN = $(SIZES:%=plain-%) $(SIZES:%=dark-plain-%)

ratio = $(if $(filter 3840x2400,$(1)),16x10,$(if $(filter 5120x2160,$(1)),21x9,16x9))
width = $(firstword $(subst x, ,$(1)))
height = $(lastword $(subst x, ,$(1)))

# render PACKAGE,SVG SUFFIX,SIZE
render = mkdir -p $(1)/contents/images && \
	$(INKSCAPE) --export-width=$(call width,$(3)) --export-height=$(call height,$(3)) \
		--export-filename=$(1)/contents/images/$(3).png $(THEME)-$(call ratio,$(3))$(2).svg

# dawn is aptosid-psamathe, dusk its own package beside it; the plain ones,
# without Fred, are for the login and lock screens; daynight is dawn under a
# light Plasma style and dusk under a dark one, its images are package links
all: $(SIZES) $(DARK) $(PLAIN)
	mkdir -p $(THEME)-daynight
	sed -e 's/"$(THEME)"/"$(THEME)-daynight"/' -e 's/"aptosid Ψαμάθη"/"aptosid Ψαμάθη (day and night)"/' \
		metadata.json > $(THEME)-daynight/metadata.json
	cp metadata.json $(THEME)/
	sed -e 's/"$(THEME)"/"$(DUSK_THEME)"/' -e 's/"aptosid Ψαμάθη"/"aptosid Ψαμάθη (dusk)"/' \
		metadata.json > $(DUSK_THEME)/metadata.json
	sed -e 's/"$(THEME)"/"$(THEME)-plain"/' -e 's/"aptosid Ψαμάθη"/"aptosid Ψαμάθη (plain)"/' \
		metadata.json > $(THEME)-plain/metadata.json
	sed -e 's/"$(THEME)"/"$(DUSK_THEME)-plain"/' -e 's/"aptosid Ψαμάθη"/"aptosid Ψαμάθη (dusk, plain)"/' \
		metadata.json > $(DUSK_THEME)-plain/metadata.json

$(SIZES):
	$(call render,$(THEME),,$@)

$(DARK):
	$(call render,$(DUSK_THEME),-dark,$(@:dark-%=%))

$(SIZES:%=plain-%):
	$(call render,$(THEME)-plain,-plain,$(@:plain-%=%))

$(SIZES:%=dark-plain-%):
	$(call render,$(DUSK_THEME)-plain,-dark-plain,$(@:dark-plain-%=%))

clean:
	$(RM) -r $(THEME)/ $(DUSK_THEME)/ $(THEME)-daynight/ $(THEME)-plain/ $(DUSK_THEME)-plain/

.PHONY: all clean $(SIZES) $(DARK) $(PLAIN)
