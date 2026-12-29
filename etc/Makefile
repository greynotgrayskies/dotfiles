.PHONY: etc

# Install all system drop-in configs
etc: $(patsubst etc/%,/etc/%,$(shell find etc -mindepth 2 -type f))

# Implicit pattern rule for installing system drop-in configs.
/etc/%: etc/%
	sudo install -D -m 644 -v "$<" "$@"
