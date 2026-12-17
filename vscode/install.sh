#!/usr/bin/env bash
set -euo pipefail

# ==========================================
# VS Code Extensions
# ==========================================

script_dir=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)
extensions_file="$script_dir/extensions.txt"

case "${1:-}" in
    "")
        ;;
    --export)
        extensions=$(code --list-extensions)
        printf '%s\n' "$extensions" > "$extensions_file"
        exit 0
        ;;
    *)
        echo "Usage: bash $0 [--export]" >&2
        exit 2
        ;;
esac

# Install extensions from the list
while IFS= read -r extension || [[ -n "$extension" ]]; do
    [[ -n "$extension" ]] && code --install-extension "$extension"
done < "$extensions_file"
