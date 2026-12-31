# Base settings for all Linux machines.
PROFILE_PATTERNS := *@*:linux

ifeq ($(MATCH_PROFILE),true)
  PROFILES += $(PROFILE_NAME)

  TARGETS  += home
endif
