#!/usr/bin/env bash

if ! active=$(nmcli -t -f TYPE,NAME \
    connection show --active 2>/dev/null); then

    jq -cn '{
        text: "󰒃 VPN",
        class: "error",
        tooltip: "NetworkManager unavailable"
    }'
    exit 0
fi

vpns=$(printf '%s\n' "$active" | sed -n 's/^vpn://p')

if [[ -n "$vpns" ]]; then
    jq -cn --arg vpn "$vpns" '{
        text: "󰌾 VPN",
        class: "connected",
        tooltip: ("Connected:\n" + $vpn)
    }'
else
    jq -cn '{
        text: "󰿆 VPN",
        class: "disconnected",
        tooltip: "VPN disconnected"
    }'
fi
