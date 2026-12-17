typeset -U path PATH
export PATH="$HOME/.local/bin:$PATH"

# History
HISTFILE="$HOME/.zsh_history"
HISTSIZE=50000
SAVEHIST=50000
setopt HIST_IGNORE_DUPS HIST_IGNORE_ALL_DUPS HIST_IGNORE_SPACE HIST_SAVE_NO_DUPS SHARE_HISTORY

# Zinit plugin manager
ZINIT_HOME="${XDG_DATA_HOME:-$HOME/.local/share}/zinit/zinit.git"
if [ ! -d "$ZINIT_HOME" ]; then
    mkdir -p "$(dirname "$ZINIT_HOME")"
    git clone https://github.com/zdharma-continuum/zinit.git "$ZINIT_HOME" || true
fi
if [ -f "$ZINIT_HOME/zinit.zsh" ]; then
    source "$ZINIT_HOME/zinit.zsh"
fi

# Completions and Oh My Zsh git helpers (loaded before compinit)
if (( $+functions[zinit] )); then
    zinit ice blockf
    zinit light zsh-users/zsh-completions

    zinit snippet OMZL::git.zsh
    zinit snippet OMZP::git
fi

# ls, ll, la and tree aliases via eza
if command -v eza &> /dev/null; then
    alias ls="eza --icons=auto"
    alias ll="eza -lh --git --icons=auto"
    alias la="eza -lah --git --icons=auto"
    alias tree="eza --tree --icons=auto"
fi

command -v bat &> /dev/null && alias cat="bat"
alias ip="ipconfig getifaddr en0"

# Case-insensitive completion: exact match first, then case-insensitive
zstyle ':completion:*' matcher-list '' 'm:{a-zA-Z}={A-Za-z}'

# Initialize completions (rebuild .zcompdump once per day) and replay zinit compdefs
autoload -Uz compinit
() {
    setopt local_options extended_glob
    # Zinit strips go-w on its data dirs for compaudit, but forgets ZSH_CACHE_DIR (~/.cache/zinit)
    if (( $+functions[zinit] )); then
        local -a zinit_dirs=(
            "${ZINIT[HOME_DIR]}"
            "${ZINIT[COMPLETIONS_DIR]}"
            "$ZSH_CACHE_DIR"
            "$ZSH_CACHE_DIR/completions"
        )
        local -a insecure_dirs=( $^zinit_dirs(#qN-f:g+w:,-f:o+w:) )
        if (( ${#insecure_dirs} )); then
            chmod go-w "${insecure_dirs[@]}" 2>/dev/null || true
        fi
    fi

    local zcompdump="${ZDOTDIR:-$HOME}/.zcompdump"
    local -a stale=($zcompdump(#qN.mh+24))
    if [[ ! -f "$zcompdump" || ${#stale} -gt 0 ]]; then
        compinit
        [[ -f "$zcompdump" ]] && touch "$zcompdump"
    else
        compinit -C
    fi
}
(( $+functions[zinit] )) && zinit cdreplay -q

# Activate CLI tools (compatible with both Homebrew and standalone installs)
command -v mise &> /dev/null && eval "$(mise activate zsh)"
command -v fzf &> /dev/null && eval "$(fzf --zsh)"
command -v zoxide &> /dev/null && eval "$(zoxide init zsh)"
command -v starship &> /dev/null && eval "$(starship init zsh)"

# Interactive ZLE plugins (fzf-tab after compinit; syntax highlighting last)
if (( $+functions[zinit] )); then
    command -v fzf &> /dev/null && zinit light Aloxaf/fzf-tab
    zinit light zsh-users/zsh-autosuggestions
    zinit light zdharma-continuum/fast-syntax-highlighting
fi

# Machine-local overrides (not tracked in git)
[ -f "$HOME/.zshrc.local" ] && source "$HOME/.zshrc.local"
