#!/usr/bin/env bash

set -e

echo "=== Installing Pinote-Obsidian Integration ==="

# 1. Create target directories
mkdir -p "$HOME/.local/bin"
mkdir -p "$HOME/.local/share/im.feh2.pinote"

# 2. Download pinote if not present
if [ ! -f "$HOME/.local/bin/pinote" ]; then
    echo "Downloading Pinote AppImage..."
    curl -L -o "$HOME/.local/bin/pinote" "https://github.com/ImFeH2/pinote/releases/download/v0.5.4/Pinote_0.5.4_amd64.AppImage"
    chmod +x "$HOME/.local/bin/pinote"
fi

# 3. Copy scripts
echo "Installing helper scripts..."
cp bin/pinote-quicknote "$HOME/.local/bin/pinote-quicknote"
cp bin/pinote-history "$HOME/.local/bin/pinote-history"
chmod +x "$HOME/.local/bin/pinote-quicknote" "$HOME/.local/bin/pinote-history"

# 4. Copy settings
echo "Installing pinote configuration..."
cp config/settings.json "$HOME/.local/share/im.feh2.pinote/settings.json"

echo "=== Done! ==="
echo ""
echo "To complete setup, ensure you add the following to your Hyprland configs:"
echo ""
echo "In ~/.config/hypr/bindings.conf:"
echo "bindd = SUPER, N, Quick note, exec, pinote-quicknote"
echo "bindd = SUPER ALT, N, Browse notes, exec, pinote-history"
echo ""
echo "In ~/.config/hypr/hyprland.conf:"
echo "windowrule = float on, match:class ^(pinote|[Pp]inote)$"
echo "windowrule = center on, match:class ^(pinote|[Pp]inote)$"
echo "windowrule = size 480 320, match:class ^(pinote|[Pp]inote)$"
echo ""
