
#!/usr/bin/env bash

set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
DEST="$ROOT/desktop"

mkdir -p "$DEST"

echo "Backing up GNOME preferences..."

# Appearance, fonts, icons and cursor
dconf dump /org/gnome/desktop/interface/ \
    > "$DEST/interface.dconf"

# Window management
dconf dump /org/gnome/desktop/wm/preferences/ \
    > "$DEST/windows.dconf"

# Keyboard shortcuts
dconf dump /org/gnome/desktop/wm/keybindings/ \
    > "$DEST/keybindings.dconf"

# GNOME extension preferences
dconf dump /org/gnome/shell/extensions/ \
    > "$DEST/extensions.dconf"

# Enabled extensions
gnome-extensions list --enabled \
    > "$DEST/enabled-extensions.txt"

# Dock favorites
gsettings get org.gnome.shell favorite-apps \
    > "$DEST/favorite-apps.txt"

echo "Desktop preferences saved to $DEST"
