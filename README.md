# verbose-dollop

Ansible playbook to provision a development environment on Linux.

Tools are installed with [Homebrew](https://brew.sh), so the playbook does not depend on a particular
distribution. Only the Homebrew prerequisites and Podman come from the system package manager.

[![Checks](https://github.com/pezzu/verbose-dollop/actions/workflows/checks.yml/badge.svg)](https://github.com/pezzu/verbose-dollop/actions/workflows/checks.yml)

## Installation

```sh
./install.sh
```

The script installs the prerequisites, Homebrew and Ansible, then runs the playbook. It supports `apt`, `dnf`,
`pacman` and `zypper`. Image-based systems, such as Fedora Atomic, must already include the prerequisites and Podman.

## Roles

### System

Baseline system configuration and developer tooling. See [`roles/system`](roles/system/README.md).

- [x] Homebrew packages: `bat`, `cloc`, `entr`, `fd`, `ffmpeg`, `graphviz`, `imagemagick`, `jq`,
  `lsd`, `ripgrep`, `stow`, `xclip`, `zoxide`, and more
- [x] zsh + [Oh My Zsh](https://ohmyz.sh)
- [x] [Neovim](https://neovim.io) — installed via Homebrew
- [x] [Nerd Fonts](https://www.nerdfonts.com) (configurable selection)
- [x] [Homebrew](https://brew.sh)
- [x] [tmux](https://github.com/tmux/tmux/wiki) — installed via Homebrew
- [x] [GAH](https://github.com/get-gah/gah)
- [x] [Yazi](https://github.com/sxyazi/yazi) — terminal file manager
- [x] [Mosh](https://mosh.org) — mobile shell for resilient remote terminal sessions
- [x] [direnv](https://direnv.net) — per-directory environment variable loader
- [x] [fzf](https://github.com/junegunn/fzf) — command-line fuzzy finder, installed via Homebrew
- [x] [herdr](https://github.com/ogulcancelik/herdr) — agent multiplexer, installed via Homebrew
- [x] Keyboard: CapsLock ↔ Escape swap

### DevTools

Container runtimes and build tooling. See [`roles/devtools`](roles/devtools/README.md).

- [x] Compilers / language runtimes
  - [x] python
  - [x] [Go](https://go.dev) — Go programming language toolchain
  - [x] [nvm](https://github.com/nvm-sh/nvm) — Node.js version manager
  - [x] [rustup](https://rustup.rs) — Rust toolchain installer
  - [x] [uv](https://docs.astral.sh/uv/) — Python package and project manager
- [x] [Podman](https://podman.io) — container engine
- [x] [Docker CLI](https://docs.docker.com/reference/cli/docker/) and Compose, backed by Podman
- [x] [Docker CE](https://docs.docker.com/engine/install/ubuntu/) — optional, Ubuntu only
- [x] [gh cli](https://cli.github.com) — GitHub CLI
- [x] [OpenCode](https://opencode.ai) — AI coding agent for the terminal
- [x] [Pi Coding Agent](https://pi.dev) — AI coding agent for the terminal
- [x] [Fabric](https://github.com/danielmiessler/fabric) — AI augmentation framework for the terminal
- [x] [droast](https://github.com/immanuwell/dockerfile-roast) — opinionated Dockerfile linter

### DevOps

Infrastructure, cloud, and Kubernetes tooling. See [`roles/devops`](roles/devops/README.md).

- [x] Kubernetes
  - [x] [kubectl](https://kubernetes.io/docs/reference/kubectl/)
  - [x] [minikube](https://minikube.sigs.k8s.io)
  - [x] [helm](https://helm.sh)
  - [x] [kubectx](https://github.com/ahmetb/kubectx) — switch between Kubernetes contexts and namespaces
  - [x] [k9s](https://k9scli.io) — terminal UI for Kubernetes clusters
  - [x] [lfk](https://github.com/janosmiko/lfk) — Lightning Fast Kubernetes navigator
- [x] Terraform
  - [x] [tfenv](https://github.com/tfutils/tfenv) (Terraform version manager)
- [x] Cloud CLIs
  - [x] [AWS CLI](https://aws.amazon.com/cli/)
  - [x] [Azure CLI](https://learn.microsoft.com/en-us/cli/azure/)
  - [x] [OCI CLI](https://docs.oracle.com/en-us/iaas/Content/API/Concepts/cliconcepts.htm)
- [x] Tools
  - [x] [hey](https://github.com/rakyll/hey) — HTTP load generator
  - [x] [dive](https://github.com/wagoodman/dive) — Docker image inspector
  - [x] [mintoolkit](https://github.com/mintoolkit/mint) — container image minifier

## Development

### Linting

CI pipeline uses [super-linter](https://github.com/super-linter/super-linter) for linting. To run it locally use:

```sh
docker run \
  -e RUN_LOCAL=true \
  -e VALIDATE_ALL_CODEBASE=true \
  -e DEFAULT_BRANCH=main \
  -e VALIDATE_ANSIBLE=true \
  -e ANSIBLE_DIRECTORY=. \
  -e VALIDATE_BASH=true \
  -e VALIDATE_CHECKOV=true \
  -e CHECKOV_FILE_NAME=.checkov.yml \
  -e VALIDATE_GITHUB_ACTIONS=true \
  -e VALIDATE_GITHUB_ACTIONS_ZIZMOR=true \
  -e VALIDATE_YAML=true \
  -e YAML_CONFIG_FILE=.yaml-lint.yml \
  -v $(pwd):/tmp/lint \
  ghcr.io/super-linter/super-linter:latest
```

### Ansible / Molecule

One way to setup ansible and molecule is to use python virtual environment:

```sh
python3 -m venv venv/

source venv/bin/activate
```

Install dependencies:

```sh
python3 -m pip install --user ansible molecule "molecule-plugins[docker]"
```

Run full testing cycle:

```sh
molecule test
```

Tests run on Ubuntu by default. Set `MOLECULE_IMAGE` to use another base image:

```sh
MOLECULE_IMAGE=fedora:45 molecule test
```
