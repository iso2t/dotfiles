# .zshrc

# User specific environment
typeset -U path PATH
path=("$HOME/.local/bin" "$HOME/bin" $path)
export PATH

# Rust / Cargo
if [[ -f "$HOME/.cargo/env" ]]; then
    source "$HOME/.cargo/env"
fi

# History
HISTFILE="$HOME/.zsh_history"
HISTSIZE=50000
SAVEHIST=50000

setopt SHARE_HISTORY
setopt HIST_IGNORE_ALL_DUPS
setopt HIST_IGNORE_SPACE
setopt HIST_SAVE_NO_DUPS
setopt HIST_REDUCE_BLANKS

# Shell behavior
setopt AUTO_CD
setopt AUTO_PUSHD
setopt PUSHD_IGNORE_DUPS
setopt INTERACTIVE_COMMENTS

# Keyboard bindings
bindkey -e

# Tab completion
autoload -Uz compinit
compinit

zstyle ':completion:*' menu select
zstyle ':completion:*' matcher-list 'm:{a-zA-Z}={A-Za-z}'
zstyle ':completion:*' group-name ''

# Display system information on startup
# fastfetch

# Aliases
alias ls='eza --icons=auto --group-directories-first'
alias ll='eza -lh --icons=auto --group-directories-first --git'
alias la='eza -lah --icons=auto --group-directories-first --git'
alias tree='eza --tree --icons=auto'
alias preview='bat'
alias qq='qwer -alh'
alias desktop-backup='bash "$DOTFILES_DIR/scripts/backup-desktop.sh"'
alias desktop-restore='bash "$DOTFILES_DIR/scripts/restore-desktop.sh"'
alias fonts-install='bash "$DOTFILES_DIR/scripts/install-fonts.sh"'
alias tools-install='bash "$DOTFILES_DIR/scripts/install-tools.sh"'
alias themes-install='bash "$DOTFILES_DIR/scripts/install-themes.sh"'
alias extensions-install='bash "$DOTFILES_DIR/scripts/install-extensions.sh"'

# Neovim in new window
nvim() {
    ghostty \
        --gtk-single-instance=false \
        --fullscreen=true \
        --window-padding-x=0 \
        --window-padding-y=0 \
        --working-directory="$PWD" \
        -e nvim "$@"
}

# Initialize fzf
export FZF_DEFAULT_COMMAND='fd --type f --hidden --exclude .git'
export FZF_CTRL_T_COMMAND="$FZF_DEFAULT_COMMAND"
export FZF_ALT_C_COMMAND='fd --type d --hidden --exclude .git'

export FZF_DEFAULT_OPTS="
    --height=40%
    --layout=reverse
    --border=rounded
    --info=inline
    --color=bg:#0d1117,bg+:#161b22
    --color=fg:#c9d1d9,fg+:#f0f6fc
    --color=hl:#58a6ff,hl+:#58a6ff
    --color=border:#30363d
    --color=prompt:#58a6ff,pointer:#58a6ff
"

export FZF_CTRL_T_OPTS="--preview 'bat --color=always --style=numbers --line-range=:200 {}'"
export FZF_ALT_C_OPTS="--preview 'eza --tree --color=always --level=2 {}'"

source <(fzf --zsh)

# Open fzf file in nvim
nvf() {
    local file
    file=$(fzf --preview 'bat --color=always --style=numbers {}') || return
    nvim "$file"
}

# Initialize zoxide
eval "$(zoxide init zsh)"

# Initialize Starship
eval "$(starship init zsh)"

# Autosuggestions
ZSH_AUTOSUGGEST_HIGHLIGHT_STYLE="fg=#6e7681"
source /usr/share/zsh-autosuggestions/zsh-autosuggestions.zsh

# Syntax highlighting (keep this last)
source /usr/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh

# Zellij
alias zj='zellij'
alias zjl='zellij list-sessions'
alias zja='zellij attach'

# Create or attach to a project workspace
workspace() {
    zellij attach --create "${1:-${PWD:t}}"
}

# Dotfiles
export DOTFILES_DIR="$HOME/Documents/Projects/dotfiles"

alias dotfiles='cd "$DOTFILES_DIR"'
alias stow-check='stow --simulate --verbose --dir="$DOTFILES_DIR" --target="$HOME" home'
alias stow-apply='stow --verbose --dir="$DOTFILES_DIR" --target="$HOME" home'
alias stow-remove='stow --delete --verbose --dir="$DOTFILES_DIR" --target="$HOME" home'

# Git
alias lg='lazygit'

# Cloth Compiler Shorthand
# # Debug builds
alias make-debug='make -j"$(nproc)" BUILD_DIR=build/debug CXXFLAGS="-Wall -Wextra -g3 -O0" CFLAGS="-g3 -O0"'
