
-- Gruvbox dual-monitor setup

-- RIGHT: Primary 4K monitor
hl.monitor({
    output = "HDMI-A-1",
    mode = "preferred",
    position = "0x0",
    scale = "auto",
})

-- LEFT: Secondary monitor
hl.monitor({
    output = "DP-1",
    mode = "preferred",
    position = "-1280x0",
    scale = "auto",
})

-- LEFT: DP-1 (workspaces 1-4)
hl.workspace_rule({
    workspace = "1",
    monitor = "DP-1",
    default = true,
})

hl.workspace_rule({ workspace = "2", monitor = "DP-1" })
hl.workspace_rule({ workspace = "3", monitor = "DP-1" })

-- RIGHT: HDMI-A-1 (workspaces 5-10)
hl.workspace_rule({
    workspace = "4",
    monitor = "HDMI-A-1",
    default = true,
})

hl.workspace_rule({ workspace = "5", monitor = "HDMI-A-1" })
hl.workspace_rule({ workspace = "6", monitor = "HDMI-A-1" })

