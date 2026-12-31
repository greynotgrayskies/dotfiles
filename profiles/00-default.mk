# Base defaults applied to all machines.
PROFILE_PATTERNS := *

ifeq ($(MATCH_PROFILE),true)
  PROFILES += $(PROFILE_NAME)

  TARGETS  := bash git vim
endif
