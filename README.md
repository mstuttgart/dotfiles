# Arch Linux Dotfiles

Personal dotfiles and workstation configuration for Arch Linux and Hyprland.

This repository provides a minimal, modular and reproducible Linux environment using GNU Stow, Bash and Make.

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
| Dotfiles Manager | GNU Stow |
| Automation | Bash and GNU Make |

## Repository Structure

- `packages/` — Package lists for Pacman, AUR and Flatpak.
- `scripts/` — Installation and maintenance scripts.
- `stow/` — User configuration packages managed by GNU Stow.
- `system/` — System configuration files and documentation.

## Design Principles

- Prefer official Arch Linux repositories.
- Use AUR and Flatpak when appropriate.
- Keep configurations minimal and modular.
- Prefer upstream defaults whenever possible.
- Separate user configuration from system configuration.
- Avoid unnecessary dependencies and background services.
- Never store credentials or private data in the repository.

## Scope

This repository manages workstation configuration and software installation. It is not intended to serve as a personal data backup solution.

Neovim configuration is maintained in a separate Git repository.

Application data, personal documents, VPN credentials, game saves and container data are outside the scope of this repository.

## Status

Work in progress. Installation and configuration automation are being developed incrementally.
