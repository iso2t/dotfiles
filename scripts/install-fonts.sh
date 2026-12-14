
#!/usr/bin/env bash

set -euo pipefail

VERSION="v1.400"
FONT_DIR="$HOME/.local/share/fonts/Monaspace"

URL="https://github.com/githubnext/monaspace/releases/download/$VERSION/monaspace-nerdfonts-$VERSION.zip"

mkdir -p "$FONT_DIR"

# Preserve an existing font installation
if [[ -n "$(find "$FONT_DIR" -type f \
    \( -iname '*.otf' -o -iname '*.ttf' \) \
    -print -quit)" ]]; then

    echo "Monaspace fonts already installed."
    exit 0
fi

TEMP_DIR="$(mktemp -d)"
trap 'rm -rf -- "$TEMP_DIR"' EXIT

echo "Downloading Monaspace Nerd Fonts..."

curl -fL --retry 3 "$URL" -o "$TEMP_DIR/fonts.zip"

unzip -q "$TEMP_DIR/fonts.zip" -d "$TEMP_DIR/fonts"

find "$TEMP_DIR/fonts" -type f \
    \( -iname '*.otf' -o -iname '*.ttf' \) \
    -exec cp -t "$FONT_DIR" {} +

echo "Refreshing font cache..."

fc-cache -f

echo "Monaspace Nerd Fonts installed."
