#!/usr/bin/env bash

set -euo pipefail

mapfile -t vpns < <(
    nmcli -t -f TYPE,UUID connection show |
        sed -n 's/^vpn://p'
)

if (( ${#vpns[@]} == 0 )); then
    notify-send "VPN" "No VPN connections configured"
    exit 0
fi

entries=()

for uuid in "${vpns[@]}"; do
    name=$(nmcli -g connection.id connection show uuid "$uuid")

    if nmcli -g UUID connection show --active |
        grep -Fxq "$uuid"; then
        entries+=("Disconnect: $name")
    else
        entries+=("Connect: $name")
    fi
done

choice=$(
    printf '%s\n' "${entries[@]}" |
        fuzzel --dmenu --index --prompt="VPN: "
) || exit 0

[[ "$choice" =~ ^[0-9]+$ ]] || exit 0
(( choice < ${#vpns[@]} )) || exit 0

uuid="${vpns[$choice]}"

if [[ "${entries[$choice]}" == Disconnect:* ]]; then
    if nmcli connection down uuid "$uuid"; then
        notify-send "VPN" "Disconnected"
    else
        notify-send "VPN" "Disconnection failed"
    fi
else
    if nmcli --wait 60 connection up uuid "$uuid"; then
        notify-send "VPN" "Connected"
    else
        notify-send "VPN" "Connection failed. Check NetworkManager."
    fi
fi

pkill -RTMIN+8 -x waybar || true
