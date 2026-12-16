# Dotfiles

Personal dotfiles for my Arch Linux workstation, built around Hyprland, Wayland and a minimal development environment.

Managed with [Yadm](https://yadm.io/) and a native Bash bootstrap.

![Desktop screenshot](screenshot.png)

## Overview

This repository provides a reproducible personal desktop and development environment while keeping system administration separate from user configuration.

The main goals are:

- Simplicity and maintainability.
- Minimal dependencies.
- Native tools whenever possible.
- Official repositories before AUR and Flatpak.
- Explicit and predictable configuration.
- No unnecessary automation frameworks.

> [!WARNING]  
> These are my personal settings. They may overwrite your existing configuration and may not
be suitable for every environment. Review scripts (especially yadm bootstrap) before running.
> 
> If you prefer to test first, inspect repository files and copy selected dotfiles manually instead of running the full bootstrap.

## Environment

| Component | Application |
|---|---|
| Distribution | Arch Linux |
| Display protocol | Wayland |
| Compositor | Hyprland |
| Status bar | Waybar |
| Application launcher | Fuzzel |
| Terminal | Kitty |
| Shell | Bash |
| Prompt | Starship |
| File manager | Thunar |
| Notifications | SwayNotificationCenter |
| Screen locker | Hyprlock |
| Idle management | Hypridle |
| Wallpaper daemon | Hyprpaper |
| Wallpaper selector | Waypaper |
| Editor | Neovim |
| IDE | Visual Studio Code |
| System monitor | Btop |
| GTK theme | Catppuccin Mocha |
| Icon theme | Papirus Dark |
| Cursor theme | Bibata Modern Ice |
| Interface font | Inter |
| Monospace font | JetBrains Mono Nerd Font |
| Dotfiles manager | Yadm |
| AUR helper | Paru |

### Shell tools

- [tig](https://github.com/jonas/tig)             : Text-mode interface for git
- [bat](https://github.com/sharkdp/bat)           : A cat(1) clone with wings
- [fzf](https://github.com/junegunn/fzf)          : A command-line fuzzy finder
- [exa](https://github.com/ogham/exa)             : A modern replacement for ‘ls’
- [btop](https://github.com/aristocratos/btop)    : A monitor of resources
- [fd](https://github.com/sharkdp/fd)             : A simple, fast and user-friendly alternative to 'find'
- [zoxide](https://github.com/ajeetdsouza/zoxide) : A smarter cd command. Supports all major shells.

> [!NOTE]  
> Neovim, language servers, formatters and development tools are installed through the bootstrap.
>
> The Neovim configuration is maintained in a separate Git repository [here](https://github.com/mstuttgart/nvim) using the `arch-linux` branch.
>
> Its configuration and local data are not managed by Yadm.

## Installation

### 1. Install the required tools

```bash
sudo pacman -Syu --needed git yadm
```

### 2. Clone the dotfiles

```bash
yadm clone -b arch-linux --no-bootstrap --single-branch --no-tags \
    https://github.com/mstuttgart/dotfiles.git
```

Back up existing configuration files before cloning.

### 3. Preview the bootstrap

```bash
~/.config/yadm/bootstrap --dry-run
```

### 4. Run the bootstrap

```bash
yadm bootstrap
```

The bootstrap handles:

- Official Arch Linux packages.
- Paru installation when required.
- AUR packages.
- System-wide Flatpak applications.
- Docker group membership.
- Package installation validation.

Package installation remains interactive. The bootstrap does not automatically remove installed packages.

Running the bootstrap may also perform a full system upgrade.

## Package Management

Package manifests are stored in:

```text
~/.config/yadm/packages/
```

| File | Description |
|---|---|
| `official.txt` | Explicitly installed official packages |
| `aur.txt` | Explicitly installed AUR packages |
| `flatpak.txt` | System-wide Flatpak applications |




