# system

Baseline system setup: command-line packages, shell, editor, and fonts.

## Components

### Prerequisites

Checks for the tools Homebrew needs (compiler, `make`, `curl`, `file`, `git`, `ps`) and `unzip`. Missing ones are
installed with the system package manager on Debian, Red Hat, Arch and SUSE families. On image-based (ostree)
systems the role stops and lists the missing tools instead.

### Packages

Installs a curated set of packages via Homebrew. Fully configurable via `system_packages`.

Default packages: `bat`, `cloc`, `entr`, `fd`, `ffmpeg`, `ffmpegthumbnailer`, `fontconfig`, `graphviz`,
`imagemagick`, `jq`, `lrzsz`, `lsd`, `poppler`, `ripgrep`, `stow`, `unar`, `wrk`, `xclip`, `zoxide`, `zssh`.

Links to the apt versions of `fd` and `bat` left in `~/.local/bin/` by earlier versions of the role are removed.

### zsh + Oh My Zsh

Uses the system `zsh` if there is one, otherwise installs it via Homebrew and adds it to `/etc/shells`.
Installs [Oh My Zsh](https://ohmyz.sh) if not already present, and sets `zsh` as the default shell.

### Neovim

Installs [Neovim](https://neovim.io) via Homebrew (`neovim` formula).

### Nerd Fonts

Installs a configurable selection of [Nerd Fonts](https://www.nerdfonts.com) by shallow-cloning
the `ryanoasis/nerd-fonts` repository at the configured version tag and running the upstream
`install.sh` script for each selected font.

Fonts and version are configurable via `system_nerd_fonts`.

### Homebrew

Installs or upgrades [Homebrew](https://brew.sh) by checking the current version against the
latest GitHub release and running the official install script when needed.

### tmux

Installs [tmux](https://github.com/tmux/tmux/wiki) via Homebrew (`tmux` formula).

### GAH

Installs or upgrades [GAH](https://github.com/get-gah/gah) using the same version-check pattern.

### Yazi

Installs [Yazi](https://github.com/sxyazi/yazi) via Homebrew. A blazing fast terminal file
manager written in Rust, based on async I/O.

### Mosh

Installs [Mosh](https://mosh.org) via Homebrew (`mosh` formula). Mobile Shell
provides a roaming-friendly remote terminal session that survives intermittent
connectivity and IP changes.

### direnv

Installs [direnv](https://direnv.net) via Homebrew. Automatically loads and unloads environment
variables depending on the current directory, enabling per-project environment configuration.

### fzf

Installs [fzf](https://github.com/junegunn/fzf) via Homebrew (`fzf` formula). A command-line
fuzzy finder for interactive filtering of any list.

### herdr

Installs [herdr](https://github.com/ogulcancelik/herdr) via Homebrew (`herdr` formula). An
agent multiplexer that lives in your terminal.

## Role Variables

| Variable | Default | Description |
|---|---|---|
| `system_local_bin` | `~/.local/bin/` | Directory for local user binaries and symlinks |
| `system_brew_prefix` | `/home/linuxbrew/.linuxbrew` | Homebrew installation prefix |
| `system_brew_path` | *(see defaults/main.yml)* | `PATH` used to run Homebrew and its packages |
| `system_prerequisite_commands` | *(see defaults/main.yml)* | Commands that must be provided by the system |
| `system_prerequisite_packages` | *(see defaults/main.yml)* | Packages with those commands, by OS family |
| `system_packages` | *(see defaults/main.yml)* | List of Homebrew packages to install |
| `system_nerd_fonts.version` | `v3.3.0` | Nerd Fonts release tag to install |
| `system_nerd_fonts.fonts` | *(see defaults/main.yml)* | List of font names to install |

## License

MIT

## Author

Peter Sukhenko
