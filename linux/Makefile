include $(wildcard linux/*/Makefile)

# Install missing binary packages on demand via apt-get.
pkg/%:
	@command -v "$*" >/dev/null 2>&1 || $(SUDO) apt-get install "$*"
