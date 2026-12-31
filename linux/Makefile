# Staging and destination paths.
DIST_HOME := $(DIST_DIR)/home
DIST_ETC  := $(DIST_DIR)/etc
DEST_HOME := $(HOME)
DEST_ETC  := /etc

include $(wildcard linux/*/Makefile)

$(DEST_HOME)/%: $(DIST_HOME)/%
	@mkdir -p "$(@D)"
	cp -fp "$<" "$@"

$(DEST_ETC)/%: $(DIST_ETC)/%
	sudo mkdir -p "$(@D)"
	sudo install -m 644 "$<" "$@"

# Install missing binary packages on demand via apt-get.
pkg/%:
	@command -v "$*" > /dev/null 2>&1 || sudo apt-get install "$*"
