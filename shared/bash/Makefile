.PHONY: bash

DIST_BASH_FILES := $(DIST_HOME)/.inputrc \
  $(patsubst shared/bash/%,$(DIST_HOME)/%, \
    $(wildcard $(foreach p,$(PROFILES),shared/bash/.bashrc.d/*-$(p).sh)))

bash: $(patsubst $(DIST_HOME)/%,$(DEST_HOME)/%,$(DIST_BASH_FILES))
	@mkdir -p "$(DEST_HOME)"
	@rc="$(DEST_HOME)/.bashrc"; \
	if [ ! -f "$$rc" ] || ! grep -Fq '~/.bashrc.d/*' "$$rc"; then \
	  printf '\n# Load ~/.bashrc.d configs\n' >> "$$rc"; \
	  printf 'for f in ~/.bashrc.d/*; do ' >> "$$rc"; \
	  printf '[ -f "$$f" ] && . "$$f"; done\n' >> "$$rc"; \
	  printf 'unset f\n' >> "$$rc"; \
	fi

$(DIST_HOME)/.inputrc: shared/bash/.inputrc
	@mkdir -p "$(@D)"
	cp -fp "$<" "$@"

$(DIST_HOME)/.bashrc.d/%: shared/bash/.bashrc.d/%
	@mkdir -p "$(@D)"
	cp -fp "$<" "$@"
