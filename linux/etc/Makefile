.PHONY: etc

DIST_ETC_FILES := $(patsubst linux/etc/%,$(DIST_ETC)/%, \
  $(shell find linux/etc -mindepth 2 -type f 2> /dev/null))

etc: $(patsubst $(DIST_ETC)/%,$(DEST_ETC)/%,$(DIST_ETC_FILES))

$(DIST_ETC)/%: linux/etc/%
	@mkdir -p "$(@D)"
	cp -fp "$<" "$@"
