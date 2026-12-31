.PHONY: home

PROFILE_DROPINS := $(patsubst linux/home/%,$(DEST_HOME)/%, \
  $(wildcard $(foreach p,$(PROFILES),linux/home/.profile.d/*-$(p).sh)))

home: $(PROFILE_DROPINS)
	@mkdir -p "$(DEST_HOME)"
	@rc="$(DEST_HOME)/.profile"; \
	if [ ! -f "$$rc" ] || ! grep -Fq '~/.profile.d/*' "$$rc"; then \
	  printf '\n# Load ~/.profile.d configs\n' >> "$$rc"; \
	  printf 'for f in ~/.profile.d/*; do ' >> "$$rc"; \
	  printf '[ -f "$$f" ] && . "$$f"; done\n' >> "$$rc"; \
	  printf 'unset f\n' >> "$$rc"; \
	fi

$(DEST_HOME)/%: linux/home/%
	@mkdir -p "$(@D)"
	cp "$<" "$@"
