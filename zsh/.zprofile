typeset -U path PATH

if [ -x /opt/homebrew/bin/brew ]; then
    eval "$(/opt/homebrew/bin/brew shellenv zsh)"
fi

export PATH="$HOME/.local/bin:$PATH"

if [ -d "$HOME/Library/Application Support/JetBrains/Toolbox/scripts" ]; then
    export PATH="$PATH:$HOME/Library/Application Support/JetBrains/Toolbox/scripts"
fi

# OrbStack command-line tools and integration
source "$HOME/.orbstack/shell/init.zsh" 2>/dev/null || :
