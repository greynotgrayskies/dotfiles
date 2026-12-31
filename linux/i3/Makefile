.PHONY: i3

I3_FILES := $(DIST_HOME)/.config/i3/config \
  $(patsubst linux/i3/%,$(DIST_HOME)/.config/i3/%, \
    $(wildcard $(foreach p,$(PROFILES),linux/i3/*-$(p).conf)))
DIST_I3_FILES = $(I3_FILES) $(DIST_I3STATUS_FILES)

i3: $(patsubst $(DIST_HOME)/%,$(DEST_HOME)/%,$(I3_FILES)) i3status pkg/i3

$(DIST_HOME)/.config/i3/%: linux/i3/%
	@mkdir -p "$(@D)"
	cp -fp "$<" "$@"
