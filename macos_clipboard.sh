#!/bin/zsh
# Clipboard & Productivity — pbcopy, pbpaste, open, say, caffeinate

# Color helpers
success() { echo "\e[32m✓ $1\e[0m"; }
info()    { echo "\e[34mℹ $1\e[0m"; }

DATA_DIR="$HOME/Desktop/macos_demo"

echo "=== Clipboard & Productivity ==="
echo ""

# pbcopy/pbpaste round-trip
echo "--- Clipboard: Text ---"
echo "Hello from Lesson 28" | pbcopy
info "Copied text to clipboard with pbcopy"
echo "Pasted: $(pbpaste)"
success "Round-trip complete"
echo ""

# Copy file contents to clipboard
echo "--- Clipboard: File Contents ---"
cat "$DATA_DIR/notes.txt" | pbcopy
info "Copied notes.txt to clipboard"
echo "First line: $(pbpaste | head -1)"
success "File contents now in clipboard"
echo ""

# Pipeline to clipboard
echo "--- Clipboard: Pipeline ---"
awk -F, 'NR > 1 {print $1}' "$DATA_DIR/data.csv" | pbcopy
info "Extracted names from CSV to clipboard"
echo "Names: $(pbpaste | tr '\n' ', ')"
echo ""

# open command
echo "--- Open: Finder & Browser ---"
open "$DATA_DIR"
info "Opened $HOME/Desktop/macos_demo in Finder"
open "https://support.apple.com/mac"
info "Opened Apple Support in browser"
echo ""

# say command
echo "--- Say: Text to Speech ---"
say -v Samantha "Hello from lesson twenty eight" &
info "Speaking with Samantha voice (backgrounded)"
sleep 3
success "Speech complete"
echo ""

# caffeinate and screencapture
echo "--- Caffeinate & Screenshot ---"
caffeinate -t 5 &
info "Preventing sleep for 5 seconds (caffeinate -t 5)"
screencapture -x -t png "$DATA_DIR/screenshot.png"
success "Screenshot saved to $DATA_DIR/screenshot.png"
ls -lh "$DATA_DIR/screenshot.png" | awk '{print "  Size:", $5}'

