
export PATH="$HOME/.local/bin:$PATH"

# ==========================================
# omz - for completion setup
# ==========================================

export ZSH="$HOME/.oh-my-zsh"
ZSH_THEME=""
plugins=(
    zsh-autosuggestions
    fzf
    zoxide
    zsh-syntax-highlighting
)
source $ZSH/oh-my-zsh.sh

# Git shortcuts
function gac() {
    if [[ $# -ne 1 || -z $1 ]]; then
        print -u2 'Usage: gac "commit message"'
        return 2
    fi

    git add -A && git commit -m "$1"
}

function gacp() {
    if [[ $# -ne 1 || -z $1 ]]; then
        print -u2 'Usage: gacp "commit message"'
        return 2
    fi

    gac "$1" && git push
}

# ==========================================
# Starship - Theme
# ==========================================

eval "$(starship init zsh)"

# ==========================================
# Pyenv - Python management
# ==========================================

export PYENV_ROOT="$HOME/.pyenv"
[[ -d $PYENV_ROOT/bin ]] && export PATH="$PYENV_ROOT/bin:$PATH"
eval "$(pyenv init - zsh)"

# ==========================================
# nvm - node.js manager
# ==========================================

export NVM_DIR="$HOME/.nvm"
[ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"
[ -s "$NVM_DIR/bash_completion" ] && \. "$NVM_DIR/bash_completion"

# ==========================================
# Keychain - SSH Agent
# ==========================================

eval "$(keychain --eval --quiet --agents ssh ~/.ssh/id_ed25519)"
