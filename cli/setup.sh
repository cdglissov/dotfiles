
#!/usr/bin/env bash
set -euo pipefail

sudo apt update

# ==========================================
# Codex CLI - OpenAI
# ==========================================

echo "Installing Codex CLI..."

curl -fsSL https://chatgpt.com/codex/install.sh | sh

# ==========================================
# Claude Code CLI - Anthropic
# ==========================================

echo "Installing Claude Code..."

curl -fsSL https://claude.ai/install.sh | bash

# ==========================================
# uv - Python Package Manager
# ==========================================

echo "Installing uv..."

curl -LsSf https://astral.sh/uv/install.sh | sh


# ==========================================
# Azure CLI - Microsoft Azure
# ==========================================

echo "Installing Azure CLI..."

if ! command -v az >/dev/null 2>&1; then
    curl -fsSL https://aka.ms/InstallAzureCLIDeb | sudo bash
else
    echo "Azure CLI already installed. Skipping."
fi

# ==========================================
# Github CLI
# ==========================================

echo "Installing Github CLI..."

sudo apt install gh -y

# ==========================================
# Verification
# ==========================================

hash -r

echo ""
echo "Installed CLI versions:"
echo "-----------------------"

codex --version
claude --version
uv --version
az version

echo ""
echo "Installation complete!"

# ==========================================
# Herdr
# ==========================================

curl -fsSL https://herdr.dev/install.sh | sh