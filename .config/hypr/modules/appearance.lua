hl.config({
    general = {
        gaps_in  = 2,
        gaps_out = 2,
        border_size = 1,

        col = {
          active_border = "rgba(89b4faff)",
          inactive_border = "rgba(45475aff)",
        },

        -- Set to true to enable resizing windows by clicking and dragging on borders and gaps
        resize_on_border = true,
        layout = "dwindle",
    },

    decoration = {
        rounding       = 6,

        -- Change transparency of focused and unfocused windows
        active_opacity   = 1.0,
        inactive_opacity = 1.0,

        shadow = {
            enabled      = false,
        },

        blur = {
            enabled   = false,
        },
    },

    animations = {
        enabled = true,
    },
})
