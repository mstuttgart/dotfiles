#
# ~/.bash_profile
#

[[ -f ~/.bashrc ]] && . ~/.bashrc

# Start Hyprland automatically on TTY1
if [[ -z "${WAYLAND_DISPLAY:-}" && \
      -z "${DISPLAY:-}" && \
      "$(tty)" == "/dev/tty1" ]]; then
    exec start-hyprland
fi
