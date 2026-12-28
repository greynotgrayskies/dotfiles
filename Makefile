.DEFAULT_GOAL := all

BIN = /usr/bin

include etc/Makefile
include home/Makefile

.PHONY: all

all: ${HOME_TARGETS}

# Implicit pattern rule for installing missing binaries.
${BIN}/%:
	sudo apt-get install ${@F}

