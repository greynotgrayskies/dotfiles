.PHONY: i3

I3_DROPINS := $(patsubst linux/i3/%,$(DEST_HOME)/.config/i3/%, \
  $(wildcard $(foreach p,$(PROFILES),linux/i3/*-$(p).conf)))

i3: $(DEST_HOME)/.config/i3/config $(I3_DROPINS) i3status pkg/i3

$(DEST_HOME)/.config/i3/%: linux/i3/%
	@mkdir -p "$(@D)"
	cp "$<" "$@"
