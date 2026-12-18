hl.config({
    general = {
        gaps_in = 4,
        gaps_out = 8,
        border_size = 2,
        resize_on_border = true,
        allow_tearing = false,
        layout = "dwindle",
    },

    decoration = {
        rounding = 12,
        rounding_power = 2,

        active_opacity = 1.0,
        inactive_opacity = 0.94,

        shadow = {
            enabled = true,
            range = 8,
            render_power = 3,
            color = "rgba(1d2021cc)",
        },

        blur = {
            enabled = true,
            size = 6,
            passes = 2,
            vibrancy = 0.15,
        },
    },

    dwindle = {
        preserve_split = true,
    },

    misc = {
        disable_hyprland_logo = true,
        force_default_wallpaper = 0,
    },
})


--no margins
--hl.workspace_rule({
    --workspace = "w[tv1]",
    --gaps_out = 0,
--})

--hl.workspace_rule({
    --workspace = "f[1]",
    --gaps_out = 0,
--})
