.PHONY: vim vim-dir

vim: $(DEST_HOME)/.vimrc vim-dir pkg/vim

$(DEST_HOME)/%: shared/vim/%
	@mkdir -p "$(@D)"
	cp "$<" "$@"

vim-dir:
	@mkdir -p "$(DEST_HOME)/.vim"
	cp -R "shared/vim/.vim/." "$(DEST_HOME)/.vim"
