# Zsh Lesson 28: macOS-Specific Commands

Source code for [Zsh Shell Tutorial #28](https://www.youtube.com/@CelesteAI) — macOS-Specific Commands.

## Scripts

| Script | Description |
|--------|-------------|
| `setup_demo.sh` | Creates demo files (project, notes, CSV, docs, disk source) |
| `macos_sysinfo.sh` | System info: `sw_vers`, `system_profiler`, `scutil`, `defaults` |
| `macos_clipboard.sh` | Clipboard & productivity: `pbcopy`, `pbpaste`, `open`, `say`, `caffeinate` |
| `macos_spotlight.sh` | Spotlight & disk: `mdfind`, `mdls`, `diskutil`, `hdiutil` |

## Usage

```zsh
# Set up the demo environment first
chmod +x *.sh
./setup_demo.sh

# Then run any demo script
./macos_sysinfo.sh
./macos_clipboard.sh
./macos_spotlight.sh
```

## Topics Covered

- **System Info** — `sw_vers`, `system_profiler`, `scutil --get`, `uname -m`
- **Defaults** — `defaults read`, `defaults write` for system preferences
- **Clipboard** — `pbcopy` and `pbpaste` in pipelines
- **Productivity** — `open` (Finder/browser), `say` (text-to-speech), `caffeinate`, `screencapture`
- **Spotlight** — `mdfind` (fast indexed search), `mdls` (file metadata)
- **Disk Tools** — `diskutil` (volumes), `hdiutil` (create/mount disk images)

## Requirements

- macOS (these commands are macOS-specific)
- Zsh shell

Taught by CelesteAI
