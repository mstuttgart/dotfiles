hl.on("hyprland.start", function ()
    hl.exec_cmd("dbus-update-activation-environment --systemd WAYLAND_DISPLAY XDG_CURRENT_DESKTOP && systemctl --user start swaync.service")
    hl.exec_cmd("systemctl --user start hyprpolkitagent.service")

    hl.exec_cmd("hyprpaper")
    hl.exec_cmd("sleep 2 && waypaper --restore")
    hl.exec_cmd("hypridle")
    hl.exec_cmd("waybar")
    
    hl.exec_cmd("nm-applet --indicator")
    hl.exec_cmd("blueman-applet")
    
    hl.exec_cmd("wl-paste --type text --watch cliphist store")
    hl.exec_cmd("wl-paste --type image --watch cliphist store")
end)
