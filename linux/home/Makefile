.PHONY: home

DIST_HOME_FILES := $(patsubst linux/home/%,$(DIST_HOME)/%, \
  $(wildcard $(foreach p,$(PROFILES),linux/home/.profile.d/*-$(p).sh)))

home: $(patsubst $(DIST_HOME)/%,$(DEST_HOME)/%,$(DIST_HOME_FILES))
	@mkdir -p "$(DEST_HOME)"
	@rc="$(DEST_HOME)/.profile"; \
	if [ ! -f "$$rc" ] || ! grep -Fq '~/.profile.d/*' "$$rc"; then \
	  printf '\n# Load ~/.profile.d configs\n' >> "$$rc"; \
	  printf 'for f in ~/.profile.d/*; do ' >> "$$rc"; \
	  printf '[ -f "$$f" ] && . "$$f"; done\n' >> "$$rc"; \
	  printf 'unset f\n' >> "$$rc"; \
	fi

$(DIST_HOME)/.profile.d/%: linux/home/.profile.d/%
	@mkdir -p "$(@D)"
	cp -fp "$<" "$@"
