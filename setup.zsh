#!/bin/zsh

local SETUP_SCRIPT_PATH="$(
    cd "$(dirname "$0")" >/dev/null 2>&1
    pwd -P
)"

ERROR='\033[0;31m[ERROR] '
WARN='\033[0;33m[WARN] '
NC='\033[0m' # No Color
OK='\033[0;32m[OK] '
INFO='\033[0;34m[INFO] '

# Use the appropriate package manager based on the OS
function install_packages_arch() {
    local packages=("$@")
    for package in "${packages[@]}"; do
        if ! yay -Qi "$package" &>/dev/null; then
            echo -e "${OK}Installing $package...${NC}"
            # PATH=/usr/bin prefix bypasses pyenv shim so system python is used;
            # AUR builds like gdm-settings/blueprint-compiler fail under pyenv's python.
            PATH=/usr/bin:$PATH yay -S --noconfirm "$package"
        else
            echo -e "${INFO}$package is already installed${NC}"
        fi
    done
}

function install_packages_mac() {
    if ! command -v brew &>/dev/null; then
        /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
        eval "$(/opt/homebrew/bin/brew shellenv)"
    fi

    local packages=("$@")
    for package in "${packages[@]}"; do
        if ! brew list | grep -q "^$package\$"; then
            echo -e "${OK}Installing $package...${NC}"
            brew install "$package"
        else
            echo -e "${INFO}$package is already installed${NC}"
        fi
    done
}

if [[ "$OSTYPE" == "linux-gnu"* ]]; then
    install_packages() {
        install_packages_arch "$@"
    }
elif [[ "$OSTYPE" == "darwin"* ]]; then
    install_packages() {
        install_packages_mac "$@"
    }
else
    echo -e "${ERROR}Unsupported OS: $OSTYPE${NC}"
    exit 1
fi

# Create .config directory if it doesn't exist
# --------------------------------------------
mkdir -p ~/.config

# GNU Stow for dotfiles management
# --------------------------------
install_packages stow
stow .

# Stow skips .zshrc, so source the shared one from ~/.zshrc
grep -qxF 'source "$HOME/dotfiles/.zshrc"' ~/.zshrc 2>/dev/null || echo 'source "$HOME/dotfiles/.zshrc"' >>~/.zshrc

# ASUS g14 repo (asusctl, rog-control-center, linux-g14)
# ------------------------------------------------------
if [[ "$OSTYPE" == "linux-gnu"* ]] && ! grep -q '^\[g14\]' /etc/pacman.conf; then
    echo -e "${OK}Adding asus-linux g14 repo...${NC}"
    sudo pacman-key --recv-keys 8F654886F17D497FEFE3DB448B15A6B0E9A3FA35
    sudo pacman-key --lsign-key 8F654886F17D497FEFE3DB448B15A6B0E9A3FA35
    printf '\n[g14]\nServer = https://arch.asus-linux.org\n' | sudo tee -a /etc/pacman.conf >/dev/null
    sudo pacman -Suy --noconfirm
fi

# Bulk install Arch packages
# --------------------------
if [[ "$OSTYPE" == "linux-gnu"* ]]; then
    echo -n "${INFO}Bulk install all packages from packages.txt? (y/N): ${NC}"
    read bulk_install
    if [[ "$bulk_install" == "y" || "$bulk_install" == "Y" ]]; then
        install_packages $(grep -v '^\s*#' "$SETUP_SCRIPT_PATH/packages.txt" | grep -v '^\s*$')
    fi
fi

# Git
# ---
install_packages git
if [[ "$OSTYPE" == "linux-gnu"* ]]; then
    install_packages github-cli
elif [[ "$OSTYPE" == "darwin"* ]]; then
    install_packages gh
fi

# gh is also the Git credential helper (see .config/git/config)
gh auth status &>/dev/null || gh auth login

# Secret scanner for the pre-commit and pre-push hooks in .config/git/hooks
install_packages betterleaks

# 1Password (app + CLI, used for commit signing)
# ----------------------------------------------
install_packages 1password 1password-cli

# Curl
# ----
install_packages curl

# Alacritty
# ---------
install_packages alacritty

# Symlink OS-specific alacritty overrides
if [[ "$OSTYPE" == "linux-gnu"* ]]; then
    ln -sf "$SETUP_SCRIPT_PATH/.config/alacritty/linux.toml" ~/.config/alacritty/os.toml
elif [[ "$OSTYPE" == "darwin"* ]]; then
    ln -sf "$SETUP_SCRIPT_PATH/.config/alacritty/mac.toml" ~/.config/alacritty/os.toml
fi

# Powerlevel10k
# -------------
if [[ "$OSTYPE" == "linux-gnu"* ]]; then
    install_packages zsh-theme-powerlevel10k
elif [[ "$OSTYPE" == "darwin"* ]]; then
    install_packages powerlevel10k
fi

# Zsh plugins
# -----------
install_packages zsh-syntax-highlighting
install_packages zsh-autosuggestions
install_packages zsh-vi-mode

# Fonts
# -----
# https://www.nerdfonts.com/cheat-sheet
# https://www.nerdfonts.com
if [[ "$OSTYPE" == "darwin"* ]]; then
    install_packages font-jetbrains-mono-nerd-font
    install_packages font-iosevka-nerd-font
    install_packages font-maple-mono-nf
elif [[ "$OSTYPE" == "linux-gnu"* ]]; then
    install_packages ttf-jetbrains-mono-nerd
    install_packages ttf-iosevka-nerd
    install_packages maplemono-nf
    fc-cache -fv >/dev/null
fi

# Karabiner-Elements / AeroSpace
# ------------------------------
if [[ "$OSTYPE" == "darwin"* ]]; then
    install_packages karabiner-elements
    brew tap nikitabobko/tap
    install_packages aerospace
fi

# Apps
# ----
install_packages google-chrome
if [[ "$OSTYPE" == "linux-gnu"* ]]; then
    install_packages docker slack-desktop googleworkspace-cli-bin
elif [[ "$OSTYPE" == "darwin"* ]]; then
    install_packages docker-desktop slack googleworkspace-cli
fi

# Node.js / NPM / Yarn
# --------------------
if [[ "$OSTYPE" == "linux-gnu"* ]]; then
    install_packages npm
elif [[ "$OSTYPE" == "darwin"* ]]; then
    install_packages nvm
    export NVM_DIR="$HOME/.nvm"
    mkdir -p "$NVM_DIR"
    source "$(brew --prefix nvm)/nvm.sh"
    nvm install --lts
fi
install_packages yarn

# Pi
# --
if [[ "$OSTYPE" == "linux-gnu"* ]]; then
    install_packages pi-coding-agent-bin
elif [[ "$OSTYPE" == "darwin"* ]]; then
    npm install -g --ignore-scripts @earendil-works/pi-coding-agent
fi

# Install the packages listed in .pi/agent/settings.json
pi update --extensions

# Ripwire (skills loaded via pi package in settings.json)
# --------------------------------------------------------
RIPWIRE_REPO=redhat-et/ripwire RIPWIRE_VERSION=v0.6.5 RIPWIRE_NO_ACTIVATE=1 RIPWIRE_INSTALL_YES=1 \
    bash -c "$(curl -fsSL https://raw.githubusercontent.com/redhat-et/ripwire/main/scripts/install.sh)"

# Go
# --
install_packages go

# Install Delve (Go Debugger)
go install github.com/go-delve/delve/cmd/dlv@latest

# Python
# ------
install_packages pyenv
pyenv install 3.13 -s
pyenv global 3.13

# NeoVim
# ------
# ripgrep, fzf, fd: search tools for fzf-lua
# tree-sitter-cli: builds the parsers that nvim-treesitter installs
install_packages neovim ripgrep fzf fd tree-sitter-cli

# Rust
# ----
install_packages rust

# Herdr
# -----
curl -fsSL https://herdr.dev/install.sh | sh

# The installer puts herdr in ~/.local/bin
export PATH="$HOME/.local/bin:$PATH"

# bun runs the sessionizer plugin
# terminal-notifier sends Herdr notifications on macOS
install_packages bun
if [[ "$OSTYPE" == "darwin"* ]]; then
    install_packages terminal-notifier
fi
herdr plugin install willfish/herdr-navigator --yes
herdr plugin install andrewchng/herdr-sessionizer --yes
herdr plugin install zap0xfce2/herdr-pane-restart --yes
herdr integration install pi

# Lazygit / Lazydocker
# --------------------
install_packages lazygit lazydocker

# jq
# --
install_packages jq

# Scooter
# -------
install_packages scooter

# Fastfetch
# ---------
install_packages fastfetch

# Silicon (Code screenshot generator)
# -----------------------------------
install_packages silicon
