.PHONY: bash

BASHRC_DROPINS := $(patsubst shared/bash/%,$(DEST_HOME)/%, \
  $(wildcard $(foreach p,$(PROFILES),shared/bash/.bashrc.d/*-$(p).sh)))

bash: $(BASHRC_DROPINS) $(DEST_HOME)/.inputrc
	@mkdir -p "$(DEST_HOME)"
	@rc="$(DEST_HOME)/.bashrc"; \
	if [ ! -f "$$rc" ] || ! grep -Fq '~/.bashrc.d/*' "$$rc"; then \
	  printf '\n# Load ~/.bashrc.d configs\n' >> "$$rc"; \
	  printf 'for f in ~/.bashrc.d/*; do ' >> "$$rc"; \
	  printf '[ -f "$$f" ] && . "$$f"; done\n' >> "$$rc"; \
	  printf 'unset f\n' >> "$$rc"; \
	fi

$(DEST_HOME)/%: shared/bash/%
	@mkdir -p "$(@D)"
	cp "$<" "$@"
