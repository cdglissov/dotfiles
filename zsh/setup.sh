
#!/usr/bin/env bash
set -euo pipefail

# ==========================================
# Ubuntu WSL - Zsh Development Environment
# ==========================================

if [[ $EUID -eq 0 ]]; then
    echo "Run this script as your normal user, not with sudo."
    exit 1
fi

export PATH="$HOME/.local/bin:$PATH"

# ==========================================
# System Dependencies
# ==========================================

echo "Installing system dependencies..."

sudo apt-get update
sudo apt-get install -y \
    zsh \
    git \
    curl \
    wget \
    unzip \
    ca-certificates \
    keychain \
    fzf \
    zoxide \
    build-essential \
    make \
    libssl-dev \
    zlib1g-dev \
    libbz2-dev \
    libreadline-dev \
    libsqlite3-dev \
    libffi-dev \
    liblzma-dev \
    libncurses-dev \
    xz-utils \
    tk-dev \

git config --global push.autoSetupRemote true
git config --global init.defaultBranch main
git config --global user.name "cdglissov"
git config --global user.email "26111251+cdglissov@users.noreply.github.com"

# ==========================================
# Oh My Zsh
# ==========================================

echo "Installing Oh My Zsh..."

sudo apt-get install -y \
    zsh-autosuggestions \
    zsh-syntax-highlighting

if [[ ! -f "$HOME/.oh-my-zsh/oh-my-zsh.sh" ]]; then
    RUNZSH=no CHSH=no KEEP_ZSHRC=yes \
        sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)" \
        "" --unattended --keep-zshrc
else
    echo "Oh My Zsh already installed. Skipping."
fi

# ==========================================
# Starship
# ==========================================

echo "Installing Starship..."

mkdir -p "$HOME/.local/bin"

if ! command -v starship >/dev/null 2>&1; then
    curl -fsSL https://starship.rs/install.sh |
        sh -s -- --yes --bin-dir "$HOME/.local/bin"
else
    echo "Starship already installed. Skipping."
fi

# ==========================================
# pyenv - Python Version Manager
# ==========================================

echo "Installing pyenv..."

export PYENV_ROOT="$HOME/.pyenv"

if [[ ! -x "$PYENV_ROOT/bin/pyenv" ]]; then
    curl -fsSL https://pyenv.run | bash
else
    echo "pyenv already installed. Skipping."
fi

# ==========================================
# nvm - Node.js Version Manager
# ==========================================

echo "Installing nvm..."

export NVM_DIR="$HOME/.nvm"

if [[ ! -s "$NVM_DIR/nvm.sh" ]]; then
    curl -fsSL \
        https://raw.githubusercontent.com/nvm-sh/nvm/v0.40.8/install.sh |
        PROFILE=/dev/null NVM_DIR="$NVM_DIR" bash
else
    echo "nvm already installed. Skipping."
fi

# ==========================================
# SSH / Keychain
# ==========================================

echo "Checking SSH key..."

if [[ -f "$HOME/.ssh/id_ed25519" ]]; then
    echo "SSH key found."
else
    echo "WARNING: ~/.ssh/id_ed25519 does not exist."
    echo "Generate or restore your SSH key before using keychain."
fi

# ==========================================
# Finalization
# ==========================================

echo ""
echo "Installation finished."
echo "Restart SHELL"
echo ""
echo "Note: Python and Node.js versions are not installed yet."
