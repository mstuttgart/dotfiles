# Arch Linux Dotfiles

Personal dotfiles and workstation configuration for Arch Linux and Hyprland, managed with Yadm.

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

This repository manages workstation configuration and software installation. It is not intended to serve as a personal data backup solution.

Neovim configuration is maintained in a separate Git repository.

Application data, personal documents, VPN credentials, game saves and container data are outside the scope of this repository.

## Status

Work in progress. Installation and configuration automation are being developed incrementally.
