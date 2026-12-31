# Base settings for all macOS machines.
PROFILE_PATTERNS := *@*:mac

ifeq ($(MATCH_PROFILE),true)
  PROFILES += $(PROFILE_NAME)
endif
