.DEFAULT_GOAL := print

# Machine parameters used to evaluate profiles.
# Override on the command line to simulate another machine, e.g.:
#   make USER=jeffreylu HOST=carbon PLATFORM=linux print
USER := $(if $(USER),$(USER),$(shell whoami))
HOST := $(if $(HOST),$(HOST),$(shell hostname))

ifndef PLATFORM
  UNAME := $(shell uname -s)
  ifeq ($(UNAME),Linux)
    PLATFORM := linux
  else ifeq ($(UNAME),Darwin)
    PLATFORM := mac
  else
    $(error Unsupported platform '$(UNAME)'.)
  endif
endif

# Destination paths.
DEST_HOME ?= $(HOME)
DEST_ETC  ?= /etc
SUDO      ?= sudo

# Match $(USER)@$(HOST):$(PLATFORM) against PROFILE_PATTERNS (shell globs,
# e.g. *). Evaluates to "true" if any pattern matches, else empty.
MATCH_PROFILE = \
  $(shell \
    set -f; \
    for p in $(PROFILE_PATTERNS); do \
      case '$(USER)@$(HOST):$(PLATFORM)' in \
        ($$p) echo true; break ;; \
      esac; \
    done)

# Profile name derived from the current profile filename
# (e.g. profiles/00-default.mk -> default).
PROFILE_NAME = \
  $(shell \
    printf '%s' '$(basename $(notdir $(lastword $(MAKEFILE_LIST))))' \
    | sed 's/^[0-9]*-//')

# Load profiles in lexical (numbered) order. Multiple profiles may apply.
# When PROFILES is provided, include only those profiles and force-match them.
# Otherwise clear PROFILE_PATTERNS before each profile so omissions fail closed.
ifdef PROFILES
  MATCH_PROFILE := true
  PROFILE_FILES := $(sort $(wildcard \
    $(foreach p,$(PROFILES),profiles/??-$(p).mk)))
else
  PROFILES      :=
  PROFILE_FILES := $(sort $(wildcard profiles/*.mk))
endif

$(foreach f,$(PROFILE_FILES), \
  $(eval PROFILE_PATTERNS :=) \
  $(eval include $(f)))
PROFILE_PATTERNS :=

include $(wildcard shared/*/Makefile)
include $(PLATFORM)/Makefile

.PHONY: all print

all: $(TARGETS)
	@if [ -z "$(TARGETS)" ]; then \
	  echo "No targets enabled for profiles: $(PROFILES)"; \
	fi

print:
	@printf '%-20s %s\n' 'USER:' '$(USER)'
	@printf '%-20s %s\n' 'HOST:' '$(HOST)'
	@printf '%-20s %s\n' 'PLATFORM:' '$(PLATFORM)'
	@printf '%-20s %s\n' 'PROFILES:' '$(PROFILES)'
	@printf '%-20s %s\n' 'TARGETS:' '$(TARGETS)'
	@$(foreach v,$(sort $(filter DEST_%,$(.VARIABLES))), \
	  printf '%-20s %s\n' '$(v):' '$($(v))';) true
