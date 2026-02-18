#!/bin/zsh
# Setup demo environment for Lesson 28: macOS-Specific Commands
# This script creates ALL demo artifacts — demo scripts never create files

set -e

echo "Setting up Lesson 28 demo environment..."

# --- Clean up previous runs ---
rm -rf $HOME/Desktop/macos_demo
echo "  Cleaned up previous demo data"

# --- 1. Sample project files ---
mkdir -p $HOME/Desktop/macos_demo/project/src
cat > $HOME/Desktop/macos_demo/project/README.md << 'MD'
# SampleProject
A demo project for macOS commands lesson.
MD

cat > $HOME/Desktop/macos_demo/project/src/app.py << 'PY'
#!/usr/bin/env python3
"""Sample application."""

def main():
    print("Hello from SampleProject")

if __name__ == "__main__":
    main()
PY

cat > $HOME/Desktop/macos_demo/project/config.yml << 'YML'
app:
  name: sample
  version: "1.0"
  debug: false
YML

echo "  Project files created at $HOME/Desktop/macos_demo/project/"

# --- 2. Notes and data files ---
cat > $HOME/Desktop/macos_demo/notes.txt << 'TXT'
Meeting notes from today:
- Review automation scripts
- Set up deployment pipeline
- Test backup retention policy
TXT

cat > $HOME/Desktop/macos_demo/data.csv << 'CSV'
name,role,team
Alice,Engineer,Backend
Bob,Designer,Frontend
Carol,Manager,Platform
Dave,Engineer,Backend
Eve,Designer,Frontend
CSV

echo "  Notes and data files created"

# --- 3. Files for Spotlight demo ---
mkdir -p $HOME/Desktop/macos_demo/docs
cat > $HOME/Desktop/macos_demo/docs/guide.md << 'MD'
# User Guide
This guide covers the basics of using our tool.
MD

cat > $HOME/Desktop/macos_demo/docs/changelog.txt << 'TXT'
v1.0 — Initial release
v1.1 — Bug fixes and performance improvements
v1.2 — Added new search feature
TXT

echo "  Documentation files created"

# --- 4. Files for hdiutil demo ---
mkdir -p $HOME/Desktop/macos_demo/disk_src
echo "Important backup data" > $HOME/Desktop/macos_demo/disk_src/backup.txt
echo "Configuration settings" > $HOME/Desktop/macos_demo/disk_src/settings.conf
echo "  Disk source files created for hdiutil demo"

# --- 5. Force Spotlight indexing ---
mdimport $HOME/Desktop/macos_demo 2>/dev/null
sleep 2
echo "  Spotlight indexing triggered"

echo ""
echo "Demo environment ready!"
