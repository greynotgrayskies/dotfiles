.PHONY: i3status

DIST_I3STATUS_FILES := $(DIST_HOME)/.config/i3status/config

i3status: $(patsubst $(DIST_HOME)/%,$(DEST_HOME)/%,$(DIST_I3STATUS_FILES)) \
  pkg/i3status

$(DIST_HOME)/.config/i3status/config: linux/i3status/config
	@mkdir -p "$(@D)"
	cp -fp "$<" "$@"
