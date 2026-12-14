
#!/usr/bin/env bash

set -euo pipefail

SOURCE_DIR="$HOME/.local/share/dotfiles/sources"
BIN_DIR="$HOME/.local/bin"

mkdir -p "$SOURCE_DIR" "$BIN_DIR"

export PATH="$BIN_DIR:$PATH"

clone_repo() {
    local name="$1"

    if [[ ! -d "$SOURCE_DIR/$name/.git" ]]; then
        git clone \
            "https://github.com/iso2t/$name.git" \
            "$SOURCE_DIR/$name"
    fi
}

# Install Cloth and Shuttle if needed
if ! command -v cloth >/dev/null 2>&1 ||
   ! command -v shuttle >/dev/null 2>&1; then

    clone_repo Cloth

    if ! command -v cloth >/dev/null 2>&1; then
        echo "Building Cloth..."

        make -C "$SOURCE_DIR/Cloth" \
            BUILD_DIR=build -j"$(nproc)"

        ln -s "$SOURCE_DIR/Cloth/build/cloth" \
            "$BIN_DIR/cloth"
    fi

    if ! command -v shuttle >/dev/null 2>&1; then
        echo "Building Shuttle..."

        if ! command -v cargo >/dev/null 2>&1; then
            sudo dnf install cargo
        fi

        cargo build --release --locked \
            --manifest-path "$SOURCE_DIR/Cloth/Shuttle/Cargo.toml"

        ln -s \
            "$SOURCE_DIR/Cloth/Shuttle/target/release/shuttle" \
            "$BIN_DIR/shuttle"
    fi
fi

# Install personal Cloth utilities
for tool in cls qwer glc; do
    if command -v "$tool" >/dev/null 2>&1; then
        echo "Already installed: $tool"
        continue
    fi

    echo "Building $tool..."

    clone_repo "$tool"

    (
        cd "$SOURCE_DIR/$tool"

        artifact="$(shuttle build)"

        if [[ ! -x "$artifact" ]]; then
            echo "Unable to locate executable: $artifact"
            exit 1
        fi

        if [[ -e "$BIN_DIR/$tool" || -L "$BIN_DIR/$tool" ]]; then
            echo "Installation path already exists: $BIN_DIR/$tool"
            exit 1
        fi

        install -m 755 "$artifact" "$BIN_DIR/$tool"
    )
done

echo "Personal utilities installed."
