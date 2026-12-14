
#!/usr/bin/env bash

set -euo pipefail

DOTFILES_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
BACKUP_DIR="$HOME/.local/state/dotfiles/backups/$(date +%Y%m%d-%H%M%S)-$$"

export PATH="$HOME/.local/bin:$HOME/bin:$PATH"

# Run as a regular user
if [[ "$EUID" -eq 0 ]]; then
    echo "Do not run this script as root."
    exit 1
fi

# Verify Fedora
source /etc/os-release

if [[ "$ID" != "fedora" ]]; then
    echo "This installer is intended for Fedora."
    exit 1
fi

echo "Installing development environment..."

# Install packages
echo "[1/4] Installing packages..."

mapfile -t PACKAGES < <(
    grep -vE '^[[:space:]]*(#|$)' "$DOTFILES_DIR/packages.txt"
)

sudo dnf install "${PACKAGES[@]}"

# Install external packages
echo "[2/4] Checking external packages..."

if ! command -v ghostty >/dev/null 2>&1; then
    sudo dnf copr enable scottames/ghostty
    sudo dnf install ghostty
fi

if ! command -v starship >/dev/null 2>&1; then
    sudo dnf copr enable atim/starship
    sudo dnf install starship
fi

if ! command -v lazygit >/dev/null 2>&1; then
    sudo dnf copr enable dejan/lazygit
    sudo dnf install lazygit
fi

# Backup existing configurations
echo "[3/4] Checking existing configurations..."

CONFIGS=(
    ".zshrc"
    ".config/ghostty"
    ".config/nvim"
    ".config/starship.toml"
    ".config/zellij"
    ".config/lazygit/config.yml"
    ".config/delta/gitconfig"	
)

for config in "${CONFIGS[@]}"; do
    if [[ ! -e "$DOTFILES_DIR/home/$config" ]]; then
        echo "Missing repository configuration: $config"
        exit 1
    fi
done

mkdir -p "$HOME/.config"

for config in "${CONFIGS[@]}"; do
    target="$HOME/$config"
    source_file="$DOTFILES_DIR/home/$config"

    # Skip configurations already linked correctly
    if [[ "$target" -ef "$source_file" ]]; then
        echo "Already configured: $config"
        continue
    fi

    # Preserve existing configurations
    if [[ -e "$target" || -L "$target" ]]; then
        mkdir -p "$BACKUP_DIR/$(dirname "$config")"
        echo "Backing up $config to $BACKUP_DIR"
        mv -- "$target" "$BACKUP_DIR/$config"
    fi
done

# Link dotfiles
echo "[4/4] Linking dotfiles..."

stow --simulate \
    --dir="$DOTFILES_DIR" \
    --target="$HOME" home

stow --verbose \
    --dir="$DOTFILES_DIR" \
    --target="$HOME" home

echo
echo "Development environment installed."

if [[ -d "$BACKUP_DIR" ]]; then
    echo "Configuration backups: $BACKUP_DIR"
fi

echo "To make Zsh your default shell:"
echo 'chsh -s "$(command -v zsh)"'

# Auto install Zellij
if ! command -v zellij >/dev/null 2>&1; then
    sudo dnf copr enable frodo/zellij
    sudo dnf install zellij
fi

# Register shared Git configuration
if ! git config --global --get-all include.path |
    grep -Fxq '~/.config/delta/gitconfig'; then

    git config --global --add include.path \
        '~/.config/delta/gitconfig'
fi

# Install fonts
echo "Installing fonts..."
bash "$DOTFILES_DIR/scripts/install-fonts.sh"

# Install personal development utilities
echo "Installing personal utilities..."
bash "$DOTFILES_DIR/scripts/install-tools.sh"

# Restore GNOME desktop environment
if [[ "${XDG_CURRENT_DESKTOP:-}" == *GNOME* ]]; then

    echo "Installing desktop themes..."
    bash "$DOTFILES_DIR/scripts/install-themes.sh"

    echo "Installing GNOME extensions..."
    bash "$DOTFILES_DIR/scripts/install-extensions.sh"

    echo "Restoring GNOME preferences..."
    bash "$DOTFILES_DIR/scripts/restore-desktop.sh"

else
    echo "Desktop restoration skipped."
    echo "Run desktop installation scripts from GNOME."
fi
