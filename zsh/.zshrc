export PATH="$HOME/.local/bin:$PATH"

ZINIT_HOME="${XDG_DATA_HOME:-$HOME/.local/share}/zinit/zinit.git"
if [ ! -d "$ZINIT_HOME" ]; then
    mkdir -p "$(dirname "$ZINIT_HOME")"
    git clone https://github.com/zdharma-continuum/zinit.git "$ZINIT_HOME"
fi
source "$ZINIT_HOME/zinit.zsh"

zinit light zsh-users/zsh-completions
zinit light zsh-users/zsh-autosuggestions
zinit light zsh-users/zsh-syntax-highlighting
zinit snippet OMZP::git

# ls, ll, la and tree aliases via eza
if command -v eza &> /dev/null; then
    zstyle ':omz:plugins:eza' 'icons' yes
    zstyle ':omz:plugins:eza' 'git-status' yes
    zinit snippet OMZP::eza
    alias tree="eza --tree --icons"
fi

command -v bat &> /dev/null && alias cat="bat"
alias ip="ipconfig getifaddr en0"

# Case-insensitive completion: exact match first, then case-insensitive
zstyle ':completion:*' matcher-list '' 'm:{a-zA-Z}={A-Za-z}'

autoload -Uz compinit && compinit

# Activate CLI tools (compatible with both Homebrew and standalone installs)
command -v mise &> /dev/null && eval "$(mise activate zsh)"
command -v fzf &> /dev/null && eval "$(fzf --zsh)"
command -v zoxide &> /dev/null && eval "$(zoxide init zsh)"
command -v starship &> /dev/null && eval "$(starship init zsh)"

# Machine-local overrides (not tracked in git)
[ -f "$HOME/.zshrc.local" ] && source "$HOME/.zshrc.local"
