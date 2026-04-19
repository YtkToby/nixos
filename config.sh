#!/usr/bin/env bash

# Deploy stow config with conflict handling

set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
CONFIG_DIR="$SCRIPT_DIR/config"
HOME_DIR="$HOME"

# Function to remove conflicting files
remove_conflicts() {
    local config_file=$1
    local target_file="$HOME_DIR/$config_file"
    
    if [[ -e "$target_file" ]] || [[ -L "$target_file" ]]; then
        if [[ -f "$target_file" ]]; then
            rm -f "$target_file"
        elif [[ -L "$target_file" ]]; then
            rm -f "$target_file"
        fi
    fi
}

# Remove all potential conflicts
find "$CONFIG_DIR" -type f -print0 | while IFS= read -r -d '' file; do
    relative_path="${file#$CONFIG_DIR/}"
    remove_conflicts "$relative_path"
done

# Remove lock files and temporary files
find "$HOME_DIR/.config" -name "lock" -type f -delete 2>/dev/null || true
find "$HOME_DIR/.config" -name ".lock" -type f -delete 2>/dev/null || true

# Remove conflicting Firefox profiles and directories
if [[ -d "$HOME_DIR/.config/mozilla/firefox" ]]; then
    rm -rf "$HOME_DIR/.config/mozilla/firefox"/*.default* 2>/dev/null || true
    rm -rf "$HOME_DIR/.config/mozilla/firefox/Crash Reports" 2>/dev/null || true
    rm -f "$HOME_DIR/.config/mozilla/firefox"/lock 2>/dev/null || true
fi

# Clean conflicting files from config directory
rm -f "$CONFIG_DIR/.config/Code/User/chatLanguageModels.json" 2>/dev/null || true
rm -rf "$CONFIG_DIR/.config/Code/CachedData" 2>/dev/null || true
rm -rf "$CONFIG_DIR/.config/Code/Cache_Data" 2>/dev/null || true

# Deploy with stow
echo "Deploying configuration..."
cd "$SCRIPT_DIR"
stow --adopt --no-folding config

echo "Done."
