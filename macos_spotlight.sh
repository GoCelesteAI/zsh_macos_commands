#!/bin/zsh
# Spotlight & Disk Utilities — mdfind, mdls, diskutil, hdiutil

# Color helpers
success() { echo "\e[32m✓ $1\e[0m"; }
info()    { echo "\e[34mℹ $1\e[0m"; }

DATA_DIR="$HOME/Desktop/macos_demo"

echo "=== Spotlight & Disk Utilities ==="
echo ""

# mdfind: search by file name
echo "--- Spotlight: Find Files ---"
info "Finding CSV files in $DATA_DIR"
mdfind -onlyin "$DATA_DIR" "kMDItemFSName == '*.csv'"
echo ""
info "Finding files containing 'automation'"
mdfind -onlyin "$DATA_DIR" "automation" 2>/dev/null
echo ""

# mdls: file metadata
echo "--- Spotlight: File Metadata ---"
info "Metadata for data.csv:"
mdls -name kMDItemFSName -name kMDItemFSSize -name kMDItemContentType "$DATA_DIR/data.csv"
echo ""

# diskutil: disk information
echo "--- Disk Utility ---"
info "Disk list (first 15 lines):"
diskutil list | head -15
echo ""
info "Root volume info:"
diskutil info / | grep -E "Name|Size|Type|File System"
echo ""

# hdiutil: create and mount a disk image
echo "--- Disk Image (hdiutil) ---"
hdiutil create -size 5m -fs HFS+ -volname DemoVol \
  -ov "$DATA_DIR/demo.dmg" -srcfolder "$DATA_DIR/disk_src" 2>/dev/null
success "Created demo.dmg (5MB)"

hdiutil attach "$DATA_DIR/demo.dmg" -nobrowse 2>/dev/null | tail -1
success "Mounted DemoVol"

info "Contents of /Volumes/DemoVol/:"
ls /Volumes/DemoVol/
echo ""

hdiutil detach /Volumes/DemoVol 2>/dev/null
success "Detached DemoVol"

