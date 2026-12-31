.PHONY: etc

ETC_FILES := $(patsubst linux/etc/%,$(DEST_ETC)/%, \
  $(shell find linux/etc -mindepth 2 -type f 2>/dev/null))

etc: $(ETC_FILES)

$(DEST_ETC)/%: linux/etc/%
	$(SUDO) mkdir -p "$(@D)"
	$(SUDO) install -m 644 "$<" "$@"
