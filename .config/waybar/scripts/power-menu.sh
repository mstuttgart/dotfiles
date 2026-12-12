#!/usr/bin/env bash

set -euo pipefail

choice=$(
    printf '%s\n' \
        "Lock" \
        "Logout" \
        "Suspend" \
        "Reboot" \
        "Shutdown" |
        fuzzel --dmenu --prompt="Power: "
) || exit 0

case "$choice" in
    Lock)
        loginctl lock-session
        exit 0
        ;;
    Logout|Suspend|Reboot|Shutdown)
        ;;
    *)
        exit 0
        ;;
esac

confirm=$(
    printf '%s\n' "Cancel" "Confirm" |
        fuzzel --dmenu --prompt="$choice? "
) || exit 0

[[ "$confirm" == "Confirm" ]] || exit 0

case "$choice" in
    Logout)
        hyprctl dispatch 'hl.dsp.exit()'
        ;;
    Suspend)
        systemctl suspend
        ;;
    Reboot)
        systemctl reboot
        ;;
    Shutdown)
        systemctl poweroff
        ;;
esac
