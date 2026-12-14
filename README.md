# Minimal Arch Linux desktop configuration built around Sway and Noctalia.


<img width="1366" height="768" alt="screenshot-2026-12-14_18-58-06" src="https://github.com/user-attachments/assets/c38e8f7b-9f94-4a3d-91d9-19dae8f07f70" /> 

## Components

- Arch Linux
- Sway
- Noctalia
- Kitty
- Neovim
- Dolphin
- Brave
- grim
- slurp
- swayidle
- swaylock
- brightnessctl
- WirePlumber

## Features

- Minimal monochrome appearance
- Keyboard navigation using Vim-style bindings
- Three-finger workspace gestures
- Noctalia shell and launcher
- Pixel borders and minimal gaps
- Transparent Neovim background
- Automatic screen locking and display power management

## Repository Structure

    thinkgg-dotfiles/
    ├── sway/
    │   └── config
    ├── noctalia/
    │   ├── config.toml
    │   └── assets/
    │       └── archlinux.svg
    ├── nvim/
    │   └── init.lua
    ├── README.md
    └── .gitignore

## Installation

Back up your existing configurations before installing.

    mkdir -p ~/.config/sway
    mkdir -p ~/.config/noctalia/assets
    mkdir -p ~/.config/nvim

    cp sway/config ~/.config/sway/config
    cp noctalia/config.toml ~/.config/noctalia/config.toml
    cp noctalia/assets/archlinux.svg ~/.config/noctalia/assets/
    cp nvim/init.lua ~/.config/nvim/init.lua

## Notes

Some paths are specific to the original machine and may need adjustment.

These dotfiles are tailored to a ThinkPad E480 running Arch Linux.
