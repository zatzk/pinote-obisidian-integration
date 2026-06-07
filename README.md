# Pinote & Obsidian Integration for Hyprland (Omarchy)

This repository contains scripts and configurations to integrate [Pinote](https://github.com/ImFeH2/pinote) (a lightweight, floating Markdown scratchpad) with [Obsidian](https://obsidian.md/) on a Linux desktop environment running Hyprland (specifically tested under the Omarchy configuration).

## Features

- **`Super + N`**: Create and open a new floating, clean fleeting note instantly.
- **`Super + Alt + N`**: Open a fuzzy finder menu (using your system launcher `walker`) listing all your past fleeting notes sorted by modification date, and open the selected one.
- **Obsidian Sync**: All notes are automatically saved into your Obsidian vault under the `05 - Fleeting` folder, synced immediately.
- **Optimized UI**: Configured with a compact font size (`10`) and a smaller floating window dimension (`480x320`) to keep the editor unobtrusive.

## Project Structure

```text
├── bin/
│   ├── pinote-quicknote          # Script to touch a new note and launch pinote
│   └── pinote-history            # Script to list old notes via walker launcher and open them
├── config/
│   └── settings.json             # Pinote config (compact fonts, local shortcut bindings)
├── hypr/
│   ├── bindings.conf.snippet     # Keyboard shortcuts snippet
│   └── hyprland.conf.snippet     # Window rules snippet
├── install.sh                    # Setup installer script
└── README.md
```

## Quick Installation

1. Clone or download this repository to your computer.
2. Run the installer script:
   ```bash
   chmod +x install.sh
   ./install.sh
   ```
3. Add the keyboard shortcuts from `hypr/bindings.conf.snippet` to your `~/.config/hypr/bindings.conf` file.
4. Add the window rules from `hypr/hyprland.conf.snippet` to your `~/.config/hypr/hyprland.conf` file.
5. Reload Hyprland configurations by saving or running:
   ```bash
   hyprctl reload
   ```
