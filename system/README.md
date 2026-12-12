# System Configuration

This directory contains system-level configuration files and documentation for the Arch Linux workstation.

System configuration is managed separately from user dotfiles.

## Scope

- Pacman configuration
- NVIDIA kernel module configuration
- Initramfs configuration
- Zram
- Snapper
- EFI partition backup
- Firewall
- System services and timers

## Safety

System configuration must be applied explicitly.

GNU Stow must not be used to manage system files under `/etc`, `/boot` or `/usr/local`.

Machine-specific settings, such as filesystem UUIDs and partition layouts, must be reviewed before applying any configuration.

System configuration scripts must not overwrite existing files without explicit confirmation.
