.PHONY: git

DIST_GIT_FILES := $(DIST_HOME)/.gitconfig

git: $(patsubst $(DIST_HOME)/%,$(DEST_HOME)/%,$(DIST_GIT_FILES)) pkg/git

$(DIST_HOME)/.gitconfig: shared/git/.gitconfig
	@mkdir -p "$(@D)"
	cp -fp "$<" "$@"
