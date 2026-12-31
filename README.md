# Dotfiles

Personal dotfiles across multiple platforms and machine profiles.

## Usage

Print resolved machine info, active profiles, targets, and destination paths:
```sh
$ make
```

Install all targets enabled for the matched profiles, copying dotfiles and installing missing package dependencies:
```sh
$ make all
```

Install specific targets:
```sh
$ make bash vim
```

Select profiles explicitly by passing `PROFILES`, or override `USER`, `HOST`, `PLATFORM` (`linux` or `mac`), `DEST_HOME`, `DEST_ETC`, or `SUDO` on the command line:
```sh
# Preview settings and install dotfiles for specified profiles
$ make PROFILES="default linux"
$ make PROFILES="default linux" all

# Preview settings for specific machine parameters
$ make USER=$USER HOST=$HOST PLATFORM=linux
$ make HOST=$HOST PLATFORM=mac

# Dry-run without modifying anything
$ make --dry-run all
```

## Structure

- `profiles/`: Numbered, composable `.mk` profiles evaluated in lexical order. Multiple profiles can apply to the same machine, with higher-numbered profiles extending or overriding earlier ones.
- `linux/`: Linux-specific targets, and a `linux/Makefile` containing Linux-specific rules.
- `mac/`: macOS-specific targets, and a `mac/Makefile` containing macOS-specific rules.
- `shared/`: Cross-platform targets.

### Profiles

The root `Makefile` resolves three machine parameters before loading `profiles/*.mk`:
- `USER`: Current active user
- `HOST`: System host name
- `PLATFORM`: System platform (`linux` or `mac`)

Profiles set `PROFILE_PATTERNS` globs matched against `$(USER)@$(HOST):$(PLATFORM)`, such as `*@*.example.com:*`. Profiles matching the pattern set makefile variables that affect target installation.

```makefile
# Example: profiles/90-work.mk
PROFILE_PATTERNS := *@*.example.com:*

ifeq ($(MATCH_PROFILE),true)
  PROFILES += $(PROFILE_NAME)

  TARGETS  += my-target
endif
```
