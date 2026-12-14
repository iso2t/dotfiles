
#!/usr/bin/env bash

set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
SOURCE="$ROOT/desktop"

BACKUP="$HOME/.local/state/dotfiles/gnome-$(date +%Y%m%d-%H%M%S)-$$"

mkdir -p "$BACKUP"

echo "Backing up existing GNOME preferences..."

dconf dump /org/gnome/ > "$BACKUP/gnome.dconf"

echo "Restoring GNOME preferences..."

dconf load /org/gnome/desktop/interface/ \
    < "$SOURCE/interface.dconf"

dconf load /org/gnome/desktop/wm/preferences/ \
    < "$SOURCE/windows.dconf"

dconf load /org/gnome/desktop/wm/keybindings/ \
    < "$SOURCE/keybindings.dconf"

dconf load /org/gnome/shell/extensions/ \
    < "$SOURCE/extensions.dconf"

# Enable previously installed extensions
while IFS= read -r extension; do
    [[ -z "$extension" ]] && continue

    if gnome-extensions info "$extension" >/dev/null 2>&1; then
        gnome-extensions enable "$extension"
    else
        echo "Extension needs installation: $extension"
    fi
done < "$SOURCE/enabled-extensions.txt"

# Restore dock favorites
if [[ -f "$SOURCE/favorite-apps.txt" ]]; then
    gsettings set org.gnome.shell favorite-apps \
        "$(cat "$SOURCE/favorite-apps.txt")"
fi

echo "Desktop preferences restored."
echo "Previous settings backed up to $BACKUP"
echo "Log out and back in if necessary."
