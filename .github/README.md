# Arch Linux Dotfiles

Personal dotfiles and workstation configuration for Arch Linux and Hyprland, managed with Yadm.

## Notes & caution

- CAUTION: These are my personal settings and opinions. They may overwrite your existing configuration and may not be suitable for every environment. Review scripts (especially `yadm bootstrap`) before running.
- If you prefer to test first, inspect repository files and copy selected dotfiles manually instead of running the full bootstrap.
- The repository assumes use of zsh as the interactive shell and that you are comfortable installing tools via apt and Git.

## Stack

| Component | Software |
|---|---|
| Distribution | Arch Linux |
| Bootloader | systemd-boot |
| Filesystem | Btrfs |
| Window Manager | Hyprland |
| Display Protocol | Wayland |
| Terminal | Alacritty |
| Shell | Bash |
| Prompt | Starship |
| Status Bar | Waybar |
| Application Launcher | Fuzzel |
| Notifications | SwayNotificationCenter |
| File Manager | Thunar |
| Editor | Neovim |
| Theme | Catppuccin Mocha |
| Dotfiles Manager | Yadm |
| Automation | Bash and Yadm Bootstrap |


## Design Principles

- Prefer official Arch Linux repositories.
- Use AUR and Flatpak when appropriate.
- Keep configurations minimal and modular.
- Prefer upstream defaults whenever possible.
- Manage dotfiles directly in their original locations.
- Separate user configuration from system configuration.
- Avoid unnecessary dependencies and background services.
- Never store credentials or private data in the repository.

## Repository Structure

- `.config/` — Application configuration files.
- `.config/yadm/` — Bootstrap, package lists and installation scripts.
- `.local/share/wallpapers/` — Selected desktop wallpapers.
- `.github/` — Documentation and screenshots.

## Scope

This repository manages personal dotfiles and workstation applications. It is not a complete Arch Linux installation or system provisioning tool.

The bootstrap handles:

- Official Arch Linux packages.
- AUR packages and the Paru helper.
- System-wide Flatpak applications.
- Docker group membership.

System-level configuration remains manual, including:

- Disk partitioning and filesystems.
- Bootloader and kernel configuration.
- Hardware-specific drivers.
- System services and networking.
- Firewall and swap configuration.
- Snapshots and system recovery.

Hardware-specific packages may require adjustments to the package manifests when migrating to a different machine.

The goal is to keep the repository simple, maintainable and independent of system-level configuration.

### Neovim

Neovim itself, language servers, formatters and development tools are installed through the bootstrap.

The Neovim configuration is maintained in a separate Git repository and must be cloned manually.

Its configuration, plugins and local data are not managed by Yadm.

This separation allows both repositories to evolve independently.

## Installation

This repository targets an existing Arch Linux base installation with a regular user account, network connectivity, sudo access and the multilib repository enabled.

Install the required tools:

```bash
sudo pacman -S --needed git yadm
```

Clone the Arch Linux dotfiles:

```bash
yadm clone -b arch-linux --no-bootstrap --single-branch --no-tags \
    https://github.com/mstuttgart/dotfiles.git
```

Preview the bootstrap:

```bash
~/.config/yadm/bootstrap --dry-run
```

Install the workstation packages:

```bash
yadm bootstrap
```

The bootstrap installs official packages, the Paru AUR helper, AUR packages and system-wide Flatpak applications.

It can be executed repeatedly and does not automatically remove installed packages.

System configuration, bootloader setup, storage configuration and personal data recovery are handled separately.

## Updating

```bash
yadm pull
yadm bootstrap
```

## Package Manifests

| File | Description |
|---|---|
| `official.txt` | Official Arch Linux packages |
| `aur.txt` | AUR packages |
| `flatpak.txt` | Flatpak applications |

Package manifests are located in `~/.config/yadm/packages/`.

## Bootstrap Design

- Bash and native Yadm bootstrap support.
- No additional automation framework.
- Interactive package installation.
- Repeatable execution.
- Explicit environment validation.
- No automatic package removal.
- No automatic partitioning or bootloader modification.
