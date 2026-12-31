include $(wildcard mac/*/Makefile)

# Install missing binary packages on demand via Homebrew.
pkg/%:
	@command -v "$*" >/dev/null 2>&1 || brew install "$*"
