#!/usr/bin/env bash

set -euo pipefail

BREW_PREFIX=/home/linuxbrew/.linuxbrew

function is_interactive() {
    [[ -t 0 && -t 1 ]]
}

function has_command() {
    command -v "$1" >/dev/null 2>&1
}

function ensure_not_root() {
    if [ "$EUID" -eq 0 ]
    then echo "This script cannot be run as root"
        exit 1
    fi
}

function authorize_sudo() {
    if sudo -n -v 2>/dev/null
    then
        return
    fi

    if is_interactive
    then
        sudo -v
        return
    fi

    echo "Sudo credentials are required for the package installation step."
    echo "Run './install.sh' in an interactive terminal, or pre-authorize sudo in the same session."
    exit 1
}

# Keep the tools and packages in sync with roles/system/defaults/main.yml
function missing_prerequisites() {
    local tool
    local -a missing=()

    for tool in cc c++ curl file git make ps python3 unzip
    do
        has_command "$tool" || missing+=("$tool")
    done

    echo "${missing[*]}"
}

function install_prerequisites() {
    local missing
    missing="$(missing_prerequisites)"

    if [ -z "$missing" ]
    then
        return
    fi

    echo "Installing prerequisites: $missing"

    # Image-based systems, e.g. Fedora Atomic, cannot install packages in place
    if [ -e /run/ostree-booted ]
    then
        echo "This is an image-based system. Add the missing tools to the image and run the script again."
        exit 1
    fi

    if has_command apt-get
    then
        authorize_sudo
        sudo -n apt-get -qq update
        sudo -n apt-get -qq install -y build-essential curl file git procps python3 unzip
    elif has_command dnf
    then
        authorize_sudo
        sudo -n dnf -q install -y curl file gcc gcc-c++ git make procps-ng python3 unzip
    elif has_command pacman
    then
        authorize_sudo
        sudo -n pacman -Syu --needed --noconfirm base-devel curl file git procps-ng python unzip
    elif has_command zypper
    then
        authorize_sudo
        sudo -n zypper -q -n install curl file gcc gcc-c++ git make procps python3 unzip
    else
        echo "Unsupported package manager. Install the missing tools and run the script again."
        exit 1
    fi
}

function install_homebrew() {
    if ! has_command brew && [ ! -x "$BREW_PREFIX/bin/brew" ]
    then
        echo "Installing Homebrew"
        authorize_sudo

        local script
        script="$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
        NONINTERACTIVE=1 bash -c "$script"
    fi

    if ! has_command brew
    then
        eval "$("$BREW_PREFIX/bin/brew" shellenv)"
    fi
}

function install_ansible() {
    if ! has_command ansible
    then
        echo "Installing ansible"
        brew install ansible
    fi
}

function install_requirements () {
    echo "Installing requirements"
    ansible-galaxy install -r requirements.yml
}

function run_playbook() {
    local -a playbook_args=("./playbook.yml")

    echo "Running playbook"

    if ! ansible localhost -i localhost, -c local -m ansible.builtin.command -a true -b >/dev/null 2>&1
    then
        if is_interactive
        then
            playbook_args+=(--ask-become-pass)
        else
            echo "Ansible could not reuse sudo credentials for become in this non-interactive session."
            echo "Run './install.sh' in an interactive terminal, or configure passwordless sudo for Ansible tasks."
            exit 1
        fi
    fi

    ansible-playbook "${playbook_args[@]}"
}

ensure_not_root
install_prerequisites
install_homebrew
install_ansible
install_requirements
run_playbook
