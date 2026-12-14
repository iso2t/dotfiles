
#!/usr/bin/env bash

set -euo pipefail

THEME="Bibata-Modern-Classic"
VERSION="v2.0.7"
ICON_DIR="$HOME/.local/share/icons"

URL="https://github.com/ful1e5/Bibata_Cursor/releases/download/$VERSION/$THEME.tar.xz"

for directory in "$ICON_DIR" "$HOME/.icons" /usr/share/icons; do
    if [[ -d "$directory/$THEME/cursors" ]]; then
        echo "Already installed: $THEME"
        exit 0
    fi
done

TEMP_DIR="$(mktemp -d)"
trap 'rm -rf -- "$TEMP_DIR"' EXIT

mkdir -p "$ICON_DIR"

echo "Installing $THEME..."

curl -fL --retry 3 "$URL" \
    -o "$TEMP_DIR/cursor.tar.xz"

tar -xJf "$TEMP_DIR/cursor.tar.xz" \
    -C "$TEMP_DIR"

cp -a "$TEMP_DIR/$THEME" "$ICON_DIR/"

echo "Cursor theme installed."
