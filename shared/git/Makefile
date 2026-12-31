.PHONY: git

git: $(DEST_HOME)/.gitconfig pkg/git

$(DEST_HOME)/%: shared/git/%
	@mkdir -p "$(@D)"
	cp "$<" "$@"
