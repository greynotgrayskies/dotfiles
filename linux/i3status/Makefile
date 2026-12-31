.PHONY: i3status

i3status: $(DEST_HOME)/.config/i3status/config pkg/i3status

$(DEST_HOME)/.config/i3status/config: linux/i3status/config
	@mkdir -p "$(@D)"
	cp "$<" "$@"
