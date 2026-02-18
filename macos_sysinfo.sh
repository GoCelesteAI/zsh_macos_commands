#!/bin/zsh
# System Info & Defaults — sw_vers, system_profiler, scutil, defaults

# Color helpers
success() { echo "\e[32m✓ $1\e[0m"; }
info()    { echo "\e[34mℹ $1\e[0m"; }

# macOS version info
echo "=== System Info & Defaults ==="
echo ""

echo "--- macOS Version ---"
sw_vers
echo ""

# Hardware overview (filtered)
echo "--- Hardware Summary ---"
system_profiler SPHardwareDataType | grep -E "Model|Chip|Memory|Serial"
echo ""

# Computer and host names
echo "--- Network Identity ---"
echo "Computer Name: $(scutil --get ComputerName)"
echo "Local Hostname: $(scutil --get LocalHostName)"
echo "Architecture: $(uname -m)"
echo ""

# Read system preferences
echo "--- System Preferences ---"
show_ext=$(defaults read NSGlobalDomain AppleShowAllExtensions 2>/dev/null || echo "not set")
info "Show all extensions: $show_ext"
dock_size=$(defaults read com.apple.dock tilesize 2>/dev/null || echo "not set")
info "Dock icon size: $dock_size"
auto_hide=$(defaults read com.apple.dock autohide 2>/dev/null || echo "not set")
info "Dock auto-hide: $auto_hide"
echo ""

# Write a safe, reversible default
echo "--- Toggle Finder Path Bar ---"
defaults write com.apple.finder ShowPathbar -bool true
success "Finder path bar enabled (defaults write)"
echo "  Verify: defaults read com.apple.finder ShowPathbar"
defaults read com.apple.finder ShowPathbar

