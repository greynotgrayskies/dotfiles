# Staging and destination paths.
DIST_HOME := $(DIST_DIR)/home
DEST_HOME := $(HOME)

include $(wildcard mac/*/Makefile)

$(DEST_HOME)/%: $(DIST_HOME)/%
	@mkdir -p "$(@D)"
	cp -fp "$<" "$@"

# Install missing binary packages on demand via Homebrew.
pkg/%:
	@command -v "$*" > /dev/null 2>&1 || brew install "$*"
