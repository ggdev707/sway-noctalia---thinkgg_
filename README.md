# Minimal Arch Linux desktop configuration built around Sway and Noctalia.

<img width="1366" height="768" alt="screenshot-2026-12-15_22-19-47" src="https://github.com/user-attachments/assets/7071ed14-295d-4fc3-b1b7-52fbc96146cd" />


## Features

- Minimal monochrome appearance
- OLED-friendly dark aesthetic
- Keyboard navigation using Vim-style bindings
- Three-finger workspace gestures
- Noctalia shell and launcher
- Pixel borders and minimal gaps
- Transparent Neovim background
- Automatic screen locking and display power management
- Project-oriented Neovim workflow

## Neovim

Configured as a lightweight development environment using lazy.nvim.

### Plugins

- **lazy.nvim** — plugin manager
- **Neo-tree** — file explorer with monochrome icons
- **Bufferline** — open file tabs

### Features

- Transparent editor background
- File explorer positioned on the left
- Project-root-aware file navigation
- Minimal monochrome folder icons
- Buffer tabs with subtle separators
- Lazy-loaded plugins

### Keybindings

| Shortcut | Action |
|---|---|
| `Space + E` | Toggle file explorer |
| `Tab` | Next buffer |
| `Shift + Tab` | Previous buffer |
| `Space + X` | Close current buffer |

## Repository Structure

    thinkgg-dotfiles/
    ├── README.md
    ├── .gitignore
    ├── sway/
    │   └── config
    ├── noctalia/
    │   ├── config.toml
    │   └── assets/
    │       └── archlinux.svg
    └── nvim/
        └── init.lua

## Installation

Back up your existing configurations before installing.

    mkdir -p ~/.config/sway
    mkdir -p ~/.config/noctalia/assets
    mkdir -p ~/.config/nvim

    cp sway/config ~/.config/sway/config
    cp noctalia/config.toml ~/.config/noctalia/config.toml
    cp noctalia/assets/archlinux.svg ~/.config/noctalia/assets/
    cp nvim/init.lua ~/.config/nvim/init.lua

Neovim plugins are managed through lazy.nvim.

## Notes

Some paths are specific to the original machine and may need adjustment.

These dotfiles are tailored to a ThinkPad E480 running Arch Linux.
