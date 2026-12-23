# ThinkGG DOTFILES

Minimal Arch Linux dotfiles built around Sway, Noctalia and a lightweight development environment.


## Features

- Minimal monochrome interface.
- OLED-friendly dark appearance.
- Vim-style keyboard navigation.
- Three-finger workspace gestures.
- Custom Zsh prompt and command completion.
- Lightweight Neovim environment with lazy.nvim.
- Automatic screen locking and display power management.

## Structure

```text
thinkgg-dotfiles/
├── sway/
│   └── config
├── noctalia/
│   ├── config.toml
│   └── assets/
│       └── archlinux.svg
├── kitty/
│   └── kitty.conf
├── zsh/
│   └── .zshrc
├── fastfetch/
│   └── config.jsonc
├── nvim/
│   └── init.lua
├── .gitignore
└── README.md
```

## Installation

```bash
git clone git@github.com:ggdev707/sway-noctalia---thinkgg_.git
cd sway-noctalia---thinkgg_
```

Create symbolic links for the configurations you want to use:

```bash
mkdir -p ~/.config/{kitty,fastfetch}

ln -sfn "$PWD/kitty/kitty.conf" ~/.config/kitty/kitty.conf
ln -sfn "$PWD/zsh/.zshrc" ~/.zshrc
ln -sfn "$PWD/fastfetch/config.jsonc" ~/.config/fastfetch/config.jsonc
```

Other configurations can be linked to their respective locations under `~/.config`.

## Notes

These configurations are tailored to a ThinkPad E480 running Arch Linux. Hardware-specific settings may require adjustments on other machines.
