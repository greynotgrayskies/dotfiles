# Personal Linux laptop (carbon).
PROFILE_PATTERNS := jeffreylu@carbon:linux jeffreylu@carbon.*:linux

ifeq ($(MATCH_PROFILE),true)
  PROFILES += $(PROFILE_NAME)

  TARGETS  += i3 etc
endif
