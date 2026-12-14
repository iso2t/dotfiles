
#!/usr/bin/env bash

set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
MANIFEST="$ROOT/desktop/enabled-extensions.txt"

SHELL_VERSION="$(gnome-shell --version | awk '{print $3}')"
SHELL_MAJOR="${SHELL_VERSION%%.*}"

TEMP_DIR="$(mktemp -d)"
trap 'rm -rf -- "$TEMP_DIR"' EXIT

echo "GNOME Shell version: $SHELL_VERSION"

# Wallpaper Engine dependencies
if ! command -v ffmpeg >/dev/null 2>&1; then
    sudo dnf install ffmpeg-free
fi

while IFS= read -r extension || [[ -n "$extension" ]]; do
    [[ -z "$extension" ]] && continue

    if gnome-extensions info "$extension" >/dev/null 2>&1 ||
       [[ -d "$HOME/.local/share/gnome-shell/extensions/$extension" ]] ||
       [[ -d "/usr/share/gnome-shell/extensions/$extension" ]]; then

        echo "Already installed: $extension"
        continue
    fi

    echo "Installing: $extension"

    archive="$ROOT/desktop/extension-archives/$extension.zip"

    # Prefer a compatible local backup when available
    if [[ -f "$archive" ]]; then
        if unzip -p "$archive" metadata.json |
            jq -e --arg version "$SHELL_MAJOR" \
            'any(.["shell-version"][]?; split(".")[0] == $version)' \
            >/dev/null; then

            if gnome-extensions install "$archive"; then
                continue
            fi
        fi
    fi

    # Find a compatible upstream release
    if ! info="$(curl -fsSL --get \
        'https://extensions.gnome.org/extension-info/' \
        --data-urlencode "uuid=$extension" \
        --data-urlencode "shell_version=$SHELL_MAJOR")"; then

        echo "WARNING: Unable to find $extension"
        continue
    fi

    download="$(jq -r '.download_url // empty' <<< "$info")"

    if [[ -z "$download" ]]; then
        echo "WARNING: No compatible release for $extension"
        continue
    fi

    if ! curl -fL --retry 3 \
        "https://extensions.gnome.org$download" \
        -o "$TEMP_DIR/$extension.zip"; then

        echo "WARNING: Download failed: $extension"
        continue
    fi

    if ! gnome-extensions install "$TEMP_DIR/$extension.zip"; then
        echo "WARNING: Installation failed: $extension"
    fi

done < "$MANIFEST"

echo "Extension installation pass complete."
echo "Review any warnings above."
echo "Log out and back in if new extensions were installed."
echo "Then run desktop-restore."
