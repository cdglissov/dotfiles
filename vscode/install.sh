
#!/usr/bin/env bash
set -euo pipefail

# ==========================================
# VS Code Extensions
# ==========================================

# Export installed extensions
code --list-extensions > extensions.txt

# Install extensions from the list
while IFS= read -r extension; do
    [[ -n "$extension" ]] && code --install-extension "$extension"
done < extensions.txt
