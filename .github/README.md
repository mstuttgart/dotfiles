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

## Environment

| Component | Application |
|---|---|
| Distribution | Arch Linux |
| Display protocol | Wayland |
| Compositor | Hyprland |
| Status bar | Waybar |
| Application launcher | Fuzzel |
| Terminal | Alacritty |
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

## Repository Structure

```text
.
├── .bash_profile
├── .bashrc
├── .config/
│   ├── alacritty/
│   ├── btop/
│   ├── fuzzel/
│   ├── git/
│   ├── gtk-3.0/
│   ├── hypr/
│   ├── swaync/
│   ├── waybar/
│   └── yadm/
│       ├── bootstrap
│       └── packages/
│           ├── official.txt
│           ├── aur.txt
│           └── flatpak.txt
└── .github/
    ├── LICENSE
    ├── README.md
    └── screenshot.png
```

The repository mirrors the home directory structure. Yadm manages configuration files directly without requiring symbolic links.

## Requirements

Before installing the dotfiles, make sure you have:

- A working Arch Linux base installation.
- A regular user account with sudo access.
- Network connectivity.
- The multilib repository enabled.
- Hardware-specific system configuration completed.

Review the package manifests before running the bootstrap on different hardware.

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

### 5. Complete the setup

Configure any required system services and hardware-specific settings manually.

Log out and log back in if Docker group membership has changed.

The Neovim configuration and personal wallpapers are managed separately.

## Updating

Update the dotfiles:

```bash
yadm pull
```

Install any newly required packages:

```bash
yadm bootstrap
```

The bootstrap can be executed repeatedly without unnecessarily reinstalling existing packages.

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

### Refresh official packages

```bash
pacman -Qqen | LC_ALL=C sort -u \
    > ~/.config/yadm/packages/official.txt
```

### Refresh AUR packages

```bash
pacman -Qqem \
    | grep -vE '^(paru|paru-debug)$' \
    | LC_ALL=C sort -u \
    > ~/.config/yadm/packages/aur.txt
```

Paru is installed separately by the bootstrap.

Review foreign packages before committing the manifest, as not every foreign package necessarily originates from the AUR.

### Refresh Flatpak applications

```bash
flatpak list --system --app --columns=application \
    | LC_ALL=C sort -u \
    > ~/.config/yadm/packages/flatpak.txt
```

### Commit package changes

```bash
yadm diff

yadm add ~/.config/yadm/packages/

yadm diff --cached

yadm commit -m "chore(packages): update package manifests"

yadm push
```

Package versions are intentionally not pinned, following the rolling-release nature of Arch Linux.

### Personal Scripts

Personal scripts and executables are stored in `~/.local/bin`, which is automatically added to the shell PATH.

| Script | Description |
|---|---|
| `prlink` | Prints the GitHub pull request creation URL for the current Git branch. |

Example:

```bash
prlink
```

Copy the URL to the Wayland clipboard:

```bash
prlink | wl-copy
```

Scripts are managed directly by Yadm without additional installation steps.

## Neovim

Neovim, language servers, formatters and development tools are installed through the bootstrap.

The Neovim configuration is maintained in a separate Git repository using the `arch-linux` branch.

Cloning and updating its configuration are manual operations.

Neovim plugins are managed through its native package manager, `vim.pack`.

Its configuration and local data are not managed by Yadm.

## Scope

This repository manages personal configuration files and workstation applications. It is not a complete Arch Linux installation or system provisioning tool.

The following remain outside its scope:

- Disk partitioning and filesystems.
- Bootloader and kernel configuration.
- Hardware-specific system configuration.
- System services and networking.
- Firewall and swap configuration.
- System snapshots and recovery.
- VPN profiles and credentials.
- Personal files and wallpapers.
- Application data and game libraries.
- Neovim configuration.

The package manifests reflect the current workstation and may require adjustments when migrating to different hardware.

Membership in the Docker group grants root-equivalent privileges and should be considered carefully on shared systems.

## License

See [LICENSE](LICENSE) for details.
