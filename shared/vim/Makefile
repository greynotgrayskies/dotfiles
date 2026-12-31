.PHONY: vim

DIST_VIM_FILES := $(DIST_HOME)/.vimrc \
  $(patsubst shared/vim/%,$(DIST_HOME)/%, \
    $(shell find shared/vim/.vim -type f 2> /dev/null))

vim: $(patsubst $(DIST_HOME)/%,$(DEST_HOME)/%,$(DIST_VIM_FILES)) pkg/vim

$(DIST_HOME)/.vimrc: shared/vim/.vimrc
	@mkdir -p "$(@D)"
	cp -fp "$<" "$@"

$(DIST_HOME)/.vim/%: shared/vim/.vim/%
	@mkdir -p "$(@D)"
	cp -fp "$<" "$@"
